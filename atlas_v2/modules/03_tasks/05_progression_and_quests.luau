-- [AtlasV2 Module] 03_tasks/05_progression_and_quests.luau
-- Domain: tasks | Orig Lines: 33193-38769 | Planters, Quests, Progression, Hidden Stickers, Ant Challenge, Toys, Shop, Condenser, Stacker, Wind Shrine, RBC Start
					t1:Add("planters", function(p380)
						if p380.nointerrupt then
							if not t12.toys.intwhitelist or not t12.toys.intwhitelist.Planters then
								return
							end
						end
						if u2299 and os.clock() < u2299 then
							return
						end
						-- Prefer harvesting planters right after Hive Balloon conversion finishes (avoid interrupting active conversion)
						if t12.planters.afterBalloon ~= false and u60(ClientStatCache.Get, nil, "HiveBalloon") then
							local sinceDone = os.clock() - (t18._lastBalloonConvertAt or 0)
							if Value2 and Value2.Phase and Value2.Phase.Value ~= "Idle" and sinceDone > 45 then
								t18._planterWaitBalloon = true
								return
							end
						end
						u2299 = nil
						local v2562 = debug.getupvalue(CheckForNearbyHarvestablePlanters, 1)
						t18._harvestingPlanter = true
						local _okPL, _resPL = pcall(v2345, p380, v2562)
						t18._harvestingPlanter = nil
						if _okPL and _resPL then
							t18._planterWaitBalloon = nil
							t18._planterLootUntil = os.clock() + 5.0
							if _G._AtlasScanRareLoot and HumanoidRootPart then
								task.wait(0.2)
								_G._AtlasScanRareLoot(HumanoidRootPart.Position, 100)
							end
							return true
						end
					end, nil, "planters", {"passive"})
				end
			end
			local function v2563(p381, p382, p383)
				local v2564, v2565 = u60(t11.NPCs.GetNextEventPhase, p381, p383)
				local v2566 = p382.Events[v2564]
				if v2566 and (v2566.Type == "Single Quest" and (v2565 == "Start" or v2565 == "Finish") or v2566.Type == "Repeat Quest" and (v2565 == "Start" or v2565 == "Finish")) then
					local v2567 = t11.QuestTypes[v2566.Quest]
					return v2567 and (v2567.DisplayName or v2567.Name), v2565
				end
				local v2568, v2569 = u60(t11.NPCs.ResolveOverrideEvent, p381)
				if not v2568 or v2568.Type ~= "Single Quest" or v2569 ~= "Start" and v2569 ~= "Finish" then
					return
				end
				local v2570 = t11.QuestTypes[v2568.Quest]
				return v2570 and (v2570.DisplayName or v2570.Name), v2569
			end
			local function v2571(p384, p385, p386)
				local v2572 = t11.NPCTypes[p386]
				local v2573, v2574 = v2563(p386, v2572, p385)
				if not v2574 then
					return
				end
				local Model = v2572.Model
				local Position2 = Model.Platform.Position
				if v2573 then
					t6.status(nil, "Auto Quest:", v2574 == "Start" and "Starting" or "Claiming", v2573, "from", p386)
				else
					t6.status(nil, "Auto Quest: Claiming", p386)
				end
				if not v133(p384, Position2, p386) then
					return true
				end
				u60(t11.NPCsButton, LocalPlayer, Model)
				local now2 = os.clock()
				local Dialog = t24.Dialog
				while not p384.cancelled and not Dialog.Visible and os.clock()- now2 < 2 do
					RunService.Heartbeat:Wait()
				end
				if not p384.cancelled and not Dialog.Visible then
					t6.error("Failed to open", p386, "dialog")
					return
				end
				wait(0.2)
				return true
			end
			t1:Add("claimquests", function(p387)
				if p387.nointerrupt and (not t12.toys.intwhitelist or not t12.toys.intwhitelist.Quests) then
					return
				end
				local claimAll = t12.autoquest.claimall == true
				local claimMap = t12.autoquest.claim
				local hasMap = type(claimMap) == "table" and next(claimMap) ~= nil
				if not claimAll and not hasMap then
					return
				end
				local claimList = {}
				if t12.autoquest.onlyBeeBear == true then
					if Value3 then
						table.insert(claimList, "Bee Bear")
					end
				elseif claimAll then
					if Value3 then
						table.insert(claimList, "Bee Bear")
					end
					for _, npcName in ipairs({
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
						}) do
						table.insert(claimList, npcName)
					end
					if type(claimMap) == "table" then
						for k in claimMap do
							if k ~= "Honey Bee" and not table.find(claimList, k) then
								table.insert(claimList, k)
							end
						end
					end
				else
					for k in claimMap do
						table.insert(claimList, k)
					end
				end
				local v2579 = u60(ClientStatCache.Get)
				for _, k in ipairs(claimList) do
					if k == "Honey Bee" then continue end
					if k ~= "Bee Bear" then
						if (k == "Brown Bear" or k == "Black Bear" or k == "Mother Bear" or k == "Spirit Bear" and u108 >= 35 or k == "Onett" and u108 >= 30 or k == "Polar Bear" and u108 >= 15 or k == "Dapper Bear" and u108 >= 10 and t2.gates.DapperShop or k == "Riley Bee" and u108 >= 15 and t2.gates.RedHQ or k == "Bucko Bee" and t2.gates.BlueHQ or k == "Science Bear" and u108 >= 10 or k == "Panda Bear" and u108 >= 5) and v2571(p387, v2579, k) then
							return true
						end
						continue
					end
					if not t30.beebear then
						for k2, npcType in t11.NPCTypes do
							if npcType.DisplayName == "Bee Bear" and npcType.Alert then
								t30.beebear = k2
								break
							end
						end
					end
					if t30.beebear then
						if v2571(p387, v2579, t30.beebear) then
							return true
						end
						continue
					end
					if not claimAll and type(claimMap) == "table" and claimMap[k] then
						claimMap[k] = nil
						t5.SetDropdown(t8.quests.claim, claimMap)
					end
				end
			end, nil, "claimquests", {"passive"})
			t21 = {
				default = {
					{
						eggs_whitelist = {
							"Silver",
							"GiftedSilver"
						},
						required_bees = 0,
						blocking = false
					},
					{
						code = {
							"38217",
							"BeesBuzz123",
							"BopMaster",
							"Connoisseur",
							"Crawlers",
							"Nectar",
							"Roof",
							"Wax"
						},
						group = false,
						required_bees = 0,
						blocking = false
					},
					{
						code = "777",
						group = true,
						required_bees = 0,
						blocking = false
					},
					{
						code = "ClubBean",
						group = true,
						required_bees = 15,
						blocking = false
					},
					{
						present = {
							"Black Bear",
							"Robo Bear",
							"Bucko Bee",
							"Science Bear",
							"Spirit Bear"
						},
						required_bees = 0,
						blocking = false
					},
					{
						config = "farming.field1",
						data = "Dandelion Field",
						required_bees = 0,
						blocking = false
					},
					{
						config = "farming.field1",
						data = "Bamboo Field",
						required_bees = 5,
						blocking = false
					},
					{
						config = "farming.field1",
						data = "Pineapple Patch",
						required_bees = 10,
						blocking = false
					},
					{
						required_bees = 15,
						blocking = false,
						group = {
							{
								config = "farming.field1",
								data = "Pine Tree Forest",
								required_bees = 15,
								blocking = true
							},
							{
								event_bee = {
									"Tabby",
									"Cobalt",
									"Festive"
								},
								required_bees = 0,
								blocking = true
							},
							{
								discover_bees = 40,
								required_bees = 0,
								blocking = true
							},
							{
								target_hive = {
									"Tadpole",
									"Tadpole",
									"Tadpole",
									"Tadpole",
									"Buyoant",
									"Buyoant",
									"Buyoant",
									"Buyoant"
								},
								required_bees = 0,
								blocking = true
							}
						}
					},
					{
						bee_target = 50,
						required_bees = 0,
						blocking = false
					},
					{
						craft = true,
						blender_tickets = false,
						required_bees = 0,
						blocking = false,
						purchase = {
							"Backpack",
							"Magnet",
							"Canister",
							"Vacuum",
							"Belt Pocket",
							"Basic Boots",
							"Compressor",
							"Super-Scooper",
							"Helmet",
							"Port-O-Hive",
							"Electro-Magnet",
							"Honey Dipper",
							"Propeller Hat",
							"Looker Guard",
							"Brave Guard",
							"Hiking Boots",
							"Belt Bag",
							"Bubble Wand",
							"Basic Sprinkler",
							"PlasticPlanter",
							"Beekeeper's Mask",
							"Beekeeper's Boots",
							"Mondo Belt Bag",
							"Blue Port-O-Hive",
							"Silver Soakers",
							"Elite Blue Guard",
							"Elite Red Guard",
							"CandyPlanter",
							"Glider",
							"Porcelain Dipper",
							"Porcelain Port-O-Hive",
							"Blue ClayPlanter",
							"Red ClayPlanter",
							"Bubble Mask",
							"Cobalt Guard",
							"Golden Gushers",
							"TackyPlanter",
							"Diamond Mask",
							"Crimson Guard",
							"Diamond Drenchers",
							"Coconut Canister",
							"PesticidePlanter",
							"Coconut Clogs",
							"The Supreme Saturator",
							"Tide Popper",
							"HydroponicPlanter",
							"PetalPlanter",
							"Heat-TreatedPlanter",
							"Gummy Boots",
							"Coconut Belt",
							"PlentyPlanter"
						}
					},
					{
						craft = true,
						blender_tickets = false,
						purchase = "Petal Belt",
						required_bees = 35,
						blocking = true
					},
					{
						craft = true,
						blender_tickets = false,
						purchase = "Petal Wand",
						required_bees = 35,
						blocking = false
					}
				},
				event = {
					Cobalt = true,
					Crimson = true,
					Festive = true,
					Gummy = true,
					Photon = true,
					Puppy = true,
					Tabby = true,
					Vicious = true
				},
				items = {
					Container = {
						"Pouch",
						"Jar",
						"Backpack",
						"Canister",
						"Mega-Jug",
						"Compressor",
						"Elite Barrel",
						"Port-O-Hive",
						"Blue Port-O-Hive",
						"Red Port-O-Hive",
						"Porcelain Port-O-Hive",
						"Coconut Canister"
					},
					Hat = {
						"Helmet",
						"Propeller Hat",
						"Beekeeper's Mask",
						"Honey Mask",
						"Fire Mask",
						"Bubble Mask",
						"Gummy Mask",
						"Demon Mask",
						"Diamond Mask"
					},
					["Left Shoulder"] = {
						"Bomber Guard",
						"Looker Guard",
						"Red Guard",
						"Elite Red Guard",
						"Riley Guard",
						"Crimson Guard"
					},
					["Right Shoulder"] = {
						"Brave Guard",
						"Hasty Guard",
						"Blue Guard",
						"Elite Blue Guard",
						"Bucko Guard",
						"Cobalt Guard"
					},
					Boots = {
						"Basic Boots",
						"Hiking Boots",
						"Beekeeper's Boots",
						"Coconut Clogs",
						"Gummy Boots"
					},
					Belt = {
						"Belt Pocket",
						"Belt Bag",
						"Mondo Belt Bag",
						"Honeycomb Belt",
						"Petal Belt",
						"Coconut Belt"
					},
					tools = {
						"Scooper",
						"Rake",
						"Clippers",
						"Magnet",
						"Vacuum",
						"Super-Scooper",
						"Pulsar",
						"Electro-Magnet",
						"Scissors",
						"Honey Dipper",
						"Bubble Wand",
						"Scythe",
						"Sticker-Seeker",
						"Golden Rake",
						"Spark Staff",
						"Porcelain Dipper",
						"Petal Wand",
						"Tide Popper",
						"Dark Scythe",
						"Gummyballer"
					},
					sprinklers = {
						"Basic Sprinkler",
						"Silver Soakers",
						"Golden Gushers",
						"Diamond Drenchers",
						"The Supreme Saturator"
					},
					gliders = {
						"Parachute",
						"Glider"
					},
					planters = {
						"PlasticPlanter",
						"CandyPlanter",
						"TackyPlanter",
						"PesticidePlanter",
						"Blue ClayPlanter",
						"Red ClayPlanter",
						"Heat-TreatedPlanter",
						"HydroponicPlanter",
						"PetalPlanter",
						"PlentyPlanter"
					}
				},
				menuwhitelist = {
					farming = {
						field1 = false,
						field2 = false,
						field3 = false,
						fieldinterval = true,
						autofarm = true,
						sprinklers = true,
						autodig = true
					}
				}
			}
			local nextwake
			t3.progression = function()
				nextwake = nil
				t1:Cancel("progression", t12.toys.prog, t1.task1, "cancelled", true)
			end
			local _calcMissingProgText
			local _progPlanterAliases = {
				["Plastic Planter"] = "PlasticPlanter",
				["Candy Planter"] = "CandyPlanter",
				["Tacky Planter"] = "TackyPlanter",
				["Pesticide Planter"] = "PesticidePlanter",
				["Blue Clay Planter"] = "Blue ClayPlanter",
				["Red Clay Planter"] = "Red ClayPlanter",
				["Heat-Treated Planter"] = "Heat-TreatedPlanter",
				["Hydroponic Planter"] = "HydroponicPlanter",
				["Petal Planter"] = "PetalPlanter",
				["Planter Of Plenty"] = "PlentyPlanter",
				["Planter of Plenty"] = "PlentyPlanter",
			}
			local function _resolveProgPkg(itemName)
				if type(itemName) ~= "string" or itemName == "" then return nil end
				local alias = _progPlanterAliases[itemName]
				local norm = alias or itemName
				local noSpace = norm:gsub("[%s]", "")
				if t21 and type(t21.items) == "table" then
					for grp, arr in pairs(t21.items) do
						if type(arr) == "table" then
							for _, entry in ipairs(arr) do
								if entry == itemName or entry == norm or entry == noSpace then
									local cat
									if grp == "tools" then cat = "Collector"
									elseif grp == "sprinklers" then cat = "Sprinkler"
									elseif grp == "gliders" then cat = "Parachute"
									elseif grp == "planters" then cat = "Eggs"
									else cat = "Accessory" end
									local pkg = {Type = entry, Category = cat}
									if grp == "planters" then pkg.Amount = 1 end
									return pkg
								end
							end
						end
					end
				end
				if alias then
					return {Type = alias, Category = "Eggs", Amount = 1}
				end
				return nil
			end
			local _lastProgReqsSig = nil
			_G._AtlasRefreshProgReqs = function(forceWake)
				if forceWake then
					nextwake = nil
				end
				local okR = pcall(function()
					local toysUI = t8 and t8.toys
					if not (toysUI and toysUI.nextitem and toysUI.itemcosts) then return end
					local st = u60(ClientStatCache.Get)
					local list = t12 and t12.options and t12.options.progBranches
					local firstName
					if type(list) == "table" then
						for _, sg in ipairs(list) do
							local nm = (type(sg) == "table") and (sg.a or sg.name) or sg
							if type(nm) == "string" and nm ~= "" then
								firstName = nm
								break
							end
						end
					end
					if not firstName then
						if _lastProgReqsSig ~= "__none__" then
							_lastProgReqsSig = "__none__"
							_G._AtlasLastProgCost = nil
							toysUI.nextitem.Text = "Next item: ?"
							toysUI.itemcosts.Text = "Requirements: ?"
							if toysUI.itemmissing then toysUI.itemmissing.Text = "Missing: ?" end
							if _G._AtlasRefreshProgSubTree then pcall(_G._AtlasRefreshProgSubTree) end
							if toysUI.progfolder and t5.RefreshFolder then t5.RefreshFolder(toysUI.progfolder) end
						end
						return
					end
					local pkg = _resolveProgPkg(firstName)
					local cost = nil
					if pkg then
						local okC, c = pcall(u60, t11.ItemPackages.GetCost, pkg, st)
						if okC and type(c) == "table" then
							cost = c
						end
					end
					if not cost then
						local cleanNm = firstName:gsub("[%s'%-]", "")
						for _, cat in ipairs({"Collector", "Accessory", "Sprinkler", "Parachute", "Eggs"}) do
							local cand = {Type = (cat == "Eggs" and (_progPlanterAliases[firstName] or cleanNm) or firstName), Category = cat, Amount = (cat == "Eggs" and 1 or nil)}
							local okC, c = pcall(u60, t11.ItemPackages.GetCost, cand, st)
							if okC and type(c) == "table" and ((c.Category and c.Amount) or (type(c[1]) == "table" and c[1].Category)) then
								pkg = cand
								cost = c
								break
							end
						end
					end
					local rawList = (type(cost) == "table" and not cost[1] and cost.Category and {cost}) or (type(cost) == "table" and cost) or {}
					local listCost = {}
					for _, cv in ipairs(rawList) do
						if type(cv) == "table" and cv.Category ~= nil and (tonumber(cv.Amount) or 0) > 0 then
							table.insert(listCost, cv)
						end
					end
					if #listCost == 0 then
						-- Keep existing valid data if a transient lookup returns empty for the same item
						if _G._AtlasLastProgCost and _G._AtlasLastProgCost.itemName == firstName and type(_G._AtlasLastProgCost.list) == "table" and #_G._AtlasLastProgCost.list > 0 then
							return
						end
						local sigEmpty = firstName .. "|__empty__"
						if _lastProgReqsSig ~= sigEmpty then
							_lastProgReqsSig = sigEmpty
							_G._AtlasLastProgCost = nil
							toysUI.nextitem.Text = "Next item: " .. tostring(firstName)
							toysUI.itemcosts.Text = "Requirements: ?"
							if toysUI.itemmissing then toysUI.itemmissing.Text = "Missing: ?" end
							if _G._AtlasRefreshProgSubTree then pcall(_G._AtlasRefreshProgSubTree) end
							if toysUI.progfolder and t5.RefreshFolder then t5.RefreshFolder(toysUI.progfolder) end
						end
						return
					end
					local honey = (LocalPlayer and LocalPlayer:FindFirstChild("CoreStats") and LocalPlayer.CoreStats:FindFirstChild("Honey") and LocalPlayer.CoreStats.Honey.Value) or 0
					local eggs = (st and st.Eggs) or {}
					local bMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(st) or nil
					local reqLines, missLines = {}, {}
					_G._AtlasLastProgCost = {itemName = firstName, list = listCost, stats = st}
					for _, cv in ipairs(listCost) do
						local need = tonumber(cv.Amount) or 0
						if cv.Category == "Honey" then
							local short = math.max(0, need - honey)
							if short > 0 then
								table.insert(reqLines, "<font color=\"#ff6040\">" .. v48(need) .. " Honey</font>")
								table.insert(missLines, "<font color=\"#ff6040\">" .. v48(short) .. " Honey</font>")
							else
								table.insert(reqLines, "<font color=\"#5aff5a\">" .. v48(need) .. " Honey</font>")
								table.insert(missLines, "<font color=\"#5aff5a\">✓</font>")
							end
						else
							local dName = (t11.EggTypes and t11.EggTypes[cv.Type] and t11.EggTypes[cv.Type].DisplayName) or tostring(cv.Type)
							local have = tonumber(eggs[cv.Type]) or 0
							local bInfo = bMap and bMap[cv.Type]
							local inBlender = (bInfo and tonumber(bInfo.total)) or 0
							local effHave = have + inBlender
							local short = math.max(0, need - have)
							local effShort = math.max(0, need - effHave)
							if u60(t11.ItemPackages.PlayerHas, cv, st) or short <= 0 then
								table.insert(reqLines, "<font color=\"#5aff5a\">" .. v48(need) .. "x " .. dName .. "</font>")
								table.insert(missLines, "<font color=\"#5aff5a\">✓</font>")
							elseif inBlender > 0 then
								table.insert(reqLines, "<font color=\"#f6ce5c\">⏳ " .. v48(effHave) .. "/" .. v48(need) .. " " .. dName .. "</font>")
								if effShort <= 0 then
									local etaTxt = ""
									if bInfo and bInfo.isCrafting and bInfo.left and bInfo.left > 0 then
										local s = math.floor(bInfo.left)
										etaTxt = string.format(" %d:%02d", s // 60, s % 60)
									end
									table.insert(missLines, "<font color=\"#f6ce5c\">⏳" .. etaTxt .. " готовится</font>")
								else
									table.insert(missLines, "<font color=\"#f6ce5c\">⏳ " .. v48(effShort) .. "x " .. dName .. "</font>")
								end
							else
								table.insert(reqLines, "<font color=\"#ff6040\">" .. v48(need) .. "x " .. dName .. "</font>")
								table.insert(missLines, "<font color=\"#ff6040\">" .. v48(short) .. "x " .. dName .. "</font>")
							end
						end
					end
					local nextTxt = "Next item: " .. tostring(firstName)
					local reqTxt = "Requirements:\n" .. table.concat(reqLines, "\n")
					local missTxt = "Missing:\n" .. table.concat(missLines, "\n")
					local newSig = nextTxt .. "\n||" .. reqTxt .. "\n||" .. missTxt
					if newSig ~= _lastProgReqsSig then
						_lastProgReqsSig = newSig
						toysUI.nextitem.Text = nextTxt
						toysUI.itemcosts.Text = reqTxt
						if toysUI.itemmissing then
							toysUI.itemmissing.Text = missTxt
						end
						if _G._AtlasRefreshProgSubTree then pcall(_G._AtlasRefreshProgSubTree) end
						if toysUI.progfolder and t5.RefreshFolder then t5.RefreshFolder(toysUI.progfolder) end
					end
				end)
				return okR
			end
			local function v2583(p388, p389)
				if p388 == "BasicShop" then
					return true
				end
				if p388 == "ProShop" then
					return u108 >= 10
				end
				if p388 == "DiamondMaskShop" then
					return u108 >= 15
				end
				if p388 == "Mountaintop" then
					return u108 >= 25
				end
				if p388 == "Petal Shop" then
					return u108 >= 35
				end
				if p388 == "BlueHQ" then
					return t2.gates.BlueHQ
				end
				if p388 == "RedHQ" then
					return u108 >= 15 and t2.gates.RedHQ
				end
				if p388 == "GummyBearShop" then
					local Badges = u108 >= 15 and p389.Badges
					if Badges then
						Badges =(p389.Badges.Goo or 0) >= 2
					end
					return Badges
				end
				if p388 == "LavaShop" then
					return false
				end
				if p388 == "CoconutShop" then
					return not v137("CoconutCrab")
				end
				if p388 == "DapperPlanterShop" then
					return t2.gates.DapperShop
				end
				if p388 == "BadgeBearersGuild" then
					return u108 >= 15 and not t2.gates.BadgeGuild
				end
				if p388 == "MasterRoomShop" then
					return u108 >= 15 and not t2.gates.AceRoom
				end
			end
			do
				local function v2585(p390, p391, p392, p393, p394, p395, p396)
					if p391.required_bees and u108 < p391.required_bees then
						return p391.blocking
					end
					if p391.config then
						if type_(p391.config) == "string" then
							p395[p391.config] = p391.data
						end
					elseif p391.code then
						local ipairs_ = ipairs
						local code = type_(p391.code) == "table" and p391.code or {p391.code}
						for _, v in ipairs_(code) do
							if p390.cancelled then
								return "restart"
							end
							if v ~= "777" and type_(v) == "string" then
								if p392.Codes then
									local v2590, v2591, v2592 = ipairs(p392.Codes)
									for _, v2 in v2590, v2591, v2592 do
										if string.lower(v2) == string.lower(v) then
											return
										end
									end
								end
								if p391.group and not t2.group then
									t2.group = LocalPlayer:IsInGroup(3982592)
								end
								if p391.group and not t2.group then
									if p391.blocking then
										return true
									end
									continue
								end
								t6.status(nil, "Redeeming code:", v)
								Events.PromoCodeEvent:FireServer(v)
								wait(0.5)
								p392.Codes = u60(ClientStatCache.Update, nil, "Codes")
							end
						end
					elseif p391.event_bee then
						local ipairs_ = ipairs
						local event_bee = type_(p391.event_bee) == "table" and p391.event_bee
						event_bee = event_bee or {p391.event_bee}
						local exitTo
						local v2598
						for _, v in ipairs_(event_bee) do
							if p390.cancelled then
								exitTo = 1
								break
							end
							if not p392.Totals.Purchases.Eggs[v .. "Bee"] then
								if not p392.Totals.EggsReceived[v .. "Bee"] and t21.event[v] then
									local Stinger, v2602, v2603, v2604, v2605, v2606, v2607, v2608, v2609, exitTo2, v2611, v2612
									if v == "Gummy" then
										if (p392.Eggs.Gumdrops or 0) >= 2500 then
											v2602 = v .. " Bee Claimer"
											v2603 = workspace.Toys[v2602]
											v2604, v2605 = u60(t11.ToysText, LocalPlayer, v2603)
											if not v2604 or v2605 == "Red" then
												exitTo = 2
												break
											end
											t6.status(nil, "Claiming", v, "Bee")
											if not v133(p390, v2603.Platform.Position, v2602) then
												exitTo = 3
												break
											end
											v2606, v2607 = u60(t11.ToysText, LocalPlayer, v2603)
											v2608 = v2606
											v2609 = v2607
											if not v2608 or v2609 == "Red" then
												exitTo = 4
												break
											end
											u60(t11.Toys, LocalPlayer, v2603)
											os.clock()
											exitTo2 = nil
											while v2608 and v2609 ~= "Red" do
												if p390.cancelled then
													exitTo2 = 1
													break
												end
												v2611, v2612 = u60(ButtonText, LocalPlayer, v2603)
												v2608 = v2611
												v2609 = v2612
												RunService.Heartbeat:Wait()
											end
											if exitTo2 == 1 then
												exitTo = 5
												break
											end
										elseif v == "Vicious" then
											Stinger = p392.Eggs.Stinger or 0
											if Stinger >= 250 then
												v2602 = v .. " Bee Claimer"
												v2603 = workspace.Toys[v2602]
												v2604, v2605 = u60(t11.ToysText, LocalPlayer, v2603)
												if not v2604 or v2605 == "Red" then
													exitTo = 2
													break
												end
												t6.status(nil, "Claiming", v, "Bee")
												if not v133(p390, v2603.Platform.Position, v2602) then
													exitTo = 3
													break
												end
												v2606, v2607 = u60(t11.ToysText, LocalPlayer, v2603)
												v2608 = v2606
												v2609 = v2607
												if not v2608 or v2609 == "Red" then
													exitTo = 4
													break
												end
												u60(t11.Toys, LocalPlayer, v2603)
												os.clock()
												exitTo2 = nil
												while v2608 and v2609 ~= "Red" do
													if p390.cancelled then
														exitTo2 = 1
														break
													end
													v2611, v2612 = u60(ButtonText, LocalPlayer, v2603)
													v2608 = v2611
													v2609 = v2612
													RunService.Heartbeat:Wait()
												end
												if exitTo2 == 1 then
													exitTo = 5
													break
												end
											elseif v ~= "Gummy" and v ~= "Vicious" then
												v2598 = v
												exitTo = 6
												break
											end
										elseif v ~= "Gummy" and v ~= "Vicious" then
											v2598 = v
											exitTo = 6
											break
										end
									elseif v == "Vicious" then
										Stinger = p392.Eggs.Stinger or 0
										if Stinger >= 250 then
											v2602 = v .. " Bee Claimer"
											v2603 = workspace.Toys[v2602]
											v2604, v2605 = u60(t11.ToysText, LocalPlayer, v2603)
											if not v2604 or v2605 == "Red" then
												exitTo = 2
												break
											end
											t6.status(nil, "Claiming", v, "Bee")
											if not v133(p390, v2603.Platform.Position, v2602) then
												exitTo = 3
												break
											end
											v2606, v2607 = u60(t11.ToysText, LocalPlayer, v2603)
											v2608 = v2606
											v2609 = v2607
											if not v2608 or v2609 == "Red" then
												exitTo = 4
												break
											end
											u60(t11.Toys, LocalPlayer, v2603)
											os.clock()
											exitTo2 = nil
											while v2608 and v2609 ~= "Red" do
												if p390.cancelled then
													exitTo2 = 1
													break
												end
												v2611, v2612 = u60(ButtonText, LocalPlayer, v2603)
												v2608 = v2611
												v2609 = v2612
												RunService.Heartbeat:Wait()
											end
											if exitTo2 == 1 then
												exitTo = 5
												break
											end
										elseif v ~= "Gummy" and v ~= "Vicious" then
											v2598 = v
											exitTo = 6
											break
										end
									elseif v ~= "Gummy" and v ~= "Vicious" then
										v2598 = v
										exitTo = 6
										break
									end
								end
							end
						end
						if exitTo == 1 then
							return "restart"
						end
						if exitTo == 2 then
							if p391.blocking then
								return true
							end
						else
							if exitTo == 3 then
								return "restart"
							end
							if exitTo == 4 then
								return "restart"
							end
							if exitTo == 5 then
								return "restart"
							end
							if exitTo == 6 then
								local t164 = {
									Category = "Eggs",
									Type = v2598 .. "Bee",
									Amount = 1
								}
								if t11:CanPurchase(t164, p392) then
									t6.status(nil, "Buying", v2598, "Bee Egg")
									if not v133(p390, t27.EventShop, "Event Egg Shop") then
										return "restart"
									end
									wait(0.25)
									if Events.ItemPackageEvent:InvokeServer("Purchase", t164) then
										wait(0.25)
										u60(ClientStatCache.Update)
										return "restart"
									end
									t6.error("Failed to buy", v2598, "Bee Egg")
									return true
								end
								if p391.blocking then
									return true
								end
							end
						end
					elseif not p391.present and p391.purchase then
						if next(p394) then
							return
						end
						if u108 >= 15 and p392.Badges then
							local Goo = p392.Badges.Goo or 0
						end
						if u108 >= 15 then
						end
						if u108 >= 15 then
						end
						if u108 >= 10 then
						end
						if u108 >= 15 then
						end
						local ipairs_ = ipairs
						local purchase = type_(p391.purchase) == "table" and p391.purchase or {p391.purchase}
						local exitTo3
						local v2618, t165, t166, t166Miss, nextItem
						for _, v in ipairs_(purchase) do
							local v2624
							local s10
							local v2626
							local v2627
							local v2628, v2629, v2630 = pairs(t21.items)
							local v2631 = geniter(v2628, v2629, v2630)
							repeat
								local v2632 = table.pack(v2631())
								if not v2632[1] then
									break
								end
								local v2633 = v2632[2]
								local v2634 = v2632[3]
								for i_, v2 in ipairs(v2634) do
									if v2 == v then
										if v2633 == "tools" then
											s10 = "Collector"
										elseif v2633 == "sprinklers" then
											s10 = "Sprinkler"
										elseif v2633 == "gliders" then
											s10 = "Parachute"
										elseif v2633 == "planters" then
											s10 = "Eggs"
										else
											s10 = "Accessory"
										end
										v2624 = v2633
										v2627 = i_
										v2626 = v2634
										break
									end
								end
							until s10
							if s10 then
								v2618 = t21.shopitems[v]
								if v2618 then
									if v2583(v2618, p392) then
										local v2637 = p393[v2624]
										local v2638
										if v2637 then
											v2638 = v2637
										elseif v2624 == "planters" then
											local v2639 = #v2626
											local n70 = - 1
											for i_ = v2639, 1, - 1 do
												local v2642 = v2626[i_]
												if p392.Totals.Purchases.Eggs[v2642] or p392.Totals.EggsReceived[v2642] then
													p393[v2624] = i_
													v2638 = i_
													break
												end
											end
										else
											local v2643, v2644, v2645 = ipairs(p392[s10 == "Accessory" and "Accessories" or s10 .. "s"])
											for _, v2 in v2643, v2644, v2645 do
												local v2648 = table.find(v2626, v2)
												if v2648 and (not v2638 or v2638 < v2648) then
													p393[v2624] = v2648
													v2638 = v2648
												end
											end
										end
										if not v2638 or v2638 < v2627 then
											t165 = {
												Type = v,
												Category = s10
											}
											if v2624 == "planters" then
												t165.Amount = 1
											end
											local v2649 = u60(t11.ItemPackages.GetCost, t165, p392)
											local Value4 = LocalPlayer.CoreStats.Honey.Value
											local v2651 = true
											t166 = {}
											t166Miss = {}
											local v2652, v2653, v2654 = ipairs(not v2649[1] and {v2649} or v2649)
											for _, v2 in v2652, v2653, v2654 do
												if v2.Category == "Honey" then
													if Value4 < v2.Amount then
														v2651 = false
														table.insert(t166, "<font color=\"#ff6040\">" .. v48(v2.Amount) .. " Honey</font>")
														table.insert(t166Miss, "<font color=\"#ff6040\">" .. v48(math.max(0, v2.Amount - Value4)) .. " Honey</font>")
													else
														table.insert(t166, "<font color=\"#5aff5a\">" .. v48(v2.Amount) .. " Honey</font>")
														table.insert(t166Miss, "<font color=\"#5aff5a\">✓</font>")
													end
												elseif v2.Category ~= "Honey" then
													local _dNm = t11.EggTypes[v2.Type].DisplayName
													if u60(t11.ItemPackages.PlayerHas, v2, p392) then
														table.insert(t166, "<font color=\"#5aff5a\">" .. v48(v2.Amount) .. "x " .. _dNm .. "</font>")
														table.insert(t166Miss, "<font color=\"#5aff5a\">✓</font>")
													else
														v2651 = false
														local _haveAmt = (p392 and p392.Eggs and tonumber(p392.Eggs[v2.Type])) or 0
														local _needAmt = tonumber(v2.Amount) or 0
														local _shortAmt = math.max(0, _needAmt - _haveAmt)
														local _bMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(p392) or nil
														local _bInfo = _bMap and _bMap[v2.Type]
														local _inB = (_bInfo and tonumber(_bInfo.total)) or 0
														if _inB > 0 then
															local _effHave = _haveAmt + _inB
															local _effShort = math.max(0, _needAmt - _effHave)
															table.insert(t166, "<font color=\"#f6ce5c\">⏳ " .. v48(_effHave) .. "/" .. v48(_needAmt) .. " " .. _dNm .. "</font>")
															if _effShort <= 0 then
																local _etaTxt = ""
																if _bInfo and _bInfo.isCrafting and _bInfo.left and _bInfo.left > 0 then
																	local _s = math.floor(_bInfo.left)
																	_etaTxt = string.format(" %d:%02d", _s // 60, _s % 60)
																end
																table.insert(t166Miss, "<font color=\"#f6ce5c\">⏳" .. _etaTxt .. " готовится</font>")
															else
																table.insert(t166Miss, "<font color=\"#f6ce5c\">⏳ " .. v48(_effShort) .. "x " .. _dNm .. "</font>")
															end
														else
															table.insert(t166, "<font color=\"#ff6040\">" .. v48(_needAmt) .. "x " .. _dNm .. "</font>")
															table.insert(t166Miss, "<font color=\"#ff6040\">" .. v48(_shortAmt) .. "x " .. _dNm .. "</font>")
														end
														if s10 ~= "Sprinkler" and v2.craft then
															table.insert(p396, {
																Cost = v2,
																Item = v,
																Tickets = v2.blender_tickets
															})
														end
													end
												end
											end
											if v2651 and s10 == "Sprinkler" then
												v2651 = not u60(t11.StatReqs, p392, {
													Type = "Earn Badges",
													Amount = 10,
													Tier = buy
												})
											end
											if v2651 then
												exitTo3 = 2
												break
											elseif not p394[v2618] then
												nextItem = v
												if type(v2649) == "table" then
													_G._AtlasLastProgCost = {itemName = v, list = (not v2649[1] and v2649.Category and {v2649}) or v2649, stats = p392}
												end
												exitTo3 = 3
												break
											end
										end
									elseif p391.blocking then
										exitTo3 = 1
										break
									end
								end
							end
						end
						if exitTo3 == 1 then
							return true
						end
						if exitTo3 == 2 then
							local v2657 = p394[v2618]
							if not v2657 then
								v2657 = {}
								p394[v2618] = v2657
							end
							table.insert(v2657, t165)
						elseif exitTo3 == 3 then
							if t8 and t8.toys and t8.toys.nextitem then
								local nextTxt = "Next item: " .. tostring(nextItem)
								local reqTxt = "Requirements:\n" .. table.concat(t166 or {}, "\n")
								local missTxt = "Missing:\n" .. table.concat(t166Miss or {}, "\n")
								local newSig = nextTxt .. "\n||" .. reqTxt .. "\n||" .. missTxt
								if newSig ~= _lastProgReqsSig then
									_lastProgReqsSig = newSig
									t8.toys.nextitem.Text = nextTxt
									t8.toys.itemcosts.Text = reqTxt
									if t8.toys.itemmissing then
										t8.toys.itemmissing.Text = missTxt
									end
									if _G._AtlasRefreshProgSubTree then pcall(_G._AtlasRefreshProgSubTree) end
									if t8.toys.progfolder and t5.RefreshFolder then
										t5.RefreshFolder(t8.toys.progfolder)
										task.delay(0.08, function()
											if t8 and t8.toys and t8.toys.progfolder and t8.toys.progfolder.Open and t5.RefreshFolder then
												pcall(t5.RefreshFolder, t8.toys.progfolder)
											end
										end)
									end
								end
							end
							if p391.blocking then
								return true
							end
						end
					end
				end
				t1:Add("progression", function(p397)
					if not t12.toys.enabled or nextwake and os.clock() < nextwake then
						return
					end
					nextwake = nil
					local v2658 = u60(ClientStatCache.Get)
					local t167 = {}
					local t168 = {}
					local t169 = {}
					local t170 = {}
					if not t21.shopitems then
						t21.shopitems = {}
						local v2663, v2664, v2665 = ipairs(workspace.Shops:GetChildren())
						for _, v in v2663, v2664, v2665 do
							for _, child in ipairs(v.Items:GetChildren()) do
								local Name = child.Name
								if Name == "Hydroponic Planter" then
									Name = "HydroponicPlanter"
								elseif Name == "Petal Planter" then
									Name = "PetalPlanter"
								end
								t21.shopitems[Name] = v.Name
							end
						end
					end
					local v2671, v2672, v2673 = ipairs(t12.toys.route or t21.default)
					local v2674 = geniter(v2671, v2672, v2673)
					while true do
						local v2675 = table.pack(v2674())
						if not v2675[1] then
							break
						end
						local v2676 = v2675[3]
						if p397.cancelled then
							return true
						end
						if v2676.group then
							if type_(v2676.group) ~= "table" then
								continue
							end
							for _, v in ipairs(v2676.group) do
								if p397.cancelled then
									return true
								end
								local v2679 = v2585(p397, v, v2658, t167, t168, t169, t170)
								if v2679 == "restart" then
									return true
								end
								if v2679 then
									break
								end
							end
							continue
						end
						if v2585(p397, v2676, v2658, t167, t168, t169, t170) then
							break
						end
					end
					local v2680, v2681, v2682 = pairs(t168)
					for k, v in v2680, v2681, v2682 do
						local v2685 = v[1]
						t6.status(nil, "Buying", v2685.Type, "from", k)
						if not v133(p397, t27[k], k, nil, true) then
							return true
						end
						wait(0.25)
						if Events.ItemPackageEvent:InvokeServer("Purchase", v2685) then
							wait(0.25)
							u60(ClientStatCache.Update)
							return true
						end
						t6.error("Failed to buy", v2685.Type, "from", k)
						return
					end
					local v2686, v2687, v2688 = pairs(t167)
					for k, v in v2686, v2687, v2688 do
						local v2691 = v2658.EquippedAccessories[k]
						local v2692 = t21.items[k][v]
						local v2693
						if k == "tools" then
							v2693 = v2658.EquippedCollector ~= v2692
						elseif k == "sprinklers" then
							v2693 = v2658.EquippedSprinkler ~= v2692
						elseif k == "gliders" then
							v2693 = v2658.EquippedParachute ~= v2692
						elseif k ~= "planters" then
							v2693 = v2691 ~= v2692
						end
						if v2693 then
							local v2694 = t21.shopitems[v2692]
							if not v2694 then
								continue
							end
							if not v2583(v2694, v2658) then
								continue
							end
							t6.status(nil, "Equiping", v2692)
							if v2694 == "GummyBearShop" and not handlers["Glue Dispenser"](p397, t27.GummyBearShop) or v2694 ~= "GummyBearShop" and not v133(p397, t27[v2694], v2694, nil, true) then
								return true
							end
							local t171 = {
								Type = v2692
							}
							local category
							if k == "tools" then
								category = "Collector"
							elseif k == "sprinklers" then
								category = "Sprinkler"
							elseif k == "gliders" then
								category = "Parachute"
							else
								category = "Accessory"
							end
							t171.Category = category
							wait(0.25)
							if Events.ItemPackageEvent:InvokeServer("Equip", t171) then
								wait(0.25)
								u60(ClientStatCache.Update)
								return true
							end
							t6.error("Failed to equip", v2692)
							return
						end
					end
					local v2697, v2698, v2699 = pairs(t169)
					for k, v in v2697, v2698, v2699 do
						local t172 = {}
						for match in k:gmatch("[^.]+") do
							table.insert(t172, match)
						end
						local v2704 = t8
						local menuwhitelist = t21.menuwhitelist
						for _, v2 in ipairs(t172) do
							menuwhitelist = menuwhitelist[v2]
							v2704 = v2704[v2]
							if not menuwhitelist then
								break
							end
						end
						if menuwhitelist and v2704 and k ~= "farming.field1" and k ~= "farming.field2" and k ~= "farming.field3" then
							t5.SetDropdown(v2704, v)
						end
					end
					nextwake = os.clock() + 1
				end, nil, "progression", {"passive"})
			end
			local _hsFailUntil = setmetatable({}, {__mode = "k"})
			local _hsFailCount = setmetatable({}, {__mode = "k"})
			local _hsUnreachable = setmetatable({}, {__mode = "k"})
			local _hsUnreachablePos = {}
			local _hsNextScanClk = 0
			local _hsSessionCollected = 0
			local _hsState = { running = false, current = nil, lastCollected = 0, ignored = 0 }
			_G._AtlasHiddenStickerState = _hsState
			_G._AtlasResetHsBackoff = function()
				table.clear(_hsFailUntil)
				table.clear(_hsFailCount)
				table.clear(_hsUnreachable)
				table.clear(_hsUnreachablePos)
				_hsState.ignored = 0
				_hsNextScanClk = 0
			end
			local function _hsPosKey(pos)
				if not pos then return nil end
				return string.format("%d_%d_%d", math.floor(pos.X / 3 + 0.5), math.floor(pos.Y / 3 + 0.5), math.floor(pos.Z / 3 + 0.5))
			end
			local function _isHsIgnored(part, nowClk)
				if not part then return false end
				if _hsUnreachable[part] then return true end
				local pk = _hsPosKey(part.Position)
				if pk and _hsUnreachablePos[pk] then return true end
				if _hsFailUntil[part] and nowClk < _hsFailUntil[part] then return true end
				return false
			end
			local function _markHsFailed(part, hardUnreachable)
				if not part then return end
				local cnt = (_hsFailCount[part] or 0) + 1
				_hsFailCount[part] = cnt
				if hardUnreachable or cnt >= 2 then
					_hsUnreachable[part] = true
					local pk = _hsPosKey(part.Position)
					if pk then _hsUnreachablePos[pk] = true end
					_hsFailUntil[part] = math.huge
					if t6 and t6.log then
						t6.log(string.format("Hidden Sticker: ignoring unreachable %s", tostring(part:GetAttribute("Type") or part.Name or "sticker")))
					end
				else
					_hsFailUntil[part] = os.clock() + 90
				end
			end
			local function _resolveHsEntry(obj)
				if typeof(obj) ~= "Instance" or not obj.Parent then return nil, nil, nil end
				local part = obj:IsA("BasePart") and obj or (obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true))) or nil
				if not (part and part.Parent) then return nil, nil, nil end
				local cd = part:FindFirstChildWhichIsA("ClickDetector", true)
				if not cd and obj ~= part then
					cd = obj:FindFirstChildWhichIsA("ClickDetector", true)
				end
				if not cd and obj.Parent and obj.Parent:IsA("Model") and obj.Parent ~= workspace then
					cd = obj.Parent:FindFirstChildWhichIsA("ClickDetector", true)
				end
				local pp = part:FindFirstChildWhichIsA("ProximityPrompt", true)
				if not pp and obj ~= part then
					pp = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
				end
				if not cd and not pp then return nil, nil, nil end
				if cd and (cd.MaxActivationDistance or 0) <= 0 then
					if not pp or not pp.Enabled then return nil, nil, nil end
				end
				return part, cd, pp
			end
			local function _getSeekerTool()
				if Character and Character:FindFirstChild("Seeker Sticker") then
					return Character:FindFirstChild("Seeker Sticker"), true
				end
				local bp = LocalPlayer and LocalPlayer:FindFirstChild("Backpack")
				local tool = bp and bp:FindFirstChild("Seeker Sticker") or nil
				if tool then return tool, false end
				return nil, false
			end
			local function _hasSeekerTool()
				local t = _getSeekerTool()
				return t ~= nil
			end
			local function _gatherLiveHiddenStickers(skipFailed)
				local list, seen = {}, {}
				local seekerSkip = 0
				local ignoredSkip = 0
				local hasSeeker = _hasSeekerTool()
				local nowClk = os.clock()
				local function _push(rawObj, sType)
					local part, cd, pp = _resolveHsEntry(rawObj)
					if not part or seen[part] then return end
					seen[part] = true
					local tp = sType or (rawObj and rawObj.GetAttribute and rawObj:GetAttribute("Type")) or part:GetAttribute("Type") or "Hidden"
					if tp == "Seeker" and not hasSeeker then
						seekerSkip += 1
						return
					end
					if _isHsIgnored(part, nowClk) then
						ignoredSkip += 1
						if skipFailed then
							return
						end
					end
					table.insert(list, { part = part, cd = cd, pp = pp, sType = tp })
				end
				if t11 and type(t11.HiddenStickers) == "table" then
					for _, hs in pairs(t11.HiddenStickers) do
						if typeof(hs) == "Instance" then
							_push(hs, nil)
						elseif type(hs) == "table" then
							local inst = hs.Part or hs.Instance or hs.Object or hs.StickerPart
							if typeof(inst) == "Instance" then
								_push(inst, hs.Type)
							end
						end
					end
				end
				local wsHs = workspace:FindFirstChild("HiddenStickers")
				if wsHs then
					local wsChildren = wsHs:GetChildren()
					for _, ch in ipairs(wsChildren) do
						if ch:IsA("BasePart") or ch:IsA("Model") then
							_push(ch, nil)
						end
					end
					local _hsNow = os.clock()
					if not _hsState._descCache or _hsState._descWsRef ~= wsHs or _hsState._descCount ~= #wsChildren or (_hsNow - (_hsState._descAt or 0)) >= 6 then
						local _dc = {}
						for _, desc in ipairs(wsHs:GetDescendants()) do
							if (desc:IsA("ClickDetector") or desc:IsA("ProximityPrompt")) and desc.Parent then
								_dc[#_dc + 1] = desc.Parent
							end
						end
						_hsState._descCache = _dc
						_hsState._descWsRef = wsHs
						_hsState._descCount = #wsChildren
						_hsState._descAt = _hsNow
					end
					local _dc = _hsState._descCache
					for i = 1, #_dc do
						local p = _dc[i]
						if p and p.Parent then
							_push(p, nil)
						end
					end
				end
				_hsState.ignored = ignoredSkip
				return list, seekerSkip, ignoredSkip
			end
			_G._AtlasGatherHiddenStickers = _gatherLiveHiddenStickers
			local function _isHsCollected(targetPart, cd, pp)
				if not targetPart or not targetPart.Parent then return true end
				if cd and (not cd.Parent or (cd.MaxActivationDistance or 0) <= 0) then
					if not pp or not pp.Parent or not pp.Enabled then return true end
				end
				if pp and not cd and (not pp.Parent or not pp.Enabled) then
					return true
				end
				return false
			end
			local function _collectHiddenStickersLegit(ctx)
				ctx = ctx or {cancelled = false}
				local collectedCount = 0
				local seenRun = {}
				_hsState.running = true
				_hsState.lastCollected = 0
				local okRun, errRun = pcall(function()
					while not ctx.cancelled and t12.toys and t12.toys.enabled and t12.toys.hiddenstickers and Humanoid and Humanoid.Health > 0 do
						local hrpNow = HumanoidRootPart
						if not hrpNow then break end
						local list = _gatherLiveHiddenStickers(true)
						local best, bestDistSq = nil, math.huge
						for _, e in ipairs(list) do
							if e.part and e.part.Parent and not seenRun[e.part] then
								local pos = e.part.Position
								local dx = pos.X - hrpNow.Position.X
								local dz = pos.Z - hrpNow.Position.Z
								local dSq = dx * dx + dz * dz
								if dSq < bestDistSq then
									best = e
									bestDistSq = dSq
								end
							end
						end
						if not best then break end
						local targetPart = best.part
						local cd = best.cd
						local pp = best.pp
						seenRun[targetPart] = true
						_hsState.current = tostring(best.sType or "Hidden")
						t6.status(nil, "Hidden Sticker:", _hsState.current)
						-- Equip Seeker Sticker tool naturally when collecting a Seeker sticker
						local prevTool = nil
						if best.sType == "Seeker" and Character and Humanoid then
							local sTool, alreadyEq = _getSeekerTool()
							if sTool and not alreadyEq then
								prevTool = Character:FindFirstChildOfClass("Tool")
								pcall(function() Humanoid:EquipTool(sTool) end)
								task.wait(0.12 + math.random() * 0.14)
							end
						end
						-- Distance-scaled walk timeout with stuck-progress detection so cross-map walks never cut off early
						local startDist = math.sqrt(bestDistSq)
						local maxWalkTime = math.clamp(startDist / 20 + 14, 18, 65)
						local walkDone = false
						local subCtx = { cancelled = false }
						local walkStart = os.clock()
						local lastProgAt = walkStart
						local minDistSeen = startDist
						local walkTimedOut = false
						task.spawn(function()
							while not walkDone do
								if ctx.cancelled or not (t12.toys and t12.toys.enabled and t12.toys.hiddenstickers) or _isHsCollected(targetPart, cd, pp) then
									subCtx.cancelled = true
									break
								end
								local nowC = os.clock()
								local curHrp = HumanoidRootPart
								if curHrp and targetPart.Parent then
									local d = (curHrp.Position - targetPart.Position).Magnitude
									if d < minDistSeen - 2.0 then
										minDistSeen = d
										lastProgAt = nowC
									end
								end
								if (nowC - walkStart) > maxWalkTime or (nowC - lastProgAt) > 7.5 then
									walkTimedOut = true
									subCtx.cancelled = true
									break
								end
								task.wait(0.2)
							end
						end)
						local arrived = false
						pcall(function()
							arrived = v133(subCtx, targetPart.Position, "Hidden Sticker")
						end)
						walkDone = true
						if ctx.cancelled or not (t12.toys and t12.toys.enabled and t12.toys.hiddenstickers) then break end
						local gotThis = false
						local failedCloseClick = false
						if _isHsCollected(targetPart, cd, pp) then
							gotThis = true
						elseif targetPart.Parent and HumanoidRootPart then
							if not (cd and cd.Parent) and not (pp and pp.Parent) then
								_, cd, pp = _resolveHsEntry(targetPart)
							end
							local dist = (HumanoidRootPart.Position - targetPart.Position).Magnitude
							local cdMax = (cd and cd.MaxActivationDistance and cd.MaxActivationDistance > 0) and cd.MaxActivationDistance or 32
							local ppMax = (pp and pp.MaxActivationDistance and pp.MaxActivationDistance > 0) and pp.MaxActivationDistance or 16
							local maxAct = cd and cdMax or ppMax
							if (arrived or dist <= maxAct + 2) and dist <= math.max(maxAct + 2, 18) then
								-- Brief human-like reaction pause and XZ turn toward sticker before clicking
								task.wait(0.18 + math.random() * 0.2)
								pcall(function()
									local p0 = HumanoidRootPart.Position
									local look = Vector3.new(targetPart.Position.X, p0.Y, targetPart.Position.Z)
									if (look - p0).Magnitude > 0.5 then
										HumanoidRootPart.CFrame = CFrame.lookAt(p0, look)
									end
								end)
								for attempt = 1, 3 do
									if ctx.cancelled or _isHsCollected(targetPart, cd, pp) then break end
									local curDist = (HumanoidRootPart.Position - targetPart.Position).Magnitude
									-- Call executor click/prompt directly at full thread identity (never via identity-dropping u60)
									if cd and cd.Parent and type(fireclickdetector) == "function" then
										local clickDist = math.clamp(curDist, 0.5, math.max(cdMax - 0.5, 0.5))
										local okClick = pcall(fireclickdetector, cd, clickDist)
										if not okClick then
											pcall(fireclickdetector, cd)
										end
									elseif pp and pp.Parent and type(fireproximityprompt) == "function" then
										pcall(fireproximityprompt, pp)
									end
									local wait0 = os.clock()
									local waitDur = 0.55 + math.random() * 0.35
									while not ctx.cancelled and not _isHsCollected(targetPart, cd, pp) and (os.clock() - wait0) < waitDur do
										RunService.Heartbeat:Wait()
									end
								end
								gotThis = _isHsCollected(targetPart, cd, pp)
								failedCloseClick = not gotThis
							end
						end
						if prevTool and prevTool.Parent and Humanoid then
							pcall(function() Humanoid:EquipTool(prevTool) end)
						end
						if gotThis then
							collectedCount += 1
							_hsSessionCollected += 1
							_hsState.lastCollected = collectedCount
							task.wait(0.35 + math.random() * 0.5)
						elseif targetPart.Parent then
							local finalDist = HumanoidRootPart and (HumanoidRootPart.Position - targetPart.Position).Magnitude or 999
							local hardFail = (walkTimedOut and finalDist > 22) or (not arrived and finalDist > 28) or (failedCloseClick and (_hsFailCount[targetPart] or 0) >= 1)
							_markHsFailed(targetPart, hardFail)
						end
					end
				end)
				_hsState.running = false
				_hsState.current = nil
				if not okRun and t6 and t6.log then
					t6.log("HiddenStickers err: " .. tostring(errRun))
				end
				return collectedCount
			end
			_G._AtlasCollectHiddenStickersLegit = _collectHiddenStickersLegit
			t1:Add("hiddenstickers", function(p398)
				if not (t12.toys and t12.toys.enabled and t12.toys.hiddenstickers) then
					t1.tasks.hiddenstickers = nil
					return
				end
				if os.clock() < _hsNextScanClk then
					return
				end
				local ready = _gatherLiveHiddenStickers(true)
				if #ready == 0 then
					_hsNextScanClk = os.clock() + 4.0
					return
				end
				local got = _collectHiddenStickersLegit(p398)
				if got > 0 then
					_hsNextScanClk = os.clock() + 1.0
					return true
				end
				_hsNextScanClk = os.clock() + 6.0
				return
			end, nil, "hiddenstickers")
			local t173 = {
				MushroomBush = "Mushroom Field",
				["Ladybug Bush"] = "Clover Field",
				["Ladybug Bush 2"] = "Strawberry Field",
				["Ladybug Bush 3"] = "Strawberry Field",
				["Rhino Bush"] = "Clover Field",
				["Rhino Cave 1"] = "Blue Flower Field",
				["Rhino Cave 2"] = "Bamboo Field",
				["Rhino Cave 3"] = "Bamboo Field",
				PineappleBeetle = "Pineapple Patch",
				["Spider Cave"] = "Spider Field",
				PineappleMantis1 = "Pineapple Patch",
				ForestMantis1 = "Pine Tree Forest",
				ForestMantis2 = "Pine Tree Forest",
				RoseBush = "Rose Field",
				RoseBush2 = "Rose Field",
				WerewolfCave = "Cactus Field"
			}
			local t174 = {
				["Memory Match"] = 10,
				["Mega Memory Match"] = 15,
				["Winter Memory Match"] = 15,
				["Night Memory Match"] = 30,
				["Extreme Memory Match"] = 35
			}
			local t175 = {
				["Blue Field Booster"] = 0,
				["Blue Portal"] = 0,
				["Red Field Booster"] = 15,
				["Red Portal"] = 15,
				["Field Booster"] = 25,
				["Blue Cannon"] = 15,
				["Yellow Cannon"] = 10,
				["Red Cannon"] = 0,
				Stockings = 0,
				["Honey Wreath"] = 0,
				["Honeyday Candles"] = 0,
				["Beesmas Feast"] = 0,
				["Gingerbread House"] = 0,
				["Snow Machine"] = 0,
				Snowbear = 5,
				["Robo Party Cake"] = 10,
				["Onett's Lid Art"] = 10,
				Samovar = 15,
				["Gummy Beacon"] = 20,
				["Winter Memory Match"] = 15,
				["Wealth Clock"] = 0,
				Honeystorm = 0,
				["Sprout Summoner"] = 0,
				["Mythic Meteor Shower"] = 0,
				["Free Ant Pass Dispenser"] = 10,
				["Free Robo Pass Dispenser"] = 15,
				["Glue Dispenser"] = 15,
				["Treat Dispenser"] = 0,
				["Blueberry Dispenser"] = 0,
				["Strawberry Dispenser"] = 0,
				["Honey Dispenser"] = 0,
				["Coconut Dispenser"] = 35,
				["Royal Jelly Dispenser"] = 15
			}
			do
				t1:Add("questspriority", function(p399)
					if os.clock()- t30.lastcheck > 0.25 then
						t30:Refresh()
					end
					local function _hasHigherPriorityReady()
						if _G._AtlasCrabReady and _G._AtlasCrabReady() then
							return true
						end
						if t1 and t1.tasks and t12.combat then
							if t1.tasks.tunnelbear and t12.combat.tunnelbear and (u108 or 0) >= 15 and v137 and v137("TunnelBear") then
								return true
							end
							if t1.tasks.kingbeetle and t12.combat.kingbeetle and v137 and v137("King Beetle Cave") then
								return true
							end
							if t1.tasks.mondo and t12.combat.mondo and t18 and t18.mondo then
								return true
							end
							if t1.tasks.vicious and t12.combat.vicious and t18 and ((next(t18.vicious or {}) ~= nil) or (next(t18.viciousgifted or {}) ~= nil)) then
								return true
							end
							if t1.tasks.commando and (t12.combat.killcommando or t12.combat.commandohelp) and t18 and next(t18.commando or {}) ~= nil then
								return true
							end
						end
						if t1 and t1.tasks and t1.tasks.rare and t18 and next(t18.rare or {}) ~= nil then
							return true
						end
						return false
					end
					if _hasHigherPriorityReady() then
						return nil
					end
					local function _runQueueTask(taskName)
						if _hasHigherPriorityReady() then
							return false
						end
						for _, qEntry in ipairs(t1.queue) do
							if qEntry and qEntry.name == taskName and qEntry.fn then
								local ok, res = pcall(qEntry.fn, t1.context)
								if ok and res then
									return true
								end
								return false
							end
						end
						return false
					end
					for _, v in ipairs(t30.priority) do
						if _hasHigherPriorityReady() then
							return nil
						end
						if v.Type == "Ant" then
							if _runQueueTask("antchallenge") then
								return true
							end
							continue
						end
						if v.Type == "Snowbear" then
							if _runQueueTask("snowbear") then
								return true
							end
							continue
						end
						if v.Type == "StickBug" then
							if _runQueueTask("stickbug") then
								return true
							end
							continue
						end
						if v.Type == "RoboParty" then
							if _runQueueTask("roboparty") then
								return true
							end
							continue
						end
						if v.Type == "Fireflies" then
							if _runQueueTask("fireflies") then
								return true
							end
							continue
						end
						if v.Type == "Showers" then
							if _runQueueTask("meteorshower") then
								return true
							end
							continue
						end
						if v.Type ~= "Mob" and v.Type ~= "Rage" then
							if v.Type == "Match" then
								local v2729, v2730, v2731 = ipairs({
									"Night Memory Match",
									"Memory Match",
									"Mega Memory Match",
									"Winter Memory Match",
									"Extreme Memory Match"
								})
								for _, v2 in v2729, v2730, v2731 do
									if t174[v2] <= u108 and (v2 ~= "Winter Memory Match" or Value3) and (v2 ~= "Night Memory Match" or (Lighting.ClockTime >= 19 or Lighting.ClockTime <= 5) and Humanoid.WalkSpeed <= 50) then
										local v2734 = workspace.Toys:FindFirstChild(v2)
										local plat = v2734 and (v2734:FindFirstChild("Platform") or v2734:FindFirstChildWhichIsA("BasePart"))
										if v2734 and plat then
											local v2735, v2736 = u60(ButtonText, LocalPlayer, v2734)
											if v2735 and v2736 ~= "Red" and u112(p399, {
													Name = v2,
													Position = plat.Position
												}) then
												return true
											end
										end
									end
								end
								continue
							end
							if v.Type ~= "Toy" then
								continue
							end
							local v2737 = t175[v.Toy]
							if not v2737 or not (v2737 <= u108) then
								continue
							end
							local v2738 = workspace.Toys:FindFirstChild(v.Toy)
							local plat2 = v2738 and (v2738:FindFirstChild("Platform") or v2738:FindFirstChildWhichIsA("BasePart"))
							if not v2738 or not plat2 then
								continue
							end
							local v2739, v2740 = u60(ButtonText, LocalPlayer, v2738)
							if v2739 and v2740 ~= "Red" and u112(p399, {
									Name = v.Toy,
									Position = plat2.Position
								}) then
								return true
							end
							if string.find(v.Toy, "Cannon") then
								local now2 = os.clock()
								while not p399.cancelled and HumanoidRootPart.AssemblyLinearVelocity.magnitude > 0.1 and os.clock()- now2 < 4 do
									RunService.Heartbeat:Wait()
								end
							end
							continue
						end
						local t176 = {}
						local v2743
						local v2744 = v.Type == "Rage"
						if v2744 and u108 >= 10 then
							if v137("StumpSnail") then
								if t30.Current ~= v then
									t6.status(true, "Auto Quest: Collecting rage tokens from Stump Snail", "(" .. v.Title .. ")")
									v123("Stump Field")
									t30.Current = v
								end
								if v142(p399, "Stump Snail") then
									return true
								end
								p399.ignoremask = true
								p399.ignoremats = true
								p399.ignoreavoidmobs = true
								return "farm"
							end
						end
						if u108 >= 15 and (v2744 or v.MonsterType == "Werewolf") and v137("WerewolfCave") then
							t176.WerewolfCave = "Werewolf"
							v2743 = true
						end
						if not v2743 and u108 >= 15 and (v2744 or v.MonsterType == "Mantis") then
							if v137("ForestMantis1") then
								t176.ForestMantis1 = "Mantis"
								v2743 = true
							end
							if v137("ForestMantis2") then
								t176.ForestMantis2 = "Mantis"
								v2743 = true
							end
						end
						if not v2743 and u108 >= 15 and (v2744 or v.MonsterType == "Scorpion") then
							if v137("RoseBush") then
								t176.RoseBush = "Scorpion"
								v2743 = true
							end
							if v137("RoseBush2") then
								t176.RoseBush2 = "Scorpion"
								v2743 = true
							end
						end
						if not v2743 and (v2744 or v.MonsterType == "Ladybug") then
							if v137("MushroomBush") then
								t176.MushroomBush = "Ladybug"
								v2743 = true
							end
							if v137("Ladybug Bush") then
								t176["Ladybug Bush"] = "Ladybug"
								v2743 = true
							end
						end
						if not v2743 and (v2744 or v.MonsterType == "Rhino Beetle") then
							if v137("Rhino Bush") then
								t176["Rhino Bush"] = "Rhino Beetle"
								v2743 = true
							end
							if v137("Rhino Cave 1") then
								t176["Rhino Cave 1"] = "Rhino Beetle"
								v2743 = true
							end
							if u108 >= 5 and v137("Rhino Cave 2") then
								t176["Rhino Cave 2"] = "Rhino Beetle"
								v2743 = true
							end
							if u108 >= 10 and v137("PineappleBeetle") then
								t176.PineappleBeetle = "Rhino Beetle"
								v2743 = true
							end
						end
						if not v2743 and u108 >= 10 then
							if (v2744 or v.MonsterType == "Mantis") and v137("PineappleMantis1") then
								t176.PineappleMantis1 = "Mantis"
								v2743 = true
							end
						end
						if not v2743 and u108 >= 5 and (v2744 or v.MonsterType == "Spider") and v137("Spider Cave") then
							t176["Spider Cave"] = "Spider"
							v2743 = true
						end
						if not v2743 and u108 >= 5 then
							if v2744 or v.MonsterType == "Ladybug" then
								if v137("Ladybug Bush 2") then
									t176["Ladybug Bush 2"] = "Ladybug"
									v2743 = true
								end
								if v137("Ladybug Bush 3") then
									t176["Ladybug Bush 3"] = "Ladybug"
									v2743 = true
								end
							end
						end
						if v2743 then
							local key = next(t176)
							local v2746 = t176[key]
							if t30.Current ~= v then
								t6.status(true, v2744 and "Auto Quest: Collecting rage tokens from" or "Auto Quest: Defeating", v2746, "(" .. v.Title .. ")")
								t30.Current = v
							end
							v123(t173[key])
							if u2117(p399, {
									[key] = v2746
								}, true, true) then
								return true
							end
						end
					end
					if _hasHigherPriorityReady() then
						return nil
					end
					if t12.autoquest and t12.autoquest.beesmasobjs ~= false and Value3 then
						local needSnow = false
						for _, lv in ipairs(t30.list) do
							if lv.Type == "Snowflakes" then
								needSnow = true
								break
							end
						end
						if needSnow then
							local sm = workspace.Toys:FindFirstChild("Snow Machine")
							local smPlat = sm and (sm:FindFirstChild("Platform") or sm:FindFirstChildWhichIsA("BasePart"))
							if sm and smPlat then
								local smOk, smCol = u60(ButtonText, LocalPlayer, sm)
								if smOk and smCol ~= "Red" and u112(p399, {
										Name = "Snow Machine",
										Position = smPlat.Position
									}) then
									return true
								end
							end
						end
					end
					local function _ensureShopItemsMap()
						if not t21.shopitems then
							t21.shopitems = {}
							local shops = workspace:FindFirstChild("Shops")
							if shops then
								for _, v in ipairs(shops:GetChildren()) do
									local itemsF = v:FindFirstChild("Items")
									if itemsF then
										for _, child in ipairs(itemsF:GetChildren()) do
											local nm = child.Name
											if nm == "Hydroponic Planter" then
												nm = "HydroponicPlanter"
											elseif nm == "Petal Planter" then
												nm = "PetalPlanter"
											end
											t21.shopitems[nm] = v.Name
										end
									end
								end
							end
						end
						return t21.shopitems
					end
					local function _equipCollectorViaShop(ctx, toolName)
						if not toolName or toolName == "" then
							return false
						end
						local stats = u60(ClientStatCache.Get)
						if not stats then
							return false
						end
						if stats.EquippedCollector == toolName then
							return true
						end
						local owned = false
						if type(stats.Collectors) == "table" then
							for _, cname in ipairs(stats.Collectors) do
								if cname == toolName then
									owned = true
									break
								end
							end
						end
						if not owned then
							return false
						end
						local sMap = _ensureShopItemsMap()
						local shopName = sMap and sMap[toolName]
						local shopPos = shopName and t27 and t27[shopName]
						if not shopName or not shopPos then
							return false
						end
						t6.status(true, "Auto Quest: Swapping tool to " .. tostring(toolName))
						if shopName == "GummyBearShop" and handlers and handlers["Glue Dispenser"] then
							if not handlers["Glue Dispenser"](ctx, t27.GummyBearShop) then
								return "busy"
							end
						elseif not v133(ctx, shopPos, shopName, nil, true) then
							return "busy"
						end
						wait(0.25)
						local okEq, resEq = pcall(function()
							return Events.ItemPackageEvent:InvokeServer("Equip", {
								Type = toolName,
								Category = "Collector"
							})
						end)
						if okEq and resEq then
							wait(0.25)
							u60(ClientStatCache.Update)
							return true
						end
						return false
					end
					do
						local wantTool = nil
						if t12.autoquest and t12.autoquest.tools then
							for _, pv in ipairs(t30.priority) do
								if pv.Type == "Tool" and pv.Tool then
									wantTool = pv.Tool
									break
								end
							end
						end
						if wantTool then
							local stats = u60(ClientStatCache.Get)
							local curEq = stats and stats.EquippedCollector
							if curEq and curEq ~= wantTool then
								if not t18._savedTempTool then
									t18._savedTempTool = curEq
								end
								local eqRes = _equipCollectorViaShop(p399, wantTool)
								if eqRes == "busy" then
									return true
								elseif eqRes == true then
									t18._activeTempTool = wantTool
								end
							end
						elseif t18._savedTempTool then
							local restoreName = t18._savedTempTool
							local eqRes = _equipCollectorViaShop(p399, restoreName)
							if eqRes == "busy" then
								return true
							else
								t18._savedTempTool = nil
								t18._activeTempTool = nil
							end
						end
					end
					_G._AtlasRestoreTempTool = function()
						if not t18 or not t18._savedTempTool then
							return
						end
						local restoreName = t18._savedTempTool
						task.spawn(function()
							pcall(function()
								local dummyCtx = t1 and t1.context or {}
								local res = _equipCollectorViaShop(dummyCtx, restoreName)
								if res == true then
									if t18 then
										t18._savedTempTool = nil
										t18._activeTempTool = nil
									end
								end
							end)
						end)
					end
				end, nil, "questspriority", {"passive"})
			end
			local u2747
			local function v2748(p400, p401)
				if not (HumanoidRootPart and HumanoidRootPart.Parent and p400 and p401) then
					return false
				end
				local Position2 = HumanoidRootPart.Position
				local inside = (Position2.X >= p400.X and Position2.X <= p401.X and Position2.Y >= p400.Y and Position2.Y <= p401.Y and Position2.Z >= p400.Z and Position2.Z <= p401.Z)
				local nowV = os.clock()
				if inside then
					if t18 then t18._lastInAntAt = nowV end
					return true
				end
				-- Keep locked during brief physics/jump clips while arena is still busy and player is not back on the platform (Z=544.51)
				if Position2.Z > 556 and t18 and t18._lastInAntAt ~= nil and (nowV - t18._lastInAntAt) < 0.75 then
					local antToy = workspace:FindFirstChild("Toys") and workspace.Toys:FindFirstChild("Ant Challenge")
					local busyObj = antToy and antToy:FindFirstChild("Busy")
					if busyObj and busyObj.Value == true then
						return true
					end
				end
				return false
			end
			do
				u113 = function(p402, p403, p404)
					local _prevAntTask = t1.task1
					-- Do NOT mutate t1.task1.name in place (it references the "menus" entry in t1.queue!)
					t1.task1 = {name = "Ant Challenge", priority = (_prevAntTask and _prevAntTask.priority) or 0}
					t18._inAntChallenge = true
					t18._lastInAntAt = os.clock()
					t6.status(nil, "Doing", "Ant Challenge")
					v123("Ant Field")
					if t10 and t10.flowers then
						pcall(t10.flowers, true)
					end
					if _G._AtlasEnsureLobTracker then
						pcall(_G._AtlasEnsureLobTracker)
					end
					-- Seed any FireParticles already spawned on Ant Field before entry (Atlas 1.3 pattern)
					do
						local _flw = workspace:FindFirstChild("Flowers")
						local _aMinInit, _aMaxInit = t18 and t18._antMin, t18 and t18._antMax
						if _flw and t18 then
							t18.antfire = t18.antfire or setmetatable({}, {__mode = "k"})
							for _, d in ipairs(_flw:GetDescendants()) do
								if d.Name == "FireParticles" and d.Parent then
									local fp = d.Parent:IsA("BasePart") and d.Parent or (d.Parent:IsA("Model") and (d.Parent.PrimaryPart or d.Parent:FindFirstChildWhichIsA("BasePart", true)))
									if fp and (not (_aMinInit and _aMaxInit) or (fp.Position.X >= _aMinInit.X - 12 and fp.Position.X <= _aMaxInit.X + 12 and fp.Position.Z >= _aMinInit.Z - 12 and fp.Position.Z <= _aMaxInit.Z + 12)) then
										t18.antfire[d.Parent] = true
									end
								end
							end
						end
					end
					local activeDoors = {front = false, middle = false, back = false}
					local doorLaneZ = {front = 574, middle = 593, back = 612}
					local u2750
					local combat = t12.combat
					if combat.antExtraDist == nil then combat.antExtraDist = 4 end
					if combat.antFarmLobs == nil then combat.antFarmLobs = true end
					if combat.antTokenESP == nil then combat.antTokenESP = true end
					if combat.antLobESP == nil then combat.antLobESP = true end
					local brickColor = BrickColor.new("Really red")
					local antChallenge = workspace.Toys["Ant Challenge"]
					local obsConnFolder = antChallenge:FindFirstChild("Obstacles")
					if obsConnFolder then
						t10:Add("antchallenge", obsConnFolder.ChildRemoved:Connect(function()
							u2750 = nil
						end))
					end
					local wallsFolder = antChallenge:FindFirstChild("Walls")
					local WallLeft = wallsFolder and wallsFolder:FindFirstChild("WallLeft")
					local WallRight = wallsFolder and wallsFolder:FindFirstChild("WallRight")
					local doorParts = {front = {}, middle = {}, back = {}}
					local function _laneName(idx)
						return idx == 1 and "front" or (idx == 2 and "middle" or "back")
					end
					local function _syncDoorFlag(ln)
						local red = false
						local list = doorParts[ln]
						for di = 1, #list do
							local dp = list[di]
							if dp and dp.Parent then
								if dp.BrickColor == brickColor then
									red = true
									break
								end
							end
						end
						activeDoors[ln] = red
						if red then u2750 = ln end
					end
					for i_ = 1, 3 do
						local ln = _laneName(i_)
						local v2757 = WallLeft and WallLeft:FindFirstChild("Door" .. i_)
						if v2757 then
							table.insert(doorParts[ln], v2757)
							if v2757:IsA("BasePart") then doorLaneZ[ln] = v2757.Position.Z end
							t10:Add("left" .. i_, v2757:GetPropertyChangedSignal("BrickColor"):Connect(function()
								_syncDoorFlag(ln)
							end))
						end
						local v2758 = WallRight and WallRight:FindFirstChild("Door" .. i_)
						if v2758 then
							table.insert(doorParts[ln], v2758)
							if v2758:IsA("BasePart") and not doorLaneZ[ln] then doorLaneZ[ln] = v2758.Position.Z end
							t10:Add("right" .. i_, v2758:GetPropertyChangedSignal("BrickColor"):Connect(function()
								_syncDoorFlag(ln)
							end))
						end
						_syncDoorFlag(ln)
					end
					local t177 = {
						origin = Position,
						range = 100,
						loot = true,
						allowlobs = (combat.antFarmLobs ~= false),
						ignoreprio = true,
						onesprinkler = true,
						ignorefield = true,
						nowait = true,
						ignoremask = true,
						ignoremats = true,
						ignoreconvert = true,
						ignoreavoidmobs = true,
						ignorestatus = true
					}
					-- Keep playable movement bounds safely inside actual arena walls (even though v1191/v1192 wrap full ceiling & wall box)
					local _afPart = workspace:FindFirstChild("FlowerZones") and workspace.FlowerZones:FindFirstChild("Ant Field")
					local _afPos = (_afPart and _afPart.Position) or Position or Vector3.new(95.88, 29.77, 594.62)
					local _afSz = (_afPart and _afPart.Size) or Vector3.new(127.64, 1.0, 50.28)
					local aMinX = math.max(_afPos.X - _afSz.X * 0.5 + 2.5, 34.5)
					local aMaxX = math.min(_afPos.X + _afSz.X * 0.5 - 6.5, 153.2)
					local aMinZ = math.max(_afPos.Z - _afSz.Z * 0.5 + 1.5, 571.0)
					local aMaxZ = math.min(_afPos.Z + _afSz.Z * 0.5 - 1.5, 618.2)
					local aCenter = Vector3.new((aMinX + aMaxX) * 0.5, (Position and Position.Y) or 39, (aMinZ + aMaxZ) * 0.5)
					local aHalfX = math.max(12, (aMaxX - aMinX) * 0.5)
					local aHalfZ = math.max(10, (aMaxZ - aMinZ) * 0.5)
					local antState = {
						lastJumpAt = 0,
						lastKiteAt = 0,
						kiteSign = 1,
						lastFlipAt = 0,
						lastDodgeDirX = 0,
						lastDodgeDirZ = 0,
						lastDodgeAt = 0,
						fireTrail = {},
						fxFires = {},
						lastFxFireAt = 0,
						lastTrailAt = 0,
						lastEspAt = 0,
						espFolder = nil,
						espEntries = {},
						destroyConn = nil,
						mobTrack = setmetatable({}, {__mode = "k"}),
						mowerTrack = setmetatable({}, {__mode = "k"}),
						closestGiant = nil,
						giantSafeR = 18.5,
						sprinklerPlaced = false,
						sprinklerTries = 0,
						lastSprinklerTryAt = 0,
						enteredAt = os.clock(),
						lastLobScanAt = 0,
						lobBlacklist = {},
						lobChaseKey = nil,
						lobChaseStartAt = 0,
						lobUnderStartAt = 0,
						cachedParticles = nil,
						cachedCollectibles = nil,
						cachedMonsters = nil,
						cachedObs = nil,
					}
					local _cos18, _sin18, _cos12, _sin12 = {}, {}, {}, {}
					for ai = 0, 17 do
						local ang = (ai / 18) * math.pi * 2
						_cos18[ai + 1] = math.cos(ang)
						_sin18[ai + 1] = math.sin(ang)
					end
					for oi = 0, 11 do
						local ang = (oi / 12) * math.pi * 2
						_cos12[oi + 1] = math.cos(ang)
						_sin12[oi + 1] = math.sin(ang)
					end
					local function _readVelH(p)
						return p.AssemblyLinearVelocity
					end
					local function _readLookH(p)
						return p.CFrame.LookVector
					end
					local function _clearAntESP()
						for k, e in antState.espEntries do
							if e.box then e.box:Destroy() end
							if e.bb then e.bb:Destroy() end
							if e.anchor then e.anchor:Destroy() end
							antState.espEntries[k] = nil
						end
						if antState.espFolder and antState.espFolder.Parent then
							antState.espFolder:Destroy()
						end
						antState.espFolder = nil
					end
					pcall(function()
						local oldAnt = workspace:FindFirstChild("AtlasAntESP")
						if oldAnt then oldAnt:Destroy() end
					end)
					if _AtlasCore and _AtlasCore.RegisterCleanup then
						_AtlasCore.RegisterCleanup(_clearAntESP)
					end
					local function _getAntEspEntry(key, isLob)
						if not antState.espFolder or not antState.espFolder.Parent then
							local f = instanceNew("Folder")
							f.Name = "AtlasAntESP"
							f.Parent = workspace
							antState.espFolder = f
						end
						local e = antState.espEntries[key]
						if e then return e end
						local a = instanceNew("Part")
						a.Anchored = true
						a.CanCollide = false
						a.CanQuery = false
						a.CanTouch = false
						a.Transparency = 1
						a.Size = isLob and Vector3.new(3.2, 0.35, 3.2) or Vector3.new(2.0, 2.0, 0.6)
						a.Parent = antState.espFolder
						local box = instanceNew("BoxHandleAdornment")
						box.AlwaysOnTop = true
						box.ZIndex = isLob and 7 or 5
						box.Adornee = a
						box.Size = isLob and Vector3.new(3.6, 0.38, 3.6) or Vector3.new(2.2, 2.2, 0.8)
						box.Transparency = isLob and 0.25 or 0.42
						box.Parent = antState.espFolder
						local bb = instanceNew("BillboardGui")
						bb.AlwaysOnTop = true
						bb.LightInfluence = 0
						bb.Size = UDim2.fromOffset(isLob and 104 or 86, isLob and 32 or 26)
						bb.StudsOffset = Vector3.new(0, isLob and 2.2 or 2.4, 0)
						bb.Adornee = a
						bb.Parent = antState.espFolder
						local lbl = instanceNew("TextLabel")
						lbl.BackgroundTransparency = 1
						lbl.Size = UDim2.new(1, 0, 1, 0)
						lbl.Font = Enum.Font.GothamBold
						lbl.TextSize = isLob and 11 or 10
						lbl.TextStrokeTransparency = 0.15
						lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
						lbl.TextColor3 = Color3.new(1, 1, 1)
						lbl.Parent = bb
						e = {anchor = a, box = box, bb = bb, lbl = lbl}
						antState.espEntries[key] = e
						return e
					end
					local function _updateAntESP(nowA, showTok, showLob, lobItems, tokItems)
						if not showTok and not showLob then
							if antState.espFolder then _clearAntESP() end
							return
						end
						if (nowA - antState.lastEspAt) < 0.07 then return end
						antState.lastEspAt = nowA
						local seen = {}
						if showLob and lobItems then
							for i = 1, math.min(#lobItems, 24) do
								local li = lobItems[i]
								local key = "L:" .. tostring(li.key)
								seen[key] = true
								local e = _getAntEspEntry(key, true)
								e.anchor.Position = li.pos
								local isBouncing = (li.state == "bouncing" or (li.bounces or 0) > 0)
								local col = li.safe
									and ((li.rem <= 1.2) and Color3.fromRGB(255, 85, 85)
									or (isBouncing and Color3.fromRGB(230, 125, 255)
									or (li.eta <= 0.6 and Color3.fromRGB(90, 255, 160) or Color3.fromRGB(80, 225, 255))))
									or Color3.fromRGB(255, 120, 40)
								e.box.Color3 = col
								e.lbl.TextColor3 = col
								local tag = li.safe and "LOB" or "LOB!"
								local bTxt = ((li.bounces or 0) > 0) and string.format(" B%d", li.bounces) or ""
								if li.eta > 0.05 then
									e.lbl.Text = string.format("%s%s L:%.1fs\nD:%.1fs", tag, bTxt, li.eta, li.rem)
								else
									e.lbl.Text = string.format("%s%s %.1fs", tag, bTxt, li.rem)
								end
							end
						end
						if showTok and tokItems then
							for i = 1, math.min(#tokItems, 36) do
								local ti = tokItems[i]
								local key = "T:" .. tostring(ti.key)
								seen[key] = true
								local e = _getAntEspEntry(key, false)
								e.anchor.Position = ti.pos
								local col
								if not ti.safe then
									col = Color3.fromRGB(255, 120, 48)
								elseif ti.bucket == "tokenlink" then
									col = Color3.fromRGB(210, 120, 255)
								elseif ti.rem ~= nil and ti.rem <= 1.5 then
									col = Color3.fromRGB(255, 82, 82)
								elseif ti.rem ~= nil and ti.rem <= 3.0 then
									col = Color3.fromRGB(255, 220, 75)
								else
									col = Color3.fromRGB(92, 245, 152)
								end
								e.box.Color3 = col
								e.lbl.TextColor3 = col
								local nm = (ti.bucket == "tokenlink") and "LINK" or (ti.bucket == "bufftoken" and (ti.buff or "BUFF") or (ti.bucket == "priotoken" or ti.bucket == "priotokenloot") and "PRIO" or "TOK")
								if ti.rem ~= nil then
									e.lbl.Text = string.format("%s %.1fs", nm, math.max(0, ti.rem))
								else
									e.lbl.Text = nm
								end
							end
						end
						for k, e in antState.espEntries do
							if not seen[k] then
								if e.box then e.box:Destroy() end
								if e.bb then e.bb:Destroy() end
								if e.anchor then e.anchor:Destroy() end
								antState.espEntries[k] = nil
							end
						end
					end
					local function _evalAntPoint(px, pz, ants, fires, mowers, doorZ, extraD)
						extraD = extraD or 0
						local minClear = 999
						local pen = 0
						local swarmMode = (#ants >= 4)
						local wBuf = (swarmMode and 9.0 or 7.0) + math.min(extraD, 6) * 0.30
						local wallMargin = math.min(px - aMinX, aMaxX - px, pz - aMinZ, aMaxZ - pz)
						if wallMargin < 0 then
							return -1e6, -999
						elseif wallMargin < wBuf then
							pen = pen + (wBuf - wallMargin) * (swarmMode and 6.0 or 4.5)
						end
						-- Corner penalty (stronger during 5+ enemy swarms so we never pin in corners)
						local wx = math.min(px - aMinX, aMaxX - px)
						local wz = math.min(pz - aMinZ, aMaxZ - pz)
						local cLim = swarmMode and 15 or 12
						if wx < cLim and wz < cLim then
							pen = pen + ((cLim - wx) + (cLim - wz)) * (swarmMode and 2.8 or 1.8)
						end
						local softP1, softP2, softRest = 0, 0, 0
						for _, a in ipairs(ants) do
							local ax, az = a.mx or a.px, a.mz or a.pz
							local bx, bz = a.px, a.pz
							local sdx, sdz = bx - ax, bz - az
							local sl2 = sdx * sdx + sdz * sdz
							local uSeg = (sl2 > 0.001) and math.clamp(((px - ax) * sdx + (pz - az) * sdz) / sl2, 0, 1) or 0
							local cpx, cpz = ax + sdx * uSeg, az + sdz * uSeg
							local dx, dz = px - cpx, pz - cpz
							local d = math.sqrt(dx * dx + dz * dz)
							local bdx, bdz = px - ax, pz - az
							local bodyD = math.sqrt(bdx * bdx + bdz * bdz)
							local clr = d - a.rad
							if clr < minClear then minClear = clr end
							if clr < 0 then
								pen = pen + (38 + (-clr) * (a.weight * (swarmMode and 1.15 or 1.25)))
							elseif clr < a.soft then
								local sp = (a.soft - clr) * (a.weight * 0.55)
								if swarmMode then
									if sp >= softP1 then
										softRest = softRest + softP2
										softP2 = softP1
										softP1 = sp
									elseif sp >= softP2 then
										softRest = softRest + softP2
										softP2 = sp
									else
										softRest = softRest + sp
									end
								else
									pen = pen + sp
								end
							end
							if a.kind == "giant" then
								local hitR = (a.bodyRad or 7.2) + 2.4 + math.min(extraD, 6) * 0.25
								local effD = math.min(d, bodyD)
								if effD <= hitR then
									minClear = math.min(minClear, (effD - hitR) - 1.0)
									pen = pen + 165 + (hitR - effD) * 22.0
								end
								local laneR = a.rad + 16
								if bodyD > 0.5 and bodyD < laneR then
									local bux, buz = bdx / bodyD, bdz / bodyD
									local prox = (laneR - bodyD) / laneR
									if a.spd > 1.8 then
										local align = bux * a.dirX + buz * a.dirZ
										if align > 0.10 then
											pen = pen + align * 32.0 * prox
										end
									end
									if a.lookX and a.lookZ and (a.lookX ~= 0 or a.lookZ ~= 0) then
										local lAlign = bux * a.lookX + buz * a.lookZ
										if lAlign > 0.35 then
											pen = pen + lAlign * 22.0 * prox
										end
									end
								end
							elseif d > 0.5 and d < (a.rad + 12) then
								local ux, uz = dx / d, dz / d
								if a.spd > 2.0 then
									local align = ux * a.dirX + uz * a.dirZ
									if a.kind == "flying" then
										local absAlign = math.abs(align)
										if absAlign > 0.50 then
											pen = pen + (absAlign - 0.50) * 18.0
										end
									elseif a.kind == "fire" then
										if align < -0.25 and d < (11 + math.min(extraD, 6) * 0.4) then
											pen = pen + (-align) * 16.0 * ((11 + math.min(extraD, 6) * 0.4 - d) / (11 + math.min(extraD, 6) * 0.4))
										end
									elseif a.attacking and align > 0.25 then
										pen = pen + align * 20.0
									end
								end
								-- Subtle telegraph cone avoidance when a charging mob faces us
								if a.lookX and a.lookZ and (a.lookX ~= 0 or a.lookZ ~= 0) and (a.kind == "army" or a.kind == "fire" or a.kind == "flying") then
									local lAlign = ux * a.lookX + uz * a.lookZ
									if lAlign > 0.72 and d < (a.rad + 7.5) then
										pen = pen + (lAlign - 0.72) * 28.0
									end
								end
							end
						end
						if swarmMode then
							pen = pen + softP1 + softP2 * 0.70 + math.min(softRest * 0.22, 18.0)
						end
						-- Tight accurate Fire damage zone (fires do NOT have a huge hitbox)
						for _, fp in ipairs(fires) do
							local dx = px - fp.x
							local dz = pz - fp.z
							local clr = math.sqrt(dx * dx + dz * dz) - fp.r
							if clr < minClear then minClear = clr end
							if clr < 0 then
								pen = pen + (48 + (-clr) * 11.0)
							elseif clr < 1.5 then
								pen = pen + (1.5 - clr) * 5.0
							end
						end
						-- Dynamic time-to-impact Lawnmower dodging (only block lane as mower approaches; cross perpendicular along Z!)
						local mwZ = 5.8 + math.min(extraD, 6) * 0.45
						local mwBodyHalf = 6.2 + math.min(extraD, 6) * 0.35
						for _, mw in ipairs(mowers) do
							local dzMw = math.abs(pz - mw.z)
							if dzMw < mwZ then
								local relX = px - mw.x
								if mw.spd > 2.0 then
									local ahead = relX * mw.dirX
									local tHit = ahead / mw.spd
									if math.abs(relX) < mwBodyHalf then
										minClear = math.min(minClear, -14)
										pen = pen + 92 + (mwZ - dzMw) * 4.0
									elseif ahead >= -4.5 and tHit <= 1.35 then
										local urg = math.clamp(1.40 - math.max(0, tHit), 0.25, 1.40)
										minClear = math.min(minClear, -10 * urg)
										pen = pen + (44 + urg * 48) + (mwZ - dzMw) * 3.2
									end
								elseif math.abs(relX) < (mwBodyHalf + 3.0) then
									minClear = math.min(minClear, -12)
									pen = pen + 72
								end
							end
						end
						-- Red warning door lane fallback (supports multiple active warning lanes simultaneously)
						if type(doorZ) == "table" then
							for di = 1, #doorZ do
								local dzWarn = math.abs(pz - doorZ[di])
								if dzWarn < mwZ then
									minClear = math.min(minClear, -6)
									pen = pen + 44 + (mwZ - dzWarn) * 1.5
									break
								end
							end
						elseif doorZ and math.abs(pz - doorZ) < mwZ then
							minClear = math.min(minClear, -6)
							pen = pen + 44
						end
						return -pen, minClear
					end
					local function _segMinClear(x1, z1, x2, z2, ants, fires, mowers, doorZ, extraD)
						local dx, dz = x2 - x1, z2 - z1
						local len = math.sqrt(dx * dx + dz * dz)
						local steps = math.max(1, math.min(5, math.ceil(len / 6.0)))
						local worst = 999
						for s = 1, steps do
							local t = s / steps
							local _, c = _evalAntPoint(x1 + dx * t, z1 + dz * t, ants, fires, mowers, doorZ, extraD)
							if c < worst then worst = c end
							if worst < -2 then break end
						end
						return worst
					end
					local function _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, preCurClr)
						local baseSc, minClear = _evalAntPoint(cand.X, cand.Z, ants, fires, mowers, doorZ, extraD)
						if baseSc <= -1e5 then
							return -1e6
						end
						local curClr = preCurClr
						if curClr == nil then
							local _ignSc
							_ignSc, curClr = _evalAntPoint(hrpPos.X, hrpPos.Z, ants, fires, mowers, doorZ, extraD)
						end
						local swarmMode = (#ants >= 4)
						local score = baseSc
						local nx = (cand.X - aCenter.X) / math.max(8, aHalfX * 0.78)
						local nz = (cand.Z - aCenter.Z) / math.max(8, aHalfZ * 0.78)
						local nearGiant = false
						local onGiant = false
						for _, a in ipairs(ants) do
							if a.kind == "giant" then
								local gx, gz = (a.mx or a.px), (a.mz or a.pz)
								local gdx, gdz = cand.X - gx, cand.Z - gz
								if math.sqrt(gdx * gdx + gdz * gdz) < ((a.bodyRad or 7.2) + 14 + extraD) then
									nearGiant = true
								end
								local hgx, hgz = hrpPos.X - gx, hrpPos.Z - gz
								local hgDist = math.sqrt(hgx * hgx + hgz * hgz)
								if hgDist <= ((a.bodyRad or 7.2) + 4.5 + math.min(extraD, 6) * 0.25) then
									onGiant = true
									nearGiant = true
									-- Reward moving decisively farther away from a Giant Ant that is on top of us
									score = score + (math.sqrt(gdx * gdx + gdz * gdz) - hgDist) * 3.8
								end
							end
						end
						local ovalErr = math.abs(math.sqrt(nx * nx + nz * nz) - (swarmMode and 0.76 or 0.85))
						score = score - ovalErr * ((nearGiant or swarmMode) and 1.2 or 5.5)
						local segX = cand.X - hrpPos.X
						local segZ = cand.Z - hrpPos.Z
						local segLen = math.sqrt(segX * segX + segZ * segZ)
						if curClr < 0 then
							-- Already overlapping a hazard (e.g. Giant Ant on us): reward escaping instead of penalizing stepping out
							score = score + (minClear - curClr) * 4.5
							if onGiant and segLen < 6.0 then
								score = score - (6.0 - segLen) * 14.0
							end
						elseif segLen > 3.0 then
							local midClr = _segMinClear(hrpPos.X, hrpPos.Z, cand.X, cand.Z, ants, fires, mowers, doorZ, extraD)
							if midClr < 0 then
								score = score - (24 + (-midClr) * (swarmMode and 6.0 or 5.0))
							elseif swarmMode then
								score = score + math.min(midClr, 14) * 1.15
							end
						end
						if segLen > 0.5 then
							local ux, uz = segX / segLen, segZ / segLen
							if (not onGiant) and (fwdX ~= 0 or fwdZ ~= 0) then
								score = score + (ux * fwdX + uz * fwdZ) * (nearGiant and 1.2 or (swarmMode and 6.0 or 4.5))
							end
							-- Heading hysteresis prevents jitter/oscillation when surrounded (disabled when Giant Ant is on us so we turn immediately)
							if (not onGiant) and (antState.lastDodgeDirX ~= 0 or antState.lastDodgeDirZ ~= 0) then
								local momDot = ux * antState.lastDodgeDirX + uz * antState.lastDodgeDirZ
								if momDot > 0 then
									score = score + momDot * (swarmMode and 9.5 or 4.0)
								elseif momDot < -0.35 and minClear < 10 then
									score = score + momDot * (swarmMode and 12.0 or 5.0)
								end
							end
							-- When swarmed (4+ ants), escape away from the weighted threat centroid toward open arena
							if swarmMode and centX and centZ then
								local ex, ez = hrpPos.X - centX, hrpPos.Z - centZ
								local el = math.sqrt(ex * ex + ez * ez)
								if el > 1.0 then
									score = score + (ux * (ex / el) + uz * (ez / el)) * 9.0
								end
							end
							-- Active perpendicular Z-lane dodge bonus for approaching mowers
							for _, mw in ipairs(mowers) do
								if mw.spd > 2.0 and math.abs(hrpPos.Z - mw.z) < (7.5 + math.min(extraD, 6) * 0.45) then
									local aheadMe = (hrpPos.X - mw.x) * mw.dirX
									if aheadMe >= -4.5 and (aheadMe / mw.spd) <= 1.25 then
										local newDz = math.abs(cand.Z - mw.z)
										if newDz > (math.abs(hrpPos.Z - mw.z) + 2.0) then
											score = score + math.min(newDz, 16) * 1.9
										end
									end
								end
							end
							if (not nearGiant) and minClear >= (swarmMode and 2.0 or 0.8) and lootPts and #lootPts > 0 then
								for _, lp in ipairs(lootPts) do
									local lx = lp.x - hrpPos.X
									local lz = lp.z - hrpPos.Z
									local proj = lx * ux + lz * uz
									if proj >= -1 and proj <= segLen + 9 then
										local perp = math.abs(lx * uz - lz * ux)
										if perp <= 6.5 then
											score = score + lp.w * (lp.isLob and 1.45 or 0.75)
										end
									end
									local ex = lp.x - cand.X
									local ez = lp.z - cand.Z
									local ed = math.sqrt(ex * ex + ez * ez)
									if ed < 18 then
										score = score + lp.w * ((18 - ed) / 18) * (lp.isLob and 1.25 or 1.0)
									end
								end
							end
						end
						score = score + math.min(minClear, 28) * ((nearGiant or swarmMode) and 2.85 or 1.55)
						return score
					end
					-- Reusable per-frame tables & closure to cut GC pressure in Ant Challenge hot loop
					local fires, avoid, mowers, ants, seenMobs, activeDoorZs = {}, {}, {}, {}, {}, {}
					local lootPts, tokCands, lobCands, espLobs, espToks = {}, {}, {}, {}, {}
					local _lastBlacklistPruneAt = 0
					local _extraDNow = 4
					local antEval = {
						ants = ants,
						fires = fires,
						mowers = mowers,
						doorZ = activeDoorZs,
						aMinX = aMinX, aMaxX = aMaxX,
						aMinZ = aMinZ, aMaxZ = aMaxZ,
						aCenter = aCenter,
						extraD = _extraDNow,
						evalPoint = function(px, pz, a, f, m, dz)
							return _evalAntPoint(px, pz, a, f, m, dz, _extraDNow)
						end,
					}
					local _lastAntErrAt = 0
					while u27 and t12 and Humanoid and Humanoid.Health > 0 and v2748(p403, p404) do
						if not RunService.Heartbeat:Wait() then
							break
						end
						local _okAnt, _errAnt = pcall(function()
						-- Stay strictly locked inside Ant Challenge until arena exits (never cancel mid-run for Mondo/etc.)
						p402.cancelled = nil
						t18._inAntChallenge = true
						if not (HumanoidRootPart and HumanoidRootPart.Parent) then return end
						local nowA = os.clock()
						local hrpPos = HumanoidRootPart.Position
						-- Place sprinkler at the start of Ant Challenge (when grounded on Ant Field)
						if not antState.sprinklerPlaced and (nowA - antState.lastSprinklerTryAt) >= 0.55 then
							local eqSp = u60(ClientStatCache.Get, nil, "EquippedSprinkler")
							if not eqSp or eqSp == "" or eqSp == "None" then
								antState.sprinklerPlaced = true
							else
								local hasAntSp = false
								local gFolder = workspace:FindFirstChild("Gadgets")
								if gFolder then
									for _, g in ipairs(gFolder:GetChildren()) do
										local gn = string.lower(tostring(g.Name or ""))
										if string.find(gn, "sprinkler", 1, true) or string.find(gn, "soaker", 1, true) or string.find(gn, "gusher", 1, true) or string.find(gn, "drencher", 1, true) or string.find(gn, "saturator", 1, true) then
											local gp = g:IsA("BasePart") and g.Position or (g:IsA("Model") and ((g.PrimaryPart and g.PrimaryPart.Position) or (g:FindFirstChildWhichIsA("BasePart", true) and g:FindFirstChildWhichIsA("BasePart", true).Position)))
											if gp and gp.X >= aMinX - 10 and gp.X <= aMaxX + 10 and gp.Z >= aMinZ - 10 and gp.Z <= aMaxZ + 10 then
												hasAntSp = true
												break
											end
										end
									end
								end
								if hasAntSp then
									antState.sprinklerPlaced = true
								elseif (Humanoid.FloorMaterial ~= Enum.Material.Air) or (nowA - (antState.enteredAt or nowA)) >= 0.6 then
									antState.lastSprinklerTryAt = nowA
									antState.sprinklerTries = (antState.sprinklerTries or 0) + 1
									pcall(function()
										Events.PlayerActivesCommand:FireServer({
											Name = "Sprinkler Builder"
										})
									end)
									if antState.sprinklerTries >= 2 then
										antState.sprinklerPlaced = true
									end
								end
							end
						end
						local wsA = (Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 8) and Humanoid.WalkSpeed or 28
						local extraD = math.clamp(tonumber(combat.antExtraDist) or 4, 0, 10)
						local wantLobs = (combat.antFarmLobs ~= false)
						local showTokESP = (combat.antTokenESP ~= false)
						local showLobESP = (combat.antLobESP ~= false)
						t177.allowlobs = wantLobs
						if not wantLobs then t1.tasks.lobs = nil end
						local antChallenge2 = combat.stingers and combat.stingers2 and combat.stingers2["Ant Challenge"]
						local antChallenge3 = combat.starsaw and combat.starsaw2 and combat.starsaw2["Ant Challenge"]
						if antChallenge2 or antChallenge3 then
							u140({
								Skip = true,
								Stingers = antChallenge2,
								StarSaw = antChallenge3
							})
						end
						_extraDNow = extraD
						if (nowA - _lastBlacklistPruneAt) >= 2.0 then
							_lastBlacklistPruneAt = nowA
							for bk, expB in antState.lobBlacklist do
								if expB <= nowA then antState.lobBlacklist[bk] = nil end
							end
						end
						-- Live tight fire puddles + Particles fire scan + short Fire Ant trail
						table.clear(fires)
						table.clear(avoid)
						local fRadBase = 3.4 + math.min(extraD, 6) * 0.25
						for k in t18.antfire do
							if k and k.Parent then
								local fPart = k:IsA("BasePart") and k or (k:IsA("Model") and (k.PrimaryPart or k:FindFirstChildWhichIsA("BasePart", true))) or nil
								if fPart then
									local fp = fPart.Position
									if fp.X >= aMinX - 8 and fp.X <= aMaxX + 8 and fp.Z >= aMinZ - 8 and fp.Z <= aMaxZ + 8 and math.abs(fp.Y - hrpPos.Y) < 12 then
										fires[#fires + 1] = {x = fp.X, z = fp.Z, r = fRadBase}
										avoid[fp] = fRadBase + 0.35
									end
								end
							end
						end
						if (nowA - antState.lastFxFireAt) >= 0.18 then
							antState.lastFxFireAt = nowA
							table.clear(antState.fxFires)
							if not antState.cachedParticles or not antState.cachedParticles.Parent then
								antState.cachedParticles = workspace:FindFirstChild("Particles")
							end
							local pfF = antState.cachedParticles
							if pfF then
								for _, ch in ipairs(pfF:GetChildren()) do
									if ch:IsA("BasePart") or ch:IsA("Model") then
										local nmLow = string.lower(ch.Name)
										if string.find(nmLow, "fire", 1, true) or string.find(nmLow, "flame", 1, true) or string.find(nmLow, "ember", 1, true) then
											local fpPart = ch:IsA("BasePart") and ch or (ch.PrimaryPart or ch:FindFirstChildWhichIsA("BasePart", true)) or nil
											if fpPart and fpPart.Parent then
												local fpp = fpPart.Position
												if fpp.X >= aMinX - 8 and fpp.X <= aMaxX + 8 and fpp.Z >= aMinZ - 8 and fpp.Z <= aMaxZ + 8 and math.abs(fpp.Y - hrpPos.Y) < 10 then
													antState.fxFires[#antState.fxFires + 1] = {part = fpPart, r = fRadBase}
												end
											end
										end
									end
								end
							end
						end
						for iF = #antState.fxFires, 1, -1 do
							local fx = antState.fxFires[iF]
							if fx.part and fx.part.Parent then
								local fp = fx.part.Position
								fires[#fires + 1] = {x = fp.X, z = fp.Z, r = fx.r}
								avoid[fp] = fx.r + 0.35
							else
								table.remove(antState.fxFires, iF)
							end
						end
						for ti = #antState.fireTrail, 1, -1 do
							local ft = antState.fireTrail[ti]
							if ft.exp <= nowA then
								table.remove(antState.fireTrail, ti)
							else
								fires[#fires + 1] = {x = ft.x, z = ft.z, r = ft.r}
								avoid[Vector3.new(ft.x, hrpPos.Y, ft.z)] = ft.r
							end
						end
						-- Live moving Lawnmower obstacle tracking (cached folder + wall-spawn inference!)
						table.clear(mowers)
						local mwAvoidR = 6.5 + math.min(extraD, 6) * 0.4
						if not antState.cachedObs or not antState.cachedObs.Parent then
							antState.cachedObs = antChallenge:FindFirstChild("Obstacles")
						end
						local obsFolder = antState.cachedObs
						if obsFolder then
							local _mwPingAt = antState._mwPingAt or 0
							local _mwPingLead = antState._mwPingLead or 0.04
							if (nowA - _mwPingAt) >= 0.5 then
								antState._mwPingAt = nowA
								local _ps = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
								_mwPingLead = math.clamp((tonumber(_ps) or 0.06) * 0.5, 0.015, 0.22)
								antState._mwPingLead = _mwPingLead
							end
							for _, obs in ipairs(obsFolder:GetChildren()) do
								local oPart = obs:IsA("BasePart") and obs or (obs:IsA("Model") and (obs.PrimaryPart or obs:FindFirstChildWhichIsA("BasePart", true))) or nil
								if oPart and oPart.Parent then
									local op = oPart.Position
									local mtr = antState.mowerTrack[oPart]
									if not mtr then
										local initDir = (op.X <= aCenter.X) and 1 or -1
										mtr = {x = op.X, t = nowA, vx = initDir * 24}
										antState.mowerTrack[oPart] = mtr
									end
									local obsVx = mtr.vx
									local dtMw = nowA - mtr.t
									if dtMw >= 0.015 then
										local rvx = (op.X - mtr.x) / dtMw
										if math.abs(rvx) < 180 then
											obsVx = obsVx * 0.30 + rvx * 0.70
										end
										mtr.x, mtr.t, mtr.vx = op.X, nowA, obsVx
									end
									local mvx = obsVx
									local ov = oPart.AssemblyLinearVelocity
									if typeof(ov) == "Vector3" and math.abs(ov.X) < 180 and math.abs(ov.X) > math.abs(obsVx) * 0.85 and math.abs(ov.X) > 1.5 then
										mvx = ov.X
									end
									local mSpd = math.abs(mvx)
									local mDir = (mvx >= 0) and 1 or -1
									if mSpd < 2.0 and (op.X <= aMinX + 10 or op.X >= aMaxX - 10) then
										mDir = (op.X <= aCenter.X) and 1 or -1
										mSpd = 24
									end
									mowers[#mowers + 1] = {x = op.X, z = op.Z, spd = mSpd, dirX = mDir}
									avoid[Vector3.new(op.X, hrpPos.Y, op.Z)] = mwAvoidR
									if mSpd > 2.0 then
										for stepM = 1, 3 do
											local pxM = math.clamp(op.X + mDir * (mSpd * (_mwPingLead + 0.42 * stepM)), aMinX - 4, aMaxX + 4)
											avoid[Vector3.new(pxM, hrpPos.Y, op.Z)] = mwAvoidR
										end
									end
								end
							end
						end
						-- Multi-door warning lane check: keep a warning lane active unless a mower is already in that SAME Z lane
						table.clear(activeDoorZs)
						for _, ln in ipairs({"front", "middle", "back"}) do
							_syncDoorFlag(ln)
							if activeDoors[ln] then
								local dzLane = doorLaneZ[ln]
								local hasLaneMower = false
								for mi = 1, #mowers do
									if math.abs(mowers[mi].z - dzLane) < 7.0 then
										hasLaneMower = true
										break
									end
								end
								if not hasLaneMower then
									activeDoorZs[#activeDoorZs + 1] = dzLane
									for i_ = math.floor(aMinX), math.ceil(aMaxX), 18 do
										avoid[Vector3.new(i_, hrpPos.Y, dzLane)] = mwAvoidR
									end
								end
							end
						end
						local doorZ = (#activeDoorZs > 0) and activeDoorZs or nil
						-- Per-mob classification & tailored evasion parameters (+extraD buffer)
						table.clear(ants)
						table.clear(seenMobs)
						local dangerCount = 0
						local hardDanger = false
						local minRawAntDist = 999
						local minGroundAntDist = 999
						local minFlyingDist = 999
						local minGiantDist = 999
						local centW, centWX, centWZ = 0, 0, 0
						local recordTrail = (nowA - antState.lastTrailAt) >= 0.28
						if recordTrail then antState.lastTrailAt = nowA end
						antState.closestGiant = nil
						antState.giantSafeR = 18.5
						do
							local function _processAntMob(k)
								if not k or not k.Parent or seenMobs[k] then return end
								seenMobs[k] = true
								local tr = antState.mobTrack[k]
								local isGiant, isFlying, isFire, isArmy, isAnt
								if tr and tr.classified then
									isGiant, isFlying, isFire, isArmy, isAnt = tr.isGiant, tr.isFlying, tr.isFire, tr.isArmy, tr.isAnt
								else
									local mName = string.lower(tostring(k.Name or ""))
									isGiant = string.find(mName, "giant ant", 1, true) ~= nil or (string.find(mName, "giant", 1, true) ~= nil and string.find(mName, "ant", 1, true) ~= nil)
									isFlying = string.find(mName, "flying ant", 1, true) ~= nil
									isFire = string.find(mName, "fire ant", 1, true) ~= nil
									isArmy = string.find(mName, "army ant", 1, true) ~= nil
									isAnt = isGiant or isFlying or isFire or isArmy or (string.find(mName, "ant", 1, true) ~= nil)
									if not isAnt then
										antState.mobTrack[k] = {classified = true, isAnt = false}
										return
									end
								end
								if not isAnt then return end
								local mHrp = (tr and tr.hrp and tr.hrp.Parent and tr.hrp) or k:FindFirstChild("HumanoidRootPart") or (k:IsA("Model") and k.PrimaryPart) or k:FindFirstChildWhichIsA("BasePart", true)
								if not mHrp or not mHrp.Parent then return end
								local mp = mHrp.Position
								local yLimA = isGiant and 28 or 18
								if mp.X < aMinX - 20 or mp.X > aMaxX + 20 or mp.Z < aMinZ - 20 or mp.Z > aMaxZ + 20 or math.abs(mp.Y - hrpPos.Y) > yLimA then
									return
								end
								-- Track real bounding box & observed velocity (catches CFrame/tween-moved Giant Ants & attacks!)
								if not tr then
									tr = {x = mp.X, z = mp.Z, y = mp.Y, t = nowA, vx = 0, vz = 0, vy = 0, bodyR = 0, offX = 0, offZ = 0, boxT = -1}
									antState.mobTrack[k] = tr
								end
								tr.classified = true
								tr.isGiant, tr.isFlying, tr.isFire, tr.isArmy, tr.isAnt = isGiant, isFlying, isFire, isArmy, isAnt
								tr.hrp = mHrp
								local boxInterval = isGiant and 0.12 or 0.50
								if (nowA - tr.boxT) >= boxInterval and k:IsA("Model") then
									tr.boxT = nowA
									local okB, bcf, bsz = pcall(function() return k:GetBoundingBox() end)
									if okB and bcf and bsz then
										local horizR = math.max(bsz.X, bsz.Z) * 0.5
										if horizR > 0.5 and horizR < 40 then
											tr.bodyR = horizR
											tr.offX = math.clamp(bcf.Position.X - mp.X, -8, 8)
											tr.offZ = math.clamp(bcf.Position.Z - mp.Z, -8, 8)
										end
									end
								end
								if (not isGiant) and tr.bodyR >= 5.2 then
									isGiant = true
								end
								local mx = mp.X + tr.offX
								local mz = mp.Z + tr.offZ
								local dtM = nowA - tr.t
								local obsVx, obsVz, obsVy = tr.vx, tr.vz, tr.vy or 0
								if dtM >= 0.015 then
									local rvx = (mx - tr.x) / dtM
									local rvz = (mz - tr.z) / dtM
									local rvy = (mp.Y - (tr.y or mp.Y)) / dtM
									local rSpd = math.sqrt(rvx * rvx + rvz * rvz)
									if rSpd < 85 then
										local blend = (rSpd > 0.5) and 0.60 or 0.35
										obsVx = obsVx * (1 - blend) + rvx * blend
										obsVz = obsVz * (1 - blend) + rvz * blend
										obsVy = obsVy * (1 - blend) + rvy * blend
									end
									tr.x, tr.z, tr.y, tr.t, tr.vx, tr.vz, tr.vy = mx, mz, mp.Y, nowA, obsVx, obsVz, obsVy
								end
								local mvx, mvz = obsVx, obsVz
								local okV, mv = pcall(_readVelH, mHrp)
								if okV and typeof(mv) == "Vector3" and mv.Magnitude < 90 then
									local avSpd = math.sqrt(mv.X * mv.X + mv.Z * mv.Z)
									local obSpd = math.sqrt(obsVx * obsVx + obsVz * obsVz)
									if avSpd > obSpd * 0.85 and avSpd > 0.8 then
										mvx, mvz = mv.X, mv.Z
									end
								end
								local spd = math.sqrt(mvx * mvx + mvz * mvz)
								local dirX, dirZ = (spd > 0.5) and (mvx / spd) or 0, (spd > 0.5) and (mvz / spd) or 0
								local lookX, lookZ = 0, 0
								local okL, lv = pcall(_readLookH, mHrp)
								if okL and typeof(lv) == "Vector3" then
									local ll = math.sqrt(lv.X * lv.X + lv.Z * lv.Z)
									if ll > 0.1 then lookX, lookZ = lv.X / ll, lv.Z / ll end
								end
								local attacking = (spd >= 18.0) or (math.abs(obsVy) >= 7.5)
								local bR = tr.bodyR
								local kind, predT, rad, soft, weight, bodyRad
								if isGiant then
									bodyRad = math.max(bR + 1.8, 7.2)
									kind, predT = "giant", 0.62
									rad = math.max(16.0, bR + 11.0) + extraD
									soft = math.max(11.5, bR + 6.5) + math.min(extraD, 6) * 0.5
									weight = 9.0
								elseif isFlying then
									bodyRad = math.max(bR + 1.0, 4.2)
									kind, predT, rad, soft, weight = "flying", 0.44, math.max(9.2, bR + 5.8) + extraD, 7.5 + math.min(extraD, 6) * 0.45, 4.2
								elseif isFire then
									bodyRad = math.max(bR + 1.0, 4.0)
									kind, predT, rad, soft, weight = "fire", 0.34, math.max(8.0, bR + 4.8) + math.min(extraD, 7), 6.5 + math.min(extraD, 6) * 0.4, 3.6
								elseif isArmy then
									bodyRad = math.max(bR + 1.0, 4.0)
									kind, predT, rad, soft, weight = "army", 0.32, math.max(8.2, bR + 5.0) + extraD, 6.8 + math.min(extraD, 6) * 0.4, 3.2
								else
									bodyRad = math.max(bR + 0.8, 3.4)
									kind, predT, rad, soft, weight = "ant", 0.25, math.max(6.2, bR + 3.6) + math.min(extraD, 7), 5.2 + math.min(extraD, 6) * 0.4, 1.8
								end
								if attacking then
									predT = predT + 0.14
								end
								local px = mx + mvx * predT
								local pz = mz + mvz * predT
								ants[#ants + 1] = {
									kind = kind, mx = mx, mz = mz, px = px, pz = pz,
									rad = rad, bodyRad = bodyRad, soft = soft, weight = weight,
									spd = spd, dirX = dirX, dirZ = dirZ, lookX = lookX, lookZ = lookZ,
									attacking = attacking
								}
								-- Guard CURRENT body + predicted position
								avoid[Vector3.new(mx, mp.Y, mz)] = rad
								if spd > 1.5 then
									avoid[Vector3.new(px, mp.Y, pz)] = rad
									if isGiant or attacking then
										avoid[Vector3.new((mx + px) * 0.5, mp.Y, (mz + pz) * 0.5)] = rad
									end
								end
								if isFire then
									local fTrailR = 2.9 + math.min(extraD, 6) * 0.20
									if recordTrail and spd > 2.0 and #antState.fireTrail < 10 then
										antState.fireTrail[#antState.fireTrail + 1] = {x = mx, z = mz, r = fTrailR, exp = nowA + 1.35}
									end
									if spd > 2.5 then
										avoid[Vector3.new(mx - dirX * 5.0, mp.Y, mz - dirZ * 5.0)] = 3.2 + math.min(extraD, 6) * 0.20
									end
								end
								local rdx, rdz = hrpPos.X - mx, hrpPos.Z - mz
								local rawD = math.sqrt(rdx * rdx + rdz * rdz)
								local closingSpd = (rawD > 0.5) and ((mvx * rdx + mvz * rdz) / rawD) or 0
								if rawD < 34 then
									local cw = weight * (34 - rawD) / 34
									centW = centW + cw
									centWX = centWX + mx * cw
									centWZ = centWZ + mz * cw
								end
								if rawD < minRawAntDist then minRawAntDist = rawD end
								if isGiant then
									local gTrigger = math.max(18.0, bR + 13.0) + extraD
									local gCloseTrigger = math.max(24.5, bR + 18.0) + extraD
									if rawD < minGiantDist then
										minGiantDist = rawD
										antState.giantSafeR = math.max(18.0, bR + 12.5) + extraD
										antState.closestGiant = {
											mx = mx, mz = mz, rawD = rawD, rad = rad, bodyRad = bodyRad,
											dirX = dirX, dirZ = dirZ, spd = spd, closingSpd = closingSpd
										}
									end
									if rawD <= gTrigger or (closingSpd > 2.2 and rawD <= gCloseTrigger) then
										hardDanger = true
									end
								elseif isFlying then
									if rawD < minFlyingDist then minFlyingDist = rawD end
									if rawD <= (10.8 + extraD) or (attacking and closingSpd > 6 and rawD <= 18 + extraD) then hardDanger = true end
								else
									if rawD < minGroundAntDist then minGroundAntDist = rawD end
									if (isFire or isArmy) and (rawD <= (9.8 + extraD) or (attacking and closingSpd > 6 and rawD <= 16 + extraD)) then
										hardDanger = true
									elseif rawD <= (8.2 + math.min(extraD, 7)) then
										hardDanger = true
									end
								end
								if rawD <= (rad + 2.5) then
									dangerCount = dangerCount + 1
								end
							end
							for k in t18.mob do
								_processAntMob(k)
							end
							if not antState.cachedMonsters or not antState.cachedMonsters.Parent then
								antState.cachedMonsters = workspace:FindFirstChild("Monsters")
							end
							local monstersF = antState.cachedMonsters
							if monstersF then
								for _, mc in ipairs(monstersF:GetChildren()) do
									_processAntMob(mc)
								end
							end
						end
						local centX, centZ = (centW > 0.01) and (centWX / centW) or nil, (centW > 0.01) and (centWZ / centW) or nil
						-- Update reusable structured threat map (zero per-frame allocations!)
						antEval.doorZ = doorZ
						antEval.extraD = extraD
						t177.antEval = antEval
						t177.avoid = avoid
						local planner = _G._AtlasLobPlanner
						-- Scan Lobs (for ESP and/or MAX collection when antFarmLobs is enabled)
						table.clear(lootPts)
						table.clear(espLobs)
						table.clear(lobCands)
						local espLobsRef = showLobESP and espLobs or nil
						local lobCandsRef = wantLobs and lobCands or nil
						-- Throttled fallback sweep ONLY when LocalFX "Lob" hasn't fired recently
						local fxLobFresh = t18 and t18._lastLobFXAt and (nowA - t18._lastLobFXAt) < 6.0
						if (not fxLobFresh) and (wantLobs or showLobESP) and _G._AtlasTrackLobPart and (nowA - antState.lastLobScanAt) >= 0.45 then
							antState.lastLobScanAt = nowA
							local rejMap = _G._AtlasLobReject
							if not antState.cachedParticles or not antState.cachedParticles.Parent then
								antState.cachedParticles = workspace:FindFirstChild("Particles")
							end
							local pf = antState.cachedParticles
							if pf then
								for _, ch in ipairs(pf:GetChildren()) do
									if (not rejMap or not rejMap[ch]) and (ch:IsA("BasePart") or ch:IsA("Model")) then
										local nmRaw = ch.Name
										if string.find(nmRaw, "Lob", 1, true) or string.find(nmRaw, "lob", 1, true) then
											_G._AtlasTrackLobPart(ch, false)
										else
											local chP = ch:IsA("BasePart") and ch or (ch.PrimaryPart or ch:FindFirstChildWhichIsA("BasePart", true))
											if chP and (not rejMap or not rejMap[chP]) and not chP.Anchored and (tonumber(chP.Transparency) or 0) < 0.85 then
												local dy = chP.Position.Y - hrpPos.Y
												if dy >= 3.2 and dy <= 115 and chP.Position.X >= aMinX - 8 and chP.Position.X <= aMaxX + 8 and chP.Position.Z >= aMinZ - 8 and chP.Position.Z <= aMaxZ + 8 then
													_G._AtlasTrackLobPart(ch, false)
												end
											end
										end
									end
								end
							end
							if not antState.cachedCollectibles or not antState.cachedCollectibles.Parent then
								antState.cachedCollectibles = workspace:FindFirstChild("Collectibles")
							end
							local cfL = antState.cachedCollectibles
							if cfL then
								for _, tk in ipairs(cfL:GetChildren()) do
									if (not rejMap or not rejMap[tk]) and tk:IsA("BasePart") and (tonumber(tk.Transparency) or 0) < 0.85 then
										local dy = tk.Position.Y - hrpPos.Y
										if dy >= 3.2 and dy <= 115 and tk.Position.X >= aMinX - 8 and tk.Position.X <= aMaxX + 8 and tk.Position.Z >= aMinZ - 8 and tk.Position.Z <= aMaxZ + 8 then
											_G._AtlasTrackLobPart(tk, true)
										end
									end
								end
							end
						end
						if (wantLobs or showLobESP) and t18 and t18.predictedLobs then
							for lk, li in t18.predictedLobs do
								local blUntil = antState.lobBlacklist[lk]
								local partInvalid = li and li.Part and (not li.Part.Parent or (li.Part:IsA("BasePart") and (tonumber(li.Part.Transparency) or 0) >= 0.85))
								local isStaleLob = li and (not li.FromFX) and li.State ~= "landed" and (nowA - (li.LastProgressAt or li.UpdatedAt or nowA)) > 0.65
								if not li or not li.LandPos or (li.ExpireAt and li.ExpireAt <= nowA) or partInvalid or isStaleLob then
									t18.predictedLobs[lk] = nil
								elseif blUntil and nowA < blUntil then
									-- Temporarily ignored fake/stalled lob
								elseif not li.Field or li.Field == "Ant Field" then
									local nextLp = li.NextPos or li.LandPos
									local finalLp = li.FinalPos or nextLp
									local remL = math.max(0, (li.ExpireAt or (nowA + 2.0)) - nowA)
									local etaNext = math.max(0, (li.LandAt or nowA) - nowA)
									local etaFinal = math.max(etaNext, (li.FinalAt or li.LandAt or nowA) - nowA)
									local ndx, ndz = nextLp.X - hrpPos.X, nextLp.Z - hrpPos.Z
									local ldNext = math.sqrt(ndx * ndx + ndz * ndz)
									local _, nextClr = _evalAntPoint(nextLp.X, nextLp.Z, ants, fires, mowers, doorZ, extraD)
									local nextSeg = _segMinClear(hrpPos.X, hrpPos.Z, nextLp.X, nextLp.Z, ants, fires, mowers, doorZ, extraD)
									local nextSafe = (nextClr >= 0.0 and nextSeg >= -0.6 and not v122(nextLp, avoid))
									-- For bouncing combo lobs: catch next touch if reachable, else intercept projected final landing spot
									local lp, etaL, ld, endClr, segClr, safe = nextLp, etaNext, ldNext, nextClr, nextSeg, nextSafe
									if (li.Bounces or 0) > 0 then
										local fpx, fpz = finalLp.X - nextLp.X, finalLp.Z - nextLp.Z
										if (fpx * fpx + fpz * fpz) > 12.25 and (not nextSafe or (ldNext / wsA) > etaNext + 0.14) then
											local fdx, fdz = finalLp.X - hrpPos.X, finalLp.Z - hrpPos.Z
											local ldF = math.sqrt(fdx * fdx + fdz * fdz)
											local _, fClr = _evalAntPoint(finalLp.X, finalLp.Z, ants, fires, mowers, doorZ, extraD)
											local fSeg = _segMinClear(hrpPos.X, hrpPos.Z, finalLp.X, finalLp.Z, ants, fires, mowers, doorZ, extraD)
											local fSafe = (fClr >= 0.0 and fSeg >= -0.6 and not v122(finalLp, avoid))
											if fSafe then
												lp, etaL, ld, endClr, segClr, safe = finalLp, etaFinal, ldF, fClr, fSeg, fSafe
											end
										end
									end
									if espLobsRef then
										espLobsRef[#espLobsRef + 1] = {
											key = lk, pos = lp, eta = etaL, rem = remL, safe = safe,
											bounces = li.Bounces or 0, state = li.State
										}
									end
									if wantLobs and safe and (ld / wsA) <= remL + 0.25 and (ld / wsA) <= etaL + 3.2 then
										lobCandsRef[#lobCandsRef + 1] = {
											key = lk, pos = lp, dist = ld, eta = etaL, rem = remL,
											endClr = endClr, segClr = segClr, bounces = li.Bounces or 0,
											fromFX = (li.FromFX == true)
										}
										local urgW = (etaL <= 0.7 or remL <= 1.8) and 26.0 or ((li.Bounces or 0) > 0 and 22.0 or (li.FromFX and 21.0 or 19.0))
										lootPts[#lootPts + 1] = {x = lp.X, z = lp.Z, w = urgW + math.min(endClr, 10) * 0.45, isLob = true}
									end
								end
							end
						end
						if lobCandsRef and #lobCandsRef > 0 then
							t1.tasks.lobs = true
						else
							t1.tasks.lobs = nil
						end
						-- Scan Ant Field tokens (with exact server despawn countdown from t18.tokensmap!)
						table.clear(espToks)
						table.clear(tokCands)
						local espToksRef = showTokESP and espToks or nil
						local antFld = t18 and t18.field and t18.field["Ant Field"]
						local tokMap = t18 and t18.tokensmap
						if antFld then
							for _, bName in ipairs({"tokenlink", "priotokenloot", "priotoken", "bufftoken", "token", "treattoken"}) do
								local bucket = antFld[bName]
								if bucket then
									local wt = (bName == "tokenlink") and 14.0 or ((bName == "priotokenloot" or bName == "priotoken") and 10.5 or (bName == "bufftoken" and 9.0 or (bName == "treattoken" and 3.5 or 5.5)))
									for tk, tv in bucket do
										local tp = (bName == "bufftoken") and (type(tv) == "table" and tv.Position) or tv
										local buffNm = (bName == "bufftoken") and (type(tv) == "table" and tv.Buff) or nil
										if typeof(tp) == "Vector3" and math.abs(tp.Y - hrpPos.Y) < 7 then
											local tm = tokMap and tokMap[tk]
											local remT = (tm and tm[5]) and (tm[5] - nowA) or nil
											if remT == nil or remT > 0.05 then
												local td = Vector3.new(tp.X - hrpPos.X, 0, tp.Z - hrpPos.Z).Magnitude
												local _, tc = _evalAntPoint(tp.X, tp.Z, ants, fires, mowers, doorZ, extraD)
												local safe = (tc >= 0.2 and not v122(tp, avoid))
												if espToks and #espToks < 36 then
													espToks[#espToks + 1] = {key = tk, pos = tp, bucket = bName, buff = buffNm, rem = remT, safe = safe}
												end
												if safe and (remT == nil or (td / wsA) <= remT + 0.08) then
													local segC = (td > 4.0) and _segMinClear(hrpPos.X, hrpPos.Z, tp.X, tp.Z, ants, fires, mowers, doorZ, extraD) or tc
													if segC >= -0.5 then
														tokCands[#tokCands + 1] = {
															key = tk, pos = tp, dist = td, rem = remT, wt = wt,
															clr = tc, bucket = bName
														}
														if #lootPts < 36 then
															lootPts[#lootPts + 1] = {x = tp.X, z = tp.Z, w = wt, isLob = false}
														end
													end
												end
											end
										end
									end
								end
							end
						end
						-- Throttled lightweight ESP update (0ms impact on dodge/collect loop!)
						_updateAntESP(nowA, showTokESP, showLobESP, espLobsRef, espToksRef)
						-- Compute forward oval momentum & flip if threat pack/mower blocks ahead
						local curAng = math.atan2((hrpPos.Z - aCenter.Z) / math.max(1, aHalfZ), (hrpPos.X - aCenter.X) / math.max(1, aHalfX))
						local fwdAng = curAng + antState.kiteSign * 0.55
						local ftx = -math.sin(curAng) * antState.kiteSign
						local ftz = math.cos(curAng) * antState.kiteSign
						local ftLen = math.sqrt(ftx * ftx + ftz * ftz)
						local fwdX, fwdZ = (ftLen > 0.01) and (ftx / ftLen) or 1, (ftLen > 0.01) and (ftz / ftLen) or 0
						if (nowA - antState.lastFlipAt) >= 1.05 and #ants > 0 then
							local fThreat, bThreat = 0, 0
							for _, a in ipairs(ants) do
								local adx = a.px - hrpPos.X
								local adz = a.pz - hrpPos.Z
								local ad = math.sqrt(adx * adx + adz * adz)
								if ad < (28 + extraD) and ad > 0.5 then
									local dot = (adx * fwdX + adz * fwdZ) / ad
									if dot > 0.28 then
										fThreat = fThreat + a.weight * (28 + extraD - ad)
									elseif dot < -0.28 then
										bThreat = bThreat + a.weight * (28 + extraD - ad)
									end
								end
							end
							if fThreat > 28 and fThreat > bThreat * 1.45 then
								antState.kiteSign = -antState.kiteSign
								antState.lastFlipAt = nowA
								fwdX, fwdZ = -fwdX, -fwdZ
								fwdAng = curAng + antState.kiteSign * 0.55
							end
						end
						-- PRIORITY #1: DODGE DAMAGE (tight fires, time-to-impact mowers, warning doors, ants!)
						local nearFire = false
						for _, fp in ipairs(fires) do
							local dxF, dzF = fp.x - hrpPos.X, fp.z - hrpPos.Z
							if math.sqrt(dxF * dxF + dzF * dzF) <= (fp.r + 0.65) then
								nearFire = true
								break
							end
						end
						local nearMower = false
						local mwZ = 5.8 + math.min(extraD, 6) * 0.45
						local mwBodyHalf = 6.2 + math.min(extraD, 6) * 0.35
						for _, mw in ipairs(mowers) do
							if math.abs(hrpPos.Z - mw.z) < mwZ then
								local relX = hrpPos.X - mw.x
								if mw.spd > 2.0 then
									local ahead = relX * mw.dirX
									if math.abs(relX) < mwBodyHalf or (ahead >= -4.5 and (ahead / mw.spd) <= 1.35) then
										nearMower = true
										break
									end
								elseif math.abs(relX) < (mwBodyHalf + 3.0) then
									nearMower = true
									break
								end
							end
						end
						local nearDoor = false
						if doorZ then
							for di = 1, #doorZ do
								if math.abs(hrpPos.Z - doorZ[di]) < mwZ then
									nearDoor = true
									break
								end
							end
						end
						local wallMarginNow = math.min(hrpPos.X - aMinX, aMaxX - hrpPos.X, hrpPos.Z - aMinZ, aMaxZ - hrpPos.Z)
						local criticalDanger = nearFire or nearMower or nearDoor or hardDanger
						local needKite = criticalDanger or (dangerCount >= 3) or (wallMarginNow < (5.5 + math.min(extraD, 6) * 0.35) and minRawAntDist < (15 + extraD))
						-- Helper to grab the best safe lob when not in immediate lethal danger
						local function _pickBestSafeLob(minClrReq, minSegReq)
							if not (lobCandsRef and #lobCandsRef > 0) then return nil end
							local bestL, bestLSc = nil, math.huge
							for i = 1, #lobCandsRef do
								local lc = lobCandsRef[i]
								if lc.endClr >= minClrReq and lc.segClr >= minSegReq then
									local clusterBonus = 0
									for j = 1, #lobCandsRef do
										if i ~= j then
											local lox, loz = lobCandsRef[j].pos.X - lc.pos.X, lobCandsRef[j].pos.Z - lc.pos.Z
											if (lox * lox + loz * loz) <= 324 then clusterBonus = clusterBonus + 0.45 end
										end
									end
									local urgB = (lc.rem <= 2.2) and 1.15 or 0
									local landB = (lc.eta <= 0.70) and 0.65 or 0
									local bncB = (lc.bounces > 0) and 0.45 or 0
									local fxB = lc.fromFX and 0.40 or 0
									local finishT = math.max(lc.dist / wsA, lc.eta)
									local sc = finishT - clusterBonus - urgB - landB - bncB - fxB - math.min(lc.endClr, 14) * 0.05
									if sc < bestLSc then
										bestLSc = sc
										bestL = lc
									end
								end
							end
							return bestL
						end
						if needKite then
							local grabbedSafeLob = false
							-- Even during mild swarming (non-lethal), snag a wide-open lob if completely safe!
							if not criticalDanger then
								local safeLob = _pickBestSafeLob(2.6, 0.5)
								if safeLob then
									if antState.lobChaseKey ~= safeLob.key then
										antState.lobChaseKey = safeLob.key
										antState.lobChaseStartAt = nowA
										antState.lobUnderStartAt = 0
									else
										if safeLob.dist <= 6.0 and safeLob.eta <= 0.05 then
											if antState.lobUnderStartAt == 0 then antState.lobUnderStartAt = nowA end
										else
											antState.lobUnderStartAt = 0
										end
										local underStuckS = (antState.lobUnderStartAt > 0 and (nowA - antState.lobUnderStartAt) >= 1.25)
										local chaseStuckS = ((not safeLob.fromFX or safeLob.eta <= 0.0) and (nowA - antState.lobChaseStartAt) >= 2.8)
										if underStuckS or chaseStuckS then
											antState.lobBlacklist[safeLob.key] = nowA + 8.0
											if t18 and t18.predictedLobs then t18.predictedLobs[safeLob.key] = nil end
											antState.lobChaseKey = nil
											antState.lobUnderStartAt = 0
											safeLob = nil
										end
									end
								end
								if safeLob then
									local tpLob = safeLob.pos
									if (safeLob.eta - safeLob.dist / wsA) >= 0.08 and #tokCands > 0 then
										local bestOpp, bestOppD = nil, math.huge
										for _, tc in ipairs(tokCands) do
											local ox, oz = tc.pos.X - safeLob.pos.X, tc.pos.Z - safeLob.pos.Z
											local d2 = math.sqrt(ox * ox + oz * oz)
											if tc.clr >= 2.0 and ((tc.dist + d2) / wsA) <= (safeLob.eta - 0.03) and tc.dist < bestOppD then
												bestOppD = tc.dist
												bestOpp = tc
											end
										end
										if bestOpp then tpLob = bestOpp.pos end
									end
									local dxL, dzL = tpLob.X - hrpPos.X, tpLob.Z - hrpPos.Z
									local dlL = math.sqrt(dxL * dxL + dzL * dzL)
									if dlL > 0.2 then
										antState.lastDodgeDirX, antState.lastDodgeDirZ = dxL / dlL, dzL / dlL
										antState.lastDodgeAt = nowA
									end
									if planner and planner.setDir then planner.setDir(dxL, dzL) end
									if dlL <= 1.2 and safeLob.eta > 0.05 then
										Humanoid:Move(Vector3.zero, false)
									elseif dlL <= 16.0 and dlL > 0.2 then
										Humanoid:Move(Vector3.new(dxL / dlL, 0, dzL / dlL), false)
									else
										Humanoid:MoveTo(tpLob)
									end
									grabbedSafeLob = true
								end
							end
							if not grabbedSafeLob then
								local _, hrpCurClr = _evalAntPoint(hrpPos.X, hrpPos.Z, ants, fires, mowers, doorZ, extraD)
								local safeToJump = (minFlyingDist > (10.2 + extraD)) and (minGiantDist > (antState.giantSafeR or (18.5 + extraD))) and (not nearMower) and (not nearFire)
								if safeToJump and (t12 and t12.combat and t12.combat.smartdodgejump == true) and minGroundAntDist < (7.8 + extraD * 0.5) and (nowA - antState.lastJumpAt) >= 0.75 and Humanoid then
									antState.lastJumpAt = nowA
									Humanoid.Jump = true
								end
								-- Adaptive ring × 18-angle gap finder (3 rings in critical danger, 2 otherwise; ~50% faster!)
								local bestPt, bestSc = nil, -1e9
								local rCount = criticalDanger and 3 or 2
								for rIdx = 1, rCount do
									local r = (rIdx == 1) and (12 + math.min(extraD, 6) * 0.4) or ((rIdx == 2) and (22 + math.min(extraD, 6) * 0.6) or (34 + math.min(extraD, 6) * 0.7))
									for aIdx = 1, 18 do
										local cx = math.clamp(hrpPos.X + _cos18[aIdx] * r, aMinX, aMaxX)
										local cz = math.clamp(hrpPos.Z + _sin18[aIdx] * r, aMinZ, aMaxZ)
										local cand = Vector3.new(cx, hrpPos.Y, cz)
										local sc = _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClr)
										if sc > bestSc then
											bestSc = sc
											bestPt = cand
										end
									end
								end
								-- Explicit safe gap-lane candidates between active mower/door lanes
								if nearMower or nearDoor then
									for _, safeZ in ipairs({aMinZ + 4, (doorLaneZ.front + doorLaneZ.middle) * 0.5, (doorLaneZ.middle + doorLaneZ.back) * 0.5, aMaxZ - 4}) do
										local cz = math.clamp(safeZ, aMinZ, aMaxZ)
										local cand = Vector3.new(hrpPos.X, hrpPos.Y, cz)
										local sc = _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClr)
										if sc > bestSc then
											bestSc = sc
											bestPt = cand
										end
									end
								end
								-- Explicit perpendicular sidesteps around approaching mowers
								if nearMower then
									for _, mw in ipairs(mowers) do
										if math.abs(hrpPos.Z - mw.z) < mwZ then
											for _, sgn in ipairs({-1, 1}) do
												for _, offZ in ipairs({mwZ + 5.0, mwZ + 11.0}) do
													local cz = math.clamp(mw.z + sgn * offZ, aMinZ, aMaxZ)
													for _, offX in ipairs({0, -mw.dirX * 10, mw.dirX * 6}) do
														local cx = math.clamp(hrpPos.X + offX, aMinX, aMaxX)
														local cand = Vector3.new(cx, hrpPos.Y, cz)
														local sc = _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClr)
														if sc > bestSc then
															bestSc = sc
															bestPt = cand
														end
													end
												end
											end
										end
									end
								end
								-- Explicit direct + lateral sidesteps around charging / overlapping Giant Ants
								local giantOnUs = false
								if antState.closestGiant and antState.closestGiant.rawD <= (antState.closestGiant.rad + 14) then
									local cg = antState.closestGiant
									giantOnUs = (cg.rawD <= ((cg.bodyRad or 7.2) + 4.5 + math.min(extraD, 6) * 0.25))
									local baseAng
									if cg.rawD >= 0.8 then
										baseAng = math.atan2(hrpPos.Z - cg.mz, hrpPos.X - cg.mx)
									elseif cg.spd > 0.5 then
										baseAng = math.atan2(cg.dirX, -cg.dirZ)
									else
										baseAng = math.atan2(aCenter.Z - hrpPos.Z, aCenter.X - hrpPos.X)
									end
									for _, offDeg in ipairs({0, -35, 35, -65, 65, -90, 90, -115, 115}) do
										local ang = baseAng + math.rad(offDeg)
										for _, sr in ipairs({18 + extraD * 0.6, 28 + extraD * 0.8, 40 + extraD}) do
											local cx = math.clamp(hrpPos.X + math.cos(ang) * sr, aMinX, aMaxX)
											local cz = math.clamp(hrpPos.Z + math.sin(ang) * sr, aMinZ, aMaxZ)
											local cand = Vector3.new(cx, hrpPos.Y, cz)
											local sc = _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClr)
											if sc > bestSc then
												bestSc = sc
												bestPt = cand
											end
										end
									end
									-- Emergency fallback if Giant Ant is literally on top of us and bestPt is still jammed too close
									if giantOnUs and (not bestPt or ((bestPt.X - hrpPos.X) ^ 2 + (bestPt.Z - hrpPos.Z) ^ 2) < 36.0) then
										local farPt, farDistSq = nil, -1
										for eIdx = 0, 15 do
											local ang = (eIdx / 16) * math.pi * 2
											local cx = math.clamp(hrpPos.X + math.cos(ang) * 32, aMinX, aMaxX)
											local cz = math.clamp(hrpPos.Z + math.sin(ang) * 32, aMinZ, aMaxZ)
											local gdSq = (cx - cg.mx) ^ 2 + (cz - cg.mz) ^ 2
											if gdSq > farDistSq then
												farDistSq = gdSq
												farPt = Vector3.new(cx, hrpPos.Y, cz)
											end
										end
										if farPt then bestPt = farPt end
									end
								end
								for oIdx = 1, 12 do
									local cx = aCenter.X + _cos12[oIdx] * (aHalfX * 0.70)
									local cz = aCenter.Z + _sin12[oIdx] * (aHalfZ * 0.70)
									local cand = Vector3.new(cx, hrpPos.Y, cz)
									local sc = _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClr)
									if sc > bestSc then
										bestSc = sc
										bestPt = cand
									end
								end
								if bestPt then
									local dxB, dzB = bestPt.X - hrpPos.X, bestPt.Z - hrpPos.Z
									local dlB = math.sqrt(dxB * dxB + dzB * dzB)
									if dlB > 0.25 then
										if giantOnUs or criticalDanger then
											antState.lastDodgeDirX, antState.lastDodgeDirZ = dxB / dlB, dzB / dlB
										else
											antState.lastDodgeDirX = antState.lastDodgeDirX * 0.25 + (dxB / dlB) * 0.75
											antState.lastDodgeDirZ = antState.lastDodgeDirZ * 0.25 + (dzB / dlB) * 0.75
											local nm = math.sqrt(antState.lastDodgeDirX * antState.lastDodgeDirX + antState.lastDodgeDirZ * antState.lastDodgeDirZ)
											if nm > 0.05 then
												antState.lastDodgeDirX, antState.lastDodgeDirZ = antState.lastDodgeDirX / nm, antState.lastDodgeDirZ / nm
											end
										end
										antState.lastDodgeAt = nowA
									end
									if planner and planner.setDir then
										planner.setDir(dxB, dzB)
									end
									-- Never call MoveTo right after Move (MoveTo overwrites Move in Roblox!)
									if (giantOnUs or criticalDanger) and dlB > 0.25 then
										Humanoid:Move(Vector3.new(dxB / dlB, 0, dzB / dlB), false)
									else
										Humanoid:MoveTo(bestPt)
									end
								end
							end
						else
							local moved = false
							-- PRIORITY #2: MAXIMALLY FAST LOBS (with anti-stall blacklist that spares in-flight FromFX lobs!)
							local bestL = _pickBestSafeLob(0.0, -0.6)
							if bestL then
								if antState.lobChaseKey ~= bestL.key then
									antState.lobChaseKey = bestL.key
									antState.lobChaseStartAt = nowA
									antState.lobUnderStartAt = 0
								else
									if bestL.dist <= 6.0 and bestL.eta <= 0.05 then
										if antState.lobUnderStartAt == 0 then antState.lobUnderStartAt = nowA end
									else
										antState.lobUnderStartAt = 0
									end
									local underStuck = (antState.lobUnderStartAt > 0 and (nowA - antState.lobUnderStartAt) >= 1.25)
									local chaseStuck = ((not bestL.fromFX or bestL.eta <= 0.0) and (nowA - antState.lobChaseStartAt) >= 2.8)
									if underStuck or chaseStuck then
										antState.lobBlacklist[bestL.key] = nowA + 8.0
										if t18 and t18.predictedLobs then t18.predictedLobs[bestL.key] = nil end
										antState.lobChaseKey = nil
										antState.lobUnderStartAt = 0
										bestL = nil
									end
								end
							else
								antState.lobChaseKey = nil
								antState.lobUnderStartAt = 0
							end
							if bestL then
								local targetPos = bestL.pos
								local slack = bestL.eta - (bestL.dist / wsA)
								-- Parallel pickup: grab a safe token on the way whenever we have spare time before landing!
								if slack >= 0.08 and #tokCands > 0 then
									local bestOpp, bestOppD = nil, math.huge
									for _, tc in ipairs(tokCands) do
										local d1 = tc.dist
										local ox, oz = tc.pos.X - bestL.pos.X, tc.pos.Z - bestL.pos.Z
										local d2 = math.sqrt(ox * ox + oz * oz)
										if ((d1 + d2) / wsA) <= (bestL.eta - 0.03) and d1 < bestOppD then
											bestOppD = d1
											bestOpp = tc
										end
									end
									if bestOpp then targetPos = bestOpp.pos end
								end
								local dxL, dzL = targetPos.X - hrpPos.X, targetPos.Z - hrpPos.Z
								local dlL = math.sqrt(dxL * dxL + dzL * dzL)
								if dlL > 0.2 then
									antState.lastDodgeDirX, antState.lastDodgeDirZ = dxL / dlL, dzL / dlL
									antState.lastDodgeAt = nowA
								end
								if planner and planner.setDir then
									planner.setDir(dxL, dzL)
								end
								if dlL <= 1.2 and bestL.eta > 0.05 then
									Humanoid:Move(Vector3.zero, false)
								elseif dlL <= 16.0 and dlL > 0.2 then
									Humanoid:Move(Vector3.new(dxL / dlL, 0, dzL / dlL), false)
								else
									Humanoid:MoveTo(targetPos)
								end
								moved = true
							end
							-- PRIORITY #3: FAST NORMAL TOKENS (ranked by type, despawn urgency, sweep cluster, distance!)
							if not moved and #tokCands > 0 then
								local bestT, bestTSc = nil, -1e9
								for i = 1, #tokCands do
									local tc = tokCands[i]
									local ux, uz = 0, 0
									if tc.dist > 0.3 then
										ux, uz = (tc.pos.X - hrpPos.X) / tc.dist, (tc.pos.Z - hrpPos.Z) / tc.dist
									end
									local hits = 0
									if tc.dist > 0.5 then
										for j = 1, #tokCands do
											if i ~= j then
												local o = tokCands[j]
												local ox, oz = o.pos.X - hrpPos.X, o.pos.Z - hrpPos.Z
												local proj = ox * ux + oz * uz
												if proj >= 0 and proj <= tc.dist + 8 then
													if math.abs(ox * uz - oz * ux) <= 5.0 then
														hits = hits + 1
													end
												end
											end
										end
									end
									local urgB = (tc.rem ~= nil and tc.rem <= 2.2) and ((2.2 - tc.rem) * 3.8) or 0
									local sc = tc.wt + hits * 4.5 + urgB - tc.dist * 0.42 + math.min(tc.clr, 12) * 0.3
									if sc > bestTSc then
										bestTSc = sc
										bestT = tc
									end
								end
								if bestT then
									if planner and planner.setDir then
										planner.setDir(bestT.pos.X - hrpPos.X, bestT.pos.Z - hrpPos.Z)
									end
									Humanoid:MoveTo(bestT.pos)
									moved = true
								end
							end
							-- Fallback: smooth forward inner oval cruise biased toward safe loot
							if not moved then
								local bestPt = Vector3.new(
									aCenter.X + math.cos(fwdAng) * (aHalfX * 0.70),
									hrpPos.Y,
									aCenter.Z + math.sin(fwdAng) * (aHalfZ * 0.70)
								)
								local _, hrpCurClrFall = _evalAntPoint(hrpPos.X, hrpPos.Z, ants, fires, mowers, doorZ, extraD)
								local bestSc = _scoreAntPos(bestPt, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClrFall)
								for dStep = -1, 1 do
									local ang = fwdAng + dStep * 0.35
									local cand = Vector3.new(
										aCenter.X + math.cos(ang) * (aHalfX * 0.70),
										hrpPos.Y,
										aCenter.Z + math.sin(ang) * (aHalfZ * 0.70)
									)
									local sc = _scoreAntPos(cand, hrpPos, ants, fires, mowers, doorZ, lootPts, fwdX, fwdZ, extraD, centX, centZ, hrpCurClrFall)
									if sc > bestSc then
										bestSc = sc
										bestPt = cand
									end
								end
								if planner and planner.setDir then
									planner.setDir(bestPt.X - hrpPos.X, bestPt.Z - hrpPos.Z)
								end
								Humanoid:MoveTo(bestPt)
							end
						end
						end)
						if not _okAnt and t6 and (os.clock() - _lastAntErrAt) >= 2.0 then
							_lastAntErrAt = os.clock()
							t6.error("AntChallenge: " .. tostring(_errAnt))
						end
					end
					if Humanoid and Humanoid.Parent then
						pcall(function() Humanoid:Move(Vector3.zero, false) end)
					end
					t18._inAntChallenge = false
					t18._lastInAntAt = nil
					t1.task1 = _prevAntTask
					if u65 == "Ant Field" then
						u65 = nil
					end
					if t18.sprinklers == "Ant Field" then
						t18.sprinklers = nil
					end
					if antState.destroyConn then
						pcall(function() antState.destroyConn:Disconnect() end)
						antState.destroyConn = nil
					end
					_clearAntESP()
					if t18 and t18.predictedLobs then
						for lk, li in t18.predictedLobs do
							if li and (li.Field == "Ant Field" or not li.Field) then
								t18.predictedLobs[lk] = nil
							end
						end
					end
					t1.tasks.lobs = nil
					for i_ = 1, 3 do
						t10:Cancel("left" .. i_)
						t10:Cancel("right" .. i_)
					end
					t10:Cancel("antchallenge")
					return true
				end
				t3.antchallenge = function()
					u2747 = nil
					t1:Cancel("antchallenge", t12.combat.ant, t1.task1, "cancelled", true)
				end
				t1:Add("antchallenge", function(p405)
					if u2747 then
						if os.clock() < u2747 then
							return
						end
					end
					if u108 < 20 then
						u2747 = os.clock() + 300
						return
					end
					u2747 = nil
					local antChallenge = workspace.Toys["Ant Challenge"]
					if antChallenge.Busy.Value then
						u2747 = os.clock() + 30
						return
					end
					local v2771 = u60(ClientStatCache.Get)
					if (v2771.Eggs.AntPass or 0) ~= 0 then
						t6.status(nil, "Doing", "Ant Challenge")
						if v142(p405, "Ant Challenge") or not v133(p405, antChallenge.Platform.Position, "Ant Challenge") then
							return true
						end
						local now2 = os.clock()
						local v2773 = 2
						while not p405.cancelled and os.clock()- now2 < v2773 do
							RunService.Heartbeat:Wait()
						end
						if antChallenge.Busy.Value then
							u2747 = os.clock() + 30
							return
						end
						u60(t11.Toys, LocalPlayer, antChallenge)
						local now3 = os.clock()
						while os.clock()- now3 < 6 and not antChallenge.Busy.Value do
							RunService.Heartbeat:Wait()
						end
						local _antMin = t18 and t18._antMin
						local _antMax = t18 and t18._antMax
						if antChallenge.Busy.Value and _antMin and _antMax then
							local tpWait = os.clock()
							while os.clock() - tpWait < 2.5 and HumanoidRootPart and HumanoidRootPart.Parent do
								local pNow = HumanoidRootPart.Position
								if pNow.X >= _antMin.X and pNow.X <= _antMax.X and pNow.Y >= _antMin.Y and pNow.Y <= _antMax.Y and pNow.Z >= _antMin.Z and pNow.Z <= _antMax.Z then
									if t18 then
										t18._inAntChallenge = true
										t18._lastInAntAt = os.clock()
									end
									break
								end
								RunService.Heartbeat:Wait()
							end
						end
						return true
					end
					if t12.combat.antpass then
						if (v2771.Eggs.Ticket or 0) >= 10 then
							if u112(p405, {
									Name = "Ant Pass Dispenser",
									Position = workspace.Toys["Ant Pass Dispenser"].Platform.Position
								}) then
								return true
							end
							local now2 = os.clock()
							while not p405.cancelled and os.clock()- now2 < 4 do
								if (u60(ClientStatCache.Get, nil, {
										"Eggs",
										"AntPass"
									}) or 0) == 0 then
									RunService.Heartbeat:Wait()
									continue
								end
								break
							end
							return true
						end
					end
					u2747 = os.clock() + 300
				end, nil, "antchallenge")
			end
			t150 = {}
			if t18 then t18._toyMeta = t150 end
			t151 = {}
			u2206 = nil
			u2207 = nil
			do
				local t178 = {
					Samovar = 10,
					["Snow Machine"] = 10,
					["Treat Dispenser"] = 10,
					["Memory Match"] = 10,
					["Sprout Summoner"] = 15,
					["Mythic Meteor Shower"] = 15,
					["Mega Memory Match"] = 15,
					["Beesmas Feast"] = 15,
					["Strawberry Dispenser"] = 15,
					["Honeyday Candles"] = 15,
					["Glue Dispenser"] = 20,
					["Free Ant Pass Dispenser"] = 20,
					["Sticker Printer"] = 25,
					["Onett's Lid Art"] = 30,
					["Night Memory Match"] = 30,
					["Free Robo Pass Dispenser"] = 30,
					["Extreme Memory Match"] = 35,
					["Coconut Dispenser"] = 35
				}
				v2208 = function(p406)
					local v2777 = t178[p406]
					if v2777 and u108 < v2777 then
						return false
					end
					if p406 == "Coconut Dispenser" then
						if v137("CoconutCrab") then
							return false
						end
					end
					if p406 == "Night Memory Match" and Lighting.ClockTime < 19 and Lighting.ClockTime > 5 and Humanoid.WalkSpeed > 50 then
						return false
					end
					if (p406 == "Mythic Meteor Shower" or p406 == "Free Royal Jelly Dispenser" or p406 == "Gummy Beacon") and not t12.vars.cannon then
						return false
					end
					if not (p406 ~= "Strawberry Dispenser" and p406 ~= "Honeyday Candles" or t2.gates.RedHQ) then
						return false
					end
					if p406 == "Blueberry Dispenser" and not t2.gates.BlueHQ then
						return false
					end
					return true
				end
				if t18 then t18._canUseToy = v2208 end
			end
		end
		local function v2778(p407)
			if not t12.toys.printereggs then
				return
			end
			for k in t12.toys.printereggs do
				local v2780 = p407.Eggs[string.gsub(string.gsub(k, " Egg", ""), " ", "")]
				if v2780 and v2780 > 0 then
					return k
				end
			end
		end
		local function v2781()
			local n71 = 0
			for _ in t18.sprout do
				n71 += 1
			end
			return n71
		end
		local function v2784(p408, p409, p410, p411, p412)
			local v2785
			local v2786
			local v2787
			local v2788
			for k, v in p410 do
				if p408.cancelled then
					return
				end
				local Position2 = k == "Glue Dispenser" and workspace.Toys["Gummy Bee Claimer"].Platform.Position or v
				local magnitude
				local v2793
				if p412 then
					magnitude = p411[p412][k]
				else
					v2793 = u130(p408, p409, Position2, t12.vars.cannon)
					if p408.cancelled then
						return
					end
					if v2793 then
						magnitude = 0
						for i_, v2 in ipairs(v2793) do
							magnitude +=(v2.Position -(i_ == 1 and p409 or v2793[i_ - 1].Position)).magnitude
						end
					end
				end
				if not v2788 or magnitude and magnitude < v2788 then
					v2788 = magnitude
					v2785 = k
					v2787 = v
					v2786 = v2793
				end
			end
			return v2785, v2787, v2786
		end
		do
			local function v2796(p413, p414)
				local t179 = {}
				local Position2 = HumanoidRootPart.Position
				local Both
				local s11
				if t12.vars.movement == "Walk" then
					if t12.vars.cannon and t12.vars.jumpshortcuts then
						Both = t28.Both
					elseif t12.vars.cannon then
						Both = t28.Cannon
					elseif t12.vars.jumpshortcuts then
						Both = t28.Jump
					else
						Both = t28.Default
					end
				end
				if p414["Night Memory Match"] then
					local Position3 = workspace.Toys["Night Memory Match"].Platform.Position
					p414["Night Memory Match"] = nil
					Position2 = Position3
					s11 = "Night Memory Match"
					table.insert(t179, {
						Name = "Night Memory Match",
						Position = Position3
					})
				end
				local mmDeferred = {}
				while next(p414) do
					if p413.cancelled then
						return
					end
					-- Defer regular Memory Match toys until dispensers/clock/sprout summoner are done
					local nonMM = {}
					local hasNonMM = false
					for k, v in p414 do
						if string.find(k, "Memory Match", 1, true) then
							mmDeferred[k] = v
						else
							nonMM[k] = v
							hasNonMM = true
						end
					end
					local pool = hasNonMM and nonMM or mmDeferred
					if not hasNonMM then
						mmDeferred = {}
					end
					local v2802, v2803, v2804 = v2784(p413, Position2, pool, Both, s11)
					if not v2802 then
						return
					end
					local Position3 = v2802 == "Glue Dispenser" and LocalPlayer.SpawnPos.Value.Position
					Position2 = Position3 or v2803
					p414[v2802] = nil
					mmDeferred[v2802] = nil
					s11 = v2802
					table.insert(t179, {
						Name = v2802,
						Waypoints = v2804,
						Position = v2803
					})
				end
				return t179
			end
			local function v2806(p415)
				local t180 = {}
				local v2808
				local v2809
				for k, v in t150 do
					local v2812 = v[1]
					local v2813 = v[2]
					local v2814
					local StickerPrinter
					if k == "Sticker Printer" then
						StickerPrinter = p415.SystemTimes.StickerPrinter
					elseif v2813 and p415.ToyPlaytimes then
						StickerPrinter = p415.ToyPlaytimes[k]
					else
						StickerPrinter = p415.ToyTimes[k]
					end
					if v2813 and StickerPrinter then
						local v2816 =(u60(t11.StatTools.GetTotalPlaytime, p415, true) or 0)- StickerPrinter
						if v2816 < v2813 then
							v2814 = v2813 - v2816
						end
					elseif StickerPrinter then
						local v2817 = os.time()- StickerPrinter
						if v2817 < v2812 then
							v2814 = v2812 - v2817
						end
					end
					local v2818 = v[3]
					if v2814 then
						v2809 = v2809 and math.min(v2809, v2814) or v2814
					elseif k == "Glue Dispenser" and not p415.Eggs.Gumdrops or k == "Sticker Printer" and not v2778(p415) then
						v2809 = v2809 and math.min(v2809, 30) or 30
					elseif v2208(k) and (not v2818 or u60(t11.StatReqs, p415, v2818)) then
						local v2819 = workspace.Toys[k]
						local v2820, v2821 = u60(ButtonText, LocalPlayer, v2819)
						if v2820 and v2821 ~= "Red" then
							v2808 = true
							t180[k] = v2819.Platform.Position
						else
							v2809 = v2809 and math.min(v2809, 30) or 30
						end
					else
						v2809 = v2809 and math.min(v2809, 300) or 300
					end
				end
				return v2808, v2809, t180
			end
			u112 = function(p416, p417)
				if p417.Name ~= "Glue Dispenser" and (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p416) then
					return true
				end
				local Name = p417.Name
				local v2823
				if Name == "Sticker Printer" then
					local v2824 = u60(ClientStatCache.Get)
					v2823 = v2778(v2824)
					if not v2823 then
						return "skip"
					end
					t6.status(nil, "Doing", Name, "(" .. v2823 .. ")")
				else
					t6.status(nil, "Doing", p417.Name)
				end
				if Name == "Glue Dispenser" and not handlers["Glue Dispenser"](p416, p417.Position) then
					return true
				elseif Name == "Night Memory Match" then
					local okMM = v133(p416, p417.Position, Name, p417.Waypoints, true)
					if not okMM and not p416.cancelled then
						task.wait(0.5)
						okMM = v133(p416, p417.Position, Name, nil, true)
					end
					if not okMM then return true end
				elseif Name ~= "Glue Dispenser" and not v133(p416, p417.Position, Name, p417.Waypoints, true) then
					return true
				end
				if Name == "Sticker Printer" then
					Events.StickerPrinterActivate:FireServer(v2823)
					local v2825 = debug.getupvalue(require(ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).RunTest, 1)
					local now2 = os.clock()
					while true do
						if v2825.IsAnimating or not (os.clock()- now2 < 5) then
							return
						end
						if p416.cancelled then
							break
						end
						RunService.Heartbeat:Wait()
					end
					return true
				end
				local v2827 = workspace.Toys[Name]
				local platObj = v2827 and v2827:FindFirstChild("Platform")
				local platPos = (platObj and platObj:IsA("BasePart") and platObj.Position) or p417.Position
				local v2828, v2829 = u60(ButtonText, LocalPlayer, v2827)
				if not v2828 or v2829 == "Red" then
					return "skip"
				end
				-- Ensure the player is squarely on the pad before pressing the toy button
				if platPos and HumanoidRootPart and Humanoid then
					local stepStart = os.clock()
					while not p416.cancelled and (os.clock() - stepStart) < 1.2 do
						local hp = HumanoidRootPart.Position
						local hDist = Vector3.new(platPos.X - hp.X, 0, platPos.Z - hp.Z).Magnitude
						if hDist <= 4.5 then
							break
						end
						Humanoid:MoveTo(Vector3.new(platPos.X, hp.Y, platPos.Z))
						RunService.Heartbeat:Wait()
					end
					if p416.cancelled then
						return true
					end
				end
				local n72 = 0
				if Name == "Sprout Summoner" and t12.sprouts.enabled then
					for _ in t18.sprout do
						n72 += 1
					end
				end
				u60(t11.Toys, LocalPlayer, v2827)
				if Name ~= "Ant Pass Dispenser" then
					if Name ~= "Robo Pass Dispenser" and Name ~= "Blue Portal" and Name ~= "Red Portal" then
						-- Bounded wait with retry/re-step so toys (especially Beesmas Feast) never hang forever
						local waitStart = os.clock()
						local lastRetry = waitStart
						local retries = 0
						while v2828 and v2829 ~= "Red" do
							if p416.cancelled then
								return true
							end
							local nowW = os.clock()
							if (nowW - waitStart) >= 4.0 then
								return "skip"
							end
							if retries < 3 and (nowW - lastRetry) >= 0.85 then
								lastRetry = nowW
								retries += 1
								if platPos and HumanoidRootPart and Humanoid then
									local hp = HumanoidRootPart.Position
									if Vector3.new(platPos.X - hp.X, 0, platPos.Z - hp.Z).Magnitude > 4.5 then
										Humanoid:MoveTo(Vector3.new(platPos.X, hp.Y, platPos.Z))
									end
								end
								u60(t11.Toys, LocalPlayer, v2827)
							end
							v2828, v2829 = u60(ButtonText, LocalPlayer, v2827)
							RunService.Heartbeat:Wait()
						end
						if Name == "Honey Wreath" or Name == "Beesmas Feast" or Name == "Honeyday Candles" or Name == "Samovar" or Name == "Stockings" or Name == "Onett's Lid Art" then
							local prevPrio = t1.task1 and t1.task1.priority or t1.priority.toys
							if t1.task1 then t1.task1.priority = 0 end
							local function _restoreToyPrio()
								if t1.task1 then
									t1.task1.priority = t1.priority.toys or prevPrio
								end
							end
							local now2
							local v2833
							local now3 = os.clock()
							if Name ~= "Stockings" then
								local cutWaitCap = (Name == "Beesmas Feast") and 3.5 or 3.0
								while not p416.cancelled do
									if os.clock() - now3 < cutWaitCap then
										if RunService.Heartbeat:Wait() then
											local okUp, upTbl = pcall(debug.getupvalue, t11.CameraCutScenes, 3)
											local v2835 = (okUp and type(upTbl) == "table") and upTbl[1] or nil
											if type(v2835) == "table" and not v2835.Completed then
												local sDur = tonumber(v2835.ShowDur)
												local stTick = tonumber(v2835.StartTick) or 0
												local durOk = (Name ~= "Beesmas Feast") or (sDur == nil) or (math.abs(sDur - 0.41) <= 0.15)
												if durOk and (os.time() - stTick) < 5 then
													v2833 = v2835
													break
												end
											end
											continue
										end
									end
									break
								end
								if v2833 then
									local now4 = os.clock()
									while not (p416.cancelled or v2833.Completed or not (os.clock() - now4 < 5)) do
										RunService.Heartbeat:Wait()
									end
								end
								now3 = os.clock()
							end
							local t181 = {
								origin = HumanoidRootPart.Position,
								range = 25,
								loot = true,
								loot2 = true,
								ignoreflower = true,
								ignorefield = true,
								ignoremask = true,
								ignoremats = true,
								ignoreprio = true,
								ignorestatus = true,
							}
							if Name ~= "Onett's Lid Art" then
								t181.ignoreheight = true
							end
							while not p416.cancelled and os.clock() - now3 < 5 do
								if RunService.Heartbeat:Wait() then
									if v143("toys", t181) then
										if Name == "Stockings" then
											wait(0.25)
										end
										now2 = os.clock()
									end
									if not now2 or not (os.clock() - now2 > 0.25) then
										continue
									end
								end
								break
							end
							_restoreToyPrio()
							if p416.cancelled then
								return true
							end
						elseif Name == "Snow Machine" then
							-- Priority: Meteor Shower > Snow Machine > Honeystorm (cached high-yield snowflake sweep)
							t18._snowMachineActive = true
							local _smColRef, _smPartRef = nil, nil
							local _smCntAt, _smCountsCache, _smFirstCache = -1, {}, {}
							local function _countSnowflakesByField(originPos)
								local nowC = os.clock()
								if (nowC - _smCntAt) < 0.45 and next(_smCountsCache) ~= nil then
									return _smCountsCache, _smFirstCache
								end
								_smCntAt = nowC
								local counts, firstPos = {}, {}
								if not _smColRef or not _smColRef.Parent then _smColRef = workspace:FindFirstChild("Collectibles") end
								if not _smPartRef or not _smPartRef.Parent then _smPartRef = workspace:FindFirstChild("Particles") end
								local col = _smColRef
								if col then
									for _, ch in ipairs(col:GetChildren()) do
										if ch:IsA("BasePart") and ch.Transparency < 0.78 then
											local fd = ch:FindFirstChild("FrontDecal") or ch:FindFirstChild("BackDecal") or ch:FindFirstChildOfClass("Decal")
											if fd and string.find(tostring(fd.Texture), "6087969886", 1, true) then
												local fn = v67(ch.Position)
												if fn then
													counts[fn] = (counts[fn] or 0) + 1
													if not firstPos[fn] then firstPos[fn] = ch.Position end
												end
											end
										end
									end
								end
								local parts = _smPartRef
								if parts then
									for _, ch in ipairs(parts:GetChildren()) do
										if ch:IsA("BasePart") and ch.Transparency < 0.9 and string.find(ch.Name, "Snowflake", 1, true) then
											local fn = v67(ch.Position)
											if fn then
												counts[fn] = (counts[fn] or 0) + 1
												if not firstPos[fn] then firstPos[fn] = ch.Position end
											end
										end
									end
								end
								if t18.snowflake then
									for _, info in t18.snowflake do
										if info and info.Pos and (not info.End or info.End > nowC) then
											local fn = info.Field or v67(info.Pos)
											if fn then
												counts[fn] = (counts[fn] or 0) + 1
												if not firstPos[fn] then firstPos[fn] = info.Pos end
											end
										end
									end
								end
								_smCountsCache, _smFirstCache = counts, firstPos
								return counts, firstPos
							end
							local function _pickNextSnowField(curField, visited, minCount)
								local counts, firstPos = _countSnowflakesByField(HumanoidRootPart.Position)
								local bestF, bestScore = nil, -1
								for fn, cnt in counts do
									if fn ~= curField and not (visited and visited[fn]) and cnt >= (minCount or 1) and firstPos[fn] then
										local d = (firstPos[fn] - HumanoidRootPart.Position).Magnitude
										if d <= 260 then
											local sc = cnt * 14 - d * 0.22
											if sc > bestScore then
												bestScore = sc
												bestF = fn
											end
										end
									end
								end
								return bestF, bestF and counts[bestF] or 0
							end
							t1.task1.priority = t1.priority.puffshrooms
							t19.sprout["6087969886"] = true
							local visitedSnow = {}
							local targetField = "Blue Flower Field"
							local bestInit = _pickNextSnowField(nil, nil, 1)
							if bestInit then targetField = bestInit end
							local t182 = {
								loot = true,
								ignoremask = true,
								ignoremats = true,
								ignoreconvert = true,
								ignorestatus = true
							}
							local skipSF = {}
							local findSF = _G._AtlasFindBestSnowflake
							local updateSF = _G._AtlasUpdateSnowflakePrediction
							local blackSF = _G._AtlasBlacklistSnowflake
							local staleSF = _G._AtlasCheckSnowflakeStale
							local totalStart = os.clock()
							while not p416.cancelled and targetField and (os.clock() - totalStart < 90) do
								if (t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors) or _G._AtlasSuperLootLock then
									break -- Meteor Shower / P3 Super Loot beats Snow Machine
								end
								visitedSnow[targetField] = true
								v123(targetField)
								local now2, lastAny = os.clock(), os.clock()
								while not p416.cancelled and os.clock() - now2 < 42 do
									if (t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors) or _G._AtlasSuperLootLock then
										break
									end
									if not RunService.Heartbeat:Wait() then break end
									local tNow = os.clock()
									local sfTarget = nil
									if findSF then
										local okS, resS = pcall(findSF, HumanoidRootPart.Position, 260, tNow, skipSF)
										if okS then sfTarget = resS end
									end
									if sfTarget then
										lastAny = tNow
										local chaseKey = sfTarget.Part or sfTarget.Key
										if sfTarget.Field and sfTarget.Field ~= targetField then
											targetField = sfTarget.Field
											visitedSnow[targetField] = true
											v123(targetField)
										end
										local hrpStart = HumanoidRootPart.Position
										if (sfTarget.Pos - hrpStart).Magnitude > 30 or math.abs(hrpStart.Y - sfTarget.Pos.Y) > 10 then
											local navOk = v133(p416, sfTarget.Pos, sfTarget.Field or "Snowflake")
											if not navOk then
												if blackSF then pcall(blackSF, sfTarget.Part, sfTarget.Pos, os.clock()) end
												if chaseKey then skipSF[chaseKey] = true end
												continue
											end
										end
										local chaseStart = os.clock()
										local lastReeval = chaseStart
										local failedPick = false
										local switched = false
										local isSimpleSF = (sfTarget.Part ~= nil and sfTarget.IsGrounded == true)
										local simpleSFBest = math.huge
										local simpleSFProgAt = chaseStart
										local maxWait = isSimpleSF and 2.5 or math.clamp((sfTarget.LandAt - chaseStart) + 2.0, 1.5, 8.0)
										while not p416.cancelled and (os.clock() - chaseStart) < maxWait do
											if (t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors) or _G._AtlasSuperLootLock then
												switched = true
												break
											end
											if not RunService.Heartbeat:Wait() then break end
											local cNow = os.clock()
											local hrpPos = HumanoidRootPart.Position
											if isSimpleSF then
												if not sfTarget.Part.Parent or sfTarget.Part.Transparency >= 0.50 or (sfTarget.Part.LocalTransparencyModifier and sfTarget.Part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[sfTarget.Part]) then
													lastAny = cNow
													break
												end
												local tp = sfTarget.Part.Position
												if _G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(tp) then
													failedPick = true
													break
												end
												local sdx, sdz = tp.X - hrpPos.X, tp.Z - hrpPos.Z
												local sDistSq = sdx * sdx + sdz * sdz
												local sDistG = math.sqrt(sDistSq)
												if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(sDistG, nil) and _G._AtlasInstantCloseGlider and Character and Character:FindFirstChild("Glider") then
													_G._AtlasInstantCloseGlider(0.9)
												end
												if sDistSq <= 10.24 and math.abs(tp.Y - hrpPos.Y) <= 6.0 then
													lastAny = cNow
													break
												end
												local sDist = math.sqrt(sDistSq)
												if sDist <= simpleSFBest - 0.5 then
													simpleSFBest = sDist
													simpleSFProgAt = cNow
												elseif (cNow - simpleSFProgAt) >= 0.45 then
													failedPick = true
													break
												end
												Humanoid:MoveTo(tp)
												continue
											end
											if (cNow - lastReeval) >= 0.12 and findSF then
												lastReeval = cNow
												local okB, better = pcall(findSF, hrpPos, 260, cNow, skipSF)
												if okB and better then
													local bKey = better.Part or better.Key
													if bKey and bKey ~= chaseKey and ((better.Score + 0.30) < (sfTarget.Score or math.huge) or (better.Dist + 7) < (sfTarget.Pos - hrpPos).Magnitude) then
														switched = true
														break
													end
												end
											end
											local destPos, landAt, grounded = sfTarget.Pos, sfTarget.LandAt, sfTarget.IsGrounded
											local stillValid = true
											if sfTarget.Part then
												if not sfTarget.Part.Parent or sfTarget.Part.Transparency >= 0.50 or (sfTarget.Part.LocalTransparencyModifier and sfTarget.Part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[sfTarget.Part]) or (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(sfTarget.Part.Position)) then
													stillValid = false
												elseif updateSF then
													local lp, lf, la, ig = updateSF(sfTarget.Part, cNow)
													destPos, landAt, grounded = lp, la, ig
													sfTarget.Pos, sfTarget.LandAt, sfTarget.IsGrounded = lp, la, ig
													if lf then sfTarget.Field = lf end
													if ig then isSimpleSF = true end
												end
											elseif sfTarget.Key and t18.snowflake and not t18.snowflake[sfTarget.Key] then
												stillValid = false
											end
											if not stillValid then
												lastAny = cNow
												break
											end
											if Vector3.new(destPos.X - hrpPos.X, 0, destPos.Z - hrpPos.Z).Magnitude > 3.2 then
												if u134(nil, p416, destPos, 3) then
													failedPick = true
													break
												end
											else
												if grounded or cNow > landAt + 1.35 then
													lastAny = cNow
													if not grounded then failedPick = true end
													break
												end
											end
										end
										if not switched then
											if failedPick and blackSF then
												pcall(blackSF, sfTarget.Part, sfTarget.Pos, os.clock())
											end
											if chaseKey then
												skipSF[chaseKey] = true
												if sfTarget.Key and t18.snowflake then t18.snowflake[sfTarget.Key] = nil end
											end
										end
									else
										if v143("toys", t182) then
											lastAny = os.clock()
										end
										if (os.clock() - lastAny) > 1.8 then
											break
										end
									end
								end
								-- Rotate fast to any remaining nearby field with >= 2 snowflakes
								local nextF = _pickNextSnowField(targetField, visitedSnow, 2)
								targetField = nextF
							end
							t18._snowMachineActive = false
							if t12.autofarm.prioritytokens and not t12.autofarm.prioritytokens["6087969886"] then
								t19.sprout["6087969886"] = nil
							end
							if p416.cancelled then
								return true
							end
							t1.task1.priority = t1.priority.toys
						elseif Name == "Honeystorm" then
							-- Priority: Meteor Shower > Snow Machine > Honeystorm (cached cluster + urgency scorer)
							if (t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors) or t18._snowMachineActive then
								return true
							end
							v123("Clover Field")
							t1.task1.priority = t1.priority.puffshrooms
							local hsMode = (t12.toys and t12.toys.honeystormMode) or "Both"
							local now2, now3 = os.clock(), nil
							local t183 = {
								loot = true,
								loot2 = (hsMode ~= "Tickets"),
								ignoremask = true,
								ignoremats = true,
								ignoreconvert = true,
								ignorestatus = true
							}
							local _hsColRef = nil
							local _hsSkip = setmetatable({}, {__mode = "k"})
							local _hsScanAt = -1
							local _hsBestPart, _hsBestPos = nil, nil
							local function _pickBestHoneystormToken(nowC)
								if (nowC - _hsScanAt) < 0.08 and _hsBestPart and _hsBestPart.Parent and _hsBestPart.Transparency < 0.72 then
									return _hsBestPart, _hsBestPart.Position
								end
								_hsScanAt = nowC
								if not _hsColRef or not _hsColRef.Parent then _hsColRef = workspace:FindFirstChild("Collectibles") end
								local col = _hsColRef
								if not col then _hsBestPart, _hsBestPos = nil, nil; return nil, nil end
								local cur = HumanoidRootPart.Position
								local pts = {}
								local ignoreLeaf = _G._AtlasShouldIgnoreLeafStickerP3 and _G._AtlasShouldIgnoreLeafStickerP3()
								for _, ch in ipairs(col:GetChildren()) do
									if ch:IsA("BasePart") and ch.Transparency < 0.72 and (_hsSkip[ch] or 0) <= nowC then
										local cp = ch.Position
										if v67(cp) == "Clover Field" then
											local fd = ch:FindFirstChild("FrontDecal") or ch:FindFirstChildOfClass("Decal")
											local tex = fd and tostring(fd.Texture) or ""
											local aid = string.match(tex, "%d+") or ""
											if ignoreLeaf and _G._AtlasIsLeafStickerPart and _G._AtlasIsLeafStickerPart(ch, aid, tex, ch.Name) then
												continue
											end
											local isTick = (aid == "1674871631")
											if hsMode == "Tickets" and not isTick then continue end
											local isRare = (aid ~= "" and t19.rareMode and t19.rareMode(aid, false)) == true
											local isSf = (aid == "6087969886")
											local base = 35
											if isTick and hsMode ~= "Tokens" then base = 140
											elseif isRare then base = 160
											elseif isSf then base = 85 end
											if ch.Transparency >= 0.25 then base += 50 end -- expiring soon urgency
											table.insert(pts, {part = ch, pos = cp, base = base, d = (cp - cur).Magnitude})
										end
									end
								end
								local bestP, bestPos, bestSc = nil, nil, -1e9
								local nPts = #pts
								for i = 1, nPts do
									local a = pts[i]
									local cluster = 0
									local ap = a.pos
									for j = 1, nPts do
										if i ~= j then
											local bp = pts[j].pos
											local dx, dz = ap.X - bp.X, ap.Z - bp.Z
											if (dx * dx + dz * dz) <= 100 then cluster += 16 end
										end
									end
									local sc = a.base + cluster - a.d * 1.4
									if sc > bestSc then
										bestSc = sc; bestP = a.part; bestPos = ap
									end
								end
								_hsBestPart, _hsBestPos = bestP, bestPos
								return bestP, bestPos
							end
							local _hsTarget, _hsTargetAt = nil, 0
							while not p416.cancelled and os.clock() - now2 < 35 do
								if (t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors) or t18._snowMachineActive or _G._AtlasSuperLootLock then
									break -- Yield to Meteor Shower / Snow Machine / P3 Super Loot
								end
								if RunService.Heartbeat:Wait() then
									local cNow = os.clock()
									if _hsTarget and _hsTarget.Parent == _hsColRef and _hsTarget.Transparency < 0.72 then
										if (cNow - _hsTargetAt) > 1.25 then
											_hsSkip[_hsTarget] = cNow + 0.75
											_hsTarget = nil
											_hsScanAt = -1
										end
									else
										_hsTarget = nil
									end
									local tpPart, tpPos = _hsTarget, _hsTarget and _hsTarget.Position or nil
									if not tpPart then
										tpPart, tpPos = _pickBestHoneystormToken(cNow)
										if tpPart then _hsTarget = tpPart; _hsTargetAt = cNow end
									end
									if tpPart and tpPos then
										now3 = cNow
										local curP = HumanoidRootPart.Position
										if Vector3.new(tpPos.X - curP.X, 0, tpPos.Z - curP.Z).Magnitude <= 3.2 then
											_hsSkip[tpPart] = cNow + 0.45
											_hsTarget = nil
											_hsScanAt = -1
										else
											u134(nil, p416, tpPos, 3)
										end
										continue
									elseif hsMode == "Tickets" then
										if not now3 then now3 = cNow end
									elseif v143("toys", t183) then
										now3 = cNow
										continue
									end
									if not now3 or (cNow - now3) <= 3.0 then
										continue
									end
								end
								break
							end
							if p416.cancelled then
								return true
							end
							t1.task1.priority = t1.priority.toys
						elseif string.find(Name, "Memory Match", 1, true) then
							local now2 = os.clock()
							while not p416.cancelled and os.clock()- now2 < 2 do
								RunService.Heartbeat:Wait()
							end
							if p416.cancelled then
								return true
							end
						elseif Name == "Sprout Summoner" and t12.sprouts.enabled then
							local now2 = os.clock()
							while not p416.cancelled and v2781() <= n72 and os.clock()- now2 < 2 do
								RunService.Heartbeat:Wait()
							end
							if p416.cancelled or n72 < v2781() then
								return true
							end
						elseif Name == "Free Robo Pass Dispenser" then
							t3.rbcstart()
						elseif Name == "Free Ant Pass Dispenser" then
							t3.antchallenge()
						end
						return
					end
				end
			end
			t3.toys = function(p418, p419)
				if p418 == "toggle" and p419 then
					u2206 = nil
					t150 = t151
					if t18 then t18._toyMeta = t150 end
					t1.tasks.toys = true
					if t1.task1 and t1.priority and t1.priority.toys and t1.task1.priority and t1.priority.toys <= t1.task1.priority then
						t1.context.cancelled = true
					end
				elseif p418 == "toggle" then
					u2206 = nil
					t150 = {}
					if t18 then t18._toyMeta = t150 end
					t1.tasks.toys = nil
					if t1.task1 then
						if t1.task1.name == "toys" or t1.task1.name == "stacker" then
							t1.context.cancelled = true
							return
						elseif t1.task1.name == "dappershop" or t1.task1.name == "nectarcondenser" or t1.task1.name == "windshrine" then
							t1.context.cancelled = true
						end
					end
				elseif p419 then
					local v2846 = workspace.Toys[p418]
					local Requirements = v2846:FindFirstChild("Requirements")
					local Cooldown = p418 == "Sticker Printer" and {
						Value = 3600
					} or v2846:FindFirstChild("Cooldown")
					local PlaytimeCooldown = not Cooldown and v2846:FindFirstChild("PlaytimeCooldown")
					Requirements = Requirements and require(Requirements)
					if not (Cooldown or PlaytimeCooldown) then
						return
					end
					local v2850 = Cooldown and {
						Cooldown.Value,
						nil,
						Requirements
					} or {
						nil,
						PlaytimeCooldown.Value,
						Requirements
					}
					t150[p418] = v2850
					t151[p418] = v2850
					if not t1.tasks.toys or not u2206 then
						return
					end
					local v2851 = u60(ClientStatCache.Get)
					if p418 == "Glue Dispenser" and not v2851.Eggs.Gumdrops or p418 == "Sticker Printer" and not v2778(v2851) then
						local v2852 = os.clock() + 30
						u2206 = u2206 and math.min(u2206, v2852) or v2852
						return
					end
					if not v2208(p418) or Requirements and not u60(t11.StatReqs, v2851, Requirements) then
						local v2853 = os.clock() + 300
						u2206 = u2206 and math.min(u2206, v2853) or v2853
						return
					end
					if PlaytimeCooldown then
						local ToyPlaytimes = v2851.ToyPlaytimes and v2851.ToyPlaytimes[p418]
						local v2855 = ToyPlaytimes
						if v2855 then
							v2855 =(u60(t11.StatTools.GetTotalPlaytime, v2851, true) or 0)- ToyPlaytimes
						end
						if ToyPlaytimes and v2855 < PlaytimeCooldown.Value and u2206 < os.clock() + PlaytimeCooldown.Value - v2855 then
							return
						end
					else
						local StickerPrinter
						if p418 == "Sticker Printer" then
							StickerPrinter = v2851.SystemTimes.StickerPrinter
						else
							StickerPrinter = v2851.ToyTimes[p418]
						end
						local v2857 = StickerPrinter and os.time()- StickerPrinter
						if StickerPrinter and v2857 < Cooldown.Value and u2206 < os.clock() + Cooldown.Value - v2857 then
							return
						end
					end
					u2206 = nil
					if t1.task1 and t1.priority and t1.priority.toys and t1.task1.priority and t1.priority.toys <= t1.task1.priority then
						t1.context.cancelled = true
					end
				else
					t150[p418] = nil
					t151[p418] = nil
					if t1.task1 then
						if t1.task1.name == "toys" then
							t1.context.cancelled = true
							return
						elseif t1.task1.name == "stacker" or t1.task1.name == "dappershop" or t1.task1.name == "nectarcondenser" or t1.task1.name == "windshrine" then
							t1.context.cancelled = true
						end
					end
				end
			end
			local groups = {
				{bees = 0, points = {
						Vector3.new( - 168.46104431152344, 33.840431213378906, 76.9292984008789),
						Vector3.new(14.022793769836426, 4.5928144454956055, 68.14900207519531),
						Vector3.new( - 64.23152160644531, 37.71692657470703, 113.38774108886719),
						Vector3.new( - 374.18780517578125, 19.293209075927734, 494.7056884765625),
						Vector3.new( - 365.9684143066406, 18.3247127532959, 464.2096252441406),
						Vector3.new( - 233.2725830078125, 43.782169342041016, 418.7121887207031),
						Vector3.new(87.33222961425781, 54.94021987915039, 396.049072265625),
						Vector3.new(68.82431030273438, 65.60093688964844, 316.6397399902344),
						Vector3.new(139.45660400390625, 64.43104553222656, 258.4818115234375),
						Vector3.new(34.86427688598633, 57.96503829956055, 190.51075744628906),
						Vector3.new( - 189.31715393066406, 64.26322937011719, 367.29473876953125),
						Vector3.new(98.66006469726562, 35.20281219482422, 355.489013671875),
						Vector3.new(272.8492431640625, 97.6637954711914, 457.2261657714844),
						Vector3.new(314.3119201660156, 61.6384162902832, 213.96385192871094),
						Vector3.new(146.3509063720703, 37.49603271484375, 266.0859375),
					}},
				{bees = 5, points = {
						Vector3.new(218.61819458007812, 35.426795959472656, - 29.125577926635742),
						Vector3.new(131.64907836914062, 117.50926208496094, - 63.04363250732422),
						Vector3.new( - 219.29220581054688, 20.45829200744629, - 59.90536880493164),
						Vector3.new(110.86051177978516, 63.71779251098633, - 59.57771682739258),
						Vector3.new( - 54.35238265991211, 19.424358367919922, - 62.27788543701172),
					}},
				{bees = 10, points = {
						Vector3.new(338.76171875, 130.92079162597656, - 233.84364318847656),
						Vector3.new(535.6323852539062, 183.0349578857422, - 351.06561279296875),
						Vector3.new(518.9127807617188, 177.1676788330078, - 291.61981201171875),
						Vector3.new(524.5060424804688, 151.90162658691406, - 411.8759765625),
						Vector3.new(499.40087890625, 177.16831970214844, - 420.6256103515625),
						Vector3.new(600.6361083984375, 177.1673126220703, - 436.89813232421875),
						Vector3.new(369.31427001953125, 84.816162109375, - 237.07652282714844),
						Vector3.new(175.8548583984375, 69.52711486816406, - 223.7711944580078),
						Vector3.new(191.82347106933594, 68.65254974365234, - 163.64181518554688),
						Vector3.new(142.53514099121094, 69.52711486816406, - 217.0493927001953),
					}},
				{bees = 15, points = {
						Vector3.new( - 383.7144470214844, 55.4559211730957, 82.08206176757812),
						Vector3.new( - 357.5382080078125, 129.8998565673828, - 227.21456909179688),
						Vector3.new( - 232.84506225585938, 184.9242706298828, - 249.955322265625),
						Vector3.new( - 468.9040832519531, 100.25933837890625, 173.32984924316406),
						Vector3.new( - 43.689491271972656, 148.99264526367188, - 249.78903198242188),
						Vector3.new( - 336.5309143066406, 132.36778259277344, - 384.9282531738281),
						Vector3.new(83.80662536621094, 69.47663879394531, - 142.1493377685547),
						Vector3.new( - 122.99150085449219, 67.37088775634766, - 218.43646240234375),
						Vector3.new( - 293.51275634765625, 50.17993927001953, 266.9001159667969),
					}},
				{bees = 20, points = {
						Vector3.new(48.22895050048828, 31.310012817382812, 705.0133666992188),
					}},
				{bees = 25, points = {
						Vector3.new(6.461483955383301, 228.99264526367188, - 169.16134643554688),
						Vector3.new(5.215156078338623, 174.66423034667956, - 96.96016693115234),
					}},
				{bees = 30, points = {
						Vector3.new( - 138.00503540039062, 161.06289672851562, - 322.5448913574219),
						Vector3.new(87.59656524658203, 310.2191162109375, - 294.3338623046875),
						Vector3.new(3.3575220108032227, 304.2304992675781, - 266.304931640625),
						Vector3.new(41.73595428466797, 151.05587768554688, - 531.8909301757812),
						Vector3.new( - 43.275428771972656, 194.35679626464844, - 263.0542907714844),
					}},
				{bees = 35, points = {
						Vector3.new( - 312.02313232421875, 117.1653823852539, 477.46685791015625),
						Vector3.new( - 412.989501953125, 19.293210983276367, 467.024169921875),
						Vector3.new( - 444.32275390625, 122.51593780517578, 353.5992431640625),
					}},
				{bees = 35, crab = true, points = {
						Vector3.new( - 132.0909423828125, 100.20962524414062, 545.749755859375),
						Vector3.new( - 105.18533325195312, 71.71090698242188, 557.9666748046875),
						Vector3.new( - 115.2096176147461, 71.74689483642578, 558.1861572265625),
						Vector3.new( - 124.22305297851562, 71.74689483642578, 558.220947265625),
						Vector3.new(263.9461975097656, 57.138309478759766, 108.3685073852539),
						Vector3.new( - 380.6947021484375, 54.6801872253418, 206.6320037841797),
					}, extra = {
						[5] = {
							Color = "Blue",
							Amount = 4
						},
						[6] = {
							Color = "Red",
							Amount = 4
						},
					}},
				{ace = 1, points = {
						Vector3.new( - 481.0661315917969, 71.7060546875, - 0.2596874237060547),
					}},
				{badges = 15, points = {
						Vector3.new( - 436.2663879394531, 94.3154296875, 49.612403869628906),
					}},
				{goo = 2, lair = true, points = {
						Vector3.new(226.92938232421875, 25252.52734375, - 716.011474609375),
						Vector3.new(301.8563537597656, 25283.02734375, - 807.7046508789062),
						Vector3.new(271.97344970703125, 25294.12890625, - 871.0853881835938),
					}},
				-- Additional map treasures discovered from place file (7 main map)
				{bees = 0, points = {
						Vector3.new(32.65, 13.40, 405.86), -- Gumdrops (boundary wall)
						Vector3.new(18.13, 13.87, 390.08), -- Neonberry (boundary wall)
						Vector3.new(48.20, 13.87, 374.22), -- Tropical Drink (boundary wall)
						Vector3.new(48.96, 52.59, 400.15), -- Slot-Swapper (upper ledge)
						Vector3.new(68.42, 63.18, 419.99), -- Gingerbread Bear (upper ledge)
						Vector3.new(-374.26, 115.58, 51.63), -- Gingerbread Bear (Badge Guild roof)
					}},
				{bees = 30, points = {
						Vector3.new(54.62, 136.50, -298.94), -- Rune Shards (HighBlock / 30-bee zone)
					}},
				-- Additional Hive Hub treasures discovered from place file (3 Hub)
				{hub = true, points = {
						Vector3.new(-223.09, 50.12, -9959.35), -- Gingerbread Bear (Hive Hub)
						Vector3.new(77.32, 180.09, -10000.56), -- Super Smoothie (Hive Hub)
						Vector3.new(10.38, 180.09, -10091.18), -- Smooth Dice (Hive Hub)
					}},
			}
			local points, groupOf, slotOf = {}, {}, {}
			for index, group in ipairs(groups) do
				for slot, pos in ipairs(group.points) do
					table.insert(points, pos)
					groupOf[#points], slotOf[#points] = index, slot
				end
			end
			t18.treasurePoints = points
			local function readProgress()
				local stats = u60(ClientStatCache.Get)
				if not stats then return end
				local bees = tonumber(u60(t11.StatTools.CountBees, stats)) or tonumber(u108)
				local badges = type(stats.Badges) == "table" and stats.Badges or nil
				local total, ace, goo
				if badges then
					total, ace = 0, 0
					for _, tier in badges do
						if type(tier) == "number" then
							total += tier
							if tier >= 3 then ace += 1 end
						end
					end
					goo = tonumber(badges.Goo)
				end
				local cooldown = u60(ClientMonsterTools.GetSpawnerCooldown, "CoconutCrab")
				local killedAt = stats.MonsterTimes and stats.MonsterTimes.CoconutCrab
				return {
					stats = stats,
					bees = bees,
					badges = badges and total or nil,
					ace = badges and ace or nil,
					goo = goo,
					crab =(cooldown and killedAt) and os.time()- killedAt < cooldown or nil,
					lair = bees and bees >= 15 and goo and goo >= 2 or nil,
				}
			end
			local function groupOpen(group, progress)
				if group.bees and not ((progress.bees or - 1) >= group.bees) then return false end
				if group.crab and progress.crab ~= true then return false end
				if group.ace and not ((progress.ace or - 1) >= group.ace) then return false end
				if group.badges and not ((progress.badges or - 1) >= group.badges) then return false end
				if group.goo and not ((progress.goo or - 1) >= group.goo) then return false end
				if group.lair and progress.lair ~= true then return false end
				if group.hub then
					local hrpNow = HumanoidRootPart
					if not hrpNow or hrpNow.Position.Z > -5000 then return false end
				end
				return true
			end
			local function extraOpen(extra, stats)
				if not extra then return true end
				local ok, met = pcall(function()
					return u60(t11.StatReqs, stats, {{Type = "Discover Bees", Color = extra.Color, Amount = extra.Amount}})
				end)
				return ok and met ~= nil and met ~= false
			end
			local function openPoints()
				local progress = readProgress()
				local open = {}
				if not progress then return open end
				for id = 1, #points do
					local group = groups[groupOf[id] ]
					if groupOpen(group, progress) and extraOpen(group.extra and group.extra[slotOf[id] ], progress.stats) then
						open[id] = true
					end
				end
				return open
			end
			local retry, done = {}, {}
			local nextScan, nextBlend = 0, 0
			local function findTreasure(pos)
				for id, point in ipairs(points) do
					if (pos - point).Magnitude <= 3.5 then
						return id
					end
				end
			end
			local function findTreasureId(pos)
				local tIds = t18 and t18.treasureIds
				if not tIds then return nil end
				if tIds[pos] ~= nil then return tIds[pos] end
				local bestId, bestD = nil, 3.5
				for kPos, tid in tIds do
					if typeof(kPos) == "Vector3" then
						local d =(kPos - pos).Magnitude
						if d <= bestD then
							bestD = d
							bestId = tid
						end
					end
				end
				return bestId
			end
			local hardTreasurePoints = {
				Vector3.new(131.649, 117.509, - 63.044), -- 5-bee high canopy parkour
				Vector3.new(48.229, 31.310, 705.013), -- 20-bee far wall/ant roof
				Vector3.new(6.461, 228.993, - 169.161), -- 25-bee high roof parkour
				Vector3.new(87.597, 310.219, - 294.334), -- 30-bee Onett/Star Hall top
				Vector3.new(3.358, 304.230, - 266.305), -- 30-bee high roof ledge
				Vector3.new(- 43.275, 194.357, - 263.054), -- 30-bee high ledge
				Vector3.new(- 312.023, 117.165, 477.467), -- 35-bee high ledge
				Vector3.new(- 444.323, 122.516, 353.599), -- 35-bee high ledge
				Vector3.new(- 481.066, 71.706, - 0.260), -- Ace badge parkour ledge
				Vector3.new(- 436.266, 94.315, 49.612), -- 15-badge high ledge
			}
			local function isReachableTreasure(pos, group, knownByTable)
				if not pos then return false end
				-- Skip Gummy Lair (Y ~ 25250+), extreme sky/roof parkour, void drops, and cross-map Hive Hub treasures
				if group and group.lair then return false end
				if pos.Y > 185 or pos.Y < - 15 then return false end
				local hrpNow = HumanoidRootPart
				if hrpNow then
					local inHub = (hrpNow.Position.Z < -5000)
					local ptInHub = (pos.Z < -5000)
					if inHub ~= ptInHub then return false end
				elseif pos.Z < -5000 then
					return false
				end
				for _, hp in ipairs(hardTreasurePoints) do
					if (pos - hp).Magnitude <= 8 then
						return false
					end
				end
				-- Allow dynamically discovered live treasures; only soft-check nav graph within 48 studs
				if not knownByTable and u68 and next(u68) ~= nil then
					local nearOk = false
					for _, np in u68 do
						local dx = np.X - pos.X
						local dz = np.Z - pos.Z
						local dy = pos.Y - np.Y
						if dx * dx + dz * dz <= 2304 and dy >= -22 and dy <= 18 then
							nearOk = true
							break
						end
					end
					if not nearOk then
						return false
					end
				end
				return true
			end
			local function _isTreasurePart(body)
				if not body or not body:IsA("BasePart") or body.Transparency >= 0.7 then return false, nil, nil end
				if body:FindFirstChild("Sparkles") then
					return true, findTreasure(body.Position), findTreasureId(body.Position)
				end
				local tid = findTreasureId(body.Position)
				if tid ~= nil then
					return true, findTreasure(body.Position), tid
				end
				local ptId = findTreasure(body.Position)
				if ptId and (body:FindFirstChild("FrontDecal") or body:FindFirstChildWhichIsA("Decal")) then
					return true, ptId, nil
				end
				return false, nil, nil
			end
			local failed = {}
			local function _markTreasureFailed(keyId, tid, posVec, reason)
				local rec = {key = keyId, tid = tid, pos = posVec, reason = reason or "error", at = os.clock()}
				if keyId ~= nil then failed[keyId] = rec end
				if tid ~= nil then
					failed["tid:" .. tostring(tid)] = rec
				end
				if typeof(posVec) == "Vector3" then
					local pk = string.format("pos:%d:%d:%d", math.floor(posVec.X / 2 + 0.5), math.floor(posVec.Y / 2 + 0.5), math.floor(posVec.Z / 2 + 0.5))
					failed[pk] = rec
				end
			end
			local function _isTreasureFailed(keyId, tid, posVec)
				if keyId ~= nil and failed[keyId] then return true end
				if tid ~= nil and failed["tid:" .. tostring(tid)] then return true end
				if typeof(posVec) == "Vector3" then
					local pk = string.format("pos:%d:%d:%d", math.floor(posVec.X / 2 + 0.5), math.floor(posVec.Y / 2 + 0.5), math.floor(posVec.Z / 2 + 0.5))
					if failed[pk] then return true end
				end
				return false
			end
			local function lootMap(ctx, forceManual, manualSkip)
				if not forceManual and os.clock() < nextScan then return end
				nextScan = os.clock() + (forceManual and 0 or 2.5)
				local folder = workspace:FindFirstChild("Collectibles")
				if not folder then return end
				local claimed = u60(ClientStatCache.Get, nil, "Treasures") or {}
				local claimedSet = {}
				if type(claimed) == "table" then
					for k, v in claimed do
						if type(v) == "number" or type(v) == "string" then
							claimedSet[v] = true
							claimedSet[tostring(v)] = true
						end
						if v == true then
							claimedSet[k] = true
							claimedSet[tostring(k)] = true
						end
					end
				end
				if t18._collectedTreasureIds then
					for k, v in t18._collectedTreasureIds do
						if v then claimedSet[k] = true; claimedSet[tostring(k)] = true end
					end
				end
				if t18._claimedTreasureSet then
					for k, v in t18._claimedTreasureSet do
						if v then claimedSet[k] = true; claimedSet[tostring(k)] = true end
					end
				end
				local function _isVecCollected(pVec)
					if not (pVec and t18._collectedTreasureVecs) then return false end
					for _, cv in ipairs(t18._collectedTreasureVecs) do
						if typeof(cv) == "Vector3" and math.abs(cv.X - pVec.X) <= 3.8 and math.abs(cv.Z - pVec.Z) <= 3.8 and math.abs(cv.Y - pVec.Y) <= 5.5 then
							return true
						end
					end
					return false
				end
				local open = openPoints()
				local best, nearest, index, bestTid = math.huge, nil, nil, nil
				for _, body in ipairs(folder:GetChildren()) do
					local isTr, id, treasure = _isTreasurePart(body)
					if isTr then
						local keyId = (id ~= nil and ("pt:" .. tostring(id))) or (treasure ~= nil and ("tid:" .. tostring(treasure))) or string.format("dyn:%d:%d:%d", math.floor(body.Position.X + 0.5), math.floor(body.Position.Y + 0.5), math.floor(body.Position.Z + 0.5))
						if done[keyId] then continue end
						if (treasure ~= nil and (claimedSet[treasure] or claimedSet[tostring(treasure)])) or _isVecCollected(body.Position) then
							done[keyId] = true
							failed[keyId] = nil
							if body and body.Parent == folder then pcall(function() body:Destroy() end) end
							continue
						end
						if id and not open[id] then continue end
						local grp = id and groups[groupOf[id]] or nil
						if not isReachableTreasure(body.Position, grp, treasure ~= nil) then
							if forceManual then
								_markTreasureFailed(keyId, treasure, body.Position, "unreachable")
								if manualSkip then manualSkip[keyId] = true end
							else
								retry[keyId] = os.clock() + 300
							end
							continue
						end
						if forceManual then
							if (manualSkip and manualSkip[keyId]) or _isTreasureFailed(keyId, treasure, body.Position) then continue end
						elseif (retry[keyId] or 0) > os.clock() then
							continue
						end
						local distance = (body.Position - HumanoidRootPart.Position).Magnitude
						if distance < best then
							best, nearest, index, bestTid = distance, body, keyId, treasure
						end
					end
				end
				if not nearest then return end
				local targetPos = nearest.Position
				local everArrived = false
				local okWalk, errWalk = pcall(function()
					for attempt = 1, 2 do
						if ctx.cancelled or (not forceManual and not t12.toys.maploot) then return end
						if nearest.Parent ~= folder or nearest.Transparency >= 0.7 then break end
						local arrived = v132(ctx, nearest.Position, "Map Treasure")
						if ctx.cancelled or not Humanoid or Humanoid.Health <= 0 then return end
						if arrived then
							everArrived = true
							local deadline = os.clock() + 2.2
							repeat
								if ctx.cancelled or (not forceManual and not t12.toys.maploot) then return end
								if nearest.Parent == folder and HumanoidRootPart and Humanoid then
									local tp = nearest.Position
									Humanoid:MoveTo(tp)
									if (tp.Y - HumanoidRootPart.Position.Y) > 2.5 then
										Humanoid.Jump = true
									end
								end
								task.wait(0.1)
							until nearest.Parent ~= folder or nearest.Transparency >= 0.7 or os.clock() >= deadline
						else
							break
						end
						if nearest.Parent ~= folder or nearest.Transparency >= 0.7 then break end
						local tidNow = bestTid or findTreasureId(nearest.Position)
						if tidNow and table.find(u60(ClientStatCache.Get, nil, "Treasures") or {}, tidNow) then break end
					end
				end)
				if ctx.cancelled or (not forceManual and not t12.toys.maploot) then
					return true
				end
				local curPos = (nearest and nearest.Parent == folder) and nearest.Position or targetPos
				local treasure = bestTid or findTreasureId(curPos)
				local collectedNow = (treasure and table.find(u60(ClientStatCache.Get, nil, "Treasures") or {}, treasure)) or nearest.Parent ~= folder or nearest.Transparency >= 0.7
				if okWalk and collectedNow then
					done[index] = true
					retry[index] = nil
					failed[index] = nil
					if _G._AtlasMarkTreasureCollected then pcall(_G._AtlasMarkTreasureCollected, treasure, curPos) end
					if nearest and nearest.Parent == folder then pcall(function() nearest:Destroy() end) end
				else
					_markTreasureFailed(index, treasure, curPos, okWalk and (everArrived and "pickup_failed" or "unreachable") or tostring(errWalk))
					if manualSkip then manualSkip[index] = true end
					retry[index] = os.clock() + 600
				end
				nextScan = 0
				return true
			end
			local _manualCtx = nil
			_G.AtlasMapLoot = {
				busy = false,
				failed = failed,
				isFailed = _isTreasureFailed,
				clearFailed = function()
					table.clear(failed)
					table.clear(retry)
					nextScan = 0
				end,
				run = lootMap,
				reset = function()
					table.clear(retry)
					table.clear(done)
					table.clear(failed)
					nextScan = 0
				end,
				stop = function()
					if _manualCtx then _manualCtx.cancelled = true end
				end,
				collectAll = function(ctx, onStep)
					ctx = ctx or {cancelled = false}
					_manualCtx = ctx
					_G.AtlasMapLoot.busy = true
					_G._AtlasSuperLootLock = true
					local prevAutoDig = (t9 and t9:Get("autodig") ~= nil)
					-- Stop all other running tasks cleanly before collecting map treasures
					if t1 then
						t1.task1 = nil
						t1.task2 = nil
						if t1.context then
							t1.context.cancelled = true
							t1.context.cancelled2 = true
						end
					end
					if prevAutoDig and t9 then
						pcall(t9.Cancel, t9, "autodig")
					end
					if Humanoid and HumanoidRootPart then
						pcall(function()
							Humanoid:Move(Vector3.zero)
							Humanoid:MoveTo(HumanoidRootPart.Position)
						end)
					end
					table.clear(retry)
					table.clear(done)
					table.clear(failed)
					nextScan = 0
					local manualSkip = {}
					local count = 0
					local okRun, errRun = pcall(function()
						while not ctx.cancelled and Humanoid and Humanoid.Health > 0 and count < 80 do
							if not lootMap(ctx, true, manualSkip) then
								break
							end
							count += 1
							if onStep then pcall(onStep, count) end
							task.wait(0.15)
						end
					end)
					_G._AtlasSuperLootLock = false
					_G.AtlasMapLoot.busy = false
					_manualCtx = nil
					if prevAutoDig and t9 and not _G._AtlasStopped and t12.autofarm and t12.autofarm.autodig and t3.autodig then
						pcall(t3.autodig)
					end
					if not okRun then error(errRun) end
					local failCnt = 0
					local seenF = {}
					for _, rec in failed do
						if not seenF[rec] then
							seenF[rec] = true
							failCnt += 1
						end
					end
					return count, failCnt
				end,
			}
			local blender = {}
			t3.blender = blender
			blender.names = {
				"RedExtract",
				"BlueExtract",
				"Enzymes",
				"Oil",
				"Glue",
				"TropicalDrink",
				"Gumdrops",
				"MoonCharm",
				"Glitter",
				"StarJelly",
				"PurplePotion",
				"SoftWax",
				"HardWax",
				"SwirledWax",
				"CausticWax",
				"FieldDice",
				"SmoothDice",
				"LoadedDice",
				"SuperSmoothie",
				"Turpentine"
			}
			table.sort(blender.names)
			function blender.valid(row)
				return type(row) == "table" and table.find(blender.names, row.Recipe) ~= nil
				and type(row.Count) == "number" and row.Count >= 1 and row.Count <= 2147483647 and row.Count % 1 == 0
			end
			function blender.save()
				local ok = pcall(function()
					if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				end)
				blender.unsaved = not ok
				return ok
			end
			local function definition(name)
				return u60(t11.GetBlenderRecipe, name) or t11.BlenderRecipes[name]
			end
			function blender.progress(data, order)
				if not order or not order.StartTime or not data.PlaytimeAtLoad or not data.LoadTime
					or not order.Count or order.Count < 1 then return end
				local recipe = definition(order.Recipe)
				local seconds = recipe and recipe.Time
				if not seconds or seconds <= 0 then return end
				local elapsed = data.PlaytimeAtLoad +(data.OfflineProgressTime or 0)
				+ workspace:GetServerTimeNow()- data.LoadTime - order.StartTime
				return math.clamp(math.floor(elapsed / seconds), 0, order.Count),
				math.max(0, math.ceil(order.Count * seconds - elapsed))
			end
			local function matches(row, order)
				return order and order.StartTime and row.Recipe == order.Recipe and row.Count == order.Count
				and (not row.started or row.started == order.StartTime)
			end
			local function command(action, ...)
				local remote = Events.BlenderCommand
				if remote:IsA("RemoteEvent") then return remote:FireServer(action, ...) end
				return remote:InvokeServer(action, ...)
			end
			local function checkMaterials(stats, row)
				local recipe = definition(row.Recipe)
				if not recipe or not recipe.Ingredients then return "Unknown recipe"end
				if recipe.Requirements and not u60(t11.StatReqs, stats, recipe.Requirements) then return "Requirements missing"end
				for _, item in ipairs(recipe.Ingredients) do
					local need = table.clone(item)
					need.Amount *= row.Count
					if not u60(t11.ItemPackages.PlayerHas, need, stats) then
						return "Need " .. tostring(need.Type or need.Category) .. " x" .. need.Amount
					end
				end
			end
			local function tickBlender(ctx, queue, row)
				local function active()
					return u27 and not ctx.cancelled and t12 and t12.toys.enabled and t12.toys.autoblender
					and (not ctx.standalone or not t12.autofarm.enabled)
					and t12.toys.blenderOrders == queue and queue[1] == row
				end
				if not blender.valid(row) then blender.note = "Invalid order"return end
				local data = u60(ClientStatCache.Update)
				if not active() then return end
				if not data then blender.note = "Refresh failed"return end
				local live = data.BlenderState
				local phase = row.phase
				if phase == "claim" or phase == "cancel" then
					local collected = not live and data.Eggs and row.before and (data.Eggs[row.Recipe] or 0) >= row.before + row.Count
					if phase == "cancel" and not live or phase == "claim" and collected then
						table.remove(queue, 1)
						blender.note = phase == "claim" and "Collected " .. row.Recipe or "Order stopped"
						blender.save()
					else
						blender.note = "Waiting for " .. phase .. " confirmation"
					end
					return
				end
				if phase == "placing" then
					if not matches(row, live) then blender.note = "Placement unconfirmed"return end
					row.phase, row.started = "crafting", live.StartTime
					blender.save()
					phase = row.phase
				end
				if phase then
					if phase ~= "crafting" or not row.started or not matches(row, live) then
						blender.note = "Order changed - check Blender"
						return
					end
					if not row.stop and blender.progress(data, live) ~= row.Count then blender.note = "Crafting"return end
				else
					if live then blender.note = "Other order in Blender"return end
					local missing = checkMaterials(data, row)
					if missing then blender.note = missing return end
				end
				local toy = workspace.Toys:FindFirstChild("Blender")
				local platform = toy and toy:FindFirstChild("Platform")
				if not platform then blender.note = "Platform unavailable"return end
				if not active() then return end
				if (platform.Position - HumanoidRootPart.Position).Magnitude > 7 then
					blender.note = "Going to Blender"
					if not v132(ctx, platform.Position, "Blender") then blender.note = "Travel interrupted"return true end
					local deadline = os.clock() + 2
					repeat task.wait(0.1) until not active() or os.clock() >= deadline
					or (platform.Position - HumanoidRootPart.Position).Magnitude <= 7
				end
				if not active() then return true end
				data = u60(ClientStatCache.Update)
				if not data or not active() then return true end
				live = data.BlenderState
				if phase then
					if not matches(row, live) then blender.note = "Order changed"return true end
					if not row.stop then
						if blender.progress(data, live) ~= row.Count or not data.Eggs then return true end
						row.before = data.Eggs[row.Recipe] or 0
					end
				else
					if live then blender.note = "Blender busy"return true end
					local missing = checkMaterials(data, row)
					if missing then blender.note = missing return true end
				end
				if not active() then return true end
				if (platform.Position - HumanoidRootPart.Position).Magnitude > 9 then
					blender.note = "Blender out of reach"
					return true
				end
				row.phase = phase and (row.stop and "cancel" or "claim") or "placing"
				if not blender.save() then row.phase = phase return true end
				if not active() then
					row.phase = phase
					if t12 and t12.toys.blenderOrders == queue then blender.save() end
					return true
				end
				blender.note = "Confirming " .. row.phase
				local result
				if phase then
					result = command("StopOrder")
				else
					result = command("PlaceOrder", {Recipe = row.Recipe, Count = row.Count})
				end
				if not t12 or t12.toys.blenderOrders ~= queue or queue[1] ~= row then return true end
				if result == false then
					row.phase, row.stop = phase, nil
					blender.note = "Command rejected"
					blender.save()
				elseif not phase and type(result) == "table" and matches(row, result) then
					row.phase, row.started = "crafting", result.StartTime
					blender.note = "Crafting"
					blender.save()
				end
				return true
			end
			local function blend(ctx)
				if t12.options and t12.options.blender then return end
				local queue = t12.toys.blenderOrders
				if blender.busy or not queue[1] or os.clock() < nextBlend then return end
				nextBlend = os.clock() + 4
				blender.lastTick = os.clock()
				blender.busy = true
				local ok, result = pcall(tickBlender, ctx, queue, queue[1])
				blender.busy = false
				if not ok then
					blender.note = "Blender interrupted"
					warn(result)
					return
				end
				return result
			end
			blender.run = blend
			t1:Add("toys", function(p420, p421)
				local wealthClock, v2859, v2860, wealthClock2, v2862, v2863, v2864, wealthClock3, v2866, v2867
				if p421 then
					if u2207 and os.clock() < u2207 then
						return
					end
					wealthClock = t150["Wealth Clock"]
					if wealthClock then
						v2859 = wealthClock[2]
						v2860 = u60(ClientStatCache.Get)
						wealthClock2 = v2860.ToyPlaytimes and v2860.ToyPlaytimes["Wealth Clock"]
						v2862 = wealthClock[3]
						v2863 = nil
						if wealthClock2 then
							local v2868 = u60(t11.StatTools.GetTotalPlaytime, v2860, true) or 0
							v2864 = v2868 - wealthClock2
							if v2864 < v2859 then
								v2863 = v2859 - v2864
							end
						end
						if v2863 then
							local v2869 = u2207 and math.min(u2207, v2863) or v2863
							u2207 = v2869
						elseif u60(t11.StatReqs, v2860, v2862) then
							wealthClock3 = workspace.Toys["Wealth Clock"]
							v2866, v2867 = u60(ButtonText, LocalPlayer, wealthClock3)
							if not v2866 or v2867 == "Red" then
								local v2870 = u2207 and math.min(u2207, 30) or 30
								u2207 = v2870
								return
							end
							if u112(p420, {
									Name = "Wealth Clock",
									Position = wealthClock3.Platform.Position
								}) then
								return true
							end
						else
							local v2871 = u2207 and math.min(u2207, 300) or 300
							u2207 = v2871
						end
					end
					return
				end
				if p420.nointerrupt then
					if not t12.toys.intwhitelist or not t12.toys.intwhitelist.Toys then
						if u2207 and os.clock() < u2207 then
							return
						end
						wealthClock = t150["Wealth Clock"]
						if wealthClock then
							v2859 = wealthClock[2]
							v2860 = u60(ClientStatCache.Get)
							wealthClock2 = v2860.ToyPlaytimes and v2860.ToyPlaytimes["Wealth Clock"]
							v2862 = wealthClock[3]
							v2863 = nil
							if wealthClock2 then
								v2864 =(u60(t11.StatTools.GetTotalPlaytime, v2860, true) or 0)- wealthClock2
								if v2864 < v2859 then
									v2863 = v2859 - v2864
								end
							end
							if v2863 then
								u2207 = u2207 and math.min(u2207, v2863) or v2863
							elseif u60(t11.StatReqs, v2860, v2862) then
								wealthClock3 = workspace.Toys["Wealth Clock"]
								v2866, v2867 = u60(ButtonText, LocalPlayer, wealthClock3)
								if not v2866 or v2867 == "Red" then
									u2207 = u2207 and math.min(u2207, 30) or 30
									return
								end
								if u112(p420, {
										Name = "Wealth Clock",
										Position = wealthClock3.Platform.Position
									}) then
									return true
								end
							else
								u2207 = u2207 and math.min(u2207, 300) or 300
							end
						end
						return
					end
				end
				if t12.toys.enabled and not p420.cancelled then
					if t12.toys.autoblender and blend(p420) then return true end
					if t12.toys.maploot and lootMap(p420) then return true end
				end
				if u2206 and os.clock() < u2206 then
					return
				end
				u2206 = nil
				local v2872 = u60(ClientStatCache.Get)
				local v2873, v2874, v2875 = v2806(v2872)
				if not v2873 then
					u2206 = os.clock() +(v2874 or 300)
					return
				end
				local v2876 = v2796(p420, v2875)
				if not v2876 then
					return
				end
				for _, v in ipairs(v2876) do
					if p420.cancelled then
						return true
					end
					local v2879 = u112(p420, v)
					if v2879 == "skip" or not v2879 then
						continue
					end
					return true
				end
				u2206 = os.clock() +(v2874 or 300)
				return true
			end, nil, "toys", {"passive"})
			local u2880
			do
				t3.dappershop = function()
					u2880 = nil
					t1:Cancel("dappershop", t12.misc.bqbuy, t1.task1, "cancelled", true)
				end
				t1:Add("dappershop", function(p422)
					if not t12.toys.enabled or not t12.misc.bqbuy2 or u2880 and os.clock() < u2880 or p422.nointerrupt and (not t12.toys.intwhitelist or not t12.toys.intwhitelist.Toys) then
						return
					end
					if not t2.gates.DapperShop then
						u2880 = os.clock() + 300
						return
					end
					u2880 = nil
					local Value4 = LocalPlayer.CoreStats.Honey.Value
					local v2882 = u60(ClientStatCache.Get)
					for k, v in pairs(u60(t11.CyclingShopTools.GetCache)) do
						local v2885 = t12.misc.bqbuy2[v.DisplayName]
						local v2886 = true
						if string.match(k, "%d+") == "1" then
							u2880 = os.clock() + v.NextUpdate - os.time() + 2
						end
						if v2885 and v2885[1] and v.CycleCount < v.CycleLimit and v2885[2] < v.Packs[1].Quality * 5 and tonumber(string.match(k, "%d+")) <= t12.misc.dapperslots then
							local v2887, v2888, v2889 = ipairs(v.Cost)
							local v2890 = geniter(v2887, v2888, v2889)
							while true do
								local v2891 = table.pack(v2890())
								if not v2891[1] then
									break
								end
								local v2892 = v2891[3]
								if v2892.Category == "Honey" and Value4 < v2892.Amount or v2892.Category ~= "Honey" and not u60(t11.ItemPackages.PlayerHas, v2892, v2882) then
									v2886 = false
									break
								end
							end
							if v2886 and v.Requirements then
								local v2893, v2894, v2895 = ipairs(v.Requirements)
								local v2896 = geniter(v2893, v2894, v2895)
								while true do
									local v2897 = table.pack(v2896())
									if not v2897[1] then
										break
									elseif not u60(t11.StatReqs, v2882, v2897[3]) then
										v2886 = false
										break
									end
								end
							end
							if not v2886 then
								continue
							end
							t6.status(nil, "Buying", v.DisplayName, "from Dapper Bear Shop")
							if not v133(p422, t27.DapperBeequipShop, "Dapper Bear") then
								return true
							end
							wait(0.25)
							t6.status(true)
							if Events.ItemPackageEvent:InvokeServer("Purchase", {
									Type = k,
									Category = "Bundle",
									Amount = 1
								}) then
								t6.log("Purchased", v.DisplayName, "with", math.round(v.Packs[1].Quality * 5 * 100) / 100, "potential")
								wait(0.25)
								v2882 = u60(ClientStatCache.Update)
							else
								t6.error("Failed to buy", v.DisplayName)
							end
						end
					end
					if not u2880 then
						u2880 = os.clock() + 300
					end
				end, nil, "dappershop", {"passive"})
				do
					local u2898
					t3.nectarcondenser = function()
						u2898 = nil
						t1:Cancel("nectarcondenser", t12.toys.nectarcondenser, t1.task1, "cancelled", true)
					end
					local function v2899(p423)
						local v2900 = u60(ClientStatCache.Get)
						local t184 = {}
						for _, v in ipairs({
								"Comforting",
								"Motivating",
								"Satisfying",
								"Refreshing",
								"Invigorating"
							}) do
							if (v2900.Eggs[v .. "Vial"] or 0) < 10 and t12.toys.nectars[v] then
								local v2904 = u60(BuffTile.GetBuffTile, v .. " Nectar")
								local BG = v2904 and v2904.Obj:FindFirstChild("BG")
								if BG and BG.Bar.Size.Y.Scale * 24 * 60 * 60 > 43320 then
									table.insert(t184, v)
								end
							end
						end
						if#t184 == 0 then
							u2898 = os.clock() + 120
							return
						end
						local Position2 = workspace.Toys["Nectar Condenser"].Platform.Position
						t6.status(nil, "Condensing", string.lower(table.concat(t184, ", ")), "nectars")
						if not v133(p423, Position2, "Nectar Condenser") then
							return true
						end
						for _, v in ipairs(t184) do
							if p423.cancelled then
								return true
							end
							Events.NectarCondenser:FireServer(v)
							local now2 = os.clock()
							while os.clock()- now2 < 5 do
								if not RunService.Heartbeat:Wait() then
									break
								end
								if p423.cancelled then
									return true
								end
							end
						end
					end
					t1:Add("nectarcondenser", function(p424)
						if not t12.toys.enabled or u2898 and os.clock() < u2898 then
							return
						end
						if not next(t12.toys.nectars) then
							t5.ToggleSwitch(t8.toys.nectarcondenser, false)
							return
						end
						if not u2898 then
							local v2910 = u60(ClientStatCache.Get, nil, {
								"SystemTimes",
								"NectarCondenser"
							})
							if v2910 and os.time()- v2910 < 5 then
								u2898 = os.time() +(5 -(os.time()- v2910))
								return
							end
						end
						return v2899(p424)
					end, nil, "nectarcondenser", {"passive"})
				end
			end
			local u2911
			local Requirements
			local function v2913(p425)
				local stickerStack = u60(t11.StatModifiers.GetModsBySource, p425, "Sticker Stack")
				if stickerStack and #stickerStack ~= 0 then
					local v2915 = stickerStack[1]
					return v2915.Dur -(os.time()- v2915.Start)
				end
			end
			do
				t3.stacker = function()
					u2911 = nil
					t1:Cancel("rbc", t12.rbc.enabled, t1.task1, "cancelled", true)
					t1:Cancel("stacker", t12.toys.stacker, t1.task1, "cancelled", true)
				end
				_G._AtlasScanStickers = function()
					local res = {stackedCount = 0, totalCount = 0, ownedUnstacked = {}, missingUnowned = {}}
					pcall(function()
						local st = u60(ClientStatCache.Get)
						if not st then return end
						local stackMap = {}
						if t11 and t11.StickerStack and type(t11.StickerStack.GetStickerStackMap) == "function" then
							local okM, sm = pcall(u60, t11.StickerStack.GetStickerStackMap, st)
							if okM and type(sm) == "table" then stackMap = sm end
						end
						local donatableNames = {}
						if t11 and t11.StickerStack and type(t11.StickerStack.GetDonatableStickerFiles) == "function" then
							local okF, files = pcall(u60, t11.StickerStack.GetDonatableStickerFiles, st)
							if okF and type(files) == "table" then
								for _, f in ipairs(files) do
									local nm = (type(f.GetTypeName) == "function") and u60(f.GetTypeName, f) or nil
									if type(nm) == "string" and nm ~= "" then
										donatableNames[nm] = true
									end
								end
							end
						end
						local skipSkins = (t12.toys.smartStackerSkipSkins ~= false)
						local skipSigns = (t12.toys.smartStackerSkipStarSigns == true)
						local bl = (type(t12.toys.smartStackerBlacklist) == "table") and t12.toys.smartStackerBlacklist or {}
						if t11 and type(t11.StickerTypes) == "table" then
							for k, stDef in t11.StickerTypes do
								if type(stDef) == "table" and not stDef.Test and not stDef.System and not stDef.HiddenFromIndex then
									local nm = tostring(stDef.Name or k)
									local isSkin = string.find(nm, "Cub Skin", 1, true) or string.find(nm, "Hive Skin", 1, true)
									local isSign = string.find(nm, "Star Sign", 1, true) or string.find(tostring(k), "Star Sign", 1, true)
									if (stDef.CosmeticType == "Sticker" or isSign) and (not skipSkins or not isSkin) and (not skipSigns or not isSign) then
										res.totalCount += 1
										if stackMap[nm] then
											res.stackedCount += 1
										elseif not bl[nm] then
											if donatableNames[nm] then
												table.insert(res.ownedUnstacked, nm)
											else
												table.insert(res.missingUnowned, nm)
											end
										end
									end
								end
							end
						end
						table.sort(res.ownedUnstacked)
						table.sort(res.missingUnowned)
					end)
					return res
				end
				t1:Add("stacker", function(p426, p427)
					if t12.toys.enabled then
						if (not u2911 or not (os.clock() < u2911)) and (not t12.rbc.stacker or not t12.rbc.stackerrbc or p427) then
							u2911 = nil
							local stickerStack = workspace.Toys["Sticker Stack"]
							if not Requirements then
								Requirements = require(stickerStack.Requirements)
							end
							local v2917 = u60(ClientStatCache.Get)
							if not (t12.toys.smartStacker or t12.toys.stickers1 or u60(t11.StatReqs, v2917, Requirements)) then
								u2911 = os.clock() + 300
								return
							end
							if u60(t11.StickerStackMachine.IsAnimating) then
								u2911 = os.clock() + 45
								return
							end
							local v2918 = v2913(v2917)
							local v2919
							local v2920
							if v2918 and v2918 > 0 then
								u2911 = os.clock() + v2918
								return
							end
							local v2921 = u60(t11.StickerStack.GetDonatableStickerFiles, v2917)
							if t12.toys.smartStacker and type(v2921) == "table" then
								local stackMap = {}
								if t11.StickerStack and type(t11.StickerStack.GetStickerStackMap) == "function" then
									local okM, sm = pcall(u60, t11.StickerStack.GetStickerStackMap, v2917)
									if okM and type(sm) == "table" then stackMap = sm end
								end
								local skipSkins = (t12.toys.smartStackerSkipSkins ~= false)
								local skipSigns = (t12.toys.smartStackerSkipStarSigns == true)
								local bl = (type(t12.toys.smartStackerBlacklist) == "table") and t12.toys.smartStackerBlacklist or {}
								local selList = (type(t12.toys.smartStackerList) == "table" and next(t12.toys.smartStackerList) ~= nil) and t12.toys.smartStackerList or nil
								for _, v in ipairs(v2921) do
									local nm = u60(v.GetTypeName, v)
									if nm and not stackMap[nm] and not bl[nm] and (not selList or selList[nm]) then
										local isSkin = string.find(nm, "Cub Skin", 1, true) or string.find(nm, "Hive Skin", 1, true)
										local isSign = string.find(nm, "Star Sign", 1, true)
										if (not skipSkins or not isSkin) and (not skipSigns or not isSign) then
											v2920 = nm
											v2919 = v
											break
										end
									end
								end
							end
							if not v2919 and t12.toys.stickers1 and type(v2921) == "table" then
								for _, v in ipairs(v2921) do
									local v2924 = u60(v.GetTypeName, v)
									if v2924 and not (string.find(v2924, "Cub Skin", 1, true) or string.find(v2924, "Hive Skin", 1, true) or not t12.toys.stickers1[v2924]) then
										v2920 = v2924
										v2919 = v
										break
									end
								end
							end
							local v2925, v2926, v2927, v2928
							if v2919 then
								v2925, v2926 = u60(ButtonText, LocalPlayer, stickerStack)
								if not v2925 or v2926 == "Red" then
									u2911 = os.clock() + 45
									return
								end
								if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p426) then
									return true
								end
								local status = t6.status
								local v2930
								local s12 = "Doing Sticker Stacker"
								local v2932 = v2920 or "Tickets"
								status(v2930, s12, "(" .. v2932 .. ")")
								if not v133(p426, stickerStack.Platform.Position, "Sticker Stack", nil, true) then
									return true
								end
								local v2933
								v2927, v2933 = u60(ButtonText, LocalPlayer, stickerStack)
								v2928 = v2933
								if v2927 and v2928 ~= "Red" then
									local StickerStackActivate = Events.StickerStackActivate
									local v2935 = StickerStackActivate
									local FireServer = StickerStackActivate.FireServer
									local v2937 = v2919 or "Tickets"
									FireServer(v2935, v2937)
									u2911 = os.clock() + 45
									return true
								end
								u2911 = os.clock() + 45
								return
							end
							if t12.toys.tickets then
								if not ((v2917.Eggs.Ticket or 0) < 25) then
									v2925, v2926 = u60(ButtonText, LocalPlayer, stickerStack)
									if not v2925 or v2926 == "Red" then
										u2911 = os.clock() + 45
										return
									end
									if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p426) then
										return true
									end
									t6.status(nil, "Doing Sticker Stacker", "(" ..(v2920 or "Tickets") .. ")")
									if not v133(p426, stickerStack.Platform.Position, "Sticker Stack", nil, true) then
										return true
									end
									v2927, v2928 = u60(ButtonText, LocalPlayer, stickerStack)
									if v2927 and v2928 ~= "Red" then
										Events.StickerStackActivate:FireServer(v2919 or "Tickets")
										u2911 = os.clock() + 45
										return true
									end
									u2911 = os.clock() + 45
									return
								end
							end
							u2911 = os.clock() + 300
							return
						end
					end
				end, nil, "stacker", {"passive"})
			end
			local u2938
			do
				_G._AtlasGetShrineCdLeft = function()
					local nowClk = os.clock()
					if u2938 and u2938 > nowClk then
						return u2938 - nowClk
					end
					local st = u60(ClientStatCache.Get, nil, {
						"SystemTimes",
						"WindShrine"
					})
					if type(st) == "number" and st > 0 then
						local diff = os.time() - st
						if diff < 3600 then
							local rem = 3600 - diff
							u2938 = nowClk + rem
							return rem
						end
					end
					return 0
				end
				t3.windshrine = function()
					u2938 = nil
					local anyOn = (t12.toys and (t12.toys.windshrine or t12.toys.shiverfarm)) or (t12.combat and (t12.combat.vialsdonate or t12.combat.windydonate))
					t1:Cancel("windshrine", anyOn, t1.task1, "cancelled", true)
				end
				u2118 = function(p428, p429, p430, pShiverEntry)
					if not u2938 then
						local v2939 = u60(ClientStatCache.Get, nil, {
							"SystemTimes",
							"WindShrine"
						})
						if v2939 and os.time()- v2939 < 3600 then
							u2938 = os.clock() +(3600 -(os.time()- v2939))
							return
						end
					elseif pShiverEntry and os.clock() < u2938 then
						return false
					end
					local v2940 = p429
					local CloudVial = p430
					local _activeShiverEntry = pShiverEntry
					local eggs
					if not v2940 and (t12.combat.vialsdonate or t12.combat.windydonate or t12.toys.windshrine or t12.toys.shiverfarm) then
						eggs = u60(ClientStatCache.Get, nil, "Eggs")
					end
					if not v2940 and eggs and t12.toys and t12.toys.enabled and t12.toys.shiverfarm and _G._AtlasPickNextShiver then
						local shPick = _G._AtlasPickNextShiver(eggs)
						if shPick then
							v2940 = shPick.item
							CloudVial = shPick.amount
							_activeShiverEntry = shPick
						end
					end
					if not v2940 and eggs and t12.combat.vialsdonate then
						local minV = tonumber(t12.combat.vialsmin) or 3
						CloudVial = eggs.CloudVial
						if CloudVial and CloudVial >= minV then
							v2940 = "CloudVial"
						end
					end
					if not v2940 and eggs and t12.combat.windydonate then
						local windyAlive = false
						if t18 and type(t18.windymob) == "table" then
							for wk in t18.windymob do
								if typeof(wk) == "Instance" and wk.Parent then
									windyAlive = true
									break
								else
									t18.windymob[wk] = nil
								end
							end
						end
						if not windyAlive then
							local wItem = t12.combat.windydonateitem or "FieldDice"
							local rawAmt = math.max(1, math.floor(tonumber(t12.combat.windydonateamt) or 1))
							local wAmt = (wItem == "Treat") and (rawAmt * 500) or rawAmt
							local owned = tonumber(eggs[wItem]) or 0
							if owned >= wAmt then
								v2940 = wItem
								CloudVial = wAmt
							else
								if t6 and t6.status then
									t6.status(nil, "Wind Shrine: need " .. tostring(wAmt) .. "x " .. tostring(wItem) .. " (have " .. tostring(owned) .. ")")
								end
							end
						end
					end
					if not v2940 and eggs and t12.toys.enabled and t12.toys.windshrine then
						CloudVial = tonumber(eggs[t12.toys.shrineitem]) or 0
						local reqAmt = tonumber(t12.toys.shrineamount) or 1
						if CloudVial >= reqAmt then
							v2940 = t12.toys.shrineitem
							CloudVial = reqAmt
						end
					end
					if not v2940 then
						u2938 = os.clock() + 45
						return
					end
					local npcsF = workspace:FindFirstChild("NPCs")
					local wsNpc = npcsF and npcsF:FindFirstChild("Wind Shrine")
					local wsPlat = wsNpc and (wsNpc:FindFirstChild("Platform") or wsNpc.PrimaryPart or wsNpc:FindFirstChildWhichIsA("BasePart"))
					local Position2 = wsPlat and wsPlat.Position
					if not Position2 then
						u2938 = os.clock() + 60
						return
					end
					if _activeShiverEntry then
						t6.status(nil, "Shiver Donate: " .. tostring(CloudVial) .. "x " .. tostring(v2940) .. " (" .. tostring(_activeShiverEntry.label) .. ")")
					else
						t6.status(nil, "Donating", tostring(CloudVial) .. "x", tostring(v2940), "to Wind Shrine")
					end
					if not v133(p428, Position2, "Wind Shrine") then
						return true
					end
					if t1 and t1.task1 then t1.task1.priority = 0 end
					if _activeShiverEntry and _G._AtlasOnShiverAttemptStart then
						pcall(_G._AtlasOnShiverAttemptStart, _activeShiverEntry)
					end
					local okDon, donRes = pcall(function()
						return Events.WindShrineDonation:InvokeServer(v2940, CloudVial)
					end)
					if _activeShiverEntry and _G._AtlasOnShiverAttemptResult then
						pcall(_G._AtlasOnShiverAttemptResult, _activeShiverEntry, okDon, donRes)
					end
					if not okDon or donRes == false then
						if t6 and t6.log then
							t6.log("Wind Shrine donate failed: " .. tostring(donRes))
						end
						u2938 = os.clock() + 60
						return true
					end
					u2938 = os.clock() + 3600
					wait(0.5)
					pcall(function() Events.WindShrineTrigger:FireServer() end)
					wait(0.5)
					local t185 = {
						origin = Position2,
						range = 52,
						loot = true,
						loot2 = true,
						ignoreprio = true,
						ignoreflower = true,
						ignorefield = true,
						ignoremask = true,
						ignoremats = true,
						ignoreconvert = true,
						ignoresprinklers = true,
						ignoreavoidmobs = true,
						ignorestatus = true
					}
					local maxLootDur = _activeShiverEntry and 14 or 8
					local idleStop = _activeShiverEntry and 1.5 or 1.0
					local now2, now3 = os.clock()
					while not p428.cancelled and os.clock()- now2 < maxLootDur do
						if RunService.Heartbeat:Wait() then
							if v143("windshrine", t185) then
								now3 = os.clock()
							end
							if not now3 or not (os.clock()- now3 > idleStop) then
								continue
							end
						end
						break
					end
					return true
				end
				_G._AtlasRunShiverNow = function(entry)
					if not entry or not entry.item then return false, "invalid" end
					local cdLeft = _G._AtlasGetShrineCdLeft and _G._AtlasGetShrineCdLeft() or 0
					if cdLeft > 0 then return false, "cd" end
					local eggs = u60(ClientStatCache.Get, nil, "Eggs") or {}
					local have = tonumber(eggs[entry.item]) or 0
					if have < (tonumber(entry.amount) or 1) then return false, "mats" end
					if t1 and t1.Add then
						task.spawn(function()
							pcall(u2118, {cancelled = false}, entry.item, entry.amount, entry)
						end)
						return true, "started"
					end
					return false, "busy"
				end
				t1:Add("windshrine", function(p431)
					local wantShrine = (t12.toys and t12.toys.enabled and (t12.toys.windshrine or t12.toys.shiverfarm))
						or (t12.combat and (t12.combat.windydonate or t12.combat.vialsdonate))
					if not wantShrine or (u2938 and os.clock() < u2938) then
						return
					end
					return u2118(p431)
				end, nil, "windshrine", {"passive"})
			end
			do
				local u2947
				t3.rbcstart = function()
					u2947 = nil
					t1:Cancel("rbcstart", t12.rbc.enabled, t1.task1, "cancelled", true)
				end
				u115 = function(p432, p433)
					p432 = p432 or u60(ClientStatCache.Get)
					p433 = p433 or p432.RoboChallenges.ActiveChallenge
					if u108 < 25 or not u60(t11.StatReqs, p432, {
							Type = "Completed Quests",
							Name = "Robo1"
						}) then
						return
					end
					if p433 then
						local v2948 = p433.RoundState == "Running"
						if not v2948 then
							local disableround = t12.rbc.disableround
							if disableround then
								disableround =(p433.FinishedRound or 0) + 1 >= t12.rbc.minround
							end
							v2948 = not disableround
						end
						return v2948
					end
					if (p432.Eggs.RoboPass or 0) > 0 then
						return true
					end
					if u108 >= 30 and t12.rbc.buypass then
						if (p432.Eggs.Ticket or 0) >= 50 and (t12.rbc.passcooldown == 0 or not u34.pass or t12.rbc.passcooldown * 60 < os.clock()- u34.pass) then
							return "buy"
						end
					end
				end
				t1:Add("rbcstart", function(p434)
					if u2947 and os.clock() < u2947 then
						return
					end
					local v2950 = u60(ClientStatCache.Get)
					local ActiveChallenge = v2950.RoboChallenges.ActiveChallenge
					if ActiveChallenge and ActiveChallenge.RoundState == "Running" then
						t1.tasks.rbc = true
						return true
					end
					local v2952 = u115(v2950, ActiveChallenge)
					if not v2952 then
						u2947 = os.clock() + 300
						return
					end
					if v2952 == "buy" then
						if u112(p434, {
								Name = "Robo Pass Dispenser",
								Position = workspace.Toys["Robo Pass Dispenser"].Platform.Position
							}) then
							return true
						end
						local now2 = os.clock()
						while not p434.cancelled and os.clock()- now2 < 4 do
							if (u60(ClientStatCache.Get, nil, {
									"Eggs",
									"RoboPass"
								}) or 0) == 0 then
								RunService.Heartbeat:Wait()
								continue
							end
							break
						end
						return true
					end
					local v2954 = t12.rbc[string.lower(t12.rbc.preset) .. "mask"]
					if t12.rbc.mask and not Character:FindFirstChild(v2954) and v141(p434, v2954) then
						return true
					end
					local v2955 = t12.rbc[string.lower(t12.rbc.preset) .. "tool"]
					if t12.rbc.tool and not Character:FindFirstChild(v2955) and v141(p434, v2955) then
						return true
					end
					if t12.rbc.precise and (t12.rbc.precisemin == 1 or ActiveChallenge and t12.rbc.precisemin <= ActiveChallenge.Round) then
						local precision, v2957 = u60(BuffTile.GetBuffInfo, "Precision")
						if not v2957 or v2957 < 10 or os.time()- precision > 30 then
							t6.status(true, "Maintaining 10x Precision")
							v123("Rose Field")
							local now2 = os.clock()
							local t186 = {
								ignoremask = true,
								ignoremats = true
							}
							while not p434.cancelled and os.clock()- now2 < 90 and (not v2957 or v2957 < 10 or os.time()- precision > 30) do
								if not RunService.Heartbeat:Wait() then
									break
								end
								v143("rbcstart", t186)
								precision, v2957 = u60(BuffTile.GetBuffInfo, "Precision")
							end
							if p434.cancelled then
								return true
							end
						end
					end
					local exitTo
					while true do
						if not ((v2950.Eggs.Cog or 0) >= 50) then
							exitTo = 1
							break
						end
						if not RunService.Heartbeat:Wait() then
							exitTo = 1
							break
						end
						local t187
						for k in t12.rbc.buydrives do
							local v2963 = v2950.Eggs[k .. "Drive"] or 0
							if v2963 < 5 and (k ~= "Glitched" or v2950.Eggs.Cog > 100 and v2950.RoboChallenges.HighestRound > 14) and (not t187 or k ~= "Glitched" and (t187.drive == "Glitched" or v2963 < t187.amount)) then
								t187 = {
									drive = k,
									amount = v2963
								}
							end
						end
						if not t187 then
							exitTo = 1
							break
						end
						local t188 = {
							Category = "Bundle",
							Type = "Robo Bear " .. t187.drive .. " Drive",
							Amount = 1
						}
						if not t11:CanPurchase(t188, v2950) then
							exitTo = 1
							break
						end
						t6.status(nil, "Buying", t187.drive, "Drive")
						if v133(p434, t27.DigitalBeeShop, "Digital Bee Shop") then
							wait(0.25)
							t6.status(true)
							if Events.ItemPackageEvent:InvokeServer("Purchase", t188) then
								wait(0.25)
								v2950 = u60(ClientStatCache.Update)
							else
								t6.error("Failed to buy", t187.drive)
							end
							continue
						end
						break
					end
					if exitTo ~= 1 then
						return true
					end
					local Model = t11.NPCTypes["Robo Bear"].Model
					if ActiveChallenge then
						t6.status(nil, "Starting RBC Round", ActiveChallenge.Round + 1)
					else
						t6.status(nil, "Starting Robo Bear Challenge")
					end
					if not v133(p434, Model.Platform.Position, "Robo Bear") then
						return true
					end
					u60(t11.NPCsButton, LocalPlayer, Model)
					local now2 = os.clock()
					local Dialog = t24.Dialog
					while not (p434.cancelled or Dialog.Visible or not (os.clock()- now2 < 2)) do
						RunService.Heartbeat:Wait()
					end
					if p434.cancelled or Dialog.Visible then
						wait(0.2)
						t30.rbc = os.clock()
						return true
					end
					t6.error("Failed to open Robo Bear dialog")
					t5.ToggleSwitch(t8.rbc.enabled, false)
				end, nil, "rbcstart")
			end
		end
