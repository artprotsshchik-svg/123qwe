-- [AtlasV2 Module] 05_ui/05_tab_farming.luau
-- Domain: ui | Orig Lines: 62111-67168 | Farming, Smart Boost Logic, Snowflakes, Priority Loot
	local Farming, v4527 = v3815("Farming", "rbxassetid://3967304192", true)
	local puffshrooms = t12.puffshrooms
	local autofarm = t12.autofarm
	local convert = t12.convert
	local sprouts = t12.sprouts
	local beesmas = t12.beesmas
	local face = t12.face
	local misc = t12.misc
	do
		local Farming2 = v3816("Farming", Farming)
		farming.farmingfolder = Farming2
		local _fieldCancelTasks = {
			setfield = true, movetofield = true, farm = true, token = true,
			leaves = true, bubbles = true, flames = true, marks = true,
			balloons = true, clouds = true, precise = true, precisemark = true,
			sprinklers = true, petals = true, fuzzbombs = true, coconuts = true,
		}
		local function v4536(p694, p695)
			if p695 ~= p694 then
				local suppressed = (t18 and t18._suppressPresetSave)
				if not suppressed then
					if _G._AtlasInvalidateFarmPosPattern then pcall(_G._AtlasInvalidateFarmPosPattern) end
					if farming.refreshFarmPosLabel then
						pcall(farming.refreshFarmPosLabel)
					end
					if type(p694) == "string" and t13 and t13[p694] then
						pcall(v123, p694, true)
					end
				end
				if t1 and t1.task1 and _fieldCancelTasks[t1.task1.name] then
					t1.context.cancelled = true
				end
				if not suppressed and _G.AtlasSavePreset then
					pcall(_G.AtlasSavePreset, true)
				end
			end
		end
		local function _onAuxFieldChanged(p694, p695)
			if p695 ~= p694 then
				if autofarm.multiplefields and t1 and t1.task1 and t1.task1.name == "setfield" then
					t1.context.cancelled = true
				end
				if not (t18 and t18._suppressPresetSave) and _G.AtlasSavePreset then
					pcall(_G.AtlasSavePreset, true)
				end
			end
		end
		farming.field1 = v3820("Field 1", Farming2, t13, true, v4536, autofarm, "field1", {
			Field = true
		})
		farming.field2 = v3820("Field 2", Farming2, t13, true, _onAuxFieldChanged, autofarm, "field2", {
			Field = true,
			Start = "None"
		})
		farming.field3 = v3820("Field 3", Farming2, t13, true, _onAuxFieldChanged, autofarm, "field3", {
			Field = true,
			Start = "None"
		})
		farming.fieldinterval = v3821("Field Interval (minutes)", Farming2, nil, 1, 60, autofarm, "fieldinterval", {
			Left = true
		})
		if autofarm.smartFieldOverride == nil then autofarm.smartFieldOverride = false end
		farming.smartFieldOverride = v3818("Smart Field Override", Farming2, function()
			if t1 and t1.task1 and t1.task1.name == "setfield" then
				t1.context.cancelled = true
			end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset, true) end
		end, autofarm, "smartFieldOverride", {
			Tooltip = "If the chosen field has full nectar (>=98%) and no active field boost,\nsmartly switches back to Field 1 or another useful field."
		})
		farming.autofarm = v3818("Autofarm", Farming2, function(p696)
			if not p696 then
				t1.context.cancelled = true
			end
		end, autofarm, "enabled")
		farming.sprinklers = v3818("Auto Sprinkler", Farming2, function(p697)
			t1:Cancel("sprinklers", p697, t1.task2, "cancelled2", true)
		end, autofarm, "sprinklers")
		farming.autodig = v3818("Auto Dig", Farming2, function(p698)
			if p698 and not t9:Get("autodig") then
				t9:Add("autodig", function()
					local LocalCollect = t11.LocalCollect
					while RunService.Heartbeat:Wait() do
						if u27 and not u31 and not _G._AtlasScytheHoldDig then
							u60(LocalCollect)
							wait(0.1)
						end
					end
				end)
			elseif not p698 then
				t9:Cancel("autodig")
			end
		end, autofarm, "autodig")
		if autofarm.farmposenabled == nil then autofarm.farmposenabled = false end
		if autofarm.farmposition == nil then autofarm.farmposition = false end
		if tonumber(autofarm.farmposradius) == nil then autofarm.farmposradius = 25 end
		if type(autofarm.farmposdir) ~= "string" or autofarm.farmposdir == "" then autofarm.farmposdir = "Center" end
		if autofarm.farmposmode ~= "Custom" and autofarm.farmposmode ~= "Direction" then
			autofarm.farmposmode = (type(autofarm.farmposition) == "table" and tonumber(autofarm.farmposition.X)) and "Custom" or "Direction"
		end
		local _farmPosLbl = v3814("Pos: Direction (Center)", Farming2)
		local _dirBtns = {}
		local _dirDefs = {
			{"Up-Left", "↖"}, {"Up", "↑"}, {"Up-Right", "↗"},
			{"Left", "←"}, {"Center", "●"}, {"Right", "→"},
			{"Down-Left", "↙"}, {"Down", "↓"}, {"Down-Right", "↘"},
		}
		local function _refreshFarmPosLabel()
			local mode = autofarm.farmposmode or "Direction"
			local dir = autofarm.farmposdir or "Center"
			local rad = math.clamp(tonumber(autofarm.farmposradius) or 25, 10, 60)
			if _farmPosLbl and _farmPosLbl.Parent then
				if mode == "Custom" then
					local fp = autofarm.farmposition
					if type(fp) == "table" and tonumber(fp.X) and tonumber(fp.Z) then
						local fName = (type(fp.Field) == "string" and fp.Field ~= "") and fp.Field or "?"
						_farmPosLbl.Text = string.format("Near: Custom %s (r=%d)", fName, rad)
						_farmPosLbl.TextColor3 = autofarm.farmposenabled and Color3.fromRGB(130, 210, 155) or Color3.fromRGB(205, 208, 218)
					else
						_farmPosLbl.Text = string.format("Near: %s • %s (r=%d)", tostring(u65 or autofarm.field1 or "Field"), dir, rad)
						_farmPosLbl.TextColor3 = autofarm.farmposenabled and Color3.fromRGB(130, 210, 155) or Color3.fromRGB(185, 190, 204)
					end
				else
					_farmPosLbl.Text = string.format("Near: %s • %s (r=%d)", tostring(u65 or autofarm.field1 or "Field"), dir, rad)
					_farmPosLbl.TextColor3 = autofarm.farmposenabled and Color3.fromRGB(130, 210, 155) or Color3.fromRGB(185, 190, 204)
				end
			end
			for dKey, btn in pairs(_dirBtns) do
				if btn and btn.Parent then
					local active = (mode == "Direction" and dir == dKey)
					btn.BackgroundColor3 = active and Color3.fromRGB(52, 118, 196) or Color3.fromRGB(36, 40, 50)
					btn.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 198, 216)
				end
			end
		end
		farming.refreshFarmPosLabel = _refreshFarmPosLabel
		farming.farmposenabled = v3818("Farm Near Position", Farming2, function(on)
			if on and autofarm.farmposmode == "Custom" and not (type(autofarm.farmposition) == "table" and tonumber(autofarm.farmposition.X)) then
				autofarm.farmposmode = "Direction"
			end
			if _G._AtlasInvalidateFarmPosPattern then pcall(_G._AtlasInvalidateFarmPosPattern) end
			_refreshFarmPosLabel()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, autofarm, "farmposenabled", {
			Tooltip = "During free time (no urgent tokens/events), farms smoothly\naround the chosen 9-way field sector or custom position.\nTokens, sprinklers, flames & events still work on the full field."
		})
		farming.farmposradius = v3821("Farm Position Radius", Farming2, function()
			if _G._AtlasInvalidateFarmPosPattern then pcall(_G._AtlasInvalidateFarmPosPattern) end
			_refreshFarmPosLabel()
		end, 10, 60, autofarm, "farmposradius", {
			Left = true
		})
		local _dirGrid = instanceNew("Frame")
		_dirGrid.BackgroundTransparency = 1
		_dirGrid.Size = UDim2.new(1, -4, 0, 74)
		_dirGrid.Parent = Farming2.Box
		local _dgLayout = instanceNew("UIGridLayout")
		_dgLayout.CellSize = UDim2.new(0.333, -3, 0, 22)
		_dgLayout.CellPadding = UDim2.fromOffset(3, 3)
		_dgLayout.FillDirectionMaxCells = 3
		_dgLayout.SortOrder = Enum.SortOrder.LayoutOrder
		_dgLayout.Parent = _dirGrid
		local _dirConns = {}
		for idx, def in ipairs(_dirDefs) do
			local dKey, dGlyph = def[1], def[2]
			local db = instanceNew("TextButton")
			db.AutoButtonColor = true
			db.BorderSizePixel = 0
			db.LayoutOrder = idx
			db.Font = Enum.Font.GothamBold
			db.TextSize = 11
			db.Text = dGlyph .. " " .. dKey:gsub("Down%-", "D-"):gsub("Up%-", "U-")
			db.Parent = _dirGrid
			local dbc = instanceNew("UICorner"); dbc.CornerRadius = UDim.new(0, 4); dbc.Parent = db
			_dirBtns[dKey] = db
			table.insert(_dirConns, db.MouseButton1Click:Connect(function()
				autofarm.farmposmode = "Direction"
				autofarm.farmposdir = dKey
				if not autofarm.farmposenabled and farming.farmposenabled then
					t5.ToggleSwitch(farming.farmposenabled, true)
				end
				if _G._AtlasInvalidateFarmPosPattern then pcall(_G._AtlasInvalidateFarmPosPattern) end
				_refreshFarmPosLabel()
				if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
			end))
		end
		_dirGrid.Destroying:Once(function()
			for _, c in ipairs(_dirConns) do pcall(c.Disconnect, c) end
			table.clear(_dirConns)
		end)
		local _fpBtnRow = instanceNew("Frame")
		_fpBtnRow.BackgroundTransparency = 1
		_fpBtnRow.Size = UDim2.new(1, -4, 0, 22)
		_fpBtnRow.Parent = Farming2.Box
		local _fpSetBtn = v3817("Set Custom Pos", Farming2, function()
			if not HumanoidRootPart then return end
			local pos = HumanoidRootPart.Position
			autofarm.farmposmode = "Custom"
			autofarm.farmposition = {
				X = math.floor(pos.X * 10 + 0.5) / 10,
				Y = math.floor(pos.Y * 10 + 0.5) / 10,
				Z = math.floor(pos.Z * 10 + 0.5) / 10,
				Field = v67(pos) or autofarm.field1,
			}
			if not autofarm.farmposenabled and farming.farmposenabled then
				t5.ToggleSwitch(farming.farmposenabled, true)
			end
			if _G._AtlasInvalidateFarmPosPattern then pcall(_G._AtlasInvalidateFarmPosPattern) end
			_refreshFarmPosLabel()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end)
		local _fpClrBtn = v3817("Reset to Center", Farming2, function()
			autofarm.farmposition = false
			autofarm.farmposmode = "Direction"
			autofarm.farmposdir = "Center"
			if _G._AtlasInvalidateFarmPosPattern then pcall(_G._AtlasInvalidateFarmPosPattern) end
			_refreshFarmPosLabel()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end)
		_fpSetBtn.Parent = _fpBtnRow
		_fpSetBtn.Position = UDim2.fromOffset(0, 0)
		_fpSetBtn.Size = UDim2.new(0.5, -3, 0, 20)
		_fpClrBtn.Parent = _fpBtnRow
		_fpClrBtn.Position = UDim2.new(0.5, 3, 0, 0)
		_fpClrBtn.Size = UDim2.new(0.5, -3, 0, 20)
		_refreshFarmPosLabel()
		if autofarm.autorotatefield == nil then
			autofarm.autorotatefield = false
		end
		t5.ToggleFolder(Farming2, true)
	end
	do
		if type(t12.snowflakes) ~= "table" then t12.snowflakes = {} end
		if type(t12.snowflakes.interrupts) ~= "table" then
			t12.snowflakes.interrupts = {
				["Rare Tokens"] = true,
				["Planters"] = true,
				["Meteor Shower"] = true,
				["Bosses"] = true,
				["Kill Monsters"] = true,
				["Stick Bug"] = true,
				["Snowbear"] = true,
				["Robo Party"] = true,
			}
		end
		if t12.snowflakes.interrupts["Planters"] == nil then t12.snowflakes.interrupts["Planters"] = true end
		local allowIntFolder = v3816("Allow Interrupts", Farming, v4527)
		t8._allowInterruptsFolder = allowIntFolder
		farming.snowflakesInterrupts = v3820("Snowflakes — Interrupts", allowIntFolder, {
			"Rare Tokens",
			"Planters",
			"Meteor Shower",
			"Bosses",
			"Kill Monsters",
			"Stick Bug",
			"Snowbear",
			"Robo Party",
		}, nil, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.snowflakes, "interrupts", {
			Multiple = true,
			Width = 240,
			Tooltip = "Absolute priority over Snowflake Farm. Planter harvesting/loot is always protected."
		})
	end
	;(function()
		local INSPIRE_BUFF_DUR = 5.0
		local INSPIRE_TOKEN_LIFE = 4.0
		local smartPanel = v3816("Boost Token Smart Logic", Farming, v4527)
		-- Ensure defaults (preserve all legacy config keys for preset compatibility)
		if t12.autofarm.smartInspire == nil then t12.autofarm.smartInspire = true end
		if t12.autofarm.inspirePriority == nil then t12.autofarm.inspirePriority = 3 end
		t12.autofarm.inspirePriority = math.clamp(math.floor((tonumber(t12.autofarm.inspirePriority) or 3) + 0.5), 1, 4)
		if t12.autofarm.inspireIncludeDuped == nil then t12.autofarm.inspireIncludeDuped = true end
		if t12.autofarm.inspireSrcStar == nil then t12.autofarm.inspireSrcStar = true end
		if t12.autofarm.inspireSrcBeesmas == nil then t12.autofarm.inspireSrcBeesmas = true end
		if t12.autofarm.inspireSrcMap == nil then t12.autofarm.inspireSrcMap = true end
		if t12.autofarm.inspireSrcLob == nil then t12.autofarm.inspireSrcLob = true end
		if t12.autofarm.inspireSrcDuped == nil then t12.autofarm.inspireSrcDuped = (t12.autofarm.inspireIncludeDuped ~= false) end
		t12.autofarm.inspireIncludeDuped = (t12.autofarm.inspireSrcDuped == true)
		local _defaultInspSrcOrder = {star = 1, beesmas = 2, token = 3, lob = 4, duped = 5}
		if type(t12.autofarm.inspireSrcOrder) ~= "table" then t12.autofarm.inspireSrcOrder = {} end
		for sk, sv in _defaultInspSrcOrder do
			local cur = tonumber(t12.autofarm.inspireSrcOrder[sk])
			t12.autofarm.inspireSrcOrder[sk] = cur and math.clamp(math.floor(cur + 0.5), 1, 5) or sv
		end
		if t12.autofarm.inspireWarnSec == nil then t12.autofarm.inspireWarnSec = 1.5 end
		t12.autofarm.inspireWarnSec = math.clamp(tonumber(t12.autofarm.inspireWarnSec) or 1.5, 0.1, INSPIRE_BUFF_DUR)
		if t12.autofarm.inspireExpiryMargin == nil then t12.autofarm.inspireExpiryMargin = 0.50 end
		t12.autofarm.inspireExpiryMargin = math.clamp(tonumber(t12.autofarm.inspireExpiryMargin) or 0.50, 0.10, 1.50)
		if t12.autofarm.inspireTLSaveExp == nil then t12.autofarm.inspireTLSaveExp = true end
		if t12.autofarm.inspireWaitFirstOnly == nil then t12.autofarm.inspireWaitFirstOnly = true end
		if t12.autofarm.inspireHoldSingle == nil then t12.autofarm.inspireHoldSingle = true end
		if t12.autofarm.inspireHoldSingleMaxStack == nil then t12.autofarm.inspireHoldSingleMaxStack = 0 end
		t12.autofarm.inspireHoldSingleMaxStack = math.clamp(math.floor((tonumber(t12.autofarm.inspireHoldSingleMaxStack) or 0) + 0.5), 0, 10)
		if t12.autofarm.inspireDeferNonMap == nil then t12.autofarm.inspireDeferNonMap = false end
		if t12.autofarm.inspireSaveBuffs == nil then t12.autofarm.inspireSaveBuffs = true end
		if t12.autofarm.inspireAvoidTLMulti == nil then t12.autofarm.inspireAvoidTLMulti = true end
		if t12.autofarm.inspireForceOnDying == nil then t12.autofarm.inspireForceOnDying = true end
		if t12.autofarm.inspireTLMinCount == nil then t12.autofarm.inspireTLMinCount = 2 end
		t12.autofarm.inspireTLMinCount = math.clamp(math.floor((tonumber(t12.autofarm.inspireTLMinCount) or 2) + 0.5), 1, 6)
		if t12.autofarm.inspireTLMaxCount == nil then t12.autofarm.inspireTLMaxCount = 4 end
		t12.autofarm.inspireTLMaxCount = math.clamp(math.floor((tonumber(t12.autofarm.inspireTLMaxCount) or 4) + 0.5), 2, 10)
		if t12.autofarm.inspireTLStackLimit == nil then t12.autofarm.inspireTLStackLimit = 6 end
		t12.autofarm.inspireTLStackLimit = math.clamp(math.floor((tonumber(t12.autofarm.inspireTLStackLimit) or 6) + 0.5), 1, 15)
		if t12.autofarm.inspireEmergDyingCount == nil then t12.autofarm.inspireEmergDyingCount = 2 end
		t12.autofarm.inspireEmergDyingCount = math.clamp(math.floor((tonumber(t12.autofarm.inspireEmergDyingCount) or 2) + 0.5), 1, 6)
		if t12.autofarm.smartSmileyChoice == nil then t12.autofarm.smartSmileyChoice = true end
		if t12.autofarm.smartPreciseMark == nil then t12.autofarm.smartPreciseMark = true end
		if t12.autofarm.inspireStarHoldTokens == nil then t12.autofarm.inspireStarHoldTokens = 5 end
		t12.autofarm.inspireStarHoldTokens = math.clamp(math.floor((tonumber(t12.autofarm.inspireStarHoldTokens) or 5) + 0.5), 1, 20)
		t12.autofarm.inspireUseMatrix = false
		t12.autofarm.smartCenterAnchor = false

		if t12.autofarm.smartBoostExt == nil then t12.autofarm.smartBoostExt = true end
		if t12.autofarm.boostExtRed == nil then t12.autofarm.boostExtRed = false end
		if t12.autofarm.boostExtBlue == nil then t12.autofarm.boostExtBlue = true end
		if t12.autofarm.boostExtWhite == nil then t12.autofarm.boostExtWhite = false end
		if t12.autofarm.boostExtFocus == nil then t12.autofarm.boostExtFocus = true end
		if t12.autofarm.boostExtHaste == nil then t12.autofarm.boostExtHaste = true end
		if t12.autofarm.boostExtRage == nil then t12.autofarm.boostExtRage = false end
		if t12.autofarm.boostExtPrecision == nil then t12.autofarm.boostExtPrecision = true end
		if t12.autofarm.boostExtMelody == nil then t12.autofarm.boostExtMelody = false end
		if t12.autofarm.boostExtBabyLove == nil then t12.autofarm.boostExtBabyLove = false end
		if t12.autofarm.boostExtBearMorph == nil then t12.autofarm.boostExtBearMorph = false end
		if t12.autofarm.boostExtIncludeDuped == nil then t12.autofarm.boostExtIncludeDuped = true end
		if t12.autofarm.boostExtIncludeLobs == nil then t12.autofarm.boostExtIncludeLobs = true end
		if t12.autofarm.collectAllLobs == nil then t12.autofarm.collectAllLobs = false end
		if t12.autofarm.lobsAbsolute == nil then t12.autofarm.lobsAbsolute = false end
		if t12.autofarm.lightTokenPass == nil then t12.autofarm.lightTokenPass = false end
		t12.autofarm.boostExtPerBuff = true
		if t12.autofarm.lobs == nil then t12.autofarm.lobs = false end
		if t12.autofarm.lobsAbsolute == true then
			t12.autofarm.lobsMode = "absolute"
		elseif type(t12.autofarm.lobsMode) ~= "string" then
			if (tonumber(t12.autofarm.lobsPriority) or 0) >= 4 then
				t12.autofarm.lobsMode = "absolute"
			elseif t12.autofarm.collectAllLobs then
				t12.autofarm.lobsMode = "above_all"
			elseif (tonumber(t12.autofarm.lobsPriority) or 0) >= 3 then
				t12.autofarm.lobsMode = "above_all"
			elseif (tonumber(t12.autofarm.lobsPriority) or 0) >= 1 then
				t12.autofarm.lobsMode = "above_normal"
			else
				t12.autofarm.lobsMode = "normal"
			end
		end
		if type(t12.autofarm.lobsSelectedAboveAll) ~= "table" then
			t12.autofarm.lobsSelectedAboveAll = {
				["Blue Boost"] = true, ["Red Boost"] = true, ["White Boost"] = true,
				["Focus"] = true, ["Inspire"] = true, ["Melody"] = true,
				["Baby Love"] = true, ["Precision"] = true, ["Rage"] = true,
			}
		end
		local _defaultBoostTargets = {
			["Blue Boost"] = 10, ["Red Boost"] = 10, ["White Boost"] = 10,
			["Focus"] = 10, ["Haste"] = 10, ["Rage"] = 3, ["Precision"] = 10,
			["Melody"] = 1, ["Baby Love"] = 1, ["Bear Morph"] = 1,
		}
		if type(t12.autofarm.boostExtTargets) ~= "table" then t12.autofarm.boostExtTargets = {} end
		for bk, bv in _defaultBoostTargets do
			if t12.autofarm.boostExtTargets[bk] == nil then t12.autofarm.boostExtTargets[bk] = bv end
		end
		local _defaultBoostWarn = {
			["Blue Boost"] = 2.2, ["Red Boost"] = 2.2, ["White Boost"] = 2.2,
			["Focus"] = 2.5, ["Haste"] = 2.0, ["Rage"] = 2.0, ["Precision"] = 3.2,
			["Melody"] = 1.6, ["Baby Love"] = 1.8, ["Bear Morph"] = 1.6,
		}
		if type(t12.autofarm.boostExtWarnByBuff) ~= "table" then t12.autofarm.boostExtWarnByBuff = {} end
		for bk, bv in _defaultBoostWarn do
			local cur = tonumber(t12.autofarm.boostExtWarnByBuff[bk])
			t12.autofarm.boostExtWarnByBuff[bk] = cur and math.clamp(cur, 0.2, 10.0) or bv
		end
		local _defaultBoostPrio = {
			["Blue Boost"] = 2, ["Red Boost"] = 2, ["White Boost"] = 2,
			["Focus"] = 3, ["Haste"] = 1, ["Rage"] = 2, ["Precision"] = 3,
			["Melody"] = 1, ["Baby Love"] = 1, ["Bear Morph"] = 0,
		}
		if type(t12.autofarm.boostExtPrioByBuff) ~= "table" then t12.autofarm.boostExtPrioByBuff = {} end
		for bk, bv in _defaultBoostPrio do
			local cur = tonumber(t12.autofarm.boostExtPrioByBuff[bk])
			t12.autofarm.boostExtPrioByBuff[bk] = (cur and cur >= 0) and math.clamp(math.floor(cur + 0.5), 0, 3) or bv
		end

		-- Boost & combat definitions with authentic in-game BSS BuffTile icon IDs & tile colors
		local _boostDefs = {
			{key = "Blue Boost",  short = "B",  cfg = "boostExtBlue",      iconId = "1442863423", dur = 15.0, life = 4.0, maxStacks = 10, stackable = true,  maxWarn = 10.0, col = Color3.fromRGB(92, 184, 255),  tileBg = Color3.fromRGB(48, 128, 224)},
			{key = "Red Boost",   short = "R",  cfg = "boostExtRed",       iconId = "1442859163", dur = 15.0, life = 4.0, maxStacks = 10, stackable = true,  maxWarn = 10.0, col = Color3.fromRGB(255, 102, 92),  tileBg = Color3.fromRGB(214, 62, 56)},
			{key = "White Boost", short = "W",  cfg = "boostExtWhite",     iconId = "3877732821", dur = 15.0, life = 4.0, maxStacks = 10, stackable = true,  maxWarn = 10.0, buffDecal = "White Boost Icon", col = Color3.fromRGB(228, 236, 248), tileBg = Color3.fromRGB(205, 212, 224)},
			{key = "Focus",       short = "F",  cfg = "boostExtFocus",     iconId = "1629649299", dur = 20.0, life = 4.0, maxStacks = 10, stackable = true,  maxWarn = 10.0, col = Color3.fromRGB(110, 240, 162), tileBg = Color3.fromRGB(82, 196, 126)},
			{key = "Haste",       short = "H",  cfg = "boostExtHaste",     iconId = "65867881",   dur = 20.0, life = 4.0, maxStacks = 10, stackable = true,  maxWarn = 10.0, col = Color3.fromRGB(255, 242, 108), tileBg = Color3.fromRGB(238, 214, 72)},
			{key = "Rage",        short = "Rg", cfg = "boostExtRage",      iconId = "1442700745", dur = 15.0, life = 4.0, maxStacks = 3,  stackable = true,  maxWarn = 8.0,  buffDecal = "Rage Icon", combat = true, col = Color3.fromRGB(255, 86, 86), tileBg = Color3.fromRGB(186, 42, 38)},
			{key = "Precision",   short = "Pr", cfg = "boostExtPrecision", iconId = "8172818074", dur = 60.0, life = 4.0, maxStacks = 10, stackable = true,  maxWarn = 10.0, combat = true, col = Color3.fromRGB(41, 74, 122), tileBg = Color3.fromRGB(116, 72, 196)},
			{key = "Melody",      short = "M",  cfg = "boostExtMelody",    iconId = "253828517",  dur = 10.0, life = 4.0, maxStacks = 1,  stackable = false, maxWarn = 6.0,  col = Color3.fromRGB(255, 148, 224), tileBg = Color3.fromRGB(64, 52, 74)},
			{key = "Baby Love",   short = "BL", cfg = "boostExtBabyLove",  iconId = "1472256444", dur = 30.0, life = 4.0, maxStacks = 1,  stackable = false, maxWarn = 10.0, col = Color3.fromRGB(255, 206, 128), tileBg = Color3.fromRGB(102, 68, 76)},
			{key = "Bear Morph",  short = "BM", cfg = "boostExtBearMorph", iconId = "1472425802", dur = 30.0, life = 4.0, maxStacks = 1,  stackable = false, maxWarn = 10.0, col = Color3.fromRGB(218, 164, 118), tileBg = Color3.fromRGB(96, 72, 52)},
		}
		local _boostDefByName = {}
		local _boostDefByIconId = {}
		for _, def in ipairs(_boostDefs) do
			_boostDefByName[def.key] = def
			if def.iconId and def.iconId ~= "" then _boostDefByIconId[def.iconId] = def end
		end

		local _dynIconsChecked = false
		local _boostRowRefs = {}
		local function _ensureDynamicBoostIcons()
			if _dynIconsChecked then return end
			_dynIconsChecked = true
			pcall(function()
				local buffs = ReplicatedStorage:FindFirstChild("Buffs")
				if not buffs then return end
				for _, def in ipairs(_boostDefs) do
					if def.buffDecal and (not def.iconId or def.iconId == "") then
						local dec = buffs:FindFirstChild(def.buffDecal, true)
						if dec and (dec:IsA("Decal") or dec:IsA("ImageLabel")) then
							local raw = dec:IsA("Decal") and dec.Texture or dec.Image
							local id = string.match(tostring(raw or ""), "%d+")
							if id then
								def.iconId = id
								_boostDefByIconId[id] = def
								if def.key == "White Boost" and t18 then t18.whiteBoostIconId = id end
								if def.key == "Rage" and t18 then t18.rageIconId = id end
								local rr = _boostRowRefs[def.key]
								if rr and rr.img then rr.img.Image = "rbxassetid://" .. id end
							end
						end
					end
				end
			end)
		end
		_ensureDynamicBoostIcons()

		local _origBoostExtPrio = t1.priority.boostext
		local _origInspireExtPrio = t1.priority.inspireext
		local _getEffBuffPrio = function(afB, buffKey)
			local defP = _defaultBoostPrio[buffKey] or 0
			if afB and afB.boostExtPrioByBuff then
				local ov = tonumber(afB.boostExtPrioByBuff[buffKey])
				if ov and ov >= 0 then
					return math.clamp(math.floor(ov + 0.5), 0, 3)
				end
			end
			return defP
		end
		_G._AtlasGetEffBuffPrio = _getEffBuffPrio

		local function _hasAnyBoostEnabled(afB)
			if not afB then return false end
			for _, def in ipairs(_boostDefs) do
				if afB[def.cfg] == true then return true end
			end
			return false
		end

		local _lastAppliedBoostPrio = nil
		local function _applyBoostPriority(targetLvl)
			local afB = t12 and t12.autofarm
			local anyOn = _hasAnyBoostEnabled(afB)
			local effLvl = targetLvl
			if effLvl == nil then
				effLvl = 0
				if afB then
					for _, def in ipairs(_boostDefs) do
						if afB[def.cfg] == true then
							local p = _getEffBuffPrio(afB, def.key)
							if p > effLvl then effLvl = p end
						end
					end
				end
			else
				effLvl = math.clamp(math.floor((tonumber(effLvl) or 0) + 0.5), 0, 3)
			end
			-- 0 = normal priority, 1 = above average, 2 = higher, 3 = highest
			local newPrio = _origBoostExtPrio
			if effLvl == 0 then
				newPrio = (t1.priority.token or 84) - 0.15
			elseif effLvl == 1 then
				newPrio = (t1.priority.prioritytoken or 78) - 0.15
			elseif effLvl == 2 then
				newPrio = (t1.priority.dupedsmiley or t1.priority.inspireext or _origBoostExtPrio) - 0.10
			elseif effLvl == 3 then
				newPrio = (t1.priority.graphstatus2 or t1.priority.avoidaphid or 54) + 0.08
			end
			if newPrio and newPrio ~= _lastAppliedBoostPrio then
				_lastAppliedBoostPrio = newPrio
				t1.priority.boostext = newPrio
				for _, entry in ipairs(t1.fallback) do
					if entry.name == "boostext" then
						entry.priority = newPrio
						break
					end
				end
				table.sort(t1.fallback, function(a, b) return a.priority < b.priority end)
			end
			if t12.autofarm.lobsAbsolute or t12.autofarm.lobsMode == "absolute" then
				if _G.AtlasApplyLobsPriority then pcall(_G.AtlasApplyLobsPriority, "absolute") end
			end
			if not anyOn or (afB and afB.smartBoostExt == false) then
				if t18 then
					t18.smartBoostTarget = nil
					t18.smartBoostId = nil
					t18.smartBoostDupedKey = nil
					t18.smartBoostLandAt = nil
				end
				t1.tasks.boostext = nil
			end
		end
		_G.AtlasApplyBoostPriority = _applyBoostPriority
		_applyBoostPriority()

		local _lastAppliedInspPrio = nil
		local function _applyInspirePriority(lvl)
			local ip = math.clamp(math.floor((tonumber(lvl) or tonumber(t12.autofarm.inspirePriority) or 3) + 0.5), 1, 4)
			t12.autofarm.inspirePriority = ip
			local newPrio = _origInspireExtPrio
			if ip == 1 then
				newPrio = (t1.priority.prioritytoken or 78) - 0.25
			elseif ip == 2 then
				newPrio = (t1.priority.dupedsmiley or _origInspireExtPrio or 69) - 0.15
			elseif ip == 3 then
				newPrio = (t1.priority.sprinklers or _origInspireExtPrio or 58) - 0.15
			elseif ip == 4 then
				newPrio = (t1.priority.graphstatus2 or t1.priority.avoidaphid or 54) + 0.04
			end
			if newPrio and newPrio ~= _lastAppliedInspPrio then
				_lastAppliedInspPrio = newPrio
				t1.priority.inspireext = newPrio
				for _, entry in ipairs(t1.fallback) do
					if entry.name == "inspireext" then
						entry.priority = newPrio
						break
					end
				end
				table.sort(t1.fallback, function(a, b) return a.priority < b.priority end)
			end
		end
		_G.AtlasApplyInspirePriority = _applyInspirePriority
		_applyInspirePriority(t12.autofarm.inspirePriority)

		-- Helper: dynamic stack cap honoring Hive Combo (+5 headroom for stackable buffs when Hive Combo active)
		local function _getDynamicMaxStacks(def, afB)
			local base = (afB and afB.boostExtTargets and tonumber(afB.boostExtTargets[def.key])) or def.maxStacks or 10
			if def.stackable and def.key ~= "Rage" and t18 and t18.hiveComboActive == true then
				return math.max(base, (def.maxStacks or 10) + 5)
			end
			return base
		end

		-- Lob matching & priority system (kept for external task handlers)
		local _lobIconToName = {
			["1442863423"] = "Blue Boost",
			["1442859163"] = "Red Boost",
			["3877732821"] = "White Boost",
			["1629649299"] = "Focus",
			["2000457501"] = "Inspire",
			["253828517"]  = "Melody",
			["1472256444"] = "Baby Love",
			["8173559749"] = "Precision",
			["8172818074"] = "Precision",
			["65867881"]   = "Haste",
			["1472425802"] = "Bear Morph",
			["1629547638"] = "Token Link",
			["1874564120"] = "Festive Gift",
			["2499540966"] = "Pollen Mark",
			["2499514197"] = "Honey Mark",
			["1674871631"] = "Ticket",
			["2314214749"] = "Stinger",
			["2542899798"] = "Glitter",
			["8055428094"] = "Loaded Dice",
			["2863468407"] = "Field Dice",
			["177997841"]  = "Glob",
			["1442725244"] = "Buzz Bomb",
			["1442700745"] = "Rage",
			["1472135114"] = "Honey Gift",
			["6087969886"] = "SnowFlake",
			["2028574353"] = "Treats",
		}
		_G._AtlasLobMatchesSelected = function(info)
			if not (info and t12 and t12.autofarm) then return false end
			local sel = t12.autofarm.lobsSelectedAboveAll
			if type(sel) ~= "table" then return false end
			local ic = info.IconId and tostring(info.IconId):match("%d+") or nil
			if not ic then return false end
			local nm = _lobIconToName[ic]
			if not nm and t18 then
				if t18.whiteBoostIconId and ic == t18.whiteBoostIconId then nm = "White Boost"
				elseif t18.rageIconId and ic == t18.rageIconId then nm = "Rage" end
			end
			return (nm and sel[nm] == true) or false
		end
		local _lobModePrio = {
			normal = (t1.priority.token or 84) - 0.1,
			above_normal = (t1.priority.priotoken or t1.priority.prioritytoken or 78) - 0.1,
			above_all = (t1.priority.avoidaphid or 54) + 0.05,
			absolute = (t1.priority.graphstatus2 or t1.priority.avoidaphid or 54) + 0.01,
		}
		local function _applyLobsPriority(lvlOrMode)
			local mode = t12.autofarm.lobsMode
			if type(lvlOrMode) == "string" then
				mode = lvlOrMode
			elseif type(lvlOrMode) == "number" then
				mode = (lvlOrMode >= 4) and "absolute" or ((lvlOrMode >= 3) and "above_all" or ((lvlOrMode >= 1) and "above_normal" or "normal"))
			end
			if not _lobModePrio[mode] then mode = "above_normal" end
			t12.autofarm.lobsMode = mode
			t12.autofarm.lobsAbsolute = (mode == "absolute")
			t12.autofarm.collectAllLobs = (mode == "above_all" or mode == "absolute")
			t12.autofarm.lobsPriority = (mode == "absolute") and 4 or ((mode == "above_all") and 3 or ((mode == "above_normal") and 1 or 0))
			local hasSelected = false
			if type(t12.autofarm.lobsSelectedAboveAll) == "table" then
				for _, on in t12.autofarm.lobsSelectedAboveAll do
					if on then hasSelected = true break end
				end
			end
			local newPrio
			if mode == "absolute" then
				local floorRef = (t1.priority.graphstatus2 or t1.priority.avoidaphid or 54) + 0.01
				local tokenMin = math.min(
					t1.priority.combococonut or 99,
					t1.priority.boostext or 99,
					t1.priority.inspireext or 99,
					t1.priority.dupedsmiley or 99,
					t1.priority.dupedbear or 99,
					t1.priority.dupedtokens or 99,
					t1.priority.tokenlink or 99,
					t1.priority.prioritytoken or 99,
					t1.priority.token or 99
				)
				local safeMin = (t1.priority.avoidaphid or 54) + 0.005
				newPrio = math.max(safeMin, math.min(floorRef, tokenMin - 0.05))
			else
				newPrio = _lobModePrio[mode]
				if hasSelected and mode ~= "above_all" and t18 and t18.predictedLobs then
					for _, info in t18.predictedLobs do
						if _G._AtlasLobMatchesSelected(info) then
							newPrio = _lobModePrio.above_all
							break
						end
					end
				end
			end
			t1.priority.lobs = newPrio
			for _, entry in ipairs(t1.fallback) do
				if entry.name == "lobs" then
					entry.priority = newPrio
					break
				end
			end
			table.sort(t1.fallback, function(a, b) return a.priority < b.priority end)
		end
		_G.AtlasApplyLobsPriority = _applyLobsPriority
		_G.AtlasSyncLobsUI = function() end
		_applyLobsPriority(t12.autofarm.lobsMode)

		-- === TOP LIVE STATUS STRIP ===
		local statusCard = instanceNew("Frame")
		statusCard.Size = UDim2.new(1, -4, 0, 38)
		statusCard.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
		statusCard.BorderSizePixel = 0
		statusCard.Parent = smartPanel.Box
		local scc = instanceNew("UICorner") scc.CornerRadius = UDim.new(0, 6) scc.Parent = statusCard
		local scs = instanceNew("UIStroke") scs.Color = Color3.fromRGB(78, 72, 108) scs.Transparency = 0.35 scs.Thickness = 1 scs.Parent = statusCard
		local statusTop = instanceNew("TextLabel")
		statusTop.BackgroundTransparency = 1
		statusTop.Position = UDim2.fromOffset(8, 3)
		statusTop.Size = UDim2.new(1, -16, 0, 16)
		statusTop.Font = Enum.Font.GothamBold
		statusTop.TextSize = 10.5
		statusTop.TextXAlignment = Enum.TextXAlignment.Left
		statusTop.TextTruncate = Enum.TextTruncate.AtEnd
		statusTop.TextColor3 = Color3.fromRGB(238, 238, 248)
		statusTop.Text = "Inspire: off | SS:- BL:-"
		statusTop.Parent = statusCard
		local statusSub = instanceNew("TextLabel")
		statusSub.BackgroundTransparency = 1
		statusSub.Position = UDim2.fromOffset(8, 20)
		statusSub.Size = UDim2.new(1, -16, 0, 15)
		statusSub.Font = Enum.Font.GothamMedium
		statusSub.TextSize = 9.5
		statusSub.TextXAlignment = Enum.TextXAlignment.Left
		statusSub.TextTruncate = Enum.TextTruncate.AtEnd
		statusSub.TextColor3 = Color3.fromRGB(162, 160, 194)
		statusSub.Text = "Path: idle | Star: - | Prec: --"
		statusSub.Parent = statusCard

		local _syncBoostRows
		local _syncSynUI

		-- === MASTER TOGGLES ===
		farming.boostExtSmart = v3818("Smart Boost & Combat Logic", smartPanel, function(on)
			if t10 and t10.duped then
				pcall(t10.duped, (on and _hasAnyBoostEnabled(t12.autofarm) and t12.autofarm.boostExtIncludeDuped ~= false) or (t12.autofarm.smartInspire and t12.autofarm.inspireSrcDuped ~= false))
			end
			if not on then
				if t18 then
					t18.smartBoostTarget = nil; t18.smartBoostId = nil
					t18.smartBoostDupedKey = nil; t18.smartBoostLandAt = nil
					t18._smartBuffUrgentPos = nil; t18._smartConservePrecision = false
				end
				t1.tasks.boostext = nil
			end
			_applyBoostPriority()
			if _syncBoostRows then _syncBoostRows() end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "smartBoostExt", {
			Tooltip = "Each boost below has its own checkbox, refresh threshold (s), and priority (P0-P3).\nP0 = normal, P1 = above avg, P2 = higher, P3 = highest.\nWhen timers hit Warn(s), P3 refreshes first, then P2, P1, P0."
		})
		farming.lightTokenPass = v3818("Light Pass-Through Token Collect", smartPanel, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "lightTokenPass", {
			Tooltip = "Immediately retargets to the next token as soon as you cross\nthe current token's X/Z axes within pickup range (no circling back)."
		})

		-- === PER-BOOST SMART LOGIC TABLE WITH CHECKBOXES, AUTHENTIC ICONS & LIVE BARS ===
		local bHeader = instanceNew("Frame")
		bHeader.Size = UDim2.new(1, -4, 0, 15)
		bHeader.BackgroundTransparency = 1
		bHeader.Parent = smartPanel.Box
		local function _mkH(txt, pos, sz, align)
			local l = instanceNew("TextLabel")
			l.BackgroundTransparency = 1
			l.Position, l.Size = pos, sz
			l.Font, l.TextSize = Enum.Font.GothamBold, 9
			l.TextColor3 = Color3.fromRGB(142, 156, 182)
			l.TextXAlignment = align
			l.Text = txt
			l.Parent = bHeader
		end
		_mkH("On  Buff / Combat (live)", UDim2.fromOffset(4, 0), UDim2.new(1, -106, 1, 0), Enum.TextXAlignment.Left)
		_mkH("Warn(s)", UDim2.new(1, -98, 0, 0), UDim2.fromOffset(48, 15), Enum.TextXAlignment.Center)
		_mkH("Prio", UDim2.new(1, -46, 0, 0), UDim2.fromOffset(42, 15), Enum.TextXAlignment.Center)

		local bWrap = instanceNew("Frame")
		bWrap.Size = UDim2.new(1, -4, 0, #_boostDefs * 26 + 2)
		bWrap.BackgroundTransparency = 1
		bWrap.Parent = smartPanel.Box
		local bLay = instanceNew("UIListLayout")
		bLay.Padding = UDim.new(0, 2)
		bLay.Parent = bWrap

		-- Warm brownish-muted palette for disabled tokens
		local _offRowBg     = Color3.fromRGB(48, 34, 28)
		local _offRowStroke = Color3.fromRGB(84, 58, 48)
		local _offRingBg    = Color3.fromRGB(58, 42, 34)
		local _offIconTint  = Color3.fromRGB(122, 90, 74)
		local _offTextCol   = Color3.fromRGB(134, 102, 86)
		local _offBoxBg     = Color3.fromRGB(58, 40, 34)
		local _offCtrlBg    = Color3.fromRGB(40, 29, 24)
		local _offCtrlTxt   = Color3.fromRGB(126, 96, 82)
		local _onRowBg      = Color3.fromRGB(30, 30, 30)
		local _onBoxBg      = Color3.fromRGB(41, 74, 122)
		local _onCtrlBg     = Color3.fromRGB(21, 22, 23)
		local _onCtrlTxt    = Color3.fromRGB(237, 237, 237)
		local _prioColors = {
			[0] = Color3.fromRGB(64, 62, 82),
			[1] = Color3.fromRGB(56, 136, 94),
			[2] = Color3.fromRGB(204, 114, 48),
			[3] = Color3.fromRGB(41, 74, 122),
		}

		for _, def in ipairs(_boostDefs) do
			local row = instanceNew("Frame")
			row.Size = UDim2.new(1, 0, 0, 24)
			row.BackgroundColor3 = _onRowBg
			row.BorderSizePixel = 0
			row.Parent = bWrap
			local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 5) rc.Parent = row
			local rs = instanceNew("UIStroke") rs.Thickness = 1 rs.Transparency = 0.72 rs.Color = def.col rs.Parent = row

			-- Live timer bar behind content
			local fillBg = instanceNew("Frame")
			fillBg.Size = UDim2.new(0, 0, 1, 0)
			fillBg.BackgroundColor3 = def.col
			fillBg.BackgroundTransparency = 0.82
			fillBg.BorderSizePixel = 0
			fillBg.ZIndex = 1
			fillBg.Parent = row
			local fbc = instanceNew("UICorner") fbc.CornerRadius = UDim.new(0, 5) fbc.Parent = fillBg

			-- Per-boost Smart Boost Logic checkbox
			local chkBtn = instanceNew("TextButton")
			chkBtn.AutoButtonColor = false
			chkBtn.Size = UDim2.fromOffset(16, 16)
			chkBtn.Position = UDim2.new(0, 4, 0.5, -8)
			chkBtn.BackgroundColor3 = _onBoxBg
			chkBtn.BorderSizePixel = 0
			chkBtn.Font = Enum.Font.GothamBold
			chkBtn.TextSize = 11
			chkBtn.TextColor3 = Color3.new(1, 1, 1)
			chkBtn.Text = "✓"
			chkBtn.ZIndex = 3
			chkBtn.Parent = row
			local cbc = instanceNew("UICorner") cbc.CornerRadius = UDim.new(0, 4) cbc.Parent = chkBtn
			local cbs = instanceNew("UIStroke") cbs.Thickness = 1 cbs.Transparency = 0.45 cbs.Color = Color3.fromRGB(41, 74, 122) cbs.Parent = chkBtn

			-- Authentic in-game BSS square BuffTile slot
			local icoRing = instanceNew("Frame")
			icoRing.Size = UDim2.fromOffset(19, 19)
			icoRing.Position = UDim2.new(0, 23, 0.5, -9.5)
			icoRing.BackgroundColor3 = def.tileBg or Color3.fromRGB(26, 28, 38)
			icoRing.BackgroundTransparency = 0.22
			icoRing.BorderSizePixel = 0
			icoRing.ZIndex = 2
			icoRing.Parent = row
			local irc = instanceNew("UICorner") irc.CornerRadius = UDim.new(0, 3) irc.Parent = icoRing
			local irs = instanceNew("UIStroke") irs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border irs.Thickness = 1 irs.Transparency = 0.35 irs.Color = def.col irs.Parent = icoRing
			local img = instanceNew("ImageLabel")
			img.Size = UDim2.new(1, -2, 1, -2)
			img.Position = UDim2.fromOffset(1, 1)
			img.BackgroundTransparency = 1
			img.ScaleType = Enum.ScaleType.Fit
			img.Image = (def.iconId and def.iconId ~= "") and ("rbxassetid://" .. def.iconId) or ""
			img.ImageColor3 = Color3.new(1, 1, 1)
			img.ZIndex = 3
			img.Parent = icoRing

			local tog = instanceNew("TextButton")
			tog.Size = UDim2.new(1, -144, 1, 0)
			tog.Position = UDim2.fromOffset(45, 0)
			tog.BackgroundTransparency = 1
			tog.Font = Enum.Font.GothamMedium
			tog.TextSize = 10
			tog.TextXAlignment = Enum.TextXAlignment.Left
			tog.TextTruncate = Enum.TextTruncate.AtEnd
			tog.ZIndex = 3
			tog.Parent = row

			local warnBox = instanceNew("TextBox")
			warnBox.Size = UDim2.fromOffset(46, 18)
			warnBox.Position = UDim2.new(1, -97, 0.5, -9)
			warnBox.BackgroundColor3 = _onCtrlBg
			warnBox.BorderSizePixel = 0
			warnBox.Font = Enum.Font.GothamBold
			warnBox.TextSize = 9
			warnBox.TextColor3 = _onCtrlTxt
			warnBox.ClearTextOnFocus = false
			warnBox.ZIndex = 3
			warnBox.Parent = row
			local wc = instanceNew("UICorner") wc.CornerRadius = UDim.new(0, 4) wc.Parent = warnBox

			local prioBtn = instanceNew("TextButton")
			prioBtn.Size = UDim2.fromOffset(42, 18)
			prioBtn.Position = UDim2.new(1, -46, 0.5, -9)
			prioBtn.BorderSizePixel = 0
			prioBtn.Font = Enum.Font.GothamBold
			prioBtn.TextSize = 9
			prioBtn.TextColor3 = Color3.fromRGB(237, 237, 237)
			prioBtn.ZIndex = 3
			prioBtn.Parent = row
			local pc = instanceNew("UICorner") pc.CornerRadius = UDim.new(0, 4) pc.Parent = prioBtn

			local function _toggleBoost()
				t12.autofarm[def.cfg] = not (t12.autofarm[def.cfg] == true)
				if t10 and t10.duped then
					pcall(t10.duped, (t12.autofarm.smartBoostExt ~= false and _hasAnyBoostEnabled(t12.autofarm) and t12.autofarm.boostExtIncludeDuped ~= false) or (t12.autofarm.smartInspire and t12.autofarm.inspireSrcDuped ~= false))
				end
				_applyBoostPriority()
				if _syncBoostRows then _syncBoostRows() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end
			chkBtn.MouseButton1Click:Connect(_toggleBoost)
			tog.MouseButton1Click:Connect(_toggleBoost)
			warnBox.FocusLost:Connect(function()
				local n = tonumber(warnBox.Text)
				if n then
					t12.autofarm.boostExtWarnByBuff[def.key] = math.clamp(n, 0.2, def.maxWarn or 10.0)
				end
				if _syncBoostRows then _syncBoostRows() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end)
			prioBtn.MouseButton1Click:Connect(function()
				local cur = _getEffBuffPrio(t12.autofarm, def.key)
				local nxt = (cur + 1) % 4
				t12.autofarm.boostExtPrioByBuff[def.key] = nxt
				_applyBoostPriority()
				if _syncBoostRows then _syncBoostRows() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end)
			_boostRowRefs[def.key] = {
				row = row, stroke = rs, fill = fillBg,
				chkBtn = chkBtn, chkStroke = cbs,
				icoRing = icoRing, icoStroke = irs, img = img,
				tog = tog, warnBox = warnBox, prioBtn = prioBtn,
			}
		end

		local _liveTileCache = {}
		local function _syncRealGameBuffTile(def, r)
			if not (r and r.img and r.icoRing) then return end
			local cached = _liveTileCache[def.key]
			if cached then
				if cached.img and r.img.Image ~= cached.img then r.img.Image = cached.img end
				return
			end
			pcall(function()
				local tileObj = nil
				if BuffTile and BuffTile.GetBuffTile then
					local okT, resT = pcall(u60, BuffTile.GetBuffTile, def.key)
					if okT and resT and resT.Obj then tileObj = resT.Obj end
				end
				if not tileObj then
					local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
					local sg = pg and pg:FindFirstChild("ScreenGui")
					local bf = sg and sg:FindFirstChild("Buffs")
					if bf then
						for _, ch in ipairs(bf:GetChildren()) do
							if ch.Name == def.key or string.find(ch.Name, def.key, 1, true) then
								tileObj = ch; break
							end
						end
					end
				end
				if tileObj then
					local bg = tileObj:FindFirstChild("BG") or tileObj
					local ic = (bg and bg:FindFirstChild("Icon")) or tileObj:FindFirstChildWhichIsA("ImageLabel", true)
					local imgTex = ic and tostring(ic.Image or "") or ""
					if imgTex == "" and bg and bg:IsA("ImageLabel") then imgTex = tostring(bg.Image or "") end
					local imgCol = ic and ic.ImageColor3 or nil
					local bgCol = (bg and bg:IsA("GuiObject")) and bg.BackgroundColor3 or nil
					local bgTr = (bg and bg:IsA("GuiObject")) and math.clamp(bg.BackgroundTransparency, 0, 0.35) or 0.08
					if imgTex ~= "" then
						_liveTileCache[def.key] = {img = imgTex, imgCol = imgCol, bgCol = bgCol, bgTr = bgTr}
						r.img.Image = imgTex
					end
				end
			end)
		end

		_syncBoostRows = function(liveStates)
			for _, def in ipairs(_boostDefs) do
				local r = _boostRowRefs[def.key]
				if r then
					local on = t12.autofarm[def.cfg] == true
					local stObj = liveStates and liveStates[def.key]
					local st = stObj and stObj.stacks or 0
					local lf = stObj and stObj.left or 0
					if st > 0 or not _liveTileCache[def.key] then
						_syncRealGameBuffTile(def, r)
					end
					local dynMax = _getDynamicMaxStacks(def, t12.autofarm)
					local tag = on and (st > 0 and string.format(" ×%d %.0fs", st, lf) or "") or " (off)"
					if on and st >= dynMax and def.stackable then tag = tag .. " MAX" end
					local togTxt = def.key .. tag
					if r.tog.Text ~= togTxt then r.tog.Text = togTxt end
					local togCol = on and (st >= dynMax and Color3.fromRGB(255, 232, 134) or def.col) or _offTextCol
					if r.tog.TextColor3 ~= togCol then r.tog.TextColor3 = togCol end

					-- Stronger muted brownish appearance for disabled tokens
					r.row.BackgroundColor3 = on and _onRowBg or _offRowBg
					r.row.BackgroundTransparency = on and 0.05 or 0.22
					r.stroke.Color = on and def.col or _offRowStroke
					r.stroke.Transparency = on and (st > 0 and 0.35 or 0.72) or 0.50

					r.chkBtn.BackgroundColor3 = on and _onBoxBg or _offBoxBg
					r.chkBtn.Text = on and "✓" or ""
					r.chkStroke.Color = on and Color3.fromRGB(41, 74, 122) or _offRowStroke
					r.chkStroke.Transparency = on and 0.30 or 0.45

					local cached = _liveTileCache[def.key]
					if on then
						r.img.ImageColor3 = (cached and cached.imgCol) or Color3.new(1, 1, 1)
						r.img.ImageTransparency = 0
						r.icoRing.BackgroundColor3 = (cached and cached.bgCol) or def.tileBg or Color3.fromRGB(26, 28, 38)
						r.icoRing.BackgroundTransparency = (cached and cached.bgTr ~= nil) and cached.bgTr or (st > 0 and 0.05 or 0.22)
						r.icoStroke.Color = def.col
						r.icoStroke.Transparency = st > 0 and 0.1 or 0.4
					else
						r.img.ImageColor3 = _offIconTint
						r.img.ImageTransparency = 0.56
						r.icoRing.BackgroundColor3 = _offRingBg
						r.icoRing.BackgroundTransparency = 0.35
						r.icoStroke.Color = _offRowStroke
						r.icoStroke.Transparency = 0.52
					end

					if r.fill then
						local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(def.key, def.dur)) or def.dur
						local frac = (on and st > 0 and effDur > 0) and math.clamp(lf / effDur, 0, 1) or 0
						if r._lastFrac ~= frac then
							r._lastFrac = frac
							r.fill.Size = UDim2.new(frac, 0, 1, 0)
						end
					end

					local wv = tonumber(t12.autofarm.boostExtWarnByBuff[def.key]) or _defaultBoostWarn[def.key] or 2.0
					if not r.warnBox:IsFocused() then
						local wTxt = string.format("%.1f", wv)
						if r.warnBox.Text ~= wTxt then r.warnBox.Text = wTxt end
					end
					r.warnBox.BackgroundColor3 = on and _onCtrlBg or _offCtrlBg
					r.warnBox.TextColor3 = on and _onCtrlTxt or _offCtrlTxt

					local ip = _getEffBuffPrio(t12.autofarm, def.key)
					r.prioBtn.Text = "P" .. tostring(ip)
					r.prioBtn.BackgroundColor3 = on and (_prioColors[ip] or _prioColors[0]) or Color3.fromRGB(52, 38, 32)
					r.prioBtn.TextColor3 = on and Color3.fromRGB(237, 237, 237) or _offCtrlTxt
				end
			end
		end
		_G.AtlasSyncBoostRows = _syncBoostRows
		_syncBoostRows()

		-- === COLLAPSIBLE MINI SUB-CATEGORY: INSPIRE LOGICS ===
		local inspBtn = instanceNew("TextButton")
		inspBtn.Size = UDim2.new(1, -4, 0, 24)
		inspBtn.BackgroundColor3 = Color3.fromRGB(36, 28, 52)
		inspBtn.BorderSizePixel = 0
		inspBtn.Font = Enum.Font.GothamBold
		inspBtn.TextSize = 10.5
		inspBtn.TextColor3 = Color3.fromRGB(238, 232, 252)
		inspBtn.Text = "+  Inspire Logics"
		inspBtn.Parent = smartPanel.Box
		local ibc = instanceNew("UICorner") ibc.CornerRadius = UDim.new(0, 5) ibc.Parent = inspBtn
		local ibs = instanceNew("UIStroke") ibs.Color = Color3.fromRGB(122, 86, 186) ibs.Transparency = 0.35 ibs.Thickness = 1 ibs.Parent = inspBtn

		local inspHolder = instanceNew("Frame")
		inspHolder.Visible = false
		inspHolder.Size = UDim2.new(1, -4, 0, 0)
		inspHolder.AutomaticSize = Enum.AutomaticSize.Y
		inspHolder.BackgroundColor3 = Color3.fromRGB(24, 22, 36)
		inspHolder.BorderSizePixel = 0
		inspHolder.Parent = smartPanel.Box
		local ihc = instanceNew("UICorner") ihc.CornerRadius = UDim.new(0, 5) ihc.Parent = inspHolder
		local ihs = instanceNew("UIStroke") ihs.Color = Color3.fromRGB(84, 66, 122) ihs.Transparency = 0.55 ihs.Thickness = 1 ihs.Parent = inspHolder
		local ihPad = instanceNew("UIPadding")
		ihPad.PaddingTop = UDim.new(0, 4); ihPad.PaddingBottom = UDim.new(0, 4)
		ihPad.PaddingLeft = UDim.new(0, 4); ihPad.PaddingRight = UDim.new(0, 4)
		ihPad.Parent = inspHolder
		local ihLay = instanceNew("UIListLayout") ihLay.Padding = UDim.new(0, 3) ihLay.Parent = inspHolder
		local inspBox = {Box = inspHolder}

		local _inspOpen = false
		inspBtn.MouseButton1Click:Connect(function()
			_inspOpen = not _inspOpen
			inspHolder.Visible = _inspOpen
			inspBtn.Text = (_inspOpen and "-  " or "+  ") .. "Inspire Logics"
		end)

		local _swSmartInsp = v3818("Smart Inspire Logic", inspBox, function(on)
			if t10 and t10.duped then
				pcall(t10.duped, (on and t12.autofarm.inspireSrcDuped ~= false) or (t12.autofarm.smartBoostExt ~= false and _hasAnyBoostEnabled(t12.autofarm) and t12.autofarm.boostExtIncludeDuped ~= false))
			end
			if not on then
				if t18 then
					t18.smartInspireTarget = nil; t18.smartInspireDupedKey = nil
					t18._smartInspireUrgentPos = nil; t18.inspireBlockTokenLink = false
				end
				t1.tasks.inspireext = nil
			end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "smartInspire", {
			Tooltip = "Configurable Inspire token collection, chaining, Token Link control, and source priority."
		})

		-- Switchable Inspire Priority 1-4 Bar
		local _inspPrioLbl = instanceNew("TextLabel")
		_inspPrioLbl.Size = UDim2.new(1, -2, 0, 14)
		_inspPrioLbl.BackgroundTransparency = 1
		_inspPrioLbl.Font = Enum.Font.GothamBold
		_inspPrioLbl.TextSize = 9
		_inspPrioLbl.TextXAlignment = Enum.TextXAlignment.Left
		_inspPrioLbl.TextColor3 = Color3.fromRGB(182, 168, 224)
		_inspPrioLbl.Text = "Inspire Priority (1-4)"
		_inspPrioLbl.Parent = inspHolder

		local _inspPrioBar = instanceNew("Frame")
		_inspPrioBar.Size = UDim2.new(1, -2, 0, 22)
		_inspPrioBar.BackgroundTransparency = 1
		_inspPrioBar.Parent = inspHolder
		local _ipLay = instanceNew("UIListLayout")
		_ipLay.FillDirection = Enum.FillDirection.Horizontal
		_ipLay.Padding = UDim.new(0, 3)
		_ipLay.Parent = _inspPrioBar
		local _inspPrioChoices = {
			{lvl = 1, label = "1 Norm",  col = Color3.fromRGB(64, 62, 82)},
			{lvl = 2, label = "2 Above", col = Color3.fromRGB(56, 136, 94)},
			{lvl = 3, label = "3 High",  col = Color3.fromRGB(204, 114, 48)},
			{lvl = 4, label = "4 Max",   col = Color3.fromRGB(41, 74, 122)},
		}
		local _inspPrioBtns = {}
		local _syncInspPrioBar
		for _, pc in ipairs(_inspPrioChoices) do
			local pb = instanceNew("TextButton")
			pb.Size = UDim2.new(0.25, -2.5, 1, 0)
			pb.BackgroundColor3 = Color3.fromRGB(30, 30, 44)
			pb.BorderSizePixel = 0
			pb.Font = Enum.Font.GothamBold
			pb.TextSize = 9
			pb.TextColor3 = Color3.fromRGB(184, 178, 212)
			pb.Text = pc.label
			pb.Parent = _inspPrioBar
			local pbc = instanceNew("UICorner") pbc.CornerRadius = UDim.new(0, 4) pbc.Parent = pb
			local pbs = instanceNew("UIStroke") pbs.Thickness = 1 pbs.Transparency = 0.55 pbs.Color = Color3.fromRGB(78, 70, 108) pbs.Parent = pb
			pb.MouseButton1Click:Connect(function()
				_applyInspirePriority(pc.lvl)
				if _syncInspPrioBar then _syncInspPrioBar() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end)
			_inspPrioBtns[pc.lvl] = {btn = pb, stroke = pbs, col = pc.col}
		end
		_syncInspPrioBar = function()
			local cur = math.clamp(math.floor((tonumber(t12.autofarm.inspirePriority) or 3) + 0.5), 1, 4)
			for _, pc in ipairs(_inspPrioChoices) do
				local ref = _inspPrioBtns[pc.lvl]
				if ref then
					local act = (cur == pc.lvl)
					ref.btn.BackgroundColor3 = act and ref.col or Color3.fromRGB(30, 30, 44)
					ref.btn.TextColor3 = act and Color3.fromRGB(248, 248, 255) or Color3.fromRGB(168, 162, 194)
					ref.stroke.Color = act and Color3.fromRGB(204, 186, 255) or Color3.fromRGB(78, 70, 108)
					ref.stroke.Transparency = act and 0.25 or 0.55
				end
			end
		end
		_syncInspPrioBar()

		-- Per-source enable checkboxes & priority ranks (1 = collected first .. 5 = last)
		local _srcHeaderLbl = instanceNew("TextLabel")
		_srcHeaderLbl.Size = UDim2.new(1, -2, 0, 14)
		_srcHeaderLbl.BackgroundTransparency = 1
		_srcHeaderLbl.Font = Enum.Font.GothamBold
		_srcHeaderLbl.TextSize = 9
		_srcHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
		_srcHeaderLbl.TextColor3 = Color3.fromRGB(182, 168, 224)
		_srcHeaderLbl.Text = "Sources (check + rank #1-#5)"
		_srcHeaderLbl.Parent = inspHolder

		local _inspSrcDefs = {
			{key = "star",    cfg = "inspireSrcStar",    label = "Star Shower"},
			{key = "beesmas", cfg = "inspireSrcBeesmas", label = "Beesmas Lights"},
			{key = "token",   cfg = "inspireSrcMap",     label = "Map Tokens"},
			{key = "lob",     cfg = "inspireSrcLob",     label = "Lobs"},
			{key = "duped",   cfg = "inspireSrcDuped",   label = "Duped Tokens"},
		}
		local _inspSrcRefs = {}
		local _syncInspSrcRows
		for _, sd in ipairs(_inspSrcDefs) do
			local sRow = instanceNew("Frame")
			sRow.Size = UDim2.new(1, -2, 0, 22)
			sRow.BackgroundColor3 = Color3.fromRGB(30, 28, 42)
			sRow.BorderSizePixel = 0
			sRow.Parent = inspHolder
			local srcC = instanceNew("UICorner") srcC.CornerRadius = UDim.new(0, 4) srcC.Parent = sRow
			local srcS = instanceNew("UIStroke") srcS.Thickness = 1 srcS.Transparency = 0.65 srcS.Color = Color3.fromRGB(92, 78, 128) srcS.Parent = sRow

			local sChk = instanceNew("TextButton")
			sChk.AutoButtonColor = false
			sChk.Size = UDim2.fromOffset(15, 15)
			sChk.Position = UDim2.new(0, 4, 0.5, -7.5)
			sChk.BorderSizePixel = 0
			sChk.Font = Enum.Font.GothamBold
			sChk.TextSize = 10
			sChk.TextColor3 = Color3.new(1, 1, 1)
			sChk.Parent = sRow
			local scc2 = instanceNew("UICorner") scc2.CornerRadius = UDim.new(0, 4) scc2.Parent = sChk

			local sLbl = instanceNew("TextButton")
			sLbl.BackgroundTransparency = 1
			sLbl.Position = UDim2.fromOffset(24, 0)
			sLbl.Size = UDim2.new(1, -66, 1, 0)
			sLbl.Font = Enum.Font.GothamMedium
			sLbl.TextSize = 9.5
			sLbl.TextXAlignment = Enum.TextXAlignment.Left
			sLbl.Text = sd.label
			sLbl.Parent = sRow

			local sRank = instanceNew("TextButton")
			sRank.Size = UDim2.fromOffset(36, 16)
			sRank.Position = UDim2.new(1, -40, 0.5, -8)
			sRank.BorderSizePixel = 0
			sRank.Font = Enum.Font.GothamBold
			sRank.TextSize = 9
			sRank.TextColor3 = Color3.fromRGB(240, 236, 252)
			sRank.Parent = sRow
			local srkC = instanceNew("UICorner") srkC.CornerRadius = UDim.new(0, 4) srkC.Parent = sRank

			local function _togSrc()
				local nxt = not (t12.autofarm[sd.cfg] ~= false)
				t12.autofarm[sd.cfg] = nxt
				if sd.key == "duped" then
					t12.autofarm.inspireIncludeDuped = nxt
					if t10 and t10.duped then
						pcall(t10.duped, (t12.autofarm.smartInspire and nxt) or (t12.autofarm.smartBoostExt ~= false and _hasAnyBoostEnabled(t12.autofarm) and t12.autofarm.boostExtIncludeDuped ~= false))
					end
				end
				if _syncInspSrcRows then _syncInspSrcRows() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end
			sChk.MouseButton1Click:Connect(_togSrc)
			sLbl.MouseButton1Click:Connect(_togSrc)
			sRank.MouseButton1Click:Connect(function()
				local cur = tonumber(t12.autofarm.inspireSrcOrder[sd.key]) or _defaultInspSrcOrder[sd.key] or 3
				local nxt = (cur % 5) + 1
				t12.autofarm.inspireSrcOrder[sd.key] = nxt
				if _syncInspSrcRows then _syncInspSrcRows() end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end)
			_inspSrcRefs[sd.key] = {row = sRow, stroke = srcS, chk = sChk, lbl = sLbl, rank = sRank, cfg = sd.cfg}
		end
		_syncInspSrcRows = function()
			for _, sd in ipairs(_inspSrcDefs) do
				local ref = _inspSrcRefs[sd.key]
				if ref then
					local on = (t12.autofarm[ref.cfg] ~= false)
					local rk = math.clamp(math.floor((tonumber(t12.autofarm.inspireSrcOrder[sd.key]) or _defaultInspSrcOrder[sd.key] or 3) + 0.5), 1, 5)
					ref.row.BackgroundColor3 = on and Color3.fromRGB(30, 28, 42) or _offRowBg
					ref.stroke.Color = on and Color3.fromRGB(92, 78, 128) or _offRowStroke
					ref.chk.BackgroundColor3 = on and _onBoxBg or _offBoxBg
					ref.chk.Text = on and "✓" or ""
					ref.lbl.TextColor3 = on and Color3.fromRGB(232, 228, 248) or _offTextCol
					ref.rank.Text = "#" .. tostring(rk)
					ref.rank.BackgroundColor3 = on and ((rk == 1 and Color3.fromRGB(41, 74, 122)) or (rk == 2 and Color3.fromRGB(82, 92, 168)) or (rk == 3 and Color3.fromRGB(58, 128, 96)) or Color3.fromRGB(66, 62, 82)) or Color3.fromRGB(52, 38, 32)
					ref.rank.TextColor3 = on and Color3.fromRGB(246, 244, 255) or _offCtrlTxt
				end
			end
		end
		_syncInspSrcRows()

		local _swHoldSingle = v3818("Hold Single Inspire (Chain)", inspBox, nil, t12.autofarm, "inspireHoldSingle", {
			Tooltip = "Waits until near-despawn on a lone Inspire in case another spawns to chain."
		})
		local _swFirstOnly = v3818("Wait Until Despawn: First Only", inspBox, nil, t12.autofarm, "inspireWaitFirstOnly", {
			Tooltip = "Only waits near-despawn for the very first stack (0 -> 1); chains immediately afterwards."
		})
		local _swDeferNonMap = v3818("Allow Holding Lobs/Stars Too", inspBox, nil, t12.autofarm, "inspireDeferNonMap", {
			Tooltip = "When enabled, Lobs and Star/Lights Inspires also follow hold/chain timing instead of immediate pickup."
		})
		local _swSaveBuffs = v3818("Save Buffs (Inspire Sacrifice)", inspBox, nil, t12.autofarm, "inspireSaveBuffs", {
			Tooltip = "Compares Direct vs Token Link when buffs are dying, sacrificing Inspires if net value is better."
		})
		local _swAvoidTL = v3818("Multi-Inspire: Avoid TL", inspBox, nil, t12.autofarm, "inspireAvoidTLMulti", {
			Tooltip = "Blocks Token Link when Inspire count & stack are inside your configured window."
		})
		local _swTLSave = v3818("TL Save Unreachable Token", inspBox, nil, t12.autofarm, "inspireTLSaveExp", {
			Tooltip = "Unblocks Token Link if the best Inspire cannot be reached before expiring."
		})
		local _swForceDying = v3818("Force Collect If Buffs Dying", inspBox, nil, t12.autofarm, "inspireForceOnDying", {
			Tooltip = "Overrides hold/wait rules when tracked buffs are close to expiring."
		})
		local _swSmiley = v3818("Auto Smiley Token Choice", inspBox, function(on)
			if not on and t18 then
				t18._smartWantSmiley = false
				t18._smartBlockSmiley = false
			end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "smartSmileyChoice", {
			Tooltip = "Picks between Smiley token and direct pickup for duped Inspire/boost clusters."
		})
		local _swPrecMark = v3818("Gifted Precise Mark (Safe Only)", inspBox, nil, t12.autofarm, "smartPreciseMark", {
			Tooltip = "Allows stepping on Precise Mark when tokens do NOT need to be conserved."
		})

		local _slInspWarn = v3821("Inspire Collect Before (s)", inspBox, nil, 0.1, INSPIRE_BUFF_DUR, t12.autofarm, "inspireWarnSec", {Left = true, Res = 0.1})
		local _slExpMargin = v3821("Token Expiry Margin (s)", inspBox, nil, 0.1, 1.5, t12.autofarm, "inspireExpiryMargin", {Left = true, Res = 0.05})
		local _slStarHold = v3821("Star/Lights Hold Window (tok)", inspBox, nil, 1, 20, t12.autofarm, "inspireStarHoldTokens", {Left = true, Res = 1})
		local _slHoldMaxSt = v3821("Hold Single Max Stack", inspBox, nil, 0, 10, t12.autofarm, "inspireHoldSingleMaxStack", {Left = true, Res = 1})
		local _slTLMin = v3821("Avoid TL Min Inspires", inspBox, nil, 1, 6, t12.autofarm, "inspireTLMinCount", {Left = true, Res = 1})
		local _slTLMax = v3821("Avoid TL Max Inspires", inspBox, nil, 2, 10, t12.autofarm, "inspireTLMaxCount", {Left = true, Res = 1})
		local _slTLStack = v3821("Avoid TL Below Stack", inspBox, nil, 1, 15, t12.autofarm, "inspireTLStackLimit", {Left = true, Res = 1})
		local _slEmergDying = v3821("Emergency TL Dying Buffs", inspBox, nil, 1, 6, t12.autofarm, "inspireEmergDyingCount", {Left = true, Res = 1})

		_syncSynUI = function()
			if _syncInspPrioBar then _syncInspPrioBar() end
			if _syncInspSrcRows then _syncInspSrcRows() end
			if _swSmartInsp then pcall(t5.ToggleSwitch, _swSmartInsp, t12.autofarm.smartInspire == true, true) end
			if _swHoldSingle then pcall(t5.ToggleSwitch, _swHoldSingle, t12.autofarm.inspireHoldSingle == true, true) end
			if _swFirstOnly then pcall(t5.ToggleSwitch, _swFirstOnly, t12.autofarm.inspireWaitFirstOnly == true, true) end
			if _swDeferNonMap then pcall(t5.ToggleSwitch, _swDeferNonMap, t12.autofarm.inspireDeferNonMap == true, true) end
			if _swSaveBuffs then pcall(t5.ToggleSwitch, _swSaveBuffs, t12.autofarm.inspireSaveBuffs == true, true) end
			if _swAvoidTL then pcall(t5.ToggleSwitch, _swAvoidTL, t12.autofarm.inspireAvoidTLMulti == true, true) end
			if _swTLSave then pcall(t5.ToggleSwitch, _swTLSave, t12.autofarm.inspireTLSaveExp == true, true) end
			if _swForceDying then pcall(t5.ToggleSwitch, _swForceDying, t12.autofarm.inspireForceOnDying ~= false, true) end
			if _swSmiley then pcall(t5.ToggleSwitch, _swSmiley, t12.autofarm.smartSmileyChoice ~= false, true) end
			if _swPrecMark then pcall(t5.ToggleSwitch, _swPrecMark, t12.autofarm.smartPreciseMark == true, true) end
			if _slInspWarn then pcall(t5.SetSlider, _slInspWarn, t12.autofarm.inspireWarnSec or 1.5, true) end
			if _slExpMargin then pcall(t5.SetSlider, _slExpMargin, t12.autofarm.inspireExpiryMargin or 0.5, true) end
			if _slStarHold then pcall(t5.SetSlider, _slStarHold, t12.autofarm.inspireStarHoldTokens or 5, true) end
			if _slHoldMaxSt then pcall(t5.SetSlider, _slHoldMaxSt, t12.autofarm.inspireHoldSingleMaxStack or 0, true) end
			if _slTLMin then pcall(t5.SetSlider, _slTLMin, t12.autofarm.inspireTLMinCount or 2, true) end
			if _slTLMax then pcall(t5.SetSlider, _slTLMax, t12.autofarm.inspireTLMaxCount or 4, true) end
			if _slTLStack then pcall(t5.SetSlider, _slTLStack, t12.autofarm.inspireTLStackLimit or 6, true) end
			if _slEmergDying then pcall(t5.SetSlider, _slEmergDying, t12.autofarm.inspireEmergDyingCount or 2, true) end
		end
		_G.AtlasSyncInspireUI = _syncSynUI

		-- === SEPARATE COLLAPSIBLE MINI SUB-CATEGORY: LOBS ===
		local lobBtn = instanceNew("TextButton")
		lobBtn.Size = UDim2.new(1, -4, 0, 24)
		lobBtn.BackgroundColor3 = Color3.fromRGB(28, 34, 46)
		lobBtn.BorderSizePixel = 0
		lobBtn.Font = Enum.Font.GothamBold
		lobBtn.TextSize = 10.5
		lobBtn.TextColor3 = Color3.fromRGB(228, 236, 248)
		lobBtn.Text = "+  Lobs"
		lobBtn.Parent = smartPanel.Box
		local lbc = instanceNew("UICorner") lbc.CornerRadius = UDim.new(0, 5) lbc.Parent = lobBtn
		local lbs = instanceNew("UIStroke") lbs.Color = Color3.fromRGB(82, 108, 146) lbs.Transparency = 0.4 lbs.Thickness = 1 lbs.Parent = lobBtn

		local lobHolder = instanceNew("Frame")
		lobHolder.Visible = false
		lobHolder.Size = UDim2.new(1, -4, 0, 0)
		lobHolder.AutomaticSize = Enum.AutomaticSize.Y
		lobHolder.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		lobHolder.BorderSizePixel = 0
		lobHolder.Parent = smartPanel.Box
		local lhc = instanceNew("UICorner") lhc.CornerRadius = UDim.new(0, 5) lhc.Parent = lobHolder
		local lhs = instanceNew("UIStroke") lhs.Color = Color3.fromRGB(64, 82, 114) lhs.Transparency = 0.55 lhs.Thickness = 1 lhs.Parent = lobHolder
		local lhPad = instanceNew("UIPadding")
		lhPad.PaddingTop = UDim.new(0, 4); lhPad.PaddingBottom = UDim.new(0, 4)
		lhPad.PaddingLeft = UDim.new(0, 4); lhPad.PaddingRight = UDim.new(0, 4)
		lhPad.Parent = lobHolder
		local lhLay = instanceNew("UIListLayout") lhLay.Padding = UDim.new(0, 3) lhLay.Parent = lobHolder
		local lobBox = {Box = lobHolder}

		local _lobOpen = false
		lobBtn.MouseButton1Click:Connect(function()
			_lobOpen = not _lobOpen
			lobHolder.Visible = _lobOpen
			lobBtn.Text = (_lobOpen and "-  " or "+  ") .. "Lobs"
		end)

		farming.lobs = v3818("Farm Predicted Lobs", lobBox, function(on)
			if not on then t1.tasks.lobs = nil end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "lobs", {
			Tooltip = "Predicts landing spots of arcing lob tokens & integrates them into smart routing."
		})
		farming.collectAllLobs = v3818("Collect All Lobs Above All", lobBox, function(on)
			_applyLobsPriority(on and "above_all" or "above_normal")
			if farming.lobsAbsolute then pcall(t5.ToggleSwitch, farming.lobsAbsolute, false, true) end
			if on then
				if t18 and t18.predictedLobs and next(t18.predictedLobs) ~= nil then
					t1.tasks.lobs = true
				end
			elseif not t12.autofarm.lobs then
				t1.tasks.lobs = nil
			end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "collectAllLobs")
		farming.lobsAbsolute = v3818("Lobs Absolute Priority", lobBox, function(on)
			if on then
				t12.autofarm.lobs = true
				if farming.lobs then pcall(t5.ToggleSwitch, farming.lobs, true, true) end
				_applyLobsPriority("absolute")
				if farming.collectAllLobs then pcall(t5.ToggleSwitch, farming.collectAllLobs, true, true) end
				if t18 and t18.predictedLobs and next(t18.predictedLobs) ~= nil then
					t1.tasks.lobs = true
					if t1.task2 and t1.task2.name ~= "lobs" and not t1.context.avoid and t1.priority.lobs and t1.priority.lobs < t1.task2.priority then
						t1.context.cancelled2 = true
					end
				end
			else
				_applyLobsPriority(t12.autofarm.collectAllLobs and "above_all" or "above_normal")
			end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "lobsAbsolute", {
			Tooltip = "Places lobs strictly above ALL tokens (boost, inspire, link, priority, normal)."
		})
		farming.boostExtIncludeLobs = v3818("Boost Ext: Include Lobs", lobBox, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "boostExtIncludeLobs", {
			Tooltip = "Allows Smart Boost Logic to track and target arcing lob boost tokens."
		})
		farming.boostExtIncludeDuped = v3818("Boost Ext: Include Duped", lobBox, function(on)
			if t10 and t10.duped then
				pcall(t10.duped, (on and t12.autofarm.smartBoostExt ~= false and _hasAnyBoostEnabled(t12.autofarm)) or (t12.autofarm.smartInspire and t12.autofarm.inspireSrcDuped ~= false))
			end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, t12.autofarm, "boostExtIncludeDuped", {
			Tooltip = "Allows Smart Boost Logic to track and target duped boost tokens."
		})

		t5.ToggleFolder(smartPanel, true)
		if t5.RefreshFolder then pcall(t5.RefreshFolder, smartPanel) end

		-- === STAR SHOWER / BEESMAS LIGHTS COUNTER HOOK ===
		local _starEvState = {ssCount = nil, ssMax = 40, ssAt = 0, blCount = nil, blMax = 25, blAt = 0}
		pcall(function()
			if Events and Events:FindFirstChild("PlayerAbilityEvent") then
				t10:Add("inspireStarEvents", Events.PlayerAbilityEvent.OnClientEvent:Connect(function(tbl)
					if type(tbl) ~= "table" then return end
					local nowE = os.clock()
					for k, v in tbl do
						if type(k) == "string" and type(v) == "table" then
							local kl = string.lower(k)
							local isSS = (kl == "star shower") or (string.find(kl, "star shower", 1, true) ~= nil)
							local isBL = (string.find(kl, "beesmas", 1, true) ~= nil and string.find(kl, "light", 1, true) ~= nil)
								or (string.find(kl, "holiday light", 1, true) ~= nil)
							if isSS then
								if v.Action == "Update" and type(v.Values) == "table" then
									local cur, mx = tonumber(v.Values[1]), tonumber(v.Values[2])
									if mx and mx > 0 then _starEvState.ssMax = mx end
									if cur then _starEvState.ssCount = cur; _starEvState.ssAt = nowE end
								elseif v.Action == "Use" or v.Action == "Remove" then
									_starEvState.ssCount = 0; _starEvState.ssAt = nowE
								end
							elseif isBL then
								if v.Action == "Update" and type(v.Values) == "table" then
									local cur, mx = tonumber(v.Values[1]), tonumber(v.Values[2])
									if mx and mx > 0 then _starEvState.blMax = mx end
									if cur then _starEvState.blCount = cur; _starEvState.blAt = nowE end
								elseif v.Action == "Use" or v.Action == "Remove" then
									_starEvState.blCount = 0; _starEvState.blAt = nowE
								end
							end
						end
					end
				end))
			end
		end)

		local _buffBarCache = setmetatable({}, {__mode = "v"})
		local _buffStateCache = {}
		local function _readBuffStateExt(name, dur)
			if not BuffTile or not BuffTile.GetBuffInfo then return 0, 0 end
			local nowR = os.clock()
			local cs = _buffStateCache[name]
			if cs and (nowR - cs[1]) < 0.15 then
				return cs[2], math.max(0, cs[3] - (nowR - cs[1]))
			end
			local tStart, stacks = u60(BuffTile.GetBuffInfo, name)
			if not tStart or type(stacks) ~= "number" or stacks <= 0 then
				if cs then cs[1], cs[2], cs[3] = nowR, 0, 0 else _buffStateCache[name] = {nowR, 0, 0} end
				return 0, 0
			end
			local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(name, dur)) or dur
			local left = math.max(0, effDur - (os.time() - tStart))
			local bar = _buffBarCache[name]
			if not bar or not bar.Parent then
				if BuffTile.GetBuffTile then
					local okT, tile = pcall(u60, BuffTile.GetBuffTile, name)
					if okT and tile and tile.Obj then
						local bg = tile.Obj:FindFirstChild("BG")
						bar = bg and bg:FindFirstChild("Bar") or nil
						_buffBarCache[name] = bar or false
					end
				end
			end
			if bar and bar ~= false and bar.Parent and bar.Size and bar.Size.Y then
				local frac = math.clamp(bar.Size.Y.Scale, 0, 1)
				if _G._AtlasObserveBuffDuration then
					effDur = _G._AtlasObserveBuffDuration(name, dur, tStart, frac)
				end
				left = frac * effDur
			end
			local stFl = math.floor(stacks)
			if cs then cs[1], cs[2], cs[3] = nowR, stFl, left else _buffStateCache[name] = {nowR, stFl, left} end
			return stFl, left
		end

		local function _getStarEventHold(nowC)
			local holdThr = math.clamp(math.floor((tonumber(t12 and t12.autofarm and t12.autofarm.inspireStarHoldTokens) or 5) + 0.5), 1, 20)
			local activeSS, activeBL = 0, 0
			if t18 and t18.shower then
				for _, sv in t18.shower do
					if type(sv) == "table" and sv.End and sv.End > nowC then
						if sv.Kind == "beesmas" then activeBL += 1 else activeSS += 1 end
					end
				end
			end
			local ssRem, blRem = nil, nil
			if _starEvState.ssCount ~= nil then
				ssRem = math.max(0, (_starEvState.ssMax or 40) - _starEvState.ssCount)
			elseif BuffTile and BuffTile.GetBuffInfo then
				local okS, _, sStacks = pcall(u60, BuffTile.GetBuffInfo, "Star Shower")
				if okS and type(sStacks) == "number" and sStacks > 0 and sStacks <= 40 then
					ssRem = math.max(0, 40 - math.floor(sStacks))
				end
			end
			if _starEvState.blCount ~= nil then
				blRem = math.max(0, (_starEvState.blMax or 25) - _starEvState.blCount)
			elseif BuffTile and BuffTile.GetBuffInfo then
				local okB, _, bStacks = pcall(u60, BuffTile.GetBuffInfo, "Beesmas Lights")
				if okB and type(bStacks) == "number" and bStacks > 0 and bStacks <= 25 then
					blRem = math.max(0, 25 - math.floor(bStacks))
				end
			end
			local activeShower = (activeSS > 0 or activeBL > 0)
			local near = activeShower or (ssRem ~= nil and ssRem < holdThr) or (blRem ~= nil and blRem < holdThr)
			if t18 then
				t18.starShowerRem = ssRem
				t18.beesmasLightsRem = blRem
				t18.inspireHoldForStars = near
			end
			return near, ssRem, blRem, activeShower, activeSS, activeBL
		end

		-- === UNIFIED SMART MONITOR ENGINE ===
		local _inspireSeenAt = setmetatable({}, {__mode = "k"})
		local _commit = {
			inspKey = nil, inspAt = 0, inspScore = math.huge,
			boostKey = nil, boostAt = 0, boostScore = math.huge,
		}
		local _uiSyncAt = 0
		local _monColRef, _monRootRef, _monHumRef, _monLastCh = nil, nil, nil, nil
		local _monStatesBuf, _monDyingBuf, _monTlBuf = {}, {}, {}
		t9:Add("boostExtMonitor", function()
			local sleeping = false
			while smartPanel and smartPanel.Box and smartPanel.Box.Parent do
				local afB = t12 and t12.autofarm
				local asB = t12 and t12.assist
				local _baActive = asB and asB.enabled and ((not (afB and afB.enabled)) or (_G._AtlasStopped == true) or (not u27))
				local runInsp = afB and ((afB.smartInspire and afB.enabled and u27) or (_baActive and asB.smartInspire))
				local _baAllBoosts = _baActive and asB.boostExtAll == true
				local maxActivePrio = -1
				local anyBoost = _baAllBoosts
				if afB then
					for _, def in ipairs(_boostDefs) do
						if _baAllBoosts or afB[def.cfg] == true then
							anyBoost = true
							local ep = _getEffBuffPrio(afB, def.key)
							if ep > maxActivePrio then maxActivePrio = ep end
						end
					end
				end
				-- Priority 0 is normal priority (still monitored & collected!)
				local runBoost = afB and ((afB.smartBoostExt ~= false and anyBoost and afB.enabled and u27) or (_baActive and asB.smartBoostExt and anyBoost))
				if not (runInsp or runBoost) then
					if not sleeping then
						sleeping = true
						if t18 then
							t18.smartInspireTarget = nil; t18.smartInspireDupedKey = nil
							t18.inspireTokenCount = 0; t18.inspireBlockTokenLink = false
							t18.inspireTLReason = "sleep"
							t18.smartBoostTarget = nil; t18.smartBoostId = nil
							t18.smartBoostDupedKey = nil; t18.smartBoostLandAt = nil
							t18._smartInspireUrgentPos = nil; t18._smartBuffUrgentPos = nil
							t18._smartWantSmiley = false; t18._smartBlockSmiley = false
							t18._smartConservePrecision = false
						end
						t1.tasks.inspireext = nil
						t1.tasks.boostext = nil
						pcall(function()
							statusTop.Text = "Inspire: sleep (off)"
							statusSub.Text = "Path: idle | Star: -"
						end)
					end
					task.wait(0.75)
					continue
				end
				sleeping = false
				pcall(function()
					local nowC = os.clock()
					local ch = LocalPlayer and LocalPlayer.Character
					if ch ~= _monLastCh or not _monRootRef or not _monRootRef.Parent then
						_monLastCh = ch
						_monRootRef = ch and ch:FindFirstChild("HumanoidRootPart") or nil
						_monHumRef = ch and ch:FindFirstChildOfClass("Humanoid") or nil
					elseif not _monHumRef or not _monHumRef.Parent then
						_monHumRef = ch and ch:FindFirstChildOfClass("Humanoid") or nil
					end
					local root, hum = _monRootRef, _monHumRef
					local spd = (hum and math.max(hum.WalkSpeed, 16)) or 24
					local fBucket = u65 and t18 and t18.field and t18.field[u65] or nil
					local function _inScope(pos)
						if not pos then return false end
						if u65 then return v67(pos) == u65 end
						if not root then return false end
						local dx0, dz0 = pos.X - root.Position.X, pos.Z - root.Position.Z
						return (dx0 * dx0 + dz0 * dz0) <= 2704
					end
					local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
					local function _etaTo(pos)
						if not (root and pos) then return math.huge end
						local dx, dz = pos.X - root.Position.X, pos.Z - root.Position.Z
						return math.sqrt(dx * dx + dz * dz) / spd + 0.10 + pingS * 0.85
					end

					-- 1) Read Inspire & all enabled boost/combat states
					local inspStacks, inspLeft = _readBuffStateExt("Inspire", INSPIRE_BUFF_DUR)
					if t18 then t18.inspireStacks = inspStacks; t18.inspireLeft = inspLeft end
					local states = _monStatesBuf
					local dyingBuffs = _monDyingBuf
					table.clear(dyingBuffs)
					local dyingUnreachable = 0
					local urgentBuffPos, urgentBuffLeft = nil, math.huge
					local needPrecConserve = false
					for _, def in ipairs(_boostDefs) do
						local st, lf = 0, 0
						if _baAllBoosts or afB[def.cfg] == true then
							st, lf = _readBuffStateExt(def.key, def.dur)
							local effDurD = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(def.key, def.dur)) or def.dur
							local rawThr = (afB.boostExtWarnByBuff and tonumber(afB.boostExtWarnByBuff[def.key])) or _defaultBoostWarn[def.key] or 2.0
							local effThr = math.min(math.clamp(rawThr, 0.2, 10.0), effDurD * 0.6)
							local dynMax = _getDynamicMaxStacks(def, afB)
							if st > 0 and lf <= effThr + 0.8 then
								dyingBuffs[def.key] = {stacks = st, left = lf, thr = effThr, dynMax = dynMax, def = def}
							end
							if def.key == "Precision" and (st < dynMax or lf <= effThr + 1.5) then
								needPrecConserve = true
							end
						end
						local sSlot = states[def.key]
						if sSlot then
							sSlot.stacks, sSlot.left = st, lf
						else
							states[def.key] = {stacks = st, left = lf}
						end
					end

					-- 2) Gather Token Link positions & count duped tokens for 2-path decisions
					local tlPositions = _monTlBuf
					table.clear(tlPositions)
					if fBucket and fBucket.tokenlink then
						for _, tp in fBucket.tokenlink do
							if typeof(tp) == "Vector3" and _inScope(tp) then
								table.insert(tlPositions, tp)
							end
						end
					end
					local bestTlPos, bestTlEta = nil, math.huge
					for i = 1, #tlPositions do
						local e = _etaTo(tlPositions[i])
						if e < bestTlEta then bestTlEta = e; bestTlPos = tlPositions[i] end
					end
					local dupedActiveCount = 0
					local dupedNearestEta = math.huge
					local dupedSumEta = 0
					if t18 and t18.dupedtokens then
						for dk, dv in t18.dupedtokens do
							if dv and dv.Position and (nowC - (dv.Start or nowC)) > 60 then
								t18.dupedtokens[dk] = nil
							elseif dv and dv.Position and _inScope(dv.Position) then
								local e = _etaTo(dv.Position)
								dupedActiveCount += 1
								dupedSumEta += e
								if e < dupedNearestEta then dupedNearestEta = e end
							end
						end
					end

					-- 3) Classify & gather Inspire candidates honoring configurable sources & rank order (#1..#5)
					local nearStarEv, ssRem, blRem, activeShower, activeSS, activeBL = _getStarEventHold(nowC)
					local inspCount = 0
					local inspDupedCount = 0
					local inspUrgentPos, inspUrgentSlack = nil, math.huge
					local bestInsp = nil
					local srcOrd = afB.inspireSrcOrder or _defaultInspSrcOrder
					local function _srcEnabled(kind)
						if kind == "star" then return afB.inspireSrcStar ~= false end
						if kind == "beesmas" then return afB.inspireSrcBeesmas ~= false end
						if kind == "lob" then return afB.inspireSrcLob ~= false end
						if kind == "duped" then return afB.inspireSrcDuped ~= false end
						return afB.inspireSrcMap ~= false
					end
					local function _classifyMapInspKind(pos)
						if t18 and t18.shower then
							for sKey, sv in t18.shower do
								if type(sv) == "table" and sv.End and sv.End > nowC then
									local sp = (typeof(sKey) == "Vector3") and sKey or sv.Pos
									if typeof(sp) == "Vector3" then
										local dx, dz = pos.X - sp.X, pos.Z - sp.Z
										local rad = math.max(6, tonumber(sv.Radius) or 6)
										if (dx * dx + dz * dz) <= (rad * rad) then
											return (sv.Kind == "beesmas") and "beesmas" or "star"
										end
									end
								end
							end
						end
						return "token"
					end
					local expMarginCfg = math.clamp(tonumber(afB.inspireExpiryMargin) or 0.50, 0.10, 1.50)
					local _inspCommittedValid = false
					local _inspRunning = (t1 and t1.task2 and t1.task2.name == "inspireext") == true
					local function _considerInsp(pos, cKey, kind, dKey, tokLeft, isFading, hasExact)
						if not _srcEnabled(kind) then return end
						if not (root and hum and hum.Health > 0 and _inScope(pos)) then return end
						local isPart = (kind == "token" or kind == "star" or kind == "beesmas")
						local eta = _etaTo(pos)
						-- Only drop a token if its exact server timer says it's already gone
						if hasExact and tokLeft ~= nil and tokLeft <= 0.05 then return end
						local sr = math.clamp(tonumber(srcOrd[kind]) or _defaultInspSrcOrder[kind] or 5, 1, 5)
						local slack = (tokLeft ~= nil) and (tokLeft - eta) or 3.0
						if slack < inspUrgentSlack then inspUrgentSlack = slack; inspUrgentPos = pos end
						local blinkUrg = (isFading == true and not hasExact and tokLeft ~= nil and slack <= (expMarginCfg + 0.35))
						local urgent = blinkUrg or (tokLeft ~= nil and slack <= expMarginCfg)
						-- Clean ordering: expiring/blinking first, then source rank, then nearest
						local score = (urgent and -100.0 or 0) + sr * 3.0 + eta
						if _commit.inspKey == cKey then
							_inspCommittedValid = true
							-- Stay on the chosen live token until it's actually collected/gone
							if _inspRunning then
								score = -1000.0
							end
						end
						if (not bestInsp) or score < bestInsp.score then
							bestInsp = {pos = pos, part = isPart and cKey or nil, key = cKey, kind = kind, dKey = dKey, eta = eta, tokLeft = tokLeft, isFading = isFading == true, hasExact = hasExact == true, blinkUrg = blinkUrg, srcRank = sr, score = score, urgent = urgent}
						end
					end
					if runInsp and root and hum and hum.Health > 0 then
						if not _monColRef or not _monColRef.Parent then
							_monColRef = workspace:FindFirstChild("Collectibles")
						end
						local colFolder = _monColRef
						local collectedParts = _G._AtlasCollectedParts
						if colFolder and (afB.inspireSrcMap ~= false or afB.inspireSrcStar ~= false or afB.inspireSrcBeesmas ~= false) then
							local _inspCache = t18._inspDecalCache
							if not _inspCache then _inspCache = setmetatable({}, {__mode = "k"}); t18._inspDecalCache = _inspCache end
							for _, part in ipairs(colFolder:GetChildren()) do
								if part:IsA("BasePart") and (not collectedParts or not collectedParts[part]) then
									local effTr = math.max(tonumber(part.Transparency) or 0, tonumber(part.LocalTransparencyModifier) or 0)
									if effTr < 0.85 and _inScope(part.Position) then
										local isInsp = _inspCache[part]
										if isInsp == nil then
											local dec = part:FindFirstChild("FrontDecal")
											if dec then
												isInsp = (string.find(tostring(dec.Texture), "2000457501", 1, true) ~= nil)
												_inspCache[part] = isInsp
											end
										end
										if isInsp then
											local mKind = _classifyMapInspKind(part.Position)
											if _srcEnabled(mKind) then
												if not _inspireSeenAt[part] then _inspireSeenAt[part] = nowC end
												local seenLeft = math.max(0, INSPIRE_TOKEN_LIFE - (nowC - _inspireSeenAt[part]))
												local tokLeft, isFading, hasExact, isExpired = seenLeft, false, false, false
												if _G._AtlasEstimateTokenLife then
													local estL, estFade, _, estExact, estExp = _G._AtlasEstimateTokenLife(part, nowC, false)
													isExpired = (estExp == true)
													isFading = (estFade == true)
													hasExact = (estExact == true)
													if estL ~= nil then
														if hasExact then
															tokLeft = estL
														elseif isFading then
															tokLeft = math.min(estL, seenLeft)
														else
															tokLeft = seenLeft
														end
													end
												elseif _G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(part) then
													isExpired = true
												end
												if not isExpired then
													inspCount += 1
													_considerInsp(part.Position, part, mKind, nil, tokLeft, isFading, hasExact)
												end
											end
										end
									end
								end
							end
						end
						if afB.inspireSrcDuped ~= false and t18 and t18.dupedtokens then
							if not t18._inspireDupedHooked and t10 and t10.duped then
								t18._inspireDupedHooked = true; pcall(t10.duped, true)
							end
							for dk, dv in t18.dupedtokens do
								if dv and dv.Position and _inScope(dv.Position) and string.match(tostring(dv.Icon or dv.Texture or ""), "%d+") == "2000457501" then
									inspCount += 1; inspDupedCount += 1
									local eta = _etaTo(dv.Position)
									local age = nowC - (dv.Start or 0)
									if dv.ChargeStart or age >= math.max(0, 2.0 - math.min(eta, 1.5)) then
										_considerInsp(dv.Position, "d:" .. tostring(dk), "duped", dk, nil, false, false)
									end
								end
							end
						end
						if afB.inspireSrcLob ~= false and t18 and t18.predictedLobs then
							for lk, lv in t18.predictedLobs do
								if lv and lv.LandPos and (not lv.ExpireAt or lv.ExpireAt > nowC) and _inScope(lv.LandPos) then
									if tostring(lv.IconId or ""):match("%d+") == "2000457501" then
										local tokLeft = math.max(0.1, (lv.ExpireAt or (nowC + 2.5)) - nowC)
										local landIn = math.max(0, (lv.LandAt or nowC) - nowC)
										if landIn <= tokLeft then
											_considerInsp(lv.LandPos, "l:" .. tostring(lk), "lob", lv.LandAt, tokLeft, false, lv.ExpireAt ~= nil)
										end
									end
								end
							end
						end
					end
					if t18 then
						t18.inspireTokenCount = inspCount
						t18.inspireDupedCount = inspDupedCount
						t18._smartInspireUrgentPos = inspUrgentPos
					end

					-- 4) Scan Boost & Combat token candidates with strict per-buff priority ordering:
					--    Urgent (remaining time <= Warn(s)): P3 first -> P2 -> P1 -> P0
					--    Building (below max stacks): P3 first -> P2 -> P1 -> P0
					--    P0 is normal priority (NOT skipped!)
					local bestBoost = nil
					local directSaveCount = 0
					if runBoost and root and hum and hum.Health > 0 then
						local function _considerBoost(pos, idKey, cKey, kind, dKey, def, tokLeft)
							if not def or not _inScope(pos) then return end
							if not (_baAllBoosts or afB[def.cfg] == true) then return end
							local effBp = _getEffBuffPrio(afB, def.key)
							local eta = _etaTo(pos)
							if (kind == "token" or kind == "lob") and tokLeft and tokLeft < (eta + 0.35) then return end
							local bs = states[def.key] or {stacks = 0, left = 0}
							local dynMax = _getDynamicMaxStacks(def, afB)
							local effDefDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(def.key, def.dur)) or def.dur
							local rawBuffThr = (afB.boostExtWarnByBuff and tonumber(afB.boostExtWarnByBuff[def.key])) or _defaultBoostWarn[def.key] or 2.0
							local effThr = math.min(math.clamp(rawBuffThr, 0.2, 10.0), effDefDur * 0.6)
							local isMaxed = (bs.stacks >= dynMax)
							local bufSlack = bs.left - eta
							local isUrgentRefresh = (bs.stacks > 0 and bufSlack <= effThr)
							local trig = false
							local score = 9999
							if isUrgentRefresh then
								-- Duration approached refresh threshold: collect P3 FIRST, then P2, P1, P0
								trig = true
								directSaveCount += 1
								if bs.left < urgentBuffLeft then urgentBuffLeft = bs.left; urgentBuffPos = pos end
								score = -1000 - effBp * 100 + math.clamp(bufSlack, -10, 10) * 2.0 + eta * 0.25
							elseif not isMaxed then
								-- Building stacks: strictly P3 > P2 > P1 > P0
								trig = true
								score = -500 - effBp * 100 - (bs.stacks <= 0 and 20 or 0) + eta * 0.40
							end
							if trig then
								if kind == "duped" then score -= 0.15 end
								if _commit.boostKey == cKey and (nowC - _commit.boostAt) <= 0.35 then
									score -= 2.2
								end
								if (not bestBoost) or score < bestBoost.score then
									bestBoost = {pos = pos, idKey = idKey, cKey = cKey, kind = kind, dKey = dKey, def = def, effBp = effBp, eta = eta, tokLeft = tokLeft, score = score, urgent = isUrgentRefresh}
								end
							end
						end
						if fBucket and fBucket.bufftoken then
							for tokId, b in fBucket.bufftoken do
								local def = b and b.Buff and _boostDefByName[b.Buff]
								if def and (_baAllBoosts or afB[def.cfg] == true) and b.Position then
									local dur = b.Dur or def.life
									local tokLeft = b.SpawnedAt and math.max(0, dur - (nowC - b.SpawnedAt)) or def.life
									_considerBoost(b.Position, tokId, "bt:" .. tostring(tokId), "token", nil, def, tokLeft)
								end
							end
						end
						if afB.boostExtIncludeDuped ~= false and t18 and t18.dupedtokens then
							if not t18._boostDupedHooked and t10 and t10.duped then
								t18._boostDupedHooked = true; pcall(t10.duped, true)
							end
							for dk, dv in t18.dupedtokens do
								if dv and dv.Position and _inScope(dv.Position) then
									local id = string.match(tostring(dv.Icon or dv.Texture or ""), "%d+")
									local d = id and _boostDefByIconId[id] or nil
									local def = (d and (_baAllBoosts or afB[d.cfg] == true)) and d or nil
									if def then
										local eta = _etaTo(dv.Position)
										local age = nowC - (dv.Start or 0)
										if dv.ChargeStart or age >= math.max(0, 2.0 - math.min(eta, 1.5)) then
											_considerBoost(dv.Position, nil, "bd:" .. tostring(dk), "duped", dk, def, nil)
										end
									end
								end
							end
						end
						if afB.boostExtIncludeLobs and t18 and t18.predictedLobs then
							for lk, lv in t18.predictedLobs do
								if not lv or not lv.LandPos or (lv.ExpireAt and lv.ExpireAt <= nowC) or (lv.Part and (not lv.Part.Parent or (lv.Part:IsA("BasePart") and lv.Part.Transparency >= 0.85))) then
									t18.predictedLobs[lk] = nil
								elseif _inScope(lv.LandPos) then
									local lid = lv.IconId and tostring(lv.IconId):match("%d+") or nil
									local d = lid and _boostDefByIconId[lid] or nil
									local lobDef = (d and (_baAllBoosts or afB[d.cfg] == true)) and d or nil
									if lobDef then
										local lobLeft = math.max(0.1, (lv.ExpireAt or (nowC + 2.5)) - nowC)
										_considerBoost(lv.LandPos, nil, "bl:" .. tostring(lk), "lob", lv.LandAt, lobDef, lobLeft)
									end
								end
							end
						end
					end
					if t18 then t18._smartBuffUrgentPos = urgentBuffPos end

					-- 5) Count dying buffs for 2-path (Direct vs Token Link) evaluation
					local dyingCount = 0
					for _ in dyingBuffs do dyingCount += 1 end
					if dyingCount > directSaveCount then dyingUnreachable = dyingCount - directSaveCount end

					-- Configurable Multi-Inspire vs Token Link policy
					local blockTL = false
					local pathMode = "Direct"
					local tlReason = "ok"
					local tlCount = #tlPositions
					local tlMinC = math.clamp(math.floor((tonumber(afB.inspireTLMinCount) or 2) + 0.5), 1, 6)
					local tlMaxC = math.max(tlMinC, math.clamp(math.floor((tonumber(afB.inspireTLMaxCount) or 4) + 0.5), 2, 10))
					local tlStLim = math.clamp(math.floor((tonumber(afB.inspireTLStackLimit) or 6) + 0.5), 1, 15)
					local emergDying = math.clamp(math.floor((tonumber(afB.inspireEmergDyingCount) or 2) + 0.5), 1, 6)
					if runInsp and afB.inspireAvoidTLMulti ~= false and inspCount >= tlMinC and inspCount <= tlMaxC and inspStacks < tlStLim then
						blockTL = true
						tlReason = "hold(" .. inspCount .. ")"
					end
					local emergencyTL = (dyingCount >= emergDying and dyingUnreachable >= 1 and bestTlPos ~= nil)
					local saveBuffTL = false
					if runInsp and afB.inspireSaveBuffs ~= false and dyingCount >= 1 and bestTlPos then
						local directCost = bestBoost and bestBoost.eta or 99
						local tlGain = dyingCount * 4.5 + ((inspCount <= 2 or inspStacks >= tlStLim) and 1.4 or -inspCount * 0.7) - bestTlEta
						local dirGain = (bestBoost and 4.0 or 0) - directCost
						if emergencyTL or (tlGain > dirGain + 0.5 and bestTlEta <= 2.4) then
							saveBuffTL = true
							blockTL = false
							tlReason = emergencyTL and "emerg-TL" or ("save-TL(" .. tlCount .. ")")
						end
					end
					if afB.inspireTLSaveExp ~= false and bestInsp and bestInsp.tokLeft and (bestInsp.tokLeft - bestInsp.eta) <= math.max(0.28, expMarginCfg * 0.7) and bestTlPos then
						blockTL = false
						tlReason = "save-insp"
					end
					if saveBuffTL then pathMode = "TL-Save"
					elseif blockTL then pathMode = "No-TL"
					elseif bestInsp and bestInsp.urgent then pathMode = "Insp-Go" end

					-- 6) 2-Path Duped Token Choice: Smiley Token vs Direct pickup
					local wantSmiley, blockSmiley = false, false
					if afB.smartSmileyChoice ~= false and dupedActiveCount > 0 then
						local smileyPos = nil
						if t18 and t18.dupedsmiley then
							for _, sp in t18.dupedsmiley do
								local sPos = (typeof(sp) == "Vector3") and sp or (type(sp) == "table" and sp.Position or nil)
								if typeof(sPos) == "Vector3" and _inScope(sPos) then smileyPos = sPos break end
							end
						end
						if smileyPos then
							local sEta = _etaTo(smileyPos)
							local avgDirect = dupedSumEta / math.max(1, dupedActiveCount)
							local smileyScore = dupedActiveCount * 2.5 - sEta * 1.15
							local directScore = math.min(dupedActiveCount, 1.8) * 2.0 - math.min(dupedNearestEta, avgDirect) * 1.0
							if smileyScore >= directScore then
								wantSmiley = true; pathMode = "Smiley"
								if t1 and t1.tasks then t1.tasks.dupedsmiley = true end
							else
								blockSmiley = true
							end
						end
					end
					if t18 then
						t18.inspireBlockTokenLink = blockTL
						t18.inspireTLReason = tlReason
						t18._smartWantSmiley = wantSmiley
						t18._smartBlockSmiley = blockSmiley
						t18._smartConservePrecision = needPrecConserve or (inspCount >= 1 and inspLeft <= 2.2) or (dyingCount >= 1)
					end

					-- 7) Trigger Inspire target using switchable priority 1-4 & full Inspire Logics config
					local trigInsp = false
					if runInsp and bestInsp then
						local effInspDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur("Inspire", INSPIRE_BUFF_DUR)) or INSPIRE_BUFF_DUR
						local inspThr = math.min(math.clamp(tonumber(afB.inspireWarnSec) or 1.5, 0.1, INSPIRE_BUFF_DUR), effInspDur * 0.65)
						local expMargin = expMarginCfg
						local holdMaxSt = math.clamp(math.floor((tonumber(afB.inspireHoldSingleMaxStack) or 0) + 0.5), 0, 10)
						local isDeferrable = afB.inspireDeferNonMap == true or (bestInsp.kind == "token" or bestInsp.kind == "duped")
						local tokExp = (bestInsp.tokLeft ~= nil) and ((bestInsp.tokLeft - bestInsp.eta) <= expMargin)
						local buffExp = (inspLeft - bestInsp.eta) <= inspThr
						if afB.inspireForceOnDying ~= false and dyingCount >= 1 then
							trigInsp = true
						elseif not isDeferrable then
							trigInsp = true
						elseif bestInsp.urgent or bestInsp.blinkUrg or tokExp then
							trigInsp = true
						elseif nearStarEv then
							trigInsp = (inspStacks > 0) and buffExp or false
						elseif afB.inspireHoldSingle ~= false and inspCount == 1 and inspStacks <= holdMaxSt then
							trigInsp = (inspStacks > 0) and buffExp or false
						elseif afB.inspireWaitFirstOnly ~= false then
							trigInsp = (inspStacks == 0) and tokExp or true
						else
							trigInsp = (inspStacks > 0) and buffExp or true
						end
					end
					if not _inspCommittedValid then
						_commit.inspKey = nil
						_commit.inspAt = 0
					end
					if trigInsp and bestInsp and t18 then
						_applyInspirePriority(afB.inspirePriority)
						_commit.inspKey = bestInsp.key
						_commit.inspAt = nowC
						_commit.inspScore = bestInsp.score
						t18.smartInspireTarget = bestInsp.pos
						t18.smartInspirePart = bestInsp.part
						t18.smartInspireKey = bestInsp.key
						t18.smartInspireDupedKey = bestInsp.dKey
						t18.smartInspireAt = nowC
						t1.tasks.inspireext = true
						if t1.task2 and t1.task2.name ~= "inspireext" and t1.priority.inspireext and t1.priority.inspireext < t1.task2.priority then
							t1.context.cancelled2 = true
						end
					elseif t18 and not _inspRunning then
						t18.smartInspireTarget = nil
						t18.smartInspirePart = nil
						t18.smartInspireKey = nil
						t18.smartInspireDupedKey = nil
						t1.tasks.inspireext = nil
					end

					-- 8) Trigger Boost/Combat target & dynamically match boostext task priority to target tier (0..3)
					if runBoost and bestBoost and t18 then
						_applyBoostPriority(bestBoost.effBp)
						_commit.boostKey = bestBoost.cKey; _commit.boostAt = nowC; _commit.boostScore = bestBoost.score
						t18.smartBoostTarget = bestBoost.pos
						t18.smartBoostId = bestBoost.idKey
						t18.smartBoostDupedKey = (bestBoost.kind == "duped") and bestBoost.dKey or nil
						t18.smartBoostLandAt = (bestBoost.kind == "lob") and bestBoost.dKey or nil
						t18.smartBoostAt = nowC
						t1.tasks.boostext = true
						if t1.task2 and t1.priority.boostext and t1.priority.boostext < t1.task2.priority then
							t1.context.cancelled2 = true
						end
					elseif t18 and (nowC - (t18.smartBoostAt or 0)) > 0.75 then
						t18.smartBoostTarget = nil; t18.smartBoostId = nil
						t18.smartBoostDupedKey = nil; t18.smartBoostLandAt = nil
						t1.tasks.boostext = nil
					end

					-- 9) Update UI smoothly (throttled ~0.25s)
					if (nowC - _uiSyncAt) >= 0.25 then
						_uiSyncAt = nowC
						local ssTxt = (activeSS > 0) and ("LIVE×" .. activeSS) or (ssRem ~= nil and tostring(ssRem) or "-")
						local blTxt = (activeBL > 0) and ("LIVE×" .. activeBL) or (blRem ~= nil and tostring(blRem) or "-")
						local inspTxt = inspStacks > 0 and string.format("×%d (%.1fs)", inspStacks, inspLeft) or "off"
						local hcTag = (t18 and t18.hiveComboActive) and " [HC]" or ""
						local sp = t18 and t18._smartStarPlan
						local starTxt = "-"
						if sp and (nowC - (sp.at or 0)) <= 1.2 then
							if sp.nextReachable then
								starTxt = string.format("#1 > #2 OK (+%.1fs)", math.max(0, sp.nextSlack or 0))
							elseif sp.count and sp.count > 1 then
								starTxt = "#1 (no #2)"
							else
								starTxt = "#1 only"
							end
						end
						local topTxt = string.format("Inspire %s · P%d fld:%d | SS:%s BL:%s%s", inspTxt, math.clamp(math.floor((tonumber(afB.inspirePriority) or 3) + 0.5), 1, 4), inspCount, ssTxt, blTxt, hcTag)
						if statusTop.Text ~= topTxt then statusTop.Text = topTxt end
						local subTxt = string.format("Path: %s (%s) | Next Star: %s | Prec: %s",
							pathMode, tlReason, starTxt,
							(t18 and t18._smartConservePrecision) and "HOLD" or "OK")
						if statusSub.Text ~= subTxt then statusSub.Text = subTxt end
						if smartPanel.Open and _syncBoostRows then
							pcall(_syncBoostRows, states)
						end
					end
				end)
				task.wait(maxActivePrio >= 3 and 0.18 or (maxActivePrio == 2 and 0.25 or 0.32))
			end
		end)
		local _flameGuis = {}
		local _flameLabels = {}
		local _flameBbs = {}
		local _flameRecs = {}
		local _flameEspPool = {}
		local _flameAlive = {}
		local _flameGuiFolder = nil
		local _flameRootRef = nil
		local _flameLastTick = 0
		local _lastScytheSwing = 0
		local _flameUrgentCol = Color3.fromRGB(255, 96, 86)
		local _flameDarkCol = Color3.fromRGB(206, 118, 255)
		local _flameNormCol = Color3.fromRGB(255, 198, 92)
		local _flameOffset = Vector3.new(0, 3.2, 0)
		local function _clearFlameESP()
			for k in _flameGuis do
				_flameGuis[k] = nil
				_flameLabels[k] = nil
				_flameBbs[k] = nil
				_flameRecs[k] = nil
			end
			table.clear(_flameEspPool)
			if _flameGuiFolder then
				pcall(function() _flameGuiFolder:Destroy() end)
				_flameGuiFolder = nil
			end
			_flameRootRef = nil
			_G._AtlasScytheHoldDig = nil
		end
		pcall(function()
			local oldFl = workspace:FindFirstChild("AtlasFlameESP")
			if oldFl then oldFl:Destroy() end
		end)
		if _AtlasCore and _AtlasCore.RegisterCleanup then
			_AtlasCore.RegisterCleanup(_clearFlameESP)
		end
		local _fEspEqCache, _fEspEqAt = "", 0
		t10:Add("flameESP16", RunService.Heartbeat:Connect(function()
			local af = t12 and t12.autofarm
			local fc = t12 and t12.face
			local _as = t12 and t12.assist
			local _scytheAimOn = (((fc and fc.smartToolAim) or (_as and _as.enabled and _as.smartToolAim)) and (not fc or fc.smartScytheAim ~= false)) == true
			if not af or (not af.flameESP and not af.flameSmartRefresh and not _scytheAimOn) then
				if next(_flameGuis) or _flameGuiFolder or _G._AtlasScytheHoldDig then _clearFlameESP() end
				return
			end
			local nowC = os.clock()
			local step = tonumber(af.flameESPStep) or 0.08
			local minInterval = math.clamp(step, 0.08, 0.25)
			if (nowC - _flameLastTick) < minInterval then return end
			_flameLastTick = nowC
			local flames = t18 and t18.flame
			if not flames then return end
			if not next(flames) and not next(_flameGuis) then
				if _flameGuiFolder and not af.flameESP then _clearFlameESP() end
				return
			end
			local fmt = step <= 0.01 and "%.2fs" or (step <= 0.015 and "%.3fs" or "%.2fs")
			if af.flameESP and not _flameGuiFolder then
				_flameGuiFolder = instanceNew("Folder")
				_flameGuiFolder.Name = "AtlasFlameESP"
				_flameGuiFolder.Parent = workspace
			elseif not af.flameESP and _flameGuiFolder then
				_clearFlameESP()
			end
			table.clear(_flameAlive)
			local ch = LocalPlayer and LocalPlayer.Character
			if not _flameRootRef or not _flameRootRef.Parent or _flameRootRef.Parent ~= ch then
				_flameRootRef = ch and ch:FindFirstChild("HumanoidRootPart")
			end
			local rootPos = _flameRootRef and _flameRootRef.Position
			local refreshAt = af.flameRefreshAt or 1.2
			local careful = af.flameCarefulTool == true
			local urgentFlame, urgentLeft = nil, math.huge
			local hasFreshNearby = false
			for fk, fv in flames do
				if fv and fv.Position and fv.End then
					local rem = fv.End - nowC
					if rem > 0 then
						_flameAlive[fk] = true
						if af.flameESP and _flameGuiFolder then
							local rec = _flameGuis[fk]
							local lbl = _flameLabels[fk]
							local bb = _flameBbs[fk]
							if not rec or not rec.Parent then
								local pooled = table.remove(_flameEspPool)
								if pooled and pooled.part and pooled.part.Parent then
									rec, bb, lbl = pooled.part, pooled.bb, pooled.lbl
									rec.Position = fv.Position + _flameOffset
									bb.Enabled = true
								else
									local p = instanceNew("Part")
									p.Anchored = true
									p.CanCollide = false
									p.CanQuery = false
									p.CanTouch = false
									p.Transparency = 1
									p.Size = Vector3.new(0.2, 0.2, 0.2)
									p.Position = fv.Position + _flameOffset
									p.Parent = _flameGuiFolder
									local nbb = instanceNew("BillboardGui")
									nbb.Size = UDim2.fromOffset(56, 18)
									nbb.AlwaysOnTop = true
									nbb.Parent = p
									local tl = instanceNew("TextLabel")
									tl.BackgroundTransparency = 0.35
									tl.BackgroundColor3 = Color3.fromRGB(18, 12, 12)
									tl.Size = UDim2.fromScale(1, 1)
									tl.Font = Enum.Font.GothamBold
									tl.TextSize = 11
									tl.BorderSizePixel = 0
									tl.Parent = nbb
									local cc = instanceNew("UICorner")
									cc.CornerRadius = UDim.new(0, 4)
									cc.Parent = tl
									rec, bb, lbl = p, nbb, tl
									pooled = {part = p, bb = nbb, lbl = tl}
								end
								_flameGuis[fk] = rec
								_flameBbs[fk] = bb
								_flameLabels[fk] = lbl
								_flameRecs[fk] = pooled
							end
							if lbl then
								local snapped = math.floor(rem / step + 0.5) * step
								local txt = string.format(fmt, snapped)
								if lbl.Text ~= txt then lbl.Text = txt end
								local col = rem <= refreshAt and _flameUrgentCol or (fv.Dark and _flameDarkCol or _flameNormCol)
								if lbl.TextColor3 ~= col then lbl.TextColor3 = col end
							end
						end
						if rootPos then
							local fdx, fdy, fdz = rootPos.X - fv.Position.X, rootPos.Y - fv.Position.Y, rootPos.Z - fv.Position.Z
							local distSq = fdx * fdx + fdy * fdy + fdz * fdz
							local _uDist = math.clamp(tonumber(fc and fc.flameUrgentDist) or 14, 6, 30)
							local _hDist = math.clamp(tonumber(fc and fc.flameHoldDist) or 14.5, 6, 30)
							if rem <= refreshAt then
								if distSq <= (_uDist * _uDist) and rem < urgentLeft then
									urgentLeft = rem
									urgentFlame = fv
								end
							elseif careful and distSq <= (_hDist * _hDist) then
								hasFreshNearby = true
							end
						end
					end
				end
			end
			for k, obj in _flameGuis do
				if not _flameAlive[k] then
					local bb = _flameBbs[k]
					local lbl = _flameLabels[k]
					if obj and obj.Parent and bb and lbl and #_flameEspPool < 48 then
						bb.Enabled = false
						local poolRec = _flameRecs[k]
						if poolRec then
							poolRec.part, poolRec.bb, poolRec.lbl = obj, bb, lbl
							_flameEspPool[#_flameEspPool + 1] = poolRec
						else
							_flameEspPool[#_flameEspPool + 1] = {part = obj, bb = bb, lbl = lbl}
						end
					elseif obj then
						pcall(obj.Destroy, obj)
					end
					_flameGuis[k] = nil
					_flameBbs[k] = nil
					_flameLabels[k] = nil
					_flameRecs[k] = nil
				end
			end
			local _wantScytheSwing = af.flameSmartRefresh or _scytheAimOn
			local _baScytheRun = (_as and _as.enabled and _as.smartToolAim and _scytheAimOn and (not (af and af.enabled) or _G._AtlasStopped == true or not u27) and (_AtlasCore and _AtlasCore.Active)) == true
			if _wantScytheSwing and ((u27 and not _G._AtlasStopped) or _baScytheRun) then
				if (nowC - _fEspEqAt) >= 0.7 then
					_fEspEqAt = nowC
					local eqNm = ""
					pcall(function()
						local v = u60(ClientStatCache.Get, nil, "EquippedCollector")
						if type(v) == "string" then eqNm = v end
						if eqNm == "" and Character and Character:FindFirstChild("Dark Scythe") then
							eqNm = "Dark Scythe"
						end
					end)
					_fEspEqCache = string.lower(eqNm)
				end
				local isScythe = string.find(_fEspEqCache, "dark scythe", 1, true) ~= nil
				if isScythe or af.flameSmartRefresh then
					if urgentFlame then
						-- Override Auto Dig hold and immediately swing to extend expiring flame cluster
						_G._AtlasScytheHoldDig = nil
						local delayReq = tonumber(af.flameToolDelay) or 0.35
						if (nowC - _lastScytheSwing) >= delayReq then
							_lastScytheSwing = nowC
							pcall(function()
								if t11 and t11.LocalCollect then u60(t11.LocalCollect) end
							end)
						end
					elseif careful and hasFreshNearby then
						_G._AtlasScytheHoldDig = true
					elseif not _scytheAimOn then
						_G._AtlasScytheHoldDig = nil
					end
				elseif _G._AtlasScytheHoldDig then
					_G._AtlasScytheHoldDig = nil
				end
			end
		end))
	end)()
	do
		local farmSettings = v3816("Farm Settings", Farming)
		if type(t12.autofarm) ~= "table" then t12.autofarm = {} end
		farming.scorching = v3818("Auto Scorching Star", farmSettings, function(p699)
			if not (p699 or autofarm.flames) then
				t1.tasks.flames = nil
			end
		end, autofarm, "scorching", {
			BoostIcon = _G.AtlasBoostIcons["Scorching Star"]
		})
		farming.scorchingscore = v3821("Maximum Scorching Score", farmSettings, nil, 0, 250, autofarm, "scorchingscore", {
			Left = true
		})
		farming.flames = v3818("Farm Fires", farmSettings, function(p707)
			if not (p707 or autofarm.scorching) then
				t1.tasks.flames = nil
			end
		end, autofarm, "flames", {
			BoostIcon = _G.AtlasBoostIcons["Flame Heat"]
		})
		farming.xflame = v3818("Auto Line Up X-Flame (When >= 18)", farmSettings, function(p700)
			t1.tasks.xflamelineup = p700 or nil
			t10.passives(p700)
		end, autofarm, "xflame", {
			BoostIcon = _G.AtlasBoostIcons["X-Flame"]
		})
		farming.xflametokens = v3821("Minimum Scorching Tokens To Line Up", farmSettings, nil, 0, 29, autofarm, "xflametokens", {
			Left = true
		})
		farming.pop = v3818("Auto Pop Star", farmSettings, function(p701)
			if not (p701 or autofarm.bubbles) then
				t1.tasks.bubbles = nil
			end
		end, autofarm, "pop", {
			BoostIcon = _G.AtlasBoostIcons["Pop Star"]
		})
		farming.bubbles = v3818("Farm Bubbles", farmSettings, function(p703)
			if not (p703 or autofarm.pop) then
				t1.tasks.bubbles = nil
			end
		end, autofarm, "bubbles", {
			BoostIcon = _G.AtlasBoostIcons["Bubble Bloat"]
		})
		farming.balloons = v3818("Farm Under Balloons", farmSettings, function(p712)
			t10.balloons(p712)
			t22:task(p712)
		end, autofarm, "balloons", {
			BoostIcon = _G.AtlasBoostIcons["Balloon Blessing"]
		})
		farming.gummy = v3818("Auto Gummy Star", farmSettings, nil, autofarm, "gummy", {
			BoostIcon = _G.AtlasBoostIcons["Gummy Star"]
		})
		farming.marks = v3818("Farm Marks", farmSettings, function(p708)
			t22:task(p708)
			t10.marks(p708)
		end, autofarm, "marks")
		farming.blooms = v3818("Farm Blooms", farmSettings, function(p702)
			t10.blooms(p702)
			t3.petals()
		end, autofarm, "blooms")
		farming.petals = v3818("Farm Petals", farmSettings, t3.petals, autofarm, "petals")
		farming.coconuts = v3818("Farm Coconuts", farmSettings, function(p704)
			if not p704 then
				t1.tasks.coconuts = nil
			end
		end, autofarm, "coconuts")
		farming.combococonuts = v3818("Farm Combo Coconuts", farmSettings, function(p705)
			if not p705 then
				t1.tasks.combococonut = nil
			end
			if t8._syncAltCombo and not t8._syncingCombo then
				t8._syncingCombo = true
				pcall(t8._syncAltCombo, "on", p705)
				t8._syncingCombo = false
			end
		end, autofarm, "combococonuts")
		farming.comboamount = v3821("Maximum Combo Amount", farmSettings, function(val)
			if t8._syncAltCombo and not t8._syncingCombo then
				t8._syncingCombo = true
				pcall(t8._syncAltCombo, "amt", val)
				t8._syncingCombo = false
			end
		end, 1, 100, autofarm, "comboamount", {
			Left = true
		})
		v3814("Set this to 100 to always farm", farmSettings)
		farming.dupedtokens = v3818("Farm Duped Tokens", farmSettings, function(p706)
			t10.duped(p706)
			t10.marks(p706)
		end, autofarm, "dupedtokens")
		farming.smileyboosts = v3818("Require Boosts For Smiley", farmSettings, nil, autofarm, "smileyboosts")
		v3823("Configure Boosts", "Boosts Required For Smiley", farmSettings, autofarm, "smileyboosts2")
		farming.fuzzbombs = v3818("Farm Fuzz Bombs", farmSettings, nil, autofarm, "fuzzbombs")
		farming.leaves = v3818("Farm Leaves", farmSettings, t10.flowers, autofarm, "leaves")
		farming.precise = v3818("Farm Precise", farmSettings, function(p709)
			if not (p709 or autofarm.precisemark or convert.precisestand) then
				t1.tasks.precise = nil
			end
		end, autofarm, "precise", {
			BoostIcon = _G.AtlasBoostIcons["Precision"]
		})
		farming.precisemark = v3818("Farm Precise Mark", farmSettings, function(p710)
			if not (p710 or autofarm.precise or convert.precisestand) then
				t1.tasks.precise = nil
			end
			t10.marks(p710)
		end, autofarm, "precisemark", {
			BoostIcon = _G.AtlasBoostIcons["Precise Mark"]
		})
		farming.precisemarkstand = v3818("Stand In Mark To Build Scorching Boost Tokens", farmSettings, nil, autofarm, "precisemarkstand", {
			Icon = "rbxassetid://10709812485"
		})
		farming.showers = v3818("Farm Showers", farmSettings, function(p711)
			if not p711 then
				t1.tasks.showers = nil
			end
		end, autofarm, "showers", {
			BoostIcon = _G.AtlasBoostIcons["Star Shower"]
		})
		if autofarm.smartshower == nil then
			autofarm.smartshower = true
		end
		farming.smartshower = v3818("Smart Star Shower (Axis)", farmSettings, nil, autofarm, "smartshower", {
			Tooltip = "Calculates the axis between 1st, 2nd, 3rd+ stars.\nStands on the inner edge of star 1 facing star 2\n(or overlap midpoint) and re-aligns dynamically.",
			BoostIcon = _G.AtlasBoostIcons["Star Shower"]
		})
		farming.clouds = v3818("Farm Under Clouds", farmSettings, t10.clouds, autofarm, "clouds", {
			BoostIcon = _G.AtlasBoostIcons["Cloud Boost"]
		})
		farming.ignorehoney = v3818("Ignore Honey Tokens", farmSettings, nil, autofarm, "ignorehoney")
		local resHdr = v3814("── Resource Farm (Drops / Events) ──", farmSettings)
		resHdr.TextColor3 = Color3.fromRGB(255, 214, 128)
		resHdr.TextXAlignment = Enum.TextXAlignment.Center
		farming.fireflies = v3818("Farm Fireflies", farmSettings, t3.fireflies, autofarm, "fireflies")
		farming.meteors = v3818("Farm Meteor Showers", farmSettings, function(en)
			if t3.meteors then
				t3.meteors(en)
			else
				t1:Cancel("meteors", en, t1.task2, "cancelled2", true)
			end
		end, autofarm, "meteors")
		farming.meteorTokenLink = v3818("Meteor Token Link Detour", farmSettings, function(en)
			if not en and t18.meteorTLState then
				t18.meteorTLState.count = 0
				t18.meteorTLState.lastKey = nil
				t18.meteorTLState.lastPos = nil
				t18.meteorTLState.usedForKey = nil
			end
		end, autofarm, "meteorTokenLink")
		farming.meteorTokenLinkEvery = v3821("Token Link Every N Meteors", farmSettings, nil, 2, 5, autofarm, "meteorTokenLinkEvery", {
			Left = true
		})
		farming.puppyball = v3818("Farm Puppy Ball", farmSettings, function(en)
			t10.puppyball(en)
			t1:Cancel("puppyball", en, t1.task2, "cancelled2", true)
		end, autofarm, "puppyball")
		farming.triangulate = v3818("Farm Triangulate", farmSettings, function(en)
			t1:Cancel("triangulate", en, t1.task2, "cancelled2", true)
		end, autofarm, "triangulate")
		farming.trackprecise = v3818("Track Precise", farmSettings, nil, autofarm, "trackprecise")
		farming.precisemin = v3821("Min Time Left To Farm Precise (secs)", farmSettings, nil, 5, 55, autofarm, "precisemin", {
			Left = true
		})
		farming.smileytime = v3821("Smiley Token Wait Duration (secs)", farmSettings, nil, 1, 15, autofarm, "smileytime", {
			Left = true
		})
		local t289 = {
			["Blue Boost"] = "1442863423",
			["Red Boost"] = "1442859163",
			Haste = "65867881",
			Focus = "1629649299",
			["Baby Love"] = "1472256444",
			Melody = "253828517",
			["Inflate Balloon"] = "8083436978",
			["Surprise Party"] = "8083943936",
			["Fuzz Bombs"] = "4889322534",
			["Pollen Haze"] = "4889470194",
			["Target Practice"] = "8173559749",
			Inferno = "4519549299",
			["Flame Fuel"] = "4528208186",
			["Summon Frog"] = "4528414666",
			Triangulate = "4519523935",
			["Pollen Mark"] = "2499540966",
			["Honey Mark"] = "2499514197",
			["Mark Surge"] = "4528379338",
			["Festive Gift"] = "1874564120",
			Tornado = "3582519526"
		}
		local t290 = {
			Snowflake = "6087969886",
			["Gingerbread Bear"] = "6077173317",
			["Sunflower Seed"] = "1952682401",
			Strawberry = "1952740625",
			Pineapple = "1952796032",
			Blueberry = "2028453802",
			Coconut = "3012679515",
			Neonberry = "4483267595",
			Bitterberry = "4483236276",
			Honey = "1472135114"
		}
		local t291 = {}
		for k, v in t289 do
			t291[k] = v
		end
		for k, v in t290 do
			t291[k] = v
		end
		v3814("Some tokens like inspire are enabled by default", farmSettings)
		farming.priority = v3820("Priority Tokens", farmSettings, t291, true, function(p713)
			for k, v in t289 do
				t19.autofarm[v] = p713 and p713[k] and true or nil
			end
			for k, v in t290 do
				if k == "Neonberry" or k == "Bitterberry" then
					t19.autofarm[v] = p713 and p713[k] and true or nil
				elseif p713 and p713[k] then
					t19.autofarm[v] = true
					t19.sprout[v] = true
				else
					t19.autofarm[v] = nil
					t19.sprout[v] = nil
				end
			end
		end, autofarm, "priority", {
			Multiple = true
		})
		farming.dupedtokens2 = v3820("Allowed Duped Tokens", farmSettings, t289, true, function(p714)
			for k, v in t289 do
				t19.duped[v] = p714 and p714[k] and true or nil
			end
		end, autofarm, "dupedtokens2", {
			Multiple = true
		})
		farming.sprinklerpos = v3820("Sprinkler Position", farmSettings, {
			"Top",
			"Center",
			"Bottom"
		}, nil, nil, autofarm, "sprinklerpos")
		local toolPatHdr = v3814("── Tool & Pattern Settings ──", farmSettings)
		toolPatHdr.TextColor3 = Color3.fromRGB(168, 206, 255)
		toolPatHdr.TextXAlignment = Enum.TextXAlignment.Center
		if autofarm.flameESP == nil then autofarm.flameESP = false end
		if autofarm.flameESPStep == nil then autofarm.flameESPStep = "0.05"end
		if autofarm.flameSmartRefresh == nil then autofarm.flameSmartRefresh = false end
		if autofarm.flameRefreshAt == nil then autofarm.flameRefreshAt = 1.2 end
		if autofarm.flameToolDelay == nil then autofarm.flameToolDelay = 0.35 end
		if autofarm.flameCarefulTool == nil then autofarm.flameCarefulTool = false end
		v3818("Flame Lifetime ESP", farmSettings, nil, autofarm, "flameESP")
		v3820("ESP Precision (s)", farmSettings, {"0.05", "0.015", "0.01"}, nil, nil, autofarm, "flameESPStep")
		v3818("Dark Scythe Smart Refresh", farmSettings, nil, autofarm, "flameSmartRefresh", {
			Tooltip = "Smart Dark Scythe flame extension: overrides Auto Dig to hold swings while flames are fresh\nand swings immediately when flames drop to <= Refresh When (s)."
		})
		v3821("Refresh When <= (s)", farmSettings, nil, 0.2, 4.0, autofarm, "flameRefreshAt", {Left = true, Res = 0.1})
		v3821("Tool Swing Delay (s)", farmSettings, nil, 0.1, 1.0, autofarm, "flameToolDelay", {Left = true, Res = 0.05})
		v3818("Careful Tool (Expiring Only)", farmSettings, nil, autofarm, "flameCarefulTool", {
			Tooltip = "Pauses Auto Dig while nearby flames are fresh so swings only trigger on expiring flames."
		})
	end
	do
		if type(t12.snowflakes) ~= "table" then
			t12.snowflakes = {
				enabled = false,
				maxDist = 220,
				stuckCooldown = 45,
				maxTokenAge = 30,
				returnToFiveGate = true,
				neighborFields = false,
				onlyAllowedFields = true,
				allowedFields = {
					["Bamboo Field"] = true,
					["Spider Field"] = true,
					["Strawberry Field"] = true,
				}
			}
		end
		local sfCfg = t12.snowflakes
		if sfCfg.enabled == nil then sfCfg.enabled = false end
		if tonumber(sfCfg.maxDist) == nil then sfCfg.maxDist = 220 end
		if tonumber(sfCfg.stuckCooldown) == nil then sfCfg.stuckCooldown = 45 end
		if tonumber(sfCfg.maxTokenAge) == nil then sfCfg.maxTokenAge = 30 end
		if sfCfg.returnToFiveGate == nil then sfCfg.returnToFiveGate = true end
		if sfCfg.refreshBalloon == nil then sfCfg.refreshBalloon = true end
		if sfCfg.neighborFields == nil then sfCfg.neighborFields = false end
		if sfCfg.onlyAllowedFields == nil then sfCfg.onlyAllowedFields = true end
		if type(sfCfg.allowedFields) ~= "table" then
			sfCfg.allowedFields = {
				["Bamboo Field"] = true,
				["Spider Field"] = true,
				["Strawberry Field"] = true,
			}
		end
		if type(sfCfg.interrupts) ~= "table" then
			sfCfg.interrupts = {
				["Rare Tokens"] = true,
				["Planters"] = true,
				["Meteor Shower"] = true,
				["Bosses"] = true,
				["Kill Monsters"] = true,
				["Stick Bug"] = true,
				["Snowbear"] = true,
				["Robo Party"] = true,
			}
		end
		if sfCfg.interrupts["Planters"] == nil then sfCfg.interrupts["Planters"] = true end
		local sfFolder = v3816("Snowflakes", Farming)
		farming.snowflakes = v3818("Enable Snowflake Farm", sfFolder, t3.snowflakes, sfCfg, "enabled", {
			Tooltip = "Standalone feature (works even when Auto Farm is OFF).\nPredicts falling snowflake landing spots, estimates travel vs expiry time,\nand blacklists lagged/ghost tokens that stay stuck on the map."
		})
		farming.snowflakesNeighborFields = v3818("Farm Neighboring Fields (While Farming)", sfFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, sfCfg, "neighborFields", {
			Tooltip = "OFF by default.\nWhen OFF and Auto Farm is active, Snowflake Farm only collects snowflakes inside your current farm field.\nWhen ON, it may leave to neighboring fields to collect snowflakes."
		})
		farming.snowflakesReturnGate = v3818("Return to 5 Bee Gate", sfFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, sfCfg, "returnToFiveGate", {
			Tooltip = "Returns to the 5 Bee Gate area when no allowed snowflake is detected."
		})
		farming.snowflakesOnlyAllowed = v3818("Restrict To Allowed Fields", sfFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, sfCfg, "onlyAllowedFields", {
			Tooltip = "When enabled, Snowflake Farm only collects in the fields selected below (defaults to 5 Bee Zone: Bamboo, Spider, Strawberry)."
		})
		farming.snowflakesAllowedFields = v3820("Allowed Fields", sfFolder, {
			"Bamboo Field",
			"Blue Flower Field",
			"Cactus Field",
			"Clover Field",
			"Coconut Field",
			"Dandelion Field",
			"Mountain Top Field",
			"Mushroom Field",
			"Pepper Patch",
			"Pine Tree Forest",
			"Pineapple Patch",
			"Pumpkin Patch",
			"Rose Field",
			"Spider Field",
			"Strawberry Field",
			"Stump Field",
			"Sunflower Field",
		}, nil, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, sfCfg, "allowedFields", {
			Multiple = true,
			Width = 240,
			Tooltip = "Fields allowed for Snowflake Farm (default: 5 Bee Zone fields)."
		})
		farming.snowflakesRefreshBalloon = v3818("Refresh Balloon Blessing (<=10m)", sfFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, sfCfg, "refreshBalloon", {
			Tooltip = "Only runs when Balloon Blessing buff is ACTIVE with <=10 min left (50+ min elapsed),\nBuoyant Bee is in hive, and no Hive Balloon exists."
		})
		farming.snowflakesMaxDist = v3821("Max Distance", sfFolder, nil, 40, 400, sfCfg, "maxDist", {
			Left = true
		})
		farming.snowflakesStuckCd = v3821("Lagged Token Cooldown (s)", sfFolder, nil, 15, 120, sfCfg, "stuckCooldown", {
			Left = true
		})
		farming.snowflakesMaxAge = v3821("Max Static Token Age (s)", sfFolder, nil, 15, 90, sfCfg, "maxTokenAge", {
			Left = true
		})
		v3817("Reset Ignored Tokens", sfFolder, function()
			if t18.snowflakeBlacklist then table.clear(t18.snowflakeBlacklist) end
			if t18.snowflakePosBlacklist then table.clear(t18.snowflakePosBlacklist) end
			if t18.snowflakeFirstSeen then table.clear(t18.snowflakeFirstSeen) end
			u43("Snowflakes", "Cleared ignored/lagged token blacklist")
		end)
	end
	do
		if type(t12.sparkles) ~= "table" then
			t12.sparkles = {
				enabled = false,
				neighborFields = false,
				onlyAllowedFields = false,
				allowedFields = false,
				maxDist = 220
			}
		end
		local spCfg = t12.sparkles
		if spCfg.enabled == nil then spCfg.enabled = false end
		if spCfg.neighborFields == nil then spCfg.neighborFields = false end
		if spCfg.onlyAllowedFields == nil then spCfg.onlyAllowedFields = false end
		if tonumber(spCfg.maxDist) == nil then spCfg.maxDist = 220 end
		local spFolder = v3816("Sparkles", Farming)
		local _spLbl = v3814("Active Sparkles: 0", spFolder)
		farming.sparkles = v3818("Enable Sparkles Farm", spFolder, function(on)
			if t10 and t10.flowers then
				pcall(t10.flowers, on == true)
			end
			if t1 and t1.tasks then
				if on then
					t1.tasks.leaves = true
					if t1.task2 and t1.priority and t1.priority.leaves and t1.task2.priority and t1.priority.leaves < t1.task2.priority then
						t1.context.cancelled2 = true
					end
				elseif not (t12.autofarm and t12.autofarm.leaves) then
					t1.tasks.leaves = nil
				end
			end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, spCfg, "enabled", {
			Tooltip = "Tracks sparkling flowers and prioritizes them in parallel\nwith Autofarm (overrides normal farming priority)."
		})
		farming.sparklesNeighborFields = v3818("Farm Neighboring Fields (While Farming)", spFolder, function()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, spCfg, "neighborFields", {
			Tooltip = "When OFF, collects Sparkles in your current field.\nWhen ON, travels to nearby/allowed fields for Sparkles."
		})
		farming.sparklesOnlyAllowed = v3818("Restrict To Allowed Fields", spFolder, function()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, spCfg, "onlyAllowedFields")
		farming.sparklesAllowedFields = v3820("Allowed Fields", spFolder, {
			"Bamboo Field",
			"Blue Flower Field",
			"Cactus Field",
			"Clover Field",
			"Coconut Field",
			"Dandelion Field",
			"Mountain Top Field",
			"Mushroom Field",
			"Pepper Patch",
			"Pine Tree Forest",
			"Pineapple Patch",
			"Pumpkin Patch",
			"Rose Field",
			"Spider Field",
			"Strawberry Field",
			"Stump Field",
			"Sunflower Field",
		}, nil, function()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, spCfg, "allowedFields", {
			Multiple = true,
			Width = 240
		})
		farming.sparklesMaxDist = v3821("Max Distance", spFolder, nil, 40, 400, spCfg, "maxDist", {
			Left = true
		})
		if AtlasV2 and AtlasV2.TickBus then
			AtlasV2.TickBus.every(1.5, "sparklesUiCount", function()
				if not (_AtlasCore and _AtlasCore.Active and _spLbl and _spLbl.Parent and u32 and u32.Visible) then return end
				local cnt = 0
				if t18 and t18.leaves then
					for k, lf in pairs(t18.leaves) do
						if typeof(k) == "Instance" and k.Parent and type(lf) == "table" and lf.Sparkles then
							cnt += 1
						end
					end
				end
				_spLbl.Text = "Active Sparkles: " .. tostring(cnt)
			end)
		end
	end
	do
		local function v4552()
			t1:Cancel("convert", true, t1.task2, "cancelled")
		end
		local convertSettings = v3816("Convert Settings", Farming)
		farming.honey = v3818("Convert Honey", convertSettings, v4552, convert, "honey")
		farming.honeyat = v3821("Convert Honey At", convertSettings, v4552, 1, 100, convert, "honeyat", {
			Left = true
		})
		farming.balloon = v3818("Convert Hive Balloon", convertSettings, v4552, convert, "balloon")
		farming.balloonat = v3821("Convert Balloon At (blessing minutes)", convertSettings, v4552, 5, 55, convert, "balloonat", {
			Left = true
		})
		farming.wait = v3818("Wait Before Converting", convertSettings, nil, convert, "wait")
		farming.waittime = v3821("Time To Wait (seconds)", convertSettings, nil, 1, 60, convert, "waittime", {
			Left = true
		})
		farming.precisestand = v3818("Stand In Precise Crosshair", convertSettings, function(p715)
			if not (p715 or autofarm.precise or autofarm.precisemark) then
				t1:Cancel("precise", nil, t1.task2, "cancelled2", true)
			end
		end, convert, "precisestand")
		farming.precisestandat = v3821("Stand In Precise Crosshair At", convertSettings, nil, 1, 100, convert, "precisestandat", {
			Left = true
		})
		farming.coconut = v3818("Use Coconut To Convert", convertSettings, nil, convert, "coconut")
		farming.coconutat = v3821("Use Coconut At Percentage", convertSettings, nil, 1, 100, convert, "coconutat", {
			Left = true
		})
		if Value3 then
			farming.snowflake = v3818("Use Snowflake To Convert", convertSettings, nil, beesmas, "snowflake")
			farming.snowflakeat = v3821("Use Snowflake At Percentage", convertSettings, nil, 1, 100, beesmas, "snowflakeat", {
				Left = true
			})
		end
		farming.instant = v3818("Instant Convert", convertSettings, nil, convert, "instant")
		local t292 = {
			"Honey Wreath",
			"Micro Converter",
			"Ticket Converters",
			"Whirligig"
		}
		if not Value3 then
			if type(convert.instants) == "table" then
				convert.instants["Honey Wreath"] = nil
			end
			table.remove(t292, 1)
		end
		farming.instants = v3820("Instant Convert Type", convertSettings, t292, nil, nil, convert, "instants", {
			Multiple = true,
			Width = 250
		})
		farming.honeymask = v3818("Auto Honey Mask For Balloon", convertSettings, t3.mask, convert, "honeymask")
		if Value3 then
			farming.honeymaskwreath = v3818("Auto Honey Mask For Honey Wreath", convertSettings, t3.mask, beesmas, "honeymaskwreath")
		end
		farming.defaultmask = v3820("Default Mask", convertSettings, {
			"Demon Mask",
			"Diamond Mask",
			"Gummy Mask",
			"Bubble Mask",
			"Fire Mask"
		}, nil, function(p716)
			if not Character:FindFirstChild(p716) then
				t1:Cancel("mask", convert.honeymask or beesmas.honeymaskwreath, t1.task2, "cancelled")
			end
		end, convert, "defaultmask", {
			Width = 250
		})
		farming.balloonbag = v3818("Convert Balloon When Bag Full", convertSettings, nil, convert, "balloonbag", {
			BoostIcon = _G.AtlasBoostIcons["Balloon Blessing"]
		})
		farming.balloonbloat = v3818("Require Max Bubble Bloat", convertSettings, nil, convert, "balloonbloat", {
			Icon = "rbxassetid://10709812485",
			BoostIcon = _G.AtlasBoostIcons["Bubble Bloat"]
		})
		farming.festivegift = v3818("Collect Festive Blessing", convertSettings, nil, convert, "festivegift", {
			BoostIcon = _G.AtlasBoostIcons["Festive Blessing"]
		})
		farming.convertfield = v3818("Convert Only When In Field", convertSettings, nil, convert, "convertfield")
		if Value3 then
			farming.coolbreeze = v3818("Maintain Cool Breeze When Converting", convertSettings, nil, beesmas, "coolbreeze", {
				BoostIcon = _G.AtlasBoostIcons["Snowflake"]
			})
		end
		farming.enzymes = v3818("Use Enzymes For Converting Balloon", convertSettings, nil, convert, "enzymes", {
			BoostIcon = _G.AtlasBoostIcons["Enzymes"]
		})
		farming.resetconvert = v3818("Reset When Converting", convertSettings, nil, convert, "resetconvert")
	end
	do
		local function v4555()
			t1:Cancel("guiding", autofarm.guiding and next(t18.guiding) and true, t1.task1, "cancelled", true)
		end
		local guidingStarSettings = v3816("Guiding Star Settings", Farming)
		t8._guidingStarFolder = guidingStarSettings
		farming.guiding = v3818("Farm Guiding Star", guidingStarSettings, function(c)
			if c then
				for c, c in ipairs(workspace.Particles:GetChildren()) do
					if c.Name == "Guiding Star" then
						t18.guiding[c] = {}
					end
				end
			end
			v4555()
		end, autofarm, "guiding", {
			BoostIcon = _G.AtlasBoostIcons["Guiding Star"]
		})
		farming.guidingfieldsbl = v3820("Allowed Fields", guidingStarSettings, t13, true, v4555, autofarm, "guidingfieldsbl", {
			Field = true,
			Multiple = true,
			Blacklist = true
		})
	end
	local sproutSettings = v3816("Sprout Settings", Farming, v4527)
	farming.sprouts = v3818("Farm Sprouts", sproutSettings, t3.sprouts, sprouts, "enabled")
	farming.fieldsbl2 = v3820("Allowed Fields", sproutSettings, t13, true, t3.sprouts, sprouts, "fieldsbl", {
		Field = true,
		Multiple = true,
		Blacklist = true
	})
	farming.raritybl = v3820("Sprout Rarity", sproutSettings, {
		"Basic",
		"Rare",
		"Moon",
		"Gummy",
		"Epic+"
	}, nil, t3.sprouts, sprouts, "raritybl", {
		Multiple = true,
		Blacklist = true
	})
	farming.plant = v3818("Auto Plant Sprouts", sproutSettings, t3.sprouts, sprouts, "plant")
	farming.plantday = v3818("Day Only", sproutSettings, t3.sprouts, sprouts, "plantday", {
		Icon = "rbxassetid://10709812485"
	})
	farming.plantnight = v3818("Night Only", sproutSettings, t3.sprouts, sprouts, "plantnight", {
		Icon = "rbxassetid://10709812485"
	})
	farming.collect = v3818("Collect Tokens", sproutSettings, nil, sprouts, "collect")
	farming.amount = v3819("Amount To Plant", sproutSettings, function(p717)
		local amountLeft = tonumber(p717)
		if amountLeft and amountLeft > 0 then
			if farming.sproutsleft then farming.sproutsleft.Text = "Amount Left: " .. amountLeft end
			sprouts.amount = amountLeft
			sprouts.left = amountLeft
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			t3.sprouts()
		else
			if farming.sproutsleft then farming.sproutsleft.Text = "Amount Left: ?" end
			sprouts.amount = false
			sprouts.left = 0
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
		end
	end, sprouts, "amount")
	farming.sproutsleft = v3814("Amount Left: 0?", sproutSettings)
	if v98 then
		t5.ToggleFolder(sproutSettings, true)
	end
	local faceSettings = v3816("Face Settings", Farming)
	if face.smartToolAim == nil then face.smartToolAim = false end
	if face.smartPetalAim == nil then face.smartPetalAim = true end
	if face.smartTideAim == nil then face.smartTideAim = true end
	if face.smartScytheAim == nil then face.smartScytheAim = true end
	farming.smartToolAim = v3818("Smart Tool Direction (Auto)", faceSettings, function(on)
		if on and t10 and t10.balloons then pcall(t10.balloons, true) end
		if not on then _G._AtlasScytheHoldDig = nil end
		v77(on)
	end, face, "smartToolAim", {
		Tooltip = "Automatically picks the best facing direction for your equipped tool:\n• Petal Wand: Fuzz Bombs → Bubbles\n• Tide Popper: Gold Balloons → Bubbles\n• Dark Scythe: Expiring flame clusters (overrides Auto Dig using Tool & Pattern Settings)"
	})
	farming.smartPetalAim = v3818("Petal Wand: Fuzz Bombs → Bubbles", faceSettings, function()
		v77(face.smartToolAim)
	end, face, "smartPetalAim", {
		Tooltip = "With Petal Wand equipped, aims at Fuzz Bombs first, then densest Bubble corridor."
	})
	farming.smartTideAim = v3818("Tide Popper: Gold Balloons → Bubbles", faceSettings, function(on)
		if on and face.smartToolAim and t10 and t10.balloons then pcall(t10.balloons, true) end
		v77(face.smartToolAim)
	end, face, "smartTideAim", {
		Tooltip = "With Tide Popper equipped, aims at Golden Balloons first, then densest Bubble corridor."
	})
	farming.smartScytheAim = v3818("Dark Scythe: Smart Flame Extend", faceSettings, function(on)
		if not on then _G._AtlasScytheHoldDig = nil end
		v77(face.smartToolAim)
	end, face, "smartScytheAim", {
		Tooltip = "With Dark Scythe equipped, aims at expiring flame clusters and overrides Auto Dig timing.\nConfigure Refresh When (s), Swing Delay (s), and Careful Tool in Tool & Pattern Settings above."
	})
	if face.petalAimOrder == nil then face.petalAimOrder = "Fuzz → Bubbles" end
	if face.tideAimOrder == nil then face.tideAimOrder = "Gold → Bubbles" end
	if tonumber(face.flameClusterRadius) == nil then face.flameClusterRadius = 12 end
	if tonumber(face.flameUrgentDist) == nil then face.flameUrgentDist = 14 end
	if tonumber(face.flameHoldDist) == nil then face.flameHoldDist = 14.5 end
	farming.petalAimOrder = v3820("Petal Wand Aim Priority", faceSettings, {
		"Fuzz → Bubbles",
		"Bubbles → Fuzz",
		"Fuzz Only",
		"Bubbles Only"
	}, nil, nil, face, "petalAimOrder")
	farming.tideAimOrder = v3820("Tide Popper Aim Priority", faceSettings, {
		"Gold → Bubbles",
		"Bubbles → Gold",
		"Gold Only",
		"Bubbles Only"
	}, nil, nil, face, "tideAimOrder")
	farming.flameClusterRadius = v3821("Scythe Flame Cluster Radius", faceSettings, nil, 4, 30, face, "flameClusterRadius", {Left = true})
	farming.flameUrgentDist = v3821("Scythe Urgent Flame Dist", faceSettings, nil, 6, 30, face, "flameUrgentDist", {Left = true})
	farming.flameHoldDist = v3821("Scythe Hold Fresh Flame Dist", faceSettings, nil, 6, 30, face, "flameHoldDist", {Left = true, Res = 0.5})
	v3814("Info: Dark Scythe uses Refresh When / Swing Delay / Careful Tool from Tool & Pattern Settings.", faceSettings, true)
	farming.balloons2 = v3818("Face Balloons During Tidal Surge", faceSettings, function(p718)
		t10.balloons(p718)
		v77(p718)
	end, face, "balloons")
	farming.gballoons = v3818("Face Golden Balloons During Tidal Surge", faceSettings, function(p719)
		t10.balloons(p719)
		v77(p719)
	end, face, "gballoons")
	farming.bubbles2 = v3818("Face Bubbles", faceSettings, v77, face, "bubbles")
	farming.gbubbles = v3818("Face Golden Bubbles", faceSettings, v77, face, "gbubbles")
	if t12.autofarm.bubblePatternOpt == nil then t12.autofarm.bubblePatternOpt = false end
	farming.bubblePatternOpt = v3818("Optimize Bubble Pattern (Auto Width)", faceSettings, v77, t12.autofarm, "bubblePatternOpt", {
		Tooltip = "Aims and picks the densest bubble corridor using auto-detected Petal Shuriken / Tide Popper wave widths from LocalFX and workspace.Particles. Uses 10 st fallback until live FX width is measured."
	})
	local autoWidthLbl = v3814("Auto Width • Shuriken: waiting FX | Wave: waiting FX (fallback 10 st)", faceSettings, true)
	autoWidthLbl.TextColor3 = Color3.fromRGB(168, 212, 255)
	local function _formatToolWidths()
		local tw = t18 and t18.toolWidths
		if not tw then return "Auto Width • Shuriken: waiting FX | Wave: waiting FX (fallback 10 st)"end
		local sTxt = "waiting FX"
		if tw.shurikenLast then
			if tw.shurikenMin and tw.shurikenMax and math.abs(tw.shurikenMax - tw.shurikenMin) > 0.2 then
				sTxt = string.format("%.1f–%.1f st (n=%d)", tw.shurikenMin, tw.shurikenMax, tw.shurikenSamples or 0)
			else
				sTxt = string.format("%.1f st (n=%d)", tw.shurikenLast, tw.shurikenSamples or 0)
			end
		end
		local wTxt = "waiting FX"
		if tw.waveLast then
			if tw.waveMin and tw.waveMax and math.abs(tw.waveMax - tw.waveMin) > 0.2 then
				wTxt = string.format("%.1f–%.1f st (n=%d)", tw.waveMin, tw.waveMax, tw.waveSamples or 0)
			else
				wTxt = string.format("%.1f st (n=%d)", tw.waveLast, tw.waveSamples or 0)
			end
		end
		local suffix = ""
		if not tw.shurikenLast and not tw.waveLast then
			if (tw.seenEvents or 0) > 0 then
				suffix = string.format(" (FX seen: %s, no width key; fallback %d st)", tostring(tw.lastFXName or "?"), tw.fallbackWidth or 10)
			else
				suffix = string.format(" (fallback %d st)", tw.fallbackWidth or 10)
			end
		end
		return "Auto Width • Shuriken: " .. sTxt .. " | Wave: " .. wTxt .. suffix
	end
	_G.AtlasUpdateToolWidthsUI = function()
		if autoWidthLbl and autoWidthLbl.Parent then
			autoWidthLbl.Text = _formatToolWidths()
		end
	end
	_G.AtlasUpdateToolWidthsUI()
	farming.blooms2 = v3818("Face Blooms", faceSettings, function(p720)
		t10.blooms(p720)
		v77(p720)
	end, face, "blooms")
	farming.center = v3818("Face Center", faceSettings, v77, face, "center")
	farming.fires = v3818("Face Fires", faceSettings, v77, face, "fires")
	farming.refresh = v3818("Refresh Flames", faceSettings, nil, face, "refresh", {
		FaceFires = true,
		Icon = "rbxassetid://10709812485"
	})
	farming.shiftlock = v3818("Farm With Shift Lock", faceSettings, nil, face, "shiftlock")
	farming.method = v3820("Face Method", faceSettings, {
		"Shift Lock",
		"BodyGyro"
	}, nil, function(val)
		if val ~= "BodyGyro" and _G._AtlasReleaseBodyGyro then
			pcall(_G._AtlasReleaseBodyGyro, true)
		end
	end, face, "method")
	farming.direction = v3820("Shift Lock Direction", faceSettings, {
		"North",
		"East",
		"South",
		"West"
	}, nil, nil, face, "direction")
	local Puffshrooms = v3816("Puffshrooms", Farming, v4527)
	farming.puffshrooms = v3818("Farm Puffshrooms", Puffshrooms, t3.puffshrooms, puffshrooms, "enabled")
	farming.highlvlpriority = v3818("High Level Priority", Puffshrooms, t3.puffshrooms, puffshrooms, "highlvlpriority")
	if puffshrooms.priorityMode == nil then puffshrooms.priorityMode = "Epic+" end
	if puffshrooms.preferColor == nil then puffshrooms.preferColor = "Any" end
	if puffshrooms.clusterPriority == nil then puffshrooms.clusterPriority = true end
	farming.priorityMode = v3820("Priority Mode", Puffshrooms, {"Epic+", "Dense", "Color"}, nil, t3.puffshrooms, puffshrooms, "priorityMode")
	farming.preferColor = v3820("Prefer Field Color", Puffshrooms, {"Any", "Red", "Blue", "White"}, nil, t3.puffshrooms, puffshrooms, "preferColor")
	farming.clusterPriority = v3818("Prioritize Dense Clusters", Puffshrooms, t3.puffshrooms, puffshrooms, "clusterPriority")
	farming.maintain = v3818("Maintain 100x Blessing", Puffshrooms, t3.puffshrooms, puffshrooms, "maintain")
	if puffshrooms.refreshBalloon == nil then puffshrooms.refreshBalloon = false end
	if tonumber(puffshrooms.refreshBalloonMin) == nil then puffshrooms.refreshBalloonMin = 10 end
	if tonumber(puffshrooms.ignoreMinCount) == nil then puffshrooms.ignoreMinCount = 2 end
	if tonumber(puffshrooms.clusterRadius) == nil then puffshrooms.clusterRadius = 45 end
	if tonumber(puffshrooms.rareSwapDist) == nil then puffshrooms.rareSwapDist = 95 end
	if tonumber(puffshrooms.lootDelay) == nil then puffshrooms.lootDelay = 0.18 end
	if tonumber(puffshrooms.lootWindow) == nil then puffshrooms.lootWindow = 2.5 end
	if tonumber(puffshrooms.lootRadius) == nil then puffshrooms.lootRadius = 85 end
	farming.puffRefreshBalloon = v3818("Refresh Balloon Blessing", Puffshrooms, function()
		if t18 then
			t18._puffBalloonRefreshCd = nil
			t18._puffForceBalloonConvert = nil
		end
	end, puffshrooms, "refreshBalloon", {
		Tooltip = "When farming Puffshrooms and Balloon Blessing is ACTIVE with <= set minutes left:\nconverts Hive Balloon if one exists, or briefly farms Dandelion Field\n(if Buoyant Bee is in hive) to spawn and convert one."
	})
	farming.puffRefreshBalloonMin = v3821("Refresh Balloon At (min)", Puffshrooms, nil, 1, 55, puffshrooms, "refreshBalloonMin", {Left = true})
	farming.min = v3821("Minimum Level", Puffshrooms, t3.puffshrooms, 1, 30, puffshrooms, "min", {
		Left = true
	})
	farming.max = v3821("Maximum Level", Puffshrooms, t3.puffshrooms, 1, 30, puffshrooms, "max", {
		Left = true
	})
	farming.mintime = v3821("Minimum Time (seconds)", Puffshrooms, t3.puffshrooms, 1, 60, puffshrooms, "mintime", {
		Left = true
	})
	farming.rarity = v3820("Minimum Rarity", Puffshrooms, {
		"Common",
		"Rare",
		"Epic"
	}, nil, t3.puffshrooms, puffshrooms, "rarity")
	if puffshrooms.ignoreCommonWhenMany == nil then puffshrooms.ignoreCommonWhenMany = false end
	if puffshrooms.ignoreRareWhenMany == nil then puffshrooms.ignoreRareWhenMany = false end
	farming.ignoreCommonWhenMany = v3818("Ignore Common (If Multiple)", Puffshrooms, t3.puffshrooms, puffshrooms, "ignoreCommonWhenMany", {
		Tooltip = "Ignores Common Puffshrooms when active eligible count >= threshold.\nIf fewer Puffshrooms remain, Common is NOT ignored."
	})
	farming.ignoreRareWhenMany = v3818("Ignore Rare (If Multiple)", Puffshrooms, t3.puffshrooms, puffshrooms, "ignoreRareWhenMany", {
		Tooltip = "Ignores Rare Puffshrooms when active eligible count >= threshold.\nIf fewer Puffshrooms remain, Rare is NOT ignored."
	})
	farming.ignoreMinCount = v3821("Ignore Threshold (min puffs)", Puffshrooms, t3.puffshrooms, 2, 8, puffshrooms, "ignoreMinCount", {Left = true})
	farming.clusterRadius = v3821("Cluster Radius (studs)", Puffshrooms, t3.puffshrooms, 15, 120, puffshrooms, "clusterRadius", {Left = true})
	farming.rareSwapDist = v3821("Rare Swap Distance (studs)", Puffshrooms, t3.puffshrooms, 20, 200, puffshrooms, "rareSwapDist", {Left = true})
	farming.lootDelay = v3821("Loot Sweep Delay (s)", Puffshrooms, nil, 0.05, 1.0, puffshrooms, "lootDelay", {Left = true, Res = 0.05})
	farming.lootWindow = v3821("Loot Sweep Window (s)", Puffshrooms, nil, 0.5, 6.0, puffshrooms, "lootWindow", {Left = true, Res = 0.5})
	farming.lootRadius = v3821("Loot Scan Radius (studs)", Puffshrooms, nil, 25, 150, puffshrooms, "lootRadius", {Left = true})
	farming.fieldsbl = v3820("Allowed Fields", Puffshrooms, t13, true, t3.puffshrooms, puffshrooms, "fieldsbl", {
		Field = true,
		Multiple = true,
		Blacklist = true
	})
	farming.priorityfields = v3820("Priority Fields", Puffshrooms, t13, true, t3.puffshrooms, puffshrooms, "priorityfields", {
		Field = true,
		Multiple = true
	})
	do
		local _puffLootRows = {
			{name = "Honey", tier = "Basic", defNear = false, defReq = false},
			{name = "Treat", tier = "Basic", defNear = true, defReq = false},
			{name = "Ticket", tier = "Basic", defNear = true, defReq = true},
			{name = "Strawberry", tier = "Basic", defNear = true, defReq = false},
			{name = "Blueberry", tier = "Basic", defNear = true, defReq = false},
			{name = "Sunflower Seed", tier = "Basic", defNear = true, defReq = false},
			{name = "Pineapple", tier = "Basic", defNear = true, defReq = false},
			{name = "Coconut", tier = "Basic", defNear = true, defReq = false},
			{name = "Bitterberry", tier = "Common", defNear = true, defReq = false},
			{name = "Neonberry", tier = "Common", defNear = true, defReq = false},
			{name = "Gumdrops", tier = "Common", defNear = true, defReq = false},
			{name = "Royal Jelly", tier = "Common", defNear = true, defReq = false},
			{name = "Moon Charm", tier = "Common", defNear = true, defReq = false},
			{name = "Micro-Converter", tier = "Common", defNear = true, defReq = false},
			{name = "Field Dice", tier = "Common", defNear = true, defReq = false},
			{name = "Whirligig", tier = "Common", defNear = true, defReq = false},
			{name = "Honeysuckle", tier = "Common", defNear = true, defReq = false},
			{name = "Magic Bean", tier = "Common", defNear = true, defReq = false},
			{name = "Red Extract", tier = "Common", defNear = true, defReq = false},
			{name = "Blue Extract", tier = "Common", defNear = true, defReq = false},
			{name = "Oil", tier = "Common", defNear = true, defReq = false},
			{name = "Enzymes", tier = "Common", defNear = true, defReq = false},
			{name = "Soft Wax", tier = "Common", defNear = true, defReq = false},
			{name = "Glue", tier = "Common", defNear = true, defReq = false},
			{name = "Glitter", tier = "Common", defNear = true, defReq = true},
			{name = "Tropical Drink", tier = "Common", defNear = true, defReq = false},
			{name = "Smooth Dice", tier = "Common", defNear = true, defReq = false},
			{name = "Loaded Dice", tier = "Rare", defNear = true, defReq = true},
			{name = "Hard Wax", tier = "Rare", defNear = true, defReq = true},
			{name = "Swirled Wax", tier = "Rare", defNear = true, defReq = true},
			{name = "Caustic Wax", tier = "Rare", defNear = true, defReq = true},
			{name = "Turpentine", tier = "Rare", defNear = true, defReq = true},
			{name = "Star Jelly", tier = "Rare", defNear = true, defReq = true},
			{name = "Atomic Treat", tier = "Rare", defNear = true, defReq = true},
			{name = "Super Smoothie", tier = "Rare", defNear = true, defReq = true},
			{name = "Purple Potion", tier = "Rare", defNear = true, defReq = false},
			{name = "Silver Egg", tier = "Rare", defNear = true, defReq = true},
			{name = "Gold Egg", tier = "Rare", defNear = true, defReq = true},
			{name = "Diamond Egg", tier = "Rare", defNear = true, defReq = true},
			{name = "Mythic Egg", tier = "Rare", defNear = true, defReq = true},
			{name = "Gingerbread Bear", tier = "Rare", defNear = true, defReq = true},
			{name = "Snowflake", tier = "Rare", defNear = true, defReq = false},
			{name = "Puffshroom Stickers", tier = "Sticker", defNear = true, defReq = true},
			{name = "Spore Covered Puffshroom", tier = "Sticker", defNear = true, defReq = true},
			{name = "White Button Mushroom", tier = "Sticker", defNear = true, defReq = true},
			{name = "Fly Agaric Mushroom", tier = "Sticker", defNear = true, defReq = true},
			{name = "Beequips", tier = "Special", defNear = true, defReq = true},
		}
		-- Verified asset IDs already present in this script (no placeholder/guessed icons)
		local _puffKnownIds = {
			["Honey"] = "1472135114",
			["Treat"] = "2028574353",
			["Ticket"] = "1674871631",
			["Strawberry"] = "1952740625",
			["Blueberry"] = "2028453802",
			["Sunflower Seed"] = "1952682401",
			["Pineapple"] = "1952796032",
			["Coconut"] = "3012679515",
			["Bitterberry"] = "4483236276",
			["Neonberry"] = "4483267595",
			["Gumdrops"] = "1838129169",
			["Royal Jelly"] = "1471882621",
			["Moon Charm"] = "2306224708",
			["Field Dice"] = "2863468407",
			["Magic Bean"] = "2529092020",
			["Red Extract"] = "2495935291",
			["Blue Extract"] = "2495936060",
			["Oil"] = "2545746569",
			["Enzymes"] = "2584584968",
			["Glue"] = "2504978518",
			["Glitter"] = "2542899798",
			["Tropical Drink"] = "3835877932",
			["Loaded Dice"] = "8055428094",
			["Swirled Wax"] = "8277783113",
			["Caustic Wax"] = "8277781666",
			["Turpentine"] = "8310376128",
			["Star Jelly"] = "2319943273",
			["Super Smoothie"] = "5144657109",
			["Purple Potion"] = "4935580111",
			["Gold Egg"] = "1471849394",
			["Diamond Egg"] = "1471850677",
			["Mythic Egg"] = "4520739302",
			["Gingerbread Bear"] = "6077173317",
			["Snowflake"] = "6087969886",
		}
		local function _normPuffKey(s)
			return (string.lower(tostring(s or "")):gsub("[^%w]", ""))
		end
		local _eggIconByNorm = {}
		local _stickerIconByNorm = {}
		pcall(function()
			if t11 and type(t11.EggTypes) == "table" then
				for k, info in t11.EggTypes do
					if type(info) == "table" then
						local tx = info.Icon or info.Texture or info.Image
						if type(tx) == "string" and tx ~= "" then
							local id = tx:match("%d+")
							if id and id ~= "0" then
								_eggIconByNorm[_normPuffKey(k)] = "rbxassetid://" .. id
								if info.DisplayName then
									_eggIconByNorm[_normPuffKey(info.DisplayName)] = "rbxassetid://" .. id
								end
							end
						end
					end
				end
			end
			local eggFolder = ReplicatedStorage:FindFirstChild("EggTypes")
			if eggFolder then
				for _, ch in ipairs(eggFolder:GetChildren()) do
					if ch:IsA("Decal") and ch.Texture and ch.Texture ~= "" then
						local stem = ch.Name:match("^(.*)Icon$")
						local id = tostring(ch.Texture):match("%d+")
						if stem and id and id ~= "0" and not _eggIconByNorm[_normPuffKey(stem)] then
							_eggIconByNorm[_normPuffKey(stem)] = "rbxassetid://" .. id
						end
					end
				end
			end
			if t11 and type(t11.StickerTypes) == "table" then
				for k, info in t11.StickerTypes do
					if type(info) == "table" then
						local tx = info.Icon or info.Texture or info.Image or info.Decal
						if type(tx) == "string" and tx ~= "" then
							local id = tx:match("%d+")
							if id and id ~= "0" then
								_stickerIconByNorm[_normPuffKey(k)] = "rbxassetid://" .. id
								if info.Name then
									_stickerIconByNorm[_normPuffKey(info.Name)] = "rbxassetid://" .. id
								end
								if info.DisplayName then
									_stickerIconByNorm[_normPuffKey(info.DisplayName)] = "rbxassetid://" .. id
								end
							end
						end
					end
				end
			end
		end)
		local function _resolvePuffIcon(itemName)
			local kid = _puffKnownIds[itemName]
			if kid and kid ~= "" then return "rbxassetid://" .. kid, kid end
			local nk = _normPuffKey(itemName)
			if _eggIconByNorm[nk] then
				return _eggIconByNorm[nk], _eggIconByNorm[nk]:match("%d+")
			end
			if _stickerIconByNorm[nk] then
				return _stickerIconByNorm[nk], _stickerIconByNorm[nk]:match("%d+")
			end
			if itemName == "Puffshroom Stickers" then
				local sp = _stickerIconByNorm[_normPuffKey("Spore Covered Puffshroom")]
				if sp then return sp, sp:match("%d+") end
			end
			return nil, nil
		end
		-- Publish reverse icon-ID map for the Puffshroom loot sweeper
		local _iconMap = {
			["1472108387"] = "Honey",
			["1472135114"] = "Honey",
			["1674686518"] = "Ticket",
			["1674871631"] = "Ticket",
			["1952679735"] = "Strawberry",
			["1952681305"] = "Pineapple",
			["1952680613"] = "Blueberry",
			["1952681863"] = "Coconut",
			["6087992633"] = "Neonberry",
		}
		local _stickerIdMap = {}
		for _, rowDef in ipairs(_puffLootRows) do
			local tex, aid = _resolvePuffIcon(rowDef.name)
			if aid and aid ~= "" then
				_iconMap[aid] = rowDef.name
				if rowDef.tier == "Sticker" then
					_stickerIdMap[aid] = rowDef.name
				end
			end
		end
		_G._AtlasPuffLootIconMap = _iconMap
		_G._AtlasPuffStickerNames = {
			["sporecoveredpuffshroom"] = "Spore Covered Puffshroom",
			["whitebuttonmushroom"] = "White Button Mushroom",
			["flyagaricmushroom"] = "Fly Agaric Mushroom",
		}
		_G._AtlasPuffStickerIdMap = _stickerIdMap

		if type(puffshrooms.lootTable) ~= "table" then
			puffshrooms.lootTable = {}
		end
		for _, rowDef in ipairs(_puffLootRows) do
			local cur = puffshrooms.lootTable[rowDef.name]
			if type(cur) ~= "table" then
				puffshrooms.lootTable[rowDef.name] = {near = rowDef.defNear, req = rowDef.defReq}
			else
				if cur.near == nil then cur.near = rowDef.defNear end
				if cur.req == nil then cur.req = rowDef.defReq end
			end
		end

		local _tblWrap = instanceNew("Frame")
		_tblWrap.Name = "PuffLootTableWrap"
		_tblWrap.Size = UDim2.new(1, -2, 0, 294)
		_tblWrap.BackgroundColor3 = Color3.fromRGB(20, 22, 26)
		_tblWrap.BorderSizePixel = 0
		_tblWrap.Parent = Puffshrooms.Box
		local _twC = instanceNew("UICorner") _twC.CornerRadius = UDim.new(0, 6) _twC.Parent = _tblWrap
		local _twS = instanceNew("UIStroke") _twS.Color = Color3.fromRGB(58, 62, 70) _twS.Thickness = 1 _twS.Transparency = 0.25 _twS.Parent = _tblWrap

		local _tblHdr = instanceNew("Frame")
		_tblHdr.Name = "Header"
		_tblHdr.Size = UDim2.new(1, 0, 0, 24)
		_tblHdr.BackgroundColor3 = Color3.fromRGB(28, 30, 36)
		_tblHdr.BorderSizePixel = 0
		_tblHdr.Parent = _tblWrap
		local _thC = instanceNew("UICorner") _thC.CornerRadius = UDim.new(0, 6) _thC.Parent = _tblHdr

		local function _mkHdrLbl(txt, pos, sz, align, col)
			local l = instanceNew("TextLabel")
			l.BackgroundTransparency = 1
			l.Position = pos
			l.Size = sz
			l.Text = txt
			l.TextColor3 = col or Color3.fromRGB(200, 206, 218)
			l.Font = Enum.Font.GothamBold
			l.TextSize = 10
			l.TextXAlignment = align
			l.Parent = _tblHdr
			return l
		end
		_mkHdrLbl("Item", UDim2.new(0, 8, 0, 0), UDim2.new(1, -116, 1, 0), Enum.TextXAlignment.Left)
		_mkHdrLbl("≤15m", UDim2.new(1, -104, 0, 0), UDim2.new(0, 48, 1, 0), Enum.TextXAlignment.Center, Color3.fromRGB(110, 231, 165))
		_mkHdrLbl("Req", UDim2.new(1, -52, 0, 0), UDim2.new(0, 48, 1, 0), Enum.TextXAlignment.Center, Color3.fromRGB(251, 191, 36))

		local _tblScroll = instanceNew("ScrollingFrame")
		_tblScroll.Name = "Rows"
		_tblScroll.Position = UDim2.new(0, 2, 0, 26)
		_tblScroll.Size = UDim2.new(1, -4, 1, -28)
		_tblScroll.BackgroundTransparency = 1
		_tblScroll.BorderSizePixel = 0
		_tblScroll.ScrollBarThickness = 3
		_tblScroll.ScrollBarImageColor3 = Color3.fromRGB(96, 102, 114)
		_tblScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		_tblScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		_tblScroll.Parent = _tblWrap

		local _tblList = instanceNew("UIListLayout")
		_tblList.SortOrder = Enum.SortOrder.LayoutOrder
		_tblList.Padding = UDim.new(0, 2)
		_tblList.Parent = _tblScroll

		local _cellUpdaters = {}
		local function _paintCheck(btn, on, isReq)
			if on then
				btn.Text = "✓"
				btn.TextColor3 = isReq and Color3.fromRGB(251, 191, 36) or Color3.fromRGB(110, 231, 165)
				btn.BackgroundColor3 = isReq and Color3.fromRGB(54, 42, 18) or Color3.fromRGB(20, 48, 34)
			else
				btn.Text = "×"
				btn.TextColor3 = Color3.fromRGB(122, 128, 140)
				btn.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
			end
		end

		local _lastTier = nil
		local _lo = 0
		local _tierLabels = {
			Basic = "Guaranteed / Basic",
			Common = "Common / Materials",
			Rare = "Rare / High-Tier",
			Sticker = "Puffshroom Stickers",
			Special = "Special Drops",
		}
		for _, rowDef in ipairs(_puffLootRows) do
			if rowDef.tier ~= _lastTier then
				_lastTier = rowDef.tier
				_lo += 1
				local _sec = instanceNew("TextLabel")
				_sec.Size = UDim2.new(1, -6, 0, 16)
				_sec.BackgroundTransparency = 1
				_sec.LayoutOrder = _lo
				_sec.Text = "  " .. (_tierLabels[rowDef.tier] or rowDef.tier)
				_sec.TextColor3 = Color3.fromRGB(142, 150, 164)
				_sec.Font = Enum.Font.GothamBold
				_sec.TextSize = 9
				_sec.TextXAlignment = Enum.TextXAlignment.Left
				_sec.Parent = _tblScroll
			end
			_lo += 1
			local row = instanceNew("Frame")
			row.Size = UDim2.new(1, -6, 0, 24)
			row.BackgroundColor3 = (_lo % 2 == 0) and Color3.fromRGB(24, 26, 31) or Color3.fromRGB(28, 30, 36)
			row.BorderSizePixel = 0
			row.LayoutOrder = _lo
			row.Parent = _tblScroll
			local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 4) rc.Parent = row

			local iconTex = _resolvePuffIcon(rowDef.name)
			if iconTex then
				local ic = instanceNew("ImageLabel")
				ic.BackgroundTransparency = 1
				ic.Position = UDim2.new(0, 8, 0.5, -9)
				ic.Size = UDim2.new(0, 18, 0, 18)
				ic.Image = iconTex
				ic.ScaleType = Enum.ScaleType.Fit
				ic.Parent = row
				if rowDef.name == "Puffshroom Stickers" then
					local nmLbl = instanceNew("TextLabel")
					nmLbl.BackgroundTransparency = 1
					nmLbl.Position = UDim2.new(0, 30, 0, 0)
					nmLbl.Size = UDim2.new(1, -138, 1, 0)
					nmLbl.Text = rowDef.name
					nmLbl.TextColor3 = Color3.fromRGB(224, 228, 236)
					nmLbl.Font = Enum.Font.GothamMedium
					nmLbl.TextSize = 10
					nmLbl.TextXAlignment = Enum.TextXAlignment.Left
					nmLbl.TextTruncate = Enum.TextTruncate.AtEnd
					nmLbl.Parent = row
				end
			else
				local nmLbl = instanceNew("TextLabel")
				nmLbl.BackgroundTransparency = 1
				nmLbl.Position = UDim2.new(0, 8, 0, 0)
				nmLbl.Size = UDim2.new(1, -114, 1, 0)
				nmLbl.Text = rowDef.name
				nmLbl.TextColor3 = Color3.fromRGB(224, 228, 236)
				nmLbl.Font = Enum.Font.GothamMedium
				nmLbl.TextSize = 10
				nmLbl.TextXAlignment = Enum.TextXAlignment.Left
				nmLbl.TextTruncate = Enum.TextTruncate.AtEnd
				nmLbl.Parent = row
			end

			local _nearBtn = instanceNew("TextButton")
			_nearBtn.AutoButtonColor = false
			_nearBtn.Position = UDim2.new(1, -100, 0.5, -9)
			_nearBtn.Size = UDim2.new(0, 42, 0, 18)
			_nearBtn.BorderSizePixel = 0
			_nearBtn.Font = Enum.Font.GothamBold
			_nearBtn.TextSize = 12
			_nearBtn.Parent = row
			local _nc = instanceNew("UICorner") _nc.CornerRadius = UDim.new(0, 4) _nc.Parent = _nearBtn

			local _reqBtn = instanceNew("TextButton")
			_reqBtn.AutoButtonColor = false
			_reqBtn.Position = UDim2.new(1, -48, 0.5, -9)
			_reqBtn.Size = UDim2.new(0, 42, 0, 18)
			_reqBtn.BorderSizePixel = 0
			_reqBtn.Font = Enum.Font.GothamBold
			_reqBtn.TextSize = 12
			_reqBtn.Parent = row
			local _qc = instanceNew("UICorner") _qc.CornerRadius = UDim.new(0, 4) _qc.Parent = _reqBtn

			local function _syncRow()
				if type(puffshrooms.lootTable) ~= "table" then puffshrooms.lootTable = {} end
				local entry = puffshrooms.lootTable[rowDef.name]
				if type(entry) ~= "table" then
					entry = {near = rowDef.defNear, req = rowDef.defReq}
					puffshrooms.lootTable[rowDef.name] = entry
				end
				_paintCheck(_nearBtn, entry.near == true, false)
				_paintCheck(_reqBtn, entry.req == true, true)
			end
			_nearBtn.MouseButton1Click:Connect(function()
				if type(puffshrooms.lootTable) ~= "table" then puffshrooms.lootTable = {} end
				local entry = puffshrooms.lootTable[rowDef.name]
				if type(entry) ~= "table" then entry = {near = rowDef.defNear, req = rowDef.defReq}; puffshrooms.lootTable[rowDef.name] = entry end
				entry.near = not (entry.near == true)
				_syncRow()
			end)
			_reqBtn.MouseButton1Click:Connect(function()
				if type(puffshrooms.lootTable) ~= "table" then puffshrooms.lootTable = {} end
				local entry = puffshrooms.lootTable[rowDef.name]
				if type(entry) ~= "table" then entry = {near = rowDef.defNear, req = rowDef.defReq}; puffshrooms.lootTable[rowDef.name] = entry end
				entry.req = not (entry.req == true)
				_syncRow()
			end)
			_syncRow()
			table.insert(_cellUpdaters, _syncRow)
		end

		farming.syncPuffLoot = function()
			for _, fn in ipairs(_cellUpdaters) do
				pcall(fn)
			end
		end
	end
	local Badges = v3816("Badges", Farming, v4527)
	farming.badges = v3818("Farm Badges", Badges, t3.badges, autofarm, "badges")
	farming.badgesbl = v3820("Allowed Badges", Badges, t13, true, t3.badges, autofarm, "badgesbl", {
		Field = true,
		Multiple = true,
		Blacklist = true
	})
	farming.badgesp = v3820("Priority", Badges, {
		"Highest Level",
		"Lowest Level",
		"Lowest Pollen Needed"
	}, nil, t3.badges, autofarm, "badgesp")
	farming.badgesclaim = v3818("Auto Claim Badges", Badges, t3.badgesclaim, autofarm, "badgesclaim")
	local _tespOk, _tespErr = pcall(function()
		-- 3-Tier Priority Architecture:
		--   "Special" = P3 (Always & everywhere, stops ANY action until collected, then restores)
		--   "Prefer"  = P2 (In view / rendered & reachable, pauses briefly, yields to P3)
		--   "Ability" = P1 (Nearby & parallel during farming, never interrupts tasks)
		local espCats = {"Special", "Prefer", "Ability"}
		local filterTabs = {"All", "Special", "Prefer", "Ability"}
		local catShort = {
			["All"] = "All",
			["Special"] = "P3 Max",
			["Prefer"] = "P2 High",
			["Ability"] = "P1 Farm",
		}
		local catBadge = {
			["Special"] = "P3",
			["Prefer"] = "P2",
			["Ability"] = "P1",
		}
		local catLabels = {
			["Special"] = "P3 - Always (Stop All)",
			["Prefer"] = "P2 - In View (Pause)",
			["Ability"] = "P1 - Nearby (Parallel)",
		}
		local catPriority = {
			["Special"] = 3000,
			["Prefer"] = 2000,
			["Ability"] = 1000,
		}
		local catColors = {
			["Special"] = Color3.fromRGB(235, 76, 88),
			["Prefer"] = Color3.fromRGB(40, 180, 150),
			["Ability"] = Color3.fromRGB(92, 134, 214),
		}
		local legacyCatMap = {
			["Rare"] = "Special",
			["Must"] = "Special",
			["Treasures"] = "Special",
			["Special"] = "Special",
			["Super"] = "Special",
			["Super Important"] = "Special",
			["P3"] = "Special",
			["Highly Needed"] = "Prefer",
			["Prefer"] = "Prefer",
			["Important"] = "Prefer",
			["P2"] = "Prefer",
			["Ability"] = "Ability",
			["Common"] = "Ability",
			["Farming"] = "Ability",
			["P1"] = "Ability",
		}
		local defaultCatProfiles = {
			["Special"] = {
				enabled = true,
				style = "Both", showIcon = true, showName = true,
				tracers = true, transparency = 18,
				labelSize = 13, maxDist = 400,
			},
			["Prefer"] = {
				enabled = true,
				style = "Both", showIcon = true, showName = true,
				tracers = false, transparency = 32,
				labelSize = 11, maxDist = 220,
			},
			["Ability"] = {
				enabled = true,
				style = "Label Only", showIcon = true, showName = false,
				tracers = false, transparency = 50,
				labelSize = 10, maxDist = 110,
			},
		}

		local function _copyTable(t)
			local out = {}
			for k, v in t do
				out[k] = (type(v) == "table") and _copyTable(v) or v
			end
			return out
		end

		local tespCfg = t12.tokenesp
		if type(tespCfg) ~= "table" then
			tespCfg = {}
			t12.tokenesp = tespCfg
		end
		tespCfg.enabled = false
		if tonumber(tespCfg.maxCount) == nil then tespCfg.maxCount = 45 end
		if tonumber(tespCfg.interval) == nil then tespCfg.interval = 90 end
		tespCfg.hideMapTreasures = true
		if tespCfg.hideStaleTokens == nil then tespCfg.hideStaleTokens = true end
		if tespCfg.priorityOverride == nil then tespCfg.priorityOverride = true end
		if tespCfg.ignoreLeafStickersP3 == nil then tespCfg.ignoreLeafStickersP3 = false end
		if tespCfg.leafStickersP1 == nil then tespCfg.leafStickersP1 = true end
		if tespCfg.fallingSnowflakes == nil then tespCfg.fallingSnowflakes = true end
		if tespCfg.snowflakeTokens == nil then tespCfg.snowflakeTokens = true end
		if type(tespCfg.catProfiles) ~= "table" then tespCfg.catProfiles = {} end
		if type(tespCfg.tokenEnabled) ~= "table" then tespCfg.tokenEnabled = {} end
		if type(tespCfg.tokenCatOverride) ~= "table" then tespCfg.tokenCatOverride = {} end
		if type(tespCfg.tokenRules) ~= "table" then tespCfg.tokenRules = {} end
		if type(tespCfg.categories) ~= "table" then tespCfg.categories = {} end

		if tespCfg.selectedCat and legacyCatMap[tespCfg.selectedCat] then
			tespCfg.selectedCat = legacyCatMap[tespCfg.selectedCat]
		end
		if type(tespCfg.selectedCat) ~= "string" or not defaultCatProfiles[tespCfg.selectedCat] then
			tespCfg.selectedCat = "Special"
		end
		for oldK, newK in pairs({["Rare"] = "Special", ["Must"] = "Special", ["Highly Needed"] = "Prefer", ["Treasures"] = "Special", ["Common"] = "Ability"}) do
			if tespCfg.catProfiles[oldK] and not tespCfg.catProfiles[newK] then
				tespCfg.catProfiles[newK] = tespCfg.catProfiles[oldK]
			end
			tespCfg.catProfiles[oldK] = nil
		end
		for tk, tv in tespCfg.tokenCatOverride do
			local mapped = legacyCatMap[tv]
			tespCfg.tokenCatOverride[tk] = mapped or nil
		end

		local function _ensureCatProfile(cn)
			local mapped = legacyCatMap[cn] or cn
			local def = defaultCatProfiles[mapped] or defaultCatProfiles["Ability"]
			local p = tespCfg.catProfiles[mapped]
			if type(p) ~= "table" then
				p = _copyTable(def)
				tespCfg.catProfiles[mapped] = p
			else
				for k, v in def do
					if p[k] == nil then
						p[k] = (type(v) == "table") and _copyTable(v) or v
					end
				end
			end
			return p
		end
		for _, cn in ipairs(espCats) do
			local p = _ensureCatProfile(cn)
			tespCfg.categories[cn] = (p.enabled ~= false)
		end

		local function _getCatColor(cn)
			return catColors[legacyCatMap[cn] or cn] or catColors["Ability"]
		end

		local function _normKey(s)
			s = tostring(s or "")
			s = string.lower(s)
			s = string.gsub(s, "^%s+", "")
			s = string.gsub(s, "%s+$", "")
			return s
		end

		local _aidCache = {}
		local _aidCacheN = 0
		local function _extractAssetId(tex)
			if type(tex) ~= "string" or tex == "" then return "" end
			local c = _aidCache[tex]
			if c ~= nil then return c end
			local id = string.match(tex, "[?&]id=(%d+)")
				or string.match(tex, "rbxassetid://(%d+)")
				or string.match(tex, "(%d%d%d%d+)")
				or ""
			if _aidCacheN >= 256 then
				table.clear(_aidCache)
				_aidCacheN = 0
			end
			_aidCache[tex] = id
			_aidCacheN += 1
			return id
		end

		local _tokMediaCache = setmetatable({}, {__mode = "k"})
		local function _extractTokenMedia(part)
			if not part or not part:IsA("BasePart") then return "", "" end
			local cached = _tokMediaCache[part]
			if cached then
				local exp = cached[3]
				if not exp or os.clock() < exp then
					return cached[1], cached[2]
				end
			end
			local bestTex = ""
			local bestAid = ""
			local function _finish()
				if bestAid ~= "" then
					_tokMediaCache[part] = {bestTex, bestAid, nil}
				else
					_tokMediaCache[part] = {bestTex, bestAid, os.clock() + 0.75}
				end
				return bestTex, bestAid
			end
			local function _tryTex(raw)
				if type(raw) ~= "string" or raw == "" then return false end
				local id = _extractAssetId(raw)
				if id ~= "" then
					bestTex = raw
					bestAid = id
					return true
				end
				if bestTex == "" then bestTex = raw end
				return false
			end
			local decF = part:FindFirstChild("FrontDecal")
			if decF and (decF:IsA("Decal") or decF:IsA("Texture")) and (tonumber(decF.Transparency) or 0) < 0.98 then
				if _tryTex(tostring(decF.Texture or "")) then return _finish() end
			end
			local decB = part:FindFirstChild("BackDecal")
			if decB and (decB:IsA("Decal") or decB:IsA("Texture")) and (tonumber(decB.Transparency) or 0) < 0.98 then
				if _tryTex(tostring(decB.Texture or "")) then return _finish() end
			end
			for _, ch in ipairs(part:GetChildren()) do
				if (ch:IsA("Decal") or ch:IsA("Texture")) and (tonumber(ch.Transparency) or 0) < 0.98 then
					if _tryTex(tostring(ch.Texture or "")) then return _finish() end
				elseif ch:IsA("SpecialMesh") then
					if _tryTex(tostring(ch.TextureId or "")) then return _finish() end
				elseif ch:IsA("BillboardGui") or ch:IsA("SurfaceGui") then
					local img = ch:FindFirstChildWhichIsA("ImageLabel", true)
					if img and (tonumber(img.ImageTransparency) or 0) < 0.98 then
						if _tryTex(tostring(img.Image or "")) then return _finish() end
					end
				end
			end
			if part:IsA("MeshPart") and tostring(part.TextureID or "") ~= "" then
				_tryTex(tostring(part.TextureID))
			end
			return _finish()
		end

		local _stickerNameSet = {}
		local _stickerAssetIds = {}
		-- Common Leaf Stickers (IDs 189-198 verified from game StickerTypes; excludes Blowing Leaf ID 64)
		local _leafStickerNameSet = {
			["spatulate leaf"] = true, ["rhomboid leaf"] = true, ["reniform leaf"] = true,
			["oblique leaf"] = true, ["lyrate leaf"] = true, ["lanceolate leaf"] = true,
			["hastate leaf"] = true, ["elliptic leaf"] = true, ["cordate leaf"] = true,
			["cunate leaf"] = true, ["cuneate leaf"] = true,
		}
		local _leafStickerAssetIds = {
			["15618107311"] = true, ["15618107456"] = true, ["15618107558"] = true,
			["15618107778"] = true, ["15618107954"] = true, ["15618108161"] = true,
			["15618108366"] = true, ["15618108514"] = true, ["15618108724"] = true,
			["15618109827"] = true,
		}
		local _beequipNameSet = {}
		pcall(function()
			if t11 and type(t11.StickerTypes) == "table" then
				for k, info in t11.StickerTypes do
					local nk = type(k) == "string" and _normKey(k) or ""
					if nk ~= "" then _stickerNameSet[nk] = true end
					if type(info) == "table" then
						local dnk = type(info.DisplayName) == "string" and _normKey(info.DisplayName) or ""
						if dnk ~= "" then _stickerNameSet[dnk] = true end
						local isLeafStk = false
						if nk:find("leaf", 1, true) or dnk:find("leaf", 1, true) then
							local srcBlob = ""
							if type(info.DescSources) == "table" then
								for _, ds in ipairs(info.DescSources) do
									srcBlob = srcBlob .. " " .. string.lower(tostring(ds or ""))
								end
							end
							local isBlowing = (nk == "blowing leaf" or dnk == "blowing leaf" or srcBlob:find("extremely rare", 1, true) ~= nil)
							if not isBlowing and (srcBlob:find("gathering leaves", 1, true) ~= nil or _leafStickerNameSet[nk] or _leafStickerNameSet[dnk]) then
								isLeafStk = true
								if nk ~= "" then _leafStickerNameSet[nk] = true end
								if dnk ~= "" then _leafStickerNameSet[dnk] = true end
							end
						end
						for _, fld in ipairs({"Icon", "Texture", "Image", "Decal"}) do
							local rawTex = info[fld]
							if type(rawTex) == "string" and rawTex ~= "" then
								local said = _extractAssetId(rawTex)
								if said ~= "" then
									_stickerAssetIds[said] = true
									if isLeafStk then _leafStickerAssetIds[said] = true end
								end
							elseif type(rawTex) == "number" and rawTex > 1000 then
								local said = tostring(math.floor(rawTex))
								_stickerAssetIds[said] = true
								if isLeafStk then _leafStickerAssetIds[said] = true end
							end
						end
					end
				end
			end
			if t11 and type(t11.BeequipTypes) == "table" then
				for k, info in t11.BeequipTypes do
					if type(k) == "string" then _beequipNameSet[_normKey(k)] = true end
					if type(info) == "table" and type(info.DisplayName) == "string" then
						_beequipNameSet[_normKey(info.DisplayName)] = true
					end
				end
			end
		end)

		local function _isLeafStickerName(raw)
			if not raw then return false end
			local ln = _normKey(raw)
			if ln == "" or ln == "blowing leaf" or ln:find("blowing leaf", 1, true) then return false end
			if _leafStickerNameSet[ln] then return true end
			for lk in _leafStickerNameSet do
				if ln:find(lk, 1, true) then return true end
			end
			return false
		end
		local function _isLeafStickerPart(part, aid, tex, rawName)
			if aid and aid ~= "" and _leafStickerAssetIds[aid] == true then return true end
			if type(tex) == "string" and tex ~= "" then
				local taid = _extractAssetId(tex)
				if taid ~= "" and _leafStickerAssetIds[taid] == true then return true end
				if _isLeafStickerName(tex) then return true end
			end
			if rawName and _isLeafStickerName(rawName) then return true end
			if part then
				local stAttr = part:GetAttribute("Sticker")
				if stAttr ~= nil and _isLeafStickerName(tostring(stAttr)) then return true end
				local tAttr = part:GetAttribute("Token") or part:GetAttribute("Item")
				if tAttr ~= nil and _isLeafStickerName(tostring(tAttr)) then return true end
				if _isLeafStickerName(part.Name) then return true end
			end
			return false
		end
		local function _shouldIgnoreLeafStickerP3()
			return (tespCfg and tespCfg.ignoreLeafStickersP3 == true)
		end
		local function _isLeafStickerP1Default()
			return (tespCfg and tespCfg.leafStickersP1 ~= false)
		end
		_G._AtlasIsLeafStickerPart = _isLeafStickerPart
		_G._AtlasShouldIgnoreLeafStickerP3 = _shouldIgnoreLeafStickerP3
		_G._AtlasIsLeafStickerP1Default = _isLeafStickerP1Default

		local function _isStickerLikeName(ln)
			if not ln or ln == "" then return false end
			if _stickerNameSet[ln] then return true end
			return (ln:find("sticker") or ln:find("star sign")
				or ln:find("aries") or ln:find("taurus") or ln:find("gemini") or ln:find("cancer")
				or ln:find("leo ") or ln == "leo" or ln:find("virgo") or ln:find("libra")
				or ln:find("scorpio") or ln:find("sagittarius") or ln:find("capricorn")
				or ln:find("aquarius") or ln:find("pisces")) ~= nil
		end
		local function _isBeequipLikeName(ln)
			if not ln or ln == "" then return false end
			if _beequipNameSet[ln] then return true end
			return (ln:find("beequip") or ln:find("thimble") or ln:find("paperclip") or ln:find("elf cap")
				or ln:find("poinsettia") or ln:find("snowglobe") or ln:find("toy horn") or ln:find("whistle")
				or ln:find("kazoo") or ln:find("toy drum") or ln:find("lip balm") or ln:find("sweatband")
				or ln:find("bandana") or ln:find("barrette") or ln:find("pink shades") or ln:find("reindeer antlers")
				or ln:find("snow tiara") or ln:find("paper angel") or ln:find("tree hat") or ln:find("wreath")
				or ln:find("pinecone") or ln:find("lump of coal") or ln:find("warm scarf") or ln:find("candy ring")
				or ln:find("charm bracelet") or ln:find("earmuff") or ln:find("icicle")) ~= nil
		end
		local function _isStickerPartDirect(part, aid, tex)
			if part then
				if part:GetAttribute("Rainbow") == true or part:GetAttribute("Sticker") ~= nil or part:FindFirstChild("RainbowDecal") ~= nil then
					return true
				end
				local pNm = string.lower(tostring(part.Name or ""))
				if string.find(pNm, "sticker", 1, true) then
					return true
				end
			end
			if aid and aid ~= "" and _stickerAssetIds[aid] == true then
				return true
			end
			if type(tex) == "string" and tex ~= "" and string.find(string.lower(tex), "sticker", 1, true) then
				return true
			end
			return false
		end
		local function _groupSpecialKey(rawName, part)
			if part then
				if _isStickerPartDirect(part, "", "") then
					return "sticker", "Stickers", "Special"
				end
				if part:GetAttribute("Beequip") ~= nil then
					return "beequip", "Beequips", "Special"
				end
			end
			local ln = _normKey(rawName)
			if _isStickerLikeName(ln) then return "sticker", "Stickers", "Special" end
			if _isBeequipLikeName(ln) then return "beequip", "Beequips", "Special" end
			return nil, nil, nil
		end

		local _badNameSubs = {"spawn", "hitbox", "collider", "anchor", "sensor", "trigger", "barrier", "wall", "floor", "ceiling", "platform", "npc", "portal", "teleport"}
		local function _isCollectibleTokenName(rawName, fromLive)
			local nm = tostring(rawName or ""):gsub("^%s+", ""):gsub("%s+$", "")
			if #nm < 2 or #nm > 42 then return false end
			local ln = string.lower(nm)
			if not fromLive and ln:match("^#?%d+$") then return false end
			if ln == "stickers" or ln == "beequips" or ln == "eggs" or ln == "snowflake" then return true end
			if _isStickerLikeName(ln) or _isBeequipLikeName(ln) then return false end
			if not fromLive then
				for _, bad in ipairs(_badNameSubs) do
					if ln:find(bad, 1, true) then return false end
				end
				if ln:match("%sbee$") and not ln:find("marshmallow") and not ln:find("honey bee") then return false end
				if ln:match("%sfield$") or ln:match("%szone$") or ln:match("%sshop$") or ln:match("%sbadge$") then return false end
			end
			if ln == "frontdecal" or ln == "backdecal" or ln:find("decal", 1, true) or ln == "token" then return false end
			return true
		end

		local function _classifyByName(rawName)
			local ln = _normKey(rawName)
			if ln == "stickers" or ln == "beequips" or _isStickerLikeName(ln) or _isBeequipLikeName(ln)
				or ln:find("voucher") or ln:find("star treat") or ln:find("star egg")
				or ln:find("turpentine") or ln:find("caustic wax") or ln:find("swirled wax")
				or ln:find("super smoothie") or ln:find("spirit petal") or ln:find("glitched drive")
				or ln:find("night bell") or ln:find("festive bean") or ln:find("marshmallow bee")
				or ln:find("mythic egg") or ln:find("gifted ") then
				return "Special"
			elseif ln:find("star jelly") or ln:find("diamond egg") or ln:find("gold egg")
				or ln:find("silver egg") or ln:find("basic egg") or ln == "eggs"
				or ln:find("loaded dice") or ln:find("glitter") or ln:find("atomic treat")
				or ln:find("gingerbread") or ln:find("snowflake") or ln:find("ticket")
				or ln:find("stinger") or ln:find("magic bean") or ln:find("extract")
				or ln:find("oil") or ln:find("enzyme") or ln:find("glue")
				or ln:find("tropical") or ln:find("purple potion") or ln:find("soft wax")
				or ln:find("hard wax") or ln:find("smooth dice") or ln:find("field dice")
				or ln:find("micro-converter") or ln:find("micro converter") or ln:find("jelly bean")
				or ln:find("royal jelly") or ln:find("moon charm") or ln:find("gumdrop")
				or ln:find("neonberry") or ln:find("bitterberry") or ln:find("whirligig")
				or ln:find("honeysuckle") or ln:find("drive") or ln:find("box-o-frogs")
				or ln:find("vial") or ln:find("pass") or ln:find("egg") then
				return "Prefer"
			end
			return "Ability"
		end

		-- Authoritative Roblox asset IDs for collectible BSS tokens
		local tokenMetaById = {
			-- P2 (In View / Pause)
			["6087969886"] = {name = "Snowflake", cat = "Prefer"},
			["1674871631"] = {name = "Ticket", cat = "Prefer"},
			["2542899798"] = {name = "Glitter", cat = "Prefer"},
			["8055428094"] = {name = "Loaded Dice", cat = "Prefer"},
			["2314214749"] = {name = "Stinger", cat = "Prefer"},
			["2863468407"] = {name = "Field Dice", cat = "Prefer"},
			-- P1 (Nearby / Parallel Farming)
			["2000457501"] = {name = "Inspire", cat = "Ability"},
			["8083943936"] = {name = "Surprise Party", cat = "Ability"},
			["8173559749"] = {name = "Precision", cat = "Ability"},
			["8172818074"] = {name = "Precision", cat = "Ability"},
			["1629649299"] = {name = "Focus", cat = "Ability"},
			["253828517"]  = {name = "Melody", cat = "Ability"},
			["1629547638"] = {name = "Token Link", cat = "Ability"},
			["1472256444"] = {name = "Baby Love", cat = "Ability"},
			["65867881"]   = {name = "Haste", cat = "Ability"},
			["1472425802"] = {name = "Bear Morph", cat = "Ability"},
			["1442863423"] = {name = "Blue Boost", cat = "Ability"},
			["1442859163"] = {name = "Red Boost", cat = "Ability"},
			["1874564120"] = {name = "Festive Gift", cat = "Ability"},
			["2499540966"] = {name = "Pollen Mark", cat = "Ability"},
			["2499514197"] = {name = "Honey Mark", cat = "Ability"},
			["4528379338"] = {name = "Mark Surge", cat = "Ability"},
			["4519523935"] = {name = "Triangulate", cat = "Ability"},
			["4519549299"] = {name = "Inferno", cat = "Ability"},
			["4528208186"] = {name = "Flame Fuel", cat = "Ability"},
			["4528414666"] = {name = "Summon Frog", cat = "Ability"},
			["8083436978"] = {name = "Inflate Balloon", cat = "Ability"},
			["4889322534"] = {name = "Fuzz Bombs", cat = "Ability"},
			["4889470194"] = {name = "Pollen Haze", cat = "Ability"},
			["3582519526"] = {name = "Tornado", cat = "Ability"},
			["1472135114"] = {name = "Honey", cat = "Ability"},
		}

		local _curatedItems = {
			-- P3: Always & Stop All
			{"Stickers", "Special"}, {"Beequips", "Special"},
			{"Bear Bee Voucher", "Special"}, {"Convert Speed Voucher", "Special"}, {"Bee Gather Voucher", "Special"},
			{"Star Treat", "Special"}, {"Star Egg", "Special"}, {"Mythic Egg", "Special"},
			{"Gifted Mythic Egg", "Special"}, {"Gifted Diamond Egg", "Special"}, {"Gifted Gold Egg", "Special"}, {"Gifted Silver Egg", "Special"},
			{"Turpentine", "Special"}, {"Caustic Wax", "Special"}, {"Swirled Wax", "Special"}, {"Super Smoothie", "Special"},
			{"Night Bell", "Special"}, {"Festive Bean", "Special"}, {"Marshmallow Bee", "Special"},
			{"Spirit Petal", "Special"}, {"Glitched Drive", "Special"},
			-- P2: In View / Reachable
			{"Snowflake", "Prefer"}, {"Ticket", "Prefer"}, {"Star Jelly", "Prefer"},
			{"Diamond Egg", "Prefer"}, {"Gold Egg", "Prefer"}, {"Silver Egg", "Prefer"}, {"Basic Egg", "Prefer"}, {"Eggs", "Prefer"},
			{"Loaded Dice", "Prefer"}, {"Glitter", "Prefer"}, {"Atomic Treat", "Prefer"},
			{"Gingerbread Bear", "Prefer"}, {"Aged Gingerbread Bear", "Prefer"},
			{"Red Extract", "Prefer"}, {"Blue Extract", "Prefer"}, {"Oil", "Prefer"}, {"Enzymes", "Prefer"},
			{"Glue", "Prefer"}, {"Tropical Drink", "Prefer"}, {"Purple Potion", "Prefer"},
			{"Soft Wax", "Prefer"}, {"Hard Wax", "Prefer"}, {"Smooth Dice", "Prefer"}, {"Field Dice", "Prefer"},
			{"Stinger", "Prefer"}, {"Magic Bean", "Prefer"}, {"Jelly Beans", "Prefer"}, {"Royal Jelly", "Prefer"},
			{"Moon Charm", "Prefer"}, {"Cloud Vial", "Prefer"}, {"Gumdrops", "Prefer"}, {"Bitterberry", "Prefer"},
			{"Neonberry", "Prefer"}, {"Whirligig", "Prefer"}, {"Honeysuckle", "Prefer"}, {"Micro-Converter", "Prefer"},
			{"Box-o-Frogs", "Prefer"}, {"Red Drive", "Prefer"}, {"Blue Drive", "Prefer"}, {"White Drive", "Prefer"},
			{"Ant Pass", "Prefer"}, {"Robo Pass", "Prefer"},
			-- P1: Nearby Parallel Farming
			{"Inspire", "Ability"}, {"Surprise Party", "Ability"}, {"Rage", "Ability"}, {"White Boost", "Ability"},
			{"Treat", "Ability"}, {"Sunflower Seed", "Ability"}, {"Strawberry", "Ability"},
			{"Blueberry", "Ability"}, {"Pineapple", "Ability"}, {"Coconut", "Ability"}, {"Honey", "Ability"},
		}

		local tokenCatalog = {}
		local function _registerCatalogEntry(rawName, iconTex, forcedCat, fromLive)
			local nm = tostring(rawName or ""):gsub("^%s+", ""):gsub("%s+$", "")
			if not _isCollectibleTokenName(nm, fromLive) then return end
			local key = _normKey(nm)
			if key == "" then return end
			local existing = tokenCatalog[key]
			local icon = (type(iconTex) == "string" and iconTex ~= "") and iconTex or ""
			local aid = _extractAssetId(icon)
			local cat = (forcedCat and legacyCatMap[forcedCat]) or forcedCat or _classifyByName(nm)
			if existing then
				if existing.icon == "" and icon ~= "" then existing.icon = icon end
				if existing.aid == "" and aid ~= "" then existing.aid = aid end
				if forcedCat and defaultCatProfiles[legacyCatMap[forcedCat] or forcedCat] then
					existing.cat = legacyCatMap[forcedCat] or forcedCat
				end
				return
			end
			tokenCatalog[key] = {key = key, name = nm, icon = icon, cat = cat, aid = aid}
			if aid ~= "" and not tokenMetaById[aid] then
				tokenMetaById[aid] = {name = nm, cat = cat}
			end
		end

		for said in _stickerAssetIds do
			if not tokenMetaById[said] then
				tokenMetaById[said] = {name = "Stickers", cat = "Special"}
			end
		end
		for aid, meta in tokenMetaById do
			_registerCatalogEntry(meta.name, "rbxassetid://" .. aid, meta.cat, false)
		end
		for _, pair in ipairs(_curatedItems) do
			_registerCatalogEntry(pair[1], "", pair[2], false)
		end

		-- Backfill icons from ReplicatedStorage when available
		pcall(function()
			local eggTypes = ReplicatedStorage:FindFirstChild("EggTypes")
			if eggTypes then
				for _, ch in ipairs(eggTypes:GetChildren()) do
					if ch:IsA("Decal") and ch.Texture ~= "" then
						local clean = ch.Name:gsub("Icon$", ""):gsub("(%l)(%u)", "%1 %2")
						local k = _normKey(clean)
						if tokenCatalog[k] and tokenCatalog[k].icon == "" then
							tokenCatalog[k].icon = ch.Texture
							local aid = _extractAssetId(ch.Texture)
							if aid ~= "" then
								tokenCatalog[k].aid = aid
								if not tokenMetaById[aid] then tokenMetaById[aid] = {name = tokenCatalog[k].name, cat = tokenCatalog[k].cat} end
							end
						end
					end
				end
			end
		end)
		pcall(function()
			local abilIconMod = ReplicatedStorage:FindFirstChild("AbilityIcons")
			local tbl = abilIconMod and require(abilIconMod)
			if type(tbl) == "table" then
				for k, v in tbl do
					local tex = (type(v) == "string" and v) or (type(v) == "number" and ("rbxassetid://" .. tostring(v))) or ""
					if tex ~= "" then _registerCatalogEntry(k, tex, nil, false) end
				end
			end
		end)
		pcall(function()
			if t11 and type(t11.EggTypes) == "table" then
				for k, info in t11.EggTypes do
					local tex = (type(info) == "table" and (info.Icon or info.Texture or info.Image)) or ""
					local disp = (type(info) == "table" and info.DisplayName) or k
					local lk = _normKey(disp)
					if tokenCatalog[lk] and type(tex) == "string" and tex ~= "" then
						tokenCatalog[lk].icon = tex
						local aid = _extractAssetId(tex)
						if aid ~= "" then
							tokenCatalog[lk].aid = aid
							if not tokenMetaById[aid] then tokenMetaById[aid] = {name = tokenCatalog[lk].name, cat = tokenCatalog[lk].cat} end
						end
					end
					-- Fuzzy match vouchers (e.g. "x2 Bee Gather Voucher", "x2 Convert Speed Voucher")
					if type(tex) == "string" and tex ~= "" then
						local lowD = string.lower(tostring(disp) .. " " .. tostring(k))
						if string.find(lowD, "voucher", 1, true) then
							local targetKey = nil
							if string.find(lowD, "gather", 1, true) then targetKey = "beegathervoucher"
							elseif string.find(lowD, "convert", 1, true) then targetKey = "convertspeedvoucher"
							elseif string.find(lowD, "bear", 1, true) then targetKey = "bearbeevoucher"
							end
							if targetKey and tokenCatalog[targetKey] and tokenCatalog[targetKey].icon == "" then
								tokenCatalog[targetKey].icon = tex
								local aid = _extractAssetId(tex)
								if aid ~= "" then tokenCatalog[targetKey].aid = aid end
							end
						end
					end
				end
			end
		end)
		-- Backfill Beequips & Sticker Voucher icons from live ReplicatedStorage game tables
		pcall(function()
			if tokenCatalog["beequips"] and tokenCatalog["beequips"].icon == "" then
				local bqRoot = ReplicatedStorage:FindFirstChild("Beequips")
				local bqTypes = bqRoot and bqRoot:FindFirstChild("BeequipTypes")
				local bqIcons = bqTypes and bqTypes:FindFirstChild("Icons")
				if bqIcons then
					for _, d in ipairs(bqIcons:GetChildren()) do
						local tx = (d:IsA("Decal") and d.Texture) or (d:IsA("ImageLabel") and d.Image) or ""
						if tx ~= "" then
							tokenCatalog["beequips"].icon = tx
							break
						end
					end
				end
				if tokenCatalog["beequips"].icon == "" then
					tokenCatalog["beequips"].icon = "rbxassetid://6083456614"
				end
			end
			if t11 and type(t11.StickerTypes) == "table" then
				for sk, sInfo in t11.StickerTypes do
					if type(sInfo) == "table" then
						local stTex = sInfo.Icon or sInfo.Texture or sInfo.Image or ""
						if type(stTex) == "string" and stTex ~= "" then
							local lowS = string.lower(tostring(sInfo.Name or sk))
							if string.find(lowS, "voucher", 1, true) then
								if string.find(lowS, "gather", 1, true) and tokenCatalog["beegathervoucher"] and tokenCatalog["beegathervoucher"].icon == "" then
									tokenCatalog["beegathervoucher"].icon = stTex
								elseif string.find(lowS, "convert", 1, true) and tokenCatalog["convertspeedvoucher"] and tokenCatalog["convertspeedvoucher"].icon == "" then
									tokenCatalog["convertspeedvoucher"].icon = stTex
								elseif string.find(lowS, "bear", 1, true) and tokenCatalog["bearbeevoucher"] and tokenCatalog["bearbeevoucher"].icon == "" then
									tokenCatalog["bearbeevoucher"].icon = stTex
								end
							end
						end
					end
				end
			end
			-- Clean verified fallback icon for voucher items if still blank
			if tokenCatalog["beegathervoucher"] and tokenCatalog["beegathervoucher"].icon == "" then
				tokenCatalog["beegathervoucher"].icon = "rbxassetid://1674871631"
			end
			if tokenCatalog["convertspeedvoucher"] and tokenCatalog["convertspeedvoucher"].icon == "" then
				tokenCatalog["convertspeedvoucher"].icon = "rbxassetid://1674871631"
			end
			if tokenCatalog["bearbeevoucher"] and tokenCatalog["bearbeevoucher"].icon == "" then
				tokenCatalog["bearbeevoucher"].icon = "rbxassetid://1472425802"
			end
		end)

		local function _resolveTokenCategory(key, defaultCat)
			local lookup = (key == "sticker" and "stickers") or (key == "beequip" and "beequips") or (key == "egg" and "eggs") or key
			local ov = tespCfg.tokenCatOverride and (tespCfg.tokenCatOverride[lookup] or tespCfg.tokenCatOverride[key])
			local mapped = ov and legacyCatMap[ov]
			if mapped and defaultCatProfiles[mapped] then return mapped end
			local defMapped = defaultCat and legacyCatMap[defaultCat]
			return (defMapped and defaultCatProfiles[defMapped]) and defMapped or "Ability"
		end

		local function _isTokenChecked(key)
			local lookup = (key == "sticker" and "stickers") or (key == "beequip" and "beequips") or (key == "egg" and "eggs") or key
			local v = tespCfg.tokenEnabled and tespCfg.tokenEnabled[lookup]
			if v == nil and lookup ~= key then v = tespCfg.tokenEnabled and tespCfg.tokenEnabled[key] end
			if v ~= nil then return v == true end
			local legacy = tespCfg.tokenRules and tespCfg.tokenRules[lookup]
			if legacy == "hide" then return false end
			return true
		end

		local function _isSnowflakeToken(part, aid, rawName)
			if aid == "6087969886" then return true end
			if rawName and string.find(string.lower(tostring(rawName)), "snowflake", 1, true) then return true end
			if part then
				local pNm = string.lower(tostring(part.Name or ""))
				if string.find(pNm, "snowflake", 1, true) then return true end
				if part:GetAttribute("Snowflake") ~= nil then return true end
			end
			return false
		end

		local function _isSnowflakeAllowedByCfg(part)
			if t18 and t18._snowMachineActive then
				return true
			end
			local sfCfg = t12 and t12.snowflakes
			if not sfCfg or sfCfg.enabled ~= true then
				return false
			end
			local fld = part and v67 and v67(part.Position) or nil
			if sfCfg.onlyAllowedFields ~= false and type(sfCfg.allowedFields) == "table" then
				if not fld or not sfCfg.allowedFields[fld] then
					return false
				end
			end
			if sfCfg.neighborFields ~= true then
				local activeFld = (type(u65) == "string" and u65 ~= "") and u65 or nil
				if activeFld and fld and fld ~= activeFld then
					return false
				end
			end
			return true
		end

		_G._AtlasClassifyLootToken = function(part)
			if not (part and part.Parent and part:IsA("BasePart")) then return false, nil, nil end
			local tex, aid = _extractTokenMedia(part)
			if _isStickerPartDirect(part, aid, tex) then
				if _isLeafStickerPart(part, aid, tex, nil) and _isLeafStickerP1Default() then
					if _shouldIgnoreLeafStickerP3() then return false, nil, "Leaf Sticker" end
					return _isTokenChecked("stickers"), "Ability", "Leaf Sticker"
				end
				local cat = _resolveTokenCategory("stickers", "Special")
				if cat == "Special" and _shouldIgnoreLeafStickerP3() and _isLeafStickerPart(part, aid, tex, nil) then
					return false, nil, "Leaf Sticker"
				end
				return _isTokenChecked("stickers") and (cat == "Special" or cat == "Prefer"), cat, "Stickers"
			end
			if part:GetAttribute("Beequip") ~= nil then
				local cat = _resolveTokenCategory("beequips", "Special")
				return _isTokenChecked("beequips") and (cat == "Special" or cat == "Prefer"), cat, "Beequips"
			end
			local attrName = part:GetAttribute("Token") or part:GetAttribute("Item")
			if _isSnowflakeToken(part, aid, attrName) then
				if tespCfg.snowflakeTokens == false or not _isSnowflakeAllowedByCfg(part) then return false, nil, "Snowflake" end
				local cat = _resolveTokenCategory("snowflake", "Prefer")
				return _isTokenChecked("snowflake") and (cat == "Special" or cat == "Prefer"), cat, "Snowflake"
			end
			if aid == "" and not attrName then return false, nil, nil end
			local meta = (aid ~= "" and tokenMetaById[aid]) or nil
			local rawNm = (meta and meta.name) or (attrName and tostring(attrName)) or nil
			if not rawNm then return nil, nil, nil end
			local gKey, gName, gCat = _groupSpecialKey(rawNm, part)
			local tk = gKey and (gKey == "sticker" and "stickers" or "beequips") or _normKey(rawNm)
			local disp = gName or rawNm
			if aid == "1472135114" or aid == "2028574353" or aid == "1629547638" then
				return false, nil, nil
			end
			if not _isTokenChecked(tk) then return false, nil, disp end
			local cat = _resolveTokenCategory(tk, gCat or (meta and meta.cat) or _classifyByName(rawNm))
			return (cat == "Special" or cat == "Prefer"), cat, disp
		end

		-- === PRIORITY LOOT UI & ENGINE (Token ESP removed) ===
		local tespFolder = v3816("Priority Loot", Farming, v4527)
		local _refreshCatBarUI
		local _refreshCatEditorUI
		local _rebuildTokenListUI
		local _closeMoveMenu
		local _selectedListFilter = "All"
		local _searchText = ""
		local _filtBtns = {}
		local _currentFilteredKeys = {}
		local _secCollapsed = {}

		local _uiCard = Color3.fromRGB(25, 25, 35)
		local _uiCardDim = Color3.fromRGB(21, 22, 23)
		local _uiSurface = Color3.fromRGB(17, 17, 24)
		local _uiLine = Color3.fromRGB(68, 66, 94)
		local _uiText = Color3.fromRGB(238, 238, 248)
		local _uiMuted = Color3.fromRGB(152, 150, 182)
		local _uiAccent = Color3.fromRGB(41, 74, 122)

		-- Clean Tier Summary Strip (enabled token counts per tier)
		local sumBar = instanceNew("Frame")
		sumBar.Size = UDim2.new(1, -4, 0, 26)
		sumBar.BackgroundColor3 = _uiSurface
		sumBar.BorderSizePixel = 0
		sumBar.Parent = tespFolder.Box
		local sbc = instanceNew("UICorner") sbc.CornerRadius = UDim.new(0, 6) sbc.Parent = sumBar
		local sbs = instanceNew("UIStroke") sbs.Thickness = 1 sbs.Transparency = 0.72 sbs.Color = _uiLine sbs.Parent = sumBar
		local sumLay = instanceNew("UIListLayout")
		sumLay.FillDirection = Enum.FillDirection.Horizontal
		sumLay.Padding = UDim.new(0, 4)
		sumLay.HorizontalAlignment = Enum.HorizontalAlignment.Center
		sumLay.VerticalAlignment = Enum.VerticalAlignment.Center
		sumLay.Parent = sumBar
		local _sumLbls = {}
		for _, def in ipairs({
			{cat = "Special", label = "P3 Super", col = Color3.fromRGB(244, 114, 128)},
			{cat = "Prefer",  label = "P2 High",  col = Color3.fromRGB(96, 214, 168)},
			{cat = "Ability", label = "P1 Loot",  col = Color3.fromRGB(134, 178, 252)},
		}) do
			local chip = instanceNew("TextButton")
			chip.Size = UDim2.new(1/3, -5, 0, 18)
			chip.BackgroundColor3 = def.col:Lerp(Color3.fromRGB(21, 22, 23), 0.80)
			chip.BorderSizePixel = 0
			chip.Font = Enum.Font.GothamBold
			chip.TextSize = 9.5
			chip.TextColor3 = def.col:Lerp(Color3.new(1, 1, 1), 0.25)
			chip.Text = def.label .. ": 0"
			chip.Parent = sumBar
			local cc = instanceNew("UICorner") cc.CornerRadius = UDim.new(0, 4) cc.Parent = chip
			chip.MouseButton1Click:Connect(function()
				_selectedListFilter = (_selectedListFilter == def.cat) and "All" or def.cat
				tespCfg.selectedCat = def.cat
				if _closeMoveMenu then _closeMoveMenu() end
				if _refreshCatBarUI then pcall(_refreshCatBarUI) end
				if _refreshCatEditorUI then pcall(_refreshCatEditorUI) end
				if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
			end)
			_sumLbls[def.cat] = {btn = chip, label = def.label, col = def.col}
		end

		-- Core Auto-Collect Controls (no ESP toggles)
		farming.tespPriorityOverride = v3818("Auto-Collect (P3 / P2 / P1)", tespFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, tespCfg, "priorityOverride", {
			Tooltip = "P3 Super: resets all running logics, collects immediately, then resumes.\nP2 High: collects visible/reachable tokens during farm/snowflakes.\nP1 Loot: picks up nearby tokens in parallel while farming."
		})
		farming.tespLeafStickersP1 = v3818("Leaf Stickers = P1 Loot", tespFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, tespCfg, "leafStickersP1", {
			Tooltip = "Default ON: common leaf stickers (IDs 189-198) are treated\nas P1 loot instead of P3 interrupts. Rare Blowing Leaf stays P3."
		})
		farming.tespIgnoreLeafStickersP3 = v3818("Ignore Leaf Stickers (P3)", tespFolder, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, tespCfg, "ignoreLeafStickersP3", {
			Tooltip = "Skips common leaf stickers (IDs 189-198) completely.\nDoes NOT skip rare Blowing Leaf."
		})
		if tonumber(tespCfg.scanInterval) == nil then tespCfg.scanInterval = 0.32 end
		if tonumber(tespCfg.p2SnowflakeDist) == nil then tespCfg.p2SnowflakeDist = 95 end
		if tonumber(tespCfg.p1NudgeCooldown) == nil then tespCfg.p1NudgeCooldown = 0.45 end
		farming.tespScanInterval = v3821("Token Scan Interval (s)", tespFolder, nil, 0.1, 1.5, tespCfg, "scanInterval", {Left = true, Res = 0.02})
		farming.tespP2SnowflakeDist = v3821("P2 vs Snowflake Dist", tespFolder, nil, 25, 200, tespCfg, "p2SnowflakeDist", {Left = true})
		farming.tespP1NudgeCd = v3821("P1 Nudge Cooldown (s)", tespFolder, nil, 0.1, 2.0, tespCfg, "p1NudgeCooldown", {Left = true, Res = 0.05})

		-- Clean compact Snowflake Tokens pickup toggle (without ESP wording)
		local sfWrap = instanceNew("Frame")
		sfWrap.Size = UDim2.new(1, -4, 0, 26)
		sfWrap.BackgroundColor3 = _uiCard
		sfWrap.BorderSizePixel = 0
		sfWrap.Parent = tespFolder.Box
		local sfWc = instanceNew("UICorner") sfWc.CornerRadius = UDim.new(0, 5) sfWc.Parent = sfWrap
		local sfWs = instanceNew("UIStroke") sfWs.Thickness = 1 sfWs.Transparency = 0.78 sfWs.Color = _uiLine sfWs.Parent = sfWrap
		local sfBtn = instanceNew("TextButton")
		sfBtn.Size = UDim2.fromScale(1, 1)
		sfBtn.BackgroundTransparency = 1
		sfBtn.Text = ""
		sfBtn.Parent = sfWrap
		local sfBox = instanceNew("Frame")
		sfBox.Size = UDim2.fromOffset(15, 15)
		sfBox.Position = UDim2.new(0, 6, 0.5, -7)
		sfBox.BorderSizePixel = 0
		sfBox.Parent = sfWrap
		local sfBc = instanceNew("UICorner") sfBc.CornerRadius = UDim.new(0, 4) sfBc.Parent = sfBox
		local sfChk = instanceNew("TextLabel")
		sfChk.Size = UDim2.fromScale(1, 1)
		sfChk.BackgroundTransparency = 1
		sfChk.Font = Enum.Font.GothamBold
		sfChk.TextSize = 10
		sfChk.TextColor3 = Color3.new(1, 1, 1)
		sfChk.Parent = sfBox
		local sfTxt = instanceNew("TextLabel")
		sfTxt.Size = UDim2.new(1, -32, 1, 0)
		sfTxt.Position = UDim2.fromOffset(27, 0)
		sfTxt.BackgroundTransparency = 1
		sfTxt.Font = Enum.Font.GothamMedium
		sfTxt.TextSize = 10.5
		sfTxt.TextXAlignment = Enum.TextXAlignment.Left
		sfTxt.Text = "Include Snowflake Tokens in Priority Loot"
		sfTxt.Parent = sfWrap
		local function _paintSfTok()
			local on = (tespCfg.snowflakeTokens ~= false)
			sfBox.BackgroundColor3 = on and _uiAccent or Color3.fromRGB(42, 42, 42)
			sfChk.Text = on and "✓" or ""
			sfTxt.TextColor3 = on and _uiText or _uiMuted
			sfWrap.BackgroundColor3 = on and _uiCard or _uiCardDim
			sfWs.Transparency = on and 0.68 or 0.85
		end
		sfBtn.MouseButton1Click:Connect(function()
			tespCfg.snowflakeTokens = not (tespCfg.snowflakeTokens ~= false)
			_paintSfTok()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end)
		_paintSfTok()
		farming.tespSnowflakeTokens = {paint = _paintSfTok}

		-- Search bar with inline Clear button
		local searchWrap = instanceNew("Frame")
		searchWrap.Size = UDim2.new(1, -4, 0, 26)
		searchWrap.BackgroundColor3 = _uiSurface
		searchWrap.BorderSizePixel = 0
		searchWrap.Parent = tespFolder.Box
		local swc = instanceNew("UICorner") swc.CornerRadius = UDim.new(0, 6) swc.Parent = searchWrap
		local sws = instanceNew("UIStroke") sws.Thickness = 1 sws.Transparency = 0.68 sws.Color = _uiLine sws.Parent = searchWrap
		local searchBox = instanceNew("TextBox")
		searchBox.Size = UDim2.new(1, -34, 1, 0)
		searchBox.Position = UDim2.fromOffset(10, 0)
		searchBox.BackgroundTransparency = 1
		searchBox.BorderSizePixel = 0
		searchBox.Font = Enum.Font.Gotham
		searchBox.TextSize = 11
		searchBox.TextXAlignment = Enum.TextXAlignment.Left
		searchBox.TextColor3 = _uiText
		searchBox.PlaceholderText = "Search loot or ability token..."
		searchBox.PlaceholderColor3 = Color3.fromRGB(124, 122, 152)
		searchBox.ClearTextOnFocus = false
		searchBox.Text = ""
		searchBox.Parent = searchWrap
		local searchClear = instanceNew("TextButton")
		searchClear.Size = UDim2.fromOffset(20, 20)
		searchClear.Position = UDim2.new(1, -24, 0.5, -10)
		searchClear.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
		searchClear.BorderSizePixel = 0
		searchClear.Font = Enum.Font.GothamBold
		searchClear.TextSize = 10
		searchClear.TextColor3 = _uiMuted
		searchClear.Text = "x"
		searchClear.Visible = false
		searchClear.Parent = searchWrap
		local scc2 = instanceNew("UICorner") scc2.CornerRadius = UDim.new(0, 4) scc2.Parent = searchClear
		searchClear.MouseButton1Click:Connect(function()
			searchBox.Text = ""
		end)

		-- Segmented Priority Filter Bar
		local filtBar = instanceNew("Frame")
		filtBar.Size = UDim2.new(1, -4, 0, 26)
		filtBar.BackgroundColor3 = _uiSurface
		filtBar.BorderSizePixel = 0
		filtBar.Parent = tespFolder.Box
		local fbc = instanceNew("UICorner") fbc.CornerRadius = UDim.new(0, 6) fbc.Parent = filtBar
		local fbs = instanceNew("UIStroke") fbs.Thickness = 1 fbs.Transparency = 0.78 fbs.Color = _uiLine fbs.Parent = filtBar
		local fbPad = instanceNew("UIPadding")
		fbPad.PaddingTop = UDim.new(0, 2); fbPad.PaddingBottom = UDim.new(0, 2)
		fbPad.PaddingLeft = UDim.new(0, 2); fbPad.PaddingRight = UDim.new(0, 2)
		fbPad.Parent = filtBar
		local filtLay = instanceNew("UIListLayout")
		filtLay.FillDirection = Enum.FillDirection.Horizontal
		filtLay.Padding = UDim.new(0, 2)
		filtLay.Parent = filtBar
		for _, fn in ipairs(filterTabs) do
			local b = instanceNew("TextButton")
			b.Size = UDim2.new(0.25, -1.5, 1, 0)
			b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			b.BackgroundTransparency = 1
			b.BorderSizePixel = 0
			b.Font = Enum.Font.GothamBold
			b.TextSize = 10
			b.TextTruncate = Enum.TextTruncate.AtEnd
			b.Text = catShort[fn]
			b.Parent = filtBar
			local bc = instanceNew("UICorner") bc.CornerRadius = UDim.new(0, 4) bc.Parent = b
			local bs = instanceNew("UIStroke") bs.Thickness = 1 bs.Transparency = 1 bs.Color = _uiLine bs.Parent = b
			b.MouseButton1Click:Connect(function()
				_selectedListFilter = fn
				if fn ~= "All" then tespCfg.selectedCat = fn end
				if _closeMoveMenu then _closeMoveMenu() end
				if _refreshCatBarUI then pcall(_refreshCatBarUI) end
				if _refreshCatEditorUI then pcall(_refreshCatEditorUI) end
				if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
			end)
			_filtBtns[fn] = {btn = b, stroke = bs}
		end

		-- Bulk Actions Strip (counter + Fold/Open + All ON / All OFF)
		local actionRow = instanceNew("Frame")
		actionRow.Size = UDim2.new(1, -4, 0, 20)
		actionRow.BackgroundTransparency = 1
		actionRow.Parent = tespFolder.Box
		local countLbl = instanceNew("TextLabel")
		countLbl.Size = UDim2.new(1, -162, 1, 0)
		countLbl.Position = UDim2.fromOffset(2, 0)
		countLbl.BackgroundTransparency = 1
		countLbl.Font = Enum.Font.GothamMedium
		countLbl.TextSize = 9.5
		countLbl.TextXAlignment = Enum.TextXAlignment.Left
		countLbl.TextColor3 = _uiMuted
		countLbl.Text = "0 tokens"
		countLbl.Parent = actionRow
		local function _mkSmallActBtn(text, xOff, w, colBg, onClick)
			local bb = instanceNew("TextButton")
			bb.Size = UDim2.fromOffset(w, 18)
			bb.Position = UDim2.new(1, xOff, 0.5, -9)
			bb.BackgroundColor3 = colBg
			bb.BorderSizePixel = 0
			bb.Font = Enum.Font.GothamBold
			bb.TextSize = 9.5
			bb.TextColor3 = _uiText
			bb.Text = text
			bb.Parent = actionRow
			local bbc = instanceNew("UICorner") bbc.CornerRadius = UDim.new(0, 4) bbc.Parent = bb
			local bbs = instanceNew("UIStroke") bbs.Thickness = 1 bbs.Transparency = 0.72 bbs.Color = _uiLine bbs.Parent = bb
			bb.MouseButton1Click:Connect(onClick)
			return bb
		end
		local _allFolded = false
		local foldBtn
		foldBtn = _mkSmallActBtn("Fold", -158, 44, Color3.fromRGB(30, 30, 30), function()
			_allFolded = not _allFolded
			for _, sk in ipairs({"super", "high", "loot", "ability"}) do
				_secCollapsed[sk] = _allFolded
			end
			foldBtn.Text = _allFolded and "Open" or "Fold"
			if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
		end)
		_mkSmallActBtn("All ON", -110, 52, Color3.fromRGB(40, 34, 58), function()
			for _, tk in ipairs(_currentFilteredKeys) do
				tespCfg.tokenEnabled[tk] = true
				if tespCfg.tokenRules[tk] == "hide" then tespCfg.tokenRules[tk] = nil end
			end
			if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end)
		_mkSmallActBtn("All OFF", -54, 52, Color3.fromRGB(30, 30, 40), function()
			for _, tk in ipairs(_currentFilteredKeys) do
				tespCfg.tokenEnabled[tk] = false
			end
			if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end)

		-- Scrollable Token List (Super / High Priority / Common Loot / Ability)
		local tokScroll = instanceNew("ScrollingFrame")
		tokScroll.Size = UDim2.new(1, -4, 0, 280)
		tokScroll.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
		tokScroll.BorderSizePixel = 0
		tokScroll.ScrollBarThickness = 3
		tokScroll.ScrollBarImageColor3 = Color3.fromRGB(122, 108, 164)
		tokScroll.ScrollBarImageTransparency = 0.35
		tokScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		tokScroll.CanvasSize = UDim2.new()
		tokScroll.Parent = tespFolder.Box
		local tsc = instanceNew("UICorner") tsc.CornerRadius = UDim.new(0, 6) tsc.Parent = tokScroll
		local tss = instanceNew("UIStroke") tss.Thickness = 1 tss.Transparency = 0.76 tss.Color = _uiLine tss.Parent = tokScroll
		local tsPad = instanceNew("UIPadding")
		tsPad.PaddingTop = UDim.new(0, 4); tsPad.PaddingBottom = UDim.new(0, 6)
		tsPad.PaddingLeft = UDim.new(0, 4); tsPad.PaddingRight = UDim.new(0, 6)
		tsPad.Parent = tokScroll
		local tsLay = instanceNew("UIListLayout")
		tsLay.Padding = UDim.new(0, 2)
		tsLay.Parent = tokScroll

		-- Floating Tier Selector Popup
		local moveMenu = instanceNew("Frame")
		moveMenu.Visible = false
		moveMenu.Size = UDim2.fromOffset(156, #espCats * 24 + 8)
		moveMenu.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
		moveMenu.BorderSizePixel = 0
		moveMenu.ZIndex = 40
		moveMenu.Parent = ScreenGui
		local mmc = instanceNew("UICorner") mmc.CornerRadius = UDim.new(0, 6) mmc.Parent = moveMenu
		local mms = instanceNew("UIStroke") mms.Thickness = 1 mms.Transparency = 0.35 mms.Color = _uiLine mms.Parent = moveMenu
		local mmLay = instanceNew("UIListLayout")
		mmLay.Padding = UDim.new(0, 2)
		mmLay.HorizontalAlignment = Enum.HorizontalAlignment.Center
		mmLay.VerticalAlignment = Enum.VerticalAlignment.Center
		mmLay.Parent = moveMenu
		local _moveTarget = nil
		_closeMoveMenu = function() moveMenu.Visible = false; _moveTarget = nil end
		for _, cn in ipairs(espCats) do
			local mb = instanceNew("TextButton")
			mb.Size = UDim2.new(1, -8, 0, 22)
			mb.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
			mb.BorderSizePixel = 0
			mb.Font = Enum.Font.GothamBold
			mb.TextSize = 10
			mb.TextXAlignment = Enum.TextXAlignment.Left
			mb.TextColor3 = _getCatColor(cn)
			mb.Text = "  " .. (catLabels[cn] or cn)
			mb.ZIndex = 41
			mb.Parent = moveMenu
			local mbc = instanceNew("UICorner") mbc.CornerRadius = UDim.new(0, 4) mbc.Parent = mb
			mb.MouseButton1Click:Connect(function()
				if not _moveTarget then _closeMoveMenu() return end
				local mt = _moveTarget
				tespCfg.tokenCatOverride[mt.key] = cn
				if mt.it then mt.it.cat = cn end
				_closeMoveMenu()
				if _refreshCatBarUI then pcall(_refreshCatBarUI) end
				if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end)
		end
		ScreenGui.Destroying:Once(function()
			if moveMenu and moveMenu.Parent then moveMenu:Destroy() end
			for _, _old in ipairs(workspace:GetChildren()) do
				if _old.Name == "AtlasTokenESP" then pcall(_old.Destroy, _old) end
			end
		end)

		-- Slim Collapsible Tier Settings (logic-only, zero ESP settings)
		local edToggleBtn = instanceNew("TextButton")
		edToggleBtn.Size = UDim2.new(1, -4, 0, 26)
		edToggleBtn.BackgroundColor3 = _uiCard
		edToggleBtn.BorderSizePixel = 0
		edToggleBtn.Font = Enum.Font.GothamBold
		edToggleBtn.TextSize = 10.5
		edToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
		edToggleBtn.TextColor3 = _uiText
		edToggleBtn.Text = "   Tier Settings: P3 Max"
		edToggleBtn.Parent = tespFolder.Box
		local etc = instanceNew("UICorner") etc.CornerRadius = UDim.new(0, 5) etc.Parent = edToggleBtn
		local ets = instanceNew("UIStroke") ets.Thickness = 1 ets.Transparency = 0.68 ets.Color = _uiLine ets.Parent = edToggleBtn
		local edToggleSym = instanceNew("TextLabel")
		edToggleSym.Size = UDim2.fromOffset(22, 26)
		edToggleSym.Position = UDim2.new(1, -24, 0, 0)
		edToggleSym.BackgroundTransparency = 1
		edToggleSym.Font = Enum.Font.GothamBold
		edToggleSym.TextSize = 13
		edToggleSym.TextColor3 = _uiMuted
		edToggleSym.Text = "+"
		edToggleSym.Parent = edToggleBtn

		local edHolder = instanceNew("Frame")
		edHolder.Visible = false
		edHolder.Size = UDim2.new(1, -4, 0, 0)
		edHolder.AutomaticSize = Enum.AutomaticSize.Y
		edHolder.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
		edHolder.BorderSizePixel = 0
		edHolder.Parent = tespFolder.Box
		local ehc = instanceNew("UICorner") ehc.CornerRadius = UDim.new(0, 6) ehc.Parent = edHolder
		local ehs = instanceNew("UIStroke") ehs.Thickness = 1 ehs.Transparency = 0.72 ehs.Color = _uiLine ehs.Parent = edHolder
		local ehPad = instanceNew("UIPadding")
		ehPad.PaddingTop = UDim.new(0, 6); ehPad.PaddingBottom = UDim.new(0, 10)
		ehPad.PaddingLeft = UDim.new(0, 6); ehPad.PaddingRight = UDim.new(0, 6)
		ehPad.Parent = edHolder
		local ehLay = instanceNew("UIListLayout")
		ehLay.Padding = UDim.new(0, 4)
		ehLay.HorizontalAlignment = Enum.HorizontalAlignment.Center
		ehLay.Parent = edHolder
		local edBox = {Box = edHolder}
		local _edOpen = false
		edToggleBtn.MouseButton1Click:Connect(function()
			_edOpen = not _edOpen
			edHolder.Visible = _edOpen
			local cn = tespCfg.selectedCat or "Special"
			edToggleBtn.Text = "   Tier Settings: " .. (catShort[cn] or cn)
			edToggleSym.Text = _edOpen and "-" or "+"
			if t5.RefreshFolder then pcall(t5.RefreshFolder, tespFolder) end
		end)

		local _syncingEditor = false
		local _catEd = {}
		local function _curProf() return _ensureCatProfile(tespCfg.selectedCat or "Special") end
		_catEd.enabled = v3818("Tier Enabled", edBox, function(val)
			if _syncingEditor then return end
			local p = _curProf(); p.enabled = (val == true)
			tespCfg.categories[tespCfg.selectedCat] = p.enabled
			if _refreshCatBarUI then pcall(_refreshCatBarUI) end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end)
		_catEd.maxDist = v3821("Max Pickup Distance (P2)", edBox, function(val)
			if _syncingEditor then return end; _curProf().maxDist = tonumber(val) or 220
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, 40, 350, nil, nil, {Left = true, Res = 5})
		local resetBtn = instanceNew("TextButton")
		resetBtn.Size = UDim2.new(1, -4, 0, 24)
		resetBtn.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
		resetBtn.BorderSizePixel = 0
		resetBtn.Font = Enum.Font.GothamBold
		resetBtn.TextSize = 10.5
		resetBtn.TextColor3 = Color3.fromRGB(220, 218, 238)
		resetBtn.Text = "Reset Tier Defaults"
		resetBtn.Parent = edHolder
		local rbc = instanceNew("UICorner") rbc.CornerRadius = UDim.new(0, 5) rbc.Parent = resetBtn
		local rbs = instanceNew("UIStroke") rbs.Thickness = 1 rbs.Transparency = 0.65 rbs.Color = _uiLine rbs.Parent = resetBtn
		resetBtn.MouseButton1Click:Connect(function()
			local cn = tespCfg.selectedCat or "Special"
			tespCfg.catProfiles[cn] = _copyTable(defaultCatProfiles[cn])
			tespCfg.categories[cn] = (tespCfg.catProfiles[cn].enabled ~= false)
			if _refreshCatBarUI then pcall(_refreshCatBarUI) end
			if _refreshCatEditorUI then pcall(_refreshCatEditorUI) end
			if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end)

		_refreshCatBarUI = function()
			local selCn = tespCfg.selectedCat or "Special"
			local tierTotals = {Special = 0, Prefer = 0, Ability = 0}
			for key, info in tokenCatalog do
				local rc = _resolveTokenCategory(key, info.cat)
				if _isTokenChecked(key) and tierTotals[rc] ~= nil then
					tierTotals[rc] += 1
				end
			end
			for cat, ref in _sumLbls do
				local act = (_selectedListFilter == cat)
				ref.btn.Text = string.format("%s: %d", ref.label, tierTotals[cat] or 0)
				ref.btn.BackgroundColor3 = act and ref.col:Lerp(Color3.fromRGB(21, 22, 23), 0.60) or ref.col:Lerp(Color3.fromRGB(21, 22, 23), 0.82)
			end
			for _, fn in ipairs(filterTabs) do
				local ref = _filtBtns[fn]
				if ref then
					local act = (_selectedListFilter == fn)
					if fn == "All" then
						ref.btn.BackgroundTransparency = act and 0 or 1
						ref.btn.BackgroundColor3 = act and _uiAccent or Color3.fromRGB(30, 30, 30)
						ref.btn.TextColor3 = act and Color3.fromRGB(246, 246, 255) or _uiMuted
						ref.stroke.Transparency = act and 0.45 or 1
						ref.btn.Text = "All"
					else
						local p = _ensureCatProfile(fn)
						local on = (p.enabled ~= false)
						local col = _getCatColor(fn)
						ref.btn.BackgroundTransparency = act and 0 or 1
						ref.btn.BackgroundColor3 = act and col:Lerp(Color3.fromRGB(22, 22, 30), 0.66) or Color3.fromRGB(30, 30, 30)
						ref.btn.TextColor3 = act and Color3.fromRGB(246, 246, 255) or (on and col or Color3.fromRGB(116, 114, 136))
						ref.stroke.Color = act and col or _uiLine
						ref.stroke.Transparency = act and 0.45 or 1
						ref.btn.Text = catShort[fn]
					end
				end
			end
			edToggleBtn.Text = "   Tier Settings: " .. (catShort[selCn] or selCn)
			edToggleSym.Text = _edOpen and "-" or "+"
		end

		_refreshCatEditorUI = function()
			local p = _curProf()
			_syncingEditor = true
			if _catEd.enabled then pcall(t5.ToggleSwitch, _catEd.enabled, p.enabled ~= false, true) end
			if _catEd.maxDist then pcall(t5.SetSlider, _catEd.maxDist, p.maxDist or 220, true) end
			_syncingEditor = false
		end

		local _subsectionOrder = {
			{key = "super",   title = "Super / Must-Have", color = Color3.fromRGB(244, 114, 128)},
			{key = "high",    title = "High Priority",     color = Color3.fromRGB(96, 214, 168)},
			{key = "loot",    title = "Common Loot",       color = Color3.fromRGB(240, 198, 96)},
			{key = "ability", title = "Ability",           color = Color3.fromRGB(134, 178, 252)},
		}
		local function _isCommonLootName(nameKey)
			local ln = _normKey(nameKey)
			if ln:find("mark") or ln:find("boost") or ln:find("bomb") or ln:find("focus")
				or ln:find("melody") or ln:find("haste") or ln:find("rage") or ln:find("inspire")
				or ln:find("precision") or ln:find("baby love") or ln:find("bear morph")
				or ln:find("token link") or ln:find("triangulate") or ln:find("inferno")
				or ln:find("flame") or ln:find("summon frog") or ln:find("balloon")
				or ln:find("haze") or ln:find("tornado") or ln:find("surprise party")
				or ln:find("festive gift") or ln:find("target") or ln:find("pulse") then
				return false
			end
			if ln:find("treat") or ln:find("sunflower") or ln:find("strawberry")
				or ln:find("blueberry") or ln:find("pineapple") or ln:find("coconut")
				or ln == "honey" or ln:find("sticker") or ln:find("beequip")
				or ln:find("egg") or ln:find("wax") or ln:find("dice")
				or ln:find("extract") or ln:find("oil") or ln:find("enzyme")
				or ln:find("glue") or ln:find("berry") or ln:find("gumdrop")
				or ln:find("ticket") or ln:find("stinger") or ln:find("jelly")
				or ln:find("charm") or ln:find("vial") or ln:find("pass")
				or ln:find("drive") or ln:find("bean") or ln:find("converter")
				or ln:find("snowflake") or ln:find("gingerbread") or ln:find("whirligig")
				or ln:find("honeysuckle") or ln:find("potion") or ln:find("drink")
				or ln:find("glitter") or ln:find("bell") or ln:find("petal")
				or ln:find("turpentine") or ln:find("smoothie") or ln:find("marshmallow")
				or ln:find("voucher") or ln:find("box%-o%-frogs") then
				return true
			end
			return false
		end
		local function _getTokenSubsection(it)
			if it.cat == "Special" then return "super" end
			if it.cat == "Prefer" then return "high" end
			if _isCommonLootName(it.name or it.key) then return "loot" end
			return "ability"
		end

		_rebuildTokenListUI = function()
			if _closeMoveMenu then _closeMoveMenu() end
			for _, ch in ipairs(tokScroll:GetChildren()) do
				if ch:IsA("Frame") or ch:IsA("TextLabel") or ch:IsA("TextButton") then ch:Destroy() end
			end
			table.clear(_currentFilteredKeys)
			local groups = {super = {}, high = {}, loot = {}, ability = {}}
			local totalCnt = 0
			local checkedCnt = 0
			for key, info in tokenCatalog do
				local resolvedCat = _resolveTokenCategory(key, info.cat)
				local checked = _isTokenChecked(key)
				local matchSearch = (_searchText == "") or (string.find(key, _searchText, 1, true) ~= nil)
				local matchFilt = (_selectedListFilter == "All") or (_selectedListFilter == resolvedCat)
				if matchSearch and matchFilt then
					table.insert(_currentFilteredKeys, key)
					totalCnt += 1
					if checked then checkedCnt += 1 end
					local entry = {
						key = key, name = info.name, icon = info.icon,
						cat = resolvedCat, checked = checked,
						prio = catPriority[resolvedCat] or 0,
					}
					table.insert(groups[_getTokenSubsection(entry)], entry)
				end
			end
			countLbl.Text = string.format("%d / %d enabled", checkedCnt, totalCnt)
			if totalCnt == 0 then
				local empty = instanceNew("TextLabel")
				empty.Size = UDim2.new(1, -8, 0, 28)
				empty.BackgroundTransparency = 1
				empty.Font = Enum.Font.Gotham
				empty.TextSize = 11
				empty.TextColor3 = _uiMuted
				empty.Text = "No matching tokens"
				empty.Parent = tokScroll
				return
			end
			local rowsBudget = 200
			local isSearching = (_searchText ~= "")
			for _, sec in ipairs(_subsectionOrder) do
				local list = groups[sec.key]
				if list and #list > 0 then
					table.sort(list, function(a, b) return a.name < b.name end)
					local secChecked = 0
					for _, e in ipairs(list) do
						if e.checked then secChecked += 1 end
					end
					local isCollapsed = (not isSearching) and (_secCollapsed[sec.key] == true)

					local secHdr = instanceNew("TextButton")
					secHdr.Size = UDim2.new(1, -4, 0, 22)
					secHdr.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
					secHdr.BorderSizePixel = 0
					secHdr.AutoButtonColor = false
					secHdr.Text = ""
					secHdr.Parent = tokScroll
					local shc = instanceNew("UICorner") shc.CornerRadius = UDim.new(0, 4) shc.Parent = secHdr
					local shDiv = instanceNew("Frame")
					shDiv.Size = UDim2.new(1, -12, 0, 1)
					shDiv.Position = UDim2.new(0, 6, 1, -1)
					shDiv.BackgroundColor3 = sec.color
					shDiv.BackgroundTransparency = 0.72
					shDiv.BorderSizePixel = 0
					shDiv.Parent = secHdr

					local shTitle = instanceNew("TextLabel")
					shTitle.Size = UDim2.new(1, -68, 1, 0)
					shTitle.Position = UDim2.fromOffset(8, 0)
					shTitle.BackgroundTransparency = 1
					shTitle.Font = Enum.Font.GothamBold
					shTitle.TextSize = 10
					shTitle.TextXAlignment = Enum.TextXAlignment.Left
					shTitle.TextColor3 = sec.color
					shTitle.Text = string.upper(sec.title)
					shTitle.Parent = secHdr

					local shCnt = instanceNew("TextLabel")
					shCnt.Size = UDim2.fromOffset(44, 22)
					shCnt.Position = UDim2.new(1, -62, 0, 0)
					shCnt.BackgroundTransparency = 1
					shCnt.Font = Enum.Font.GothamMedium
					shCnt.TextSize = 9.5
					shCnt.TextXAlignment = Enum.TextXAlignment.Right
					shCnt.TextColor3 = _uiMuted
					shCnt.Text = string.format("%d/%d", secChecked, #list)
					shCnt.Parent = secHdr

					local shSym = instanceNew("TextLabel")
					shSym.Size = UDim2.fromOffset(16, 22)
					shSym.Position = UDim2.new(1, -18, 0, 0)
					shSym.BackgroundTransparency = 1
					shSym.Font = Enum.Font.GothamBold
					shSym.TextSize = 11
					shSym.TextColor3 = _uiMuted
					shSym.Text = isCollapsed and "+" or "-"
					shSym.Parent = secHdr

					secHdr.MouseButton1Click:Connect(function()
						_secCollapsed[sec.key] = not _secCollapsed[sec.key]
						if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
					end)

					if not isCollapsed then
						for i = 1, #list do
							if rowsBudget <= 0 then break end
							rowsBudget -= 1
							local it = list[i]
							local col = _getCatColor(it.cat)
							local row = instanceNew("Frame")
							row.Size = UDim2.new(1, -4, 0, 28)
							row.BackgroundColor3 = it.checked and _uiCard or _uiCardDim
							row.BorderSizePixel = 0
							row.Parent = tokScroll
							local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 5) rc.Parent = row
							local rStroke = instanceNew("UIStroke")
							rStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							rStroke.Thickness = 1
							rStroke.Transparency = it.checked and 0.84 or 0.92
							rStroke.Color = _uiLine
							rStroke.Parent = row

							local chk = instanceNew("TextButton")
							chk.Size = UDim2.fromOffset(16, 16)
							chk.Position = UDim2.new(0, 6, 0.5, -8)
							chk.BackgroundColor3 = it.checked and _uiAccent or Color3.fromRGB(34, 34, 46)
							chk.BorderSizePixel = 0
							chk.Font = Enum.Font.GothamBold
							chk.TextSize = 10
							chk.TextColor3 = Color3.fromRGB(237, 237, 237)
							chk.Text = it.checked and "✓" or ""
							chk.Parent = row
							local cc = instanceNew("UICorner") cc.CornerRadius = UDim.new(0, 4) cc.Parent = chk

							local icoRing = instanceNew("Frame")
							icoRing.Size = UDim2.fromOffset(20, 20)
							icoRing.Position = UDim2.new(0, 27, 0.5, -10)
							icoRing.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
							icoRing.BorderSizePixel = 0
							icoRing.Parent = row
							local irc = instanceNew("UICorner") irc.CornerRadius = UDim.new(0, 4) irc.Parent = icoRing
							local irs = instanceNew("UIStroke")
							irs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							irs.Thickness = 1
							irs.Transparency = it.checked and 0.78 or 0.9
							irs.Color = _uiLine
							irs.Parent = icoRing
							if it.icon and it.icon ~= "" then
								local isLightIco = (it.key == "focus")
								local ico = instanceNew("ImageLabel")
								ico.Size = UDim2.new(1, -2, 1, -2)
								ico.Position = UDim2.fromOffset(1, 1)
								ico.BackgroundColor3 = isLightIco and Color3.fromRGB(228, 224, 220) or Color3.fromRGB(21, 22, 23)
								ico.BackgroundTransparency = isLightIco and 0.08 or 1
								ico.BorderSizePixel = 0
								ico.ScaleType = Enum.ScaleType.Fit
								ico.Image = it.icon
								ico.ImageTransparency = it.checked and 0 or 0.45
								ico.Parent = icoRing
								local ic = instanceNew("UICorner") ic.CornerRadius = UDim.new(0, 3) ic.Parent = ico
							else
								local mLbl = instanceNew("TextLabel")
								mLbl.Size = UDim2.fromScale(1, 1)
								mLbl.BackgroundTransparency = 1
								mLbl.Font = Enum.Font.GothamBold
								mLbl.TextSize = 8
								mLbl.TextColor3 = col:Lerp(_uiText, 0.25)
								mLbl.Text = string.upper((it.name or "?"):sub(1, 2))
								mLbl.Parent = icoRing
							end

							local nmLbl = instanceNew("TextButton")
							nmLbl.Size = UDim2.new(1, -104, 1, 0)
							nmLbl.Position = UDim2.fromOffset(54, 0)
							nmLbl.BackgroundTransparency = 1
							nmLbl.Font = Enum.Font.GothamMedium
							nmLbl.TextSize = 11
							nmLbl.TextXAlignment = Enum.TextXAlignment.Left
							nmLbl.TextTruncate = Enum.TextTruncate.AtEnd
							nmLbl.TextColor3 = it.checked and _uiText or Color3.fromRGB(132, 130, 154)
							nmLbl.Text = it.name
							nmLbl.Parent = row

							local moveBtn = instanceNew("TextButton")
							moveBtn.Size = UDim2.fromOffset(42, 18)
							moveBtn.Position = UDim2.new(1, -47, 0.5, -9)
							moveBtn.BackgroundColor3 = col:Lerp(Color3.fromRGB(21, 22, 23), 0.72)
							moveBtn.BorderSizePixel = 0
							moveBtn.Font = Enum.Font.GothamBold
							moveBtn.TextSize = 9.5
							moveBtn.TextColor3 = col:Lerp(Color3.new(1, 1, 1), 0.30)
							moveBtn.Text = (catBadge[it.cat] or "P1") .. " v"
							moveBtn.Parent = row
							local cbc = instanceNew("UICorner") cbc.CornerRadius = UDim.new(0, 4) cbc.Parent = moveBtn
							local cbs = instanceNew("UIStroke")
							cbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							cbs.Thickness = 1
							cbs.Transparency = 0.55
							cbs.Color = col
							cbs.Parent = moveBtn

							row.MouseEnter:Connect(function()
								row.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
							end)
							row.MouseLeave:Connect(function()
								row.BackgroundColor3 = it.checked and _uiCard or _uiCardDim
							end)

							local function _toggleThis()
								local nextState = not _isTokenChecked(it.key)
								tespCfg.tokenEnabled[it.key] = nextState
								if nextState and tespCfg.tokenRules[it.key] == "hide" then tespCfg.tokenRules[it.key] = nil end
								local delta = (nextState and 1 or -1)
								it.checked = nextState
								checkedCnt = math.max(0, checkedCnt + delta)
								secChecked = math.max(0, secChecked + delta)
								countLbl.Text = string.format("%d / %d enabled", checkedCnt, totalCnt)
								shCnt.Text = string.format("%d/%d", secChecked, #list)
								chk.BackgroundColor3 = nextState and _uiAccent or Color3.fromRGB(34, 34, 46)
								chk.Text = nextState and "✓" or ""
								nmLbl.TextColor3 = nextState and _uiText or Color3.fromRGB(132, 130, 154)
								row.BackgroundColor3 = nextState and _uiCard or _uiCardDim
								rStroke.Transparency = nextState and 0.84 or 0.92
								irs.Transparency = nextState and 0.78 or 0.9
								if _refreshCatBarUI then pcall(_refreshCatBarUI) end
								if _G.AtlasSavePreset then _G.AtlasSavePreset() end
							end
							chk.MouseButton1Click:Connect(_toggleThis)
							nmLbl.MouseButton1Click:Connect(_toggleThis)
							moveBtn.MouseButton1Click:Connect(function()
								if moveMenu.Visible and _moveTarget and _moveTarget.key == it.key then
									_closeMoveMenu(); return
								end
								_moveTarget = {key = it.key, it = it, btn = moveBtn}
								local _ms = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(moveMenu.Parent or ScreenGui)) or 1
								local ap = moveBtn.AbsolutePosition
								local sgSz = ScreenGui.AbsoluteSize / _ms
								local mw = moveMenu.Size.X.Offset
								local mh = moveMenu.Size.Y.Offset
								local mx = math.clamp((ap.X / _ms) - (mw - moveBtn.AbsoluteSize.X / _ms), 6, math.max(6, sgSz.X - mw - 6))
								local my = math.clamp((ap.Y / _ms) + (moveBtn.AbsoluteSize.Y / _ms) + 2, 6, math.max(6, sgSz.Y - mh - 6))
								moveMenu.Position = UDim2.fromOffset(mx, my)
								moveMenu.Visible = true
							end)
						end
					end
				end
			end
		end

		local _espSearchConn = searchBox:GetPropertyChangedSignal("Text"):Connect(function()
			searchClear.Visible = (searchBox.Text ~= "")
			_searchText = _normKey(searchBox.Text)
			if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
		end)
		searchBox.Destroying:Once(function()
			if _espSearchConn then pcall(_espSearchConn.Disconnect, _espSearchConn); _espSearchConn = nil end
		end)

		_G.AtlasSyncTokenEspUI = function()
			for _, cn in ipairs(espCats) do _ensureCatProfile(cn) end
			if _paintSfTok then _paintSfTok() end
			if _refreshCatBarUI then pcall(_refreshCatBarUI) end
			if _refreshCatEditorUI then pcall(_refreshCatEditorUI) end
			if _rebuildTokenListUI then pcall(_rebuildTokenListUI) end
		end
		_refreshCatBarUI()
		_refreshCatEditorUI()
		_rebuildTokenListUI()

		-- Cleanup any legacy AtlasTokenESP folder in workspace
		for _, _old in ipairs(workspace:GetChildren()) do
			if _old.Name == "AtlasTokenESP" then pcall(_old.Destroy, _old) end
		end

		-- === PHANTOM TOKEN EXPIRY & CLEANUP (ESP-FREE) ===
		local _collectedTreasurePos = {}
		local _colTrPosN = 0
		local _cachedClaimedSet = {}
		local _cachedClaimedN = 0
		local _cachedClaimedAt = -999
		local function _treasurePosKey(pos)
			local bx = math.floor(pos.X / 4 + 0.5)
			local by = math.floor(pos.Y / 5 + 0.5)
			local bz = math.floor(pos.Z / 4 + 0.5)
			return ((bx + 1024) * 2048 + (by + 1024)) * 2048 + (bz + 1024)
		end
		local function _markTreasureCollected(tid, pos)
			if pos and typeof(pos) == "Vector3" then
				local pk = _treasurePosKey(pos)
				if not _collectedTreasurePos[pk] then
					if _colTrPosN >= 512 then
						table.clear(_collectedTreasurePos)
						_colTrPosN = 0
					end
					_collectedTreasurePos[pk] = true
					_colTrPosN += 1
				end
			end
			if tid ~= nil then
				if _cachedClaimedN >= 512 then
					table.clear(_cachedClaimedSet)
					_cachedClaimedN = 0
				end
				if not _cachedClaimedSet[tid] then _cachedClaimedSet[tid] = true; _cachedClaimedN += 1 end
				local ts = tostring(tid)
				if not _cachedClaimedSet[ts] then _cachedClaimedSet[ts] = true; _cachedClaimedN += 1 end
			end
			local colF = workspace:FindFirstChild("Collectibles")
			if colF and pos and typeof(pos) == "Vector3" then
				for _, ch in ipairs(colF:GetChildren()) do
					if ch:IsA("BasePart") then
						local dp = ch.Position - pos
						if (dp.X * dp.X + dp.Z * dp.Z) <= 25 and math.abs(dp.Y) <= 7 then
							if _G._AtlasHideCollectedPart then
								_G._AtlasHideCollectedPart(ch)
							else
								_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
								_G._AtlasCollectedParts[ch] = true
								pcall(function() ch.Transparency = 1; ch.LocalTransparencyModifier = 1 end)
							end
						end
					end
				end
			end
		end
		_G._AtlasMarkTreasureCollected = _markTreasureCollected
		local function _getClaimedTreasuresSet(nowC)
			if (nowC - _cachedClaimedAt) < 1.2 then return _cachedClaimedSet end
			_cachedClaimedAt = nowC
			local s = {}
			pcall(function()
				local claimed = u60(ClientStatCache.Get, nil, "Treasures")
				if type(claimed) == "table" then
					for k, v in claimed do
						if type(v) == "number" or type(v) == "string" then
							s[v] = true; s[tostring(v)] = true
						elseif v == true then
							s[k] = true; s[tostring(k)] = true
						end
					end
				end
			end)
			local sN = 0
			for _ in s do sN += 1 end
			for k, v in _cachedClaimedSet do
				if v == true and not s[k] then
					if sN >= 512 then break end
					s[k] = true
					sN += 1
				end
			end
			_cachedClaimedSet = s
			_cachedClaimedN = sN
			return s
		end
		local function _isTreasurePosCollected(pos)
			if next(_collectedTreasurePos) == nil then return false end
			if not pos or typeof(pos) ~= "Vector3" then return false end
			local bx = math.floor(pos.X / 4 + 0.5) + 1024
			local by = math.floor(pos.Y / 5 + 0.5) + 1024
			local bz = math.floor(pos.Z / 4 + 0.5) + 1024
			local yTerm = by * 2048
			for dx = -1, 1 do
				local base = ((bx + dx) * 2048 + yTerm)
				for dz = -1, 1 do
					if _collectedTreasurePos[base + (bz + dz)] then
						return true
					end
				end
			end
			return false
		end
		local _espColRef = nil
		local function _getColFolder()
			if not _espColRef or not _espColRef.Parent then
				_espColRef = workspace:FindFirstChild("Collectibles")
			end
			return _espColRef
		end
		local function _findTreasureInfoAt(pos)
			if not pos or not t18 then return nil, false end
			local tid, nearKnownPoint = nil, false
			local tIds = t18.treasureIds
			if type(tIds) == "table" and next(tIds) ~= nil then
				local bestDSq = 36.0
				for kPos, id in tIds do
					if typeof(kPos) == "Vector3" then
						local dx, dz, dy = math.abs(kPos.X - pos.X), math.abs(kPos.Z - pos.Z), math.abs(kPos.Y - pos.Y)
						if dx <= 4.5 and dz <= 4.5 and dy <= 6.5 then
							local dSq = dx * dx + dz * dz
							if dSq <= bestDSq then bestDSq = dSq; tid = id end
						end
					end
				end
			end
			local pts = t18.treasurePoints
			if type(pts) == "table" then
				for _, pt in ipairs(pts) do
					if typeof(pt) == "Vector3" and math.abs(pt.X - pos.X) <= 4.5 and math.abs(pt.Z - pos.Z) <= 4.5 and math.abs(pt.Y - pos.Y) <= 6.5 then
						nearKnownPoint = true; break
					end
				end
			end
			return tid, nearKnownPoint
		end
		local function _isVecValid(v)
			if typeof(v) ~= "Vector3" then return false end
			return v.X == v.X and v.Y == v.Y and v.Z == v.Z
				and math.abs(v.X) < 1e5 and math.abs(v.Y) < 1e5 and math.abs(v.Z) < 1e5
		end
		local TOK_TRANSP_DROP = 0.85
		local TOK_TRANSP_FADE = 0.20
		local _tokLife = setmetatable({}, {__mode = "k"})
		_G._AtlasIsTokenExpired = function(part)
			local rec = part and _tokLife[part]
			return rec ~= nil and rec.expired == true
		end
		local function _matchServerTokLife(part, rec, aid, nowC)
			if not (rec and not rec.expired and t18 and type(t18._tokServerLife) == "table") then return end
			if rec.serverMatched or next(t18._tokServerLife) == nil then return end
			if rec.lastMatchTry and (nowC - rec.lastMatchTry) < 0.35 then return end
			if (nowC - rec.seenAt) > 4.0 then return end
			rec.lastMatchTry = nowC
			if (not aid or aid == "") and _extractTokenMedia then
				local _, extAid = _extractTokenMedia(part)
				if extAid and extAid ~= "" then aid = extAid end
			end
			local hasAid = (aid ~= nil and aid ~= "")
			local pp = part.Position
			local bestRec, bestScore = nil, math.huge
			for _, sv in t18._tokServerLife do
				if type(sv) == "table" and sv.claimed == nil and sv.pos and sv.exp and sv.exp > (nowC - 0.5) then
					local dy = math.abs(sv.pos.Y - pp.Y)
					if dy <= 8.5 then
						local dx = sv.pos.X - pp.X
						local dz = sv.pos.Z - pp.Z
						local dSq = dx * dx + dz * dz
						local ageDiff = math.abs((sv.born or nowC) - rec.seenAt)
						local svHasAid = (sv.aid ~= nil and sv.aid ~= "")
						local iconMatch = (hasAid and svHasAid and sv.aid == aid)
						local iconCompatible = (not hasAid or not svHasAid or iconMatch)
						if (iconMatch and dSq <= 25.0 and ageDiff <= 2.2) or (iconCompatible and not iconMatch and dSq <= 4.0 and ageDiff <= 0.8) then
							local sc = dSq + ageDiff * 4.0 - (iconMatch and 8.0 or 0)
							if sc < bestScore then
								bestScore = sc
								bestRec = sv
							end
						end
					end
				end
			end
			if bestRec then
				bestRec.claimed = part
				rec.serverMatched = true
				rec.serverId = bestRec.id
				rec.born = bestRec.born
				rec.ttl = bestRec.dur
				rec.exp = bestRec.exp
			end
		end
		local function _updateTokLife(part, nowC, isSpecial, isSf, aid)
			if not part or not part:IsA("BasePart") then return 0, nil, false, 1, false end
			local tr = tonumber(part.Transparency) or 0
			local ltr = tonumber(part.LocalTransparencyModifier) or 0
			local effTr = math.max(tr, ltr)
			local rec = _tokLife[part]
			local fallbackTtl = isSf and 12.0 or (isSpecial and 30.0 or 15.0)
			if not rec then
				local initFading = (effTr >= TOK_TRANSP_FADE)
				rec = {
					born = nowC, seenAt = nowC, minTr = effTr, ttl = fallbackTtl,
					exp = nil, fadeStart = initFading and nowC or nil, hardAt = (effTr >= TOK_TRANSP_DROP) and nowC or nil,
					sustainedHighAt = (effTr >= 0.50) and nowC or nil,
					blinkCount = initFading and 1 or 0, wasFaded = initFading,
					serverMatched = false, lastMatchTry = nil, expired = false
				}
				_tokLife[part] = rec
			else
				if effTr < rec.minTr then rec.minTr = effTr end
				if effTr >= TOK_TRANSP_FADE or (effTr - rec.minTr) >= 0.14 then
					if not rec.fadeStart then rec.fadeStart = nowC end
					if not rec.wasFaded then
						rec.wasFaded = true
						rec.blinkCount = (rec.blinkCount or 0) + 1
					end
				elseif effTr < 0.15 then
					rec.wasFaded = false
				end
				if effTr >= 0.50 then
					if not rec.sustainedHighAt then rec.sustainedHighAt = nowC end
				elseif effTr < 0.44 then
					rec.sustainedHighAt = nil
				end
				if effTr >= TOK_TRANSP_DROP then
					if not rec.hardAt then rec.hardAt = nowC end
				else
					rec.hardAt = nil
				end
			end
			if not isSf then
				_matchServerTokLife(part, rec, aid, nowC)
			end
			local isFading = (rec.fadeStart ~= nil) or effTr >= TOK_TRANSP_FADE
			local estRem
			local hasExact = false
			if effTr >= TOK_TRANSP_DROP then
				rec.expired = true
				estRem = 0
			elseif rec.serverMatched and rec.exp then
				estRem = math.max(0, rec.exp - nowC)
				hasExact = true
				if nowC >= (rec.exp + 0.04) or (nowC >= (rec.exp - 0.18) and effTr >= 0.48) then
					rec.expired = true
				end
			elseif rec.fadeStart then
				local fadeWin = ((rec.blinkCount or 0) >= 3) and 1.4 or 1.8
				estRem = math.max(0, fadeWin - (nowC - rec.fadeStart))
				if (rec.sustainedHighAt and (nowC - rec.sustainedHighAt) >= 0.35) or ((nowC - rec.fadeStart) >= 2.1 and effTr >= 0.30) then
					rec.expired = true
				end
			else
				estRem = math.max(0, rec.ttl - (nowC - rec.seenAt))
				if (nowC - rec.seenAt) >= (rec.ttl + 0.4) then
					rec.expired = true
				end
			end
			local denom = hasExact and math.max(0.1, rec.ttl) or (isFading and 1.8 or math.max(0.1, rec.ttl))
			local pct = math.clamp(estRem / denom, 0, 1)
			return estRem, rec, isFading, pct, hasExact
		end
		_G._AtlasEstimateTokenLife = function(part, nowC, isSpecial)
			if not part or not part:IsA("BasePart") or not part.Parent then return 0, true, 0, true, true end
			nowC = nowC or os.clock()
			local estRem, rec, isFading, pct, hasExact = _updateTokLife(part, nowC, isSpecial == true, false, nil)
			if rec and rec.expired then return 0, true, 0, hasExact, true end
			return estRem, isFading, pct, hasExact, false
		end
		_G._AtlasCanReachToken = function(part, myPos, nowC, walkSpeed, isSpecial, extraMargin)
			if not part or not part:IsA("BasePart") or not part.Parent then return false end
			if _G._AtlasCollectedParts and _G._AtlasCollectedParts[part] then return false end
			local tr = tonumber(part.Transparency) or 0
			local ltr = tonumber(part.LocalTransparencyModifier) or 0
			if tr >= TOK_TRANSP_DROP or ltr >= TOK_TRANSP_DROP then return false end
			nowC = nowC or os.clock()
			local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
			local estRem, rec, isFading, _, hasExact = _updateTokLife(part, nowC, isSpecial == true, false, nil)
			if rec and rec.expired then return false end
			if not myPos then return estRem > (0.14 + pingS * 1.0) end
			local tp = part.Position
			local dx, dy, dz = tp.X - myPos.X, tp.Y - myPos.Y, tp.Z - myPos.Z
			local hd = math.sqrt(dx * dx + dz * dz)
			if hd <= 6.5 and math.abs(dy) <= 6.0 then return estRem > math.max(0.05, pingS * 0.6) end
			if estRem <= (0.10 + pingS * 0.85) then return false end
			local ws = tonumber(walkSpeed) or (Humanoid and Humanoid.WalkSpeed) or 28
			if ws < 12 then ws = 12 end
			local effSpd = ws
			if hd >= 52 and dy <= 3.5 and t12 and t12.vars and t12.vars.gliderspeed ~= false then
				local gSpd = math.clamp((t18 and t18._gliderSpeedEst) or math.max(ws * 1.35, 52), ws, math.max(ws, 130))
				effSpd = ws * 0.35 + gSpd * 0.65
			end
			local climbPen = dy > 2.5 and (dy / 18) or 0
			local turnBias = 0
			if HumanoidRootPart and hd > 4.0 then
				local okMv, mv = pcall(function() return HumanoidRootPart.AssemblyLinearVelocity end)
				if okMv and typeof(mv) == "Vector3" then
					local hSpd = math.sqrt(mv.X * mv.X + mv.Z * mv.Z)
					if hSpd > 8 then
						local dot = (dx * mv.X + dz * mv.Z) / (hd * hSpd)
						-- Slight penalty when reversing direction, small bonus when already moving toward token
						turnBias = -math.clamp(dot, -1, 1) * 0.08
					end
				end
			end
			local margin = math.max(0.04, (extraMargin or 0.10) + pingS * 1.1 + turnBias)
			local travelTime = (hd / effSpd) + climbPen + margin
			if isFading or hasExact or (rec and (nowC - rec.seenAt) >= 0.5) then
				return estRem >= travelTime
			end
			return true
		end

		_G._AtlasTokenEspRemoveAt = function(pos, srvId)
			local removed = 0
			local colF = _getColFolder()
			if not colF then return 0 end
			local collected = _G._AtlasCollectedParts
			local hasPos = pos and typeof(pos) == "Vector3"
			for _, sp in ipairs(colF:GetChildren()) do
				if (not collected or not collected[sp]) and sp:IsA("BasePart") then
					local hitSrv = false
					local hit = false
					if srvId ~= nil then
						local rec = _tokLife[sp]
						if rec and rec.serverId == srvId then
							hit = true
							hitSrv = true
						end
					end
					if not hit and hasPos then
						local ep = sp.Position
						local dx, dy, dz = ep.X - pos.X, ep.Y - pos.Y, ep.Z - pos.Z
						if (dx * dx + dz * dz) <= 10.5 and math.abs(dy) <= 5.5 then
							hit = true
						end
					end
					if hit then
						if not collected then
							collected = setmetatable({}, {__mode = "k"})
							_G._AtlasCollectedParts = collected
						end
						collected[sp] = true
						local rec = _tokLife[sp]
						if rec then rec.expired = true end
						if _G._AtlasHideCollectedPart then
							_G._AtlasHideCollectedPart(sp)
						else
							pcall(function() sp.Transparency = 1; sp.LocalTransparencyModifier = 1 end)
						end
						removed += 1
						if hitSrv then break end
					end
				end
			end
			return removed
		end
		_G._AtlasTokenEspPrune = function()
			return 0
		end
		local _ghostEmptySince = setmetatable({}, {__mode = "k"})
		local _lastBoundColFolder = nil
		local function _bindColFolderRemoved(colFolder)
			if not colFolder or colFolder == _lastBoundColFolder then return end
			_lastBoundColFolder = colFolder
			pcall(function()
				t10:Add("tokenEspChildRem", colFolder.ChildRemoved:Connect(function(child)
					if _tokLife[child] then _tokLife[child] = nil end
					_ghostEmptySince[child] = nil
				end))
			end)
		end
		local _lastCleanDeadAt = 0
		_G._AtlasCleanDeadTokens = function(nowC, force)
			nowC = nowC or os.clock()
			if not force and (nowC - _lastCleanDeadAt) < 1.5 then
				return 0, 0, 0
			end
			_lastCleanDeadAt = nowC
			local renderRemoved, cacheRemoved = 0, 0
			local colFolder = _getColFolder()
			if colFolder then _bindColFolderRemoved(colFolder) end
			local hasTreasure = t18 and ((type(t18.treasureIds) == "table" and next(t18.treasureIds) ~= nil) or (type(t18.treasurePoints) == "table" and #t18.treasurePoints > 0))
			local hasClaimedPos = next(_collectedTreasurePos) ~= nil
			local claimedSet = (hasTreasure or next(_cachedClaimedSet) ~= nil) and _getClaimedTreasuresSet(nowC) or _cachedClaimedSet
			local collected = _G._AtlasCollectedParts
			local isUnderMap = _G._AtlasIsTokenUnderMap
			if colFolder then
				for _, part in ipairs(colFolder:GetChildren()) do
					if part:IsA("BasePart") then
						local dead = false
						local tr = tonumber(part.Transparency) or 0
						local ltr = tonumber(part.LocalTransparencyModifier) or 0
						local sz = part.Size
						local rec = _tokLife[part]
						local pos = part.Position
						local alreadyCollected = (collected and collected[part]) == true
						local isFadingOut = (tr >= TOK_TRANSP_DROP or ltr >= TOK_TRANSP_DROP)
						if alreadyCollected or not _isVecValid(pos) or (isUnderMap and isUnderMap(pos)) or (sz.X * sz.X + sz.Y * sz.Y + sz.Z * sz.Z) < 0.0025 then
							dead = true
						elseif isFadingOut then
							if not rec then
								rec = {
									born = nowC, seenAt = nowC, minTr = math.max(tr, ltr), ttl = 15.0,
									exp = nil, fadeStart = nowC, hardAt = nowC, sustainedHighAt = nowC,
									blinkCount = 1, wasFaded = true, serverMatched = false, lastMatchTry = nil, expired = true
								}
								_tokLife[part] = rec
							else
								rec.expired = true
								if not rec.hardAt then rec.hardAt = nowC end
							end
							-- Only force-destroy fading parts on manual clean or if stuck fading >= 1.2s (let BSS remove normal fades natively)
							if force == true or (nowC - rec.hardAt) >= 1.2 then
								dead = true
							end
						elseif rec and rec.expired == true then
							if force == true or (rec.exp and (nowC - rec.exp) >= 1.2) or (rec.hardAt and (nowC - rec.hardAt) >= 1.2) then
								dead = true
							end
						else
							local trDead = false
							if hasTreasure then
								local tid = _findTreasureInfoAt(pos)
								if tid ~= nil and (claimedSet[tid] == true or claimedSet[tostring(tid)] == true) then
									trDead = true
								end
							end
							if not trDead and hasClaimedPos and _isTreasurePosCollected(pos) then
								trDead = true
							end
							if trDead then
								dead = true
							else
								local t, id = _extractTokenMedia(part)
								local hasVisual = (t ~= "" or id ~= "") or (part:FindFirstChild("Sparkles") ~= nil)
									or (part:GetAttribute("Sticker") ~= nil) or (part:GetAttribute("Rainbow") == true) or (part:GetAttribute("Beequip") ~= nil)
								if hasVisual then
									_ghostEmptySince[part] = nil
									if not rec or not rec.serverMatched or (nowC - rec.seenAt) >= 0.5 then
										_updateTokLife(part, nowC, part:GetAttribute("Sticker") ~= nil or part:GetAttribute("Beequip") ~= nil, false, id)
									end
								else
									local first = _ghostEmptySince[part]
									if not first then _ghostEmptySince[part] = nowC
									elseif (nowC - first) >= 0.9 then dead = true end
								end
							end
						end
						if dead then
							_ghostEmptySince[part] = nil
							if not collected then
								collected = setmetatable({}, {__mode = "k"})
								_G._AtlasCollectedParts = collected
							end
							collected[part] = true
							if _tokLife[part] then _tokLife[part].expired = true end
							local okD = false
							if _G._AtlasHideCollectedPart then
								okD = _G._AtlasHideCollectedPart(part)
							else
								okD = pcall(function() part.Transparency = 1; part.LocalTransparencyModifier = 1 end)
							end
							if okD then renderRemoved += 1 end
						end
					end
				end
			end
			if _G._AtlasPruneInvalidTokens then
				local okC, cntC = pcall(_G._AtlasPruneInvalidTokens, nowC, force == true, true)
				if okC and type(cntC) == "number" then cacheRemoved = cntC end
			end
			return renderRemoved, 0, cacheRemoved
		end

		-- === 3-PRIORITY AUTO-COLLECT ENGINE (P3 Reset All -> Collect -> Resume, P2 InView/Reachable, P1 Nearby/Parallel) ===
		local _prioSkip = setmetatable({}, {__mode = "k"})
		local _prioBusy = false
		local _prioTick = 0
		local _cleanAutoTick = 0
		local _p1LastNudgeAt = 0
		local _activeSubCtx = nil

		local _tierMatchCache = setmetatable({}, {__mode = "k"})
		local function _matchCollectibleTier(part)
			if not (part and part.Parent and part:IsA("BasePart")) then return nil end
			if (tonumber(part.Transparency) or 0) >= 0.55 then return nil end
			if (tonumber(part.LocalTransparencyModifier) or 0) >= 0.55 then return nil end
			if _G._AtlasCollectedParts and _G._AtlasCollectedParts[part] then return nil end
			if _G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(part) then return nil end
			local pPos = part.Position
			if not _isVecValid(pPos) then return nil end
			local nowM = os.clock()
			local hasTr = t18 and ((type(t18.treasureIds) == "table" and next(t18.treasureIds) ~= nil) or (type(t18.treasurePoints) == "table" and #t18.treasurePoints > 0))
			if hasTr then
				local tid, nearPt = _findTreasureInfoAt(pPos)
				if tid ~= nil or nearPt == true then
					local cSet = _getClaimedTreasuresSet(nowM)
					if (tid ~= nil and (cSet[tid] == true or cSet[tostring(tid)] == true)) or _isTreasurePosCollected(pPos) then
						if _G._AtlasHideCollectedPart then
							_G._AtlasHideCollectedPart(part)
						else
							_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
							_G._AtlasCollectedParts[part] = true
							pcall(function() part.Transparency = 1; part.LocalTransparencyModifier = 1 end)
						end
						return nil
					end
					return nil
				end
			end
			local cHit = _tierMatchCache[part]
			if cHit and nowM < cHit[2] then
				return cHit[1] or nil
			end
			local tex, aid = _extractTokenMedia(part)
			local res = nil
			if _isStickerPartDirect(part, aid, tex) then
				if _isTokenChecked("stickers") then
					if _isLeafStickerPart(part, aid, tex, nil) and _isLeafStickerP1Default() then
						if not _shouldIgnoreLeafStickerP3() then
							local leafTex = (aid ~= "" and ("rbxassetid://" .. aid)) or tex
							if not leafTex or leafTex == "" then leafTex = "rbxassetid://15618107558" end
							res = {key = "leaf_sticker", name = "Leaf Sticker", icon = leafTex, cat = "Ability", tier = 1}
						end
					else
						local cat = _resolveTokenCategory("stickers", "Special")
						if not (cat == "Special" and _shouldIgnoreLeafStickerP3() and _isLeafStickerPart(part, aid, tex, nil)) then
							local info = tokenCatalog["stickers"]
							res = {key = "stickers", name = "Stickers", icon = (info and info.icon ~= "") and info.icon or (aid ~= "" and ("rbxassetid://" .. aid) or "rbxassetid://15742519363"), cat = cat, tier = (cat == "Special" and 3) or (cat == "Prefer" and 2) or 1}
						end
					end
				end
			elseif part:GetAttribute("Beequip") ~= nil then
				if _isTokenChecked("beequips") then
					local cat = _resolveTokenCategory("beequips", "Special")
					local info = tokenCatalog["beequips"]
					res = {key = "beequips", name = "Beequips", icon = info and info.icon or "", cat = cat, tier = (cat == "Special" and 3) or (cat == "Prefer" and 2) or 1}
				end
			else
				local attrName = part:GetAttribute("Token") or part:GetAttribute("Item")
				if _isSnowflakeToken(part, aid, attrName) then
					if tespCfg.snowflakeTokens ~= false and _isTokenChecked("snowflake") and _isSnowflakeAllowedByCfg(part) then
						local cat = _resolveTokenCategory("snowflake", "Prefer")
						local info = tokenCatalog["snowflake"]
						res = {key = "snowflake", name = "Snowflake", icon = (info and info.icon ~= "") and info.icon or "rbxassetid://6087969886", cat = cat, tier = (cat == "Special" and 3) or (cat == "Prefer" and 2) or 1}
					end
				else
					local meta = (aid ~= "" and tokenMetaById[aid]) or nil
					local rawNm = (meta and meta.name) or (attrName and tostring(attrName)) or nil
					if rawNm then
						local gKey, gName, gCat = _groupSpecialKey(rawNm, part)
						local tk = gKey and (gKey == "sticker" and "stickers" or "beequips") or _normKey(rawNm)
						if _isTokenChecked(tk) then
							local cat = _resolveTokenCategory(tk, gCat or (meta and meta.cat) or _classifyByName(rawNm))
							local prof = _ensureCatProfile(cat)
							if prof.enabled ~= false then
								local info = tokenCatalog[tk]
								res = {
									key = tk, name = gName or rawNm,
									icon = (info and info.icon ~= "") and info.icon or (aid ~= "" and ("rbxassetid://" .. aid) or tex),
									cat = cat,
									tier = (cat == "Special" and 3) or (cat == "Prefer" and 2) or 1,
								}
							end
						end
					end
				end
			end
			_tierMatchCache[part] = {res or false, nowM + (res and 0.55 or 0.45)}
			return res
		end

		local function _isInViewAndReachable(pos, myPos, maxDist)
			if not _isVecValid(pos) or not myPos then return false end
			local dx, dy, dz = pos.X - myPos.X, pos.Y - myPos.Y, pos.Z - myPos.Z
			local dist = math.sqrt(dx * dx + dy * dy + dz * dz)
			if dist > maxDist or math.abs(dy) > 85 then return false end
			if dist <= 72 then return true end
			local cam = workspace.CurrentCamera
			if not cam then return false end
			local _, onScr = cam:WorldToViewportPoint(pos)
			return onScr == true
		end

		local function _scanByTier(minTier, ignoreCooldown)
			local out = {}
			local folder = _getColFolder()
			if not folder then return out end
			local hrp = HumanoidRootPart or (Character and Character:FindFirstChild("HumanoidRootPart"))
			local myPos = hrp and hrp.Position or nil
			local nowT = os.clock()
			local p2Max = math.clamp(tonumber(_ensureCatProfile("Prefer").maxDist) or 220, 40, 350)
			local collected = _G._AtlasCollectedParts
			local isUnderMap = _G._AtlasIsTokenUnderMap
			local canReach = _G._AtlasCanReachToken
			local ws = Humanoid and Humanoid.WalkSpeed
			for _, part in ipairs(folder:GetChildren()) do
				if not ignoreCooldown and (_prioSkip[part] or 0) > nowT then continue end
				if (collected and collected[part]) or (tonumber(part.Transparency) or 0) >= 0.52 or (tonumber(part.LocalTransparencyModifier) or 0) >= 0.52 then continue end
				local m = _matchCollectibleTier(part)
				if m and m.tier >= minTier then
					local pos = part.Position
					if isUnderMap and isUnderMap(pos) then continue end
					local dx = myPos and (pos.X - myPos.X) or 0
					local dy = myPos and (pos.Y - myPos.Y) or 0
					local dz = myPos and (pos.Z - myPos.Z) or 0
					local okScope = false
					if m.tier == 3 then
						okScope = true -- P3 Super: always mandatory pickup anywhere on map
					elseif m.tier == 2 then
						okScope = _isInViewAndReachable(pos, myPos, p2Max)
					elseif m.tier == 1 then
						okScope = myPos and ((dx * dx + dz * dz) <= 900 and math.abs(dy) <= 7.5) or false
					end
					if okScope then
						-- Never drop P3 tokens due to conservative TTL/distance estimates
						if m.tier < 3 and canReach and not canReach(part, myPos, nowT, ws, false, 0.20) then
							continue
						end
						local dist = myPos and math.sqrt(dx * dx + dy * dy + dz * dz) or 0
						table.insert(out, {part = part, pos = pos, dist = dist, key = m.key, name = m.name, icon = m.icon, cat = m.cat, tier = m.tier})
					end
				end
			end
			if #out > 1 then
				table.sort(out, function(a, b)
					if a.tier ~= b.tier then return a.tier > b.tier end
					return a.dist < b.dist
				end)
			end
			return out
		end

		local function _closeGliderForPrio()
			local hrpG = HumanoidRootPart
			local humG = Humanoid
			local isAirG = humG and (humG.FloorMaterial == Enum.Material.Air)
			local svG = hrpG and hrpG:FindFirstChild("SteeringVelocity") or nil
			if not isAirG then
				if humG then humG.Jump = false end
				return
			end
			if svG or (Character and Character:FindFirstChild("Glider")) then
				if _G._AtlasInstantCloseGlider then
					_G._AtlasInstantCloseGlider(0.9)
					return
				end
				if svG and firesignal then
					local okF = u60 and pcall(u60, firesignal, UserInputService.JumpRequest) or pcall(firesignal, UserInputService.JumpRequest)
					if okF then
						if humG then humG.Jump = false end
						return
					end
				end
				if svG then
					pcall(svG.Destroy, svG)
				end
			end
			if humG then humG.Jump = false end
		end

		local function _walkOntoPriorityPart(part, folder, ctx, maxSec, isP3)
			local hrp0 = HumanoidRootPart
			if not (hrp0 and hrp0.Parent and Humanoid and Humanoid.Health > 0) then return false end
			local st = os.clock()
			local lastP = hrp0.Position
			local lastMoveAt = st
			local lastJumpAt = 0
			local stallStrikes = 0
			while os.clock() - st < (maxSec or (isP3 and 3.2 or 2.4)) do
				if (ctx and ctx.cancelled) or _G._AtlasStopped or (t18 and t18._stopped) or not tespCfg.priorityOverride or Humanoid.Health <= 0 then return false end
				if part.Parent ~= folder or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) or (tonumber(part.Transparency) or 0) >= 0.50 or (tonumber(part.LocalTransparencyModifier) or 0) >= 0.50 then return true end
				local cur = HumanoidRootPart
				if not (cur and cur.Parent) then return false end
				local tp = part.Position
				if _G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(tp) then return false end
				local cp = cur.Position
				if not isP3 and _G._AtlasCanReachToken and not _G._AtlasCanReachToken(part, cp, os.clock(), Humanoid and Humanoid.WalkSpeed, false, 0.12) then
					_prioSkip[part] = os.clock() + 2.0
					return false
				end
				if Character and Character:FindFirstChild("Glider") then
					local hdG = Vector3.new(tp.X - cp.X, 0, tp.Z - cp.Z).Magnitude
					if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(hdG, nil) then _closeGliderForPrio() end
				end
				Humanoid:MoveTo(tp)
				local nowW = os.clock()
				local hdNow = Vector3.new(tp.X - cp.X, 0, tp.Z - cp.Z).Magnitude
				if (cp - lastP).Magnitude > 0.65 then
					lastP = cp
					lastMoveAt = nowW
					stallStrikes = 0
				elseif nowW - lastMoveAt >= math.clamp(0.36 + (((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.8), 0.36, 0.72) then
					stallStrikes += 1
					local blockedWall = false
					local canHop = false
					if _G._AtlasProbeObstacle and hdNow > 2.5 then
						local obs = _G._AtlasProbeObstacle(cp, Vector3.new(tp.X - cp.X, 0, tp.Z - cp.Z), math.min(hdNow - 0.5, 8.0))
						if obs == "wall" or obs == "hive" then
							blockedWall = true
						elseif obs == "step" or obs == "fence" then
							canHop = true
						end
					end
					if blockedWall or stallStrikes >= (isP3 and 3 or 2) then
						return false
					end
					if (canHop or isP3) and Humanoid.FloorMaterial ~= Enum.Material.Air and (nowW - lastJumpAt) >= 0.65 then
						lastJumpAt = nowW
						Humanoid.Jump = true
					end
					lastMoveAt = nowW
				end
				RunService.PreRender:Wait()
			end
			return part.Parent ~= folder or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) == true or (tonumber(part.Transparency) or 0) >= 0.50 or (tonumber(part.LocalTransparencyModifier) or 0) >= 0.50
		end

		-- Ref-counted FULL logic reset/pause & clean resume for P3 Super Loot
		local _superLockDepth = 0
		local _superSavedState = nil
		local function _acquireSuperLock()
			_superLockDepth += 1
			if _superLockDepth == 1 then
				_G._AtlasSuperLootLock = true
				local hadAutoDig = (t9 and t9:Get("autodig") ~= nil)
				_superSavedState = {
					autofarm = t12 and t12.autofarm and t12.autofarm.enabled,
					combat = t12 and t12.combat and t12.combat.enabled,
					planters = t12 and t12.planters and t12.planters.enabled,
					quests = t12 and t12.quests and t12.quests.enabled,
					toys = t12 and t12.toys and t12.toys.enabled,
					snowflakes = t12 and t12.snowflakes and t12.snowflakes.enabled,
					hadAutoDig = hadAutoDig,
				}
				if t1 then
					t1.task1 = nil
					t1.task2 = nil
					if t1.context then
						t1.context.cancelled = true
						t1.context.cancelled2 = true
					end
				end
				if hadAutoDig and t9 then
					pcall(t9.Cancel, t9, "autodig")
				end
				_closeGliderForPrio()
				if Humanoid and Humanoid.Parent then
					pcall(Humanoid.Move, Humanoid, Vector3.zero, false)
				end
			end
		end
		local function _releaseSuperLock()
			if _superLockDepth <= 0 then return end
			_superLockDepth -= 1
			if _superLockDepth == 0 then
				local saved = _superSavedState
				_superSavedState = nil
				_G._AtlasSuperLootLock = false
				if saved and t12 then
					if t12.autofarm and saved.autofarm ~= nil then t12.autofarm.enabled = saved.autofarm end
					if t12.combat and saved.combat ~= nil then t12.combat.enabled = saved.combat end
					if t12.planters and saved.planters ~= nil then t12.planters.enabled = saved.planters end
					if t12.quests and saved.quests ~= nil then t12.quests.enabled = saved.quests end
					if t12.toys and saved.toys ~= nil then t12.toys.enabled = saved.toys end
					if t12.snowflakes and saved.snowflakes ~= nil then t12.snowflakes.enabled = saved.snowflakes end
				end
				if not _G._AtlasStopped and not (t18 and t18._stopped) then
					if t1 and t1.context then
						t1.context.cancelled = nil
						t1.context.cancelled2 = nil
					end
					if saved and saved.hadAutoDig and t9 and not t9:Get("autodig") and t12 and t12.autofarm and t12.autofarm.autodig and t3 and t3.autodig then
						pcall(t3.autodig)
					end
				end
			end
		end

		local function _collectOneTarget(target, folder, subCtx)
			local isP3 = (target.tier == 3)
			local maxAttempts = isP3 and 3 or 2
			for _ = 1, maxAttempts do
				if (subCtx and subCtx.cancelled) or _G._AtlasStopped or (t18 and t18._stopped) or not tespCfg.priorityOverride or Humanoid.Health <= 0 then break end
				if target.part.Parent ~= folder or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[target.part]) or (tonumber(target.part.Transparency) or 0) >= 0.50 or (tonumber(target.part.LocalTransparencyModifier) or 0) >= 0.50 or (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(target.part.Position)) then break end
				local tp = target.part.Position
				local cp = HumanoidRootPart and HumanoidRootPart.Position or tp
				local hd = Vector3.new(tp.X - cp.X, 0, tp.Z - cp.Z).Magnitude
				local directOk = false
				if hd <= 30 and math.abs(tp.Y - cp.Y) <= 7.5 then
					directOk = true
					if _G._AtlasProbeObstacle and hd > 4.5 then
						local obs = _G._AtlasProbeObstacle(cp, Vector3.new(tp.X - cp.X, 0, tp.Z - cp.Z), math.min(hd - 1.0, 28))
						if obs == "wall" or obs == "hive" then directOk = false end
					end
				end
				if directOk then
					if _walkOntoPriorityPart(target.part, folder, subCtx, isP3 and 3.2 or 2.2, isP3) then break end
				else
					local arrived = v132(subCtx, tp, "P" .. tostring(target.tier) .. " " .. target.name)
					if arrived then
						_closeGliderForPrio()
						if _walkOntoPriorityPart(target.part, folder, subCtx, isP3 and 3.2 or 2.4, isP3) then break end
					else
						local cp2 = HumanoidRootPart and HumanoidRootPart.Position or tp
						local hd2 = Vector3.new(tp.X - cp2.X, 0, tp.Z - cp2.Z).Magnitude
						local clearAfter = (hd2 <= (isP3 and 16 or 12) and math.abs(tp.Y - cp2.Y) <= 6.5)
						if clearAfter and _G._AtlasProbeObstacle and hd2 > 3.0 then
							local obs2 = _G._AtlasProbeObstacle(cp2, Vector3.new(tp.X - cp2.X, 0, tp.Z - cp2.Z), math.min(hd2 - 0.5, 14))
							if obs2 == "wall" or obs2 == "hive" then clearAfter = false end
						end
						if clearAfter and _walkOntoPriorityPart(target.part, folder, subCtx, isP3 and 2.4 or 1.5, isP3) then break end
						if not isP3 then break end
					end
				end
			end
			if target.part.Parent == folder and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[target.part]) and (tonumber(target.part.Transparency) or 0) < 0.50 and (tonumber(target.part.LocalTransparencyModifier) or 0) < 0.50 then
				_prioSkip[target.part] = os.clock() + (isP3 and 1.2 or 2.5)
			end
		end

		local function _runPriorityLoot()
			if _prioBusy or not tespCfg.priorityOverride then return false end
			if _G._AtlasStopped or (t18 and t18._stopped) then return false end
			if t18 and t18._inAntChallenge then return false end
			if not (Humanoid and Humanoid.Health > 0) then return false end
			local folder = _getColFolder()
			if not folder then return false end
			local list = _scanByTier(2, false)
			if #list == 0 then return false end
			local hasP3 = (list[1].tier == 3)
			_prioBusy = true
			local prevTask = t1.task1
			t1.task1 = {name = "priorityloot", priority = 0}
			if hasP3 then _acquireSuperLock() end
			local didAny = false
			local subCtx = {cancelled = false}
			_activeSubCtx = subCtx
			local okR = pcall(function()
				local safety = 0
				while safety < 40 and not subCtx.cancelled and not _G._AtlasStopped and not (t18 and t18._stopped) and tespCfg.priorityOverride and Humanoid and Humanoid.Health > 0 do
					safety += 1
					local curList = _scanByTier(2, false)
					if #curList == 0 then break end
					local target = curList[1]
					if target.tier == 3 and not hasP3 then
						hasP3 = true
						_acquireSuperLock()
					elseif target.tier < 3 and hasP3 then
						hasP3 = false
						_releaseSuperLock()
					end
					if not target or target.part.Parent ~= folder or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[target.part]) or (tonumber(target.part.Transparency) or 0) >= 0.50 or (tonumber(target.part.LocalTransparencyModifier) or 0) >= 0.50 then
						RunService.Heartbeat:Wait()
						continue
					end
					didAny = true
					subCtx.cancelled = false
					t1.status = string.format("P%d Loot (%d left): %s", target.tier, #curList, target.name)
					if t6 and t6.status then pcall(t6.status, nil, "P" .. tostring(target.tier) .. " Loot:", target.name) end
					_collectOneTarget(target, folder, subCtx)
				end
			end)
			_activeSubCtx = nil
			if hasP3 then _releaseSuperLock() end
			if not _G._AtlasStopped and not (t18 and t18._stopped) then
				if prevTask and prevTask.name ~= "priorityloot" then
					t1.task1 = prevTask
				elseif t1.task1 and t1.task1.name == "priorityloot" then
					t1.task1 = nil
				end
			else
				t1.task1 = nil
			end
			_prioBusy = false
			return okR and didAny
		end

		local function _stopPriorityLoot()
			if _activeSubCtx then _activeSubCtx.cancelled = true end
			if _superLockDepth > 0 then
				_superLockDepth = 1
				_releaseSuperLock()
			end
			_prioBusy = false
		end

		local _lastPrioSpawnAt = 0
		_G.AtlasPriorityLoot = {
			enabled = function()
				return tespCfg and tespCfg.priorityOverride == true
			end,
			busy = function()
				return _prioBusy == true
			end,
			scan = function(ignoreCooldown) return _scanByTier(2, ignoreCooldown) end,
			scanHigherThanSnowflake = function(ignoreCooldown)
				local sfCat = _resolveTokenCategory("snowflake", "Prefer")
				local sfTier = (sfCat == "Special" and 3) or (sfCat == "Prefer" and 2) or 1
				local p2MaxD = math.clamp(tonumber(tespCfg and tespCfg.p2SnowflakeDist) or 95, 25, 200)
				local list = _scanByTier(2, ignoreCooldown)
				local out = {}
				for _, it in ipairs(list) do
					if it.key ~= "snowflake" then
						if it.tier > sfTier or (it.tier == 3) or (it.tier == 2 and (it.dist or 999) <= p2MaxD) then
							table.insert(out, it)
						end
					end
				end
				return out
			end,
			run = _runPriorityLoot,
			stop = _stopPriorityLoot,
			count = function() return #_scanByTier(3, true) end,
		}

		t10:Add("tokenEspLoop", RunService.Heartbeat:Connect(function(dt)
			if not _AtlasCore.Active then return end
			if _G._AtlasStopped or (t18 and t18._stopped) then return end
			local nowFrame = os.clock()
			_prioTick += dt
			local _scanStep = math.clamp(tonumber(tespCfg and tespCfg.scanInterval) or 0.32, 0.1, 1.5)
			if _prioTick >= _scanStep then
				_prioTick = 0
				if not _prioBusy and tespCfg.priorityOverride and Humanoid and Humanoid.Health > 0 then
					local _inAntPrio = (t18 and t18._inAntChallenge == true)
					if not _inAntPrio and not (t1.task1 and t1.task1.name == "priorityloot") then
						local _scanMinTier = (u27 and ((t12.autofarm and t12.autofarm.enabled) or (t12.snowflakes and t12.snowflakes.enabled))) and 1 or 3
						local okAll, hits = pcall(_scanByTier, _scanMinTier, false)
						if okAll and hits and #hits > 0 then
							local topHit = hits[1]
							local _absLobActive = (t12.autofarm and (t12.autofarm.lobsAbsolute == true or t12.autofarm.lobsMode == "absolute")) and (t1.task2 and t1.task2.name == "lobs")
							if topHit.tier == 3 then
								-- P3 Super: reset ALL active logics immediately and force pickup
								if t1.context then
									t1.context.cancelled = true
									t1.context.cancelled2 = true
								end
								if not _G._AtlasSuperLootLock and (nowFrame - _lastPrioSpawnAt) >= 0.35 then
									_lastPrioSpawnAt = nowFrame
									task.spawn(_runPriorityLoot)
								end
							elseif _absLobActive then
								-- Absolute lob priority blocks P2/P1 interrupts
							elseif topHit.tier == 2 and u27 and ((t12.autofarm and t12.autofarm.enabled) or (t12.snowflakes and t12.snowflakes.enabled)) then
								if not t1.task1 or t1.task1.name == "farm" or t1.task1.name == "autofarm" or t1.task1.name == "snowflakes" then
									if (nowFrame - _lastPrioSpawnAt) >= 0.35 then
										_lastPrioSpawnAt = nowFrame
										if t1.context then t1.context.cancelled2 = true end
										task.spawn(_runPriorityLoot)
									end
								end
							elseif topHit.tier == 1 and u27 and t12.autofarm and t12.autofarm.enabled and (not t1.task1 or t1.task1.name == "farm" or t1.task1.name == "autofarm") and (nowFrame - _p1LastNudgeAt) >= math.clamp(tonumber(tespCfg and tespCfg.p1NudgeCooldown) or 0.45, 0.1, 2.0) and HumanoidRootPart and topHit.part and topHit.part.Parent then
								local cp = HumanoidRootPart.Position
								local dirXZ = Vector3.new(topHit.pos.X - cp.X, 0, topHit.pos.Z - cp.Z)
								local blocked = false
								if _G._AtlasProbeObstacle and dirXZ.Magnitude > 4 then
									local obs = _G._AtlasProbeObstacle(cp, dirXZ, math.min(dirXZ.Magnitude - 1.0, 24))
									if obs == "wall" or obs == "hive" then blocked = true end
								end
								if not blocked then
									_p1LastNudgeAt = nowFrame
									pcall(Humanoid.MoveTo, Humanoid, topHit.pos)
								end
							end
						end
					end
				end
			end
		end))

	end)
	if not _tespOk then
		warn("[AtlasTokenESP] init failed: " .. tostring(_tespErr))
	end
	local combat = {}
	t8.combat = combat
