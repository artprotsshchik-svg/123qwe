-- [AtlasV2 Module] 05_ui/10_tab_rbc.luau
-- Domain: ui | Orig Lines: 74379-75000 | Robo Bear Challenge tab
local rbc = {}
t8.rbc = rbc
local amulet2
do
	local rbc2, v4837 = v3815("RBC", "rbxassetid://11804999942", true)
	amulet2 = t12.amulet
	local rbc3 = t12.rbc
	local function v4839()
		t10.rbc(rbc3.enabled)
		t10.rbcmobs(rbc3.enabled)
		t1:Cancel("rbc", rbc3.enabled, t1.task1, "cancelled", true)
	end
	local function v4840()
		v4839()
		t3.rbcstart()
	end
	local roboBearChallenge = v3816("Robo Bear Challenge", rbc2)
	local now2
	rbc.enabled = v3818("Auto RBC", roboBearChallenge, function(p769)
		if p769 and (not now2 or os.clock()- now2 > 4) then
			local v4843 = true
			if t12.rbc.materials and t12.rbc.materials2 then
				for _, v in t12.rbc.materials2 do
					for k, v2 in v do
						if string.find(k, "Drive", 1, true) and v2[1] then
							v4843 = false
							break
						end
					end
					if not v4843 then
						break
					end
				end
			end
			if v4843 then
				now2 = os.clock()
				t5.ToggleSwitch(rbc.enabled, false)
				u43("Auto RBC", "Warning: No drives enabled\nin auto materials")
				return
			end
		end
		v4840()
	end, rbc3, "enabled")
	rbc.preset = v3820("Preset", roboBearChallenge, {
		"Blue",
		"Red",
		"White"
	}, nil, nil, rbc3, "preset")
	rbc.buydrives = v3820("Drives To Buy", roboBearChallenge, {
		"Blue",
		"Red",
		"White",
		"Glitched"
	}, nil, nil, rbc3, "buydrives", {
		Multiple = true,
		Drives = true
	})
	rbc.quitround = v3818("Quit When Reached Round", roboBearChallenge, v4839, rbc3, "quitround")
	rbc.disableround = v3818("Disable RBC When Reached Round", roboBearChallenge, v4840, rbc3, "disableround", {
		Tooltip = "This is useful for when you want to do\nthe next round manually"
	})
	rbc.minround = v3821("Minimum Round", roboBearChallenge, v4840, 4, 25, rbc3, "minround", {
		Left = true
	})
	rbc.buypass = v3818("Auto Buy Robo Pass", roboBearChallenge, v4840, rbc3, "buypass")
	rbc.passcooldown = v3821("Purchase Cooldown (mins)", roboBearChallenge, v4840, 0, 120, rbc3, "passcooldown", {
		Left = true
	})
	rbc.precise = v3818("Maintain 10x Precision", roboBearChallenge, v4840, rbc3, "precise", {
		Remote = true
	})
	rbc.precisemin = v3821("Minimum Round", roboBearChallenge, v4840, 1, 15, rbc3, "precisemin", {
		Left = true
	})
	rbc.rerollbees = v3818("Reroll Bees For Digital", roboBearChallenge, nil, rbc3, "rerollbees")
	rbc.rerollbeesmax = v3821("Maximum Rerolls", roboBearChallenge, nil, 0, 5, rbc3, "rerollbeesmax", {
		Left = true
	})
	rbc.goldcog = v3818("Kill Gold Cogmowers", roboBearChallenge, v4839, rbc3, "goldcog")
	rbc.goldcogmax = v3821("Maximum Round", roboBearChallenge, v4839, 1, 22, rbc3, "goldcogmax", {
		Left = true
	})
	if rbc3.goldcogAlert == nil then rbc3.goldcogAlert = false end
	do
		local _GC_CARD_W = 264
		local _GC_HDR_H = 24
		local _GC_ROW_H = 40
		local _GC_ROW_GAP = 2
		local _GC_PAD_B = 4
		local _GC_MAX_ROWS = 5
		local _gcGui, _gcCard, _gcList = nil, nil, nil
		local _gcRowPool = {}
		local _gcActive = {}
		local _gcDismissed = {}
		local _gcDragConns = {}
		local _gcDragging = false
		local _gcCustomPos = nil

		-- Clean up previous instance on reload
		pcall(function()
			local prevP = gethui and gethui() or v13("CoreGui")
			local old = prevP and prevP:FindFirstChild("AtlasGoldCogAlertGui")
			if old then old:Destroy() end
		end)

		local function _gcGuiParent()
			return gethui and gethui() or v13("CoreGui")
		end
		local function _gcViewport(sg)
			local cam = workspace.CurrentCamera
			if cam and cam.ViewportSize and cam.ViewportSize.X > 0 then
				return cam.ViewportSize
			end
			if sg and sg.AbsoluteSize and sg.AbsoluteSize.X > 0 then
				return sg.AbsoluteSize
			end
			return Vector2.new(1280, 720)
		end
		local function _gcClampPos(x, y, w, h, sg)
			local vp = _gcViewport(sg)
			return math.clamp(math.floor(x), 8, math.max(8, math.floor(vp.X - w - 8))),
			       math.clamp(math.floor(y), 8, math.max(8, math.floor(vp.Y - h - 8)))
		end
		local function _gcClearDrag()
			for _, c in ipairs(_gcDragConns) do
				pcall(function() c:Disconnect() end)
			end
			table.clear(_gcDragConns)
			_gcDragging = false
		end
		if _AtlasCore and _AtlasCore.RegisterCleanup then
			_AtlasCore.RegisterCleanup(function()
				_gcClearDrag()
				table.clear(_gcRowPool)
				table.clear(_gcActive)
				table.clear(_gcDismissed)
				if _gcGui then
					pcall(function() _gcGui:Destroy() end)
					_gcGui, _gcCard, _gcList = nil, nil, nil
				end
			end)
		end
		local function _gcHide()
			if _gcCard and _gcCard.Parent then
				_gcCard.Visible = false
			end
		end
		local function _gcAttachDrag(sg, card, handles)
			_gcClearDrag()
			local dragStart, startPos, dragInput = nil, nil, nil
			for _, h in ipairs(handles) do
				if h then
					table.insert(_gcDragConns, h.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							_gcDragging = true
							dragStart = inp.Position
							startPos = card.Position
							dragInput = inp
						end
					end))
				end
			end
			table.insert(_gcDragConns, UserInputService.InputChanged:Connect(function(inp)
				if not _gcDragging or not dragStart or not startPos then return end
				if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
					local d = inp.Position - dragStart
					local nx, ny = _gcClampPos(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y, card.AbsoluteSize.X, card.AbsoluteSize.Y, sg)
					card.Position = UDim2.fromOffset(nx, ny)
					_gcCustomPos = Vector2.new(nx, ny)
				end
			end))
			table.insert(_gcDragConns, UserInputService.InputEnded:Connect(function(inp)
				if inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					_gcDragging = false
					dragInput = nil
				end
			end))
		end
		local function _gcResolvePosAndField(ent, model)
			local pos = nil
			if type(ent) == "table" and ent.Pos then
				pos = ent.Pos
			elseif typeof(model) == "Instance" then
				local okP, pv = pcall(function() return model:GetPivot().Position end)
				if okP and pv then pos = pv end
			end
			local field = nil
			if pos and v67 then
				local okF, f = pcall(v67, pos)
				if okF and type(f) == "string" and f ~= "" then
					field = f
				end
			end
			return pos, field or "Unknown"
		end
		local function _gcScanLive()
			local aliveKeys = {}
			-- 1) Existing tracked t18.goldcog table
			if t18 and type(t18.goldcog) == "table" then
				for id, ent in t18.goldcog do
					local key = "id:" .. tostring(id)
					aliveKeys[key] = true
					local pos, field = _gcResolvePosAndField(ent, nil)
					local prev = _gcActive[key]
					if not prev then
						_gcActive[key] = { key = key, id = id, pos = pos, field = field, seenAt = os.clock() }
					else
						if pos then prev.pos = pos end
						if field and field ~= "Unknown" then prev.field = field end
					end
				end
			end
			-- 2) Fallback scan of LocalCogmowers upvalue (works even before RBC hook starts)
			pcall(function()
				local lcm = ReplicatedStorage:FindFirstChild("LocalAnimation") and ReplicatedStorage.LocalAnimation:FindFirstChild("LocalCogmowers")
				if not lcm then return end
				local mod = _AtlasCore.SafeRequire(lcm)
				if not (mod and mod.Init) then return end
				local okU, list = pcall(getupvalue, mod.Init, 1)
				if not (okU and type(list) == "table") then return end
				for _, entry in ipairs(list) do
					local mdl = entry and entry.Model
					local ent = entry and entry.Entity
					local nm = mdl and mdl.Name or ""
					if nm ~= "" and string.find(nm, "Gold", 1, true) and string.find(nm, "Cogmower", 1, true) then
						local id = (ent and ent.ID) or mdl
						local key = "id:" .. tostring(id)
						aliveKeys[key] = true
						local pos, field = _gcResolvePosAndField(ent, mdl)
						local prev = _gcActive[key]
						if not prev then
							_gcActive[key] = { key = key, id = id, pos = pos, field = field, seenAt = os.clock() }
						else
							if pos then prev.pos = pos end
							if field and field ~= "Unknown" then prev.field = field end
						end
					end
				end
			end)
			for key in _gcActive do
				if not aliveKeys[key] then
					_gcActive[key] = nil
					_gcDismissed[key] = nil
				end
			end
		end
		local _spawnAlertsActive = {}
		local _spawnAlertSeq = 0
		local _GC_GOLD_COLOR = Color3.fromRGB(246, 206, 92)
		local _gcRail = nil
		local _gcTitle = nil
		local function _gcPruneSpawnAlerts(nowTs)
			for k, info in _spawnAlertsActive do
				if info.inst and typeof(info.inst) == "Instance" and not info.inst.Parent then
					_spawnAlertsActive[k] = nil
				elseif not info.sticky and info.expiresAt and nowTs >= info.expiresAt then
					_spawnAlertsActive[k] = nil
				end
			end
		end
		local function _gcSyncUI()
			local masterOn = (t12 and t12.misc and t12.misc.spawnAlerts ~= false)
			local gcOn = masterOn and (t12 and t12.rbc and t12.rbc.goldcogAlert == true)
			if not masterOn then
				_gcHide()
				return
			end
			local nowTs = os.clock()
			_gcPruneSpawnAlerts(nowTs)
			local visible = {}
			if gcOn then
				for key, info in _gcActive do
					if not _gcDismissed[key] then
						table.insert(visible, {
							key = key,
							subtitle = "Заспавнился Golden Cog",
							field = tostring(info.field or "Unknown"),
							color = _GC_GOLD_COLOR,
							seenAt = info.seenAt or 0,
							isLive = true,
						})
					end
				end
			end
			for key, info in _spawnAlertsActive do
				table.insert(visible, info)
			end
			table.sort(visible, function(a, b) return (a.seenAt or 0) > (b.seenAt or 0) end)
			if #visible == 0 then
				_gcHide()
				return
			end
			local topAccent = visible[1].color or _GC_GOLD_COLOR
			local shown = math.min(#visible, _GC_MAX_ROWS)
			local listH = shown * _GC_ROW_H + math.max(0, shown - 1) * _GC_ROW_GAP
			local totalH = #visible * _GC_ROW_H + math.max(0, #visible - 1) * _GC_ROW_GAP
			local cardH = _GC_HDR_H + listH + _GC_PAD_B
			pcall(function()
				if not (_gcGui and _gcGui.Parent and _gcCard and _gcList) then
					_gcClearDrag()
					table.clear(_gcRowPool)
					local parent = _gcGuiParent()
					if not parent then return end
					local sg = instanceNew("ScreenGui")
					sg.Name = "AtlasGoldCogAlertGui"
					sg.ResetOnSpawn = false
					sg.DisplayOrder = 955
					sg.IgnoreGuiInset = true
					sg.Parent = parent
					_gcGui = sg

					local vp = _gcViewport(sg)
					local sx = _gcCustomPos and _gcCustomPos.X or math.floor((vp.X - _GC_CARD_W) * 0.5)
					local sy = _gcCustomPos and _gcCustomPos.Y or 140
					sx, sy = _gcClampPos(sx, sy, _GC_CARD_W, cardH, sg)

					local card = instanceNew("Frame")
					card.Name = "GoldCogCard"
					card.AnchorPoint = Vector2.new(0, 0)
					card.Position = UDim2.fromOffset(sx, sy)
					card.Size = UDim2.fromOffset(_GC_CARD_W, cardH)
					card.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
					card.BorderSizePixel = 0
					card.ClipsDescendants = true
					card.Active = true
					card.Parent = sg
					_gcCard = card
					local cc = instanceNew("UICorner"); cc.CornerRadius = UDim.new(0, 6); cc.Parent = card
					local cs = instanceNew("UIStroke"); cs.Color = Color3.fromRGB(65, 67, 71); cs.Transparency = 0.36; cs.Thickness = 1; cs.Parent = card

					local rail = instanceNew("Frame")
					rail.BackgroundColor3 = topAccent
					rail.BorderSizePixel = 0
					rail.Size = UDim2.new(1, 0, 0, 2)
					rail.ZIndex = 3
					rail.Parent = card
					_gcRail = rail

					local hdr = instanceNew("Frame")
					hdr.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
					hdr.BorderSizePixel = 0
					hdr.Size = UDim2.new(1, 0, 0, _GC_HDR_H)
					hdr.Active = true
					hdr.Parent = card

					local hdrSep = instanceNew("Frame")
					hdrSep.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
					hdrSep.BackgroundTransparency = 0.45
					hdrSep.BorderSizePixel = 0
					hdrSep.Position = UDim2.new(0, 0, 1, -1)
					hdrSep.Size = UDim2.new(1, 0, 0, 1)
					hdrSep.Parent = hdr

					local title = instanceNew("TextLabel")
					title.BackgroundTransparency = 1
					title.Position = UDim2.fromOffset(8, 1)
					title.Size = UDim2.new(1, -34, 1, -1)
					title.Font = Enum.Font.GothamBold
					title.TextSize = 12
					title.TextXAlignment = Enum.TextXAlignment.Left
					title.TextColor3 = topAccent
					title.Text = "Spawn Alerts"
					title.Parent = hdr
					_gcTitle = title

					local closeBtn = instanceNew("TextButton")
					closeBtn.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
					closeBtn.BackgroundTransparency = 1
					closeBtn.BorderSizePixel = 0
					closeBtn.Position = UDim2.new(1, -22, 0, 2)
					closeBtn.Size = UDim2.fromOffset(20, 20)
					closeBtn.Font = Enum.Font.GothamMedium
					closeBtn.TextSize = 14
					closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
					closeBtn.Text = "×"
					closeBtn.ZIndex = 4
					closeBtn.AutoButtonColor = false
					closeBtn.Parent = hdr
					closeBtn.MouseEnter:Connect(function()
						closeBtn.BackgroundTransparency = 0
						closeBtn.TextColor3 = Color3.fromRGB(250, 244, 240)
					end)
					closeBtn.MouseLeave:Connect(function()
						closeBtn.BackgroundTransparency = 1
						closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
					end)
					closeBtn.Activated:Connect(function()
						for k in _gcActive do _gcDismissed[k] = true end
						table.clear(_spawnAlertsActive)
						_gcHide()
					end)

					local listFrm = instanceNew("ScrollingFrame")
					listFrm.BackgroundTransparency = 1
					listFrm.BorderSizePixel = 0
					listFrm.Position = UDim2.fromOffset(0, _GC_HDR_H)
					listFrm.Size = UDim2.new(1, 0, 0, listH)
					listFrm.ScrollBarThickness = 2
					listFrm.ScrollBarImageColor3 = Color3.fromRGB(65, 67, 71)
					listFrm.ScrollBarImageTransparency = 0.25
					listFrm.CanvasSize = UDim2.fromOffset(0, totalH)
					listFrm.ScrollingDirection = Enum.ScrollingDirection.Y
					listFrm.ScrollingEnabled = (#visible > _GC_MAX_ROWS)
					listFrm.Active = (#visible > _GC_MAX_ROWS)
					listFrm.Parent = card
					_gcList = listFrm

					_gcAttachDrag(sg, card, {hdr, card})
				else
					_gcCard.Visible = true
					_gcCard.Size = UDim2.fromOffset(_GC_CARD_W, cardH)
					_gcList.Size = UDim2.new(1, 0, 0, listH)
					_gcList.CanvasSize = UDim2.fromOffset(0, totalH)
					_gcList.ScrollingEnabled = (#visible > _GC_MAX_ROWS)
					_gcList.Active = (#visible > _GC_MAX_ROWS)
					if _gcRail and _gcRail.Parent then _gcRail.BackgroundColor3 = topAccent end
					if _gcTitle and _gcTitle.Parent then _gcTitle.TextColor3 = topAccent end
					if not _gcDragging then
						local cx, cy = _gcClampPos(_gcCard.Position.X.Offset, _gcCard.Position.Y.Offset, _GC_CARD_W, cardH, _gcGui)
						if cx ~= _gcCard.Position.X.Offset or cy ~= _gcCard.Position.Y.Offset then
							_gcCard.Position = UDim2.fromOffset(cx, cy)
							if _gcCustomPos then _gcCustomPos = Vector2.new(cx, cy) end
						end
					end
				end

				local seen = {}
				for idx, info in ipairs(visible) do
					seen[info.key] = true
					local row = _gcRowPool[info.key]
					local yPos = (idx - 1) * (_GC_ROW_H + _GC_ROW_GAP)
					if not (row and row.frame and row.frame.Parent) then
						local rf = instanceNew("Frame")
						rf.BackgroundTransparency = 1
						rf.BorderSizePixel = 0
						rf.Position = UDim2.fromOffset(0, yPos)
						rf.Size = UDim2.new(1, 0, 0, _GC_ROW_H)
						rf.Parent = _gcList

						local div = instanceNew("Frame")
						div.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
						div.BackgroundTransparency = 0.72
						div.BorderSizePixel = 0
						div.Position = UDim2.fromOffset(8, 0)
						div.Size = UDim2.new(1, -16, 0, 1)
						div.Parent = rf

						local icon = instanceNew("ImageLabel")
						icon.BackgroundTransparency = 1
						icon.Position = UDim2.fromOffset(8, 9)
						icon.Size = UDim2.fromOffset(22, 22)
						icon.ScaleType = Enum.ScaleType.Fit
						icon.Parent = rf

						local line1 = instanceNew("TextLabel")
						line1.BackgroundTransparency = 1
						line1.Position = UDim2.fromOffset(36, 5)
						line1.Size = UDim2.new(1, -44, 0, 14)
						line1.Font = Enum.Font.GothamMedium
						line1.TextSize = 11
						line1.TextXAlignment = Enum.TextXAlignment.Left
						line1.TextTruncate = Enum.TextTruncate.AtEnd
						line1.TextColor3 = info.color or _GC_GOLD_COLOR
						line1.Text = tostring(info.subtitle or "Alert")
						line1.Parent = rf

						local line2 = instanceNew("TextLabel")
						line2.BackgroundTransparency = 1
						line2.Position = UDim2.fromOffset(36, 20)
						line2.Size = UDim2.new(1, -44, 0, 15)
						line2.Font = Enum.Font.GothamBold
						line2.TextSize = 12
						line2.TextXAlignment = Enum.TextXAlignment.Left
						line2.TextTruncate = Enum.TextTruncate.AtEnd
						line2.TextColor3 = Color3.fromRGB(237, 237, 237)
						line2.Parent = rf

						row = { frame = rf, div = div, icon = icon, line1 = line1, line2 = line2 }
						_gcRowPool[info.key] = row
					else
						row.frame.Position = UDim2.fromOffset(0, yPos)
						row.line1.TextColor3 = info.color or _GC_GOLD_COLOR
						row.line1.Text = tostring(info.subtitle or "Alert")
					end
					if row.div then row.div.Visible = (idx > 1) end
					local fName = tostring(info.field or "Unknown")
					local fIcon = t211 and t211[fName] or ""
					row.icon.Image = fIcon
					row.icon.Visible = (fIcon ~= "")
					row.line2.Text = fName
				end
				for k, row in _gcRowPool do
					if not seen[k] then
						if row and row.frame and row.frame.Parent then
							row.frame:Destroy()
						end
						_gcRowPool[k] = nil
					end
				end
			end)
		end

		_G._AtlasPushUnifiedAlert = function(kind, subtitle, fieldName, accentColor, ttlSec, liveInst)
			if not (t12 and t12.misc and t12.misc.spawnAlerts ~= false) then return end
			local nowTs = os.clock()
			_gcPruneSpawnAlerts(nowTs)
			_spawnAlertSeq += 1
			local fStr = tostring(fieldName or "Unknown Field")
			local subStr = tostring(subtitle or kind or "Alert")
			local effTtl = tonumber(ttlSec)
			local isSticky = (effTtl ~= nil and effTtl <= 0)
			local hasInst = (typeof(liveInst) == "Instance" and liveInst.Parent ~= nil)
			local key = "sp:" .. tostring(kind or "alert") .. ":" .. fStr .. ":" .. tostring(_spawnAlertSeq)
			-- Dedupe: match exact live instance when provided, otherwise match subtitle+field
			for existingKey, existing in _spawnAlertsActive do
				if (hasInst and existing.inst == liveInst) or (not hasInst and existing.subtitle == subStr and existing.field == fStr) then
					existing.seenAt = nowTs
					if isSticky then
						existing.sticky = true
						existing.expiresAt = nil
					elseif not existing.sticky then
						existing.expiresAt = nowTs + (effTtl or 25)
					end
					if hasInst then existing.inst = liveInst end
					pcall(_gcSyncUI)
					return
				end
			end
			-- Keep transient alerts bounded to 10 without ever evicting sticky (Epic+) alerts
			local transCount = 0
			local oldestKey, oldestTs = nil, math.huge
			for ek, ev in _spawnAlertsActive do
				if not ev.sticky then
					transCount += 1
					if (ev.seenAt or 0) < oldestTs then
						oldestTs = ev.seenAt or 0
						oldestKey = ek
					end
				end
			end
			if not isSticky and transCount >= 10 and oldestKey then
				_spawnAlertsActive[oldestKey] = nil
			end
			_spawnAlertsActive[key] = {
				key = key,
				subtitle = subStr,
				field = fStr,
				color = accentColor or _GC_GOLD_COLOR,
				seenAt = nowTs,
				expiresAt = isSticky and nil or (nowTs + (effTtl or 25)),
				sticky = isSticky,
				inst = hasInst and liveInst or nil,
				isLive = isSticky,
			}
			pcall(_gcSyncUI)
		end

		_G._AtlasRemoveAlertByInst = function(inst)
			if typeof(inst) ~= "Instance" then return end
			local changed = false
			for k, info in _spawnAlertsActive do
				if info.inst == inst then
					_spawnAlertsActive[k] = nil
					changed = true
				end
			end
			if changed then
				pcall(_gcSyncUI)
			end
		end

		_G._AtlasRefreshAlertUI = function(clearDismissed)
			if clearDismissed then
				table.clear(_gcDismissed)
			end
			if t12 and t12.misc and t12.misc.spawnAlerts == false then
				table.clear(_spawnAlertsActive)
				_gcHide()
				return
			end
			if t12 and t12.rbc and t12.rbc.goldcogAlert then
				pcall(_gcScanLive)
			end
			pcall(_gcSyncUI)
		end

		_G._AtlasOnGoldCogSpawn = function(id, ent)
			local key = "id:" .. tostring(id)
			local pos, field = _gcResolvePosAndField(ent, nil)
			_gcDismissed[key] = nil
			_gcActive[key] = { key = key, id = id, pos = pos, field = field, seenAt = os.clock() }
			pcall(_gcSyncUI)
		end
		_G._AtlasOnGoldCogDestroy = function(id)
			local key = "id:" .. tostring(id)
			_gcActive[key] = nil
			_gcDismissed[key] = nil
			pcall(_gcSyncUI)
		end

		t9:Add("goldCogAlertUI", function()
			while true do
				if not (_AtlasCore and _AtlasCore.Active and ScreenGui and ScreenGui.Parent) then
					break
				end
				if t12 and t12.misc and t12.misc.spawnAlerts ~= false then
					if t12.misc.alertPuffshroom ~= false and t10 and not t10:Get("puffshrooms") and t3 and t3.puffshrooms then
						pcall(t3.puffshrooms)
					end
					if t12.rbc and t12.rbc.goldcogAlert then
						pcall(_gcScanLive)
					end
					pcall(_gcSyncUI)
				else
					_gcHide()
				end
				task.wait(0.45)
			end
		end)
	end
	rbc.materials = v3818("Auto Use Materials", roboBearChallenge, nil, rbc3, "materials")
	rbc.materials2 = v3823("Configure Materials", "RBC Materials", roboBearChallenge, rbc3, "materials2")
	rbc.beepriority = v3823("Configure Bee Priority", "RBC Bee Priority", roboBearChallenge, rbc3, "beepriority")
	t5.ToggleFolder(roboBearChallenge, true)
	local Toys2 = v3816("Toys", rbc2)
	rbc.boosters = v3818("Auto Boosters", Toys2, nil, rbc3, "boosters")
	rbc.boostersrbc = v3818("Only Use Boosters During RBC", Toys2, nil, rbc3, "boostersrbc", {
		Icon = "rbxassetid://10709812485"
	})
	rbc.boostersround = v3821("Minimum Round", Toys2, nil, 1, 25, rbc3, "boostersround", {
		Left = true
	})
	rbc.stacker = v3818("Auto Sticker Stacker", Toys2, v4839, rbc3, "stacker")
	rbc.stackerrbc = v3818("Only Use Stacker During RBC", Toys2, v4839, rbc3, "stackerrbc", {
		Icon = "rbxassetid://10709812485"
	})
	rbc.stackerround = v3821("Minimum Round", Toys2, v4839, 1, 25, rbc3, "stackerround", {
		Left = true
	})
	if v98 then
		t5.ToggleFolder(Toys2, true)
	end
	local questSettings = v3816("Quest Settings", rbc2, v4837, true)
	rbc.bestbluefield = v3820("Best Blue Field", questSettings, t18.bluefields, nil, v4839, rbc3, "bestbluefield", {
		Field = true,
		Width = 250
	})
	rbc.bestredfield = v3820("Best Red Field", questSettings, t18.redfields, nil, v4839, rbc3, "bestredfield", {
		Field = true,
		Width = 250
	})
	rbc.bestwhitefield = v3820("Best White Field", questSettings, t18.whitefields, nil, v4839, rbc3, "bestwhitefield", {
		Field = true,
		Width = 250
	})
	rbc.goomethod = v3820("Goo Method", questSettings, {
		"Passive",
		"Gumdrops"
	}, nil, nil, rbc3, "goomethod")
	rbc.homepage = v3818("Auto Homepage", questSettings, v4839, rbc3, "homepage")
	rbc.homepagemin = v3821("Minimum Level", questSettings, v4839, 1, 10, rbc3, "homepagemin", {
		Left = true
	})
	rbc.highestcog = v3818("Choose Highest Cog Quest", questSettings, nil, rbc3, "highestcog")
	rbc.cogconvert = v3818("Allow Convert Quests", questSettings, nil, rbc3, "cogconvert", {
		Icon = "rbxassetid://10709812485"
	})
	rbc.highestcogmax = v3821("Maximum Round For Cog Quest", questSettings, nil, 1, 15, rbc3, "highestcogmax", {
		Left = true
	})
	rbc.rerollquests = v3818("Reroll If Hive Color Not Met", questSettings, nil, rbc3, "rerollquests")
	rbc.rerollquestsmin = v3821("Minimum Round For Reroll", questSettings, nil, 4, 25, rbc3, "rerollquestsmin", {
		Left = true
	})
	if v98 then
		t5.ToggleFolder(questSettings, true)
	end
	local upgradeSettings = v3816("Upgrade Settings", rbc2, v4837)
	rbc.cogupgrades = v3818("Buy Cog Upgrades", upgradeSettings, nil, rbc3, "cogupgrades")
	rbc.rerollupgrades = v3818("Reroll After Buying", upgradeSettings, nil, rbc3, "rerollupgrades")
	rbc.rerollupgradesmax = v3821("Maximum Rerolls", upgradeSettings, nil, 0, 5, rbc3, "rerollupgradesmax", {
		Left = true
	})
	rbc.upgrades = v3818("Buy Custom Upgrades", upgradeSettings, nil, rbc3, "upgrades")
	v3823("Configure Upgrades", "RBC Upgrades", upgradeSettings, rbc3, "upgrades2")
	if v98 then
		t5.ToggleFolder(upgradeSettings, true)
	end
	local equipmentSettings = v3816("Equipment Settings", rbc2, v4837)
	rbc.mask = v3818("Auto Equip Mask", equipmentSettings, v4839, rbc3, "mask")
	rbc.maskmin = v3821("Minimum Round", equipmentSettings, v4839, 4, 25, rbc3, "maskmin", {
		Left = true
	})
	local t306 = {
		"Diamond Mask",
		"Bubble Mask",
		"Demon Mask",
		"Fire Mask",
		"Gummy Mask",
		"Honey Mask"
	}
	local t307 = {
		"Dark Scythe",
		"Gummyballer",
		"Tide Popper",
		"Petal Wand"
	}
	rbc.bluemask = v3820("Best Blue Mask", equipmentSettings, t306, nil, v4839, rbc3, "bluemask", {
		Width = 250
	})
	rbc.redmask = v3820("Best Red Mask", equipmentSettings, t306, nil, v4839, rbc3, "redmask", {
		Width = 250
	})
	rbc.whitemask = v3820("Best White Mask", equipmentSettings, t306, nil, v4839, rbc3, "whitemask", {
		Width = 250
	})
	rbc.tool = v3818("Auto Equip Tool", equipmentSettings, v4839, rbc3, "tool")
	rbc.toolmin = v3821("Minimum Round", equipmentSettings, v4839, 4, 25, rbc3, "toolmin", {
		Left = true
	})
	rbc.bluetool = v3820("Best Blue Tool", equipmentSettings, t307, nil, v4839, rbc3, "bluetool", {
		Width = 250
	})
	rbc.redtool = v3820("Best Red Tool", equipmentSettings, t307, nil, v4839, rbc3, "redtool", {
		Width = 250
	})
	rbc.whitetool = v3820("Best White Tool", equipmentSettings, t307, nil, v4839, rbc3, "whitetool", {
		Width = 250
	})
	if v98 then
		t5.ToggleFolder(equipmentSettings, true)
	end
	local amuletSettings = v3816("Amulet Settings", rbc2, v4837)
	rbc.amulet = v3818("Auto Cog Amulet", amuletSettings, nil, amulet2, "cog")
	rbc.amuletold = v3818("Auto Keep Old", amuletSettings, nil, amulet2, "cogold")
	v3823("Configure Amulet", "Cog Amulet", amuletSettings, amulet2, "cog2")
	if v98 then
		t5.ToggleFolder(amuletSettings, true)
	end
end
