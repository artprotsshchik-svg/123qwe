-- [AtlasV2 Module] 05_ui/07_tab_quests.luau
-- Domain: ui | Orig Lines: 67717-68204 | Quests, Beesmas & Ignore Pollen rules
	do
		local quests = {}
		t8.quests = quests
		local Quests, v4601 = v3815("Quests", "rbxassetid://1472425802", true)
		local autoquest = t12.autoquest
		local Quests2 = v3816("Quests", Quests)
		quests.enabled = v3818("Auto Complete Quests", Quests2, t3.quests, autoquest, "enabled")
		local t294 = {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear"
		}
		if not Value3 then
			table.remove(t294, 1)
		end
		if autoquest.claimall == nil then autoquest.claimall = false end
		quests.claimall = v3818("Auto Claim All Quests", Quests2, function(p725)
			local hasAny = p725 or (type(autoquest.claim) == "table" and next(autoquest.claim) and true)
			t1:Cancel("claimquests", hasAny, t1.task1, "cancelled", true)
		end, autoquest, "claimall", {
			Tooltip = "Auto-claims and starts quests for all bears & NPCs\nexcept Honey Bee. Respects bee count and gates."
		})
		quests.claim = v3820("Auto Claim Quests", Quests2, t294, nil, function(p725)
			local hasAny = autoquest.claimall or (type(p725) == "table" and next(p725) and true)
			t1:Cancel("claimquests", hasAny, t1.task1, "cancelled", true)
		end, autoquest, "claim", {
			Multiple = true
		})
		if autoquest.onlyBeeBear == nil then autoquest.onlyBeeBear = false end
		quests.onlyBeeBear = v3818("Bee Bear Only", Quests2, function(on)
			if on then
				autoquest.beebear = true
				if quests.beebear then pcall(t5.ToggleSwitch, quests.beebear, true, true) end
				autoquest.claimall = false
				if quests.claimall then pcall(t5.ToggleSwitch, quests.claimall, false, true) end
				if not autoquest.enabled then
					autoquest.enabled = true
					if quests.enabled then pcall(t5.ToggleSwitch, quests.enabled, true, true) end
				end
				t1:Cancel("claimquests", true, t1.task1, "cancelled", true)
			elseif _G._AtlasRestoreTempTool then
				pcall(_G._AtlasRestoreTempTool)
			end
			if t3.quests then pcall(t3.quests) end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, autoquest, "onlyBeeBear", {
			Tooltip = "Runs and claims ONLY Bee Bear quests.\nOverrides other bear toggles & Include All Bears Xmas."
		})
		v3817("Run Bee Bear Quests", Quests2, function()
			if not Value3 then
				if t6 and t6.status then
					t6.status(false, "Bee Bear is not active in this server.")
				end
				return
			end
			autoquest.claimall = false
			if quests.claimall then pcall(t5.ToggleSwitch, quests.claimall, false, true) end
			if type(autoquest.claim) ~= "table" then autoquest.claim = {} end
			autoquest.claim["Bee Bear"] = true
			if quests.claim and t5.SetDropdown then
				pcall(t5.SetDropdown, quests.claim, autoquest.claim)
			end
			local bbKeys = {
				"enabled", "onlyBeeBear", "beebear", "xmas", "xmasprio", "beesmasobjs",
				"pollen", "goo", "mobs", "puffshrooms", "petals", "nearblooms",
				"tools", "toys", "planters", "nectars", "items", "feedbees", "craft"
			}
			for _, qk in ipairs(bbKeys) do
				autoquest[qk] = true
				if quests[qk] then
					pcall(t5.ToggleSwitch, quests[qk], true, true)
				end
			end
			t1:Cancel("claimquests", true, t1.task1, "cancelled", true)
			if t3.quests then pcall(t3.quests) end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
			if t6 and t6.status then
				t6.status(true, "Bee Bear Only quest runner enabled")
			end
		end)
		if autoquest.questMode == nil then autoquest.questMode = "Custom" end
		local _applyQuestMode = function(mode)
			autoquest.questMode = mode
			if mode == "Bee Bear Only" then
				autoquest.onlyBeeBear = true
				autoquest.beebear = true
				autoquest.claimall = false
				if quests.onlyBeeBear then pcall(t5.ToggleSwitch, quests.onlyBeeBear, true, true) end
				if quests.beebear then pcall(t5.ToggleSwitch, quests.beebear, true, true) end
				if quests.claimall then pcall(t5.ToggleSwitch, quests.claimall, false, true) end
			elseif mode == "All Bears" then
				autoquest.onlyBeeBear = false
				autoquest.claimall = true
				if quests.onlyBeeBear then pcall(t5.ToggleSwitch, quests.onlyBeeBear, false, true) end
				if quests.claimall then pcall(t5.ToggleSwitch, quests.claimall, true, true) end
			elseif mode == "Xmas Only" then
				autoquest.onlyBeeBear = false
				autoquest.xmas = true
				autoquest.xmasall = true
				autoquest.xmasprio = true
				if quests.onlyBeeBear then pcall(t5.ToggleSwitch, quests.onlyBeeBear, false, true) end
				if quests.xmas then pcall(t5.ToggleSwitch, quests.xmas, true, true) end
				if quests.xmasall then pcall(t5.ToggleSwitch, quests.xmasall, true, true) end
				if quests.xmasprio then pcall(t5.ToggleSwitch, quests.xmasprio, true, true) end
			else
				autoquest.onlyBeeBear = false
				if quests.onlyBeeBear then pcall(t5.ToggleSwitch, quests.onlyBeeBear, false, true) end
			end
			if t3.quests then pcall(t3.quests) end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset, true) end
		end
		quests.questMode = v3820("Quest Mode", Quests2, {"Custom", "All Bears", "Bee Bear Only", "Xmas Only"}, nil, _applyQuestMode, autoquest, "questMode")
		local _qProfRow = instanceNew("Frame")
		_qProfRow.BackgroundTransparency = 1
		_qProfRow.Size = UDim2.new(1, -4, 0, 22)
		_qProfRow.Parent = Quests2.Box
		local _makeQBtn = function(label, xFrac, fn)
			local b = v3817(label, Quests2, fn)
			b.Parent = _qProfRow
			b.Position = UDim2.new(xFrac, 1, 0, 0)
			b.Size = UDim2.new(0.25, -2, 0, 20)
			return b
		end
		_makeQBtn("All Xmas", 0, function()
			autoquest.enabled = true
			if quests.enabled then pcall(t5.ToggleSwitch, quests.enabled, true, true) end
			_applyQuestMode("Xmas Only")
			if quests.questMode then pcall(t5.SetDropdown, quests.questMode, "Xmas Only") end
		end)
		_makeQBtn("Blue", 0.25, function()
			autoquest.enabled = true
			autoquest.onlyBeeBear = false
			autoquest.buckobee = true
			autoquest.rileybee = false
			if quests.enabled then pcall(t5.ToggleSwitch, quests.enabled, true, true) end
			if quests.buckobee then pcall(t5.ToggleSwitch, quests.buckobee, true, true) end
			if quests.rileybee then pcall(t5.ToggleSwitch, quests.rileybee, false, true) end
			_applyQuestMode("Custom")
			if quests.questMode then pcall(t5.SetDropdown, quests.questMode, "Custom") end
		end)
		_makeQBtn("Red", 0.5, function()
			autoquest.enabled = true
			autoquest.onlyBeeBear = false
			autoquest.rileybee = true
			autoquest.buckobee = false
			if quests.enabled then pcall(t5.ToggleSwitch, quests.enabled, true, true) end
			if quests.rileybee then pcall(t5.ToggleSwitch, quests.rileybee, true, true) end
			if quests.buckobee then pcall(t5.ToggleSwitch, quests.buckobee, false, true) end
			_applyQuestMode("Custom")
			if quests.questMode then pcall(t5.SetDropdown, quests.questMode, "Custom") end
		end)
		_makeQBtn("Pause", 0.75, function()
			autoquest.enabled = false
			autoquest.onlyBeeBear = false
			autoquest.claimall = false
			if quests.enabled then pcall(t5.ToggleSwitch, quests.enabled, false, true) end
			if quests.onlyBeeBear then pcall(t5.ToggleSwitch, quests.onlyBeeBear, false, true) end
			if quests.claimall then pcall(t5.ToggleSwitch, quests.claimall, false, true) end
			if t3.quests then pcall(t3.quests) end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset, true) end
		end)
		local _qStatusLbl = v3814("Quest Status: Idle", Quests2)
		if AtlasV2 and AtlasV2.TickBus and AtlasV2.TickBus.every then
			AtlasV2.TickBus.every(3.0, "questSummaryUI", function()
				if not (_qStatusLbl and _qStatusLbl.Parent) then return end
				local mode = tostring(autoquest.questMode or (autoquest.onlyBeeBear and "Bee Bear Only" or "Custom"))
				if not autoquest.enabled then
					_qStatusLbl.Text = "Quest Status: Off | Mode: " .. mode
					return
				end
				local cnt = (t30 and t30.activePollenObjs and #t30.activePollenObjs) or 0
				local curT = (t1 and t1.task1 and t1.task1.name) or "idle"
				_qStatusLbl.Text = string.format("Mode: %s | Task: %s | Pollen objs: %d", mode, tostring(curT), cnt)
			end)
		end
		t5.ToggleFolder(Quests2, true)
		local questSettings = v3816("Quest Settings", Quests, v4601)
		quests.bestbluefield = v3820("Best Blue Field", questSettings, t18.bluefields, nil, nil, autoquest, "bestbluefield", {
			Field = true,
			Width = 250
		})
		quests.bestredfield = v3820("Best Red Field", questSettings, t18.redfields, nil, nil, autoquest, "bestredfield", {
			Field = true,
			Width = 250
		})
		quests.bestwhitefield = v3820("Best White Field", questSettings, t18.whitefields, nil, nil, autoquest, "bestwhitefield", {
			Field = true,
			Width = 250
		})
		quests.goomethod = v3820("Goo Method", questSettings, {
			"Passive",
			"Gumdrops"
		}, nil, nil, autoquest, "goomethod")
		quests.pollen = v3818("Farm Pollen", questSettings, t3.quests, autoquest, "pollen")
		quests.goo = v3818("Farm Goo", questSettings, t3.quests, autoquest, "goo")
		do
			if autoquest.ignorePollenOver == nil then autoquest.ignorePollenOver = "1T" end
			if autoquest.ignorePollenCustom == nil then autoquest.ignorePollenCustom = "" end
			if type(autoquest.ignorePollenFields) ~= "table" then autoquest.ignorePollenFields = {} end
			if type(autoquest.ignorePollenList) ~= "table" then autoquest.ignorePollenList = {} end
			local ignorePollenBox = v3816("Ignore Pollen", questSettings.Box, questSettings.Box)
			quests.ignoreWhitePollen = v3818("Ignore White Pollen", ignorePollenBox, t3.quests, autoquest, "ignoreWhitePollen")
			quests.ignoreRedPollen = v3818("Ignore Red Pollen", ignorePollenBox, t3.quests, autoquest, "ignoreRedPollen")
			quests.ignoreBluePollen = v3818("Ignore Blue Pollen", ignorePollenBox, t3.quests, autoquest, "ignoreBluePollen")
			quests.ignoreMixedPollen = v3818("Ignore Total / Mixed Pollen", ignorePollenBox, t3.quests, autoquest, "ignoreMixedPollen")
			quests.ignorePollenOverEnabled = v3818("Ignore >= Amount", ignorePollenBox, t3.quests, autoquest, "ignorePollenOverEnabled", {
				Tooltip = "Skips quest pollen/goo tasks at or above the limit below (e.g. 500M, 100B, 1T)."
			})
			quests.ignorePollenOver = v3819("Amount Limit (e.g. 500M, 100B, 1T)", ignorePollenBox, function()
				if t3.quests then pcall(t3.quests) end
			end, autoquest, "ignorePollenOver")
			quests.ignorePollenFields = v3820("Ignore Fields", ignorePollenBox, t13, true, t3.quests, autoquest, "ignorePollenFields", {
				Field = true,
				Multiple = true,
				Width = 250
			})
			quests.ignorePollenCustom = v3819("Ignore Keywords (e.g. 1t white, coconut)", ignorePollenBox, function()
				if t3.quests then pcall(t3.quests) end
			end, autoquest, "ignorePollenCustom")
			quests.ignorePollenList = v3820("Ignore Active Objectives", ignorePollenBox, {}, nil, t3.quests, autoquest, "ignorePollenList", {
				Multiple = true,
				Width = 250,
				Tooltip = "Press 'Scan Active Quests' below to list your current pollen/goo quest objectives."
			})
			v3817("Scan Active Quests", ignorePollenBox, function()
				if t30 and t30.Refresh then pcall(t30.Refresh, t30) end
				t5.RemoveAllDropdownItems(quests.ignorePollenList)
				local items = (t30 and t30.activePollenObjs) or {}
				table.sort(items)
				for _, lbl in ipairs(items) do
					t5.AddDropdownItem(quests.ignorePollenList, ignorePollenBox, lbl)
				end
				if t5.SetDropdown then
					pcall(t5.SetDropdown, quests.ignorePollenList, autoquest.ignorePollenList)
				end
			end)
			t5.ToggleFolder(ignorePollenBox, false)
		end
		quests.mobs = v3818("Farm Mobs", questSettings, t3.quests, autoquest, "mobs")
		quests.ants = v3818("Farm Ants", questSettings, t3.quests, autoquest, "ants", {
			Tooltip = "This uses the settings in Combat > Ant Challenge"
		})
		quests.ragetokens = v3818("Farm Rage Tokens", questSettings, t3.quests, autoquest, "ragetokens")
		quests.puffshrooms = v3818("Farm Puffshrooms", questSettings, t3.quests, autoquest, "puffshrooms")
		quests.petals = v3818("Farm Petals", questSettings, t3.quests, autoquest, "petals")
		quests.nearblooms = v3818("Farm Near Blooms", questSettings, t10.blooms, autoquest, "nearblooms", {
			Icon = "rbxassetid://10709812485"
		})
		quests.dupedtokens = v3818("Do Duped Tokens", questSettings, t3.quests, autoquest, "dupedtokens")
		quests.windshrine = v3818("Do Wind Shrine", questSettings, t3.quests, autoquest, "windshrine")
		quests.memorymatch = v3818("Do Memory Match", questSettings, t3.quests, autoquest, "memorymatch")
		quests.sharebeans = v3818("Share Jelly Beans", questSettings, t3.quests, autoquest, "sharebeans")
		quests.craft = v3818("Craft Items", questSettings, t3.quests, autoquest, "craft")
		quests.items = v3818("Use Items", questSettings, t3.quests, autoquest, "items")
		quests.toys = v3818("Use Toys", questSettings, t3.quests, autoquest, "toys")
		quests.tools = v3818("Use Tools", questSettings, t3.quests, autoquest, "tools")
		quests.planters = v3818("Plant Planters", questSettings, t3.quests, autoquest, "planters")
		quests.nectars = v3818("Farm Nectars", questSettings, function()
			t3.quests()
			if t3.planters then t3.planters() end
		end, autoquest, "nectars", {
			Tooltip = "Prioritizes planting & harvesting quest-required Nectars\nabove normal Nectars (still below Monthly Rewards / Periodic)."
		})
		quests.allowedplanters = v3820("Allowed Planters", questSettings, {
			"Paper Planter",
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
		}, nil, t3.quests, autoquest, "allowedplanters", {
			Planter = true,
			Multiple = true,
			Width = 250
		})
		quests.bearpriority = v3818("Prioritise Bears", questSettings, t3.quests, autoquest, "bearpriority")
		v3823("Configure Priority", "Bear Priority", questSettings, autoquest, "bearpriority2")
		if v98 then
			t5.ToggleFolder(questSettings, true)
		end
		-- Dedicated Beesmas Quests section inside Quests tab (grouped short mini sub-functions)
		if type(t12.beesmasQuests) ~= "table" then
			t12.beesmasQuests = {}
		end
		local _bqDefList = {
			-- Farming & Field
			{k = "farmPollen",    label = "Pollen & Honey", aq = {"pollen"}, sync = {"collectHoney"}},
			{k = "collectGoo",    label = "Goo",            aq = {"goo"}},
			{k = "snowflakes",    label = "Snowflakes"},
			{k = "farmPuffs",     label = "Puffs",          aq = {"puffshrooms"}},
			{k = "farmLobs",      label = "Lobs",           aq = {"petals", "nearblooms"}},
			{k = "sprouts",       label = "Sprouts"},
			{k = "balloons",      label = "Balloons"},
			{k = "standMarks",    label = "Marks"},
			{k = "clouds",        label = "Clouds"},
			{k = "bubbles",       label = "Bubbles"},
			{k = "flames",        label = "Flames"},
			{k = "leaves",        label = "Leaves"},
			{k = "coconuts",      label = "Coconuts"},
			{k = "fireflies",     label = "Fireflies"},
			{k = "meteors",       label = "Meteors"},
			-- Wax & Items
			{k = "softWax",       label = "Soft Wax"},
			{k = "hardWax",       label = "Hard Wax"},
			{k = "swirledWax",    label = "Swirled Wax"},
			{k = "causticWax",    label = "Caustic Wax"},
			{k = "planters",      label = "Planters",       aq = {"planters"}},
			{k = "nectars",       label = "Nectars",        aq = {"nectars"}},
			{k = "useItems",      label = "Use Items",      aq = {"items"}},
			{k = "craftItems",    label = "Craft",          aq = {"craft"}},
			{k = "feedBees",      label = "Feed Bees",      aq = {"feedbees"}},
			{k = "shareBeans",    label = "Share Beans",    aq = {"sharebeans"}},
			{k = "stickers",      label = "Stickers"},
			-- Abilities
			{k = "focusTokens",   label = "Focus"},
			{k = "rageTokens",    label = "Rage",           aq = {"ragetokens"}},
			{k = "dupedTokens",   label = "Duped",          aq = {"dupedtokens"}},
			{k = "boostBomb",     label = "Boost / Bomb"},
			-- Combat & Events
			{k = "rbc",           label = "RBC"},
			{k = "stickBug",      label = "Stick Bug",      aq = {"stickbug"}},
			{k = "ants",          label = "Ants",           aq = {"ants"}},
			{k = "snowbear",      label = "Snowbear",       bm = "snowbear"},
			{k = "roboParty",     label = "Robo Party",     bm = "roboparty"},
			{k = "mobs",          label = "Mobs",           aq = {"mobs"}},
			{k = "bosses",        label = "Bosses",         aq = {"mobs"}},
			{k = "memoryMatch",   label = "Memory Match",   aq = {"memorymatch"}},
			{k = "winterMM",      label = "Winter MM",      bm = "wintermm"},
			{k = "toys",          label = "Toys",           aq = {"toys"}},
			{k = "windShrine",    label = "Wind Shrine",    aq = {"windshrine"}},
		}
		for _, def in ipairs(_bqDefList) do
			if t12.beesmasQuests[def.k] == nil then
				t12.beesmasQuests[def.k] = true
			end
			if def.sync then
				for _, sk in ipairs(def.sync) do
					t12.beesmasQuests[sk] = t12.beesmasQuests[def.k]
				end
			end
		end
		_G._AtlasBeesmasQuestEnabled = function(key)
			if type(t12.beesmasQuests) ~= "table" then return true end
			return t12.beesmasQuests[key] ~= false
		end
		local beesmasQuestBox = v3816("Beesmas Quests", Quests, v4601)
		if autoquest.prioritizeFarmQuest == nil then autoquest.prioritizeFarmQuest = false end
		if autoquest.smartBeesmasAuto == nil then autoquest.smartBeesmasAuto = true end
		quests.prioritizeFarmQuest = v3818("Prioritize Farm Quest (ignore enabled quests)", beesmasQuestBox, function()
			if _G._AtlasApplyQuestPriority then pcall(_G._AtlasApplyQuestPriority) end
			if t3.quests then pcall(t3.quests) end
		end, autoquest, "prioritizeFarmQuest", {
			Tooltip = "Farms quests above regular Auto Farm & Snowflakes,\nbut below bosses, rare, events, sprouts, puffs, mobs & planters.\nIgnores individual quest/bear enable toggles (keeps Ignore Pollen)."
		})
		quests.smartBeesmasAuto = v3818("Smart Auto-Distribute (from quests)", beesmasQuestBox, function()
			if t3.quests then pcall(t3.quests) end
		end, autoquest, "smartBeesmasAuto", {
			Tooltip = "Automatically picks quest sub-functions based only on\nyour currently uncompleted Beesmas quest tasks\n(e.g. boosts Soft Wax pickup while farming Puffshrooms)."
		})
		local _bqDetectedLbl = v3814("Detected: Scanning...", beesmasQuestBox)
		local _lastBqLblTs = 0
		_G._AtlasSyncSmartBqUI = function(labels)
			local nowT = os.clock()
			if (nowT - _lastBqLblTs) < 1.2 then return end
			_lastBqLblTs = nowT
			if _bqDetectedLbl and _bqDetectedLbl.Parent then
				if type(labels) == "table" and #labels > 0 then
					_bqDetectedLbl.Text = "Active tasks: " .. table.concat(labels, ", ")
				else
					_bqDetectedLbl.Text = "Active tasks: None"
				end
			end
		end
		t8._bqSwitches = {}
		local function _applyBqDef(def, on)
			local val = on and true or false
			t12.beesmasQuests[def.k] = val
			if def.sync then
				for _, sk in ipairs(def.sync) do
					t12.beesmasQuests[sk] = val
				end
			end
			if def.aq then
				for _, aqKey in ipairs(def.aq) do
					autoquest[aqKey] = val
					if quests[aqKey] then pcall(t5.ToggleSwitch, quests[aqKey], val, true) end
				end
			end
			if def.bm and t12.beesmas then
				t12.beesmas[def.bm] = val
				if t8.combat and t8.combat[def.bm] then pcall(t5.ToggleSwitch, t8.combat[def.bm], val, true) end
				if t8.farming and t8.farming[def.bm] then pcall(t5.ToggleSwitch, t8.farming[def.bm], val, true) end
				if t8.toys and t8.toys[def.bm] then pcall(t5.ToggleSwitch, t8.toys[def.bm], val, true) end
			end
			if def.k == "snowflakes" and t12.snowflakes and not val then
				t12.snowflakes.enabled = false
				if t8.farming and t8.farming.snowflakes then pcall(t5.ToggleSwitch, t8.farming.snowflakes, false, true) end
			end
		end
		if Value3 then
			if autoquest.beesmasobjs == nil then
				autoquest.beesmasobjs = true
			end
			quests.xmas = v3818("Do Xmas Quests", beesmasQuestBox, t3.quests, autoquest, "xmas")
			quests.xmasprio = v3818("Prioritise Xmas Quests", beesmasQuestBox, t3.quests, autoquest, "xmasprio")
			quests.xmasall = v3818("Include All Bears Xmas Quests", beesmasQuestBox, t3.quests, autoquest, "xmasall", {
				Tooltip = "Farms Xmas/Beesmas quests from all bears & NPCs\nwithout enabling their regular non-Beesmas quests."
			})
			quests.beesmasobjs = v3818("Farm All Beesmas Objectives", beesmasQuestBox, t3.quests, autoquest, "beesmasobjs", {
				Tooltip = "Auto-farms Snowflakes, Bubbles, Flames, Leaves,\nCoconuts, Clouds, Balloons, Snowbear, Stick Bug,\nRobo Party, Beesmas toys, Fireflies & falling stars."
			})
			v3817("Enable ALL Beesmas Farming", beesmasQuestBox, function()
				local qKeys = {
					"enabled", "xmas", "xmasprio", "xmasall", "beesmasobjs",
					"beebear", "gummybear", "stickbug", "honeybee",
					"pollen", "goo", "mobs", "ants", "ragetokens", "dupedtokens",
					"puffshrooms", "petals", "nearblooms", "memorymatch",
					"sharebeans", "toys", "tools", "planters", "craft", "claimall"
				}
				for _, qk in ipairs(qKeys) do
					autoquest[qk] = true
					if quests[qk] then
						pcall(t5.ToggleSwitch, quests[qk], true)
					end
				end
				for _, def in ipairs(_bqDefList) do
					_applyBqDef(def, true)
					if t8._bqSwitches[def.k] then
						pcall(t5.ToggleSwitch, t8._bqSwitches[def.k], true, true)
					end
				end
				if t12.beesmas then
					local bKeys = {
						"beesmasfeast", "candles", "gingerbreadhouse", "onettlidart",
						"samovar", "stockings", "snowmachine", "wintermm",
						"gummybeacon", "gummybeacon2", "snowbear", "roboparty",
						"partyspawn", "snowflake", "honeymaskwreath", "coolbreeze"
					}
					for _, bk in ipairs(bKeys) do
						t12.beesmas[bk] = true
						if t8.toys and t8.toys[bk] then
							pcall(t5.ToggleSwitch, t8.toys[bk], true)
						end
						if t8.combat and t8.combat[bk] then
							pcall(t5.ToggleSwitch, t8.combat[bk], true)
						end
						if t8.farming and t8.farming[bk] then
							pcall(t5.ToggleSwitch, t8.farming[bk], true)
						end
					end
				end
				if t12.toys then
					t12.toys.enabled = true
					if t8.toys and t8.toys.enabled then
						pcall(t5.ToggleSwitch, t8.toys.enabled, true)
					end
				end
				pcall(t3.quests)
				if t3.toys then
					pcall(t3.toys, "toggle", true)
				end
				if t3.snowbear then
					pcall(t3.snowbear)
				end
				if t3.roboparty then
					pcall(t3.roboparty)
				end
				if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
				if t6 and t6.status then
					t6.status(true, "Beesmas: ALL quest farming functions enabled")
				end
				if u43 then
					u43("Beesmas Farming", "Enabled ALL Beesmas quest objectives, bears, toys, Snowbear, Robo Party & Stick Bug.")
				end
			end)
		end
		v3817("All On", beesmasQuestBox, function()
			for _, def in ipairs(_bqDefList) do
				_applyBqDef(def, true)
				if t8._bqSwitches[def.k] then pcall(t5.ToggleSwitch, t8._bqSwitches[def.k], true, true) end
			end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
			if t3.quests then pcall(t3.quests) end
		end)
		v3817("All Off", beesmasQuestBox, function()
			for _, def in ipairs(_bqDefList) do
				_applyBqDef(def, false)
				if t8._bqSwitches[def.k] then pcall(t5.ToggleSwitch, t8._bqSwitches[def.k], false, true) end
			end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
			if t3.quests then pcall(t3.quests) end
		end)
		for _, def in ipairs(_bqDefList) do
			local dRef = def
			t8._bqSwitches[dRef.k] = v3818(dRef.label, beesmasQuestBox, function(on)
				_applyBqDef(dRef, on)
				if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
				if t3.quests then pcall(t3.quests) end
			end, t12.beesmasQuests, dRef.k)
		end
		t5.ToggleFolder(beesmasQuestBox, false)
		local function v4606(p726)
			t3.quests()
			if p726 and not autoquest.enabled then
				t5.ToggleSwitch(quests.enabled, true)
			end
		end
		local mainQuestToggles = v3816("Main Quest Toggles", Quests)
		if Value3 then
			quests.beebear = v3818("Auto Bee Bear", mainQuestToggles, v4606, autoquest, "beebear")
			quests.gummybear = v3818("Auto Gummy Bear", mainQuestToggles, v4606, autoquest, "gummybear")
			quests.stickbug = v3818("Auto Stick Bug", mainQuestToggles, v4606, autoquest, "stickbug")
		end
		for _, v in ipairs({
				{
					"Auto Black Bear",
					"blackbear"
				},
				{
					"Auto Mother Bear",
					"motherbear"
				},
				{
					"Auto Panda Bear",
					"pandabear"
				},
				{
					"Auto Science Bear",
					"sciencebear"
				},
				{
					"Auto Dapper Bear",
					"dapperbear"
				},
				{
					"Auto Onett",
					"onett"
				},
				{
					"Auto Spirit Bear",
					"spiritbear"
				}
			}) do
			local v4610 = v[2]
			quests[v4610] = v3818(v[1], mainQuestToggles, v4606, autoquest, v4610)
		end
		if v98 then
			local mGrid = instanceNew("UIGridLayout")
			mGrid.CellSize = UDim2.new(0.5, - 3, 0, 22)
			mGrid.CellPadding = UDim2.fromOffset(4, 3)
			mGrid.SortOrder = Enum.SortOrder.LayoutOrder
			local oldL = mainQuestToggles.Box:FindFirstChildOfClass("UIListLayout")
			if oldL then oldL:Destroy() end
			mGrid.Parent = mainQuestToggles.Box
			t5.ToggleFolder(mainQuestToggles, true)
		end
		local repeatableQuestToggles = v3816("Repeatable Quest Toggles", Quests)
		for _, v in ipairs({
				{
					"Auto Black Bear",
					"blackbear2"
				},
				{
					"Auto Brown Bear",
					"brownbear"
				},
				{
					"Auto Bucko Bee",
					"buckobee"
				},
				{
					"Auto Riley Bee",
					"rileybee"
				},
				{
					"Auto Honey Bee",
					"honeybee"
				},
				{
					"Auto Polar Bear",
					"polarbear"
				}
			}) do
			local v4614 = v[2]
			quests[v4614] = v3818(v[1], repeatableQuestToggles, v4606, autoquest, v4614)
		end
		if v98 then
			local rGrid = instanceNew("UIGridLayout")
			rGrid.CellSize = UDim2.new(0.5, - 3, 0, 22)
			rGrid.CellPadding = UDim2.fromOffset(4, 3)
			rGrid.SortOrder = Enum.SortOrder.LayoutOrder
			local oldRL = repeatableQuestToggles.Box:FindFirstChildOfClass("UIListLayout")
			if oldRL then oldRL:Destroy() end
			rGrid.Parent = repeatableQuestToggles.Box
			t5.ToggleFolder(repeatableQuestToggles, true)
		end
		local feedSettings = questSettings
		quests.feedbees = v3818("Feed Bees", feedSettings, t3.quests, autoquest, "feedbees")
		quests.levelbees = v3818("Level Up Bees", feedSettings, t3.quests, autoquest, "levelbees")
		quests.treats = v3818("Purchase Treats To Level Up", feedSettings, t3.quests, autoquest, "treats")
		quests.rj = v3818("Use Royal Jelly", feedSettings, t3.quests, autoquest, "rj")
		quests.rjbl = v3820("Allowed Bees To RJ", feedSettings, {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee"
		}, nil, t3.quests, autoquest, "rjbl", {
			Multiple = true,
			Blacklist = true
		})
		if v98 then
			t5.ToggleFolder(feedSettings, true)
		end
	end
end
