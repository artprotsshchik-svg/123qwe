-- [AtlasV2 Module] 05_ui/06_tab_combat.luau
-- Domain: ui | Orig Lines: 67169-67716 | Combat, Bosses, Monsters, Stick Bug Challenge controls & distances
	local v4569, combat2, amulet
	do
		local Combat
		Combat, v4569 = v3815("Combat", "rbxassetid://2314214749", true)
		combat2 = t12.combat
		amulet = t12.amulet
		local t293 = {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear"
		}
		local Combat2 = v3816("Combat", Combat)
		combat.demonmask = v3818("Auto Demon Mask", Combat2, t3.mask, combat2, "demonmask", {
			Tooltip = "Default mask is located in\nconvert settings"
		})
		combat.dmwhitelist = v3820("Demon Mask Whitelist", Combat2, t293, nil, nil, combat2, "dmwhitelist", {
			Multiple = true
		})
		combat.stingers = v3818("Auto Stingers", Combat2, nil, combat2, "stingers")
		combat.stingers2 = v3820("Stingers Whitelist", Combat2, t293, nil, nil, combat2, "stingers2", {
			Multiple = true
		})
		table.remove(t293, 2)
		table.remove(t293, 3)
		table.remove(t293, 8)
		combat.starsaw = v3818("Auto Star Saw", Combat2, nil, combat2, "starsaw")
		combat.starsaw2 = v3820("Star Saw Whitelist", Combat2, t293, nil, nil, combat2, "starsaw2", {
			Multiple = true
		})
		combat.mobsAfterFarm = v3818("Farm Mobs After Farm Cycle", Combat2, nil, combat2, "mobsAfterFarm")
		combat.coconutShieldRisk = v3818("Emergency Coconut Shield Risk", Combat2, nil, combat2, "coconutShieldRisk", {
			Tooltip = "Allows close-range risk when Coconut Shield is active\nfor Mondo Chick, Coconut Crab, Stump Snail & Stick Bug.\nOn Coconut Crab, when at full HP and shield is off cooldown, walks up to the enemy until damage/shield proc is detected, then resumes dodging.\nNever enabled for Tunnel Bear (one-shot)."
		})
		if combat2.showMobDodgeCyl == nil then combat2.showMobDodgeCyl = false end
		combat.showMobDodgeCyl = v3818("Show Dodge Distance (Mobs)", Combat2, function(on)
			if not on and t18 and t18._clearMobDodgeCyls then pcall(t18._clearMobDodgeCyls) end
		end, combat2, "showMobDodgeCyl", {
			Tooltip = "Shows tall red keep-out cylinders around active mobs.\nIf inside a cylinder, the character tries to run OUT; if outside, avoids entering."
		})
		combat.craboil = v3818("Auto Oil (Coconut Crab)", Combat2, nil, combat2, "craboil", {
			BoostIcon = _G.AtlasBoostIcons["Oil"],
			Tooltip = "Smartly uses Oil during Coconut Crab fight if not already active."
		})
		if t12.stickbug and t12.stickbug.oil == nil then t12.stickbug.oil = false end
		combat.sb_oil = v3818("Auto Oil (Stick Bug)", Combat2, nil, t12.stickbug, "oil", {
			BoostIcon = _G.AtlasBoostIcons and _G.AtlasBoostIcons["Oil"],
			Tooltip = "Uses Oil during Stick Bug if neither Oil nor Super Smoothie is already active."
		})
		t5.ToggleFolder(Combat2, true)
		combat2.mobESP = false
		-- Smart Dodge tab removed: dodging is built-in & automatic per boss/mob profile
		combat2.smartdodge = true
		combat2.smartdodgejump = false
		combat2.safecbtokens = true
		if combat2.safecbextend == nil then combat2.safecbextend = true end
		if combat2.safecbwarnsec == nil then combat2.safecbwarnsec = 4.0 end
		if combat2.coconutShieldRisk == nil then combat2.coconutShieldRisk = false end
		if combat2.snailRefreshBalloon == nil then combat2.snailRefreshBalloon = false end
		if type(combat2.snailInterrupts) ~= "table" then
			combat2.snailInterrupts = {
				["Meteor Shower"] = true,
				["Balloon Refresh (<=10m)"] = true,
				["Claim Quests"] = true,
				["Bosses"] = true,
				["Planters"] = true,
				["Toys"] = false,
			}
		end
		if combat2.mobsAfterFarm == nil then combat2.mobsAfterFarm = true end
		if t12.toys and t12.toys.honeystormMode == nil then t12.toys.honeystormMode = "Both" end
		if t12.planters and t12.planters.afterBalloon == nil then t12.planters.afterBalloon = true end
		combat.smartdodge = nil
		combat.smartdodgejump = nil
		combat.smartdodgemargin = nil
		combat.safecbtokens = nil
		combat.safecbmargin = nil
		combat.safecbextend = nil
		combat.safecbwarnsec = nil
		combat.safecbshow = nil
		-- All other Mob / Avoid Zones ESP visuals & UI remain disabled; cylinder ESP is controlled by showMobDodgeCyl.
		combat2.mobESP = false
		combat2.showattackboxes = false
		combat2.showmobpredict = false
		combat2.showtraps = false
		if type(combat2.avoidCfg) ~= "table" then
			combat2.avoidCfg = {enabled = false, showLabels = false, selected = "Ladybug", cats = {}}
		end
		combat2.avoidCfg.enabled = false
		combat2.avoidCfg.showLabels = false
		combat.avoidUi = nil
		combat._syncAvoidEditors = nil
		if t10 and t10.attackboxes then
			pcall(t10.attackboxes, true)
		end
		local bossTimers = v3816("Boss Timers", Combat, v4569)
		local v4576 = v3814("Commando Chick: 0?", bossTimers)
		local v4577 = v3814("Coconut Crab: 0?", bossTimers)
		local v4578 = v3814("Tunnel Bear: 0?", bossTimers)
		local v4579 = v3814("King Beetle: 0?", bossTimers)
		local v4580 = v3814("Stump Snail: 0?", bossTimers)
		local v4580w = v3814("Werewolf: 0?", bossTimers)
		local function v4581(p722, p723)
			local v4582 = u60(ClientMonsterTools.GetSpawnerCooldown, p722)
			if not v4582 then
				return
			end
			local v4583 = u60(ClientStatCache.Get, nil, {
				"MonsterTimes",
				p722
			})
			if not v4583 or not (p723 - v4583 <= v4582) then
				return
			end
			local v4584 = v4582 -(p723 - v4583)
			if v4584 / 60 >= 60 then
				return string.format("%02i:%02i:%02i", math.floor(v4584 / 60 / 60), math.floor(v4584 / 60 % 60), math.floor(v4584 % 60))
			end
			if v4584 > 60 then
				return string.format("%02i:%02i", math.floor(v4584 / 60), math.floor(v4584 % 60))
			end
			return math.floor(v4584) .. "s"
		end
		t9:Add("mobtimers", function()
			while true do
				if not (_AtlasCore and _AtlasCore.Active and ScreenGui and ScreenGui.Parent) then
					break
				end
				local now2 = os.time()
				v4576.Text = "Commando Chick: " ..(v4581("Commando Chick", now2) or "✅")
				v4577.Text = "Coconut Crab: " ..(v4581("CoconutCrab", now2) or "✅")
				v4578.Text = "Tunnel Bear: " ..(v4581("TunnelBear", now2) or "✅")
				v4579.Text = "King Beetle: " ..(v4581("King Beetle Cave", now2) or "✅")
				v4580.Text = "Stump Snail: " ..(v4581("StumpSnail", now2) or "✅")
				v4580w.Text = "Werewolf: " ..(v4581("WerewolfCave", now2) or "✅")
				wait(5)
			end
		end)
		_G._AtlasGetBossTimersSnapshot = function()
			local now2 = os.time()
			local defs = {
				{name = "Commando Chick", key = "Commando Chick", icon = "rbxassetid://5834510027", color = Color3.fromRGB(255, 138, 102)},
				{name = "Coconut Crab",   key = "CoconutCrab",    icon = "rbxassetid://3012679515", color = Color3.fromRGB(118, 208, 255)},
				{name = "Tunnel Bear",    key = "TunnelBear",     icon = "rbxassetid://1472425802", color = Color3.fromRGB(218, 174, 122)},
				{name = "King Beetle",    key = "King Beetle Cave", icon = "rbxassetid://2036277795", color = Color3.fromRGB(142, 224, 168)},
				{name = "Stump Snail",    key = "StumpSnail",     icon = "rbxassetid://2569349995", color = Color3.fromRGB(196, 152, 255)},
				{name = "Werewolf",       key = "WerewolfCave",   icon = "rbxassetid://2314214749", color = Color3.fromRGB(168, 182, 212)},
			}
			local out = {}
			if t18 then
				local mondoLive = (typeof(t18.mondo) == "Instance" and t18.mondo.Parent ~= nil)
				if mondoLive then
					table.insert(out, {
						name = "Mondo Chick",
						live = true,
						ready = true,
						remSec = 0,
						cdSec = 0,
						badge = "LIVE",
						sub = "Mountain Top Field",
						icon = "rbxassetid://4866023853",
						color = Color3.fromRGB(255, 208, 92),
					})
				end
				local vicSrc = (type(t18.viciousgifted) == "table" and next(t18.viciousgifted) ~= nil) and t18.viciousgifted or ((type(t18.vicious) == "table" and next(t18.vicious) ~= nil) and t18.vicious or nil)
				if vicSrc then
					local isGifted = (vicSrc == t18.viciousgifted)
					local vFld = "Active"
					for instV in vicSrc do
						if typeof(instV) == "Instance" and instV.Parent and v67 then
							local okP, pv = pcall(function() return instV:IsA("Model") and instV:GetPivot().Position or instV.Position end)
							if okP and pv then vFld = tostring(v67(pv) or "Active"); break end
						end
					end
					table.insert(out, {
						name = isGifted and "Gifted Vicious" or "Vicious Bee",
						live = true,
						ready = true,
						remSec = 0,
						cdSec = 0,
						badge = "LIVE",
						sub = vFld,
						icon = "rbxassetid://2314214749",
						color = isGifted and Color3.fromRGB(255, 214, 96) or Color3.fromRGB(118, 198, 255),
					})
				end
			end
			for _, d in ipairs(defs) do
				local cd = tonumber(u60(ClientMonsterTools.GetSpawnerCooldown, d.key)) or 0
				local lastT = tonumber(u60(ClientStatCache.Get, nil, {"MonsterTimes", d.key})) or nil
				local rem = 0
				if cd > 0 and lastT and (now2 - lastT <= cd) then
					rem = math.max(0, cd - (now2 - lastT))
				end
				local ready = (rem <= 0)
				local badge
				if ready then
					badge = "READY"
				elseif rem >= 3600 then
					badge = string.format("%02d:%02d:%02d", math.floor(rem / 3600), math.floor(rem / 60 % 60), math.floor(rem % 60))
				elseif rem >= 60 then
					badge = string.format("%02d:%02d", math.floor(rem / 60), math.floor(rem % 60))
				else
					badge = math.floor(rem) .. "s"
				end
				table.insert(out, {
					name = d.name,
					live = false,
					ready = ready,
					remSec = rem,
					cdSec = cd,
					pct = (cd > 0 and not ready) and math.clamp(1 - rem / cd, 0, 1) or 1,
					badge = badge,
					sub = ready and "Spawned / Available" or "Respawning",
					icon = d.icon,
					color = ready and Color3.fromRGB(98, 232, 158) or d.color,
				})
			end
			return out
		end
		if v98 then
			t5.ToggleFolder(bossTimers, true)
		end
		local Bosses = v3816("Bosses", Combat)
		local function v4587()
			t3.tunnelbear()
			t3.kingbeetle()
		end
		combat.babylove = v3818("Wait For Baby Love", Bosses, v4587, combat2, "babylove", {
			BoostIcon = _G.AtlasBoostIcons["Baby Love"]
		})
		combat.babylovefarm = v3818("Farm Baby Love", Bosses, v4587, combat2, "babylovefarm", {
			Icon = "rbxassetid://10709812485",
			BoostIcon = _G.AtlasBoostIcons["Baby Love"]
		})
		combat.tunnelbear = v3818("Auto Kill Tunnel Bear", Bosses, t3.tunnelbear, combat2, "tunnelbear")
		combat.kingbeetle = v3818("Auto Kill King Beetle", Bosses, t3.kingbeetle, combat2, "kingbeetle")
		combat.kbamulet = v3818("Auto King Beetle Amulet", Bosses, nil, amulet, "kb")
		combat.kbamuletold = v3818("Auto Keep Old", Bosses, nil, amulet, "kbold")
		v3823("Configure Amulet", "King Beetle Amulet", Bosses, amulet, "kb2")
		local Monsters = v3816("Monsters", Combat)
		combat.avoidmobs = v3818("Auto Avoid Mobs", Monsters, nil, combat2, "avoidmobs")
		combat.aphid = v3818("Auto Kill Aphid", Monsters, nil, combat2, "aphid")
		for _, v in ipairs({
				{
					"Auto Kill Ladybug",
					"ladybug"
				},
				{
					"Auto Kill Rhino Beetle",
					"beetle"
				},
				{
					"Auto Kill Spider",
					"spider"
				},
				{
					"Auto Kill Mantis",
					"mantis"
				},
				{
					"Auto Kill Scorpion",
					"scorpion"
				},
				{
					"Auto Kill Werewolf",
					"werewolf"
				}
			}) do
			local v4591 = v[2]
			combat[v4591] = v3818(v[1], Monsters, function(p724)
				t3.mobs(v4591, p724)
			end, combat2, v4591)
		end
		local function v4592()
			t18.viciousold = nil
			t1:Cancel("vicious", combat2.vicious and (next(t18.vicious) or next(t18.viciousgifted)) and true, t1.task1, "cancelled", true)
		end
		local viciousBee = v3816("Vicious Bee", Combat)
		combat.vicious = v3818("Auto Kill Vicious Bee", viciousBee, v4592, combat2, "vicious")
		combat.viciousdaily = v3818("Daily Reward Only", viciousBee, v4592, combat2, "viciousdaily", {
			Icon = "rbxassetid://10709812485"
		})
		combat.viciousgifted = v3818("Gifted Vicious Only", viciousBee, v4592, combat2, "viciousgifted", {
			Icon = "rbxassetid://10709812485"
		})
		combat.viciousignore = v3818("Ignore Daily If Gifted", viciousBee, v4592, combat2, "viciousignore", {
			Icon = "rbxassetid://10709812485"
		})
		combat.viciousmin = v3821("Min Level", viciousBee, v4592, 1, 12, combat2, "viciousmin", {
			Left = true
		})
		combat.viciousmax = v3821("Max Level", viciousBee, v4592, 1, 12, combat2, "viciousmax", {
			Left = true
		})
		local windyBee = v3816("Windy Bee", Combat, v4569)
		v3814("This is not done yet", windyBee)
		combat.windy = v3818("Auto Kill Windy Bee", windyBee, nil, combat2, "windy")
		combat.windymin = v3821("Min Level", windyBee, nil, 1, 25, combat2, "windymin", {
			Left = true
		})
		combat.windymax = v3821("Max Level", windyBee, nil, 1, 25, combat2, "windymax", {
			Left = true
		})
		combat.windydegrade = v3818("Stop Farming Degraded Loot", windyBee, nil, combat2, "windydegrade")
		combat.windymaxkills = v3821("Max Daily Kills", windyBee, nil, 1, 20, combat2, "windymaxkills", {
			Left = true
		})
		combat.vialsdonate = v3818("Auto Donate Cloud Vials", windyBee, function()
			if t3.windshrine then t3.windshrine() end
		end, combat2, "vialsdonate", {
			Tooltip = "Donates Cloud Vials to Wind Shrine (works even if Auto Toys is OFF)."
		})
		combat.vialsmin = v3821("Min Amount To Donate", windyBee, function()
			if t3.windshrine then t3.windshrine() end
		end, 1, 10, combat2, "vialsmin", {
			Left = true
		})
		if combat2.windydonate == nil then
			combat2.windydonate = false
		end
		if not combat2.windydonateitem then
			combat2.windydonateitem = "FieldDice"
		end
		if not combat2.windydonateamt then
			combat2.windydonateamt = 1
		end
		combat.windydonate = v3818("Auto Donate To Spawn Windy", windyBee, function()
			if t3.windshrine then t3.windshrine() end
		end, combat2, "windydonate", {
			Tooltip = "Donates an item to Wind Shrine to spawn Wild Windy Bee\n(skips if Windy Bee is already alive; works even if Auto Toys is OFF)."
		})
		combat.windydonateitem = v3820("Spawn Donate Item", windyBee, {
			"FieldDice",
			"StarJelly",
			"Glitter",
			"Oil",
			"Enzymes",
			"RedExtract",
			"BlueExtract",
			"Gumdrops",
			"Treat"
		}, nil, function()
			if t3.windshrine then t3.windshrine() end
		end, combat2, "windydonateitem", {
			Full = true
		})
		combat.windydonateamt = v3821("Spawn Donate Amount", windyBee, function()
			if t3.windshrine then t3.windshrine() end
		end, 1, 10, combat2, "windydonateamt", {
			Left = true,
			Tooltip = "For Treat, amount is multiplied by 500 (e.g. 2 = 1000 Treats)."
		})
		local coconutCrab = v3816("Coconut Crab", Combat)
		combat.crab = v3818("Auto Kill Coconut Crab", coconutCrab, t3.crab, combat2, "crab")
		if combat2.crabFocusPrep == nil then combat2.crabFocusPrep = (combat2.crabBuffPrep == true) end
		if combat2.crabRagePrecisePrep == nil then combat2.crabRagePrecisePrep = (combat2.crabBuffPrep == true) end
		local crabPrepLbl = v3814("Prep: P 0/10 | F 0/10 | R 0/4 | M 0/3", coconutCrab)
		combat.crabFocusPrep = v3818("Prep Focus 10/10 (Pepper Patch)", coconutCrab, function(on)
			if not on and not combat2.crabRagePrecisePrep then combat2.crabBuffPrep = false end
		end, combat2, "crabFocusPrep", {
			Tooltip = "Separately farms & refreshes Focus 10/10 on Pepper Patch right BEFORE Coconut Crab (20s buff, runs LAST).\nSmartly prefers direct Focus tokens when <=7s left."
		})
		combat.crabRagePrecisePrep = v3818("Prep Rage & Precision (Pepper Patch)", coconutCrab, function(on)
			if not on and not combat2.crabFocusPrep then combat2.crabBuffPrep = false end
		end, combat2, "crabRagePrecisePrep", {
			Tooltip = "Separately farms Precision 10/10 (if Precise Bee in hive) and Rage 4/4 on Pepper Patch before Coconut Crab.\nRuns BEFORE Focus since Precision (60s) & Rage (45s) last longer."
		})
		t9:Add("crabPrepHud", function()
			while crabPrepLbl and crabPrepLbl.Parent do
				pcall(function()
					local function st(nm)
						if not BuffTile or not BuffTile.GetBuffInfo then return 0 end
						local _, s = u60(BuffTile.GetBuffInfo, nm)
						return type(s) == "number" and math.floor(s) or 0
					end
					local marks = 0
					if t18 and t18.mark then
						for _ in t18.mark do marks += 1 end
					end
					crabPrepLbl.Text = string.format("Prep: P %d/10 | F %d/10 | R %d/4 | M %d/3", st("Precision"), st("Focus"), st("Rage"), math.min(marks, 3))
				end)
				task.wait(1)
			end
		end)
		local mondoChick = v3816("Mondo Chick", Combat)
		combat.mondo = v3818("Auto Kill Mondo Chick", mondoChick, t3.mondo, combat2, "mondo")
		combat.lootmondo = v3818("Collect Mondo Chick Loot", mondoChick, nil, combat2, "lootmondo")
		combat.mondotime = v3821("Time To Kill Mondo Chick At (minutes)", mondoChick, t3.mondo, 1, 15, combat2, "mondotime", {
			Left = true
		})
		combat.mondoprep = v3818("Prepare To Kill Mondo Chick", mondoChick, t3.mondo, combat2, "mondoprep")
		combat.mondopreptime = v3821("Time Before Spawning (seconds)", mondoChick, t3.mondo, 1, 60, combat2, "mondopreptime", {
			Left = true
		})
		local antChallenge = v3816("Ant Challenge", Combat, v4569)
		combat.ant = v3818("Auto Ant Challenge", antChallenge, t3.antchallenge, combat2, "ant")
		combat.antpass = v3818("Auto Buy Ant Pass", antChallenge, t3.antchallenge, combat2, "antpass")
		if combat2.antExtraDist == nil then combat2.antExtraDist = 4 end
		if combat2.antFarmLobs == nil then combat2.antFarmLobs = true end
		if combat2.antTokenESP == nil then combat2.antTokenESP = true end
		if combat2.antLobESP == nil then combat2.antLobESP = true end
		combat.antFarmLobs = v3818("Farm Lobs (Max Priority)", antChallenge, nil, combat2, "antFarmLobs", {
			Tooltip = "Priority order:\n1. Dodge damage (lawnmowers + ants + extra margin)\n2. Farm Lobs maximally (when ON)\n3. Normal tokens"
		})
		combat.antExtraDist = v3821("Extra Dodge Distance (studs)", antChallenge, nil, 0, 10, combat2, "antExtraDist", {
			Left = true,
			Res = 0.5
		})
		combat.antTokenESP = v3818("Ant Tokens ESP (+Despawn)", antChallenge, nil, combat2, "antTokenESP")
		combat.antLobESP = v3818("Ant Lobs ESP (+Despawn)", antChallenge, nil, combat2, "antLobESP")
		combat.antamulet = v3818("Auto Ant Amulet", antChallenge, nil, amulet, "ant")
		combat.antamuletold = v3818("Auto Keep Old", antChallenge, nil, amulet, "antold")
		v3823("Configure Amulet", "Ant Amulet", antChallenge, amulet, "ant2")
		local stumpSnail = v3816("Stump Snail", Combat, v4569)
		combat.snail = v3818("Train Stump Snail", stumpSnail, t3.snail, combat2, "snail")
		combat.snailRefreshBalloon = v3818("Refresh Balloon Blessing (<=10m)", stumpSnail, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, combat2, "snailRefreshBalloon", {
			Tooltip = "Only runs when Balloon Blessing buff is ACTIVE with <=10 min left (50+ min passed),\nBuoyant Bee is in hive, and no Hive Balloon exists.\nFarms Dandelion Field until a Hive Balloon spawns, then returns."
		})
		combat.snailInterrupts = v3820("Stump Snail — Interrupts", t8._allowInterruptsFolder or stumpSnail, {
			"Meteor Shower",
			"Balloon Refresh (<=10m)",
			"Claim Quests",
			"Bosses",
			"Planters",
			"Toys",
		}, nil, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, combat2, "snailInterrupts", {
			Multiple = true,
			Width = 240,
			Tooltip = "Choose which actions are allowed to interrupt Stump Snail."
		})
		combat.snailamulet = v3818("Auto Shell Amulet", stumpSnail, nil, amulet, "snail")
		combat.snailold = v3818("Auto Keep Old", stumpSnail, nil, amulet, "snailold")
		v3823("Configure Amulet", "Shell Amulet", stumpSnail, amulet, "snail2")
		local commandoChick = v3816("Commando Chick", Combat)
		combat.killcommando = v3818("Auto Kill Commando Chick", commandoChick, t3.commando, combat2, "killcommando")
		combat.commandoshell = v3818("Respawn When Shell", commandoChick, nil, combat2, "commandoshell")
		combat.commandohelp = v3818("Help Alt", commandoChick, t3.commando, combat2, "commandohelp")
		local stickBug = v3816("Stick Bug Challenge", Combat)
		local stickbugCfg = t12.stickbug
		stickbugCfg.circle = false
		stickbugCfg.orbitRadius = nil
		stickbugCfg.orbitHeight = nil
		stickbugCfg.orbitSpeed = nil
		if stickbugCfg.tokenPriority == nil then stickbugCfg.tokenPriority = true end
		if stickbugCfg.spawnInterval == nil then stickbugCfg.spawnInterval = 2 end
		if stickbugCfg.spawnTickets == nil then stickbugCfg.spawnTickets = false end
		if stickbugCfg.ticketSpawns == nil then stickbugCfg.ticketSpawns = 1 end
		combat.sb_enabled = v3818("Enable Stick Bug Challenge", stickBug, t3.stickbug, stickbugCfg, "enabled")
		v3818("Priority Combat Tokens", stickBug, nil, stickbugCfg, "tokenPriority")
		combat.sb_spawn = v3818("Auto Spawn (Daily / Free)", stickBug, function()
			if t3.stickbug then t3.stickbug() end
		end, stickbugCfg, "spawn", {
			Tooltip = "Checks free daily Stick Bug entry (respects StickBugFreeEntry server cooldown) and retries periodically."
		})
		combat.sb_spawnTickets = v3818("Auto Spawn (Tickets)", stickBug, function(on)
			if on and _G._AtlasResetSbTicketRem then
				_G._AtlasResetSbTicketRem(stickbugCfg.ticketSpawns or 1)
			end
			if t3.stickbug then t3.stickbug() end
		end, stickbugCfg, "spawnTickets")
		combat.sb_ticketSpawns = v3821("Ticket Spawn Count", stickBug, function(val)
			if _G._AtlasResetSbTicketRem then
				_G._AtlasResetSbTicketRem(val)
			end
		end, 1, 10, stickbugCfg, "ticketSpawns", {Left = true, Res = 1})
		_G._AtlasSyncSbTicketUI = function(state)
			if combat.sb_spawnTickets then
				t5.ToggleSwitch(combat.sb_spawnTickets, state == true, true)
			end
		end
		if stickbugCfg.oil == nil then stickbugCfg.oil = false end
		if stickbugCfg.smartTotemSkip == nil then stickbugCfg.smartTotemSkip = true end
		if stickbugCfg.useWhirligig == nil then stickbugCfg.useWhirligig = true end
		combat.sb_totem = v3818("Destroy Totems", stickBug, nil, stickbugCfg, "totem")
		combat.sb_smartTotemSkip = v3818("Skip Taken Totems", stickBug, nil, stickbugCfg, "smartTotemSkip", {
			Tooltip = "Skips a totem if another player is already on its field or heading straight toward it."
		})
		combat.sb_whirligig = v3818("Use Whirligig (Movement)", stickBug, nil, stickbugCfg, "useWhirligig", {
			Tooltip = "Uses Whirligig as a shortcut when returning to Hive significantly shortens travel to the next Stick Bug field."
		})
		if stickbugCfg.lootStickBug == nil then stickbugCfg.lootStickBug = (stickbugCfg.loot ~= false) end
		if stickbugCfg.lootNymph == nil then stickbugCfg.lootNymph = (stickbugCfg.loot ~= false) end
		if stickbugCfg.lootTotem == nil then stickbugCfg.lootTotem = (stickbugCfg.loot ~= false) end
		if stickbugCfg.picSprinkler == nil then stickbugCfg.picSprinkler = true end
		local function _syncSbLootLegacy()
			stickbugCfg.loot = (stickbugCfg.lootStickBug == true or stickbugCfg.lootNymph == true or stickbugCfg.lootTotem == true)
		end
		_syncSbLootLegacy()
		combat.sb_picSprinkler = v3818("Sprinkler on 2D Target", stickBug, nil, stickbugCfg, "picSprinkler", {
			Tooltip = "Places your equipped sprinkler right before/while breaking the Stick Bug 2D target (PollenHealthBar)."
		})
		combat.sb_lootStickBug = v3818("Collect Stick Bug Loot", stickBug, _syncSbLootLegacy, stickbugCfg, "lootStickBug")
		combat.sb_lootNymph = v3818("Collect Nymph Loot", stickBug, _syncSbLootLegacy, stickbugCfg, "lootNymph")
		combat.sb_lootTotem = v3818("Collect Totem Loot", stickBug, _syncSbLootLegacy, stickbugCfg, "lootTotem")
		combat.sb_maintain = v3818("Maintain Nymph Blessing", stickBug, nil, stickbugCfg, "maintain")
		if stickbugCfg.sbDist == nil then stickbugCfg.sbDist = 18.5 end
		if stickbugCfg.nymphDist == nil then stickbugCfg.nymphDist = 15.0 end
		if stickbugCfg.spinnerPad == nil then stickbugCfg.spinnerPad = 5.5 end
		if stickbugCfg.trapDist == nil then stickbugCfg.trapDist = 14.0 end
		if stickbugCfg.dodgeTrigger == nil then stickbugCfg.dodgeTrigger = 5.2 end
		if stickbugCfg.nymphAirIgnore == nil then stickbugCfg.nymphAirIgnore = 16 end
		if stickbugCfg.sbAggroMax == nil then stickbugCfg.sbAggroMax = 42 end
		if stickbugCfg.sbPredictMult == nil then stickbugCfg.sbPredictMult = 1.0 end
		v3814("Distances & Dodge", stickBug)
		combat.sb_dist = v3821("Stick Bug Distance", stickBug, nil, 8, 40, stickbugCfg, "sbDist", {
			Left = true, Res = 0.5,
			Tooltip = "Safe distance (studs) to keep from Stick Bug body during the fight."
		})
		combat.sb_nymphDist = v3821("Nymph Distance", stickBug, nil, 6, 35, stickbugCfg, "nymphDist", {
			Left = true, Res = 0.5,
			Tooltip = "Safe distance (studs) to keep from Stick Nymphs."
		})
		combat.sb_spinnerPad = v3821("Spinner Extra Distance", stickBug, nil, 1, 18, stickbugCfg, "spinnerPad", {
			Left = true, Res = 0.5,
			Tooltip = "Extra margin (studs) added around rotating Spinner beams and spinning traps."
		})
		combat.sb_trapDist = v3821("Trap / Spike Distance", stickBug, nil, 6, 30, stickbugCfg, "trapDist", {
			Left = true, Res = 0.5,
			Tooltip = "Safe radius (studs) around field traps, splinters, and spikes."
		})
		combat.sb_dodgeTrigger = v3821("Dodge Trigger Margin", stickBug, nil, 1, 15, stickbugCfg, "dodgeTrigger", {
			Left = true, Res = 0.5,
			Tooltip = "How early (studs before hitting a keep-away zone) active sidestep dodging starts."
		})
		combat.sb_nymphAirIgnore = v3821("Ignore Falling Nymphs (Y)", stickBug, nil, 6, 35, stickbugCfg, "nymphAirIgnore", {
			Left = true, Res = 1,
			Tooltip = "Ignores airborne Nymphs higher than this many studs above the field."
		})
		combat.sb_aggroMax = v3821("Max Bee Aggro Range", stickBug, nil, 24, 75, stickbugCfg, "sbAggroMax", {
			Left = true, Res = 1,
			Tooltip = "Maximum distance (studs) from Stick Bug/Nymphs before pulling back so bees keep attacking."
		})
		combat.sb_predictMult = v3821("Threat Prediction Scale", stickBug, nil, 0.5, 2.0, stickbugCfg, "sbPredictMult", {
			Left = true, Res = 0.1,
			Tooltip = "Scales how far ahead (0.5x-2.0x) Stick Bug dashes, Nymphs, and Spinner rotations are predicted."
		})
		local snowbearFolder = v3816("Snowbear", Combat)
		combat.snowbear = v3818("Auto Snowbear", snowbearFolder, t3.snowbear, t12.beesmas, "snowbear")
		local roboPartyFolder = v3816("Robo Party", Combat)
		combat.roboparty = v3818("Auto Robo Party", roboPartyFolder, t3.roboparty, t12.beesmas, "roboparty")
		combat.partyspawn = v3818("Auto Spawn Robo Party", roboPartyFolder, nil, t12.beesmas, "partyspawn")
		combat.partymobsbl2 = v3820("Blacklisted Mobs", roboPartyFolder, {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito"
		}, nil, nil, t12.beesmas, "partymobsbl2", {
			Multiple = true
		})
	end
