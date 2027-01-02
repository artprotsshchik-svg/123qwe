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
	if misc2.memRejoin == nil then misc2.memRejoin = false end
	if misc2.memRejoinGb == nil then misc2.memRejoinGb = 4 end
	debug_.memRejoin = v3818("Auto Rejoin on 4GB Memory", Debug2, nil, misc2, "memRejoin", {
		Tooltip = "Automatically saves preset and rejoins when\ntotal Roblox memory reaches 4 GB (4096 MB)\nfor 2 consecutive checks (20s)."
	})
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
	local spawnAlertsFolder = v3816("Alerts", Debug)
	if misc2.spawnAlerts == nil then misc2.spawnAlerts = true end
	if misc2.alertSprout == nil then misc2.alertSprout = true end
	if misc2.alertVicious == nil then misc2.alertVicious = true end
	if misc2.alertWindy == nil then misc2.alertWindy = true end
	if misc2.alertPuffshroom == nil then misc2.alertPuffshroom = true end
	if misc2.alertPuffRarities == nil then misc2.alertPuffRarities = false end
	if tonumber(misc2.alertPuffMinLvl) == nil then misc2.alertPuffMinLvl = 1 end
	if misc2.alertBalloonBlessing == nil then misc2.alertBalloonBlessing = false end
	if tonumber(misc2.alertBalloonBlessingMin) == nil then misc2.alertBalloonBlessingMin = 10 end
	if misc2.alertBalloonBlessingMode == nil then misc2.alertBalloonBlessingMode = "Alert + Auto Refresh" end
	if misc2.alertBalloonBlessingWaitHive == nil then misc2.alertBalloonBlessingWaitHive = false end
	if tonumber(misc2.alertBalloonBlessingDelay) == nil then misc2.alertBalloonBlessingDelay = 1.2 end
	if t12.rbc and t12.rbc.goldcogAlert == nil then t12.rbc.goldcogAlert = false end
	local function _refreshSpawnAlertHooks()
		if t3 and t3.sprouts then pcall(t3.sprouts) end
		if t3 and t3.puffshrooms then pcall(t3.puffshrooms) end
		if _G._AtlasRefreshAlertUI then pcall(_G._AtlasRefreshAlertUI, false) end
	end
	debug_.spawnAlerts = v3818("Enable Alerts", spawnAlertsFolder, _refreshSpawnAlertHooks, misc2, "spawnAlerts", {
		Tooltip = "Unified floating alert card (Golden Cog style) with field name & icon\nfor Sprout, Vicious Bee, Windy Bee, Puffshroom, Golden Cogmower, and Balloon Blessing."
	})
	debug_.alertSprout = v3818("Alert: Sprout", spawnAlertsFolder, _refreshSpawnAlertHooks, misc2, "alertSprout")
	debug_.alertVicious = v3818("Alert: Vicious Bee", spawnAlertsFolder, nil, misc2, "alertVicious")
	debug_.alertWindy = v3818("Alert: Windy Bee", spawnAlertsFolder, nil, misc2, "alertWindy")
	debug_.alertPuffshroom = v3818("Alert: Puffshroom", spawnAlertsFolder, _refreshSpawnAlertHooks, misc2, "alertPuffshroom")
	debug_.alertPuffRarities = v3820("Alert: Puffshroom Rarities", spawnAlertsFolder, {
		"Common",
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
	}, nil, function()
		if _G._AtlasRescanPuffAlerts then pcall(_G._AtlasRescanPuffAlerts) end
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end, misc2, "alertPuffRarities", {
		Multiple = true,
		Tooltip = "Filter Puffshroom spawn alerts by rarity.\nLeave empty to alert on ALL rarities.\nIf 5 or fewer Puffshrooms exist, they are always shown.\nLive spawn alerts stay in the menu until removed."
	})
	debug_.alertPuffMinLvl = v3821("Alert: Puff Min Level", spawnAlertsFolder, function()
		if _G._AtlasRescanPuffAlerts then pcall(_G._AtlasRescanPuffAlerts) end
	end, 1, 30, misc2, "alertPuffMinLvl", {Left = true})
	debug_.goldcogAlert = v3818("Alert: Golden Cogmower", spawnAlertsFolder, function(on)
		if _G._AtlasRefreshAlertUI then pcall(_G._AtlasRefreshAlertUI, true) end
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end, t12.rbc, "goldcogAlert", {
		Tooltip = "Shows live Golden Cogmower spawns in the unified Alerts window."
	})
	local _bbAlertBusy = false
	local _bbAlertLastRunAt = 0
	local _bbAlertLastNotifyAt = 0
	debug_.alertBalloonBlessing = v3818("Alert: Balloon Blessing (Auto Refresh)", spawnAlertsFolder, function(on)
		if on then
			_bbAlertLastNotifyAt = 0
		end
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end, misc2, "alertBalloonBlessing", {
		Tooltip = "Reminds when Balloon Blessing is low (<= N min).\nEven when the script is OFF (or Stop Everything is ON),\nit walks to your Hive to convert your Hive Balloon to refresh the blessing,\nthen returns to your exact previous spot. It will NOT turn the script back on."
	})
	debug_.alertBalloonBlessingMin = v3821("Balloon Alert At (min)", spawnAlertsFolder, function()
		_bbAlertLastNotifyAt = 0
	end, 1, 55, misc2, "alertBalloonBlessingMin", {
		Left = true
	})
	debug_.alertBalloonBlessingMode = v3820("Balloon Alert Mode", spawnAlertsFolder, {
		"Alert + Auto Refresh",
		"Alert Only"
	}, nil, nil, misc2, "alertBalloonBlessingMode")
	debug_.alertBalloonBlessingWaitHive = v3818("Balloon Wait If Missing", spawnAlertsFolder, nil, misc2, "alertBalloonBlessingWaitHive", {
		Tooltip = "When refreshing while OFF and no Hive Balloon is active yet,\nwaits quietly for up to 20s for a Hive Balloon before returning."
	})
	debug_.alertBalloonBlessingDelay = v3821("Balloon Post-Convert Wait (s)", spawnAlertsFolder, nil, 0.2, 5.0, misc2, "alertBalloonBlessingDelay", {Left = true, Res = 0.2})
	v3814("Info: Works even when OFF — converts Hive Balloon to refresh Balloon Blessing, returns to your exact point, and keeps the script OFF.", spawnAlertsFolder, true)
	t9:Add("balloonBlessingAlert", function()
		local function _readBbHiveState(hiveObj)
			local phase = ""
			pcall(function()
				if hiveObj and hiveObj:FindFirstChild("Phase") then
					phase = tostring(hiveObj.Phase.Value or "")
				end
			end)
			local apiText = ""
			pcall(function()
				if hiveObj and hiveObj:FindFirstChild("Platform") and t11 and t11.HivesText then
					local txt = u60(t11.HivesText, LocalPlayer, hiveObj.Platform.Value)
					if type(txt) == "string" then apiText = txt end
				end
			end)
			local guiText = ""
			pcall(function()
				local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
				local sg = pg and pg:FindFirstChild("ScreenGui")
				local ab = sg and sg:FindFirstChild("ActivateButton")
				if ab and ab.Visible ~= false then
					local tb = ab:FindFirstChild("TextBox") or ab:FindFirstChildWhichIsA("TextLabel") or (ab:IsA("TextButton") and ab or nil)
					if tb and type(tb.Text) == "string" then guiText = tb.Text end
				end
			end)
			local isStopText = (string.find(apiText, "Stop Making Honey", 1, true) ~= nil)
				or (string.find(guiText, "Stop Making Honey", 1, true) ~= nil)
			local isMakeText = (not isStopText) and (
				(string.find(apiText, "Make Honey", 1, true) ~= nil)
				or (string.find(guiText, "Make Honey", 1, true) ~= nil)
			)
			local isMaking = (phase ~= "" and phase ~= "Idle") or isStopText
			local canPress = (not isMaking) and (isMakeText or (apiText == "" and guiText == "" and phase == "Idle"))
			return isMaking, canPress
		end
		while true do
			if not (_AtlasCore and _AtlasCore.Active and ScreenGui and ScreenGui.Parent) then
				break
			end
			local m = t12 and t12.misc
			if m and m.alertBalloonBlessing == true and not _bbAlertBusy then
				local leftSec = _G._AtlasGetBalloonBlessingLeft and _G._AtlasGetBalloonBlessingLeft() or nil
				local thrMin = math.clamp(tonumber(m.alertBalloonBlessingMin) or 10, 1, 55)
				if leftSec ~= nil and leftSec > 0 and leftSec <= (thrMin * 60) then
					local hasHiveBalloon = (u60(ClientStatCache.Get, nil, "HiveBalloon") ~= nil)
					local nowC = os.clock()
					local timeStr = string.format("%dm %02ds", math.floor(leftSec / 60), math.floor(leftSec % 60))
					if m.spawnAlerts ~= false and (nowC - _bbAlertLastNotifyAt) >= 25 then
						_bbAlertLastNotifyAt = nowC
						if _G._AtlasPushUnifiedAlert then
							pcall(_G._AtlasPushUnifiedAlert, "balloon", "Balloon Blessing: " .. timeStr, hasHiveBalloon and "Converting Hive Balloon..." or "No Hive Balloon!", Color3.fromRGB(118, 206, 255), 35)
						elseif u43 then
							pcall(u43, "Balloon Blessing", timeStr .. (hasHiveBalloon and " — refreshing at hive" or " — no Hive Balloon"))
						end
					end
					local lastConv = (t18 and t18._lastBalloonConvertAt) or 0
					local _bbMode = m.alertBalloonBlessingMode or "Alert + Auto Refresh"
					local _wantAutoRefresh = (_bbMode ~= "Alert Only")
					if _wantAutoRefresh and (hasHiveBalloon or m.alertBalloonBlessingWaitHive == true) and (nowC - _bbAlertLastRunAt) >= 90 and (nowC - lastConv) >= 90 then
						local mainRunning = (u27 == true) and (not _G._AtlasStopped) and (t12.autofarm and t12.autofarm.enabled == true)
						if mainRunning then
							-- Main script is running: let standard convert task handle it
							if t18 then t18._puffForceBalloonConvert = nowC + 25 end
							_bbAlertLastRunAt = nowC
						else
							-- Script is OFF: convert Hive Balloon and return to exact saved point without enabling the script
							local ch = LocalPlayer and LocalPlayer.Character
							local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
							local hum = ch and ch:FindFirstChildOfClass("Humanoid")
							local hcVal = LocalPlayer and LocalPlayer:FindFirstChild("Honeycomb")
							local hiveNow = (hcVal and hcVal.Value) or Value2
							local spawnPosObj = LocalPlayer and LocalPlayer:FindFirstChild("SpawnPos")
							if hrp and hum and hum.Health > 0 and hiveNow and spawnPosObj and spawnPosObj.Value then
								_bbAlertBusy = true
								_bbAlertLastRunAt = nowC
								local savedPos = hrp.Position
								local hivePos = spawnPosObj.Value.Position
								local bbCtx = { cancelled = false, allowWhileStopped = true }
								local okRun, errRun = pcall(function()
									local startAt = os.clock()
									local nextPressAt = 0
									local waitMissingUntil = (not u60(ClientStatCache.Get, nil, "HiveBalloon") and (t12.misc and t12.misc.alertBalloonBlessingWaitHive == true)) and (startAt + 20) or nil
									while _AtlasCore.Active and ScreenGui and ScreenGui.Parent and (t12.misc and t12.misc.alertBalloonBlessing == true) do
										if u27 == true and (not _G._AtlasStopped) and (t12.autofarm and t12.autofarm.enabled == true) then
											-- User manually started the script; hand off cleanly
											if t18 then t18._puffForceBalloonConvert = os.clock() + 20 end
											break
										end
										if (os.clock() - startAt) > 150 then break end
										if not u60(ClientStatCache.Get, nil, "HiveBalloon") then
											if waitMissingUntil and os.clock() < waitMissingUntil then
												task.wait(0.5)
												continue
											end
											break
										end
										waitMissingUntil = nil
										ch = LocalPlayer.Character
										hrp = ch and ch:FindFirstChild("HumanoidRootPart")
										hum = ch and ch:FindFirstChildOfClass("Humanoid")
										if not (hrp and hum and hum.Health > 0) then
											task.wait(0.5)
											continue
										end
										if (hrp.Position - hivePos).Magnitude > 9 then
											if v133 then
												pcall(v133, bbCtx, hivePos, "Hive", nil, nil, true)
											else
												pcall(hum.MoveTo, hum, hivePos)
											end
										else
											local isMaking, canPress = _readBbHiveState(hiveNow)
											if not isMaking and os.clock() >= nextPressAt then
												if not canPress and (hrp.Position - hivePos).Magnitude > 4.5 then
													pcall(hum.MoveTo, hum, hivePos)
												elseif hiveNow:FindFirstChild("Platform") and t11 and t11.Hives then
													pcall(u60, t11.Hives, LocalPlayer, hiveNow.Platform.Value)
													nextPressAt = os.clock() + 3.0
												end
											end
										end
										task.wait(0.45)
									end
									-- Give the game a moment to apply the refreshed blessing
									if not u60(ClientStatCache.Get, nil, "HiveBalloon") then
										if t18 then t18._lastBalloonConvertAt = os.clock() end
										task.wait(math.clamp(tonumber(t12.misc and t12.misc.alertBalloonBlessingDelay) or 1.2, 0.2, 5.0))
										if _G._AtlasPushUnifiedAlert and (t12.misc and t12.misc.spawnAlerts ~= false) then
											pcall(_G._AtlasPushUnifiedAlert, "balloon", "Balloon Blessing refreshed", "Returning to saved point", Color3.fromRGB(92, 224, 134), 20)
										end
									end
									-- Return to exact saved spot (ONLY if user didn't re-enable the main script)
									if _AtlasCore.Active and ScreenGui and ScreenGui.Parent and not (u27 == true and (not _G._AtlasStopped) and (t12.autofarm and t12.autofarm.enabled == true)) then
										local retDeadline = os.clock() + 45
										while _AtlasCore.Active and os.clock() < retDeadline do
											ch = LocalPlayer.Character
											hrp = ch and ch:FindFirstChild("HumanoidRootPart")
											hum = ch and ch:FindFirstChildOfClass("Humanoid")
											if not (hrp and hum and hum.Health > 0) then break end
											if (hrp.Position - savedPos).Magnitude <= 5 then break end
											if u27 == true and (not _G._AtlasStopped) and (t12.autofarm and t12.autofarm.enabled == true) then break end
											if v133 then
												pcall(v133, bbCtx, savedPos, "Saved Point", nil, nil, true)
											else
												pcall(hum.MoveTo, hum, savedPos)
												task.wait(0.25)
											end
											if (hrp.Position - savedPos).Magnitude <= 5 then break end
											task.wait(0.15)
										end
										pcall(function()
											local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
											local r = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
											if h then h:Move(Vector3.zero, false) end
											if h and r then h:MoveTo(r.Position) end
										end)
									end
								end)
								bbCtx.cancelled = true
								_bbAlertBusy = false
								if not okRun and t6 and t6.error then
									t6.error("BalloonAlert:", tostring(errRun))
								end
							end
						end
					end
				end
			end
			task.wait(1.0)
		end
	end)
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
	local function _isMoonDecoration(inst)
		local cur = inst
		local depth = 0
		while cur and cur ~= workspace and depth < 8 do
			local ln = string.lower(tostring(cur.Name or ""))
			if string.find(ln, "moon", 1, true)
				or string.find(ln, "lunar", 1, true)
				or string.find(ln, "crescent", 1, true) then
				return true
			end
			cur = cur.Parent
			depth += 1
		end
		return false
	end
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
			local FlowerZones = workspace:FindFirstChild("FlowerZones")
			local Shops = workspace:FindFirstChild("Shops")
			local NPCs = workspace:FindFirstChild("NPCs")
			local Gates = workspace:FindFirstChild("Gates")
			local Bees = workspace:FindFirstChild("Bees")
			local Monsters = workspace:FindFirstChild("Monsters")
			local Decorations = workspace:FindFirstChild("Decorations")
			local _charModels = {}
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr.Character then _charModels[#_charModels + 1] = plr.Character end
			end
			local _decoToppers = {}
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
			local function _isProtectedNoCollide(inst)
				if inst:IsA("Terrain") or inst:IsA("SpawnLocation") then return true end
				if (Toys2 and inst:IsDescendantOf(Toys2))
					or (Collectibles and inst:IsDescendantOf(Collectibles))
					or (Particles and inst:IsDescendantOf(Particles))
					or (Planters and inst:IsDescendantOf(Planters))
					or (Sprouts and inst:IsDescendantOf(Sprouts))
					or (FlowerZones and inst:IsDescendantOf(FlowerZones))
					or (Shops and inst:IsDescendantOf(Shops))
					or (NPCs and inst:IsDescendantOf(NPCs))
					or (Gates and inst:IsDescendantOf(Gates))
					or (Bees and inst:IsDescendantOf(Bees))
					or (Monsters and inst:IsDescendantOf(Monsters)) then
					return true
				end
				for ci = 1, #_charModels do
					if inst == _charModels[ci] or inst:IsDescendantOf(_charModels[ci]) then
						return true
					end
				end
				if inst:FindFirstChildOfClass("TouchTransmitter")
					or inst:FindFirstChildOfClass("ProximityPrompt")
					or inst:FindFirstChildOfClass("ClickDetector")
					or inst:FindFirstChildOfClass("BillboardGui")
					or inst:FindFirstChildOfClass("SurfaceGui")
					or inst:FindFirstAncestorOfClass("Tool") then
					return true
				end
				local cg = tostring(inst.CollisionGroup or "")
				if cg ~= "" and (string.find(cg, "Barrier", 1, true) or string.find(cg, "Gate", 1, true)) then
					return true
				end
				return false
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
					if not _isHive and not _isFlowerTop and not _isMoonDecoration(descendant) then
						if ClassName == "BasePart" or ClassName == "Part" or ClassName == "MeshPart" or ClassName == "WedgePart" or ClassName == "TrussPart" or ClassName == "UnionOperation" or ClassName == "SpawnLocation" then
							if descendant.CollisionGroup == "BoostBallBarrier" then
								descendant:Destroy()
							elseif descendant.CanCollide == false and not _isProtectedNoCollide(descendant) then
								descendant.Transparency = 1
								descendant.CastShadow = false
								descendant.Reflectance = 0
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
		Tooltip = "Strips map materials, decals, textures & emitters.\nSafely hides ONLY non-collidable (CanCollide=false) pass-through visuals.\nKeeps Hives, Flower Toppers, Moon decorations, Toys, NPCs, Gates, Collectibles & interactive parts intact."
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
						if _isFlowerTopperName(child.Name) and not _isMoonDecoration(child) then
							child:Destroy()
						end
					end
				end
				for _, child in ipairs(Decorations:GetChildren()) do
					local nm = child.Name
					if not _isMoonDecoration(child) and (_fieldTopperNames[nm] or string.find(nm, "Dandelion", 1, true) or string.find(nm, "Clover", 1, true) or string.find(nm, "Rose", 1, true)) then
						child:Destroy()
					end
				end
			end
			local Flowers = workspace:FindFirstChild("Flowers")
			if Flowers then
				for _, ch in ipairs(Flowers:GetChildren()) do
					for _, sub in ipairs(ch:GetChildren()) do
						local sn = sub.Name
						if sn ~= "LeafBurst" and sn ~= "Sparkles" and sn ~= "FireParticles" and not _isMoonDecoration(sub) then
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
					if obj and not _isMoonDecoration(obj) then obj:Destroy() end
				end
				for _, child in ipairs(Decorations:GetChildren()) do
					local Name = child.Name
					if not _isMoonDecoration(child) and (Name == "ShopWord" or string.find(Name, "Sign", 1, true) or string.find(Name, "Glider", 1, true)) then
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
		Tooltip = "Destroys map props, signs, NPCs, walls, and fences.\nHives/Stickers, Flower Toppers, and Moon decorations are preserved."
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
	if assist.sprinkler == nil then assist.sprinkler = false end
	if assist.autodig == nil then assist.autodig = false end
	if assist.smartToolAim == nil then assist.smartToolAim = false end
	if assist.showersOverride == nil then assist.showersOverride = true end
	if assist.showersIdleSec == nil then assist.showersIdleSec = 0.25 end
	if assist.smartInspire == nil then assist.smartInspire = false end
	if assist.smartBoostExt == nil then assist.smartBoostExt = false end
	if assist.boostExtAll == nil then assist.boostExtAll = false end
	if assist.tokenlink == nil then assist.tokenlink = false end
	if assist.prioritytokens == nil then assist.prioritytokens = false end
	if assist.dupedtokens == nil then assist.dupedtokens = false end
	if assist.coconuts == nil then assist.coconuts = false end
	if assist.tokens == nil then assist.tokens = false end
	if assist.tokensOverride == nil then assist.tokensOverride = false end
	if assist.toggleKeybind == nil then assist.toggleKeybind = "F6" end
	if assist.toggleKeybindSound == nil then assist.toggleKeybindSound = true end
	if assist.statusHud == nil then assist.statusHud = true end
	local boostAssist = v3816("Boost Assist", Debug)
	local _playBaToggleSound = function(isOn)
		if assist.toggleKeybindSound == false then return end
		pcall(function()
			local ss = game:GetService("SoundService")
			local snd = Instance.new("Sound")
			snd.Name = "AtlasBoostAssistCue"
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
	local _baConns = {}
	local function _baDisconnect()
		for _, c in ipairs(_baConns) do pcall(c.Disconnect, c) end
		table.clear(_baConns)
	end
	local function _baHasSprinklerOnField(fieldName, fieldCenter)
		if not fieldName or not fieldCenter then return true end
		local gadgets = workspace:FindFirstChild("Gadgets")
		if gadgets then
			for _, g in ipairs(gadgets:GetChildren()) do
				local nm = g.Name
				if string.find(nm, "Sprinkler", 1, true) or string.find(nm, "Saturator", 1, true) or string.find(nm, "Soaker", 1, true) or string.find(nm, "Gusher", 1, true) or string.find(nm, "Drencher", 1, true) then
					local owner = g:FindFirstChild("Owner") or g:FindFirstChild("Player")
					local isMine = true
					if owner and owner:IsA("ObjectValue") and owner.Value and owner.Value ~= LocalPlayer then
						isMine = false
					elseif owner and owner:IsA("StringValue") and owner.Value ~= "" and owner.Value ~= LocalPlayer.Name then
						isMine = false
					end
					if isMine then
						local gPos = g:IsA("BasePart") and g.Position or (g:IsA("Model") and g:GetPivot().Position) or nil
						if gPos then
							local fOfG = v67 and v67(gPos) or nil
							if fOfG == fieldName then
								return true
							end
							local dx, dz = gPos.X - fieldCenter.X, gPos.Z - fieldCenter.Z
							if (dx * dx + dz * dz) <= 45 * 45 and math.abs(gPos.Y - fieldCenter.Y) <= 18 then
								return true
							end
						end
					end
				end
			end
		end
		return false
	end
	local function _startBoostAssist()
		if t9:Get("boostassist") then return end
		_baDisconnect()
		if assist.smartToolAim then
			if (t12.face == nil or t12.face.smartTideAim ~= false) and t10 and t10.balloons then pcall(t10.balloons, true) end
			if v77 then pcall(v77, true) end
		end
		if (assist.smartInspire or assist.smartBoostExt or assist.dupedtokens) and t10 and t10.duped then
			pcall(t10.duped, true)
		end
		t9:Add("boostassist", function()
				local autofarm2 = t12.autofarm
				local v5066
				local v5067
				local _baInsp, _baBoost, _baDuped, _baCoco, _baTL, _baPrio, _baTok
				local task1 = {
					name = "boostassist",
					priority = 100
				}
				for _, v in ipairs(t1.fallback) do
					if v.name == "combococonut" then
						v5066 = v
					elseif v.name == "showers" then
						v5067 = v
					elseif v.name == "inspireext" then
						_baInsp = v
					elseif v.name == "boostext" then
						_baBoost = v
					elseif v.name == "dupedtokens" then
						_baDuped = v
					elseif v.name == "coconuts" then
						_baCoco = v
					elseif v.name == "tokenlink" then
						_baTL = v
					elseif v.name == "prioritytoken" then
						_baPrio = v
					elseif v.name == "token" then
						_baTok = v
					end
				end
				local _baDescCombo = v5066 and {task = v5066, key = "combococonuts", isShower = true, allowArg = true} or nil
				local _baDescShower = v5067 and {task = v5067, key = "showers", isShower = true, allowArg = true} or nil
				local _baDescInsp = _baInsp and {task = _baInsp, key = "smartInspire"} or nil
				local _baDescBoost = _baBoost and {task = _baBoost, key = "smartBoostExt"} or nil
				local _baDescDuped = _baDuped and {task = _baDuped, key = "dupedtokens"} or nil
				local _baDescCoco = _baCoco and {task = _baCoco, key = "coconuts"} or nil
				local _baDescTL = _baTL and {task = _baTL, key = "tokenlink"} or nil
				local _baDescPrio = _baPrio and {task = _baPrio, key = "prioritytokens", allowArg = false} or nil
				local _baDescTok = _baTok and {task = _baTok, key = "tokens"} or nil
				local moveKeys = {
					[Enum.KeyCode.W] = true,
					[Enum.KeyCode.A] = true,
					[Enum.KeyCode.S] = true,
					[Enum.KeyCode.D] = true,
					[Enum.KeyCode.Up] = true,
					[Enum.KeyCode.Down] = true,
					[Enum.KeyCode.Left] = true,
					[Enum.KeyCode.Right] = true,
					[Enum.KeyCode.Space] = true,
				}
				local heldKeys = {}
				local lastManualAt = 0
				local lastToolClickAt = 0
				local holdingClick = false
				local enteredField = nil
				local enteredFieldAt = 0
				local function _isUserActive()
					if next(heldKeys) ~= nil then return true end
					local idleSec = math.clamp(tonumber(assist.showersIdleSec) or 0.25, 0.1, 0.5)
					return (os.clock() - lastManualAt) < idleSec
				end
				pcall(function()
					table.insert(_baConns, UserInputService.InputBegan:Connect(function(inp, gpe)
						if gpe or UserInputService:GetFocusedTextBox() then return end
						if moveKeys[inp.KeyCode] then
							heldKeys[inp.KeyCode] = true
							lastManualAt = os.clock()
						elseif inp.UserInputType == Enum.UserInputType.MouseButton1 then
							holdingClick = true
							lastToolClickAt = os.clock()
						end
					end))
					table.insert(_baConns, UserInputService.InputEnded:Connect(function(inp)
						if moveKeys[inp.KeyCode] then
							heldKeys[inp.KeyCode] = nil
							lastManualAt = os.clock()
						elseif inp.UserInputType == Enum.UserInputType.MouseButton1 then
							holdingClick = false
							lastToolClickAt = os.clock()
						end
					end))
				end)
				local lastDigAt = 0
				local lastSprinklerTryAt = 0
				local _baTasks = {}
				local _baWatchAlive = true
				local _baWatchKey = nil
				task.spawn(function()
					while _baWatchAlive do
						task.wait(0.05)
						if not _baWatchAlive then break end
						local wk = _baWatchKey
						if wk then
							if not assist.enabled or not assist[wk] or not (_AtlasCore and _AtlasCore.Active) or not ((not autofarm2.enabled) or (_G._AtlasStopped == true) or (not u27)) or _isUserActive() then
								t1.context.cancelled = true
								_baWatchKey = nil
							elseif assist.autodig and not u31 and not _G._AtlasScytheHoldDig and not t9:Get("autodig") and (os.clock() - lastDigAt) >= 0.10 then
								lastDigAt = os.clock()
								local _lc = t11 and t11.LocalCollect
								if _lc then u60(_lc) end
							end
						end
					end
				end)
				local okLoop, errLoop = pcall(function()
					while RunService.Heartbeat:Wait() do
						if not assist.enabled or not (_AtlasCore and _AtlasCore.Active) then
							_G._AtlasBoostAssistSmartActive = nil
							break
						end
						local _baCanRun = (not autofarm2.enabled) or (_G._AtlasStopped == true) or (not u27)
						if _baCanRun then
							if not (Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent) then
								_G._AtlasBoostAssistSmartActive = nil
								task.wait(0.2)
								continue
							end
							if Humanoid.Health == 0 then
								_G._AtlasBoostAssistSmartActive = nil
								enteredField = nil
								enteredFieldAt = 0
								LocalPlayer.CharacterAdded:Wait()
								wait(1)
								continue
							end
							Position = HumanoidRootPart.Position
							u65 = v67(HumanoidRootPart.Position)
							local nowTs = os.clock()
							if holdingClick then
								lastToolClickAt = nowTs
							end
							if not u65 then
								_G._AtlasBoostAssistSmartActive = nil
								enteredField = nil
								enteredFieldAt = 0
								continue
							end
							if u65 ~= enteredField then
								enteredField = u65
								enteredFieldAt = nowTs
							end
							local ch = LocalPlayer.Character
							local isGliding = ch and (ch:FindFirstChild("Glider") ~= nil or ch:FindFirstChild("Parachute") ~= nil)
							local vel = HumanoidRootPart.AssemblyLinearVelocity or HumanoidRootPart.Velocity
							local hSpeed = vel and Vector3.new(vel.X, 0, vel.Z).Magnitude or 0
							local fieldDwell = nowTs - enteredFieldAt
							local recentlyClicked = (nowTs - lastToolClickAt) <= 3.0
							local fieldSettled = (not isGliding) and (
								(recentlyClicked and fieldDwell >= 0.35)
								or (fieldDwell >= 0.9 and hSpeed < 22)
								or (fieldDwell >= 1.8)
							)
							if not fieldSettled then
								_G._AtlasBoostAssistSmartActive = nil
								continue
							end
							_G._AtlasBoostAssistSmartActive = (assist.smartToolAim == true) or nil
							if not (assist.combococonuts or assist.showers or assist.autodig or assist.sprinkler or assist.smartToolAim or assist.smartInspire or assist.smartBoostExt or assist.tokenlink or assist.prioritytokens or assist.dupedtokens or assist.coconuts or assist.tokens) then
								_G._AtlasBoostAssistSmartActive = nil
								t5.ToggleSwitch(debug_.enabled, false)
								return
							end
							-- Auto Dig inside Boost Assist (overridden by Dark Scythe smart flame timing)
							if assist.autodig and not u31 and not _G._AtlasScytheHoldDig and not t9:Get("autodig") and (nowTs - lastDigAt) >= 0.10 then
								lastDigAt = nowTs
								local _lc = t11 and t11.LocalCollect
								if _lc then u60(_lc) end
							end
							-- Auto Sprinkler / Saturator at field center if missing
							if assist.sprinkler and (nowTs - lastSprinklerTryAt) >= 3.0 and (not _isUserActive()) then
								local fz = workspace:FindFirstChild("FlowerZones")
								local zone = fz and fz:FindFirstChild(u65)
								local fCenter = zone and zone.Position
								if fCenter and not _baHasSprinklerOnField(u65, fCenter) then
									lastSprinklerTryAt = nowTs
									local targetC = Vector3.new(fCenter.X, HumanoidRootPart.Position.Y, fCenter.Z)
									local distC = ((HumanoidRootPart.Position - targetC) * Vector3.new(1, 0, 1)).Magnitude
									if distC > 4.5 then
										local moveDeadline = os.clock() + 3.0
										local lastMoveCall = 0
										while os.clock() < moveDeadline do
											if not assist.enabled or not assist.sprinkler or not (_AtlasCore and _AtlasCore.Active) or not ((not autofarm2.enabled) or (_G._AtlasStopped == true) or (not u27)) then break end
											if not (Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent) or Humanoid.Health <= 0 then break end
											if _isUserActive() then break end
											local curP = HumanoidRootPart.Position
											if v67(curP) ~= u65 then break end
											local rem = ((curP - targetC) * Vector3.new(1, 0, 1)).Magnitude
											if rem <= 4.5 then break end
											if (os.clock() - lastMoveCall) >= 0.25 then
												lastMoveCall = os.clock()
												Humanoid:MoveTo(targetC)
											end
											RunService.Heartbeat:Wait()
										end
									end
									if assist.enabled and assist.sprinkler and (_AtlasCore and _AtlasCore.Active) and ((not autofarm2.enabled) or (_G._AtlasStopped == true) or (not u27)) and Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent and Humanoid.Health > 0 and not _isUserActive() then
										local curP = HumanoidRootPart.Position
										local rem = ((curP - targetC) * Vector3.new(1, 0, 1)).Magnitude
										if rem <= 6.5 and not _baHasSprinklerOnField(u65, fCenter) then
											pcall(function()
												Events.PlayerActivesCommand:FireServer({Name = "Sprinkler Builder"})
											end)
											t18.sprinklers = u65
										end
									end
								end
							end
							table.clear(_baTasks)
							local _tokAllow = (assist.tokensOverride == true) or (not _isUserActive())
							if assist.combococonuts and _baDescCombo then
								_baTasks[#_baTasks + 1] = _baDescCombo
							end
							if assist.showers and _baDescShower then
								if assist.showersOverride ~= false or (not _isUserActive()) then
									_baTasks[#_baTasks + 1] = _baDescShower
								end
							end
							if _tokAllow then
								if assist.smartInspire and _baDescInsp then
									_baTasks[#_baTasks + 1] = _baDescInsp
								end
								if assist.smartBoostExt and _baDescBoost then
									_baTasks[#_baTasks + 1] = _baDescBoost
								end
								if assist.dupedtokens and _baDescDuped then
									_baTasks[#_baTasks + 1] = _baDescDuped
								end
								if assist.coconuts and _baDescCoco then
									_baTasks[#_baTasks + 1] = _baDescCoco
								end
								if assist.tokenlink and _baDescTL then
									_baTasks[#_baTasks + 1] = _baDescTL
								end
								if assist.prioritytokens and _baDescPrio then
									_baTasks[#_baTasks + 1] = _baDescPrio
								end
								if assist.tokens and _baDescTok then
									_baTasks[#_baTasks + 1] = _baDescTok
								end
							end
							for _, entry in ipairs(_baTasks) do
								if not t12 then
									return
								end
								local v = entry.task
								local _needWatch = (entry.key == "showers" and assist.showersOverride == false)
									or (not entry.isShower and assist.tokensOverride ~= true)
								t1.task1 = task1
								t1.task2 = task1
								t1.context.cancelled = nil
								t1.context.cancelled2 = nil
								_baWatchKey = _needWatch and entry.key or nil
								local okRes, res
								if entry.allowArg ~= nil then
									okRes, res = pcall(v.fn, t1.context, entry.allowArg)
								else
									okRes, res = pcall(v.fn, t1.context)
								end
								_baWatchKey = nil
								if okRes and res then
									break
								end
							end
							if t1.task1 == task1 then t1.task1 = nil end
							if t1.task2 == task1 then t1.task2 = nil end
						else
							_G._AtlasBoostAssistSmartActive = nil
							enteredField = nil
							enteredFieldAt = 0
						end
					end
				end)
				_baWatchKey = nil
				_baWatchAlive = false
				_G._AtlasBoostAssistSmartActive = nil
				_G._AtlasScytheHoldDig = nil
				if _G._AtlasReleaseBodyGyro and not (t12 and t12.autofarm and t12.autofarm.enabled and u27 and t1 and t1.status == "farm") then
					pcall(_G._AtlasReleaseBodyGyro, true)
				end
				_baDisconnect()
				if t1.task1 == task1 then t1.task1 = nil end
				if t1.task2 == task1 then t1.task2 = nil end
				if not okLoop and errLoop then
					warn("boostassist error: " .. tostring(errLoop))
				end
			end)
	end
	_G._AtlasStartBoostAssist = _startBoostAssist
	debug_.enabled = v3818("Enabled", boostAssist, function(p817)
		if p817 then
			_startBoostAssist()
		else
			_G._AtlasBoostAssistSmartActive = nil
			_G._AtlasScytheHoldDig = nil
			_baDisconnect()
			t9:Cancel("boostassist")
			if v77 then pcall(v77, false) end
			if t10 and t10.balloons then pcall(t10.balloons, false) end
		end
		if _G._AtlasUpdateBoostAssistHud then pcall(_G._AtlasUpdateBoostAssistHud) end
	end, assist, "enabled")
	debug_.sprinkler = v3818("Auto Sprinkler (Center)", boostAssist, nil, assist, "sprinkler", {
		Tooltip = "Places your Saturator/Sprinkler at field center if none is on the current field."
	})
	debug_.autodig = v3818("Auto Dig", boostAssist, nil, assist, "autodig", {
		Tooltip = "Automatically swings your tool while Boost Assist is active inside a field."
	})
	debug_.smartToolAim = v3818("Smart Tool Aim & Scythe Timing", boostAssist, function(on)
		if on then
			if (t12.face == nil or t12.face.smartTideAim ~= false) and t10 and t10.balloons then pcall(t10.balloons, true) end
			if v77 then pcall(v77, true) end
		else
			_G._AtlasBoostAssistSmartActive = nil
			_G._AtlasScytheHoldDig = nil
			if v77 then pcall(v77, false) end
			if t10 and t10.balloons then pcall(t10.balloons, false) end
		end
	end, assist, "smartToolAim", {
		Tooltip = "Uses smart tool aiming & Dark Scythe flame timing inside Boost Assist:\n• Petal Wand: Fuzz Bombs / Bubbles (uses Face Settings order)\n• Tide Popper: Gold Balloons / Bubbles (uses Face Settings order)\n• Dark Scythe: Extends expiring flames & overrides Boost Assist Auto Dig"
	})
	debug_.combococonuts = v3818("Farm Combo Coconuts", boostAssist, nil, assist, "combococonuts")
	debug_.showers = v3818("Farm Showers", boostAssist, nil, assist, "showers")
	debug_.showersOverride = v3818("Showers Override Manual", boostAssist, nil, assist, "showersOverride", {
		Tooltip = "ON: Star Showers takes control immediately.\nOFF: yields while you move and waits for Idle Delay."
	})
	debug_.showersIdleSec = v3821("Showers Idle Delay (s)", boostAssist, function(v)
		assist.showersIdleSec = math.clamp(tonumber(v) or 0.25, 0.1, 0.5)
	end, 0.1, 0.5, assist, "showersIdleSec", {
		Left = true,
		Res = 0.05
	})
	debug_.smartInspire = v3818("Farm Inspire Tokens", boostAssist, function(on)
		if on and t10 and t10.duped then pcall(t10.duped, true) end
	end, assist, "smartInspire", {
		Tooltip = "Collects Inspire tokens during Boost Assist using Inspire Logics settings from the Farm tab."
	})
	debug_.smartBoostExt = v3818("Farm Boost Extension Tokens", boostAssist, function(on)
		if on and t10 and t10.duped then pcall(t10.duped, true) end
	end, assist, "smartBoostExt", {
		Tooltip = "Extends expiring boosts and stacks buffs using priorities and settings from the Farm tab."
	})
	debug_.boostExtAll = v3818("Extend ALL Boosts", boostAssist, nil, assist, "boostExtAll", {
		Tooltip = "Extends every boost type (Red, Blue, White, Focus, Haste, Rage, Precision, Melody, Baby Love, Bear Morph) in Boost Assist even if unchecked in the Farm tab."
	})
	debug_.tokenlink = v3818("Farm Token Links", boostAssist, nil, assist, "tokenlink", {
		Tooltip = "Collects Token Link tokens inside the current field (respects Inspire Hold-TL rules)."
	})
	debug_.prioritytokens = v3818("Farm Priority Tokens", boostAssist, nil, assist, "prioritytokens", {
		Tooltip = "Collects expiring buff tokens, loot tokens, and ability/priority tokens inside the current field."
	})
	debug_.dupedtokens = v3818("Farm Duped Tokens", boostAssist, function(on)
		if on and t10 and t10.duped then pcall(t10.duped, true) end
	end, assist, "dupedtokens", {
		Tooltip = "Collects charged duped tokens inside the current field."
	})
	debug_.coconuts = v3818("Farm Friendly Coconuts", boostAssist, nil, assist, "coconuts", {
		Tooltip = "Catches regular friendly falling coconuts inside the current field."
	})
	debug_.tokens = v3818("Farm Normal Tokens", boostAssist, nil, assist, "tokens", {
		Tooltip = "Collects regular tokens inside the current field."
	})
	debug_.tokensOverride = v3818("Tokens Override Manual", boostAssist, nil, assist, "tokensOverride", {
		Tooltip = "ON: Inspire/boost/token tasks take control immediately.\nOFF: yields while you move and waits for Idle Delay."
	})
	local _baRebinding = false
	local _baBindBtn
	local function _baFormatBindText()
		if _baRebinding then
			return "Boost Assist Bind: Press key... (Esc = clear)"
		end
		local kName = tostring(assist.toggleKeybind or "")
		return "Boost Assist Bind: " .. (kName ~= "" and kName or "None")
	end
	local function _baUpdateBindBtn()
		if _baBindBtn and _baBindBtn.Instance then
			local txt = _baFormatBindText()
			_baBindBtn.Instance.Text = txt
			local w = TextService:GetTextSize(txt, 13, Enum.Font.GothamBold, Vector2.new(320, 200)).X + 20
			_baBindBtn.Instance.Size = UDim2.fromOffset(w, 20)
		end
		if _G._AtlasUpdateBoostAssistHud then pcall(_G._AtlasUpdateBoostAssistHud) end
	end
	_baBindBtn = v3817(_baFormatBindText(), boostAssist, function()
		_baRebinding = not _baRebinding
		_baUpdateBindBtn()
	end)
	debug_.boostAssistBind = _baBindBtn
	debug_.toggleKeybindSound = v3818("Bind Toggle Sound", boostAssist, nil, assist, "toggleKeybindSound", {
		Tooltip = "Plays a short ON/OFF sound cue when toggling Boost Assist with the keybind."
	})
	t10:Add("boostAssistKeybind", UserInputService.InputBegan:Connect(function(inp, gpe)
		if not (_AtlasCore and _AtlasCore.Active) then return end
		if UserInputService:GetFocusedTextBox() then return end
		if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if _baRebinding then
			if inp.KeyCode == Enum.KeyCode.Escape or inp.KeyCode == Enum.KeyCode.Backspace then
				assist.toggleKeybind = ""
			elseif inp.KeyCode ~= Enum.KeyCode.Unknown then
				assist.toggleKeybind = inp.KeyCode.Name
			else
				return
			end
			_baRebinding = false
			_baUpdateBindBtn()
			_playBaToggleSound(true)
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
			return
		end
		if gpe then return end
		local bindName = tostring(assist.toggleKeybind or "")
		if bindName ~= "" and inp.KeyCode.Name == bindName then
			local nextOn = not assist.enabled
			t5.ToggleSwitch(debug_.enabled, nextOn)
			_playBaToggleSound(nextOn)
		end
	end))
	_G._AtlasUpdateBoostAssistBindUI = _baUpdateBindBtn
	do
		local _HUD_W, _HUD_H = 192, 34
		local _baHudGui, _baHudCard, _baHudRail, _baHudStroke, _baHudDot, _baHudState, _baHudBind = nil, nil, nil, nil, nil, nil, nil
		local _baHudConns = {}
		local _baHudDragging = false

		local function _baHudParent()
			return gethui and gethui() or (v13 and v13("CoreGui") or game:GetService("CoreGui"))
		end
		pcall(function()
			local prevP = _baHudParent()
			local old = prevP and prevP:FindFirstChild("AtlasBoostAssistHudGui")
			if old then old:Destroy() end
		end)
		local function _baHudClamp(x, y, sg)
			local cam = workspace.CurrentCamera
			local vp = (cam and cam.ViewportSize and cam.ViewportSize.X > 0 and cam.ViewportSize)
				or (sg and sg.AbsoluteSize and sg.AbsoluteSize.X > 0 and sg.AbsoluteSize)
				or Vector2.new(1280, 720)
			return math.clamp(math.floor(x), 8, math.max(8, math.floor(vp.X - _HUD_W - 8))),
			       math.clamp(math.floor(y), 8, math.max(8, math.floor(vp.Y - _HUD_H - 8)))
		end
		local function _baHudClearConns()
			for _, c in ipairs(_baHudConns) do
				pcall(function() c:Disconnect() end)
			end
			table.clear(_baHudConns)
			_baHudDragging = false
		end
		local function _baHudUpdate()
			local show = (assist.statusHud ~= false)
			if not show then
				if _baHudCard and _baHudCard.Parent then
					_baHudCard.Visible = false
				end
				return
			end
			if not (_baHudGui and _baHudGui.Parent and _baHudCard) then
				pcall(function()
					_baHudClearConns()
					local parent = _baHudParent()
					if not parent then return end
					local sg = instanceNew("ScreenGui")
					sg.Name = "AtlasBoostAssistHudGui"
					sg.ResetOnSpawn = false
					sg.DisplayOrder = 950
					sg.IgnoreGuiInset = true
					sg.Parent = parent
					_baHudGui = sg

					local cam = workspace.CurrentCamera
					local vp = (cam and cam.ViewportSize and cam.ViewportSize.X > 0 and cam.ViewportSize) or Vector2.new(1280, 720)
					local sx = math.floor((vp.X - _HUD_W) * 0.5)
					local sy = 16
					if type(assist.statusHudPos) == "table" and tonumber(assist.statusHudPos.x) and tonumber(assist.statusHudPos.y) then
						sx = tonumber(assist.statusHudPos.x)
						sy = tonumber(assist.statusHudPos.y)
					end
					sx, sy = _baHudClamp(sx, sy, sg)

					local card = instanceNew("TextButton")
					card.Name = "BoostAssistHudCard"
					card.Text = ""
					card.AutoButtonColor = false
					card.AnchorPoint = Vector2.new(0, 0)
					card.Position = UDim2.fromOffset(sx, sy)
					card.Size = UDim2.fromOffset(_HUD_W, _HUD_H)
					card.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
					card.BorderSizePixel = 0
					card.ClipsDescendants = true
					card.Active = true
					card.Parent = sg
					_baHudCard = card

					local cc = instanceNew("UICorner")
					cc.CornerRadius = UDim.new(0, 6)
					cc.Parent = card

					local cs = instanceNew("UIStroke")
					cs.Color = Color3.fromRGB(65, 67, 71)
					cs.Transparency = 0.25
					cs.Thickness = 1
					cs.Parent = card
					_baHudStroke = cs

					local rail = instanceNew("Frame")
					rail.BorderSizePixel = 0
					rail.Size = UDim2.new(1, 0, 0, 2)
					rail.ZIndex = 3
					rail.Parent = card
					_baHudRail = rail

					local dot = instanceNew("Frame")
					dot.AnchorPoint = Vector2.new(0, 0.5)
					dot.Position = UDim2.new(0, 10, 0.5, 1)
					dot.Size = UDim2.fromOffset(8, 8)
					dot.BorderSizePixel = 0
					dot.Parent = card
					local dc = instanceNew("UICorner")
					dc.CornerRadius = UDim.new(1, 0)
					dc.Parent = dot
					_baHudDot = dot

					local title = instanceNew("TextLabel")
					title.BackgroundTransparency = 1
					title.Position = UDim2.new(0, 24, 0, 2)
					title.Size = UDim2.new(0, 92, 1, -2)
					title.Font = Enum.Font.GothamBold
					title.TextSize = 11
					title.TextXAlignment = Enum.TextXAlignment.Left
					title.TextColor3 = Color3.fromRGB(237, 237, 237)
					title.Text = "BOOST ASSIST"
					title.Parent = card

					local stateLbl = instanceNew("TextLabel")
					stateLbl.BackgroundTransparency = 1
					stateLbl.Position = UDim2.new(1, -74, 0, 2)
					stateLbl.Size = UDim2.new(0, 32, 1, -2)
					stateLbl.Font = Enum.Font.GothamBold
					stateLbl.TextSize = 11
					stateLbl.TextXAlignment = Enum.TextXAlignment.Right
					stateLbl.Text = "OFF"
					stateLbl.Parent = card
					_baHudState = stateLbl

					local bindLbl = instanceNew("TextLabel")
					bindLbl.BackgroundTransparency = 1
					bindLbl.Position = UDim2.new(1, -40, 0, 2)
					bindLbl.Size = UDim2.new(0, 32, 1, -2)
					bindLbl.Font = Enum.Font.GothamBold
					bindLbl.TextSize = 10
					bindLbl.TextXAlignment = Enum.TextXAlignment.Right
					bindLbl.TextColor3 = Color3.fromRGB(165, 165, 165)
					bindLbl.Text = "[F6]"
					bindLbl.Parent = card
					_baHudBind = bindLbl

					local dragStart, startPos, dragInput, moved = nil, nil, nil, false
					table.insert(_baHudConns, card.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							_baHudDragging = true
							moved = false
							dragStart = inp.Position
							startPos = card.Position
							dragInput = inp
						end
					end))
					table.insert(_baHudConns, UserInputService.InputChanged:Connect(function(inp)
						if not _baHudDragging or not dragStart or not startPos then return end
						if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
							local d = inp.Position - dragStart
							if not moved and d.Magnitude > 5 then
								moved = true
							end
							if moved then
								local cw = (card.AbsoluteSize and card.AbsoluteSize.X > 0) and card.AbsoluteSize.X or card.Size.X.Offset
								local cam = workspace.CurrentCamera
								local vp = (cam and cam.ViewportSize and cam.ViewportSize.X > 0 and cam.ViewportSize)
									or (sg and sg.AbsoluteSize and sg.AbsoluteSize.X > 0 and sg.AbsoluteSize)
									or Vector2.new(1280, 720)
								local nx = math.clamp(math.floor(startPos.X.Offset + d.X), 8, math.max(8, math.floor(vp.X - cw - 8)))
								local ny = math.clamp(math.floor(startPos.Y.Offset + d.Y), 8, math.max(8, math.floor(vp.Y - _HUD_H - 8)))
								card.Position = UDim2.fromOffset(nx, ny)
							end
						end
					end))
					table.insert(_baHudConns, UserInputService.InputEnded:Connect(function(inp)
						if not _baHudDragging then return end
						if inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							_baHudDragging = false
							if moved then
								assist.statusHudPos = {
									x = card.Position.X.Offset,
									y = card.Position.Y.Offset,
								}
								if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
							else
								local nextOn = not assist.enabled
								t5.ToggleSwitch(debug_.enabled, nextOn)
								_playBaToggleSound(nextOn)
							end
							dragStart, startPos, dragInput = nil, nil, nil
						end
					end))
				end)
			end
			if _baHudCard and _baHudCard.Parent then
				local isOn = (assist.enabled == true)
				local accent = isOn and Color3.fromRGB(94, 196, 139) or Color3.fromRGB(234, 107, 112)
				local kName = tostring(assist.toggleKeybind or "")
				local bindTxt = kName ~= "" and ("[" .. kName .. "]") or ""
				local bindW = 0
				if bindTxt ~= "" then
					bindW = math.ceil(TextService:GetTextSize(bindTxt, 10, Enum.Font.GothamBold, Vector2.new(200, 30)).X) + 4
				end
				local totalW = math.max(158, 24 + 86 + 8 + 28 + (bindW > 0 and (6 + bindW) or 0) + 10)
				_baHudCard.Size = UDim2.fromOffset(totalW, _HUD_H)
				_baHudCard.Visible = true
				if _baHudRail then _baHudRail.BackgroundColor3 = accent end
				if _baHudDot then _baHudDot.BackgroundColor3 = accent end
				if _baHudState then
					_baHudState.Text = isOn and "ON" or "OFF"
					_baHudState.TextColor3 = accent
					_baHudState.Size = UDim2.new(0, 28, 1, -2)
					_baHudState.Position = UDim2.new(1, -(10 + (bindW > 0 and (bindW + 6) or 0) + 28), 0, 2)
				end
				if _baHudStroke then
					_baHudStroke.Color = isOn and Color3.fromRGB(72, 138, 102) or Color3.fromRGB(65, 67, 71)
				end
				if _baHudBind then
					_baHudBind.Visible = bindW > 0
					_baHudBind.Text = bindTxt
					_baHudBind.Size = UDim2.new(0, bindW, 1, -2)
					_baHudBind.Position = UDim2.new(1, -(10 + bindW), 0, 2)
				end
			end
		end
		if _AtlasCore and _AtlasCore.RegisterCleanup then
			_AtlasCore.RegisterCleanup(function()
				_baHudClearConns()
				if _baHudGui then
					pcall(function() _baHudGui:Destroy() end)
					_baHudGui, _baHudCard, _baHudRail, _baHudStroke, _baHudDot, _baHudState, _baHudBind = nil, nil, nil, nil, nil, nil, nil
				end
			end)
		end
		_G._AtlasUpdateBoostAssistHud = _baHudUpdate
		debug_.statusHud = v3818("Show Status Window", boostAssist, function(on)
			assist.statusHud = (on == true)
			_baHudUpdate()
		end, assist, "statusHud", {
			Tooltip = "Shows a compact draggable floating window displaying Boost Assist ON/OFF state.\nClick to toggle, drag to move."
		})
		_baHudUpdate()
	end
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
				if not (_AtlasCore and _AtlasCore.Active and ScreenGui and ScreenGui.Parent) then
					break
				end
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
		if farming.smartFieldOverride then t5.ToggleSwitch(farming.smartFieldOverride, autofarm.smartFieldOverride == true) end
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
			if farming.snowflakesAllowedFields then t5.SetDropdown(farming.snowflakesAllowedFields, type(t12.snowflakes.allowedFields) == "table" and t12.snowflakes.allowedFields or false) end
			if farming.snowflakesRefreshBalloon then t5.ToggleSwitch(farming.snowflakesRefreshBalloon, t12.snowflakes.refreshBalloon ~= false) end
			if farming.snowflakesInterrupts and type(t12.snowflakes.interrupts) == "table" then t5.SetDropdown(farming.snowflakesInterrupts, t12.snowflakes.interrupts) end
		end
		if farming.sparkles and type(t12.sparkles) == "table" then
			t5.ToggleSwitch(farming.sparkles, t12.sparkles.enabled == true)
			if farming.sparklesNeighborFields then t5.ToggleSwitch(farming.sparklesNeighborFields, t12.sparkles.neighborFields == true) end
			if farming.sparklesOnlyAllowed then t5.ToggleSwitch(farming.sparklesOnlyAllowed, t12.sparkles.onlyAllowedFields == true) end
			if farming.sparklesAllowedFields then t5.SetDropdown(farming.sparklesAllowedFields, type(t12.sparkles.allowedFields) == "table" and t12.sparkles.allowedFields or false) end
			if farming.sparklesMaxDist then t5.SetSlider(farming.sparklesMaxDist, t12.sparkles.maxDist or 220) end
			if t12.sparkles.enabled and t10 and t10.flowers then
				pcall(t10.flowers, true)
			end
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
		t5.SetDropdown(farming.fieldsbl2, sprouts.fieldsbl)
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
		if farming.smartToolAim then t5.ToggleSwitch(farming.smartToolAim, face.smartToolAim == true) end
		if farming.smartPetalAim then t5.ToggleSwitch(farming.smartPetalAim, face.smartPetalAim ~= false) end
		if farming.smartTideAim then t5.ToggleSwitch(farming.smartTideAim, face.smartTideAim ~= false) end
		if farming.smartScytheAim then t5.ToggleSwitch(farming.smartScytheAim, face.smartScytheAim ~= false) end
		if farming.petalAimOrder then t5.SetDropdown(farming.petalAimOrder, face.petalAimOrder or "Fuzz → Bubbles") end
		if farming.tideAimOrder then t5.SetDropdown(farming.tideAimOrder, face.tideAimOrder or "Gold → Bubbles") end
		if farming.flameClusterRadius then t5.SetSlider(farming.flameClusterRadius, face.flameClusterRadius or 12) end
		if farming.flameUrgentDist then t5.SetSlider(farming.flameUrgentDist, face.flameUrgentDist or 14) end
		if farming.flameHoldDist then t5.SetSlider(farming.flameHoldDist, face.flameHoldDist or 14.5) end
		if face.smartToolAim then
			if face.smartTideAim ~= false and t10 and t10.balloons then pcall(t10.balloons, true) end
			if v77 then pcall(v77, true) end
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
		if farming.priorityMode then t5.SetDropdown(farming.priorityMode, puffshrooms.priorityMode or "Epic+") end
		if farming.preferColor then t5.SetDropdown(farming.preferColor, puffshrooms.preferColor or "Any") end
		if farming.clusterPriority then t5.ToggleSwitch(farming.clusterPriority, puffshrooms.clusterPriority ~= false) end
		t5.ToggleSwitch(farming.maintain, puffshrooms.maintain)
		if farming.puffRefreshBalloon then t5.ToggleSwitch(farming.puffRefreshBalloon, puffshrooms.refreshBalloon == true) end
		if farming.puffRefreshBalloonMin then t5.SetSlider(farming.puffRefreshBalloonMin, puffshrooms.refreshBalloonMin or 10) end
		t5.SetSlider(farming.min, puffshrooms.min)
		t5.SetSlider(farming.max, puffshrooms.max)
		t5.SetSlider(farming.mintime, puffshrooms.mintime)
		t5.SetDropdown(farming.rarity, puffshrooms.rarity)
		if farming.ignoreCommonWhenMany then t5.ToggleSwitch(farming.ignoreCommonWhenMany, puffshrooms.ignoreCommonWhenMany == true) end
		if farming.ignoreRareWhenMany then t5.ToggleSwitch(farming.ignoreRareWhenMany, puffshrooms.ignoreRareWhenMany == true) end
		if farming.ignoreMinCount then t5.SetSlider(farming.ignoreMinCount, puffshrooms.ignoreMinCount or 2) end
		if farming.clusterRadius then t5.SetSlider(farming.clusterRadius, puffshrooms.clusterRadius or 45) end
		if farming.rareSwapDist then t5.SetSlider(farming.rareSwapDist, puffshrooms.rareSwapDist or 95) end
		if farming.lootDelay then t5.SetSlider(farming.lootDelay, puffshrooms.lootDelay or 0.18) end
		if farming.lootWindow then t5.SetSlider(farming.lootWindow, puffshrooms.lootWindow or 2.5) end
		if farming.lootRadius then t5.SetSlider(farming.lootRadius, puffshrooms.lootRadius or 85) end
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
				if farming.tespScanInterval then t5.SetSlider(farming.tespScanInterval, tespCfg.scanInterval or 0.32) end
				if farming.tespP2SnowflakeDist then t5.SetSlider(farming.tespP2SnowflakeDist, tespCfg.p2SnowflakeDist or 95) end
				if farming.tespP1NudgeCd then t5.SetSlider(farming.tespP1NudgeCd, tespCfg.p1NudgeCooldown or 0.45) end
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
		if quests.onlyBeeBear then
			t5.ToggleSwitch(quests.onlyBeeBear, autoquest.onlyBeeBear == true, true)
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
		if nectar.farmfieldsauto then t5.ToggleSwitch(nectar.farmfieldsauto, nectar2.farmfieldsauto == true) end
		if nectar.farmfields then t5.SetDropdown(nectar.farmfields, nectar2.farmfields or false) end
		if nectar.farmplanterradiuson then t5.ToggleSwitch(nectar.farmplanterradiuson, nectar2.farmplanterradiuson == true) end
		if nectar.farmplanterradius then t5.SetSlider(nectar.farmplanterradius, tonumber(nectar2.farmplanterradius) or 30, true) end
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
		if nectar.boostothersfull then t5.SetSlider(nectar.boostothersfull, tonumber(nectar2.boostothersfull) or 22, true) end
		if nectar.syncBoostVisual then pcall(nectar.syncBoostVisual) end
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
		if toys3.smartStacker then t5.ToggleSwitch(toys3.smartStacker, toys4.smartStacker == true) end
		if toys3.smartStackerSkipSkins then t5.ToggleSwitch(toys3.smartStackerSkipSkins, toys4.smartStackerSkipSkins ~= false) end
		if toys3.smartStackerSkipStarSigns then t5.ToggleSwitch(toys3.smartStackerSkipStarSigns, toys4.smartStackerSkipStarSigns == true) end
		if _G._AtlasRefreshSmartStackSummary then pcall(_G._AtlasRefreshSmartStackSummary) end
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
		if type(listfiles) == "function" then
			local okLF, filesLF = pcall(listfiles, "atlas1")
			if okLF and type(filesLF) == "table" then
				local seenCfg = {}
				for _, v in ipairs(filesLF) do
					local v5135 = string.gsub(tostring(v), "\\", "/")
					local base5135 = string.gsub(v5135, "^.*/", "")
					local low5135 = string.lower(base5135)
					if low5135 ~= "default.json" and low5135 ~= "blue_default.json" and string.find(low5135, "%.json$") and not string.find(low5135, "%.bak$") then
						local cfgName = string.gsub(base5135, "%.json$", "")
						if cfgName ~= "" and not seenCfg[cfgName] then
							seenCfg[cfgName] = true
							t5.AddDropdownItem(config.config, config.settingsfolder, cfgName)
						end
					end
				end
			end
		end
		if u62 and u62 ~= "" and not (config.config.Items and config.config.Items[u62]) then
			t5.AddDropdownItem(config.config, config.settingsfolder, u62)
		end
		t5.SetDropdown(config.config, u62)
		if _G._AtlasRefreshCfgSize then pcall(_G._AtlasRefreshCfgSize) end
		if p818.quests and p818.quests.questMode then
			t5.SetDropdown(p818.quests.questMode, tostring(t12.autoquest.questMode or (t12.autoquest.onlyBeeBear and "Bee Bear Only" or "Custom")))
		end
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
		if debug_2.memRejoin then
			t5.ToggleSwitch(debug_2.memRejoin, misc4.memRejoin == true, true)
		end
		if debug_2.watchdog then
			t5.ToggleSwitch(debug_2.watchdog, misc4.watchdog)
		end
		if debug_2.watchdogsec then
			t5.SetSlider(debug_2.watchdogsec, misc4.watchdogsec or 45)
		end
		if debug_2.autoCleanDeadTokens then
			t5.ToggleSwitch(debug_2.autoCleanDeadTokens, misc4.autoCleanDeadTokens ~= false)
		end
		if debug_2.spawnAlerts then t5.ToggleSwitch(debug_2.spawnAlerts, misc4.spawnAlerts ~= false) end
		if debug_2.alertSprout then t5.ToggleSwitch(debug_2.alertSprout, misc4.alertSprout ~= false) end
		if debug_2.alertVicious then t5.ToggleSwitch(debug_2.alertVicious, misc4.alertVicious ~= false) end
		if debug_2.alertWindy then t5.ToggleSwitch(debug_2.alertWindy, misc4.alertWindy ~= false) end
		if debug_2.alertPuffshroom then t5.ToggleSwitch(debug_2.alertPuffshroom, misc4.alertPuffshroom ~= false) end
		if debug_2.alertPuffRarities then t5.SetDropdown(debug_2.alertPuffRarities, misc4.alertPuffRarities) end
		if debug_2.alertPuffMinLvl then t5.SetSlider(debug_2.alertPuffMinLvl, misc4.alertPuffMinLvl or 1) end
		if debug_2.alertBalloonBlessing then t5.ToggleSwitch(debug_2.alertBalloonBlessing, misc4.alertBalloonBlessing == true) end
		if debug_2.alertBalloonBlessingMin then t5.SetSlider(debug_2.alertBalloonBlessingMin, misc4.alertBalloonBlessingMin or 10) end
		if debug_2.alertBalloonBlessingMode then t5.SetDropdown(debug_2.alertBalloonBlessingMode, misc4.alertBalloonBlessingMode or "Alert + Auto Refresh") end
		if debug_2.alertBalloonBlessingWaitHive then t5.ToggleSwitch(debug_2.alertBalloonBlessingWaitHive, misc4.alertBalloonBlessingWaitHive == true) end
		if debug_2.alertBalloonBlessingDelay then t5.SetSlider(debug_2.alertBalloonBlessingDelay, misc4.alertBalloonBlessingDelay or 1.2) end
		if debug_2.goldcogAlert then t5.ToggleSwitch(debug_2.goldcogAlert, (t12.rbc and t12.rbc.goldcogAlert) == true) end
		if misc4.spawnAlerts ~= false then
			if t3 and t3.sprouts then pcall(t3.sprouts) end
			if t3 and t3.puffshrooms then pcall(t3.puffshrooms) end
		end
		if _G._AtlasRefreshAlertUI then pcall(_G._AtlasRefreshAlertUI, false) end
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
		if debug_2.sprinkler then t5.ToggleSwitch(debug_2.sprinkler, assist.sprinkler == true) end
		if debug_2.autodig then t5.ToggleSwitch(debug_2.autodig, assist.autodig == true) end
		if debug_2.smartToolAim then t5.ToggleSwitch(debug_2.smartToolAim, assist.smartToolAim == true) end
		if assist.enabled and assist.smartToolAim then
			if (t12.face == nil or t12.face.smartTideAim ~= false) and t10 and t10.balloons then pcall(t10.balloons, true) end
			if v77 then pcall(v77, true) end
		end
		t5.ToggleSwitch(debug_2.combococonuts, assist.combococonuts)
		t5.ToggleSwitch(debug_2.showers, assist.showers)
		if debug_2.showersOverride then t5.ToggleSwitch(debug_2.showersOverride, assist.showersOverride ~= false) end
		if debug_2.showersIdleSec then t5.SetSlider(debug_2.showersIdleSec, math.clamp(tonumber(assist.showersIdleSec) or 0.25, 0.1, 0.5), true) end
		if debug_2.smartInspire then t5.ToggleSwitch(debug_2.smartInspire, assist.smartInspire == true) end
		if debug_2.smartBoostExt then t5.ToggleSwitch(debug_2.smartBoostExt, assist.smartBoostExt == true) end
		if debug_2.boostExtAll then t5.ToggleSwitch(debug_2.boostExtAll, assist.boostExtAll == true) end
		if debug_2.tokenlink then t5.ToggleSwitch(debug_2.tokenlink, assist.tokenlink == true) end
		if debug_2.prioritytokens then t5.ToggleSwitch(debug_2.prioritytokens, assist.prioritytokens == true) end
		if debug_2.dupedtokens then t5.ToggleSwitch(debug_2.dupedtokens, assist.dupedtokens == true) end
		if debug_2.coconuts then t5.ToggleSwitch(debug_2.coconuts, assist.coconuts == true) end
		if debug_2.tokens then t5.ToggleSwitch(debug_2.tokens, assist.tokens == true) end
		if debug_2.tokensOverride then t5.ToggleSwitch(debug_2.tokensOverride, assist.tokensOverride == true) end
		if debug_2.toggleKeybindSound then t5.ToggleSwitch(debug_2.toggleKeybindSound, assist.toggleKeybindSound ~= false) end
		if debug_2.statusHud then t5.ToggleSwitch(debug_2.statusHud, assist.statusHud ~= false) end
		if _G._AtlasUpdateBoostAssistBindUI then pcall(_G._AtlasUpdateBoostAssistBindUI) end
		if _G._AtlasUpdateBoostAssistHud then pcall(_G._AtlasUpdateBoostAssistHud) end
		if assist.enabled and (assist.smartInspire or assist.smartBoostExt or assist.dupedtokens) and t10 and t10.duped then
			pcall(t10.duped, true)
		end
		t5.ToggleSwitch(p818.home.stop_everything, not v5074, true)
		if _G._AtlasUpdateScriptBindUI then pcall(_G._AtlasUpdateScriptBindUI) end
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
			_applyPlainTextHeader("Session Info::Craft", "Blender Queue")
			_applyPlainTextHeader("Session Info::Blender", "Blender Queue")
			_applyPlainTextHeader("Session Info::Equipment Goals", "Goals & Blender")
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
