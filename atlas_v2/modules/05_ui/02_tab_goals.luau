-- [AtlasV2 Module] 05_ui/02_tab_goals.luau
-- Domain: ui | Orig Lines: 51225-53944 | Goals & Calculator tab
		local tab, second = v3815("Goals", "rbxassetid://15742519363", true)
		local _shopItems = {
			RoyalJelly = {posKey = "RoyalJellyShop", fallback = Vector3.new( - 298, 52, 68), name = "Royal Jelly Shop", unit = 1000000, chunks = {100, 10, 1}, label = "RJ"},
			Treat = {posKey = "TreatShop", fallback = Vector3.new( - 230, 5, 89), name = "Treat Shop", unit = 10000, chunks = {1000, 100, 10, 1}, label = "Treat"},
		}
		local _buyingShop = false
		local function _buyShopItem(itemType, qty, statusCb)
			local spec = _shopItems[itemType]
			if not spec then return end
			if _buyingShop then
				if statusCb then statusCb("Already buying...") end
				return
			end
			qty = math.floor(tonumber(qty) or 0)
			if qty < 1 then
				if statusCb then statusCb("Invalid amount") end
				return
			end
			_buyingShop = true
			task.spawn(function()
				local ok, err = pcall(function()
					local honey = LocalPlayer and LocalPlayer:FindFirstChild("CoreStats") and LocalPlayer.CoreStats:FindFirstChild("Honey") and LocalPlayer.CoreStats.Honey.Value or 0
					local afford = math.floor(honey / spec.unit)
					if afford < 1 then
						if statusCb then statusCb("Not enough honey for " .. spec.label) end
						return
					end
					local target = math.min(qty, afford)
					if statusCb then statusCb("Walking to " .. spec.name .. "...") end
					local shopPos =(t27 and t27[spec.posKey]) or spec.fallback
					local function _distToShop()
						local ch0 = LocalPlayer and LocalPlayer.Character
						local rt0 = ch0 and ch0:FindFirstChild("HumanoidRootPart")
						return rt0 and (rt0.Position - shopPos).Magnitude or math.huge
					end
					if _distToShop() > 16 and v133 then
						pcall(v133, {cancelled = false}, shopPos, spec.name)
					end
					if _distToShop() > 28 then
						local ch2 = LocalPlayer and LocalPlayer.Character
						local hum2 = ch2 and ch2:FindFirstChildOfClass("Humanoid")
						local rt2 = ch2 and ch2:FindFirstChild("HumanoidRootPart")
						if hum2 and rt2 and hum2.Health > 0 then
							if statusCb then statusCb("Walking to " .. spec.name .. "...") end
							local wStart = os.clock()
							local lastPos = rt2.Position
							local stuckAt = os.clock()
							while os.clock()- wStart < 12 and hum2.Health > 0 and rt2.Parent == ch2 do
								if (rt2.Position - shopPos).Magnitude <= 18 then break end
								hum2:MoveTo(shopPos)
								if (rt2.Position - lastPos).Magnitude < 0.8 then
									if os.clock()- stuckAt > 0.6 then
										hum2.Jump = true
										stuckAt = os.clock()
									end
								else
									lastPos = rt2.Position
									stuckAt = os.clock()
								end
								task.wait(0.2)
							end
						end
					end
					local finalDist = _distToShop()
					if finalDist > 28 then
						if statusCb then statusCb(string.format("%s shop unreachable (%.0f studs)", spec.label, finalDist == math.huge and - 1 or finalDist)) end
						return
					end
					local bought = 0
					if statusCb then statusCb("Buying " .. v48(target) .. " " .. spec.label .. "...") end
					local okExact, resExact = pcall(function()
						return Events.ItemPackageEvent:InvokeServer("Purchase", {
							Category = "Eggs",
							Type = itemType,
							Amount = target,
						})
					end)
					if okExact and resExact then
						bought = target
						task.wait(0.25)
						pcall(u60, ClientStatCache.Update)
					else
						while bought < target do
							local rem = target - bought
							local chunk = 1
							for _, sz in ipairs(spec.chunks) do
								if rem >= sz then chunk = sz break end
							end
							if statusCb then statusCb(string.format("Buying %s %d/%d...", spec.label, bought, target)) end
							local okBuy, resBuy = pcall(function()
								return Events.ItemPackageEvent:InvokeServer("Purchase", {
									Category = "Eggs",
									Type = itemType,
									Amount = chunk,
								})
							end)
							if not okBuy or not resBuy then break end
							bought += chunk
							task.wait(0.25)
							pcall(u60, ClientStatCache.Update)
						end
					end
					if statusCb then
						statusCb(bought > 0 and ("Bought " .. v48(bought) .. " " .. spec.label) or (spec.label .. " purchase failed"))
					end
				end)
				_buyingShop = false
				if not ok then
					warn("[Goals BuyShop] " .. tostring(err))
					if statusCb then statusCb("Buy error") end
				end
			end)
		end
		local function _collectFullOrders(rootKey, rootAmount, tree, rootTargetTotal, blenderTotals)
			local ordered, seen = {}, {}
			local function addOrder(name, count, targetNeed)
				count = math.floor(tonumber(count) or 0)
				if not name or categories[name] ~= "Blender" or count < 1 then return end
				local tNeed = targetNeed and math.floor(tonumber(targetNeed) or 0) or nil
				if seen[name] then
					seen[name].count += count
					if tNeed and tNeed > 0 then
						seen[name].targetTotal =(seen[name].targetTotal or 0) + tNeed
						seen[name].recalcOnAccept = true
					end
				else
					local entry = {
						name = name,
						count = count,
						targetTotal =(tNeed and tNeed > 0) and tNeed or nil,
						recalcOnAccept =(tNeed and tNeed > 0) and true or nil,
					}
					seen[name] = entry
					table.insert(ordered, entry)
				end
			end
			local function walk(nodes)
				if not nodes then return end
				for _, node in ipairs(nodes) do
					if node and not node.preview then
						local inB = (blenderTotals and blenderTotals[node.key] and tonumber(blenderTotals[node.key].total)) or 0
						local miss = math.max(0, (node.need or 0)-(node.have or 0)- inB)
						if miss > 0 and categories[node.key] == "Blender" then
							if node.children then walk(node.children) end
							addOrder(node.key, miss, node.need)
						end
					end
				end
			end
			walk(tree)
			if rootKey and categories[rootKey] == "Blender" then
				addOrder(rootKey, rootAmount or 1, rootTargetTotal)
			end
			return ordered
		end
		local function _makeClockBadge(parent, x, y, sz, color)
			local ring = instanceNew("Frame")
			ring.Name = "CraftingClock"
			ring.Size = UDim2.fromOffset(sz, sz)
			ring.Position = UDim2.fromOffset(x, y)
			ring.BackgroundColor3 = Color3.fromRGB(26, 22, 12)
			ring.BackgroundTransparency = 0.08
			ring.BorderSizePixel = 0
			ring.ZIndex = 5
			ring.Visible = false
			ring.Parent = parent
			local rc = instanceNew("UICorner")
			rc.CornerRadius = UDim.new(1, 0)
			rc.Parent = ring
			local rs = instanceNew("UIStroke")
			rs.Color = color
			rs.Thickness = 1.2
			rs.Parent = ring
			local hand1 = instanceNew("Frame")
			hand1.BorderSizePixel = 0
			hand1.BackgroundColor3 = color
			hand1.AnchorPoint = Vector2.new(0.5, 1)
			hand1.Position = UDim2.new(0.5, 0, 0.5, 1)
			hand1.Size = UDim2.fromOffset(1, math.max(2, math.floor(sz * 0.34)))
			hand1.ZIndex = 6
			hand1.Parent = ring
			local hand2 = instanceNew("Frame")
			hand2.BorderSizePixel = 0
			hand2.BackgroundColor3 = color
			hand2.AnchorPoint = Vector2.new(0, 0.5)
			hand2.Position = UDim2.new(0.5, 0, 0.5, 0)
			hand2.Size = UDim2.fromOffset(math.max(2, math.floor(sz * 0.28)), 1)
			hand2.ZIndex = 6
			hand2.Parent = ring
			return ring
		end
		local _itemColors = {
			BlueExtract = Color3.fromRGB(48, 108, 206),
			["Diamond Mask"] = Color3.fromRGB(56, 128, 214),
			["Tide Popper"] = Color3.fromRGB(44, 136, 204),
			["Cobalt Guard"] = Color3.fromRGB(50, 96, 198),
			HydroponicPlanter = Color3.fromRGB(52, 132, 202),
			["Blue ClayPlanter"] = Color3.fromRGB(58, 114, 192),
			SmoothDice = Color3.fromRGB(64, 118, 196),
			RedExtract = Color3.fromRGB(186, 56, 62),
			["Demon Mask"] = Color3.fromRGB(178, 48, 56),
			["Dark Scythe"] = Color3.fromRGB(172, 42, 52),
			["Crimson Guard"] = Color3.fromRGB(188, 52, 60),
			["Heat-TreatedPlanter"] = Color3.fromRGB(184, 78, 48),
			["Red ClayPlanter"] = Color3.fromRGB(174, 72, 62),
			LoadedDice = Color3.fromRGB(168, 58, 74),
			["Gummy Mask"] = Color3.fromRGB(196, 76, 152),
			["Gummy Boots"] = Color3.fromRGB(196, 76, 152),
			Gummyballer = Color3.fromRGB(188, 68, 160),
			Gumdrops = Color3.fromRGB(192, 74, 146),
			Glue = Color3.fromRGB(176, 88, 168),
			CandyPlanter = Color3.fromRGB(190, 84, 142),
			PurplePotion = Color3.fromRGB(128, 72, 184),
			SuperSmoothie = Color3.fromRGB(136, 70, 178),
			PesticidePlanter = Color3.fromRGB(116, 138, 64),
			SwirledWax = Color3.fromRGB(124, 96, 184),
			StarJelly = Color3.fromRGB(52, 152, 148),
			Glitter = Color3.fromRGB(76, 146, 174),
			["Petal Wand"] = Color3.fromRGB(176, 128, 152),
			["Petal Belt"] = Color3.fromRGB(176, 128, 152),
			PetalPlanter = Color3.fromRGB(174, 118, 144),
			PlentyPlanter = Color3.fromRGB(72, 148, 116),
			Turpentine = Color3.fromRGB(64, 138, 112),
			CausticWax = Color3.fromRGB(132, 156, 56),
			Enzymes = Color3.fromRGB(178, 132, 48),
			Oil = Color3.fromRGB(168, 136, 54),
			["Honeycomb Belt"] = Color3.fromRGB(184, 134, 42),
			MoonCharm = Color3.fromRGB(162, 148, 72),
			TropicalDrink = Color3.fromRGB(182, 118, 52),
			SoftWax = Color3.fromRGB(164, 146, 92),
			HardWax = Color3.fromRGB(152, 128, 78),
			["Coconut Canister"] = Color3.fromRGB(142, 126, 98),
			["Coconut Belt"] = Color3.fromRGB(142, 126, 98),
			["Coconut Clogs"] = Color3.fromRGB(142, 126, 98),
			TackyPlanter = Color3.fromRGB(156, 108, 68),
			PlasticPlanter = Color3.fromRGB(118, 132, 148),
			FieldDice = Color3.fromRGB(136, 124, 108),
		}
		local function _itemAccentColor(key)
			return (key and _itemColors[key]) or Color3.fromRGB(64, 86, 142)
		end
		local groupNames, allGoalItems = {}, {}
		for _, g in ipairs(groups) do
			for i = 3, #g do
				groupNames[g[i] ] = g[1]
				table.insert(allGoalItems, g[i])
			end
		end
		local function panel(title, field, default, calculator)
			local folder = v3816(title, tab, calculator and second or nil)
			local addQueueBtn, addQueueStroke
			local header = instanceNew("TextButton")
			header.Name = "GoalItemSelector"
			header.Size = UDim2.new(1, - 4, 0, calculator and 34 or 28)
			header.BackgroundColor3 = calculator and Color3.fromRGB(28, 30, 40) or Color3.fromRGB(28, 30, 34)
			header.BackgroundTransparency = calculator and 0.08 or 0.05
			header.BorderSizePixel = 0
			header.AutoButtonColor = false
			header.Text = ""
			header.ClipsDescendants = true
			header.Parent = folder.Box
			local hCorner = instanceNew("UICorner")
			hCorner.CornerRadius = UDim.new(0, calculator and 6 or 4)
			hCorner.Parent = header
			local headerStroke = instanceNew("UIStroke")
			headerStroke.Color = calculator and _itemAccentColor(default) or Color3.fromRGB(65, 67, 71)
			headerStroke.Transparency = calculator and 0.45 or 0.55
			headerStroke.Thickness = 1
			headerStroke.Parent = header
			local accentBar = instanceNew("Frame")
			accentBar.BorderSizePixel = 0
			accentBar.BackgroundColor3 = _itemAccentColor(default)
			accentBar.Size = UDim2.new(0, 0, 0, 0)
			accentBar.Visible = false
			accentBar.Parent = header
			local abc = instanceNew("UICorner")
			abc.CornerRadius = UDim.new(1, 0)
			abc.Parent = accentBar
			local thumb = instanceNew("Frame")
			thumb.Size = calculator and UDim2.fromOffset(24, 24) or UDim2.fromOffset(20, 20)
			thumb.Position = calculator and UDim2.fromOffset(6, 5) or UDim2.fromOffset(5, 4)
			thumb.BackgroundTransparency = 1
			thumb.Parent = header
			local name = label(header, "", calculator and 35 or 30, 0, 0, calculator and 34 or 28)
			name.Size = UDim2.new(1, calculator and - 117 or - 168, 0, calculator and 34 or 28)
			name.TextTruncate = Enum.TextTruncate.AtEnd
			name.Font = Enum.Font.GothamBold
			name.TextSize = calculator and 13 or 11.5
			name.TextColor3 = Color3.fromRGB(236, 238, 244)
			local catTag = label(header, groupNames[default] or "", 0, 0, 0, 34)
			catTag.Size = UDim2.fromOffset(42, 34)
			catTag.Position = UDim2.new(1, calculator and - 118 or - 178, 0, 0)
			catTag.Visible = calculator == true
			catTag.Font = Enum.Font.GothamMedium
			catTag.TextSize = 10
			catTag.TextXAlignment = Enum.TextXAlignment.Right
			catTag.TextColor3 = Color3.fromRGB(168, 176, 198)
			local function makeHeaderNavBtn(txt, xOff, w)
				local b = instanceNew("TextButton")
				b.Size = UDim2.fromOffset(w, 22)
				b.Position = UDim2.new(1, xOff, 0.5, - 11)
				b.BackgroundColor3 = Color3.fromRGB(42, 46, 62)
				b.BackgroundTransparency = 0.12
				b.BorderSizePixel = 0
				b.AutoButtonColor = false
				b.Text = txt
				b.Font = Enum.Font.GothamBold
				b.TextSize = 12
				b.TextColor3 = Color3.fromRGB(232, 238, 250)
				b.ZIndex = 3
				b.Parent = header
				local bc = instanceNew("UICorner")
				bc.CornerRadius = UDim.new(0, 5)
				bc.Parent = b
				local bs = instanceNew("UIStroke")
				bs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				bs.Color = Color3.fromRGB(76, 86, 112)
				bs.Transparency = 0.4
				bs.Thickness = 1
				bs.Parent = b
				return b
			end
			local prevBtn = makeHeaderNavBtn("<", - 74, 20)
			local nextBtn = makeHeaderNavBtn(">", - 51, 20)
			local arrowHolder = makeHeaderNavBtn("", - 28, 22)
			arrowHolder.Name = "GoalPickerToggle"
			local arrow = chevron(arrowHolder, - 90)
			if not calculator then
				addQueueBtn = instanceNew("TextButton")
				addQueueBtn.Name = "AddToBlenderQueueBtn"
				addQueueBtn.Text = "Add"
				addQueueBtn.Font = Enum.Font.GothamBold
				addQueueBtn.TextSize = 10
				addQueueBtn.TextColor3 = Color3.fromRGB(240, 244, 250)
				addQueueBtn.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
				addQueueBtn.BackgroundTransparency = 0.1
				addQueueBtn.BorderSizePixel = 0
				addQueueBtn.AutoButtonColor = false
				addQueueBtn.Size = UDim2.fromOffset(52, 22)
				addQueueBtn.Position = UDim2.new(1, - 130, 0.5, - 11)
				addQueueBtn.ZIndex = 4
				addQueueBtn.Parent = header
				local aqc = instanceNew("UICorner")
				aqc.CornerRadius = UDim.new(0, 4)
				aqc.Parent = addQueueBtn
				addQueueStroke = instanceNew("UIStroke")
				addQueueStroke.Color = Color3.fromRGB(66, 150, 250)
				addQueueStroke.Transparency = 0.45
				addQueueStroke.Thickness = 1
				addQueueStroke.Parent = addQueueBtn
			end
			local number
			local function save()
				local ok = pcall(function()
					if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				end)
				if not ok then warn("Goals: preset save failed") end
			end
			local dirty = true
			if calculator then
				local bar = instanceNew("Frame")
				bar.BackgroundTransparency = 1
				bar.Size = UDim2.new(1, - 4, 0, 26)
				bar.Parent = folder.Box
				label(bar, "Amount", 4, 0, 140, 26)
				number = instanceNew("TextBox")
				number.Size = UDim2.fromOffset(72, 24)
				number.Position = UDim2.new(1, - 102, 0, 0)
				number.BackgroundTransparency = 0.65
				number.BackgroundColor3 = color35
				number.TextColor3 = Color3.new(1, 1, 1)
				number.Font = Enum.Font.GothamBold
				number.TextSize = 13
				number.BorderSizePixel = 0
				number.Parent = bar
				local function change(n)
					if n and n % 1 == 0 and n >= 1 and n <= 2147483647 then
						t12.goals.amount = n
						dirty = true
						save()
					end
					number.Text = tostring(t12.goals.amount)
				end
				number.FocusLost:Connect(function() change(tonumber(number.Text)) end)
				for _, step in ipairs({ - 1, 1}) do
					local b = t7.button:Clone()
					b.Text = step == 1 and "+" or "-"
					b.Size = UDim2.fromOffset(26, 24)
					b.Position = UDim2.new(1, step == 1 and - 26 or - 132, 0, 0)
					b.Parent = bar
					b.Activated:Connect(function() change(t12.goals.amount + step) end)
				end
			end
			local flashGen = 0
			local function flashQueueBtn(msg)
				if not addQueueBtn then return end
				flashGen += 1
				local g = flashGen
				addQueueBtn.Text = msg
				task.delay(1.5, function()
					if flashGen == g and addQueueBtn and addQueueBtn.Parent then
						addQueueBtn.Text = "Add"
					end
				end)
			end
			local function setActionNote(msg)
				if msg and msg ~= "" then flashQueueBtn(msg) end
			end
			local lastTree, lastCalcKey, lastCalcAmt
			local function _queueOrders(list, _labelTxt)
				local api = _G.AtlasBlender16
				if not api then
					flashQueueBtn("Queue not ready")
					return
				end
				if not list or #list == 0 then
					flashQueueBtn("All stocked")
					return
				end
				local added = api.enqueueMany and api.enqueueMany(list) or 0
				if not api.enqueueMany then
					for _, o in ipairs(list) do
						if api.enqueue(o.name, o.count) then added += 1 end
					end
				end
				flashQueueBtn("Added to queue (" .. tostring(added) .. ")")
			end
			local _triggerQueueMissing
			if addQueueBtn then
				local _lastAddQueueClick = 0
				_triggerQueueMissing = function()
					local nowC = os.clock()
					if nowC - _lastAddQueueClick < 0.35 then
						return
					end
					_lastAddQueueClick = nowC
					local k = t12.goals[field]
					local amt = calculator and (t12.goals.amount or 1) or 1
					local tree = lastTree
					local okS, liveStats = pcall(u60, ClientStatCache.Get)
					if okS and liveStats and liveStats.Eggs then
						local okR, _, freshTree = pcall(requirements, k, amt, liveStats)
						if okR and freshTree then
							tree = freshTree
							lastTree = freshTree
						end
					end
					local bMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(okS and liveStats or nil) or nil
					local rootInB = (bMap and k and bMap[k] and tonumber(bMap[k].total)) or 0
					local rootHave = (okS and liveStats and liveStats.Eggs and tonumber(liveStats.Eggs[k])) or 0
					local rootNeed = math.max(0, amt - rootHave - rootInB)
					local orders = _collectFullOrders((categories[k] == "Blender" and rootNeed > 0) and k or nil, rootNeed, tree, amt, bMap)
					_queueOrders(orders)
				end
				addQueueBtn.Activated:Connect(_triggerQueueMissing)
			end
			local bStripStatus, bStripFill, bStripQueue, bStripAutoBtn, bStripAutoStroke
			local function _refreshBlenderStrip()
				if not bStripStatus then return end
				local snap = _G._AtlasBlenderSnap
				local autoOn = t12 and t12.options and t12.options.blender == true
				if bStripAutoBtn then
					bStripAutoBtn.Text = autoOn and "Auto: ON" or "Auto"
					bStripAutoBtn.TextColor3 = autoOn and Color3.fromRGB(238, 255, 245) or Color3.fromRGB(190, 198, 212)
					bStripAutoBtn.BackgroundColor3 = autoOn and Color3.fromRGB(38, 108, 72) or Color3.fromRGB(38, 42, 52)
				end
				if bStripAutoStroke then
					bStripAutoStroke.Color = autoOn and Color3.fromRGB(84, 214, 142) or Color3.fromRGB(70, 76, 92)
				end
				if snap and snap.active and snap.recipe then
					local nm = display(snap.recipe)
					local leftS = (snap.left and snap.left > 0) and duration(snap.left) or "--"
					bStripStatus.Text = "⏳ " .. nm .. " ×" .. tostring(snap.count or 1) .. " • " .. leftS
					bStripStatus.TextColor3 = Color3.fromRGB(246, 206, 92)
					if bStripFill then
						bStripFill.BackgroundColor3 = Color3.fromRGB(246, 206, 92)
						bStripFill.Size = UDim2.new(math.clamp(tonumber(snap.pct) or 0, 0, 1), 0, 1, 0)
					end
				else
					local qCnt = (snap and tonumber(snap.queueCount)) or 0
					bStripStatus.Text = qCnt > 0 and ("Blender Idle • " .. tostring(qCnt) .. " queued") or "Blender Idle"
					bStripStatus.TextColor3 = qCnt > 0 and Color3.fromRGB(186, 206, 242) or Color3.fromRGB(160, 168, 184)
					if bStripFill then
						bStripFill.BackgroundColor3 = Color3.fromRGB(66, 150, 250)
						bStripFill.Size = UDim2.new(0, 0, 1, 0)
					end
				end
				if bStripQueue then
					local qCnt = (snap and tonumber(snap.queueCount)) or 0
					local eta = (snap and tonumber(snap.totalEta)) or 0
					bStripQueue.Text = qCnt > 0 and ("Q:" .. tostring(qCnt) .. (eta > 0 and (" • " .. duration(eta)) or "")) or "Empty"
				end
			end
			if not calculator then
				local bStrip = instanceNew("Frame")
				bStrip.Name = "GoalsBlenderStrip"
				bStrip.Size = UDim2.new(1, - 4, 0, 44)
				bStrip.BackgroundColor3 = Color3.fromRGB(24, 27, 34)
				bStrip.BackgroundTransparency = 0.08
				bStrip.BorderSizePixel = 0
				bStrip.Parent = folder.Box
				local bsc = instanceNew("UICorner")
				bsc.CornerRadius = UDim.new(0, 5)
				bsc.Parent = bStrip
				local bss = instanceNew("UIStroke")
				bss.Color = Color3.fromRGB(64, 72, 90)
				bss.Transparency = 0.5
				bss.Thickness = 1
				bss.Parent = bStrip
				bStripStatus = label(bStrip, "Blender Idle", 7, 3, 150, 20)
				bStripStatus.Font = Enum.Font.GothamBold
				bStripStatus.TextSize = 10.5
				bStripStatus.TextTruncate = Enum.TextTruncate.AtEnd
				bStripStatus.TextColor3 = Color3.fromRGB(170, 178, 194)
				local function _makeMiniStripBtn(txt, xOff, w, bgCol, stCol)
					local b = instanceNew("TextButton")
					b.Size = UDim2.fromOffset(w, 18)
					b.Position = UDim2.new(1, xOff, 0, 4)
					b.BackgroundColor3 = bgCol
					b.BackgroundTransparency = 0.08
					b.BorderSizePixel = 0
					b.AutoButtonColor = false
					b.Text = txt
					b.Font = Enum.Font.GothamBold
					b.TextSize = 9.5
					b.TextColor3 = Color3.fromRGB(234, 240, 250)
					b.Parent = bStrip
					local bc = instanceNew("UICorner")
					bc.CornerRadius = UDim.new(0, 4)
					bc.Parent = b
					local bs = instanceNew("UIStroke")
					bs.Color = stCol
					bs.Transparency = 0.4
					bs.Thickness = 1
					bs.Parent = b
					return b, bs
				end
				local progSyncBtn = _makeMiniStripBtn("Prog", - 144, 34, Color3.fromRGB(48, 56, 78), Color3.fromRGB(96, 122, 168))
				local missBtn = _makeMiniStripBtn("+Miss", - 107, 42, Color3.fromRGB(46, 68, 112), Color3.fromRGB(82, 148, 242))
				bStripAutoBtn, bStripAutoStroke = _makeMiniStripBtn("Auto", - 62, 56, Color3.fromRGB(38, 42, 52), Color3.fromRGB(70, 76, 92))
				progSyncBtn.Activated:Connect(function()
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
					if firstName then
						local matchedKey = categories[firstName] and firstName or nil
						if not matchedKey then
							local norm = firstName:lower():gsub("[%s%-']", "")
							for _, gk in ipairs(allGoalItems) do
								local gNorm = tostring(gk):lower():gsub("[%s%-']", "")
								local dNorm = tostring(display(gk)):lower():gsub("[%s%-']", "")
								if gNorm == norm or dNorm == norm then
									matchedKey = gk
									break
								end
							end
						end
						if matchedKey then
							t12.goals[field] = matchedKey
							dirty = true
							save()
						else
							flashQueueBtn("No match")
						end
					else
						flashQueueBtn("No prog")
					end
				end)
				missBtn.Activated:Connect(function()
					if _triggerQueueMissing then _triggerQueueMissing() end
				end)
				bStripAutoBtn.Activated:Connect(function()
					local api = _G.AtlasBlender16
					local nextState = not (t12 and t12.options and t12.options.blender == true)
					if api and api.setEnabled then
						api.setEnabled(nextState)
					elseif t12 and t12.options then
						t12.options.blender = nextState
						save()
					end
					_refreshBlenderStrip()
				end)
				local miniTrack = instanceNew("Frame")
				miniTrack.BorderSizePixel = 0
				miniTrack.BackgroundColor3 = Color3.fromRGB(42, 46, 58)
				miniTrack.Position = UDim2.fromOffset(7, 30)
				miniTrack.Size = UDim2.new(1, - 88, 0, 5)
				miniTrack.Parent = bStrip
				local mtc = instanceNew("UICorner")
				mtc.CornerRadius = UDim.new(0, 3)
				mtc.Parent = miniTrack
				bStripFill = instanceNew("Frame")
				bStripFill.BorderSizePixel = 0
				bStripFill.BackgroundColor3 = Color3.fromRGB(66, 150, 250)
				bStripFill.Size = UDim2.new(0, 0, 1, 0)
				bStripFill.Parent = miniTrack
				local mfc = instanceNew("UICorner")
				mfc.CornerRadius = UDim.new(0, 3)
				mfc.Parent = bStripFill
				bStripQueue = label(bStrip, "Empty", 0, 24, 0, 16)
				bStripQueue.Position = UDim2.new(1, - 78, 0, 24)
				bStripQueue.Size = UDim2.fromOffset(71, 16)
				bStripQueue.TextXAlignment = Enum.TextXAlignment.Right
				bStripQueue.Font = Enum.Font.GothamBold
				bStripQueue.TextSize = 9.5
				bStripQueue.TextColor3 = Color3.fromRGB(168, 178, 198)
				_G._AtlasRefreshGoalsBlenderStrip = _refreshBlenderStrip
				_refreshBlenderStrip()
			end
			local function scroll()
				local view = instanceNew("ScrollingFrame")
				view.BackgroundTransparency = 1
				view.BorderSizePixel = 0
				view.Size = UDim2.new(1, - 10, 0, 218)
				view.CanvasSize = UDim2.new()
				view.ScrollingDirection = Enum.ScrollingDirection.Y
				view.ScrollBarThickness = 4
				view.Parent = folder.Box
				return view
			end
			local body, picker = scroll(), scroll()
			picker.Visible = false
			local viewGrab = instanceNew("TextButton")
			viewGrab.Size = UDim2.new(1, - 10, 0, 10)
			viewGrab.BackgroundColor3 = Color3.fromRGB(48, 52, 68)
			viewGrab.BackgroundTransparency = 0.35
			viewGrab.BorderSizePixel = 0
			viewGrab.Text = "⋮⋮   drag to resize   ⋮⋮"
			viewGrab.TextSize = 8
			viewGrab.Font = Enum.Font.GothamBold
			viewGrab.TextColor3 = Color3.fromRGB(160, 174, 198)
			viewGrab.AutoButtonColor = false
			viewGrab.Parent = folder.Box
			local vgc = instanceNew("UICorner")
			vgc.CornerRadius = UDim.new(0, 3)
			vgc.Parent = viewGrab
			do
				local resizing, startY, startH = false, 0, 218
				viewGrab.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						resizing = true
						startY = inp.Position.Y
						startH = body.Size.Y.Offset
					end
				end)
				t10:Add("viewGrabResizeChanged", UserInputService.InputChanged:Connect(function(inp)
					if resizing and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
						local nh = math.clamp(startH +(inp.Position.Y - startY), 120, 560)
						body.Size = UDim2.new(1, - 10, 0, nh)
						picker.Size = UDim2.new(1, - 10, 0, nh)
						if folder.Open then t5.RefreshFolder(folder) end
					end
				end))
				t10:Add("viewGrabResizeEnded", UserInputService.InputEnded:Connect(function(inp)
					if resizing and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
						resizing = false
					end
				end))
			end
			local tiles, tileStrokes, rows = {}, {}, {}
			local lastToggleAt = 0
			local function toggle()
				if os.clock()- lastToggleAt < 0.08 then return end
				lastToggleAt = os.clock()
				picker.Visible = not picker.Visible
				body.Visible = not picker.Visible
				TweenService:Create(arrow, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Rotation = picker.Visible and 90 or - 90
				}):Play()
				if not picker.Visible or next(tiles) then return end
				local y = 2
				local columns = math.clamp(math.floor(math.max(picker.AbsoluteSize.X - 8, 160) / 78), 2, 4)
				for _, group in ipairs(groups) do
					local gHdr = label(picker, string.upper(group[1]), 2, y, 12, 20)
					gHdr.Font = Enum.Font.GothamBold
					gHdr.TextSize = 10
					gHdr.TextColor3 = Color3.fromRGB(168, 174, 196)
					local gLine = instanceNew("Frame")
					gLine.BorderSizePixel = 0
					gLine.BackgroundColor3 = Color3.fromRGB(58, 62, 82)
					gLine.Size = UDim2.new(1, - 12, 0, 1)
					gLine.Position = UDim2.fromOffset(2, y + 19)
					gLine.Parent = picker
					y += 24
					for i = 3, #group do
						local key = group[i]
						local selected = key == t12.goals[field]
						local tile = instanceNew("TextButton")
						tile.Size = UDim2.new(1 / columns, - 8, 0, 64)
						tile.Position = UDim2.new((i - 3) % columns / columns, 2, 0, y + math.floor((i - 3) / columns) * 68)
						tile.Text = ""
						tile.AutoButtonColor = false
						tile.BorderSizePixel = 0
						tile.BackgroundColor3 = selected and _itemAccentColor(key) or Color3.fromRGB(28, 30, 40)
						tile.BackgroundTransparency = selected and 0.55 or 0.12
						tile.Parent = picker
						local tc = instanceNew("UICorner")
						tc.CornerRadius = UDim.new(0, 5)
						tc.Parent = tile
						local ts = instanceNew("UIStroke")
						ts.Color = selected and _itemAccentColor(key) or Color3.fromRGB(54, 58, 76)
						ts.Transparency = selected and 0.15 or 0.45
						ts.Thickness = 1
						ts.Parent = tile
						tiles[key] = tile
						tileStrokes[key] = ts
						local holder = instanceNew("Frame")
						holder.Size = UDim2.fromOffset(28, 28)
						holder.Position = UDim2.new(0.5, - 14, 0, 5)
						holder.BackgroundTransparency = 1
						holder.Parent = tile
						local caption = label(tile, display(key), 3, 34, 6, 28)
						caption.TextXAlignment = Enum.TextXAlignment.Center
						caption.TextWrapped = true
						caption.TextSize = 10
						caption.TextColor3 = Color3.fromRGB(230, 234, 244)
						tile.MouseButton1Click:Connect(function()
							t12.goals[field] = key
							dirty = true
							body.CanvasPosition = Vector2.zero
							toggle()
							save()
						end)
						icon(holder, key, 0, 0, 28)
					end
					y += math.ceil((#group - 2) / columns) * 68 + 4
				end
				picker.CanvasSize = UDim2.fromOffset(0, y)
			end
			local function cycleItem(step)
				if#allGoalItems == 0 then return end
				local cur = t12.goals[field]
				local idx = 1
				for i, k in ipairs(allGoalItems) do
					if k == cur then idx = i break end
				end
				local nextIdx =((idx - 1 + step) % #allGoalItems) + 1
				t12.goals[field] = allGoalItems[nextIdx]
				dirty = true
				body.CanvasPosition = Vector2.zero
				if picker.Visible then toggle() end
				save()
			end
			prevBtn.MouseButton1Click:Connect(function() cycleItem( - 1) end)
			nextBtn.MouseButton1Click:Connect(function() cycleItem(1) end)
			arrowHolder.MouseButton1Click:Connect(toggle)
			header.MouseButton1Click:Connect(toggle)
			local expanded, hints, buyOpen = {}, {}, {}
			local function flatten(lines, tree, seconds)
				if not tree then return lines end
				local visible = {}
				if seconds and seconds > 0 then
					table.insert(visible, {title = "Craft time: " .. duration(seconds)})
				end
				local function visit(nodes, path)
					for index, node in ipairs(nodes) do
						local nextPath = path ..(index < #nodes and "1" or "0")
						node.guides = nextPath
						table.insert(visible, node)
						local open = node.children and expanded[node.id]
						local guides = nextPath ..(open and "1" or "")
						if hints[node.id] then table.insert(visible, {hint = node.key, guides = guides}) end
						if open then
							if node.have >= node.need then table.insert(visible, {title = "Recipe for 1 (already stocked)", guides = guides}) end
							visit(node.children, nextPath)
						end
					end
				end
				visit(tree, "")
				for i = 2, #lines do
					if lines[i].title then
						for j = i, #lines do
							local item = lines[j]
							if item.key then item.id = "base/" .. item.key end
							table.insert(visible, item)
							if item.id and hints[item.id] then table.insert(visible, {hint = item.key}) end
						end
						break
					end
				end
				return visible
			end
			local lastStats, lastLines, lastBlenderSig
			local function _computeBlenderSig(bMap)
				if not bMap then return "" end
				local parts = {}
				for k, v in bMap do
					table.insert(parts, tostring(k) .. ":" .. tostring(v.total or 0) .. ":" .. (v.isCrafting and "1" or "0") .. ":" .. tostring(v.left or 0))
				end
				table.sort(parts)
				return table.concat(parts, "|")
			end
			local function render(lines)
				lastLines = lines
				local bMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(lastStats) or nil
				lastBlenderSig = _computeBlenderSig(bMap)
				local y = 0
				for i, line in ipairs(lines) do
					local row = rows[i]
					local guides = line.guides or ""
					local opened = line.children and expanded[line.id] or false
					local isBuyable =(line.key ~= nil and _shopItems[line.key] ~= nil and line.id ~= nil)
					local buyShown = isBuyable and (buyOpen[line.id] == true) or false
					local offset = math.min(#guides, 6) * 12
					local fold = line.children ~= nil
					local isBlend =(line.key ~= nil and categories[line.key] == "Blender" and line.id ~= nil)
					local hint = line.id and sources[line.key] ~= nil
					local rightPad =(buyShown and 156) or (isBlend and (fold and 118 or 90)) or (fold and 68) or (hint and 62) or 36
					local rowH = line.key and 44 or 25
					if not row or row.key ~= line.key or row.id ~= line.id or row.hint ~= line.hint or row.guides ~= guides or row.opened ~= opened or row.buyShown ~= buyShown then
						if row then row.box:Destroy() end
						row = {box = instanceNew("Frame"), key = line.key, id = line.id, hint = line.hint, buyShown = buyShown}
						rows[i] = row
						row.box.BackgroundTransparency = 1
						row.guides, row.opened = guides, opened
						local function branch(x, top, width, height)
							local bar = instanceNew("Frame")
							bar.BorderSizePixel = 0
							bar.BackgroundColor3 = Color3.fromRGB(111, 139, 167)
							bar.Position = UDim2.fromOffset(x, top)
							bar.Size = UDim2.new(0, width, height and 0 or 1, height or 0)
							bar.Parent = row.box
						end
						for j = 1, offset / 12 do
							local x = - 12 * j + 4
							local through = guides:sub( - j, - j) == "1"
							if through then branch(x, 0, 1) end
							if j == 1 and (line.key or line.hint) then
								if not through then branch(x, 0, 1, line.hint and 14 or 19) end
								if line.key then branch(x, 18, 8, 1) end
								if fold and expanded[line.id] then branch(4, 33, 1, 11) end
							end
						end
						row.box.Parent = body
						if line.hint then
							row.hintLayout = sourceGrid(row.box, line.hint, 4)
						else
							row.title = label(row.box, "", line.key and 32 or 2, 0, line.key and rightPad or 6, 21)
						end
						if line.key then
							icon(row.box, line.key, 1, 6, 26)
							row.clock = _makeClockBadge(row.box, 17, 21, 11, Color3.fromRGB(246, 206, 92))
							row.detail = label(row.box, "", 32, 19, rightPad, 17)
							row.detail.TextSize = 11
							if fold then
								makeExpandBtn(row.box, opened, - 30, - 12, function()
									expanded[line.id] = not expanded[line.id]
									dirty = true
								end)
							end
							if isBuyable then
								local clickBtn = instanceNew("TextButton")
								clickBtn.BackgroundTransparency = 1
								clickBtn.Text = ""
								clickBtn.Size = UDim2.new(1, buyShown and - 128 or - 34, 0, 36)
								clickBtn.Parent = row.box
								clickBtn.Activated:Connect(function()
									buyOpen[line.id] = not buyOpen[line.id]
									dirty = true
								end)
							end
							if buyShown then
								local defaultQty = math.max(1, (line.need or 1)-(line.have or 0))
								local qtyBox = instanceNew("TextBox")
								qtyBox.Text = tostring(defaultQty)
								qtyBox.PlaceholderText = "Qty"
								qtyBox.Font = Enum.Font.GothamBold
								qtyBox.TextSize = 10
								qtyBox.TextColor3 = Color3.new(1, 1, 1)
								qtyBox.BackgroundColor3 = Color3.fromRGB(36, 40, 54)
								qtyBox.BackgroundTransparency = 0.1
								qtyBox.BorderSizePixel = 0
								qtyBox.Size = UDim2.fromOffset(48, 22)
								qtyBox.Position = UDim2.new(1, - 124, 0, 10)
								qtyBox.Parent = row.box
								local qbc = instanceNew("UICorner")
								qbc.CornerRadius = UDim.new(0, 3)
								qbc.Parent = qtyBox
								local buyBtn = t7.button:Clone()
								buyBtn.Text = "Buy"
								buyBtn.TextSize = 11
								buyBtn.Font = Enum.Font.GothamBold
								buyBtn.BackgroundColor3 = Color3.fromRGB(36, 118, 86)
								buyBtn.BackgroundTransparency = 0.1
								buyBtn.Size = UDim2.fromOffset(40, 22)
								buyBtn.Position = UDim2.new(1, - 74, 0, 10)
								buyBtn.Parent = row.box
								buyBtn.Activated:Connect(function()
									local typed = math.floor(tonumber(qtyBox.Text) or 0)
									local buyAmt = typed >= 1 and typed or math.max(1, (line.need or 1)-(line.have or 0))
									_buyShopItem(line.key, buyAmt, function(msg)
										setActionNote(msg)
										dirty = true
									end)
								end)
							end
							if isBlend then
								local craftBtn = t7.button:Clone()
								craftBtn.Text = "+ Craft"
								craftBtn.TextSize = 10
								craftBtn.Font = Enum.Font.GothamBold
								craftBtn.BackgroundColor3 = Color3.fromRGB(54, 72, 124)
								craftBtn.BackgroundTransparency = 0.12
								craftBtn.Size = UDim2.fromOffset(48, 22)
								craftBtn.Position = UDim2.new(1, fold and - 82 or - 54, 0, 10)
								craftBtn.Parent = row.box
								local cbc = instanceNew("UICorner")
								cbc.CornerRadius = UDim.new(0, 5)
								cbc.Parent = craftBtn
								craftBtn.Activated:Connect(function()
									local curBMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(lastStats) or nil
									local inB = (curBMap and curBMap[line.key] and tonumber(curBMap[line.key].total)) or 0
									local miss = math.max(0, (line.need or 0)-(line.have or 0)- inB)
									if miss <= 0 then
										setActionNote("In Blender")
										return
									end
									local subOrders = _collectFullOrders(line.key, miss, line.children, line.need, curBMap)
									_queueOrders(subOrders, display(line.key))
								end)
							end
							if hint then
								local qBtn = instanceNew("TextButton")
								qBtn.Text = "?"
								qBtn.Font = Enum.Font.GothamBold
								qBtn.TextSize = 11
								qBtn.TextColor3 = hints[line.id] and Color3.fromRGB(150, 212, 255) or Color3.fromRGB(184, 192, 212)
								qBtn.BackgroundColor3 = hints[line.id] and Color3.fromRGB(44, 62, 92) or Color3.fromRGB(34, 38, 50)
								qBtn.BackgroundTransparency = hints[line.id] and 0.1 or 0.35
								qBtn.BorderSizePixel = 0
								qBtn.AutoButtonColor = false
								qBtn.Size = UDim2.fromOffset(22, 22)
								qBtn.Position = UDim2.new(1, fold and - 108 or (isBlend and - 80 or - 28), 0, 10)
								qBtn.Parent = row.box
								local qc = instanceNew("UICorner")
								qc.CornerRadius = UDim.new(0, 5)
								qc.Parent = qBtn
								qBtn.Activated:Connect(function()
									hints[line.id] = not hints[line.id]
									dirty = true
								end)
							end
							local track = instanceNew("Frame")
							track.BorderSizePixel = 0
							track.BackgroundColor3 = Color3.fromRGB(48, 52, 66)
							track.Position = UDim2.fromOffset(32, 38)
							track.Size = UDim2.new(1, -(32 +(fold and 36 or 8)), 0, 2)
							track.Parent = row.box
							row.fill = instanceNew("Frame")
							row.fill.BorderSizePixel = 0
							row.fill.Parent = track
							row.baseFill = instanceNew("Frame")
							row.baseFill.BorderSizePixel = 0
							row.baseFill.BackgroundColor3 = Color3.fromRGB(94, 216, 155)
							row.baseFill.ZIndex = row.fill.ZIndex + 1
							row.baseFill.Size = UDim2.new(0, 0, 1, 0)
							row.baseFill.Parent = track
						end
					end
					if line.hint and row.hintLayout then
						local availW = body.AbsoluteSize.X - 7 - offset
						rowH = row.hintLayout(availW > 0 and availW or 280) + 4
					end
					row.box.Position = UDim2.fromOffset(offset, y)
					row.box.Size = UDim2.new(1, - 10 - offset, 0, rowH)
					y += rowH
					if line.key then
						local bInfo = bMap and bMap[line.key]
						local inBlender = (bInfo and tonumber(bInfo.total)) or 0
						local rawMissing = math.max(0, line.need - line.have)
						local effHave = line.have + inBlender
						local effMissing = math.max(0, line.need - effHave)
						local green = Color3.fromRGB(94, 216, 155)
						local yellow = Color3.fromRGB(246, 206, 92)
						local red = Color3.fromRGB(255, 116, 107)
						local needDen = math.max(1, line.need)
						if rawMissing == 0 then
							if row.clock then row.clock.Visible = false end
							row.title.TextColor3 = Color3.fromRGB(232, 236, 244)
							row.title.Text = display(line.key) ..(line.time and "  •  " .. duration(line.time) or "")
							row.detail.Text = v48(line.have) .. " / " .. v48(line.need) .. "   Ready"
							row.detail.TextColor3 = green
							row.fill.BackgroundColor3 = green
							row.fill.Size = UDim2.new(1, 0, 1, 0)
							if row.baseFill then row.baseFill.Size = UDim2.new(0, 0, 1, 0) end
						elseif inBlender > 0 then
							if row.clock then row.clock.Visible = true end
							row.title.TextColor3 = yellow
							local suffix = (bInfo and bInfo.isCrafting and bInfo.left and bInfo.left > 0) and ("  •  " .. duration(bInfo.left)) or "  •  queued"
							row.title.Text = display(line.key) .. suffix
							row.detail.Text = v48(effHave) .. " / " .. v48(line.need) ..(effMissing == 0 and ("   Crafting (+" .. v48(inBlender) .. ")") or ("   Need " .. v48(effMissing) .. " (+" .. v48(inBlender) .. ")"))
							row.detail.TextColor3 = yellow
							row.fill.BackgroundColor3 = yellow
							row.fill.Size = UDim2.new(math.clamp(effHave / needDen, 0, 1), 0, 1, 0)
							if row.baseFill then row.baseFill.Size = UDim2.new(math.clamp(line.have / needDen, 0, 1), 0, 1, 0) end
						else
							if row.clock then row.clock.Visible = false end
							row.title.TextColor3 = Color3.fromRGB(232, 236, 244)
							row.title.Text = display(line.key) ..(line.time and "  •  " .. duration(line.time) or "")
							row.detail.Text = v48(line.have) .. " / " .. v48(line.need) .. "   Missing " .. v48(rawMissing)
							row.detail.TextColor3 = red
							row.fill.BackgroundColor3 = red
							row.fill.Size = UDim2.new(math.clamp(line.have / needDen, 0, 1), 0, 1, 0)
							if row.baseFill then row.baseFill.Size = UDim2.new(0, 0, 1, 0) end
						end
					elseif not line.hint and row.title then
						row.title.Text = line.title
						row.title.Size = UDim2.new(1, - 8, 0, rowH - 2)
					end
				end
				for i = #rows, #lines + 1, - 1 do rows[i].box:Destroy() rows[i] = nil end
				body.CanvasSize = UDim2.fromOffset(0, y)
			end
			local lastKey, lastAmount, nextRead
			local function applyHeaderTheme(key)
				local accent = _itemAccentColor(key)
				accentBar.BackgroundColor3 = accent
				headerStroke.Color = accent
				catTag.Text = groupNames[key] or ""
				if addQueueBtn then
					addQueueBtn.BackgroundColor3 = accent
					addQueueBtn.BackgroundTransparency = 0.52
				end
				if addQueueStroke then
					addQueueStroke.Color = accent
				end
			end
			local function update(stats)
				local cfg = t12.goals
				if not categories[cfg[field] ] then cfg[field] = default end
				if type(cfg.amount) ~= "number" or cfg.amount % 1 ~= 0 or cfg.amount < 1 or cfg.amount > 2147483647 then cfg.amount = 1 end
				local key = cfg[field]
				local amount = calculator and cfg.amount or 1
				if key ~= lastKey then
					table.clear(expanded)
					table.clear(hints)
					table.clear(buyOpen)
					thumb:ClearAllChildren()
					icon(thumb, key, 0, 0, 24)
					name.Text = display(key)
					applyHeaderTheme(key)
					for item, tile in tiles do
						local sel = item == key
						tile.BackgroundColor3 = sel and _itemAccentColor(item) or Color3.fromRGB(28, 30, 40)
						tile.BackgroundTransparency = sel and 0.55 or 0.12
						local ts = tileStrokes[item]
						if ts then
							ts.Color = sel and _itemAccentColor(item) or Color3.fromRGB(54, 58, 76)
							ts.Transparency = sel and 0.15 or 0.45
						end
					end
				end
				if number and not number:IsFocused() then number.Text = tostring(amount) end
				lastStats = stats
				_refreshBlenderStrip()
				if not stats or not stats.Eggs then
					dirty, nextRead = false, 0
					render({{title = "Inventory unavailable"}})
					return
				end
				local curBMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(stats) or nil
				local curBSig = _computeBlenderSig(curBMap)
				if not dirty and key == lastKey and amount == lastAmount and os.clock() < nextRead then
					if curBSig ~= lastBlenderSig and lastLines then
						render(lastLines)
					end
					return
				end
				lastKey, lastAmount, nextRead, dirty = key, amount, os.clock() + 2, false
				local ok, lines, tree, seconds = pcall(requirements, key, amount, stats)
				if ok then lastTree, lastCalcKey, lastCalcAmt = tree, key, amount end
				if t12 and t12.goals[field] == key and (not calculator or t12.goals.amount == amount) then
					render(ok and flatten(lines, tree, seconds) or {{title = "Recipe or cost unavailable"}})
				end
			end
			local initKey = categories[t12.goals[field] ] and t12.goals[field] or default
			name.Text = display(initKey)
			applyHeaderTheme(initKey)
			if number then number.Text = tostring(t12.goals.amount) end
			t5.ToggleFolder(folder, true)
			return {folder = folder, update = update, dirty = function() return dirty end}
		end
		local goals = panel("Equipment Goals", "equipment", "Petal Wand", false)
		t8._equipmentGoalsFolder = goals.folder
		do
			local mFolder = v3816("Material Sources", tab)
			local names, keys = {}, {}
			for key in sources do
				local disp = display(key)
				if not keys[disp] then table.insert(names, disp) end
				keys[disp] = key
			end
			table.sort(names)
			local card = instanceNew("Frame")
			card.BackgroundColor3 = Color3.fromRGB(26, 28, 38)
			card.BackgroundTransparency = 0.12
			card.BorderSizePixel = 0
			card.Size = UDim2.new(1, - 4, 0, 108)
			local cc = instanceNew("UICorner")
			cc.CornerRadius = UDim.new(0, 6)
			cc.Parent = card
			local cStroke = instanceNew("UIStroke")
			cStroke.Color = Color3.fromRGB(58, 64, 84)
			cStroke.Transparency = 0.45
			cStroke.Thickness = 1
			cStroke.Parent = card
			local mThumb = instanceNew("Frame")
			mThumb.Size = UDim2.fromOffset(30, 30)
			mThumb.Position = UDim2.fromOffset(6, 5)
			mThumb.BackgroundTransparency = 1
			mThumb.Parent = card
			local mTitle = label(card, "", 42, 0, 50, 38)
			mTitle.Font = Enum.Font.GothamBold
			mTitle.TextSize = 13
			mTitle.TextColor3 = Color3.fromRGB(240, 244, 252)
			local mGrid = instanceNew("Frame")
			mGrid.Size = UDim2.fromScale(1, 1)
			mGrid.BackgroundTransparency = 1
			mGrid.Parent = card
			local mLayout, lastH, mDropdown
			local function resizeCard()
				if not mLayout then return end
				local w = card.AbsoluteSize.X
				local h = mLayout(w > 0 and w or 280)
				if h == lastH then return end
				lastH = h
				card.Size = UDim2.new(1, - 4, 0, h)
				if mFolder.StartSize then t5.RefreshFolder(mFolder) end
			end
			local function showSource(key)
				mThumb:ClearAllChildren()
				mGrid:ClearAllChildren()
				icon(mThumb, key, 2, 2, 26)
				mTitle.Text = display(key)
				if mDropdown and mDropdown.Button then
					mDropdown.Button.Text = "   Material: " .. mTitle.Text
				end
				mLayout = sourceGrid(mGrid, key, 38)
				resizeCard()
			end
			card:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizeCard)
			mDropdown = v3820("Material", mFolder, names, false, function(nm)
				if keys[nm] then showSource(keys[nm]) end
			end, nil, nil, {Full = true})
			card.Parent = mFolder.Box
			showSource("Coconut")
			t5.ToggleFolder(mFolder, true)
		end
		local elapsed, busy = 1, false
		t10:Add("goalsRefresh", RunService.Heartbeat:Connect(function(dt)
			if busy or not t12 or (ScreenGui and not ScreenGui.Enabled) or not (goals.folder and goals.folder.Instance and goals.folder.Instance.Parent and goals.folder.Instance.Parent.Parent and goals.folder.Instance.Parent.Parent.Parent) or not goals.folder.Open then return end
			elapsed += dt
			if elapsed < 0 then return end
			if elapsed < 1 and not goals.dirty() then return end
			elapsed, busy = 0, true
			local data = (_G._AtlasGetStatsCached and _G._AtlasGetStatsCached(0.2)) or nil
			local ok = data ~= nil
			if not ok then
				ok, data = pcall(u60, ClientStatCache.Get)
			end
			if goals.folder.Open and t12 then
				local success, err = pcall(goals.update, ok and data or nil)
				if not success then
					elapsed = - 1
					warn(err)
				end
			end
			busy = false
		end))
		local _b16Ok, _b16Err = pcall(function()
			if type(t12.options) ~= "table" then t12.options = {} end
			if type(t12.options.orders) ~= "table" then t12.options.orders = {} end
			if t12.options.blender == nil then t12.options.blender = false end
			if t12.options.blenderTickets == nil then t12.options.blenderTickets = false end
			if t12.options.blenderSubCraft == nil then t12.options.blenderSubCraft = false end
			if t12.options.ignoreTurpentine == nil then t12.options.ignoreTurpentine = false end
			if t12.options.ignoreCaustic == nil then t12.options.ignoreCaustic = false end
			if t12.options.ignoreSwirled == nil then t12.options.ignoreSwirled = false end
			if t12.options.ignoreGumdrops == nil then t12.options.ignoreGumdrops = false end
			local function _saveGoals()
				if u62 then
					pcall(function()
						if not isfolder("atlas1") then makefolder("atlas1") end
						if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
					end)
				end
			end
			local function _fmtTimeGoals(sec)
				sec = math.max(0, math.floor(tonumber(sec) or 0))
				return string.format("%02d:%02d:%02d", sec // 3600, (sec // 60) % 60, sec % 60)
			end
			local function fmtShort(n)
				n = tonumber(n) or 0
				if n >= 1e12 then return string.format("%.2fT", n / 1e12)
				elseif n >= 1e9 then return string.format("%.2fB", n / 1e9)
				elseif n >= 1e6 then return string.format("%.2fM", n / 1e6)
				elseif n >= 1e3 then return string.format("%.1fK", n / 1e3)
				end
				return tostring(math.floor(n))
			end
			local function _getRootGoals()
				local ch = LocalPlayer and LocalPlayer.Character
				return ch and ch:FindFirstChild("HumanoidRootPart") or nil
			end
			local function getStatsSafe()
				if _G._AtlasGetStatsCached then
					local cached = _G._AtlasGetStatsCached(0.4)
					if type(cached) == "table" then return cached end
				end
				if ClientStatCache and ClientStatCache.Get then
					local ok, stats = pcall(u60, ClientStatCache.Get)
					if ok and type(stats) == "table" then return stats end
				end
				return nil
			end
			local function getStatsUpdateSafe()
				if ClientStatCache and ClientStatCache.Update then
					local ok, stats = pcall(u60, ClientStatCache.Update)
					if ok and type(stats) == "table" then return true, stats end
				end
				return false, getStatsSafe()
			end
			local function getHoneySafe()
				local ok, val = pcall(function()
					return LocalPlayer.CoreStats.Honey.Value
				end)
				return ok and tonumber(val) or 0
			end
			local function safeBlenderRecipe(name)
				if not name then return nil end
				if t11 and t11.GetBlenderRecipe then
					local ok, def = pcall(u60, t11.GetBlenderRecipe, name)
					if ok and type(def) == "table" then return def end
				end
				if t11 and t11.BlenderRecipes and type(t11.BlenderRecipes[name]) == "table" then
					return t11.BlenderRecipes[name]
				end
				return nil
			end
			local function calcBlenderProgress(data, job)
				if not data or not job then return nil, nil end
				local def = safeBlenderRecipe(job.Recipe)
				local secs = def and tonumber(def.Time) or 0
				if secs <= 0 or not data.PlaytimeAtLoad or not data.LoadTime or not job.StartTime or not job.Count or job.Count < 1 then
					return nil, nil
				end
				local elapsed = data.PlaytimeAtLoad +(data.OfflineProgressTime or 0) + workspace:GetServerTimeNow()- data.LoadTime - job.StartTime
				return math.clamp(math.floor(elapsed / secs), 0, job.Count), math.max(0, math.ceil(job.Count * secs - elapsed))
			end
			local function getRecipeDuration(name, count)
				local def = safeBlenderRecipe(name)
				local secs = def and tonumber(def.Time) or 0
				count = tonumber(count) or 1
				if secs <= 0 then return nil end
				return math.ceil(secs * math.max(0, count))
			end
			local displayGoalName = display
			local function makeLabel(parent, text, x, y, wOffset, h, size, bold, textColor)
				local l = label(parent, text, x, y, wOffset, h)
				if size then l.TextSize = size end
				if bold then l.Font = Enum.Font.GothamBold end
				if textColor then l.TextColor3 = textColor end
				return l
			end
			local BLENDER_RECIPES_GOALS = {}
			local BLENDER_SET_GOALS = {}
			if t3 and t3.blender and t3.blender.names then
				for _, nm in ipairs(t3.blender.names) do
					table.insert(BLENDER_RECIPES_GOALS, nm)
					BLENDER_SET_GOALS[nm] = true
				end
				table.sort(BLENDER_RECIPES_GOALS)
			end
			do
				local bf = v3816("Blender", tab, second)
				t8._blenderFolder = bf
				local p = t12.options
				if type(p.orders) ~= "table" then p.orders = {} end
				local queue = p.orders
				local status = v3814("Time left: --", bf)
				local progTrack = instanceNew("Frame")
				progTrack.Size = UDim2.new(1, - 4, 0, 6)
				progTrack.BackgroundColor3 = Color3.fromRGB(28, 30, 34)
				progTrack.BorderSizePixel = 0
				progTrack.Parent = bf.Box
				local ptc = instanceNew("UICorner")
				ptc.CornerRadius = UDim.new(0, 3)
				ptc.Parent = progTrack
				local ptStroke = instanceNew("UIStroke")
				ptStroke.Color = Color3.fromRGB(65, 67, 71)
				ptStroke.Transparency = 0.55
				ptStroke.Thickness = 1
				ptStroke.Parent = progTrack
				local progFill = instanceNew("Frame")
				progFill.Size = UDim2.new(0, 0, 1, 0)
				progFill.BackgroundColor3 = Color3.fromRGB(66, 150, 250)
				progFill.BorderSizePixel = 0
				progFill.Parent = progTrack
				local pfc = instanceNew("UICorner")
				pfc.CornerRadius = UDim.new(0, 3)
				pfc.Parent = progFill
				local note = {Text = ""}
				local qHeader = instanceNew("Frame")
				qHeader.Size = UDim2.new(1, - 4, 0, 22)
				qHeader.BackgroundTransparency = 1
				qHeader.Parent = bf.Box
				local qHint = makeLabel(qHeader, "Top crafts first • drag to reorder", 4, 0, 146, 22, 10, false, Color3.fromRGB(162, 170, 184))
				local mergeTopBtn = instanceNew("TextButton")
				mergeTopBtn.Text = "Merge"
				mergeTopBtn.Font = Enum.Font.GothamBold
				mergeTopBtn.TextSize = 10
				mergeTopBtn.TextColor3 = Color3.fromRGB(228, 234, 244)
				mergeTopBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 48)
				mergeTopBtn.BorderSizePixel = 0
				mergeTopBtn.Size = UDim2.fromOffset(52, 20)
				mergeTopBtn.Position = UDim2.new(1, - 122, 0, 1)
				mergeTopBtn.Parent = qHeader
				local mtc = instanceNew("UICorner")
				mtc.CornerRadius = UDim.new(0, 4)
				mtc.Parent = mergeTopBtn
				local mts = instanceNew("UIStroke")
				mts.Color = Color3.fromRGB(65, 67, 71)
				mts.Transparency = 0.45
				mts.Thickness = 1
				mts.Parent = mergeTopBtn
				local clearTopBtn = instanceNew("TextButton")
				clearTopBtn.Text = "Clear All"
				clearTopBtn.Font = Enum.Font.GothamBold
				clearTopBtn.TextSize = 10
				clearTopBtn.TextColor3 = Color3.fromRGB(255, 176, 168)
				clearTopBtn.BackgroundColor3 = Color3.fromRGB(58, 34, 38)
				clearTopBtn.BorderSizePixel = 0
				clearTopBtn.Size = UDim2.fromOffset(64, 20)
				clearTopBtn.Position = UDim2.new(1, - 66, 0, 1)
				clearTopBtn.Parent = qHeader
				local ctc = instanceNew("UICorner")
				ctc.CornerRadius = UDim.new(0, 4)
				ctc.Parent = clearTopBtn
				local cts = instanceNew("UIStroke")
				cts.Color = Color3.fromRGB(115, 58, 64)
				cts.Transparency = 0.45
				cts.Thickness = 1
				cts.Parent = clearTopBtn
				local queuePane = instanceNew("ScrollingFrame")
				queuePane.Size = UDim2.new(1, - 4, 0, 148)
				queuePane.ScrollBarThickness = 4
				queuePane.ScrollBarImageColor3 = Color3.fromRGB(65, 67, 71)
				queuePane.ScrollingDirection = Enum.ScrollingDirection.Y
				queuePane.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
				queuePane.BackgroundTransparency = 0.05
				queuePane.BorderSizePixel = 0
				queuePane.Parent = bf.Box
				local qpc = instanceNew("UICorner")
				qpc.CornerRadius = UDim.new(0, 4)
				qpc.Parent = queuePane
				local qps = instanceNew("UIStroke")
				qps.Color = Color3.fromRGB(65, 67, 71)
				qps.Transparency = 0.5
				qps.Thickness = 1
				qps.Parent = queuePane
				local insertBar = instanceNew("Frame")
				insertBar.Size = UDim2.new(1, - 10, 0, 2)
				insertBar.BackgroundColor3 = Color3.fromRGB(66, 150, 250)
				insertBar.BorderSizePixel = 0
				insertBar.ZIndex = 5
				insertBar.Visible = false
				insertBar.Parent = queuePane
				local qGrab = instanceNew("TextButton")
				qGrab.Size = UDim2.new(1, - 4, 0, 11)
				qGrab.BackgroundColor3 = Color3.fromRGB(30, 32, 37)
				qGrab.BackgroundTransparency = 0.1
				qGrab.BorderSizePixel = 0
				qGrab.Text = "⋮⋮   drag to resize   ⋮⋮"
				qGrab.TextSize = 8
				qGrab.Font = Enum.Font.GothamBold
				qGrab.TextColor3 = Color3.fromRGB(145, 152, 166)
				qGrab.AutoButtonColor = false
				qGrab.Parent = bf.Box
				local qgc = instanceNew("UICorner")
				qgc.CornerRadius = UDim.new(0, 3)
				qgc.Parent = qGrab
				do
					local resizing, startY, startH = false, 0, 140
					qGrab.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							resizing = true
							startY = inp.Position.Y
							startH = queuePane.Size.Y.Offset
						end
					end)
					t10:Add("queuePaneResizeChanged", UserInputService.InputChanged:Connect(function(inp)
						if resizing and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
							queuePane.Size = UDim2.new(1, - 4, 0, math.clamp(startH +(inp.Position.Y - startY), 80, 440))
							if bf.Open then t5.RefreshFolder(bf) end
						end
					end))
					t10:Add("queuePaneResizeEnded", UserInputService.InputEnded:Connect(function(inp)
						if resizing and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
							resizing = false
						end
					end))
				end
				local pool = {}
				local expandedRows = {}
				local _rowYs, _rowHs = {}, {}
				local _rowTweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				local _barTweenInfo = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				local dragFrom, dragTo, dragShift, dragTotal, dragCell, dragGrabOff, onDropReorder = nil, nil, 0, 0, nil, 0, nil
				local _redrawRef
				local function _slotTop(idx)
					return _rowYs[idx] or (30 *(idx - 1) + 1)
				end
				local function _slotAtY(relY)
					for idx = 1, dragTotal do
						local top = _rowYs[idx] or 0
						local h = _rowHs[idx] or 30
						if relY < top + h then
							return idx
						end
					end
					return math.max(1 + dragShift, dragTotal)
				end
				local function _animateGap(fromSlot, targetSlot)
					local curY = 1
					for visualSlot = 1, dragTotal do
						local srcIdx = visualSlot
						if fromSlot < targetSlot then
							if visualSlot >= fromSlot and visualSlot < targetSlot then
								srcIdx = visualSlot + 1
							elseif visualSlot == targetSlot then
								srcIdx = fromSlot
							end
						elseif fromSlot > targetSlot then
							if visualSlot > targetSlot and visualSlot <= fromSlot then
								srcIdx = visualSlot - 1
							elseif visualSlot == targetSlot then
								srcIdx = fromSlot
							end
						end
						local c = pool[srcIdx]
						if c and c.frame.Visible and c ~= dragCell then
							TweenService:Create(c.frame, _rowTweenInfo, {
								Position = UDim2.fromOffset(2, curY)
							}):Play()
						end
						curY +=(_rowHs[srcIdx] or 30)
					end
				end
				t10:Add("queuePaneDragChanged", UserInputService.InputChanged:Connect(function(inp)
					if not dragFrom or not dragCell then return end
					if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
						local relY = inp.Position.Y - queuePane.AbsolutePosition.Y + queuePane.CanvasPosition.Y
						local minY = _slotTop(1 + dragShift)
						local maxY = math.max(minY, _slotTop(math.max(1 + dragShift, dragTotal)))
						dragCell.frame.Position = UDim2.fromOffset(2, math.clamp(relY - dragGrabOff, minY, maxY))
						local slot = math.clamp(_slotAtY(relY), 1 + dragShift, math.max(1 + dragShift, dragTotal))
						if slot ~= dragTo then
							dragTo = slot
							_animateGap(dragFrom + dragShift, slot)
							TweenService:Create(insertBar, _barTweenInfo, {
								Position = UDim2.fromOffset(4, math.max(0, _slotTop(slot)- 1))
							}):Play()
							insertBar.Visible = true
						end
					end
				end))
				t10:Add("queuePaneDragEnded", UserInputService.InputEnded:Connect(function(inp)
					if not dragFrom then return end
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						local fIdx, tIdx, lifted = dragFrom, dragTo, dragCell
						dragFrom, dragTo, dragCell = nil, nil, nil
						insertBar.Visible = false
						if lifted then
							lifted.frame.ZIndex = 1
							lifted.frame.BackgroundTransparency = 0
							if lifted.stroke then lifted.stroke.Enabled = false end
						end
						if fIdx and tIdx and (fIdx + dragShift) ~= tIdx and onDropReorder then
							onDropReorder(fIdx, tIdx)
						end
						for idx = 1, dragTotal do
							local c = pool[idx]
							if c and c.frame.Visible then
								TweenService:Create(c.frame, _rowTweenInfo, {
									Position = UDim2.fromOffset(2, _slotTop(idx))
								}):Play()
							end
						end
					end
				end))
				local function _buildIngredientLines(recipeName, count, data, depth, outLines)
					local def = safeBlenderRecipe(recipeName)
					if not def or not def.Ingredients or count <= 0 then return end
					local eggs = data and data.Eggs or {}
					for _, ing in ipairs(def.Ingredients) do
						local need =(tonumber(ing.Amount) or 0) * count
						local have =(ing.Category == "Honey") and getHoneySafe() or (tonumber(eggs[ing.Type]) or 0)
						local short = math.max(0, need - have)
						local ready = short <= 0
						table.insert(outLines, {
							key = ing.Type,
							have = have,
							need = need,
							short = short,
							ready = ready,
							depth = depth,
						})
						if not ready and depth < 1 and BLENDER_SET_GOALS[ing.Type] and ing.Type ~= recipeName then
							_buildIngredientLines(ing.Type, short, data, depth + 1, outLines)
						end
					end
				end
				local function _populateTree(treeFrame, lines)
					treeFrame:ClearAllChildren()
					if not lines or #lines == 0 then
						local emptyL = makeLabel(treeFrame, "No recipe data", 18, 2, 24, 18, 10, false, Color3.fromRGB(142, 154, 178))
						emptyL.Parent = treeFrame
						return 22
					end
					local rowH = 24
					for idx, info in ipairs(lines) do
						local y =(idx - 1) * rowH
						local indent = info.depth * 14
						local accent = info.ready and Color3.fromRGB(78, 224, 152) or Color3.fromRGB(246, 118, 128)
						local vLine = instanceNew("Frame")
						vLine.Size = UDim2.fromOffset(1, idx == #lines and 12 or rowH)
						vLine.Position = UDim2.fromOffset(12 + indent, y)
						vLine.BackgroundColor3 = accent
						vLine.BackgroundTransparency = 0.45
						vLine.BorderSizePixel = 0
						vLine.Parent = treeFrame
						local hLine = instanceNew("Frame")
						hLine.Size = UDim2.fromOffset(8, 1)
						hLine.Position = UDim2.fromOffset(12 + indent, y + 12)
						hLine.BackgroundColor3 = accent
						hLine.BackgroundTransparency = 0.45
						hLine.BorderSizePixel = 0
						hLine.Parent = treeFrame
						icon(treeFrame, info.key, 22 + indent, y + 4, 16)
						local nmL = makeLabel(treeFrame, displayGoalName(info.key), 42 + indent, y + 1, 124 + indent, 12, 10, true, Color3.fromRGB(228, 234, 246))
						nmL.TextTruncate = Enum.TextTruncate.AtEnd
						local cntL = makeLabel(treeFrame, fmtShort(info.have) .. " / " .. fmtShort(info.need), 42 + indent, y + 12, 124 + indent, 11, 9, false, info.ready and Color3.fromRGB(118, 228, 168) or Color3.fromRGB(246, 150, 156))
						local stL = instanceNew("TextLabel")
						stL.BackgroundTransparency = 1
						stL.Position = UDim2.new(1, - 68, 0, y)
						stL.Size = UDim2.fromOffset(62, rowH)
						stL.Font = Enum.Font.GothamBold
						stL.TextSize = 9
						stL.TextXAlignment = Enum.TextXAlignment.Right
						stL.TextColor3 = accent
						stL.Text = info.ready and "Ready" or ("-" .. fmtShort(info.short))
						stL.Parent = treeFrame
						if idx < #lines then
							local div = instanceNew("Frame")
							div.Size = UDim2.new(1, -(26 + indent), 0, 1)
							div.Position = UDim2.fromOffset(22 + indent, y + rowH - 1)
							div.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							div.BackgroundTransparency = 0.94
							div.BorderSizePixel = 0
							div.Parent = treeFrame
						end
					end
					return #lines * rowH + 4
				end
				local function renderQueue(count, shift, rowFn)
					dragShift = shift or 0
					dragTotal = count
					local curY = 1
					for i = 1, math.max(count, #pool) do
						local cell = pool[i]
						if not cell then
							local rowF = instanceNew("Frame")
							rowF.Size = UDim2.new(1, - 6, 0, 32)
							rowF.Position = UDim2.fromOffset(2, 34 *(i - 1) + 2)
							rowF.BorderSizePixel = 0
							rowF.Active = true
							rowF.ClipsDescendants = true
							rowF.Parent = queuePane
							local rfc = instanceNew("UICorner")
							rfc.CornerRadius = UDim.new(0, 4)
							rfc.Parent = rowF
							local rowStroke = instanceNew("UIStroke")
							rowStroke.Color = Color3.fromRGB(65, 67, 71)
							rowStroke.Thickness = 1
							rowStroke.Transparency = 0.55
							rowStroke.Enabled = true
							rowStroke.Parent = rowF
							local accentBar = instanceNew("Frame")
							accentBar.Size = UDim2.new(0, 3, 1, - 6)
							accentBar.Position = UDim2.fromOffset(0, 3)
							accentBar.BackgroundColor3 = Color3.fromRGB(66, 150, 250)
							accentBar.BorderSizePixel = 0
							accentBar.Visible = false
							accentBar.Parent = rowF
							local abc = instanceNew("UICorner")
							abc.CornerRadius = UDim.new(0, 2)
							abc.Parent = accentBar
							local header = instanceNew("Frame")
							header.Size = UDim2.new(1, 0, 0, 32)
							header.BackgroundTransparency = 1
							header.Parent = rowF
							local prioBadge = instanceNew("TextLabel")
							prioBadge.Size = UDim2.fromOffset(18, 16)
							prioBadge.Position = UDim2.fromOffset(5, 8)
							prioBadge.BackgroundColor3 = Color3.fromRGB(36, 40, 48)
							prioBadge.BorderSizePixel = 0
							prioBadge.Font = Enum.Font.GothamBold
							prioBadge.TextSize = 9
							prioBadge.TextColor3 = Color3.fromRGB(168, 178, 194)
							prioBadge.Text = "#" .. tostring(i)
							prioBadge.Parent = header
							local pbc = instanceNew("UICorner")
							pbc.CornerRadius = UDim.new(0, 3)
							pbc.Parent = prioBadge
							local iconBox = instanceNew("Frame")
							iconBox.Size = UDim2.fromOffset(22, 22)
							iconBox.Position = UDim2.fromOffset(26, 5)
							iconBox.BackgroundTransparency = 1
							iconBox.Parent = header
							local titleL = makeLabel(header, "", 53, 3, 108, 14, 11, true, Color3.fromRGB(238, 242, 248))
							local timeL = makeLabel(header, "", 53, 17, 108, 12, 9, false, Color3.fromRGB(160, 170, 184))
							local expBtn = instanceNew("TextButton")
							expBtn.Text = ""
							expBtn.AutoButtonColor = false
							expBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 48)
							expBtn.BorderSizePixel = 0
							expBtn.Size = UDim2.fromOffset(20, 24)
							expBtn.Position = UDim2.new(1, - 49, 0, 4)
							expBtn.Parent = header
							local ebc = instanceNew("UICorner")
							ebc.CornerRadius = UDim.new(0, 4)
							ebc.Parent = expBtn
							local expArrow = chevron(expBtn, 180)
							local x = instanceNew("TextButton")
							x.Text = "×"
							x.Font = Enum.Font.GothamBold
							x.TextSize = 15
							x.TextColor3 = Color3.fromRGB(255, 174, 162)
							x.BackgroundColor3 = Color3.fromRGB(58, 36, 40)
							x.BorderSizePixel = 0
							x.Size = UDim2.fromOffset(24, 24)
							x.Position = UDim2.new(1, - 26, 0, 4)
							x.Parent = header
							local xc = instanceNew("UICorner")
							xc.CornerRadius = UDim.new(0, 4)
							xc.Parent = x
							local treeFrame = instanceNew("Frame")
							treeFrame.Position = UDim2.fromOffset(0, 32)
							treeFrame.Size = UDim2.new(1, 0, 0, 0)
							treeFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
							treeFrame.BackgroundTransparency = 0.05
							treeFrame.BorderSizePixel = 0
							treeFrame.Visible = false
							treeFrame.Parent = rowF
							cell = {
								frame = rowF,
								stroke = rowStroke,
								accentBar = accentBar,
								prioBadge = prioBadge,
								iconBox = iconBox,
								title = titleL,
								time = timeL,
								expBtn = expBtn,
								expArrow = expArrow,
								cross = x,
								tree = treeFrame,
								iconKey = nil,
								treeSig = nil,
								expKey = nil,
								remove = nil,
								queueIdx = nil,
								draggable = false,
							}
							x.Activated:Connect(function()
								if cell.remove then cell.remove() end
							end)
							expBtn.Activated:Connect(function()
								if cell.expKey then
									expandedRows[cell.expKey] = not expandedRows[cell.expKey]
									if _redrawRef then _redrawRef() end
								end
							end)
							rowF.InputBegan:Connect(function(inp)
								if cell.draggable and cell.queueIdx and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
									local relY = inp.Position.Y - queuePane.AbsolutePosition.Y + queuePane.CanvasPosition.Y
									if relY - rowF.Position.Y.Offset <= 32 then
										dragFrom = cell.queueIdx
										dragTo = cell.queueIdx + dragShift
										dragCell = cell
										dragGrabOff = math.clamp(relY - rowF.Position.Y.Offset, 0, 32)
										rowF.ZIndex = 8
										rowF.BackgroundColor3 = Color3.fromRGB(41, 56, 82)
										rowF.BackgroundTransparency = 0.02
										rowStroke.Color = Color3.fromRGB(66, 150, 250)
										rowStroke.Transparency = 0.1
										insertBar.Position = UDim2.fromOffset(4, math.max(0, _slotTop(cell.queueIdx + dragShift)- 1))
										insertBar.Visible = true
									end
								end
							end)
							pool[i] = cell
						end
						local visible = i <= count
						cell.frame.Visible = visible
						cell.remove = nil
						cell.draggable = false
						cell.queueIdx = nil
						cell.expKey = nil
						if visible then
							local iconKey, title, subTime, active, color, removeFn, qIdx, canDrag, expKey, ingLines, ingSig = rowFn(i)
							if cell.iconKey ~= iconKey then
								cell.iconBox:ClearAllChildren()
								icon(cell.iconBox, iconKey, 0, 0, 22)
								cell.iconKey = iconKey
							end
							cell.title.Text = title
							cell.title.TextColor3 = color or Color3.fromRGB(238, 242, 248)
							cell.time.Text = subTime
							if cell.prioBadge then
								local isTop = (i == 1)
								cell.prioBadge.Text = active and "▶" or ("#" .. tostring(i))
								cell.prioBadge.BackgroundColor3 = active and Color3.fromRGB(32, 92, 68) or (isTop and Color3.fromRGB(41, 74, 122) or Color3.fromRGB(34, 38, 44))
								cell.prioBadge.TextColor3 = active and Color3.fromRGB(160, 255, 210) or (isTop and Color3.fromRGB(230, 240, 255) or Color3.fromRGB(158, 168, 182))
							end
							if cell.accentBar then
								cell.accentBar.Visible = (active or i == 1)
								cell.accentBar.BackgroundColor3 = active and Color3.fromRGB(78, 214, 148) or Color3.fromRGB(66, 150, 250)
							end
							cell.expKey = expKey
							local isExp =(expKey ~= nil) and (expandedRows[expKey] == true)
							if cell.expArrow then
								cell.expArrow.Rotation = isExp and - 90 or 180
							end
							cell.expBtn.Visible = expKey ~= nil
							local rowH = 32
							if isExp then
								cell.tree.Visible = true
								if cell.treeSig ~= ingSig then
									cell.treeH = _populateTree(cell.tree, ingLines)
									cell.treeSig = ingSig
								end
								local th = cell.treeH or 24
								cell.tree.Size = UDim2.new(1, 0, 0, th)
								rowH = 32 + th
							else
								cell.tree.Visible = false
								cell.tree.Size = UDim2.new(1, 0, 0, 0)
							end
							_rowYs[i] = curY
							_rowHs[i] = rowH + 3
							cell.frame.Size = UDim2.new(1, - 6, 0, rowH)
							if cell ~= dragCell then
								cell.frame.BackgroundColor3 = active and Color3.fromRGB(24, 48, 42) or (i == 1 and Color3.fromRGB(30, 36, 46) or Color3.fromRGB(28, 30, 35))
								if cell.stroke then
									cell.stroke.Color = active and Color3.fromRGB(78, 214, 148) or (i == 1 and Color3.fromRGB(66, 150, 250) or Color3.fromRGB(65, 67, 71))
									cell.stroke.Transparency = active and 0.35 or (i == 1 and 0.45 or 0.65)
								end
								if not dragFrom then
									local targetPos = UDim2.fromOffset(2, curY)
									if cell.frame.Position ~= targetPos then
										TweenService:Create(cell.frame, _rowTweenInfo, {Position = targetPos}):Play()
									end
								end
							end
							curY += rowH + 3
							cell.remove = removeFn
							cell.cross.Visible = removeFn ~= nil
							cell.queueIdx = qIdx
							cell.draggable =(canDrag == true) and (not isExp)
						end
					end
					queuePane.CanvasSize = UDim2.fromOffset(0, math.max(0, curY))
				end
				local blenderBusy, removing, pendingCancel = false, false, nil
				local nextCheck = 0
				local recipe = "BlueExtract"
				local amount = 1
				local function blenderEvent(action, payload)
					local ok, res = pcall(function()
						local evFolder = Events or ReplicatedStorage:FindFirstChild("Events")
						local remote = evFolder and evFolder:FindFirstChild("BlenderCommand")
						if not remote then
							return false
						end
						if remote:IsA("RemoteEvent") then
							remote:FireServer(action, payload)
							return true
						end
						return remote:InvokeServer(action, payload)
					end)
					return ok, res
				end
				local function playerHasNeed(need, data)
					if t11 and t11.ItemPackages and t11.ItemPackages.PlayerHas then
						local ok, has = pcall(u60, t11.ItemPackages.PlayerHas, need, data)
						if ok and type(has) == "boolean" then return has end
					end
					if need.Category == "Honey" then
						return getHoneySafe() >=(tonumber(need.Amount) or 0)
					end
					local have =(data and data.Eggs and tonumber(data.Eggs[need.Type])) or 0
					return have >=(tonumber(need.Amount) or 0)
				end
				local function matches(row, job)
					return job and row.name == job.Recipe and row.count == job.Count and (not row.start or row.start == job.StartTime)
				end
				local function isStopped()
					return not u27
				end
				local function setStopped(stopped)
					if t8 and t8.home and t8.home.stop_everything then
						pcall(t5.ToggleSwitch, t8.home.stop_everything, stopped)
					else
						u27 = not stopped or nil
						if stopped and t1 and t1.context then t1.context.cancelled = true end
					end
				end
				local function getBlenderPlatform()
					local toysFolder = workspace:FindFirstChild("Toys")
					local blenderToy = toysFolder and toysFolder:FindFirstChild("Blender")
					return blenderToy and blenderToy:FindFirstChild("Platform") or nil
				end
				local function ready(row)
					return not removing and not pendingCancel and p.blender == true and not isStopped() and queue[1] == row
				end
				local moved = false
				local function moveToPosition(target, maxDist, validFn, ctx, statusMsg)
					local root = _getRootGoals()
					if not root then return false end
					local tol = maxDist or 7.5
					if (root.Position - target).Magnitude <= tol then return true end
					if statusMsg then note.Text = statusMsg end
					local moveCtx = ctx or {cancelled = false}
					local walkGoal = target + Vector3.new(0, 1.5, 0)
					if v132 then
						pcall(v132, moveCtx, walkGoal, "Goal")
					elseif v133 then
						pcall(v133, moveCtx, walkGoal, "Goal")
					end
					root = _getRootGoals()
					-- Final short legit step onto the Blender pad so we always satisfy BSS server distance check (<= 9 studs)
					if root and validFn() and (root.Position - target).Magnitude > tol and (root.Position - target).Magnitude <= 28 then
						local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
						if hum then
							pcall(function() hum:MoveTo(walkGoal) end)
							local wEnd = os.clock() + 2.2
							while os.clock() < wEnd and validFn() and root.Parent do
								if (root.Position - target).Magnitude <= tol then break end
								task.wait(0.1)
							end
						end
					end
					root = _getRootGoals()
					return validFn() and root ~= nil and (root.Position - target).Magnitude <= math.max(tol + 1.5, 9.0)
				end
				local function travel(row, ctx)
					local platform = getBlenderPlatform()
					if not platform then return false end
					local target = platform.Position
					local root = _getRootGoals()
					if not root then return false end
					if (root.Position - target).Magnitude > 7.5 then
						moved = true
						return moveToPosition(target, 7.5, function() return ready(row) end, ctx, "Going to Blender...")
					end
					return ready(row)
				end
				local function effectiveOrderCount(row, data)
					if not row then return 0 end
					if not row.phase and row.recalcOnAccept and row.targetTotal and data and data.Eggs then
						local have = tonumber(data.Eggs[row.name]) or 0
						return math.max(0, math.ceil(row.targetTotal - have))
					end
					return math.max(0, tonumber(row.count) or 0)
				end
				local remove
				local _isIgnoredCraft = function(nm)
					if not (p.ignoreTurpentine or p.ignoreCaustic or p.ignoreSwirled or p.ignoreGumdrops) then return false end
					if p.ignoreTurpentine and nm == "Turpentine" then return true end
					if p.ignoreCaustic and nm == "CausticWax" then return true end
					if p.ignoreSwirled and nm == "SwirledWax" then return true end
					if p.ignoreGumdrops and (nm == "Gumdrops" or nm == "Goo") then return true end
					local def = safeBlenderRecipe(nm)
					if def and def.Ingredients then
						for _, ing in ipairs(def.Ingredients) do
							if p.ignoreTurpentine and ing.Type == "Turpentine" then return true end
							if p.ignoreCaustic and ing.Type == "CausticWax" then return true end
							if p.ignoreSwirled and ing.Type == "SwirledWax" then return true end
						end
					end
					return false
				end
				_G._AtlasGetBlenderItemTotals = function(inData)
					local d = inData or getStatsSafe() or {}
					local j = d.BlenderState
					local fst = queue[1]
					local sh = j and fst and fst.phase and fst.name == j.Recipe and fst.count == j.Count and (not fst.start or fst.start == j.StartTime)
					local map = {}
					if j and j.Recipe then
						local done, left = calcBlenderProgress(d, j)
						local cnt = math.max(0, tonumber(j.Count) or 0)
						if cnt > 0 then
							map[j.Recipe] = {
								active = cnt,
								queued = 0,
								total = cnt,
								isCrafting = true,
								done = done,
								left = left,
							}
						end
					end
					for qi, r in ipairs(queue) do
						if r and r.name and not (qi == 1 and sh) then
							local eff = effectiveOrderCount(r, d)
							if eff > 0 then
								local e = map[r.name]
								if not e then
									e = {active = 0, queued = 0, total = 0, isCrafting = false}
									map[r.name] = e
								end
								e.queued += eff
								e.total = e.active + e.queued
							end
						end
					end
					return map
				end
				local function draw()
					local data = getStatsSafe() or {}
					local job = data.BlenderState
					local first = queue[1]
					local shared = job and first and first.phase and first.name == job.Recipe and first.count == job.Count and (not first.start or first.start == job.StartTime)
					local shift = job and not shared and 1 or 0
					local totalEta = 0
					if job then
						local _, left = calcBlenderProgress(data, job)
						if left then totalEta += left end
					end
					for qi, r in ipairs(queue) do
						if not (qi == 1 and shared) then
							local eff = effectiveOrderCount(r, data)
							if eff > 0 then
								totalEta += getRecipeDuration(r.name, eff) or 0
							end
						end
					end
					local _bPct, _bLeft = 0, totalEta
					if not job then
						status.Text = totalEta > 0 and ("Time left: " .. _fmtTimeGoals(totalEta)) or "Time left: --"
						progFill.Size = UDim2.new(0, 0, 1, 0)
					else
						local done, left = calcBlenderProgress(data, job)
						if done and left then
							local pct = math.clamp(done / math.max(1, job.Count), 0, 1)
							_bPct, _bLeft = pct, left
							progFill.Size = UDim2.new(pct, 0, 1, 0)
							status.Text = "Time left: " .. _fmtTimeGoals(left)
						else
							progFill.Size = UDim2.new(0, 0, 1, 0)
							status.Text = "Time left: --"
						end
					end
					_G._AtlasBlenderSnap = {
						active = job ~= nil,
						recipe = job and job.Recipe or (queue[1] and queue[1].name) or nil,
						count = job and job.Count or (queue[1] and queue[1].count) or 0,
						left = _bLeft or 0,
						totalEta = totalEta or 0,
						pct = _bPct,
						queueCount = #queue,
						statusText = status.Text,
					}
					if _G._AtlasRefreshGoalsBlenderStrip then
						pcall(_G._AtlasRefreshGoalsBlenderStrip)
					end
					renderQueue(#queue + shift, shift, function(i)
						local qIdx = i - shift
						local row = queue[qIdx]
						local active = i == 1 and job ~= nil
						local name = active and job.Recipe or row.name
						local count = active and job.Count or effectiveOrderCount(row, data)
						local snapshot = active and {Recipe = job.Recipe, Count = job.Count, StartTime = job.StartTime} or nil
						local subTime
						local color
						if active then
							local done, left = calcBlenderProgress(data, job)
							subTime = done and string.format(done >= count and "Ready %d/%d • collecting..." or "Crafting %d/%d • %s left", done, count, _fmtTimeGoals(left or 0)) or "Crafting • reading time..."
							color = Color3.fromRGB(142, 255, 198)
						elseif (not active) and _isIgnoredCraft and _isIgnoredCraft(name) then
							subTime = "Ignored by wax/turp filter • skipped"
							color = Color3.fromRGB(168, 126, 128)
						elseif row.recalcOnAccept and not row.phase and count == 0 then
							subTime = "Stocked • will skip on accept"
							color = Color3.fromRGB(142, 255, 198)
						else
							local dur = getRecipeDuration(name, count)
							local prefix = row.phase and ("Status: " .. row.phase .. " • ") or (row.recalcOnAccept and "Auto • " or "Queued • ")
							subTime = prefix ..(dur and ("~" .. _fmtTimeGoals(dur)) or "time?")
							color = Color3.fromRGB(235, 240, 245)
						end
						local title = displayGoalName(name) .. " ×" .. tostring(count)
						local canDrag =(not active) and (row ~= nil) and (not row.phase) and (#queue > 1)
						local expKey = active and "__active__" or row
						local ingLines, ingSig = {}, ""
						if expandedRows[expKey] then
							_buildIngredientLines(name, math.max(1, count), data, 0, ingLines)
							local sigParts = {}
							for _, il in ipairs(ingLines) do
								table.insert(sigParts, il.key .. ":" .. tostring(math.floor(il.have)) .. "/" .. tostring(math.floor(il.need)) .. "@" .. il.depth)
							end
							ingSig = table.concat(sigParts, "|")
						end
						return name, title, subTime, active, color, function() remove(row, snapshot) end, qIdx, canDrag, expKey, ingLines, ingSig
					end)
				end
				_redrawRef = draw
				local function commit()
					_saveGoals()
					draw()
				end
				onDropReorder = function(fromIdx, toSlot)
					local toIdx = math.clamp(toSlot - dragShift, 1, #queue)
					local minIdx =(queue[1] and queue[1].phase) and 2 or 1
					if fromIdx < minIdx or fromIdx > #queue or removing or blenderBusy and fromIdx == 1 then return end
					toIdx = math.clamp(toIdx, minIdx, #queue)
					if fromIdx == toIdx then return end
					local item = table.remove(queue, fromIdx)
					table.insert(queue, toIdx, item)
					commit()
					nextCheck = 0
					note.Text = "Moved " .. displayGoalName(item.name) .. " -> #" .. tostring(toIdx)
				end
				local function _mergeQueueDuplicates()
					local seen = {}
					local merged = 0
					local i = 1
					while i <= #queue do
						local row = queue[i]
						if row and not row.phase and row.name then
							local key = row.name
							local prev = seen[key]
							if prev and not prev.phase then
								prev.count = math.min(2147483647, (tonumber(prev.count) or 0) +(tonumber(row.count) or 0))
								if row.targetTotal and (not prev.targetTotal or row.targetTotal > prev.targetTotal) then
									prev.targetTotal = row.targetTotal
									prev.recalcOnAccept = row.recalcOnAccept
								end
								table.remove(queue, i)
								merged += 1
							else
								seen[key] = row
								i += 1
							end
						else
							i += 1
						end
					end
					return merged
				end
				mergeTopBtn.Activated:Connect(function()
					if removing then
						note.Text = "Blender busy"
						return
					end
					local m = _mergeQueueDuplicates()
					if m > 0 then
						commit()
						nextCheck = 0
						note.Text = "Merged " .. tostring(m) .. " duplicate(s)"
					else
						note.Text = "No duplicates"
					end
				end)
				clearTopBtn.Activated:Connect(function()
					if removing or blenderBusy then
						note.Text = "Blender busy"
						return
					end
					table.clear(queue)
					commit()
					note.Text = "Queue cleared"
				end)
				local function updateEst() end
				local blenderIconMap = {}
				for _, nm in ipairs(BLENDER_RECIPES_GOALS) do
					local id = resolveItemIconId(nm)
					if id then blenderIconMap[nm] = id end
				end
				local recipeBtnIcon = instanceNew("ImageLabel")
				recipeBtnIcon.BackgroundTransparency = 1
				recipeBtnIcon.ScaleType = Enum.ScaleType.Fit
				recipeBtnIcon.Position = UDim2.new(0, 5, 0.5, - 7.5)
				recipeBtnIcon.Size = UDim2.fromOffset(15, 15)
				recipeBtnIcon.ZIndex = 2
				local ddRecipe
				local function syncRecipeBtnIcon(dd, nm)
					if not dd or not dd.Button then return end
					local id = blenderIconMap[nm]
					recipeBtnIcon.Image = id or ""
					recipeBtnIcon.Visible = id ~= nil
					dd.Button.Text =(id and "       " or "   ") .. dd.Text .. ": " .. nm
				end
				ddRecipe = v3820("Recipe", bf, BLENDER_RECIPES_GOALS, nil, function(v)
					if v and BLENDER_SET_GOALS[v] then
						recipe = v
						syncRecipeBtnIcon(ddRecipe, v)
						updateEst()
					end
				end, nil, nil, {Full = true, IconMap = blenderIconMap})
				recipeBtnIcon.Parent = ddRecipe.Button
				t5.SetDropdown(ddRecipe, recipe)
				syncRecipeBtnIcon(ddRecipe, recipe)
				local qInput = v3819("Quantity", bf, function(v)
					local n = tonumber(v)
					if n and n % 1 == 0 and n >= 1 and n <= 2147483647 then
						amount = n
						updateEst()
					end
				end, nil, nil, {Size = 180, Number = true})
				t5.SetTextBox(qInput, 1)
				updateEst()
				local _lastManualAdd = 0
				local actionRow = instanceNew("Frame")
				actionRow.Name = "BlenderAddClaimRow"
				actionRow.Size = UDim2.new(1, - 4, 0, 26)
				actionRow.BackgroundTransparency = 1
				actionRow.Parent = bf.Box
				local _addBtn = instanceNew("TextButton")
				_addBtn.Name = "BlenderAddBtn"
				_addBtn.Size = UDim2.new(1 / 3, - 3, 1, 0)
				_addBtn.Position = UDim2.fromOffset(0, 0)
				_addBtn.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
				_addBtn.BorderSizePixel = 0
				_addBtn.Font = Enum.Font.GothamBold
				_addBtn.TextSize = 12
				_addBtn.TextColor3 = Color3.fromRGB(240, 244, 250)
				_addBtn.Text = "Add"
				_addBtn.AutoButtonColor = true
				_addBtn.Parent = actionRow
				local _abc = instanceNew("UICorner")
				_abc.CornerRadius = UDim.new(0, 4)
				_abc.Parent = _addBtn
				local _abs = instanceNew("UIStroke")
				_abs.Color = Color3.fromRGB(66, 150, 250)
				_abs.Transparency = 0.4
				_abs.Thickness = 1
				_abs.Parent = _addBtn
				local _craftBtn = instanceNew("TextButton")
				_craftBtn.Name = "BlenderCraftBtn"
				_craftBtn.Size = UDim2.new(1 / 3, - 2, 1, 0)
				_craftBtn.Position = UDim2.new(1 / 3, 1, 0, 0)
				_craftBtn.BackgroundColor3 = Color3.fromRGB(32, 92, 68)
				_craftBtn.BorderSizePixel = 0
				_craftBtn.Font = Enum.Font.GothamBold
				_craftBtn.TextSize = 12
				_craftBtn.TextColor3 = Color3.fromRGB(232, 252, 240)
				_craftBtn.Text = "Craft"
				_craftBtn.AutoButtonColor = true
				_craftBtn.Parent = actionRow
				local _crbc = instanceNew("UICorner")
				_crbc.CornerRadius = UDim.new(0, 4)
				_crbc.Parent = _craftBtn
				local _crbs = instanceNew("UIStroke")
				_crbs.Color = Color3.fromRGB(78, 214, 148)
				_crbs.Transparency = 0.35
				_crbs.Thickness = 1
				_crbs.Parent = _craftBtn
				local _claimBtn = instanceNew("TextButton")
				_claimBtn.Name = "BlenderClaimBtn"
				_claimBtn.Size = UDim2.new(1 / 3, - 3, 1, 0)
				_claimBtn.Position = UDim2.new(2 / 3, 3, 0, 0)
				_claimBtn.BackgroundColor3 = Color3.fromRGB(32, 36, 42)
				_claimBtn.BorderSizePixel = 0
				_claimBtn.Font = Enum.Font.GothamBold
				_claimBtn.TextSize = 12
				_claimBtn.TextColor3 = Color3.fromRGB(224, 232, 242)
				_claimBtn.Text = "Claim"
				_claimBtn.AutoButtonColor = true
				_claimBtn.Parent = actionRow
				local _cbc = instanceNew("UICorner")
				_cbc.CornerRadius = UDim.new(0, 4)
				_cbc.Parent = _claimBtn
				local _cbs = instanceNew("UIStroke")
				_cbs.Color = Color3.fromRGB(65, 67, 71)
				_cbs.Transparency = 0.45
				_cbs.Thickness = 1
				_cbs.Parent = _claimBtn
				local function _craftSelectedNow(selRecipe, selQty)
					if blenderBusy then
						note.Text = "Craft busy..."
						return false, note.Text
					end
					selRecipe = selRecipe or recipe
					selQty = tonumber(selQty or qInput.Instance.Text) or amount
					if not selQty or selQty % 1 ~= 0 or selQty < 1 or selQty > 2147483647 or not BLENDER_SET_GOALS[selRecipe] then
						note.Text = "Check recipe and quantity"
						return false, note.Text
					end
					amount = selQty
					local def = safeBlenderRecipe(selRecipe)
					if not def or not def.Ingredients then
						note.Text = "Recipe data missing: " .. tostring(selRecipe)
						return false, note.Text
					end
					local dCheck = getStatsSafe() or {}
					for _, ing in ipairs(def.Ingredients) do
						local need = {Type = ing.Type, Category = ing.Category, Amount = ing.Amount * selQty}
						if not playerHasNeed(need, dCheck) then
							local have = (dCheck.Eggs and tonumber(dCheck.Eggs[need.Type])) or 0
							note.Text = string.format("Need %s (%s/%s)", displayGoalName(need.Type), fmtShort(have), fmtShort(need.Amount))
							return false, note.Text
						end
					end
					blenderBusy = true
					if t1 and t1.context then
						t1.context.cancelled = true
					end
					task.spawn(function()
						local okCraft, msgCraft = pcall(function()
							task.wait(0.15)
							local rootBefore = _getRootGoals()
							local retPos = rootBefore and rootBefore.Position or nil
							local platform = getBlenderPlatform()
							if not platform or not rootBefore then
								return "Blender unavailable"
							end
							local _, d0 = getStatsUpdateSafe()
							d0 = d0 or getStatsSafe() or {}
							local j0 = d0.BlenderState
							if j0 and j0.Count and j0.Count >= 1 then
								local done0, left0 = calcBlenderProgress(d0, j0)
								if (done0 and done0 >= j0.Count) or (left0 and left0 <= 0) then
									if (rootBefore.Position - platform.Position).Magnitude > 7.5 then
										moveToPosition(platform.Position, 7.5, function() return true end, {cancelled = false}, "Claiming finished craft...")
									end
									blenderEvent("StopOrder")
									local wClaim = os.clock() + 3.2
									repeat
										task.wait(0.35)
										local _, uC = getStatsUpdateSafe()
										local lc = (uC or getStatsSafe() or {}).BlenderState
										if not lc then j0 = nil break end
									until os.clock() >= wClaim
								end
								if j0 then
									return "Busy: " .. displayGoalName(j0.Recipe) .. " in Blender"
								end
							end
							local rCur = _getRootGoals()
							if rCur and (rCur.Position - platform.Position).Magnitude > 7.5 then
								if not moveToPosition(platform.Position, 7.5, function() return true end, {cancelled = false}, "Going to Blender...") then
									return "Blender out of reach"
								end
							end
							task.wait(0.25)
							note.Text = "Crafting " .. displayGoalName(selRecipe) .. " ×" .. selQty .. "..."
							local okPlace, resPlace = blenderEvent("PlaceOrder", {Recipe = selRecipe, Count = selQty})
							if not okPlace or resPlace == false then
								if t6 and t6.log then
									t6.log("Blender PlaceOrder failed: " .. tostring(resPlace))
								end
								return "Rejected: " .. tostring(resPlace):sub(1, 24)
							end
							local confirmed = (type(resPlace) == "table" and resPlace.Recipe == selRecipe and resPlace.Count == selQty) and resPlace or nil
							if not confirmed then
								local deadline = os.clock() + 4.5
								repeat
									task.wait(0.35)
									local _, u2 = getStatsUpdateSafe()
									local live = (u2 and u2.BlenderState) or (getStatsSafe() or {}).BlenderState
									if live and live.Recipe == selRecipe and live.Count == selQty then
										confirmed = live
										break
									end
								until os.clock() >= deadline
							end
							local rNow = _getRootGoals()
							if retPos and rNow and (rNow.Position - retPos).Magnitude > 12 then
								moveToPosition(retPos, 10, function() return true end, {cancelled = false}, "Returning...")
							end
							if confirmed then
								if ClientStatCache and ClientStatCache.Set then
									pcall(u60, ClientStatCache.Set, nil, "BlenderState", confirmed)
								end
								return "Started " .. displayGoalName(selRecipe) .. " ×" .. selQty
							end
							return "Sent " .. displayGoalName(selRecipe) .. " ×" .. selQty .. " (confirming)"
						end)
						blenderBusy = false
						note.Text = okCraft and tostring(msgCraft) or ("Craft err: " .. tostring(msgCraft):sub(1, 26))
						draw()
					end)
					return true, "Crafting..."
				end
				_addBtn.Activated:Connect(function()
					local nowC = os.clock()
					if nowC - _lastManualAdd < 0.35 then
						return
					end
					_lastManualAdd = nowC
					local qty = tonumber(qInput.Instance.Text) or amount
					if not qty or qty % 1 ~= 0 or qty < 1 or qty > 2147483647 or not BLENDER_SET_GOALS[recipe] then
						note.Text = "Check recipe and quantity"
						return
					end
					amount = qty
					-- Always append to bottom so top row stays #1 priority
					table.insert(queue, {name = recipe, count = qty})
					note.Text = "Added " .. displayGoalName(recipe) .. " ×" .. qty .. " (bottom)"
					commit()
					nextCheck = 0
				end)
				_craftBtn.Activated:Connect(function()
					local nowC = os.clock()
					if nowC - _lastManualAdd < 0.35 then
						return
					end
					_lastManualAdd = nowC
					_craftSelectedNow(recipe, tonumber(qInput.Instance.Text) or amount)
				end)
				_claimBtn.Activated:Connect(function()
					if blenderBusy then
						note.Text = "Craft busy..."
						return
					end
					blenderBusy = true
					if t1 and t1.context then
						t1.context.cancelled = true
					end
					task.spawn(function()
						local okC, msgC = pcall(function()
							task.wait(0.15)
							local rootBefore = _getRootGoals()
							local retPos = rootBefore and rootBefore.Position or nil
							local platform = getBlenderPlatform()
							if not platform or not rootBefore then
								return "Blender unavailable"
							end
							local d0 = getStatsSafe() or {}
							local j0 = d0.BlenderState
							if not j0 then return "No active craft to claim" end
							local done0, left0 = calcBlenderProgress(d0, j0)
							if not ((done0 and done0 >= (j0.Count or 1)) or (left0 and left0 <= 0)) then
								return "Craft not finished yet"
							end
							if (rootBefore.Position - platform.Position).Magnitude > 7.5 then
								moveToPosition(platform.Position, 7.5, function() return true end, {cancelled = false}, "Claiming craft...")
							end
							blenderEvent("StopOrder")
							task.wait(0.6)
							local rNow = _getRootGoals()
							if retPos and rNow and (rNow.Position - retPos).Magnitude > 12 then
								moveToPosition(retPos, 10, function() return true end, {cancelled = false}, "Returning...")
							end
							return "Claimed " .. displayGoalName(j0.Recipe)
						end)
						blenderBusy = false
						note.Text = okC and tostring(msgC) or "Claim failed"
						draw()
					end)
				end)
				local swAuto = v3818("Auto Blender", bf, function(on)
					p.blender = on and true or false
					if on and t12.toys and t12.toys.autoblender then
						t12.toys.autoblender = false
					end
					nextCheck = 0
					_saveGoals()
					if on and isStopped() then
						note.Text = "Turn off Stop Everything on Home to start!"
					elseif on then
						note.Text = "Auto Blender ON"
						if t12.autofarm and t12.autofarm.enabled and t1 and t1.context then
							t1.context.cancelled = true
						end
					else
						note.Text = "Auto Blender OFF"
					end
				end)
				t5.ToggleSwitch(swAuto, p.blender == true, true)
				local function _refreshIgnoredDisplay()
					if ddRecipe and ddRecipe.Items then
						for nm, itemObj in ddRecipe.Items do
							if itemObj and itemObj[1] then
								local ign = _isIgnoredCraft(nm)
								itemObj[1].Visible = not ign
							end
						end
					end
					draw()
				end
				local swIgnTurp = v3818("Ignore Turpentine", bf, function(on)
					p.ignoreTurpentine = on and true or false
					nextCheck = 0
					_saveGoals()
					_refreshIgnoredDisplay()
				end)
				t5.ToggleSwitch(swIgnTurp, p.ignoreTurpentine == true, true)
				local swIgnCaustic = v3818("Ignore Caustic Wax", bf, function(on)
					p.ignoreCaustic = on and true or false
					nextCheck = 0
					_saveGoals()
					_refreshIgnoredDisplay()
				end)
				t5.ToggleSwitch(swIgnCaustic, p.ignoreCaustic == true, true)
				local swIgnSwirled = v3818("Ignore Swirled Wax", bf, function(on)
					p.ignoreSwirled = on and true or false
					nextCheck = 0
					_saveGoals()
					_refreshIgnoredDisplay()
				end)
				t5.ToggleSwitch(swIgnSwirled, p.ignoreSwirled == true, true)
				local swIgnGum = v3818("Ignore Gumdrops (Goo)", bf, function(on)
					p.ignoreGumdrops = on and true or false
					nextCheck = 0
					_saveGoals()
					_refreshIgnoredDisplay()
				end)
				t5.ToggleSwitch(swIgnGum, p.ignoreGumdrops == true, true)
				task.defer(_refreshIgnoredDisplay)
				p.blenderTickets = false
				p.blenderSubCraft = false
				_G._AtlasFastBlenderApi = {
					getRecipes = function()
						local out = {}
						for _, nm in ipairs(BLENDER_RECIPES_GOALS or {}) do
							if not (_isIgnoredCraft and _isIgnoredCraft(nm)) then
								table.insert(out, nm)
							end
						end
						return out
					end,
					getIcon = function(nm) return blenderIconMap and blenderIconMap[nm] or nil end,
					displayName = function(nm) return displayGoalName and displayGoalName(nm) or tostring(nm) end,
					fmtTime = function(sec) return _fmtTimeGoals and _fmtTimeGoals(sec) or tostring(math.floor(sec or 0)) .. "s" end,
					getDuration = function(nm, cnt) return getRecipeDuration and getRecipeDuration(nm, cnt) or nil end,
					isAuto = function() return p.blender == true end,
					isBusy = function() return blenderBusy == true or removing == true end,
					getNote = function() return (note and note.Text) or "" end,
					getIgnoreFlags = function()
						return {
							ignoreTurpentine = p.ignoreTurpentine == true,
							ignoreCaustic = p.ignoreCaustic == true,
							ignoreSwirled = p.ignoreSwirled == true,
							ignoreGumdrops = p.ignoreGumdrops == true,
						}
					end,
					setIgnoreFlag = function(key, val)
						local swMap = {
							ignoreTurpentine = swIgnTurp,
							ignoreCaustic = swIgnCaustic,
							ignoreSwirled = swIgnSwirled,
							ignoreGumdrops = swIgnGum,
						}
						local sw = swMap[key]
						if sw and t5 and t5.ToggleSwitch then
							t5.ToggleSwitch(sw, val and true or false)
						else
							p[key] = val and true or false
							nextCheck = 0
							if _saveGoals then pcall(_saveGoals) end
							if _refreshIgnoredDisplay then pcall(_refreshIgnoredDisplay) end
						end
					end,
					getClaimState = function()
						local okS, d0 = pcall(function() return getStatsSafe and getStatsSafe() or nil end)
						local j0 = okS and d0 and d0.BlenderState or nil
						if not j0 then return false, nil, 0, 0, nil end
						local done0, left0 = calcBlenderProgress(d0, j0)
						local total0 = tonumber(j0.Count) or 1
						local ready = ((done0 and done0 >= total0) or (left0 and left0 <= 0)) and true or false
						return ready, j0.Recipe, tonumber(done0) or 0, total0, tonumber(left0)
					end,
					claim = function(cb)
						if blenderBusy then
							if cb then pcall(cb, false, "Craft busy...") end
							return false, "Craft busy..."
						end
						local okS, d0 = pcall(function() return getStatsSafe and getStatsSafe() or nil end)
						local j0 = okS and d0 and d0.BlenderState or nil
						if not j0 then
							note.Text = "No active craft to claim"
							if cb then pcall(cb, false, note.Text) end
							return false, note.Text
						end
						local done0, left0 = calcBlenderProgress(d0, j0)
						if not ((done0 and done0 >= (j0.Count or 1)) or (left0 and left0 <= 0)) then
							note.Text = "Craft not finished yet"
							if cb then pcall(cb, false, note.Text) end
							return false, note.Text
						end
						task.spawn(function()
							local rootBefore = _getRootGoals()
							local retPos = rootBefore and rootBefore.Position or nil
							local platform = getBlenderPlatform()
							if not platform or not rootBefore then
								note.Text = "Blender unavailable"
								if cb then pcall(cb, false, note.Text) end
								return
							end
							blenderBusy = true
							local okC, msgC = pcall(function()
								if (rootBefore.Position - platform.Position).Magnitude > 8 then
									moveToPosition(platform.Position, 8, function() return true end, {cancelled = false}, "Claiming craft...")
								end
								blenderEvent("StopOrder")
								task.wait(0.6)
								local rNow = _getRootGoals()
								if retPos and rNow and (rNow.Position - retPos).Magnitude > 12 then
									moveToPosition(retPos, 10, function() return true end, {cancelled = false}, "Returning...")
								end
								return "Claimed " .. displayGoalName(j0.Recipe)
							end)
							blenderBusy = false
							note.Text = okC and tostring(msgC) or "Claim failed"
							draw()
							if cb then pcall(cb, okC, note.Text) end
						end)
						return true, "Claiming..."
					end,
					cancelActive = function()
						if removing and t18._blenderRemovingAt and (os.clock() - t18._blenderRemovingAt) > 12 then
							removing = false
							blenderBusy = false
							t18._blenderRemovingAt = nil
						end
						if removing then return false, "Stopping..." end
						local d0 = getStatsSafe and getStatsSafe() or nil
						local j0 = d0 and d0.BlenderState or nil
						local activeRow = (queue[1] and queue[1].phase) and queue[1] or nil
						if j0 then
							task.spawn(function()
								pcall(remove, activeRow, j0)
							end)
							return true, "Stopping..."
						end
						return false, "Nothing active"
					end,
					toggleAuto = function(on)
						if swAuto and t5 and t5.ToggleSwitch then
							t5.ToggleSwitch(swAuto, on and true or false)
						else
							p.blender = on and true or false
							nextCheck = 0
						end
					end,
					addOrder = function(nm, qty)
						qty = math.floor(tonumber(qty) or 0)
						if qty < 1 or qty > 2147483647 or not (BLENDER_SET_GOALS and BLENDER_SET_GOALS[nm]) then
							return false, "Invalid recipe/qty"
						end
						local existing
						for qi = 1, #queue do
							local r = queue[qi]
							if r and not r.phase and r.name == nm and not r.targetTotal then
								existing = r
								break
							end
						end
						if existing then
							existing.count = math.min(2147483647, (tonumber(existing.count) or 0) + qty)
						else
							table.insert(queue, {name = nm, count = qty})
						end
						commit()
						nextCheck = 0
						return true, (existing and "Merged +" or "Queued +") .. tostring(qty)
					end,
					removeAt = function(idx)
						if removing and t18._blenderRemovingAt and (os.clock() - t18._blenderRemovingAt) > 12 then
							removing = false
							blenderBusy = false
							t18._blenderRemovingAt = nil
						end
						local r = queue[idx]
						if not r then return false, "Already removed" end
						if r.phase then return false, "Crafting now" end
						table.remove(queue, idx)
						commit()
						nextCheck = 0
						draw()
						return true, "Removed"
					end,
					mergeDuplicates = function()
						if removing then return 0 end
						local m = _mergeQueueDuplicates and _mergeQueueDuplicates() or 0
						if m > 0 then commit(); nextCheck = 0 end
						return m
					end,
					clearQueue = function()
						if removing or blenderBusy then return false end
						table.clear(queue)
						commit()
						return true
					end,
					getQueue = function()
						local out = {}
						for qi, r in ipairs(queue) do
							if r then
								table.insert(out, {
									idx = qi,
									name = r.name,
									count = tonumber(r.count) or 0,
									phase = r.phase,
									dur = getRecipeDuration and getRecipeDuration(r.name, tonumber(r.count) or 1) or nil,
								})
							end
						end
						return out
					end,
				}
				remove = function(row, job)
					if removing and t18._blenderRemovingAt and (os.clock() - t18._blenderRemovingAt) > 12 then
						removing = false
						blenderBusy = false
						t18._blenderRemovingAt = nil
					end
					if removing then return end
					local i = row and table.find(queue, row)
					if not job and i and not row.phase then
						table.remove(queue, i)
						commit()
						note.Text = "Removed " .. displayGoalName(row.name)
						draw()
						return
					end
					if blenderBusy then
						pendingCancel = {row = row, job = job}
						note.Text = "Removal pending..."
						return
					end
					if not job then
						if not i then draw() return end
						removing = true
						local okU, liveData = getStatsUpdateSafe()
						local live = liveData and liveData.BlenderState
						removing = false
						if not okU or queue[i] ~= row then
							note.Text = "Refresh failed"
							draw()
							return
						end
						if live and row.phase and live.Recipe == row.name and live.Count == row.count and (not row.start or row.start == live.StartTime) then
							note.Text = "Order started • click × on Crafting row"
							draw()
							return
						end
						table.remove(queue, i)
						commit()
						note.Text = "Removed " .. displayGoalName(row.name)
						return
					end
					if not job.StartTime then
						note.Text = "Order identity unavailable"
						return
					end
					local function same()
						local live =(getStatsSafe() or {}).BlenderState
						return live and live.Recipe == job.Recipe and live.Count == job.Count and live.StartTime == job.StartTime
					end
					local resume = not isStopped()
					removing, blenderBusy = true, true
					t18._blenderRemovingAt = os.clock()
					local ok, msg = pcall(function()
						if resume then setStopped(true) end
						local platform = getBlenderPlatform()
						if not platform then return "Blender not found"end
						local pos = platform.Position
						local root = _getRootGoals()
						if root and (root.Position - pos).Magnitude > 7 and v132 then
							pcall(v132, {cancelled = false}, pos, "Blender")
						end
						getStatsUpdateSafe()
						root = _getRootGoals()
						if not same() or not root or (root.Position - pos).Magnitude > 10 then
							return "Order changed or out of range"
						end
						blenderEvent("StopOrder")
						for _ = 1, 8 do
							task.wait(0.35)
							getStatsUpdateSafe()
							if not same() then
								if i and queue[i] == row and row.phase then
									table.remove(queue, i)
								end
								commit()
								return "Stopped " .. displayGoalName(job.Recipe)
							end
						end
						return "Stop not confirmed"
					end)
					blenderBusy, removing = false, false
					t18._blenderRemovingAt = nil
					if resume then
						for sec = 3, 1, - 1 do
							note.Text = "Resuming in " .. sec .. " s"
							task.wait(1)
						end
						setStopped(false)
					end
					note.Text = ok and tostring(msg) or "Cancel interrupted"
					draw()
				end
				local function hasMaterials(row, data, overrideCount)
					local cnt = overrideCount ~= nil and overrideCount or effectiveOrderCount(row, data)
					if cnt <= 0 then return true, nil, safeBlenderRecipe(row.name) end
					local def = safeBlenderRecipe(row.name)
					if not def or not def.Ingredients then return false, nil, nil end
					for _, v in ipairs(def.Ingredients) do
						local need = {Type = v.Type, Category = v.Category, Amount = v.Amount * cnt}
						if not playerHasNeed(need, data) then
							return false, need, def
						end
					end
					return true, nil, def
				end
				local function _usesIgnoredItem(recipeName)
					return _isIgnoredCraft(recipeName)
				end
				local function findRunnableIndex(data)
					if not data then return nil, nil end
					local firstNeed = nil
					for i, r in ipairs(queue) do
						if r and BLENDER_SET_GOALS[r.name] and type(r.count) == "number" and r.count >= 1 and not _usesIgnoredItem(r.name) then
							local eff = effectiveOrderCount(r, data)
							if eff <= 0 then
								return i, nil
							end
							local okMat, need = hasMaterials(r, data, eff)
							if okMat then
								return i, nil
							end
							if need and p.blenderSubCraft and BLENDER_SET_GOALS[need.Type] and need.Type ~= r.name and (r.subDepth or 0) < 4 and #queue < 60 then
								return i, nil
							end
							if not firstNeed then firstNeed = need end
						end
					end
					return nil, firstNeed
				end
				local function needsTrip()
					if not p.blender or removing or pendingCancel or blenderBusy or isStopped() then return false end
					if os.clock() < nextCheck then return false end
					if not getBlenderPlatform() then return false end
					local data = getStatsSafe()
					if not data then return false end
					local job = data.BlenderState
					if job and job.Count and job.Count >= 1 then
						local done, left = calcBlenderProgress(data, job)
						if (done and done >= job.Count) or (left and left <= 0) then
							return true
						end
					end
					local row = queue[1]
					if not row then return false end
					if row.phase == "claim" then
						return true
					end
					if job then
						if row.phase and matches(row, job) then
							if row.phase == "placing" then return true end
							local done, left = calcBlenderProgress(data, job)
							return (done and done >= row.count) or (left and left <= 0)
						end
						return false
					end
					if row.phase then
						return true
					end
					local runIdx, firstNeed = findRunnableIndex(data)
					if runIdx then
						if runIdx > 1 then
							note.Text = "Skipping missing -> " .. displayGoalName(queue[runIdx].name)
						end
						return true
					end
					if firstNeed then
						local have =(data.Eggs and tonumber(data.Eggs[firstNeed.Type])) or 0
						note.Text = string.format("Need %s (%s/%s)", displayGoalName(firstNeed.Type), fmtShort(have), fmtShort(firstNeed.Amount))
					end
					nextCheck = os.clock() + 5
					return false
				end
				local function tickOrder(row, ctx)
					local data = getStatsSafe() or {}
					if not BLENDER_SET_GOALS[row.name] or type(row.count) ~= "number" or row.count < 1 or row.count % 1 ~= 0 or row.count > 2147483647 then
						note.Text = "Invalid queue item"
						nextCheck = os.clock() + 6
						return false
					end
					local job = data.BlenderState
					if row.phase == "claim" then
						local deadline = os.clock() + 3
						repeat
							local _, updated = getStatsUpdateSafe()
							data = updated or getStatsSafe() or {}
							if not data.BlenderState and ((data.Eggs or {})[row.name] or 0) >=(row.before or 0) + row.count then
								table.remove(queue, 1)
								commit()
								nextCheck = 0
								note.Text = "Collected " .. displayGoalName(row.name) .. " ×" .. row.count
								if queue[1] == nil and _G.AtlasNotifyWebhook then
									_G.AtlasNotifyWebhook("blenderdone", "Auto Blender Queue", "All queued orders finished!")
								end
								return queue[1] ~= nil
							end
							task.wait(0.4)
						until os.clock() >= deadline or not ready(row)
						note.Text = "Waiting for claim confirmation..."
						nextCheck = os.clock() + 2
						return false
					end
					if job then
						if not row.phase or not matches(row, job) then
							note.Text = "Busy: " .. displayGoalName(job.Recipe) .. " in Blender"
							nextCheck = os.clock() + 5
							return false
						end
						if row.phase == "placing" then
							row.phase = "crafting"
							row.start = job.StartTime
							commit()
						end
						local done, left = calcBlenderProgress(data, job)
						if not done or done < (tonumber(row.count) or 0) then
							note.Text = "Crafting " .. displayGoalName(job.Recipe) .. "..."
							nextCheck = os.clock() + math.max(2, math.min(6, left or 4))
							return false
						end
						if not travel(row, ctx) then
							note.Text = "Blender out of reach (claim)"
							nextCheck = os.clock() + 4
							return false
						end
						local _, updated = getStatsUpdateSafe()
						data = updated or getStatsSafe() or {}
						if not ready(row) or not matches(row, data.BlenderState) or (calcBlenderProgress(data, data.BlenderState) or 0) < (tonumber(row.count) or 0) then
							nextCheck = os.clock() + 2
							return false
						end
						row.before =(data.Eggs or {})[row.name] or 0
						row.phase = "claim"
						commit()
						note.Text = "Claiming " .. displayGoalName(row.name) .. "..."
						blenderEvent("StopOrder")
						local deadline = os.clock() + 3.2
						repeat
							task.wait(0.4)
							local _, u2 = getStatsUpdateSafe()
							data = u2 or getStatsSafe() or {}
							if not data.BlenderState and ((data.Eggs or {})[row.name] or 0) >=(row.before or 0) + row.count then
								table.remove(queue, 1)
								commit()
								nextCheck = 0
								note.Text = "Collected " .. displayGoalName(row.name) .. " ×" .. row.count
								return queue[1] ~= nil
							end
						until os.clock() >= deadline or not ready(row)
						nextCheck = os.clock() + 2
						return false
					end
					if row.phase then
						getStatsUpdateSafe()
						row.phase = nil
						commit()
						note.Text = "Reset unconfirmed order, retrying..."
						nextCheck = os.clock() + 2
						return false
					end
					if row.recalcOnAccept and row.targetTotal and data.Eggs then
						local liveEff = tonumber(effectiveOrderCount(row, data)) or 0
						if liveEff <= 0 then
							table.remove(queue, 1)
							commit()
							nextCheck = 0
							note.Text = "Already stocked " .. displayGoalName(row.name)
							return queue[1] ~= nil
						end
						if liveEff ~= row.count then
							row.count = liveEff
						end
					end
					local okMat, need, def = hasMaterials(row, data, row.count)
					if not def or not def.Ingredients then
						note.Text = "Recipe data missing: " .. tostring(row.name)
						nextCheck = os.clock() + 8
						return false
					end
					if not okMat and need then
						if p.blenderSubCraft and BLENDER_SET_GOALS[need.Type] and need.Type ~= row.name and (row.subDepth or 0) < 4 and #queue < 60 then
							local have =(data.Eggs and tonumber(data.Eggs[need.Type])) or 0
							local deficit = math.ceil(need.Amount - have)
							if deficit >= 1 then
								table.insert(queue, 1, {
									name = need.Type,
									count = deficit,
									targetTotal = math.ceil(need.Amount),
									recalcOnAccept = true,
									subDepth =(row.subDepth or 0) + 1,
								})
								commit()
								nextCheck = 0
								note.Text = "Sub-craft " .. displayGoalName(need.Type) .. " ×" .. deficit
								return true
							end
						end
						local have =(data.Eggs and tonumber(data.Eggs[need.Type])) or 0
						note.Text = string.format("Need %s (%s/%s)", displayGoalName(need.Type), fmtShort(have), fmtShort(need.Amount))
						nextCheck = os.clock() + 6
						return false
					end
					if not travel(row, ctx) then
						note.Text = "Blender out of reach"
						nextCheck = os.clock() + 4
						return false
					end
					local _, fresh = getStatsUpdateSafe()
					data = fresh or getStatsSafe() or {}
					if not ready(row) or data.BlenderState then
						nextCheck = os.clock() + 2
						return false
					end
					if row.recalcOnAccept and row.targetTotal and data.Eggs then
						local exactNow = effectiveOrderCount(row, data)
						if exactNow <= 0 then
							table.remove(queue, 1)
							commit()
							nextCheck = 0
							note.Text = "Already stocked " .. displayGoalName(row.name)
							return queue[1] ~= nil
						end
						if exactNow ~= row.count then
							row.count = exactNow
							note.Text = "Adjusted " .. displayGoalName(row.name) .. " -> ×" .. tostring(exactNow)
						end
						local okNow, needNow = hasMaterials(row, data, row.count)
						if not okNow and needNow then
							local haveNow =(data.Eggs and tonumber(data.Eggs[needNow.Type])) or 0
							note.Text = string.format("Need %s (%s/%s)", displayGoalName(needNow.Type), fmtShort(haveNow), fmtShort(needNow.Amount))
							nextCheck = os.clock() + 5
							return false
						end
					end
					task.wait(0.25)
					row.phase = "placing"
					commit()
					note.Text = "Placing " .. displayGoalName(row.name) .. " ×" .. row.count .. "..."
					local okPlace, result = blenderEvent("PlaceOrder", {Recipe = row.name, Count = row.count})
					if not okPlace or result == false then
						row.phase = nil
						commit()
						if t6 and t6.log then
							t6.log("Blender PlaceOrder rejected: " .. tostring(result))
						end
						note.Text = "Rejected: " .. tostring(result):sub(1, 24)
						nextCheck = os.clock() + 8
						return false
					end
					local confirmedJob =(type(result) == "table" and matches(row, result)) and result or nil
					if not confirmedJob then
						local deadline = os.clock() + 4.5
						repeat
							task.wait(0.35)
							local _, u2 = getStatsUpdateSafe()
							local live = (u2 and u2.BlenderState) or (getStatsSafe() or {}).BlenderState
							if live and matches(row, live) then
								confirmedJob = live
								break
							end
						until os.clock() >= deadline or not ready(row)
					end
					if confirmedJob then
						row.start = confirmedJob.StartTime
						row.phase = "crafting"
						if ClientStatCache and ClientStatCache.Set then
							pcall(u60, ClientStatCache.Set, nil, "BlenderState", confirmedJob)
						end
						commit()
						note.Text = "Started " .. displayGoalName(row.name) .. " ×" .. row.count
						if p.blenderTickets and def.AutoCompletePerTicket and def.AutoCompletePerTicket > 0 then
							local needTickets = math.ceil(row.count / def.AutoCompletePerTicket)
							local haveTickets =(data.Eggs and tonumber(data.Eggs.Ticket)) or 0
							if haveTickets >= needTickets then
								local beforeAmt =(data.Eggs and tonumber(data.Eggs[row.name])) or 0
								row.before = beforeAmt
								blenderEvent("SpeedUpOrder")
								task.wait(0.55)
								local _, u3 = getStatsUpdateSafe()
								local afterData = u3 or getStatsSafe() or {}
								if not afterData.BlenderState and ((afterData.Eggs or {})[row.name] or 0) >= beforeAmt + row.count then
									table.remove(queue, 1)
									commit()
								end
								note.Text = "Sped up " .. displayGoalName(row.name) .. " (-" .. needTickets .. " tix)"
								nextCheck = 0
								return true
							end
						end
						local _, left = calcBlenderProgress(getStatsSafe() or data, confirmedJob)
						nextCheck = os.clock() + math.max(2, math.min(6, left or 4))
						return false
					else
						note.Text = "Order sent, confirming..."
						nextCheck = os.clock() + 2
						return false
					end
				end
				local function claimAnyFinished(useCtx)
					local data = getStatsSafe() or {}
					local job = data.BlenderState
					if not job or not job.Count or job.Count < 1 then return false end
					local done, left = calcBlenderProgress(data, job)
					if not ((done and done >= job.Count) or (left and left <= 0)) then return false end
					local platform = getBlenderPlatform()
					if not platform then return false end
					local root = _getRootGoals()
					if not root then return false end
					if (root.Position - platform.Position).Magnitude > 7 then
						moved = true
						if not moveToPosition(platform.Position, 8, function() return not removing and not pendingCancel and p.blender == true and not isStopped() end, useCtx, "Collecting finished Blender...") then
							note.Text = "Blender out of reach (auto-collect)"
							nextCheck = os.clock() + 4
							return true
						end
					end
					local _, upd = getStatsUpdateSafe()
					data = upd or getStatsSafe() or {}
					local live = data.BlenderState
					if not live then return false end
					local lDone, lLeft = calcBlenderProgress(data, live)
					if not ((lDone and lDone >= live.Count) or (lLeft and lLeft <= 0)) then return false end
					note.Text = "Auto-collecting " .. displayGoalName(live.Recipe) .. "..."
					blenderEvent("StopOrder")
					local deadline = os.clock() + 3.2
					repeat
						task.wait(0.4)
						local _, u2 = getStatsUpdateSafe()
						data = u2 or getStatsSafe() or {}
						if not data.BlenderState then
							if queue[1] and matches(queue[1], live) then
								table.remove(queue, 1)
								commit()
							end
							nextCheck = 0
							note.Text = "Collected " .. displayGoalName(live.Recipe) .. " ×" .. tostring(live.Count)
							return true
						end
					until os.clock() >= deadline or isStopped() or useCtx.cancelled
					nextCheck = os.clock() + 2
					return true
				end
				local function runCycle(ctx, force)
					local row = queue[1]
					if removing or pendingCancel or blenderBusy then return false end
					local curData = getStatsSafe() or {}
					local curJob = curData.BlenderState
					local hasReadyJob = false
					if curJob and curJob.Count and curJob.Count >= 1 then
						local d0, l0 = calcBlenderProgress(curData, curJob)
						hasReadyJob =(d0 and d0 >= curJob.Count) or (l0 and l0 <= 0) or false
					end
					if not row and not hasReadyJob then
						if force then note.Text = "Queue is empty"end
						return false
					end
					if isStopped() then
						note.Text = "Paused — turn off Stop Everything on Home"
						return false
					end
					if not p.blender then
						if force then note.Text = "Turn on Auto Blender switch first"end
						return false
					end
					if not force and os.clock() < nextCheck then return false end
					local rootBefore = _getRootGoals()
					local returnPos = rootBefore and rootBefore.Position or nil
					local useCtx = ctx or {cancelled = false}
					blenderBusy = true
					moved = false
					local ok, err = pcall(function()
						if hasReadyJob and (not queue[1] or not matches(queue[1], curJob)) then
							claimAnyFinished(useCtx)
						end
						for _ = 1, 4 do
							if not queue[1] or isStopped() or useCtx.cancelled or not p.blender then break end
							local loopData = getStatsSafe() or {}
							if not queue[1].phase and not loopData.BlenderState then
								local runIdx = findRunnableIndex(loopData)
								if not runIdx then
									note.Text = "No runnable order (missing/ignored)"
									nextCheck = os.clock() + 5
									break
								end
								if runIdx > 1 then
									local chosen = table.remove(queue, runIdx)
									table.insert(queue, 1, chosen)
									commit()
									note.Text = "Skipped missing -> " .. displayGoalName(chosen.name)
								end
							end
							local chain = tickOrder(queue[1], useCtx)
							if not chain then break end
						end
					end)
					if moved and returnPos and not isStopped() and not useCtx.cancelled then
						local rootNow = _getRootGoals()
						if rootNow and (rootNow.Position - returnPos).Magnitude > 12 then
							local savedNote = note.Text
							moveToPosition(returnPos, 10, function() return not isStopped() end, useCtx, "Returning to field...")
							note.Text = savedNote
						end
					end
					blenderBusy = false
					if not ok then
						note.Text = "Blender error: " .. tostring(err):sub(1, 36)
						nextCheck = os.clock() + 5
						warn(err)
					end
					draw()
					return moved
				end
				blenderApi = {
					enqueueMany = function(list)
						if type(list) ~= "table" then return 0 end
						local added = 0
						for _, o in ipairs(list) do
							local nm = type(o) == "table" and o.name
							local cnt = type(o) == "table" and math.floor(tonumber(o.count) or 0) or 0
							if nm and BLENDER_SET_GOALS[nm] and cnt >= 1 and cnt <= 2147483647 then
								local hasTarget = o.targetTotal and tonumber(o.targetTotal) and tonumber(o.targetTotal) >= 1
								local existing
								if not hasTarget then
									for i = 1, #queue do
										local r = queue[i]
										if r and not r.phase and r.name == nm and not r.targetTotal then
											existing = r
											break
										end
									end
								end
								if existing then
									existing.count = math.min(2147483647, (tonumber(existing.count) or 0) + cnt)
									added += 1
								else
									local entry = {name = nm, count = cnt}
									if hasTarget then
										entry.targetTotal = math.floor(tonumber(o.targetTotal) or 0)
										entry.recalcOnAccept = true
									end
									table.insert(queue, entry)
									added += 1
								end
							end
						end
						if added > 0 then
							commit()
							nextCheck = 0
							note.Text = "Queued " .. tostring(added) .. " order(s)"
						end
						return added
					end,
					enqueue = function(nm, cnt)
						cnt = math.floor(tonumber(cnt) or 0)
						if not nm or not BLENDER_SET_GOALS[nm] or cnt < 1 or cnt > 2147483647 then return false end
						for i = 1, #queue do
							local r = queue[i]
							if r and not r.phase and r.name == nm and not r.targetTotal then
								r.count = math.min(2147483647, (tonumber(r.count) or 0) + cnt)
								commit()
								nextCheck = 0
								return true
							end
						end
						table.insert(queue, {name = nm, count = cnt})
						commit()
						nextCheck = 0
						return true
					end,
					setEnabled = function(on)
						p.blender = on and true or false
						if on and t12.toys and t12.toys.autoblender then t12.toys.autoblender = false end
						t5.ToggleSwitch(swAuto, p.blender, true)
						nextCheck = 0
						_saveGoals()
					end,
					runNow = function()
						nextCheck = 0
						if t12.autofarm and t12.autofarm.enabled and t1 and t1.context then
							t1.context.cancelled = true
						else
							task.spawn(runCycle, {standalone = true}, true)
						end
					end,
					needsTrip = needsTrip,
					isBusy = function() return blenderBusy == true or removing == true end,
					runCycle = runCycle,
					refresh = draw,
				}
				_G.AtlasBlender16 = blenderApi
				draw()
				local _lastAutoInt = 0
				task.spawn(function()
					while bf.Instance and bf.Instance.Parent do
						if pendingCancel and not removing and not blenderBusy then
							local req = pendingCancel
							pendingCancel = nil
							remove(req.row, req.job)
						end
						if p.blender and not blenderBusy and not removing and not isStopped() and t12.autofarm and t12.autofarm.enabled then
							local nowI = os.clock()
							if (nowI - _lastAutoInt) >= 4.0 and needsTrip() then
								_lastAutoInt = nowI
								if t1 and t1.context and (not t1.task1 or (t1.task1.name ~= "Ant Challenge" and t1.task1.name ~= "rbc")) then
									t1.context.cancelled = true
								end
							end
						end
						pcall(draw)
						task.wait(1)
					end
				end)
				t5.RefreshFolder(bf)
				t5.ToggleFolder(bf, true)
			end
		end)
		if not _b16Ok then
			warn("[AtlasBlender16] init failed: " .. tostring(_b16Err))
		end
		local function trackGains(previous, netDeltas, data)
			if not data or not data.Eggs or not next(data.Eggs) then return previous, false end
			local current = {}
			local changed = (previous == nil)
			for key, value in data.Eggs do
				if type(key) == "string" and type(value) == "number" and value >= 0 and value < math.huge then
					current[key] = value
					if previous then
						local before = previous[key] or 0
						local delta = value - before
						if delta ~= 0 then
							changed = true
							local nextVal = (netDeltas[key] or 0) + delta
							if nextVal == 0 then
								netDeltas[key] = nil
							else
								netDeltas[key] = nextVal
							end
						end
					end
				end
			end
			if previous then
				for key, before in previous do
					if current[key] == nil and before ~= 0 then
						changed = true
						local nextVal = (netDeltas[key] or 0) - before
						if nextVal == 0 then
							netDeltas[key] = nil
						else
							netDeltas[key] = nextVal
						end
					end
				end
			end
			return current, changed
		end
		local function fmtLootCount(n)
			n = math.floor(math.abs(tonumber(n) or 0))
			if n >= 1e9 then return string.format("%.1fB", n / 1e9)
			elseif n >= 1e6 then return string.format("%.1fM", n / 1e6)
			elseif n >= 1e4 then return string.format("%.1fK", n / 1e3)
			end
			return tostring(n)
		end
