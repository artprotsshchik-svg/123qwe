-- [AtlasV2 Module] 05_ui/15_tab_debug_and_boot.luau
-- Domain: ui | Orig Lines: 78879-80616 | Debug, Anti Lag, Boost Assist, compact layout pass & startup config sync
local debug_ = {}
t8.debug = debug_
do
	local Debug, v4954 = v3815("Debug", "rbxassetid://106257173347427", true)
	local autofarm = t12.autofarm
	local misc2 = t12.misc
	local assist = t12.assist
	local antilag = t12.antilag
	local detected = t12.detected
	local Debug2 = v3816("Debug", Debug)
	pcall(function()
		local movFolder = t5._folders and t5._folders["Config::Movement"]
		if movFolder and movFolder.Instance then
			movFolder.Instance.Parent = Debug
			t5._folders["Debug::Movement"] = movFolder
			t5._folders["Config::Movement"] = nil
		end
		local pinsFolder = t5._folders and t5._folders["Config::Top Bar & Smart Search"]
		if pinsFolder and pinsFolder.Instance then
			pinsFolder.Instance.Parent = Debug
			t5._folders["Debug::Top Bar & Smart Search"] = pinsFolder
			t5._folders["Config::Top Bar & Smart Search"] = nil
			t5.ToggleFolder(pinsFolder, false)
		end
	end)
	local farming = t8.farming
	debug_.anonymous = v3818("Anonymous Mode", Debug2, function(p798)
		if not Value2 then
			return
		end
		local Text = Value2.Display.Gui.Frame.OwnerName.Text
		if p798 and Text ~= "Atlas" then
			for _, child in ipairs(workspace.Honeycombs:GetChildren()) do
				child.Display.Gui.Frame.OwnerName.Text = "Atlas" .. 7 - (tonumber(string.sub(child.Name, 5)) or 0)
			end
			for _, child in ipairs(workspace.HivePlatforms:GetChildren()) do
				local Circle = child:FindFirstChild("Circle")
				if Circle then
					Circle.SurfaceGui.TextLabel.Text = "Atlas" .. 7 - (tonumber(string.sub(child.Hive.Value.Name, 5)) or 0)
				end
			end
		elseif not (p798 or Text ~= "Atlas") then
			for _, child in ipairs(workspace.Honeycombs:GetChildren()) do
				local Value4 = child.Owner.Value
				child.Display.Gui.Frame.OwnerName.Text = Value4 and Value4.Name or ""
			end
			for _, child in ipairs(workspace.HivePlatforms:GetChildren()) do
				local Circle = child:FindFirstChild("Circle")
				local Value4 = child.PlayerRef.Value
				if Circle then
					Circle.SurfaceGui.TextLabel.Text = Value4 and Value4.Name or ""
				end
			end
		end
	end, misc2, "anonymous", {
		Tooltip = "This hides names at hives and\nalerts (client side)"
	})
	debug_.multiplefields = v3818("Farm Multiple Fields", Debug2, function(p799)
		if t1.task1 and t1.task1.name == "setfield" then
			t1.context.cancelled = true
		end
		if p799 and not farming.field2.Instance.Visible then
			farming.field1.Button.Text = "   Field 1: " .. t12.autofarm.field1
			farming.field1.Text = "Field 1"
			farming.field2.Instance.Visible = true
			farming.field3.Instance.Visible = true
			farming.fieldinterval.Instance.Visible = true
			t5.RefreshFolder(farming.farmingfolder)
		elseif not p799 and farming.field2.Instance.Visible then
			farming.field1.Button.Text = "   Field: " .. t12.autofarm.field1
			farming.field1.Text = "Field"
			farming.field2.Instance.Visible = false
			farming.field3.Instance.Visible = false
			farming.fieldinterval.Instance.Visible = false
			t5.RefreshFolder(farming.farmingfolder)
		end
	end, autofarm, "multiplefields")
	debug_.mobiletoggle = v3818("Mobile Toggle Button", Debug2, function(p800)
		ScreenGui.ImageButton.Visible = p800
	end, misc2, "mobiletoggle")
	debug_.console = v3818("Show Atlas Console", Debug2, function(p801)
		t6.main.Visible = p801
		if _G._AtlasRefreshTopPins then pcall(_G._AtlasRefreshTopPins) end
	end, misc2, "console")
	-- Timings tab removed (cooldowns are shown inline in the Toys menu)
	local now2
	debug_.autorejoin = v3818("Auto Rejoin", Debug2, function(p802)
		if p802 and (not now2 or os.clock()- now2 > 5) then
			now2 = os.clock()
			t5.ToggleSwitch(debug_.autorejoin, false, true)
			u43("Auto Rejoin", [[If you join a vip from a link you will rejoin a
public server.
Are you sure you want to enable it?]]
		)
		end
	end, misc2, "autorejoin")
	debug_.watchdog = v3818("Anti-Stuck Watchdog", Debug2, function(on)
		if t10.watchdog then
			t10.watchdog(on)
		end
	end, misc2, "watchdog", {
		Tooltip = "Jumps, cancels task, then respawns if\nstuck without movement or pollen gain"
	})
	debug_.watchdogsec = v3821("Watchdog Timeout (sec)", Debug2, nil, 20, 180, misc2, "watchdogsec", {
		Left = true
	})
	do (function()
		if misc2.autoCleanDeadTokens == nil then misc2.autoCleanDeadTokens = true end
		local totR, totE, totC = 0, 0, 0
		local statLbl = instanceNew("TextLabel")
		statLbl.Size = UDim2.new(1, -6, 0, 16)
		statLbl.BackgroundTransparency = 1
		statLbl.Font = Enum.Font.GothamMedium
		statLbl.TextSize = 10
		statLbl.TextXAlignment = Enum.TextXAlignment.Left
		statLbl.TextColor3 = Color3.fromRGB(148, 206, 232)
		statLbl.Text = "Cleaned: 0 render • 0 ESP • 0 cache"
		local function _runCleanNow(force)
			if not _G._AtlasCleanDeadTokens then return end
			local ok, r, e, c = pcall(_G._AtlasCleanDeadTokens, os.clock(), force == true)
			if ok then
				local dr, de, dc = (tonumber(r) or 0), (tonumber(e) or 0), (tonumber(c) or 0)
				if dr > 0 or de > 0 or dc > 0 or force == true then
					totR += dr
					totE += de
					totC += dc
					if statLbl.Parent then
						statLbl.Text = string.format("Cleaned: %d render • %d ESP • %d cache", totR, totE, totC)
					end
				end
			end
		end
		debug_.autoCleanDeadTokens = v3818("Auto-Clean Dead Tokens (Render + ESP)", Debug2, function(on)
			if on then pcall(_runCleanNow, true) end
		end, misc2, "autoCleanDeadTokens", {
			Tooltip = "Automatically removes stuck/claimed/ghost dead tokens\n(NaN/OOB, collapsed, claimed treasures, 1.2s stuck fades)\nwithout destroying normal fading tokens every frame."
		})
		statLbl.Parent = Debug2.Box
		v3817("Clean Dead Tokens Now", Debug2, function()
			_runCleanNow(true)
		end)
		local _cleanTick, _pruneTick = 0, 0
		if AtlasV2 and AtlasV2.TickBus then
			AtlasV2.TickBus.every(10.0, "autoPruneInvalidTokens", function()
				if not _AtlasCore.Active then return end
				if _G._AtlasPruneInvalidTokens then
					pcall(_G._AtlasPruneInvalidTokens, os.clock(), false, true)
				end
			end)
			AtlasV2.TickBus.every(1.5, "autoCleanDeadTokens", function()
				if not _AtlasCore.Active or misc2.autoCleanDeadTokens == false then return end
				pcall(_runCleanNow, false)
			end)
		end
	end)() end
	t5.ToggleFolder(Debug2, true)
	local eventFxFolder = v3816("Event FX Visuals", Debug, v4954)
	debug_.hidemeteors = v3818("Hide Meteors FX", eventFxFolder, nil, antilag, "hidemeteors", {
		Tooltip = "Hides Mythic Meteor Shower falling visuals only.\nInternal meteor tracking & farming still work."
	})
	debug_.hidestarshower = v3818("Hide Star Shower FX", eventFxFolder, nil, antilag, "hidestarshower", {
		Tooltip = "Hides Star Shower & Beesmas falling star visuals only.\nInternal star catching still works."
	})
	debug_.hidecoconuts = v3818("Hide Coconuts FX", eventFxFolder, nil, antilag, "hidecoconuts", {
		Tooltip = "Hides Falling / Kickable / Combo Coconut visuals only.\nInternal dodge & combo catching still work."
	})
	if v98 then
		t5.ToggleFolder(eventFxFolder, true)
	end
	local antiLag = v3816("Anti Lag", Debug, v4954)
	debug_.tokens = v3818("Hide Tokens", antiLag, nil, antilag, "tokens")
	debug_.honeytokens = v3818("Only Hide Honey Tokens", antiLag, nil, antilag, "honeytokens", {
		Icon = "rbxassetid://10709812485"
	})
	debug_.particles = v3818("Hide Particles (General)", antiLag, nil, antilag, "particles", {
		Tooltip = "Hides general FX particles.\nMeteors, Star Shower, and Coconuts are controlled separately in Event FX Visuals."
	})
	debug_.precise = v3818("Hide Precise Targets", antiLag, nil, antilag, "precise")
	debug_.dupedtokens = v3818("Hide Duped Tokens", antiLag, t10.duped, antilag, "dupedtokens")
	debug_.blooms = v3818("Hide Blooms", antiLag, t10.blooms, antilag, "blooms")
	debug_.marks = v3818("Hide Marks", antiLag, t10.marks, antilag, "marks")
	debug_.bees = v3818("Hide Bees", antiLag, function(p803)
		t10.rbcmobs(p803)
		if p803 and not t10:Get("bees") then
			workspace.Bees:ClearAllChildren()
			t10:Add("bees", workspace.Bees.ChildAdded:Connect(function(c)
				task.defer(function()
					if c and c.Parent then
						pcall(c.Destroy, c)
					end
				end)
			end))
			local UpdateAppearance = require(ReplicatedStorage.LocalAnimation.LocalBees).UpdateAppearance
			if not isfunctionhooked(UpdateAppearance) then
				hookfunction(UpdateAppearance, function() end)
			end
		elseif not p803 then
			t10:Cancel("bees")
		end
	end, antilag, "bees")
	debug_.flowers = v3818("Hide Flowers", antiLag, function(p804)
		if p804 then
			local Flowers = workspace:FindFirstChild("Flowers")
			if Flowers then
				Flowers:Destroy()
			end
			local UpdateFieldBoostParticles = require(ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles
			if not isfunctionhooked(UpdateFieldBoostParticles) then
				hookfunction(UpdateFieldBoostParticles, function() end)
			end
		end
	end, antilag, "flowers")
	debug_.balloons = v3818("Destroy Balloons", antiLag, function(p805)
		if p805 then
			local FieldBalloons = workspace.Balloons:FindFirstChild("FieldBalloons")
			if FieldBalloons then
				FieldBalloons:Destroy()
			end
		end
	end, antilag, "balloons")
	local function _isFlowerTopperName(nm)
		return string.find(nm, "Blue Flower", 1, true)
			or nm == "Bamboo" or nm == "Bush" or nm == "Mushroom"
			or string.find(nm, "Flower", 1, true)
			or string.find(nm, "Grass", 1, true)
			or string.find(nm, "Leaf", 1, true)
			or string.find(nm, "Dandelion", 1, true)
			or string.find(nm, "Clover", 1, true)
			or string.find(nm, "Rose", 1, true)
	end
	local _fieldTopperNames = {
		["Coconut Field"] = true,
		["Pepper Patch"] = true,
		["Pine Tree"] = true,
	}
	debug_.textures = v3818("Destroy Textures", antiLag, function(p806)
		if p806 then
			local Collectibles = workspace:FindFirstChild("Collectibles")
			local Particles = workspace:FindFirstChild("Particles")
			local Planters = workspace:FindFirstChild("Planters")
			local Sprouts = workspace:FindFirstChild("Sprouts")
			local Toys2 = workspace:FindFirstChild("Toys")
			local Honeycombs = workspace:FindFirstChild("Honeycombs")
			local HiveDeco = workspace:FindFirstChild("HiveDeco")
			local HivePlatforms = workspace:FindFirstChild("HivePlatforms")
			local HiddenStickers = workspace:FindFirstChild("HiddenStickers")
			local FieldDecos = workspace:FindFirstChild("FieldDecos")
			local Flowers = workspace:FindFirstChild("Flowers")
			local _decoToppers = {}
			local Decorations = workspace:FindFirstChild("Decorations")
			if Decorations then
				local Misc = Decorations:FindFirstChild("Misc")
				if Misc then
					for _, ch in ipairs(Misc:GetChildren()) do
						if _isFlowerTopperName(ch.Name) then
							_decoToppers[#_decoToppers + 1] = ch
						end
					end
				end
				for _, ch in ipairs(Decorations:GetChildren()) do
					local nm = ch.Name
					if _fieldTopperNames[nm] or string.find(nm, "Dandelion", 1, true) or string.find(nm, "Clover", 1, true) or string.find(nm, "Rose", 1, true) then
						_decoToppers[#_decoToppers + 1] = ch
					end
				end
			end
			local _descs = workspace:GetDescendants()
			for i = 1, #_descs do
				local descendant = _descs[i]
				if descendant and descendant.Parent then
					local ClassName = descendant.ClassName
					local _isHive = (Honeycombs and descendant:IsDescendantOf(Honeycombs))
						or (HiveDeco and descendant:IsDescendantOf(HiveDeco))
						or (HivePlatforms and descendant:IsDescendantOf(HivePlatforms))
						or (HiddenStickers and descendant:IsDescendantOf(HiddenStickers))
					local _isFlowerTop = (FieldDecos and descendant:IsDescendantOf(FieldDecos))
						or (Flowers and descendant:IsDescendantOf(Flowers))
					if not _isFlowerTop and #_decoToppers > 0 then
						for ti = 1, #_decoToppers do
							if descendant == _decoToppers[ti] or descendant:IsDescendantOf(_decoToppers[ti]) then
								_isFlowerTop = true
								break
							end
						end
					end
					if not _isHive and not _isFlowerTop then
						if ClassName == "BasePart" or ClassName == "Part" or ClassName == "WedgePart" or ClassName == "TrussPart" or ClassName == "UnionOperation" or ClassName == "SpawnLocation" then
							if descendant.CollisionGroup == "BoostBallBarrier" then
								descendant:Destroy()
							else
								descendant.Material = Enum.Material.Plastic
								descendant.Reflectance = 0
							end
						elseif (ClassName == "Decal" or ClassName == "Texture") and descendant.Texture ~= "rbxassetid://3581259086" and (not Toys2 or not descendant:IsDescendantOf(Toys2)) and (not Value2 or not descendant:IsDescendantOf(Value2)) and (not Collectibles or not descendant:IsDescendantOf(Collectibles)) and (not Particles or not descendant:IsDescendantOf(Particles)) then
							descendant:Destroy()
						elseif ClassName == "ParticleEmitter" and descendant.Name ~= "PuffshroomSpores" and (not Particles or not descendant:IsDescendantOf(Particles)) and (not Planters or not descendant:IsDescendantOf(Planters)) and (not Sprouts or not descendant:IsDescendantOf(Sprouts)) then
							descendant:Destroy()
						end
					end
				end
				if i % 450 == 0 then
					task.wait()
				end
			end
		end
		antilag.textures = p806
		if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
	end, antilag, "textures", {
		Tooltip = "Strips generic map materials, decals, textures & emitters.\nKeeps Hives/Stickers and Flower Toppers intact (separate toggles below)."
	})
	debug_.destroyhives = v3818("Destroy Hives & Stickers", antiLag, function(p806h)
		if p806h then
			local HiveDeco = workspace:FindFirstChild("HiveDeco")
			if HiveDeco then
				local HiveModels = HiveDeco:FindFirstChild("HiveModels")
				if HiveModels then
					HiveModels:Destroy()
				end
			end
			local HivePlatforms = workspace:FindFirstChild("HivePlatforms")
			if HivePlatforms then
				for _, child in ipairs(HivePlatforms:GetChildren()) do
					for _, child2 in ipairs(child:GetChildren()) do
						if child2.Name == "Platform" and child2:IsA("BasePart") then
							child2.CanCollide = false
						elseif child2.Name ~= "Hive" and child2.Name ~= "PlayerRef" then
							child2:Destroy()
						end
					end
				end
			end
			local Honeycombs = workspace:FindFirstChild("Honeycombs")
			if Honeycombs then
				for _, hive in ipairs(Honeycombs:GetChildren()) do
					if not Value2 or hive ~= Value2 then
						local disp = hive:FindFirstChild("Display")
						local cells = hive:FindFirstChild("Cells")
						for _, d in ipairs(hive:GetDescendants()) do
							if d and d.Parent and (not disp or not d:IsDescendantOf(disp)) then
								local cn = d.ClassName
								if cn == "Decal" or cn == "Texture" or cn == "ParticleEmitter" then
									d:Destroy()
								elseif cn == "SurfaceGui" and (cells and d:IsDescendantOf(cells)) then
									d:Destroy()
								end
							end
						end
					end
				end
			end
		end
		antilag.destroyhives = p806h
		if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
	end, antilag, "destroyhives", {
		Tooltip = "Separately destroys other hives' stickers/decals, HiveDeco models,\nand extra HivePlatforms visuals (preserves Display & owner names)."
	})
	debug_.destroyflowertoppers = v3818("Destroy Flower Toppers", antiLag, function(p806f)
		if p806f then
			local FieldDecos = workspace:FindFirstChild("FieldDecos")
			if FieldDecos then
				FieldDecos:Destroy()
			end
			local Decorations = workspace:FindFirstChild("Decorations")
			if Decorations then
				local Misc = Decorations:FindFirstChild("Misc")
				if Misc then
					for _, child in ipairs(Misc:GetChildren()) do
						if _isFlowerTopperName(child.Name) then
							child:Destroy()
						end
					end
				end
				for _, child in ipairs(Decorations:GetChildren()) do
					local nm = child.Name
					if _fieldTopperNames[nm] or string.find(nm, "Dandelion", 1, true) or string.find(nm, "Clover", 1, true) or string.find(nm, "Rose", 1, true) then
						child:Destroy()
					end
				end
			end
			local Flowers = workspace:FindFirstChild("Flowers")
			if Flowers then
				for _, ch in ipairs(Flowers:GetChildren()) do
					for _, sub in ipairs(ch:GetChildren()) do
						local sn = sub.Name
						if sn ~= "LeafBurst" and sn ~= "Sparkles" and sn ~= "FireParticles" then
							local scn = sub.ClassName
							if scn == "Model" or scn == "SpecialMesh" or scn == "BillboardGui" or scn == "SurfaceGui" then
								sub:Destroy()
							end
						end
					end
				end
			end
		end
		antilag.destroyflowertoppers = p806f
		if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
	end, antilag, "destroyflowertoppers", {
		Tooltip = "Separately destroys 3D models on top of flowers (FieldDecos, field toppers,\nand decorative flower meshes). Keeps flower parts & Leaf/Fire trackers."
	})
	debug_.decorations = v3818("Destroy Decorations", antiLag, function(p807)
		if p807 then
			local Function = _AtlasCore.SafeConnFn(Events.LocalAmuletEvent.OnClientEvent)
			if Function and not isfunctionhooked(Function) then
				hookfunction(Function, function() end)
			end
			for _, _decoNm in ipairs({
				"Amulets", "Shell Amulets", "Stickbug Amulets", "BallArrowFolder",
				"BoostBalls", "Campsite", "ClassicMinigame", "Cubs", "Faces",
				"Frame", "Frogs", "Goo", "Paths", "Invisible Walls", "Leaderboards",
				"Territories", "TheGamesEvent", "TheGames_WideBanners",
				"Bee Bear Hive", "Noob Bear", "OnettNPC", "Pro Bear", "Top Bear",
				"BuckoAtHQ", "RileyAtHQ", "Honey", "Lion"
			}) do
				local obj = workspace:FindFirstChild(_decoNm)
				if obj then obj:Destroy() end
			end
			local Map = workspace:FindFirstChild("Map")
			if Map and Map:FindFirstChild("Fences") then
				Map.Fences:Destroy()
			end
			local Decorations = workspace:FindFirstChild("Decorations")
			if Decorations then
				for _, _dn in ipairs({"35ZoneCave", "BubbleWandChimney", "TreatBooth", "SpiderCave", "Petal Shop", "JumpGames", "PEggMaze"}) do
					local obj = Decorations:FindFirstChild(_dn)
					if obj then obj:Destroy() end
				end
				for _, child in ipairs(Decorations:GetChildren()) do
					local Name = child.Name
					if Name == "ShopWord" or string.find(Name, "Sign", 1, true) or string.find(Name, "Glider", 1, true) then
						child:Destroy()
					end
				end
			end
			for _, child in ipairs(workspace:GetChildren()) do
				if child.ClassName == "Part" and child.CollisionGroup == "BoostBallBarrier" then
					child:Destroy()
				end
			end
			local _m = _G.AtlasMove13
			if _m and _m.MarkDecorationsDestroyed then
				_m.MarkDecorationsDestroyed()
			end
		end
	end, antilag, "decorations", {
		Tooltip = "Destroys map props, signs, NPCs, walls, and fences.\nHives/Stickers and Flower Toppers are separated above."
	})
	local Frame3
	debug_.rendering = v3818("Disable 3D Rendering", antiLag, function(p808)
		RunService:Set3dRenderingEnabled(not p808)
		if p808 and not Frame3 then
			Frame3 = instanceNew("Frame")
			Frame3.Size = UDim2.fromScale(1, 1)
			Frame3.BackgroundColor3 = Color3.new(0, 0, 0)
			Frame3.BorderSizePixel = 0
			Frame3.ZIndex = 0
			Frame3.Parent = ScreenGui
		elseif Frame3 then
			Frame3:Destroy()
			Frame3 = nil
		end
	end, antilag, "norender")
	local _hidePlayerCharConns = {}
	local function _clearHidePlayerConns()
		for plr, conn in _hidePlayerCharConns do
			if conn and conn.Disconnect then pcall(conn.Disconnect, conn) end
			_hidePlayerCharConns[plr] = nil
		end
	end
	if _AtlasCore and _AtlasCore.RegisterCleanup then
		_AtlasCore.RegisterCleanup(_clearHidePlayerConns)
	end
	debug_.players = v3818("Hide Other Players", antiLag, function(p809)
		if p809 then
			if not t10:Get("antilagplayers") then
				local function _bindOtherPlayer(player)
					if player == LocalPlayer then return end
					if player.Character then
						pcall(player.Character.Destroy, player.Character)
					end
					if _hidePlayerCharConns[player] then
						pcall(_hidePlayerCharConns[player].Disconnect, _hidePlayerCharConns[player])
					end
					_hidePlayerCharConns[player] = player.CharacterAdded:Connect(function(character)
						if character and character.Parent then
							pcall(character.Destroy, character)
						end
					end)
				end
				for _, player in ipairs(Players:GetPlayers()) do
					_bindOtherPlayer(player)
				end
				t10:Add("antilagplayers", Players.PlayerAdded:Connect(_bindOtherPlayer))
				t10:Add("antilagplayers_rm", Players.PlayerRemoving:Connect(function(player)
					local conn = _hidePlayerCharConns[player]
					if conn then
						pcall(conn.Disconnect, conn)
						_hidePlayerCharConns[player] = nil
					end
				end))
			end
		else
			t10:Cancel("antilagplayers")
			t10:Cancel("antilagplayers_rm")
			_clearHidePlayerConns()
		end
	end, antilag, "players")
	debug_.bssui = v3818("Hide BSS UI", antiLag, function(p810)
		LocalPlayer.PlayerGui.ScreenGui.Enabled = not p810
	end, antilag, "bssui")
	debug_.main = v3818("Anti Lag", antiLag, function(p811)
		if p811 and not t10:Get("antilag") then
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			local v5053 = u60(ClientStatCache.Get)
			if not v5053.Settings then
				v5053.Settings = {}
			end
			v5053.Settings.PollenPopUps = false
			Events.PlayerSettingsEvent:FireServer("PollenPopUps", false)
			workspace.Terrain.WaterWaveSize = 0
			workspace.Terrain.WaterWaveSpeed = 0
			workspace.Terrain.WaterReflectance = 0
			workspace.Terrain.WaterTransparency = 0
			local function _applyLighting()
				if Lighting.GlobalShadows ~= false then Lighting.GlobalShadows = false end
				if Lighting.FogEnd ~= math.huge then Lighting.FogEnd = math.huge end
				if Lighting.FogStart ~= math.huge then Lighting.FogStart = math.huge end
				if Lighting.Brightness ~= 0 then Lighting.Brightness = 0 end
			end
			_applyLighting()
			t10:Add("antilag", Lighting.Changed:Connect(_applyLighting))
		elseif not p811 then
			t10:Cancel("antilag")
		end
	end, antilag, "main")
	if v98 then
		t5.ToggleFolder(antiLag, true)
	end
	detected.tprare = false
	local t310 = {
		Ticket = "1674686518",
		["Honey token"] = "1472135114",
		Treat = "2028574353",
		["Sunflower Seed"] = "1952682401",
		Strawberry = "1952740625",
		Pineapple = "1952796032",
		Blueberry = "2028453802",
		Coconut = "3012679515",
		Gumdrops = "1838129169",
		["Field Dice"] = "2863468407",
		["Jelly Beans"] = "3080740120",
		["Moon Charm"] = "2306224708",
		["Royal Jelly"] = "1471882621",
		Bitterberry = "4483236276",
		Sticker = "Sticker",
		["Gold Egg"] = "1471849394",
		["Diamond Egg"] = "1471850677",
		["Mythic Egg"] = "4520739302",
		["Gifted Gold Egg"] = "1987255318",
		["Gifted Diamond Egg"] = "1987257040",
		["Gifted Mythic Egg"] = "6134473023",
		["Star Egg"] = "2007771339",
		["Gingerbread Bear"] = "6077173317",
		["Tropical Drink"] = "3835877932",
		["Marshmallow Bee"] = "3027672238",
		["Super Smoothie"] = "5144657109",
		["Purple Potion"] = "4935580111",
		["Loaded Dice"] = "8055428094",
		["Caustic Wax"] = "8277781666",
		["Swirled Wax"] = "8277783113",
		Turpentine = "8310376128",
		Neonberry = "4483267595",
		["Cloud Vial"] = "3030569073",
		["Blue Extract"] = "2495936060",
		["Red Extract"] = "2495935291",
		["Star Treat"] = "2028603146",
		["Star Jelly"] = "2319943273",
		["Magic Bean"] = "2529092020",
		Enzymes = "2584584968",
		Glitter = "2542899798",
		Glue = "2504978518",
		Oil = "2545746569"
	}
	local rareNames = {["1674871631"] = "Ticket", ["1472108387"] = "Honey token"}
	for name, id in t310 do
		rareNames[id] = name
	end
	rareNames["1952679735"] = "Strawberry"
	rareNames["1952681305"] = "Pineapple"
	rareNames["1952680613"] = "Blueberry"
	rareNames["1952681863"] = "Coconut"
	rareNames["6087992633"] = "Neonberry"
	do
		local function key(name)
			return (name:lower():gsub("%W", ""))
		end
		local wanted = {}
		for _, name in ipairs({
				"Atomic Treat",
				"Smooth Dice",
				"Honeysuckle",
				"Ant Pass",
				"Whirligig",
				"Robo Pass",
				"Box-O-Frogs",
				"Night Bell",
				"Bloom Shaker",
				"Stinger",
				"Micro-Converter"
			}) do
			wanted[key(name)] = name
		end
		for name in t310 do
			wanted[key(name)] = name
		end
		local function addIcon(name, texture)
			local id = type(texture) == "string" and texture:match("%d+")
			if id and id ~= "0" and not rareNames[id] then
				rareNames[id] = name
				t310[name] = t310[name] or id
			end
		end
		local icons = ReplicatedStorage.EggTypes
		local excluded = {chooseamythic = true, chooseamythicegg = true, plasticegg = true, photonbeeegg = true}
		for item, info in t11.EggTypes do
			local label = info.DisplayName or item
			if excluded[key(label)] or excluded[key(item)] then continue end
			local name = wanted[key(label)] or wanted[key(item)]
			if not name and label:match(" Egg$") then
				name = label
			end
			if name then
				addIcon(name, info.Icon)
				local icon = icons:FindFirstChild(item .. "Icon")
				if icon and icon:IsA("Decal") then
					addIcon(name, icon.Texture)
				end
			end
		end
		for _, icon in ipairs(icons:GetChildren()) do
			local stem = icon.Name:match("^(.*)Icon$")
			local name = stem and wanted[key(stem)]
			if name and icon:IsA("Decal") then
				addIcon(name, icon.Texture)
			end
		end
		for _, name in wanted do
			if not t310[name] then
				warn("Rare TP missing icon for " .. name)
			end
		end
	end
	_G.AtlasItemNameByIconId = rareNames
	local boostAssist = v3816("Boost Assist", Debug)
	debug_.enabled = v3818("Enabled", boostAssist, function(p817)
		if p817 and not t9:Get("boostassist") then
			t9:Add("boostassist", function()
				local autofarm2 = t12.autofarm
				local v5066
				local v5067
				local task1 = {
					name = "boostassist",
					priority = 100
				}
				for _, v in ipairs(t1.fallback) do
					if v.name == "combococonut" then
						v5066 = v
					elseif v.name == "showers" then
						v5067 = v
					end
				end
				while RunService.Heartbeat:Wait() do
					if u27 and not autofarm2.enabled then
						if Humanoid.Health == 0 then
							LocalPlayer.CharacterAdded:Wait()
							wait(1)
							continue
						end
						Position = HumanoidRootPart.Position
						u65 = v67(HumanoidRootPart.Position)
						if not u65 then
							continue
						end
						local t311 = {}
						if assist.combococonuts then
							table.insert(t311, v5066)
						end
						if assist.showers then
							table.insert(t311, v5067)
						end
						if#t311 == 0 then
							t5.ToggleSwitch(debug_.enabled, false)
							return
						end
						for _, v in ipairs(t311) do
							if not t12 then
								return
							end
							t1.task1 = task1
							t1.task2 = task1
							t1.context.cancelled = nil
							t1.context.cancelled2 = nil
							if v.fn(t1.context, true) then
								break
							end
						end
					end
				end
			end)
		elseif not p817 then
			t9:Cancel("boostassist")
		end
	end, assist, "enabled")
	debug_.combococonuts = v3818("Farm Combo Coconuts", boostAssist, nil, assist, "combococonuts")
	debug_.showers = v3818("Farm Showers", boostAssist, nil, assist, "showers")
end
_G.loading = nil
u79(true)
if built ~= 1 then
	u33 = function(p818, p819)
		local v5074 = p819 or u27
		t5.ToggleSwitch(p818.home.stop_everything, true)
		if u42 then
			u42[1]:Destroy()
			u42 = nil
		end
		now = os.clock()
		Value = LocalPlayer.CoreStats.Honey.Value
		t6.clear()
		t6.log("Started")
		t9:Cancel("stats")
		t9:Add("stats", function()
			local home = p818.home
			local uptime = home.uptime
			local server_uptime = home.server_uptime
			local farmed_honey = home.farmed_honey or home.session_honey
			local spent_honey = home.spent_honey
			local honey_per_hour = home.honey_per_hour
			local _ht = _G.AtlasHoneyTracker
			if _ht then _ht.bind() end
			local _srvTimeObj = nil
			while true do
				pcall(function()
					local v5082 = math.max(0.001, os.clock()- now)
					if not _srvTimeObj or not _srvTimeObj.Parent then
						_srvTimeObj = workspace:FindFirstChild("ServerTime")
					end
					local sTime =(_srvTimeObj and tonumber(_srvTimeObj.Value)) or workspace.DistributedGameTime or 0
					local upTxt = "Uptime: " .. string.format("%02i:%02i:%02i", math.floor(v5082 / 3600), math.floor((v5082 / 60) % 60), math.floor(v5082 % 60))
					if uptime.Text ~= upTxt then uptime.Text = upTxt end
					local suTxt = "Server Uptime: " .. string.format("%02i:%02i:%02i", math.floor(sTime / 3600), math.floor((sTime / 60) % 60), math.floor(sTime % 60))
					if server_uptime.Text ~= suTxt then server_uptime.Text = suTxt end
					if _ht then
						local hs = _ht.get()
						if farmed_honey then
							local fTxt = "Farmed Honey: " .. _ht.formatSigned(hs.farmed, true)
							if farmed_honey.Text ~= fTxt then farmed_honey.Text = fTxt end
							farmed_honey.TextColor3 = Color3.fromRGB(116, 232, 148)
						end
						if spent_honey then
							local spTxt = "Spent Honey: " ..(hs.spent > 0 and ("-" .. _ht.formatAbs(hs.spent)) or "0")
							if spent_honey.Text ~= spTxt then spent_honey.Text = spTxt end
							spent_honey.TextColor3 = Color3.fromRGB(255, 132, 132)
						end
						if honey_per_hour then
							local hTxt = "Honey Per Hour: " .. _ht.formatAbs(hs.hph)
							if honey_per_hour.Text ~= hTxt then honey_per_hour.Text = hTxt end
						end
					end
				end)
				wait(2)
			end
		end)
		local farming = p818.farming
		local puffshrooms = t12.puffshrooms
		local autofarm = t12.autofarm
		local beesmas = t12.beesmas
		local convert = t12.convert
		local sprouts = t12.sprouts
		local face = t12.face
		local misc2 = t12.misc
		for i_ = 1, 3 do
			local fName = autofarm["field" .. i_]
			if (i_ == 1 or fName ~= "None") and not t13[fName] then
				autofarm["field" .. i_] =(i_ == 1) and "Dandelion Field" or "None"
			end
		end
		t5.SetDropdown(farming.field1, autofarm.field1)
		t5.SetDropdown(farming.field2, autofarm.field2)
		t5.SetDropdown(farming.field3, autofarm.field3)
		t5.SetSlider(farming.fieldinterval, autofarm.fieldinterval)
		t5.ToggleSwitch(farming.autofarm, autofarm.enabled)
		t5.ToggleSwitch(farming.sprinklers, autofarm.sprinklers)
		t5.ToggleSwitch(farming.autodig, autofarm.autodig)
		if farming.farmposenabled then t5.ToggleSwitch(farming.farmposenabled, autofarm.farmposenabled == true) end
		if farming.farmposradius then t5.SetSlider(farming.farmposradius, tonumber(autofarm.farmposradius) or 25) end
		if farming.refreshFarmPosLabel then pcall(farming.refreshFarmPosLabel) end
		t5.ToggleSwitch(farming.scorching, autofarm.scorching)
		t5.SetSlider(farming.scorchingscore, autofarm.scorchingscore)
		t5.ToggleSwitch(farming.xflame, autofarm.xflame)
		t5.SetSlider(farming.xflametokens, autofarm.xflametokens)
		t5.ToggleSwitch(farming.pop, autofarm.pop)
		t5.ToggleSwitch(farming.gummy, autofarm.gummy)
		t5.ToggleSwitch(farming.blooms, autofarm.blooms)
		t5.ToggleSwitch(farming.petals, autofarm.petals)
		t5.ToggleSwitch(farming.bubbles, autofarm.bubbles)
		t5.ToggleSwitch(farming.coconuts, autofarm.coconuts)
		t5.ToggleSwitch(farming.combococonuts, autofarm.combococonuts)
		t5.SetSlider(farming.comboamount, autofarm.comboamount)
		t5.ToggleSwitch(farming.combofield, autofarm.combofield)
		t5.ToggleSwitch(farming.dupedtokens, autofarm.dupedtokens)
		t5.ToggleSwitch(farming.smileyboosts, autofarm.smileyboosts)
		t5.ToggleSwitch(farming.flames, autofarm.flames)
		t5.ToggleSwitch(farming.fuzzbombs, autofarm.fuzzbombs)
		t5.ToggleSwitch(farming.leaves, autofarm.leaves)
		t5.ToggleSwitch(farming.marks, autofarm.marks)
		t5.ToggleSwitch(farming.precise, autofarm.precise)
		t5.ToggleSwitch(farming.precisemark, autofarm.precisemark)
		t5.ToggleSwitch(farming.precisemarkstand, autofarm.precisemarkstand)
		t5.ToggleSwitch(farming.showers, autofarm.showers)
		t5.ToggleSwitch(farming.smartshower, autofarm.smartshower ~= false)
		t5.ToggleSwitch(farming.clouds, autofarm.clouds)
		t5.ToggleSwitch(farming.balloons, autofarm.balloons)
		t5.ToggleSwitch(farming.ignorehoney, autofarm.ignorehoney)
		t5.ToggleSwitch(farming.fireflies, autofarm.fireflies)
		t5.ToggleSwitch(farming.meteors, autofarm.meteors)
		if farming.meteorTokenLink then
			t5.ToggleSwitch(farming.meteorTokenLink, autofarm.meteorTokenLink == true)
		end
		if farming.meteorTokenLinkEvery then
			local mtlEvery = math.clamp(math.floor((tonumber(autofarm.meteorTokenLinkEvery) or 3) + 0.5), 2, 5)
			autofarm.meteorTokenLinkEvery = mtlEvery
			t5.SetSlider(farming.meteorTokenLinkEvery, mtlEvery)
		end
		t5.ToggleSwitch(farming.puppyball, autofarm.puppyball)
		t5.ToggleSwitch(farming.triangulate, autofarm.triangulate)
		t5.ToggleSwitch(farming.trackprecise, autofarm.trackprecise)
		t5.SetSlider(farming.precisemin, autofarm.precisemin)
		t5.SetSlider(farming.smileytime, autofarm.smileytime)
		t5.SetDropdown(farming.priority, autofarm.priority)
		if farming.boostExtSmart then t5.ToggleSwitch(farming.boostExtSmart, autofarm.smartBoostExt ~= false) end
		if _G.AtlasApplyBoostPriority then pcall(_G.AtlasApplyBoostPriority) end
		if _G.AtlasApplyInspirePriority then pcall(_G.AtlasApplyInspirePriority, autofarm.inspirePriority) end
		if farming.collectAllLobs then t5.ToggleSwitch(farming.collectAllLobs, autofarm.collectAllLobs == true) end
		if farming.boostExtIncludeDuped then
			if farming.boostExtIncludeDuped.Set then
				farming.boostExtIncludeDuped.Set(autofarm.boostExtIncludeDuped ~= false)
			else
				t5.ToggleSwitch(farming.boostExtIncludeDuped, autofarm.boostExtIncludeDuped ~= false)
			end
		end
		if farming.boostExtIncludeLobs then
			if farming.boostExtIncludeLobs.Set then
				farming.boostExtIncludeLobs.Set(autofarm.boostExtIncludeLobs == true)
			else
				t5.ToggleSwitch(farming.boostExtIncludeLobs, autofarm.boostExtIncludeLobs == true)
			end
		end
		if _G.AtlasSyncBoostRows then pcall(_G.AtlasSyncBoostRows) end
		if _G.AtlasSyncInspireUI then pcall(_G.AtlasSyncInspireUI) end
		if farming.lobs then t5.ToggleSwitch(farming.lobs, autofarm.lobs == true) end
		if farming.lobsAbsolute then t5.ToggleSwitch(farming.lobsAbsolute, autofarm.lobsAbsolute == true) end
		if farming.lightTokenPass then t5.ToggleSwitch(farming.lightTokenPass, autofarm.lightTokenPass == true, true) end
		if _G.AtlasApplyLobsPriority then
			local lMode = autofarm.lobsAbsolute and "absolute" or autofarm.lobsMode
			if type(lMode) == "string" then
				pcall(_G.AtlasApplyLobsPriority, lMode, autofarm.lobsPrioOffset or 0)
			else
				local lpVal = (autofarm.lobsPriority ~= nil) and math.clamp(math.floor((tonumber(autofarm.lobsPriority) or 0) + 0.5), 0, 4) or 2
				pcall(_G.AtlasApplyLobsPriority, lpVal, autofarm.lobsPrioOffset or 0)
			end
		end
		if farming.lobsPriority then
			local lpVal = (autofarm.lobsPriority ~= nil) and math.clamp(math.floor((tonumber(autofarm.lobsPriority) or 0) + 0.5), 0, 4) or 2
			t5.SetSlider(farming.lobsPriority, lpVal)
		end
		if farming.lobsPrioOffset then
			t5.SetSlider(farming.lobsPrioOffset, math.clamp(tonumber(autofarm.lobsPrioOffset) or 0, -10, 10))
		end
		if _G.AtlasSyncLobsUI then pcall(_G.AtlasSyncLobsUI) end
		if farming.snowflakes and type(t12.snowflakes) == "table" then
			t5.ToggleSwitch(farming.snowflakes, t12.snowflakes.enabled == true)
			if farming.snowflakesMaxDist then t5.SetSlider(farming.snowflakesMaxDist, t12.snowflakes.maxDist or 220) end
			if farming.snowflakesStuckCd then t5.SetSlider(farming.snowflakesStuckCd, t12.snowflakes.stuckCooldown or 45) end
			if farming.snowflakesMaxAge then t5.SetSlider(farming.snowflakesMaxAge, t12.snowflakes.maxTokenAge or 30) end
			if farming.snowflakesReturnGate then t5.ToggleSwitch(farming.snowflakesReturnGate, t12.snowflakes.returnToFiveGate ~= false) end
			if farming.snowflakesNeighborFields then t5.ToggleSwitch(farming.snowflakesNeighborFields, t12.snowflakes.neighborFields == true) end
			if farming.snowflakesOnlyAllowed then t5.ToggleSwitch(farming.snowflakesOnlyAllowed, t12.snowflakes.onlyAllowedFields ~= false) end
			if farming.snowflakesAllowedFields and type(t12.snowflakes.allowedFields) == "table" then t5.SetDropdown(farming.snowflakesAllowedFields, t12.snowflakes.allowedFields) end
			if farming.snowflakesRefreshBalloon then t5.ToggleSwitch(farming.snowflakesRefreshBalloon, t12.snowflakes.refreshBalloon ~= false) end
			if farming.snowflakesInterrupts and type(t12.snowflakes.interrupts) == "table" then t5.SetDropdown(farming.snowflakesInterrupts, t12.snowflakes.interrupts) end
		end
		t5.SetDropdown(farming.dupedtokens2, autofarm.dupedtokens2)
		t5.SetDropdown(farming.sprinklerpos, autofarm.sprinklerpos)
		t5.ToggleSwitch(farming.honey, convert.honey)
		t5.SetSlider(farming.honeyat, convert.honeyat)
		t5.ToggleSwitch(farming.balloon, convert.balloon)
		t5.SetSlider(farming.balloonat, convert.balloonat)
		t5.ToggleSwitch(farming.wait, convert.wait)
		t5.SetSlider(farming.waittime, convert.waittime)
		t5.ToggleSwitch(farming.precisestand, convert.precisestand)
		t5.SetSlider(farming.precisestandat, convert.precisestandat)
		t5.ToggleSwitch(farming.coconut, convert.coconut)
		t5.SetSlider(farming.coconutat, convert.coconutat)
		t5.ToggleSwitch(farming.instant, convert.instant)
		t5.SetDropdown(farming.instants, convert.instants)
		t5.ToggleSwitch(farming.honeymask, convert.honeymask)
		t5.SetDropdown(farming.defaultmask, convert.defaultmask)
		t5.ToggleSwitch(farming.festivegift, convert.festivegift)
		t5.ToggleSwitch(farming.convertfield, convert.convertfield)
		t5.ToggleSwitch(farming.balloonbag, convert.balloonbag)
		t5.ToggleSwitch(farming.balloonbloat, convert.balloonbloat)
		t5.ToggleSwitch(farming.enzymes, convert.enzymes)
		t5.ToggleSwitch(farming.resetconvert, convert.resetconvert)
		t5.ToggleSwitch(farming.guiding, autofarm.guiding)
		t5.SetDropdown(farming.guidingfieldsbl, autofarm.guidingfieldsbl)
		t5.ToggleSwitch(farming.sprouts, sprouts.enabled)
		t5.SetDropdown(farming.fieldsbl2, sprouts.fieldsbl2)
		t5.SetDropdown(farming.raritybl, sprouts.raritybl)
		t5.ToggleSwitch(farming.plant, sprouts.plant)
		t5.ToggleSwitch(farming.collect, sprouts.collect)
		t5.ToggleSwitch(farming.plantday, sprouts.plantday)
		t5.ToggleSwitch(farming.plantnight, sprouts.plantnight)
		t5.SetTextBox(farming.amount, sprouts.amount)
		farming.sproutsleft.Text = "Amount Left: ?"
		if Value3 then
			t5.ToggleSwitch(farming.snowflake, beesmas.snowflake)
			t5.SetSlider(farming.snowflakeat, beesmas.snowflakeat)
			t5.ToggleSwitch(farming.honeymaskwreath, beesmas.honeymaskwreath)
			t5.ToggleSwitch(farming.coolbreeze, beesmas.coolbreeze)
		end
		t5.ToggleSwitch(farming.balloons2, face.balloons)
		t5.ToggleSwitch(farming.gballoons, face.gballoons)
		t5.ToggleSwitch(farming.bubbles2, face.bubbles)
		t5.ToggleSwitch(farming.gbubbles, face.gbubbles)
		t5.ToggleSwitch(farming.blooms2, face.blooms)
		t5.ToggleSwitch(farming.center, face.center)
		t5.ToggleSwitch(farming.fires, face.fires)
		t5.ToggleSwitch(farming.refresh, face.refresh)
		t5.ToggleSwitch(farming.shiftlock, face.shiftlock)
		t5.SetDropdown(farming.method, face.method)
		t5.SetDropdown(farming.direction, face.direction)
		t5.ToggleSwitch(farming.puffshrooms, puffshrooms.enabled)
		t5.ToggleSwitch(farming.highlvlpriority, puffshrooms.highlvlpriority)
		t5.ToggleSwitch(farming.maintain, puffshrooms.maintain)
		t5.SetSlider(farming.min, puffshrooms.min)
		t5.SetSlider(farming.max, puffshrooms.max)
		t5.SetSlider(farming.mintime, puffshrooms.mintime)
		t5.SetDropdown(farming.rarity, puffshrooms.rarity)
		t5.SetDropdown(farming.fieldsbl, puffshrooms.fieldsbl)
		t5.SetDropdown(farming.priorityfields, puffshrooms.priorityfields)
		if farming.syncPuffLoot then farming.syncPuffLoot() end
		t5.SetDropdown(farming.follow, misc2.follow)
		t5.SetDropdown(farming.followfieldsbl, misc2.followfieldsbl)
		t5.ToggleSwitch(farming.sprinkleronly, misc2.sprinkleronly)
		t5.ToggleSwitch(farming.badges, autofarm.badges)
		t5.SetDropdown(farming.badgesbl, autofarm.badgesbl)
		t5.SetDropdown(farming.badgesp, autofarm.badgesp)
		t5.ToggleSwitch(farming.badgesclaim, autofarm.badgesclaim)
		pcall(function()
			local tespCfg = t12.tokenesp
			if type(tespCfg) == "table" then
				tespCfg.enabled = false
				if farming.tespPriorityOverride then t5.ToggleSwitch(farming.tespPriorityOverride, tespCfg.priorityOverride ~= false) end
				if farming.tespLeafStickersP1 then t5.ToggleSwitch(farming.tespLeafStickersP1, tespCfg.leafStickersP1 ~= false) end
				if farming.tespIgnoreLeafStickersP3 then t5.ToggleSwitch(farming.tespIgnoreLeafStickersP3, tespCfg.ignoreLeafStickersP3 == true) end
				if farming.tespSnowflakeTokens and farming.tespSnowflakeTokens.paint then farming.tespSnowflakeTokens.paint() end
				if _G.AtlasSyncTokenEspUI then pcall(_G.AtlasSyncTokenEspUI) end
			end
		end)
		local combat = p818.combat
		local combat2 = t12.combat
		local amulet3 = t12.amulet
		t5.ToggleSwitch(combat.demonmask, combat2.demonmask)
		t5.SetDropdown(combat.dmwhitelist, combat2.dmwhitelist)
		t5.ToggleSwitch(combat.stingers, combat2.stingers)
		t5.SetDropdown(combat.stingers2, combat2.stingers2)
		t5.ToggleSwitch(combat.starsaw, combat2.starsaw)
		t5.SetDropdown(combat.starsaw2, combat2.starsaw2)
		pcall(function()
			-- Force all Mob / Avoid Zones ESP off on preset load
			combat2.mobESP = false
			combat2.showattackboxes = false
			combat2.showmobpredict = false
			combat2.showtraps = false
			if type(combat2.avoidCfg) == "table" then
				combat2.avoidCfg.enabled = false
				combat2.avoidCfg.showLabels = false
			end
			if combat.smartdodge then t5.ToggleSwitch(combat.smartdodge, combat2.smartdodge) end
			if combat.smartdodgejump then t5.ToggleSwitch(combat.smartdodgejump, combat2.smartdodgejump == true) end
			if combat.smartdodgemargin then t5.SetSlider(combat.smartdodgemargin, combat2.smartdodgemargin or 4) end
			if combat.safecbtokens then t5.ToggleSwitch(combat.safecbtokens, combat2.safecbtokens) end
			if combat.safecbmargin then t5.SetSlider(combat.safecbmargin, combat2.safecbmargin or 6) end
			if combat.safecbextend then t5.ToggleSwitch(combat.safecbextend, combat2.safecbextend ~= false) end
			if combat.safecbwarnsec then t5.SetSlider(combat.safecbwarnsec, combat2.safecbwarnsec or 4.0) end
			if combat.safecbshow then t5.ToggleSwitch(combat.safecbshow, false) end
			if combat.mobsAfterFarm then t5.ToggleSwitch(combat.mobsAfterFarm, combat2.mobsAfterFarm ~= false) end
			if combat.coconutShieldRisk then t5.ToggleSwitch(combat.coconutShieldRisk, combat2.coconutShieldRisk == true) end
			if combat.snailRefreshBalloon then t5.ToggleSwitch(combat.snailRefreshBalloon, combat2.snailRefreshBalloon == true) end
			if combat.snailInterrupts and type(combat2.snailInterrupts) == "table" then t5.SetDropdown(combat.snailInterrupts, combat2.snailInterrupts) end
		end)
		if t10.attackboxes then
			t10.attackboxes(true)
		end
		t5.ToggleSwitch(combat.babylove, combat2.babylove)
		t5.ToggleSwitch(combat.tunnelbear, combat2.tunnelbear)
		t5.ToggleSwitch(combat.kingbeetle, combat2.kingbeetle)
		t5.ToggleSwitch(combat.kbamulet, amulet3.kb)
		t5.ToggleSwitch(combat.kbamuletold, amulet3.kbold)
		t5.ToggleSwitch(combat.avoidmobs, combat2.avoidmobs)
		t5.ToggleSwitch(combat.aphid, combat2.aphid)
		t5.ToggleSwitch(combat.ladybug, combat2.ladybug)
		t5.ToggleSwitch(combat.beetle, combat2.beetle)
		t5.ToggleSwitch(combat.spider, combat2.spider)
		t5.ToggleSwitch(combat.mantis, combat2.mantis)
		t5.ToggleSwitch(combat.scorpion, combat2.scorpion)
		t5.ToggleSwitch(combat.werewolf, combat2.werewolf)
		t5.ToggleSwitch(combat.vicious, combat2.vicious)
		t5.ToggleSwitch(combat.viciousdaily, combat2.viciousdaily)
		t5.ToggleSwitch(combat.viciousgifted, combat2.viciousgifted)
		t5.ToggleSwitch(combat.viciousignore, combat2.viciousignore)
		t5.SetSlider(combat.viciousmin, combat2.viciousmin)
		t5.SetSlider(combat.viciousmax, combat2.viciousmax)
		t5.ToggleSwitch(combat.windy, combat2.windy)
		t5.SetSlider(combat.windymin, combat2.windymin)
		t5.SetSlider(combat.windymax, combat2.windymax)
		t5.ToggleSwitch(combat.windydegrade, combat2.windydegrade)
		t5.SetSlider(combat.windymaxkills, combat2.windymaxkills)
		t5.ToggleSwitch(combat.vialsdonate, combat2.vialsdonate)
		t5.SetSlider(combat.vialsmin, combat2.vialsmin)
		t5.ToggleSwitch(combat.windydonate, combat2.windydonate)
		if combat.windydonateitem and t5.SetDropdown then
			t5.SetDropdown(combat.windydonateitem, combat2.windydonateitem or "FieldDice")
		end
		t5.SetSlider(combat.windydonateamt, tonumber(combat2.windydonateamt) or 1)
		t5.ToggleSwitch(combat.crab, combat2.crab)
		if combat.showMobDodgeCyl then t5.ToggleSwitch(combat.showMobDodgeCyl, combat2.showMobDodgeCyl == true) end
		t5.ToggleSwitch(combat.craboil, combat2.craboil)
		t5.ToggleSwitch(combat.mondo, combat2.mondo)
		t5.ToggleSwitch(combat.lootmondo, combat2.lootmondo)
		t5.SetSlider(combat.mondotime, combat2.mondotime)
		t5.ToggleSwitch(combat.mondoprep, combat2.mondoprep)
		t5.SetSlider(combat.mondopreptime, combat2.mondopreptime)
		t5.ToggleSwitch(combat.ant, combat2.ant)
		t5.ToggleSwitch(combat.antpass, combat2.antpass)
		if combat.antFarmLobs then t5.ToggleSwitch(combat.antFarmLobs, combat2.antFarmLobs ~= false) end
		if combat.antExtraDist then t5.SetSlider(combat.antExtraDist, tonumber(combat2.antExtraDist) or 4) end
		if combat.antTokenESP then t5.ToggleSwitch(combat.antTokenESP, combat2.antTokenESP ~= false) end
		if combat.antLobESP then t5.ToggleSwitch(combat.antLobESP, combat2.antLobESP ~= false) end
		t5.ToggleSwitch(combat.antamulet, amulet3.ant)
		t5.ToggleSwitch(combat.antamuletold, amulet3.antold)
		t5.ToggleSwitch(combat.snail, combat2.snail)
		t5.ToggleSwitch(combat.snailamulet, amulet3.snail)
		t5.ToggleSwitch(combat.snailold, amulet3.snailold)
		if _G.AtlasSyncStarStickerUI then pcall(_G.AtlasSyncStarStickerUI) end
		t5.ToggleSwitch(combat.killcommando, combat2.killcommando)
		t5.ToggleSwitch(combat.commandoshell, combat2.commandoshell)
		t5.ToggleSwitch(combat.commandohelp, combat2.commandohelp)
		t5.ToggleSwitch(combat.sb_enabled, t12.stickbug.enabled)
		t5.ToggleSwitch(combat.sb_spawn, t12.stickbug.spawn)
		if combat.sb_spawnTickets then
			t5.ToggleSwitch(combat.sb_spawnTickets, t12.stickbug.spawnTickets == true)
		end
		if combat.sb_ticketSpawns then
			t5.SetSlider(combat.sb_ticketSpawns, math.clamp(math.floor(tonumber(t12.stickbug.ticketSpawns) or 1), 1, 10))
		end
		t5.ToggleSwitch(combat.sb_totem, t12.stickbug.totem)
		local _sbLegLoot = (t12.stickbug.loot ~= false)
		if combat.sb_picSprinkler then
			t5.ToggleSwitch(combat.sb_picSprinkler, t12.stickbug.picSprinkler ~= false)
		end
		if combat.sb_lootStickBug then
			local v = t12.stickbug.lootStickBug
			t5.ToggleSwitch(combat.sb_lootStickBug, (v ~= nil) and (v == true) or (v == nil and _sbLegLoot))
		end
		if combat.sb_lootNymph then
			local v = t12.stickbug.lootNymph
			t5.ToggleSwitch(combat.sb_lootNymph, (v ~= nil) and (v == true) or (v == nil and _sbLegLoot))
		end
		if combat.sb_lootTotem then
			local v = t12.stickbug.lootTotem
			t5.ToggleSwitch(combat.sb_lootTotem, (v ~= nil) and (v == true) or (v == nil and _sbLegLoot))
		end
		t5.ToggleSwitch(combat.sb_maintain, t12.stickbug.maintain)
		if combat.sb_dist then t5.SetSlider(combat.sb_dist, math.clamp(tonumber(t12.stickbug.sbDist) or 18.5, 8, 40)) end
		if combat.sb_nymphDist then t5.SetSlider(combat.sb_nymphDist, math.clamp(tonumber(t12.stickbug.nymphDist) or 15.0, 6, 35)) end
		if combat.sb_spinnerPad then t5.SetSlider(combat.sb_spinnerPad, math.clamp(tonumber(t12.stickbug.spinnerPad) or 5.5, 1, 18)) end
		if combat.sb_trapDist then t5.SetSlider(combat.sb_trapDist, math.clamp(tonumber(t12.stickbug.trapDist) or 14.0, 6, 30)) end
		if combat.sb_dodgeTrigger then t5.SetSlider(combat.sb_dodgeTrigger, math.clamp(tonumber(t12.stickbug.dodgeTrigger) or 5.2, 1, 15)) end
		if combat.sb_nymphAirIgnore then t5.SetSlider(combat.sb_nymphAirIgnore, math.clamp(math.floor((tonumber(t12.stickbug.nymphAirIgnore) or 16) + 0.5), 6, 35)) end
		if combat.sb_aggroMax then t5.SetSlider(combat.sb_aggroMax, math.clamp(math.floor((tonumber(t12.stickbug.sbAggroMax) or 42) + 0.5), 24, 75)) end
		if combat.sb_predictMult then t5.SetSlider(combat.sb_predictMult, math.clamp(tonumber(t12.stickbug.sbPredictMult) or 1.0, 0.5, 2.0)) end
		t12.stickbug.circle = false
		t12.stickbug.orbitRadius = nil
		t12.stickbug.orbitHeight = nil
		t12.stickbug.orbitSpeed = nil
		t5.ToggleSwitch(combat.snowbear, beesmas.snowbear)
		t5.ToggleSwitch(combat.roboparty, beesmas.roboparty)
		t5.ToggleSwitch(combat.partyspawn, beesmas.partyspawn)
		t5.SetDropdown(combat.partymobsbl2, beesmas.partymobsbl2)
		local quests = p818.quests
		local autoquest = t12.autoquest
		local enabled = autoquest.enabled
		autoquest.enabled = true
		t5.SetDropdown(quests.bestbluefield, autoquest.bestbluefield)
		t5.SetDropdown(quests.bestredfield, autoquest.bestredfield)
		t5.SetDropdown(quests.bestwhitefield, autoquest.bestwhitefield)
		t5.SetDropdown(quests.goomethod, autoquest.goomethod)
		if quests.prioritizeFarmQuest then
			t5.ToggleSwitch(quests.prioritizeFarmQuest, autoquest.prioritizeFarmQuest == true)
		end
		if quests.smartBeesmasAuto then
			t5.ToggleSwitch(quests.smartBeesmasAuto, autoquest.smartBeesmasAuto ~= false)
		end
		if _G._AtlasApplyQuestPriority then pcall(_G._AtlasApplyQuestPriority) end
		if Value3 then
			t5.ToggleSwitch(quests.xmas, autoquest.xmas)
			t5.ToggleSwitch(quests.xmasprio, autoquest.xmasprio)
			if quests.xmasall then
				t5.ToggleSwitch(quests.xmasall, autoquest.xmasall == true)
			end
			if quests.beesmasobjs then
				t5.ToggleSwitch(quests.beesmasobjs, autoquest.beesmasobjs ~= false)
			end
		end
		t5.ToggleSwitch(quests.pollen, autoquest.pollen)
		t5.ToggleSwitch(quests.goo, autoquest.goo)
		if quests.ignoreWhitePollen then t5.ToggleSwitch(quests.ignoreWhitePollen, autoquest.ignoreWhitePollen == true) end
		if quests.ignoreRedPollen then t5.ToggleSwitch(quests.ignoreRedPollen, autoquest.ignoreRedPollen == true) end
		if quests.ignoreBluePollen then t5.ToggleSwitch(quests.ignoreBluePollen, autoquest.ignoreBluePollen == true) end
		if quests.ignoreMixedPollen then t5.ToggleSwitch(quests.ignoreMixedPollen, autoquest.ignoreMixedPollen == true) end
		if quests.ignorePollenOverEnabled then t5.ToggleSwitch(quests.ignorePollenOverEnabled, autoquest.ignorePollenOverEnabled == true) end
		if quests.ignorePollenOver then t5.SetTextBox(quests.ignorePollenOver, tostring(autoquest.ignorePollenOver or "1T")) end
		if quests.ignorePollenFields and type(autoquest.ignorePollenFields) == "table" then t5.SetDropdown(quests.ignorePollenFields, autoquest.ignorePollenFields) end
		if quests.ignorePollenCustom then t5.SetTextBox(quests.ignorePollenCustom, tostring(autoquest.ignorePollenCustom or "")) end
		if quests.ignorePollenList and type(autoquest.ignorePollenList) == "table" then t5.SetDropdown(quests.ignorePollenList, autoquest.ignorePollenList) end
		t5.ToggleSwitch(quests.mobs, autoquest.mobs)
		t5.ToggleSwitch(quests.ants, autoquest.ants)
		t5.ToggleSwitch(quests.ragetokens, autoquest.ragetokens)
		t5.ToggleSwitch(quests.puffshrooms, autoquest.puffshrooms)
		t5.ToggleSwitch(quests.petals, autoquest.petals)
		t5.ToggleSwitch(quests.nearblooms, autoquest.nearblooms)
		t5.ToggleSwitch(quests.dupedtokens, autoquest.dupedtokens)
		t5.ToggleSwitch(quests.windshrine, autoquest.windshrine)
		t5.ToggleSwitch(quests.memorymatch, autoquest.memorymatch)
		t5.ToggleSwitch(quests.sharebeans, autoquest.sharebeans)
		t5.ToggleSwitch(quests.craft, autoquest.craft)
		t5.ToggleSwitch(quests.items, autoquest.items)
		t5.ToggleSwitch(quests.toys, autoquest.toys)
		t5.ToggleSwitch(quests.tools, autoquest.tools)
		t5.ToggleSwitch(quests.planters, autoquest.planters)
		if quests.nectars then t5.ToggleSwitch(quests.nectars, autoquest.nectars == true) end
		t5.SetDropdown(quests.allowedplanters, autoquest.allowedplanters)
		t5.ToggleSwitch(quests.bearpriority, autoquest.bearpriority)
		if Value3 then
			t5.ToggleSwitch(quests.beebear, autoquest.beebear)
			t5.ToggleSwitch(quests.gummybear, autoquest.gummybear)
			t5.ToggleSwitch(quests.stickbug, autoquest.stickbug)
		end
		t5.ToggleSwitch(quests.blackbear, autoquest.blackbear)
		t5.ToggleSwitch(quests.motherbear, autoquest.motherbear)
		t5.ToggleSwitch(quests.pandabear, autoquest.pandabear)
		t5.ToggleSwitch(quests.sciencebear, autoquest.sciencebear)
		t5.ToggleSwitch(quests.dapperbear, autoquest.dapperbear)
		t5.ToggleSwitch(quests.onett, autoquest.onett)
		t5.ToggleSwitch(quests.spiritbear, autoquest.spiritbear)
		t5.ToggleSwitch(quests.blackbear2, autoquest.blackbear2)
		t5.ToggleSwitch(quests.brownbear, autoquest.brownbear)
		t5.ToggleSwitch(quests.buckobee, autoquest.buckobee)
		t5.ToggleSwitch(quests.rileybee, autoquest.rileybee)
		t5.ToggleSwitch(quests.honeybee, autoquest.honeybee)
		t5.ToggleSwitch(quests.polarbear, autoquest.polarbear)
		t5.ToggleSwitch(quests.feedbees, autoquest.feedbees)
		t5.ToggleSwitch(quests.levelbees, autoquest.levelbees)
		t5.ToggleSwitch(quests.treats, autoquest.treats)
		t5.ToggleSwitch(quests.rj, autoquest.rj)
		t5.SetDropdown(quests.rjbl, autoquest.rjbl)
		t5.ToggleSwitch(quests.enabled, enabled)
		if quests.claimall then
			t5.ToggleSwitch(quests.claimall, autoquest.claimall == true)
		end
		t5.SetDropdown(quests.claim, autoquest.claim)
		local planters = p818.planters
		local planters2 = t12.planters
		t5.ToggleSwitch(planters.enabled, planters2.enabled)
		t5.SetDropdown(planters.method, planters2.method)
		local manual = planters.manual
		t5.ToggleSwitch(manual.farmfield, planters2.manual.farmfield)
		for i_ = 1, 3 do
			local v5103 = planters2.manual["planter" .. i_]
			t5.ToggleSwitch(manual["harvest" .. i_], v5103.harvest)
			t5.ToggleSwitch(manual["plant" .. i_], v5103.plant)
			t5.ToggleSwitch(manual["ignoresmoking" .. i_], v5103.ignoresmoking)
			t5.SetDropdown(manual["planter" .. i_], v5103.planter)
			for i_2 = 1, 4 do
				t5.SetDropdown(manual["field" .. i_ .. i_2], v5103["field" .. i_2])
			end
			t5.ToggleSwitch(manual["harvestatpercentage" .. i_], v5103.harvestatpercentage)
			t5.SetSlider(manual["harvestat" .. i_], v5103.harvestat)
			t5.ToggleSwitch(manual["harvestaftertime" .. i_], v5103.harvestaftertime)
			t5.SetSlider(manual["timetoharvest" .. i_], v5103.timetoharvest)
		end
		local nectar = planters.nectar
		local nectar2 = planters2.nectar
		t5.ToggleSwitch(nectar.farmfield, nectar2.farmfield)
		if nectar.farmfields then t5.SetDropdown(nectar.farmfields, nectar2.farmfields or false) end
		t5.ToggleSwitch(nectar.ignoresmoking, nectar2.ignoresmoking)
		t5.ToggleSwitch(nectar.ignorefielddeg, nectar2.ignorefielddeg)
		if nectar.maxmainfield then t5.ToggleSwitch(nectar.maxmainfield, nectar2.maxmainfield == true) end
		if nectar.maxmainfieldtarget then t5.SetSlider(nectar.maxmainfieldtarget, tonumber(nectar2.maxmainfieldtarget) or 23.5) end
		if nectar.questNectarHighPrio then t5.ToggleSwitch(nectar.questNectarHighPrio, nectar2.questNectarHighPrio == true) end
		if nectar.preset then t5.SetDropdown(nectar.preset, nectar2.preset, true) end
		if nectar.syncLimitedPlanters then pcall(nectar.syncLimitedPlanters) end
		t5.SetDropdown(nectar.blacklistedfields, nectar2.blacklistedfields)
		t5.ToggleSwitch(nectar.harvestatpercentage, nectar2.harvestatpercentage)
		t5.SetSlider(nectar.harvestat, nectar2.harvestat)
		t5.ToggleSwitch(nectar.harvestaftertime, nectar2.harvestaftertime)
		t5.SetSlider(nectar.timetoharvest, nectar2.timetoharvest)
		if nectar.syncVisual then
			pcall(nectar.syncVisual)
		else
			for _, v in ipairs({"Comforting", "Motivating", "Satisfying", "Refreshing", "Invigorating"}) do
				if nectar["farm" .. v] then t5.ToggleSwitch(nectar["farm" .. v], nectar2[string.lower(v)], true) end
				if nectar[v .. "p"] then t5.SetSlider(nectar[v .. "p"], nectar2[string.lower(v) .. "p"], true) end
				if nectar[v .. "min"] then t5.SetSlider(nectar[v .. "min"], nectar2[string.lower(v) .. "min"], true) end
			end
		end
		local cycles = planters.cycles
		for i_ = 1, 5 do
			local v5111 = planters2.cycles["cycle" .. i_]
			t5.ToggleSwitch(cycles["harvestatpercentage" .. i_], v5111.harvestatpercentage)
			t5.SetSlider(cycles["harvestat" .. i_], v5111.harvestat)
			t5.ToggleSwitch(cycles["harvestaftertime" .. i_], v5111.harvestaftertime)
			t5.SetSlider(cycles["timetoharvest" .. i_], v5111.timetoharvest)
			t5.ToggleSwitch(cycles["ignoresmoking" .. i_], v5111.ignoresmoking)
			for i_2 = 1, 3 do
				local v5113 = v5111["planter" .. i_2]
				t5.SetDropdown(cycles["planter" .. i_ .. i_2], v5113.planter)
				t5.SetDropdown(cycles["field" .. i_ .. i_2], v5113.field)
			end
		end
		local rewards = planters.rewards
		local rewards2 = planters2.rewards
		if rewards.enabled then t5.ToggleSwitch(rewards.enabled, rewards2.enabled) end
		if t8.runeAlert and t12.options then
			if t8.runeAlert.enabled then t5.ToggleSwitch(t8.runeAlert.enabled, t12.options.runeComboAlert ~= false) end
			if t8.runeAlert.activeOnly then t5.ToggleSwitch(t8.runeAlert.activeOnly, t12.options.runeAlertActiveOnly == true) end
		end
		if rewards.swirled then t5.ToggleSwitch(rewards.swirled, rewards2.swirled) end
		if rewards.swirledp then t5.SetDropdown(rewards.swirledp, rewards2.swirledp) end
		if rewards.caustic then t5.ToggleSwitch(rewards.caustic, rewards2.caustic) end
		if rewards.causticp then t5.SetDropdown(rewards.causticp, rewards2.causticp) end
		local toys3 = p818.toys
		local dispensers = t12.dispensers
		local memorymatch = t12.memorymatch
		local boosters = t12.boosters
		local beesmas2 = t12.beesmas
		local amulet4 = t12.amulet
		local misc3 = t12.misc
		local toys4 = t12.toys
		local hive2 = t12.hive
		local enabled2 = toys4.enabled
		toys4.enabled = true
		if Value3 then
			t5.ToggleSwitch(toys3.beesmasfeast, beesmas2.beesmasfeast)
			t5.ToggleSwitch(toys3.candles, beesmas2.candles)
			t5.ToggleSwitch(toys3.gingerbreadhouse, beesmas2.gingerbreadhouse)
			t5.ToggleSwitch(toys3.onettlidart, beesmas2.onettlidart)
			t5.ToggleSwitch(toys3.samovar, beesmas2.samovar)
			t5.ToggleSwitch(toys3.stockings, beesmas2.stockings)
			t5.ToggleSwitch(toys3.snowmachine, beesmas2.snowmachine)
			t5.ToggleSwitch(toys3.gummybeacon, beesmas2.gummybeacon)
			t5.ToggleSwitch(toys3.gummybeacon2, beesmas2.gummybeacon2)
			t5.SetDropdown(toys3.gummybeacon3, beesmas2.gummybeacon3)
		end
		t5.ToggleSwitch(toys3.honeystorm, toys4.honeystorm)
		t5.ToggleSwitch(toys3.wealthclock, toys4.wealthclock)
		t5.ToggleSwitch(toys3.sproutsummoner, toys4.sproutsummoner)
		t5.ToggleSwitch(toys3.meteor, toys4.meteor)
		t5.ToggleSwitch(toys3.boosters, boosters.enabled)
		t5.SetDropdown(toys3.allowed, boosters.allowed)
		t5.SetDropdown(toys3.fieldsbl, boosters.fieldsbl)
		t5.ToggleSwitch(toys3.required, boosters.required)
		t5.SetSlider(toys3.min, boosters.min)
		t5.SetSlider(toys3.wanted, boosters.wanted)
		t5.SetSlider(toys3.dicetime, boosters.dicetime)
		t5.ToggleSwitch(toys3.blueberry, dispensers.blueberry)
		t5.ToggleSwitch(toys3.honey, dispensers.honey)
		t5.ToggleSwitch(toys3.strawberry, dispensers.strawberry)
		t5.ToggleSwitch(toys3.treat, dispensers.treat)
		t5.ToggleSwitch(toys3.coconut, dispensers.coconut)
		t5.ToggleSwitch(toys3.antpass, dispensers.antpass)
		t5.ToggleSwitch(toys3.robopass, dispensers.robopass)
		t5.ToggleSwitch(toys3.royaljelly, dispensers.royaljelly)
		t5.ToggleSwitch(toys3.glue, dispensers.glue)
		t5.SetDropdown(toys3.blacklist, memorymatch.blacklist)
		t5.ToggleSwitch(toys3.basic, memorymatch.basic)
		t5.ToggleSwitch(toys3.mega, memorymatch.mega)
		t5.ToggleSwitch(toys3.night, memorymatch.night)
		t5.ToggleSwitch(toys3.extreme, memorymatch.extreme)
		if Value3 then
			t5.ToggleSwitch(toys3.wintermm, beesmas2.wintermm)
		end
		t5.ToggleSwitch(toys3.windshrine, toys4.windshrine)
		t5.ToggleSwitch(toys3.farmwinds, toys4.farmwinds)
		t5.SetDropdown(toys3.windsfieldsbl, toys4.windsfieldsbl)
		t5.SetTextBox(toys3.shrineitem, toys4.shrineitem)
		t5.SetTextBox(toys3.shrineamount, toys4.shrineamount)
		if toys3.shiverfarm then t5.ToggleSwitch(toys3.shiverfarm, toys4.shiverfarm == true) end
		t5.ToggleSwitch(toys3.materials, toys4.materials)
		t5.ToggleSwitch(toys3.stacker, toys4.stacker)
		if toys3.hiddenstickers then t5.ToggleSwitch(toys3.hiddenstickers, toys4.hiddenstickers == true) end
		t5.ToggleSwitch(toys3.tickets, toys4.tickets)
		t5.ToggleSwitch(toys3.discard, toys4.discard)
		t5.ToggleSwitch(toys3.printer, toys4.printer)
		t5.SetDropdown(toys3.printereggs, toys4.printereggs)
		toys3.nextitem.Text = "Next item: ?"
		toys3.hiveslot.Text = "Next hive slot: 0?"
		t5.ToggleSwitch(toys3.prog, toys4.prog)
		t5.ToggleSwitch(toys3.bqbuy, misc3.bqbuy)
		t5.SetSlider(toys3.dapperslots, misc3.dapperslots)
		t5.ToggleSwitch(toys3.bqdel, misc3.bqdel)
		t5.ToggleSwitch(toys3.realpot, misc3.realpot)
		t5.ToggleSwitch(toys3.waxpredictor, misc3.waxpredictor)
		t5.ToggleSwitch(toys3.condenser, toys4.condenser)
		t5.SetDropdown(toys3.nectars, toys4.nectars)
		t5.ToggleSwitch(toys3.moonamulet, false)
		t5.ToggleSwitch(toys3.staramulet, false)
		t5.ToggleSwitch(toys3.rolldouble, amulet4.rolldouble)
		toys3.availablerolls.Text = "Available Rolls: 0?"
		hive2.bee = false
		t5.ToggleSwitch(toys3.giftedbasic, false)
		t5.ToggleSwitch(toys3.buyeggs, hive2.buyeggs)
		t5.SetSlider(toys3.eggsamount, hive2.eggsamount)
		t5.ToggleSwitch(toys3.buyrj, hive2.buyrj)
		t5.SetSlider(toys3.rjamount, hive2.rjamount)
		t5.ToggleSwitch(toys3.rj, false)
		t5.ToggleSwitch(toys3.rjstopgifted, hive2.rjstopgifted)
		t5.SetDropdown(toys3.rjbeetypes, hive2.rjbeetypes)
		t5.SetDropdown(toys3.rjrarity, hive2.rjrarity)
		t5.ToggleSwitch(toys3.mutations, false)
		t5.ToggleSwitch(toys3.neonberry, hive2.neonberry)
		t5.SetDropdown(toys3.feedtype, hive2.feedtype)
		if toys3.feedamount then t5.SetSlider(toys3.feedamount, hive2.feedamount) end
		t5.SetDropdown(toys3.beetypes, hive2.beetypes)
		t5.ToggleSwitch(toys3.lowestFirst, hive2.lowestFirst == true)
		t5.ToggleSwitch(toys3.lvlup, hive2.lvlup)
		t5.ToggleSwitch(toys3.buytreats, hive2.buytreats)
		t5.SetSlider(toys3.targetlvl, hive2.targetlvl)
		if toys3.maploot then t5.ToggleSwitch(toys3.maploot, toys4.maploot or false) end
		if toys3.autoblender then t5.ToggleSwitch(toys3.autoblender, toys4.autoblender or false) end
		t5.ToggleSwitch(toys3.enabled, enabled2)
		t5.ToggleSwitch(toys3.interrupt, toys4.interrupt)
		t5.SetDropdown(toys3.intwhitelist, toys4.intwhitelist)
		local rbc2 = p818.rbc
		local amulet5 = t12.amulet
		local rbc3 = t12.rbc
		if not rbc3.buydrives then
			rbc3.buydrives = {
				Blue = true,
				Red = true,
				White = true,
				Glitched = true
			}
		end
		t5.ToggleSwitch(rbc2.enabled, rbc3.enabled, true)
		t5.SetDropdown(rbc2.preset, rbc3.preset)
		t5.SetDropdown(rbc2.buydrives, rbc3.buydrives)
		t5.ToggleSwitch(rbc2.materials, rbc3.materials)
		t5.ToggleSwitch(rbc2.quitround, rbc3.quitround)
		t5.ToggleSwitch(rbc2.disableround, rbc3.disableround)
		t5.SetSlider(rbc2.minround, rbc3.minround)
		t5.ToggleSwitch(rbc2.buypass, rbc3.buypass)
		t5.SetSlider(rbc2.passcooldown, rbc3.passcooldown)
		t5.ToggleSwitch(rbc2.precise, rbc3.precise)
		t5.SetSlider(rbc2.precisemin, rbc3.precisemin)
		t5.ToggleSwitch(rbc2.rerollbees, rbc3.rerollbees)
		t5.SetSlider(rbc2.rerollbeesmax, rbc3.rerollbeesmax)
		t5.ToggleSwitch(rbc2.goldcog, rbc3.goldcog)
		t5.SetSlider(rbc2.goldcogmax, rbc3.goldcogmax)
		if rbc2.goldcogAlert then t5.ToggleSwitch(rbc2.goldcogAlert, rbc3.goldcogAlert == true) end
		t5.ToggleSwitch(rbc2.boosters, rbc3.boosters)
		t5.ToggleSwitch(rbc2.boostersrbc, rbc3.boostersrbc)
		t5.SetSlider(rbc2.boostersround, rbc3.boostersround)
		t5.ToggleSwitch(rbc2.stacker, rbc3.stacker)
		t5.ToggleSwitch(rbc2.stackerrbc, rbc3.stackerrbc)
		t5.SetSlider(rbc2.stackerround, rbc3.stackerround)
		t5.SetDropdown(rbc2.bestbluefield, rbc3.bestbluefield)
		t5.SetDropdown(rbc2.bestredfield, rbc3.bestredfield)
		t5.SetDropdown(rbc2.bestwhitefield, rbc3.bestwhitefield)
		t5.SetDropdown(rbc2.goomethod, rbc3.goomethod)
		t5.ToggleSwitch(rbc2.homepage, rbc3.homepage)
		t5.SetSlider(rbc2.homepagemin, rbc3.homepagemin)
		t5.ToggleSwitch(rbc2.highestcog, rbc3.highestcog)
		t5.ToggleSwitch(rbc2.cogconvert, rbc3.cogconvert)
		t5.SetSlider(rbc2.highestcogmax, rbc3.highestcogmax)
		t5.ToggleSwitch(rbc2.rerollquests, rbc3.rerollquests)
		t5.SetSlider(rbc2.rerollquestsmin, rbc3.rerollquestsmin)
		t5.ToggleSwitch(rbc2.cogupgrades, rbc3.cogupgrades)
		t5.ToggleSwitch(rbc2.rerollupgrades, rbc3.rerollupgrades)
		t5.SetSlider(rbc2.rerollupgradesmax, rbc3.rerollupgradesmax)
		t5.ToggleSwitch(rbc2.upgrades, rbc3.upgrades)
		t5.ToggleSwitch(rbc2.mask, rbc3.mask)
		t5.SetSlider(rbc2.maskmin, rbc3.maskmin)
		t5.SetDropdown(rbc2.bluemask, rbc3.bluemask)
		t5.SetDropdown(rbc2.redmask, rbc3.redmask)
		t5.SetDropdown(rbc2.whitemask, rbc3.whitemask)
		t5.ToggleSwitch(rbc2.tool, rbc3.tool)
		t5.SetSlider(rbc2.toolmin, rbc3.toolmin)
		t5.SetDropdown(rbc2.bluetool, rbc3.bluetool)
		t5.SetDropdown(rbc2.redtool, rbc3.redtool)
		t5.SetDropdown(rbc2.whitetool, rbc3.whitetool)
		t5.ToggleSwitch(rbc2.amulet, amulet5.cog)
		t5.ToggleSwitch(rbc2.amuletold, amulet5.cogold)
		local webhook = p818.webhook
		local webhook2 = t12.webhook
		t2.inventory = u35.getinventory()
		t2.dashboard = nil
		t5.ToggleSwitch(webhook.enabled, webhook2.enabled)
		t5.SetSlider(webhook.interval, webhook2.interval)
		t5.SetTextBox(webhook.url, webhook2.url)
		t5.ToggleSwitch(webhook.balloon, webhook2.balloon)
		t5.ToggleSwitch(webhook.nectars, webhook2.nectars)
		t5.ToggleSwitch(webhook.planters, webhook2.planters)
		t5.ToggleSwitch(webhook.items, webhook2.items)
		t5.ToggleSwitch(webhook.console, webhook2.console)
		t5.ToggleSwitch(webhook.questdone, webhook2.questdone)
		t5.ToggleSwitch(webhook.stickers, webhook2.stickers)
		t5.ToggleSwitch(webhook.beequips, webhook2.beequips)
		t5.ToggleSwitch(webhook.drives, webhook2.drives)
		t5.ToggleSwitch(webhook.dappershop, webhook2.dappershop)
		t5.ToggleSwitch(webhook.disconnect, webhook2.disconnect)
		if webhook.events then t5.ToggleSwitch(webhook.events, webhook2.events) end
		if webhook.blenderdone then t5.ToggleSwitch(webhook.blenderdone, webhook2.blenderdone) end
		if webhook.watchdog then t5.ToggleSwitch(webhook.watchdog, webhook2.watchdog) end
		t5.SetTextBox(webhook.disconnectid, webhook2.disconnectid)
		t5.ToggleSwitch(webhook.graphenabled, webhook2.graph)
		t5.SetTextBox(webhook.graphurl, webhook2.graphurl)
		t5.ToggleSwitch(webhook.dashboard, webhook2.dashboard)
		t5.SetTextBox(webhook.key, webhook2.key)
		if p818.sessionWebhook then
			local sw = p818.sessionWebhook
			if sw.enabled then pcall(t5.ToggleSwitch, sw.enabled, webhook2.enabled, true) end
			if sw.interval then pcall(t5.SetSlider, sw.interval, webhook2.interval, true) end
			if sw.url and sw.url.Instance then sw.url.Instance.Text = type(webhook2.url) == "string" and webhook2.url or ""end
			if sw.dashboard then pcall(t5.ToggleSwitch, sw.dashboard, webhook2.dashboard, true) end
			if sw.key and sw.key.Instance then sw.key.Instance.Text = type(webhook2.key) == "string" and webhook2.key or ""end
			if sw.refresh then pcall(sw.refresh) end
		end
		local config = p818.config
		local vars = t12.vars
		vars.movement = "Walk"
		t9:Cancel("walkspeed")
		t5.ToggleSwitch(config.cannon, vars.cannon)
		t5.ToggleSwitch(config.jumpshortcuts, vars.jumpshortcuts)
		t5.ToggleSwitch(config.gliderspeed, vars.gliderspeed ~= false)
		if config.antislip then t5.ToggleSwitch(config.antislip, vars.antislip ~= false) end
		if config.gliderCancelEnabled then t5.ToggleSwitch(config.gliderCancelEnabled, vars.gliderCancelEnabled ~= false) end
		if config.gliderCancelMode then t5.SetDropdown(config.gliderCancelMode, tostring(vars.gliderCancelMode or "Seconds")) end
		if config.gliderCancelStuds then t5.SetSlider(config.gliderCancelStuds, tonumber(vars.gliderCancelStuds) or 2, nil, true) end
		if config.gliderCancelSeconds then t5.SetSlider(config.gliderCancelSeconds, tonumber(vars.gliderCancelSeconds) or 0, nil, true) end
		if config.gliderOpenOffset then t5.SetSlider(config.gliderOpenOffset, tonumber(vars.gliderOpenOffset) or 0, nil, true) end
		if config.lootOnWay then t5.ToggleSwitch(config.lootOnWay, vars.lootOnWay ~= false) end
		t5.RemoveAllDropdownItems(config.config)
		for _, v in ipairs(listfiles("atlas1")) do
			local v5135 = string.gsub(v, "\\", "/")
			local low5135 = string.lower(v5135)
			if low5135 ~= "atlas1/default.json" and low5135 ~= "atlas1/blue_default.json" and string.find(low5135, "%.json$") and not string.find(low5135, "%.bak$") then
				t5.AddDropdownItem(config.config, config.settingsfolder, string.gsub(string.gsub(v5135, "atlas1/", ""), "%.json$", ""))
			end
		end
		t5.SetDropdown(config.config, u62)
		t5.SetTextBox(config.title, vars.title)
		if not vars.title or vars.title == "" or vars.title == "Atlas v1.2" then
			vars.title = "Atlas v1.3"
			config.title.Callback("Atlas v1.3")
		end
		t5.SetTextBox(config.background, vars.background)
		t5.SetTextBox(config.scale, vars.scale)
		if config.autocontrast then
			t5.ToggleSwitch(config.autocontrast, vars.autocontrast ~= false, true)
		end
		if not vars.atlas13RestoreV1 then
			local _atCol = Color3.fromRGB(41, 74, 122)
			local _atBg = Color3.fromRGB(21, 22, 23)
			local _ah, _as, _av = _atCol:ToHSV()
			local _bh, _bs, _bv = _atBg:ToHSV()
			vars.atlas12RestoreV1 = true
			vars.atlas13RestoreV1 = true
			vars.cyfocusV1 = nil
			vars.color = {_ah, _as, _av}
			vars.bgColor = {_bh, _bs, _bv}
			vars.uiTransparency = tonumber(vars.uiTransparency) or 0
			vars.topBarTransparency = tonumber(vars.topBarTransparency) or 0
			config.color(_atCol)
			if _G._AtlasApplyCustomTheme then pcall(_G._AtlasApplyCustomTheme) end
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		else
			config.color(type_(vars.color) == "table" and Color3.fromHSV(unpack(vars.color)))
			if _G._AtlasApplyCustomTheme then pcall(_G._AtlasApplyCustomTheme) end
		end
		if config.uiTransparency then pcall(t5.SetSlider, config.uiTransparency, math.clamp(tonumber(vars.uiTransparency) or 0, 0, 0.95), true) end
		if config.topBarTransparency then pcall(t5.SetSlider, config.topBarTransparency, math.clamp(tonumber(vars.topBarTransparency) or 0, 0, 0.95), true) end
		local debug_2 = p818.debug
		local autofarm2 = t12.autofarm
		local misc4 = t12.misc
		local assist = t12.assist
		local antilag = t12.antilag
		local detected = t12.detected
		t5.ToggleSwitch(debug_2.anonymous, misc4.anonymous)
		t5.ToggleSwitch(debug_2.multiplefields, autofarm2.multiplefields)
		t5.ToggleSwitch(debug_2.mobiletoggle, misc4.mobiletoggle)
		t5.ToggleSwitch(debug_2.console, misc4.console)
		t5.ToggleSwitch(debug_2.autorejoin, misc4.autorejoin, true)
		if debug_2.watchdog then
			t5.ToggleSwitch(debug_2.watchdog, misc4.watchdog)
		end
		if debug_2.watchdogsec then
			t5.SetSlider(debug_2.watchdogsec, misc4.watchdogsec or 45)
		end
		if debug_2.autoCleanDeadTokens then
			t5.ToggleSwitch(debug_2.autoCleanDeadTokens, misc4.autoCleanDeadTokens ~= false)
		end
		if t10.watchdog then
			t10.watchdog(misc4.watchdog == true)
		end
		if t10.autorotatefield then
			t10.autorotatefield(autofarm2.autorotatefield == true)
		end
		if p818.farming and p818.farming.autorotatefield then
			t5.ToggleSwitch(p818.farming.autorotatefield, autofarm2.autorotatefield)
		end
		t5.ToggleSwitch(debug_2.tokens, antilag.tokens)
		t5.ToggleSwitch(debug_2.honeytokens, antilag.honeytokens)
		t5.ToggleSwitch(debug_2.particles, antilag.particles)
		if debug_2.hidemeteors then t5.ToggleSwitch(debug_2.hidemeteors, antilag.hidemeteors) end
		if debug_2.hidestarshower then t5.ToggleSwitch(debug_2.hidestarshower, antilag.hidestarshower) end
		if debug_2.hidecoconuts then t5.ToggleSwitch(debug_2.hidecoconuts, antilag.hidecoconuts) end
		t5.ToggleSwitch(debug_2.precise, antilag.precise)
		t5.ToggleSwitch(debug_2.dupedtokens, antilag.dupedtokens)
		t5.ToggleSwitch(debug_2.blooms, antilag.blooms)
		t5.ToggleSwitch(debug_2.marks, antilag.marks)
		t5.ToggleSwitch(debug_2.bees, antilag.bees)
		t5.ToggleSwitch(debug_2.flowers, antilag.flowers)
		t5.ToggleSwitch(debug_2.balloons, antilag.balloons)
		t5.ToggleSwitch(debug_2.decorations, antilag.decorations)
		t5.ToggleSwitch(debug_2.textures, antilag.textures)
		if debug_2.destroyhives then t5.ToggleSwitch(debug_2.destroyhives, antilag.destroyhives) end
		if debug_2.destroyflowertoppers then t5.ToggleSwitch(debug_2.destroyflowertoppers, antilag.destroyflowertoppers) end
		t5.ToggleSwitch(debug_2.rendering, antilag.norender)
		t5.ToggleSwitch(debug_2.players, antilag.players)
		t5.ToggleSwitch(debug_2.bssui, antilag.bssui)
		t5.ToggleSwitch(debug_2.main, antilag.main)
		detected.fastshower = false
		detected.fastcoconut = false
		detected.fastcombococonut = false
		detected.fastrare = false
		detected.tprare = false
		t5.ToggleSwitch(debug_2.enabled, assist.enabled)
		t5.ToggleSwitch(debug_2.combococonuts, assist.combococonuts)
		t5.ToggleSwitch(debug_2.showers, assist.showers)
		t5.ToggleSwitch(p818.home.stop_everything, not v5074, true)
		u27 = v5074
		_G._AtlasStopped = not v5074
		if t18 then t18._stopped = not v5074 end
		if v5074 and t1 and t1.context then
			t1.context.cancelled = nil
			t1.context.cancelled2 = nil
		end
	end
	-- Unified tab layout: merge Goals + Hive into Session Info, move Customize (Config) into Debug
	pcall(function()
		if not (t5 and t5._tabs and t5._folders) then return end
		local sesTab = t5._tabs["Session Info"]
		local goalsTab = t5._tabs["Goals"]
		local hiveTab = t5._tabs["Hive"]
		local cfgTab = t5._tabs["Config"]
		local dbgTab = t5._tabs["Debug"]
		local function _ensureOrderLayout(host)
			if not host then return end
			local lay = host:FindFirstChildOfClass("UIListLayout")
			if lay then lay.SortOrder = Enum.SortOrder.LayoutOrder end
		end
		local function _moveFolder(oldTab, title, destHost, destTabName, order)
			if not destHost then return end
			local oldKey = oldTab .. "::" .. title
			local fObj = t5._folders[oldKey]
			if fObj and fObj.Instance then
				fObj.Instance.Parent = destHost
				fObj.Instance.LayoutOrder = order
				fObj.Instance.Visible = true
				if oldKey ~= (destTabName .. "::" .. title) then
					t5._folders[destTabName .. "::" .. title] = fObj
					t5._folders[oldKey] = nil
				end
			end
		end
		if sesTab and sesTab.frame1 then
			local sL = sesTab.frame1
			local sR = sesTab.frame2 or sesTab.frame1
			_ensureOrderLayout(sL)
			_ensureOrderLayout(sR)
			-- Left column: Hive Viewer (top), Items received, Rune Spawn Alert
			_moveFolder("Hive", "Hive Viewer", sL, "Session Info", 10)
			_moveFolder("Session Info", "Items received", sL, "Session Info", 20)
			_moveFolder("Hive", "Rune Spawn Alert", sL, "Session Info", 30)
			-- Right column: Mutations (top), Level All (includes Auto Bee Slots), Time Breakdown, Goals/Craft
			_moveFolder("Hive", "Select for Mutations", sR, "Session Info", 10)
			_moveFolder("Hive", "Hive | Level All", sR, "Session Info", 20)
			_moveFolder("Session Info", "Time Breakdown", sR, "Session Info", 40)
			-- Blender & Equipment Goals live directly under Progression in Toys
			_moveFolder("Goals", "Material Sources", sR, "Session Info", 55)
			-- Move any remaining dynamic Goals folders (calculators etc.) to bottom-right
			local gOrder = 60
			local goalsRem = {}
			for fKey, fObj in t5._folders do
				local tn, ft = tostring(fKey):match("^(.-)::(.*)$")
				if tn == "Goals" and ft and ft ~= "Blender" and ft ~= "Equipment Goals" and ft ~= "Craft" and fObj and fObj.Instance then
					table.insert(goalsRem, {key = fKey, title = ft, obj = fObj})
				end
			end
			table.sort(goalsRem, function(a, b) return a.title < b.title end)
			for _, rec in ipairs(goalsRem) do
				rec.obj.Instance.Parent = sR
				rec.obj.Instance.LayoutOrder = gOrder
				gOrder += 5
				t5._folders["Session Info::" .. rec.title] = rec.obj
				t5._folders[rec.key] = nil
			end
			-- Plain text line headers (no bulky icon card block) for Blender & Equipment Goals
			local function _applyPlainTextHeader(fKey, labelText)
				local fObj = t5._folders[fKey]
				if not (fObj and fObj.Instance) then return end
				local hdr = fObj.Instance:FindFirstChildOfClass("TextButton")
				if not hdr then return end
				hdr:SetAttribute("_PlainTextStyled", true)
				fObj._closedHeight = 22
				fObj._compactBoxTop = false
				hdr.Size = UDim2.new(1, 0, 0, 22)
				hdr.BackgroundTransparency = 1
				hdr.BorderSizePixel = 0
				hdr.TextXAlignment = Enum.TextXAlignment.Left
				hdr.Font = Enum.Font.GothamBold
				hdr.TextSize = 12
				hdr.TextColor3 = Color3.fromRGB(224, 230, 240)
				hdr.Text = "  " .. labelText
				local _fa = hdr:FindFirstChild("_FolderAccent")
				if _fa then _fa.Visible = false end
				local _fb = fObj.Instance:FindFirstChild("_FolderBorder")
				if _fb then _fb.Transparency = 0.85 end
				if fObj.Indicator then
					fObj.Indicator.Position = UDim2.new(1, -18, 0.5, -7)
				end
				pcall(t5.ToggleFolder, fObj, false, false)
			end
			-- Style remaining Session Info blocks as compact collapsible icon blocks
			local _compactSessionMeta = {
				["Select for Mutations"] = {title = "Select for Mutations", sub = "Until Mutation feeder", icon = "rbxassetid://4483236276", accent = Color3.fromRGB(168, 224, 132)},
				["Items received"] = {title = "Items Received", sub = "Drops & gains log", icon = "rbxassetid://1472135114", accent = Color3.fromRGB(240, 198, 92)},
				["Time Breakdown"] = {title = "Time Breakdown", sub = "Session activity stats", icon = "rbxassetid://247421299", accent = Color3.fromRGB(122, 186, 248)},
				["Hive | Level All"] = {title = "Level All & Slots", sub = "Leveling & auto bee slots", icon = "rbxassetid://2028574353", accent = Color3.fromRGB(124, 224, 154)},
				["Rune Spawn Alert"] = {title = "Rune Alerts", sub = "Active rune events", icon = "rbxassetid://104576490572761", accent = Color3.fromRGB(110, 210, 255)},
				["Material Sources"] = {title = "Material Sources", sub = "Where to farm items", icon = "rbxassetid://2504978518", accent = Color3.fromRGB(224, 162, 112)},
			}
			local function _applyCompactSessionCard(fKey, meta)
				local fObj = t5._folders[fKey]
				if not (fObj and fObj.Instance) then return end
				local hdr = fObj.Instance:FindFirstChildOfClass("TextButton")
				if not hdr or hdr:GetAttribute("_CompactStyled") then return end
				hdr:SetAttribute("_CompactStyled", true)
				fObj._closedHeight = 36
				fObj._compactBoxTop = true
				hdr.Size = UDim2.new(1, 0, 0, 36)
				hdr.Text = ""
				local icoBox = instanceNew("Frame")
				icoBox.Name = "_CompactIconBox"
				icoBox.Size = UDim2.fromOffset(24, 24)
				icoBox.Position = UDim2.new(0, 8, 0.5, -12)
				icoBox.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
				icoBox.BorderSizePixel = 0
				icoBox.ZIndex = hdr.ZIndex + 2
				icoBox.Parent = hdr
				local ibc = instanceNew("UICorner") ibc.CornerRadius = UDim.new(0, 4) ibc.Parent = icoBox
				local ibs = instanceNew("UIStroke") ibs.Thickness = 1 ibs.Transparency = 0.55 ibs.Color = meta.accent ibs.Parent = icoBox
				local ico = instanceNew("ImageLabel")
				ico.BackgroundTransparency = 1
				ico.ScaleType = Enum.ScaleType.Fit
				ico.Size = UDim2.fromOffset(18, 18)
				ico.Position = UDim2.fromOffset(3, 3)
				ico.Image = meta.icon or ""
				ico.ZIndex = icoBox.ZIndex + 1
				ico.Parent = icoBox
				local tLbl = instanceNew("TextLabel")
				tLbl.BackgroundTransparency = 1
				tLbl.Position = UDim2.fromOffset(38, 4)
				tLbl.Size = UDim2.new(1, -66, 0, 14)
				tLbl.Font = Enum.Font.GothamBold
				tLbl.TextSize = 11
				tLbl.TextXAlignment = Enum.TextXAlignment.Left
				tLbl.TextTruncate = Enum.TextTruncate.AtEnd
				tLbl.TextColor3 = Color3.fromRGB(237, 237, 237)
				tLbl.Text = meta.title or "Section"
				tLbl.ZIndex = hdr.ZIndex + 2
				tLbl.Parent = hdr
				local sLbl = instanceNew("TextLabel")
				sLbl.BackgroundTransparency = 1
				sLbl.Position = UDim2.fromOffset(38, 18)
				sLbl.Size = UDim2.new(1, -66, 0, 12)
				sLbl.Font = Enum.Font.Gotham
				sLbl.TextSize = 9
				sLbl.TextXAlignment = Enum.TextXAlignment.Left
				sLbl.TextTruncate = Enum.TextTruncate.AtEnd
				sLbl.TextColor3 = Color3.fromRGB(165, 165, 165)
				sLbl.Text = meta.sub or "Click to expand"
				sLbl.ZIndex = hdr.ZIndex + 2
				sLbl.Parent = hdr
				if fObj.Indicator then
					fObj.Indicator.Position = UDim2.new(1, -20, 0.5, -7)
				end
				local _fa = hdr:FindFirstChild("_FolderAccent")
				if _fa then _fa.Visible = false end
				pcall(t5.ToggleFolder, fObj, false, false)
			end
			_applyPlainTextHeader("Session Info::Craft", "Blender")
			_applyPlainTextHeader("Session Info::Blender", "Blender")
			_applyPlainTextHeader("Session Info::Equipment Goals", "Equipment Goals")
			for sTitle, meta in _compactSessionMeta do
				_applyCompactSessionCard("Session Info::" .. sTitle, meta)
			end
			for _, rec in ipairs(goalsRem) do
				if rec.title ~= "Blender" and rec.title ~= "Equipment Goals" and rec.title ~= "Craft" then
					_applyCompactSessionCard("Session Info::" .. rec.title, {
						title = rec.title,
						sub = "Click to expand",
						icon = "rbxassetid://15742519363",
						accent = Color3.fromRGB(156, 142, 212),
					})
				end
			end
			if goalsTab and goalsTab.button then goalsTab.button.Visible = false end
			if hiveTab and hiveTab.button then hiveTab.button.Visible = false end
			t5._tabs["Goals"] = sesTab
			t5._tabs["Hive"] = sesTab
			if sesTab.button then sesTab.button.Text = "   Session" end
		end
		if dbgTab and dbgTab.frame1 then
			local dL = dbgTab.frame1
			local dR = dbgTab.frame2 or dbgTab.frame1
			_ensureOrderLayout(dL)
			_ensureOrderLayout(dR)
			_moveFolder("Debug", "Debug", dL, "Debug", 10)
			_moveFolder("Debug", "Movement", dL, "Debug", 20)
			_moveFolder("Config", "Movement", dL, "Debug", 20)
			_moveFolder("Config", "Settings", dL, "Debug", 30)
			_moveFolder("Config", "Top Bar & Smart Search", dL, "Debug", 40)
			_moveFolder("Config", "User Interface", dR, "Debug", 10)
			_moveFolder("Config", "Credits", dR, "Debug", 20)
			if cfgTab and cfgTab.button then cfgTab.button.Visible = false end
			t5._tabs["Config"] = dbgTab
			t5._tabs["Customize"] = dbgTab
		end
		-- Keep Smart Search free of duplicate hidden aliases
		if _G._AtlasRefreshPinBadges then pcall(_G._AtlasRefreshPinBadges) end
	end)
