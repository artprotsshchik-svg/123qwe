--==============================================================================
-- Atlas V2 Runtime Kernel (Performance Edition)
-- Modules: Services, EventBus, Lifecycle, Store, Config, Scheduler,
--          TickBus (Single-Heartbeat Tiered Loop), WorldCache (Event-Driven),
--          Pool (Zero-GC Tables), Theme (Obsidian V2 Design Tokens), Registry.
-- Backwards-compatible with legacy _AtlasCore / _G._Atlas* hooks.
--==============================================================================
local AtlasV2 = (function()
	local prev = _G.AtlasV2
	if type(prev) == "table" and type(prev.shutdown) == "function" then
		pcall(prev.shutdown, "reload")
	end

	local Kernel = {
		VERSION = "2.1.0",
		BOOT_AT = os.clock(),
		ACTIVE = true,
		Modules = {},
		ModuleOrder = {},
	}

	-- 1. Services: lazy cloneref-safe service & ModuleScript cache
	local _svcCache = {}
	local _modCache = {}
	Kernel.Services = {
		get = function(name)
			local cached = _svcCache[name]
			if cached ~= nil then
				return cached
			end
			local ok, svc = pcall(game.GetService, game, name)
			if not ok or not svc then
				return nil
			end
			local safe = cloneref and cloneref(svc) or svc
			_svcCache[name] = safe
			return safe
		end,
		requireSafe = function(mod)
			if mod == nil then return nil end
			local cached = _modCache[mod]
			if cached ~= nil then
				return cached ~= false and cached or nil
			end
			local ok, res = pcall(require, mod)
			if ok and res ~= nil then
				_modCache[mod] = res
				return res
			end
			_modCache[mod] = false
			return nil
		end,
		clearCache = function()
			table.clear(_svcCache)
			table.clear(_modCache)
		end,
	}

	-- 2. EventBus: decoupled pub/sub with safe pcall dispatch
	local _subs = {}
	local _subSeq = 0
	Kernel.EventBus = {
		on = function(topic, fn)
			if type(topic) ~= "string" or type(fn) ~= "function" then
				return function() end
			end
			local list = _subs[topic]
			if not list then
				list = {}
				_subs[topic] = list
			end
			_subSeq += 1
			local id = _subSeq
			list[#list + 1] = {id = id, fn = fn, once = false}
			return function()
				local l = _subs[topic]
				if not l then return end
				for i = #l, 1, -1 do
					if l[i].id == id then
						table.remove(l, i)
						break
					end
				end
			end
		end,
		once = function(topic, fn)
			if type(topic) ~= "string" or type(fn) ~= "function" then
				return function() end
			end
			local list = _subs[topic]
			if not list then
				list = {}
				_subs[topic] = list
			end
			_subSeq += 1
			local id = _subSeq
			list[#list + 1] = {id = id, fn = fn, once = true}
			return function()
				local l = _subs[topic]
				if not l then return end
				for i = #l, 1, -1 do
					if l[i].id == id then
						table.remove(l, i)
						break
					end
				end
			end
		end,
		emit = function(topic, ...)
			local list = _subs[topic]
			if not list or #list == 0 then return 0 end
			local snapshot = table.clone(list)
			local fired = 0
			for i = #list, 1, -1 do
				if list[i].once then
					table.remove(list, i)
				end
			end
			for i = 1, #snapshot do
				local ok, err = pcall(snapshot[i].fn, ...)
				if ok then
					fired += 1
				else
					warn("[AtlasV2.EventBus][" .. tostring(topic) .. "] " .. tostring(err))
				end
			end
			return fired
		end,
		clear = function(topic)
			if topic then
				_subs[topic] = nil
			else
				table.clear(_subs)
			end
		end,
	}

	-- 3. Lifecycle: centralized disposer registry (connections, threads, instances, callbacks)
	local _disposers = {}
	local _shuttingDown = false
	Kernel.Lifecycle = {
		add = function(fn, label)
			if type(fn) == "function" then
				_disposers[#_disposers + 1] = {kind = "fn", target = fn, label = label}
			end
			return fn
		end,
		trackConn = function(conn, label)
			if conn ~= nil then
				_disposers[#_disposers + 1] = {kind = "conn", target = conn, label = label}
			end
			return conn
		end,
		trackInstance = function(inst, label)
			if inst ~= nil then
				_disposers[#_disposers + 1] = {kind = "inst", target = inst, label = label}
			end
			return inst
		end,
		trackThread = function(th, label)
			if th ~= nil then
				_disposers[#_disposers + 1] = {kind = "thread", target = th, label = label}
			end
			return th
		end,
		count = function()
			return #_disposers
		end,
		shutdown = function(reason)
			if _shuttingDown then return end
			_shuttingDown = true
			Kernel.ACTIVE = false
			if _G.AtlasFlushPreset then
				pcall(_G.AtlasFlushPreset)
			end
			Kernel.EventBus.emit("lifecycle:shutdown", reason or "manual")
			for i = #_disposers, 1, -1 do
				local d = _disposers[i]
				_disposers[i] = nil
				local k, t = d.kind, d.target
				if k == "fn" then
					pcall(t, reason)
				elseif k == "conn" then
					pcall(function() if t.Disconnect then t:Disconnect() end end)
				elseif k == "inst" then
					pcall(function() if t.Destroy then t:Destroy() end end)
				elseif k == "thread" then
					pcall(function() if task and task.cancel then task.cancel(t) end end)
				end
			end
			Kernel.EventBus.clear()
			_shuttingDown = false
		end,
	}

	-- 4. Store: reactive blackboard state store
	local _data = {}
	local _watchers = {}
	Kernel.Store = {
		get = function(key, fallback)
			local v = _data[key]
			return v ~= nil and v or fallback
		end,
		set = function(key, value)
			local old = _data[key]
			if old == value then return value end
			_data[key] = value
			local wl = _watchers[key]
			if wl then
				for i = 1, #wl do
					pcall(wl[i], value, old, key)
				end
			end
			return value
		end,
		update = function(key, fn)
			local nextVal = fn(_data[key])
			return Kernel.Store.set(key, nextVal)
		end,
		watch = function(key, fn)
			local wl = _watchers[key]
			if not wl then
				wl = {}
				_watchers[key] = wl
			end
			wl[#wl + 1] = fn
			return function()
				local l = _watchers[key]
				if not l then return end
				for i = #l, 1, -1 do
					if l[i] == fn then
						table.remove(l, i)
						break
					end
				end
			end
		end,
		snapshot = function()
			return table.clone(_data)
		end,
		clear = function()
			table.clear(_data)
			table.clear(_watchers)
		end,
	}

	-- 5. Pool: zero-GC reusable table pool for hot combat/token loops
	local _pool = {}
	local _poolMax = 64
	Kernel.Pool = {
		acquire = function()
			local n = #_pool
			if n > 0 then
				local t = _pool[n]
				_pool[n] = nil
				return t
			end
			return {}
		end,
		release = function(t)
			if type(t) ~= "table" then return end
			table.clear(t)
			if #_pool < _poolMax then
				_pool[#_pool + 1] = t
			end
		end,
	}

	-- 6. TickBus: single master Heartbeat dispatcher with 4 frequency tiers
	--    fast (~60Hz), combat (~15Hz), logic (~2Hz), slow (~0.1Hz / 10s)
	local _tiers = {
		fast   = {interval = 0.0,   accum = 0, list = {}},
		combat = {interval = 0.066, accum = 0, list = {}},
		logic  = {interval = 0.5,   accum = 0, list = {}},
		slow   = {interval = 10.0,  accum = 0, list = {}},
	}
	local _tickSeq = 0
	local _tickConn = nil
	local _tickCount = 0
	local _tickErrors = 0

	local function _ensureTickLoop()
		if _tickConn then return end
		local rs = Kernel.Services.get("RunService")
		if not rs then return end
		_tickConn = rs.Heartbeat:Connect(function(dt)
			if not Kernel.ACTIVE then return end
			local safeDt = dt < 0.25 and dt or 0.25
			for _, tier in _tiers do
				local list = tier.list
				if #list > 0 then
					tier.accum += safeDt
					if tier.interval <= 0 or tier.accum >= tier.interval then
						local stepDt = tier.accum
						tier.accum = 0
						for i = #list, 1, -1 do
							local entry = list[i]
							if entry and entry.active then
								if entry.interval then
									entry.accum += stepDt
									if entry.accum < entry.interval then
										continue
									end
									local eDt = entry.accum
									entry.accum = 0
									local ok, err = pcall(entry.fn, eDt)
									_tickCount += 1
									if not ok then
										_tickErrors += 1
										entry.errors += 1
										if entry.errors >= 10 then
											entry.active = false
											warn("[AtlasV2.TickBus] Disabled faulting handler '" .. tostring(entry.name) .. "': " .. tostring(err))
										end
									end
								else
									local ok, err = pcall(entry.fn, stepDt)
									_tickCount += 1
									if not ok then
										_tickErrors += 1
										entry.errors += 1
										if entry.errors >= 10 then
											entry.active = false
											warn("[AtlasV2.TickBus] Disabled faulting handler '" .. tostring(entry.name) .. "': " .. tostring(err))
										end
									end
								end
							else
								table.remove(list, i)
							end
						end
					end
				end
			end
		end)
		Kernel.Lifecycle.trackConn(_tickConn, "tickbus_master")
	end

	Kernel.TickBus = {
		every = function(tierOrInterval, name, fn)
			if type(fn) ~= "function" then return function() end end
			_ensureTickLoop()
			local tier
			local customInterval = nil
			if type(tierOrInterval) == "number" then
				customInterval = tierOrInterval
				if tierOrInterval <= 0.03 then tier = _tiers.fast
				elseif tierOrInterval <= 0.25 then tier = _tiers.combat
				elseif tierOrInterval <= 2.0 then tier = _tiers.logic
				else tier = _tiers.slow end
			else
				tier = _tiers[tierOrInterval] or _tiers.logic
			end
			_tickSeq += 1
			local entry = {
				id = _tickSeq,
				name = name or ("tick_" .. tostring(_tickSeq)),
				fn = fn,
				interval = customInterval,
				accum = 0,
				active = true,
				errors = 0,
			}
			tier.list[#tier.list + 1] = entry
			return function()
				entry.active = false
			end
		end,
		stats = function()
			local subCount = 0
			for _, tier in _tiers do
				for _, e in tier.list do
					if e.active then subCount += 1 end
				end
			end
			return {subscribers = subCount, ticks = _tickCount, errors = _tickErrors}
		end,
	}

	-- 7. WorldCache: event-driven O(1) index of hot workspace folders
	local _wcFolders = {}
	local _wcHits = 0
	local _wcInit = 0

	local function _bindWorldFolder(name)
		local slot = _wcFolders[name]
		if slot then return slot end
		local ws = Kernel.Services.get("Workspace")
		local inst = ws and ws:FindFirstChild(name)
		if not inst then return nil end
		local list = {}
		local byName = {}
		local indexMap = {}

		local function addChild(ch)
			if indexMap[ch] then return end
			local idx = #list + 1
			list[idx] = ch
			indexMap[ch] = idx
			if byName[ch.Name] == nil then
				byName[ch.Name] = ch
			end
		end

		local function removeChild(ch)
			local idx = indexMap[ch]
			if not idx then return end
			local last = #list
			local tail = list[last]
			list[last] = nil
			indexMap[ch] = nil
			if idx ~= last and tail then
				list[idx] = tail
				indexMap[tail] = idx
			end
			if byName[ch.Name] == ch then
				byName[ch.Name] = nil
			end
		end

		for _, ch in inst:GetChildren() do
			addChild(ch)
		end
		_wcInit += 1
		local cAdd = inst.ChildAdded:Connect(addChild)
		local cRem = inst.ChildRemoved:Connect(removeChild)
		Kernel.Lifecycle.trackConn(cAdd, "wc_add_" .. name)
		Kernel.Lifecycle.trackConn(cRem, "wc_rem_" .. name)

		slot = {folder = inst, list = list, byName = byName, indexMap = indexMap}
		_wcFolders[name] = slot
		return slot
	end

	Kernel.WorldCache = {
		getList = function(name)
			local slot = _wcFolders[name] or _bindWorldFolder(name)
			if not slot then return {} end
			_wcHits += 1
			return slot.list
		end,
		getByName = function(name, childName)
			local slot = _wcFolders[name] or _bindWorldFolder(name)
			if not slot then return nil end
			_wcHits += 1
			return slot.byName[childName]
		end,
		invalidate = function(name)
			if name then
				_wcFolders[name] = nil
			else
				table.clear(_wcFolders)
			end
		end,
		stats = function()
			return {cachedFolders = _wcInit, hits = _wcHits}
		end,
	}

	-- 8. Config: safe nested config wrapper over live t12 table
	local _cfgRoot = nil
	Kernel.Config = {
		bind = function(root)
			_cfgRoot = root
		end,
		get = function(section, key, fallback)
			if not _cfgRoot then return fallback end
			local s = _cfgRoot[section]
			if type(s) ~= "table" then return fallback end
			local v = s[key]
			return v ~= nil and v or fallback
		end,
		getNum = function(section, key, fallback, minVal, maxVal)
			local n = tonumber(Kernel.Config.get(section, key, fallback))
			if n == nil then n = fallback end
			if minVal ~= nil and n < minVal then n = minVal end
			if maxVal ~= nil and n > maxVal then n = maxVal end
			return n
		end,
		set = function(section, key, value)
			if not _cfgRoot then return value end
			local s = _cfgRoot[section]
			if type(s) ~= "table" then
				s = {}
				_cfgRoot[section] = s
			end
			local old = s[key]
			s[key] = value
			if old ~= value then
				Kernel.EventBus.emit("config:changed", section, key, value, old)
			end
			return value
		end,
	}

	-- 9. Scheduler: per-task error isolation, telemetry, pause control & circuit breaker
	local _metrics = {}
	local _paused = {}
	local BREAKER_THRESHOLD = 5
	local BREAKER_COOLDOWN = 10.0

	local function _getMetric(name)
		local m = _metrics[name]
		if not m then
			m = {
				runs = 0,
				errors = 0,
				consecutiveErrors = 0,
				lastError = nil,
				lastErrorAt = 0,
				lastMs = 0,
				maxMs = 0,
				openUntil = 0,
			}
			_metrics[name] = m
		end
		return m
	end

	Kernel.Scheduler = {
		isPaused = function(name)
			if _paused[name] then return true end
			local m = _metrics[name]
			if m and m.openUntil > os.clock() then
				return true
			end
			return false
		end,
		setPaused = function(name, paused)
			_paused[name] = paused and true or nil
			Kernel.EventBus.emit("scheduler:pause", name, _paused[name] == true)
		end,
		resetBreaker = function(name)
			if name then
				local m = _metrics[name]
				if m then
					m.consecutiveErrors = 0
					m.openUntil = 0
				end
			else
				for _, m in _metrics do
					m.consecutiveErrors = 0
					m.openUntil = 0
				end
			end
		end,
		run = function(name, fn, ctx)
			if Kernel.Scheduler.isPaused(name) then
				return true, false
			end
			local m = _getMetric(name)
			local t0 = os.clock()
			local ok, result = pcall(fn, ctx)
			local elapsedMs = (os.clock() - t0) * 1000
			m.runs += 1
			m.lastMs = elapsedMs
			if elapsedMs > m.maxMs then m.maxMs = elapsedMs end
			if ok then
				if m.consecutiveErrors > 0 then
					m.consecutiveErrors = 0
					m.openUntil = 0
				end
				return true, result
			end
			m.errors += 1
			m.consecutiveErrors += 1
			m.lastError = tostring(result)
			m.lastErrorAt = os.clock()
			if m.consecutiveErrors >= BREAKER_THRESHOLD then
				m.openUntil = os.clock() + BREAKER_COOLDOWN
				Kernel.EventBus.emit("scheduler:breaker", name, m.consecutiveErrors, m.lastError)
			end
			Kernel.EventBus.emit("scheduler:error", name, m.lastError, m.consecutiveErrors)
			return false, result
		end,
		getMetrics = function(name)
			return name and _metrics[name] or _metrics
		end,
		getHealthReport = function()
			local nowClk = os.clock()
			local report = {
				active = Kernel.ACTIVE,
				version = Kernel.VERSION,
				uptimeSec = nowClk - Kernel.BOOT_AT,
				totalRuns = 0,
				totalErrors = 0,
				openBreakers = {},
				slowest = {},
				tickBus = Kernel.TickBus.stats(),
				worldCache = Kernel.WorldCache.stats(),
			}
			for name, m in _metrics do
				report.totalRuns += m.runs
				report.totalErrors += m.errors
				if m.openUntil > nowClk then
					report.openBreakers[#report.openBreakers + 1] = name
				end
				if m.maxMs > 50 then
					report.slowest[#report.slowest + 1] = {name = name, maxMs = m.maxMs, errors = m.errors}
				end
			end
			table.sort(report.slowest, function(a, b) return a.maxMs > b.maxMs end)
			return report
		end,
	}

	-- 10. Theme: Authentic Atlas v1.3.0 Design Tokens (from atas3.luau a.V)
	Kernel.Theme = {
		bgShell     = Color3.fromRGB(21, 22, 23),   -- BackgroundColor (#151617)
		bgModal     = Color3.fromRGB(27, 27, 29),   -- ModalBackgroundColor (#1B1B1D)
		bgSidebar   = Color3.fromRGB(30, 30, 30),   -- TabsBackColor (#1E1E1E)
		bgModalBar  = Color3.fromRGB(33, 33, 33),   -- ModalTabsBackColor (#212121)
		bgCard      = Color3.fromRGB(42, 42, 42),   -- FolderColor (#2A2A2A)
		bgCardHdr   = Color3.fromRGB(33, 33, 33),   -- ModalTabsBackColor (#212121)
		bgControl   = Color3.fromRGB(52, 53, 56),   -- ObjectColor (#343538)
		bgHover     = Color3.fromRGB(65, 67, 71),   -- ObjectLightColor (#414347)
		border      = Color3.fromRGB(65, 67, 71),   -- ObjectLightColor (#414347)
		borderSoft  = Color3.fromRGB(52, 53, 56),   -- ObjectColor (#343538)
		textPrimary = Color3.fromRGB(237, 237, 237),-- Bright primary text (#EDEDED)
		textMuted   = Color3.fromRGB(200, 200, 200),-- Standard label text (#C8C8C8)
		textDim     = Color3.fromRGB(165, 165, 165),-- Muted/secondary text (#A5A5A5)
		accent      = Color3.fromRGB(41, 74, 122),  -- MainColor (#294A7A)
		success     = Color3.fromRGB(94, 196, 139), -- Status green (1.3)
		warning     = Color3.fromRGB(240, 177, 79), -- Status amber (1.3)
		danger      = Color3.fromRGB(234, 107, 112),-- Status red (1.3)
		cornerPx    = 4,
	}

	-- 11. Registry: module metadata registry
	Kernel.registerModule = function(id, domain, exports)
		if not Kernel.Modules[id] then
			Kernel.ModuleOrder[#Kernel.ModuleOrder + 1] = id
		end
		Kernel.Modules[id] = {
			id = id,
			domain = domain,
			exports = exports,
			loadedAt = os.clock(),
		}
		return exports
	end

	Kernel.shutdown = function(reason)
		Kernel.Lifecycle.shutdown(reason)
	end

	_G.AtlasV2 = Kernel
	Kernel.EventBus.emit("kernel:ready", Kernel.VERSION)
	return Kernel
end)()
