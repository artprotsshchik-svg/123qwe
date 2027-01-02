-- [AtlasV2 Module] 03_tasks/01_core_and_rbc.luau
-- Domain: tasks | Orig Lines: 22286-25695 | Core UI/status, RBC, hive, amulet, starsticker tasks
				t1:Add("graphstatus1", function()
					if u35.hourstart and u35.laststatus ~= 3 then
						u35.graph.status_changes[tostring(os.time()- u35.hourstart)] = 3
						u35.laststatus = 3
					end
				end, nil, "graphstatus1")
				RoboBearPrompt = LocalPlayer.PlayerGui.ScreenGui.RoboBearPrompt
				Box = RoboBearPrompt.MainFrame.Box
				StartRoundButton = Box.StartRoundButton
				QuestSelectScreen = Box.QuestSelectScreen
				BeeSelectScreen = Box.BeeSelectScreen
				UpgradeSelectScreen = Box.UpgradeSelectScreen
				EndScreen = Box.EndScreen
				t10.rbc = function(p270)
					local Function = _AtlasCore.SafeConnFn(Events.RoboBearRoundStart.OnClientEvent)
					local Function2 = _AtlasCore.SafeConnFn(Events.RoboBearRoundEnd.OnClientEvent)
					if p270 and Function and Function2 and not isfunctionhooked(Function) then
						local v1461
						v1461 = hookfunction(Function, newcclosure(function(...)
							t1.tasks.rbc = true
							t1.context.cancelled = true
							v1461(...)
						end))
						local v1462
						v1462 = hookfunction(Function2, newcclosure(function(...)
							t1.tasks.rbc = nil
							t1.context.cancelled = true
							v1462(...)
						end))
						t4[Function] = true
						t4[Function2] = true
					elseif not p270 and Function and isfunctionhooked(Function) then
						_AtlasCore.SafeRestore(Function)
						_AtlasCore.SafeRestore(Function2)
						t4[Function] = nil
						t4[Function2] = nil
					end
				end
				MinigameLayer = t24.MinigameLayer
				Dialog = t24.Dialog
				do
					local AntField = workspace.FlowerZones:FindFirstChild("Ant Field")
					v1191 = nil
					v1192 = nil
					if AntField then
						local aPos = AntField.Position
						local aSz = AntField.Size
						v1191 = Vector3.new(
							math.min(aPos.X - aSz.X * 0.5 - 6, 25.0),
							aPos.Y - 16,
							math.min(aPos.Z - aSz.Z * 0.5 - 6, 563.5)
						)
						v1192 = Vector3.new(
							math.max(aPos.X + aSz.X * 0.5 + 6, 161.5),
							aPos.Y + 60,
							math.max(aPos.Z + aSz.Z * 0.5 + 6, 625.0)
						)
						if t18 then
							t18._antMin = v1191
							t18._antMax = v1192
						end
					end
				end
			end
			local function v1467(p271, p272, p273, p274)
				if u34[p272] then
					local v1468 = u34[p272]
					if os.clock() < v1468 then
						while not p271.cancelled and p273.Visible do
							local v1469 = u34[p272]
							if os.clock() < v1469 then
								RunService.Heartbeat:Wait()
								continue
							end
							break
						end
						if p271.cancelled then
							return true
						end
					end
				end
				u34[p272] = os.clock() + p274
			end
			local function v1470(p275)
				if p275.Type == "Convert Pollen" then
					return - 25
				end
				if p275.Color == string.lower(t12.rbc.preset) then
					return 2
				end
				if p275.Zone then
					if t18[string.lower(t12.rbc.preset) .. "fieldsmap"][p275.Zone] then
						return 2
					end
				end
				if p275.Color == "White" then
					return 1
				end
				if p275.Zone then
					if t18.whitefieldsmap[p275.Zone] then
						return 1
					end
				end
				if t12.rbc.preset == "Blue" and (p275.Color == "Red" or p275.Zone and t18.redfieldsmap[p275.Zone]) or t12.rbc.preset == "Red" and (p275.Color == "Blue" or p275.Zone and t18.bluefieldsmap[p275.Zone]) then
					return - 1
				end
				if not (p275.Color or p275.Zone or p275.Type ~= "Collect Goo" and p275.Type ~= "Make Honey" and p275.Type ~= "Collect Pollen") then
					return 8
				end
				return 0
			end
			local function v1471(p276, p277, p278)
				if v1467(p276, "questselect", QuestSelectScreen, 0.3) then
					return
				end
				local t110 = {}
				local v1473
				for i_, activeQuestOption in ipairs(p278.ActiveQuestOptions) do
					local t111 = {}
					for _, task_2 in ipairs(activeQuestOption.Tasks) do
						if task_2.Type == "Convert Pollen" then
							v1473 = true
						end
						table.insert(t111, u60(t11.Quests.GetTaskDescription, p277, task_2))
					end
					t6.log("Quest", i_, "(" .. activeQuestOption.Reward, "cogs):", table.concat(t111, ", "))
					table.insert(t110, {
						index = i_,
						reward = activeQuestOption.Reward,
						tasks = activeQuestOption.Tasks
					})
				end
				if t12.rbc.rerollquests and t12.rbc.rerollquestsmin <= p278.Round and Box.RerollButton.Visible and Box.RerollButton.BackgroundTransparency == 0 then
					local v1479
					if v1473 and (t12.rbc.cogconvert or not t12.rbc.highestcog or t12.rbc.highestcogmax < p278.Round) then
						v1479 = true
					end
					if not v1479 then
						v1479 = true
						for _, v in ipairs(t110) do
							for _ in ipairs(v.tasks) do
								if not Color and not Zone and (Type == "Collect Goo" or Type == "Make Honey" or Type == "Collect Pollen") or Color == string.lower(t12.rbc.preset) or Zone and t18[string.lower(t12.rbc.preset) .. "fieldsmap"][Zone] or Color == "White" or Zone and t18.whitefieldsmap[Zone] then
									v1479 = nil
									break
								end
							end
							if not v1479 then
								break
							end
						end
					end
					if v1479 then
						if v1467(p276, "reroll", QuestSelectScreen, 0.3) then
							return
						end
						t6.log("Rerolling Quests")
						local RerollButton = Box.RerollButton
						local Text = RerollButton.Text1.Text
						local now2 = os.clock()
						Events.RoboBearReroll:FireServer()
						while not p276.cancelled and QuestSelectScreen.Visible and Text == RerollButton.Text1.Text and os.clock()- now2 < 2 do
							RunService.Heartbeat:Wait()
						end
						return true
					end
				end
				table.sort(t110, function(p279, p280)
					if t12.rbc.highestcog and p278.Round <= t12.rbc.highestcogmax then
						local v1486
						if not t12.rbc.cogconvert then
							local v1487, v1488, v1489 = ipairs(p279.tasks)
							local v1490 = geniter(v1487, v1488, v1489)
							while true do
								local v1491 = table.pack(v1490())
								if not v1491[1] then
									break
								elseif (v1491[3]).Type == "Convert Pollen" then
									v1486 = true
									break
								end
							end
							local v1492, v1493, v1494 = ipairs(p280.tasks)
							local v1495 = geniter(v1492, v1493, v1494)
							while true do
								local v1496 = table.pack(v1495())
								if not v1496[1] then
									break
								elseif (v1496[3]).Type == "Convert Pollen" then
									v1486 = true
									break
								end
							end
						end
						if p279.reward ~= p280.reward and (not v1486 or t12.rbc.cogconvert) then
							return p279.reward > p280.reward
						end
					end
					local n38 = 0
					local n39 = 0
					local v1499, v1500, v1501 = ipairs(p279.tasks)
					for _, v in v1499, v1500, v1501 do
						n38 += v1470(v)
					end
					local v1504, v1505, v1506 = ipairs(p280.tasks)
					for _, v in v1504, v1505, v1506 do
						n39 += v1470(v)
					end
					return n38 > n39 or n38 == n39 and p279.reward > p280.reward
				end)
				local now2 = os.clock()
				t6.log("Picked Quest", t110[1].index)
				Events.RoboBearQuestSelect:FireServer(t110[1].index)
				while not p276.cancelled and QuestSelectScreen.Visible and os.clock()- now2 < 2 do
					RunService.Heartbeat:Wait()
				end
			end
			do
				local function v1510(p281, p282, p283)
					if v1467(p281, "beeselect", BeeSelectScreen, 0.3) then
						return
					end
					local Honeycomb = p282.Honeycomb
					local t112
					if t12.rbc.rerollbees and Box.RerollButton.Visible and Box.RerollButton.BackgroundTransparency == 0 and (u34.reroll_bees_round ~= p283.Round or u34.rerollbees < t12.rbc.rerollbeesmax) then
						local v1513 = true
						for k, activeBee in p283.ActiveBees do
							local v1516, v1517, v1518 = pairs(activeBee)
							local v1519 = geniter(v1516, v1517, v1518)
							while true do
								local v1520 = table.pack(v1519())
								if not v1520[1] then
									break
								elseif Honeycomb[k][v1520[2] ].Type == "Digital" then
									v1513 = nil
									break
								end
							end
						end
						if v1513 then
							if v1467(p281, "rerrollbees", BeeSelectScreen, 0.3) then
								return
							end
							if not u34.rerollbees or u34.reroll_bees_round ~= p283.Round then
								u34.rerollbees = 0
							end
							u34.rerollbees += 1
							u34.reroll_bees_round = p283.Round
							local RerollButton = Box.RerollButton
							local Text = RerollButton.Text1.Text
							local now2 = os.clock()
							Events.RoboBearReroll:FireServer()
							while not p281.cancelled and BeeSelectScreen.Visible and Text == RerollButton.Text1.Text and os.clock()- now2 < 2 do
								RunService.Heartbeat:Wait()
							end
							return true
						end
					end
					for i_, activeBeeOption in ipairs(p283.ActiveBeeOptions) do
						local v1526 = Honeycomb["x" .. activeBeeOption[1] ]["y" .. activeBeeOption[2] ]
						local key2 = v1526.Mutas and next(v1526.Mutas)
						local Equips = v1526.Equips and v1526.Equips[1]
						local n40
						if v1526.Type == "Digital" then
							n40 = 0
						elseif t12.rbc.beepriority then
							local v1530 = t12.rbc.beepriority[v1526.Type]
							n40 = v1530 and p283.Round >= v1530[2] and v1530[1] or 100
						else
							n40 = u34[string.lower(t12.rbc.preset) .. "bees"][v1526.Type] or 100
						end
						local v1531
						local v1532, v1533, v1534 = ipairs(v1526.Traits)
						for _, v in v1532, v1533, v1534 do
							if v == "Gifted" then
								v1531 = true
								break
							end
						end
						if not t112 or n40 < t112.priority or n40 == t112.priority and (not t112.gifted and v1531 or not t112.beequip and Equips or not t112.mutated and not t112.beequip and key2 or not t112.mutated and not t112.beequip and t112.gifted == v1531 and t112.lvl < v1526.Lvl) then
							t112 = {
								index = i_,
								priority = n40,
								beequip = Equips,
								mutated = key2,
								gifted = v1531,
								lvl = v1526.Lvl
							}
						end
					end
					local now2 = os.clock()
					local Text = RoboBearPrompt.MainFrame.ActiveBeesTxt.Text
					Events.RoboBearBeeSelect:FireServer(t112 and t112.index or 1)
					while not p281.cancelled and BeeSelectScreen.Visible and Text == RoboBearPrompt.MainFrame.ActiveBeesTxt.Text and os.clock()- now2 < 2 do
						RunService.Heartbeat:Wait()
					end
				end
				local function v1539(p284, p285, p286)
					local v1540 = true
					for i_, activeUpgradeOption in ipairs(p286.ActiveUpgradeOptions) do
						if activeUpgradeOption == "None" then
							continue
						end
						local cogupgrades = t12.rbc.cogupgrades and u34.cogupgrades[activeUpgradeOption[1] ]
						local n41 = 1
						for _, activeUpgrade in ipairs(p286.ActiveUpgrades) do
							if activeUpgrade[1] == activeUpgradeOption[1] then
								n41 = activeUpgrade[2] + 1
								break
							end
						end
						if p285.Eggs.Cog < activeUpgradeOption[2] then
							v1540 = nil
						end
						if not cogupgrades and t12.rbc.upgrades and t12.rbc.upgrades2 then
							local v1547 = t12.rbc.upgrades2[activeUpgradeOption[1] ]
							cogupgrades = v1547 and v1547[1] and n41 <= v1547[3] and (not v1547[4] or not v1547[4]["Round " .. p286.Round])
							if cogupgrades and p285.Eggs.Cog < activeUpgradeOption[2] and v1547[2] and not activeUpgradeOption[3] then
								if v1467(p284, "upgradelock", UpgradeSelectScreen, 0.3) then
									return true
								end
								activeUpgradeOption[3] = true
								UpgradeSelectScreen.LockFrame["Button" .. i_].ImageTransparency = 0
								Events.RoboBearUpgradeLock:FireServer(i_, true)
							end
						end
						if cogupgrades then
							if not (activeUpgradeOption[2] <= p285.Eggs.Cog) then
								continue
							end
							if v1467(p284, "upgradeselect", UpgradeSelectScreen, 0.3) then
								return true
							end
							local now2 = os.clock()
							Events.RoboBearUpgradeSelect:FireServer(i_)
							t6.log("Upgrading", activeUpgradeOption[1], "to level", n41)
							while not p284.cancelled and UpgradeSelectScreen.Visible and os.clock()- now2 < 2 and u60(ClientStatCache.Get, nil, {
									"RoboChallenges",
									"ActiveChallenge",
									"ActiveUpgradeOptions"
								})[i_] ~= "None" do
								RunService.Heartbeat:Wait()
							end
							return true
						end
					end
					if not v1540 or not t12.rbc.rerollupgrades or not Box.RerollButton.Visible or Box.RerollButton.BackgroundTransparency ~= 0 or u34.reroll_upgrades_round == Box.TitleBar.Title.Text and not (u34.reroll_upgrades < t12.rbc.rerollupgradesmax) then
						return
					end
					if v1467(p284, "rerrollupgrades", UpgradeSelectScreen, 0.3) then
						return
					end
					t6.log("Rerolling Upgrades")
					if not u34.reroll_upgrades or u34.reroll_upgrades_round ~= p286.Round then
						u34.reroll_upgrades = 0
					end
					u34.reroll_upgrades += 1
					u34.reroll_upgrades_round = p286.Round
					local RerollButton = Box.RerollButton
					local Text = RerollButton.Text1.Text
					local now2 = os.clock()
					Events.RoboBearReroll:FireServer()
					while not p284.cancelled do
						if UpgradeSelectScreen.Visible and Text == RerollButton.Text1.Text and os.clock()- now2 < 2 then
							RunService.Heartbeat:Wait()
							continue
						end
						break
					end
					return true
				end
				t1:Add("menus", function(p287)
					local Position2 = HumanoidRootPart and HumanoidRootPart.Position
					local _inAntMenu = (Position2 ~= nil and v1191 ~= nil and v1192 ~= nil
						and v1191.X <= Position2.X and Position2.X <= v1192.X
						and v1191.Y <= Position2.Y and Position2.Y <= v1192.Y
						and v1191.Z <= Position2.Z and Position2.Z <= v1192.Z)
					local _antToyM = workspace:FindFirstChild("Toys") and workspace.Toys:FindFirstChild("Ant Challenge")
					local _antBusyM = (_antToyM and _antToyM:FindFirstChild("Busy") and _antToyM.Busy.Value == true) or false
					local _inAntGraceM = (not _inAntMenu) and Position2 ~= nil and Position2.Z > 556 and t18 and t18._inAntChallenge == true and _antBusyM and t18._lastInAntAt ~= nil and (os.clock() - t18._lastInAntAt) < 0.75
					if (_inAntMenu or _inAntGraceM) and v1191 and v1192 and u113(p287, v1191, v1192) then
						return true
					end
					if RoboBearPrompt.Visible then
						if not t12.rbc.enabled then
							wait(0.25)
							return true
						end
						t6.status(true)
						local Visible = EndScreen.Visible
						while not p287.cancelled and RoboBearPrompt.Visible do
							if not RunService.Heartbeat:Wait() then
								break
							end
							local v1554 = u60(ClientStatCache.Get)
							local ActiveChallenge = v1554.RoboChallenges.ActiveChallenge
							if ActiveChallenge then
							end
							if QuestSelectScreen.Visible then
								v1471(p287, v1554, ActiveChallenge)
							elseif BeeSelectScreen.Visible then
								v1510(p287, v1554, ActiveChallenge)
							elseif UpgradeSelectScreen.Visible and (t12.rbc.cogupgrades or t12.rbc.upgrades) and v1539(p287, v1554, ActiveChallenge) then
								continue
							end
							if not StartRoundButton.Visible then
								continue
							end
							if u34.starttime then
								local v1556 = os.clock()- u34.starttime
								if v1556 < 0.25 then
									wait(0.25 - v1556)
								end
							end
							local now2 = os.clock()
							u34.starttime = now2
							Events[Visible and "RoboBearClaimRewards" or "RoboBearRoundStart"]:FireServer()
							if Visible then
								u60(t11.RoboBearGuiClose)
							end
							while not p287.cancelled and RoboBearPrompt.Visible and os.clock()- now2 < 2 do
								RunService.Heartbeat:Wait()
							end
							if p287.cancelled then
								return true
							end
						end
						if p287.cancelled then
							return true
						end
					end
					if Dialog.Visible then
						if os.clock() >= (t30._dialogRetryAt or 0) then
							t30.Current = nil
							t30.lastcheck = 0
							local v1558 = t30.Dialog(p287, Dialog)
							if p287.cancelled then
								return true
							end
							wait(0.25)
							if not v1558 then
								t30._dialogRetryAt = os.clock() + 15
							else
								t30._dialogRetryAt = 0
								return true
							end
						end
					else
						t30._dialogRetryAt = 0
					end
					if MinigameLayer.Visible then
						local v1559
						for _, child in ipairs(MinigameLayer:GetChildren()) do
							local GuiGrid = child:FindFirstChild("GuiGrid")
							if GuiGrid and child.Position.Y.Scale ~= 1 then
								local ChancesFrame = child:FindFirstChild("ChancesFrame")
								if not ChancesFrame or ChancesFrame.CountLabel.Text == "0" then
									continue
								end
								local exitTo
								for _, child2 in ipairs(GuiGrid:GetChildren()) do
									if child2:FindFirstChild("MemoryMatchGuiSlot") then
										v1559 = child2
										exitTo = 1
										break
									end
								end
								if exitTo ~= 1 then
									continue
								end
								if t17:Do(p287, child, v1559:GetChildren()) then
									return true
								end
							end
						end
					end
				end)
			end
			u34 = {
				bluebees = {
					Windy = 1,
					Bear = 2,
					Tabby = 3,
					Vicious = 4,
					Cobalt = 5,
					Basic = 6,
					Cool = 7,
					Fuzzy = 8,
					Music = 9,
					Rage = 10,
					Commander = 11,
					Frosty = 12,
					Bubble = 13,
					Tadpole = 14,
					Looker = 15,
					Ninja = 16,
					Bomber = 17,
					Buoyant = 18,
					Bucko = 19,
					Bumble = 20,
					Shocked = 21,
					Gummy = 22,
					Puppy = 23
				},
				redbees = {
					Vicious = 1,
					Bear = 2,
					Tabby = 3,
					Photon = 4,
					Festive = 5,
					Crimson = 6,
					Basic = 7,
					Riley = 8,
					Rad = 9,
					Brave = 10,
					Commander = 11,
					Carpenter = 12,
					Precise = 13,
					Spicy = 14,
					Vector = 15,
					Fuzzy = 16
				},
				whitebees = {
					Tabby = 1,
					Bear = 2,
					Photon = 3,
					Gummy = 4,
					Vector = 5
				},
				cogupgrades = {
					Botnet = true,
					Credit = true,
					RAM = true,
					Subscribe = true,
					beeBay = true,
					["Stack Overflow"] = true
				}
			}
			do
				local function v1567(p288, p289)
					local t113 = {}
					for i_, v in ipairs(p288) do
						local v1571 = t11.TaskTypes[v.Type]
						if v1571 then
							local StartValue = v.StartValue
							local v1573 =(u60(v1571.GetStat, v, p289) or 0)- StartValue
							local v1574 =(v1573 < 0 and 0 or v1573) / v.Amount
							t113[i_] = v1574 > 1 and 1 or v1574
						end
					end
					return t113
				end
				local function v1575(p290, p291, p292, p293)
					local v1576 = p292 - p291
					local magnitude = v1576.magnitude
					if magnitude < p293 then
						return
					end
					local unit = v1576.unit
					for i_ = 1, math.floor(magnitude / p293)- 1 do
						p290[p291 + unit *(i_ * p293)] = 15
					end
				end
				t1:Add("rbc", function(p294)
					local v1580 = u60(ClientStatCache.Get)
					local ActiveChallenge = v1580.RoboChallenges.ActiveChallenge
					if not ActiveChallenge or ActiveChallenge.RoundState == "Complete" or ActiveChallenge.RoundState == "Lost" then
						t1.tasks.rbc = nil
						return
					end
					if t12.rbc.quitround and t12.rbc.minround <= ActiveChallenge.Round then
						local now2 = os.clock()
						Events.RoboBearRoundEnd:FireServer(true)
						while not p294.cancelled and os.clock()- now2 < 4 do
							RunService.Heartbeat:Wait()
						end
						if p294.cancelled then
							return true
						end
					end
					local v1583
					local v1584
					local v1585
					local v1586, v1587, v1588 = ipairs(t1.queue)
					for _, v in v1586, v1587, v1588 do
						if v.name ~= "interrupt" then
							if v.name == "toys" then
								v1584 = v
							elseif v.name == "stacker" then
								v1585 = v
							end
						end
					end
					local v1591, v1592, v1593 = ipairs(t1.fallback)
					local v1594 = geniter(v1591, v1592, v1593)
					while true do
						local v1595 = table.pack(v1594())
						if not v1595[1] then
							break
						end
						local v1596 = v1595[3]
						if v1596.name == "convert" then
							v1583 = v1596
							break
						end
					end
					local t114 = {
						ignoremats = true,
						ignoremask = true
					}
					local v1598
					local v1599
					local now2
					local Pos
					local Tasks = ActiveChallenge.ActiveQuest.Tasks
					local Honeycomb = v1580.Honeycomb
					local v1604
					local v1605, v1606, v1607 = pairs(ActiveChallenge.ActiveBees)
					for k, v in v1605, v1606, v1607 do
						local v1610, v1611, v1612 = pairs(v)
						local v1613 = geniter(v1610, v1611, v1612)
						while true do
							local v1614 = table.pack(v1613())
							if not v1614[1] then
								break
							elseif Honeycomb[k][v1614[2] ].Type == "Digital" then
								v1604 = true
								break
							end
						end
					end
					while true do
						if p294.cancelled then
							return true
						end
						if not RunService.Heartbeat:Wait() then
							return true
						end
						if t12.toys.enabled and (t12.toys.stacker and t12.rbc.stackerround <= ActiveChallenge.Round and v1585.fn(t1.context, true) or t12.toys.wealthclock and v1584.fn(t1.context, true)) then
							return true
						end
						if ActiveChallenge.Round == 10 or ActiveChallenge.Round == 20 then
							local redmask = t12.rbc.redmask
							if t12.rbc.mask and not Character:FindFirstChild(redmask) and v141(p294, redmask) then
								break
							end
						end
						local v1616 = u60(ClientStatCache.Get)
						local ActiveChallenge2 = v1616.RoboChallenges.ActiveChallenge
						if not ActiveChallenge2 or ActiveChallenge2.RoundState == "Complete" or ActiveChallenge2.RoundState == "Lost" then
							t1.tasks.rbc = nil
							return
						end
						local v1618 = v1567(Tasks, v1616)
						local t115 = {}
						local v1620
						local t116
						local t117
						local v1623
						local t118
						local v1625
						if v1598 and not v1598.Alive then
							if now2 then
								if (v1599 and 5 or 1) < os.clock()- now2 then
									v1598 = nil
								end
							else
								now2 = os.clock()
							end
						end
						if t12.rbc.materials then
							t118 = {
								RBC = true,
								Round = ActiveChallenge2.Round,
								Quests = {}
							}
						end
						local v1626, v1627, v1628 = ipairs(Tasks)
						for k, v in v1626, v1627, v1628 do
							if not (v1618[k] < 1) then
								continue
							end
							v1625 = true
							if t118 then
								if v.Type == "Defeat Monsters" then
									if v.MonsterType == "Cogmower" then
										t118.Quests["Kill Cogmowers"] = true
									elseif v.MonsterType == "Mechsquito" then
										t118.Quests["Kill Mechsquitos"] = true
									elseif v.MonsterType == "Mega Mechsquito" then
										t118.Quests["Kill Mega Mechsquitos"] = true
									end
								elseif v.Type == "Collect Goo" then
									t118.Quests.Honey = true
									t118.Quests.Goo = true
								elseif not (v.Type ~= "Make Honey" and v.Type ~= "Collect Pollen" or v.Color or v.Zone) then
									t118.Quests.Honey = true
								end
							end
							if v.Type == "Convert Pollen" then
								local Value4 = LocalPlayer.CoreStats.Pollen.Value
								local Value5 = LocalPlayer.CoreStats.Capacity.Value
								if not (v.Amount < Value4) then
									if not ((t12.rbc.preset == "Blue" and 0.5 or 0.25) < Value4 / Value5) then
										continue
									end
								end
								if v1583.fn(p294) then
									return true
								end
								continue
							end
							if v.Type == "Defeat Monsters" then
								if v.MonsterType == "Cogmower" then
									v1623 = true
								end
							elseif v.Color or v.Zone then
								if v.Color == t12.rbc.preset then
									t117 = {
										v.Color,
										1
									}
								elseif v.Color == "White" and (not t117 or t117[2] < 2) then
									t117 = {
										v.Color,
										2
									}
								elseif v.Color and not t117 then
									t117 = {
										v.Color,
										3
									}
								end
								if v.Zone then
									if t18[string.lower(t12.rbc.preset) .. "fieldsmap"][v.Zone] then
										t116 = {
											v.Zone,
											1
										}
									elseif t18.whitefieldsmap[v.Zone] and (not t116 or t116[2] < 2) then
										t116 = {
											v.Zone,
											2
										}
									else
										t116 = t116 or {
											v.Zone,
											3
										}
									end
								end
							elseif v.Type == "Collect Goo" then
								table.insert(t115, v)
							end
						end
						if not v1625 then
							t1.tasks.rbc = nil
							return true
						end
						if not v1598 then
							if t12.rbc.goldcog and ActiveChallenge2.Round < t12.rbc.goldcogmax then
								local v1633, v1634, v1635 = pairs(t18.goldcog)
								local v1636 = geniter(v1633, v1634, v1635)
								while true do
									local v1637 = table.pack(v1636())
									if not v1637[1] then
										break
									end
									local v1638 = v1637[3]
									if t13[v67(v1638.Pos)] then
										v1598 = v1638
										v1599 = true
										now2 = nil
										break
									end
								end
							end
							if not v1598 and v1623 then
								local v1639
								local v1640
								local v1641, v1642, v1643 = pairs(t18.cog)
								for _, v in v1641, v1642, v1643 do
									if t13[v67(v.Pos)] then
										local v1646 = v.Pos.X - HumanoidRootPart.Position.X
										local v1647 = v.Pos.Z - HumanoidRootPart.Position.Z
										local v1648 = v1646 * v1646 + v1647 * v1647
										if not v1639 or v1648 < v1640 then
											v1639 = v
											v1640 = v1648
										end
									end
								end
								if v1639 then
									v1598 = v1639
									v1599 = nil
									now2 = nil
								end
							end
						end
						if v1598 then
							Pos = v1598.Pos or Pos
							local v1649 = v67(Pos)
							if v1649 then
								t6.status(true, "Killing", v1599 and "gold cogmower" or "cogmower", "in", v1649)
								t116 = {
									v1649,
									1
								}
							end
						end
						t114.origin = v1598 and Pos or nil
						t114.range = v1598 and Pos and 44 or nil
						if t118 then
							if t117 then
								if t117[1] == "Blue" then
									t118.Quests["Blue Pollen"] = true
								elseif t117[1] == "Red" then
									t118.Quests["Red Pollen"] = true
								elseif t117[1] == "White" then
									t118.Quests["White Pollen"] = true
								end
							elseif t116 then
								if t18.bluefieldsmap[t116[1] ] then
									t118.Quests["Blue Pollen"] = true
								elseif t18.redfieldsmap[t116[1] ] then
									t118.Quests["Red Pollen"] = true
								elseif t18.whitefieldsmap[t116[1] ] then
									t118.Quests["White Pollen"] = true
								end
							end
						end
						if not t116 then
							if t12.toys.enabled and t12.boosters.enabled and t12.rbc.boosters then
								local t119 = {}
								local v1651, v1652, v1653 = pairs(t13)
								for k in v1651, v1652, v1653 do
									if (not t12.boosters.fieldsbl or not t12.boosters.fieldsbl[k]) and (k ~= "Stump Field" or not v137("StumpSnail")) and (k ~= "Coconut Field" or not v137("CoconutCrab")) and (k ~= "Mountain Top Field" or not t18.mondo) and ((t117 and t117[1] == "Blue" or not t117 and t12.rbc.preset == "Blue") and t18.bluefieldsmap[k] or (t117 and t117[1] == "Red" or not t117 and t12.rbc.preset == "Red") and t18.redfieldsmap[k] or (t117 and t117[1] == "White" or not t117 and t12.rbc.preset == "White") and t18.whitefieldsmap[k]) then
										local v1655, v1656 = u60(BuffTile.GetBuffInfo, k .. " Boost")
										if v1656 and t12.boosters.min <= v1656 then
											table.insert(t119, {
												field = k,
												combo = v1656,
												start = v1655
											})
										end
									end
								end
								table.sort(t119, u114)
								local v1657 = t119[1]
								if v1657 then
									t116 = {
										v1657.field,
										1
									}
								end
							end
							if t117 and t117[1] == "Blue" or not (t117 or t12.rbc.preset ~= "Blue") then
								if t12.rbc.homepage then
									local v1658, v1659, v1660 = ipairs(ActiveChallenge2.ActiveUpgrades)
									local v1661 = geniter(v1658, v1659, v1660)
									while true do
										local v1662 = table.pack(v1661())
										if not v1662[1] then
											break
										end
										local v1663 = v1662[3]
										if v1663[1] == "Homepage" and t12.rbc.homepagemin <= v1663[2] then
											t116 = {
												"Blue Flower Field",
												1
											}
											break
										end
									end
								end
								if not t116 then
									local bestbluefield = t12.rbc.bestbluefield
									if bestbluefield == "Stump Field" and v137("StumpSnail") then
										bestbluefield = "Pine Tree Forest"
									end
									t116 = {
										bestbluefield,
										1
									}
								end
							elseif t117 and t117[1] == "Red" or not (t117 or t12.rbc.preset ~= "Red") then
								if t12.rbc.homepage then
									local v1665, v1666, v1667 = ipairs(ActiveChallenge2.ActiveUpgrades)
									local v1668 = geniter(v1665, v1666, v1667)
									while true do
										local v1669 = table.pack(v1668())
										if not v1669[1] then
											break
										end
										local v1670 = v1669[3]
										if v1670[1] == "Homepage" and t12.rbc.homepagemin <= v1670[2] then
											t116 = {
												"Mushroom Field",
												1
											}
											break
										end
									end
								end
								t116 = t116 or {
									t12.rbc.bestredfield,
									1
								}
							elseif t117 and t117[1] == "White" or not (t117 or t12.rbc.preset ~= "White") then
								if t12.rbc.homepage then
									local v1671, v1672, v1673 = ipairs(ActiveChallenge2.ActiveUpgrades)
									local v1674 = geniter(v1671, v1672, v1673)
									while true do
										local v1675 = table.pack(v1674())
										if not v1675[1] then
											break
										end
										local v1676 = v1675[3]
										if v1676[1] == "Homepage" and t12.rbc.homepagemin <= v1676[2] then
											t116 = {
												"Dandelion Field",
												1
											}
											break
										end
									end
								end
								if not t116 then
									local bestwhitefield = t12.rbc.bestwhitefield
									if bestwhitefield == "Coconut Field" and v137("CoconutCrab") then
										bestwhitefield = "Spider Field"
									end
									t116 = {
										bestwhitefield,
										1
									}
								end
							end
						end
						local v1678, v1679, v1680 = ipairs(t115)
						local v1681 = geniter(v1678, v1679, v1680)
						while true do
							local v1682 = table.pack(v1681())
							if not v1682[1] then
								break
							end
							local v1683 = v1682[3]
							if not v1683.Color and not v1683.Zone or t117 and v1683.Color == t117[1] or t116 and v1683.Zone == t116[1] then
								v1620 = true
								break
							end
						end
						if not v1598 and (t12.rbc.mask or t12.rbc.tool) then
							local v1684 = t117 and string.lower(t117[1]) or t116[1] == "Mountain Top Field" and (t12.rbc.preset == "Red" or t12.rbc.preset == "Blue") and string.lower(t12.rbc.preset) or t18.redfieldsmap[t116[1] ] and "red" or t18.bluefieldsmap[t116[1] ] and "blue" or t18.whitefieldsmap[t116[1] ] and "white"
							if ActiveChallenge2.Round ~= 10 and ActiveChallenge2.Round ~= 20 then
								local v1685 = t12.rbc[v1684 .. "mask"]
								if t12.rbc.mask and not Character:FindFirstChild(v1685) and v141(p294, v1685) then
									return true
								end
							end
							local v1686 = t12.rbc[v1684 .. "tool"]
							if t12.rbc.tool and not Character:FindFirstChild(v1686) and v141(p294, v1686) then
								return true
							end
						end
						local t120 = {}
						local v1688, v1689, v1690 = pairs(t18.avoid)
						for k, v in v1688, v1689, v1690 do
							t120[k] = v
						end
						local v1693, v1694, v1695 = pairs(t11.FlyingEntities)
						for k, v in v1693, v1694, v1695 do
							if k == "Mechsquito" then
								if next(v) then
									t120[HumanoidRootPart.Position] = 10
									if t118 then
										t118.Quests["Field Mechsquitos"] = true
									end
								end
							elseif k ~= "Bee" then
								if t118 and next(v) then
									if k == "Cogmower" then
										t118.Quests["Field Cogmowers"] = true
									elseif k == "Mega Mechsquito" then
										t118.Quests["Field Mega Mechsquitos"] = true
									elseif k == "Cogturret" then
										t118.Quests["Field Cogturrets"] = true
									end
								end
								local v1698, v1699, v1700 = pairs(v)
								for k2 in v1698, v1699, v1700 do
									if k2.Alive then
										local v1702 = v67(k2.Pos)
										if v1702 and v1702 == t116[1] then
											t120[k2.Part] = 15
											if k2.Moving and k2.PosNext then
												v1575(t120, k2.Pos, k2.PosNext, 10)
											end
										end
									end
								end
							end
						end
						local v1703, v1704, v1705 = pairs(t18.cogsaw)
						for k in v1703, v1704, v1705 do
							v1575(t120, k.Start, k.EndPos, 10)
						end
						if t116[1] ~= u65 then
							v123(t116[1], true)
						end
						if not v1598 then
							t6.status(true, "RBC: Farming" ..(t117 and " " .. t117[1] .. " Pollen" or v1620 and " Goo in" or ""), t116[1])
						end
						t114.avoid = next(t120) and t120 or nil
						v143("rbc", t114)
						if v1620 then
							if t118 then
								t118.Gumdrops = true
							else
								t118 = {
									Skip = true,
									Gumdrops = true
								}
							end
						end
						if t118 then
							u140(t118, v1616, v1604)
						end
					end
					return true
				end, nil, "rbc")
			end
		end
		local function v1707(p295)
			if t12.hive.bee then
				if next(t12.hive.bee) then
					local v1708 = u60(ClientStatCache.Get)
					if not v1708.Settings then
						v1708.Settings = {}
					end
					for _, v in ipairs({
							"RollToLegendary",
							"RollToMythic",
							"RollToMutation",
							"RollToGifted"
						}) do
						Events.PlayerSettingsEvent:FireServer(v, false)
						v1708.Settings[v] = false
					end
					for k in t12.hive.bee do
						if p295.cancelled then
							return true
						end
						local v1712, v1713 = string.match(k, "(%d+),(%d+)")
						if v1712 and v1713 then
							local v1714 = v1708.Honeycomb["x" .. v1712]
							if not v1714 then
								continue
							end
							local v1715 = v1714["y" .. v1713]
							if not v1715 or v1715.Type == "Basic" and v1715.Traits[1] == "Gifted" then
								continue
							end
							if (v1708.Eggs.RoyalJelly or 0) == 0 then
								local v1716 = t12.hive.rjamount * 1000000
								if t12.hive.buyrj and v1716 <= LocalPlayer.CoreStats.Honey.Value then
									local rjamount = t12.hive.rjamount
									local buyall = t12.hive.buyall and rjamount
									buyall = buyall or rjamount == 100 and 100 or 10
									local t121 = {
										Category = "Eggs",
										Type = "RoyalJelly",
										Amount = buyall
									}
									t6.status(nil, "Purchasing", rjamount .. "x royal jellies (" .. v48(v1716) .. " honey)")
									local n42 = 0
									while n42 < rjamount do
										if p295.cancelled or not v133(p295, t27.RoyalJellyShop, "Royal Jelly Shop") then
											return true
										end
										if not Events.ItemPackageEvent:InvokeServer("Purchase", t121) then
											t6.error("Failed to buy royal jellies")
											break
										end
										n42 += buyall
										wait(0.25)
										u60(ClientStatCache.Update)
									end
									if rjamount <= n42 then
										t18.rjnextwake = nil
										return true
									end
								end
								t18.giftedbasicnextwake = os.clock() + 300
								return
							end
							if (v1708.Eggs.Basic or 0) ~= 0 then
								t6.status(nil, "Using", v1715.Type == "Basic" and "royal jelly" or "basic egg", "on cell x" .. v1712 .. " y" .. v1713)
								if not v133(p295, LocalPlayer.SpawnPos.Value.Position, "Hive") then
									return true
								end
								local v1721 = v1715.Type == "Basic" and "RoyalJelly" or "Basic"
								local response, v1723, v1724, v1725, v1726 = Events.ConstructHiveCellFromEgg:InvokeServer(tonumber(v1712), tonumber(v1713), v1721, 1, false)
								if v1723 then
									v1708.Eggs[v1721] = response
									v1708.Honeycomb = v1724
									v1708.DiscoveredBees = v1725
									v1708.Totals.EggUses = v1726
									u60(t11.GateManager)
									wait(0.3)
									return true
								end
								t6.error("Failed to use " ..(v1715.Type == "Basic" and "royal jelly" or "basic egg") .. " on cell x" .. v1712 .. " y" .. v1713)
								t18.giftedbasicnextwake = os.clock() + 300
								return
							end
							if t12.hive.buyeggs then
								local eggsamount = t12.hive.eggsamount
								local buyall = t12.hive.buyall and eggsamount or 1
								local t122 = {
									Category = "Eggs",
									Type = "Basic",
									Amount = buyall
								}
								local v1730 = u60(t11.ItemPackages.GetCost, t122, v1708)
								if v1730 and v1730.Amount and v1730.Amount <= LocalPlayer.CoreStats.Honey.Value then
									t6.status(nil, "Purchasing", eggsamount .. "x basic eggs")
									local n43 = 0
									while n43 < eggsamount do
										if p295.cancelled then
											return true
										end
										if not v133(p295, t27.BasicEggShop, "Basic Egg Shop") then
											return true
										end
										if LocalPlayer.CoreStats.Honey.Value < u60(t11.ItemPackages.GetCost, t122, v1708).Amount then
											n43 = eggsamount
											break
										end
										if not Events.ItemPackageEvent:InvokeServer("Purchase", t122) then
											t6.error("Failed to buy basic eggs")
											break
										end
										n43 += buyall
										wait(0.25)
										v1708 = u60(ClientStatCache.Update)
									end
									if eggsamount <= n43 then
										return true
									end
								end
							end
							t18.giftedbasicnextwake = os.clock() + 300
							return
						end
					end
					return
				end
			end
			u43("Auto Gifted Basic Bee", "No bee selected")
			t5.ToggleSwitch(t8.toys.giftedbasic, false)
		end
		local function v1732(p296)
			if t12.hive.bee then
				if next(t12.hive.bee) then
					if (not t12.hive.rjbeetypes or not next(t12.hive.rjbeetypes)) and (not t12.hive.rjrarity or not next(t12.hive.rjrarity)) then
						u43("Auto Royal Jelly", "No bees or rarities selected")
						t5.ToggleSwitch(t8.toys.rj, false)
						return
					end
					local v1733 = u60(ClientStatCache.Get)
					local exitTo
					local v1735, v1736
					for k in t12.hive.bee do
						if p296.cancelled then
							exitTo = 1
							break
						end
						v1735, v1736 = string.match(k, "(%d+),(%d+)")
						if v1735 and v1736 then
							local v1738 = v1733.Honeycomb["x" .. v1735]
							if v1738 then
								local v1739 = v1738["y" .. v1736]
								if v1739 then
									local v1740, v1741, v1742, v1743, v1744, v1745, v1746, v1747, v1748, v1749, v1750
									if t12.hive.rjstopgifted then
										local v1751
										local v1752, v1753, v1754 = ipairs(v1739.Traits)
										local v1755 = geniter(v1752, v1753, v1754)
										while true do
											local v1756 = table.pack(v1755())
											if not v1756[1] then
												break
											elseif v1756[3] == "Gifted" then
												v1751 = true
												break
											end
										end
										if not v1751 then
											if t12.hive.rjbeetypes then
												v1740 = nil
												v1741, v1742, v1743 = pairs(t12.hive.rjbeetypes)
												v1744 = geniter(v1741, v1742, v1743)
												while true do
													local v1757 = table.pack(v1744())
													if not v1757[1] then
														break
													elseif v1739.Type == v1757[2] then
														v1740 = true
														break
													end
												end
												if not v1740 then
													if not t12.hive.rjrarity then
														exitTo = 2
														break
													end
													v1745 = nil
													v1746 = "Any " .. t11.BeeTypes[v1739.Type].Rarity
													v1747, v1748, v1749 = pairs(t12.hive.rjrarity)
													v1750 = geniter(v1747, v1748, v1749)
													while true do
														local v1758 = table.pack(v1750())
														if not v1758[1] then
															break
														elseif v1758[2] == v1746 then
															v1745 = true
															break
														end
													end
													if not v1745 then
														exitTo = 2
														break
													end
												end
											else
												if not t12.hive.rjrarity then
													exitTo = 2
													break
												end
												v1745 = nil
												v1746 = "Any " .. t11.BeeTypes[v1739.Type].Rarity
												v1747, v1748, v1749 = pairs(t12.hive.rjrarity)
												v1750 = geniter(v1747, v1748, v1749)
												while true do
													local v1759 = table.pack(v1750())
													if not v1759[1] then
														break
													elseif v1759[2] == v1746 then
														v1745 = true
														break
													end
												end
												if not v1745 then
													exitTo = 2
													break
												end
											end
										end
									elseif t12.hive.rjbeetypes then
										v1740 = nil
										v1741, v1742, v1743 = pairs(t12.hive.rjbeetypes)
										v1744 = geniter(v1741, v1742, v1743)
										while true do
											local v1760 = table.pack(v1744())
											if not v1760[1] then
												break
											elseif v1739.Type == v1760[2] then
												v1740 = true
												break
											end
										end
										if not v1740 then
											if not t12.hive.rjrarity then
												exitTo = 2
												break
											end
											v1745 = nil
											v1746 = "Any " .. t11.BeeTypes[v1739.Type].Rarity
											v1747, v1748, v1749 = pairs(t12.hive.rjrarity)
											v1750 = geniter(v1747, v1748, v1749)
											while true do
												local v1761 = table.pack(v1750())
												if not v1761[1] then
													break
												elseif v1761[2] == v1746 then
													v1745 = true
													break
												end
											end
											if not v1745 then
												exitTo = 2
												break
											end
										end
									else
										if not t12.hive.rjrarity then
											exitTo = 2
											break
										end
										v1745 = nil
										v1746 = "Any " .. t11.BeeTypes[v1739.Type].Rarity
										v1747, v1748, v1749 = pairs(t12.hive.rjrarity)
										v1750 = geniter(v1747, v1748, v1749)
										while true do
											local v1762 = table.pack(v1750())
											if not v1762[1] then
												break
											elseif v1762[2] == v1746 then
												v1745 = true
												break
											end
										end
										if not v1745 then
											exitTo = 2
											break
										end
									end
								end
							end
						end
					end
					if exitTo == 1 then
						return true
					end
					if exitTo ~= 2 then
						return
					end
					if not v1733.Eggs.RoyalJelly or v1733.Eggs.RoyalJelly == 0 then
						t18.rjnextwake = os.clock() + 300
						return
					end
					t6.status(nil, "Using royal jelly on cell x" .. v1735 .. " y" .. v1736)
					if not v133(p296, LocalPlayer.SpawnPos.Value.Position, "Hive") then
						return true
					end
					local response, v1764, v1765, v1766, v1767 = Events.ConstructHiveCellFromEgg:InvokeServer(tonumber(v1735), tonumber(v1736), "RoyalJelly", 1, false)
					if not v1764 then
						t6.error("Failed to use royal jelly on cell x" .. v1735 .. " y" .. v1736)
						t18.rjnextwake = os.clock() + 300
						return
					end
					v1733.Eggs.RoyalJelly = response
					v1733.Honeycomb = v1765
					v1733.DiscoveredBees = v1766
					v1733.Totals.EggUses = v1767
					u60(t11.GateManager)
					wait(0.3)
					return true
				end
			end
			u43("Auto Royal Jelly", "No bee selected")
			t5.ToggleSwitch(t8.toys.rj, false)
		end
		local function v1768(p297)
			if t12.hive.bee then
				if next(t12.hive.bee) then
					local n44 = 0
					if t12.hive.mutations2 then
						for _, v in t12.hive.mutations2 do
							if v[1] then
								n44 += 1
							end
						end
					end
					if n44 == 0 then
						u43("Auto Mutations", "No mutations selected")
						t5.ToggleSwitch(t8.toys.mutations, false)
						return
					end
					if t12.hive.feedtype == "Royal Jelly" then
						local n45 = 0
						if t12.hive.beetypes then
							for _ in t12.hive.beetypes do
								n45 += 1
							end
						end
						if n45 == 0 then
							u43("Auto Mutations", "No bee types selected")
							t5.ToggleSwitch(t8.toys.mutations, false)
							return
						end
					end
					local v1774 = u60(ClientStatCache.Get)
					if not v1774.Settings then
						v1774.Settings = {}
					end
					if t12.hive.feedtype == "Royal Jelly" then
						v1774.Settings.RollToMutation = true
						local nowRm = os.clock()
						if (nowRm - (t18._lastRollToMutSyncAt or 0)) >= 30 then
							t18._lastRollToMutSyncAt = nowRm
							pcall(function() Events.PlayerSettingsEvent:FireServer("RollToMutation", true) end)
						end
					end
					local exitTo
					local v1776, v1777, v1778
					for k in t12.hive.bee do
						if p297.cancelled then
							exitTo = 1
							break
						end
						v1776, v1777 = string.match(k, "(%d+),(%d+)")
						if v1776 and v1777 then
							local v1780 = v1774.Honeycomb["x" .. v1776]
							if v1780 then
								v1778 = v1780["y" .. v1777]
								if v1778 then
									if not v1778.Mutas or t12.hive.feedtype ~= "Bitterberry" and not t12.hive.beetypes[v1778.Type] then
										exitTo = 2
										break
									end
									local v1781
									for k2, muta in v1778.Mutas do
										local v1784 = t12.hive.mutations2[k2]
										if v1784 and v1784[1] and v1784[2] <= muta then
											v1781 = true
											break
										end
									end
									if not v1781 then
										exitTo = 2
										break
									end
								end
							end
						end
					end
					if exitTo == 1 then
						return true
					end
					if exitTo ~= 2 then
						return
					end
					if t12.hive.feedtype == "Bitterberry" and (not v1774.Eggs.Bitterberry or v1774.Eggs.Bitterberry < 1) then
						t18.mutationsnextwake = os.clock() + 300
						return
					end
					if t12.hive.feedtype == "Royal Jelly" and (not v1774.Eggs.RoyalJelly or v1774.Eggs.RoyalJelly < 1000) then
						t18.mutationsnextwake = os.clock() + 300
						return
					end
					if not v1778.Radiation then
						if not t12.hive.neonberry or not v1774.Eggs.Neonberry or v1774.Eggs.Neonberry == 0 then
							t18.mutationsnextwake = os.clock() + 300
							return
						end
						t6.status(nil, "Using neonberry on cell x" .. v1776 .. " y" .. v1777)
						if not v133(p297, LocalPlayer.SpawnPos.Value.Position, "Hive") then
							return true
						end
						local response, v1786, v1787, v1788, v1789 = Events.ConstructHiveCellFromEgg:InvokeServer(tonumber(v1776), tonumber(v1777), "Neonberry", 1, false)
						if not v1786 then
							t6.error("Failed to use neonberry on cell x" .. v1776 .. " y" .. v1777)
							t18.mutationsnextwake = os.clock() + 300
							return
						end
						v1774.Eggs.Neonberry = response
						v1774.Honeycomb = v1787
						v1774.DiscoveredBees = v1788
						v1774.Totals.EggUses = v1789
						u60(t11.GateManager)
						wait(0.3)
						return true
					end
					local v1790 = t12.hive.feedtype == "Bitterberry" and "bitterberries" or "royal jelly"
					t6.status(nil, "Using", v1790, "on cell x" .. v1776 .. " y" .. v1777)
					if not v133(p297, LocalPlayer.SpawnPos.Value.Position, "Hive") then
						return true
					end
					local v1791 = string.gsub(t12.hive.feedtype, " ", "")
					local feedArg5 = t12.hive.feedtype == "Bitterberry" and "Mutation" or false
					local response, v1794, v1795, v1796, v1797 = Events.ConstructHiveCellFromEgg:InvokeServer(tonumber(v1776), tonumber(v1777), v1791, 1, feedArg5)
					if not v1794 then
						t6.error("Failed to use", v1790, "on cell x" .. v1776 .. " y" .. v1777)
						t18.mutationsnextwake = os.clock() + 300
						return
					end
					v1774.Eggs[v1791] = response
					v1774.Honeycomb = v1795
					v1774.DiscoveredBees = v1796
					v1774.Totals.EggUses = v1797
					u60(t11.GateManager)
					wait(t12.hive.feedtype == "Bitterberry" and 0.85 or 0.3)
					return true
				end
			end
			u43("Auto Mutations", "No bee selected")
			t5.ToggleSwitch(t8.toys.mutations, false)
		end
		do
			local t123 = {
				Digital = 1,
				Tabby = 2,
				Crimson = 3
			}
			local t124 = {
				Event = 4,
				Mythic = 5,
				Legendary = 6,
				Epic = 7,
				Rare = 8,
				Common = 9
			}
			local t125 = {
				1e10,
				1e9,
				100000000,
				10000000,
				1000000,
				100000,
				10000,
				1000,
				100,
				10
			}
			do
				u81 = function(p298, p299)
					local v1801 = u60(ClientStatCache.Update)
					local t126 = {}
					local targetlvl = t12.hive.targetlvl
					local v1804 = t11.LvlToBond[targetlvl]
					if not v1804 then
						u43("Auto Level Up", "Invalid target level")
						t5.ToggleSwitch(t8.toys.lvlup, false)
						return
					end
					for k, v in v1801.Honeycomb do
						for k2, v2 in v do
							local v1809 = tonumber(string.sub(k, 2))
							local v1810 = tonumber(string.sub(k2, 2))
							local Rarity = t11.BeeTypes[v2.Type].Rarity
							local v1812 = v2.Lvl < targetlvl and v1804 - t11.LvlToBond[v2.Lvl] or 0
							table.insert(t126, {
								x = v1809,
								y = v1810,
								lvl = v2.Lvl,
								neededbond = v1812 > 0 and v1812 or nil,
								priority = t123[v2.Type] or t124[Rarity] or 99
							})
						end
					end
					table.sort(t126, function(p300, p301)
						if t12.hive.lowestFirst and p300.lvl ~= p301.lvl then
							return p300.lvl < p301.lvl
						end
						return p300.priority < p301.priority
					end)
					local TreatBondMultiplier = v1801.ModifierCaches.Value.TreatBondMultiplier
					local _2 = TreatBondMultiplier and TreatBondMultiplier._ or 1
					local treatsNeeded = 0
					for _, v in ipairs(t126) do
						if v.neededbond then
							treatsNeeded += math.ceil(v.neededbond /(10 * _2))
						end
					end
					if treatsNeeded == 0 then
						t5.ToggleSwitch(t8.toys.lvlup, false)
						return p299 and 0 or nil
					end
					local v1818 = treatsNeeded -(v1801.Eggs.Treat or 0)
					local v1819 = v1818 * 10000
					if p299 then
						return v1818 > 0 and v1819 or 0
					end
					local remaining = v1801.Eggs.Treat or 0
					if remaining > 0 and (v1818 <= 0 or not t12.hive.buytreats or v1819 > LocalPlayer.CoreStats.Honey.Value) then
						for _, v in ipairs(t126) do
							if p298.cancelled then
								return true
							end
							if v.neededbond then
								if remaining <= 0 then break end
								local v1822 = math.min(remaining, math.ceil(v.neededbond /(10 * _2)))
								t6.status(nil, "Feeding x" .. v1822, "treats to cell x" .. v.x .. " y" .. v.y)
								if not v133(p298, LocalPlayer.SpawnPos.Value.Position, "Hive") then
									return true
								end
								local response, v1824, v1825, v1826, v1827 = Events.ConstructHiveCellFromEgg:InvokeServer(v.x, v.y, "Treat", v1822, false)
								if not v1824 then
									t6.error("Failed to use", "Treat", "on cell x" .. v.x .. " y" .. v.y)
									t18.lvlupnextwake = os.clock() + 300
									return
								end
								remaining = math.min(remaining - v1822, tonumber(response) or 0)
								v1801.Eggs.Treat = response
								v1801.Honeycomb = v1825
								v1801.DiscoveredBees = v1826
								v1801.Totals.EggUses = v1827
								u60(t11.GateManager)
								wait(0.3)
							end
						end
						return true
					end
					if t12.hive.buytreats and v1819 <= LocalPlayer.CoreStats.Honey.Value then
						local buyall2 = t12.hive.buyall2 and v1818 or 1
						if not t12.hive.buyall2 then
							for _, v in ipairs(t125) do
								if v <= v1818 then
									buyall2 = v
									break
								end
							end
						end
						local t127 = {
							Category = "Eggs",
							Type = "Treat",
							Amount = buyall2
						}
						t6.status(nil, "Purchasing", v1818 .. "x treats (" .. v48(v1819) .. " honey)")
						local n47 = 0
						while n47 < v1818 do
							if p298.cancelled or not v133(p298, t27.TreatShop, "Treat Shop") then
								return true
							end
							if not Events.ItemPackageEvent:InvokeServer("Purchase", t127) then
								t6.error("Failed to buy treats")
								break
							end
							n47 += buyall2
							wait(0.25)
							u60(ClientStatCache.Update)
						end
						if v1818 <= n47 then
							t18.lvlupnextwake = nil
							return true
						end
					end
					t18.lvlupnextwake = os.clock() + 300
				end
				t1:Add("hive", function(p302)
					if t12.hive.giftedbasic and (not t18.giftedbasicnextwake or t18.giftedbasicnextwake < os.clock()) and v1707(p302) then
						return true
					end
					if t12.hive.rj and (not t18.rjnextwake or t18.rjnextwake < os.clock()) and v1732(p302) then
						return true
					end
					if t12.hive.mutations and (not t18.mutationsnextwake or t18.mutationsnextwake < os.clock()) and v1768(p302) then
						return true
					end
					if t12.hive.lvlup and (not t18.lvlupnextwake or t18.lvlupnextwake < os.clock()) and u81(p302) then
						return true
					end
					t1.tasks.hive = nil
				end, nil, "hive")
				do
					local RewardsPopUp = LocalPlayer.PlayerGui.ScreenGui.RewardsPopUp
					-- Shared legit popup decliner (fires real NoButton signal with minimal delay)
					local function _declineAmuletPopupLegit(rp, expectedAmulet)
						if not (rp and rp.Visible) then return false end
						local af = rp:FindFirstChild("AmuletFrame")
						local tl = af and af:FindFirstChild("Title")
						local titleTxt = tl and tl.Text or ""
						if expectedAmulet then
							if titleTxt ~= "" and not string.find(titleTxt, expectedAmulet, 1, true) then
								return false
							end
						else
							if not (string.find(titleTxt, "Bronze Star Amulet", 1, true) or string.find(titleTxt, "Gold Star Amulet", 1, true) or string.find(titleTxt, "Diamond Star Amulet", 1, true) or string.find(titleTxt, "Star Amulet", 1, true) or string.find(titleTxt, "Moon Amulet", 1, true)) then
								return false
							end
						end
						local noBtn = rp:FindFirstChild("NoButton")
						if not noBtn then return false end
						local clicked = false
						if firesignal then
							clicked = pcall(firesignal, noBtn.MouseButton1Click)
							if not clicked then
								clicked = pcall(firesignal, noBtn.Activated)
							end
						end
						if not clicked and getconnections then
							pcall(function()
								for _, sig in ipairs({noBtn.MouseButton1Click, noBtn.Activated}) do
									for _, conn in ipairs(getconnections(sig)) do
										if conn.Function then
											pcall(conn.Function)
											clicked = true
											break
										end
									end
									if clicked then break end
								end
							end)
						end
						local wc = os.clock()
						while rp.Visible and os.clock() - wc < 0.75 do
							RunService.Heartbeat:Wait()
						end
						return not rp.Visible
					end
					local function v1834(p303)
						if not t12.amulet.moon or not t12.amulet.moon.P1 then
							u43("Auto Moon Amulet", "No amulet config set")
							t5.ToggleSwitch(t8.toys.moonamulet, false)
							return
						end
						local moonAmuletGenerator = workspace.Toys["Moon Amulet Generator"]
						while true do
							if p303.cancelled then
								return true
							end
							if (u60(ClientStatCache.Get, nil, {
									"Eggs",
									"MoonCharm"
								}) or 0) < 100 then
								break
							end
							t6.status(nil, "Doing", "Moon Amulet", "Generator")
							if RewardsPopUp.Visible and string.find(RewardsPopUp.AmuletFrame.Title.Text, "Moon Amulet", 1, true) then
								local v1836 = t16.ShouldReplace(t12.amulet.moon, "Moon Amulet")
								if v1836 == "disable" then
									t5.ToggleSwitch(t8.toys.moonamulet, false)
									return
								end
								if v1836 then
									while RewardsPopUp.Visible do
										wait(0.25)
										if p303.cancelled then
											return true
										end
									end
								else
									task.wait(0.03 + math.random() * 0.03)
									_declineAmuletPopupLegit(RewardsPopUp, "Moon Amulet")
								end
							end
							if not v133(p303, moonAmuletGenerator.Platform.Position, "Moon Amulet Generator") then
								return true
							end
							u60(t11.Toys, LocalPlayer, moonAmuletGenerator)
							local now2 = os.clock()
							while not p303.cancelled and os.clock()- now2 < 3.5 and (not RewardsPopUp.Visible or not string.find(RewardsPopUp.AmuletFrame.Title.Text, "Moon Amulet", 1, true)) and (not t18["Moon Amulet"] or os.clock()- t18["Moon Amulet"] > 0.5) do
								RunService.Heartbeat:Wait()
							end
							if p303.cancelled then
								return true
							end
							if RewardsPopUp.Visible and string.find(RewardsPopUp.AmuletFrame.Title.Text, "Moon Amulet", 1, true) then
								local keepMoon = t16.ShouldReplace(t12.amulet.moon, "Moon Amulet")
								if keepMoon == "disable" then
									t5.ToggleSwitch(t8.toys.moonamulet, false)
									return
								elseif not keepMoon then
									task.wait(0.03 + math.random() * 0.03)
									_declineAmuletPopupLegit(RewardsPopUp, "Moon Amulet")
									task.wait(0.02 + math.random() * 0.025)
								end
							end
						end
						t18.moonamuletnextwake = os.clock() + 300
					end
					local function v1838(p304)
						if not t12.vars.cannon then
							t5.ToggleSwitch(t8.toys.staramulet, false)
							return
						end
						if t12.amulet.star and t12.amulet.star.P1 then
							if t12.amulet.star.Type then
								local v1839 = t12.amulet.star.Type .. " Star Amulet"
								local v1840 = v1839 .. " Generator"
								local v1841 = workspace.Toys[v1840]
								local Value4 = tonumber(v1841.Cooldown.Value) or 0
								local costAmt = tonumber(v1841.CostAmount.Value) or 0
								local checkedBtnOk = false
								while true do
									if p304.cancelled then
										return true
									end
									if Value4 > 0 then
										local v1843 = u60(ClientStatCache.Get, nil, {
											"ToyTimes",
											v1840
										})
										if v1843 and os.time()- v1843 < Value4 then
											local now2 = os.clock()
											while not p304.cancelled and os.time()- v1843 < Value4 and os.clock()- now2 <= 1 do
												RunService.Heartbeat:Wait()
											end
										end
									end
									costAmt = tonumber(v1841.CostAmount.Value) or costAmt
									if costAmt > 0 and LocalPlayer.CoreStats.Honey.Value < costAmt then
										break
									end
									if not checkedBtnOk then
										local v1845, v1846 = u60(ButtonText, LocalPlayer, v1841)
										if not v1845 or v1846 == "Red" then
											break
										end
										checkedBtnOk = true
									end
									t8.toys.availablerolls.Text = "Available Rolls: " .. math.floor(LocalPlayer.CoreStats.Honey.Value / math.max(1, costAmt))
									t6.status(nil, "Doing", v1839, "Generator")
									if RewardsPopUp.Visible and string.find(RewardsPopUp.AmuletFrame.Title.Text, v1839, 1, true) then
										local v1847
										if t12.amulet.smartPopup16 ~= false and _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.evalCurrent then
											local okCur, curBetter = pcall(_G.AtlasSSAUpgrade.evalCurrent, v1839)
											if okCur and curBetter ~= nil then
												if curBetter then
													t5.ToggleSwitch(t8.toys.staramulet, false)
													return
												end
												v1847 = false
											else
												v1847 = t16.ShouldReplace(t12.amulet.star, v1839)
											end
										else
											v1847 = t16.ShouldReplace(t12.amulet.star, v1839)
										end
										if v1847 == "disable" then
											t5.ToggleSwitch(t8.toys.staramulet, false)
											return
										end
										if v1847 then
											while RewardsPopUp.Visible do
												wait(0.2)
												if p304.cancelled then
													return true
												end
											end
										else
											task.wait(0.01 + math.random() * 0.012)
											_declineAmuletPopupLegit(RewardsPopUp, v1839)
										end
									end
									if not v133(p304, v1841.Platform.Position, v1840) then
										return true
									end
									t18[v1839] = nil
									u60(t11.Toys, LocalPlayer, v1841)
									local now2 = os.clock()
									while not p304.cancelled and os.clock()- now2 < 2.5 and (not RewardsPopUp.Visible or not string.find(RewardsPopUp.AmuletFrame.Title.Text, v1839, 1, true)) and (not t18[v1839] or os.clock()- t18[v1839] > 0.5) do
										RunService.Heartbeat:Wait()
									end
									if p304.cancelled then
										return true
									end
									if RewardsPopUp.Visible and string.find(RewardsPopUp.AmuletFrame.Title.Text, v1839, 1, true) then
										local keepNew
										if t12.amulet.smartPopup16 ~= false and _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.evalCurrent then
											local okCur2, curBetter2 = pcall(_G.AtlasSSAUpgrade.evalCurrent, v1839)
											if okCur2 and curBetter2 ~= nil then
												if curBetter2 then
													t5.ToggleSwitch(t8.toys.staramulet, false)
													return
												end
												keepNew = false
											else
												keepNew = t16.ShouldReplace(t12.amulet.star, v1839)
											end
										else
											keepNew = t16.ShouldReplace(t12.amulet.star, v1839)
										end
										if keepNew == "disable" then
											t5.ToggleSwitch(t8.toys.staramulet, false)
											return
										elseif not keepNew then
											task.wait(0.01 + math.random() * 0.012)
											_declineAmuletPopupLegit(RewardsPopUp, v1839)
										end
									else
										checkedBtnOk = false
									end
								end
								t18.staramuletnextwake = os.clock() + 300
								return
							end
						end
						u43("Auto Star Amulet", "No amulet config set")
						t5.ToggleSwitch(t8.toys.staramulet, false)
					end
					local function _amuletCanInterrupt(tbl, label)
						if type(tbl) ~= "table" then
							return label ~= "Toys"
						end
						return tbl[label] == true
					end
					local function _checkAmuletPriorityYield(ctx, tbl, wantBalloonRefresh)
						if wantBalloonRefresh and _amuletCanInterrupt(tbl, "Balloon Refresh (<=10m)") then
							local bbLeft = _G._AtlasGetBalloonBlessingLeft and _G._AtlasGetBalloonBlessingLeft() or nil
							if bbLeft ~= nil and bbLeft > 0 and bbLeft <= 600 then
								if u60(ClientStatCache.Get, nil, "HiveBalloon") then
									if not t18._lastBalloonConvertAt or (os.clock() - t18._lastBalloonConvertAt) >= 15 then
										return "balloon_convert"
									end
								elseif _G._AtlasHasBuoyantBee and _G._AtlasHasBuoyantBee() and (not t18._amuletBalloonRefreshCd or os.clock() >= t18._amuletBalloonRefreshCd) then
									return "balloon_refresh"
								end
							end
						end
						if _amuletCanInterrupt(tbl, "Meteor Shower") and t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors then
							return "meteor"
						end
						if _amuletCanInterrupt(tbl, "Claim Quests") and t1.tasks and t1.tasks.claimquests then
							return "claimquests"
						end
						if _amuletCanInterrupt(tbl, "Bosses") and t1.tasks and (t1.tasks.mondo or t1.tasks.vicious or t1.tasks.crab or t1.tasks.tunnelbear or t1.tasks.kingbeetle) then
							return "boss"
						end
						if _amuletCanInterrupt(tbl, "Planters") and t1.tasks and t1.tasks.planters then
							return "planters"
						end
						if _amuletCanInterrupt(tbl, "Toys") and t1.tasks and (t1.tasks.toys or t1.tasks.wealthclock) then
							return "toys"
						end
						return nil
					end
					t1:Add("amulet", function(p305)
						if t12.amulet.moonenabled then
							if (not t18.moonamuletnextwake or t18.moonamuletnextwake < os.clock()) and v1834(p305) then
								return true
							end
						end
						if t12.amulet.starenabled and (not t18.staramuletnextwake or t18.staramuletnextwake < os.clock()) then
							local ssaY = _checkAmuletPriorityYield(p305, t12.amulet.ssaInterrupts, t12.amulet.ssaRefreshBalloon)
							if ssaY == "balloon_refresh" then
								t6.status(true, "Refreshing Balloon Blessing (Dandelion Field)")
								v123("Dandelion Field", true)
								local rf0 = os.clock()
								local gotB = false
								while not p305.cancelled and (os.clock() - rf0 < 75) do
									if u60(ClientStatCache.Get, nil, "HiveBalloon") then gotB = true; break end
									RunService.Heartbeat:Wait()
									v143("amulet", {ignoremask = false, ignoremats = true, ignoreavoidmobs = true})
								end
								t18._amuletBalloonRefreshCd = os.clock() + (gotB and 120 or 180)
								return true
							elseif ssaY ~= nil then
								t18.staramuletnextwake = os.clock() + 3
								return
							end
							return v1838(p305)
						end
					end, nil, "amulet")
					-- Generator Sticker Token detector & legit collector (Bronze Star Amulet Generator / Free Royal Jelly Dispenser area)
					local function _getGenToyPos(toyName)
						local toysF = workspace:FindFirstChild("Toys")
						local obj = toysF and toysF:FindFirstChild(toyName)
						if not obj then return nil end
						local plat = obj:FindFirstChild("Platform")
						if plat and plat:IsA("BasePart") then return plat.Position end
						local okP, cf = pcall(function() return obj:GetPivot() end)
						if okP and cf then return cf.Position end
						return nil
					end
					_G._AtlasGetGenStickerAreaPos = function()
						local pBronze = _getGenToyPos("Bronze Star Amulet Generator")
						local pRj = _getGenToyPos("Free Royal Jelly Dispenser") or _getGenToyPos("Royal Jelly Dispenser")
						if pBronze and pRj then
							return (pBronze + pRj) * 0.5
						end
						return pBronze or pRj or Vector3.new(87.597, 310.219, -294.334)
					end
					_G._AtlasIsStaticTreasurePos = function(pos)
						if not (pos and t18 and type(t18.treasureIds) == "table") then return false end
						for tPos in t18.treasureIds do
							if typeof(tPos) == "Vector3" and (tPos - pos).Magnitude < 3.5 then
								return true
							end
						end
						return false
					end
					_G._AtlasIsNearGenStickerArea = function(pos, maxDist)
						if not pos then return false end
						local r = maxDist or 70
						local pBronze = _getGenToyPos("Bronze Star Amulet Generator")
						if pBronze and (pos - pBronze).Magnitude <= r then return true end
						local pRj = _getGenToyPos("Free Royal Jelly Dispenser") or _getGenToyPos("Royal Jelly Dispenser")
						if pRj and (pos - pRj).Magnitude <= r then return true end
						local mid = _G._AtlasGetGenStickerAreaPos()
						if mid and (pos - mid).Magnitude <= r then return true end
						return false
					end
					_G._AtlasScanGenStickerToken = function()
						local colFolder = workspace:FindFirstChild("Collectibles")
						if not colFolder then return nil end
						local best, bestScore = nil, -1
						local genWin = (t18.genStickerActiveUntil ~= nil and os.clock() <= t18.genStickerActiveUntil and not t18.genStickerCollected)
						for _, part in ipairs(colFolder:GetChildren()) do
							if part:IsA("BasePart") and part.Transparency < 0.8 then
								local p = part.Position
								local nearArea = _G._AtlasIsNearGenStickerArea(p, 72)
								local hasSparkles = (part:FindFirstChild("Sparkles") ~= nil)
								local dec = part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal") or part:FindFirstChildOfClass("Decal")
								local tex = dec and tostring(dec.Texture or "") or ""
								local iconId = string.match(tex, "%d+") or ""
								local isBasic = (iconId == "1472135114" or iconId == "2028574353" or iconId == "1629547638")
								local isStatic = _G._AtlasIsStaticTreasurePos(p)
								local isRainbowAttr = (part:GetAttribute("Rainbow") == true) or (part:GetAttribute("Sticker") ~= nil)
								if not isStatic and not isBasic and ((nearArea and (genWin or hasSparkles or isRainbowAttr)) or isRainbowAttr) then
									local score = (isRainbowAttr and 100 or 0) + (hasSparkles and 40 or 0) + (nearArea and 25 or 0)
									if iconId ~= "" then score += 5 end
									if score > bestScore then
										local dbgOk, dbgId = pcall(part.GetDebugId, part)
										local key = "genstk_" .. tostring((dbgOk and dbgId) or (math.floor(p.X * 10) .. "_" .. math.floor(p.Z * 10) .. "_" .. iconId))
										best = {id = key, pos = p, icon = iconId, inst = part, rainbow = isRainbowAttr or hasSparkles}
										bestScore = score
									end
								end
							end
						end
						if best then
							t18.rare[best.id] = {pos = best.pos, icon = best.icon, rainbow = best.rainbow, genSticker = true, inst = best.inst, scannedAt = os.clock()}
							t18.genStickerTargetPos = best.pos
							t1.tasks.rare = true
						end
						return best
					end
					local function _hasPendingGenSticker()
						if t18.genStickerActiveUntil and os.clock() <= t18.genStickerActiveUntil and not t18.genStickerCollected then
							return true
						end
						if type(t18.rare) == "table" then
							for _, d in t18.rare do
								if type(d) == "table" and d.genSticker then
									if not d.inst or (d.inst.Parent and d.inst.Transparency < 0.85) then
										return true
									end
								end
							end
						end
						return false
					end
					local function _walkTouchToken(ctx, tgtPos, tgtInst, maxSec)
						local hrpL = HumanoidRootPart
						if not (hrpL and hrpL.Parent and tgtPos) then return false end
						local curP = hrpL.Position
						local hD = Vector3.new(tgtPos.X - curP.X, 0, tgtPos.Z - curP.Z).Magnitude
						local vD = math.abs(tgtPos.Y - curP.Y)
						if hD > 24 or vD > 8 then
							v132(ctx, tgtPos, "Gen Sticker Token")
						end
						local st = os.clock()
						local lastP = hrpL.Position
						local lastPT = st
						while not ctx.cancelled and os.clock() - st < (maxSec or 3.5) do
							if t18.genStickerCollected then return true end
							if tgtInst and (not tgtInst.Parent or tgtInst.Transparency >= 0.85) then return true end
							local cur = HumanoidRootPart
							if not (cur and cur.Parent and Humanoid) then break end
							local rp = cur.Position
							local wp = (tgtInst and tgtInst.Parent) and tgtInst.Position or tgtPos
							Humanoid:MoveTo(wp)
							if (rp - lastP).Magnitude > 0.7 then
								lastP = rp
								lastPT = os.clock()
							elseif os.clock() - lastPT >= 0.35 then
								Humanoid.Jump = true
								lastPT = os.clock()
							end
							if Vector3.new(wp.X - rp.X, 0, wp.Z - rp.Z).Magnitude <= 2.2 and math.abs(wp.Y - rp.Y) <= 5 and not tgtInst and os.clock() - st >= 0.9 then
								return true
							end
							RunService.Heartbeat:Wait()
						end
						return false
					end
					_G._AtlasCollectGenSticker = function(ctx)
						if not _hasPendingGenSticker() then return false end
						local pop = LocalPlayer.PlayerGui and LocalPlayer.PlayerGui:FindFirstChild("ScreenGui") and LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
						if pop and pop.Visible then
							task.wait(0.03 + math.random() * 0.03)
							_declineAmuletPopupLegit(pop, nil)
						end
						t6.status(nil, "Star Stickers:", "Collecting dropped sticker token...")
						local collected = false
						local scanHit = _G._AtlasScanGenStickerToken and _G._AtlasScanGenStickerToken() or nil
						if not scanHit and type(t18.rare) == "table" then
							for rk, rd in t18.rare do
								if type(rd) == "table" and rd.genSticker and (not rd.inst or (rd.inst.Parent and rd.inst.Transparency < 0.85)) then
									scanHit = {id = rk, pos = rd.pos, inst = rd.inst}
									break
								end
							end
						end
						if scanHit then
							collected = _walkTouchToken(ctx, scanHit.pos, scanHit.inst, 4.0)
							if collected then
								t18.rare[scanHit.id] = nil
							end
						end
						if not collected and not t18.genStickerCollected and not ctx.cancelled then
							local areaPos = _G._AtlasGetGenStickerAreaPos and _G._AtlasGetGenStickerAreaPos() or nil
							if areaPos then
								v132(ctx, areaPos, "Bronze / RJ Sticker Area")
								local waitStart = os.clock()
								while not ctx.cancelled and not t18.genStickerCollected and os.clock() - waitStart < 10.0 do
									local hit2 = _G._AtlasScanGenStickerToken and _G._AtlasScanGenStickerToken() or nil
									if hit2 then
										if _walkTouchToken(ctx, hit2.pos, hit2.inst, 4.0) then
											collected = true
											t18.rare[hit2.id] = nil
											break
										end
									elseif t18.genStickerTargetPos then
										_walkTouchToken(ctx, t18.genStickerTargetPos, nil, 1.8)
									else
										-- Gentle patrol between Bronze Star Amulet Generator and RJ Dispenser
										local pB = _getGenToyPos("Bronze Star Amulet Generator")
										local pR = _getGenToyPos("Free Royal Jelly Dispenser") or _getGenToyPos("Royal Jelly Dispenser")
										local goal = (math.floor((os.clock() - waitStart) / 2.2) % 2 == 0) and (pB or areaPos) or (pR or areaPos)
										if Humanoid and goal then
											Humanoid:MoveTo(goal)
										end
									end
									task.wait(0.15)
								end
							end
						end
						if collected or t18.genStickerCollected then
							t18.genStickerCollected = true
							t18.genStickerActiveUntil = nil
							t18.genStickerTargetPos = nil
							t18.genStickerAttempts = 0
							task.wait(0.15)
							return true
						end
						t18.genStickerAttempts = (t18.genStickerAttempts or 0) + 1
						if t18.genStickerAttempts >= 3 then
							t18.genStickerActiveUntil = nil
							t18.genStickerTargetPos = nil
							t18.genStickerAttempts = 0
						end
						return false
					end
					-- Legit Star Sticker Auto-Roller: Bronze (Black Star), Gold (Shining Star), Diamond (Cyan Star) — walks to generator & declines popup with minimal legit delay
					t1:Add("starsticker", function(ctx)
						local r = _G.AtlasStarStickerRoller
						if not (r and r.active) then
							t1.tasks.starsticker = nil
							return
						end
						if _hasPendingGenSticker() then
							_G._AtlasCollectGenSticker(ctx)
							if r.checkFoundFromStats then pcall(r.checkFoundFromStats) end
							if r.syncUI then pcall(r.syncUI) end
							local doneAfter, doneReasonAfter = r.isDone()
							if doneAfter then
								r.stop(doneReasonAfter)
								return
							end
						end
						local doneNow, doneReason = r.isDone()
						if doneNow then
							r.stop(doneReason)
							return
						end
						local yTask = r.shouldYield and r.shouldYield() or nil
						if not yTask then
							yTask = _checkAmuletPriorityYield(ctx, t12.amulet.stickerInterrupts, t12.amulet.stickerRefreshBalloon)
							if yTask == "balloon_refresh" then
								r.yieldingTo = "Balloon Refresh"
								if r.syncUI then pcall(r.syncUI) end
								t6.status(true, "Refreshing Balloon Blessing (Dandelion Field)")
								v123("Dandelion Field", true)
								local rf0 = os.clock()
								local gotB = false
								while not ctx.cancelled and r.active and (os.clock() - rf0 < 75) do
									if u60(ClientStatCache.Get, nil, "HiveBalloon") then gotB = true; break end
									RunService.Heartbeat:Wait()
									v143("starsticker", {ignoremask = false, ignoremats = true, ignoreavoidmobs = true})
								end
								t18._amuletBalloonRefreshCd = os.clock() + (gotB and 120 or 180)
								return true
							end
						end
						if yTask then
							r.yieldingTo = yTask
							if r.syncUI then pcall(r.syncUI) end
							return
						end
						r.yieldingTo = nil
						local activeSticker, spec = nil, nil
						if r.getNextTarget then
							activeSticker, spec = r.getNextTarget()
						end
						if not (activeSticker and spec) then
							r.stop("All target sticker counts reached!")
							return
						end
						local genName = spec.gen
						local gen = workspace.Toys and workspace.Toys:FindFirstChild(genName)
						if not gen then
							r.stop(genName .. " not found")
							return
						end
						local plat = gen:FindFirstChild("Platform")
						if not plat then
							r.stop(genName .. " platform not found")
							return
						end
						r.currentSticker = activeSticker
						r.currentTier = spec.label
						local cdVal = gen:FindFirstChild("Cooldown") and gen.Cooldown.Value or 0
						local costVal = gen:FindFirstChild("CostAmount") and tonumber(gen.CostAmount.Value) or spec.defaultCost
						if not costVal or costVal <= 0 then costVal = spec.defaultCost end
						local honeyVal = LocalPlayer.CoreStats and LocalPlayer.CoreStats:FindFirstChild("Honey") and LocalPlayer.CoreStats.Honey.Value or 0
						if honeyVal < costVal then
							r.stop(string.format("Not enough honey for %s roll", spec.label))
							return
						end
						if r.syncUI then pcall(r.syncUI) end
						-- Physically walk to the target amulet generator
						if not v133(ctx, plat.Position, genName) then
							return true
						end
						local RewardsPopUpLocal = LocalPlayer.PlayerGui.ScreenGui.RewardsPopUp
						local failStreak = 0
						local checkedBtnOk = false
						while not ctx.cancelled and r.active do
							if _hasPendingGenSticker() then
								_G._AtlasCollectGenSticker(ctx)
								if r.checkFoundFromStats then pcall(r.checkFoundFromStats) end
								if r.syncUI then pcall(r.syncUI) end
								local dAfter, dReasonAfter = r.isDone()
								if dAfter then
									r.stop(dReasonAfter)
									return
								end
								return true
							end
							local dNow, dReason = r.isDone()
							if dNow then
								r.stop(dReason)
								return
							end
							local yNow = r.shouldYield and r.shouldYield() or nil
							if yNow then
								r.yieldingTo = yNow
								if r.syncUI then pcall(r.syncUI) end
								return true
							end
							r.yieldingTo = nil
							local nextStk, nextSpec = nil, nil
							if r.getNextTarget then
								nextStk, nextSpec = r.getNextTarget()
							end
							if not (nextStk and nextSpec) then
								r.stop("All target sticker counts reached!")
								return
							end
							-- If target sticker switched to a different generator, leave loop to walk there
							if nextSpec.gen ~= genName then
								r.currentSticker = nextStk
								r.currentTier = nextSpec.label
								if r.syncUI then pcall(r.syncUI) end
								return true
							end
							activeSticker = nextStk
							spec = nextSpec
							r.currentSticker = activeSticker
							r.currentTier = spec.label
							costVal = gen:FindFirstChild("CostAmount") and tonumber(gen.CostAmount.Value) or spec.defaultCost
							if not costVal or costVal <= 0 then costVal = spec.defaultCost end
							local curHoney = LocalPlayer.CoreStats and LocalPlayer.CoreStats:FindFirstChild("Honey") and LocalPlayer.CoreStats.Honey.Value or 0
							if curHoney < costVal then
								r.stop(string.format("Not enough honey for %s roll", spec.label))
								return
							end
							-- Stay legitimately on/right beside generator platform
							local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
							if not hrp or (hrp.Position - plat.Position).Magnitude > 12 then
								checkedBtnOk = false
								if not v133(ctx, plat.Position, genName) then
									return true
								end
							end
							if cdVal > 0 then
								local lastUse = u60(ClientStatCache.Get, nil, {"ToyTimes", genName})
								if lastUse and os.time() - lastUse < cdVal then
									local w0 = os.clock()
									while not ctx.cancelled and r.active and os.time() - lastUse < cdVal and os.clock() - w0 < 1.5 do
										RunService.Heartbeat:Wait()
									end
									if ctx.cancelled or not r.active then return true end
								end
							end
							if not checkedBtnOk then
								local btnOk, btnCol = u60(ButtonText, LocalPlayer, gen)
								if not btnOk or btnCol == "Red" then
									r.stop(genName .. " unavailable")
									return
								end
								checkedBtnOk = true
							end
							-- If a Bronze/Gold/Diamond popup is already visible, decline it legitimately first
							if RewardsPopUpLocal and RewardsPopUpLocal.Visible then
								task.wait(0.01 + math.random() * 0.012)
								_declineAmuletPopupLegit(RewardsPopUpLocal, nil)
							end
							local beforeHoney = LocalPlayer.CoreStats.Honey.Value
							t18[spec.amulet] = nil
							t6.status(nil, "Star Stickers:", string.format("%s (%s) #%d", spec.label, activeSticker, r.rolls + 1))
							u60(t11.Toys, LocalPlayer, gen)
							-- Wait for the amulet popup to appear naturally
							local waitStart = os.clock()
							while not ctx.cancelled and r.active and os.clock() - waitStart < 2.5 do
								if RewardsPopUpLocal and RewardsPopUpLocal.Visible then
									local af = RewardsPopUpLocal:FindFirstChild("AmuletFrame")
									local tl = af and af:FindFirstChild("Title")
									if tl and string.find(tl.Text or "", spec.amulet, 1, true) then
										break
									end
								end
								if t18[spec.amulet] and os.clock() - t18[spec.amulet] <= 0.6 and RewardsPopUpLocal and RewardsPopUpLocal.Visible then
									break
								end
								RunService.Heartbeat:Wait()
							end
							-- Minimal legit delay before declining (Keep Old)
							if RewardsPopUpLocal and RewardsPopUpLocal.Visible then
								task.wait(0.01 + math.random() * 0.012)
								_declineAmuletPopupLegit(RewardsPopUpLocal, spec.amulet)
							end
							local afterHoney = LocalPlayer.CoreStats.Honey.Value
							local delta = beforeHoney - afterHoney
							if delta > 0 then
								failStreak = 0
								r.rolls += 1
								r.spent += delta
								r.rollsByTier[spec.label] = (r.rollsByTier[spec.label] or 0) + 1
								if r.checkFoundFromStats then pcall(r.checkFoundFromStats) end
								if r.syncUI then pcall(r.syncUI) end
								if _hasPendingGenSticker() or (r.lastAlert ~= "" and r.checkFoundFromStats and r.checkFoundFromStats()) then
									_G._AtlasCollectGenSticker(ctx)
									if r.checkFoundFromStats then pcall(r.checkFoundFromStats) end
									if r.syncUI then pcall(r.syncUI) end
									local dAfter, dReasonAfter = r.isDone()
									if dAfter then
										r.stop(dReasonAfter)
										return
									end
									-- By Honey mode or remaining sticker targets: return true so scheduler resumes rolling cleanly
									return true
								end
							else
								checkedBtnOk = false
								failStreak += 1
								if failStreak >= 8 then
									r.stop(string.format("%s roll failed %d times", spec.label, failStreak))
									return
								end
								task.wait(0.15 + math.random() * 0.08)
							end
						end
						return true
					end, nil, "starsticker")
					local function _applyStarStickerPriority()
						if not (t1 and t1.priority and t1.queue) then return end
						local above = (t12.amulet.stickerAboveFarm ~= false)
						local targetPrio
						if above then
							-- Place right above regular Auto Farm, Planters, Toys, Sprouts & Snowflakes (below critical bosses / rare / meteor shower)
							local ceilRef = math.min(
								t1.priority.snowflakes or 999,
								t1.priority.sprouts or 999,
								t1.priority.planters or 999,
								t1.priority.toys or 999,
								t1.priority.quests or 999,
								t1.priority.setfield or 999,
								t1.priority.movetofield or 999
							)
							local floorRef = t1.priority.meteorshower or t1.priority.rare or 15
							if ceilRef < 999 and floorRef + 0.1 < ceilRef then
								targetPrio = floorRef + 0.1
							elseif ceilRef < 999 then
								targetPrio = math.max(1, ceilRef - 0.5)
							else
								targetPrio = 16
							end
						else
							local basePrio = math.max(t1.priority.quests or 0, t1.priority.stumpsnail or 0, t1.priority.toys or 0, 50)
							targetPrio = basePrio + 6
						end
						t1.priority.starsticker = targetPrio
						for _, entry in ipairs(t1.queue) do
							if entry.name == "starsticker" then
								entry.priority = targetPrio
							end
						end
						table.sort(t1.queue, function(a, b) return a.priority < b.priority end)
					end
					_G.AtlasApplyStarStickerPriority = _applyStarStickerPriority
					task.defer(_applyStarStickerPriority)
				end
			end
			local u1849
			u144 = function(p306, p307)
				local now2 = os.clock()
				local v1851 = t18[p307]
				while true do
					if p306.cancelled or not (os.clock()- now2 < 5) then
						return
					end
					if not RunService.Heartbeat:Wait() then
						return
					end
					for k in v1851 do
						local Target = k:FindFirstChild("Target")
						local HumanoidRootPart2 = k:FindFirstChild("HumanoidRootPart")
						if HumanoidRootPart2 and Target and Target.Value and Target.Value.Name == LocalPlayer.Name then
							return k, HumanoidRootPart2
						end
					end
				end
			end
			local function v1855(p308)
				t6.status(nil, "Killing Coconut Crab")
				if v142(p308, "Coconut Crab") then
					return true
				end
				local combat = t12.combat
				local function _getBuffStack(nm)
					if not BuffTile or not BuffTile.GetBuffInfo then return 0 end
					local _, s = u60(BuffTile.GetBuffInfo, nm)
					return type(s) == "number" and math.floor(s) or 0
				end
				local function _hasPreciseBee()
					local ok, res = pcall(function()
						local hc = u60(ClientStatCache.Get, nil, "Honeycomb")
						if type(hc) ~= "table" then return false end
						for _, col in hc do
							if type(col) == "table" then
								for _, cell in col do
									if type(cell) == "table" and tostring(cell.Type or "") == "Precise" then
										return true
									end
								end
							end
						end
						return false
					end)
					return ok and res == true
				end
				local function _getTokenIconId(part)
					local fd = part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal")
					if fd and fd:IsA("Decal") then
						return string.match(tostring(fd.Texture or ""), "%d+")
					end
					for _, ch in ipairs(part:GetChildren()) do
						if ch:IsA("Decal") then
							local id = string.match(tostring(ch.Texture or ""), "%d+")
							if id then return id end
						end
					end
					return nil
				end
				local function _getFieldBounds(fieldName, defMinX, defMaxX, defMinZ, defMaxZ, inset)
					local ins = inset or 2.5
					local fz = workspace:FindFirstChild("FlowerZones")
					local fp = fz and fz:FindFirstChild(fieldName)
					if fp and fp:IsA("BasePart") then
						local p, s = fp.Position, fp.Size
						return p.X - s.X * 0.5 + ins, p.X + s.X * 0.5 - ins, p.Z - s.Z * 0.5 + ins, p.Z + s.Z * 0.5 - ins, p
					end
					return defMinX, defMaxX, defMinZ, defMaxZ, Vector3.new((defMinX + defMaxX) * 0.5, 0, (defMinZ + defMaxZ) * 0.5)
				end
				-- Shared Rage icon IDs (used during Coconut Crab fight to top up Rage 4/4 if available)
				local rageIcons = { ["1442700745"] = true }
				if t18 and t18.rageIconId then
					rageIcons[tostring(t18.rageIconId)] = true
				end
				pcall(function()
					local buffs = ReplicatedStorage:FindFirstChild("Buffs")
					local rObj = buffs and buffs:FindFirstChild("Rage Icon", true)
					if rObj and (rObj:IsA("Decal") or rObj:IsA("ImageLabel")) then
						local tex = rObj:IsA("Decal") and rObj.Texture or rObj.Image
						local id = string.match(tostring(tex or ""), "%d+")
						if id then rageIcons[id] = true end
					end
				end)
				local focusIcons = { ["1629649299"] = true }
				local preciseIcons = { ["8173559749"] = true, ["8172818074"] = true }
				local linkIcons = { ["1629547638"] = true }
				local melodyIcons = { ["253828517"] = true }
				local babyLoveIcons = { ["1472256444"] = true }
				local bearMorphIcons = { ["1472425802"] = true }
				local hasteIcons = { ["65867881"] = true }
				local crabBuffTokenPrio = {
					["1629547638"] = { name = "Token Link", prio = 9 },
					["1442700745"] = { name = "Rage", prio = 10 },
					["1629649299"] = { name = "Focus", prio = 9 },
					["253828517"]  = { name = "Melody", prio = 9 },
					["8173559749"] = { name = "Precision", prio = 9 },
					["8172818074"] = { name = "Precision", prio = 9 },
					["1472256444"] = { name = "Baby Love", prio = 8 },
					["1472425802"] = { name = "Bear Morph", prio = 7 },
					["65867881"]   = { name = "Haste", prio = 7 },
				}
				for rId in rageIcons do
					crabBuffTokenPrio[rId] = { name = "Rage", prio = 10 }
				end
				local collectiblesRef = workspace:FindFirstChild("Collectibles")
				-- Pepper Patch prep BEFORE Coconut Crab (separate toggles):
				-- Longer buffs first: Precision (60s) & Rage (45s) -> Focus (20s) LAST so Focus stays fresh on entry!
				local _wantFocusPrep = combat and (combat.crabFocusPrep == true or (combat.crabFocusPrep == nil and combat.crabBuffPrep == true))
				local _wantRagePrecPrep = combat and (combat.crabRagePrecisePrep == true or (combat.crabRagePrecisePrep == nil and combat.crabBuffPrep == true))
				if (_wantFocusPrep or _wantRagePrecPrep) and not p308.cancelled and not _G._AtlasStopped then
					local hasPrecise = _wantRagePrecPrep and _hasPreciseBee() or false
					local _tokIconCache = setmetatable({}, {__mode = "k"})
					local function _getCachedTokenIconId(part)
						local cached = _tokIconCache[part]
						if cached ~= nil then
							return cached ~= false and cached or nil
						end
						local id = _getTokenIconId(part)
						_tokIconCache[part] = id or false
						return id
					end
					local function _getBuffLeft(nm, dur)
						if not BuffTile or not BuffTile.GetBuffInfo then return 0, 0 end
						local tStart, stacks = u60(BuffTile.GetBuffInfo, nm)
						if not tStart or type(stacks) ~= "number" or stacks <= 0 then
							return 0, 0
						end
						local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(nm, dur)) or dur
						local left = math.max(0, effDur - (os.time() - tStart))
						pcall(function()
							local tile = BuffTile.GetBuffTile and u60(BuffTile.GetBuffTile, nm) or nil
							local bg = tile and tile.Obj and tile.Obj:FindFirstChild("BG")
							local bar = bg and bg:FindFirstChild("Bar")
							if bar and bar.Size and bar.Size.Y then
								left = math.clamp(bar.Size.Y.Scale, 0, 1) * effDur
							end
						end)
						return math.floor(stacks), left
					end
					local initF, initFL = _getBuffLeft("Focus", 20)
					local initP, initPL = _getBuffLeft("Precision", 60)
					local initR = _getBuffStack("Rage")
					local needFocus = _wantFocusPrep and (initF < 10 or (initFL > 0 and initFL < 13))
					local needPrecise = hasPrecise and (initP < 10 or (initPL > 0 and initPL < 25))
					local needRage = _wantRagePrecPrep and (initR < 4)
					if needFocus or needPrecise or needRage then
						local pMinX, pMaxX, pMinZ, pMaxZ, pepCenter = _getFieldBounds("Pepper Patch", -540, -430, 480, 580, 1.5)
						local badToks = setmetatable({}, {__mode = "k"})
						local activeTokPart, activeTokAt = nil, 0
						local function _findFieldToken(primarySet, linkSet, hrpPos, nowT, preferDirectPrimaryDist)
							if not collectiblesRef or not collectiblesRef.Parent then
								collectiblesRef = workspace:FindFirstChild("Collectibles")
							end
							if not collectiblesRef then return nil end
							local bestPrimary, bestPD = nil, math.huge
							local bestLink, bestLD = nil, math.huge
							for _, ch in ipairs(collectiblesRef:GetChildren()) do
								if ch:IsA("BasePart") and ch.Parent and ch.Transparency < 0.65 then
									local bt = badToks[ch]
									if bt and nowT < bt then continue end
									if _G._AtlasCollectedParts and _G._AtlasCollectedParts[ch] then continue end
									if _G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(ch) then continue end
									local tp = ch.Position
									if tp.X >= (pMinX - 8) and tp.X <= (pMaxX + 8) and tp.Z >= (pMinZ - 8) and tp.Z <= (pMaxZ + 8) and math.abs(tp.Y - hrpPos.Y) <= 18 then
										local id = _getCachedTokenIconId(ch)
										if id then
											local dx, dz = tp.X - hrpPos.X, tp.Z - hrpPos.Z
											local dSq = dx * dx + dz * dz
											if primarySet and primarySet[id] then
												if dSq < bestPD then
													bestPD = dSq
													bestPrimary = ch
												end
											elseif linkSet and linkSet[id] then
												if dSq < bestLD then
													bestLD = dSq
													bestLink = ch
												end
											end
										end
									end
								end
							end
							if bestPrimary and bestLink then
								if preferDirectPrimaryDist and bestPD <= (preferDirectPrimaryDist * preferDirectPrimaryDist) then
									return bestPrimary
								end
								-- Take Token Link if it's close and primary is farther (grabs all field tokens instantly)
								if bestLD <= (16 * 16) and bestPD > (14 * 14) then
									return bestLink
								end
								return bestPrimary
							end
							return bestPrimary or bestLink
						end
						local function _findActivePreciseMark(hrpPos, nowT)
							local bestPos, bestDSq = nil, math.huge
							if not (t18 and t18.precise) then return nil end
							for k, v in t18.precise do
								if type(v) == "table" and v.Field == "Pepper Patch" and not v.Touched and typeof(v.Position) == "Vector3" then
									if (not v.End or v.End > nowT) and not (t18.collected and t18.collected[k]) then
										local dx, dz = v.Position.X - hrpPos.X, v.Position.Z - hrpPos.Z
										local dSq = dx * dx + dz * dz
										if dSq < bestDSq then
											bestDSq = dSq
											bestPos = v.Position
										end
									end
								end
							end
							return bestPos
						end
						local function _moveTowardPos(targetPos, hrpPos)
							if not (Humanoid and Humanoid.Parent) then return end
							local dx, dz = targetPos.X - hrpPos.X, targetPos.Z - hrpPos.Z
							local dist = math.sqrt(dx * dx + dz * dz)
							if dist > 0.85 then
								Humanoid:Move(Vector3.new(dx / dist, 0, dz / dist), false)
							else
								Humanoid:Move(Vector3.zero, false)
							end
						end
						local function _trackTokTimeout(tok, nowT)
							if tok ~= activeTokPart then
								activeTokPart = tok
								activeTokAt = nowT
							elseif tok and (nowT - activeTokAt) >= 2.2 then
								badToks[tok] = nowT + 2.0
								activeTokPart = nil
							end
						end
						v123("Pepper Patch")
						local pepDest = Position or pepCenter
						if v67(HumanoidRootPart.Position) ~= "Pepper Patch" then
							v132(p308, pepDest, "Pepper Patch")
						end
						local prepOpts = {
							nowait = true,
							ignoremask = true,
							ignoremats = true,
							ignoreconvert = true,
							ignorestatus = true,
						}
						-- Build ordered stages: Precision (60s) -> Rage (45s) -> Focus (20s, always LAST!)
						local stages = {}
						if needPrecise then table.insert(stages, "precision") end
						if needRage then table.insert(stages, "rage") end
						if needFocus then table.insert(stages, "focus") end
						local totalStages = #stages
						local stageIdx = 1
						local stage = stages[stageIdx]
						local stageStart = os.clock()
						local maxProgVal = -1
						local lastProgAt = stageStart
						local lastFarmCallAt = 0
						local function _enterStage(idx, nowP)
							stageIdx = idx
							stage = stages[idx]
							stageStart = nowP
							maxProgVal = -1
							lastProgAt = nowP
							activeTokPart = nil
							_G._AtlasCrabPrepPrecisionActive = (stage == "precision" or (stage == "rage" and hasPrecise))
						end
						_enterStage(1, stageStart)
						local combinedPreciseRage = {}
						for id in preciseIcons do combinedPreciseRage[id] = true end
						for id in rageIcons do combinedPreciseRage[id] = true end
						local function _runFallbackFarm(nowP, hrpP)
							if hrpP.X < pMinX or hrpP.X > pMaxX or hrpP.Z < pMinZ or hrpP.Z > pMaxZ then
								_moveTowardPos(pepCenter, hrpP)
							elseif (nowP - lastFarmCallAt) >= 0.15 then
								lastFarmCallAt = nowP
								v143("Pepper Patch", prepOpts)
							end
						end
						while stage and not p308.cancelled and not _G._AtlasStopped and Humanoid and Humanoid.Health > 0 do
							local curWantF = combat and (combat.crabFocusPrep == true or (combat.crabFocusPrep == nil and combat.crabBuffPrep == true))
							local curWantRP = combat and (combat.crabRagePrecisePrep == true or (combat.crabRagePrecisePrep == nil and combat.crabBuffPrep == true))
							if not curWantF and not curWantRP then break end
							if not RunService.Heartbeat:Wait() then break end
							local nowP = os.clock()
							local hrpP = HumanoidRootPart and HumanoidRootPart.Position
							if not hrpP then break end
							local curF, leftF = _getBuffLeft("Focus", 20)
							local curP, leftP = _getBuffLeft("Precision", 60)
							local curR = _getBuffStack("Rage")
							if stage == "precision" then
								if not curWantRP then _enterStage(stageIdx + 1, nowP); continue end
								_G._AtlasCrabPrepPrecisionActive = true
								if curP > maxProgVal then
									maxProgVal = curP
									lastProgAt = nowP
								end
								t6.status(nil, string.format("Crab Prep [%d/%d Precise]:", stageIdx, totalStages), string.format("P %d/10 (%ds) | R %d/4 | F %d/10", curP, math.floor(leftP), curR, curF))
								if (curP >= 10 and (leftP <= 0 or leftP >= 30)) or (nowP - stageStart) >= 42 or (nowP - lastProgAt) >= 20 then
									_enterStage(stageIdx + 1, nowP)
								else
									local markPos = _findActivePreciseMark(hrpP, nowP)
									if markPos then
										_moveTowardPos(markPos, hrpP)
									else
										local tok = _findFieldToken(preciseIcons, linkIcons, hrpP, nowP, 18)
										_trackTokTimeout(tok, nowP)
										if tok then
											_moveTowardPos(tok.Position, hrpP)
										else
											_runFallbackFarm(nowP, hrpP)
										end
									end
								end
							elseif stage == "rage" then
								if not curWantRP then _enterStage(stageIdx + 1, nowP); continue end
								local needPRefresh = hasPrecise and (curP < 10 or (leftP > 0 and leftP < 25))
								_G._AtlasCrabPrepPrecisionActive = needPRefresh
								if curR > maxProgVal then
									maxProgVal = curR
									lastProgAt = nowP
								end
								t6.status(nil, string.format("Crab Prep [%d/%d Rage%s]:", stageIdx, totalStages, needPRefresh and "+P" or ""), string.format("R %d/4 | P %d/10 (%ds) | F %d/10", curR, curP, math.floor(leftP), curF))
								if (curR >= 4 and not needPRefresh) or (nowP - stageStart) >= 26 or (nowP - lastProgAt) >= 18 then
									_enterStage(stageIdx + 1, nowP)
								else
									local markPos = needPRefresh and _findActivePreciseMark(hrpP, nowP) or nil
									if markPos then
										_moveTowardPos(markPos, hrpP)
									else
										local prioSet = needPRefresh and combinedPreciseRage or rageIcons
										local tok = _findFieldToken(prioSet, linkIcons, hrpP, nowP, 20)
										_trackTokTimeout(tok, nowP)
										if tok then
											_moveTowardPos(tok.Position, hrpP)
										else
											_runFallbackFarm(nowP, hrpP)
										end
									end
								end
							elseif stage == "focus" then
								if not curWantF then _enterStage(stageIdx + 1, nowP); continue end
								_G._AtlasCrabPrepPrecisionActive = false
								if curF > maxProgVal then
									maxProgVal = curF
									lastProgAt = nowP
								end
								t6.status(nil, string.format("Crab Prep [%d/%d Focus]:", stageIdx, totalStages), string.format("F %d/10 (%ds) | P %d/10 | R %d/4", curF, math.floor(leftF), curP, curR))
								local focusReady = (curF >= 10) and (leftF <= 0 or leftF >= 14)
								if focusReady or (nowP - stageStart) >= 45 or (nowP - lastProgAt) >= 20 then
									break
								else
									-- When Focus is low on time (<=7s), prefer direct nearest Focus token within 22 studs to prevent stack drop
									local directDist = (curF >= 1 and leftF > 0 and leftF <= 7) and 22 or 14
									local tok = _findFieldToken(focusIcons, linkIcons, hrpP, nowP, directDist)
									_trackTokTimeout(tok, nowP)
									if tok then
										_moveTowardPos(tok.Position, hrpP)
									else
										_runFallbackFarm(nowP, hrpP)
									end
								end
							else
								break
							end
						end
						_G._AtlasCrabPrepPrecisionActive = false
						if Humanoid and Humanoid.Parent then
							Humanoid:Move(Vector3.zero, false)
						end
						if p308.cancelled or _G._AtlasStopped then
							return true
						end
					end
				end
				v123("Coconut Field")
				local v1856 = Position + Vector3.new(0, 0, -10)
				if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p308) then
					return true
				end
				if v67(HumanoidRootPart.Position) ~= "Coconut Field" and (not v132(p308, v1856, "Coconut Field") or v67(HumanoidRootPart.Position) ~= "Coconut Field") then
					return true
				end
				local v1868, v1869 = u144(p308, "cococrab")
				if not v1868 then
					if not p308.cancelled then
						u1849 = os.clock() + 30
					end
					return true
				end
				if v1868 and t18 and t18.cococrab then
					t18.cococrab[v1868] = true
				end
				-- Coconut Crab combat logic ported 1:1 from atlas1.2.lua
				local vector32 = Vector3.new(-260, 68.470794677734375, 420)
				local destVal = v1868:FindFirstChild("Destination")
				local u1872 = destVal and (destVal.Value == vector32) or false
				if destVal then
					t10:Add("crab", destVal:GetPropertyChangedSignal("Value"):Connect(function()
						u1872 = destVal.Value == vector32
					end))
				end
				local function _cleanupCrab()
					_G._AtlasCrabCustomDodge = false
					_G._AtlasCrabDodgeActive = false
					_G._AtlasCrabDodgeDir = nil
					_G._AtlasCrabDodgeAt = 0
					_G._AtlasCrabDodgeJump = false
					_G.AtlasSmartDodgeActive = false
					_G.AtlasSmartDodgeDir = nil
					_G.AtlasSmartDodgeAt = 0
					_G.AtlasSafeTokenActive = false
					_G.AtlasSafeTokenDir = nil
					_G.AtlasSafeTokenAt = 0
					pcall(function() t10:Cancel("crab") end)
				end
				_G._AtlasCrabCustomDodge = true
				_G._AtlasCrabDodgeActive = false
				_G._AtlasCrabDodgeDir = nil
				_G._AtlasCrabDodgeAt = 0
				_G._AtlasCrabDodgeJump = false
				_G.AtlasSmartDodgeActive = false
				_G.AtlasSmartDodgeDir = nil
				_G.AtlasSmartDodgeAt = 0
				_G.AtlasSafeTokenActive = false
				_G.AtlasSafeTokenDir = nil
				_G.AtlasSafeTokenAt = 0
				local function _hasCoconutCanister()
					local ok, res = pcall(function()
						local st = ClientStatCache and ClientStatCache.Get and u60(ClientStatCache.Get)
						local eq = type(st) == "table" and st.EquippedAccessories
						if type(eq) ~= "table" then return false end
						for _, acc in eq do
							if tostring(acc) == "Coconut Canister" then
								return true
							end
						end
						return false
					end)
					return ok and res == true
				end
				local function _isCocoShieldActive()
					local ok, res = pcall(function()
						if not (BuffTile and BuffTile.GetBuffInfo) then return false end
						return u60(BuffTile.GetBuffInfo, "Coconut Shield") ~= nil or u60(BuffTile.GetBuffInfo, "Emergency Coconut Shield") ~= nil
					end)
					return ok and res == true
				end
				local function _isCocoShieldOnCooldown()
					if t18 and t18._cocoShieldLastTriggerAt and (os.time() - t18._cocoShieldLastTriggerAt) < 305 then
						return true
					end
					local ok, onCd = pcall(function()
						local st = ClientStatCache and ClientStatCache.Get and u60(ClientStatCache.Get)
						if type(st) ~= "table" then return false end
						local nowSec = os.time()
						for _, tblKey in ipairs({"ItemCooldowns", "PassiveCooldowns", "Cooldowns"}) do
							local cdTbl = st[tblKey]
							if type(cdTbl) == "table" then
								for k, v in cdTbl do
									local kl = string.lower(tostring(k))
									if string.find(kl, "coconut", 1, true) and (string.find(kl, "shield", 1, true) or string.find(kl, "canister", 1, true)) then
										if type(v) == "number" and v > nowSec then
											return true
										end
									end
								end
							end
						end
						return false
					end)
					return ok and onCd == true
				end
				local _clawCache, _clawCacheAt = nil, 0
				local function _getCrabClawBaitPos(crabModel, crabRoot, hrpPos)
					local nowC = os.clock()
					if not _clawCache or (nowC - _clawCacheAt) > 0.3 then
						local list = {}
						for _, d in ipairs(crabModel:GetDescendants()) do
							if d:IsA("BasePart") and d ~= crabRoot and d.Transparency < 0.95 then
								local nl = string.lower(d.Name)
								if string.find(nl, "claw", 1, true) or string.find(nl, "pincer", 1, true) or string.find(nl, "arm", 1, true) then
									table.insert(list, d)
								end
							end
						end
						_clawCache = list
						_clawCacheAt = nowC
					end
					local target = nil
					local bestD = math.huge
					for _, part in ipairs(_clawCache or {}) do
						if part and part.Parent then
							local p = part.Position
							local dx, dz = p.X - hrpPos.X, p.Z - hrpPos.Z
							local dSq = dx * dx + dz * dz
							if dSq < bestD then
								bestD = dSq
								target = p
							end
						end
					end
					if not target and crabRoot and crabRoot.Parent then
						target = crabRoot.Position + crabRoot.CFrame.LookVector * 14
					end
					if target then
						local cMinX, cMaxX, cMinZ, cMaxZ = _getFieldBounds("Coconut Field", -310, -210, 415, 515, 3.0)
						target = Vector3.new(math.clamp(target.X, cMinX, cMaxX), hrpPos.Y, math.clamp(target.Z, cMinZ, cMaxZ))
					end
					return target
				end
				local _hasCanister = _hasCoconutCanister()
				local _crabMinX, _crabMaxX, _crabMinZ, _crabMaxZ = _getFieldBounds("Coconut Field", -310, -210, 415, 515, 2.5)
				local _shieldBaitDone = false
				local _shieldBaitActive = false
				local _shieldBaitStartedAt = 0
				local _shieldBaitStartHp = 0
				local _shieldLastBaitAt = -100
				local _shieldSawActive = false
				if _isCocoShieldActive() then
					_shieldSawActive = true
					_shieldBaitDone = true
					if t18 and not t18._cocoShieldLastTriggerAt then
						t18._cocoShieldLastTriggerAt = os.time()
					end
				end
				-- Cached buff state & collectible scan for safe priority combat token collection during Coconut Crab
				local _crabBuffSnap = { at = -10, Rage = 0, RageLeft = 0, Focus = 0, FocusLeft = 0, Precision = 0, PrecisionLeft = 0, Melody = 0, MelodyLeft = 0, ["Baby Love"] = 0, ["Baby LoveLeft"] = 0, ["Bear Morph"] = 0, ["Bear MorphLeft"] = 0, Haste = 0, HasteLeft = 0 }
				local _crabBuffDurs = { Rage = 45, Focus = 20, Precision = 60, Melody = 10, ["Baby Love"] = 30, ["Bear Morph"] = 30, Haste = 20 }
				local _crabPartIconCache = setmetatable({}, {__mode = "k"})
				local _crabScanCache = { at = -10, list = {} }
				local _crabCombatNames = {
					Rage = { prio = 10, max = 4, needBonus = 18, extSec = 6 },
					Focus = { prio = 9, max = 10, needBonus = 16, extSec = 5 },
					Precision = { prio = 9, max = 10, needBonus = 16, extSec = 7 },
					Melody = { prio = 9, max = 1, needBonus = 14, extSec = 4 },
					["Token Link"] = { prio = 9, max = 0, needBonus = 0, extSec = 0 },
					["Baby Love"] = { prio = 8, max = 1, needBonus = 10, extSec = 5 },
					["Bear Morph"] = { prio = 7, max = 1, needBonus = 8, extSec = 5 },
					Haste = { prio = 7, max = 10, needBonus = 8, extSec = 4 },
					Inferno = { prio = 7, max = 0, needBonus = 0, extSec = 0 },
					Triangulate = { prio = 7, max = 0, needBonus = 0, extSec = 0 },
				}
				local function _getCrabBuffInfo(nm, dur)
					if not BuffTile or not BuffTile.GetBuffInfo then return 0, 0 end
					local tStart, stacks = u60(BuffTile.GetBuffInfo, nm)
					if not tStart or type(stacks) ~= "number" or stacks <= 0 then
						return 0, 0
					end
					local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(nm, dur)) or dur
					local left = math.max(0, effDur - (os.time() - tStart))
					pcall(function()
						local tile = BuffTile.GetBuffTile and u60(BuffTile.GetBuffTile, nm) or nil
						local bg = tile and tile.Obj and tile.Obj:FindFirstChild("BG")
						local bar = bg and bg:FindFirstChild("Bar")
						if bar and bar.Size and bar.Size.Y then
							left = math.clamp(bar.Size.Y.Scale, 0, 1) * effDur
						end
					end)
					return math.floor(stacks), left
				end
				local function _refreshCrabBuffSnap(nowT)
					if (nowT - _crabBuffSnap.at) < 0.15 then return _crabBuffSnap end
					_crabBuffSnap.at = nowT
					for bn, bDur in _crabBuffDurs do
						local st, lf = _getCrabBuffInfo(bn, bDur)
						_crabBuffSnap[bn] = st
						_crabBuffSnap[bn .. "Left"] = lf
					end
					return _crabBuffSnap
				end
				local function _isCrabPointSafe(px, pz, avoidTbl)
					for ak, ar in avoidTbl do
						local ap = (type_(ak) == "vector") and ak or (typeof(ak) == "Instance" and ak.Parent and ak.Position or nil)
						if ap then
							local dx, dz = px - ap.X, pz - ap.Z
							if (dx * dx + dz * dz) < (ar * ar) then
								return false, -math.huge
							end
						end
					end
					return true, 0
				end
				local function _evalCrabTokenPath(fromPos, tokPos, avoidTbl)
					local dx, dz = tokPos.X - fromPos.X, tokPos.Z - fromPos.Z
					local distSq = dx * dx + dz * dz
					if distSq < 0.25 or distSq > (85 * 85) then
						return false, -math.huge
					end
					local dist = math.sqrt(distSq)
					local ux, uz = dx / dist, dz / dist
					-- Sample start, intermediate path points, token pos, and slight overshoot (momentum safety)
					local overX, overZ = tokPos.X + ux * 2.5, tokPos.Z + uz * 2.5
					local minClr = math.huge
					for ak, ar in avoidTbl do
						local ap = (type_(ak) == "vector") and ak or (typeof(ak) == "Instance" and ak.Parent and ak.Position or nil)
						if ap then
							-- Current position check (never chase a token while standing in danger)
							local cdx, cdz = fromPos.X - ap.X, fromPos.Z - ap.Z
							local curDist = math.sqrt(cdx * cdx + cdz * cdz)
							if curDist < ar then
								return false, curDist - ar
							end
							-- Closest point on segment [fromPos -> overshoot]
							local vx, vz = overX - fromPos.X, overZ - fromPos.Z
							local vLenSq = vx * vx + vz * vz
							local t = (vLenSq > 0.0001) and math.clamp(((ap.X - fromPos.X) * vx + (ap.Z - fromPos.Z) * vz) / vLenSq, 0, 1) or 0
							local qx, qz = fromPos.X + vx * t, fromPos.Z + vz * t
							local qdx, qdz = ap.X - qx, ap.Z - qz
							local segClr = math.sqrt(qdx * qdx + qdz * qdz) - ar
							if segClr < 0 then
								return false, segClr
							end
							if segClr < minClr then
								minClr = segClr
							end
						end
					end
					if minClr == math.huge then minClr = 12 end
					return true, minClr
				end
				local function _getCrabEnemyBaitPos(crabModel, crabRoot, hrpPos)
					local clawPos = _getCrabClawBaitPos(crabModel, crabRoot, hrpPos)
					local rootPos = (crabRoot and crabRoot.Parent) and crabRoot.Position or nil
					if rootPos then
						rootPos = Vector3.new(math.clamp(rootPos.X, _crabMinX, _crabMaxX), hrpPos.Y, math.clamp(rootPos.Z, _crabMinZ, _crabMaxZ))
					end
					if clawPos and rootPos then
						local cd = (clawPos.X - hrpPos.X)^2 + (clawPos.Z - hrpPos.Z)^2
						local rd = (rootPos.X - hrpPos.X)^2 + (rootPos.Z - hrpPos.Z)^2
						return (cd <= rd) and clawPos or rootPos
					end
					return clawPos or rootPos
				end
				local function _collectCrabTokenCandidates(hrpPos, nowT)
					local out = {}
					local seenPos = {}
					local function _pushCand(pos, name, expAt)
						if not pos or math.abs(pos.Y - hrpPos.Y) > 10 then return end
						if pos.X < (_crabMinX - 2) or pos.X > (_crabMaxX + 2) or pos.Z < (_crabMinZ - 2) or pos.Z > (_crabMaxZ + 2) then return end
						local pk = string.format("%d,%d", math.floor(pos.X + 0.5), math.floor(pos.Z + 0.5))
						if seenPos[pk] then return end
						seenPos[pk] = true
						table.insert(out, { pos = pos, name = name, exp = expAt })
					end
					-- 1) Server-tracked combat tokens
					if t18 and t18.combattokens then
						for id, info in t18.combattokens do
							if not info or not info.pos or (info.exp and nowT > info.exp) then
								t18.combattokens[id] = nil
							elseif _crabCombatNames[info.name] then
								_pushCand(info.pos, info.name, info.exp)
							end
						end
					end
					-- 2) Fallback physical Collectibles scan (throttled 0.12s) so no Rage/Focus/Precision/Melody/Link is missed
					if (nowT - _crabScanCache.at) >= 0.12 then
						_crabScanCache.at = nowT
						table.clear(_crabScanCache.list)
						if not collectiblesRef or not collectiblesRef.Parent then
							collectiblesRef = workspace:FindFirstChild("Collectibles")
						end
						if collectiblesRef then
							for _, ch in ipairs(collectiblesRef:GetChildren()) do
								if ch:IsA("BasePart") and ch.Parent and ch.Transparency < 0.8 then
									if not (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(ch)) then
										local tp = ch.Position
										if tp.X >= (_crabMinX - 2) and tp.X <= (_crabMaxX + 2) and tp.Z >= (_crabMinZ - 2) and tp.Z <= (_crabMaxZ + 2) and math.abs(tp.Y - hrpPos.Y) <= 10 then
											local iconId = _crabPartIconCache[ch]
											if iconId == nil then
												iconId = _getTokenIconId(ch) or false
												_crabPartIconCache[ch] = iconId
											end
											local meta = iconId and crabBuffTokenPrio[iconId]
											if meta then
												table.insert(_crabScanCache.list, { part = ch, name = meta.name })
											end
										end
									end
								end
							end
						end
					end
					for _, item in ipairs(_crabScanCache.list) do
						local p = item.part
						if p and p.Parent and p.Transparency < 0.8 and not (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(p)) then
							_pushCand(p.Position, item.name, nowT + 3.5)
						end
					end
					return out
				end
				local function _pickSafeCrabCombatToken(hrpPos, nowT, tokenAvoid)
					local cands = _collectCrabTokenCandidates(hrpPos, nowT)
					if #cands == 0 then return nil, nil end
					if not _isCrabPointSafe(hrpPos.X, hrpPos.Z, tokenAvoid) then
						return nil, nil
					end
					local bs = _refreshCrabBuffSnap(nowT)
					local walkSpd = math.max(16, (Humanoid and Humanoid.WalkSpeed) or 28)
					local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
					local safeList = {}
					local blockedCount = 0
					for _, c in ipairs(cands) do
						local meta = _crabCombatNames[c.name]
						if meta and not (c.name == "Token Link" and t18 and t18.inspireBlockTokenLink) then
							local dx, dz = c.pos.X - hrpPos.X, c.pos.Z - hrpPos.Z
							local dist = math.sqrt(dx * dx + dz * dz)
							if dist >= 1.2 then
								local eta = dist / walkSpd + (0.06 + pingS * 0.9)
								local tokLeft = c.exp and (c.exp - nowT) or 4.0
								if tokLeft >= eta + pingS * 0.2 then
									local okSafe, minClr = _evalCrabTokenPath(hrpPos, c.pos, tokenAvoid)
									if okSafe then
										table.insert(safeList, { pos = c.pos, name = c.name, meta = meta, dist = dist, clr = minClr, eta = eta, tokLeft = tokLeft })
									else
										blockedCount += 1
									end
								end
							end
						end
					end
					if #safeList == 0 then return nil, nil end
					local bestPos, bestName, bestScore = nil, nil, -math.huge
					for _, s in ipairs(safeList) do
						local prio = s.meta.prio
						if s.name == "Token Link" then
							if blockedCount > 0 then
								prio += math.min(blockedCount * 4, 16)
							else
								prio += 4
							end
						elseif s.meta.max and s.meta.max > 0 then
							local curSt = bs[s.name] or 0
							local curLeft = bs[s.name .. "Left"] or 0
							if curSt < s.meta.max then
								prio += s.meta.needBonus
							elseif (curLeft - s.eta) <= s.meta.extSec then
								prio += math.max(8, s.meta.needBonus - 2)
							elseif (s.tokLeft - s.eta) <= math.clamp(0.6 + pingS * 1.2, 0.6, 1.2) then
								prio += 5
							else
								prio -= 2
							end
						end
						local score = (prio * 3.0 + math.min(s.clr, 12) * 0.45) / (s.dist * 0.11 + 1.0)
						if score > bestScore then
							bestScore = score
							bestPos = s.pos
							bestName = s.name
						end
					end
					return bestPos, bestName
				end
				local t129 = {
					nowait = true,
					ignoremask = true,
					ignoremats = true,
					ignoreconvert = true,
					ignoresprinklers = true,
					ignoreavoidmobs = true,
					ignorestatus = true
				}
				while v1868.Parent do
					if not RunService.Heartbeat:Wait() then
						break
					end
					if p308.cancelled or _G._AtlasStopped then
						_cleanupCrab()
						return true
					end
					if Humanoid and Humanoid.Health <= 0 then
						_cleanupCrab()
						return true
					end
					if not (v1869 and v1869.Parent) then
						break
					end
					if t3.shieldContact then
						pcall(t3.shieldContact, p308, v1868, "Coconut Crab")
					end
					local nowFight = os.clock()
					local shieldActiveNow = _isCocoShieldActive()
					if shieldActiveNow then
						if not _shieldSawActive then
							_shieldSawActive = true
							if t18 then t18._cocoShieldLastTriggerAt = os.time() end
						end
						_shieldBaitActive = false
						_shieldBaitDone = true
					else
						_shieldSawActive = false
						-- Allow re-triggering if shield cooldown expired and enough time passed since last attempt
						if _shieldBaitDone and not _isCocoShieldOnCooldown() and (nowFight - _shieldLastBaitAt) >= 5.0 then
							_shieldBaitDone = false
						end
					end
					-- Reworked Coconut Shield bait: if player is at FULL HP and shield is off cooldown, walk up to the enemy until damage/shield proc is detected, then immediately resume dodging
					local _isFullHp = Humanoid and Humanoid.MaxHealth > 0 and Humanoid.Health >= (Humanoid.MaxHealth - 0.5)
					if not _shieldBaitDone and not _shieldBaitActive and combat and combat.coconutShieldRisk and _hasCanister and not shieldActiveNow then
						if _isFullHp and not _isCocoShieldOnCooldown() and (nowFight - _shieldLastBaitAt) >= 5.0 then
							_shieldBaitActive = true
							_shieldBaitStartedAt = nowFight
							_shieldBaitStartHp = Humanoid.Health
							_G.AtlasSafeTokenActive = false
							_G.AtlasSafeTokenDir = nil
							_G.AtlasSafeTokenAt = 0
						end
					end
					local _skipAvoidForBait = false
					if _shieldBaitActive then
						local hrpPos = HumanoidRootPart and HumanoidRootPart.Position
						local tookHit = Humanoid and Humanoid.Health < (_shieldBaitStartHp - 0.1)
						local timedOut = (nowFight - _shieldBaitStartedAt) >= 6.0
						if not combat or not combat.coconutShieldRisk or not hrpPos or tookHit or shieldActiveNow or timedOut or _isCocoShieldOnCooldown() then
							if tookHit or shieldActiveNow then
								if t18 then t18._cocoShieldLastTriggerAt = os.time() end
								_shieldBaitDone = true
							end
							_shieldLastBaitAt = nowFight
							_shieldBaitActive = false
							-- Immediately fall straight through into dodging on this exact frame
						else
							local baitPos = _getCrabEnemyBaitPos(v1868, v1869, hrpPos)
							if baitPos and Humanoid and Humanoid.Parent then
								_skipAvoidForBait = true
								t6.status(nil, "Killing Coconut Crab", "Triggering Coconut Shield")
								local dx, dz = baitPos.X - hrpPos.X, baitPos.Z - hrpPos.Z
								local dist = math.sqrt(dx * dx + dz * dz)
								if dist > 0.8 then
									Humanoid:Move(Vector3.new(dx / dist, 0, dz / dist), false)
								else
									Humanoid:Move(Vector3.zero, false)
								end
							end
						end
					end
					local coconutCrab = combat.stingers and combat.stingers2 and combat.stingers2["Coconut Crab"]
					local coconutCrab2 = combat.starsaw and combat.starsaw2 and combat.starsaw2["Coconut Crab"]
					if coconutCrab or coconutCrab2 or combat.craboil then
						u140({
							Skip = true,
							Stingers = coconutCrab,
							StarSaw = coconutCrab2,
							Oil = combat.craboil
						})
					end
					if not _skipAvoidForBait then
						local avoid = {
							[v1869] = 40
						}
						local tokenAvoid = {
							[v1869] = 42
						}
						for k in t18.crabcoconut do
							avoid[k] = 24
							if typeof(k) == "Vector3" then
								tokenAvoid[k] = 26
							end
						end
						if t18 and t18.crabcocodisk then
							for disk in t18.crabcocodisk do
								if typeof(disk) == "Instance" and disk.Parent and disk:IsA("BasePart") then
									local dMax = math.max(disk.Size.X, disk.Size.Z)
									if disk:IsA("Part") and disk.Shape == Enum.PartType.Cylinder then
										dMax = math.max(disk.Size.X, disk.Size.Y, disk.Size.Z)
									end
									local dRad = math.max(20, dMax * 0.5)
									tokenAvoid[disk.Position] = dRad + 3
								else
									t18.crabcocodisk[disk] = nil
								end
							end
						end
						if _clawCache then
							for _, cp in ipairs(_clawCache) do
								if cp and cp.Parent then
									tokenAvoid[cp.Position] = 19
								end
							end
						end
						for i_ = 1, 5 do
							local xp1 = v1869.Position + Vector3.new(30 * i_, 0, 0)
							local xp2 = v1869.Position + Vector3.new(30 * -i_, 0, 0)
							avoid[xp1] = 30
							avoid[xp2] = 30
							tokenAvoid[xp1] = 32
							tokenAvoid[xp2] = 32
						end
						if not u1872 then
							for i_ = 1, 4 do
								local zp1 = v1869.Position + Vector3.new(0, 0, 40 * i_)
								local zp2 = v1869.Position + Vector3.new(0, 0, 40 * -i_)
								avoid[zp1] = 40
								avoid[zp2] = 40
								tokenAvoid[zp1] = 42
								tokenAvoid[zp2] = 42
							end
						end
						-- Priority order (STRICTLY below dodge priority):
						-- 1) P3 (Special) loot ONLY during combat (never distract on P1/P2 drops)
						-- 2) Safe combat tokens
						-- 3) Safe Flames / Dark Scythe extension (only when guaranteed clear of all hazards)
						local hrpNow = HumanoidRootPart and HumanoidRootPart.Position
						local dodgeActiveNow = (_G._AtlasCrabDodgeActive and (nowFight - (_G._AtlasCrabDodgeAt or 0) < 0.22))
							or (_G.AtlasSmartDodgeActive and (nowFight - (_G.AtlasSmartDodgeAt or 0) < 0.16))
						local function _isSafeCrabPt(pt)
							if not pt then return false end
							for ak, ar in tokenAvoid do
								local ap = (typeof(ak) == "Vector3") and ak or ((typeof(ak) == "Instance" and ak.Parent and ak:IsA("BasePart")) and ak.Position or nil)
								if ap then
									local dx, dz = pt.X - ap.X, pt.Z - ap.Z
									if (dx * dx + dz * dz) <= ((ar + 1.5) * (ar + 1.5)) then
										return false
									end
								end
							end
							return true
						end
						local safeMovePos, safeMoveLabel = nil, nil
						if hrpNow and not dodgeActiveNow and Humanoid and Humanoid.Health > 0 then
							if _G._AtlasPickSafeP3Loot then
								local p3Pos = _G._AtlasPickSafeP3Loot(hrpNow, 54, "Coconut Field", _isSafeCrabPt, 14)
								if p3Pos then
									safeMovePos = p3Pos
									safeMoveLabel = "P3 Loot"
								end
							end
							if not safeMovePos then
								local tokPos, tokNm = _pickSafeCrabCombatToken(hrpNow, nowFight, tokenAvoid)
								if tokPos then
									safeMovePos = tokPos
									safeMoveLabel = tokNm and ("Token: " .. tokNm) or nil
								end
							end
							if not safeMovePos and _G._AtlasFindSafeCombatFlame then
								local flPos, hasScythe = _G._AtlasFindSafeCombatFlame(hrpNow, 42, "Coconut Field", _isSafeCrabPt)
								if flPos then
									safeMovePos = flPos
									safeMoveLabel = hasScythe and "Flame (Scythe)" or "Flame Buff"
								end
							end
						end
						if safeMovePos and Humanoid and Humanoid.Parent then
							local dxT, dzT = safeMovePos.X - hrpNow.X, safeMovePos.Z - hrpNow.Z
							local distT = math.sqrt(dxT * dxT + dzT * dzT)
							if distT > 0.6 then
								local tokDir = Vector3.new(dxT / distT, 0, dzT / distT)
								Humanoid:Move(tokDir, false)
								_G.AtlasSafeTokenActive = true
								_G.AtlasSafeTokenDir = tokDir
								_G.AtlasSafeTokenAt = nowFight
								if safeMoveLabel then
									t6.status(nil, "Killing Coconut Crab", safeMoveLabel)
								end
							end
						else
							_G.AtlasSafeTokenActive = false
							_G.AtlasSafeTokenDir = nil
							_G.AtlasSafeTokenAt = 0
							t129.avoid = avoid
							v143("crab", t129)
						end
					end
				end
				_cleanupCrab()
				if p308.cancelled or _G._AtlasStopped then
					return true
				end
				table.clear(p308)
				local now2 = os.clock()
				t1.task1.priority = 0
				local t130 = {
					loot = true,
					loot2 = true,
					ignoreprio = true,
					ignoreflower = true,
					ignoremask = true,
					ignoremats = true,
					ignoreconvert = true,
					ignorestatus = true
				}
				while true do
					if not (os.clock() - now2 < 40) then
						break
					end
					if not RunService.Heartbeat:Wait() then
						return true
					end
					if Humanoid.Health == 0 then
						p308.cancelled = nil
						continue
					end
					if p308.cancelled or _G._AtlasStopped then
						break
					end
					v143("crab", t130)
				end
				-- Respawn timer reset: wait for own crab model to disappear, then step outside & re-enter the Coconut Field boundary
				if not p308.cancelled and not _G._AtlasStopped then
					local waitGone = os.clock()
					while not p308.cancelled and not _G._AtlasStopped and v1868 and v1868.Parent and (os.clock() - waitGone) < 10 do
						RunService.Heartbeat:Wait()
					end
					local stAfter = u60(ClientStatCache.Get)
					local lastCrabT = stAfter and stAfter.MonsterTimes and stAfter.MonsterTimes.CoconutCrab
					local needBoundaryReset = (not lastCrabT) or ((os.time() - lastCrabT) > 60)
					if needBoundaryReset and Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent then
						t6.status(nil, "Coconut Crab", "Resetting 2h spawn zone")
						local cMinX, cMaxX, cMinZ, cMaxZ, cCenter = _getFieldBounds("Coconut Field", -310, -210, 420, 505, 0)
						local exitPt = Vector3.new(cCenter.X, HumanoidRootPart.Position.Y, cMinZ - 14)
						local entryPt = Vector3.new(cCenter.X, HumanoidRootPart.Position.Y, cMinZ + 12)
						local mvStart = os.clock()
						while not p308.cancelled and not _G._AtlasStopped and (os.clock() - mvStart) < 4.5 do
							local p = HumanoidRootPart.Position
							local dx, dz = exitPt.X - p.X, exitPt.Z - p.Z
							local d = math.sqrt(dx * dx + dz * dz)
							if d <= 3 or p.Z <= (cMinZ - 6) then break end
							Humanoid:Move(Vector3.new(dx / d, 0, dz / d), false)
							RunService.PreRender:Wait()
						end
						task.wait(0.35)
						mvStart = os.clock()
						while not p308.cancelled and not _G._AtlasStopped and (os.clock() - mvStart) < 4.5 do
							local p = HumanoidRootPart.Position
							local dx, dz = entryPt.X - p.X, entryPt.Z - p.Z
							local d = math.sqrt(dx * dx + dz * dz)
							if d <= 3 or (p.Z >= (cMinZ + 4) and v67(p) == "Coconut Field") then break end
							Humanoid:Move(Vector3.new(dx / d, 0, dz / d), false)
							RunService.PreRender:Wait()
						end
						Humanoid:Move(Vector3.zero, false)
					end
				end
				return true
			end
			do
				t3.crab = function()
					u1849 = nil
					t1:Cancel("crab", t12.combat.crab, t1.task1, "cancelled", true)
				end
