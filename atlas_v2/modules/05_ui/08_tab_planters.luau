-- [AtlasV2 Module] 05_ui/08_tab_planters.luau
-- Domain: ui | Orig Lines: 68205-69953 | Planters, Nectar Status, Cycles & Monthly Rewards
do
	local planters = {}
	t8.planters = planters
	local Planters, v4618 = v3815("Planters", "rbxassetid://8310373847", true)
	local planters2 = t12.planters
	local Planters2 = v3816("Planters", Planters)
	planters.enabled = v3818("Auto Planters", Planters2, t3.planters, planters2, "enabled")
	planters.method = v3820("Method", Planters2, {
		"Manual",
		"Nectar",
		"Cycles"
	}, nil, function(p727)
		if p727 == "Manual" then
			for i_ = 1, 5 do
				planters.cycles[i_].Instance.Visible = false
			end
			for i_ = 1, 3 do
				planters.manual[i_].Instance.Visible = true
			end
			planters.nectar.folder.Instance.Visible = false
		elseif p727 == "Nectar" then
			for i_ = 1, 5 do
				planters.cycles[i_].Instance.Visible = false
			end
			for i_ = 1, 3 do
				planters.manual[i_].Instance.Visible = false
			end
			planters.nectar.folder.Instance.Visible = true
		elseif p727 == "Cycles" then
			for i_ = 1, 5 do
				planters.cycles[i_].Instance.Visible = true
			end
			for i_ = 1, 3 do
				planters.manual[i_].Instance.Visible = false
			end
			planters.nectar.folder.Instance.Visible = false
		end
		t3.planters()
	end, planters2, "method", {
		Width = 250
	})
	t5.ToggleFolder(Planters2, true)
	local planterTimers = v3816("Planter Timers", Planters, v4618)
	local _activeTaskBanner = instanceNew("TextLabel")
	_activeTaskBanner.Size = UDim2.new(1, -2, 0, 22)
	_activeTaskBanner.BackgroundColor3 = Color3.fromRGB(24, 30, 42)
	_activeTaskBanner.BorderSizePixel = 0
	_activeTaskBanner.Font = Enum.Font.GothamBold
	_activeTaskBanner.TextSize = 10
	_activeTaskBanner.TextXAlignment = Enum.TextXAlignment.Left
	_activeTaskBanner.TextTruncate = Enum.TextTruncate.AtEnd
	_activeTaskBanner.TextColor3 = Color3.fromRGB(168, 190, 218)
	_activeTaskBanner.Text = "  Task: Idle"
	_activeTaskBanner.Parent = planterTimers.Box
	local _atbCorner = instanceNew("UICorner")
	_atbCorner.CornerRadius = UDim.new(0, 5)
	_atbCorner.Parent = _activeTaskBanner
	local _nectarMeta = {
		{name = "Comforting", key = "comforting", icon = "rbxassetid://8137322789", color = Color3.fromRGB(180, 225, 255)},
		{name = "Motivating", key = "motivating", icon = "rbxassetid://8137317537", color = Color3.fromRGB(210, 178, 255)},
		{name = "Satisfying", key = "satisfying", icon = "rbxassetid://8137320184", color = Color3.fromRGB(255, 217, 238)},
		{name = "Refreshing", key = "refreshing", icon = "rbxassetid://8137318809", color = Color3.fromRGB(172, 255, 167)},
		{name = "Invigorating", key = "invigorating", icon = "rbxassetid://8137321630", color = Color3.fromRGB(255, 128, 116)},
	}
	local _nectarByKey = {}
	local _fieldToNectar = {}
	for _, nm in ipairs(_nectarMeta) do
		_nectarByKey[nm.key] = nm
		_nectarByKey[string.lower(nm.name)] = nm
		local fList = t20 and t20[nm.key]
		if type(fList) == "table" then
			for _, fn in ipairs(fList) do
				_fieldToNectar[fn] = nm
			end
		end
	end
	local function _getPlanterNectarInfo(fName, rawNectar)
		if rawNectar then
			local rk = string.lower(tostring(rawNectar))
			if _nectarByKey[rk] then return _nectarByKey[rk] end
		end
		if fName and _fieldToNectar[fName] then
			return _fieldToNectar[fName]
		end
		return nil
	end
	_G._AtlasGetFieldNectarInfo = _getPlanterNectarInfo
	local function _getPlanterTypeInfo(pName, fName, pMethod, pNectar, isDisposable)
		local rewOn = t12 and t12.planters and t12.planters.rewards and t12.planters.rewards.enabled
		if rewOn and t8 and t8._monthlyApi and type(t8._monthlyApi.entries) == "table" then
			for _, ent in ipairs(t8._monthlyApi.entries) do
				if ent.getOn and ent.getOn() and ent.planter == pName then
					local fOk = ent.isStickerOnce or not ent.fields or #ent.fields == 0 or (fName and table.find(ent.fields, fName) ~= nil)
					if fOk then
						return "Periodic: " .. tostring(ent.displayName or "Reward"), Color3.fromRGB(255, 206, 94), "Periodic"
					end
				end
			end
		end
		if isDisposable then
			return "Disposable", Color3.fromRGB(196, 178, 224), "Disposable"
		end
		if pMethod == "Nectar" and pNectar and pNectar.harvestaftertime then
			local hrs = tostring(pNectar.timetoharvest or 0)
			return "Timer (" .. hrs .. "h)", Color3.fromRGB(130, 196, 255), "Timer " .. hrs .. "h"
		end
		if pMethod == "Nectar" then
			return "Nectar (Full)", Color3.fromRGB(130, 232, 186), "Full"
		end
		if pMethod and pMethod ~= "" then
			return tostring(pMethod), Color3.fromRGB(172, 190, 218), tostring(pMethod)
		end
		return "Timer", Color3.fromRGB(130, 196, 255), "Timer"
	end
	_G._AtlasGetPlanterTypeInfo = _getPlanterTypeInfo
	local _pTypeAlias = {PlentyPlanter = "The Planter Of Plenty", Plenty = "The Planter Of Plenty"}
	local function _planterIcon(name)
		if not name or not t212 then return nil end
		return t212[name] or t212[name .. " Planter"] or t212[_pTypeAlias[name] or string.gsub(name, "(%S)(Planter)$", "%1 %2")]
	end
	local _planterCards = {}
	for idx = 1, 3 do
		local card = instanceNew("Frame")
		card.Size = UDim2.new(1, - 2, 0, 44)
		card.BackgroundColor3 = Color3.fromRGB(20, 25, 34)
		card.BorderSizePixel = 0
		card.Parent = planterTimers.Box
		local cc = instanceNew("UICorner")
		cc.CornerRadius = UDim.new(0, 5)
		cc.Parent = card
		local pot = instanceNew("ImageLabel")
		pot.Size, pot.Position = UDim2.fromOffset(26, 26), UDim2.new(0, 5, 0.5, - 14)
		pot.BackgroundTransparency, pot.ScaleType, pot.Visible = 1, Enum.ScaleType.Fit, false
		pot.Parent = card
		local fld = instanceNew("ImageLabel")
		fld.Size, fld.Position = UDim2.fromOffset(15, 15), UDim2.new(0, 34, 0, 4)
		fld.BackgroundTransparency, fld.ScaleType, fld.Visible = 1, Enum.ScaleType.Fit, false
		fld.Parent = card
		local lbl = t7.label:Clone()
		lbl.Size, lbl.Position = UDim2.new(1, - 57, 0, 15), UDim2.fromOffset(52, 4)
		lbl.Text, lbl.TextSize = "Slot " .. idx .. " — Empty", 11
		lbl.TextXAlignment, lbl.TextTruncate = Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd
		lbl.TextColor3 = Color3.fromRGB(150, 162, 180)
		lbl.Parent = card
		local nIcon = instanceNew("ImageLabel")
		nIcon.Size, nIcon.Position = UDim2.fromOffset(12, 12), UDim2.fromOffset(35, 20)
		nIcon.BackgroundTransparency, nIcon.ScaleType, nIcon.Visible = 1, Enum.ScaleType.Fit, false
		nIcon.Parent = card
		local nLbl = t7.label:Clone()
		nLbl.Size, nLbl.Position = UDim2.new(0.55, - 36, 0, 12), UDim2.fromOffset(50, 20)
		nLbl.Text, nLbl.TextSize = "", 10
		nLbl.TextXAlignment, nLbl.TextTruncate = Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd
		nLbl.TextColor3 = Color3.fromRGB(180, 225, 255)
		nLbl.Visible = false
		nLbl.Parent = card
		local typeLbl = t7.label:Clone()
		typeLbl.Size, typeLbl.Position = UDim2.new(0.45, - 18, 0, 12), UDim2.new(0.55, 12, 0, 20)
		typeLbl.Text, typeLbl.TextSize = "", 9
		typeLbl.Font = Enum.Font.GothamBold
		typeLbl.TextXAlignment, typeLbl.TextTruncate = Enum.TextXAlignment.Right, Enum.TextTruncate.AtEnd
		typeLbl.TextColor3 = Color3.fromRGB(255, 206, 94)
		typeLbl.Visible = false
		typeLbl.Parent = card
		local bgBar = instanceNew("Frame")
		bgBar.Size, bgBar.Position = UDim2.new(1, - 40, 0, 5), UDim2.fromOffset(35, 35)
		bgBar.BackgroundColor3, bgBar.BorderSizePixel = Color3.fromRGB(32, 38, 50), 0
		bgBar.Parent = card
		local bc = instanceNew("UICorner")
		bc.CornerRadius = UDim.new(1, 0)
		bc.Parent = bgBar
		local fill = instanceNew("Frame")
		fill.Size, fill.BackgroundColor3, fill.BorderSizePixel = UDim2.new(0, 0, 1, 0), Color3.fromRGB(94, 224, 168), 0
		fill.Parent = bgBar
		local fc = instanceNew("UICorner")
		fc.CornerRadius = UDim.new(1, 0)
		fc.Parent = fill
		planters["planter" .. idx] = lbl
		_planterCards[idx] = {lbl = lbl, pot = pot, field = fld, nIcon = nIcon, nLbl = nLbl, typeLbl = typeLbl, fill = fill}
	end
	local nectarStatus = v3816("Nectar Status", Planters, v4618)
	local _nsRows = {}
	for _, nm in ipairs(_nectarMeta) do
		local r = instanceNew("Frame")
		r.Size, r.BackgroundTransparency = UDim2.new(1, - 2, 0, 18), 1
		r.Parent = nectarStatus.Box
		local ic = instanceNew("ImageLabel")
		ic.Size, ic.Position, ic.Image = UDim2.fromOffset(15, 15), UDim2.new(0, 1, 0.5, - 7), nm.icon
		ic.BackgroundTransparency, ic.ScaleType = 1, Enum.ScaleType.Fit
		ic.Parent = r
		local bg = instanceNew("Frame")
		bg.Size, bg.Position = UDim2.new(1, - 92, 0, 8), UDim2.new(0, 20, 0.5, - 4)
		bg.BackgroundColor3, bg.BorderSizePixel = Color3.fromRGB(28, 33, 44), 0
		bg.Parent = r
		local c1 = instanceNew("UICorner")
		c1.CornerRadius = UDim.new(1, 0)
		c1.Parent = bg
		local fl = instanceNew("Frame")
		fl.Size, fl.BackgroundColor3, fl.BorderSizePixel = UDim2.new(0, 0, 1, 0), nm.color, 0
		fl.Parent = bg
		local c2 = instanceNew("UICorner")
		c2.CornerRadius = UDim.new(1, 0)
		c2.Parent = fl
		local tx = instanceNew("TextLabel")
		tx.BackgroundTransparency, tx.Position, tx.Size = 1, UDim2.new(1, - 68, 0, 0), UDim2.fromOffset(66, 18)
		tx.Font, tx.TextSize, tx.TextXAlignment = Enum.Font.GothamBold, 10, Enum.TextXAlignment.Right
		tx.TextColor3, tx.Text = Color3.fromRGB(218, 226, 240), "0% • 0:00"
		tx.Parent = r
		_nsRows[nm.name] = {fill = fl, text = tx}
	end
	local function _fmtCompactSec(sec)
		sec = math.max(0, math.floor(tonumber(sec) or 0))
		local h = sec // 3600
		local m = (sec // 60) % 60
		local s = sec % 60
		if h > 0 then
			return string.format("%dh %02dm", h, m)
		elseif m > 0 then
			return string.format("%dm %02ds", m, s)
		end
		return string.format("%ds", s)
	end
	local function _readBarFraction(bar, bg)
		if not bar then return 0 end
		local sc = 0
		if bar.Size and bar.Size.Y then
			sc = math.clamp(tonumber(bar.Size.Y.Scale) or 0, 0, 1)
		end
		if sc <= 0 and bg and bg.AbsoluteSize and bg.AbsoluteSize.Y > 0 and bar.AbsoluteSize and bar.AbsoluteSize.Y > 0 then
			sc = math.clamp(bar.AbsoluteSize.Y / bg.AbsoluteSize.Y, 0, 1)
		end
		return sc
	end
	local function _readNectarState(nmMeta, osNow)
		local tile = nil
		local buffName = nmMeta.name .. " Nectar"
		if BuffTile and BuffTile.GetBuffTile then
			local okT, res = pcall(u60, BuffTile.GetBuffTile, buffName)
			if okT and res then
				tile = res
			else
				local okRaw, resRaw = pcall(BuffTile.GetBuffTile, buffName)
				if okRaw and resRaw then
					tile = resRaw
				end
			end
		end
		-- 1) Primary: visual buff bar fill scale / AbsoluteSize ratio
		if tile and tile.Obj then
			local okB, fracB = pcall(function()
				local bg = tile.Obj:FindFirstChild("BG")
				local bar = (bg and bg:FindFirstChild("Bar")) or tile.Obj:FindFirstChild("Bar", true)
				return _readBarFraction(bar, bg or (bar and bar.Parent))
			end)
			if okB and fracB and fracB > 0 then
				return fracB, fracB * 86400
			end
		end
		-- 2) Secondary: ClientStatCache Nectars table (if exposed in this game build)
		local okCS, csFrac, csSec = pcall(function()
			if not (ClientStatCache and ClientStatCache.Get) then return 0, 0 end
			local necTbl = u60(ClientStatCache.Get, nil, "Nectars")
			if type(necTbl) == "table" then
				local val = necTbl[nmMeta.name] or necTbl[buffName]
				if type(val) == "number" and val > 0 then
					if val <= 1.01 then
						local cl = math.clamp(val, 0, 1)
						return cl, cl * 86400
					else
						local rem = math.min(val, 86400)
						return math.clamp(rem / 86400, 0, 1), rem
					end
				end
			end
			return 0, 0
		end)
		if okCS and csFrac and csFrac > 0 then
			return csFrac, csSec
		end
		-- 3) Tertiary: tile.TimerStart / tile.TimerDur matched against whichever clock fits
		if tile and tonumber(tile.TimerStart) and tonumber(tile.TimerDur) and tile.TimerDur > 0 then
			local tStart = tonumber(tile.TimerStart)
			local tDur = tonumber(tile.TimerDur)
			local clocks = { os.time() }
			if type(osNow) == "number" then table.insert(clocks, osNow) end
			pcall(function()
				local st = workspace:FindFirstChild("ServerTime")
				if st and tonumber(st.Value) then table.insert(clocks, tonumber(st.Value)) end
			end)
			pcall(function()
				local gst = workspace.GetServerTimeNow and workspace:GetServerTimeNow()
				if type(gst) == "number" then table.insert(clocks, gst) end
			end)
			for _, clk in ipairs(clocks) do
				local rem = tDur - (clk - tStart)
				if rem > 0 and rem <= tDur + 60 then
					rem = math.min(rem, tDur)
					return math.clamp(rem / 86400, 0, 1), rem
				end
			end
		end
		-- 4) Quaternary: BuffTile.GetBuffInfo
		if BuffTile and BuffTile.GetBuffInfo then
			local okI, tStart = pcall(u60, BuffTile.GetBuffInfo, buffName)
			if not okI then okI, tStart = pcall(BuffTile.GetBuffInfo, buffName) end
			local _tsN = okI and tonumber(tStart)
			if _tsN and _tsN > 0 then
				local rem = 86400 - (os.time() - _tsN)
				if rem > 0 and rem <= 86460 then
					rem = math.min(rem, 86400)
					return math.clamp(rem / 86400, 0, 1), rem
				end
			end
		end
		-- 5) Last-resort UI scan by nectar icon asset digits inside PlayerGui.ScreenGui
		local iconDigits = tostring(nmMeta.icon or ""):match("%d+")
		if iconDigits then
			local cached = t18 and t18._nectarBarCache and t18._nectarBarCache[iconDigits]
			if cached and cached.bar and cached.bar.Parent then
				local sc = _readBarFraction(cached.bar, cached.bg or cached.bar.Parent)
				if sc > 0 then
					return sc, sc * 86400
				end
			end
			local _nCd = t18 and t18._nectarScanCd
			if not _nCd and t18 then _nCd = {}; t18._nectarScanCd = _nCd end
			local _nowN = os.clock()
			if _nCd and _nCd[iconDigits] and _nowN < _nCd[iconDigits] then
				return 0, 0
			end
			local okGui, sg = pcall(function() return LocalPlayer.PlayerGui:FindFirstChild("ScreenGui") end)
			if okGui and sg then
				local found = nil
				pcall(function()
					for _, desc in ipairs(sg:GetDescendants()) do
						if desc:IsA("ImageLabel") and string.find(tostring(desc.Image), iconDigits, 1, true) then
							local holder = desc.Parent
							local bg = holder and holder:FindFirstChild("BG")
							local bar = (bg and bg:FindFirstChild("Bar")) or (holder and holder:FindFirstChild("Bar", true))
							if bar and t18 then
								if not t18._nectarBarCache then t18._nectarBarCache = {} end
								t18._nectarBarCache[iconDigits] = {bar = bar, bg = bg or bar.Parent}
							end
							local sc = _readBarFraction(bar, bg or (bar and bar.Parent))
							if sc > 0 then
								found = sc
								break
							end
						end
					end
				end)
				if found then
					if _nCd then _nCd[iconDigits] = nil end
					return found, found * 86400
				end
				if _nCd then _nCd[iconDigits] = _nowN + 8.0 end
			end
		end
		return 0, 0
	end
	local function _refreshNectarUI()
		local okOs, osNow = pcall(function()
			local m = ReplicatedStorage:FindFirstChild("OsTime")
			local req = m and require(m)
			if type(req) == "function" then return req() end
			if type(req) == "table" and type(req.Get) == "function" then return req.Get() end
			return nil
		end)
		for _, nm in ipairs(_nectarMeta) do
			pcall(function()
				local frac, remSec = _readNectarState(nm, okOs and osNow or nil)
				local mins = math.max(0, math.floor((remSec or (frac * 86400)) / 60 + 0.5))
				local row = _nsRows[nm.name]
				if row and row.fill and row.text then
					row.fill.Size = UDim2.new(frac, 0, 1, 0)
					row.text.Text = string.format("%d%% • %d:%02d", math.floor(frac * 100 + 0.5), mins // 60, mins % 60)
				end
			end)
		end
	end
	_G._AtlasGetNectarSnapshot = function()
		local out = {}
		local okOs, osNow = pcall(function()
			local m = ReplicatedStorage:FindFirstChild("OsTime")
			local req = m and require(m)
			if type(req) == "function" then return req() end
			if type(req) == "table" and type(req.Get) == "function" then return req.Get() end
			return nil
		end)
		for _, nm in ipairs(_nectarMeta) do
			local frac, remSec = 0, 0
			pcall(function()
				frac, remSec = _readNectarState(nm, okOs and osNow or nil)
			end)
			table.insert(out, {
				name = nm.name,
				icon = nm.icon,
				color = nm.color,
				frac = frac or 0,
				remSec = remSec or ((frac or 0) * 86400),
			})
		end
		return out
	end
	if nectarStatus and nectarStatus.Instance then
		local _nsBtn = nectarStatus.Instance:FindFirstChildOfClass("TextButton")
		if _nsBtn then
			_nsBtn.MouseButton1Click:Connect(function()
				task.defer(function()
					if nectarStatus.Open then pcall(_refreshNectarUI) end
				end)
			end)
		end
	end
	t9:Add("planters", function()
		while true do
			if not (_AtlasCore and _AtlasCore.Active and ScreenGui and ScreenGui.Parent) then
				break
			end
			local n99 = 1
			pcall(function()
				local okUp, plist = pcall(debug.getupvalue, CheckForNearbyHarvestablePlanters, 1)
				if okUp and type(plist) == "table" then
					local pMethod = t12 and t12.planters and t12.planters.method
					local pNectar = t12 and t12.planters and t12.planters.nectar
					for _, v in ipairs(plist) do
						if v and v.IsMine and v.Active and not v.Collected and n99 <= 3 then
							local okCard = pcall(function()
								local card = _planterCards[n99]
								if not card then return end
								local pct = math.clamp(tonumber(v.GrowthPercent) or 0, 0, 1)
								local pctInt = math.floor(pct * 100 + 0.5)
								local pName = (v.PotModel and v.PotModel.Name) or v.Type or ("Planter " .. n99)
								local fName = v.Pos and v67(v.Pos) or "?"
								local ptInfo = t11 and t11.PlanterTypes and t11.PlanterTypes[v.Type]
								local maxG = ptInfo and tonumber(ptInfo.MaxGrowth) or nil
								local remFull = maxG and math.max(0, (1 - pct) * maxG) or nil
								local remHarvest = nil
								local isDisposable = (pName == "Paper Planter" or pName == "Ticket Planter" or pName == "Sticker Planter" or pName == "Festive Planter")
								if not isDisposable and pMethod == "Nectar" and pNectar and pNectar.harvestaftertime and maxG then
									local targetSec = (tonumber(pNectar.timetoharvest) or 0) * 3600
									remHarvest = math.max(0, targetSec - pct * maxG)
								end
								local tText, barCol
								if pct >= 0.999 then
									tText = "Ready 100%"
									barCol = Color3.fromRGB(94, 224, 168)
								elseif remHarvest ~= nil and remHarvest <= 0 then
									local fullStr = remFull and (" • " .. _fmtCompactSec(remFull) .. " left") or ""
									tText = string.format("%d%% • Timer due%s", pctInt, fullStr)
									barCol = Color3.fromRGB(255, 206, 94)
								elseif remHarvest ~= nil then
									tText = string.format("%d%% • %s left", pctInt, _fmtCompactSec(remHarvest))
									barCol = pct >= 0.7 and Color3.fromRGB(255, 206, 94) or Color3.fromRGB(99, 181, 255)
								elseif remFull ~= nil then
									tText = string.format("%d%% • %s left", pctInt, _fmtCompactSec(remFull))
									barCol = pct >= 0.7 and Color3.fromRGB(255, 206, 94) or Color3.fromRGB(99, 181, 255)
								else
									tText = string.format("%d%%", pctInt)
									barCol = pct >= 0.7 and Color3.fromRGB(255, 206, 94) or Color3.fromRGB(99, 181, 255)
								end
								if card.lbl.Text ~= tText then card.lbl.Text = tText end
								card.lbl.TextColor3 = pct >= 0.999 and Color3.fromRGB(130, 238, 174) or (remHarvest ~= nil and remHarvest <= 0 and Color3.fromRGB(255, 220, 130)) or Color3.fromRGB(232, 238, 248)
								card.fill.Size = UDim2.new(pct, 0, 1, 0)
								card.fill.BackgroundColor3 = barCol
								local pImg = _planterIcon(pName) or _planterIcon(v.Type)
								card.pot.Image = pImg or ""
								card.pot.Visible = pImg ~= nil
								local fImg = fName ~= "?" and t211 and t211[fName]
								card.field.Image = fImg or ""
								card.field.Visible = fImg ~= nil
								local nInfo = _getPlanterNectarInfo(fName, v.NectarType)
								if nInfo then
									card.nIcon.Image = nInfo.icon
									card.nIcon.Visible = true
									local nTxt = nInfo.name .. " Nectar"
									if card.nLbl.Text ~= nTxt then card.nLbl.Text = nTxt end
									card.nLbl.TextColor3 = nInfo.color
									card.nLbl.Visible = true
								else
									card.nIcon.Visible = false
									card.nLbl.Visible = false
								end
								local tpTxt, tpCol = _getPlanterTypeInfo(pName, fName, pMethod, pNectar, isDisposable)
								if card.typeLbl then
									if card.typeLbl.Text ~= tpTxt then card.typeLbl.Text = tpTxt end
									card.typeLbl.TextColor3 = tpCol
									card.typeLbl.Visible = true
								end
							end)
							if okCard then n99 += 1 end
						end
					end
				end
				if _G._AtlasRefreshPlanterFarmFields then pcall(_G._AtlasRefreshPlanterFarmFields) end
				for i_ = n99, 3 do
					local card = _planterCards[i_]
					if card then
						card.lbl.Text = "Slot " .. i_ .. " — Empty"
						card.lbl.TextColor3 = Color3.fromRGB(136, 148, 166)
						card.fill.Size = UDim2.new(0, 0, 1, 0)
						card.pot.Visible = false
						card.field.Visible = false
						if card.nIcon then card.nIcon.Visible = false end
						if card.nLbl then card.nLbl.Visible = false end
						if card.typeLbl then card.typeLbl.Visible = false end
					end
				end
				-- Update active planter task banner (explicitly calls out Periodic / Monthly Rewards & exact item)
				local _act = t18 and t18._activePlanterTask
				local _rewOn = t12 and t12.planters and t12.planters.rewards and t12.planters.rewards.enabled
				local _periodicMatch = nil
				if _rewOn and t8 and t8._monthlyApi and type(t8._monthlyApi.entries) == "table" then
					if okUp and type(plist) == "table" then
						for _, pv in ipairs(plist) do
							if pv and pv.IsMine and pv.Active and not pv.Collected then
								local pn = (pv.PotModel and pv.PotModel.Name) or pv.Type or ""
								local pf = pv.Pos and v67(pv.Pos) or ""
								for _, ent in ipairs(t8._monthlyApi.entries) do
									if ent.getOn and ent.getOn() and ent.planter == pn then
										local fOk = ent.isStickerOnce or not ent.fields or #ent.fields == 0 or table.find(ent.fields, pf) ~= nil
										if fOk then
											_periodicMatch = ent.displayName .. " • " .. pn .. (pf ~= "" and (" @ " .. pf) or "")
											break
										end
									end
								end
								if _periodicMatch then break end
							end
						end
					end
					if not _periodicMatch then
						for _, ent in ipairs(t8._monthlyApi.entries) do
							if ent.getOn and ent.getOn() then
								local eta = ent.getETA and ent.getETA() or nil
								if eta ~= nil and eta <= 0 then
									_periodicMatch = "Due: " .. ent.displayName .. " (" .. ent.planter .. ")"
									break
								end
							end
						end
					end
				end
				if _act and _act.kind == "periodic" and (os.clock() - (_act.ts or 0)) < 180 then
					_activeTaskBanner.Text = "  Periodic (Monthly Rewards): " .. tostring(_act.detail or "Active")
					_activeTaskBanner.TextColor3 = Color3.fromRGB(255, 206, 94)
				elseif _periodicMatch then
					_activeTaskBanner.Text = "  Periodic (Monthly Rewards): " .. _periodicMatch
					_activeTaskBanner.TextColor3 = Color3.fromRGB(255, 206, 94)
				elseif _act and _act.kind == "quest_nectar" and (os.clock() - (_act.ts or 0)) < 120 then
					_activeTaskBanner.Text = "  Quest Nectar: " .. tostring(_act.detail or "Active")
					_activeTaskBanner.TextColor3 = Color3.fromRGB(114, 232, 186)
				elseif _act and _act.kind == "quest_planter" and (os.clock() - (_act.ts or 0)) < 120 then
					_activeTaskBanner.Text = "  Quest Planter: " .. tostring(_act.detail or "Active")
					_activeTaskBanner.TextColor3 = Color3.fromRGB(114, 232, 186)
				elseif t12 and t12.planters and t12.planters.enabled then
					_activeTaskBanner.Text = "  Mode: " .. tostring(t12.planters.method or "Idle") .. (t12.autoquest and t12.autoquest.enabled and t12.autoquest.nectars and " (+ Quest Nectars)" or "")
					_activeTaskBanner.TextColor3 = Color3.fromRGB(172, 202, 238)
				else
					_activeTaskBanner.Text = "  Task: Idle"
					_activeTaskBanner.TextColor3 = Color3.fromRGB(150, 162, 180)
				end
			end)
			if nectarStatus and nectarStatus.Open then
				pcall(_refreshNectarUI)
			end
			wait(3)
		end
	end)
	if v98 then
		t5.ToggleFolder(planterTimers, true)
		t5.ToggleFolder(nectarStatus, true)
		task.defer(function() pcall(_refreshNectarUI) end)
	end
	local t295 = {
		"Paper Planter",
		"Ticket Planter",
		"Sticker Planter",
		"Festive Planter",
		"Plastic Planter",
		"Candy Planter",
		"Red Clay Planter",
		"Blue Clay Planter",
		"Tacky Planter",
		"Pesticide Planter",
		"Petal Planter",
		"Heat-Treated Planter",
		"Hydroponic Planter",
		"The Planter Of Plenty"
	}
	local manual = {}
	planters.manual = manual
	for i_ = 1, 3 do
		local v4635 = v3816("Planter " .. i_, Planters)
		local v4636 = planters2.manual["planter" .. i_]
		manual[i_] = v4635
		manual["harvest" .. i_] = v3818("Auto Harvest", v4635, t3.planters, v4636, "harvest")
		manual["plant" .. i_] = v3818("Auto Plant", v4635, t3.planters, v4636, "plant")
		if i_ == 1 then
			manual.farmfield = v3818("Farm In Field", v4635, t3.planters, planters2.manual, "farmfield")
		end
		manual["ignoresmoking" .. i_] = v3818("Don't Harvest Smoking", v4635, t3.planters, v4636, "ignoresmoking")
		manual["planter" .. i_] = v3820("Planter", v4635, t295, nil, t3.planters, v4636, "planter", {
			Planter = true,
			Width = 250
		})
		manual["field" .. i_ .. 1] = v3820("Field 1", v4635, t13, true, t3.planters, v4636, "field" .. i_, {
			Field = true,
			Width = 250
		})
		for i_2 = 2, 4 do
			manual["field" .. i_ .. i_2] = v3820("Field " .. i_2, v4635, t13, true, t3.planters, v4636, "field" .. i_2, {
				Field = true,
				Start = "None",
				Width = 250
			})
		end
		manual["harvestatpercentage" .. i_] = v3818("Harvest At Percentage", v4635, t3.planters, v4636, "harvestatpercentage")
		manual["harvestat" .. i_] = v3821("Harvest At", v4635, t3.planters, 1, 100, v4636, "harvestat", {
			Left = true
		})
		manual["harvestaftertime" .. i_] = v3818("Harvest After Time", v4635, t3.planters, v4636, "harvestaftertime")
		manual["timetoharvest" .. i_] = v3821("Time To Harvest (hours)", v4635, t3.planters, 1, 16, v4636, "timetoharvest", {
			Left = true
		})
	end
	local nectar = {}
	planters.nectar = nectar
	local Nectar = v3816("Nectar", Planters)
	local nectar2 = planters2.nectar
	nectar.folder = Nectar
	nectar.farmfield = v3818("Farm In Field", Nectar, t3.planters, nectar2, "farmfield")
	if nectar2.farmfieldsauto == nil then nectar2.farmfieldsauto = false end
	if nectar2.farmfields == nil then nectar2.farmfields = false end
	if nectar2.farmplanterradiuson == nil then nectar2.farmplanterradiuson = false end
	if tonumber(nectar2.farmplanterradius) == nil then nectar2.farmplanterradius = 30 end
	local _farmFieldIconMap = {}
	local _refreshFarmFieldsDropdown
	nectar.farmfieldsauto = v3818("Farm Fields: Auto", Nectar, function(on)
		if on and _refreshFarmFieldsDropdown then
			pcall(_refreshFarmFieldsDropdown, true)
		end
		if t3.planters then t3.planters() end
		if _G.AtlasSavePreset then _G.AtlasSavePreset() end
	end, nectar2, "farmfieldsauto", {
		Tooltip = "Automatically checks all currently active planters in Farm Fields and keeps them synced when planters are harvested or replanted."
	})
	nectar.farmfields = v3820("Farm Fields", Nectar, {}, nil, t3.planters, nectar2, "farmfields", {
		Multiple = true,
		Width = 250,
		IconMap = _farmFieldIconMap,
		Tooltip = "Shows only the 3 active planters currently on fields (planter icon + field). Leave empty to farm any planted field."
	})
	nectar.farmplanterradiuson = v3818("Farm In Planter Radius", Nectar, function()
		if t3.planters then t3.planters() end
		if _G.AtlasSavePreset then _G.AtlasSavePreset() end
	end, nectar2, "farmplanterradiuson", {
		Tooltip = "Keeps farming and token collection within the configured stud radius around the active planter."
	})
	nectar.farmplanterradius = v3821("Planter Radius (studs)", Nectar, function()
		if _G.AtlasSavePreset then _G.AtlasSavePreset() end
	end, 15, 60, nectar2, "farmplanterradius", {
		Left = true,
		Res = 1,
		Tooltip = "Max distance from the farmed planter (recommended 20-40 studs)."
	})
	local _farmFieldsSig = nil
	_refreshFarmFieldsDropdown = function(force)
		if not (nectar.farmfields and nectar.farmfields.Instance and nectar.farmfields.Instance.Parent) then return end
		local entries, seen = {}, {}
		local okUp, plist = pcall(debug.getupvalue, CheckForNearbyHarvestablePlanters, 1)
		if okUp and type(plist) == "table" then
			for _, v in ipairs(plist) do
				if #entries >= 3 then break end
				if v and v.IsMine and v.Active ~= false and not v.Collected and (not v.PotModel or v.PotModel.Parent) then
					local fld = v.Pos and v67(v.Pos) or nil
					if fld and fld ~= "?" and not seen[fld] then
						seen[fld] = true
						local pName = (v.PotModel and v.PotModel.Name) or v.Type or ""
						local pImg = _planterIcon(pName) or _planterIcon(v.Type) or ""
						table.insert(entries, { field = fld, icon = pImg, pName = pName })
					end
				end
			end
		end
		local sigParts = {}
		for _, e in ipairs(entries) do
			table.insert(sigParts, e.field .. "|" .. e.icon .. "|" .. e.pName)
		end
		local sig = table.concat(sigParts, ";")
		local autoChanged = false
		if nectar2.farmfieldsauto == true then
			local autoTbl = {}
			for _, e in ipairs(entries) do
				autoTbl[e.field] = true
			end
			if type(nectar2.farmfields) ~= "table" then
				autoChanged = next(autoTbl) ~= nil
			else
				for k, v in nectar2.farmfields do
					if v and not autoTbl[k] then autoChanged = true; break end
				end
				if not autoChanged then
					for k in autoTbl do
						if nectar2.farmfields[k] ~= true then autoChanged = true; break end
					end
				end
			end
			if autoChanged or force then
				nectar2.farmfields = next(autoTbl) and autoTbl or false
				if autoChanged and _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
			end
		end
		if not force and not autoChanged and sig == _farmFieldsSig then return end
		_farmFieldsSig = sig
		local wasOpen = nectar.farmfields.Open == true
		table.clear(_farmFieldIconMap)
		t5.RemoveAllDropdownItems(nectar.farmfields)
		for _, e in ipairs(entries) do
			if e.icon ~= "" then
				_farmFieldIconMap[e.field] = e.icon
			end
			t5.AddDropdownItem(nectar.farmfields, Nectar, e.field)
		end
		if type(nectar2.farmfields) == "table" then
			t5.SetDropdown(nectar.farmfields, nectar2.farmfields)
		else
			t5.SetDropdown(nectar.farmfields, false)
		end
		if wasOpen then
			if #entries > 0 then
				t5.ToggleDropdown(nectar.farmfields, Nectar, true)
			else
				t5.ToggleDropdown(nectar.farmfields, Nectar, false)
			end
		end
	end
	_G._AtlasRefreshPlanterFarmFields = _refreshFarmFieldsDropdown
	if nectar.farmfields and nectar.farmfields.Button then
		nectar.farmfields.Button.MouseButton1Down:Connect(function()
			pcall(_refreshFarmFieldsDropdown, true)
		end)
	end
	task.defer(function()
		pcall(_refreshFarmFieldsDropdown, true)
	end)
	nectar.ignoresmoking = v3818("Don't Harvest Smoking", Nectar, t3.planters, nectar2, "ignoresmoking")
	local function _fmt15m(hrs)
		local totalMin = math.max(0, math.floor((tonumber(hrs) or 0) * 60 + 0.5))
		return string.format("%d:%02d", totalMin // 60, totalMin % 60)
	end
	if nectar2.maxmainfield == nil then nectar2.maxmainfield = false end
	if tonumber(nectar2.maxmainfieldtarget) == nil then nectar2.maxmainfieldtarget = 23.5 end
	if nectar2.questNectarHighPrio == nil then nectar2.questNectarHighPrio = false end
	if planters2.rewards and planters2.rewards.rewardHighPrio == nil then planters2.rewards.rewardHighPrio = false end
	nectar.ignorefielddeg = v3818("Ignore Field Degradation", Nectar, t3.planters, nectar2, "ignorefielddeg")
	nectar.maxmainfield = v3818("Max Nectar Main Field", Nectar, t3.planters, nectar2, "maxmainfield", {
		Tooltip = "Always prefers Autofarm Field 1 (even if degraded) to keep its nectar near the target (20:00-24:00). Still saves critically low (<4h) nectars first."
	})
	nectar.maxmainfieldtarget = v3821("Main Field Target", Nectar, t3.planters, 20, 24, nectar2, "maxmainfieldtarget", {
		Left = true,
		Res = 0.25,
		Format = _fmt15m
	})
	nectar.questNectarHighPrio = v3818("High Priority: Quest Nectar", Nectar, function()
		if t3.planters then t3.planters() end
		if _G.AtlasSavePreset then _G.AtlasSavePreset() end
	end, nectar2, "questNectarHighPrio", {
		Tooltip = "When an active quest needs a specific Nectar, prioritizes planting/harvesting that nectar above normal nectar order and Main Field maxing."
	})
	if type(nectar2.limitedPlanters) ~= "table" then nectar2.limitedPlanters = {} end
	do
		-- Auto-detect owned permanent planters; show 4 icon+checkbox toggles for limited-use planters
		local _limList = {"Paper Planter", "Ticket Planter", "Sticker Planter", "Festive Planter"}
		local _limRow = instanceNew("Frame")
		_limRow.Name = "LimitedPlantersRow"
		_limRow.Size = UDim2.new(1, -2, 0, 32)
		_limRow.BackgroundTransparency = 1
		_limRow.Parent = Nectar.Box
		local _limLayout = instanceNew("UIListLayout")
		_limLayout.FillDirection = Enum.FillDirection.Horizontal
		_limLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
		_limLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		_limLayout.Padding = UDim.new(0, 4)
		_limLayout.Parent = _limRow
		local _limBtns = {}
		local function _syncLimitedPlanters()
			for _, pName in ipairs(_limList) do
				local ref = _limBtns[pName]
				if ref then
					local on = nectar2.limitedPlanters[pName] == true
					ref.box.Text = on and "✓" or ""
					ref.box.BackgroundColor3 = on and Color3.fromRGB(38, 138, 84) or Color3.fromRGB(28, 30, 36)
					ref.boxStroke.Color = on and Color3.fromRGB(98, 238, 162) or Color3.fromRGB(72, 76, 86)
					ref.btn.BackgroundColor3 = on and Color3.fromRGB(26, 44, 34) or Color3.fromRGB(22, 24, 30)
					ref.stroke.Color = on and Color3.fromRGB(82, 224, 148) or Color3.fromRGB(54, 58, 68)
					ref.icon.ImageTransparency = on and 0 or 0.55
				end
			end
		end
		for _, pName in ipairs(_limList) do
			local btn = instanceNew("TextButton")
			btn.Size = UDim2.new(0.25, -3, 1, 0)
			btn.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
			btn.BorderSizePixel = 0
			btn.AutoButtonColor = false
			btn.Text = ""
			btn.Parent = _limRow
			local bc = instanceNew("UICorner") bc.CornerRadius = UDim.new(0, 5) bc.Parent = btn
			local bs = instanceNew("UIStroke") bs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border bs.Thickness = 1 bs.Color = Color3.fromRGB(54, 58, 68) bs.Parent = btn
			local ico = instanceNew("ImageLabel")
			ico.BackgroundTransparency = 1
			ico.ScaleType = Enum.ScaleType.Fit
			ico.Size = UDim2.fromOffset(22, 22)
			ico.Position = UDim2.new(0, 6, 0.5, -11)
			ico.Image = _planterIcon(pName) or ""
			ico.Parent = btn
			local cb = instanceNew("TextLabel")
			cb.Size = UDim2.fromOffset(16, 16)
			cb.Position = UDim2.new(1, -22, 0.5, -8)
			cb.BackgroundColor3 = Color3.fromRGB(28, 30, 36)
			cb.BorderSizePixel = 0
			cb.Font = Enum.Font.GothamBold
			cb.TextSize = 11
			cb.TextColor3 = Color3.fromRGB(244, 255, 248)
			cb.Text = ""
			cb.Parent = btn
			local cbc = instanceNew("UICorner") cbc.CornerRadius = UDim.new(0, 4) cbc.Parent = cb
			local cbs = instanceNew("UIStroke") cbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border cbs.Thickness = 1 cbs.Color = Color3.fromRGB(72, 76, 86) cbs.Parent = cb
			_limBtns[pName] = {btn = btn, stroke = bs, icon = ico, box = cb, boxStroke = cbs}
			btn.MouseButton1Click:Connect(function()
				nectar2.limitedPlanters[pName] = not (nectar2.limitedPlanters[pName] == true)
				_syncLimitedPlanters()
				if t3.planters then t3.planters() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end)
		end
		_syncLimitedPlanters()
		nectar.syncLimitedPlanters = _syncLimitedPlanters
	end
	nectar.blacklistedfields = v3820("Allowed Fields", Nectar, t13, true, t3.planters, nectar2, "blacklistedfields", {Field = true, Multiple = true, Blacklist = true, Width = 250})
	nectar.harvestatpercentage = v3818("Harvest At Percentage", Nectar, t3.planters, nectar2, "harvestatpercentage")
	nectar.harvestat = v3821("Harvest At", Nectar, t3.planters, 1, 100, nectar2, "harvestat", {Left = true})
	nectar.harvestaftertime = v3818("Harvest After Time", Nectar, t3.planters, nectar2, "harvestaftertime")
	nectar.timetoharvest = v3821("Time To Harvest", Nectar, t3.planters, 0.25, 6, nectar2, "timetoharvest", {Left = true, Res = 0.25, Format = _fmt15m})
	do
		local _nRows = {}
		local _listFrame = instanceNew("Frame")
		_listFrame.Size, _listFrame.BackgroundTransparency = UDim2.new(1, - 2, 0, 5 * 30), 1
		_listFrame.Parent = Nectar.Box
		local _lfLayout = instanceNew("UIListLayout")
		_lfLayout.SortOrder, _lfLayout.Padding = Enum.SortOrder.LayoutOrder, UDim.new(0, 3)
		_lfLayout.Parent = _listFrame
		local function _getOrder()
			local ord = {}
			for _, nm in ipairs(_nectarMeta) do table.insert(ord, nm.key) end
			table.sort(ord, function(a, b)
				local pa, pb = tonumber(nectar2[a .. "p"]) or 5, tonumber(nectar2[b .. "p"]) or 5
				if pa ~= pb then return pa < pb end
				return a < b
			end)
			return ord
		end
		local function _syncNectarVisual()
			local ord = _getOrder()
			for rank, k in ipairs(ord) do
				nectar2[k .. "p"] = rank
				local rw = _nRows[k]
				if rw then
					local en = nectar2[k] ~= false
					rw.frame.LayoutOrder = rank
					rw.frame.BackgroundColor3 = en and Color3.fromRGB(24, 30, 42) or Color3.fromRGB(16, 17, 20)
					rw.frame.BackgroundTransparency = en and 0.05 or 0.35
					if rw.stroke then
						rw.stroke.Color = en and rw.color or Color3.fromRGB(56, 40, 42)
						rw.stroke.Transparency = en and 0.55 or 0.45
					end
					rw.rank.Text = en and tostring(rank) or "×"
					rw.rank.BackgroundColor3 = en and Color3.fromRGB(40, 52, 74) or Color3.fromRGB(46, 26, 28)
					rw.rank.TextColor3 = en and Color3.new(1, 1, 1) or Color3.fromRGB(168, 92, 98)
					rw.icon.ImageColor3 = en and rw.color or Color3.fromRGB(82, 86, 94)
					rw.icon.ImageTransparency = en and 0 or 0.68
					if rw.slider and rw.slider.Indicator then
						rw.slider.Indicator.BackgroundTransparency = en and 0 or 0.72
					end
					if rw.slider and rw.slider.Text then
						rw.slider.Text.TextColor3 = en and Color3.fromRGB(236, 240, 248) or Color3.fromRGB(112, 114, 122)
					end
					if rw.slider and rw.slider.Value then
						rw.slider.Value.TextColor3 = en and Color3.fromRGB(236, 240, 248) or Color3.fromRGB(112, 114, 122)
					end
					local val = math.clamp(tonumber(nectar2[k .. "min"]) or 15, 0.25, 24)
					local disp = math.floor(math.floor(val / 0.25 + 0.5) * 0.25 * 100) / 100
					rw.slider.Indicator.Size = UDim2.new((val - 0.25) / 23.75, 0, 0, 20)
					rw.slider.Value.Text = en and _fmt15m(disp) or "OFF"
				end
			end
		end
		nectar.syncVisual = _syncNectarVisual
		local function _moveRank(k, newRank)
			local ord = _getOrder()
			local from = table.find(ord, k)
			newRank = math.clamp(math.floor(newRank), 1, #ord)
			if not from or from == newRank then return end
			table.remove(ord, from)
			table.insert(ord, newRank, k)
			for i_, key in ipairs(ord) do nectar2[key .. "p"] = i_ end
			nectar2.preset = "Custom"
			_syncNectarVisual()
			t3.planters()
		end
		for _, nm in ipairs(_nectarMeta) do
			local k = nm.key
			local rf = instanceNew("Frame")
			rf.Size, rf.BackgroundColor3, rf.BorderSizePixel = UDim2.new(1, 0, 0, 27), Color3.fromRGB(24, 30, 42), 0
			rf.Parent = _listFrame
			local rc = instanceNew("UICorner")
			rc.CornerRadius = UDim.new(0, 5)
			rc.Parent = rf
			local rs = instanceNew("UIStroke")
			rs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			rs.Thickness = 1
			rs.Transparency = 0.55
			rs.Color = nm.color
			rs.Parent = rf
			local ic = instanceNew("ImageButton")
			ic.Size, ic.Position, ic.Image = UDim2.fromOffset(18, 18), UDim2.new(0, 6, 0.5, - 9), nm.icon
			ic.BackgroundTransparency, ic.ScaleType, ic.AutoButtonColor, ic.BorderSizePixel = 1, Enum.ScaleType.Fit, false, 0
			ic.Parent = rf
			ic.MouseButton1Click:Connect(function()
				nectar2[k] = not (nectar2[k] ~= false)
				nectar2.preset = "Custom"
				_syncNectarVisual()
				t3.planters()
			end)
			local sl = v3821(nm.name, {Box = rf}, function()
				nectar2.preset = "Custom"
				_syncNectarVisual()
				t3.planters()
			end, 0.25, 24, nectar2, k .. "min", {Left = true, Scale = true, Res = 0.25, Format = _fmt15m})
			sl.Instance.Position, sl.Instance.Size = UDim2.new(0, 29, 0.5, - 10), UDim2.new(1, - 57, 0, 20)
			nectar[nm.name .. "min"] = sl
			local rk = instanceNew("TextBox")
			rk.Size, rk.Position = UDim2.fromOffset(20, 20), UDim2.new(1, - 24, 0.5, - 10)
			rk.BackgroundColor3, rk.TextColor3, rk.BorderSizePixel = Color3.fromRGB(40, 50, 70), Color3.new(1, 1, 1), 0
			rk.Font, rk.TextSize = Enum.Font.GothamBold, 11
			rk.Parent = rf
			local rkc = instanceNew("UICorner") rkc.CornerRadius = UDim.new(0, 4) rkc.Parent = rk
			rk.FocusLost:Connect(function()
				local n = tonumber(rk.Text)
				if n and n >= 1 and n <= 5 then _moveRank(k, n) else _syncNectarVisual() end
			end)
			_nRows[k] = {frame = rf, stroke = rs, icon = ic, slider = sl, rank = rk, color = nm.color}
		end
		_syncNectarVisual()
		v3814("icon: on/off  •  1-5: priority  •  slider: min", Nectar)
		v3813(Nectar, 4)
		if tonumber(nectar2.boostothersfull) == nil then nectar2.boostothersfull = 22 end
		for _, nm in ipairs(_nectarMeta) do
			if nectar2[nm.key .. "boost"] == nil then nectar2[nm.key .. "boost"] = false end
			if tonumber(nectar2[nm.key .. "boostlow"]) == nil then nectar2[nm.key .. "boostlow"] = 2 end
		end
		v3814("3× Fill (when other enabled nectars are full)", Nectar)
		nectar.boostothersfull = v3821("Others Full At", Nectar, function()
			if t3.planters then t3.planters() end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, 16, 24, nectar2, "boostothersfull", {
			Left = true,
			Res = 0.25,
			Format = _fmt15m,
			Tooltip = "All other enabled nectars must be at or above this value to use all 3 planters on the low nectar."
		})
		local _bRows = {}
		local _boostListFrame = instanceNew("Frame")
		_boostListFrame.Size, _boostListFrame.BackgroundTransparency = UDim2.new(1, - 2, 0, 5 * 30), 1
		_boostListFrame.Parent = Nectar.Box
		local _blLayout = instanceNew("UIListLayout")
		_blLayout.SortOrder, _blLayout.Padding = Enum.SortOrder.LayoutOrder, UDim.new(0, 3)
		_blLayout.Parent = _boostListFrame
		local function _syncBoostVisual()
			for idx, nm in ipairs(_nectarMeta) do
				local k = nm.key
				local rw = _bRows[k]
				if rw then
					local on = nectar2[k .. "boost"] == true
					rw.frame.LayoutOrder = idx
					rw.frame.BackgroundColor3 = on and Color3.fromRGB(24, 30, 42) or Color3.fromRGB(16, 17, 20)
					rw.frame.BackgroundTransparency = on and 0.05 or 0.35
					if rw.stroke then
						rw.stroke.Color = on and rw.color or Color3.fromRGB(56, 40, 42)
						rw.stroke.Transparency = on and 0.55 or 0.45
					end
					rw.badge.Text = on and "3×" or "×"
					rw.badge.BackgroundColor3 = on and Color3.fromRGB(40, 52, 74) or Color3.fromRGB(46, 26, 28)
					rw.badge.TextColor3 = on and Color3.new(1, 1, 1) or Color3.fromRGB(168, 92, 98)
					rw.icon.ImageColor3 = on and rw.color or Color3.fromRGB(82, 86, 94)
					rw.icon.ImageTransparency = on and 0 or 0.68
					if rw.slider and rw.slider.Indicator then
						rw.slider.Indicator.BackgroundTransparency = on and 0 or 0.72
					end
					if rw.slider and rw.slider.Text then
						rw.slider.Text.TextColor3 = on and Color3.fromRGB(236, 240, 248) or Color3.fromRGB(112, 114, 122)
					end
					if rw.slider and rw.slider.Value then
						rw.slider.Value.TextColor3 = on and Color3.fromRGB(236, 240, 248) or Color3.fromRGB(112, 114, 122)
					end
					local val = math.clamp(tonumber(nectar2[k .. "boostlow"]) or 2, 0.25, 12)
					local disp = math.floor(math.floor(val / 0.25 + 0.5) * 0.25 * 100) / 100
					rw.slider.Indicator.Size = UDim2.new((val - 0.25) / 11.75, 0, 0, 20)
					rw.slider.Value.Text = on and ("<" .. _fmt15m(disp)) or "OFF"
				end
			end
		end
		nectar.syncBoostVisual = _syncBoostVisual
		for _, nm in ipairs(_nectarMeta) do
			local k = nm.key
			local rf = instanceNew("Frame")
			rf.Size, rf.BackgroundColor3, rf.BorderSizePixel = UDim2.new(1, 0, 0, 27), Color3.fromRGB(24, 30, 42), 0
			rf.Parent = _boostListFrame
			local rc = instanceNew("UICorner")
			rc.CornerRadius = UDim.new(0, 5)
			rc.Parent = rf
			local rs = instanceNew("UIStroke")
			rs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			rs.Thickness = 1
			rs.Transparency = 0.55
			rs.Color = nm.color
			rs.Parent = rf
			local ic = instanceNew("ImageButton")
			ic.Size, ic.Position, ic.Image = UDim2.fromOffset(18, 18), UDim2.new(0, 6, 0.5, - 9), nm.icon
			ic.BackgroundTransparency, ic.ScaleType, ic.AutoButtonColor, ic.BorderSizePixel = 1, Enum.ScaleType.Fit, false, 0
			ic.Parent = rf
			local function _toggleBoost()
				nectar2[k .. "boost"] = not (nectar2[k .. "boost"] == true)
				_syncBoostVisual()
				if t3.planters then t3.planters() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end
			ic.MouseButton1Click:Connect(_toggleBoost)
			local sl = v3821(nm.name, {Box = rf}, function()
				_syncBoostVisual()
				if t3.planters then t3.planters() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end, 0.25, 12, nectar2, k .. "boostlow", {Left = true, Scale = true, Res = 0.25, Format = function(h) return "<" .. _fmt15m(h) end})
			sl.Instance.Position, sl.Instance.Size = UDim2.new(0, 29, 0.5, - 10), UDim2.new(1, - 61, 0, 20)
			nectar[nm.name .. "boostlow"] = sl
			local bg = instanceNew("TextButton")
			bg.Size, bg.Position = UDim2.fromOffset(24, 20), UDim2.new(1, - 28, 0.5, - 10)
			bg.BackgroundColor3, bg.TextColor3, bg.BorderSizePixel = Color3.fromRGB(40, 50, 70), Color3.new(1, 1, 1), 0
			bg.Font, bg.TextSize, bg.AutoButtonColor = Enum.Font.GothamBold, 10, false
			bg.Parent = rf
			local bgc = instanceNew("UICorner") bgc.CornerRadius = UDim.new(0, 4) bgc.Parent = bg
			bg.MouseButton1Click:Connect(_toggleBoost)
			_bRows[k] = {frame = rf, stroke = rs, icon = ic, slider = sl, badge = bg, color = nm.color}
		end
		_syncBoostVisual()
		v3814("icon / 3×: on/off  •  slider: trigger below", Nectar)
	end
	if v98 then
		t5.ToggleFolder(Nectar, true)
	end
	local cycles = {}
	planters.cycles = cycles
	local t296 = {}
	table.insert(t296, "None")
	for _, v in ipairs(t295) do
		table.insert(t296, v)
	end
	for i_ = 1, 5 do
		local v4654 = v3816("Cycle " .. i_, Planters)
		local v4655 = planters2.cycles["cycle" .. i_]
		cycles[i_] = v4654
		cycles["harvestatpercentage" .. i_] = v3818("Harvest At Percentage", v4654, t3.planters, v4655, "harvestatpercentage")
		cycles["harvestat" .. i_] = v3821("Harvest At", v4654, t3.planters, 1, 100, v4655, "harvestat", {
			Left = true
		})
		cycles["harvestaftertime" .. i_] = v3818("Harvest After Time", v4654, t3.planters, v4655, "harvestaftertime")
		cycles["timetoharvest" .. i_] = v3821("Time To Harvest (hours)", v4654, t3.planters, 1, 6, v4655, "timetoharvest", {
			Left = true
		})
		cycles["ignoresmoking" .. i_] = v3818("Don't Harvest Smoking", v4654, t3.planters, v4655, "ignoresmoking")
		for i_2 = 1, 3 do
			local v4657 = v4655["planter" .. i_2]
			v3813(v4654, 5)
			v3814("Planter " .. i_2, v4654)
			cycles["planter" .. i_ .. i_2] = v3820("Planter", v4654, t296, nil, t3.planters, v4657, "planter", {
				Planter = true,
				Width = 250
			})
			cycles["field" .. i_ .. i_2] = v3820("Field", v4654, t13, true, t3.planters, v4657, "field", {
				Field = true,
				Width = 250
			})
		end
	end
	local rewards = {}
	planters.rewards = rewards
	local rewards2 = t12.planters.rewards
	if type(rewards2) ~= "table" then rewards2 = {}; t12.planters.rewards = rewards2 end
	if type(rewards2.swirledp) ~= "table" then rewards2.swirledp = {} end
	if type(rewards2.causticp) ~= "table" then rewards2.causticp = {} end
	if type(rewards2.rewards) ~= "table" then rewards2.rewards = {} end
	if rewards2.stickerOnce == nil then rewards2.stickerOnce = false end
	if type(rewards2.stickerField) ~= "string" or rewards2.stickerField == "" then rewards2.stickerField = "Any free field"end
	local monthlyRewards = v3816("Monthly Rewards", Planters, v4618)
	rewards.enabled = v3818("Auto Monthly Rewards", monthlyRewards, t3.planters, rewards2, "enabled")
	if v98 then
		t5.ToggleFolder(monthlyRewards, true)
	end
	local _p16Ok, _p16Err = pcall(function()
		if type(t12.options) ~= "table" then t12.options = {} end
		if type(t12.options.periodic) ~= "table" then t12.options.periodic = {} end
		if type(t12.planters) ~= "table" then t12.planters = {} end
		if type(t12.planters.rewards) ~= "table" then t12.planters.rewards = {} end
		if t12.planters.rewards.smoothie == nil then t12.planters.rewards.smoothie = false end
		if t12.planters.rewards.stickerOnce == nil then t12.planters.rewards.stickerOnce = false end
		if t12.options.autoPlanterHarvest16 == nil then t12.options.autoPlanterHarvest16 = false end
		local PLANTER_CYCLES_16 = {
			{"Glue", "Candy Planter", {"Stump Field"}},
			{"Stinger", "Red Clay Planter", {"Clover Field", "Spider Field", "Cactus Field"}},
			{"Oil", "Hydroponic Planter", {"Sunflower Field"}},
			{"Enzymes", "Heat-Treated Planter", {"Pineapple Patch"}},
			{"Gumdrops", "Candy Planter", {"Stump Field"}},
			{"BlueExtract", "Hydroponic Planter", {"Blue Flower Field", "Bamboo Field", "Pine Tree Forest", "Stump Field"}},
			{"RedExtract", "Heat-Treated Planter", {"Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch"}},
			{"Neonberry", "Pesticide Planter", {"Stump Field", "Mountain Top Field", "Coconut Field"}},
			{"SuperSmoothie", "The Planter Of Plenty", {"Bamboo Field"}},
		}
		local PLANTER_EGG_KEYS_16 = {
			["Paper Planter"] = "PaperPlanter",
			["Ticket Planter"] = "TicketPlanter",
			["Sticker Planter"] = "StickerPlanter",
			["Festive Planter"] = "FestivePlanter",
			["Plastic Planter"] = "PlasticPlanter",
			["Candy Planter"] = "CandyPlanter",
			["Red Clay Planter"] = "Red ClayPlanter",
			["Blue Clay Planter"] = "Blue ClayPlanter",
			["Tacky Planter"] = "TackyPlanter",
			["Pesticide Planter"] = "PesticidePlanter",
			["Hydroponic Planter"] = "HydroponicPlanter",
			["Heat-Treated Planter"] = "Heat-TreatedPlanter",
			["Petal Planter"] = "PetalPlanter",
			["The Planter Of Plenty"] = "PlentyPlanter",
		}
		local function _getPlanterEggKey(potName)
			if not potName then return nil end
			local pWithSuffix = potName .. "Planter"
			local pNoSpaces = string.gsub(potName, "%s+", "")
			if t20 and type(t20.planters) == "table" then
				for k, p in t20.planters do
					if k == potName or k == pWithSuffix or string.gsub(k, "%s+", "") == pNoSpaces or (type(p) == "table" and (p.DisplayName == potName or p.DisplayName == (potName .. " Planter"))) then
						return k
					end
				end
			end
			return PLANTER_EGG_KEYS_16[potName] or PLANTER_EGG_KEYS_16[potName .. " Planter"] or potName
		end
		local WAX_COOLDOWNS_16 = {
			swirled = {
				["Plastic Planter"] = {field = "Coconut Field", cooldown = 2628000},
				["Candy Planter"] = {field = "Cactus Field", cooldown = 3110400},
				["Red Clay Planter"] = {field = "Sunflower Field", cooldown = 2628000},
				["Blue Clay Planter"] = {field = "Spider Field", cooldown = 2628000},
				["Tacky Planter"] = {field = "Pumpkin Patch", cooldown = 2628000},
				["Pesticide Planter"] = {field = "Strawberry Field", cooldown = 3110400},
				["Heat-Treated Planter"] = {field = "Blue Flower Field", cooldown = 3110400},
				["Hydroponic Planter"] = {field = "Mushroom Field", cooldown = 3110400},
				["Petal Planter"] = {field = "Strawberry Field", cooldown = 2628000},
			},
			caustic = {
				["Plastic Planter"] = {field = "Rose Field", cooldown = 2628000},
				["Candy Planter"] = {field = "Mountain Top Field", cooldown = 3110400},
				["Red Clay Planter"] = {field = "Clover Field", cooldown = 2628000},
				["Blue Clay Planter"] = {field = "Clover Field", cooldown = 2628000},
				["Tacky Planter"] = {field = "Bamboo Field", cooldown = 2628000},
				["Heat-Treated Planter"] = {field = "Coconut Field", cooldown = 3110400},
				["Hydroponic Planter"] = {field = "Coconut Field", cooldown = 3110400},
				["Petal Planter"] = {field = "Dandelion Field", cooldown = 2628000},
			},
		}
		local _planterTimerFile = "atlas1/planters-" .. LocalPlayer.Name .. ".json"
		local _planterTimers = {observed = {}, swirled = {}, caustic = {}, fieldIdx = {}, waxMeta = {}}
		if type(isfile) == "function" and type(readfile) == "function" then
			local okEx, ex = pcall(isfile, _planterTimerFile)
			if okEx and ex then
				local okRd, raw = pcall(readfile, _planterTimerFile)
				if okRd and type(raw) == "string" then
					local okDec, dec = pcall(HttpService.JSONDecode, HttpService, raw)
					if okDec and type(dec) == "table" then
						_planterTimers.observed = type(dec.observed) == "table" and dec.observed or {}
						_planterTimers.swirled = type(dec.swirled) == "table" and dec.swirled or {}
						_planterTimers.caustic = type(dec.caustic) == "table" and dec.caustic or {}
						_planterTimers.fieldIdx = type(dec.fieldIdx) == "table" and dec.fieldIdx or {}
						_planterTimers.waxMeta = type(dec.waxMeta) == "table" and dec.waxMeta or {}
					end
				end
			end
		end
		local function _saveCfg16()
			if u62 and type(writefile) == "function" then
				pcall(function()
					if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("atlas1") then
						makefolder("atlas1")
					end
					if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				end)
			end
		end
		local function _savePlanterTimers16()
			if type(writefile) ~= "function" then return end
			local okEnc, enc = pcall(HttpService.JSONEncode, HttpService, _planterTimers)
			if okEnc then
				pcall(function()
					if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("atlas1") then
						makefolder("atlas1")
					end
					writefile(_planterTimerFile, enc)
				end)
			end
		end
		local function _getEggs16()
			if ClientStatCache and ClientStatCache.Get then
				local ok, stats = pcall(u60, ClientStatCache.Get)
				if ok and type(stats) == "table" and type(stats.Eggs) == "table" then
					return stats.Eggs
				end
			end
			return {}
		end
		local function _getLivePlanters16()
			if type(CheckForNearbyHarvestablePlanters) ~= "function" then return {}, 0, {}, {} end
			local okUp, list = pcall(debug.getupvalue, CheckForNearbyHarvestablePlanters, 1)
			if not okUp or type(list) ~= "table" then return {}, 0, {}, {} end
			local activeCount, activePots, activeFields = 0, {}, {}
			for _, info in ipairs(list) do
				local stillAlive = info and info.IsMine and info.Active ~= false and not info.Collected and (not info.PotModel or info.PotModel.Parent ~= nil)
				if stillAlive then
					activeCount += 1
					local rawName = info.Type or (info.PotModel and info.PotModel.Name)
					local ek = _getPlanterEggKey(rawName)
					if ek then activePots[ek] = true end
					local fld = info.Field or (info.Pos and v67 and v67(info.Pos))
					if fld then activeFields[fld] = true end
				end
			end
			return list, activeCount, activePots, activeFields
		end
		local function _hasPlanter16(potName, eggs, activePots)
			local ek = _getPlanterEggKey(potName)
			local cnt = 0
			if type(eggs) == "table" then
				cnt = tonumber(eggs[ek]) or tonumber(eggs[potName]) or 0
			end
			local planted =(activePots and ek and activePots[ek] == true) or false
			return (cnt > 0) or planted, planted, cnt
		end
		local function _updateStats16()
			if ClientStatCache and ClientStatCache.Update then
				pcall(u60, ClientStatCache.Update)
			end
		end
		local function _flyPlanter16(pos, expectedField)
			local ch = LocalPlayer and LocalPlayer.Character
			local root = ch and ch:FindFirstChild("HumanoidRootPart")
			if not root then return false end
			local function _isAtTarget()
				if not (root and root.Parent) then return false end
				if expectedField and v67 then
					return v67(root.Position) == expectedField
				end
				return (root.Position - pos).Magnitude <= 12
			end
			if _isAtTarget() then return true end
			local moveCtx = {cancelled = false}
			if v132 then
				pcall(v132, moveCtx, pos, "Planter")
			end
			ch = LocalPlayer and LocalPlayer.Character
			root = ch and ch:FindFirstChild("HumanoidRootPart")
			return _isAtTarget()
		end
		local function _cycleETA16(key)
			local row = _planterTimers.observed and _planterTimers.observed[key]
			if not row or not row.interval or not row.last then return nil end
			return math.max(0, row.last + row.interval - os.time())
		end
		local function _snapshotEggs16()
			_updateStats16()
			local cur = _getEggs16()
			local copy = {}
			if type(cur) == "table" then
				for k, v in cur do
					if type(v) == "number" then
						copy[k] = v
					end
				end
			end
			return copy
		end
		local function _readEggDelta16(beforeEggs, afterEggs, key)
			if not key then return 0 end
			local b = tonumber(beforeEggs and beforeEggs[key]) or 0
			local a = tonumber(afterEggs and afterEggs[key]) or 0
			return a - b
		end
		local function _recordHarvest16(info, beforeEggs)
			if not info or not info.full then return end
			local nowTs = os.time()
			local changed = false
			local infoKey = _getPlanterEggKey(info.name)
			local hasBefore = type(beforeEggs) == "table" and next(beforeEggs) ~= nil
			_updateStats16()
			local afterEggs = _getEggs16()
			local function _checkAnyHit(ae)
				for _, kind in ipairs({"swirled", "caustic"}) do
					local wKey = (kind == "swirled") and "SwirledWax" or "CausticWax"
					local def = WAX_COOLDOWNS_16[kind][info.name]
					if not def then
						for pName, d in pairs(WAX_COOLDOWNS_16[kind]) do
							if _getPlanterEggKey(pName) == infoKey then def = d break end
						end
					end
					if def and info.field == def.field and _readEggDelta16(beforeEggs, ae, wKey) > 0 then
						return true
					end
				end
				for _, def in ipairs(PLANTER_CYCLES_16) do
					local key, potName, fields = def[1], def[2], def[3]
					if _getPlanterEggKey(potName) == infoKey and table.find(fields, info.field) and _readEggDelta16(beforeEggs, ae, key) > 0 then
						return true
					end
				end
				return false
			end
			-- If server stats lag right after pickup, wait once and refresh again before declaring a miss
			if hasBefore and not _checkAnyHit(afterEggs) then
				task.wait(0.85)
				_updateStats16()
				afterEggs = _getEggs16()
			end
			beforeEggs = beforeEggs or {}
			local confirmedDrops, missedDrops = {}, {}
			for _, kind in ipairs({"swirled", "caustic"}) do
				local wKey = (kind == "swirled") and "SwirledWax" or "CausticWax"
				local matchedPot, def = nil, WAX_COOLDOWNS_16[kind][info.name]
				if def then
					matchedPot = info.name
				else
					for pName, d in pairs(WAX_COOLDOWNS_16[kind]) do
						if _getPlanterEggKey(pName) == infoKey then
							matchedPot, def = pName, d
							break
						end
					end
				end
				if def and matchedPot and info.field == def.field then
					_planterTimers[kind] = _planterTimers[kind] or {}
					_planterTimers.waxMeta = _planterTimers.waxMeta or {}
					local metaKey = kind .. ":" .. matchedPot
					local delta = hasBefore and _readEggDelta16(beforeEggs, afterEggs, wKey) or 0
					if delta > 0 then
						_planterTimers[kind][matchedPot] = nowTs
						_planterTimers.waxMeta[metaKey] = {last = nowTs, verified = true, delta = delta, lastMiss = nil}
						table.insert(confirmedDrops, wKey .. " +" .. tostring(delta))
						changed = true
					elseif not hasBefore then
						-- No baseline snapshot available: keep conservative timestamp only if not already on cooldown
						local prev = _planterTimers[kind][matchedPot]
						if not prev or nowTs >= prev + def.cooldown then
							_planterTimers[kind][matchedPot] = nowTs
							_planterTimers.waxMeta[metaKey] = {last = nowTs, verified = false, delta = 0}
							changed = true
						end
					else
						local m = _planterTimers.waxMeta[metaKey] or {}
						m.lastMiss = nowTs
						m.verified = false
						_planterTimers.waxMeta[metaKey] = m
						table.insert(missedDrops, wKey)
						changed = true
					end
				end
			end
			for _, def in ipairs(PLANTER_CYCLES_16) do
				local key, potName, fields = def[1], def[2], def[3]
				local fieldHit = false
				for _, f in ipairs(fields) do
					if info.field == f then fieldHit = true break end
				end
				if fieldHit and (info.name == potName or infoKey == _getPlanterEggKey(potName)) then
					_planterTimers.observed = _planterTimers.observed or {}
					local row = _planterTimers.observed[key] or {}
					local delta = hasBefore and _readEggDelta16(beforeEggs, afterEggs, key) or 0
					if delta > 0 then
						if row.last and (nowTs - row.last) >= 3600 then
							row.interval = nowTs - row.last
						end
						row.last = nowTs
						row.lastDelta = delta
						row.verified = true
						row.lastMiss = nil
						_planterTimers.observed[key] = row
						table.insert(confirmedDrops, key .. " +" .. tostring(delta))
						changed = true
					elseif hasBefore then
						row.lastMiss = nowTs
						row.verified = false
						_planterTimers.observed[key] = row
						table.insert(missedDrops, key)
						changed = true
					end
				end
			end
			for _, extra in ipairs({
					{key = "Bitterberry", pot = "Pesticide Planter", field = "Strawberry Field"},
					{key = "LoadedDice", pot = "Tacky Planter", field = "Mountain Top Field"},
					{key = "LoadedDice", pot = "Heat-Treated Planter", field = "Mushroom Field"},
					{key = "LoadedDice", pot = "Hydroponic Planter", field = "Blue Flower Field"},
				}) do
				if info.field == extra.field and (info.name == extra.pot or infoKey == _getPlanterEggKey(extra.pot)) then
					local obsKey = extra.key .. ":" .. extra.pot
					_planterTimers.observed = _planterTimers.observed or {}
					local row = _planterTimers.observed[obsKey] or {}
					local delta = hasBefore and _readEggDelta16(beforeEggs, afterEggs, extra.key) or 0
					if delta > 0 then
						if row.last and (nowTs - row.last) >= 3600 then
							row.interval = nowTs - row.last
						end
						row.last = nowTs
						row.lastDelta = delta
						row.verified = true
						row.lastMiss = nil
						_planterTimers.observed[obsKey] = row
						table.insert(confirmedDrops, extra.key .. " +" .. tostring(delta))
						changed = true
					elseif hasBefore then
						row.lastMiss = nowTs
						row.verified = false
						_planterTimers.observed[obsKey] = row
						table.insert(missedDrops, extra.key)
						changed = true
					end
				end
			end
			if (info.name == "Sticker Planter" or infoKey == "StickerPlanter") and rewards2.stickerOnce then
				rewards2.stickerOnce = false
				_saveCfg16()
			end
			if t18 then
				t18._planterLastHarvest = {
					name = info.name,
					field = info.field,
					confirmed = confirmedDrops,
					missed = missedDrops,
					ts = nowTs
				}
			end
			if #confirmedDrops > 0 and t6 and t6.log then
				t6.log("Periodic Verified Collected:", table.concat(confirmedDrops, ", "), "@", tostring(info.field))
			elseif #missedDrops > 0 and t6 and t6.log then
				t6.log("Periodic Checked (no drop):", table.concat(missedDrops, ", "), "@", tostring(info.field))
			end
			if changed then _savePlanterTimers16() end
		end
		local pf = monthlyRewards
		local planterBusy = false
		local function _resolveRewardIcon(itemKey)
			if not itemKey then return nil end
			local cleanKey = string.gsub(itemKey, " ", "")
			local eggTypes = ReplicatedStorage:FindFirstChild("EggTypes")
			local decal = eggTypes and eggTypes:FindFirstChild(cleanKey .. "Icon")
			if decal and decal:IsA("Decal") and decal.Texture ~= "" then
				return decal.Texture
			end
			local info = t11 and t11.EggTypes and (t11.EggTypes[cleanKey] or t11.EggTypes[itemKey])
			local _icId = info and info.Icon and tostring(info.Icon):match("%d+")
			if _icId then
				return "rbxassetid://" .. _icId
			end
			return nil
		end
		local function _fmtShortCD(sec)
			if sec == nil then return "—"end
			sec = math.max(0, math.floor(sec))
			if sec <= 0 then return "Ready"end
			local d = sec // 86400
			local h =(sec // 3600) % 24
			local m =(sec // 60) % 60
			if d > 0 then
				return h > 0 and string.format("%dd %dh", d, h) or string.format("%dd", d)
			elseif h > 0 then
				return string.format("%dh %dm", h, m)
			end
			return string.format("%dm", math.max(1, m))
		end
		local function _fmtBaseCD(sec, prefix)
			if not sec or sec <= 0 then return "CD: obs"end
			local d = sec / 86400
			local p = prefix or ""
			if d >= 1 then
				return "CD: " .. p .. tostring(math.floor(d + 0.5)) .. "d"
			end
			return "CD: " .. p .. tostring(math.max(1, math.floor(sec / 3600 + 0.5))) .. "h"
		end
		local BASE_CYCLE_CD = {
			Glue = {sec = 604800, approx = ""},
			Oil = {sec = 2592000, approx = ""},
			Enzymes = {sec = 2592000, approx = ""},
			Stinger = {sec = 1209600, approx = ""},
			BlueExtract = {sec = 2592000, approx = ""},
			RedExtract = {sec = 2592000, approx = ""},
			Neonberry = {sec = 2592000, approx = ""},
			SuperSmoothie = {sec = 2592000, approx = ""},
			Bitterberry = {sec = 2592000, approx = ""},
			LoadedDice = {sec = 2592000, approx = ""},
		}
		local function _syncWaxFlag(kind)
			local tbl =(kind == "swirled") and rewards2.swirledp or rewards2.causticp
			local hasAny = false
			if type(tbl) == "table" then
				for _, v in tbl do
					if v then hasAny = true break end
				end
			end
			rewards2[kind] = hasAny
		end
		local _entries = {}
		for _, def in ipairs(PLANTER_CYCLES_16) do
			local key, potName, fields = def[1], def[2], def[3]
			local displayNm = key:gsub("(%l)(%u)", "%1 %2")
			local baseInfo = BASE_CYCLE_CD[key]
			table.insert(_entries, {
				id = "core:" .. key,
				group = "Core",
				rewardKey = key,
				displayName = displayNm,
				planter = potName,
				field = fields[1],
				fields = fields,
				baseSec = baseInfo and baseInfo.sec or nil,
				baseApprox = baseInfo and baseInfo.approx or "",
				getOn = function()
					if key == "SuperSmoothie" then return rewards2.smoothie == true end
					return t12.options.periodic[key] == true
				end,
				setOn = function(on, skipSave)
					if key == "SuperSmoothie" then
						rewards2.smoothie = on
					else
						t12.options.periodic[key] = on
					end
					if not skipSave then _saveCfg16() end
				end,
				getETA = function()
					local row = _planterTimers.observed and _planterTimers.observed[key]
					local eta = _cycleETA16(key)
					local usedBase =(row and row.interval) or (baseInfo and baseInfo.sec) or nil
					if eta == nil and row and row.last and usedBase then
						eta = math.max(0, row.last + usedBase - os.time())
					end
					if eta ~= nil then
						return eta, usedBase, (eta <= 0) and "ready" or "claimed"
					end
					if row and row.lastMiss and (os.time() - row.lastMiss) < 86400 then
						return math.max(0, row.lastMiss + 86400 - os.time()), usedBase, "missed"
					end
					return nil, usedBase, "unclaimed"
				end,
				getVerifyTag = function()
					local row = _planterTimers.observed and _planterTimers.observed[key]
					if row and row.verified == true then return " ✓" end
					if row and row.lastMiss and (not row.last or row.lastMiss > row.last) then return " ?" end
					return ""
				end,
			})
		end
		for _, extra in ipairs({
				{key = "Bitterberry", nm = "Bitterberry", pot = "Pesticide Planter", field = "Strawberry Field", sec = 2592000, approx = ""},
				{key = "LoadedDice", nm = "Loaded Dice", pot = "Tacky Planter", field = "Mountain Top Field", sec = 2592000, approx = ""},
				{key = "LoadedDice", nm = "Loaded Dice", pot = "Heat-Treated Planter", field = "Mushroom Field", sec = 86400, approx = "~"},
				{key = "LoadedDice", nm = "Loaded Dice", pot = "Hydroponic Planter", field = "Blue Flower Field", sec = 86400, approx = "~"},
			}) do
			local cfgKey = extra.nm
			table.insert(_entries, {
				id = "extra:" .. extra.key .. ":" .. extra.pot,
				group = "Core",
				rewardKey = extra.key,
				displayName = extra.nm,
				planter = extra.pot,
				field = extra.field,
				fields = {extra.field},
				baseSec = extra.sec,
				baseApprox = extra.approx,
				getOn = function() return rewards2.rewards[cfgKey] == true end,
				setOn = function(on, skipSave)
					rewards2.rewards[cfgKey] = on
					if not skipSave then _saveCfg16() end
				end,
				getETA = function()
					local obsKey = extra.key .. ":" .. extra.pot
					local row = _planterTimers.observed and _planterTimers.observed[obsKey]
					if row and row.last then
						local iv = row.interval or extra.sec
						local rem = math.max(0, row.last + iv - os.time())
						return rem, iv, (rem <= 0) and "ready" or "claimed"
					end
					if row and row.lastMiss and (os.time() - row.lastMiss) < 86400 then
						return math.max(0, row.lastMiss + 86400 - os.time()), extra.sec, "missed"
					end
					return nil, extra.sec, "unclaimed"
				end,
				getVerifyTag = function()
					local obsKey = extra.key .. ":" .. extra.pot
					local row = _planterTimers.observed and _planterTimers.observed[obsKey]
					if row and row.verified == true then return " ✓" end
					if row and row.lastMiss and (not row.last or row.lastMiss > row.last) then return " ?" end
					return ""
				end,
			})
		end
		for _, kindSpec in ipairs({
				{kind = "swirled", group = "Swirled", key = "SwirledWax", nm = "Swirled Wax", tblName = "swirledp"},
				{kind = "caustic", group = "Caustic", key = "CausticWax", nm = "Caustic Wax", tblName = "causticp"},
			}) do
			local pots = {}
			for pot in pairs(WAX_COOLDOWNS_16[kindSpec.kind]) do table.insert(pots, pot) end
			table.sort(pots)
			for _, pot in ipairs(pots) do
				local def = WAX_COOLDOWNS_16[kindSpec.kind][pot]
				table.insert(_entries, {
					id = kindSpec.kind .. ":" .. pot,
					group = kindSpec.group,
					rewardKey = kindSpec.key,
					displayName = kindSpec.nm,
					planter = pot,
					field = def.field,
					fields = {def.field},
					baseSec = def.cooldown,
					baseApprox = "",
					getOn = function()
						return (rewards2[kindSpec.tblName] and rewards2[kindSpec.tblName][pot]) == true
					end,
					setOn = function(on, skipSave)
						rewards2[kindSpec.tblName] = rewards2[kindSpec.tblName] or {}
						rewards2[kindSpec.tblName][pot] = on and true or nil
						_syncWaxFlag(kindSpec.kind)
						if not skipSave then _saveCfg16() end
					end,
					getETA = function()
						local stamp =(_planterTimers[kindSpec.kind] or {})[pot]
						if stamp then
							local rem = math.max(0, stamp + def.cooldown - os.time())
							return rem, def.cooldown, (rem <= 0) and "ready" or "claimed"
						end
						local meta = _planterTimers.waxMeta and _planterTimers.waxMeta[kindSpec.kind .. ":" .. pot]
						if meta and meta.lastMiss and (os.time() - meta.lastMiss) < 86400 then
							return math.max(0, meta.lastMiss + 86400 - os.time()), def.cooldown, "missed"
						end
						return nil, def.cooldown, "unclaimed"
					end,
					getVerifyTag = function()
						local meta = _planterTimers.waxMeta and _planterTimers.waxMeta[kindSpec.kind .. ":" .. pot]
						if meta and meta.verified == true then return " ✓" end
						if meta and meta.lastMiss then return " ?" end
						return ""
					end,
				})
			end
		end
		table.insert(_entries, 1, {
			id = "once:StickerPlanter",
			group = "Sticker",
			rewardKey = "Sticker",
			displayName = "Sticker",
			planter = "Sticker Planter",
			field = rewards2.stickerField or "Any free field",
			fields = {},
			isStickerOnce = true,
			baseSec = nil,
			baseApprox = "",
			getOn = function() return rewards2.stickerOnce == true end,
			setOn = function(on, skipSave)
				rewards2.stickerOnce = on and true or false
				if not skipSave then _saveCfg16() end
			end,
			getETA = function() return nil, nil end,
		})
		local _stickerFieldsList = {}
		if type(t13) == "table" then
			for k, v in t13 do
				local nm = type(v) == "string" and v or (type(k) == "string" and k or nil)
				if nm and nm ~= "None" then table.insert(_stickerFieldsList, nm) end
			end
			table.sort(_stickerFieldsList)
		end
		local rowCards = {}
		for idx, entry in ipairs(_entries) do
			table.insert(rowCards, {entry = entry, order = idx})
		end
		local renderList = function()
			-- Status & On header summary text removed per user request; individual rows carry clear color states.
		end
		t8._monthlyApi = {
			entries = _entries,
			rewards2 = rewards2,
			getEggs = _getEggs16,
			snapshotEggs = _snapshotEggs16,
			getEggKey = _getPlanterEggKey,
			getLivePlanters = _getLivePlanters16,
			hasPlanter = _hasPlanter16,
			fmtShortCD = _fmtShortCD,
			fmtBaseCD = _fmtBaseCD,
			resolveIcon = _resolveRewardIcon,
			saveCfg = _saveCfg16,
			refreshSummary = renderList,
			fieldsList = _stickerFieldsList,
		}
		v3823("Configure Rewards", "Monthly Rewards", pf, rewards2, "rewards")
		local function _harvestReadyPlanters()
			if planterBusy then return "Busy"end
			if type(CheckForNearbyHarvestablePlanters) ~= "function" then return "Planter module missing"end
			local okUp, list = pcall(debug.getupvalue, CheckForNearbyHarvestablePlanters, 1)
			if not okUp or type(list) ~= "table" then return "Planter list unavailable"end
			planterBusy = true
			local collected = 0
			pcall(function()
				for _, info in ipairs(list) do
					if info and info.IsMine and info.Active ~= false and not info.Collected and (tonumber(info.GrowthPercent) or 0) >= 0.999 and info.Pos and info.ActorID then
						local beforeEggs = _snapshotEggs16()
						if _flyPlanter16(info.Pos) then
							pcall(function() Events.PlanterModelCollect:FireServer(info.ActorID) end)
							local w0 = os.clock()
							local potModel = info.PotModel
							while os.clock() - w0 < 4.5 do
								if info.Active == false or (potModel and not potModel.Parent) then
									break
								end
								task.wait(0.25)
							end
							task.wait(0.6)
							local fieldName = info.Field or (info.Pos and v67 and v67(info.Pos))
							_recordHarvest16({full = true, name = info.Type or (info.PotModel and info.PotModel.Name), field = fieldName}, beforeEggs)
							collected += 1
						end
					end
				end
			end)
			planterBusy = false
			return "Harvested: " .. tostring(collected)
		end
		local _lastPlantAttempt16 = {}
		local function _plantNextDueCycle()
			if planterBusy then return "Busy"end
			local zones = workspace:FindFirstChild("FlowerZones")
			if not zones then return "FlowerZones missing"end
			planterBusy = true
			local planted = "No due cycles"
			pcall(function()
				local _, liveCount, activePots, activeFields = _getLivePlanters16()
				if liveCount >= 3 then
					planted = "Planters full (3/3)"
					return
				end
				local eggs = _getEggs16()
				local nowClock16 = os.clock()
				for ek, lt in _lastPlantAttempt16 do
					if (nowClock16 - lt) >= 15 then _lastPlantAttempt16[ek] = nil end
				end
				local due = {}
				for idx, entry in ipairs(_entries) do
					if entry.getOn() then
						local lastTry = _lastPlantAttempt16[entry.id]
						if not lastTry or (nowClock16 - lastTry) >= 15 then
							local eta = entry.getETA()
							if eta == nil or eta <= 0 then
								local owned, isPlanted = _hasPlanter16(entry.planter, eggs, activePots)
								if owned and not isPlanted then
									table.insert(due, {entry = entry, eta = eta, idx = idx})
								end
							end
						end
					end
				end
				table.sort(due, function(a, b)
					local ar =(a.eta ~= nil and a.eta <= 0)
					local br =(b.eta ~= nil and b.eta <= 0)
					if ar ~= br then return ar end
					return a.idx < b.idx
				end)
				_planterTimers.fieldIdx = _planterTimers.fieldIdx or {}
				local blFields = t12 and t12.planters and t12.planters.nectar and t12.planters.nectar.blacklistedfields
				for _, item in ipairs(due) do
					local entry = item.entry
					local flds
					if entry.isStickerOnce then
						local picked = rewards2.stickerField
						if picked and picked ~= "Any free field" and zones:FindFirstChild(picked) then
							flds = {picked}
						else
							flds = _stickerFieldsList
						end
					else
						flds = entry.fields or {entry.field}
					end
					if not flds or #flds == 0 then continue end
					local startIdx =((_planterTimers.fieldIdx[entry.id] or 0) % #flds) + 1
					local chosenField, nextIdx = nil, startIdx
					for step = 0, #flds - 1 do
						local fIdx =((startIdx - 1 + step) % #flds) + 1
						local candidate = flds[fIdx]
						local allowCand = not (entry.isStickerOnce and (not rewards2.stickerField or rewards2.stickerField == "Any free field") and blFields and blFields[candidate])
						if candidate and allowCand and not activeFields[candidate] and zones:FindFirstChild(candidate) then
							chosenField = candidate
							nextIdx = fIdx
							break
						end
					end
					if chosenField then
						local zone = zones:FindFirstChild(chosenField)
						if zone then
							t18._activePlanterTask = { kind = "periodic", label = "Periodic: Monthly Rewards", detail = entry.displayName .. " (" .. entry.planter .. " @ " .. chosenField .. ")", ts = os.clock() }
							_lastPlantAttempt16[entry.id] = os.clock()
							if _flyPlanter16(zone.Position, chosenField) then
								local chNow = LocalPlayer and LocalPlayer.Character
								local hrpNow = chNow and chNow:FindFirstChild("HumanoidRootPart")
								if not (hrpNow and v67 and v67(hrpNow.Position) == chosenField) then
									continue
								end
								local targetKey = _getPlanterEggKey(entry.planter)
								pcall(function() Events.PlayerActivesCommand:FireServer({Name = entry.planter}) end)
								local confirmed = false
								local waitStart = os.clock()
								while os.clock() - waitStart < 6.0 do
									task.wait(0.35)
									local _, newLiveCount, newActivePots = _getLivePlanters16()
									if (targetKey and newActivePots[targetKey]) or newLiveCount > liveCount then
										confirmed = true
										break
									end
								end
								if confirmed then
									_planterTimers.fieldIdx[entry.id] = nextIdx
									_savePlanterTimers16()
									planted = "Planted " .. entry.planter .. " (" .. entry.displayName .. ") @ " .. chosenField
									break
								end
							end
						end
					end
				end
			end)
			planterBusy = false
			return planted
		end
		local function _printTimers()
			local lines = {}
			for _, rec in ipairs(rowCards) do
				local e = rec.entry
				local eta = e.getETA()
				local vTag = (e.getVerifyTag and e.getVerifyTag()) or ""
				table.insert(lines, e.displayName .. " (" .. e.planter:gsub(" Planter", "") .. "): " .. _fmtShortCD(eta) .. vTag)
			end
			t6.log("Periodic timers: " .. table.concat(lines, " | "))
		end
		v3817("Print Timers", pf, _printTimers)
		_G.AtlasPlanters16 = {
			harvestReady = _harvestReadyPlanters,
			plantNextDue = _plantNextDueCycle,
			cycleETA = _cycleETA16,
			recordHarvest = _recordHarvest16,
			snapshotEggs = _snapshotEggs16,
			printTimers = _printTimers,
		}
		renderList()
		t9:Add("WaxTimers16", function()
			while pf.Instance and pf.Instance.Parent do
				if pf.Open then
					pcall(renderList)
				end
				task.wait(10)
			end
		end)
		t5.RefreshFolder(pf)
		if v98 then
			t5.ToggleFolder(pf, true)
		end
	end)
	if not _p16Ok then
		warn("[AtlasPlanters16] init failed: " .. tostring(_p16Err))
	end
end
