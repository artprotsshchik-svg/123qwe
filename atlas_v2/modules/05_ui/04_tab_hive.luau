-- [AtlasV2 Module] 05_ui/04_tab_hive.luau
-- Domain: ui | Orig Lines: 56081-62110 | Hive Viewer, Abilities, Mutations, Level All, Rune Alerts
		local tab, right = v3815("Hive", "rbxassetid://109523888477729", true)
		t8._hiveTab = tab
		t8._hiveTabR = right
		local viewer = v3816("Hive Viewer", tab)
		local list = v3816("Hive Abilities", tab, right)
		if list and list.Instance then
			list.Instance.Visible = false
			list.Instance.Parent = nil
		end
		if t5._folders then t5._folders["Hive::Hive Abilities"] = nil end
		local status = v3814("Reading hive...", viewer)
		local gold = Color3.fromRGB(255, 214, 56)
		local lime = Color3.fromRGB(88, 255, 118)
		local violet = Color3.fromRGB(214, 122, 255)
		local muted = Color3.fromRGB(206, 216, 236)
		local accent = Color3.fromRGB(59, 232, 255)
		local emptyOuter = Color3.fromRGB(40, 38, 34)
		local emptyFill = Color3.fromRGB(22, 22, 26)
		local dimTarget = Color3.fromRGB(18, 20, 26)
		status.TextXAlignment = Enum.TextXAlignment.Center
		local board = instanceNew("Frame")
		board.BackgroundColor3 = Color3.fromRGB(14, 15, 20)
		board.BorderSizePixel = 0
		board.Size = UDim2.new(1, - 5, 0, 386)
		local boardCorner = instanceNew("UICorner")
		boardCorner.CornerRadius = UDim.new(0, 7)
		boardCorner.Parent = board
		local boardStroke = instanceNew("UIStroke")
		boardStroke.Color = Color3.fromRGB(52, 56, 72)
		boardStroke.Transparency = 0.35
		boardStroke.Thickness = 1
		boardStroke.Parent = board
		board.Parent = viewer.Box
		local dock = instanceNew("Frame")
		dock.Name = "HiveToolDock"
		dock.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
		dock.BackgroundTransparency = 0.14
		dock.BorderSizePixel = 0
		dock.Size = UDim2.fromOffset(74, 42)
		dock.Position = UDim2.new(1, - 82, 0, 12)
		dock.ZIndex = 6
		dock.Parent = board
		local dockCorner = instanceNew("UICorner")
		dockCorner.CornerRadius = UDim.new(0, 8)
		dockCorner.Parent = dock
		local dockStroke = instanceNew("UIStroke")
		dockStroke.Color = Color3.fromRGB(64, 70, 90)
		dockStroke.Transparency = 0.35
		dockStroke.Thickness = 1
		dockStroke.Parent = dock
		local ungiftedBtn = instanceNew("TextButton")
		ungiftedBtn.BackgroundColor3 = Color3.fromRGB(28, 31, 42)
		ungiftedBtn.BorderSizePixel = 0
		ungiftedBtn.Size = UDim2.fromOffset(66, 32)
		ungiftedBtn.Position = UDim2.fromOffset(4, 5)
		ungiftedBtn.Font = Enum.Font.GothamBold
		ungiftedBtn.TextSize = 9
		ungiftedBtn.TextWrapped = true
		ungiftedBtn.TextColor3 = gold
		ungiftedBtn.Text = "Show\nUngifted"
		ungiftedBtn.ZIndex = 7
		ungiftedBtn.Parent = dock
		local _ugc = instanceNew("UICorner") _ugc.CornerRadius = UDim.new(0, 6) _ugc.Parent = ungiftedBtn
		local ungiftedStroke = instanceNew("UIStroke")
		ungiftedStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		ungiftedStroke.Color = gold
		ungiftedStroke.Transparency = 0.55
		ungiftedStroke.Thickness = 1
		ungiftedStroke.Parent = ungiftedBtn
		local ungiftedBadge = instanceNew("TextLabel")
		ungiftedBadge.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
		ungiftedBadge.BackgroundTransparency = 0.1
		ungiftedBadge.BorderSizePixel = 0
		ungiftedBadge.Size = UDim2.fromOffset(22, 11)
		ungiftedBadge.Position = UDim2.new(1, - 18, 0, - 4)
		ungiftedBadge.Font = Enum.Font.GothamBold
		ungiftedBadge.TextSize = 8
		ungiftedBadge.TextColor3 = gold
		ungiftedBadge.Text = "0"
		ungiftedBadge.ZIndex = 8
		ungiftedBadge.Parent = ungiftedBtn
		local _ubc = instanceNew("UICorner") _ubc.CornerRadius = UDim.new(0, 3) _ubc.Parent = ungiftedBadge
		local function scroll(folder, height)
			local frame = instanceNew("ScrollingFrame")
			frame.BackgroundTransparency = 1
			frame.BorderSizePixel = 0
			frame.Size = UDim2.new(1, - 5, 0, height)
			frame.ScrollBarThickness = 4
			frame.ScrollBarImageColor3 = muted
			frame.ScrollingDirection = Enum.ScrollingDirection.Y
			frame.Parent = folder.Box
			return frame
		end
		local function caption(parent, text, x, width, center)
			local label = t7.label:Clone()
			label.Text = tostring(text)
			label.TextSize = 12
			label.TextColor3 = Color3.fromRGB(248, 250, 255)
			label.TextTruncate = Enum.TextTruncate.AtEnd
			label.Position = UDim2.new(x < 0 and 1 or 0, x, 0, 0)
			label.Size = UDim2.new(width < 0 and 1 or 0, width, 1, 0)
			if center then label.TextXAlignment = Enum.TextXAlignment.Center end
			label.Parent = parent
			return label
		end
		local function row(parent, y, height, button)
			local line = button and t7.button:Clone() or instanceNew("Frame")
			if button then line.Text = ""end
			line.BackgroundColor3 = color35
			line.BackgroundTransparency = 1
			line.BorderSizePixel = 0
			line.Size = UDim2.new(1, - 10, 0, height)
			line.Position = UDim2.fromOffset(2, y)
			line.Parent = parent
			return line
		end
		local details = scroll(list, 412)
		local summary = instanceNew("Frame")
		summary.Visible = false
		t5.ToggleFolder(viewer, true)
		-- Hive Abilities UI hidden
		local slots, bees, totals, tokenMap = {}, {}, {}, {}
		local selected, selectedAbility
		local selectedSlotId, mutScope, selectedMutFilter = nil, "type", nil
		local starMode, mutSelectMode, starBusy = false, false, false
		local stockStar, stockNeon, stockBitter = 0, 0, 0
		local lastListW = 0
		local _hiveDockApi = {}
		local _onHiveRefresh
		local last
		local renderMutCombo
		local function _countUngiftedSlots()
			local n = 0
			for _, sl in ipairs(slots) do
				if sl.name and not sl.gifted then n += 1 end
			end
			return n
		end
		local function updateStockBadges(player)
			local eggs = player and player.Eggs
			if type(eggs) == "table" then
				stockStar = math.floor(tonumber(eggs.StarTreat) or 0)
				stockNeon = math.floor(tonumber(eggs.Neonberry) or 0)
				stockBitter = math.floor(tonumber(eggs.Bitterberry) or 0)
			end
			local ugCnt = _countUngiftedSlots()
			ungiftedBadge.Text = tostring(ugCnt)
			ungiftedBadge.TextColor3 = ugCnt > 0 and gold or Color3.fromRGB(130, 224, 166)
			if _hiveDockApi.onStockUpdated then
				pcall(_hiveDockApi.onStockUpdated, stockNeon, stockBitter)
			end
		end
		local function updateDockVisuals()
			ungiftedStroke.Thickness = starMode and 2 or 1
			ungiftedStroke.Transparency = starMode and 0 or 0.55
			ungiftedBtn.BackgroundColor3 = starMode and Color3.fromRGB(64, 52, 22) or Color3.fromRGB(28, 31, 42)
			local ugCnt = _countUngiftedSlots()
			ungiftedBadge.Text = tostring(ugCnt)
			ungiftedBadge.TextColor3 = ugCnt > 0 and gold or Color3.fromRGB(130, 224, 166)
			if _hiveDockApi.onDockVisuals then
				pcall(_hiveDockApi.onDockVisuals)
			end
		end
		local function cellHasGoal(slot)
			local goals = _hiveDockApi.mutGoals
			if not goals or not slot.name then return false end
			local g = goals[slot.id]
			return g ~= nil and g.name == slot.name and type(g.allowed) == "table" and next(g.allowed) ~= nil
		end
		local function cellMatchesAbility(slot, tokenName)
			if not slot.name or not tokenName then return false end
			local bee = bees[slot.name]
			if not bee or not bee.tokens then return false end
			local info = bee.tokens[tokenName]
			if not info and (tokenName == "Red Bomb" or tokenName == "Blue Bomb" or tokenName == "Buzz Bomb") then
				info = bee.tokens[tokenName .. "+"]
			end
			if not info then return false end
			if info.special and not slot.gifted then return false end
			return true
		end
		local function setPanelsColor(panels, col, trans)
			if not panels then return end
			for _, p in ipairs(panels) do
				p.BackgroundColor3 = col
				if trans ~= nil then p.BackgroundTransparency = trans end
			end
		end
		local function applyHighlights()
			local mutSelId = _hiveDockApi.getSelected and _hiveDockApi.getSelected() or nil
			local grayOuter = Color3.fromRGB(34, 37, 44)
			local grayFill = Color3.fromRGB(62, 66, 76)
			local grayFace = Color3.fromRGB(148, 152, 164)
			local greenActive = Color3.fromRGB(64, 255, 134)
			local greenGlow = Color3.fromRGB(40, 255, 120)
			local greenGoal = Color3.fromRGB(42, 214, 114)
			local amberMiss = Color3.fromRGB(255, 184, 62)
			local mutComb = nil
			if mutSelectMode and _hiveDockApi.beeMatchesMutGoal then
				local okC, hc = pcall(u60, ClientStatCache.Get, nil, "Honeycomb")
				if okC and type(hc) == "table" then mutComb = hc end
			end
			for _, slot in ipairs(slots) do
				local occupied = slot.name ~= nil
				local ringCol, glowCol, glowTrans = nil, nil, 0.52
				local dim, hardGray = false, false
				local sc, zIdx = 1, 1
				if occupied then
					if mutSelectMode then
						if mutSelId and slot.id == mutSelId then
							ringCol = greenActive
							glowCol = greenGlow
							glowTrans = 0.44
							sc = 0.93
							zIdx = 5
						elseif cellHasGoal(slot) then
							local isHit = false
							if mutComb and _hiveDockApi.mutGoals and _hiveDockApi.beeMatchesMutGoal then
								local sx, sy = slot.id:match("^(x%d+)(y%d+)$")
								local bData = sx and sy and (mutComb[sx] or {})[sy]
								if bData then
									isHit = _hiveDockApi.beeMatchesMutGoal(bData, _hiveDockApi.mutGoals[slot.id])
								end
							end
							ringCol = isHit and greenGoal or amberMiss
							glowCol = isHit and greenGoal or amberMiss
							glowTrans = isHit and 0.68 or 0.56
							sc = 0.91
							zIdx = isHit and 3 or 4
						else
							hardGray = true
							sc = 0.98
							zIdx = 1
						end
					elseif starMode then
						if not slot.gifted then
							ringCol = gold
							glowCol = gold
							glowTrans = 0.68
							sc = 0.88
							zIdx = 3
						else
							dim = true
						end
					elseif selectedAbility then
						if cellMatchesAbility(slot, selectedAbility) then
							ringCol = accent
							glowCol = accent
							glowTrans = 0.68
							sc = 0.87
							zIdx = 3
						else
							dim = true
						end
					elseif selected then
						if slot.name == selected then
							local isExact =(selectedSlotId and slot.id == selectedSlotId)
							local matchesMut =(not selectedMutFilter) or (slot.mutSig or "") == selectedMutFilter
							if mutScope == "one" then
								if isExact then
									ringCol = accent
									glowCol = accent
									glowTrans = 0.52
									sc = 0.91
									zIdx = 4
								else
									ringCol = Color3.fromRGB(54, 118, 138)
									sc = 0.94
									zIdx = 2
								end
							else
								if matchesMut then
									ringCol = accent
									glowCol = accent
									glowTrans = selectedMutFilter and 0.5 or 0.68
									sc = isExact and 0.91 or 0.87
									zIdx = isExact and 4 or 3
								else
									dim = true
								end
							end
						else
							dim = true
						end
					elseif _hiveDockApi.compHighlight and _hiveDockApi.compHighlight[slot.id] then
						local ch = _hiveDockApi.compHighlight[slot.id]
						if ch == "replace" then
							ringCol = Color3.fromRGB(255, 92, 92)
							glowCol = Color3.fromRGB(255, 76, 76)
							glowTrans = 0.48
							sc = 0.90
							zIdx = 4
						elseif ch == "gift" then
							ringCol = gold
							glowCol = gold
							glowTrans = 0.50
							sc = 0.90
							zIdx = 4
						else
							ringCol = greenGoal
							glowCol = greenGoal
							glowTrans = 0.65
							sc = 0.90
							zIdx = 3
						end
					elseif _hiveDockApi.compHighlight then
						dim = true
					elseif cellHasGoal(slot) then
						ringCol = greenGoal
						sc = 0.9
						zIdx = 2
					end
				elseif _hiveDockApi.compHighlight and _hiveDockApi.compHighlight[slot.id] == "fill" then
					ringCol = accent
					glowCol = accent
					glowTrans = 0.45
					sc = 0.92
					zIdx = 4
				end
				if slot.glow then
					slot.glow.Visible = glowCol ~= nil
					if glowCol then setPanelsColor(slot.glowPanels, glowCol, glowTrans) end
				end
				slot.ring.Visible = ringCol ~= nil
				if ringCol then setPanelsColor(slot.ringPanels, ringCol) end
				slot.tile.ZIndex = zIdx
				slot.scale.Scale = sc
				if slot.baseFill then
					if hardGray then
						setPanelsColor(slot.panels, grayFill)
					else
						setPanelsColor(slot.panels, dim and slot.baseFill:Lerp(dimTarget, 0.62) or slot.baseFill)
					end
				end
				if slot.baseOuter then
					if hardGray then
						setPanelsColor(slot.outerPanels, grayOuter)
					else
						setPanelsColor(slot.outerPanels, dim and slot.baseOuter:Lerp(dimTarget, 0.62) or slot.baseOuter)
					end
				end
				if slot.innerFillPanels and slot.baseInnerFill then
					if hardGray then
						setPanelsColor(slot.innerFillPanels, grayFill)
					else
						setPanelsColor(slot.innerFillPanels, dim and slot.baseInnerFill:Lerp(dimTarget, 0.62) or slot.baseInnerFill)
					end
				end
				if slot.face then
					if hardGray then
						slot.face.ImageColor3 = grayFace
						slot.face.ImageTransparency = 0.5
					else
						if slot.origFaceColor then slot.face.ImageColor3 = slot.origFaceColor end
						slot.face.ImageTransparency = dim and 0.66 or 0
					end
				end
			end
		end
		local function _findShopPos(patterns)
			for _, containerName in ipairs({"Shops", "Toys"}) do
				local folder = workspace:FindFirstChild(containerName)
				if folder then
					for _, child in ipairs(folder:GetChildren()) do
						local low = string.lower(child.Name)
						local match = true
						for _, pat in ipairs(patterns) do
							if not string.find(low, pat, 1, true) then match = false break end
						end
						if match then
							local p = child:IsA("BasePart") and child.Position
							or (child:IsA("Model") and (child:FindFirstChild("Platform") and child.Platform.Position or child:GetPivot().Position))
							if p then return p end
						end
					end
				end
			end
			return nil
		end
		local _dockFlightState = {}
		local function _flyToPos(pos, label, statusCb)
			local function _getRootHum()
				local ch0 = LocalPlayer and LocalPlayer.Character
				return ch0, ch0 and ch0:FindFirstChild("HumanoidRootPart"), ch0 and ch0:FindFirstChildOfClass("Humanoid")
			end
			local _, root = _getRootHum()
			if not root then return false, math.huge end
			local dist =(root.Position - pos).Magnitude
			if dist <= 16 then return true, dist end
			if statusCb then statusCb(string.format("Going to %s (%.0fm)...", label or "target", dist)) end
			if v133 then
				local okV, resV = pcall(v133, {cancelled = false}, pos, label)
				_, root = _getRootHum()
				dist = root and (root.Position - pos).Magnitude or math.huge
				if (okV and resV == true) or dist <= 24 then return true, dist end
			end
			local ch, rt, hum = _getRootHum()
			if ch and rt and hum and hum.Health > 0 then
				if statusCb then statusCb(string.format("Walking to %s (%.0fm)...", label or "target", (rt.Position - pos).Magnitude)) end
				local wStart = os.clock()
				local lastPos = rt.Position
				local stuckAt = os.clock()
				while os.clock()- wStart < 12 and hum.Health > 0 and rt.Parent == ch do
					dist =(rt.Position - pos).Magnitude
					if dist <= 18 then return true, dist end
					hum:MoveTo(pos)
					if (rt.Position - lastPos).Magnitude < 0.8 then
						if os.clock()- stuckAt > 0.6 then
							hum.Jump = true
							stuckAt = os.clock()
						end
					else
						lastPos = rt.Position
						stuckAt = os.clock()
					end
					task.wait(0.2)
				end
			end
			_, root = _getRootHum()
			dist = root and (root.Position - pos).Magnitude or math.huge
			return dist <= 28, dist
		end
		local _dockBuyBusy = false
		local function _getTicketShopPos()
			return _findShopPos({"ticket", "shop"})
			or _findShopPos({"ticket", "dispenser"})
			or _findShopPos({"ticket", "tent"})
			or _findShopPos({"ticket"})
			or (t27 and t27.EventShop)
		end
		ungiftedBtn.Activated:Connect(function()
			starMode = not starMode
			if starMode then
				if mutSelectMode then
					mutSelectMode = false
					if _hiveDockApi.onSelectModeChanged then pcall(_hiveDockApi.onSelectModeChanged) end
				end
				selected, selectedAbility, selectedSlotId, selectedMutFilter = nil, nil, nil, nil
				if _hiveDockApi.clearCompHighlight then pcall(_hiveDockApi.clearCompHighlight) end
				local ugCnt = _countUngiftedSlots()
				status.Text = string.format("Showing ungifted bees (%d)", ugCnt)
			else
				status.Text = "Show Ungifted off"
			end
			updateDockVisuals()
			if renderMutCombo then renderMutCombo() end
			applyHighlights()
		end)
		local _hiveBoostOnly = {
			["Blue Boost"] = true,
			["Red Boost"] = true,
			["White Boost"] = true,
			["Focus"] = true,
			["Melody"] = true,
			["Baby Love"] = true,
			["Surprise Party"] = true,
			["Haste"] = true,
			["Haste+"] = true,
			["Bear Morph"] = true,
			["Inspire"] = true,
			["Festive Blessing"] = true,
			["Festive Gift"] = true,
			["Rage"] = true,
			["Flame Fuel"] = true,
			["Pollen Mark"] = true,
			["Pollen Mark+"] = true,
			["Honey Mark"] = true,
			["Mark Surge"] = true,
			["Target Practice"] = true,
		}
		local abilityTokenTheme = {
			["Blue Boost"] = Color3.fromRGB(72, 168, 255),
			["Red Boost"] = Color3.fromRGB(255, 86, 86),
			["White Boost"] = Color3.fromRGB(230, 238, 255),
			Focus = Color3.fromRGB(228, 236, 255),
			Melody = Color3.fromRGB(72, 240, 200),
			["Baby Love"] = Color3.fromRGB(255, 134, 194),
			["Surprise Party"] = Color3.fromRGB(255, 212, 68),
			Haste = Color3.fromRGB(190, 206, 234),
			["Haste+"] = Color3.fromRGB(214, 232, 255),
			["Bear Morph"] = Color3.fromRGB(218, 152, 84),
			Inspire = Color3.fromRGB(255, 224, 98),
			["Festive Blessing"] = Color3.fromRGB(255, 102, 118),
			["Festive Gift"] = Color3.fromRGB(255, 108, 108),
			Rage = Color3.fromRGB(255, 106, 68),
			["Flame Fuel"] = Color3.fromRGB(255, 146, 56),
			["Pollen Mark"] = Color3.fromRGB(108, 232, 128),
			["Pollen Mark+"] = Color3.fromRGB(122, 250, 156),
			["Honey Mark"] = Color3.fromRGB(255, 198, 56),
			["Mark Surge"] = Color3.fromRGB(98, 248, 212),
			["Target Practice"] = Color3.fromRGB(255, 92, 92),
		}
		local function drawList()
			details:ClearAllChildren()
			applyHighlights()
			local names = {}
			for _, k in ipairs(sorted(tokenMap)) do
				if _hiveBoostOnly[k] or _hiveBoostOnly[k:gsub("%+$", "")] then
					table.insert(names, k)
				end
			end
			table.sort(names, function(a, b)
				local ta, tb = tokenMap[a], tokenMap[b]
				if ta.total ~= tb.total then return ta.total > tb.total end
				return a < b
			end)
			if#names == 0 then
				caption(row(details, 4, 24), "No boost abilities detected", 8, - 16).TextColor3 = muted
				details.CanvasSize = UDim2.new()
				return
			end
			local cols = 2
			local gap = 6
			local rawW = details.AbsoluteSize.X
			if rawW < 100 then rawW = 286 end
			lastListW = rawW
			local usableW = math.max(200, rawW - 10)
			local colW = math.floor((usableW - gap *(cols - 1)) / cols)
			local perRow = math.max(3, math.floor((colW - 12) / 21))
			local y = 3
			for i = 1, #names, cols do
				local rowCount = math.min(cols, #names - i + 1)
				local rowH = 78
				local metas = {}
				for c = 0, rowCount - 1 do
					local entry = tokenMap[names[i + c] ]
					local headRows = math.max(1, math.ceil(#entry.bees / perRow))
					local h = 60 + headRows * 21 + 7
					if h > rowH then rowH = h end
					metas[c + 1] = {name = names[i + c], entry = entry, col = c}
				end
				for _, meta in ipairs(metas) do
					local tokenName = meta.name
					local entry = meta.entry
					local isSel = selectedAbility == tokenName
					local baseName = tokenName:gsub("%+$", "")
					local tCol = abilityTokenTheme[tokenName] or abilityTokenTheme[baseName] or abilityBadgeColors[tokenName] or Color3.fromRGB(130, 152, 198)
					local card = t7.button:Clone()
					card.Text = ""
					card.BorderSizePixel = 0
					card.Position = UDim2.fromOffset(2 + meta.col *(colW + gap), y)
					card.Size = UDim2.fromOffset(colW, rowH)
					card.ClipsDescendants = true
					card.BackgroundColor3 = isSel and tCol:Lerp(Color3.fromRGB(18, 28, 40), 0.72)
						or (entry.specialOnly and Color3.fromRGB(30, 26, 18) or Color3.fromRGB(27, 27, 29))
					card.BackgroundTransparency = isSel and 0.04 or 0.08
					card.Parent = details
					local cc = instanceNew("UICorner")
					cc.CornerRadius = UDim.new(0, 8)
					cc.Parent = card
					local cst = instanceNew("UIStroke")
					cst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					cst.Color = isSel and accent or (entry.specialOnly and gold or tCol)
					cst.Transparency = isSel and 0.04 or (entry.specialOnly and 0.25 or 0.68)
					cst.Thickness = isSel and 1.6 or 1.1
					cst.Parent = card
					local topBar = instanceNew("Frame")
					topBar.BorderSizePixel = 0
					topBar.Size = UDim2.new(1, -16, 0, 2)
					topBar.Position = UDim2.fromOffset(8, 0)
					topBar.BackgroundColor3 = entry.specialOnly and gold or tCol
					topBar.BackgroundTransparency = isSel and 0.05 or 0.42
					topBar.Parent = card
					local tbCorner = instanceNew("UICorner")
					tbCorner.CornerRadius = UDim.new(1, 0)
					tbCorner.Parent = topBar
					local iconRing = instanceNew("Frame")
					iconRing.BackgroundColor3 = abilityDarkIcons[tokenName] or tCol:Lerp(Color3.fromRGB(10, 12, 18), 0.76)
					iconRing.BorderSizePixel = 0
					iconRing.Size = UDim2.fromOffset(32, 32)
					iconRing.Position = UDim2.fromOffset(7, 6)
					iconRing.Parent = card
					local ibc = instanceNew("UICorner")
					ibc.CornerRadius = UDim.new(1, 0)
					ibc.Parent = iconRing
					local irs = instanceNew("UIStroke")
					irs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					irs.Color = entry.specialOnly and gold or tCol
					irs.Transparency = 0.14
					irs.Thickness = 1.6
					irs.Parent = iconRing
					local tex, tint = resolveAbilityIcon(tokenName)
					if tex then
						local isLightBg = (baseName == "Focus")
						local img = instanceNew("ImageLabel")
						img.BackgroundColor3 = isLightBg and Color3.fromRGB(238, 242, 250) or Color3.fromRGB(12, 14, 20)
						img.BackgroundTransparency = isLightBg and 0.05 or 0.25
						img.BorderSizePixel = 0
						img.Size = UDim2.new(1, -6, 1, -6)
						img.Position = UDim2.fromOffset(3, 3)
						img.Image = tex
						img.ScaleType = Enum.ScaleType.Fit
						if tint then img.ImageColor3 = tint end
						img.Parent = iconRing
						local icClip = instanceNew("UICorner")
						icClip.CornerRadius = UDim.new(1, 0)
						icClip.Parent = img
						if tokenName:sub( - 1) == "+" or entry.hasPlus then
							local pLbl = instanceNew("TextLabel")
							pLbl.BackgroundColor3 = Color3.fromRGB(24, 20, 10)
							pLbl.BorderSizePixel = 0
							pLbl.Size = UDim2.fromOffset(11, 11)
							pLbl.Position = UDim2.new(1, - 10, 0, - 2)
							pLbl.Font = Enum.Font.GothamBold
							pLbl.TextSize = 9
							pLbl.TextColor3 = gold
							pLbl.Text = "+"
							pLbl.ZIndex = 3
							pLbl.Parent = iconRing
							local pc = instanceNew("UICorner")
							pc.CornerRadius = UDim.new(1, 0)
							pc.Parent = pLbl
							local ps = instanceNew("UIStroke")
							ps.Color = gold
							ps.Thickness = 1
							ps.Parent = pLbl
						end
					else
						local monoCol = abilityBadgeColors[tokenName] or tCol
						local mLbl = instanceNew("TextLabel")
						mLbl.BackgroundTransparency = 1
						mLbl.Size = UDim2.fromScale(1, 1)
						mLbl.Font = Enum.Font.GothamBold
						mLbl.TextSize = 10
						mLbl.TextColor3 = monoCol
						mLbl.Text = tokenMonogram(tokenName)
						mLbl.Parent = iconRing
					end
					local cntPill = instanceNew("TextLabel")
					cntPill.BackgroundColor3 = entry.specialOnly and Color3.fromRGB(40, 32, 12) or tCol:Lerp(Color3.fromRGB(12, 15, 22), 0.84)
					cntPill.BorderSizePixel = 0
					cntPill.Size = UDim2.fromOffset(30, 18)
					cntPill.Position = UDim2.new(1, - 37, 0, 11)
					cntPill.Font = Enum.Font.GothamBold
					cntPill.TextSize = 10
					cntPill.TextColor3 = entry.specialOnly and gold or Color3.fromRGB(224, 234, 250)
					cntPill.Text = "×" .. tostring(entry.total)
					cntPill.Parent = card
					local cpc = instanceNew("UICorner")
					cpc.CornerRadius = UDim.new(0, 5)
					cpc.Parent = cntPill
					local cpst = instanceNew("UIStroke")
					cpst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					cpst.Color = entry.specialOnly and gold or Color3.fromRGB(62, 68, 86)
					cpst.Transparency = entry.specialOnly and 0.3 or 0.45
					cpst.Parent = cntPill
					local title = instanceNew("TextLabel")
					title.BackgroundTransparency = 1
					title.Position = UDim2.fromOffset(7, 40)
					title.Size = UDim2.new(1, - 14, 0, 15)
					title.Font = Enum.Font.GothamBold
					title.TextSize = 11
					title.TextXAlignment = Enum.TextXAlignment.Left
					title.TextTruncate = Enum.TextTruncate.AtEnd
					title.TextColor3 = entry.specialOnly and gold or Color3.fromRGB(246, 249, 255)
					title.Text =(entry.specialOnly and "★ " or "") .. tokenName
					title.Parent = card
					local headsWrap = instanceNew("Frame")
					headsWrap.BackgroundTransparency = 1
					headsWrap.Position = UDim2.fromOffset(7, 58)
					headsWrap.Size = UDim2.new(1, - 14, 0, rowH - 63)
					headsWrap.Parent = card
					for hi, hb in ipairs(entry.bees) do
						local hDef = t11.BeeTypes[hb.name]
						local colIdx =(hi - 1) % perRow
						local rowIdx = math.floor((hi - 1) / perRow)
						local chip = instanceNew("Frame")
						chip.BackgroundColor3 = hDef and boostRarityColor(hDef.RarityColor3) or Color3.fromRGB(58, 62, 74)
						chip.BorderSizePixel = 0
						chip.Size = UDim2.fromOffset(18, 18)
						chip.Position = UDim2.fromOffset(colIdx * 21, rowIdx * 21)
						chip.Parent = headsWrap
						local hc = instanceNew("UICorner")
						hc.CornerRadius = UDim.new(1, 0)
						hc.Parent = chip
						local hst = instanceNew("UIStroke")
						hst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						hst.Color = hb.special and gold or Color3.fromRGB(14, 16, 22)
						hst.Thickness = hb.special and 1.5 or 1
						hst.Parent = chip
						if hDef and hDef.FaceOutline then
							local hFace = instanceNew("ImageLabel")
							hFace.BackgroundTransparency = 1
							hFace.Size = UDim2.fromOffset(14, 14)
							hFace.Position = UDim2.fromOffset(2, 2)
							hFace.Image = hDef.FaceOutline
							hFace.ScaleType = Enum.ScaleType.Fit
							if not hDef.PrecoloredFace then
								hFace.ImageColor3 = hDef.ColorType == "Red" and Color3.fromRGB(220, 42, 42)
								or hDef.ColorType == "Blue" and Color3.fromRGB(40, 115, 225)
								or Color3.fromRGB(27, 27, 29)
							end
							hFace.Parent = chip
						end
						if hb.count > 1 then
							local cPip = instanceNew("TextLabel")
							cPip.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
							cPip.BackgroundTransparency = 0.08
							cPip.BorderSizePixel = 0
							cPip.Size = UDim2.fromOffset(11, 9)
							cPip.Position = UDim2.new(1, - 8, 1, - 7)
							cPip.Font = Enum.Font.GothamBold
							cPip.TextSize = 7
							cPip.TextColor3 = hb.special and gold or Color3.fromRGB(240, 246, 255)
							cPip.Text = tostring(hb.count)
							cPip.Parent = chip
							local pic = instanceNew("UICorner")
							pic.CornerRadius = UDim.new(0, 3)
							pic.Parent = cPip
						end
					end
					card.Activated:Connect(function()
						starMode = false
						if mutSelectMode then
							mutSelectMode = false
							if _hiveDockApi.onSelectModeChanged then pcall(_hiveDockApi.onSelectModeChanged) end
						end
						if _hiveDockApi.clearCompHighlight then pcall(_hiveDockApi.clearCompHighlight) end
						if selectedAbility == tokenName then
							selectedAbility = nil
						else
							selectedAbility = tokenName
							selected, selectedSlotId, selectedMutFilter = nil, nil, nil
						end
						updateDockVisuals()
						if renderMutCombo then renderMutCombo() end
						drawList()
						if selectedAbility then
							if not viewer.Open then t5.ToggleFolder(viewer, true) end
							local srcParts = {}
							for _, hb in ipairs(entry.bees) do
								table.insert(srcParts, (hb.special and "★" or "") .. hb.name .. " ×" .. hb.count)
							end
							status.Text = string.format("%s • ×%d (%s)", tokenName, entry.total, table.concat(srcParts, ", "))
						else
							status.Text = "Filter cleared"
						end
					end)
				end
				y += rowH + gap
			end
			details.CanvasSize = UDim2.fromOffset(0, y + 2)
		end
		details:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			local nw = details.AbsoluteSize.X
			if nw >= 100 and math.abs(nw - lastListW) >= 8 and next(tokenMap) ~= nil then
				pcall(drawList)
			end
		end)
		local function hex(parent, radius, color)
			local panels = {}
			for angle = 0, 120, 60 do
				local panel = instanceNew("Frame")
				panel.AnchorPoint = Vector2.new(0.5, 0.5)
				panel.Position = UDim2.fromScale(0.5, 0.5)
				panel.Size = UDim2.fromOffset(radius, math.sqrt(3) * radius)
				panel.Rotation = angle
				panel.BackgroundColor3 = color
				panel.BorderSizePixel = 0
				panel.Parent = parent
				table.insert(panels, panel)
			end
			return panels
		end
		local function buildBoard()
			local centerOffset = - 28
			for x = 1, 5 do
				for y = 1, 10 do
					local tile = instanceNew("Frame")
					tile.BackgroundTransparency = 1
					tile.Size = UDim2.fromOffset(37, 32)
					tile.Position = UDim2.new(0.5, (x - 3) * 30 - 18.5 + centerOffset, 0, 14 +(10 - y) * 34 +(x % 2) * 17)
					local glow = instanceNew("Frame")
					glow.BackgroundTransparency = 1
					glow.Size = UDim2.fromScale(1, 1)
					glow.Visible = false
					local glowPanels = hex(glow, 23.0, Color3.fromRGB(40, 255, 120))
					for _, gp in ipairs(glowPanels) do gp.BackgroundTransparency = 0.52 end
					glow.Parent = tile
					local ring = instanceNew("Frame")
					ring.BackgroundTransparency = 1
					ring.Size = UDim2.fromScale(1, 1)
					ring.Visible = false
					local ringPanels = hex(ring, 20.6, accent)
					ring.Parent = tile
					local inner = instanceNew("Frame")
					inner.AnchorPoint = Vector2.new(0.5, 0.5)
					inner.Position = UDim2.fromScale(0.5, 0.5)
					inner.Size = UDim2.fromOffset(37, 32)
					inner.BackgroundTransparency = 1
					inner.Parent = tile
					local scale = instanceNew("UIScale")
					scale.Parent = inner
					local outerPanels = hex(inner, 18.8, emptyOuter)
					local panels = hex(inner, 17.2, emptyFill)
					local slot = {
						outerPanels = outerPanels,
						panels = panels,
						ringPanels = ringPanels,
						glowPanels = glowPanels,
						tile = tile,
						inner = inner,
						ring = ring,
						glow = glow,
						scale = scale,
						id = "x" .. x .. "y" .. y,
						cx = x,
						cy = y,
					}
					slots[(x - 1) * 10 + y] = slot
					tile.Parent = board
				end
			end
		end
		local refresh
		local function paint(slot, cell)
			local name = cell and cell.name
			local star = cell and cell.gifted
			local lvl = cell and cell.level
			local hasMut = cell and cell.hasMut
			local mutSig = cell and cell.mutSig or ""
			if slot.name == name and slot.gifted == star and slot.lvl == lvl and slot.mutSig == mutSig then
				slot.cell = cell
				return
			end
			if slot.content then
				slot.content:Destroy()
				slot.content, slot.face, slot.innerFillPanels, slot.baseInnerFill = nil, nil, nil, nil
			end
			local def = name and t11.BeeTypes[name]
			local fill = def and boostRarityColor(def.RarityColor3) or emptyFill
			local outerCol = def and (star and gold or Color3.fromRGB(10, 11, 16)) or emptyOuter
			slot.baseOuter = outerCol
			slot.baseFill = def and (star and Color3.fromRGB(28, 22, 8) or fill) or emptyFill
			setPanelsColor(slot.outerPanels, outerCol)
			setPanelsColor(slot.panels, slot.baseFill)
			if def then
				local content = instanceNew("Frame")
				content.BackgroundTransparency = 1
				content.Size = UDim2.fromScale(1, 1)
				if star then
					slot.innerFillPanels = hex(content, 15.2, fill)
					slot.baseInnerFill = fill
				end
				local face = instanceNew("ImageButton")
				face.Size = UDim2.fromOffset(24, 24)
				face.Position = UDim2.fromOffset(6, 4)
				face.BackgroundTransparency = 1
				face.Image = def.FaceOutline or ""
				if not def.PrecoloredFace then
					face.ImageColor3 = def.ColorType == "Red" and Color3.fromRGB(220, 42, 42)
					or def.ColorType == "Blue" and Color3.fromRGB(40, 115, 225)
					or Color3.fromRGB(27, 27, 29)
				end
				slot.origFaceColor = face.ImageColor3
				face.Parent = content
				if star then
					local stPip = instanceNew("TextLabel")
					stPip.BackgroundTransparency = 1
					stPip.Size = UDim2.fromOffset(10, 10)
					stPip.Position = UDim2.new(1, - 11, 0, 1)
					stPip.Font = Enum.Font.GothamBold
					stPip.TextSize = 9
					stPip.TextColor3 = gold
					stPip.TextStrokeColor3 = Color3.fromRGB(18, 14, 4)
					stPip.TextStrokeTransparency = 0.1
					stPip.Text = "★"
					stPip.Parent = content
				end
				if hasMut then
					local mDot = instanceNew("Frame")
					mDot.Size = UDim2.fromOffset(6, 6)
					mDot.Position = UDim2.fromOffset(5, 3)
					mDot.BackgroundColor3 = Color3.fromRGB(110, 238, 255)
					mDot.BorderSizePixel = 0
					mDot.Parent = content
					local mdc = instanceNew("UICorner")
					mdc.CornerRadius = UDim.new(1, 0)
					mdc.Parent = mDot
					local mdst = instanceNew("UIStroke")
					mdst.Color = Color3.fromRGB(10, 14, 20)
					mdst.Thickness = 1
					mdst.Parent = mDot
				end
				if lvl and lvl > 0 then
					local lvlLbl = instanceNew("TextLabel")
					lvlLbl.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
					lvlLbl.BackgroundTransparency = 0.1
					lvlLbl.BorderSizePixel = 0
					lvlLbl.Size = UDim2.fromOffset(15, 11)
					lvlLbl.Position = UDim2.new(1, - 16, 1, - 12)
					lvlLbl.Font = Enum.Font.GothamBold
					lvlLbl.TextSize = 8
					lvlLbl.TextColor3 = Color3.fromRGB(248, 250, 255)
					lvlLbl.Text = tostring(lvl)
					lvlLbl.Parent = content
					local lvc = instanceNew("UICorner")
					lvc.CornerRadius = UDim.new(0, 3)
					lvc.Parent = lvlLbl
				end
				face.Activated:Connect(function()
					if mutSelectMode then
						if _hiveDockApi.onMutCellClick then
							_hiveDockApi.onMutCellClick(slot.id, cell)
						end
						applyHighlights()
						return
					end
					if starMode then
						starMode = false
						updateDockVisuals()
						applyHighlights()
					end
					selectedAbility = nil
					if _hiveDockApi.clearCompHighlight then pcall(_hiveDockApi.clearCompHighlight) end
					if selected == name and selectedSlotId == slot.id then
						selected, selectedSlotId, selectedMutFilter = nil, nil, nil
					else
						selected, selectedSlotId, selectedMutFilter = name, slot.id, nil
					end
					drawList()
					if renderMutCombo then renderMutCombo() end
					if selected then
						if mutScope == "one" then
							status.Text = string.format("%s (%d,%d) L%d%s", cell.name, cell.x, cell.y, cell.level, cell.gifted and " ★" or "")
						else
							local bInfo = bees[name]
							status.Text = string.format("%s • ×%d", cell.name, (bInfo and bInfo.count) or 1)
						end
					end
				end)
				slot.face = face
				content.Parent = slot.inner
				slot.content = content
			end
			slot.cell = cell
			slot.name, slot.gifted, slot.lvl, slot.mutSig = name, star, lvl, mutSig
		end
		refresh = function()
			local player = u60(ClientStatCache.Get)
			updateStockBadges(player)
			updateDockVisuals()
			local hive = player and player.Honeycomb
			if not hive then return false end
			local cells, signature, gifted, lvlSum = {}, {}, 0, 0
			local colorCounts = {Red = 0, Blue = 0, White = 0}
			for x = 1, 5 do
				local col = hive["x" .. x]
				for y = 1, 10 do
					local cell = col and col["y" .. y]
					if cell and cell.Type and t11.BeeTypes[cell.Type] then
						local def = t11.BeeTypes[cell.Type]
						local star = table.find(cell.Traits or {}, "Gifted") ~= nil
						if star then gifted += 1 end
						local level = tonumber(cell.Lvl) or 0
						local speed = beeSpeed(cell, level, player)
						local attack = beeAttack(cell, star, player)
						local hasMut = type(cell.Mutas) == "table" and next(cell.Mutas) ~= nil
						local mutSig = ""
						if hasMut then
							local mParts = {}
							for mk, mv in cell.Mutas do table.insert(mParts, mk .. "=" .. tostring(mv)) end
							table.sort(mParts)
							mutSig = table.concat(mParts, ",")
						end
						lvlSum += level
						local cType = def.ColorType == "None" and "White" or def.ColorType
						if colorCounts[cType] ~= nil then colorCounts[cType] += 1 end
						table.insert(cells, {name = cell.Type, gifted = star, x = x, y = y,
							level = level, speed = speed, attack = attack, mutas = cell.Mutas, hasMut = hasMut, mutSig = mutSig})
						table.insert(signature, table.concat({tostring(x), tostring(y), tostring(cell.Type), tostring(star), tostring(level), tostring(speed), tostring(attack), mutSig}, ":"))
					end
				end
			end
			local key = table.concat(signature, "|")
			if key == last then
				applyHighlights()
				return true
			end
			bees, totals, tokenMap = summarize(cells)
			if#slots == 0 then buildBoard() end
			local occupied = {}
			for _, cell in ipairs(cells) do occupied[(cell.x - 1) * 10 + cell.y] = cell end
			for index, slot in ipairs(slots) do paint(slot, occupied[index]) end
			if not bees[selected] then selected, selectedSlotId, selectedMutFilter = nil, nil, nil end
			if selectedAbility and not tokenMap[selectedAbility] then selectedAbility = nil end
			drawList()
			if renderMutCombo then renderMutCombo() end
			if not selected and not selectedAbility then
				local avgLvl = #cells > 0 and (lvlSum / #cells) or 0
				local domColor = "Mixed"
				if colorCounts.Red > colorCounts.Blue and colorCounts.Red > colorCounts.White then domColor = "Red"
				elseif colorCounts.Blue > colorCounts.Red and colorCounts.Blue > colorCounts.White then domColor = "Blue"
				elseif colorCounts.White > colorCounts.Red and colorCounts.White > colorCounts.Blue then domColor = "White"end
				status.Text = string.format("%d bees • ★%d • Avg L%.1f • %s", #cells, gifted, avgLvl, domColor)
			end
			last = key
			if _onHiveRefresh then pcall(_onHiveRefresh) end
			return true
		end
		do
			local _mutShortMap = {
				AbilityRate = "BAR",
				AttackAdd = "Atk",
				AttackMul = "Atk",
				ConvRateAdd = "Conv",
				ConvRateMul = "Conv",
				CriticalChance = "Crit",
				Energy = "Energy",
				GatherAdd = "Gather",
				GatherMul = "Gather",
				InstantConversion = "IC",
				Movespeed = "Move",
			}
			local _mutColorMap = {
				AbilityRate = Color3.fromRGB(76, 224, 255),
				AttackAdd = Color3.fromRGB(255, 96, 96),
				AttackMul = Color3.fromRGB(255, 96, 96),
				ConvRateAdd = Color3.fromRGB(255, 206, 78),
				ConvRateMul = Color3.fromRGB(255, 206, 78),
				CriticalChance = Color3.fromRGB(255, 132, 198),
				Energy = Color3.fromRGB(194, 134, 255),
				GatherAdd = Color3.fromRGB(98, 232, 132),
				GatherMul = Color3.fromRGB(98, 232, 132),
				InstantConversion = Color3.fromRGB(255, 158, 72),
				Movespeed = Color3.fromRGB(124, 246, 214),
			}
			local function _mutAccentColor(mk)
				local mt = t11 and t11.BeeMutationTypes and t11.BeeMutationTypes[mk]
				if mt and typeof(mt.Color) == "Color3" then return mt.Color end
				return _mutColorMap[mk] or Color3.fromRGB(142, 152, 170)
			end
			local function _fmtShortMut(mk, mv)
				local okD, desc = pcall(t11.BeeMutations, mk, mv)
				if okD and type(desc) == "string" then
					local num = desc:match("([%+%-]?%d+%.?%d*%%?)")
					local short = _mutShortMap[mk] or mk
					if num then return num .. " " .. short end
					return desc
				end
				return tostring(mv) .. " " ..(_mutShortMap[mk] or mk)
			end
			local function _buildMutLabel(cell)
				if not cell or not cell.hasMut or type(cell.mutas) ~= "table" then
					return "No mutation", Color3.fromRGB(118, 126, 142)
				end
				local keys = {}
				for mk in cell.mutas do table.insert(keys, mk) end
				table.sort(keys)
				local parts = {}
				for _, mk in ipairs(keys) do
					table.insert(parts, _fmtShortMut(mk, cell.mutas[mk]))
				end
				return table.concat(parts, " • "), _mutAccentColor(keys[1])
			end
			local mcPanel = instanceNew("Frame")
			mcPanel.Name = "MutComboPanel"
			mcPanel.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
			mcPanel.BackgroundTransparency = 0.08
			mcPanel.BorderSizePixel = 0
			mcPanel.Size = UDim2.fromOffset(122, 268)
			mcPanel.Position = UDim2.new(1, - 128, 0, 106)
			mcPanel.ZIndex = 6
			mcPanel.Visible = false
			mcPanel.Parent = board
			local mcc = instanceNew("UICorner")
			mcc.CornerRadius = UDim.new(0, 8)
			mcc.Parent = mcPanel
			local mcst = instanceNew("UIStroke")
			mcst.Color = Color3.fromRGB(58, 66, 88)
			mcst.Transparency = 0.3
			mcst.Thickness = 1
			mcst.Parent = mcPanel
			local mcTitle = instanceNew("TextLabel")
			mcTitle.BackgroundTransparency = 1
			mcTitle.Position = UDim2.fromOffset(7, 5)
			mcTitle.Size = UDim2.new(1, - 14, 0, 16)
			mcTitle.Font = Enum.Font.GothamBold
			mcTitle.TextSize = 10
			mcTitle.TextColor3 = accent
			mcTitle.TextXAlignment = Enum.TextXAlignment.Left
			mcTitle.TextTruncate = Enum.TextTruncate.AtEnd
			mcTitle.ZIndex = 7
			mcTitle.Parent = mcPanel
			local modeRow = instanceNew("Frame")
			modeRow.BackgroundTransparency = 1
			modeRow.Position = UDim2.fromOffset(6, 23)
			modeRow.Size = UDim2.new(1, - 12, 0, 20)
			modeRow.ZIndex = 7
			modeRow.Parent = mcPanel
			local function makeModeBtn(xScale, txt)
				local b = instanceNew("TextButton")
				b.BorderSizePixel = 0
				b.Size = UDim2.new(0.5, - 2, 1, 0)
				b.Position = UDim2.new(xScale, xScale > 0 and 2 or 0, 0, 0)
				b.Font = Enum.Font.GothamBold
				b.TextSize = 9
				b.Text = txt
				b.ZIndex = 8
				b.Parent = modeRow
				local bc = instanceNew("UICorner")
				bc.CornerRadius = UDim.new(0, 5)
				bc.Parent = b
				return b
			end
			local allBtn = makeModeBtn(0, "All")
			local oneBtn = makeModeBtn(0.5, "One")
			local mcList = instanceNew("ScrollingFrame")
			mcList.BackgroundTransparency = 1
			mcList.BorderSizePixel = 0
			mcList.Position = UDim2.fromOffset(5, 48)
			mcList.Size = UDim2.new(1, - 10, 1, - 53)
			mcList.ScrollBarThickness = 3
			mcList.ScrollBarImageColor3 = muted
			mcList.ScrollingDirection = Enum.ScrollingDirection.Y
			mcList.ZIndex = 7
			mcList.Parent = mcPanel
			local mcLayout = instanceNew("UIListLayout")
			mcLayout.Padding = UDim.new(0, 4)
			mcLayout.SortOrder = Enum.SortOrder.LayoutOrder
			mcLayout.Parent = mcList
			local function _paintModeBtns()
				local isAll = mutScope ~= "one"
				allBtn.BackgroundColor3 = isAll and Color3.fromRGB(28, 72, 92) or Color3.fromRGB(28, 31, 42)
				allBtn.TextColor3 = isAll and accent or Color3.fromRGB(168, 178, 196)
				oneBtn.BackgroundColor3 =(not isAll) and Color3.fromRGB(28, 72, 92) or Color3.fromRGB(28, 31, 42)
				oneBtn.TextColor3 =(not isAll) and accent or Color3.fromRGB(168, 178, 196)
			end
			renderMutCombo = function()
				for _, ch in ipairs(mcList:GetChildren()) do
					if not ch:IsA("UIListLayout") then ch:Destroy() end
				end
				if not selected or mutSelectMode or starMode then
					mcPanel.Visible = false
					return
				end
				local availW = math.floor(board.AbsoluteSize.X * 0.5 - 62)
				if availW < 84 then availW = 112 end
				local panelW = math.clamp(availW, 88, 134)
				mcPanel.Size = UDim2.fromOffset(panelW, 268)
				mcPanel.Position = UDim2.new(1, -(panelW + 6), 0, 106)
				mcPanel.Visible = true
				_paintModeBtns()
				local targetSlots = {}
				local chosenSlot = nil
				for _, slot in ipairs(slots) do
					if slot.name == selected and slot.cell then
						table.insert(targetSlots, slot)
						if slot.id == selectedSlotId then chosenSlot = slot end
					end
				end
				if not chosenSlot and #targetSlots > 0 then
					chosenSlot = targetSlots[1]
					selectedSlotId = chosenSlot.id
				end
				if mutScope == "one" and chosenSlot then
					local c = chosenSlot.cell
					mcTitle.Text = string.format("%s (%d,%d)", c.name, c.x, c.y)
					status.Text = string.format("%s (%d,%d) L%d%s", c.name, c.x, c.y, c.level, c.gifted and " ★" or "")
					targetSlots = {chosenSlot}
				else
					mcTitle.Text = string.format("%s ×%d", selected, #targetSlots)
					status.Text = string.format("%s • ×%d", selected, #targetSlots)
				end
				local _mutRank = {
					AbilityRate = 1,
					CriticalChance = 2,
					InstantConversion = 3,
					ConvRateMul = 4,
					ConvRateAdd = 5,
					AttackMul = 6,
					AttackAdd = 7,
					GatherMul = 8,
					GatherAdd = 9,
					Movespeed = 10,
					Energy = 11,
				}
				local function _getMutSortMeta(mutas)
					if type(mutas) ~= "table" then return 999, - math.huge, 0 end
					local bestRank, bestVal, mutCount = 999, - math.huge, 0
					for mk, mv in mutas do
						mutCount += 1
						local r = _mutRank[mk] or 99
						local v = tonumber(mv) or 0
						if r < bestRank or (r == bestRank and v > bestVal) then
							bestRank = r
							bestVal = v
						end
					end
					return bestRank, bestVal, mutCount
				end
				local groups, orderList = {}, {}
				for _, sl in ipairs(targetSlots) do
					local sig = sl.mutSig or ""
					local g = groups[sig]
					if not g then
						local lbl, col = _buildMutLabel(sl.cell)
						local rank, val, mCnt = _getMutSortMeta(sl.cell and sl.cell.hasMut and sl.cell.mutas or nil)
						g = {sig = sig, label = lbl, color = col, count = 0, coords = {}, rank = rank, val = val, mutCount = mCnt}
						groups[sig] = g
						table.insert(orderList, g)
					end
					g.count += 1
					table.insert(g.coords, string.format("%d,%d", sl.cell.x, sl.cell.y))
				end
				table.sort(orderList, function(a, b)
					local aHas = a.sig ~= ""
					local bHas = b.sig ~= ""
					if aHas ~= bHas then return aHas end
					if a.rank ~= b.rank then return a.rank < b.rank end
					if math.abs(a.val - b.val) > 1e-6 then return a.val > b.val end
					if a.mutCount ~= b.mutCount then return a.mutCount > b.mutCount end
					if a.count ~= b.count then return a.count > b.count end
					return a.label < b.label
				end)
				for idx, g in ipairs(orderList) do
					local activeFilter =(mutScope ~= "one") and (selectedMutFilter == g.sig)
					local chip = instanceNew("TextButton")
					chip.Text = ""
					chip.AutoButtonColor = false
					chip.BorderSizePixel = 0
					chip.LayoutOrder = idx
					chip.Size = UDim2.new(1, - 4, 0, mutScope == "one" and 34 or 32)
					chip.BackgroundColor3 = activeFilter and Color3.fromRGB(28, 48, 66) or Color3.fromRGB(26, 29, 39)
					chip.ZIndex = 8
					chip.Parent = mcList
					local chc = instanceNew("UICorner")
					chc.CornerRadius = UDim.new(0, 6)
					chc.Parent = chip
					local chst = instanceNew("UIStroke")
					chst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					chst.Color = activeFilter and g.color or Color3.fromRGB(48, 54, 72)
					chst.Thickness = activeFilter and 1.4 or 1
					chst.Transparency = activeFilter and 0.05 or 0.4
					chst.Parent = chip
					local bar = instanceNew("Frame")
					bar.BorderSizePixel = 0
					bar.BackgroundColor3 = g.color
					bar.Size = UDim2.fromOffset(0, 0)
					bar.Visible = false
					bar.ZIndex = 9
					bar.Parent = chip
					local barc = instanceNew("UICorner")
					barc.CornerRadius = UDim.new(1, 0)
					barc.Parent = bar
					local txt = instanceNew("TextLabel")
					txt.BackgroundTransparency = 1
					txt.Position = UDim2.fromOffset(8, 2)
					txt.Size = UDim2.new(1, - 33, 1, - 4)
					txt.Font = Enum.Font.GothamMedium
					txt.TextSize = 9
					txt.TextWrapped = true
					txt.TextXAlignment = Enum.TextXAlignment.Left
					txt.TextColor3 = g.sig ~= "" and Color3.fromRGB(240, 246, 255) or Color3.fromRGB(142, 150, 168)
					txt.Text = g.label
					txt.ZIndex = 9
					txt.Parent = chip
					local badge = instanceNew("TextLabel")
					badge.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
					badge.BorderSizePixel = 0
					badge.Size = UDim2.fromOffset(22, 15)
					badge.Position = UDim2.new(1, - 25, 0.5, - 7)
					badge.Font = Enum.Font.GothamBold
					badge.TextSize = 8
					badge.TextColor3 = g.sig ~= "" and g.color or Color3.fromRGB(148, 156, 174)
					badge.Text =(mutScope == "one") and g.coords[1] or ("×" .. tostring(g.count))
					badge.ZIndex = 9
					badge.Parent = chip
					local bdc = instanceNew("UICorner")
					bdc.CornerRadius = UDim.new(0, 4)
					bdc.Parent = badge
					if mutScope ~= "one" then
						chip.Activated:Connect(function()
							selectedMutFilter =(selectedMutFilter == g.sig) and nil or g.sig
							applyHighlights()
							renderMutCombo()
						end)
					end
				end
				mcList.CanvasSize = UDim2.fromOffset(0, mcLayout.AbsoluteContentSize.Y + 4)
			end
			allBtn.Activated:Connect(function()
				mutScope = "type"
				selectedMutFilter = nil
				applyHighlights()
				renderMutCombo()
			end)
			oneBtn.Activated:Connect(function()
				mutScope = "one"
				selectedMutFilter = nil
				applyHighlights()
				renderMutCombo()
			end)
			board:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				if selected and mcPanel.Visible then
					pcall(renderMutCombo)
				end
			end)
		end
		local _h16Ok, _h16Err = pcall(function()
			if type(t12.options) ~= "table" then t12.options = {} end
			if type(t12.options.massMutGoals16) ~= "table" then t12.options.massMutGoals16 = {} end
			if t12.options.sameBeeMut16 == nil then t12.options.sameBeeMut16 = false end
			if t12.options.berryLimit16 == nil then t12.options.berryLimit16 = 100 end
			if t12.options.lvlTarget16 == nil then t12.options.lvlTarget16 = math.clamp(tonumber(t12.hive and t12.hive.targetlvl) or 15, 2, 25) end
			if t12.options.lvlLimit16 == nil then t12.options.lvlLimit16 = 5 end
			if t12.options.buyLevel16 == nil then t12.options.buyLevel16 = false end
			if t12.options.autoLevel16 == nil then t12.options.autoLevel16 = false end
			local function _saveHiveCfg16()
				if u62 and type(writefile) == "function" then
					pcall(function()
						if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("atlas1") then
							makefolder("atlas1")
						end
						if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
					end)
				end
			end
			local function _approachHive16(isValid)
				local ch = LocalPlayer and LocalPlayer.Character
				local root = ch and ch:FindFirstChild("HumanoidRootPart")
				local sp = LocalPlayer and LocalPlayer:FindFirstChild("SpawnPos")
				if not root or not sp then return false end
				local hivePos = typeof(sp.Value) == "CFrame" and sp.Value.Position or sp.Value
				if (root.Position - hivePos).Magnitude <= 9 then return true end
				local moveCtx = {cancelled = false}
				if v132 then
					pcall(v132, moveCtx, hivePos, "Hive")
				end
				ch = LocalPlayer and LocalPlayer.Character
				root = ch and ch:FindFirstChild("HumanoidRootPart")
				return root ~= nil and (root.Position - hivePos).Magnitude <= 9
			end
			local function _isConvertingNow16()
				local okT, txt = pcall(function()
					local pg = LocalPlayer:FindFirstChild("PlayerGui")
					local ab = pg and pg:FindFirstChild("ScreenGui") and pg.ScreenGui:FindFirstChild("ActivateButton")
					if not ab then return ""end
					local tb = ab:FindFirstChild("TextBox") or ab:FindFirstChildWhichIsA("TextLabel")
					return (tb and tb.Text) or (ab:IsA("TextButton") and ab.Text) or ""
				end)
				return okT and type(txt) == "string" and string.find(txt, "Stop Making Honey", 1, true) ~= nil
			end
			local function _fmtNum16(n)
				n = tonumber(n) or 0
				local sign = n < 0 and "-" or ""
				n = math.abs(n)
				if n >= 1e18 then return sign .. string.format("%.2fQn", n / 1e18)
				elseif n >= 1e15 then return sign .. string.format("%.2fQd", n / 1e15)
				elseif n >= 1e12 then return sign .. string.format("%.2fT", n / 1e12)
				elseif n >= 1e9 then return sign .. string.format("%.2fB", n / 1e9)
				elseif n >= 1e6 then return sign .. string.format("%.2fM", n / 1e6)
				elseif n >= 1e3 then return sign .. string.format("%.1fK", n / 1e3)
				end
				return sign .. tostring(math.floor(n))
			end
			local _hiveBatchBusy = false
			local mutFolder = v3816("Select for Mutations", tab)
			local mutStatus = v3814("Click a bee on the Hive Viewer", mutFolder)
			local mutDefs = {
				AbilityRate = {"+% Bee Ability Rate", 0.01, 0.05},
				AttackAdd = {"+ Attack", 1, 2},
				AttackMul = {"+% Attack", 0.05, 0.2},
				ConvRateAdd = {"+ Convert Amount", 20, 80},
				ConvRateMul = {"+% Convert Amount", 0.1, 0.3},
				CriticalChance = {"+% Critical Chance", 0.01, 0.03},
				Energy = {"+% Energy", 0.1, 0.4},
				GatherAdd = {"+ Gather Amount", 2, 10},
				GatherMul = {"+% Gather Amount", 0.1, 0.3},
				InstantConversion = {"+% Instant Conversion", 0.08, 0.2},
				Movespeed = {"+ Movespeed", 2, 6},
			}
			local mutKeys = {}
			for k in mutDefs do table.insert(mutKeys, k) end
			table.sort(mutKeys)
			local mutGoals = t12.options.massMutGoals16
			local mutSelected, mutRunning, mutAbort = nil, false, false
			local _runMassMut
			local function _mutIsPct(k) return mutDefs[k][1]:find("%", 1, true) ~= nil end
			local function _mutBounds(k)
				local factor = _mutIsPct(k) and 100 or 1
				return mutDefs[k][2] * factor, mutDefs[k][3] * factor
			end
			local function _mutValue(v, pct)
				if not pct then return v end
				return (v > 1 and v - 1 or v) * 100
			end
			local function _mutCells()
				local result = {}
				local hive = u60(ClientStatCache.Get, nil, "Honeycomb") or {}
				for x, col in hive do
					if type(col) == "table" and tostring(x):match("^x%d+$") then
						for y, b in col do
							if type(b) == "table" and b.Type and tostring(y):match("^y%d+$") then
								table.insert(result, {x = x, y = y, name = b.Type})
							end
						end
					end
				end
				table.sort(result, function(a, b) return a.x .. a.y < b.x .. b.y end)
				return result
			end
			local function _syncSameBeeGoals(srcId, srcName)
				if not t12.options.sameBeeMut16 or not srcName then return 0 end
				local src = srcId and mutGoals[srcId]
				local hasAllowed = src and src.name == srcName and type(src.allowed) == "table" and next(src.allowed) ~= nil
				local count = 0
				for _, c in ipairs(_mutCells()) do
					if c.name == srcName then
						local cid = c.x .. c.y
						if hasAllowed then
							mutGoals[cid] = {
								name = srcName,
								allowed = table.clone(src.allowed),
								drafts = table.clone(src.drafts or {}),
							}
						else
							mutGoals[cid] = nil
						end
						count += 1
					end
				end
				return count
			end
			local function _countSameType(beeType)
				if not beeType then return 0 end
				local n = 0
				for _, c in ipairs(_mutCells()) do
					if c.name == beeType then n += 1 end
				end
				return n
			end
			local _drawMut
			local swSameBee = v3818("Same bees, same mutations", mutFolder, function(on)
				t12.options.sameBeeMut16 = on and true or false
				if on and mutSelected then
					local xKey, yKey = mutSelected:match("^(x%d+)(y%d+)$")
					local hive = u60(ClientStatCache.Get, nil, "Honeycomb") or {}
					local bee = xKey and yKey and (hive[xKey] or {})[yKey]
					if bee and bee.Type then
						local synced = _syncSameBeeGoals(mutSelected, bee.Type)
						mutStatus.Text = string.format("%s • synced ×%d", bee.Type, synced)
					end
				end
				_saveHiveCfg16()
				if _drawMut then _drawMut() end
				applyHighlights()
			end)
			t5.ToggleSwitch(swSameBee, t12.options.sameBeeMut16 == true, true)
			local bitterIconId = "rbxassetid://4483236276"
			local actRow = instanceNew("Frame")
			actRow.BackgroundTransparency = 1
			actRow.Size = UDim2.new(1, - 4, 0, 26)
			actRow.Parent = mutFolder.Box
			local bWrap = instanceNew("Frame")
			bWrap.BackgroundColor3 = Color3.fromRGB(22, 30, 26)
			bWrap.BorderSizePixel = 0
			bWrap.Size = UDim2.new(1, - 58, 0, 22)
			bWrap.Position = UDim2.fromOffset(0, 2)
			bWrap.Parent = actRow
			local bwc = instanceNew("UICorner") bwc.CornerRadius = UDim.new(0, 5) bwc.Parent = bWrap
			local bwst = instanceNew("UIStroke")
			bwst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			bwst.Color = Color3.fromRGB(68, 178, 108)
			bwst.Transparency = 0.45
			bwst.Parent = bWrap
			local bIco = instanceNew("ImageLabel")
			bIco.BackgroundTransparency = 1
			bIco.Size = UDim2.fromOffset(14, 14)
			bIco.Position = UDim2.fromOffset(5, 4)
			bIco.Image = bitterIconId
			bIco.ScaleType = Enum.ScaleType.Fit
			bIco.Parent = bWrap
			local bLbl = instanceNew("TextLabel")
			bLbl.BackgroundTransparency = 1
			bLbl.Position = UDim2.fromOffset(22, 0)
			bLbl.Size = UDim2.new(1, - 26, 0, 22)
			bLbl.Font = Enum.Font.GothamBold
			bLbl.TextSize = 10
			bLbl.TextXAlignment = Enum.TextXAlignment.Left
			bLbl.TextColor3 = Color3.fromRGB(168, 240, 190)
			bLbl.Text = "Multi Roll"
			bLbl.Parent = bWrap
			local runMutBtn = instanceNew("TextButton")
			runMutBtn.Name = "RunStopMutBtn"
			runMutBtn.Size = UDim2.fromOffset(52, 22)
			runMutBtn.Position = UDim2.new(1, - 52, 0, 2)
			runMutBtn.BorderSizePixel = 0
			runMutBtn.Font = Enum.Font.GothamBold
			runMutBtn.TextSize = 10
			runMutBtn.Text = "Run"
			runMutBtn.TextColor3 = Color3.fromRGB(238, 255, 244)
			runMutBtn.BackgroundColor3 = Color3.fromRGB(32, 132, 74)
			runMutBtn.Parent = actRow
			local rmc = instanceNew("UICorner") rmc.CornerRadius = UDim.new(0, 5) rmc.Parent = runMutBtn
			local rmst = instanceNew("UIStroke")
			rmst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			rmst.Color = Color3.fromRGB(68, 242, 138)
			rmst.Transparency = 0.42
			rmst.Thickness = 1
			rmst.Parent = runMutBtn
			local function _updateRunBtnVisual()
				if mutRunning then
					runMutBtn.Text = "Stop"
					runMutBtn.BackgroundColor3 = Color3.fromRGB(168, 48, 56)
					runMutBtn.TextColor3 = Color3.fromRGB(255, 236, 238)
					rmst.Color = Color3.fromRGB(255, 118, 128)
					rmst.Transparency = 0.2
				else
					runMutBtn.Text = "Run"
					runMutBtn.BackgroundColor3 = Color3.fromRGB(32, 132, 74)
					runMutBtn.TextColor3 = Color3.fromRGB(238, 255, 244)
					rmst.Color = Color3.fromRGB(68, 242, 138)
					rmst.Transparency = 0.42
				end
			end
			runMutBtn.Activated:Connect(function()
				if _runMassMut then _runMassMut(true) end
				_updateRunBtnVisual()
			end)
			local mutStockLbl = v3814("Neon: 0 • Bitter: 0", mutFolder)
			local _mutBaseWeights = {
				ConvRateMul = 20,
				AttackMul = 20,
				GatherMul = 20,
				Energy = 20,
				ConvRateAdd = 10,
				GatherAdd = 10,
				AttackAdd = 5,
				InstantConversion = 5,
				Movespeed = 2,
				CriticalChance = 2,
				AbilityRate = 2,
			}
			local function _fmtShortBerries(n)
				if not n or n <= 0 or n ~= n or n == math.huge then return "—"end
				if n >= 1000000 then return string.format("%.1fM", n / 1000000) end
				if n >= 1000 then return string.format("%.1fk", n / 1000) end
				return tostring(math.ceil(n))
			end
			local function _getMutWeights()
				local wMap = {}
				local total = 0
				local liveTypes = t11 and t11.BeeMutationTypes
				for _, k in ipairs(mutKeys) do
					local w = _mutBaseWeights[k] or 2
					if type(liveTypes) == "table" then
						local entry = liveTypes[k]
						if type(entry) == "table" then
							local lw = tonumber(entry.Weight or entry.Chance or entry.Rarity or entry.Odds)
							if lw and lw > 0 then w = lw end
						end
					end
					wMap[k] = w
					total += w
				end
				return wMap, math.max(1, total)
			end
			local function _mutTCDF(t)
				if t <= 0 then return 0 end
				if t >= 1 then return 1 end
				if t <= 0.5 then return 2 * t * math.log(2) end
				return 2 * t - 1 - 2 * t * math.log(t)
			end
			local function _calcMutChance(k, minVal, beeLvl, wMap, totalW)
				local lo, hi = _mutBounds(k)
				local span = math.max(1e-6, hi - lo)
				local pType =(wMap[k] or 2) / totalW
				local lvl = math.clamp(math.floor(tonumber(beeLvl) or 1), 1, 25)
				local M = math.clamp((lvl + 23) / 48, 0.5, 1)
				local pVal = 1
				if minVal > lo + 1e-6 then
					local threshVal = math.ceil(minVal - 1e-6)- 0.5
					local tMin =(threshVal - lo) /(span * M)
					if tMin >= 1 then
						pVal = 0
					else
						pVal = math.max(0, 1 - _mutTCDF(tMin))
					end
				end
				local impossible =(pVal <= 0)
				local pMut = pType * pVal
				local pBerryRad = 0.01 * pMut
				local avgBerries = pBerryRad > 0 and (1 / pBerryRad) or math.huge
				return pMut, avgBerries, impossible
			end
			local mutAllowedLbl = v3814("Allowed mutations (pick a bee)", mutFolder)
			local mutTargets = instanceNew("ScrollingFrame")
			mutTargets.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
			mutTargets.BackgroundTransparency = 0.3
			mutTargets.BorderSizePixel = 0
			mutTargets.Size = UDim2.new(1, - 4, 0, 212)
			mutTargets.ScrollBarThickness = 4
			mutTargets.ScrollingDirection = Enum.ScrollingDirection.Y
			mutTargets.CanvasSize = UDim2.new()
			mutTargets.Parent = mutFolder.Box
			local mtc = instanceNew("UICorner") mtc.CornerRadius = UDim.new(0, 5) mtc.Parent = mutTargets
			local function _drawMutTargets()
				mutTargets:ClearAllChildren()
				local xKey, yKey = nil, nil
				if mutSelected then
					xKey, yKey = mutSelected:match("^(x%d+)(y%d+)$")
				end
				local hive = u60(ClientStatCache.Get, nil, "Honeycomb") or {}
				local bee = xKey and yKey and (hive[xKey] or {})[yKey]
				if not bee or not bee.Type then
					mutAllowedLbl.Text = "Allowed mutations (pick a bee)"
					local hint = instanceNew("TextLabel")
					hint.BackgroundTransparency = 1
					hint.Size = UDim2.new(1, - 16, 0, 40)
					hint.Position = UDim2.fromOffset(8, 16)
					hint.Font = Enum.Font.Gotham
					hint.TextSize = 11
					hint.TextWrapped = true
					hint.TextColor3 = Color3.fromRGB(150, 162, 184)
					hint.Text = "Click any bee on the Hive Viewer above."
					hint.Parent = mutTargets
					mutTargets.CanvasSize = UDim2.new()
					return
				end
				local id, name = mutSelected, bee.Type
				local cx, cy = id:match("^x(%d+)y(%d+)$")
				local beeLvl = math.clamp(math.floor(tonumber(bee.Lvl) or 1), 1, 25)
				local sameCnt = _countSameType(name)
				local wMap, totalW = _getMutWeights()
				if t12.options.sameBeeMut16 and sameCnt > 1 then
					mutAllowedLbl.Text = string.format("Allowed mutations • %s L%d (×%d same)", name, beeLvl, sameCnt)
				else
					mutAllowedLbl.Text = string.format("Allowed mutations • %s L%d (%s,%s)", name, beeLvl, cx or "?", cy or "?")
				end
				local goal = mutGoals[id]
				if not goal or goal.name ~= name then
					goal = {name = name, allowed = {}, drafts = {}}
				end
				local y = 3
				for _, k in ipairs(mutKeys) do
					local lo, hi = _mutBounds(k)
					local pct = _mutIsPct(k)
					goal.allowed = goal.allowed or {}
					goal.drafts = goal.drafts or {}
					local checked = goal.allowed[k] ~= nil
					local val = math.clamp(goal.allowed[k] or goal.drafts[k] or lo, lo, hi)
					local pMut, avgB, aboveCap = _calcMutChance(k, val, beeLvl, wMap, totalW)
					local r = instanceNew("Frame")
					r.Size = UDim2.new(1, - 8, 0, 26)
					r.Position = UDim2.fromOffset(4, y)
					r.BackgroundColor3 = checked and Color3.fromRGB(24, 72, 46) or Color3.fromRGB(28, 32, 42)
					r.BorderSizePixel = 0
					r.Parent = mutTargets
					local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 5) rc.Parent = r
					local cb = instanceNew("TextButton")
					cb.Size = UDim2.fromOffset(18, 18)
					cb.Position = UDim2.fromOffset(4, 4)
					cb.BorderSizePixel = 0
					cb.Font = Enum.Font.GothamBold
					cb.TextSize = 12
					cb.Text = checked and "✓" or ""
					cb.TextColor3 = Color3.fromRGB(238, 255, 244)
					cb.BackgroundColor3 = checked and Color3.fromRGB(40, 148, 84) or Color3.fromRGB(44, 48, 60)
					cb.Parent = r
					local cbc = instanceNew("UICorner") cbc.CornerRadius = UDim.new(0, 4) cbc.Parent = cb
					local lbl = instanceNew("TextLabel")
					lbl.BackgroundTransparency = 1
					lbl.Position = UDim2.fromOffset(27, 0)
					lbl.Size = UDim2.new(1, - 148, 1, 0)
					lbl.Font = checked and Enum.Font.GothamBold or Enum.Font.Gotham
					lbl.TextSize = 11
					lbl.TextXAlignment = Enum.TextXAlignment.Left
					lbl.TextTruncate = Enum.TextTruncate.AtEnd
					lbl.TextColor3 = checked and Color3.fromRGB(228, 255, 238) or Color3.fromRGB(190, 200, 220)
					lbl.Text =(mutDefs[k][1]:gsub("^%+%%? ", ""))
					lbl.Parent = r
					local costWrap = instanceNew("Frame")
					costWrap.BackgroundTransparency = 1
					costWrap.Size = UDim2.fromOffset(62, 22)
					costWrap.Position = UDim2.new(1, - 118, 0, 2)
					costWrap.Parent = r
					local pPct = pMut * 100
					local estLbl = instanceNew("TextLabel")
					estLbl.BackgroundTransparency = 1
					estLbl.Position = UDim2.fromOffset(0, 0)
					estLbl.Size = UDim2.new(1, - 18, 1, 0)
					estLbl.Font = Enum.Font.GothamBold
					estLbl.TextSize = 11
					estLbl.TextXAlignment = Enum.TextXAlignment.Right
					estLbl.TextColor3 = aboveCap and Color3.fromRGB(255, 118, 128)
					or pPct >= 10 and Color3.fromRGB(108, 236, 154)
					or pPct >= 3 and Color3.fromRGB(246, 206, 108)
					or Color3.fromRGB(238, 152, 255)
					estLbl.Text = aboveCap and "N/A" or _fmtShortBerries(avgB)
					estLbl.Size = aboveCap and UDim2.new(1, - 2, 1, 0) or UDim2.new(1, - 18, 1, 0)
					estLbl.Parent = costWrap
					local bIcon = instanceNew("ImageLabel")
					bIcon.BackgroundTransparency = 1
					bIcon.Size = UDim2.fromOffset(15, 15)
					bIcon.Position = UDim2.new(1, - 15, 0.5, - 7.5)
					bIcon.Image = bitterIconId
					bIcon.ScaleType = Enum.ScaleType.Fit
					bIcon.Visible = not aboveCap
					bIcon.Parent = costWrap
					local inp = instanceNew("TextBox")
					inp.Size = UDim2.fromOffset(48, 18)
					inp.Position = UDim2.new(1, - 52, 0, 4)
					inp.BackgroundColor3 = Color3.fromRGB(16, 18, 26)
					inp.BorderSizePixel = 0
					inp.Font = Enum.Font.GothamBold
					inp.TextSize = 11
					inp.TextColor3 = Color3.fromRGB(238, 244, 255)
					inp.ClearTextOnFocus = false
					inp.Text = pct and string.format("%.1f%%", val) or tostring(math.floor(val + 0.5))
					inp.Parent = r
					local inc = instanceNew("UICorner") inc.CornerRadius = UDim.new(0, 4) inc.Parent = inp
					cb.Activated:Connect(function()
						if mutRunning then return end
						goal.drafts[k] = val
						goal.allowed[k] = checked and nil or val
						mutGoals[id] = next(goal.allowed) ~= nil and goal or nil
						if t12.options.sameBeeMut16 then
							local synced = _syncSameBeeGoals(id, name)
							mutStatus.Text = string.format("%s • synced ×%d", name, synced)
						end
						_saveHiveCfg16()
						if _drawMut then _drawMut() end
						applyHighlights()
					end)
					inp.FocusLost:Connect(function()
						if mutRunning then if _drawMut then _drawMut() end return end
						local num = tonumber((inp.Text:gsub("%%", "")))
						if num then
							num = math.clamp(num, lo, hi)
							goal.drafts[k] = num
							if goal.allowed[k] ~= nil then goal.allowed[k] = num end
							mutGoals[id] = next(goal.allowed) ~= nil and goal or nil
							if t12.options.sameBeeMut16 then
								_syncSameBeeGoals(id, name)
							end
							_saveHiveCfg16()
						end
						if _drawMut then _drawMut() end
						applyHighlights()
					end)
					y += 28
				end
				mutTargets.CanvasSize = UDim2.fromOffset(0, y + 3)
			end
			local function _beeMatchesMutGoal(bee, goal)
				if not bee or not goal or type(goal.allowed) ~= "table" then return false end
				local mutas = bee.Mutas
				if type(mutas) ~= "table" then return false end
				for k, minVal in goal.allowed do
					if mutDefs[k] then
						local rawVal = mutas[k]
						if type(rawVal) == "number" then
							local pct = _mutIsPct(k)
							local val = _mutValue(rawVal, pct)
							if pct and rawVal < 1 then
								local okD, desc = pcall(t11.BeeMutations, k, rawVal)
								if okD and type(desc) == "string" and desc:find("%-%d") then
									val = (1 - rawVal) * 100
								end
							end
							if val + 0.000001 >= minVal then
								return true, k, val
							end
						end
					end
				end
				return false
			end
			local function _countMutGoalStats()
				local hive = u60(ClientStatCache.Get, nil, "Honeycomb") or {}
				local total, miss = 0, 0
				for _, c in ipairs(_mutCells()) do
					local g = mutGoals[c.x .. c.y]
					if g and g.name == c.name and type(g.allowed) == "table" and next(g.allowed) then
						total += 1
						local b = (hive[c.x] or {})[c.y]
						if not _beeMatchesMutGoal(b, g) then
							miss += 1
						end
					end
				end
				return total, miss
			end
			_drawMut = function()
				mutStockLbl.Text = string.format("Neon: %d • Bitter: %d", stockNeon, stockBitter)
				if not mutRunning then
					local totalG, missG = _countMutGoalStats()
					if totalG > 0 then
						bLbl.Text = missG > 0 and string.format("Multi Roll (%d/%d miss)", missG, totalG) or string.format("Multi Roll (all %d ok)", totalG)
					else
						bLbl.Text = "Multi Roll"
					end
				end
				_updateRunBtnVisual()
				_drawMutTargets()
			end
			local function _syncFolderSelectMode()
				local isOpen = mutFolder.Open == true
				if isOpen then
					if not mutSelectMode then
						mutSelectMode = true
						starMode = false
						selected, selectedAbility, selectedSlotId, selectedMutFilter = nil, nil, nil, nil
						if _hiveDockApi.clearCompHighlight then pcall(_hiveDockApi.clearCompHighlight) end
						if not viewer.Open then t5.ToggleFolder(viewer, true) end
						updateDockVisuals()
					end
				else
					if mutSelectMode then
						mutSelectMode = false
					end
				end
				if _drawMut then pcall(_drawMut) end
				if renderMutCombo then renderMutCombo() end
				applyHighlights()
			end
			mutFolder.Box:GetPropertyChangedSignal("Parent"):Connect(_syncFolderSelectMode)
			_runMassMut = function(forceNeon)
				if mutRunning then mutAbort = true return end
				if _hiveBatchBusy then
					mutStatus.Text = "Hive busy"
					status.Text = "Hive busy"
					return
				end
				local hasAny = false
				for _, g in mutGoals do
					if type(g) == "table" and type(g.allowed) == "table" and next(g.allowed) then hasAny = true break end
				end
				if not hasAny then
					mutStatus.Text = "Check a mutation first"
					status.Text = "Check a mutation first"
					return
				end
				mutRunning, _hiveBatchBusy, mutAbort = true, true, false
				_updateRunBtnVisual()
				updateDockVisuals()
				local spent, matched, neon, skipped, impSkip = 0, 0, 0, 0, 0
				task.spawn(function()
					local ok, result = pcall(function()
						if not _approachHive16(function() return not mutAbort end) then return "Hive out of reach" end
						u60(ClientStatCache.Update)
						local stats = u60(ClientStatCache.Get)
						if not stats then return "No stats" end
						local function _mutWait(sec)
							local deadline = os.clock() + sec
							while not mutAbort and os.clock() < deadline do
								task.wait(math.min(0.1, math.max(0.02, deadline - os.clock())))
							end
						end
						local function _mutSig(b)
							if not (b and type(b.Mutas) == "table") then return "" end
							local parts = {}
							for mk, mv in b.Mutas do
								parts[#parts + 1] = tostring(mk) .. "=" .. tostring(mv)
							end
							table.sort(parts)
							return table.concat(parts, ",")
						end
						if mutAbort then return "Stopped" end
						local allowNeon = forceNeon or (t12.hive and t12.hive.neonberry)
						local wMap, totalW = _getMutWeights()
						-- Build queue of ONLY bees whose current mutation does not match their goal
						local mismatchQueue = {}
						local hiveInit = stats.Honeycomb or {}
						for _, c in ipairs(_mutCells()) do
							local cid = c.x .. c.y
							local goal = mutGoals[cid]
							if goal and goal.name == c.name and type(goal.allowed) == "table" and next(goal.allowed) then
								local bee = (hiveInit[c.x] or {})[c.y]
								if not bee or bee.Type ~= c.name then
									skipped += 1
								elseif _beeMatchesMutGoal(bee, goal) then
									matched += 1
								else
									local beeLvl = math.clamp(math.floor(tonumber(bee.Lvl) or 1), 1, 25)
									local anyPossible = false
									for k, minVal in goal.allowed do
										if mutDefs[k] then
											local _, _, impossible = _calcMutChance(k, minVal, beeLvl, wMap, totalW)
											if not impossible then
												anyPossible = true
												break
											end
										end
									end
									if not anyPossible then
										impSkip += 1
										skipped += 1
									else
										table.insert(mismatchQueue, {
											c = c,
											id = cid,
											cx = tonumber(c.x:sub(2)),
											cy = tonumber(c.y:sub(2)),
											goal = goal,
											fails = 0,
											neonFails = 0,
											tries = 0,
										})
									end
								end
							end
						end
						if #mismatchQueue == 0 then
							return impSkip > 0 and "Skipped impossible goals" or "All matched"
						end
						-- Roll one bee at a time ("Until Mutation"): radiate only the current bee when needed,
						-- then feed Bitterberries calmly until it hits one of the allowed target mutations.
						local totalMiss = #mismatchQueue
						local doneMiss = 0
						for _, entry in ipairs(mismatchQueue) do
							if mutAbort then return "Stopped" end
							local c = entry.c
							doneMiss += 1
							local prevSig = nil
							while not mutAbort do
								local curHive = stats.Honeycomb or {}
								local bee = (curHive[c.x] or {})[c.y]
								if not bee or bee.Type ~= c.name then
									skipped += 1
									break
								end
								if _beeMatchesMutGoal(bee, entry.goal) then
									matched += 1
									pcall(applyHighlights)
									pcall(updateStockBadges, stats)
									_mutWait(0.50)
									break
								end
								if prevSig == nil then prevSig = _mutSig(bee) end
								local radioactive = (bee.Radiation and bee.Radiation ~= 0)
								if not radioactive then
									local nStock = (stats.Eggs and tonumber(stats.Eggs.Neonberry)) or 0
									if not allowNeon or nStock < 1 then
										skipped += 1
										break
									end
									local leftN, okN, combN = Events.ConstructHiveCellFromEgg:InvokeServer(entry.cx, entry.cy, "Neonberry", 1, false)
									if okN and type(leftN) == "number" and leftN >= 0 and leftN < nStock and combN and combN[c.x] and combN[c.x][c.y] and combN[c.x][c.y].Type == c.name then
										entry.neonFails = 0
										stats.Eggs.Neonberry = leftN
										stats.Honeycomb = combN
										neon += 1
										pcall(updateStockBadges, stats)
										local nTxt = string.format("Neon %d/%d • %s %d,%d • ok %d • used %d", doneMiss, totalMiss, c.name, entry.cx, entry.cy, matched, spent)
										mutStatus.Text = nTxt
										status.Text = nTxt
										bLbl.Text = string.format("Radiating (%d/%d)", doneMiss, totalMiss)
										_mutWait(0.60)
										continue
									end
									entry.neonFails += 1
									if entry.neonFails >= 3 then
										skipped += 1
										break
									end
									_mutWait(0.75)
									continue
								end
								local bStock = (stats.Eggs and tonumber(stats.Eggs.Bitterberry)) or 0
								if bStock < 1 then
									return "Out of Bitterberry"
								end
								local left, success, comb = Events.ConstructHiveCellFromEgg:InvokeServer(entry.cx, entry.cy, "Bitterberry", 1, "Mutation")
								if not success or type(left) ~= "number" or left < 0 or left > bStock or not comb or not comb[c.x] or not comb[c.x][c.y] or comb[c.x][c.y].Type ~= c.name then
									entry.fails += 1
									if entry.fails >= 3 then
										skipped += 1
										break
									end
									_mutWait(0.75)
									continue
								end
								local newBee = comb[c.x][c.y]
								local usedNow = math.max(0, bStock - left)
								local curSig = _mutSig(newBee)
								if usedNow == 0 and curSig == prevSig then
									entry.fails += 1
									if entry.fails >= 3 then
										skipped += 1
										break
									end
									_mutWait(0.75)
									continue
								end
								entry.fails = 0
								stats.Eggs.Bitterberry = left
								stats.Honeycomb = comb
								spent += usedNow
								entry.tries += usedNow
								if _beeMatchesMutGoal(newBee, entry.goal) then
									matched += 1
									pcall(applyHighlights)
									pcall(updateStockBadges, stats)
									local hitTxt = string.format("Matched %d/%d • %s %d,%d • fed %d • used %d", doneMiss, totalMiss, c.name, entry.cx, entry.cy, entry.tries, spent)
									mutStatus.Text = hitTxt
									status.Text = hitTxt
									bLbl.Text = string.format("Until Mut (%d left)", math.max(0, totalMiss - doneMiss))
									_mutWait(0.65)
									break
								end
								local rolledOther = (curSig ~= "" and curSig ~= prevSig)
								prevSig = curSig
								pcall(updateStockBadges, stats)
								local progTxt = rolledOther
									and string.format("New mut (miss) • %s %d,%d • -%d • used %d", c.name, entry.cx, entry.cy, usedNow, spent)
									or string.format("Until Mut %d/%d • %s %d,%d • -%d • used %d", doneMiss, totalMiss, c.name, entry.cx, entry.cy, usedNow, spent)
								mutStatus.Text = progTxt
								status.Text = progTxt
								bLbl.Text = string.format("Until Mut (%d left)", math.max(0, totalMiss - doneMiss + 1))
								_mutWait(0.85)
							end
						end
						if mutAbort then return "Stopped" end
						return "Finished"
					end)
					mutRunning, _hiveBatchBusy = false, false
					local summaryTxt = string.format("%s • ok %d • skip %d • neon %d • used %d", ok and tostring(result) or "Error", matched, skipped, neon, spent)
					if impSkip > 0 then
						summaryTxt = summaryTxt .. string.format(" (%d lvl cap)", impSkip)
					end
					mutStatus.Text = summaryTxt
					status.Text = summaryTxt
					if not ok then warn("[AtlasHive16] MassMut error: " .. tostring(result)) end
					last = nil
					_updateRunBtnVisual()
					updateDockVisuals()
					pcall(refresh)
					pcall(_drawMut)
				end)
			end
			t5.ToggleFolder(mutFolder, false)
			local lvlFolder = v3816("Hive | Level All", tab, right)
			t8._lvlFolder = lvlFolder
			local lvlEst = v3814("Bees for lvlup 0 • ready 0", lvlFolder)
			local lvlGross = v3814("Treats (honey) 0 (0)", lvlFolder)
			local lvlStatus = v3814("Idle", lvlFolder)
			local function _getBondRate16(stats)
				local mc = stats and stats.ModifierCaches and stats.ModifierCaches.Value
				local m = mc and mc.TreatBondMultiplier
				local mul = type(m) == "table" and tonumber(m._) or tonumber(m)
				if mul and mul > 0 then return 10 * mul end
				return 10
			end
			local function _calcTreats16(bee, targetLvl, rate, oneStep)
				local curLvl = tonumber(bee and bee.Lvl) or 1
				if curLvl >= targetLvl then return 0 end
				local goalLvl = oneStep and (curLvl + 1) or targetLvl
				local targetTotal = t11.LvlToBond and t11.LvlToBond[goalLvl]
				local curBase = t11.LvlToBond and t11.LvlToBond[curLvl] or 0
				if not targetTotal then return 0 end
				local need = targetTotal - curBase -(tonumber(bee.Bond) or 0)
				return math.max(0, math.ceil(need / math.max(1, rate)))
			end
			local _rarityRank16 = {Event = 6, Mythic = 5, Legendary = 4, Epic = 3, Rare = 2, Common = 1}
			local function _planLevels16(statsOverride)
				local stats = statsOverride or u60(ClientStatCache.Get)
				if not stats or type(stats.Honeycomb) ~= "table" then return {}, {}, 0 end
				local target = math.clamp(math.floor(tonumber(t12.options.lvlTarget16) or 15), 2, 25)
				local limit = math.clamp(math.floor(tonumber(t12.options.lvlLimit16) or 5), 1, 50)
				local rate = _getBondRate16(stats)
				local candidates = {}
				for x, col in stats.Honeycomb do
					if type(col) == "table" and tostring(x):match("^x%d+$") then
						for y, b in col do
							if type(b) == "table" and b.Type and tostring(y):match("^y%d+$") then
								local qty = _calcTreats16(b, target, rate, false)
								if qty > 0 then
									local def = t11.BeeTypes[b.Type]
									table.insert(candidates, {
										x = x, y = y,
										cx = tonumber(x:sub(2)), cy = tonumber(y:sub(2)),
										kind = b.Type,
										lvl = tonumber(b.Lvl) or 1,
										rarity = def and def.Rarity or "Common",
										qty = qty,
									})
								end
							end
						end
					end
				end
				table.sort(candidates, function(a, b)
					local ar, br = _rarityRank16[a.rarity] or 0, _rarityRank16[b.rarity] or 0
					if ar ~= br then return ar > br end
					if a.qty ~= b.qty then return a.qty < b.qty end
					if a.cx ~= b.cx then return a.cx < b.cx end
					return a.cy < b.cy
				end)
				while#candidates > limit do table.remove(candidates) end
				local stock =(stats.Eggs and tonumber(stats.Eggs.Treat)) or 0
				local affordable, totalNeed, spent = {}, 0, 0
				for _, c in ipairs(candidates) do
					totalNeed += c.qty
					if c.qty <= stock - spent then
						table.insert(affordable, c)
						spent += c.qty
					end
				end
				lvlEst.Text = string.format("Bees for lvlup %d • ready %d", #candidates, #affordable)
				lvlGross.Text = string.format("Treats (honey) %s (%s)", _fmtNum16(totalNeed), _fmtNum16(totalNeed * 10000))
				return affordable, candidates, math.max(0, totalNeed - stock)
			end
			v3821("Target level", lvlFolder, function() _saveHiveCfg16() pcall(_planLevels16) end, 2, 25, t12.options, "lvlTarget16", {Left = true, Res = 1})
			v3821("Bees to upgrade", lvlFolder, function() _saveHiveCfg16() pcall(_planLevels16) end, 1, 50, t12.options, "lvlLimit16", {Left = true, Res = 1})
			local swBuyLvl = v3818("Buy missing treats (convert)", lvlFolder, function(on)
				t12.options.buyLevel16 = on and true or false
				_saveHiveCfg16()
			end)
			t5.ToggleSwitch(swBuyLvl, t12.options.buyLevel16 == true, true)
			local swAutoLvl = v3818("Auto level while converting", lvlFolder, function(on)
				t12.options.autoLevel16 = on and true or false
				_saveHiveCfg16()
			end)
			t5.ToggleSwitch(swAutoLvl, t12.options.autoLevel16 == true, true)
			local lvlBusy, lvlCancel = false, false
			local function _runLevelAll(automatic)
				if lvlBusy then lvlCancel = true return end
				if _hiveBatchBusy then lvlStatus.Text = "Hive busy"return end
				local affordable, candidates, short = _planLevels16()
				local purchase = automatic and t12.options.buyLevel16 and short > 0
				local queue = purchase and candidates or affordable
				if#queue == 0 and #candidates > 0 then lvlStatus.Text = "Not enough treats"return end
				if#queue == 0 then lvlStatus.Text = "All bees at target"return end
				local target = math.clamp(math.floor(tonumber(t12.options.lvlTarget16) or 15), 2, 25)
				lvlBusy, _hiveBatchBusy, lvlCancel = true, true, false
				local spent, matched = 0, 0
				task.spawn(function()
					local ok, why = pcall(function()
						local function valid()
							return not lvlCancel and (not automatic or (t12.options.autoLevel16 and _isConvertingNow16()))
						end
						if not _approachHive16(valid) then return "Hive out of reach"end
						local stats = u60(ClientStatCache.Update)
						if not stats then return "Stats unavailable"end
						if purchase then
							local _, fresh, missing = _planLevels16(stats)
							if missing > short then return "Treat estimate changed"end
							queue = fresh
							if missing > 0 then
								local honeyVal = LocalPlayer.CoreStats.Honey.Value
								if honeyVal < missing * 10000 then return "Not enough honey"end
								if not valid() then return "Stopped"end
								local treatPos =(t27 and t27.TreatShop) or Vector3.new( - 230, 5, 89)
								lvlStatus.Text = "Flying to Treat Shop..."
								if not _flyToPos(treatPos, "Treat Shop") then
									return "Treat Shop unreachable"
								end
								task.wait(0.25)
								if not valid() then return "Stopped"end
								lvlStatus.Text = "Buying " .. _fmtNum16(missing) .. " Treats..."
								local okBuy = Events.ItemPackageEvent:InvokeServer("Purchase", {Type = "Treat", Category = "Eggs", Amount = missing})
								if not okBuy then return "Treat purchase failed"end
								task.wait(0.5)
								stats = u60(ClientStatCache.Update)
								if not _approachHive16(valid) then return "Hive out of reach"end
							end
						end
						for i, c in ipairs(queue) do
							local rolls = 0
							while true do
								if not valid() then return "Stopped"end
								if rolls >= 100 then return "Feed limit"end
								local bee = stats and stats.Honeycomb and (stats.Honeycomb[c.x] or {})[c.y]
								if not bee or bee.Type ~= c.kind then return "Hive changed"end
								local qty = _calcTreats16(bee, target, _getBondRate16(stats), true)
								if qty <= 0 then matched += 1 break end
								local stock =(stats.Eggs and tonumber(stats.Eggs.Treat)) or 0
								if stock < 1 then return "Out of Treat"end
								qty = math.min(qty, stock, 1000000000)
								lvlStatus.Text = string.format("Level %d/%d • %d,%d • %d", i, #queue, c.cx, c.cy, spent)
								local left, success, comb = Events.ConstructHiveCellFromEgg:InvokeServer(c.cx, c.cy, "Treat", qty, false)
								if not success or type(left) ~= "number" or left < 0 or left >= stock or stock - left > qty or not comb or not comb[c.x] or not comb[c.x][c.y] then
									return "Unconfirmed " .. c.cx .. "," .. c.cy
								end
								stats.Eggs.Treat = left
								stats.Honeycomb = comb
								spent += stock - left
								rolls += 1
								task.wait(0.35)
							end
						end
						return "Finished"
					end)
					lvlBusy, _hiveBatchBusy = false, false
					lvlStatus.Text = string.format("%s • %d/%d • used %s", ok and tostring(why) or "Error", matched, #queue, _fmtNum16(spent))
					if not ok then warn("[AtlasHive16] LevelAll error: " .. tostring(why)) end
					last = nil
					pcall(refresh)
					pcall(_planLevels16)
				end)
			end
			v3817("Level / Stop", lvlFolder, function() _runLevelAll(false) end)
			t5.ToggleFolder(lvlFolder, true)
			_hiveDockApi.approach = _approachHive16
			_hiveDockApi.mutDefs = mutDefs
			_hiveDockApi.mutKeys = mutKeys
			_hiveDockApi.mutGoals = mutGoals
			_hiveDockApi.mutIsPct = _mutIsPct
			_hiveDockApi.mutBounds = _mutBounds
			_hiveDockApi.mutValue = _mutValue
			_hiveDockApi.saveCfg = _saveHiveCfg16
			_hiveDockApi.runMassMut = _runMassMut
			_hiveDockApi.isBusy = function() return _hiveBatchBusy or mutRunning end
			_hiveDockApi.setBusy = function(v) _hiveBatchBusy = v and true or false end
			_hiveDockApi.isMutRunning = function() return mutRunning end
			_hiveDockApi.syncMut = function() if _drawMut then pcall(_drawMut) end end
			_hiveDockApi.getSelected = function() return mutSelected end
			_hiveDockApi.setMutSelected = function(id) mutSelected = id end
			_hiveDockApi.onSelectModeChanged = function()
				if _drawMut then pcall(_drawMut) end
			end
			_hiveDockApi.onStockUpdated = function(neonN, bitterN)
				mutStockLbl.Text = string.format("Neon: %d • Bitter: %d", neonN, bitterN)
			end
			_hiveDockApi.beeMatchesMutGoal = _beeMatchesMutGoal
			_hiveDockApi.onMutCellClick = function(slotId, cell)
				if mutRunning then return end
				if mutSelected == slotId then
					mutGoals[slotId] = nil
					if t12.options.sameBeeMut16 and cell and cell.name then
						local cleared = _syncSameBeeGoals(slotId, cell.name)
						mutStatus.Text = string.format("Cleared %s (×%d)", cell.name, cleared)
						status.Text = string.format("Cleared %s (×%d)", cell.name, cleared)
					else
						mutStatus.Text = cell and string.format("Cleared %s (%d,%d)", cell.name, cell.x, cell.y) or "Click a bee on the Hive Viewer"
						status.Text = mutStatus.Text
					end
					mutSelected = nil
					_saveHiveCfg16()
					if _drawMut then _drawMut() end
					applyHighlights()
					return
				end
				mutSelected = slotId
				if t12.options.sameBeeMut16 then
					local cnt = _countSameType(cell.name)
					mutStatus.Text = cnt > 1 and string.format("%s (%d,%d) • ×%d same", cell.name, cell.x, cell.y, cnt) or string.format("%s (%d,%d)", cell.name, cell.x, cell.y)
				else
					mutStatus.Text = string.format("%s (%d,%d)", cell.name, cell.x, cell.y)
				end
				status.Text = string.format("Selected %s (%d,%d) for mutations", cell.name, cell.x, cell.y)
				if not mutFolder.Open then t5.ToggleFolder(mutFolder, true) end
				if _drawMut then _drawMut() end
			end
			_onHiveRefresh = function()
				if mutFolder.Open or mutSelectMode then _drawMut() end
				if lvlFolder.Open then _planLevels16() end
				applyHighlights()
			end
			pcall(_drawMut)
			pcall(_planLevels16)
			pcall(applyHighlights)
			local _autoTried = false
			local _quoteT = 0
			AtlasV2.TickBus.every(2.0, "hiveUpgrades16", function()
				local convNow = _isConvertingNow16()
				if not convNow then _autoTried = false end
				if convNow and not _autoTried and t12.options.autoLevel16 and not lvlBusy and not _hiveBatchBusy and u27 and not (t12.rbc and t12.rbc.enabled) then
					_autoTried = true
					pcall(_runLevelAll, true)
				end
				if lvlFolder.Instance and lvlFolder.Instance.Parent and lvlFolder.Instance.Parent.Parent and lvlFolder.Instance.Parent.Parent.Parent and lvlFolder.Open and not lvlBusy then
					pcall(_planLevels16)
				end
			end)
		end)
		if not _h16Ok then
			warn("[AtlasHive16] init failed: " .. tostring(_h16Err))
		end
		local _hcOk, _hcErr = pcall(function()
			local function _makeCorner(parent, r)
				local c = instanceNew("UICorner")
				c.CornerRadius = UDim.new(0, r or 6)
				c.Parent = parent
				return c
			end
			local function _makeStroke(parent, col, trans, thick)
				local s = instanceNew("UIStroke")
				s.Color = col or Color3.fromRGB(58, 66, 84)
				s.Transparency = trans or 0.45
				s.Thickness = thick or 1
				s.Parent = parent
				return s
			end
			local function _makeBeeChip(parent, bt, size, isGifted)
				local def = t11.BeeTypes and t11.BeeTypes[bt] or nil
				local chip = instanceNew("Frame")
				chip.BackgroundColor3 = def and boostRarityColor(def.RarityColor3) or Color3.fromRGB(58, 64, 78)
				chip.BorderSizePixel = 0
				chip.Size = UDim2.fromOffset(size, size)
				chip.Parent = parent
				_makeCorner(chip, math.floor(size * 0.5))
				_makeStroke(chip, isGifted and gold or Color3.fromRGB(21, 22, 23), isGifted and 0.05 or 0.25, isGifted and 1.5 or 1)
				if def and def.FaceOutline then
					local img = instanceNew("ImageLabel")
					img.BackgroundTransparency = 1
					local pad = math.max(2, math.floor(size * 0.14))
					img.Size = UDim2.new(1, -pad * 2, 1, -pad * 2)
					img.Position = UDim2.fromOffset(pad, pad)
					img.Image = def.FaceOutline
					img.ScaleType = Enum.ScaleType.Fit
					if not def.PrecoloredFace then
						img.ImageColor3 = def.ColorType == "Red" and Color3.fromRGB(220, 42, 42)
							or def.ColorType == "Blue" and Color3.fromRGB(40, 115, 225)
							or Color3.fromRGB(27, 27, 29)
					end
					img.Parent = chip
				else
					local lbl = instanceNew("TextLabel")
					lbl.BackgroundTransparency = 1
					lbl.Size = UDim2.fromScale(1, 1)
					lbl.Font = Enum.Font.GothamBold
					lbl.TextSize = math.max(8, math.floor(size * 0.42))
					lbl.TextColor3 = Color3.fromRGB(27, 27, 29)
					lbl.Text = string.upper(string.sub(tostring(bt or "?"), 1, 2))
					lbl.Parent = chip
				end
				return chip
			end

			-- Dynamic Hive Combo discovery strictly from ReplicatedStorage (no fabricated recipes)
			local _comboDefs = {}
			local _comboSourceLabel = "Not scanned"
			local _comboScanErr = nil
			local function _normalizeReqList(raw)
				if type(raw) ~= "table" then return nil end
				local req = {}
				local hasAny = false
				for k, v in raw do
					if type(k) == "number" and type(v) == "string" and (not t11.BeeTypes or t11.BeeTypes[v]) then
						req[v] = (req[v] or 0) + 1
						hasAny = true
					elseif type(k) == "string" and type(v) == "number" and v > 0 and (not t11.BeeTypes or t11.BeeTypes[k]) then
						req[k] = math.floor(v)
						hasAny = true
					end
				end
				return hasAny and req or nil
			end
			local function _extractComboDefsFromTable(tbl, srcName, out, seen)
				if type(tbl) ~= "table" or seen[tbl] then return end
				seen[tbl] = true
				for k, v in tbl do
					if type(v) == "table" then
						local name = (type(v.Name) == "string" and v.Name) or (type(v.DisplayName) == "string" and v.DisplayName) or (type(k) == "string" and k) or nil
						local req = _normalizeReqList(v.Bees or v.RequiredBees or v.Members or v.Types or v.Pattern)
						local adjOnly = (v.Adjacent == true or v.RequireAdjacent == true or v.Connected == true or v.Shape == "Adjacent" or v.Shape == "Neighbor")
						local abilityName = (type(v.Ability) == "string" and v.Ability) or (type(v.Token) == "string" and v.Token) or (type(v.Buff) == "string" and v.Buff) or nil
						local color = (typeof(v.Color) == "Color3" and v.Color) or (abilityName and abilityBadgeColors and abilityBadgeColors[abilityName]) or nil
						local icon = (type(v.Icon) == "string" and v.Icon ~= "" and v.Icon) or (type(v.Image) == "string" and v.Image ~= "" and v.Image) or nil
						if not icon and abilityName and resolveAbilityIcon then
							local okI, tex, col = pcall(resolveAbilityIcon, abilityName)
							if okI and tex then
								icon = tex
								if not color and col then color = col end
							end
						end
						if name and req then
							local total = 0
							for _, cnt in req do total += cnt end
							if total >= 2 and total <= 8 then
								table.insert(out, {
									id = tostring(srcName) .. ":" .. tostring(k),
									name = name,
									req = req,
									total = total,
									adjacent = adjOnly,
									ability = abilityName,
									icon = icon,
									color = color or accent,
									desc = (type(v.Description) == "string" and v.Description) or (type(v.Desc) == "string" and v.Desc) or "",
									src = srcName,
								})
							end
						else
							-- Walk shallow child tables if module groups combos by category
							local isShallow = true
							if type(k) == "string" and (string.find(string.lower(k), "combo", 1, true) or string.find(string.lower(k), "syn", 1, true)) then
								_extractComboDefsFromTable(v, srcName .. "." .. k, out, seen)
								isShallow = false
							end
							if isShallow and next(v) ~= nil then
								local firstK, firstV = next(v)
								if type(firstV) == "table" and (firstV.Bees or firstV.RequiredBees or firstV.Members) then
									_extractComboDefsFromTable(v, srcName .. "." .. tostring(k), out, seen)
								end
							end
						end
					end
				end
			end
			-- Real HiveCombos module integration (exact .rbxl API: GetAll, Resolve, GetCompletingBees, GetBuffStatLines)
			if type(t12.options) ~= "table" then t12.options = {} end
			if type(t12.options.hiveCompCfg) ~= "table" then t12.options.hiveCompCfg = {} end
			local _hcCfg = t12.options.hiveCompCfg
			if _hcCfg.maxChanges ~= 1 and _hcCfg.maxChanges ~= 2 then _hcCfg.maxChanges = 2 end
			if type(_hcCfg.colorFilter) ~= "string" then _hcCfg.colorFilter = "All" end
			if _hcCfg.protectGifted == nil then _hcCfg.protectGifted = true end
			if _hcCfg.protectEvent == nil then _hcCfg.protectEvent = true end
			if _hcCfg.protectMythic == nil then _hcCfg.protectMythic = true end
			local _hcMod = nil
			local function _getHiveCombosMod()
				if _hcMod ~= nil then return _hcMod or nil end
				local inst = ReplicatedStorage:FindFirstChild("HiveCombos")
				if inst and inst:IsA("ModuleScript") then
					local okR, m = pcall(require, inst)
					if okR and type(m) == "table" then
						_hcMod = m
						return m
					end
				end
				_hcMod = false
				return nil
			end
			local function _classifyComboColor(combo)
				local buffText = string.lower(tostring(combo.ability or "") .. " " .. tostring(combo.desc or ""))
				local hasBlue = string.find(buffText, "blue", 1, true) ~= nil or string.find(buffText, "bubble", 1, true) ~= nil
				local hasRed = string.find(buffText, "red", 1, true) ~= nil or string.find(buffText, "flame", 1, true) ~= nil
				local hasWhite = string.find(buffText, "white", 1, true) ~= nil or string.find(buffText, "goo", 1, true) ~= nil
				if hasBlue and not hasRed and not hasWhite then return "Blue" end
				if hasRed and not hasBlue and not hasWhite then return "Red" end
				if hasWhite and not hasBlue and not hasRed then return "White" end
				if (hasBlue and hasRed) or (hasBlue and hasWhite) or (hasRed and hasWhite) then return "Universal" end
				local rCnt, bCnt, cCnt = 0, 0, 0
				if t11 and t11.BeeTypes then
					for bt, cnt in pairs(combo.req or {}) do
						local def = t11.BeeTypes[bt]
						local ct = def and def.ColorType or "Colorless"
						if ct == "Red" then rCnt += cnt
						elseif ct == "Blue" then bCnt += cnt
						else cCnt += cnt end
					end
				end
				if rCnt > 0 and bCnt == 0 and cCnt == 0 then return "Red" end
				if bCnt > 0 and rCnt == 0 and cCnt == 0 then return "Blue" end
				if cCnt > 0 and rCnt == 0 and bCnt == 0 then return "Colorless" end
				return "Universal"
			end
			local function _comboMatchesColorFilter(combo, filt)
				if not filt or filt == "All" then return true end
				local cc = combo.colorTag or _classifyComboColor(combo)
				if filt == "Universal" then return cc == "Universal" or cc == "Colorless" end
				return cc == filt or cc == "Universal"
			end
			local function _isCellGifted(rawCell)
				if type(rawCell) ~= "table" then return false end
				if rawCell.Gifted == true then return true end
				if type(rawCell.Traits) == "table" then
					for _, tr in ipairs(rawCell.Traits) do
						if tr == "Gifted" then return true end
					end
				end
				return false
			end
			local _rsComboMods = nil
			local function _discoverRealCombos()
				local out, seen = {}, {}
				local srcs = {}
				_comboScanErr = nil
				local hcMod = _getHiveCombosMod()
				-- 1) Primary: live ReplicatedStorage.HiveCombos.GetAll()
				if hcMod and type(hcMod.GetAll) == "function" then
					local okAll, rawAll = pcall(hcMod.GetAll)
					if okAll and type(rawAll) == "table" then
						for idx, def in ipairs(rawAll) do
							if type(def) == "table" and not def.Hidden and type(def.Name) == "string" and type(def.Slots) == "table" and #def.Slots >= 2 then
								local req, reqGifted = {}, {}
								local slotList = {}
								for _, sl in ipairs(def.Slots) do
									if type(sl) == "table" and type(sl[3]) == "string" then
										local bt = sl[3]
										req[bt] = (req[bt] or 0) + 1
										if sl.Gifted then reqGifted[bt] = (reqGifted[bt] or 0) + 1 end
										table.insert(slotList, {dx = sl[1], dy = sl[2], bee = bt, gifted = sl.Gifted == true})
									end
								end
								if #slotList >= 2 then
									local buffStr = type(def.Buff) == "string" and def.Buff or (type(def.Buff) == "table" and table.concat(def.Buff, ", ") or nil)
									local descStr = ""
									if buffStr and type(hcMod.GetBuffStatLines) == "function" then
										local okLines, lines = pcall(hcMod.GetBuffStatLines, def.Buff, 1)
										if okLines and type(lines) == "table" and #lines > 0 then
											descStr = table.concat(lines, " • ")
										end
									end
									if descStr == "" and type(def.Description) == "string" then descStr = def.Description end
									local cEntry = {
										id = "HiveCombos:" .. def.Name,
										name = def.Name,
										req = req,
										reqGifted = reqGifted,
										total = #slotList,
										slotsRel = slotList,
										placements = type(def.Placements) == "table" and def.Placements or nil,
										levelReq = tonumber(def.Level) or 1,
										mutation = def.Mutation,
										adjacent = true,
										ability = buffStr,
										desc = descStr,
										icon = (type(def.Icon) == "string" and def.Icon ~= "") and def.Icon or nil,
										color = typeof(def.Color) == "Color3" and def.Color or nil,
										src = "HiveCombos",
									}
									cEntry.colorTag = _classifyComboColor(cEntry)
									if not cEntry.color then
										cEntry.color = (cEntry.colorTag == "Blue" and Color3.fromRGB(92, 174, 255))
											or (cEntry.colorTag == "Red" and Color3.fromRGB(255, 114, 102))
											or (cEntry.colorTag == "White" and Color3.fromRGB(238, 240, 248))
											or (cEntry.colorTag == "Colorless" and Color3.fromRGB(204, 210, 224))
											or Color3.fromRGB(168, 224, 146)
									end
									table.insert(out, cEntry)
									seen[def.Name] = true
								end
							end
						end
						if #out > 0 then
							table.insert(srcs, "HiveCombos")
						end
					end
				end
				-- 2) Secondary fallback scanner for custom/other combo tables (cached once)
				local okScan, errScan = pcall(function()
					if not _rsComboMods then
						_rsComboMods = {}
						for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
							if desc:IsA("ModuleScript") and desc.Name ~= "HiveCombos" then
								local ln = string.lower(desc.Name)
								if string.find(ln, "combo", 1, true) or string.find(ln, "hivebonus", 1, true) or string.find(ln, "hivesyn", 1, true) then
									table.insert(_rsComboMods, desc)
								end
							end
						end
					end
					for _, desc in ipairs(_rsComboMods) do
						if desc and desc.Parent then
							local okReq, mod = pcall(require, desc)
							if okReq and type(mod) == "table" then
								local before = #out
								_extractComboDefsFromTable(mod, desc:GetFullName(), out, seen)
								if #out > before then
									table.insert(srcs, desc.Name)
								end
							end
						end
					end
					if type(t11) == "table" then
						for tk, tv in t11 do
							if type(tk) == "string" and type(tv) == "table" then
								local ln = string.lower(tk)
								if string.find(ln, "combo", 1, true) or string.find(ln, "synerg", 1, true) then
									local before = #out
									_extractComboDefsFromTable(tv, "t11." .. tk, out, seen)
									if #out > before then
										table.insert(srcs, "t11." .. tk)
									end
								end
							end
						end
					end
				end)
				if not okScan then _comboScanErr = tostring(errScan) end
				for _, c in ipairs(out) do
					if not c.colorTag then c.colorTag = _classifyComboColor(c) end
				end
				table.sort(out, function(a, b)
					if a.total ~= b.total then return a.total < b.total end
					return tostring(a.name) < tostring(b.name)
				end)
				_comboDefs = out
				if #out > 0 then
					_comboSourceLabel = string.format("%d combo(s) [%s]", #out, table.concat(srcs, ", "))
				else
					_comboSourceLabel = _comboScanErr and ("Scan error: " .. _comboScanErr) or "0 combo defs exposed in client"
				end
				return out
			end

			-- Hex grid neighbors on BSS 5x10 staggered honeycomb (matches HiveCombos.GetSlotHeight)
			local function _hexNeighbors(x, y)
				if x % 2 == 1 then
					return {
						{x, y + 1}, {x, y - 1},
						{x - 1, y}, {x - 1, y - 1},
						{x + 1, y}, {x + 1, y - 1},
					}
				end
				return {
					{x, y + 1}, {x, y - 1},
					{x - 1, y}, {x - 1, y + 1},
					{x + 1, y}, {x + 1, y + 1},
				}
			end
			local function _slotKey(x, y)
				return tostring(x) .. "," .. tostring(y)
			end
			local function _readHiveCells()
				local map, listCells = {}, {}
				local okS, hc = pcall(u60, ClientStatCache.Get, nil, "Honeycomb")
				if not okS or type(hc) ~= "table" then return map, listCells, nil end
				local function _pushCell(kFallback, x, y, cell)
					if type(cell) ~= "table" or not cell.Type then return end
					if not (x and y) then return end
					local sk = _slotKey(x, y)
					if map[sk] then return end
					local id = sk
					if slots then
						for _, sl in ipairs(slots) do
							if sl and ((sl.x == x and sl.y == y) or sl.id == id or sl.id == tostring(kFallback)) then
								id = sl.id
								break
							end
						end
					end
					local def = t11 and t11.BeeTypes and t11.BeeTypes[cell.Type] or nil
					local rec = {
						id = id,
						x = x,
						y = y,
						key = sk,
						name = cell.Type,
						gifted = _isCellGifted(cell),
						level = tonumber(cell.Lvl) or 1,
						rarity = def and def.Rarity or "Common",
						colorType = def and def.ColorType or "Colorless",
						raw = cell,
					}
					map[sk] = rec
					table.insert(listCells, rec)
				end
				for k, v in hc do
					if type(v) == "table" then
						if v.Type then
							local x = tonumber(v.x) or tonumber(string.match(tostring(k), "^x?(%d+)"))
							local y = tonumber(v.y) or tonumber(string.match(tostring(k), ",y?(%d+)$"))
							_pushCell(k, x, y, v)
						else
							-- Real BSS format: hc["x1"]["y1"] = { Type = ..., Lvl = ..., Traits = {...} }
							local colX = type(k) == "string" and tonumber(string.match(k, "^x(%d+)$")) or nil
							if colX then
								for k2, cell in v do
									local rowY = type(k2) == "string" and tonumber(string.match(k2, "^y(%d+)$")) or nil
									if rowY and type(cell) == "table" and cell.Type then
										_pushCell(k .. "," .. k2, colX, rowY, cell)
									end
								end
							end
						end
					end
				end
				return map, listCells, hc
			end
			local function _isProtected(cell, forReplace)
				if not cell then return true end
				if not forReplace then return false end -- moving/swapping keeps the bee safe!
				if _hcCfg.protectGifted and cell.gifted then return true end
				if _hcCfg.protectEvent and cell.rarity == "Event" then return true end
				if _hcCfg.protectMythic and cell.rarity == "Mythic" then return true end
				return false
			end
			local function _replaceCostScore(cell)
				if not cell then return 9999 end
				local rar = cell.rarity or "Common"
				local rarPen = (rar == "Event" and 200) or (rar == "Mythic" and 120) or (rar == "Legendary" and 28) or (rar == "Epic" and 12) or (rar == "Rare" and 5) or 1
				local giftPen = cell.gifted and 80 or 0
				return rarPen + giftPen
			end
			local function _comboMissingForHive(combo, counts)
				local missing = {}
				local missTotal = 0
				for bt, need in combo.req do
					local have = counts[bt] or 0
					if have < need then
						local d = need - have
						missing[bt] = d
						missTotal += d
					end
				end
				return missing, missTotal
			end
			local function _analyzeHiveCombosEx()
				local cellMap, listCells, rawHive = _readHiveCells()
				local maxCh = (_hcCfg.maxChanges == 1) and 1 or 2
				local filt = _hcCfg.colorFilter or "All"
				local counts, byType = {}, {}
				local maxLvl = 1
				for _, c in ipairs(listCells) do
					counts[c.name] = (counts[c.name] or 0) + 1
					byType[c.name] = byType[c.name] or {}
					table.insert(byType[c.name], c)
					if c.level > maxLvl then maxLvl = c.level end
				end
				local active, plans = {}, {}
				local activeNames = {}
				local lockedKeys = {}
				local hcMod = _getHiveCombosMod()
				-- 1) Authoritative active combo resolution via HiveCombos.Resolve
				if hcMod and type(hcMod.Resolve) == "function" and rawHive then
					local okRes, res = pcall(hcMod.Resolve, rawHive)
					if okRes and type(res) == "table" and type(res.Active) == "table" then
						for _, ac in ipairs(res.Active) do
							activeNames[ac.Name] = true
							local cellsUsed = {}
							for _, pair in ipairs(ac.Slots or {}) do
								local sk = _slotKey(pair[1], pair[2])
								lockedKeys[sk] = true
								if cellMap[sk] then table.insert(cellsUsed, cellMap[sk]) end
							end
							local cDef = nil
							for _, d in ipairs(_comboDefs) do
								if d.name == ac.Name then cDef = d break end
							end
							if not cDef then
								cDef = {id = ac.Name, name = ac.Name, req = {}, total = #cellsUsed, color = Color3.fromRGB(168, 212, 255), desc = "", colorTag = "Universal"}
							end
							if _comboMatchesColorFilter(cDef, filt) then
								table.insert(active, {kind = "active", combo = cDef, cells = cellsUsed, ops = {}})
							end
						end
					end
				end
				-- 2) Authoritative 1-bee completion via HiveCombos.GetCompletingBees
				local seenKey = {}
				if hcMod and type(hcMod.GetCompletingBees) == "function" and rawHive then
					local activeArr = {}
					for nm in activeNames do table.insert(activeArr, nm) end
					for _, cell in ipairs(listCells) do
						if not lockedKeys[cell.key] then
							local okCB, cList = pcall(hcMod.GetCompletingBees, rawHive, activeArr, cell.x, cell.y, maxLvl)
							if okCB and type(cList) == "table" then
								for _, item in ipairs(cList) do
									if type(item) == "table" and item.Combo and item.Bee and not activeNames[item.Combo] then
										local cDef = nil
										for _, d in ipairs(_comboDefs) do
											if d.name == item.Combo then cDef = d break end
										end
										if cDef and _comboMatchesColorFilter(cDef, filt) then
											local needBee = item.Bee
											local needGift = item.Gifted == true
											-- Prefer pure swap from a free donor bee in your hive
											local donor = nil
											for _, dc in ipairs(byType[needBee] or {}) do
												if dc.key ~= cell.key and not lockedKeys[dc.key] and (not needGift or dc.gifted) then
													donor = dc
													break
												end
											end
											local dedup = cDef.name .. ":" .. (donor and "S" or "R")
											if not seenKey[dedup] then
												if donor then
													seenKey[dedup] = true
													table.insert(plans, {
														kind = "swap1",
														changes = 1,
														replaces = 0,
														score = 10 + (cDef.total or 3),
														combo = cDef,
														ops = {{type = "swap", from = donor, to = cell, needBee = needBee}},
														keepCells = {},
													})
												elseif not _isProtected(cell, true) then
													seenKey[dedup] = true
													table.insert(plans, {
														kind = "replace1",
														changes = 1,
														replaces = 1,
														score = 100 + _replaceCostScore(cell),
														combo = cDef,
														ops = {{type = "replace", slot = cell, needBee = needBee, needGifted = needGift}},
														keepCells = {},
													})
												end
											end
										end
									end
								end
							end
						end
					end
				end
				-- 3) Exact shape / placement matcher for 1-bee AND 2-bee plans (non-overlapping with active combos)
				for _, combo in ipairs(_comboDefs) do
					if activeNames[combo.name] or not _comboMatchesColorFilter(combo, filt) then continue end
					if combo.placements and #combo.placements > 0 and combo.slotsRel then
						local bestPlan = nil
						for _, placement in ipairs(combo.placements) do
							local mismatches = {}
							local matchedCells = {}
							local blocked = false
							for i, pl in ipairs(placement) do
								local rel = combo.slotsRel[i]
								if rel and type(pl) == "table" then
									local sk = _slotKey(pl[1], pl[2])
									if lockedKeys[sk] then blocked = true break end
									local cur = cellMap[sk]
									if not cur then blocked = true break end
									local typeOk = (cur.name == rel.bee)
									local giftOk = (not rel.gifted) or cur.gifted
									if typeOk and giftOk then
										table.insert(matchedCells, cur)
									else
										table.insert(mismatches, {slot = cur, needBee = rel.bee, needGifted = rel.gifted})
										if #mismatches > maxCh then blocked = true break end
									end
								end
							end
							if not blocked and #mismatches >= 1 and #mismatches <= maxCh then
								local usedDonors = {}
								for _, mc in ipairs(matchedCells) do usedDonors[mc.key] = true end
								for _, mm in ipairs(mismatches) do usedDonors[mm.slot.key] = true end
								local ops = {}
								local repCount = 0
								local cost = 0
								local feasible = true
								for _, mm in ipairs(mismatches) do
									local donor = nil
									for _, dc in ipairs(byType[mm.needBee] or {}) do
										if not lockedKeys[dc.key] and not usedDonors[dc.key] and (not mm.needGifted or dc.gifted) then
											donor = dc
											break
										end
									end
									if donor then
										usedDonors[donor.key] = true
										table.insert(ops, {type = "swap", from = donor, to = mm.slot, needBee = mm.needBee})
										cost += 12
									else
										if _isProtected(mm.slot, true) then
											feasible = false
											break
										end
										repCount += 1
										table.insert(ops, {type = "replace", slot = mm.slot, needBee = mm.needBee, needGifted = mm.needGifted})
										cost += 100 + _replaceCostScore(mm.slot)
									end
								end
								if feasible then
									local kindTag = (#ops == 1 and repCount == 0 and "swap1")
										or (#ops == 1 and "replace1")
										or (repCount == 0 and "swap2")
										or (repCount == 1 and "mixed2")
										or "replace2"
									local sc = cost + (#ops - 1) * 18
									if not bestPlan or sc < bestPlan.score then
										bestPlan = {
											kind = kindTag,
											changes = #ops,
											replaces = repCount,
											score = sc,
											combo = combo,
											ops = ops,
											keepCells = matchedCells,
										}
									end
								end
							end
						end
						if bestPlan and not seenKey[combo.name .. ":" .. bestPlan.kind] then
							seenKey[combo.name .. ":" .. bestPlan.kind] = true
							table.insert(plans, bestPlan)
						end
					elseif not combo.placements then
						-- Fallback generic cluster matcher for non-HiveCombos defs
						local missing, missTotal = _comboMissingForHive(combo, counts)
						if missTotal == 0 and not activeNames[combo.name] then
							table.insert(active, {kind = "active", combo = combo, cells = {}, ops = {}})
						elseif missTotal >= 1 and missTotal <= maxCh then
							local ops, usedSlot = {}, {}
							local feasible = true
							local cost = 0
							for bt, dCnt in missing do
								for _ = 1, dCnt do
									local bestSlot, bestSc = nil, math.huge
									for _, c in ipairs(listCells) do
										if not usedSlot[c.key] and not lockedKeys[c.key] and not _isProtected(c, true) then
											if not combo.req[c.name] or (counts[c.name] or 0) > (combo.req[c.name] or 0) then
												local sc = _replaceCostScore(c) - (((counts[c.name] or 0) > 1) and 3 or 0)
												if sc < bestSc then bestSc = sc bestSlot = c end
											end
										end
									end
									if not bestSlot then feasible = false break end
									usedSlot[bestSlot.key] = true
									table.insert(ops, {type = "replace", slot = bestSlot, needBee = bt})
									cost += 100 + bestSc
								end
								if not feasible then break end
							end
							if feasible and #ops > 0 then
								table.insert(plans, {
									kind = (#ops == 1) and "replace1" or "replace2",
									changes = #ops,
									replaces = #ops,
									score = cost,
									combo = combo,
									ops = ops,
									keepCells = {},
								})
							end
						end
					end
				end
				table.sort(plans, function(a, b)
					if a.score ~= b.score then return a.score < b.score end
					return tostring(a.combo.name) < tostring(b.combo.name)
				end)
				local capped = {}
				for i = 1, math.min(#plans, 45) do capped[i] = plans[i] end
				return active, capped, #listCells
			end

			-- ===== Rune Spawn Alert (Draggable multi-row window showing only YOUR activatable events: field + remaining time) =====
			local runeFolder = v3816("Rune Spawn Alert", tab)
			if type(t12.options) ~= "table" then t12.options = {} end
			if t12.options.runeComboAlert == nil then t12.options.runeComboAlert = true end
			local runeStatusLbl = v3814("Activatable: None", runeFolder, true)
			local runeSettings = {
				enabled = v3818("Rune Spawn Alert", runeFolder, function(on)
					if _G.AtlasSavePreset then _G.AtlasSavePreset() end
					if not on and _G._AtlasHideRuneBanner then pcall(_G._AtlasHideRuneBanner) end
				end, t12.options, "runeComboAlert", {
					Tooltip = "Shows a draggable RUNES window listing only runes,\nwith field name, Ready/Not Ready status, and remaining time."
				}),
			}
			if t8 then t8.runeAlert = runeSettings end
			local _runeGui = nil
			local _runeCard = nil
			local _runeListFrame = nil
			local _runeRowPool = {} -- key -> {frame, fieldLbl, timeLbl, sep}
			local _runeDragConns = {}
			local _runeDragging = false
			local _runeHasAuthList = false
			local _runeCustomPos = nil
			if type(t12.options.runeBannerPos) == "table" then
				local sx = tonumber(t12.options.runeBannerPos.x)
				local sy = tonumber(t12.options.runeBannerPos.y)
				if sx and sy then _runeCustomPos = Vector2.new(sx, sy) end
			end
			local _runeDismissed = setmetatable({}, {__mode = "k"})
			local _runeDismissedStr = {}
			local _activeRunes = {} -- inst or string key -> {field, pos, spawnedAt, expiresClock, isText, fromList, id}
			local _ROW_H = 22
			local _ROW_GAP = 1
			local _HDR_H = 24
			local _PAD_B = 4
			local _CARD_W = 280
			local _MAX_ROWS_VISIBLE = 6
			local function _getRuneGuiParent()
				local okC, cg = pcall(function() return game:GetService("CoreGui") end)
				if okC and cg then return cg end
				return LocalPlayer:FindFirstChild("PlayerGui")
			end
			local function _getRuneViewportSize(sg)
				if sg and sg.AbsoluteSize and sg.AbsoluteSize.X > 100 and sg.AbsoluteSize.Y > 100 then
					return sg.AbsoluteSize
				end
				local okV, vp = pcall(function()
					local cam = workspace.CurrentCamera
					return cam and cam.ViewportSize
				end)
				if okV and vp and vp.X > 100 and vp.Y > 100 then return vp end
				return Vector2.new(1280, 720)
			end
			local function _clampBannerPos(x, y, w, h, sg)
				local vp = _getRuneViewportSize(sg)
				local maxX = math.max(4, vp.X - w - 4)
				local maxY = math.max(4, vp.Y - h - 4)
				return math.clamp(x, 4, maxX), math.clamp(y, 4, maxY)
			end
			local function _serverNow()
				local ok, t = pcall(function()
					return workspace:GetServerTimeNow()
				end)
				if ok and type(t) == "number" and t > 1e8 then return t end
				return os.time()
			end
			local function _formatRemaining(sec)
				if type(sec) ~= "number" then return "--:--" end
				if sec <= 0 then return "00:00" end
				local s = math.ceil(sec)
				if s >= 3600 then
					return string.format("%d:%02d:%02d", math.floor(s / 3600), math.floor((s % 3600) / 60), s % 60)
				end
				return string.format("%02d:%02d", math.floor(s / 60), s % 60)
			end
			local function _parseTimerString(txt)
				if type(txt) ~= "string" or txt == "" then return nil end
				local h, m, s = string.match(txt, "(%d+):(%d%d):(%d%d)")
				if h and m and s then
					return (tonumber(h) or 0) * 3600 + (tonumber(m) or 0) * 60 + (tonumber(s) or 0)
				end
				local m2, s2 = string.match(txt, "(%d+):(%d%d)")
				if m2 and s2 then
					return (tonumber(m2) or 0) * 60 + (tonumber(s2) or 0)
				end
				return nil
			end
			local function _isOwnedByOtherPlayer(target)
				if not target then return false end
				local myId = LocalPlayer and LocalPlayer.UserId or nil
				local myName = LocalPlayer and LocalPlayer.Name and string.lower(LocalPlayer.Name) or nil
				local myDisp = LocalPlayer and LocalPlayer.DisplayName and string.lower(LocalPlayer.DisplayName) or nil
				local ownerKeys = {"Owner", "OwnerId", "OwnerUserId", "UserId", "Player", "PlayerName", "ForPlayer", "TargetPlayer"}
				local function checkVal(v)
					if v == nil then return false end
					local tv = typeof(v)
					if tv == "Instance" then
						if v:IsA("Player") and LocalPlayer and v ~= LocalPlayer then return true end
					elseif tv == "number" then
						if myId and myId ~= 0 and v ~= 0 and v ~= myId then return true end
					elseif tv == "string" then
						local lv = string.lower(v)
						if lv ~= "" and myName and lv ~= myName and (not myDisp or lv ~= myDisp) then
							return true
						end
					end
					return false
				end
				if type(target) == "table" then
					for _, k in ipairs(ownerKeys) do
						if checkVal(target[k]) then return true end
					end
				elseif typeof(target) == "Instance" then
					local ok, bad = pcall(function()
						for _, k in ipairs(ownerKeys) do
							if checkVal(target:GetAttribute(k)) then return true end
						end
						return false
					end)
					if ok and bad then return true end
				end
				return false
			end
			local function _findFieldInText(txt)
				if type(txt) ~= "string" or txt == "" then return nil end
				local low = string.lower(txt)
				if type(t13) == "table" then
					for fName in t13 do
						if type(fName) == "string" and string.find(low, string.lower(fName), 1, true) then
							return fName
						end
					end
					for fName in t13 do
						if type(fName) == "string" then
							local short = fName:gsub("%s+Field$", ""):gsub("%s+Patch$", ""):gsub("%s+Forest$", "")
							if #short >= 4 and string.find(low, string.lower(short), 1, true) then
								return fName
							end
						end
					end
				end
				return nil
			end
			local function _isRuneSleepingText(txt)
				if type(txt) ~= "string" or txt == "" then return false end
				local low = string.lower(txt)
				local sleepingWords = {
					"sleeping", "silent", "closed", "not ready", "cooldown", "locked",
					"change shape in", "robo bear", "спит", "перезаряд", "недоступ"
				}
				for _, sw in ipairs(sleepingWords) do
					if string.find(low, sw, 1, true) then return true end
				end
				return false
			end
			local function _isRuneSpawnText(txt)
				if type(txt) ~= "string" or txt == "" then return false end
				if _isRuneSleepingText(txt) then return false end
				local low = string.lower(txt)
				if not (string.find(low, "rune", 1, true) or string.find(low, "руна", 1, true) or string.find(low, "рун", 1, true)) then
					return false
				end
				-- Exclude non-spawn pickup/reward/UI/cooldown messages
				local blocked = {"shard", "+1", "+2", "+3", "sticker", "bought", "crafted", "quest", "combo", "rank", "reward", "prune", "equipped", "sleep", "timer", "change shape"}
				for _, bw in ipairs(blocked) do
					if string.find(low, bw, 1, true) then return false end
				end
				return true
			end
			local _RunesMod = nil
			pcall(function()
				for _, mName in ipairs({"Runes", "RuneUtil", "RuneModule"}) do
					local rm = ReplicatedStorage:FindFirstChild(mName)
					if not rm and ReplicatedStorage:FindFirstChild("Modules") then
						rm = ReplicatedStorage.Modules:FindFirstChild(mName)
					end
					if rm and rm:IsA("ModuleScript") then
						local okM, mod = pcall(require, rm)
						if okM and type(mod) == "table" then _RunesMod = mod; break end
					end
				end
			end)
			local _runeCdCache = {} -- normPosKey -> {onCd = bool, closed = bool, activatable = bool, expiresClock = num|nil, ts = number}
			local function _runePosKey(pos)
				if not pos then return nil end
				return string.format("%d,%d,%d", math.floor(pos.X / 8 + 0.5), math.floor(pos.Y / 8 + 0.5), math.floor(pos.Z / 8 + 0.5))
			end
			local function _getEventsClientCall()
				local evInst = Events or (ReplicatedStorage and ReplicatedStorage:FindFirstChild("Events"))
				if not evInst then return nil, nil end
				if type(evInst) == "table" and type(evInst.ClientCall) == "function" then
					return evInst.ClientCall, evInst
				end
				if typeof(evInst) == "Instance" and evInst:IsA("ModuleScript") then
					local evMod = _AtlasCore.SafeRequire(evInst)
					if not evMod then
						if _AtlasCore.ModuleCache then _AtlasCore.ModuleCache[evInst] = nil end
						local okR, resR = pcall(require, evInst)
						if okR and type(resR) == "table" then
							evMod = resR
							if _AtlasCore.ModuleCache then _AtlasCore.ModuleCache[evInst] = resR end
						end
					end
					if type(evMod) == "table" and type(evMod.ClientCall) == "function" then
						return evMod.ClientCall, evMod
					end
				end
				return nil, nil
			end
			local function _readInstMeta(inst)
				local meta = {}
				if not inst or typeof(inst) ~= "Instance" then return meta end
				local function _pull(node, depth)
					if not node or depth > 2 then return end
					pcall(function()
						for k, v in pairs(node:GetAttributes()) do
							if meta[k] == nil then meta[k] = v end
						end
					end)
					pcall(function()
						for _, ch in ipairs(node:GetChildren()) do
							if ch:IsA("ValueBase") then
								if meta[ch.Name] == nil then
									meta[ch.Name] = ch.Value
								end
							elseif depth < 2 and (ch:IsA("Folder") or ch:IsA("Configuration")) then
								_pull(ch, depth + 1)
							end
						end
					end)
				end
				_pull(inst, 0)
				return meta
			end
			local function _extractExpiresClock(entry, obj, nowClk, nowEpoch)
				local relKeys = {"TimeLeft", "Remaining", "RemainingTime", "ExpiresIn", "WindowLeft", "ActiveLeft", "DespawnIn", "OpenLeft", "DurationLeft", "TimeRemaining", "WindowRemaining", "ActivationLeft", "TimeToActivate"}
				local absKeys = {"ExpiresAt", "ExpireTime", "Expire", "EndTime", "EndsAt", "End", "CloseTime", "CloseAt", "ClosesAt", "DespawnTime", "DespawnAt", "WindowEnd", "OpenUntil", "AvailableUntil", "ActiveUntil", "NextChange", "NextShape", "ShapeChangeAt", "ShapeChangeTime", "ChangeAt", "ChangeTime"}
				local startKeys = {"StartTime", "SpawnedAt", "SpawnTime", "OpenedAt", "OpenTime", "CreatedAt", "Timestamp"}
				local durKeys = {"Duration", "ActiveTime", "OpenDuration", "LifeTime", "Lifetime", "MaxAge", "WindowDuration"}
				local function fromGetter(getVal)
					for _, k in ipairs(relKeys) do
						local v = tonumber(getVal(k))
						if v ~= nil then
							if v <= 0 then return 0 end
							return nowClk + v
						end
					end
					for _, k in ipairs(absKeys) do
						local v = tonumber(getVal(k))
						if v ~= nil and v > 0 then
							local rem = (v > 1e8) and (v - nowEpoch) or v
							if rem <= 0 then return 0 end
							return nowClk + rem
						end
					end
					local st, du = nil, nil
					for _, k in ipairs(startKeys) do
						local v = tonumber(getVal(k))
						if v and v > 1e8 then st = v; break end
					end
					if st then
						for _, k in ipairs(durKeys) do
							local v = tonumber(getVal(k))
							if v and v > 0 then du = v; break end
						end
						if du then
							local rem = (st + du) - nowEpoch
							if rem <= 0 then return 0 end
							return nowClk + rem
						end
					end
					return nil
				end
				if type(entry) == "table" then
					local exp = fromGetter(function(k) return entry[k] end)
					if exp ~= nil then return exp end
					for _, nk in ipairs({"PlayerState", "UserState", "PlayerData", "Timer", "Info", "Data", "Meta"}) do
						if type(entry[nk]) == "table" then
							local expN = fromGetter(function(k) return entry[nk][k] end)
							if expN ~= nil then return expN end
						end
					end
					if _RunesMod then
						for _, fn in ipairs({"GetTimeLeft", "GetRemainingTime", "GetWindowLeft"}) do
							if type(_RunesMod[fn]) == "function" then
								local okR, val = pcall(_RunesMod[fn], entry)
								if okR and type(val) == "number" then
									return (val <= 0) and 0 or (nowClk + val)
								end
							end
						end
					end
				end
				-- Purely non-GUI: attributes & ValueBase children only (no TextLabel / GUI scraping)
				if obj and typeof(obj) == "Instance" then
					local meta = _readInstMeta(obj)
					local expA = fromGetter(function(k) return meta[k] end)
					if expA ~= nil then return expA end
				end
				return nil
			end
			local function _stripRichText(s)
				if type(s) ~= "string" then return "" end
				return (s:gsub("<[^>]->", ""):gsub("^%s+", ""):gsub("%s+$", ""))
			end
			local function _isReddishTextColor(col)
				if typeof(col) ~= "Color3" then return false end
				return col.R > 0.72 and col.G < 0.45 and col.B < 0.45
			end
			local function _readTimerGuiText(inst)
				if not inst or typeof(inst) ~= "Instance" then return nil, nil, false, false end
				local bestSecs, bestTxt, bestIsSleep, hasSleepWord, hasRed = nil, nil, false, false, false
				local ok = pcall(function()
					for _, d in ipairs(inst:GetDescendants()) do
						if d:IsA("TextLabel") or d:IsA("TextButton") then
							local vis = true
							pcall(function()
								if d.Visible == false then vis = false end
								local guiAnc = d:FindFirstAncestorWhichIsA("LayerCollector")
								if guiAnc and guiAnc.Enabled == false then vis = false end
							end)
							if vis then
								local raw = _stripRichText(d.Text)
								if raw ~= "" then
									local low = string.lower(raw)
									if not string.find(low, "change shape", 1, true) and not string.find(low, "shape in", 1, true) then
										local isSl = _isRuneSleepingText(raw)
										local isRd = _isReddishTextColor(d.TextColor3)
										local ps = _parseTimerString(raw)
										if isSl then hasSleepWord = true end
										if ps and ps > 0 then
											if isRd then hasRed = true end
											if not bestSecs or (isSl and not bestIsSleep) or ((isSl == bestIsSleep) and ps > bestSecs) then
												bestSecs = ps
												bestTxt = raw
												bestIsSleep = isSl
											end
										elseif not bestTxt and isSl then
											bestTxt = raw
										end
									end
								end
							end
						end
					end
				end)
				if not ok then return nil, nil, false, false end
				return bestSecs, bestTxt, hasSleepWord, hasRed
			end
			local function _readRuneOwnGuiState(inst)
				if not inst or typeof(inst) ~= "Instance" then return nil, false, false, nil end
				local secs, txt, hasSleep, hasRed = _readTimerGuiText(inst)
				local isCd = hasSleep or hasRed or (secs ~= nil and secs > 960)
				local isWin = (not isCd) and (secs ~= nil and secs > 0 and secs <= 960)
				return secs, isCd, isWin, txt
			end
			local function _evalNonGuiTimerMeta(meta, objName, nowEpoch)
				local secs = nil
				local isCd = false
				local isWindow = false
				local nl = string.lower(tostring(objName or ""))
				if string.find(nl, "sleep", 1, true) or string.find(nl, "cool", 1, true) or string.find(nl, "cd", 1, true) or string.find(nl, "perm", 1, true) then
					isCd = true
				elseif string.find(nl, "expire", 1, true) or string.find(nl, "open", 1, true) or string.find(nl, "window", 1, true) or string.find(nl, "active", 1, true) or string.find(nl, "temp", 1, true) or string.find(nl, "rand", 1, true) then
					isWindow = true
				end
				if type(meta) ~= "table" then return secs, isCd, isWindow end
				if meta.Sleeping == true or meta.IsSleeping == true or meta.Asleep == true or meta.OnCooldown == true or meta.InCooldown == true or meta.Closed == true or meta.Used == true or meta.Ready == false then
					isCd = true
				end
				if meta.Temporary == true or meta.IsTemporary == true or meta.Temp == true or meta.Random == true or meta.IsRandom == true or meta.Wild == true then
					isWindow = true
				end
				for _, ck in ipairs({"CooldownLeft", "CDLeft", "CdLeft", "SleepLeft", "TimeUntilReady", "CooldownRemaining", "NextReadyIn"}) do
					local cv = tonumber(meta[ck])
					if cv and cv > 0 then
						secs = cv
						isCd = true
						break
					end
				end
				if not secs then
					for _, ek in ipairs({"ReadyAt", "CooldownEnd", "CooldownUntil", "SleepUntil", "SleepEnd", "WakeAt", "NextReady", "NextUse", "NextActivate"}) do
						local ev = tonumber(meta[ek])
						if ev and ev > 1e8 and ev > nowEpoch then
							secs = ev - nowEpoch
							isCd = true
							break
						end
					end
				end
				if not secs then
					local lu = tonumber(meta.LastUsed or meta.UsedAt or meta.ActivatedAt or meta.LastActivated or meta.PressedAt)
					if lu and lu > 1e8 then
						local dur = tonumber(meta.Cooldown or meta.CD or meta.CooldownTime or meta.CooldownDuration) or 7200
						if (lu + dur) > nowEpoch then
							secs = (lu + dur) - nowEpoch
							isCd = true
						end
					end
				end
				if not secs then
					for _, ek in ipairs({"ExpiresAt", "ExpireTime", "EndTime", "EndsAt", "DespawnAt", "CloseAt", "ClosesAt", "AvailableUntil", "ActiveUntil"}) do
						local ev = tonumber(meta[ek])
						if ev and ev > 1e8 and ev > nowEpoch then
							secs = ev - nowEpoch
							isWindow = true
							break
						end
					end
				end
				if not secs then
					for _, rk in ipairs({"Remaining", "TimeLeft", "WindowLeft", "ActiveLeft", "ExpiresIn"}) do
						local rv = tonumber(meta[rk])
						if rv and rv > 0 then
							secs = rv
							if rv <= 960 and not isCd then isWindow = true end
							break
						end
					end
				end
				return secs, isCd, isWindow
			end
			local function _classifyTimerObject(tObj, meta, nowEpoch)
				local secs, isCdMeta, isWinMeta = _evalNonGuiTimerMeta(meta, tObj.Name, nowEpoch)
				local guiSecs, guiTxt, guiSleep, guiRed = _readTimerGuiText(tObj)
				if guiSecs and (not secs or guiSecs > secs) then
					secs = guiSecs
				end
				-- Explicit sleep/CD metadata, sleep text, reddish CD color, or remaining time > 16 min => perm 2h cooldown
				local isCd = isCdMeta or guiSleep or guiRed or (secs ~= nil and secs > 960)
				-- Explicit window/temp metadata or remaining time <= 16 min (without CD/sleep indicators) => temp 15m active window
				local isWin = (not isCd) and (isWinMeta or (secs ~= nil and secs > 0 and secs <= 960))
				local kind = nil
				if isCd then
					kind = "perm"
				elseif isWin then
					kind = "temp"
				end
				return secs, isCd, isWin, kind, guiTxt
			end
			local function _hasPlayerTimerNear(pos, fieldName)
				local timersFld = workspace:FindFirstChild("PlayerRuneTimers")
				if not timersFld then return false, nil end
				local fl = (type(fieldName) == "string" and fieldName ~= "") and string.lower((fieldName:gsub("%s+Field$", ""):gsub("%s+Patch$", ""))) or nil
				local nowEpoch = _serverNow()
				local okTm, nearTimer, nearSecs = pcall(function()
					for _, tObj in ipairs(timersFld:GetChildren()) do
						local tp = nil
						if tObj:IsA("BasePart") then tp = tObj.Position
						elseif tObj:IsA("Model") then tp = tObj:GetPivot().Position end
						local meta = _readInstMeta(tObj)
						local matched = false
						if pos and tp and (tp - pos).Magnitude < 42 then
							matched = true
						elseif fl then
							local fMeta = string.lower(tostring(meta.Field or meta.Location or ""))
							local nLow = string.lower(tObj.Name or "")
							if (fMeta ~= "" and string.find(fMeta, fl, 1, true)) or string.find(nLow, fl, 1, true) then
								matched = true
							end
						end
						if matched then
							local secs, isCd = _classifyTimerObject(tObj, meta, nowEpoch)
							-- ONLY treat confirmed cooldowns as sleeping/CD; never mark 15m temp window (<= 960s) or ambiguous timers as CD!
							if isCd then
								return true, secs
							end
						end
					end
					return false, nil
				end)
				return (okTm and nearTimer == true) or false, (okTm and nearSecs) or nil
			end
			local function _classifyRuneKind(entry, obj, field, pos, expiresClock, cdLeft, nowClk, nowEpoch)
				local function fromTbl(tbl)
					if type(tbl) ~= "table" then return nil end
					if tbl.Permanent == true or tbl.IsPermanent == true or tbl.Perm == true or tbl.Badge == true or tbl.Home == true or tbl.HasCooldown == true or tbl.Static == true or tbl.Fixed == true or tbl.Always == true then
						return "perm"
					end
					if tbl.Temporary == true or tbl.IsTemporary == true or tbl.Temp == true or tbl.Random == true or tbl.IsRandom == true or tbl.Wild == true or tbl.Natural == true or tbl.Seasonal == true or tbl.EventSpawn == true or tbl.Spawned == true then
						return "temp"
					end
					for _, sk in ipairs({"Type", "Kind", "RuneKind", "RuneType", "Category", "Source", "Tier", "SpawnType", "Mode", "Name"}) do
						local sv = tbl[sk]
						if type(sv) == "string" then
							local ls = string.lower(sv)
							if string.find(ls, "perm", 1, true) or string.find(ls, "fixed", 1, true) or string.find(ls, "badge", 1, true) or string.find(ls, "combo", 1, true) or string.find(ls, "static", 1, true) or string.find(ls, "2h", 1, true) or string.find(ls, "home", 1, true) or string.find(ls, "const", 1, true) then
								return "perm"
							end
							if string.find(ls, "temp", 1, true) or string.find(ls, "rand", 1, true) or string.find(ls, "wild", 1, true) or string.find(ls, "natural", 1, true) or string.find(ls, "15m", 1, true) or string.find(ls, "bonus", 1, true) or string.find(ls, "extra", 1, true) or string.find(ls, "wander", 1, true) or string.find(ls, "rare", 1, true) then
								return "temp"
							end
						end
					end
					local cdDur = tonumber(tbl.Cooldown or tbl.CD or tbl.CooldownTime or tbl.CooldownDuration)
					if cdDur and cdDur >= 3600 then
						return "perm"
					end
					if tbl.LastUsed or tbl.LastPressed or tbl.UsedAt or tbl.ActivatedAt or tbl.ReadyAt or tbl.CooldownEnd or tbl.CooldownUntil or tbl.SleepUntil or tbl.CooldownLeft or tbl.SleepLeft then
						return "perm"
					end
					local lifeDur = tonumber(tbl.Duration or tbl.ActiveTime or tbl.OpenDuration or tbl.LifeTime or tbl.Lifetime or tbl.WindowDuration or tbl.MaxAge)
					if lifeDur and lifeDur >= 300 and lifeDur <= 1500 then
						return "temp"
					end
					return nil
				end
				if type(entry) == "table" then
					local k = fromTbl(entry)
					if k then return k end
					for _, nk in ipairs({"PlayerState", "UserState", "PlayerData", "CooldownData", "Timer", "Info", "Data", "Meta"}) do
						if type(entry[nk]) == "table" then
							local nkRes = fromTbl(entry[nk])
							if nkRes then return nkRes end
						end
					end
				end
				if obj and typeof(obj) == "Instance" then
					local m = _readInstMeta(obj)
					m.Name = obj.Name
					local okK = fromTbl(m)
					if okK then return okK end
				end
				-- Numeric timing rules:
				-- Any cooldown timer / sleep OR duration > 16m => Permanent (2h CD)
				if type(cdLeft) == "number" and cdLeft > 0 then
					return "perm"
				end
				-- Remaining active window <= 16m (960s) without cooldown => Temporary 15m spawn
				if type(expiresClock) == "number" and nowClk and expiresClock > nowClk then
					local rem = expiresClock - nowClk
					if rem > 0 and rem <= 960 then
						return "temp"
					end
				end
				return nil
			end
			local function _runeKindTag(kind)
				if kind == "perm" then return "2h" end
				if kind == "temp" then return "15m" end
				return nil
			end
			local function _scanAllPlayerRuneTimers()
				local results = {}
				local timersFld = workspace:FindFirstChild("PlayerRuneTimers")
				if not timersFld then return results end
				local nowEpoch = _serverNow()
				pcall(function()
					for _, tObj in ipairs(timersFld:GetChildren()) do
						local tp = nil
						if tObj:IsA("BasePart") then tp = tObj.Position
						elseif tObj:IsA("Model") then tp = tObj:GetPivot().Position end
						local meta = _readInstMeta(tObj)
						local secs, isCd, isWin, kind, guiTxt = _classifyTimerObject(tObj, meta, nowEpoch)
						if not kind then
							kind = _classifyRuneKind(meta, tObj, nil, tp, nil, isCd and secs or nil, os.clock(), nowEpoch)
						end
						-- Only emit timers that are actually classified as a cooldown OR an active temp window (<= 16m)
						-- Never fabricate a fake 2h cooldown from an ambiguous timerless instance!
						if (isCd or isWin) then
							local fieldName = _findFieldInText(tostring(meta.Field or meta.Location or "")) or _findFieldInText(tObj.Name)
							if not fieldName and tp and v67 then
								local okF, fn = pcall(v67, tp)
								if okF and type(fn) == "string" and fn ~= "" then fieldName = fn end
							end
							table.insert(results, {
								name = tObj.Name,
								pos = tp,
								field = fieldName,
								secs = secs,
								text = tostring(guiTxt or meta.State or meta.Field or tObj.Name),
								isCooldown = isCd,
								isWindow = isWin,
								runeKind = kind,
								isRed = false,
							})
						end
					end
				end)
				return results
			end
			local _wsSleepCache = { ts = -10, items = {} }
			local function _refreshWorkspaceSleepCache()
				local nowClk = os.clock()
				if (nowClk - _wsSleepCache.ts) < 2.0 then return _wsSleepCache.items end
				local items = {}
				local nowEpoch = _serverNow()
				pcall(function()
					for _, fn in ipairs({"PlayerRunes", "Runes", "RuneAnomalies", "Anomalies", "PlayerRuneTimers"}) do
						local fld = workspace:FindFirstChild(fn)
						if fld then
							for _, obj in ipairs(fld:GetChildren()) do
								if obj:IsA("BasePart") or obj:IsA("Model") or obj:IsA("Folder") then
									local meta = _readInstMeta(obj)
									local secs, isCd = _evalNonGuiTimerMeta(meta, obj.Name, nowEpoch)
									if isCd then
										local hp = nil
										if obj:IsA("BasePart") then hp = obj.Position
										elseif obj:IsA("Model") then hp = obj:GetPivot().Position end
										local fName = _findFieldInText(tostring(meta.Field or meta.Location or obj.Name))
										table.insert(items, {
											pos = hp,
											secs = secs,
											field = fName and string.lower(fName) or nil,
										})
									end
								end
							end
						end
					end
				end)
				_wsSleepCache.items = items
				_wsSleepCache.ts = nowClk
				return items
			end
			local function _findWorkspaceSleepInfo(pos, fieldName)
				local items = _refreshWorkspaceSleepCache()
				local found, secs = false, nil
				local fl = (type(fieldName) == "string" and fieldName ~= "") and string.lower((fieldName:gsub("%s+Field$", ""):gsub("%s+Patch$", ""))) or nil
				for _, it in ipairs(items) do
					local hit = false
					if pos and it.pos and (it.pos - pos).Magnitude <= 42 then
						hit = true
					elseif fl and it.field and string.find(it.field, fl, 1, true) then
						hit = true
					end
					if hit then
						found = true
						if it.secs and it.secs > 0 and (not secs or it.secs > secs) then
							secs = it.secs
						end
					end
				end
				return found, secs
			end
			local function _isTimeKeyName(k)
				if type(k) ~= "string" then return false end
				local lk = string.lower(k)
				local blocked = {"count", "level", "lvl", "shard", "combo", "rank", "max", "total", "bonus", "mult", "amount", "xp", "exp", "score", "tier", "index", "slot", "num", "size", "width", "height", "id"}
				for _, bw in ipairs(blocked) do
					if string.find(lk, bw, 1, true) then return false end
				end
				local good = {"cooldown", "cdleft", "cd_", "_cd", "sleep", "readyat", "nextready", "nextuse", "wakeat", "unlock", "until", "usedat", "lastused", "activatedat", "pressedat", "expire", "timeleft", "remaining"}
				for _, gw in ipairs(good) do
					if string.find(lk, gw, 1, true) then return true end
				end
				return lk == "cd"
			end
			local function _isRelativeCdKeyName(k)
				if type(k) ~= "string" then return false end
				local lk = string.lower(k)
				return string.find(lk, "left", 1, true) ~= nil or string.find(lk, "rem", 1, true) ~= nil or lk == "cdleft" or lk == "sleepleft"
			end
			local function _evalRuneCdRecord(v, nowEpoch, keyHint)
				if type(v) == "number" then
					if keyHint ~= nil and not _isTimeKeyName(tostring(keyHint)) then
						return false, 0, nil
					end
					if v > 1e8 and v > nowEpoch then
						local rem = v - nowEpoch
						return true, rem, (rem > 960 and "perm" or nil)
					end
					if v > 0 and v <= 86400 * 7 and (keyHint == nil or _isRelativeCdKeyName(tostring(keyHint))) then
						return true, v, (v > 960 and "perm" or nil)
					end
					return false, 0, nil
				elseif type(v) == "table" then
					local kHint = _classifyRuneKind(v, nil, nil, nil, nil, nil, os.clock(), nowEpoch)
					local cdLeft = 0
					local blocked = (v.Sleeping == true or v.IsSleeping == true or v.OnCooldown == true or v.Closed == true or v.Used == true or v.Ready == false)
					for _, ek in ipairs({"ReadyAt", "CooldownEnd", "CooldownUntil", "SleepUntil", "WakeAt", "NextReady"}) do
						local ev = tonumber(v[ek])
						if ev and ev > 1e8 and ev > nowEpoch then
							local rem = ev - nowEpoch
							if rem > cdLeft then cdLeft = rem end
							blocked = true
						end
					end
					local lu = tonumber(v.LastUsed or v.UsedAt or v.ActivatedAt or v.LastActivated or v.PressedAt)
					if lu and lu > 1e8 then
						local cdDur = tonumber(v.Cooldown or v.Duration or v.CD) or 7200
						if (lu + cdDur) > nowEpoch then
							local rem = (lu + cdDur) - nowEpoch
							if rem > cdLeft then cdLeft = rem end
							blocked = true
						end
						if not kHint and cdDur >= 3600 then kHint = "perm" end
					end
					for _, rk in ipairs({"CooldownLeft", "SleepLeft", "CDLeft"}) do
						local rv = tonumber(v[rk])
						if rv and rv > cdLeft then
							cdLeft = rv
							blocked = true
						end
					end
					if blocked then
						return true, cdLeft, kHint or "perm"
					end
					return false, 0, kHint
				end
				return false, 0, nil
			end
			local _statsRuneRootKeys = {"cooldowns", "itemcooldowns", "eventcooldowns", "passivecooldowns", "toytimes", "eventtimes", "timers", "fieldrunes", "fieldevents"}
			local function _isStatsRuneKey(sk)
				if type(sk) ~= "string" then return false end
				local ls = string.lower(sk)
				return string.find(ls, "rune", 1, true) ~= nil or string.find(ls, "anomal", 1, true) ~= nil
			end
			local function _checkStatsRuneCooldown(entry, loc, nowEpoch)
				local okS, stats = pcall(function() return u60(ClientStatCache.Get) end)
				if not okS or type(stats) ~= "table" then return false, 0, nil end
				local keys = {}
				if entry.ID ~= nil then table.insert(keys, entry.ID); table.insert(keys, tostring(entry.ID)) end
				if entry.Key ~= nil then table.insert(keys, entry.Key); table.insert(keys, tostring(entry.Key)) end
				if loc then
					table.insert(keys, loc)
					table.insert(keys, (loc:gsub("%s+Field$", ""):gsub("%s+Patch$", "")))
				end
				local keyLower = {}
				for _, ky in ipairs(keys) do
					keyLower[string.lower(tostring(ky))] = true
				end
				local visited = {}
				local function _search(tbl, depth, inRuneBranch)
					if type(tbl) ~= "table" or depth > 4 or visited[tbl] then return false, 0, nil end
					visited[tbl] = true
					for k, v in tbl do
						local kl = string.lower(tostring(k))
						local matchRune = inRuneBranch or _isStatsRuneKey(kl)
						if matchRune and keyLower[kl] then
							local blk, rem, kh = _evalRuneCdRecord(v, nowEpoch, k)
							if blk then return true, rem, kh end
						elseif _isStatsRuneKey(kl) and type(v) ~= "table" and loc then
							local fl = string.lower((loc:gsub("%s+Field$", ""):gsub("%s+Patch$", "")))
							if fl ~= "" and string.find(kl, fl, 1, true) then
								local blk, rem, kh = _evalRuneCdRecord(v, nowEpoch, k)
								if blk then return true, rem, kh end
							end
						end
						if type(v) == "table" and depth < 4 then
							local blk, rem, kh = _search(v, depth + 1, matchRune)
							if blk then return true, rem, kh end
						end
					end
					return false, 0, nil
				end
				for sk, sv in stats do
					if type(sk) == "string" and type(sv) == "table" then
						local ls = string.lower(sk)
						local directRune = _isStatsRuneKey(ls)
						local rootMatch = directRune
						if not rootMatch then
							for _, rk in ipairs(_statsRuneRootKeys) do
								if ls == rk then rootMatch = true; break end
							end
						end
						if rootMatch then
							local blk, rem, kh = _search(sv, 1, directRune)
							if blk then return true, rem, kh end
						end
					end
				end
				return false, 0, nil
			end
			local function _collectAllStatsRunes(nowClk, nowEpoch)
				local out = {}
				local okS, stats = pcall(function() return u60(ClientStatCache.Get) end)
				if not okS or type(stats) ~= "table" then return out end
				local visited = {}
				local function _walk(tbl, depth, parentKey, inRuneBranch)
					if type(tbl) ~= "table" or depth > 4 or visited[tbl] then return end
					visited[tbl] = true
					for k, v in tbl do
						local ks = tostring(k)
						local isR = inRuneBranch or _isStatsRuneKey(ks)
						if isR then
							local blk, rem, kh = _evalRuneCdRecord(v, nowEpoch, ks)
							if blk and rem and rem > 0 then
								local fName = _findFieldInText(ks) or (type(v) == "table" and _findFieldInText(tostring(v.Field or v.Location or v.Name or ""))) or nil
								local pos = (type(v) == "table") and _extractPosFromPayload(v) or nil
								if not fName and pos and v67 then
									local okF, fn = pcall(v67, pos)
									if okF and type(fn) == "string" and fn ~= "" then fName = fn end
								end
								if fName or (type(v) == "table" and v.ID ~= nil) then
									table.insert(out, {
										id = (type(v) == "table") and v.ID or ks,
										field = fName or ks,
										pos = pos,
										cdLeft = rem,
										runeKind = kh or "perm",
										source = parentKey,
									})
								end
							end
						end
						if type(v) == "table" and depth < 4 then
							_walk(v, depth + 1, parentKey .. "." .. ks, isR)
						end
					end
				end
				for sk, sv in stats do
					if type(sk) == "string" and type(sv) == "table" then
						local ls = string.lower(sk)
						local directRune = _isStatsRuneKey(ls)
						local rootMatch = directRune
						if not rootMatch then
							for _, rk in ipairs(_statsRuneRootKeys) do
								if ls == rk then rootMatch = true; break end
							end
						end
						if rootMatch then
							_walk(sv, 1, sk, directRune)
						end
					end
				end
				return out
			end
			local _loggedRuneShapeCount = 0
			local _loggedRuneShapeKeys = {}
			local function _isEntryActivatable(entry, pos, nowClk, nowEpoch, loc)
				if type(entry) ~= "table" then return false, nil, 0 end
				if _isOwnedByOtherPlayer(entry) then return false, nil, 0 end
				local _sKey = tostring(entry.ID or loc or "?")
				if _loggedRuneShapeCount < 3 and not _loggedRuneShapeKeys[_sKey] and t6 and t6.log then
					_loggedRuneShapeKeys[_sKey] = true
					_loggedRuneShapeCount += 1
					pcall(function()
						local kList = {}
						for k, v in entry do
							table.insert(kList, tostring(k) .. "=" .. (type(v) == "table" and "tbl" or tostring(v)))
						end
						table.sort(kList)
						t6.log("Rune payload [" .. _sKey .. "]: " .. table.concat(kList, ", "))
					end)
				end
				local function _checkTblBlocked(tbl)
					if type(tbl) ~= "table" then return false, 0 end
					if tbl.Closed == true or tbl.Sleeping == true or tbl.IsSleeping == true or tbl.Asleep == true
						or tbl.OnCooldown == true or tbl.CooldownActive == true or tbl.InCooldown == true
						or tbl.Dormant == true or tbl.Resting == true or tbl.Sealed == true or tbl.Locked == true
						or tbl.Disabled == true or tbl.Used == true or tbl.AlreadyUsed == true or tbl.Expired == true
						or tbl.Consumed == true or tbl.Inactive == true then
						return true, 0
					end
					if tbl.CanActivate == false or tbl.CanClaim == false or tbl.CanUse == false or tbl.CanPress == false
						or tbl.Available == false or tbl.Activatable == false or tbl.Ready == false
						or tbl.IsReady == false or tbl.Open == false or tbl.Opened == false
						or tbl.Active == false or tbl.IsActive == false or tbl.Enabled == false or tbl.Awake == false then
						return true, 0
					end
					for _, sk in ipairs({"State", "Status", "Phase", "Mode"}) do
						local sv = tbl[sk]
						if type(sv) == "string" then
							local ls = string.lower(sv)
							if string.find(ls, "sleep", 1, true) or string.find(ls, "asleep", 1, true)
								or string.find(ls, "silent", 1, true) or string.find(ls, "cooldown", 1, true)
								or string.find(ls, "on cooldown", 1, true) or string.find(ls, "locked", 1, true)
								or string.find(ls, "closed", 1, true) or string.find(ls, "waiting", 1, true)
								or string.find(ls, "inactive", 1, true) or string.find(ls, "sealed", 1, true)
								or string.find(ls, "dormant", 1, true) or string.find(ls, "resting", 1, true)
								or string.find(ls, "not ready", 1, true) or ls == "used" or ls == "idle" or ls == "cd" then
								return true, 0
							end
						end
					end
					local cdLeft = 0
					if _RunesMod then
						for _, fn in ipairs({"IsSleeping", "IsOnCooldown"}) do
							if type(_RunesMod[fn]) == "function" then
								local okR, val = pcall(_RunesMod[fn], tbl)
								if okR and val == true then return true, 0 end
							end
						end
						for _, fn in ipairs({"IsReady", "CanActivate"}) do
							if type(_RunesMod[fn]) == "function" then
								local okR, val = pcall(_RunesMod[fn], tbl)
								if okR and val == false then return true, 0 end
							end
						end
						if type(_RunesMod.GetCooldownLeft) == "function" then
							local okCd, val = pcall(_RunesMod.GetCooldownLeft, tbl.LastUsed or tbl.LastPressed or tbl.UsedAt, tbl.Cooldown or tbl.CD)
							if okCd and type(val) == "number" and val > cdLeft then cdLeft = val end
						end
					end
					local lastUsed = tonumber(tbl.LastUsed or tbl.LastPressed or tbl.UsedAt or tbl.ActivatedAt or tbl.PressedAt)
					if lastUsed and lastUsed > 1e8 then
						local dur = tonumber(tbl.Cooldown or tbl.CD or tbl.CooldownTime or tbl.CooldownDuration) or 7200
						if dur > 0 then
							local rem = (lastUsed + dur) - nowEpoch
							if rem > cdLeft then cdLeft = rem end
						end
					end
					for _, ck in ipairs({"CooldownLeft", "CDLeft", "CdLeft", "SleepLeft", "SleepTime", "TimeUntilReady", "CooldownRemaining", "NextReadyIn", "WaitLeft", "RestLeft"}) do
						local cv = tonumber(tbl[ck])
						if cv and cv > cdLeft then cdLeft = cv end
					end
					for _, ek in ipairs({"ReadyAt", "CooldownEnd", "CooldownUntil", "NextReady", "UnlockTime", "WakeAt", "WakeTime", "SleepUntil", "SleepEnd", "SleepEndTime", "OpenAt", "AvailableAt", "NextOpen", "NextActive", "NextUse", "NextActivate"}) do
						local ev = tonumber(tbl[ek])
						if ev and ev > 1e8 and (ev - nowEpoch) > cdLeft then
							cdLeft = ev - nowEpoch
						end
					end
					if cdLeft > 0 then return true, cdLeft end
					return false, 0
				end
				local blk, cd = _checkTblBlocked(entry)
				if blk then return false, nil, cd end
				for _, nk in ipairs({"PlayerState", "UserState", "PlayerData", "CooldownData", "Timer", "Info", "Data", "Meta"}) do
					if type(entry[nk]) == "table" then
						local nb, ncd = _checkTblBlocked(entry[nk])
						if nb then return false, nil, ncd end
					end
				end
				local stBlk, stCd = _checkStatsRuneCooldown(entry, loc, nowEpoch)
				if stBlk then return false, nil, stCd end
				local wsSleep, wsSecs = _findWorkspaceSleepInfo(pos, loc)
				if wsSleep then return false, nil, wsSecs or 0 end
				local expiresClock = _extractExpiresClock(entry, nil, nowClk, nowEpoch)
				if expiresClock == 0 or (expiresClock and expiresClock <= nowClk) then
					return false, nil, 0
				end
				return true, expiresClock, 0
			end
			local function _isInstOnCooldown(obj, pos, fieldName, isTempRune)
				if _isOwnedByOtherPlayer(obj) then return true end
				-- 1) Inspect attributes & ValueBase children
				local meta = _readInstMeta(obj)
				if meta.Closed == true or meta.Sleeping == true or meta.IsSleeping == true or meta.Asleep == true
					or meta.OnCooldown == true or meta.InCooldown == true or meta.Sealed == true or meta.Locked == true
					or meta.Disabled == true or meta.Used == true then
					return true
				end
				if meta.CanActivate == false or meta.Available == false or meta.Activatable == false or meta.Active == false or meta.Ready == false then
					return true
				end
				local _, isCdMeta = _evalNonGuiTimerMeta(meta, obj.Name, _serverNow())
				if isCdMeta then return true end
				local rem = tonumber(meta.Remaining)
				if rem and rem <= 0 then return true end
				-- 2) Check this rune's own BillboardGui/SurfaceGui (e.g. "Sleeping 49:44" or "7:35" temp timer)
				local _, guiIsCd, guiIsWin = _readRuneOwnGuiState(obj)
				if guiIsCd then return true end
				if guiIsWin or isTempRune then return false end
				-- 3) Check authoritative RuneEvent("List") cache if available
				if pos then
					local pk = _runePosKey(pos)
					local ce = pk and _runeCdCache[pk]
					if ce and (os.clock() - ce.ts) < 12 and ce.runeKind ~= "temp" then
						if ce.onCd or ce.closed or ce.activatable == false then return true end
					end
				end
				-- 4) Check confirmed cooldown timer in PlayerRuneTimers (ignores 15m temp window timers!)
				if _hasPlayerTimerNear(pos, fieldName) then return true end
				return false
			end
			local function _isRuneObject(obj)
				if not obj or typeof(obj) ~= "Instance" then return false end
				if not (obj:IsA("BasePart") or obj:IsA("Model")) then return false end
				if LocalPlayer and LocalPlayer.Character and obj:IsDescendantOf(LocalPlayer.Character) then return false end
				-- Ignore PlayerRuneTimers billboards themselves
				local tf = workspace:FindFirstChild("PlayerRuneTimers")
				if tf and (obj == tf or obj:IsDescendantOf(tf)) then return false end
				local okAttr, hasAttr = pcall(function()
					return obj:GetAttribute("Rune") ~= nil or obj:GetAttribute("RuneType") ~= nil or obj:GetAttribute("RuneID") ~= nil
				end)
				if not (okAttr and hasAttr) then
					local nm = string.lower(obj.Name)
					if not (string.find(nm, "rune", 1, true) or string.find(nm, "runeanomaly", 1, true)) then
						return false
					end
					local blocked = {"prune", "shard", "quest", "shop", "npc", "sticker", "board", "sign", "display", "hive", "ui", "gui", "button", "timer"}
					for _, bw in ipairs(blocked) do
						if string.find(nm, bw, 1, true) then return false end
					end
					local p = obj.Parent
					while p and p ~= workspace do
						local pn = string.lower(p.Name)
						if pn == "npcs" or pn == "shops" or pn == "honeycombs" or pn == "hiveplatforms" or pn == "flowers" or pn == "bees" or pn == "playerrunetimers" then
							return false
						end
						p = p.Parent
					end
					if obj:IsA("BasePart") and obj.Transparency >= 1 then
						return false
					end
				end
				-- Never drop sleeping/cooldown runes here — callers mark them Not Ready with live countdown instead!
				return true
			end
			local _runeIdCache = {} -- id/posKey -> {field, pos, onCd, closed, activatable, expiresClock, ts}
			local function _extractInstPos(inst)
				if not inst or typeof(inst) ~= "Instance" then return nil end
				local ok, p = pcall(function()
					if inst:IsA("BasePart") then return inst.Position end
					if inst:IsA("Attachment") then return inst.WorldPosition end
					if inst:IsA("Model") then
						if inst.PrimaryPart then return inst.PrimaryPart.Position end
						local bp = inst:FindFirstChildWhichIsA("BasePart", true)
						if bp then return bp.Position end
						return inst:GetPivot().Position
					end
					if inst:IsA("Folder") then
						local bp = inst:FindFirstChildWhichIsA("BasePart", true)
						if bp then return bp.Position end
					end
					return nil
				end)
				if ok and typeof(p) == "Vector3" then return p end
				return nil
			end
			local function _extractPosFromPayload(tbl)
				if type(tbl) ~= "table" then return nil end
				for _, k in ipairs({"CFrame", "cframe", "CF", "cf"}) do
					if typeof(tbl[k]) == "CFrame" then return tbl[k].Position end
				end
				for _, k in ipairs({"Position", "position", "Pos", "pos", "WorldPos"}) do
					if typeof(tbl[k]) == "Vector3" then return tbl[k] end
					if typeof(tbl[k]) == "CFrame" then return tbl[k].Position end
				end
				if type(tbl.X) == "number" and type(tbl.Z) == "number" then
					return Vector3.new(tbl.X, tonumber(tbl.Y) or 0, tbl.Z)
				end
				return nil
			end
			local function _shortFieldName(name)
				if type(name) ~= "string" then return name end
				return (name:gsub("%s+Field$", ""):gsub("%s+Patch$", ""))
			end
			local function _nearestLandmark(pos)
				if not pos then return nil, math.huge end
				local bestName, bestDist = nil, math.huge
				if type(t26) == "table" and #t26 > 0 then
					for _, z in ipairs(t26) do
						if z and z.min and z.max and type(z.name) == "string" then
							local cx = math.clamp(pos.X, z.min.X, z.max.X)
							local cz = math.clamp(pos.Z, z.min.Z, z.max.Z)
							local dx, dz = pos.X - cx, pos.Z - cz
							local dy = math.abs(pos.Y - ((z.min.Y + z.max.Y) * 0.5))
							local dist = math.sqrt(dx * dx + dz * dz) + (dy > 45 and (dy - 45) * 0.5 or 0)
							if dist < bestDist then
								bestDist = dist
								bestName = z.name
							end
						end
					end
				end
				local fz = workspace:FindFirstChild("FlowerZones")
				if fz and (not bestName or bestDist > 60) then
					pcall(function()
						for _, part in ipairs(fz:GetChildren()) do
							if part:IsA("BasePart") then
								local p = part.Position
								local s = part.Size * 0.5
								local dx = math.max(0, math.abs(pos.X - p.X) - s.X)
								local dz = math.max(0, math.abs(pos.Z - p.Z) - s.Z)
								local dist = math.sqrt(dx * dx + dz * dz)
								if dist < bestDist then
									bestDist = dist
									bestName = part.Name
								end
							end
						end
					end)
				end
				if bestName and bestDist <= 42 then
					return bestName, bestDist
				end
				local lmName, lmDist = nil, math.huge
				for _, folderName in ipairs({"NPCs", "Toys", "Shops"}) do
					local fld = workspace:FindFirstChild(folderName)
					if fld then
						pcall(function()
							for _, ch in ipairs(fld:GetChildren()) do
								local cp = _extractInstPos(ch)
								if cp then
									local d = (cp - pos).Magnitude
									if d < lmDist then
										lmDist = d
										lmName = ch.Name
									end
								end
							end
						end)
					end
				end
				if lmName and lmDist <= 48 and lmDist < bestDist then
					return "Near " .. lmName, lmDist
				end
				if bestName and bestDist <= 160 then
					return "Near " .. _shortFieldName(bestName), bestDist
				end
				return bestName, bestDist
			end
			local function _resolveRuneLocation(sourceText, inst, explicitPos)
				local pos = explicitPos or _extractInstPos(inst)
				local fieldName = _findFieldInText(sourceText)
				if not fieldName and pos and v67 then
					local okF, fn = pcall(v67, pos)
					if okF and type(fn) == "string" and fn ~= "" then fieldName = fn end
				end
				if not fieldName and pos then
					local lm, dist = _nearestLandmark(pos)
					if lm and dist <= 220 then
						fieldName = lm
					else
						fieldName = string.format("X:%d Z:%d", math.floor(pos.X + 0.5), math.floor(pos.Z + 0.5))
					end
				end
				return fieldName, pos
			end
			local function _clearRuneDragConns()
				for _, c in ipairs(_runeDragConns) do
					if c and c.Disconnect then pcall(function() c:Disconnect() end) end
				end
				table.clear(_runeDragConns)
				_runeDragging = false
			end
			local function _hideRuneBanner()
				_clearRuneDragConns()
				table.clear(_runeRowPool)
				_runeListFrame = nil
				pcall(function()
					if _runeGui and _runeGui.Parent then
						local sg = _runeGui
						_runeGui, _runeCard = nil, nil
						sg:Destroy()
					else
						_runeGui, _runeCard = nil, nil
					end
				end)
			end
			_G._AtlasHideRuneBanner = _hideRuneBanner
			local function _isAlertKeyAlive(k, info)
				if not info then return false end
				local nowClk = os.clock()
				if info.fromList then
					-- Authoritative entry dies if the list stops refreshing it
					if info.spawnedAt and (nowClk - info.spawnedAt) > 15 then return false end
					return true
				end
				if info.expiresClock and info.expiresClock <= nowClk then
					return false
				end
				-- Keep PlayerRuneTimers / cooldown runes visible as Not Ready instead of deleting them!
				if info.isTimerBacked or info.isPromptBacked then
					if info.sleepOverrideUntil and nowClk < info.sleepOverrideUntil then
						return true
					end
					if info.spawnedAt and (nowClk - info.spawnedAt) <= 45 then
						return true
					end
					return false
				end
				if info.isText then
					if _runeHasAuthList and not info.keepWithList then return false end
					if info.spawnedAt and (nowClk - info.spawnedAt) > 25 then return false end
					return true
				end
				if typeof(k) ~= "Instance" or k.Parent == nil then return false end
				local liveExp = _extractExpiresClock(nil, k, nowClk, _serverNow())
				if liveExp == 0 or (liveExp and liveExp <= nowClk) then return false end
				if liveExp then info.expiresClock = liveExp end
				return true
			end
			local function _isAlertDismissed(k, info)
				if type(k) == "string" or (info and info.isText) then
					return _runeDismissedStr[tostring(k)] == true
				end
				return _runeDismissed[k] == true
			end
			local function _buildVisibleEntries()
				local nowClk = os.clock()
				local listEntries = {}
				local instEntries = {}
				local textEntries = {}
				for k, info in _activeRunes do
					if not _isAlertKeyAlive(k, info) then
						_activeRunes[k] = nil
						if type(k) == "string" then _runeDismissedStr[k] = nil end
					elseif info.fromList then
						table.insert(listEntries, {key = tostring(k), rawKey = k, info = info})
					elseif not info.isText then
						table.insert(instEntries, {key = tostring(k), rawKey = k, info = info})
					else
						table.insert(textEntries, {key = tostring(k), rawKey = k, info = info})
					end
				end
				-- Deduplicate strictly by BOTH state AND rune kind ("perm" 2h vs "temp" 15m):
				-- 1) Never let a permanent (2h) rune and a temporary (15m) rune swallow each other even in the same field or within 18 studs!
				-- 2) Deduplicate rows with the same field + same kind + same Ready/Not Ready state
				--    (keeps the richest countdown: longest sleep/cd for Not Ready, soonest close for Ready)
				local kept = {}
				local keptPos = {}
				local keptByFieldState = {} -- "field|kind|R" or "field|kind|N" -> index in kept
				local function _kindGroup(info)
					if info and info.runeKind == "temp" then return "temp" end
					if info and info.runeKind == "perm" then return "perm" end
					return "u"
				end
				local function _kindsConflict(k1, k2)
					return (k1 == "temp" and k2 == "perm") or (k1 == "perm" and k2 == "temp")
				end
				local function posMatches(p, kindG)
					if not p then return false end
					for i, kp in keptPos do
						local ex = kept[i]
						if ex and kp and (kp - p).Magnitude < 18 and not _kindsConflict(kindG, _kindGroup(ex.info)) then
							return true
						end
					end
					return false
				end
				local function _getCdRem(info)
					if info.sleepOverrideUntil and info.sleepOverrideUntil > nowClk then
						return info.sleepOverrideUntil - nowClk
					end
					return info.cdLeft or 0
				end
				local function _tryInsert(item, forceMergeByFieldState)
					local info = item.info
					if not info then return end
					local fl = info.field and string.lower(info.field) or ""
					local isR = (info.isReady ~= false)
					local kGrp = _kindGroup(info)
					local fsKey = (fl ~= "") and (fl .. "|" .. kGrp .. "|" .. (isR and "R" or "N")) or nil
					local nearIdx = nil
					if info.pos then
						for i, kp in keptPos do
							local ex = kept[i]
							if ex and kp and (kp - info.pos).Magnitude < 18 and not _kindsConflict(kGrp, _kindGroup(ex.info)) then
								nearIdx = i
								break
							end
						end
					end
					if not nearIdx and fsKey and keptByFieldState[fsKey] then
						if forceMergeByFieldState or not info.fromList then
							nearIdx = keptByFieldState[fsKey]
						end
					end
					if nearIdx then
						local existing = kept[nearIdx]
						local exInfo = existing.info
						if (exInfo.isReady ~= false) == isR then
							if not exInfo.runeKind and info.runeKind then
								exInfo.runeKind = info.runeKind
							end
							if not isR then
								if _getCdRem(info) > _getCdRem(exInfo) then
									exInfo.cdLeft = _getCdRem(info)
									if info.sleepOverrideUntil and (not exInfo.sleepOverrideUntil or info.sleepOverrideUntil > exInfo.sleepOverrideUntil) then
										exInfo.sleepOverrideUntil = info.sleepOverrideUntil
									end
								end
							else
								if info.expiresClock and info.expiresClock > nowClk and (not exInfo.expiresClock or info.expiresClock < exInfo.expiresClock) then
									exInfo.expiresClock = info.expiresClock
								end
							end
						end
						return
					end
					table.insert(kept, item)
					if info.pos then keptPos[#kept] = info.pos end
					if fsKey then keptByFieldState[fsKey] = #kept end
				end
				for _, item in ipairs(listEntries) do
					_tryInsert(item, true)
				end
				for _, item in ipairs(instEntries) do
					if not posMatches(item.info.pos, _kindGroup(item.info)) then
						_tryInsert(item, true)
					end
				end
				for _, item in ipairs(textEntries) do
					local tInfo = item.info
					local fl = tInfo and tInfo.field and string.lower(tInfo.field) or ""
					local mergedIntoExisting = false
					if tInfo and tInfo.isTimerBacked and fl ~= "" then
						local tKind = _kindGroup(tInfo)
						for _, ex in ipairs(kept) do
							local exInfo = ex.info
							local exFl = exInfo and exInfo.field and string.lower(exInfo.field) or ""
							if exFl == fl then
								local exKind = _kindGroup(exInfo)
								-- Never let a non-temp timer-backed CD row duplicate beside a non-temp list/inst row in the same field!
								if tKind ~= "temp" and exKind ~= "temp" then
									if tInfo.isReady == false and not exInfo.fromList then
										exInfo.isReady = false
										exInfo.runeKind = "perm"
										exInfo.expiresClock = nil
										if _getCdRem(tInfo) > _getCdRem(exInfo) then
											exInfo.cdLeft = _getCdRem(tInfo)
											if tInfo.sleepOverrideUntil and (not exInfo.sleepOverrideUntil or tInfo.sleepOverrideUntil > exInfo.sleepOverrideUntil) then
												exInfo.sleepOverrideUntil = tInfo.sleepOverrideUntil
											end
										end
									end
									mergedIntoExisting = true
									break
								-- And if both are temp windows in the same field, merge soonest expiry
								elseif tKind == "temp" and exKind == "temp" and tInfo.isReady ~= false and exInfo.isReady ~= false then
									if tInfo.expiresClock and tInfo.expiresClock > nowClk and (not exInfo.expiresClock or tInfo.expiresClock < exInfo.expiresClock) then
										exInfo.expiresClock = tInfo.expiresClock
									end
									mergedIntoExisting = true
									break
								end
							end
						end
					end
					if not mergedIntoExisting then
						_tryInsert(item, true)
					end
				end
				-- Sort deterministically: Ready temp (15m) first, then Ready perm (2h), then Not Ready (2h CD soonest first), then field name
				table.sort(kept, function(a, b)
					local ra = (a.info.isReady ~= false)
					local rb = (b.info.isReady ~= false)
					if ra ~= rb then return ra end
					if ra then
						local ta = (a.info.runeKind == "temp") and 0 or 1
						local tb = (b.info.runeKind == "temp") and 0 or 1
						if ta ~= tb then return ta < tb end
						local ea = a.info.expiresClock
						local eb = b.info.expiresClock
						if ea and eb and math.abs(ea - eb) > 0.5 then return ea < eb end
						if ea and not eb then return true end
						if eb and not ea then return false end
					else
						local ca = _getCdRem(a.info)
						local cb = _getCdRem(b.info)
						if ca > 0 and cb > 0 and math.abs(ca - cb) > 0.5 then return ca < cb end
					end
					return tostring(a.info.field or "") < tostring(b.info.field or "")
				end)
				local visible = {}
				for _, item in ipairs(kept) do
					if not _isAlertDismissed(item.rawKey, item.info) then
						table.insert(visible, item)
					end
				end
				return kept, visible, nowClk
			end
			local function _attachDragHandlers(sg, card, dragTargets)
				local dragStart = nil
				local cardStart = nil
				local moved = false
				local targets = (type(dragTargets) == "table") and dragTargets or {dragTargets}
				for _, dt in ipairs(targets) do
					table.insert(_runeDragConns, dt.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							_runeDragging = true
							moved = false
							dragStart = inp.Position
							cardStart = card.Position
						end
					end))
				end
				table.insert(_runeDragConns, UserInputService.InputChanged:Connect(function(inp)
					if not _runeDragging or not dragStart or not cardStart then return end
					if not (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then return end
					local d = inp.Position - dragStart
					if d.Magnitude > 2 then moved = true end
					local nx, ny = _clampBannerPos(cardStart.X.Offset + d.X, cardStart.Y.Offset + d.Y, card.AbsoluteSize.X > 0 and card.AbsoluteSize.X or _CARD_W, card.AbsoluteSize.Y > 0 and card.AbsoluteSize.Y or (_HDR_H + _ROW_H + _PAD_B), sg)
					card.Position = UDim2.fromOffset(nx, ny)
					_runeCustomPos = Vector2.new(nx, ny)
				end))
				table.insert(_runeDragConns, UserInputService.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						if _runeDragging and moved and _runeCustomPos then
							t12.options.runeBannerPos = {
								x = math.floor(_runeCustomPos.X + 0.5),
								y = math.floor(_runeCustomPos.Y + 0.5)
							}
							if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
						end
						_runeDragging = false
						dragStart = nil
						cardStart = nil
						moved = false
					end
				end))
			end
			-- ===== Automatic Rune <-> Hive Combo Matcher =====
			local _hcAllNorm = nil -- normName -> defName
			local _hcAllLoaded = false
			local _hcActiveCache = { ts = -999, version = 0, byNorm = {}, byShape = {}, byBeeShape = {}, count = 0 }
			local _runeComboLogged = {} -- field+combo -> true
			local _runeComboLoggedN = 0
			local function _normComboStr(s)
				s = string.lower(tostring(s or ""))
				return (s:gsub("[^%w]", ""))
			end
			local function _normalizeSlotShape(coords, withBee)
				if type(coords) ~= "table" or #coords < 2 or #coords > 12 then return nil end
				local minX, minY = math.huge, math.huge
				local pts = {}
				for _, c in ipairs(coords) do
					if type(c) ~= "table" then return nil end
					local x = tonumber(c.x or c.X or c.dx or c.DX or c.col or c.Col or c[1])
					local y = tonumber(c.y or c.Y or c.dy or c.DY or c.row or c.Row or c[2])
					if not (x and y) or x < -10 or x > 20 or y < -10 or y > 20 then return nil end
					if x ~= math.floor(x) or y ~= math.floor(y) then return nil end
					local bee = withBee and (c.bee or c.Bee or c.Type or c.type or (type(c[3]) == "string" and c[3])) or nil
					if withBee and (type(bee) ~= "string" or bee == "") then return nil end
					if x < minX then minX = x end
					if y < minY then minY = y end
					table.insert(pts, { x = x, y = y, bee = bee })
				end
				local parts = {}
				for _, p in ipairs(pts) do
					if withBee then
						table.insert(parts, string.format("%d,%d:%s", p.x - minX, p.y - minY, string.lower(p.bee)))
					else
						table.insert(parts, string.format("%d,%d", p.x - minX, p.y - minY))
					end
				end
				table.sort(parts)
				return table.concat(parts, ";")
			end
			local function _ensureHcAllLoaded(hcMod)
				if _hcAllLoaded or not (hcMod and type(hcMod.GetAll) == "function") then return end
				_hcAllLoaded = true
				_hcAllNorm = {}
				local ok, rawAll = pcall(hcMod.GetAll)
				if ok and type(rawAll) == "table" then
					for _, def in ipairs(rawAll) do
						if type(def) == "table" and type(def.Name) == "string" and #def.Name >= 3 then
							_hcAllNorm[_normComboStr(def.Name)] = def.Name
						end
					end
				end
			end
			local function _getActiveHiveCombosCached()
				local nowClk = os.clock()
				if (nowClk - _hcActiveCache.ts) < 2.5 then return _hcActiveCache end
				_hcActiveCache.ts = nowClk
				local hcMod = _getHiveCombosMod and _getHiveCombosMod()
				if not (hcMod and type(hcMod.Resolve) == "function") then return _hcActiveCache end
				_ensureHcAllLoaded(hcMod)
				local okH, _, _, rawHive = pcall(_readHiveCells)
				if not (okH and type(rawHive) == "table") then return _hcActiveCache end
				local okR, res = pcall(hcMod.Resolve, rawHive)
				if not (okR and type(res) == "table" and type(res.Active) == "table") then return _hcActiveCache end
				local byNorm, byShape, byBeeShape = {}, {}, {}
				local sigParts = {}
				local cnt = 0
				for _, act in ipairs(res.Active) do
					if type(act) == "table" and type(act.Name) == "string" then
						cnt += 1
						local nn = _normComboStr(act.Name)
						byNorm[nn] = act.Name
						table.insert(sigParts, nn)
						if type(act.Slots) == "table" then
							local sk = _normalizeSlotShape(act.Slots, false)
							if sk then
								byShape[sk] = act.Name
								table.insert(sigParts, sk)
							end
							local bsk = _normalizeSlotShape(act.Slots, true)
							if bsk then byBeeShape[bsk] = act.Name end
						end
					end
				end
				-- Also enrich shapes from HiveCombos.GetAll() for active names whose Resolve payload omits Slots
				if type(hcMod.GetAll) == "function" then
					local okAll, rawAll = pcall(hcMod.GetAll)
					if okAll and type(rawAll) == "table" then
						for _, def in ipairs(rawAll) do
							if type(def) == "table" and type(def.Name) == "string" and type(def.Slots) == "table" then
								local nn = _normComboStr(def.Name)
								if byNorm[nn] then
									local sk = _normalizeSlotShape(def.Slots, false)
									if sk and not byShape[sk] then byShape[sk] = def.Name end
									local bsk = _normalizeSlotShape(def.Slots, true)
									if bsk and not byBeeShape[bsk] then byBeeShape[bsk] = def.Name end
								end
							end
						end
					end
				end
				table.sort(sigParts)
				local newSig = table.concat(sigParts, "|")
				if newSig ~= _hcActiveCache.sig then
					_hcActiveCache.sig = newSig
					_hcActiveCache.version += 1
				end
				_hcActiveCache.byNorm = byNorm
				_hcActiveCache.byShape = byShape
				_hcActiveCache.byBeeShape = byBeeShape
				_hcActiveCache.count = cnt
				return _hcActiveCache
			end
			local function _findNearbyRuneInst(pos)
				if not pos then return nil end
				local best, bestD = nil, 18
				for _, fn in ipairs({"PlayerRunes", "Runes", "RuneAnomalies", "Anomalies"}) do
					local fld = workspace:FindFirstChild(fn)
					if fld then
						for _, ch in ipairs(fld:GetChildren()) do
							local cp = nil
							pcall(function()
								if ch:IsA("BasePart") then cp = ch.Position
								elseif ch:IsA("Model") then cp = (ch.PrimaryPart and ch.PrimaryPart.Position) or ch:GetPivot().Position end
							end)
							if cp then
								local d = (cp - pos).Magnitude
								if d < bestD then bestD = d; best = ch end
							end
						end
					end
				end
				return best
			end
			local function _extractRunePatternHints(entry, inst, pos)
				local hints = { names = {}, shapes = {}, beeShapes = {}, direct = nil, foundAny = false }
				local hcMod = _getHiveCombosMod and _getHiveCombosMod()
				if hcMod then _ensureHcAllLoaded(hcMod) end
				local visited = {}
				local function _addNameIfKnown(str)
					if type(str) ~= "string" or #str < 3 or #str > 64 then return end
					local ns = _normComboStr(str)
					if #ns < 3 then return end
					if _hcAllNorm then
						if _hcAllNorm[ns] then
							hints.names[ns] = _hcAllNorm[ns]
							hints.foundAny = true
							return
						end
						for kn, origName in _hcAllNorm do
							if #kn >= 5 and string.find(ns, kn, 1, true) then
								hints.names[kn] = origName
								hints.foundAny = true
							end
						end
					end
				end
				local function _scanTable(tbl, depth)
					if type(tbl) ~= "table" or depth > 4 or visited[tbl] then return end
					visited[tbl] = true
					local sk = _normalizeSlotShape(tbl, false)
					if sk then
						hints.shapes[sk] = true
						hints.foundAny = true
						local bsk = _normalizeSlotShape(tbl, true)
						if bsk then hints.beeShapes[bsk] = true end
					end
					for k, v in tbl do
						local kl = string.lower(tostring(k))
						if type(v) == "string" then
							if kl ~= "field" and kl ~= "location" and kl ~= "owner" and kl ~= "player" and kl ~= "userid" and kl ~= "username" then
								_addNameIfKnown(v)
							end
						elseif type(v) == "table" then
							_scanTable(v, depth + 1)
						end
					end
				end
				-- 1) Optional direct check via _RunesMod if game module exposes helpers
				if _RunesMod then
					local okH, _, _, rawHive = pcall(_readHiveCells)
					for _, fnName in ipairs({"MatchesHive", "CanActivate", "IsMatch", "CheckCombo", "MatchesCombo"}) do
						local fn = _RunesMod[fnName]
						if type(fn) == "function" then
							local okC, rC = pcall(fn, entry or inst, rawHive)
							if okC and type(rC) == "boolean" then
								hints.direct = rC
								hints.foundAny = true
								break
							end
						end
					end
					for _, fnName in ipairs({"GetCombo", "GetRequiredCombo", "GetShape", "GetPattern", "GetSlots"}) do
						local fn = _RunesMod[fnName]
						if type(fn) == "function" then
							local okC, rC = pcall(fn, entry or inst)
							if okC then
								if type(rC) == "string" then _addNameIfKnown(rC)
								elseif type(rC) == "table" then _scanTable(rC, 0) end
							end
						end
					end
				end
				-- 2) Scan RuneEvent("List") payload recursively
				if type(entry) == "table" then
					_scanTable(entry, 0)
				end
				-- 3) Scan live rune Instance attributes, ValueBases, and BillboardGui/SurfaceGui labels
				local tgt = inst
				if not (tgt and typeof(tgt) == "Instance" and tgt.Parent) and pos then
					tgt = _findNearbyRuneInst(pos)
				end
				if tgt and typeof(tgt) == "Instance" and tgt.Parent then
					pcall(function()
						for k, v in pairs(tgt:GetAttributes()) do
							if type(v) == "string" then _addNameIfKnown(v) end
						end
						for _, d in ipairs(tgt:GetDescendants()) do
							if d:IsA("StringValue") then
								_addNameIfKnown(d.Value)
							elseif (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible then
								local txt = tostring(d.Text or "")
								if #txt >= 3 and #txt <= 80 then
									_addNameIfKnown(txt)
								end
							end
							for _, v in pairs(d:GetAttributes()) do
								if type(v) == "string" then _addNameIfKnown(v) end
							end
						end
					end)
				end
				return hints
			end
			local function _evalRuneComboMatch(info, activeCombos)
				if not info or not activeCombos then return nil, nil end
				local hints = info.comboHints
				if not hints or not hints.foundAny then
					hints = _extractRunePatternHints(nil, info.inst, info.pos)
					if hints and hints.foundAny then
						info.comboHints = hints
					else
						return nil, nil
					end
				end
				if type(hints.direct) == "boolean" then
					return hints.direct, hints.direct and "Hive" or nil
				end
				for nn, origName in hints.names do
					if activeCombos.byNorm[nn] then
						return true, activeCombos.byNorm[nn] or origName
					end
				end
				for bsk in hints.beeShapes do
					if activeCombos.byBeeShape[bsk] then
						return true, activeCombos.byBeeShape[bsk]
					end
				end
				for sk in hints.shapes do
					if activeCombos.byShape[sk] then
						return true, activeCombos.byShape[sk]
					end
				end
				return false, nil
			end

			local function _syncRuneBanner()
				local allKept, visible, nowClk = _buildVisibleEntries()
				local activeCombos = _getActiveHiveCombosCached()
				for _, item in ipairs(allKept) do
					local inf = item.info
					if inf and (inf._hcVer ~= activeCombos.version or inf.comboMatched == nil) then
						local mRes, mName = _evalRuneComboMatch(inf, activeCombos)
						inf.comboMatched = mRes
						inf.matchedCombo = mName
						inf._hcVer = activeCombos.version
						if mRes == true and mName then
							local lgKey = tostring(inf.field or "") .. ":" .. tostring(mName)
							if not _runeComboLogged[lgKey] then
								if _runeComboLoggedN >= 128 then
									table.clear(_runeComboLogged)
									_runeComboLoggedN = 0
								end
								_runeComboLogged[lgKey] = true
								_runeComboLoggedN += 1
								if t6 and t6.log then
									t6.log(string.format("RUNE COMBO MATCH: %s -> %s", tostring(inf.field or "?"), tostring(mName)))
								end
							end
						end
					end
				end
				if runeStatusLbl and runeStatusLbl.Parent then
					if #allKept == 0 then
						runeStatusLbl.Text = "Runes: Not Ready"
					else
						local readyParts, notReadyCnt = {}, 0
						for _, item in ipairs(allKept) do
							if item.info.isReady ~= false then
								local fn = tostring(item.info.field or "Unknown")
								local kt = _runeKindTag(item.info.runeKind)
								local fnDisp = kt and string.format("%s [%s]", fn, kt) or fn
								if item.info.comboMatched == true then
									fnDisp = fnDisp .. " ✓"
								end
								local rem = item.info.expiresClock and (item.info.expiresClock - nowClk) or nil
								if rem then
									table.insert(readyParts, string.format("%s (%s)", fnDisp, _formatRemaining(rem)))
								else
									table.insert(readyParts, fnDisp)
								end
							else
								notReadyCnt += 1
							end
						end
						if #readyParts > 0 and notReadyCnt > 0 then
							runeStatusLbl.Text = string.format("Ready (%d): %s  |  CD: %d", #readyParts, table.concat(readyParts, ", "), notReadyCnt)
						elseif #readyParts > 0 then
							runeStatusLbl.Text = string.format("Ready (%d): %s", #readyParts, table.concat(readyParts, ", "))
						else
							runeStatusLbl.Text = string.format("Not Ready (%d)", notReadyCnt)
						end
					end
				end
				if #visible == 0 or not (t12 and t12.options and t12.options.runeComboAlert) then
					_hideRuneBanner()
					return
				end
				local shownRows = math.min(#visible, _MAX_ROWS_VISIBLE)
				local listH = shownRows * _ROW_H + math.max(0, shownRows - 1) * _ROW_GAP
				local totalCanvasH = #visible * _ROW_H + math.max(0, #visible - 1) * _ROW_GAP
				local cardH = _HDR_H + listH + _PAD_B
				pcall(function()
					if not (_runeGui and _runeGui.Parent and _runeCard and _runeListFrame) then
						_clearRuneDragConns()
						table.clear(_runeRowPool)
						local parent = _getRuneGuiParent()
						if not parent then return end
						local sg = instanceNew("ScreenGui")
						sg.Name = "AtlasRuneAlertGui"
						sg.ResetOnSpawn = false
						sg.DisplayOrder = 950
						sg.IgnoreGuiInset = true
						sg.Parent = parent
						_runeGui = sg

						local vp = _getRuneViewportSize(sg)
						local startX = _runeCustomPos and _runeCustomPos.X or math.floor((vp.X - _CARD_W) * 0.5)
						local startY = _runeCustomPos and _runeCustomPos.Y or 68
						startX, startY = _clampBannerPos(startX, startY, _CARD_W, cardH, sg)

						local card = instanceNew("Frame")
						card.Name = "RuneAlertCard"
						card.AnchorPoint = Vector2.new(0, 0)
						card.Position = UDim2.fromOffset(startX, startY)
						card.Size = UDim2.fromOffset(_CARD_W, cardH)
						card.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
						card.BackgroundTransparency = 0
						card.BorderSizePixel = 0
						card.ClipsDescendants = true
						card.Active = true
						card.Parent = sg
						_runeCard = card
						_makeCorner(card, 6)
						_makeStroke(card, Color3.fromRGB(65, 67, 71), 0.36, 1)

						local rail = instanceNew("Frame")
						rail.Name = "AccentRail"
						rail.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
						rail.BorderSizePixel = 0
						rail.Position = UDim2.fromOffset(0, 0)
						rail.Size = UDim2.new(1, 0, 0, 2)
						rail.ZIndex = 3
						rail.Parent = card

						local hdr = instanceNew("Frame")
						hdr.Name = "DragHeader"
						hdr.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
						hdr.BorderSizePixel = 0
						hdr.Position = UDim2.fromOffset(0, 0)
						hdr.Size = UDim2.new(1, 0, 0, _HDR_H)
						hdr.Active = true
						hdr.Parent = card

						local hdrSep = instanceNew("Frame")
						hdrSep.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
						hdrSep.BackgroundTransparency = 0.45
						hdrSep.BorderSizePixel = 0
						hdrSep.Position = UDim2.new(0, 0, 1, -1)
						hdrSep.Size = UDim2.new(1, 0, 0, 1)
						hdrSep.Parent = hdr

						local hdrGrip = instanceNew("TextLabel")
						hdrGrip.BackgroundTransparency = 1
						hdrGrip.Position = UDim2.fromOffset(8, 1)
						hdrGrip.Size = UDim2.new(1, -34, 1, -1)
						hdrGrip.Font = Enum.Font.GothamBold
						hdrGrip.TextSize = 12
						hdrGrip.TextXAlignment = Enum.TextXAlignment.Left
						hdrGrip.TextColor3 = Color3.fromRGB(237, 237, 237)
						hdrGrip.Text = "Runes"
						hdrGrip.Parent = hdr

						local closeBtn = instanceNew("TextButton")
						closeBtn.Name = "CloseBtn"
						closeBtn.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
						closeBtn.BackgroundTransparency = 1
						closeBtn.BorderSizePixel = 0
						closeBtn.Position = UDim2.new(1, -22, 0, 2)
						closeBtn.Size = UDim2.fromOffset(20, 20)
						closeBtn.Font = Enum.Font.GothamMedium
						closeBtn.TextSize = 14
						closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
						closeBtn.Text = "×"
						closeBtn.ZIndex = 4
						closeBtn.AutoButtonColor = false
						closeBtn.Parent = hdr
						closeBtn.MouseEnter:Connect(function()
							closeBtn.BackgroundTransparency = 0
							closeBtn.TextColor3 = Color3.fromRGB(250, 244, 240)
						end)
						closeBtn.MouseLeave:Connect(function()
							closeBtn.BackgroundTransparency = 1
							closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
						end)
						closeBtn.Activated:Connect(function()
							for inst, info in _activeRunes do
								if type(inst) == "string" or (info and info.isText) then
									_runeDismissedStr[tostring(inst)] = true
								else
									_runeDismissed[inst] = true
								end
							end
							_hideRuneBanner()
						end)

						local listFrm = instanceNew("ScrollingFrame")
						listFrm.Name = "EventList"
						listFrm.BackgroundTransparency = 1
						listFrm.BorderSizePixel = 0
						listFrm.Position = UDim2.fromOffset(0, _HDR_H)
						listFrm.Size = UDim2.new(1, 0, 0, listH)
						listFrm.ScrollBarThickness = 2
						listFrm.ScrollBarImageColor3 = Color3.fromRGB(65, 67, 71)
						listFrm.ScrollBarImageTransparency = 0.25
						listFrm.CanvasSize = UDim2.fromOffset(0, totalCanvasH)
						listFrm.ScrollingDirection = Enum.ScrollingDirection.Y
						listFrm.ScrollingEnabled = (#visible > _MAX_ROWS_VISIBLE)
						listFrm.Active = (#visible > _MAX_ROWS_VISIBLE)
						listFrm.Parent = card
						_runeListFrame = listFrm

						_attachDragHandlers(sg, card, {hdr, card})
					else
						_runeCard.Size = UDim2.fromOffset(_CARD_W, cardH)
						_runeListFrame.Size = UDim2.new(1, 0, 0, listH)
						_runeListFrame.CanvasSize = UDim2.fromOffset(0, totalCanvasH)
						_runeListFrame.ScrollingEnabled = (#visible > _MAX_ROWS_VISIBLE)
						_runeListFrame.Active = (#visible > _MAX_ROWS_VISIBLE)
						if not _runeDragging then
							local cx, cy = _clampBannerPos(_runeCard.Position.X.Offset, _runeCard.Position.Y.Offset, _CARD_W, cardH, _runeGui)
							if cx ~= _runeCard.Position.X.Offset or cy ~= _runeCard.Position.Y.Offset then
								_runeCard.Position = UDim2.fromOffset(cx, cy)
								if _runeCustomPos then _runeCustomPos = Vector2.new(cx, cy) end
							end
						end
					end

					local seenRowKeys = {}
					for idx, item in ipairs(visible) do
						local rk = item.key
						seenRowKeys[rk] = true
						local rowObj = _runeRowPool[rk]
						local yPos = (idx - 1) * (_ROW_H + _ROW_GAP)
						if not (rowObj and rowObj.frame and rowObj.frame.Parent) then
							local rf = instanceNew("Frame")
							rf.Name = "EventRow"
							rf.BackgroundTransparency = 1
							rf.BorderSizePixel = 0
							rf.Position = UDim2.fromOffset(0, yPos)
							rf.Size = UDim2.new(1, 0, 0, _ROW_H)
							rf.Parent = _runeListFrame

							local div = instanceNew("Frame")
							div.Name = "Divider"
							div.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
							div.BackgroundTransparency = 0.72
							div.BorderSizePixel = 0
							div.Position = UDim2.fromOffset(8, 0)
							div.Size = UDim2.new(1, -16, 0, 1)
							div.Parent = rf

							local fLbl = instanceNew("TextLabel")
							fLbl.Name = "FieldName"
							fLbl.BackgroundTransparency = 1
							fLbl.Position = UDim2.fromOffset(8, 0)
							fLbl.Size = UDim2.new(1, -110, 1, 0)
							fLbl.Font = Enum.Font.GothamMedium
							fLbl.TextSize = 11
							fLbl.TextXAlignment = Enum.TextXAlignment.Left
							fLbl.TextTruncate = Enum.TextTruncate.AtEnd
							fLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
							fLbl.Parent = rf

							local tLbl = instanceNew("TextLabel")
							tLbl.Name = "TimeLeft"
							tLbl.BackgroundTransparency = 1
							tLbl.Position = UDim2.new(1, -104, 0, 0)
							tLbl.Size = UDim2.fromOffset(96, _ROW_H)
							tLbl.Font = Enum.Font.GothamMedium
							tLbl.TextSize = 11
							tLbl.RichText = true
							tLbl.TextXAlignment = Enum.TextXAlignment.Right
							tLbl.TextColor3 = Color3.fromRGB(130, 210, 155)
							tLbl.Parent = rf

							rowObj = {frame = rf, div = div, fieldLbl = fLbl, timeLbl = tLbl}
							_runeRowPool[rk] = rowObj
						else
							rowObj.frame.Position = UDim2.fromOffset(0, yPos)
							rowObj.fieldLbl.Size = UDim2.new(1, -110, 1, 0)
							rowObj.timeLbl.Position = UDim2.new(1, -104, 0, 0)
							rowObj.timeLbl.Size = UDim2.fromOffset(96, _ROW_H)
							rowObj.timeLbl.RichText = true
						end
						if rowObj.div then rowObj.div.Visible = (idx > 1) end
						local isReadyRow = (item.info.isReady ~= false)
						local fNameStr = tostring(item.info.field or "Unknown")
						local kTag = _runeKindTag(item.info.runeKind)
						local prefix = kTag and string.format("%s [%s]", fNameStr, kTag) or fNameStr
						local matchPrefix = (item.info.comboMatched == true)
							and '<font color="#58E88E"><b>✓</b></font> '
							or '<font color="#F06A6A"><b>×</b></font> '
						local rem = item.info.expiresClock and (item.info.expiresClock - nowClk) or nil
						local cdRem = (not isReadyRow and item.info.sleepOverrideUntil) and (item.info.sleepOverrideUntil - nowClk) or item.info.cdLeft
						if not isReadyRow and cdRem ~= nil and cdRem > 0 then
							rowObj.fieldLbl.Text = string.format("%s · %s", prefix, _formatRemaining(cdRem))
						elseif rem ~= nil and rem > 0 then
							rowObj.fieldLbl.Text = string.format("%s · %s", prefix, _formatRemaining(rem))
						else
							rowObj.fieldLbl.Text = prefix
						end
						rowObj.fieldLbl.TextColor3 = (item.info.comboMatched == true) and Color3.fromRGB(165, 232, 185) or Color3.fromRGB(200, 200, 200)
						if isReadyRow then
							if item.info.runeKind == "temp" then
								rowObj.timeLbl.Text = matchPrefix .. "Ready (15m)"
								rowObj.timeLbl.TextColor3 = Color3.fromRGB(120, 195, 225)
							elseif item.info.runeKind == "perm" then
								rowObj.timeLbl.Text = matchPrefix .. "Ready (2h)"
								rowObj.timeLbl.TextColor3 = Color3.fromRGB(130, 210, 155)
							else
								rowObj.timeLbl.Text = matchPrefix .. "Ready"
								rowObj.timeLbl.TextColor3 = Color3.fromRGB(130, 210, 155)
							end
						else
							if item.info.runeKind == "perm" then
								rowObj.timeLbl.Text = matchPrefix .. "CD (2h)"
							else
								rowObj.timeLbl.Text = matchPrefix .. "Not Ready"
							end
							rowObj.timeLbl.TextColor3 = Color3.fromRGB(220, 120, 120)
						end
					end
					for rk, rowObj in _runeRowPool do
						if not seenRowKeys[rk] then
							if rowObj and rowObj.frame and rowObj.frame.Parent then
								rowObj.frame:Destroy()
							end
							_runeRowPool[rk] = nil
						end
					end
				end)
			end
			local _ingestRuneList
			local function _probeAuthoritativeRunes()
				local foundAny = false
				local clientCallFn = _getEventsClientCall()
				if type(clientCallFn) == "function" then
					local okL, listRes = pcall(clientCallFn, "RuneEvent", "List")
					if okL and type(listRes) == "table" and _ingestRuneList then
						local changed, activeCnt = _ingestRuneList(listRes)
						if activeCnt and activeCnt > 0 then foundAny = true end
						if changed then _syncRuneBanner() end
					end
				end
				return foundAny
			end
			local function _registerRuneObj(obj)
				if not (t12 and t12.options and t12.options.runeComboAlert) then return false end
				if not _isRuneObject(obj) or _isOwnedByOtherPlayer(obj) then return false end
				if _activeRunes[obj] then return false end
				local loc, pos = _resolveRuneLocation(obj.Name, obj, nil)
				if not loc then return false end
				local nowClk = os.clock()
				local nowEpoch = _serverNow()
				local exp = _extractExpiresClock(nil, obj, nowClk, nowEpoch)
				if exp == 0 or (exp and exp <= nowClk) then return false end
				local guiSecs, guiIsCd, guiIsWin = _readRuneOwnGuiState(obj)
				if guiIsWin and guiSecs and not exp then
					exp = nowClk + guiSecs
				end
				local rKind = _classifyRuneKind(nil, obj, loc, pos, exp, guiIsCd and guiSecs or nil, nowClk, nowEpoch)
				if guiIsWin and not guiIsCd then rKind = "temp" end
				local isTemp = (rKind == "temp")
				local onCd = guiIsCd or _isInstOnCooldown(obj, pos, loc, isTemp)
				local tmSleep, tmSecs = false, nil
				if not isTemp then
					tmSleep, tmSecs = _hasPlayerTimerNear(pos, loc)
				end
				local cdRem = (guiIsCd and guiSecs) or (tmSleep and tmSecs) or 0
				local isReady = (not onCd) and (not tmSleep)
				local sleepUntil = nil
				if not isReady and cdRem and cdRem > 0 then
					sleepUntil = nowClk + cdRem
				end
				if not rKind and (onCd or tmSleep) then rKind = "perm" end
				_activeRunes[obj] = {
					field = loc, pos = pos, spawnedAt = nowClk, expiresClock = isReady and exp or nil,
					isReady = isReady, cdLeft = isReady and 0 or cdRem, sleepOverrideUntil = sleepUntil,
					runeKind = rKind, inst = obj,
					comboHints = _extractRunePatternHints(nil, obj, pos),
					isText = false, fromList = false
				}
				local sKey = "txt_rune:" .. string.lower(tostring(loc))
				if _activeRunes[sKey] then _activeRunes[sKey] = nil; _runeDismissedStr[sKey] = nil end
				if isReady then
					local kt = _runeKindTag(rKind)
					local tag = kt and (" [" .. kt .. "]") or ""
					if t6 and t6.status then t6.status(nil, "RUNE READY: " .. loc .. tag) end
					if t6 and t6.log then t6.log("RUNE READY: " .. loc .. tag) end
				end
				return true
			end
			_G._AtlasOnRuneAlert = function(sourceText, runeInst)
				if not (t12 and t12.options and t12.options.runeComboAlert) then return end
				if typeof(runeInst) == "Instance" and runeInst.Parent then
					if _registerRuneObj(runeInst) then _syncRuneBanner() end
					return
				end
				if not _isRuneSpawnText(sourceText) then return end
				-- Always verify against authoritative RuneEvent("List") so only activatable local events appear
				task.spawn(function()
					local okProbe = _probeAuthoritativeRunes()
					if okProbe then return end
					for _, fn in ipairs({"PlayerRunes", "Runes", "RuneAnomalies", "Anomalies"}) do
						local fld = workspace:FindFirstChild(fn)
						if fld then
							for _, ch in ipairs(fld:GetChildren()) do
								if _registerRuneObj(ch) then _syncRuneBanner() end
							end
						end
					end
					if not _runeHasAuthList then
						local loc, pos = _resolveRuneLocation(sourceText, nil, nil)
						if loc and (not pos or not _hasPlayerTimerNear(pos)) then
							local sKey = "txt_rune:" .. string.lower(tostring(loc))
							_runeDismissedStr[sKey] = nil
							_activeRunes[sKey] = {field = loc, pos = pos, spawnedAt = os.clock(), expiresClock = nil, isText = true, fromList = false}
							_syncRuneBanner()
						end
					end
					task.wait(1.0)
					_probeAuthoritativeRunes()
				end)
			end
			local _runeConns = {}
			_AtlasCore.RegisterCleanup(function()
				for _, c in ipairs(_runeConns) do
					if c and c.Disconnect then pcall(c.Disconnect, c) end
				end
				table.clear(_runeConns)
				for _, c in ipairs(_runeDragConns) do
					if c and c.Disconnect then pcall(c.Disconnect, c) end
				end
				table.clear(_runeDragConns)
				if _activeRunes then table.clear(_activeRunes) end
				if _runeRowPool then table.clear(_runeRowPool) end
				if _runeDismissedStr then table.clear(_runeDismissedStr) end
				if _runeComboLogged then table.clear(_runeComboLogged) end
				_runeComboLoggedN = 0
				if _runeGui then
					pcall(function() _runeGui:Destroy() end)
					_runeGui, _runeCard, _runeListFrame = nil, nil, nil
				end
			end)
			pcall(function()
				local _skipRuneRoots = {
					Particles = true, Collectibles = true, Flowers = true, Bees = true,
					Honeycombs = true, Planters = true, Sprouts = true, Terrain = true,
					Balloons = true, FieldDecos = true, Clouds = true, Monsters = true,
					Toys = true, Shops = true, Map = true, Gates = true, NPCs = true,
					Leaderboards = true, Amulets = true, FlowerZones = true, Decorations = true,
					HiddenStickers = true, PlayerActives = true,
				}
				table.insert(_runeConns, workspace.DescendantAdded:Connect(function(desc)
					if not desc or not (t12 and t12.options and t12.options.runeComboAlert) then return end
					local p = desc.Parent
					if p and _skipRuneRoots[p.Name] then return end
					if not (desc:IsA("Model") or desc:IsA("BasePart") or desc:IsA("Folder")) then return end
					if p and p ~= workspace then
						local cur = p
						while cur and cur.Parent and cur.Parent ~= workspace do
							cur = cur.Parent
						end
						if cur and (_skipRuneRoots[cur.Name] or (Character and cur == Character)) then
							return
						end
					end
					local nm = string.lower(desc.Name)
					if string.find(nm, "rune", 1, true) or desc:GetAttribute("Rune") ~= nil or desc:GetAttribute("RuneType") ~= nil then
						task.defer(function()
							if desc and desc.Parent and _registerRuneObj(desc) then
								_syncRuneBanner()
							end
						end)
					end
				end))
			end)
			pcall(function()
				local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
				local sg = pg and pg:FindFirstChild("ScreenGui")
				local alertsFld = sg and sg:FindFirstChild("Alerts")
				if alertsFld then
					table.insert(_runeConns, alertsFld.ChildAdded:Connect(function(child)
						if not (t12 and t12.options and t12.options.runeComboAlert) then return end
						if not (child and child:IsA("TextLabel")) then return end
						task.defer(function()
							if not (child and child.Parent) then return end
							local txt = child.Text
							if type(txt) == "string" and _isRuneSpawnText(txt) and _G._AtlasOnRuneAlert then
								pcall(_G._AtlasOnRuneAlert, txt, nil)
							end
						end)
					end))
				end
			end)
			-- Persistent per-rune sleep memory (Not Ready) AND activation-window memory (Ready)
			-- Walking away from 1 of 2+ runes keeps EACH rune's own state & live countdown independently!
			local _runeSleepMemory = {} -- key (id:/pk:/f:) -> {untilClock, untilEpoch, field, pos, runeKind}
			local _runeWindowMemory = {} -- key (id:/pk:/f:) -> {untilClock, untilEpoch, field, pos}
			local _runeKnownKinds = {} -- key (id:/pk:) -> "perm" | "temp" (persisted across sessions!)
			local function _memKeysForRune(id, pos, field, allowFieldOnly)
				local keys = {}
				if id ~= nil then table.insert(keys, "id:" .. tostring(id)) end
				local pk = pos and _runePosKey(pos)
				if pk then table.insert(keys, "pk:" .. pk) end
				-- Only key/lookup by field when no id/pos exists (prevents 1 rune's sleep timer leaking onto another rune in the same field!)
				if (allowFieldOnly or #keys == 0) and type(field) == "string" and field ~= "" then
					table.insert(keys, "f:" .. string.lower(field))
				end
				return keys
			end
			local _RUNE_CD_FILE = "atlas1/rune_cds.json"
			local _RUNE_CD_VERSION = 2
			local function _savePersistedRuneCds()
				pcall(function()
					if type(writefile) ~= "function" then return end
					local nowEp = _serverNow()
					local cdsOut = {}
					for mk, rec in _runeSleepMemory do
						if type(rec) == "table" and rec.untilEpoch and rec.untilEpoch > nowEp and rec.runeKind ~= "temp" then
							cdsOut[mk] = {
								untilEpoch = rec.untilEpoch,
								field = rec.field,
								runeKind = "perm",
							}
						end
					end
					local kindsOut = {}
					for mk, kd in _runeKnownKinds do
						if kd == "perm" or kd == "temp" then
							kindsOut[mk] = kd
						end
					end
					writefile(_RUNE_CD_FILE, HttpService:JSONEncode({ version = _RUNE_CD_VERSION, cds = cdsOut, kinds = kindsOut }))
				end)
			end
			pcall(function()
				if type(isfile) == "function" and type(readfile) == "function" and isfile(_RUNE_CD_FILE) then
					local raw = readfile(_RUNE_CD_FILE)
					local decoded = HttpService:JSONDecode(raw)
					-- Discard v1 cache entries that may contain fake 2h cooldowns created before timer-text classification fix
					if type(decoded) == "table" and decoded.version == _RUNE_CD_VERSION then
						local nowClk = os.clock()
						local nowEp = _serverNow()
						local cdsTbl = (type(decoded.cds) == "table") and decoded.cds or {}
						for mk, rec in cdsTbl do
							if type(rec) == "table" and type(rec.untilEpoch) == "number" and rec.untilEpoch > nowEp then
								_runeSleepMemory[mk] = {
									untilClock = nowClk + (rec.untilEpoch - nowEp),
									untilEpoch = rec.untilEpoch,
									field = rec.field,
									runeKind = "perm",
								}
							end
						end
						if type(decoded.kinds) == "table" then
							for mk, kd in decoded.kinds do
								if kd == "perm" or kd == "temp" then
									_runeKnownKinds[mk] = kd
								end
							end
						end
					elseif type(writefile) == "function" then
						writefile(_RUNE_CD_FILE, HttpService:JSONEncode({ version = _RUNE_CD_VERSION, cds = {}, kinds = {} }))
					end
				end
			end)
			local function _recordKnownRuneKind(id, pos, kind)
				if kind ~= "perm" and kind ~= "temp" then return end
				local changed = false
				for _, mk in ipairs(_memKeysForRune(id, pos, nil, false)) do
					if _runeKnownKinds[mk] ~= kind then
						-- Never downgrade a confirmed permanent (2h) rune to temp
						if _runeKnownKinds[mk] == "perm" and kind == "temp" then
							-- keep perm
						else
							_runeKnownKinds[mk] = kind
							changed = true
						end
					end
				end
				if changed then _savePersistedRuneCds() end
			end
			local function _getKnownRuneKind(id, pos)
				for _, mk in ipairs(_memKeysForRune(id, pos, nil, false)) do
					local kd = _runeKnownKinds[mk]
					if kd == "perm" or kd == "temp" then return kd end
				end
				return nil
			end
			local function _recordRuneSleep(id, pos, field, secs, nowClk, nowEpoch, runeKind)
				local dur = (type(secs) == "number" and secs > 0) and secs or 7200
				local rec = {untilClock = nowClk + dur, untilEpoch = nowEpoch + dur, field = field, pos = pos, runeKind = runeKind or "perm"}
				local keys = _memKeysForRune(id, pos, field, false)
				local updated = false
				for _, mk in ipairs(keys) do
					local prev = _runeSleepMemory[mk]
					if not prev or prev.untilClock < rec.untilClock then
						_runeSleepMemory[mk] = rec
						rec = _runeSleepMemory[mk]
						updated = true
					else
						rec = prev
					end
					_runeWindowMemory[mk] = nil
				end
				if (runeKind or "perm") == "perm" then
					_recordKnownRuneKind(id, pos, "perm")
				end
				if updated then _savePersistedRuneCds() end
				return rec.untilClock
			end
			local function _recordRuneWindow(id, pos, field, secs, nowClk, nowEpoch)
				if type(secs) ~= "number" or secs <= 0 then return nil end
				local rec = {untilClock = nowClk + secs, untilEpoch = nowEpoch + secs, field = field, pos = pos}
				for _, mk in ipairs(_memKeysForRune(id, pos, field, false)) do
					_runeWindowMemory[mk] = rec
				end
				return rec.untilClock
			end
			local function _getMemUntil(memTbl, id, pos, field, nowClk, nowEpoch)
				local bestUntil = nil
				for _, mk in ipairs(_memKeysForRune(id, pos, field, false)) do
					local rec = memTbl[mk]
					if rec then
						if rec.untilClock and rec.untilClock > nowClk then
							if not bestUntil or rec.untilClock > bestUntil then bestUntil = rec.untilClock end
						elseif rec.untilEpoch and rec.untilEpoch > nowEpoch then
							local u = nowClk + (rec.untilEpoch - nowEpoch)
							if not bestUntil or u > bestUntil then bestUntil = u end
						else
							memTbl[mk] = nil
						end
					end
				end
				if bestUntil and bestUntil > nowClk then
					return bestUntil, bestUntil - nowClk
				end
				return nil, 0
			end
			local function _getRuneSleepLeft(id, pos, field, nowClk, nowEpoch)
				return _getMemUntil(_runeSleepMemory, id, pos, field, nowClk, nowEpoch)
			end
			local function _getRuneWindowLeft(id, pos, field, nowClk, nowEpoch)
				return _getMemUntil(_runeWindowMemory, id, pos, field, nowClk, nowEpoch)
			end
			_ingestRuneList = function(list)
				if type(list) ~= "table" then return false, 0 end
				_runeHasAuthList = true
				local changed = false
				local activeCnt = 0
				local nowClk = os.clock()
				local nowEpoch = _serverNow()
				for mk, rec in _runeSleepMemory do
					if type(rec) ~= "table" or ((not rec.untilClock or rec.untilClock <= nowClk) and (not rec.untilEpoch or rec.untilEpoch <= nowEpoch)) then
						_runeSleepMemory[mk] = nil
					end
				end
				for mk, rec in _runeWindowMemory do
					if type(rec) ~= "table" or ((not rec.untilClock or rec.untilClock <= nowClk) and (not rec.untilEpoch or rec.untilEpoch <= nowEpoch)) then
						_runeWindowMemory[mk] = nil
					end
				end
				local seenKeys = {}
				local blockedPos = {}
				local permFieldsInList = {}
				local fieldEntryCount = {}
				for _, entry in ipairs(list) do
					if type(entry) == "table" then
						local pPre = _extractPosFromPayload(entry)
						if pPre then
							local lPre = _resolveRuneLocation(entry.Field or entry.Location, nil, pPre)
							if lPre then
								local flPre = string.lower(lPre)
								fieldEntryCount[flPre] = (fieldEntryCount[flPre] or 0) + 1
								local actPre, expPre, cdPre = _isEntryActivatable(entry, pPre, nowClk, nowEpoch, lPre)
								local kdPre = _classifyRuneKind(entry, nil, lPre, pPre, expPre, cdPre, nowClk, nowEpoch)
									or _getKnownRuneKind(entry.ID, pPre)
								if (not actPre) or kdPre == "perm" then
									permFieldsInList[flPre] = true
								end
							end
						end
					end
				end
				for _, entry in ipairs(list) do
					if type(entry) == "table" then
						local pos = _extractPosFromPayload(entry)
						if pos then
							local pk = _runePosKey(pos)
							local loc, _ = _resolveRuneLocation(entry.Field or entry.Location, nil, pos)
							loc = loc or string.format("X:%d Z:%d", math.floor(pos.X + 0.5), math.floor(pos.Z + 0.5))
							local flLow = string.lower(loc)
							local activatable, expiresClock, cdLeft = _isEntryActivatable(entry, pos, nowClk, nowEpoch, loc)
							local runeKind = _classifyRuneKind(entry, nil, loc, pos, expiresClock, cdLeft, nowClk, nowEpoch)
								or _getKnownRuneKind(entry.ID, pos)
							if runeKind then
								_recordKnownRuneKind(entry.ID, pos, runeKind)
							end
							if not activatable then
								runeKind = runeKind or "perm"
								_recordKnownRuneKind(entry.ID, pos, "perm")
								if cdLeft and cdLeft > 0 then
									_recordRuneSleep(entry.ID, pos, loc, cdLeft, nowClk, nowEpoch, "perm")
								end
							elseif expiresClock and expiresClock > nowClk then
								_recordRuneWindow(entry.ID, pos, loc, expiresClock - nowClk, nowClk, nowEpoch)
								if not runeKind and (expiresClock - nowClk) <= 960 then
									runeKind = "temp"
									_recordKnownRuneKind(entry.ID, pos, "temp")
								end
							end
							local memUntil, memLeft = _getRuneSleepLeft(entry.ID, pos, loc, nowClk, nowEpoch)
							if memUntil and runeKind ~= "temp" then
								activatable = false
								expiresClock = nil
								runeKind = "perm"
								if memLeft > (cdLeft or 0) then cdLeft = memLeft end
							elseif activatable then
								if not expiresClock then
									local wUntil = _getRuneWindowLeft(entry.ID, pos, loc, nowClk, nowEpoch)
									if wUntil then
										expiresClock = wUntil
										if not runeKind and (wUntil - nowClk) <= 960 then
											runeKind = "temp"
											_recordKnownRuneKind(entry.ID, pos, "temp")
										end
									end
								end
								-- Only infer temporary 15m rune when 2+ entries coexist in the same field alongside a perm rune.
								if not runeKind and permFieldsInList[flLow] and (fieldEntryCount[flLow] or 0) >= 2 then
									runeKind = "temp"
									if not expiresClock then
										expiresClock = _recordRuneWindow(entry.ID, pos, loc, 900, nowClk, nowEpoch)
									end
								end
							end
							local closed = entry.Closed == true
							local onCd = not activatable
							if _runeCdCache._lastPrune == nil or (nowClk - _runeCdCache._lastPrune) >= 60 then
								_runeCdCache._lastPrune = nowClk
								local _rcN = 0
								for _rk, _rv in _runeCdCache do
									if _rk ~= "_lastPrune" then
										if type(_rv) ~= "table" or (nowClk - (_rv.ts or 0)) > 600 then
											_runeCdCache[_rk] = nil
										else
											_rcN += 1
										end
									end
								end
								if _rcN > 128 then table.clear(_runeCdCache) end
								local _riN = 0
								for _rk, _rv in _runeIdCache do
									if type(_rv) ~= "table" or (nowClk - (_rv.ts or 0)) > 600 then
										_runeIdCache[_rk] = nil
									else
										_riN += 1
									end
								end
								if _riN > 128 then table.clear(_runeIdCache) end
							end
							if pk then
								_runeCdCache[pk] = {onCd = onCd, closed = closed, activatable = activatable, expiresClock = expiresClock, runeKind = runeKind, ts = nowClk}
								_runeIdCache[pk] = {field = loc, pos = pos, onCd = onCd, closed = closed, activatable = activatable, expiresClock = expiresClock, runeKind = runeKind, ts = nowClk}
							end
							if entry.ID ~= nil then
								_runeIdCache[tostring(entry.ID)] = {field = loc, pos = pos, onCd = onCd, closed = closed, activatable = activatable, expiresClock = expiresClock, runeKind = runeKind, ts = nowClk}
							end
							local eKey = "rune_id:" .. tostring(entry.ID or pk)
							if not activatable then
								table.insert(blockedPos, pos)
							end
							if _isOwnedByOtherPlayer(entry) then
								if _activeRunes[eKey] then
									_activeRunes[eKey] = nil
									_runeDismissedStr[eKey] = nil
									changed = true
								end
							elseif t12 and t12.options and t12.options.runeComboAlert then
								seenKeys[eKey] = true
								if activatable then activeCnt += 1 end
								if not _activeRunes[eKey] then
									_activeRunes[eKey] = {
										field = loc, pos = pos, spawnedAt = nowClk,
										expiresClock = expiresClock, cdLeft = cdLeft,
										sleepOverrideUntil = memUntil, runeKind = runeKind,
										comboHints = _extractRunePatternHints(entry, nil, pos),
										isReady = activatable, isText = true, fromList = true, id = entry.ID
									}
									if activatable then
										local kt = _runeKindTag(runeKind)
										local tag = kt and (" [" .. kt .. "]") or ""
										if t6 and t6.status then t6.status(nil, "RUNE READY: " .. loc .. tag) end
										if t6 and t6.log then t6.log("RUNE READY: " .. loc .. tag) end
									end
									changed = true
								else
									local cur = _activeRunes[eKey]
									local sleepUntil = memUntil or (cur.sleepOverrideUntil and nowClk < cur.sleepOverrideUntil and cur.sleepOverrideUntil or nil)
									if sleepUntil then
										activatable = false
										local remS = sleepUntil - nowClk
										if remS > (cdLeft or 0) then cdLeft = remS end
										cur.sleepOverrideUntil = sleepUntil
									elseif cur.sleepOverrideUntil and nowClk >= cur.sleepOverrideUntil then
										cur.sleepOverrideUntil = nil
									end
									local wasReady = (cur.isReady ~= false)
									-- Transition Ready -> Not Ready inside authoritative list means permanent 2h rune entered cooldown!
									if wasReady and not activatable then
										runeKind = "perm"
										_recordKnownRuneKind(entry.ID, pos, "perm")
										if (not cdLeft or cdLeft <= 0) and not sleepUntil then
											local uClk = _recordRuneSleep(entry.ID, pos, loc, 7200, nowClk, nowEpoch, "perm")
											cur.sleepOverrideUntil = uClk
											cdLeft = uClk - nowClk
										end
									end
									if cur.field ~= loc then cur.field = loc; changed = true end
									if wasReady ~= activatable then
										cur.isReady = activatable
										changed = true
										if activatable then
											_runeDismissedStr[eKey] = nil
											local kt = _runeKindTag(runeKind)
											local tag = kt and (" [" .. kt .. "]") or ""
											if t6 and t6.status then t6.status(nil, "RUNE READY: " .. loc .. tag) end
											if t6 and t6.log then t6.log("RUNE READY: " .. loc .. tag) end
										end
									end
									local oldCd = math.floor(cur.cdLeft or 0)
									local newCd = math.floor(cdLeft or 0)
									if oldCd ~= newCd then cur.cdLeft = cdLeft; changed = true end
									if runeKind and cur.runeKind ~= runeKind then cur.runeKind = runeKind; changed = true end
									cur.pos = pos
									cur.spawnedAt = nowClk
									cur.expiresClock = expiresClock
									cur.fromList = true
									local freshHints = _extractRunePatternHints(entry, nil, pos)
									if freshHints and freshHints.foundAny then
										cur.comboHints = freshHints
										cur._hcVer = -1
									end
								end
							end
						end
					end
				end
				-- Immediately remove any rune_id:* entry missing from this authoritative snapshot,
				-- while preserving timer-backed / prompt-backed / live-instance entries (updating their Not Ready state!)
				for k, info in _activeRunes do
					if info and info.fromList and not seenKeys[k] then
						_activeRunes[k] = nil
						if type(k) == "string" then _runeDismissedStr[k] = nil end
						changed = true
					elseif info and info.isText and not info.fromList and not info.isTimerBacked and not info.isPromptBacked and not info.keepWithList then
						_activeRunes[k] = nil
						if type(k) == "string" then _runeDismissedStr[k] = nil end
						changed = true
					elseif info and not info.fromList and info.pos and #blockedPos > 0 and info.runeKind ~= "temp" then
						for _, bp in ipairs(blockedPos) do
							if (bp - info.pos).Magnitude < 18 then
								if info.isReady ~= false then
									info.isReady = false
									info.runeKind = "perm"
									changed = true
								end
								break
							end
						end
					end
				end
				return changed, activeCnt
			end
			-- Connect to RuneEvent RemoteEvent reliably (Events may be a ModuleScript!)
			pcall(function()
				local _, evMod = _getEventsClientCall()
				local candidates = {}
				if typeof(Events) == "Instance" then
					local sub = Events:FindFirstChild("RuneEvent")
					if sub then table.insert(candidates, sub) end
				end
				if type(evMod) == "table" and evMod.RuneEvent then
					table.insert(candidates, evMod.RuneEvent)
				end
				local rsEv = ReplicatedStorage and ReplicatedStorage:FindFirstChild("RuneEvent")
				if rsEv then table.insert(candidates, rsEv) end
				local seenRem = {}
				for _, rem in ipairs(candidates) do
					if not seenRem[rem] and rem.OnClientEvent then
						seenRem[rem] = true
						table.insert(_runeConns, rem.OnClientEvent:Connect(function(a, b)
							if not (t12 and t12.options and t12.options.runeComboAlert) then return end
							if type(a) == "table" and a[1] and type(a[1]) == "table" and _extractPosFromPayload(a[1]) then
								local ch = _ingestRuneList(a)
								if ch then _syncRuneBanner() end
								return
							end
							if type(b) == "table" and b[1] and type(b[1]) == "table" and _extractPosFromPayload(b[1]) then
								local ch = _ingestRuneList(b)
								if ch then _syncRuneBanner() end
								return
							end
							local parts = {}
							if type(a) == "string" then table.insert(parts, a) end
							if type(b) == "string" then table.insert(parts, b) end
							if type(a) == "table" then
								for _, key in ipairs({"Field", "field", "Location", "Name", "Type", "Action", "Event"}) do
									if type(a[key]) == "string" then table.insert(parts, a[key]) end
								end
							end
							if type(b) == "table" then
								for _, key in ipairs({"Field", "field", "Location", "Name", "Type", "Action", "Event"}) do
									if type(b[key]) == "string" then table.insert(parts, b[key]) end
								end
							end
							local low = string.lower(table.concat(parts, " "))
							if string.find(low, "spawn", 1, true) or string.find(low, "despawn", 1, true) or string.find(low, "remove", 1, true) or string.find(low, "end", 1, true) or string.find(low, "close", 1, true) or string.find(low, "change", 1, true) or string.find(low, "press", 1, true) or string.find(low, "cooldown", 1, true) or string.find(low, "sleep", 1, true) or string.find(low, "activat", 1, true) then
								task.spawn(_probeAuthoritativeRunes)
							end
						end))
					end
				end
			end)
			-- Also catch rune activations via ProximityPrompt (no GUI dependency)
			pcall(function()
				local pps = v13("ProximityPromptService")
				if pps and pps.PromptTriggered then
					table.insert(_runeConns, pps.PromptTriggered:Connect(function(prompt, player)
						if player ~= LocalPlayer then return end
						if not (t12 and t12.options and t12.options.runeComboAlert) then return end
						local anc = prompt and prompt.Parent
						local nm = string.lower((anc and anc.Name or "") .. " " .. tostring(prompt.ObjectText or "") .. " " .. tostring(prompt.ActionText or ""))
						if string.find(nm, "rune", 1, true) or string.find(nm, "руна", 1, true) then
							local pPos = _extractInstPos(anc)
							if _G._AtlasOnRuneEventCall then
								task.spawn(pcall, _G._AtlasOnRuneEventCall, {"RuneEvent", "Activate", pPos and { Pos = pPos } or nil}, nil)
							end
						end
					end))
				end
			end)
			local function _parseServerRuneResponse(resPack, nowEpoch)
				if type(resPack) ~= "table" then return nil, 0, nil end
				local n = resPack.n or #resPack
				local okFlag = true
				local serverCd = 0
				local kindHint = nil
				if n >= 1 and resPack[1] == false then okFlag = false end
				for i = 1, n do
					local rv = resPack[i]
					if type(rv) == "table" then
						local blk, rem, kh = _evalRuneCdRecord(rv, nowEpoch)
						if blk then okFlag = false end
						if rem and rem > serverCd then serverCd = rem end
						if kh and not kindHint then kindHint = kh end
					elseif type(rv) == "string" then
						local ps = _parseTimerString(rv)
						if ps and ps > serverCd then serverCd = ps end
						local lr = string.lower(rv)
						if string.find(lr, "sleep", 1, true) or string.find(lr, "cooldown", 1, true) or string.find(lr, "not ready", 1, true) then
							okFlag = false
							if not kindHint then kindHint = "perm" end
						end
					elseif type(rv) == "number" and rv > 0 and not okFlag then
						local rem = (rv > 1e8 and rv > nowEpoch) and (rv - nowEpoch) or (rv <= 86400 * 7 and rv or 0)
						if rem > serverCd then serverCd = rem end
					end
				end
				return okFlag, serverCd, kindHint
			end
			_G._AtlasOnRuneEventCall = function(args, resPack)
				local nowClk = os.clock()
				local nowEpoch = _serverNow()
				local action = type(args) == "table" and tostring(args[2] or "") or ""
				local actLow = string.lower(action)
				if actLow == "list" or actLow == "get" or actLow == "query" then return end
				local okActivate, srvCd, srvKind = _parseServerRuneResponse(resPack, nowEpoch)
				-- Identify which rune was targeted (by arg ID/pos/table, else closest rune to player)
				local targetId = nil
				local targetPos = nil
				local targetField = nil
				if type(args) == "table" then
					for i = 2, #args do
						local av = args[i]
						if type(av) == "table" then
							if av.ID ~= nil then targetId = av.ID end
							local ap = _extractPosFromPayload(av)
							if ap then targetPos = ap end
							if type(av.Field or av.Location) == "string" then targetField = av.Field or av.Location end
						elseif type(av) == "number" or (type(av) == "string" and #av > 0 and #av < 48 and string.lower(av) ~= actLow) then
							local hitField = _findFieldInText(tostring(av))
							if hitField then targetField = hitField
							elseif not targetId then targetId = av end
						end
					end
				end
				local hrpPos = (HumanoidRootPart and typeof(HumanoidRootPart.Position) == "Vector3") and HumanoidRootPart.Position or nil
				if not targetPos and hrpPos then targetPos = hrpPos end
				if not targetField and targetPos and v67 then
					local okF, fn = pcall(v67, targetPos)
					if okF and type(fn) == "string" and fn ~= "" then targetField = fn end
				end
				-- Find matching tracked rune
				local matchedKey, matchedInfo, bestD = nil, nil, math.huge
				for rk, info in _activeRunes do
					if info then
						if targetId ~= nil and info.id ~= nil and tostring(info.id) == tostring(targetId) then
							matchedKey, matchedInfo = rk, info; break
						end
						if targetPos and info.pos then
							local d = (info.pos - targetPos).Magnitude
							if d < 55 and d < bestD then
								bestD = d; matchedKey, matchedInfo = rk, info
							end
						end
					end
				end
				local recField = (matchedInfo and matchedInfo.field) or targetField or "Rune"
				local recPos = (matchedInfo and matchedInfo.pos) or targetPos
				local recId = (matchedInfo and matchedInfo.id) or targetId
				-- If server rejected activation with cooldown info (non-GUI!), record exact CD and mark perm (2h)
				if okActivate == false then
					if srvCd and srvCd > 0 then
						_recordKnownRuneKind(recId, recPos, "perm")
						local uClk = _recordRuneSleep(recId, recPos, recField, srvCd, nowClk, nowEpoch, "perm")
						if matchedInfo then
							matchedInfo.isReady = false
							matchedInfo.runeKind = "perm"
							matchedInfo.expiresClock = nil
							matchedInfo.sleepOverrideUntil = uClk
							matchedInfo.cdLeft = uClk - nowClk
						elseif recField then
							_activeRunes["rune_cd:" .. string.lower(recField)] = {
								field = recField, pos = recPos, spawnedAt = nowClk,
								isReady = false, runeKind = "perm", cdLeft = srvCd,
								sleepOverrideUntil = uClk,
								isText = true, isTimerBacked = true, keepWithList = true, id = recId,
							}
						end
						_syncRuneBanner()
					end
					pcall(_probeAuthoritativeRunes)
					return
				end
				-- Activation succeeded: distinguish Permanent (2h CD) vs Temporary (15m spawn) independently of GUI!
				local knownKind = (matchedInfo and matchedInfo.runeKind) or srvKind or _getKnownRuneKind(recId, recPos)
				if not knownKind and matchedInfo and matchedInfo.expiresClock and matchedInfo.expiresClock > nowClk and (matchedInfo.expiresClock - nowClk) <= 960 then
					knownKind = "temp"
				end
				if knownKind == "temp" then
					_recordKnownRuneKind(recId, recPos, "temp")
					if matchedKey then _activeRunes[matchedKey] = nil end
					pcall(_probeAuthoritativeRunes)
					_syncRuneBanner()
					return
				elseif knownKind == "perm" then
					local cdDur = (srvCd and srvCd > 0) and srvCd or 7200
					_recordKnownRuneKind(recId, recPos, "perm")
					local uClk = _recordRuneSleep(recId, recPos, recField, cdDur, nowClk, nowEpoch, "perm")
					if matchedInfo then
						matchedInfo.isReady = false
						matchedInfo.runeKind = "perm"
						matchedInfo.expiresClock = nil
						matchedInfo.sleepOverrideUntil = uClk
						matchedInfo.cdLeft = uClk - nowClk
					elseif recField then
						_activeRunes["rune_cd:" .. string.lower(recField)] = {
							field = recField, pos = recPos, spawnedAt = nowClk,
							isReady = false, runeKind = "perm", cdLeft = cdDur,
							sleepOverrideUntil = uClk,
							isText = true, isTimerBacked = true, keepWithList = true, id = recId,
						}
					end
					pcall(_probeAuthoritativeRunes)
					_syncRuneBanner()
					return
				end
				-- Unknown kind: re-probe server list/workspace after 0.8s without touching GUI.
				-- If the rune STILL exists (or now has a cooldown timer) => Permanent (2h CD).
				-- If the rune completely disappeared => Temporary (15m spawn).
				task.delay(0.8, function()
					local probeClk = os.clock()
					local probeEpoch = _serverNow()
					pcall(_probeAuthoritativeRunes)
					local stillExists = false
					local detectedCd = (srvCd and srvCd > 0) and srvCd or 0
					for _, info in _activeRunes do
						if info and ((recId ~= nil and info.id ~= nil and tostring(info.id) == tostring(recId)) or (recPos and info.pos and (info.pos - recPos).Magnitude < 28)) then
							stillExists = true
							if info.cdLeft and info.cdLeft > detectedCd then detectedCd = info.cdLeft end
							break
						end
					end
					if not stillExists and recPos then
						local tmHas, tmSecs = _hasPlayerTimerNear(recPos, recField)
						if tmHas then
							stillExists = true
							if tmSecs and tmSecs > detectedCd then detectedCd = tmSecs end
						end
					end
					if stillExists then
						local cdDur = (detectedCd > 0) and detectedCd or 7200
						_recordKnownRuneKind(recId, recPos, "perm")
						local uClk = _recordRuneSleep(recId, recPos, recField, cdDur, probeClk, probeEpoch, "perm")
						if matchedInfo then
							matchedInfo.isReady = false
							matchedInfo.runeKind = "perm"
							matchedInfo.expiresClock = nil
							matchedInfo.sleepOverrideUntil = uClk
							matchedInfo.cdLeft = uClk - probeClk
						else
							_activeRunes["rune_cd:" .. string.lower(recField)] = {
								field = recField, pos = recPos, spawnedAt = probeClk,
								isReady = false, runeKind = "perm", cdLeft = cdDur,
								sleepOverrideUntil = uClk,
								isText = true, isTimerBacked = true, keepWithList = true, id = recId,
							}
						end
					else
						_recordKnownRuneKind(recId, recPos, "temp")
						if matchedKey then _activeRunes[matchedKey] = nil end
					end
					_syncRuneBanner()
				end)
			end
			local _loggedRuneDiagOnce = false
			local function _logRuneDiagnostics(listRes, timersList)
				if _loggedRuneDiagOnce or not (t6 and t6.log) then return end
				_loggedRuneDiagOnce = true
				pcall(function()
					local parts = {}
					table.insert(parts, "List=" .. (type(listRes) == "table" and tostring(#listRes) or "nil"))
					local stKeys = {}
					local okS, stats = pcall(function() return u60(ClientStatCache.Get) end)
					if okS and type(stats) == "table" then
						for sk in stats do
							if type(sk) == "string" then
								local ls = string.lower(sk)
								if string.find(ls, "rune", 1, true) or string.find(ls, "anomal", 1, true) or string.find(ls, "combo", 1, true) then
									table.insert(stKeys, sk)
								end
							end
						end
					end
					table.sort(stKeys)
					table.insert(parts, "Stats=[" .. table.concat(stKeys, ",") .. "]")
					table.insert(parts, "Timers=" .. tostring(#(timersList or {})))
					if timersList and #timersList > 0 then
						local tPrev = {}
						for i = 1, math.min(#timersList, 5) do
							local ti = timersList[i]
							table.insert(tPrev, string.format("%s:%s(cd=%s,s=%s,txt=%s)", tostring(ti.field or ti.name), tostring(ti.runeKind or "?"), tostring(ti.isCooldown), tostring(ti.secs or "?"), tostring(ti.text or "")))
						end
						table.insert(parts, "TInfo=[" .. table.concat(tPrev, " | ") .. "]")
					end
					local actMods = {}
					local actFld = ReplicatedStorage:FindFirstChild("Activatables")
					if actFld then
						for _, ch in ipairs(actFld:GetChildren()) do
							local ln = string.lower(ch.Name)
							if string.find(ln, "rune", 1, true) or string.find(ln, "anomal", 1, true) then
								table.insert(actMods, ch.Name)
							end
						end
					end
					if #actMods > 0 then
						table.insert(parts, "Act=[" .. table.concat(actMods, ",") .. "]")
					end
					t6.log("RuneDiag: " .. table.concat(parts, " | "))
				end)
			end
			t9:Add("runeWatcher", function()
				local scanFolders = { "PlayerRunes", "Runes", "RuneAnomalies", "Anomalies", "Particles", "Events", "Collectibles", "Toys" }
				local lastListPoll = 0
				local lastWsScan = 0
				local lastStatsScan = 0
				while _AtlasCore.Active do
					local changed = false
					local runeOn = (t12 and t12.options and t12.options.runeComboAlert) == true
					local hasBanner = (_runeGui and _runeGui.Parent) ~= nil
					pcall(function()
						local nowLoop = os.clock()
						local nowEpochLoop = _serverNow()
						local clientCallFn = _getEventsClientCall()
						local lastListRes = nil
						if runeOn and type(clientCallFn) == "function" and (nowLoop - lastListPoll) >= 3.0 then
							lastListPoll = nowLoop
							local okL, listRes = pcall(clientCallFn, "RuneEvent", "List")
							if okL and type(listRes) == "table" then
								lastListRes = listRes
								local ch = _ingestRuneList(listRes)
								if ch then changed = true end
							end
						end
						local hrpPos = (HumanoidRootPart and typeof(HumanoidRootPart.Position) == "Vector3") and HumanoidRootPart.Position or nil
						-- Source 2: live PlayerRuneTimers entries (separated keys: rune_cd: for 2h CD vs rune_tm_temp: for 15m window!)
						-- Never let a 15m temp window timer (<= 960s) be turned into a 2h CD by sleep memory in the same field!
						local timersList = runeOn and _scanAllPlayerRuneTimers() or {}
						if runeOn and #timersList > 0 then
							for _, ti in ipairs(timersList) do
								local tField = ti.field
								if not tField and ti.pos then
									tField = _nearestLandmark(ti.pos)
								end
								if tField then
									local tFlLow = string.lower(tField)
									if ti.isCooldown == true then
										local bestRuneKey, bestRuneDist = nil, math.huge
										local fieldMatches = {}
										for rk, info in _activeRunes do
											if info and info.runeKind ~= "temp" then
												if ti.pos and info.pos then
													local d = (ti.pos - info.pos).Magnitude
													if d < 35 and d < bestRuneDist then
														bestRuneDist = d
														bestRuneKey = rk
													end
												end
												if info.field and string.lower(info.field) == tFlLow then
													table.insert(fieldMatches, rk)
												end
											end
										end
										if not bestRuneKey and #fieldMatches == 1 then
											bestRuneKey = fieldMatches[1]
										end
										local targetInfo = bestRuneKey and _activeRunes[bestRuneKey] or nil
										local existingMemUntil = targetInfo and _getRuneSleepLeft(targetInfo.id, targetInfo.pos, targetInfo.field, nowLoop, nowEpochLoop)
											or _getRuneSleepLeft(nil, ti.pos, tField, nowLoop, nowEpochLoop)
										local uClk = existingMemUntil
										if ti.secs and ti.secs > 0 then
											uClk = _recordRuneSleep(targetInfo and targetInfo.id or nil, targetInfo and targetInfo.pos or ti.pos, tField, ti.secs, nowLoop, nowEpochLoop, "perm")
										end
										local cdDur = uClk and math.max(0, uClk - nowLoop) or (ti.secs or 0)
										if targetInfo then
											if targetInfo.isReady ~= false then targetInfo.isReady = false; changed = true end
											if targetInfo.runeKind ~= "perm" then targetInfo.runeKind = "perm"; changed = true end
											targetInfo.expiresClock = nil
											if uClk and (not targetInfo.sleepOverrideUntil or uClk > targetInfo.sleepOverrideUntil) then
												targetInfo.sleepOverrideUntil = uClk
											end
											local remT = targetInfo.sleepOverrideUntil and (targetInfo.sleepOverrideUntil - nowLoop) or cdDur
											if math.floor(targetInfo.cdLeft or 0) ~= math.floor(remT) then targetInfo.cdLeft = remT; changed = true end
										else
											local cKey = "rune_cd:" .. tFlLow
											local curC = _activeRunes[cKey]
											if not curC then
												_activeRunes[cKey] = {
													field = tField, pos = ti.pos, spawnedAt = nowLoop,
													isReady = false, runeKind = "perm", cdLeft = cdDur,
													sleepOverrideUntil = uClk,
													isText = true, isTimerBacked = true, keepWithList = true
												}
												changed = true
											else
												curC.spawnedAt = nowLoop
												curC.isReady = false
												curC.runeKind = "perm"
												curC.expiresClock = nil
												if uClk and (not curC.sleepOverrideUntil or uClk > curC.sleepOverrideUntil) then
													curC.sleepOverrideUntil = uClk
												end
												local remT = curC.sleepOverrideUntil and (curC.sleepOverrideUntil - nowLoop) or cdDur
												if math.floor(curC.cdLeft or 0) ~= math.floor(remT) then curC.cdLeft = remT; changed = true end
											end
										end
									elseif ti.isWindow == true then
										-- Active 15m temporary rune window (e.g. "7:35" ticking down -> ALWAYS Ready (15m)!)
										local wSecs = ti.secs
										local wClk = wSecs and _recordRuneWindow(nil, ti.pos, tField, wSecs, nowLoop, nowEpochLoop) or nil
										local tempTarget = nil
										for _, info in _activeRunes do
											if info and info.field and string.lower(info.field) == tFlLow then
												if info.runeKind == "temp" and info.isReady ~= false then
													tempTarget = info
													break
												end
											end
										end
										if tempTarget then
											tempTarget.spawnedAt = nowLoop
											if tempTarget.isReady ~= true then tempTarget.isReady = true; changed = true end
											if tempTarget.runeKind ~= "temp" then tempTarget.runeKind = "temp"; changed = true end
											if wClk and math.floor(tempTarget.expiresClock or 0) ~= math.floor(wClk) then
												tempTarget.expiresClock = wClk
												changed = true
											end
										else
											local wKey = "rune_tm_temp:" .. tFlLow
											local curW = _activeRunes[wKey]
											if not curW then
												_activeRunes[wKey] = {
													field = tField, pos = ti.pos, spawnedAt = nowLoop,
													isReady = true, runeKind = "temp", expiresClock = wClk, cdLeft = 0,
													isText = true, isTimerBacked = true, keepWithList = true
												}
												changed = true
											else
												curW.spawnedAt = nowLoop
												curW.isReady = true
												curW.runeKind = "temp"
												if wClk and math.floor(curW.expiresClock or 0) ~= math.floor(wClk) then
													curW.expiresClock = wClk
													changed = true
												end
											end
										end
									end
								end
							end
						end
						-- Source 3 (GUI-independent): Deep ClientStatCache cooldown records (throttled to 5s)
						if runeOn and (nowLoop - lastStatsScan) >= 5.0 then
							lastStatsScan = nowLoop
							local statsCds = _collectAllStatsRunes(nowLoop, nowEpochLoop)
							for _, sr in ipairs(statsCds) do
								local uClk = _recordRuneSleep(sr.id, sr.pos, sr.field, sr.cdLeft, nowLoop, nowEpochLoop, sr.runeKind or "perm")
								local sKey = "rune_st:" .. string.lower(tostring(sr.field or sr.id))
								local existing = nil
								for _, info in _activeRunes do
									if info and info.runeKind ~= "temp" then
										if (sr.id and info.id and tostring(info.id) == tostring(sr.id)) or (sr.field and info.field and string.lower(info.field) == string.lower(sr.field)) then
											existing = info
											break
										end
									end
								end
								if existing then
									if existing.isReady ~= false then existing.isReady = false; changed = true end
									if existing.runeKind ~= "perm" then existing.runeKind = "perm"; changed = true end
									existing.expiresClock = nil
									existing.sleepOverrideUntil = (not existing.sleepOverrideUntil or uClk > existing.sleepOverrideUntil) and uClk or existing.sleepOverrideUntil
									local remS = existing.sleepOverrideUntil - nowLoop
									if math.floor(existing.cdLeft or 0) ~= math.floor(remS) then existing.cdLeft = remS; changed = true end
								elseif not _activeRunes[sKey] then
									_activeRunes[sKey] = {
										field = sr.field, pos = sr.pos, spawnedAt = nowLoop,
										isReady = false, runeKind = sr.runeKind or "perm", cdLeft = sr.cdLeft,
										sleepOverrideUntil = uClk,
										isText = true, isTimerBacked = true, keepWithList = true, id = sr.id
									}
									changed = true
								else
									local curS = _activeRunes[sKey]
									curS.spawnedAt = nowLoop
									curS.sleepOverrideUntil = (not curS.sleepOverrideUntil or uClk > curS.sleepOverrideUntil) and uClk or curS.sleepOverrideUntil
									local remS = curS.sleepOverrideUntil - nowLoop
									if math.floor(curS.cdLeft or 0) ~= math.floor(remS) then curS.cdLeft = remS; changed = true end
								end
							end
						end
						if lastListRes ~= nil or #timersList > 0 then
							_logRuneDiagnostics(lastListRes, timersList)
						end
						-- Source 4: Sync persisted 2h cooldown memory, workspace metadata & live rune billboards
						for inst, info in _activeRunes do
							if info then
								if typeof(inst) == "Instance" and inst.Parent then
									local gSecs, gIsCd, gIsWin = _readRuneOwnGuiState(inst)
									if gIsCd then
										info.isReady = false
										info.runeKind = "perm"
										info.expiresClock = nil
										if gSecs and gSecs > 0 then
											local uClk = _recordRuneSleep(info.id, info.pos, info.field, gSecs, nowLoop, nowEpochLoop, "perm")
											info.sleepOverrideUntil = uClk
											info.cdLeft = uClk - nowLoop
										end
										changed = true
									elseif gIsWin and gSecs and gSecs > 0 then
										info.isReady = true
										info.runeKind = "temp"
										local wClk = nowLoop + gSecs
										if math.floor(info.expiresClock or 0) ~= math.floor(wClk) then
											info.expiresClock = wClk
											changed = true
										end
									end
								end
								if info.runeKind ~= "temp" then
									local wsSleep, wsSecs = _findWorkspaceSleepInfo(info.pos, info.field)
									if wsSleep then
										local uClk = _getRuneSleepLeft(info.id, info.pos, info.field, nowLoop, nowEpochLoop)
										if wsSecs and wsSecs > 0 then
											uClk = _recordRuneSleep(info.id, info.pos, info.field, wsSecs, nowLoop, nowEpochLoop, "perm")
										end
										if info.isReady ~= false then info.isReady = false; changed = true end
										if info.runeKind ~= "perm" then info.runeKind = "perm"; changed = true end
										if uClk then
											info.sleepOverrideUntil = uClk
											local remW = uClk - nowLoop
											if math.floor(info.cdLeft or 0) ~= math.floor(remW) then info.cdLeft = remW; changed = true end
										end
									else
										local memUntil, memLeft = _getRuneSleepLeft(info.id, info.pos, info.field, nowLoop, nowEpochLoop)
										if memUntil then
											if info.isReady ~= false then info.isReady = false; changed = true end
											if info.runeKind ~= "perm" then info.runeKind = "perm"; changed = true end
											info.sleepOverrideUntil = memUntil
											if math.floor(info.cdLeft or 0) ~= math.floor(memLeft) then info.cdLeft = memLeft; changed = true end
										elseif info.sleepOverrideUntil and nowLoop >= info.sleepOverrideUntil then
											info.sleepOverrideUntil = nil
											info.cdLeft = 0
											if info.isReady == false then info.isReady = true; changed = true end
										end
									end
								end
							end
							if not _isAlertKeyAlive(inst, info) then
								_activeRunes[inst] = nil
								if type(inst) == "string" then _runeDismissedStr[inst] = nil end
								changed = true
							end
						end
						-- Re-surface persisted permanent 2h cooldowns even before walking near the rune!
						for mk, rec in _runeSleepMemory do
							if type(rec) == "table" and rec.untilClock and rec.untilClock > nowLoop and rec.field then
								local foundMem = false
								for _, info in _activeRunes do
									if info and info.runeKind ~= "temp" and info.field and string.lower(info.field) == string.lower(rec.field) then
										foundMem = true
										break
									end
								end
								if not foundMem and t12 and t12.options and t12.options.runeComboAlert then
									local mKey = "rune_cd:" .. string.lower(rec.field)
									_activeRunes[mKey] = {
										field = rec.field, pos = rec.pos, spawnedAt = nowLoop,
										isReady = false, runeKind = "perm", cdLeft = rec.untilClock - nowLoop,
										sleepOverrideUntil = rec.untilClock,
										isText = true, isTimerBacked = true, keepWithList = true
									}
									changed = true
								end
							end
						end
						for ak, av in _activeRunes do
							if typeof(ak) == "Instance" and not ak.Parent then
								_activeRunes[ak] = nil
								changed = true
							end
						end
						if t12 and t12.options and t12.options.runeComboAlert and (nowLoop - lastWsScan) >= 3.0 then
							lastWsScan = nowLoop
							for _, ch in ipairs(workspace:GetChildren()) do
								local cn = string.lower(ch.Name)
								if cn ~= "playerrunetimers" then
									if _registerRuneObj(ch) then changed = true end
									if (string.find(cn, "rune", 1, true) or string.find(cn, "anomal", 1, true)) and (ch:IsA("Folder") or ch:IsA("Model")) then
										for _, d in ipairs(ch:GetDescendants()) do
											if _registerRuneObj(d) then changed = true end
										end
									end
								end
							end
							for _, fn in ipairs(scanFolders) do
								local fld = workspace:FindFirstChild(fn)
								if fld then
									for _, ch in ipairs(fld:GetChildren()) do
										if _registerRuneObj(ch) then changed = true end
									end
								end
							end
						end
					end)
					if changed or hasBanner then _syncRuneBanner() end
					task.wait(runeOn and 1.0 or 2.5)
				end
			end)
			_AtlasCore.RegisterCleanup(function()
				for _, conn in ipairs(_runeConns) do
					if conn and conn.Disconnect then pcall(conn.Disconnect, conn) end
				end
				table.clear(_runeConns)
				for _, conn in ipairs(_runeDragConns) do
					if conn and conn.Disconnect then pcall(conn.Disconnect, conn) end
				end
				table.clear(_runeDragConns)
				_G._AtlasOnRuneAlert = nil
				_G._AtlasOnRuneEventCall = nil
				_G._AtlasHideRuneBanner = nil
				_hideRuneBanner()
			end)
			t5.ToggleFolder(runeFolder, true)
		end)
		if not _hcOk then
			warn("[AtlasHiveComp] init failed: " .. tostring(_hcErr))
		end
		local elapsed, reading = 2, false
		t10:Add("hiveViewer", RunService.Heartbeat:Connect(function(dt)
			if reading or not t12 or (ScreenGui and not ScreenGui.Enabled) or not (viewer.Instance and viewer.Instance.Parent and viewer.Instance.Parent.Parent and viewer.Instance.Parent.Parent.Parent) or not (viewer.Open or list.Open) then return end
			elapsed += dt
			if elapsed < 2 then return end
			elapsed, reading = 0, true
			local ok, err = pcall(refresh)
			reading = false
			if not ok or not err then
				last = nil
				for _, slot in ipairs(slots) do
					paint(slot, nil)
					slot.ring.Visible = false
					if slot.glow then slot.glow.Visible = false end
					slot.scale.Scale = 1
				end
				details:ClearAllChildren()
				status.Text = "Hive unavailable"
				if not ok then warn(err) end
			end
		end))
	end)()
