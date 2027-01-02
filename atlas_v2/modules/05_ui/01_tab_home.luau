-- [AtlasV2 Module] 05_ui/01_tab_home.luau
-- Domain: ui | Orig Lines: 50116-51224 | Home & Server tab
	do
		local home = {}
		t8.home = home
		local Home = v3815("Home", "rbxassetid://1472135114", nil, true)
		local Home2 = v3816("Home", Home)
		home.uptime = v3814("Uptime: 00:00:00", Home2)
		home.server_uptime = v3814("Server Uptime: 00:00:00", Home2)
		local metrics = v3814("FPS: --   Ping: -- ms", Home2)
		v3813(Home2)
		do
			local prev = _G.AtlasHoneyTracker
			if prev and prev._conn then
				pcall(function() prev._conn:Disconnect() end)
				prev._conn = nil
			end
		end
		local _honey
		do
			local SUFFIXES = {"k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N"}
			local tracker = {
				startTime = os.clock(),
				startHoney = nil,
				lastHoney = nil,
				farmed = 0,
				spent = 0,
				_bound = false,
				_conn = nil,
				_honeyObj = nil,
			}
			local function readHoneyNow()
				local cs = LocalPlayer and LocalPlayer:FindFirstChild("CoreStats")
				local h = cs and cs:FindFirstChild("Honey")
				return (h and tonumber(h.Value)) or nil
			end
			function tracker.formatAbs(n)
				local v = math.abs(math.round(tonumber(n) or 0))
				if v < 1000 then
					return tostring(v)
				end
				local idx = 0
				local num = v
				while num >= 1000 and idx < #SUFFIXES do
					num /= 1000
					idx += 1
				end
				return tostring(math.floor(num * 100) / 100) ..(SUFFIXES[idx] or "?")
			end
			function tracker.formatSigned(n, forcePlus)
				local r = math.round(tonumber(n) or 0)
				if r == 0 then
					return "0"
				end
				if r < 0 then
					return "-" .. tracker.formatAbs( - r)
				end
				return (forcePlus and "+" or "") .. tracker.formatAbs(r)
			end
			function tracker.update(cur)
				if cur == nil then
					cur = readHoneyNow()
				end
				if cur == nil then return end
				if tracker.lastHoney == nil then
					tracker.startHoney = cur
					tracker.lastHoney = cur
					tracker.farmed = 0
					tracker.spent = 0
					return
				end
				local delta = cur - tracker.lastHoney
				if delta > 0 then
					tracker.farmed += delta
				elseif delta < 0 then
					tracker.spent += - delta
				end
				tracker.lastHoney = cur
			end
			function tracker.bind()
				local ok = pcall(function()
					local cs = LocalPlayer and LocalPlayer:FindFirstChild("CoreStats")
					local h = cs and cs:FindFirstChild("Honey")
					if not h then return end
					if tracker._bound and tracker._honeyObj == h and tracker._conn then return end
					if tracker._conn then
						pcall(function() tracker._conn:Disconnect() end)
						tracker._conn = nil
					end
					tracker._honeyObj = h
					tracker.update(tonumber(h.Value))
					tracker._bound = true
					tracker._conn = h:GetPropertyChangedSignal("Value"):Connect(function()
						tracker.update(tonumber(h.Value))
					end)
					if _AtlasCore and _AtlasCore.RegisterCleanup and not tracker._cleanupRegistered then
						tracker._cleanupRegistered = true
						_AtlasCore.RegisterCleanup(function()
							if tracker._conn then
								pcall(function() tracker._conn:Disconnect() end)
								tracker._conn = nil
							end
						end)
					end
				end)
				return ok
			end
			function tracker.reset()
				tracker.startTime = os.clock()
				local cur = readHoneyNow()
				tracker.startHoney = cur
				tracker.lastHoney = cur
				tracker.farmed = 0
				tracker.spent = 0
			end
			function tracker.get()
				tracker.bind()
				tracker.update()
				local elapsed = math.max(0.001, os.clock()- tracker.startTime)
				local diff = tracker.farmed - tracker.spent
				return {
					farmed = tracker.farmed,
					spent = tracker.spent,
					diff = diff,
					elapsed = elapsed,
					hph = elapsed >= 1 and (tracker.farmed / elapsed * 3600) or 0,
				}
			end
			tracker.reset()
			_honey = tracker
			_G.AtlasHoneyTracker = tracker
		end
		home.farmed_honey = v3814("Farmed Honey: +0", Home2)
		home.farmed_honey.TextColor3 = Color3.fromRGB(116, 232, 148)
		home.spent_honey = v3814("Spent Honey: 0", Home2)
		home.spent_honey.TextColor3 = Color3.fromRGB(255, 132, 132)
		home.honey_per_hour = v3814("Honey Per Hour: 0", Home2)
		home.session_honey = home.farmed_honey
		local _homeStart = os.clock()
		local function _fmtHMSHome(sec)
			sec = math.max(0, math.floor(tonumber(sec) or 0))
			return string.format("%02i:%02i:%02i", sec // 3600, (sec // 60) % 60, sec % 60)
		end
		local function _renderHomeHoney()
			if not _honey then return end
			local hs = _honey.get()
			home.farmed_honey.Text = "Farmed Honey: " .. _honey.formatSigned(hs.farmed, true)
			home.farmed_honey.TextColor3 = Color3.fromRGB(116, 232, 148)
			home.spent_honey.Text = "Spent Honey: " ..(hs.spent > 0 and ("-" .. _honey.formatAbs(hs.spent)) or "0")
			home.spent_honey.TextColor3 = Color3.fromRGB(255, 132, 132)
			home.honey_per_hour.Text = "Honey Per Hour: " .. _honey.formatAbs(hs.hph)
		end
		home.reset_honey = v3817("Reset Session Honey", Home2, function()
			if _honey then
				_honey.reset()
				_honey.bind()
			end
			_homeStart = os.clock()
			now = _homeStart
			home.uptime.Text = "Uptime: 00:00:00"
			home.farmed_honey.Text = "Farmed Honey: +0"
			home.farmed_honey.TextColor3 = Color3.fromRGB(116, 232, 148)
			home.spent_honey.Text = "Spent Honey: 0"
			home.spent_honey.TextColor3 = Color3.fromRGB(255, 132, 132)
			home.honey_per_hour.Text = "Honey Per Hour: 0"
		end)
		if _honey then _honey.bind() end
		local elapsed, frames, _srvTimeObj = 0, 0, nil
		t10:Add("homeMetrics", RunService.RenderStepped:Connect(function(dt)
			if not _AtlasCore.Active or not (ScreenGui and ScreenGui.Parent) then return end
			if not ScreenGui.Enabled then elapsed, frames = 0, 0 return end
			elapsed += dt
			frames += 1
			if elapsed < 1 then return end
			local ping = (_G._AtlasGetPingMs and tostring(_G._AtlasGetPingMs())) or "--"
			metrics.Text = string.format("FPS: %d   Data Ping: %s ms", math.round(frames / elapsed), ping)
			local up = os.clock()- _homeStart
			home.uptime.Text = "Uptime: " .. _fmtHMSHome(up)
			if not _srvTimeObj or not _srvTimeObj.Parent then
				_srvTimeObj = workspace:FindFirstChild("ServerTime")
			end
			local sTime =(_srvTimeObj and tonumber(_srvTimeObj.Value)) or workspace.DistributedGameTime or 0
			home.server_uptime.Text = "Server Uptime: " .. _fmtHMSHome(sTime)
			_renderHomeHoney()
			elapsed, frames = 0, 0
		end))
		local function _atlasHardStopMovement()
			pcall(function()
				if _G.AtlasPriorityLoot and _G.AtlasPriorityLoot.stop then _G.AtlasPriorityLoot.stop() end
			end)
			pcall(function()
				if _G._AtlasInstantCloseGlider then _G._AtlasInstantCloseGlider(0.2) end
			end)
			pcall(function()
				if _G.AtlasMapLoot and _G.AtlasMapLoot.stop then _G.AtlasMapLoot.stop() end
			end)
			pcall(function()
				if _G._AtlasSuperLootLock then _G._AtlasSuperLootLock = false end
			end)
			pcall(function()
				_G.AtlasSmartDodgeActive = false
			end)
			pcall(function()
				if t10 then t10:Cancel("crab") end
			end)
			pcall(function()
				if HumanoidRootPart and HumanoidRootPart.Parent then
					for _, inst in ipairs(HumanoidRootPart:GetChildren()) do
						if inst.Name == "SteeringVelocity" or inst:IsA("BodyVelocity") or inst:IsA("LinearVelocity") then
							pcall(inst.Destroy, inst)
						end
					end
				end
			end)
			pcall(function()
				if Humanoid and Humanoid.Parent then
					Humanoid.Jump = false
					Humanoid:Move(Vector3.zero, false)
					if HumanoidRootPart and HumanoidRootPart.Parent then
						Humanoid:MoveTo(HumanoidRootPart.Position)
					end
				end
			end)
		end
		local function _atlasStopAllTasks(silentToggle)
			u27 = nil
			_G._AtlasStopped = true
			if t18 then t18._stopped = true end
			if t1 then
				t1.status = "Stopped"
				t1.task1 = nil
				t1.task2 = nil
				if t1.context then
					t1.context.cancelled = true
					t1.context.cancelled2 = true
				end
			end
			if t9 then
				if t9:Get("autodig") then
					if t18 then t18._resumeAutoDigOnStart = true end
					pcall(t9.Cancel, t9, "autodig")
				end
				pcall(t9.Cancel, t9, "walkspeed")
				pcall(t9.Cancel, t9, "jump")
				if not (t12 and t12.assist and t12.assist.enabled) then
					pcall(t9.Cancel, t9, "boostassist")
				end
			end
			_atlasHardStopMovement()
			if _G._AtlasReleaseBodyGyro then
				local _baKeepingAim = t12 and t12.assist and t12.assist.enabled and t12.assist.smartToolAim
				pcall(_G._AtlasReleaseBodyGyro, not _baKeepingAim)
			end
			if not silentToggle and home.stop_everything then
				pcall(t5.ToggleSwitch, home.stop_everything, true, true)
			end
		end
		local function _atlasFullStopAndUnload()
			_atlasStopAllTasks()
			if t1 and t1.CancelAll then
				t1:CancelAll()
			end
			if t18 then
				t18.sprinklers = nil
			end
			if u80 then pcall(u80, false) end
			if u79 then pcall(u79, false) end
			_AtlasCore.Active = false
			local sg = _G.atlas or ScreenGui
			if sg and sg.Parent then
				pcall(sg.Destroy, sg)
			else
				if t10 and t10.DisconnectAll then t10:DisconnectAll() end
				if t9 and t9.CancelAll then t9:CancelAll() end
				_AtlasCore.RunCleanup()
				if t4 then
					for k in t4 do
						_AtlasCore.SafeRestore(k)
					end
				end
				_G.loading = nil
				_G.atlas = nil
			end
		end
		_G.AtlasStopTasks = _atlasStopAllTasks
		_G.AtlasFullStop = _atlasFullStopAndUnload
		home.stop_everything = v3818("Stop Everything", Home2, function(p693)
			if p693 then
				_atlasStopAllTasks(true)
				if _AtlasCore and _AtlasCore.Active and t12 and t12.assist and t12.assist.enabled and _G._AtlasStartBoostAssist then
					pcall(_G._AtlasStartBoostAssist)
				end
			else
				_G._AtlasStopped = false
				if t18 then t18._stopped = false end
				u27 = true
				if t1 and t1.context then
					t1.context.cancelled = nil
					t1.context.cancelled2 = nil
				end
				if t1 and t1.status == "Stopped" then
					t1.status = nil
				end
				if t12 and t12.assist and t12.assist.enabled and _G._AtlasStartBoostAssist then
					pcall(_G._AtlasStartBoostAssist)
				end
				if t18 and t18._resumeAutoDigOnStart and t12 and t12.autofarm and t12.autofarm.autodig and t9 and not t9:Get("autodig") then
					t18._resumeAutoDigOnStart = nil
					t9:Add("autodig", function()
						local LocalCollect = t11.LocalCollect
						while RunService.Heartbeat:Wait() do
							if u27 and not u31 and not _G._AtlasScytheHoldDig and not _G._AtlasStopped then
								u60(LocalCollect)
								wait(0.1)
							end
						end
					end)
				end
				if t12 and t12.vars and t12.vars.wsenabled and t3 and t3.walkspeed then
					pcall(t3.walkspeed, true)
				end
			end
		end)
		do
			local _vars = t12 and t12.vars
			if _vars then
				if _vars.scriptToggleKeybind == nil then _vars.scriptToggleKeybind = "F7" end
				if _vars.scriptToggleKeybindSound == nil then _vars.scriptToggleKeybindSound = true end
			end
			local _scRebinding = false
			local _scBindBtn
			local function _playScriptToggleSound(isOn)
				local v = t12 and t12.vars
				if v and v.scriptToggleKeybindSound == false then return end
				pcall(function()
					local ss = game:GetService("SoundService")
					local snd = Instance.new("Sound")
					snd.Name = "AtlasScriptToggleCue"
					snd.SoundId = "rbxasset://sounds/electronicpingshort.wav"
					snd.Volume = 0.45
					snd.PlaybackSpeed = isOn and 1.25 or 0.78
					snd.Parent = ss
					snd:Play()
					task.delay(0.8, function()
						pcall(snd.Destroy, snd)
					end)
				end)
			end
			local function _scFormatBindText()
				if _scRebinding then
					return "Script Bind: Press key... (Esc = clear)"
				end
				local kName = tostring((t12 and t12.vars and t12.vars.scriptToggleKeybind) or "")
				return "Script Bind: " .. (kName ~= "" and kName or "None")
			end
			local function _scUpdateBindBtn()
				if _scBindBtn and _scBindBtn.Instance then
					local txt = _scFormatBindText()
					_scBindBtn.Instance.Text = txt
					local w = TextService:GetTextSize(txt, 13, Enum.Font.GothamBold, Vector2.new(320, 200)).X + 20
					_scBindBtn.Instance.Size = UDim2.fromOffset(w, 20)
				end
			end
			_scBindBtn = v3817(_scFormatBindText(), Home2, function()
				_scRebinding = not _scRebinding
				_scUpdateBindBtn()
			end)
			home.scriptToggleBind = _scBindBtn
			if _vars then
				home.scriptToggleBindSound = v3818("Script Bind Sound", Home2, nil, _vars, "scriptToggleKeybindSound", {
					Tooltip = "Plays a short ON/OFF sound cue when toggling the main script with the keybind."
				})
			end
			t10:Add("scriptToggleKeybind", UserInputService.InputBegan:Connect(function(inp, gpe)
				if not (_AtlasCore and _AtlasCore.Active) then return end
				if UserInputService:GetFocusedTextBox() then return end
				if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
				local v = t12 and t12.vars
				if not v then return end
				if _scRebinding then
					if inp.KeyCode == Enum.KeyCode.Escape or inp.KeyCode == Enum.KeyCode.Backspace then
						v.scriptToggleKeybind = ""
					elseif inp.KeyCode ~= Enum.KeyCode.Unknown then
						v.scriptToggleKeybind = inp.KeyCode.Name
					else
						return
					end
					_scRebinding = false
					_scUpdateBindBtn()
					_playScriptToggleSound(true)
					if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
					return
				end
				if gpe then return end
				local bindName = tostring(v.scriptToggleKeybind or "")
				if bindName ~= "" and inp.KeyCode.Name == bindName then
					local isStopped = (_G._AtlasStopped == true) or (t18 and t18._stopped == true) or (u27 ~= true)
					local nextStopped = not isStopped
					t5.ToggleSwitch(home.stop_everything, nextStopped)
					_playScriptToggleSound(not nextStopped)
				end
			end))
			_G._AtlasUpdateScriptBindUI = _scUpdateBindBtn
		end
		t5.ToggleFolder(Home2, true)
		do(function()
				local server = v3816("Server", Home)
				local status = v3814("Current server", server)
				v3817("Copy Profile Link", server, function()
					local uid = LocalPlayer and LocalPlayer.UserId or 0
					if uid <= 0 then
						status.Text = "User ID unavailable"
						return
					end
					local link = "https://www.roblox.com/users/" .. tostring(uid) .. "/profile"
					local ok, result = pcall(function() return setclipboard(link) end)
					status.Text = ok and result ~= false and "Profile link copied" or link
				end)
				v3817("Rejoin", server, function()
					if t18.manualRejoinFailed then return end
					if game.JobId == "" or game.PlaceId <= 0 then
						status.Text = "Server ID unavailable"
						return
					end
					local function failed(reason)
						t18.manualRejoinFailed = nil
						status.Text = "Rejoin: " .. reason
					end
					t18.manualRejoinFailed = failed
					status.Text = "Rejoining..."
					local ok = pcall(function()
						game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
					end)
					if not ok then
						failed("failed")
					else
						task.delay(30, function()
							if t18 and t18.manualRejoinFailed == failed and status.Parent then failed("timeout") end
						end)
					end
				end)
				local _hopBusy = false
				local function _serverHop(lowest)
					if _hopBusy then return end
					if game.PlaceId <= 0 then
						status.Text = "Place ID unavailable"
						return
					end
					_hopBusy = true
					status.Text = lowest and "Finding lowest server..." or "Finding server..."
					task.spawn(function()
						local okHop, msg = pcall(function()
							local list, cursor = {}, ""
							for _ = 1, 3 do
								local url = string.format(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100%s",
								game.PlaceId,
								cursor ~= "" and ("&cursor=" .. HttpService:UrlEncode(cursor)) or ""
							)
								local okG, raw = pcall(game.HttpGet, game, url)
								if not okG or type(raw) ~= "string" then break end
								local okD, data = pcall(HttpService.JSONDecode, HttpService, raw)
								if not okD or type(data) ~= "table" or type(data.data) ~= "table" then break end
								for _, srv in ipairs(data.data) do
									if type(srv.id) == "string" and srv.id ~= game.JobId and (tonumber(srv.playing) or 0) <(tonumber(srv.maxPlayers) or 0) then
										table.insert(list, srv)
									end
								end
								cursor = type(data.nextPageCursor) == "string" and data.nextPageCursor or ""
								if cursor == "" then break end
							end
							if#list == 0 then return "No available server"end
							table.sort(list, function(a, b)
								return (tonumber(a.playing) or 0) <(tonumber(b.playing) or 0)
							end)
							local pick = list[lowest and 1 or math.random(#list)]
							local okTp = pcall(function()
								game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, pick.id, LocalPlayer)
							end)
							return okTp and ("Joining (" .. tostring(pick.playing) .. "/" .. tostring(pick.maxPlayers) .. ")...") or "Teleport failed"
						end)
						status.Text = okHop and tostring(msg) or "Server hop failed"
						_hopBusy = false
					end)
				end
				v3817("Server Hop", server, function() _serverHop(false) end)
				v3817("Join Lowest", server, function() _serverHop(true) end)
				t5.ToggleFolder(server, true)
			end)() end
	end
	do
		local groups = {
			{"Tools", "Collector", "Petal Wand", "Dark Scythe", "Tide Popper", "Gummyballer"},
			{"Bags", "Accessory", "Coconut Canister"},
			{"Planters", "Eggs", "PlentyPlanter", "PetalPlanter", "HydroponicPlanter", "Heat-TreatedPlanter",
				"PesticidePlanter", "TackyPlanter", "Red ClayPlanter", "Blue ClayPlanter", "CandyPlanter", "PlasticPlanter"},
			{"Belts", "Accessory", "Coconut Belt", "Petal Belt", "Honeycomb Belt"},
			{"Masks", "Accessory", "Gummy Mask", "Diamond Mask", "Demon Mask"},
			{"Boots", "Accessory", "Gummy Boots", "Coconut Clogs"},
			{"Guards", "Accessory", "Cobalt Guard", "Crimson Guard"},
			{"Items", "Blender", table.unpack(t3.blender.names)}
		}
		local categories = {}
		for _, group in ipairs(groups) do
			for i = 3, #group do categories[group[i] ] = group[2] end
		end
		local function calculate(costs, amount, stock, recipe)
			local direct, base, remaining, path = {}, {}, {}, {}
			local function expand(parts, count, depth, prefix, preview)
				assert(depth <= 20 and parts[1], "Missing recipe")
				local nodes, total = {}, 0
				for i, part in ipairs(parts) do
					local key = part.Category == "Honey" and "Honey" or part.Type
					local need = part.Amount * count
					assert(key and need > 0 and need < math.huge and not path[key], "Invalid ingredient")
					if depth == 0 then direct[key] =(direct[key] or 0) + need end
					local have = preview and stock(key) or remaining[key] or stock(key)
					local missing = math.max(0, need - have)
					if not preview then remaining[key] = math.max(0, have - need) end
					local node = {key = key, have = have, need = need, depth = depth, preview = preview,
						id = prefix .. "/" .. i .. ":" .. key}
					table.insert(nodes, node)
					local sub, seconds = recipe(key)
					if sub then
						path[key] = true
						local nested
						node.children, nested = expand(sub, missing > 0 and missing or 1, depth + 1, node.id, preview or missing == 0)
						path[key] = nil
						if not preview and missing > 0 then
							if seconds and seconds > 0 and nested then
								node.time = missing * seconds + nested
								if total then total += node.time end
							else
								total = nil
							end
						end
					elseif not preview then
						base[key] =(base[key] or 0) + need
					end
				end
				return nodes, total
			end
			local tree, seconds = expand(costs, amount, 0, "", false)
			return direct, base, tree, seconds
		end
		local function duration(seconds)
			if not seconds then return "--"end
			local minutes = math.ceil(seconds / 60)
			return minutes >= 60 and string.format("%dh %02dm", minutes // 60, minutes % 60) or minutes .. "m"
		end
		local recipes = {}
		local function ingredients(key)
			if categories[key] ~= "Blender" and not (t11.BlenderRecipes and t11.BlenderRecipes[key]) then return nil end
			if not recipes[key] then
				local def = u60(t11.GetBlenderRecipe, key) or t11.BlenderRecipes[key]
				assert(def and def.Ingredients, "Recipe unavailable")
				recipes[key] = def
			end
			return recipes[key].Ingredients, recipes[key].Time
		end
		local sources = {
			AntPass = {"Free Ant Pass Dispenser (Ant Challenge)", "Ant Pass Shop", "Quest rewards"},
			Bitterberry = {"Puffshrooms", "Mondo Chick", "Pesticide Planter in Strawberry Field (100, 30 d)", "Pepper Patch planters", "Spider Field planters"},
			BlueExtract = {"Blender", "Gifted Bucko Bee quests", "Rhino Beetle", "Memory Match", "Hydroponic Planter", "Hydroponic chain: Blue Flower → Bamboo → Pine Tree → Stump (100, 30 d)"},
			Blueberry = {"Blue Flower Field", "Bamboo Field", "Pine Tree Forest", "Blueberry Dispenser (Blue HQ)", "Rhino Beetle", "Blue-field sprouts", "Blue-field planters"},
			["Box-O-Frogs"] = {"Quest rewards", "Beesmas rewards", "Promo codes"},
			CausticWax = {"Blender", "Plastic Planter in Rose Field", "Candy Planter in Mountain Top", "Red Clay and Blue Clay in Clover Field", "Tacky Planter in Bamboo Field", "Heat-Treated and Hydroponic Planter in Coconut Field", "Petal Planter in Dandelion Field", "Pesticide Planter", "Planter of Plenty"},
			CloudVial = {"Wild Windy Bee", "Memory Match", "Quests", "Promo codes"},
			Coconut = {"Coconut Crab", "Coconut Dispenser", "Coconut Field tokens", "Coconut Field sprouts", "Cub Buddy", "Memory Match", "35 Bee Zone planters"},
			ComfortingVial = {"Nectar Condenser with Comforting Nectar"},
			DiamondEgg = {"Black Bear questline", "Ticket Tent", "Map Treasure", "Rare boss rewards"},
			Enzymes = {"Blender", "Memory Match", "Pineapple Patch sprouts", "Pineapple Patch planters", "Heat-Treated Planter", "Heat-Treated chain: Pineapple ×3 (100, 30 d)"},
			FestiveBean = {"Festive Gift", "Beesmas presents", "Beesmas quests", "Beesmas packs"},
			FieldDice = {"Blender", "Black Bear quests", "Brown Bear quests", "Mondo Chick", "Mythic Meteors", "Memory Match", "Tacky Planter", "Petal Planter", "Promo codes"},
			Glitter = {"Blender", "Fireflies", "Moon Sprouts", "Spirit Bear quests", "Memory Match", "Mythic Meteors", "Petal Planter", "Petal Planter in Dandelion Field"},
			Glue = {"Blender", "Glue Dispenser", "Gummy Sprout", "Spider", "Werewolf", "King Beetle", "Coconut Crab", "Stump Snail", "Armored Aphid", "Puffshrooms", "Robo Bear Challenge", "Candy Planter", "Candy chain: Stump Field ×3 (10, 7 d)", "Black Bear quests", "Brown Bear quests", "Science Bear quests", "Memory Match", "Dandelion Field planters", "Pumpkin Patch planters", "Stump Field planters"},
			GoldEgg = {"Ticket Tent", "Black Bear quests", "Map Treasure", "Rare mob rewards"},
			Gumdrops = {"Gumdrop Shop (3 per ticket)", "Blender", "Gummy Sprout", "Memory Match", "Mythic Meteors", "Candy Planter", "Stump Field planters", "Planter of Plenty"},
			HardWax = {"Blender", "Rare Puffshrooms", "Planter rewards"},
			Honey = {"Hive conversion", "Instant conversion", "Honey tokens", "Honey Dispenser", "Honeystorm", "Quest rewards", "Challenge rewards"},
			Honeysuckle = {"Ladybug", "Planter harvests", "Samovar", "Winter Memory Match"},
			InvigoratingVial = {"Nectar Condenser with Invigorating Nectar"},
			JellyBeans = {"Bear quests", "Ant Challenge", "Memory Match", "Cub Buddy", "Candy Planter", "Petal Planter", "Planter of Plenty"},
			LoadedDice = {"Blender", "Werewolf", "Tunnel Bear", "Puffshrooms", "Tacky Planter in Mountain Top (1, 30 d)", "Petal Planter", "Heat-Treated Planter in Mushroom Field (1, 1 d)", "Hydroponic Planter in Blue Flower Field (1, 1 d)"},
			MagicBean = {"Magic Bean Shop (20 tickets)", "Robux Shop", "Memory Match", "Quests", "Promo codes"},
			["Marshmallow Bee"] = {"Mondo Chick", "Quests", "Beesmas rewards", "Promo codes"},
			["Micro-Converter"] = {"Mondo Chick", "Memory Match", "Blue Clay Planter in Spider Field (10–15)", "Planter of Plenty", "Quests", "Promo codes"},
			MoonCharm = {"Fireflies", "Moon Sprouts", "Blender", "Pineapple Patch planters"},
			MotivatingVial = {"Nectar Condenser with Motivating Nectar"},
			Neonberry = {"Puffshrooms", "Pesticide Planter", "Planter of Plenty", "Pesticide chain: Stump Field → Mountain Top → Coconut Field (25+)"},
			NightBell = {"Robux Shop", "Memory Match", "Wind Shrine rewards", "Rare mob rewards"},
			Oil = {"Blender", "Memory Match", "Sunflower Field sprouts", "Sunflower Field planters", "Paper Planter in Sunflower Field", "Hydroponic Planter", "Hydroponic chain: Sunflower Field ×3 (100, 30 d)"},
			Pineapple = {"Pineapple Patch tokens", "Pineapple Patch sprouts", "Pineapple Patch planters", "Cub Buddy"},
			Present = {"Bee Bear quests", "Beesmas activities"},
			PurplePotion = {"Blender", "Black Bear Mountain Mix quest", "Tunnel Bear", "King Beetle", "Mythic Meteors", "Red Clay or Tacky Planter on alternate red and blue fields"},
			RedExtract = {"Blender", "Gifted Riley Bee quests", "Ladybug", "Memory Match", "Red Clay Planter", "Heat-Treated Planter", "Heat-Treated chain: Mushroom → Strawberry → Rose → Pepper Patch (100, 30 d)"},
			RefreshingVial = {"Nectar Condenser with Refreshing Nectar"},
			RoyalJelly = {"Royal Jelly Shop", "Royal Jelly Dispensers", "Map Treasure", "Quest rewards", "Memory Match", "Mob rewards"},
			SatisfyingVial = {"Nectar Condenser with Satisfying Nectar"},
			SmoothDice = {"Blender", "Mantis", "King Beetle", "Tacky Planter", "Petal Planter"},
			SoftWax = {"Blender", "Puffshrooms", "Red Clay Planter", "Planter of Plenty", "Mushroom Field planters"},
			SpiritPetal = {"Spirit Bear quest 10", "Spirit Bear quest 20", "Spirit Bear quest 30"},
			StarJelly = {"Blender", "Boss rewards", "Map Treasure", "Memory Match", "Petal Planter", "Planter of Plenty", "Petal Planter in white fields"},
			Stinger = {"Rogue Vicious Bee", "Stinger Shop (10 tickets)", "Memory Match", "Cactus Field planters", "Rose Field planters", "Red Clay chain: Clover → Spider → Cactus (10, 14 d)", "Heat-Treated Planter in Cactus Field (10)"},
			Strawberry = {"Strawberry Field", "Rose Field", "Strawberry Dispenser (Red HQ)", "Ladybug", "Red-field sprouts", "Red-field planters", "Heat-Treated Planter in Strawberry Field"},
			SunflowerSeed = {"Sunflower Field tokens", "Sunflower Field sprouts", "Sunflower Field planters", "Tacky Planter"},
			SuperSmoothie = {"Blender", "Tunnel Bear", "Mythic Meteors", "Diamond Aphid", "Plastic Planter", "Candy Planter", "Petal Planter", "Planter of Plenty in Bamboo Field (10, 30 d)"},
			SwirledWax = {"Blender", "Epic Puffshrooms", "Plastic Planter in Coconut Field", "Candy Planter in Cactus Field", "Red Clay Planter in Sunflower Field", "Red Clay Planter in Pine Tree Forest (7 d)", "Blue Clay Planter in Spider Field", "Tacky Planter in Pumpkin Patch", "Pesticide Planter in Strawberry Field", "Petal Planter in Strawberry Field", "Heat-Treated Planter in Blue Flower Field", "Hydroponic Planter in Mushroom Field"},
			Ticket = {"Ticket Shop", "Wealth Clock", "Badges", "Memory Match", "Mythic Meteors", "Honeystorm", "Ticket Planter", "Quests", "Sprouts", "Mob rewards", "Robux Shop"},
			Translator = {"Science Bear questline"},
			Treat = {"Treat Shop", "Treat Dispenser", "Quest rewards", "Cub Buddy"},
			TropicalDrink = {"Blender", "Coconut Crab", "Coconut Field tokens", "Coconut Field sprouts", "Coconut Field planters", "Memory Match"},
			Turpentine = {"Blender", "Epic Puffshrooms", "Legendary Puffshrooms", "Mythic Puffshrooms", "Robo Bear Challenge", "Rare planter rewards", "Petal Planter", "Planter of Plenty"},
			Whirligig = {"Rhino Beetle", "Pine Tree Forest planters"},
		}
		for _, key in ipairs(t3.blender.names) do
			sources[key] = sources[key] or {"Blender"}
		end
		local sourceNav = {
			["Coconut Crab"] = {"Combat", "Coconut Crab"},
			["Rogue Vicious Bee"] = {"Combat", "Vicious Bee"},
			["Wild Windy Bee"] = {"Combat", "Windy Bee"},
			["Mondo Chick"] = {"Combat", "Mondo Chick"},
			["Tunnel Bear"] = {"Combat", "Bosses"},
			["King Beetle"] = {"Combat", "Bosses"},
			["Stump Snail"] = {"Combat", "Bosses"},
			["Boss rewards"] = {"Combat", "Bosses"},
			["Rare boss rewards"] = {"Combat", "Bosses"},
			["Mob rewards"] = {"Combat", "Monsters"},
			["Rare mob rewards"] = {"Combat", "Monsters"},
			["Rhino Beetle"] = {"Combat", "Monsters"},
			["Ladybug"] = {"Combat", "Monsters"},
			["Spider"] = {"Combat", "Monsters"},
			["Werewolf"] = {"Combat", "Monsters"},
			["Mantis"] = {"Combat", "Monsters"},
			["Armored Aphid"] = {"Combat", "Monsters"},
			["Diamond Aphid"] = {"Combat", "Monsters"},
			["Ant Challenge"] = {"Combat", "Ant Challenge"},
			["Challenge rewards"] = {"Combat", "Ant Challenge"},
			["Robo Bear Challenge"] = {"RBC", "Robo Bear Challenge"},
			["Blender"] = {"Goals", "Craft"},
			["Planter rewards"] = {"Planters", "Planters"},
			["Planter harvests"] = {"Planters", "Planters"},
			["Rare planter rewards"] = {"Planters", "Planters"},
			["Planter of Plenty"] = {"Planters", "Planters"},
			["Planter of Plenty in Bamboo Field (10, 30 d)"] = {"Planters", "Planters"},
			["Plastic Planter"] = {"Planters", "Planters"},
			["Plastic Planter in Coconut Field"] = {"Planters", "Planters"},
			["Plastic Planter in Rose Field"] = {"Planters", "Planters"},
			["Paper Planter in Sunflower Field"] = {"Planters", "Planters"},
			["Ticket Planter"] = {"Planters", "Planters"},
			["Candy Planter"] = {"Planters", "Planters"},
			["Candy Planter in Cactus Field"] = {"Planters", "Planters"},
			["Candy Planter in Mountain Top"] = {"Planters", "Planters"},
			["Candy chain: Stump Field ×3 (10, 7 d)"] = {"Planters", "Planters"},
			["Red Clay Planter"] = {"Planters", "Planters"},
			["Red Clay Planter in Sunflower Field"] = {"Planters", "Planters"},
			["Red Clay Planter in Pine Tree Forest (7 d)"] = {"Planters", "Planters"},
			["Red Clay and Blue Clay in Clover Field"] = {"Planters", "Planters"},
			["Red Clay or Tacky Planter on alternate red and blue fields"] = {"Planters", "Planters"},
			["Red Clay chain: Clover → Spider → Cactus (10, 14 d)"] = {"Planters", "Planters"},
			["Blue Clay Planter in Spider Field"] = {"Planters", "Planters"},
			["Blue Clay Planter in Spider Field (10–15)"] = {"Planters", "Planters"},
			["Tacky Planter"] = {"Planters", "Planters"},
			["Tacky Planter in Bamboo Field"] = {"Planters", "Planters"},
			["Tacky Planter in Pumpkin Patch"] = {"Planters", "Planters"},
			["Tacky Planter in Mountain Top (1, 30 d)"] = {"Planters", "Planters"},
			["Pesticide Planter"] = {"Planters", "Planters"},
			["Pesticide Planter in Strawberry Field"] = {"Planters", "Planters"},
			["Pesticide Planter in Strawberry Field (100, 30 d)"] = {"Planters", "Planters"},
			["Pesticide chain: Stump Field → Mountain Top → Coconut Field (25+)"] = {"Planters", "Planters"},
			["Petal Planter"] = {"Planters", "Planters"},
			["Petal Planter in Dandelion Field"] = {"Planters", "Planters"},
			["Petal Planter in Strawberry Field"] = {"Planters", "Planters"},
			["Petal Planter in white fields"] = {"Planters", "Planters"},
			["Heat-Treated Planter"] = {"Planters", "Planters"},
			["Heat-Treated Planter in Strawberry Field"] = {"Planters", "Planters"},
			["Heat-Treated Planter in Cactus Field (10)"] = {"Planters", "Planters"},
			["Heat-Treated Planter in Mushroom Field (1, 1 d)"] = {"Planters", "Planters"},
			["Heat-Treated Planter in Blue Flower Field"] = {"Planters", "Planters"},
			["Heat-Treated and Hydroponic Planter in Coconut Field"] = {"Planters", "Planters"},
			["Heat-Treated chain: Mushroom → Strawberry → Rose → Pepper Patch (100, 30 d)"] = {"Planters", "Planters"},
			["Heat-Treated chain: Pineapple ×3 (100, 30 d)"] = {"Planters", "Planters"},
			["Hydroponic Planter"] = {"Planters", "Planters"},
			["Hydroponic Planter in Mushroom Field"] = {"Planters", "Planters"},
			["Hydroponic Planter in Blue Flower Field (1, 1 d)"] = {"Planters", "Planters"},
			["Hydroponic chain: Blue Flower → Bamboo → Pine Tree → Stump (100, 30 d)"] = {"Planters", "Planters"},
			["Hydroponic chain: Sunflower Field ×3 (100, 30 d)"] = {"Planters", "Planters"},
			["Pepper Patch planters"] = {"Planters", "Planters"},
			["Spider Field planters"] = {"Planters", "Planters"},
			["Blue-field planters"] = {"Planters", "Planters"},
			["Red-field planters"] = {"Planters", "Planters"},
			["35 Bee Zone planters"] = {"Planters", "Planters"},
			["Pineapple Patch planters"] = {"Planters", "Planters"},
			["Dandelion Field planters"] = {"Planters", "Planters"},
			["Pumpkin Patch planters"] = {"Planters", "Planters"},
			["Stump Field planters"] = {"Planters", "Planters"},
			["Sunflower Field planters"] = {"Planters", "Planters"},
			["Mushroom Field planters"] = {"Planters", "Planters"},
			["Cactus Field planters"] = {"Planters", "Planters"},
			["Rose Field planters"] = {"Planters", "Planters"},
			["Coconut Field planters"] = {"Planters", "Planters"},
			["Pine Tree Forest planters"] = {"Planters", "Planters"},
			["Puffshrooms"] = {"Farming", "Puffshrooms"},
			["Rare Puffshrooms"] = {"Farming", "Puffshrooms"},
			["Epic Puffshrooms"] = {"Farming", "Puffshrooms"},
			["Legendary Puffshrooms"] = {"Farming", "Puffshrooms"},
			["Mythic Puffshrooms"] = {"Farming", "Puffshrooms"},
			["Sprouts"] = {"Farming", "Sprout Settings"},
			["Gummy Sprout"] = {"Farming", "Sprout Settings"},
			["Moon Sprouts"] = {"Farming", "Sprout Settings"},
			["Blue-field sprouts"] = {"Farming", "Sprout Settings"},
			["Red-field sprouts"] = {"Farming", "Sprout Settings"},
			["Coconut Field sprouts"] = {"Farming", "Sprout Settings"},
			["Pineapple Patch sprouts"] = {"Farming", "Sprout Settings"},
			["Sunflower Field sprouts"] = {"Farming", "Sprout Settings"},
			["Coconut Field tokens"] = {"Farming", "Farming"},
			["Strawberry Field"] = {"Farming", "Farming"},
			["Rose Field"] = {"Farming", "Farming"},
			["Blue Flower Field"] = {"Farming", "Farming"},
			["Bamboo Field"] = {"Farming", "Farming"},
			["Pine Tree Forest"] = {"Farming", "Farming"},
			["Pineapple Patch tokens"] = {"Farming", "Farming"},
			["Sunflower Field tokens"] = {"Farming", "Farming"},
			["Fireflies"] = {"Farming", "Farming"},
			["Mythic Meteors"] = {"Farming", "Farming"},
			["Honey tokens"] = {"Farming", "Farming"},
			["Hive conversion"] = {"Farming", "Convert Settings"},
			["Instant conversion"] = {"Farming", "Convert Settings"},
			["Badges"] = {"Farming", "Badges"},
			["Map Treasure"] = {"One-Time", "Map Treasures"},
			["Memory Match"] = {"Toys", "Memory Match"},
			["Winter Memory Match"] = {"Toys", "Memory Match"},
			["Honeystorm"] = {"Toys", "Miscellaneous"},
			["Glue Dispenser"] = {"Toys", "Dispensers"},
			["Coconut Dispenser"] = {"Toys", "Dispensers"},
			["Strawberry Dispenser (Red HQ)"] = {"Toys", "Dispensers"},
			["Blueberry Dispenser (Blue HQ)"] = {"Toys", "Dispensers"},
			["Treat Dispenser"] = {"Toys", "Dispensers"},
			["Honey Dispenser"] = {"Toys", "Dispensers"},
			["Royal Jelly Dispensers"] = {"Toys", "Dispensers"},
			["Wealth Clock"] = {"Toys", "Dispensers"},
			["Free Ant Pass Dispenser (Ant Challenge)"] = {"Toys", "Dispensers"},
			["Nectar Condenser with Refreshing Nectar"] = {"Toys", "Nectar Condenser"},
			["Nectar Condenser with Comforting Nectar"] = {"Toys", "Nectar Condenser"},
			["Nectar Condenser with Invigorating Nectar"] = {"Toys", "Nectar Condenser"},
			["Nectar Condenser with Motivating Nectar"] = {"Toys", "Nectar Condenser"},
			["Nectar Condenser with Satisfying Nectar"] = {"Toys", "Nectar Condenser"},
			["Samovar"] = {"Toys", "Beesmas"},
			["Bee Bear quests"] = {"Toys", "Beesmas"},
			["Beesmas quests"] = {"Toys", "Beesmas"},
			["Beesmas rewards"] = {"Toys", "Beesmas"},
			["Beesmas activities"] = {"Toys", "Beesmas"},
			["Wind Shrine rewards"] = {"Toys", "Wind Shrine"},
			["Spirit Bear quests"] = {"Quests", "Main Quest Toggles"},
			["Spirit Bear quest 10"] = {"Quests", "Main Quest Toggles"},
			["Spirit Bear quest 20"] = {"Quests", "Main Quest Toggles"},
			["Spirit Bear quest 30"] = {"Quests", "Main Quest Toggles"},
			["Black Bear questline"] = {"Quests", "Main Quest Toggles"},
			["Black Bear quests"] = {"Quests", "Main Quest Toggles"},
			["Black Bear Mountain Mix quest"] = {"Quests", "Main Quest Toggles"},
			["Science Bear questline"] = {"Quests", "Main Quest Toggles"},
			["Science Bear quests"] = {"Quests", "Main Quest Toggles"},
			["Gifted Bucko Bee quests"] = {"Quests", "Repeatable Quest Toggles"},
			["Gifted Riley Bee quests"] = {"Quests", "Repeatable Quest Toggles"},
			["Brown Bear quests"] = {"Quests", "Repeatable Quest Toggles"},
			["Bear quests"] = {"Quests", "Repeatable Quest Toggles"},
			["Quest rewards"] = {"Quests", "Quests"},
			["Quests"] = {"Quests", "Quests"},
			["Gumdrop Shop (3 per ticket)"] = {"Toys", "Materials"},
			["Magic Bean Shop (20 tickets)"] = {"Toys", "Materials"},
			["Stinger Shop (10 tickets)"] = {"Toys", "Materials"},
			["Royal Jelly Shop"] = {"Toys", "Materials"},
			["Ant Pass Shop"] = {"Toys", "Materials"},
			["Treat Shop"] = {"Toys", "Materials"},
			["Ticket Shop"] = {"Toys", "Materials"},
			["Ticket Tent"] = {"Toys", "Materials"},
		}
		local function requirements(key, amount, stats)
			local category = categories[key]
			local costs
			if category == "Blender" then
				costs = ingredients(key)
			else
				local package = {Category = category, Type = key}
				if category == "Eggs" then package.Amount = 1 end
				costs = u60(t11.ItemPackages.GetCost, package, stats)
				if costs and costs.Category then costs = {costs} end
			end
			local function stock(name)
				if name == "Honey" then return LocalPlayer.CoreStats.Honey.Value end
				return stats.Eggs[name] or 0
			end
			local direct, base, tree, seconds = calculate(costs, amount, stock, ingredients)
			if category == "Blender" then
				local _, unit = ingredients(key)
				seconds = seconds and unit and seconds + unit * amount
			end
			local lines = {}
			local function section(title, needs)
				local names = {}
				for name in needs do
					table.insert(names, name)
				end
				table.sort(names)
				table.insert(lines, {title = title})
				for _, name in ipairs(names) do
					table.insert(lines, {key = name, have = stock(name), need = needs[name]})
				end
				if#names == 0 then table.insert(lines, {title = "All ingredients available"}) end
			end
			section("Required", direct)
			section("Base Materials", base)
			return lines, tree, seconds
		end
		local function display(key)
			local info = t11.EggTypes[key]
			if info and info.DisplayName then return info.DisplayName end
			if key == "PlentyPlanter" then return "The Planter of Plenty"end
			return (key:gsub("(%l)(%u)", "%1 %2"))
		end
		local function label(parent, text, x, y, width, h)
			local l = t7.label:Clone()
			l.Position = UDim2.fromOffset(x, y)
			l.Size = UDim2.new(1, - width, 0, h)
			l.Text = text
			l.TextSize = 12
			l.TextTruncate = Enum.TextTruncate.AtEnd
			l.Parent = parent
			return l
		end
		local planterIcons = {
			["PlentyPlanter"] = "rbxassetid://8310373847",
			["PetalPlanter"] = "rbxassetid://8284657454",
			["HydroponicPlanter"] = "rbxassetid://8284655951",
			["Heat-TreatedPlanter"] = "rbxassetid://8284652694",
			["PesticidePlanter"] = "rbxassetid://8284650236",
			["TackyPlanter"] = "rbxassetid://8284648621",
			["Red ClayPlanter"] = "rbxassetid://8284644329",
			["Blue ClayPlanter"] = "rbxassetid://8284645953",
			["CandyPlanter"] = "rbxassetid://8284643507",
			["PlasticPlanter"] = "rbxassetid://8284642158",
		}
		local equipBuffIcons = {
			["Coconut Canister"] = "Coconut Shield Icon",
			["Coconut Belt"] = "Coconut Belt Icon",
			["Petal Belt"] = "Petal Belt Icon",
			["Honeycomb Belt"] = "Honeycomb Belt Icon",
			["Gummy Mask"] = "Gummy Mask Icon",
			["Diamond Mask"] = "Diamond Mask Icon",
			["Demon Mask"] = "Demon Mask Icon",
			["Gummy Boots"] = "Gummy Boots Icon",
			["Coconut Clogs"] = "Coconut Clogs Icon",
			["Cobalt Guard"] = "Cobalt Guard Icon",
			["Crimson Guard"] = "Crimson Guard Icon",
			["Gummyballer"] = "Gummyball Icon",
			["Dark Scythe"] = "Dark Heat Icon",
			["Tide Popper"] = "Tide Power Icon",
		}
		local equipAnalogEggIcons = {
			["Petal Wand"] = "SpiritPetalIcon",
		}
		local function resolveItemIconId(key)
			if not key then return nil end
			local info = t11.EggTypes[key]
			local eggFolder = ReplicatedStorage:FindFirstChild("EggTypes")
			local decal = eggFolder and eggFolder:FindFirstChild(key .. "Icon")
			local id = decal and decal:IsA("Decal") and decal.Texture or info and info.Icon or planterIcons[key]
			if not id and equipBuffIcons[key] then
				local buffsFolder = ReplicatedStorage:FindFirstChild("Buffs")
				local bDecal = buffsFolder and buffsFolder:FindFirstChild(equipBuffIcons[key])
				if bDecal and bDecal:IsA("Decal") then id = bDecal.Texture end
			end
			if not id and equipAnalogEggIcons[key] and eggFolder then
				local aDecal = eggFolder:FindFirstChild(equipAnalogEggIcons[key])
				if aDecal and aDecal:IsA("Decal") then id = aDecal.Texture end
			end
			if key == "Honey" then id = "rbxassetid://1472135114"end
			local digits = id and tostring(id):match("%d+")
			return digits and ("rbxassetid://" .. digits) or nil
		end
		local function renderModelViewport(parent, source, x, y, size)
			if not source or not source.Archivable then return false end
			if not (source:IsA("BasePart") or source:IsA("Model") or source:IsA("Accessory") or source:IsA("Folder")) then return false end
			local ok, rendered = pcall(function()
				local model = instanceNew("Model")
				local copy = source:Clone()
				for _, child in ipairs(copy:GetDescendants()) do
					if child:IsA("LuaSourceContainer") or child:IsA("ParticleEmitter") or child:IsA("Trail") or child:IsA("Beam") or child:IsA("Light") then
						child:Destroy()
					end
				end
				copy.Parent = model
				if not model:FindFirstChildWhichIsA("BasePart", true) then
					model:Destroy()
					return false
				end
				local pivot, bounds = model:GetBoundingBox()
				local maxDim = math.max(bounds.X, bounds.Y, bounds.Z)
				if maxDim <= 0 then
					model:Destroy()
					return false
				end
				local viewport = instanceNew("ViewportFrame")
				viewport.Size = UDim2.fromOffset(size, size)
				viewport.Position = UDim2.fromOffset(x, y)
				viewport.BackgroundTransparency = 1
				viewport.Ambient = Color3.fromRGB(220, 222, 232)
				viewport.LightColor = Color3.fromRGB(255, 255, 255)
				viewport.LightDirection = Vector3.new( - 1, - 1.2, - 1)
				local camera = instanceNew("Camera")
				camera.FieldOfView = 34
				local dist = math.max(2.0, maxDim * 1.6)
				camera.CFrame = CFrame.lookAt(pivot.Position + Vector3.new(0.75, 0.28, 0.75).Unit * dist, pivot.Position)
				camera.Parent = viewport
				viewport.CurrentCamera = camera
				model.Parent = viewport
				viewport.Parent = parent
				return true
			end)
			return ok and rendered == true
		end
		local function findEquipmentModel(key)
			if not key then return nil end
			local collectors = ReplicatedStorage:FindFirstChild("CollectorModels")
			local cModel = collectors and collectors:FindFirstChild(key)
			if cModel then return cModel end
			local accessories = ReplicatedStorage:FindFirstChild("Accessories")
			local aModel = accessories and accessories:FindFirstChild(key)
			if aModel then return aModel end
			local shops = workspace:FindFirstChild("Shops")
			if shops then
				for _, shop in ipairs(shops:GetChildren()) do
					local items = shop:FindFirstChild("Items")
					local source = items and (items:FindFirstChild(key) or items:FindFirstChild(display(key)))
					if source then return source end
				end
			end
			return nil
		end
		local sprites = {}
		for index, key in ipairs({
				"Blue ClayPlanter",
				"BlueExtract",
				"CandyPlanter",
				"CausticWax",
				"Cobalt Guard",
				"Coconut Belt",
				"Coconut Canister",
				"Coconut Clogs",
				"Crimson Guard",
				"Dark Scythe",
				"Demon Mask",
				"Diamond Mask",
				"Enzymes",
				"FieldDice",
				"Glitter",
				"Glue",
				"Gummy Boots",
				"Gummy Mask",
				"Gummyballer",
				"HardWax",
				"Heat-TreatedPlanter",
				"Honeycomb Belt",
				"HydroponicPlanter",
				"LoadedDice",
				"Oil",
				"PesticidePlanter",
				"Petal Belt",
				"PetalPlanter",
				"Petal Wand",
				"PlasticPlanter",
				"PurplePotion",
				"Red ClayPlanter",
				"RedExtract",
				"SmoothDice",
				"SoftWax",
				"SuperSmoothie",
				"SwirledWax",
				"TackyPlanter",
				"PlentyPlanter",
				"Tide Popper",
				"TropicalDrink",
				"Turpentine",
			}) do
			sprites[key] = Vector2.new((index - 1) % 7 * 64, (index - 1) // 7 * 64)
		end
		local spriteSheet
		local spriteWaiting = {}
		_G._AtlasGoalsSprites = sprites
		_G._AtlasGoalsSpriteCallbacks = _G._AtlasGoalsSpriteCallbacks or {}
		_G._AtlasGetGoalSprite = function(key)
			if not (spriteSheet and key and sprites[key]) then return nil end
			return {
				image = spriteSheet,
				offset = sprites[key],
				size = Vector2.new(64, 64)
			}
		end
		local function loadSpriteSheet()
			local path = "atlas1/goals-v1.png"
			if not isfile(path) then
				local png = game:HttpGet("https://raw.githubusercontent.com/jamesjeremmy333-gif/Atlas-/main/assets/goals-v1.png", true)
				if type(png) ~= "string" or png:sub(1, 8) ~= "\137PNG\r\n\26\n" then return nil end
				writefile(path, png)
			end
			return getcustomasset(path)
		end
		if getcustomasset and isfile and writefile then
			task.spawn(function()
				local ok, asset = pcall(loadSpriteSheet)
				if ok and type(asset) == "string" and asset ~= "" then
					spriteSheet = asset
					_G._AtlasGoalsSpriteSheet = asset
					if spriteWaiting then
						for _, draw in ipairs(spriteWaiting) do pcall(draw) end
					end
					if _G._AtlasGoalsSpriteCallbacks then
						for _, cb in ipairs(_G._AtlasGoalsSpriteCallbacks) do pcall(cb) end
						table.clear(_G._AtlasGoalsSpriteCallbacks)
					end
				end
				spriteWaiting = nil
			end)
		else
			spriteWaiting = nil
		end
		local function chevron(parent, rotation)
			local arrow = t7.dropdown.TextButton.ImageLabel:Clone()
			arrow.AnchorPoint = Vector2.new(0.5, 0.5)
			arrow.Position = UDim2.fromScale(0.5, 0.5)
			arrow.Size = UDim2.fromOffset(14, 14)
			arrow.Rotation = rotation
			arrow.ImageColor3 = Color3.fromRGB(224, 230, 244)
			arrow.Parent = parent
			return arrow
		end
		local function makeExpandBtn(parent, opened, xOff, yPos, onToggle)
			local btn = instanceNew("TextButton")
			btn.Name = "ExpandChevron"
			btn.Text = ""
			btn.AutoButtonColor = false
			btn.BorderSizePixel = 0
			btn.Size = UDim2.fromOffset(24, 24)
			btn.Position = UDim2.new(1, xOff, 0.5, yPos or - 12)
			btn.BackgroundColor3 = opened and Color3.fromRGB(48, 60, 88) or Color3.fromRGB(34, 38, 50)
			btn.BackgroundTransparency = opened and 0.08 or 0.18
			btn.Parent = parent
			local bc = instanceNew("UICorner")
			bc.CornerRadius = UDim.new(0, 6)
			bc.Parent = btn
			local bs = instanceNew("UIStroke")
			bs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			bs.Color = opened and Color3.fromRGB(108, 168, 245) or Color3.fromRGB(68, 76, 98)
			bs.Transparency = opened and 0.25 or 0.45
			bs.Thickness = 1
			bs.Parent = btn
			local arr = chevron(btn, opened and - 90 or 180)
			local isOpen = opened
			btn.MouseEnter:Connect(function()
				TweenService:Create(btn, TweenInfo.new(0.12), {
					BackgroundColor3 = isOpen and Color3.fromRGB(58, 74, 108) or Color3.fromRGB(48, 54, 72)
				}):Play()
			end)
			btn.MouseLeave:Connect(function()
				TweenService:Create(btn, TweenInfo.new(0.12), {
					BackgroundColor3 = isOpen and Color3.fromRGB(48, 60, 88) or Color3.fromRGB(34, 38, 50)
				}):Play()
			end)
			btn.Activated:Connect(function()
				isOpen = not isOpen
				TweenService:Create(arr, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Rotation = isOpen and - 90 or 180
				}):Play()
				if onToggle then onToggle(isOpen) end
			end)
			return btn, arr
		end
		local function sourceGrid(parent, key, top)
			local list = sources[key]
			if type(list) ~= "table" then list = list and {tostring(list)} or {} end
			local tiles = {}
			for i, text in ipairs(list) do
				local nav = sourceNav[text]
				local tile = instanceNew(nav and "TextButton" or "TextLabel")
				tile.Font = nav and Enum.Font.GothamMedium or Enum.Font.Gotham
				tile.Text = nav and (text .. "  →") or text
				tile.BackgroundColor3 = nav and Color3.fromRGB(40, 54, 78) or Color3.fromRGB(34, 38, 48)
				tile.BackgroundTransparency = nav and 0.1 or 0.35
				tile.BorderSizePixel = 0
				tile.TextColor3 = nav and Color3.fromRGB(236, 244, 255) or Color3.fromRGB(172, 180, 198)
				tile.TextXAlignment = Enum.TextXAlignment.Center
				tile.TextWrapped = true
				tile.TextSize = 11
				if nav then
					tile.AutoButtonColor = false
					local st = instanceNew("UIStroke")
					st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					st.Color = Color3.fromRGB(92, 142, 212)
					st.Transparency = 0.45
					st.Thickness = 1
					st.Parent = tile
					tile.MouseEnter:Connect(function()
						TweenService:Create(tile, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(56, 76, 112)}):Play()
						TweenService:Create(st, TweenInfo.new(0.12), {Transparency = 0.1}):Play()
					end)
					tile.MouseLeave:Connect(function()
						TweenService:Create(tile, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(40, 54, 78)}):Play()
						TweenService:Create(st, TweenInfo.new(0.12), {Transparency = 0.45}):Play()
					end)
					tile.Activated:Connect(function()
						if t5.OpenTab then t5.OpenTab(nav[1], nav[2]) end
					end)
				end
				local tc = instanceNew("UICorner")
				tc.CornerRadius = UDim.new(0, 5)
				tc.Parent = tile
				tile.Parent = parent
				tiles[i] = tile
			end
			local lastWidth, height
			return function(width)
				if width == lastWidth then return height end
				lastWidth = width
				local columns = math.clamp(math.floor((width - 10) / 108), 1, math.max(1, math.min(3, #tiles)))
				local stride =(width - 10) / columns
				local y = top
				for start = 1, #tiles, columns do
					local lastIdx = math.min(start + columns - 1, #tiles)
					local h = 26
					for i = start, lastIdx do
						local tile = tiles[i]
						local bounds = Vector2.new(math.max(48, stride - 14), 512)
						local okTs, sz = pcall(function() return TextService:GetTextSize(tile.Text, tile.TextSize, tile.Font, bounds) end)
						h = math.max(h, (okTs and sz.Y or 14) + 10)
					end
					for i = start, lastIdx do
						local tile = tiles[i]
						tile.Position = UDim2.fromOffset(6 +(i - start) * stride, y)
						tile.Size = UDim2.fromOffset(math.max(40, stride - 6), h)
					end
					y += h + 5
				end
				height = y + 2
				return height
			end
		end
		local function icon(parent, key, x, y, size)
			local function place(view)
				view.Size = UDim2.fromOffset(size, size)
				view.Position = UDim2.fromOffset(x, y)
				view.BackgroundTransparency = 1
				view.Parent = parent
			end
			local spOffset = sprites[key]
			if spOffset and (spriteSheet or spriteWaiting) then
				local holder = instanceNew("Frame")
				place(holder)
				local function drawSprite()
					if not holder.Parent or not spriteSheet then return end
					holder:ClearAllChildren()
					local img = instanceNew("ImageLabel")
					img.Image = spriteSheet
					img.ImageRectOffset = spOffset
					img.ImageRectSize = Vector2.new(64, 64)
					img.ScaleType = Enum.ScaleType.Fit
					img.Size = UDim2.fromScale(1, 1)
					img.BackgroundTransparency = 1
					img.Parent = holder
				end
				if spriteSheet then
					drawSprite()
					return
				end
				table.insert(spriteWaiting, drawSprite)
				parent, x, y = holder, 0, 0
			end
			if categories[key] == "Collector" then
				local collectors = ReplicatedStorage:FindFirstChild("CollectorModels")
				local toolModel = collectors and collectors:FindFirstChild(key)
				if toolModel and renderModelViewport(parent, toolModel, x, y, size) then
					return
				end
			end
			local id = resolveItemIconId(key)
			if id then
				local image = instanceNew("ImageLabel")
				image.Image = id
				image.ScaleType = Enum.ScaleType.Fit
				place(image)
				return
			end
			if categories[key] then
				local src = findEquipmentModel(key)
				if src and renderModelViewport(parent, src, x, y, size) then
					return
				end
			end
			local mark = label(parent, key:sub(1, 1), x, y, 0, size)
			mark.Size = UDim2.fromOffset(size, size)
			mark.TextXAlignment = Enum.TextXAlignment.Center
			mark.BackgroundColor3 = color35
			mark.BackgroundTransparency = 0.3
		end
