-- [AtlasV2 Module] 05_ui/03_tab_session.luau
-- Domain: ui | Orig Lines: 53945-56080 | Session Info tab
		local session, session2
		; (function()
			session, session2 = v3815("Session Info", "rbxassetid://2659216738", true)
			local folder = v3816("Items received", session)
			local emptyLbl = v3814("No item changes yet", folder)
			emptyLbl.TextColor3 = Color3.fromRGB(165, 165, 165)
			local view = instanceNew("ScrollingFrame")
			view.Size = UDim2.new(1, - 5, 0, 320)
			view.BackgroundTransparency = 1
			view.BorderSizePixel = 0
			view.CanvasSize = UDim2.new()
			view.ScrollBarThickness = 4
			view.ScrollingDirection = Enum.ScrollingDirection.Y
			view.Parent = folder.Box
			t5.ToggleFolder(folder, true)
			local previous, netDeltas, cells = nil, {}, {}
			local stickerGains = {}
			local recentStickerAlerts = {}
			local function renderItemsReceived()
				if not session or not session.Parent or not session.Parent.Parent or not folder.Open then return end
				local entries = {}
				for sName, sCnt in stickerGains do
					if sCnt > 0 then
						table.insert(entries, {key = "stk::" .. sName, label = sName, delta = sCnt, isSticker = true})
					end
				end
				for key, delta in netDeltas do
					if delta ~= 0 then
						table.insert(entries, {key = key, label = display(key), delta = delta, isSticker = false})
					end
				end
				table.sort(entries, function(a, b)
					if a.isSticker ~= b.isSticker then return a.isSticker end
					return a.label < b.label
				end)
				emptyLbl.Visible = (#entries == 0)
				local active = {}
				local viewW = view.AbsoluteSize.X > 0 and view.AbsoluteSize.X or 250
				local cols = math.clamp(math.floor(viewW / 122), 2, 3)
				local rowH, gap = 32, 4
				for i, ent in ipairs(entries) do
					local key = ent.key
					local delta = ent.delta
					active[key] = true
					local cell = cells[key]
					if not cell then
						local box = instanceNew("Frame")
						box.BorderSizePixel = 0
						box.Parent = view
						local corner = instanceNew("UICorner")
						corner.CornerRadius = UDim.new(0, 4)
						corner.Parent = box
						local stroke = instanceNew("UIStroke")
						stroke.Thickness = 1
						stroke.Transparency = 0.48
						stroke.Parent = box
						if ent.isSticker then
							local sTex = _G._AtlasResolveStickerIcon and _G._AtlasResolveStickerIcon(ent.label) or "rbxassetid://15742519363"
							local sCol = (_G._AtlasGetStickerTokenColor and _G._AtlasGetStickerTokenColor(ent.label)) or Color3.fromRGB(246, 206, 98)
							if _G._AtlasRenderFrontToken then
								_G._AtlasRenderFrontToken(box, sTex, 4, 5, 22, sCol, box.ZIndex + 1)
							else
								local sImg = instanceNew("ImageLabel")
								sImg.BackgroundTransparency = 1
								sImg.Position = UDim2.fromOffset(4, 5)
								sImg.Size = UDim2.fromOffset(22, 22)
								sImg.ScaleType = Enum.ScaleType.Fit
								sImg.Image = sTex
								sImg.Parent = box
							end
						else
							icon(box, key, 4, 5, 22)
						end
						local textL = instanceNew("TextLabel")
						textL.BackgroundTransparency = 1
						textL.Position = UDim2.fromOffset(30, 1)
						textL.Size = UDim2.new(1, - 34, 1, - 2)
						textL.Font = Enum.Font.GothamBold
						textL.TextSize = 11
						textL.TextXAlignment = Enum.TextXAlignment.Left
						textL.TextYAlignment = Enum.TextYAlignment.Center
						textL.TextWrapped = true
						textL.TextTruncate = Enum.TextTruncate.AtEnd
						textL.Parent = box
						cell = {box = box, stroke = stroke, text = textL}
						cells[key] = cell
					end
					local colIdx = (i - 1) % cols
					local rowIdx = (i - 1) // cols
					cell.box.Size = UDim2.new(1 / cols, - gap, 0, rowH)
					cell.box.Position = UDim2.new(colIdx / cols, 0, 0, rowIdx * (rowH + gap))
					if ent.isSticker then
						local accent = Color3.fromRGB(255, 214, 96)
						cell.box.BackgroundColor3 = Color3.fromRGB(50, 40, 16)
						cell.box.BackgroundTransparency = 0.08
						cell.stroke.Color = accent
						cell.text.TextColor3 = accent
						cell.text.Text = "x" .. tostring(delta) .. " " .. ent.label
					else
						local isPos = delta > 0
						local accent = isPos and Color3.fromRGB(98, 226, 158) or Color3.fromRGB(255, 118, 108)
						cell.box.BackgroundColor3 = isPos and Color3.fromRGB(20, 44, 34) or Color3.fromRGB(48, 24, 28)
						cell.box.BackgroundTransparency = 0.12
						cell.stroke.Color = accent
						cell.text.TextColor3 = accent
						local prefix = isPos and "x" or "-x"
						cell.text.Text = prefix .. fmtLootCount(delta) .. " " .. ent.label
					end
				end
				for key, cell in cells do
					if not active[key] then
						cell.box:Destroy()
						cells[key] = nil
					end
				end
				local totalRows = math.ceil(#entries / cols)
				view.CanvasSize = UDim2.fromOffset(0, totalRows * (rowH + gap))
			end
			_G._AtlasRecordStickerReceived = function(rawAlert)
				if type(rawAlert) ~= "string" or rawAlert == "" then return end
				local cleaned = rawAlert:gsub("^%s*%[+", ""):gsub("%]+%s*$", "")
				local qtyStr, rest = cleaned:match("^%+(%d+)%s+(.*)$")
				local qty = tonumber(qtyStr) or 1
				local nm = rest or cleaned
				nm = nm:gsub("%s*%([Ff]rom%s+[^%)]*%)%s*", " ")
				nm = nm:gsub("%s*%([Ss]ent%s+[Tt]o%s+[^%)]*%)%s*", " ")
				nm = nm:gsub("%s+", " "):match("^%s*(.-)%s*$") or nm
				if nm == "" then nm = "Sticker" end
				local nowC = os.clock()
				local dedupKey = string.lower(nm) .. ":" .. tostring(qty)
				if recentStickerAlerts[dedupKey] and (nowC - recentStickerAlerts[dedupKey]) < 2.5 then
					return
				end
				for rk, rt in recentStickerAlerts do
					if (nowC - rt) > 5.0 then recentStickerAlerts[rk] = nil end
				end
				recentStickerAlerts[dedupKey] = nowC
				stickerGains[nm] = (stickerGains[nm] or 0) + qty
				if t6 and t6.log then pcall(t6.log, "Sticker received: +" .. tostring(qty) .. " " .. nm) end
				pcall(renderItemsReceived)
			end
			local _stkIconCache = {}
			local _leafFallbackColors = {
				["reniform leaf"] = Color3.fromRGB(86, 198, 96),
				["spatulate leaf"] = Color3.fromRGB(94, 206, 108),
				["rhomboid leaf"] = Color3.fromRGB(108, 212, 92),
				["oblique leaf"] = Color3.fromRGB(78, 190, 106),
				["lyrate leaf"] = Color3.fromRGB(122, 214, 96),
				["lanceolate leaf"] = Color3.fromRGB(74, 184, 94),
				["hastate leaf"] = Color3.fromRGB(98, 204, 114),
				["elliptic leaf"] = Color3.fromRGB(88, 196, 112),
				["cordate leaf"] = Color3.fromRGB(112, 208, 100),
				["cuneate leaf"] = Color3.fromRGB(82, 194, 88),
				["cunate leaf"] = Color3.fromRGB(82, 194, 88),
				["blowing leaf"] = Color3.fromRGB(142, 232, 168),
			}
			local _leafFallbackIds = {
				["spatulate leaf"] = "rbxassetid://15618107311",
				["rhomboid leaf"] = "rbxassetid://15618107456",
				["reniform leaf"] = "rbxassetid://15618107558",
				["oblique leaf"] = "rbxassetid://15618107778",
				["lyrate leaf"] = "rbxassetid://15618107954",
				["lanceolate leaf"] = "rbxassetid://15618108161",
				["hastate leaf"] = "rbxassetid://15618108366",
				["elliptic leaf"] = "rbxassetid://15618108514",
				["cordate leaf"] = "rbxassetid://15618108724",
				["cuneate leaf"] = "rbxassetid://15618109827",
				["cunate leaf"] = "rbxassetid://15618109827",
			}
			local function _normStkName(s)
				local low = string.lower(tostring(s or ""))
				low = low:gsub("%s+sticker%s*$", ""):gsub("^%s+", ""):gsub("%s+$", "")
				return low
			end
			_G._AtlasGetStickerTokenColor = function(rawName)
				local nk = _normStkName(rawName)
				if _leafFallbackColors[nk] then return _leafFallbackColors[nk] end
				if string.find(nk, "leaf", 1, true) then return Color3.fromRGB(92, 204, 104) end
				if string.find(nk, "black star", 1, true) then return Color3.fromRGB(214, 152, 98) end
				if string.find(nk, "cyan star", 1, true) then return Color3.fromRGB(112, 214, 248) end
				if string.find(nk, "shining star", 1, true) or string.find(nk, "star", 1, true) then return Color3.fromRGB(246, 214, 108) end
				if string.find(nk, "snowflake", 1, true) then return Color3.fromRGB(132, 224, 255) end
				return Color3.fromRGB(246, 206, 98)
			end
			_G._AtlasResolveStickerIcon = function(rawName)
				local nk = _normStkName(rawName)
				if nk == "" then return "rbxassetid://15742519363" end
				if _stkIconCache[nk] then return _stkIconCache[nk] end
				local foundTex = nil
				pcall(function()
					local stTypes = t11 and t11.StickerTypes
					if type(stTypes) == "table" then
						for k, def in stTypes do
							if type(def) == "table" then
								local kn = _normStkName(k)
								local dn = _normStkName(def.DisplayName)
								if kn == nk or dn == nk or (nk ~= "" and (kn:find(nk, 1, true) or dn:find(nk, 1, true))) then
									for _, fld in ipairs({"Icon", "Image", "Texture", "Decal"}) do
										local val = def[fld]
										if type(val) == "string" and val ~= "" then
											foundTex = val:match("^rbxassetid://") and val or (val:match("^%d+$") and ("rbxassetid://" .. val) or val)
											break
										elseif type(val) == "number" and val > 1000 then
											foundTex = "rbxassetid://" .. tostring(math.floor(val))
											break
										end
									end
									if foundTex then break end
								end
							end
						end
					end
				end)
				if not foundTex and _leafFallbackIds[nk] then
					foundTex = _leafFallbackIds[nk]
				end
				if not foundTex then
					foundTex = "rbxassetid://15742519363"
				end
				_stkIconCache[nk] = foundTex
				return foundTex
			end
			_G._AtlasRenderFrontToken = function(parent, tex, x, y, size, rimCol, zIndex)
				if not parent then return nil end
				size = size or 20
				rimCol = rimCol or Color3.fromRGB(238, 206, 112)
				local z = zIndex or (parent.ZIndex + 1)
				local disc = instanceNew("Frame")
				disc.Name = "FrontTokenBadge"
				disc.Size = UDim2.fromOffset(size, size)
				disc.Position = UDim2.fromOffset(x or 0, y or 0)
				disc.BackgroundColor3 = rimCol:Lerp(Color3.fromRGB(16, 20, 26), 0.72)
				disc.BorderSizePixel = 0
				disc.ZIndex = z
				disc.Parent = parent
				local dc = instanceNew("UICorner")
				dc.CornerRadius = UDim.new(1, 0)
				dc.Parent = disc
				local ds = instanceNew("UIStroke")
				ds.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				ds.Color = rimCol
				ds.Thickness = 1.6
				ds.Transparency = 0.08
				ds.Parent = disc
				local img = instanceNew("ImageLabel")
				img.BackgroundTransparency = 1
				img.AnchorPoint = Vector2.new(0.5, 0.5)
				img.Position = UDim2.fromScale(0.5, 0.5)
				img.Size = UDim2.fromOffset(math.max(10, size - 6), math.max(10, size - 6))
				img.ScaleType = Enum.ScaleType.Fit
				img.Image = (type(tex) == "string" and tex ~= "") and tex or "rbxassetid://15742519363"
				img.ZIndex = z + 1
				img.Parent = disc
				return disc
			end
			_G._AtlasRenderItemIcon = function(parent, key, x, y, size)
				if not parent or not key then return false end
				if type(key) == "string" and key:sub(1, 5) == "stk::" then
					local sName = key:sub(6)
					local sTex = _G._AtlasResolveStickerIcon(sName)
					local sCol = _G._AtlasGetStickerTokenColor(sName)
					_G._AtlasRenderFrontToken(parent, sTex, x or 0, y or 0, size or 20, sCol, (parent.ZIndex or 1) + 1)
					return true
				end
				local ok = pcall(icon, parent, key, x or 0, y or 0, size or 20)
				return ok
			end
			_G._AtlasGetItemsSnapshot = function()
				local out = {}
				for sName, sCnt in stickerGains do
					if sCnt > 0 then
						table.insert(out, {
							key = "stk::" .. sName,
							name = sName,
							count = sCnt,
							isSticker = true,
							icon = _G._AtlasResolveStickerIcon(sName),
							rimColor = _G._AtlasGetStickerTokenColor(sName),
						})
					end
				end
				for key, delta in netDeltas do
					if delta ~= 0 then
						table.insert(out, {key = key, name = display(key), count = delta, isSticker = false, icon = resolveItemIconId and resolveItemIconId(key) or nil})
					end
				end
				table.sort(out, function(a, b)
					if a.isSticker ~= b.isSticker then return a.isSticker end
					return a.name < b.name
				end)
				return out
			end
			_G._AtlasFormatItemCount = fmtLootCount
			local _itemsNeedRender = true
			local function sampleLoot(data)
				if not data or not data.Eggs then return end
				local changed
				previous, changed = trackGains(previous, netDeltas, data)
				if changed then _itemsNeedRender = true end
				if _itemsNeedRender and session and session.Parent and session.Parent.Parent and folder.Open then
					_itemsNeedRender = false
					renderItemsReceived()
				end
			end
			local timeFolder = v3816("Time Breakdown", session, session2)
			local headerRow = instanceNew("Frame")
			headerRow.Size = UDim2.new(1, - 4, 0, 20)
			headerRow.BackgroundTransparency = 1
			headerRow.Parent = timeFolder.Box
			local stateDot = instanceNew("Frame")
			stateDot.Size = UDim2.fromOffset(7, 7)
			stateDot.Position = UDim2.fromOffset(4, 6)
			stateDot.BorderSizePixel = 0
			stateDot.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
			stateDot.Parent = headerRow
			local sdc = instanceNew("UICorner")
			sdc.CornerRadius = UDim.new(1, 0)
			sdc.Parent = stateDot
			local stateLbl = instanceNew("TextLabel")
			stateLbl.BackgroundTransparency = 1
			stateLbl.Position = UDim2.fromOffset(16, 0)
			stateLbl.Size = UDim2.new(1, - 66, 1, 0)
			stateLbl.Font = Enum.Font.GothamBold
			stateLbl.TextSize = 11
			stateLbl.TextXAlignment = Enum.TextXAlignment.Left
			stateLbl.TextTruncate = Enum.TextTruncate.AtEnd
			stateLbl.Text = "Detecting..."
			stateLbl.TextColor3 = Color3.fromRGB(237, 237, 237)
			stateLbl.Parent = headerRow
			local resetBtn = instanceNew("TextButton")
			resetBtn.Text = "Reset"
			resetBtn.Font = Enum.Font.GothamBold
			resetBtn.TextSize = 10
			resetBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
			resetBtn.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
			resetBtn.BorderSizePixel = 0
			resetBtn.Size = UDim2.fromOffset(44, 18)
			resetBtn.Position = UDim2.new(1, - 44, 0, 1)
			resetBtn.Parent = headerRow
			local rbc = instanceNew("UICorner")
			rbc.CornerRadius = UDim.new(0, 4)
			rbc.Parent = resetBtn
			local stackTrack = instanceNew("Frame")
			stackTrack.Size = UDim2.new(1, - 4, 0, 5)
			stackTrack.BackgroundColor3 = Color3.fromRGB(14, 12, 13)
			stackTrack.BorderSizePixel = 0
			stackTrack.ClipsDescendants = true
			stackTrack.Parent = timeFolder.Box
			local stc = instanceNew("UICorner")
			stc.CornerRadius = UDim.new(1, 0)
			stc.Parent = stackTrack
			local stackLayout = instanceNew("UIListLayout")
			stackLayout.FillDirection = Enum.FillDirection.Horizontal
			stackLayout.SortOrder = Enum.SortOrder.LayoutOrder
			stackLayout.Parent = stackTrack
			local timeDefs = {
				{id = "farm", label = "Farming", accent = Color3.fromRGB(84, 204, 140)},
				{id = "fieldIdle", label = "On Field (Idle)", accent = Color3.fromRGB(41, 74, 122)},
				{id = "offField", label = "Off Field", accent = Color3.fromRGB(165, 165, 165)},
				{id = "convert", label = "Converting", accent = Color3.fromRGB(236, 184, 72)},
			}
			local timeTotals = {farm = 0, fieldIdle = 0, offField = 0, convert = 0}
			local timeUI, stackSegs = {}, {}
			for idx, def in ipairs(timeDefs) do
				local seg = instanceNew("Frame")
				seg.LayoutOrder = idx
				seg.BorderSizePixel = 0
				seg.BackgroundColor3 = def.accent
				seg.Size = UDim2.new(0, 0, 1, 0)
				seg.Parent = stackTrack
				stackSegs[def.id] = seg
				local row = instanceNew("Frame")
				row.Size = UDim2.new(1, - 4, 0, 24)
				row.BackgroundColor3 = def.accent
				row.BackgroundTransparency = 1
				row.BorderSizePixel = 0
				row.Parent = timeFolder.Box
				local rc = instanceNew("UICorner")
				rc.CornerRadius = UDim.new(0, 4)
				rc.Parent = row
				local dot = instanceNew("Frame")
				dot.Size = UDim2.fromOffset(6, 6)
				dot.Position = UDim2.fromOffset(6, 8)
				dot.BackgroundColor3 = def.accent
				dot.BorderSizePixel = 0
				dot.Parent = row
				local dc = instanceNew("UICorner")
				dc.CornerRadius = UDim.new(1, 0)
				dc.Parent = dot
				local nameL = instanceNew("TextLabel")
				nameL.BackgroundTransparency = 1
				nameL.Position = UDim2.fromOffset(18, 0)
				nameL.Size = UDim2.new(0.54, - 18, 0, 21)
				nameL.Font = Enum.Font.Gotham
				nameL.TextSize = 11
				nameL.TextXAlignment = Enum.TextXAlignment.Left
				nameL.TextColor3 = Color3.fromRGB(224, 214, 208)
				nameL.Text = def.label
				nameL.Parent = row
				local valL = instanceNew("TextLabel")
				valL.BackgroundTransparency = 1
				valL.Position = UDim2.new(0.54, 0, 0, 0)
				valL.Size = UDim2.new(0.46, - 6, 0, 21)
				valL.Font = Enum.Font.GothamBold
				valL.TextSize = 11
				valL.TextXAlignment = Enum.TextXAlignment.Right
				valL.TextColor3 = def.accent
				valL.Text = "00:00:00  0%"
				valL.Parent = row
				local lineBg = instanceNew("Frame")
				lineBg.Position = UDim2.fromOffset(18, 21)
				lineBg.Size = UDim2.new(1, - 24, 0, 2)
				lineBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				lineBg.BackgroundTransparency = 0.92
				lineBg.BorderSizePixel = 0
				lineBg.Parent = row
				local lineFill = instanceNew("Frame")
				lineFill.Size = UDim2.new(0, 0, 1, 0)
				lineFill.BackgroundColor3 = def.accent
				lineFill.BorderSizePixel = 0
				lineFill.Parent = lineBg
				timeUI[def.id] = {row = row, name = nameL, val = valL, fill = lineFill, def = def}
			end
			resetBtn.Activated:Connect(function()
				timeTotals.farm, timeTotals.fieldIdle, timeTotals.offField, timeTotals.convert = 0, 0, 0, 0
			end)
			t5.ToggleFolder(timeFolder, true)
			local function fmtHMS(sec)
				sec = math.max(0, math.floor(tonumber(sec) or 0))
				return string.format("%02d:%02d:%02d", sec // 3600, (sec // 60) % 60, sec % 60)
			end
			local _lastPollen, _lastPollenDropAt, _lastPollenGainAt = nil, - 10, - 10
			local _csRef, _polRef, _abRef, _abTxtRef, _spRef = nil, nil, nil, nil, nil
			local function detectState()
				local nowClk = os.clock()
				local ch = LocalPlayer and LocalPlayer.Character
				local root = ch and ch:FindFirstChild("HumanoidRootPart")
				local curField =(root and v67) and v67(root.Position) or nil
				local statusTxt =(t6 and type(t6._currentText) == "string") and t6._currentText or ""
				if not _csRef or not _csRef.Parent then
					_csRef = LocalPlayer and LocalPlayer:FindFirstChild("CoreStats")
					_polRef = nil
				end
				if _csRef and (not _polRef or _polRef.Parent ~= _csRef) then
					_polRef = _csRef:FindFirstChild("Pollen")
				end
				local pVal = (_polRef and tonumber(_polRef.Value)) or 0
				if _lastPollen ~= nil then
					if pVal < _lastPollen then
						_lastPollenDropAt = nowClk
					elseif pVal > _lastPollen then
						_lastPollenGainAt = nowClk
					end
				end
				_lastPollen = pVal
				local isConverting = false
				if string.find(statusTxt, "Converting", 1, true) then
					isConverting = true
				end
				if not isConverting then
					if not _abRef or not _abRef.Parent then
						local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
						local sg = pg and pg:FindFirstChild("ScreenGui")
						_abRef = sg and sg:FindFirstChild("ActivateButton")
						_abTxtRef = nil
					end
					if _abRef then
						if not _abTxtRef or _abTxtRef.Parent ~= _abRef then
							_abTxtRef = _abRef:FindFirstChild("TextBox") or _abRef:FindFirstChildWhichIsA("TextLabel") or (_abRef:IsA("TextButton") and _abRef or nil)
						end
						local btnTxt = _abTxtRef and _abTxtRef.Text or ""
						if type(btnTxt) == "string" and string.find(btnTxt, "Stop Making Honey", 1, true) then
							isConverting = true
						end
					end
				end
				if not isConverting and root then
					if not _spRef or not _spRef.Parent then
						_spRef = LocalPlayer and LocalPlayer:FindFirstChild("SpawnPos")
					end
					if _spRef then
						local sp = _spRef.Value
						local hivePos = typeof(sp) == "CFrame" and sp.Position or (typeof(sp) == "Vector3" and sp or nil)
						if hivePos and (root.Position - hivePos).Magnitude <= 18 and pVal > 0 and (nowClk - _lastPollenDropAt) < 2.5 then
							isConverting = true
						end
					end
				end
				if isConverting then return "convert", curField end
				if curField then
					local busyNonFarm = statusTxt ~= "" and (
					string.find(statusTxt, "Killing", 1, true)
					or string.find(statusTxt, "Buying", 1, true)
					or string.find(statusTxt, "Using", 1, true)
					or string.find(statusTxt, "Equiping", 1, true)
					or string.find(statusTxt, "Doing", 1, true)
					or string.find(statusTxt, "Collecting", 1, true)
					or string.find(statusTxt, "Claiming", 1, true)
				)
					local gainingPollen =(nowClk - _lastPollenGainAt) < 3.0
					local rv = root and root.AssemblyLinearVelocity
					local movingOnField = rv and ((rv.X * rv.X + rv.Z * rv.Z) > 2.25) or false
					local autoFarming =(u27 ~= nil) and t12 and t12.autofarm and (t12.autofarm.enabled == true) and (not busyNonFarm) and (gainingPollen or movingOnField)
					local isFarming =(not busyNonFarm) and (gainingPollen or autoFarming)
					return isFarming and "farm" or "fieldIdle", curField
				end
				return "offField", nil
			end
			local elapsed, uiElapsed, stateAccum, reading = 1, 0.5, 0.2, false
			local cachedOkS, cachedState, cachedField = false, "offField", nil
			t10:Add("sessionGains", RunService.Heartbeat:Connect(function(dt)
				local safeDt = math.clamp(dt, 0, 1)
				stateAccum += safeDt
				if stateAccum >= 0.2 then
					local okS, curState, curField = pcall(detectState)
					cachedOkS, cachedState, cachedField = okS, curState, curField
					if okS and curState and timeTotals[curState] ~= nil then
						timeTotals[curState] += stateAccum
					end
					stateAccum = 0
				end
				uiElapsed += safeDt
				if uiElapsed >= 0.5 and (not ScreenGui or ScreenGui.Enabled) and session.Parent.Parent and timeFolder.Open then
					uiElapsed = 0
					local sum = math.max(0.001, timeTotals.farm + timeTotals.fieldIdle + timeTotals.offField + timeTotals.convert)
					local activeId =(cachedOkS and cachedState) or "offField"
					local activeDef = timeUI[activeId] and timeUI[activeId].def
					if activeDef then
						stateDot.BackgroundColor3 = activeDef.accent
						stateLbl.Text = activeDef.label ..(cachedField and (" • " .. cachedField) or (activeId == "convert" and " • Hive" or ""))
						stateLbl.TextColor3 = activeDef.accent
					end
					for _, def in ipairs(timeDefs) do
						local sec = timeTotals[def.id]
						local frac = math.clamp(sec / sum, 0, 1)
						local ui = timeUI[def.id]
						local isActive =(def.id == activeId)
						ui.val.Text = string.format("%s  %d%%", fmtHMS(sec), math.floor(frac * 100 + 0.5))
						ui.fill.Size = UDim2.new(frac, 0, 1, 0)
						ui.row.BackgroundTransparency = isActive and 0.86 or 1
						ui.name.Font = isActive and Enum.Font.GothamBold or Enum.Font.Gotham
						ui.name.TextColor3 = isActive and Color3.fromRGB(246, 248, 252) or Color3.fromRGB(196, 204, 218)
						stackSegs[def.id].Size = UDim2.new(frac, 0, 1, 0)
					end
				end
				elapsed += safeDt
				if reading or elapsed < 1 or not t12 then return end
				elapsed, reading = 0, true
				local data = (_G._AtlasGetStatsCached and _G._AtlasGetStatsCached(0.8)) or nil
				local okD = (data ~= nil)
				if not okD then
					okD, data = pcall(u60, ClientStatCache.Get)
				end
				if okD and data then
					pcall(sampleLoot, data)
				else
					emptyLbl.Text = "Inventory unavailable"
					emptyLbl.Visible = true
				end
				reading = false
			end))
			_G._AtlasGetTimeBreakdown = function()
				local total = timeTotals.farm + timeTotals.fieldIdle + timeTotals.offField + timeTotals.convert
				local sum = math.max(0.001, total)
				local activeId = (cachedOkS and cachedState) or "offField"
				local activeDef = timeUI[activeId] and timeUI[activeId].def
				local rows = {}
				for _, def in ipairs(timeDefs) do
					local sec = timeTotals[def.id] or 0
					table.insert(rows, {
						id = def.id,
						label = def.label,
						color = def.accent,
						sec = sec,
						frac = math.clamp(sec / sum, 0, 1),
						active = (def.id == activeId),
						hms = fmtHMS(sec),
					})
				end
				return {
					activeId = activeId,
					activeLabel = activeDef and activeDef.label or "Detecting...",
					activeColor = activeDef and activeDef.accent or Color3.fromRGB(160, 174, 200),
					activeField = cachedField or (activeId == "convert" and "Hive" or nil),
					totalSec = total,
					totalHms = fmtHMS(total),
					rows = rows,
					reset = function()
						timeTotals.farm, timeTotals.fieldIdle, timeTotals.offField, timeTotals.convert = 0, 0, 0, 0
					end,
				}
			end
			local _aiOk, _aiErr = pcall(function()
				local amuletFolder = v3816("Amulet Impact", session, session2)
				if amuletFolder and amuletFolder.Instance then
					amuletFolder.Instance.Visible = false
					amuletFolder.Instance.Parent = nil
				end
				if t5._folders then
					t5._folders["Session Info::Amulet Impact"] = nil
					t5._folders["Toys::Amulet Impact"] = nil
				end
				local amuletSlots = {
					"Star Amulet",
					"Moon Amulet",
					"Ant Amulet",
					"Shell Amulet",
					"Cog Amulet",
					"King Beetle Amulet",
					"Stick Bug Amulet",
				}
				local selSlot = "Star Amulet"
				local selColor =(t12.amulet and t12.amulet.focusColor16) or "Auto"
				if t12.amulet then
					if t12.amulet.smartPopup16 == nil then t12.amulet.smartPopup16 = true end
					if type(t12.amulet.minAcceptPct16) ~= "number" then t12.amulet.minAcceptPct16 = 0 end
					if t12.amulet.beesmasMode16 == nil then t12.amulet.beesmasMode16 = true end
				end
				local _recalcAmulet, _refreshOpenRoll, _syncThreshUI
				local _threshSliders = {}
				local slotDrop = v3820("Amulet", amuletFolder, amuletSlots, false, function(v)
					if type(v) == "string" and v ~= "" then selSlot = v end
					if _recalcAmulet then pcall(_recalcAmulet) end
				end)
				if slotDrop and slotDrop.Button then
					slotDrop.Button.Text = "   Amulet: " .. selSlot
				end
				local colorDrop = v3820("Color", amuletFolder, {"Auto", "Blue", "Red", "White", "Mixed"}, false, function(v)
					if type(v) == "string" and v ~= "" then
						selColor = v
						if t12.amulet then
							t12.amulet.focusColor16 = v
							pcall(function() if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end end)
						end
					end
					if _recalcAmulet then pcall(_recalcAmulet) end
					if _refreshOpenRoll then pcall(_refreshOpenRoll) end
				end)
				if colorDrop and colorDrop.Button then
					colorDrop.Button.Text = "   Color: " .. selColor
				end
				local amMinAcceptSl = v3821("Min HPH Accept (%)", amuletFolder, function(v)
					local nv = math.clamp(tonumber(v) or 0, -15, 15)
					if t12.amulet then
						t12.amulet.minAcceptPct16 = nv
						if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
					end
					if _syncThreshUI then _syncThreshUI(nv) end
				end, - 15, 15, t12.amulet, "minAcceptPct16", {
					Left = true, Res = 0.5,
					Tooltip = "Minimum net HPH % (-15% to +15%) to stop & review.\nBelow this value auto-roll keeps going.\nBlue always requires Pop Star."
				})
				table.insert(_threshSliders, amMinAcceptSl)
				t5.SetSlider(amMinAcceptSl, t12.amulet and t12.amulet.minAcceptPct16 or 0, true)
				local _beesmasToggles = {}
				local _syncBeesmasUI
				local amBeesmasTg = v3818("Beesmas (Shower x2.00)", amuletFolder, function(on)
					if _syncBeesmasUI then _syncBeesmasUI(on) end
				end, t12.amulet, "beesmasMode16", {
					Tooltip = "Assumed Star Shower buff over 55s cycle:\nON (Beesmas, default): x2.00+\nOFF (Normal): x1.40"
				})
				table.insert(_beesmasToggles, amBeesmasTg)
				t5.ToggleSwitch(amBeesmasTg, not t12.amulet or t12.amulet.beesmasMode16 ~= false, true)
				local lblShowerNote = v3814("Beesmas active: Shower x2.00 assumed (off: x1.40)", amuletFolder)
				lblShowerNote.TextColor3 = Color3.fromRGB(204, 214, 228)
				lblShowerNote.TextWrapped = true
				lblShowerNote.AutomaticSize = Enum.AutomaticSize.Y
				local lblHead = v3814("Equipped: —", amuletFolder)
				lblHead.Font = Enum.Font.GothamBold
				lblHead.TextColor3 = Color3.fromRGB(246, 249, 255)
				lblHead.TextWrapped = true
				lblHead.AutomaticSize = Enum.AutomaticSize.Y
				local lblBasis = v3814("Basis: —", amuletFolder)
				lblBasis.TextColor3 = Color3.fromRGB(206, 216, 232)
				lblBasis.TextWrapped = true
				lblBasis.AutomaticSize = Enum.AutomaticSize.Y
				local lblFarm = v3814("Main Color Farm: —", amuletFolder)
				lblFarm.TextColor3 = Color3.fromRGB(118, 238, 162)
				lblFarm.TextWrapped = true
				lblFarm.AutomaticSize = Enum.AutomaticSize.Y
				local lblCap = v3814("Theo Cap / Balloon: —", amuletFolder)
				lblCap.TextColor3 = Color3.fromRGB(134, 208, 255)
				lblCap.TextWrapped = true
				lblCap.AutomaticSize = Enum.AutomaticSize.Y
				local lblFreq = v3814("Token Freq (BAR): —", amuletFolder)
				lblFreq.TextColor3 = Color3.fromRGB(222, 180, 255)
				lblFreq.TextWrapped = true
				lblFreq.AutomaticSize = Enum.AutomaticSize.Y
				local lblConv = v3814("Convert Rate: —", amuletFolder)
				lblConv.TextColor3 = Color3.fromRGB(252, 208, 96)
				lblConv.TextWrapped = true
				lblConv.AutomaticSize = Enum.AutomaticSize.Y
				local lblNet = v3814("Net Impact: —", amuletFolder)
				lblNet.Font = Enum.Font.GothamBold
				lblNet.TextColor3 = Color3.fromRGB(102, 242, 152)
				lblNet.TextWrapped = true
				lblNet.AutomaticSize = Enum.AutomaticSize.Y
				local lblRoll = v3814("Roll Compare: open amulet popup", amuletFolder)
				lblRoll.TextColor3 = Color3.fromRGB(208, 218, 234)
				lblRoll.TextWrapped = true
				lblRoll.AutomaticSize = Enum.AutomaticSize.Y
				local function _readMC(mc, keys)
					if type(mc) ~= "table" then return nil end
					for _, k in ipairs(keys) do
						local v = mc[k]
						if type(v) == "number" then return v end
						if type(v) == "table" then
							local inner = tonumber(v._) or tonumber(v.Value) or tonumber(v.Total)
							if inner then return inner end
						end
					end
					return nil
				end
				local function _parseAmuletLines(lines, mods)
					local parsed = {
						passives = {},
						convertMul = 1,
						convertAdd = 0,
						capacityMul = 1,
						pollenAdd = 0,
						bluePollenAdd = 0,
						redPollenAdd = 0,
						whitePollenAdd = 0,
						beeGatherAdd = 0,
						instConvAdd = 0,
						critAdd = 0,
						barAdd = 0,
						raw = {},
					}
					local modIdx = 0
					for _, line in ipairs(lines) do
						local cleanLine = string.gsub(tostring(line or ""), "<[^>]+>", "")
						cleanLine = string.match(cleanLine, "^%s*(.-)%s*$") or ""
						if cleanLine == "" then
						elseif string.find(cleanLine, "Passive:", 1, true) then
							local pName = string.match(cleanLine, "Passive:%s*(.+)")
							if pName then
								pName = string.match(pName, "^%s*(.-)%s*$") or pName
								table.insert(parsed.passives, pName)
							end
						else
							modIdx += 1
							local mObj = mods and mods[modIdx]
							local numStr, pctSign, name = string.match(string.gsub(cleanLine, ",", ""), "([x+%-]?%d+%.?%d*)(%%?)%s+(.+)")
							if numStr and name then
								local op = string.sub(numStr, 1, 1)
								local num =(op == "x" or op == "+") and tonumber(string.sub(numStr, 2)) or tonumber(numStr)
								if num then
									local isMul =(op == "x") or (mObj and mObj.Op == "Mul")
									local valFrac =(pctSign == "%") and (num / 100) or num
									if mObj and type(mObj.Value) == "number" then
										if isMul then
											valFrac =(mObj.Value >= 1) and mObj.Value or (1 + mObj.Value)
										else
											valFrac = mObj.Value
										end
									end
									local low = string.match(string.lower(name), "^%s*(.-)%s*$") or ""
									if low == "convert rate" then
										if isMul then parsed.convertMul *= valFrac else parsed.convertAdd += valFrac end
									elseif low == "capacity" then
										if isMul then parsed.capacityMul *= valFrac end
									elseif low == "pollen" then
										parsed.pollenAdd += valFrac
									elseif low == "blue pollen" then
										parsed.bluePollenAdd += valFrac
									elseif low == "red pollen" then
										parsed.redPollenAdd += valFrac
									elseif low == "white pollen" then
										parsed.whitePollenAdd += valFrac
									elseif low == "bee gather pollen" then
										parsed.beeGatherAdd += valFrac
									elseif low == "instant conversion" then
										parsed.instConvAdd += valFrac
									elseif low == "critical chance" then
										parsed.critAdd += valFrac
									elseif low == "bee ability rate" then
										parsed.barAdd += valFrac
									end
									table.insert(parsed.raw, cleanLine)
								end
							end
						end
					end
					return parsed
				end
				local function _getTimeBasis()
					local g = timeTotals.farm or 0
					local c = timeTotals.convert or 0
					local o =(timeTotals.fieldIdle or 0) +(timeTotals.offField or 0)
					local tot = g + c + o
					if tot >= 30 then
						return g, c, o, tot, false
					end
					return 40337, 19763, 11900, 72000, true
				end
				local function _pickFocusColor(mc, parsed)
					if selColor ~= "Auto" then return selColor end
					local b = _readMC(mc, {"BluePollen", "Blue Pollen"}) or (1 + parsed.bluePollenAdd)
					local r = _readMC(mc, {"RedPollen", "Red Pollen"}) or (1 + parsed.redPollenAdd)
					local w = _readMC(mc, {"WhitePollen", "White Pollen"}) or (1 + parsed.whitePollenAdd)
					if b >= r and b >= w then return "Blue"end
					if r >= b and r >= w then return "Red"end
					return "White"
				end
				local function _colorStatPair(mc, p, focus)
					if focus == "Blue" then
						return p.bluePollenAdd, _readMC(mc, {"BluePollen", "Blue Pollen"})
					elseif focus == "Red" then
						return p.redPollenAdd, _readMC(mc, {"RedPollen", "Red Pollen"})
					elseif focus == "White" then
						return p.whitePollenAdd, _readMC(mc, {"WhitePollen", "White Pollen"})
					end
					local avgAdd =(p.bluePollenAdd + p.redPollenAdd + p.whitePollenAdd) / 3
					local lb, lr, lw = _readMC(mc, {"BluePollen"}), _readMC(mc, {"RedPollen"}), _readMC(mc, {"WhitePollen"})
					local avgLive =(lb and lr and lw) and ((lb + lr + lw) / 3) or nil
					return avgAdd, avgLive
				end
				local function _normMult(v, fallbackAdd)
					local x = v or (1 +(fallbackAdd or 0))
					if x < 1 then x = 1 + x end
					return x
				end
				local function _evalSummary(mc, oldP, newP, focus, g, c, o, tot)
					local vsNo =(newP == nil)
					local targetP = vsNo and oldP or newP
					local baseP = vsNo and {
						convertMul = 1,
						convertAdd = 0,
						capacityMul = 1,
						pollenAdd = 0,
						bluePollenAdd = 0,
						redPollenAdd = 0,
						whitePollenAdd = 0,
						beeGatherAdd = 0, instConvAdd = 0, critAdd = 0, barAdd = 0, passives = {}
					} or oldP
					local withP = _normMult(_readMC(mc, {"Pollen"}), oldP.pollenAdd)
					local noP = math.max(0.05, withP - oldP.pollenAdd)
					local rPollen =(noP + targetP.pollenAdd) /(noP + baseP.pollenAdd)
					local colOld, liveCol = _colorStatPair(mc, oldP, focus)
					local colBase = vsNo and 0 or colOld
					local colNew = vsNo and colOld or (_colorStatPair(mc, newP, focus))
					local withCol = _normMult(liveCol, colOld)
					local noCol = math.max(0.05, withCol - colOld)
					local rColor =(noCol + colNew) /(noCol + colBase)
					local liveCrit = _readMC(mc, {"CriticalChance", "Critical Chance"}) or 0.25
					local liveCP = _readMC(mc, {"CriticalPower", "Critical Power"}) or 3.0
					if liveCP < 1 then liveCP = 1 + liveCP end
					local noCrit = math.max(0, liveCrit - oldP.critAdd)
					local crBase = math.clamp(noCrit + baseP.critAdd, 0, 1)
					local crTgt = math.clamp(noCrit + targetP.critAdd, 0, 1)
					local rCrit =(1 + crTgt *(liveCP - 1)) / math.max(0.1, 1 + crBase *(liveCP - 1))
					local liveBar = _readMC(mc, {"BeeAbilityRate", "Bee Ability Rate"})
					local withBar = _normMult(liveBar or 1.25, oldP.barAdd)
					local noBar = math.max(0.05, withBar - oldP.barAdd)
					local barBase = noBar + baseP.barAdd
					local barTgt = noBar + targetP.barAdd
					local tokenFreqRatio = barTgt / math.max(0.05, barBase)
					local abilityShare =(focus == "Mixed") and 0.65 or 0.80
					local rBarEff = 1 + abilityShare *(tokenFreqRatio - 1)
					local liveBGP = _readMC(mc, {"BeeGatherPollen", "Bee Gather Pollen"})
					local withBGP = _normMult(liveBGP or 2.0, oldP.beeGatherAdd)
					local noBGP = math.max(0.05, withBGP - oldP.beeGatherAdd)
					local bgpBase = noBGP + baseP.beeGatherAdd
					local bgpTgt = noBGP + targetP.beeGatherAdd
					local bgpShare =(focus == "Blue") and 0.04 or (focus == "Red") and 0.06 or (focus == "White") and 0.10 or 0.07
					local rBgpEff = 1 + bgpShare *(bgpTgt / math.max(0.05, bgpBase)- 1)
					local mainFarmRatio = rPollen * rColor * rCrit * rBarEff * rBgpEff
					local function _hasPassiveCI(list, needle)
						local lo = string.lower(needle)
						for _, pn in ipairs(list or {}) do
							if string.find(string.lower(tostring(pn)), lo, 1, true) then
								return true
							end
						end
						return false
					end
					local function _passiveCapMul(list)
						local m = 1
						for _, pn in ipairs(list or {}) do
							local lo = string.lower(tostring(pn))
							if string.find(lo, "star shower", 1, true) or string.find(lo, "star saw", 1, true) then
								m *= 1.25
							end
						end
						return m
					end
					local basePass = baseP.passives or {}
					local tgtPass = targetP.passives or {}
					local basePassCapMul = _passiveCapMul(basePass)
					local tgtPassCapMul = _passiveCapMul(tgtPass)
					local passCapRatio = tgtPassCapMul / math.max(0.05, basePassCapMul)
					local liveIC = _readMC(mc, {"InstantConversion", "Instant Conversion"})
					local icWithOld = math.clamp(liveIC or 0.35, 0, 0.92)
					local icNo = math.clamp(icWithOld - oldP.instConvAdd, 0, 0.90)
					local icBase = math.clamp(icNo + baseP.instConvAdd, 0, 0.94)
					local icTgt = math.clamp(icNo + targetP.instConvAdd, 0, 0.94)
					local baseCapRatio = math.max(0.05, targetP.capacityMul) / math.max(0.05, baseP.capacityMul)
					local capMulRatio = baseCapRatio * passCapRatio
					local isBlue =(focus == "Blue")
					local isRed =(focus == "Red")
					local isWhite =(focus == "White")
					local capEffLo =(capMulRatio >= 1) and (1 + 0.85 *(capMulRatio - 1)) or (1 /(1 + 0.85 *(1 / capMulRatio - 1)))
					local capEffMid =(capMulRatio >= 1) and (1 + 0.90 *(capMulRatio - 1)) or (1 /(1 + 0.90 *(1 / capMulRatio - 1)))
					local capEffHi =(capMulRatio >= 1) and (1 + 0.95 *(capMulRatio - 1)) or (1 /(1 + 0.95 *(1 / capMulRatio - 1)))
					local baseHasIC =(baseP.instConvAdd > 0.0001)
					local tgtHasIC =(targetP.instConvAdd > 0.0001)
					local icWasted = isBlue and tgtHasIC
					local icKilledBalloon = false
					local icKeepRatio = 1
					local missingIC =(isRed or isWhite) and (not tgtHasIC)
					local redHasWhite = isRed and (targetP.whitePollenAdd > 0.0001)
					local icCapRatio =(1 - icBase) / math.max(0.05, 1 - icTgt)
					local theoCapRatio = capMulRatio *(isBlue and 1 or icCapRatio)
					local mConvBase = baseP.convertMul
					local mConvTgt = targetP.convertMul
					if targetP.convertAdd > 0 or baseP.convertAdd > 0 then
						local withCR = _normMult(_readMC(mc, {"ConvertRate", "Convert Rate"}), oldP.convertAdd)
						local noCR = math.max(0.05, withCR - oldP.convertAdd)
						mConvBase *=(noCR + baseP.convertAdd) / noCR
						mConvTgt *=(noCR + targetP.convertAdd) / noCR
					end
					local convSpeedRatio = mConvTgt / math.max(0.05, mConvBase)
					local beesmasMode =(not t12.amulet) or (t12.amulet.beesmasMode16 ~= false)
					local blockedNoIC = false
					local showerVal = beesmasMode and 2.00 or 1.40
					local rwShowerVal = beesmasMode and 1.80 or 1.30
					local rwSawVal = beesmasMode and 2.25 or 1.60
					local function _passiveFarmMul(list)
						local m = 1
						local hasShower = _hasPassiveCI(list, "star shower")
						local hasSaw = _hasPassiveCI(list, "star saw")
						if isRed or isWhite then
							if hasSaw then m *= rwSawVal end
							if hasShower then m *= rwShowerVal end
						else
							if hasShower then m *= showerVal end
						end
						return m
					end
					local baseShowerMul = _passiveFarmMul(basePass)
					local tgtShowerMul = _passiveFarmMul(tgtPass)
					local showerRatio = tgtShowerMul / math.max(0.05, baseShowerMul)
					if vsNo then
						local noG = g * mainFarmRatio * showerRatio
						local noC = c * convSpeedRatio
						local tNo = o + noG + noC
						local convSaved = noC - c
						local gatherSaved = noG - g
						local icEffect = isBlue and 1 or icCapRatio
						local netRatio =(tNo / math.max(1, tot)) *(isBlue and capEffMid or 1)
						return {
							mainFarmPct =(mainFarmRatio - 1) * 100,
							rPollenPct =(rPollen - 1) * 100,
							rColorPct =(rColor - 1) * 100,
							rCritPct =(rCrit - 1) * 100,
							tokenFreqPct =(tokenFreqRatio - 1) * 100,
							barBase = barBase, barTgt = barTgt,
							cdFactor = 1 / math.max(0.1, tokenFreqRatio),
							theoCapPct =(theoCapRatio - 1) * 100,
							passCapBase = basePassCapMul,
							passCapTgt = tgtPassCapMul,
							capPotPct =(capEffMid - 1) * 100,
							capPotLoPct =(capEffLo - 1) * 100,
							capPotHiPct =(capEffHi - 1) * 100,
							beesmasMode = beesmasMode,
							showerVal = showerVal,
							showerBase = baseShowerMul,
							showerTgt = tgtShowerMul,
							showerRatio = showerRatio,
							icEffectPct =(icEffect - 1) * 100,
							icKilledBalloon = icKilledBalloon,
							icWasted = icWasted,
							missingIC = missingIC,
							redHasWhite = redHasWhite,
							icBase = icBase, icTgt = icTgt,
							isBlue = isBlue,
							isRed = isRed,
							isWhite = isWhite,
							icEst =(liveIC == nil),
							barEst =(liveBar == nil),
							convRatio = convSpeedRatio,
							convSaved = convSaved,
							convHphPct =(convSaved / tot) * 100,
							gatherSaved = gatherSaved,
							gatherHphPct =(gatherSaved / tot) * 100,
							totalSaved = convSaved + gatherSaved,
							netHphPct =(netRatio - 1) * 100,
							focus = focus,
						}
					else
						local newG = g / math.max(0.05, mainFarmRatio * showerRatio)
						local newC = c / math.max(0.05, convSpeedRatio)
						local newTot = o + newG + newC
						local convSaved = c - newC
						local gatherSaved = g - newG
						local icEffect = isBlue and 1 or icCapRatio
						local netRatio =(tot / math.max(1, newTot)) *(isBlue and capEffMid or 1)
						local oldPass = oldP.passives or {}
						local newPass = newP.passives or {}
						local corePassiveName = isBlue and "Pop Star" or (isRed and "Scorching Star" or (isWhite and "Gummy Star" or nil))
						local oldHasPop = _hasPassiveCI(oldPass, "pop star")
						local newHasPop = _hasPassiveCI(newPass, "pop star")
						local missingPopStar = isBlue and not newHasPop
						local lostPopStar =(oldHasPop and not newHasPop)
						local missingCorePassive =(corePassiveName ~= nil) and (not _hasPassiveCI(newPass, corePassiveName))
						local lostPassiveCount =(#oldPass > #newPass)
						local colorTol = 0
						local minAccept = math.clamp(tonumber(t12.amulet and t12.amulet.minAcceptPct16) or 0, - 15, 15)
						local mainFarmPctVal =(mainFarmRatio - 1) * 100
						local netHphPctVal =(netRatio - 1) * 100
						local netPass =(netHphPctVal >= minAccept - 1e-4)
						local dTime = tot - newTot
						return {
							mainFarmPct = mainFarmPctVal,
							rPollenPct =(rPollen - 1) * 100,
							rColorPct =(rColor - 1) * 100,
							rCritPct =(rCrit - 1) * 100,
							colOldPct = colBase * 100,
							colNewPct = colNew * 100,
							colDiffPct =(colNew - colBase) * 100,
							pollenOldPct = baseP.pollenAdd * 100,
							pollenNewPct = targetP.pollenAdd * 100,
							critOldPct = baseP.critAdd * 100,
							critNewPct = targetP.critAdd * 100,
							barOldPct = baseP.barAdd * 100,
							barNewPct = targetP.barAdd * 100,
							convOldMul = mConvBase,
							convNewMul = mConvTgt,
							icOldAddPct = baseP.instConvAdd * 100,
							icNewAddPct = targetP.instConvAdd * 100,
							tokenFreqPct =(tokenFreqRatio - 1) * 100,
							barBase = barBase, barTgt = barTgt,
							cdFactor = 1 / math.max(0.1, tokenFreqRatio),
							theoCapPct =(theoCapRatio - 1) * 100,
							passCapBase = basePassCapMul,
							passCapTgt = tgtPassCapMul,
							capPotPct =(capEffMid - 1) * 100,
							capPotLoPct =(capEffLo - 1) * 100,
							capPotHiPct =(capEffHi - 1) * 100,
							beesmasMode = beesmasMode,
							showerVal = showerVal,
							showerBase = baseShowerMul,
							showerTgt = tgtShowerMul,
							showerRatio = showerRatio,
							icEffectPct =(icEffect - 1) * 100,
							icKilledBalloon = icKilledBalloon,
							icWasted = icWasted,
							icRemoved =(isBlue and baseHasIC and not tgtHasIC),
							missingIC = missingIC,
							blockedNoIC = blockedNoIC,
							redHasWhite = redHasWhite,
							icBase = icBase, icTgt = icTgt,
							isBlue = isBlue,
							isRed = isRed,
							isWhite = isWhite,
							icEst =(liveIC == nil),
							barEst =(liveBar == nil),
							convRatio = convSpeedRatio,
							convSaved = convSaved,
							convHphPct =(convSaved / tot) * 100,
							gatherSaved = gatherSaved,
							gatherHphPct =(gatherSaved / tot) * 100,
							totalSaved = dTime,
							netHphPct = netHphPctVal,
							focus = focus,
							minAccept = minAccept,
							colorTol = colorTol,
							netPass = netPass,
							isUpgrade =(not missingCorePassive) and (not blockedNoIC) and netPass,
							oldPassives = oldPass,
							newPassives = newPass,
							oldPassiveCount = #oldPass,
							newPassiveCount = #newPass,
							corePassiveName = corePassiveName,
							missingCorePassive = missingCorePassive,
							missingPopStar = missingPopStar,
							lostPopStar = lostPopStar,
							lostPassiveCount = lostPassiveCount,
						}
					end
				end
				local _lastRollSig, _dismissedSig = nil, nil
				local ssaGui = instanceNew("Frame")
				ssaGui.Name = "_AtlasSSADecisionUI"
				ssaGui.Size = UDim2.fromOffset(336, 336)
				ssaGui.Position = UDim2.new(0.5, 174, 0.5, - 168)
				ssaGui.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
				ssaGui.BorderSizePixel = 0
				ssaGui.Visible = false
				ssaGui.ZIndex = 60
				ssaGui.Parent = ScreenGui
				local sgc = instanceNew("UICorner") sgc.CornerRadius = UDim.new(0, 8) sgc.Parent = ssaGui
				local sgst = instanceNew("UIStroke")
				sgst.Color = Color3.fromRGB(63, 185, 80)
				sgst.Thickness = 1.5
				sgst.Transparency = 0
				sgst.Parent = ssaGui
				local ssaBar = instanceNew("Frame")
				ssaBar.Size = UDim2.new(1, 0, 0, 34)
				ssaBar.BackgroundColor3 = Color3.fromRGB(30, 34, 44)
				ssaBar.BorderSizePixel = 0
				ssaBar.ZIndex = 61
				ssaBar.Parent = ssaGui
				local sbc = instanceNew("UICorner") sbc.CornerRadius = UDim.new(0, 8) sbc.Parent = ssaBar
				local ssaBarFix = instanceNew("Frame")
				ssaBarFix.Size = UDim2.new(1, 0, 0, 8)
				ssaBarFix.Position = UDim2.new(0, 0, 1, - 8)
				ssaBarFix.BackgroundColor3 = Color3.fromRGB(30, 34, 44)
				ssaBarFix.BorderSizePixel = 0
				ssaBarFix.ZIndex = 61
				ssaBarFix.Parent = ssaBar
				local ssaAccentBar = instanceNew("Frame")
				ssaAccentBar.Size = UDim2.fromOffset(0, 0)
				ssaAccentBar.Visible = false
				ssaAccentBar.BackgroundColor3 = Color3.fromRGB(63, 185, 80)
				ssaAccentBar.BorderSizePixel = 0
				ssaAccentBar.ZIndex = 62
				ssaAccentBar.Parent = ssaBar
				local abc = instanceNew("UICorner") abc.CornerRadius = UDim.new(0, 2) abc.Parent = ssaAccentBar
				local ssaTitle = instanceNew("TextLabel")
				ssaTitle.BackgroundTransparency = 1
				ssaTitle.Position = UDim2.fromOffset(12, 0)
				ssaTitle.Size = UDim2.new(1, - 114, 1, 0)
				ssaTitle.Font = Enum.Font.GothamBold
				ssaTitle.TextSize = 13
				ssaTitle.TextXAlignment = Enum.TextXAlignment.Left
				ssaTitle.TextColor3 = Color3.fromRGB(246, 249, 255)
				ssaTitle.Text = "SSA Roll Review"
				ssaTitle.ZIndex = 62
				ssaTitle.Parent = ssaBar
				local ssaBadge = instanceNew("TextLabel")
				ssaBadge.BackgroundColor3 = Color3.fromRGB(35, 134, 54)
				ssaBadge.BorderSizePixel = 0
				ssaBadge.Position = UDim2.new(1, - 110, 0.5, - 10)
				ssaBadge.Size = UDim2.fromOffset(76, 20)
				ssaBadge.Font = Enum.Font.GothamBold
				ssaBadge.TextSize = 10
				ssaBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
				ssaBadge.Text = "PASS"
				ssaBadge.ZIndex = 62
				ssaBadge.Parent = ssaBar
				local bdgC = instanceNew("UICorner") bdgC.CornerRadius = UDim.new(0, 4) bdgC.Parent = ssaBadge
				local ssaClose = instanceNew("TextButton")
				ssaClose.Text = "×"
				ssaClose.Font = Enum.Font.GothamBold
				ssaClose.TextSize = 16
				ssaClose.TextColor3 = Color3.fromRGB(218, 226, 240)
				ssaClose.BackgroundTransparency = 1
				ssaClose.Size = UDim2.fromOffset(26, 26)
				ssaClose.Position = UDim2.new(1, - 30, 0.5, - 13)
				ssaClose.ZIndex = 62
				ssaClose.Parent = ssaBar
				ssaClose.Activated:Connect(function()
					_dismissedSig = _lastRollSig
					ssaGui.Visible = false
				end)
				local _drag, _dragStart, _dragPos
				ssaBar.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						_drag, _dragStart, _dragPos = true, inp.Position, ssaGui.Position
					end
				end)
				t10:Add("ssaDragChanged", UserInputService.InputChanged:Connect(function(inp)
					if _drag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
						local d = inp.Position - _dragStart
						ssaGui.Position = UDim2.new(_dragPos.X.Scale, _dragPos.X.Offset + d.X, _dragPos.Y.Scale, _dragPos.Y.Offset + d.Y)
					end
				end))
				t10:Add("ssaDragEnded", UserInputService.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						_drag = false
					end
				end))
				local ssaSub = instanceNew("TextLabel")
				ssaSub.BackgroundTransparency = 1
				ssaSub.Position = UDim2.fromOffset(12, 40)
				ssaSub.Size = UDim2.new(1, - 24, 0, 32)
				ssaSub.Font = Enum.Font.GothamMedium
				ssaSub.TextSize = 11
				ssaSub.TextWrapped = true
				ssaSub.TextXAlignment = Enum.TextXAlignment.Left
				ssaSub.TextYAlignment = Enum.TextYAlignment.Top
				ssaSub.TextColor3 = Color3.fromRGB(220, 228, 242)
				ssaSub.Text = ""
				ssaSub.ZIndex = 61
				ssaSub.Parent = ssaGui
				local ssaCard = instanceNew("Frame")
				ssaCard.Position = UDim2.fromOffset(12, 74)
				ssaCard.Size = UDim2.new(1, - 24, 0, 162)
				ssaCard.BackgroundColor3 = Color3.fromRGB(30, 34, 43)
				ssaCard.BorderSizePixel = 0
				ssaCard.ZIndex = 61
				ssaCard.Parent = ssaGui
				local crdC = instanceNew("UICorner") crdC.CornerRadius = UDim.new(0, 6) crdC.Parent = ssaCard
				local crdS = instanceNew("UIStroke") crdS.Color = Color3.fromRGB(58, 65, 82) crdS.Thickness = 1 crdS.Parent = ssaCard
				local _rowDefs = {}
				local _rowNames = {
					"Main Color",
					"Farm (P / Crit)",
					"Balloon / IC",
					"Pass. Cap",
					"Star Shower",
					"Token Freq",
					"Convert Rate",
				}
				for i, rName in ipairs(_rowNames) do
					local yOff = 6 +(i - 1) * 22
					if i > 1 then
						local div = instanceNew("Frame")
						div.Position = UDim2.fromOffset(8, yOff - 1)
						div.Size = UDim2.new(1, - 16, 0, 1)
						div.BackgroundColor3 = Color3.fromRGB(46, 52, 66)
						div.BorderSizePixel = 0
						div.ZIndex = 62
						div.Parent = ssaCard
					end
					local kl = instanceNew("TextLabel")
					kl.BackgroundTransparency = 1
					kl.Position = UDim2.fromOffset(10, yOff)
					kl.Size = UDim2.fromOffset(96, 20)
					kl.Font = Enum.Font.GothamMedium
					kl.TextSize = 11
					kl.TextXAlignment = Enum.TextXAlignment.Left
					kl.TextColor3 = Color3.fromRGB(204, 214, 230)
					kl.Text = rName
					kl.ZIndex = 62
					kl.Parent = ssaCard
					local vl = instanceNew("TextLabel")
					vl.BackgroundTransparency = 1
					vl.Position = UDim2.fromOffset(108, yOff)
					vl.Size = UDim2.new(1, - 118, 0, 20)
					vl.Font = Enum.Font.GothamBold
					vl.TextSize = 11
					vl.TextXAlignment = Enum.TextXAlignment.Right
					vl.TextColor3 = Color3.fromRGB(244, 247, 252)
					vl.Text = "—"
					vl.ZIndex = 62
					vl.Parent = ssaCard
					_rowDefs[i] = {k = kl, v = vl}
				end
				local ssaNetBox = instanceNew("Frame")
				ssaNetBox.Position = UDim2.fromOffset(12, 244)
				ssaNetBox.Size = UDim2.new(1, - 24, 0, 38)
				ssaNetBox.BackgroundColor3 = Color3.fromRGB(28, 34, 44)
				ssaNetBox.BorderSizePixel = 0
				ssaNetBox.ZIndex = 61
				ssaNetBox.Parent = ssaGui
				local nbc = instanceNew("UICorner") nbc.CornerRadius = UDim.new(0, 6) nbc.Parent = ssaNetBox
				local nbs = instanceNew("UIStroke") nbs.Color = Color3.fromRGB(63, 185, 80) nbs.Thickness = 1 nbs.Parent = ssaNetBox
				local ssaNetVal = instanceNew("TextLabel")
				ssaNetVal.BackgroundTransparency = 1
				ssaNetVal.Position = UDim2.fromOffset(10, 2)
				ssaNetVal.Size = UDim2.new(1, - 20, 0, 20)
				ssaNetVal.Font = Enum.Font.GothamBold
				ssaNetVal.TextSize = 13
				ssaNetVal.TextXAlignment = Enum.TextXAlignment.Left
				ssaNetVal.TextColor3 = Color3.fromRGB(86, 211, 100)
				ssaNetVal.Text = "NET HPH: —"
				ssaNetVal.ZIndex = 62
				ssaNetVal.Parent = ssaNetBox
				local ssaNetSub = instanceNew("TextLabel")
				ssaNetSub.BackgroundTransparency = 1
				ssaNetSub.Position = UDim2.fromOffset(10, 20)
				ssaNetSub.Size = UDim2.new(1, - 20, 0, 15)
				ssaNetSub.Font = Enum.Font.Gotham
				ssaNetSub.TextSize = 10
				ssaNetSub.TextXAlignment = Enum.TextXAlignment.Left
				ssaNetSub.TextColor3 = Color3.fromRGB(210, 220, 236)
				ssaNetSub.Text = ""
				ssaNetSub.ZIndex = 62
				ssaNetSub.Parent = ssaNetBox
				local ssaSkip = instanceNew("TextButton")
				ssaSkip.Text = "Roll Next"
				ssaSkip.Font = Enum.Font.GothamBold
				ssaSkip.TextSize = 12
				ssaSkip.TextColor3 = Color3.fromRGB(246, 249, 255)
				ssaSkip.BackgroundColor3 = Color3.fromRGB(52, 58, 74)
				ssaSkip.BorderSizePixel = 0
				ssaSkip.Size = UDim2.fromOffset(152, 32)
				ssaSkip.Position = UDim2.new(0, 12, 1, - 42)
				ssaSkip.ZIndex = 62
				ssaSkip.Parent = ssaGui
				local skc = instanceNew("UICorner") skc.CornerRadius = UDim.new(0, 6) skc.Parent = ssaSkip
				local sks = instanceNew("UIStroke") sks.Color = Color3.fromRGB(84, 94, 118) sks.Thickness = 1 sks.Parent = ssaSkip
				local ssaAccept = instanceNew("TextButton")
				ssaAccept.Text = "Take"
				ssaAccept.Font = Enum.Font.GothamBold
				ssaAccept.TextSize = 12
				ssaAccept.TextColor3 = Color3.fromRGB(255, 255, 255)
				ssaAccept.BackgroundColor3 = Color3.fromRGB(35, 134, 54)
				ssaAccept.BorderSizePixel = 0
				ssaAccept.Size = UDim2.fromOffset(152, 32)
				ssaAccept.Position = UDim2.new(1, - 164, 1, - 42)
				ssaAccept.ZIndex = 62
				ssaAccept.Parent = ssaGui
				local sac = instanceNew("UICorner") sac.CornerRadius = UDim.new(0, 6) sac.Parent = ssaAccept
				local sas = instanceNew("UIStroke") sas.Color = Color3.fromRGB(63, 185, 80) sas.Thickness = 1 sas.Parent = ssaAccept
				local _curYesFn, _curNoFn = nil, nil
				local function _triggerPopupBtn(btnName, cachedFn)
					task.wait(0.03 + math.random() * 0.03)
					local ok = false
					pcall(function()
						local rp = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
						local btn = rp and rp:FindFirstChild(btnName)
						if not btn then return end
						if firesignal then
							ok = pcall(firesignal, btn.MouseButton1Click)
							if not ok then
								ok = pcall(firesignal, btn.Activated)
							end
						end
						if not ok and getconnections then
							for _, sig in ipairs({btn.MouseButton1Click, btn.Activated}) do
								for _, conn in ipairs(getconnections(sig)) do
									if conn.Function then
										local cOk = pcall(conn.Function)
										if cOk then ok = true break end
									end
								end
								if ok then break end
							end
						end
					end)
					if not ok and cachedFn then
						ok = pcall(cachedFn)
					end
					return ok
				end
				ssaAccept.Activated:Connect(function()
					_dismissedSig = _lastRollSig
					_triggerPopupBtn("YesButton", _curYesFn)
					if t8 and t8.toys and t8.toys.staramulet then
						pcall(t5.ToggleSwitch, t8.toys.staramulet, false)
					end
					ssaGui.Visible = false
				end)
				ssaSkip.Activated:Connect(function()
					_dismissedSig = _lastRollSig
					_triggerPopupBtn("NoButton", _curNoFn)
					if t8 and t8.toys and t8.toys.staramulet and not t12.amulet.starenabled then
						pcall(t5.ToggleSwitch, t8.toys.staramulet, true)
					end
					ssaGui.Visible = false
				end)
				local function _normSig(title, linesOrText)
					local raw = type(linesOrText) == "table" and table.concat(linesOrText, " ") or tostring(linesOrText or "")
					raw = string.gsub(raw, "%s+", " ")
					return tostring(title or "Star Amulet") .. "|" .. raw
				end
				local function _showRollPopup(amTitle, evalRes, yesFn, noFn)
					_curYesFn, _curNoFn = yesFn, noFn
					local blockedPop =(evalRes.missingCorePassive == true) or (evalRes.isBlue and (evalRes.missingPopStar or evalRes.lostPopStar))
					local blockedNoIC =(evalRes.blockedNoIC == true)
					local hardBlock = blockedPop or blockedNoIC
					local minAcc = evalRes.minAccept or 0
					local colOk = Color3.fromRGB(98, 226, 122)
					local colBad = Color3.fromRGB(255, 123, 114)
					local colWrn = Color3.fromRGB(246, 200, 92)
					local colNeu = Color3.fromRGB(242, 246, 252)
					local missingBadge = blockedPop and (evalRes.isBlue and "NO POP" or (evalRes.isRed and "NO SCORCH" or (evalRes.isWhite and "NO GUMMY" or "SKIP"))) or "NO IC"
					local isSide =(not evalRes.isUpgrade) and (not hardBlock) and (evalRes.netHphPct >= minAcc - 0.5)
					local badgeTxt = evalRes.isUpgrade and (evalRes.missingIC and "ACCEPT (NO IC)" or "ACCEPT")
					or (hardBlock and missingBadge
					or (isSide and "CLOSE" or "SKIP"))
					local badgeBg = evalRes.isUpgrade and (evalRes.missingIC and Color3.fromRGB(172, 122, 24) or Color3.fromRGB(35, 134, 54))
					or (hardBlock and Color3.fromRGB(186, 48, 56)
					or (isSide and Color3.fromRGB(172, 122, 24) or Color3.fromRGB(152, 48, 56)))
					local accent = evalRes.isUpgrade and (evalRes.missingIC and Color3.fromRGB(227, 179, 65) or Color3.fromRGB(63, 185, 80))
					or (hardBlock and Color3.fromRGB(248, 81, 73)
					or (isSide and Color3.fromRGB(227, 179, 65) or Color3.fromRGB(248, 81, 73)))
					sgst.Color = accent
					ssaAccentBar.BackgroundColor3 = accent
					nbs.Color = accent
					ssaBadge.BackgroundColor3 = badgeBg
					ssaBadge.Text = badgeTxt
					ssaTitle.Text = string.format("%s [%s]", tostring(amTitle or "Star Amulet"), evalRes.focus)
					local pOld =(evalRes.oldPassives and #evalRes.oldPassives > 0) and table.concat(evalRes.oldPassives, "+") or "none"
					local pNew =(evalRes.newPassives and #evalRes.newPassives > 0) and table.concat(evalRes.newPassives, "+") or "none"
					local extraFlags = {}
					if evalRes.missingIC then table.insert(extraFlags, "NO IC!") end
					if evalRes.redHasWhite then table.insert(extraFlags, "has White Pollen") end
					if evalRes.icWasted then table.insert(extraFlags, "IC wasted (0%)") end
					local flagTxt =(#extraFlags > 0) and (" • " .. table.concat(extraFlags, ", ")) or ""
					local baseNote =(evalRes.isRed or evalRes.isWhite)
					and (evalRes.beesmasMode and "Beesmas: Saw x2.25 > Shower x1.80" or "Normal: Saw x1.60 > Shower x1.30")
					or (evalRes.beesmasMode and "Beesmas active: Shower x2.00 (assumed)" or "Normal: Shower x1.40 (assumed)")
					local warnNote = blockedPop and string.format("⚠ %s requires %s (ignored)", evalRes.focus, evalRes.corePassiveName or "Pop Star")
					or (blockedNoIC and string.format("⚠ %s requires Instant Conversion (ignored)", evalRes.focus))
					or (evalRes.lostPassiveCount and string.format("⚠ Passives dropped (%d→%d)%s", evalRes.oldPassiveCount or 0, evalRes.newPassiveCount or 0, flagTxt))
					or (baseNote .. flagTxt)
					ssaSub.Text = string.format("Passives: %s → %s\n%s", pOld, pNew, warnNote)
					ssaSub.TextColor3 =(hardBlock or evalRes.lostPassiveCount or evalRes.missingIC) and (hardBlock and colBad or colWrn) or Color3.fromRGB(222, 230, 244)
					local cd = evalRes.colDiffPct or 0
					_rowDefs[1].k.Text = evalRes.focus .. " Pollen"
					_rowDefs[1].v.Text = string.format("+%.0f%% → +%.0f%% (%+.0f%%)", evalRes.colOldPct or 0, evalRes.colNewPct or 0, cd)
					_rowDefs[1].v.TextColor3 = cd > 0.05 and colOk or (cd < - 0.05 and colBad or colNeu)
					local mf = evalRes.mainFarmPct or 0
					_rowDefs[2].v.Text = string.format("%+.2f%% (P %+.1f | C %+.1f)", mf, evalRes.rPollenPct or 0, evalRes.rCritPct or 0)
					_rowDefs[2].v.TextColor3 = mf > 0.05 and colOk or (mf < - 0.05 and colBad or colNeu)
					if evalRes.isBlue then
						_rowDefs[3].k.Text = "IC (Blue)"
						if evalRes.icWasted then
							_rowDefs[3].v.Text = string.format("%.0f%%→%.0f%% (WASTED 0%%)", evalRes.icOldAddPct or 0, evalRes.icNewAddPct or 0)
							_rowDefs[3].v.TextColor3 = colWrn
						elseif evalRes.icRemoved then
							_rowDefs[3].v.Text = string.format("%.0f%%→0%% (CLEAN!)", evalRes.icOldAddPct or 0)
							_rowDefs[3].v.TextColor3 = colOk
						else
							_rowDefs[3].v.Text = string.format("%.0f%%→%.0f%% (0%% impact)", evalRes.icOldAddPct or 0, evalRes.icNewAddPct or 0)
							_rowDefs[3].v.TextColor3 = colNeu
						end
					else
						_rowDefs[3].k.Text = "Theo Cap (IC)"
						local icNote = evalRes.missingIC and " [NO IC!]" or ""
						_rowDefs[3].v.Text = string.format("%.0f%%→%.0f%% (%+.1f%%)%s", evalRes.icOldAddPct or 0, evalRes.icNewAddPct or 0, evalRes.theoCapPct or 0, icNote)
						_rowDefs[3].v.TextColor3 = evalRes.missingIC and colWrn or ((evalRes.theoCapPct or 0) > 0.05 and colOk or colNeu)
					end
					local cp = evalRes.capPotPct or 0
					_rowDefs[4].v.Text = string.format("x%.2f→x%.2f (%+.1f%% pot.)", evalRes.passCapBase or 1, evalRes.passCapTgt or 1, cp)
					_rowDefs[4].v.TextColor3 = cp > 0.05 and colOk or (cp < - 0.05 and colBad or colNeu)
					_rowDefs[5].k.Text =(evalRes.isRed or evalRes.isWhite) and "Saw / Shower" or "Star Shower"
					local sr = evalRes.showerRatio or 1
					_rowDefs[5].v.Text = string.format("x%.2f→x%.2f (x%.2f)", evalRes.showerBase or 1, evalRes.showerTgt or 1, sr)
					_rowDefs[5].v.TextColor3 = sr > 1.01 and colOk or (sr < 0.99 and colBad or colNeu)
					local tf = evalRes.tokenFreqPct or 0
					_rowDefs[6].v.Text = string.format("+%.0f%%→+%.0f%% (%+.1f%%)", evalRes.barOldPct or 0, evalRes.barNewPct or 0, tf)
					_rowDefs[6].v.TextColor3 = tf > 0.05 and colOk or (tf < - 0.05 and colBad or colNeu)
					local ch = evalRes.convHphPct or 0
					_rowDefs[7].v.Text = string.format("x%.2f→x%.2f (%+.2f%%)", evalRes.convOldMul or 1, evalRes.convNewMul or 1, ch)
					_rowDefs[7].v.TextColor3 = ch > 0.02 and colOk or (ch < - 0.02 and colBad or colNeu)
					if blockedPop then
						ssaNetVal.Text = string.format("NET HPH: IGNORED (no %s)", evalRes.corePassiveName or "Pop Star")
						ssaNetVal.TextColor3 = colBad
						ssaNetSub.Text = string.format("Threshold: %+.1f%% • auto-roll continues", minAcc)
					elseif blockedNoIC then
						ssaNetVal.Text = string.format("NET HPH: IGNORED (no IC for %s)", evalRes.focus)
						ssaNetVal.TextColor3 = colBad
						ssaNetSub.Text = string.format("Threshold: %+.1f%% • auto-roll continues", minAcc)
					else
						ssaNetVal.Text = string.format("NET HPH: %+.2f%%  (%s%s)",
						evalRes.netHphPct, evalRes.totalSaved >= 0 and "-" or "+", fmtHMS(math.abs(evalRes.totalSaved)))
						ssaNetVal.TextColor3 = evalRes.isUpgrade and colOk or (isSide and colWrn or colBad)
						ssaNetSub.Text = string.format("Min Accept: %+.1f%% [%s] • %s",
						minAcc, evalRes.netPass and "PASS" or "SKIP",
						evalRes.isUpgrade and "auto-roll stopped" or "auto-roll continues")
					end
					ssaGui.Visible = true
				end
				local function _evalFromLines(amType, newLines, newMods)
					local okS, stats = pcall(u60, ClientStatCache.Get)
					local mc =(okS and type(stats) == "table" and stats.ModifierCaches) and stats.ModifierCaches.Value or nil
					local am =(okS and type(stats) == "table" and type(stats.Amulets) == "table") and stats.Amulets["Star Amulet"] or nil
					local oldLines = {}
					if am then
						local okD, desc = pcall(u60, t11.Amulets, am)
						if okD and type(desc) == "string" then
							for m in string.gmatch(desc, "[^\r\n]+") do table.insert(oldLines, m) end
						end
					end
					if#oldLines == 0 then
						local okOld, oldTxt = pcall(function()
							local rp = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
							local af = rp and rp:FindFirstChild("AmuletFrame")
							return af and af.InfoOld and af.InfoOld.Text or nil
						end)
						if okOld and type(oldTxt) == "string" and oldTxt ~= "" then
							for m in string.gmatch(oldTxt, "[^\r\n]+") do table.insert(oldLines, m) end
						end
					end
					if#oldLines == 0 and not am then return nil end
					local oldP = _parseAmuletLines(oldLines, am and am.Mods or nil)
					local newP = _parseAmuletLines(newLines, newMods)
					local focus = _pickFocusColor(mc, oldP)
					local g, c, o, tot = _getTimeBasis()
					return _evalSummary(mc, oldP, newP, focus, g, c, o, tot)
				end
				_refreshOpenRoll = function()
					if not ssaGui.Visible then return end
					local okPop, popText, popTitle = pcall(function()
						local rp = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
						local af = rp and rp.Visible and rp:FindFirstChild("AmuletFrame")
						if not af or not af.Visible then return nil end
						return af.InfoNew.Text, af.Title.Text
					end)
					if okPop and type(popText) == "string" and popText ~= "" then
						local lines = {}
						for m in string.gmatch(popText, "[^\r\n]+") do table.insert(lines, m) end
						local res = _evalFromLines(popTitle, lines, nil)
						if res then _showRollPopup(popTitle, res, _curYesFn, _curNoFn) end
					end
				end
				local _syncingThresh = false
				_syncThreshUI = function(val)
					if _syncingThresh then return end
					local nv = math.clamp(tonumber(val) or 0, -15, 15)
					if t12.amulet then
						t12.amulet.minAcceptPct16 = nv
					end
					_syncingThresh = true
					for _, sl in ipairs(_threshSliders) do
						if sl and sl.Instance and sl.Instance.Parent then
							pcall(t5.SetSlider, sl, nv, true)
						end
					end
					_syncingThresh = false
					if _recalcAmulet then pcall(_recalcAmulet) end
					if _refreshOpenRoll then pcall(_refreshOpenRoll) end
				end
				local _syncingBeesmas = false
				_syncBeesmasUI = function(on)
					if _syncingBeesmas then return end
					_syncingBeesmas = true
					for _, tg in ipairs(_beesmasToggles) do
						if tg and tg.Instance and tg.Instance.Parent then
							pcall(t5.ToggleSwitch, tg, on == true, true)
						end
					end
					_syncingBeesmas = false
					if _recalcAmulet then pcall(_recalcAmulet) end
					if _refreshOpenRoll then pcall(_refreshOpenRoll) end
				end
				local function _isRollingNewStarAmulet()
					if _G.AtlasStarStickerRoller and _G.AtlasStarStickerRoller.active then
						return false
					end
					if not (t1 and t1.task1 and t1.task1.name == "amulet") then
						return false
					end
					if not (t12 and t12.amulet and t12.amulet.starenabled == true) then
						return false
					end
					return true
				end
				_G.AtlasSSAUpgrade = {
					registerThresholdSlider = function(sl)
						table.insert(_threshSliders, sl)
					end,
					registerBeesmasToggle = function(tg)
						table.insert(_beesmasToggles, tg)
					end,
					syncBeesmas = function(on)
						if _syncBeesmasUI then _syncBeesmasUI(on) end
					end,
					syncThreshold = function(val)
						if _syncThreshUI then _syncThreshUI(val) end
					end,
					onRoll = function(p157, amType, yesFn, noFn)
						if not _isRollingNewStarAmulet() then
							return nil
						end
						local newLines = {}
						local newMods = p157 and p157[1] and p157[1].Mods or nil
						if newMods then
							for _, mod in ipairs(newMods) do
								local txt = u60(t11.StatModifiers.Description, mod)
								if type(txt) == "string" then table.insert(newLines, txt) end
							end
						else
							local okT, popText = pcall(function()
								return LocalPlayer.PlayerGui.ScreenGui.RewardsPopUp.AmuletFrame.InfoNew.Text
							end)
							if okT and type(popText) == "string" then
								for m in string.gmatch(popText, "[^\r\n]+") do table.insert(newLines, m) end
							end
						end
						if#newLines == 0 then return nil end
						local res = _evalFromLines(amType, newLines, newMods)
						if not res then return nil end
						if t12.amulet.smartPopup16 ~= false then
							local sig = _normSig(amType, newLines)
							_lastRollSig = sig
							_dismissedSig = nil
							_showRollPopup(amType, res, yesFn, noFn)
						end
						return res.isUpgrade == true
					end,
					evalCurrent = function(amTitle)
						if not _isRollingNewStarAmulet() then
							return nil
						end
						local okPop, popText, popTitle = pcall(function()
							local rp = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
							local af = rp and rp.Visible and rp:FindFirstChild("AmuletFrame")
							if not af or not af.Visible then return nil end
							return af.InfoNew.Text, af.Title.Text
						end)
						if not okPop or type(popText) ~= "string" or popText == "" then return nil end
						local lines = {}
						for m in string.gmatch(popText, "[^\r\n]+") do table.insert(lines, m) end
						local res = _evalFromLines(popTitle or amTitle, lines, nil)
						if not res then return nil end
						if t12.amulet.smartPopup16 ~= false then
							_lastRollSig = _normSig(popTitle or amTitle, popText)
							_showRollPopup(popTitle or amTitle, res, _curYesFn, _curNoFn)
						end
						return res.isUpgrade == true
					end,
					openCurrent = function()
						local okPop, popText, popTitle = pcall(function()
							local rp = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
							local af = rp and rp.Visible and rp:FindFirstChild("AmuletFrame")
							if not af or not af.Visible then return nil end
							return af.InfoNew.Text, af.Title.Text
						end)
						if okPop and type(popText) == "string" and popText ~= "" then
							local lines = {}
							for m in string.gmatch(popText, "[^\r\n]+") do table.insert(lines, m) end
							local res = _evalFromLines(popTitle, lines, nil)
							if res then
								_lastRollSig = _normSig(popTitle, popText)
								_dismissedSig = nil
								_showRollPopup(popTitle, res, nil, nil)
							end
						end
					end,
				}
				_recalcAmulet = function()
					local okS, stats = pcall(u60, ClientStatCache.Get)
					if not okS or type(stats) ~= "table" or type(stats.Amulets) ~= "table" then
						lblHead.Text = "Equipped: stats unavailable"
						return
					end
					local mc = stats.ModifierCaches and stats.ModifierCaches.Value
					local am = stats.Amulets[selSlot]
					if not am then
						lblHead.Text = "Equipped: none (" .. selSlot .. ")"
						lblFarm.Text = "Main Color Farm: —"
						lblCap.Text = "Theo Cap / Balloon: —"
						lblFreq.Text = "Token Freq (BAR): —"
						lblConv.Text = "Convert Rate: —"
						lblNet.Text = "Net Impact: —"
						return
					end
					local lines = {}
					local okDesc, desc = pcall(u60, t11.Amulets, am)
					if okDesc and type(desc) == "string" then
						for m in string.gmatch(desc, "[^\r\n]+") do
							table.insert(lines, m)
						end
					end
					local p = _parseAmuletLines(lines, am.Mods)
					local g, c, o, tot, isSample = _getTimeBasis()
					local focus = _pickFocusColor(mc, p)
					local ev = _evalSummary(mc, p, nil, focus, g, c, o, tot)
					lblHead.Text = tostring(am.Type or selSlot)
					..(#p.passives > 0 and (" • " .. table.concat(p.passives, " + ")) or "")
					lblBasis.Text = string.format("Time (%s • %s): G %s (%.0f%%) | C %s (%.0f%%) | O %s (%.0f%%)",
					isSample and "sample 20h" or "live", focus,
					fmtHMS(g), g / tot * 100,
					fmtHMS(c), c / tot * 100,
					fmtHMS(o), o / tot * 100)
					lblFarm.Text = string.format("Main Color Farm (all): %+.2f%%\n  Pollen %+.1f%% | %s %+.1f%% | Crit %+.1f%%",
					ev.mainFarmPct, ev.rPollenPct, focus, ev.rColorPct, ev.rCritPct)
					if ev.isBlue then
						local icStr = ev.icWasted and "(IC wasted: 0% impact)" or "(clean)"
						lblCap.Text = string.format("Cap x%.2f (Pass x%.2f, %+.1f%% pot.) • IC %.0f%%→%.0f%%%s %s",
						p.capacityMul, ev.passCapTgt or 1, ev.capPotPct or 0,
						ev.icBase * 100, ev.icTgt * 100, ev.icEst and " est" or "",
						icStr)
						lblCap.TextColor3 = ev.icWasted and Color3.fromRGB(246, 200, 92) or Color3.fromRGB(134, 208, 255)
					else
						local notes = {}
						if ev.missingIC then table.insert(notes, "NO IC!") end
						if ev.redHasWhite then table.insert(notes, "White Pollen filler") end
						local nStr =(#notes > 0) and (" • " .. table.concat(notes, ", ")) or ""
						lblCap.Text = string.format("Theo Cap: %+.2f%% (Cap x%.2f • Pass x%.2f • IC %.0f%%→%.0f%%%s)%s",
						ev.theoCapPct, p.capacityMul, ev.passCapTgt or 1, ev.icBase * 100, ev.icTgt * 100, ev.icEst and " est" or "", nStr)
						lblCap.TextColor3 =(ev.missingIC or ev.redHasWhite) and Color3.fromRGB(246, 200, 92) or Color3.fromRGB(134, 208, 255)
					end
					lblFreq.Text = string.format("Token Freq (BAR): %+.2f%% (%d%%→%d%%%s) | cd x%.3f",
					ev.tokenFreqPct,
					math.floor(ev.barBase * 100 + 0.5),
					math.floor(ev.barTgt * 100 + 0.5),
					ev.barEst and " est" or "",
					ev.cdFactor)
					lblConv.Text = string.format("Convert x%.2f: saves %s | %+.2f%% HPH",
					ev.convRatio, fmtHMS(math.abs(ev.convSaved)), ev.convHphPct)
					lblNet.Text = string.format("Net vs no amulet: %+.2f%% HPH | saves %s\n  (Shower assumed: x%.2f %s)",
					ev.netHphPct, fmtHMS(math.abs(ev.totalSaved)),
					ev.showerTgt or 1, ev.beesmasMode and "Beesmas" or "Normal")
					local okPop, popText, popTitle = pcall(function()
						local rp = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("RewardsPopUp")
						local af = rp and rp.Visible and rp:FindFirstChild("AmuletFrame")
						if not af or not af.Visible then return nil end
						return af.InfoNew.Text, af.Title.Text
					end)
					if _isRollingNewStarAmulet() and okPop and type(popText) == "string" and popText ~= "" and string.find(tostring(popTitle or ""), selSlot, 1, true) then
						local newLines = {}
						for m in string.gmatch(popText, "[^\r\n]+") do table.insert(newLines, m) end
						local np = _parseAmuletLines(newLines, nil)
						local rv = _evalSummary(mc, p, np, focus, g, c, o, tot)
						lblRoll.TextColor3 = rv.isUpgrade and Color3.fromRGB(102, 232, 134) or Color3.fromRGB(255, 132, 122)
						lblRoll.Text = string.format("Roll: %+.2f%% HPH | %s %+.0f→%+.0f%% (%+.0f%%) | Farm %+.1f%%",
						rv.netHphPct, focus, rv.colOldPct or 0, rv.colNewPct or 0, rv.colDiffPct or 0, rv.mainFarmPct)
					else
						lblRoll.TextColor3 = Color3.fromRGB(208, 218, 234)
						lblRoll.Text = "Roll Compare: active only during new amulet roll"
					end
					if amuletFolder.Open then pcall(t5.RefreshFolder, amuletFolder) end
				end
				v3817("Recalc Amulet Impact", amuletFolder, function()
					pcall(_recalcAmulet)
				end)
				v3817("Open Roll Popup", amuletFolder, function()
					if _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.openCurrent then
						pcall(_G.AtlasSSAUpgrade.openCurrent)
					end
				end)
				-- Amulet Impact UI hidden; headless engine remains active
				pcall(_recalcAmulet)
				local _amTick, _popTick = 0, 0
				local _rpRef, _afRef, _afTitleRef, _afInfoRef = nil, nil, nil, nil
				t10:Add("amuletImpact16", RunService.Heartbeat:Connect(function(dt)
					_popTick += dt
					if _popTick >= (ssaGui.Visible and 0.35 or 0.55) then
						_popTick = 0
						if not _isRollingNewStarAmulet() then
							if _lastRollSig ~= nil or _dismissedSig ~= nil or ssaGui.Visible then
								_lastRollSig = nil
								_dismissedSig = nil
								_curYesFn = nil
								_curNoFn = nil
								ssaGui.Visible = false
							end
						else
							local okPop, popText, popTitle = pcall(function()
								if not _rpRef or not _rpRef.Parent then
									local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
									local sg = pg and pg:FindFirstChild("ScreenGui")
									_rpRef = sg and sg:FindFirstChild("RewardsPopUp")
									_afRef, _afTitleRef, _afInfoRef = nil, nil, nil
								end
								if not _rpRef or not _rpRef.Visible then return nil end
								if not _afRef or _afRef.Parent ~= _rpRef then
									_afRef = _rpRef:FindFirstChild("AmuletFrame")
									_afTitleRef, _afInfoRef = nil, nil
								end
								if not _afRef or not _afRef.Visible then return nil end
								if not _afTitleRef or _afTitleRef.Parent ~= _afRef then _afTitleRef = _afRef:FindFirstChild("Title") end
								if not _afInfoRef or _afInfoRef.Parent ~= _afRef then _afInfoRef = _afRef:FindFirstChild("InfoNew") end
								return _afInfoRef and _afInfoRef.Text or nil, _afTitleRef and _afTitleRef.Text or nil
							end)
							if okPop and type(popText) == "string" and popText ~= "" and string.find(tostring(popTitle or ""), "Star Amulet", 1, true) then
								if t12.amulet.smartPopup16 ~= false then
									local sig = _normSig(popTitle, popText)
									local isNew =(sig ~= _lastRollSig)
									if isNew or (_dismissedSig ~= sig and not ssaGui.Visible) then
										local lines = {}
										for m in string.gmatch(popText, "[^\r\n]+") do table.insert(lines, m) end
										local res = _evalFromLines(popTitle, lines, nil)
										if res then
											if isNew then _dismissedSig = nil end
											_lastRollSig = sig
											_showRollPopup(popTitle, res, _curYesFn, _curNoFn)
										end
									end
								end
							elseif _lastRollSig ~= nil or _dismissedSig ~= nil or ssaGui.Visible then
								_lastRollSig = nil
								_dismissedSig = nil
								_curYesFn = nil
								_curNoFn = nil
								ssaGui.Visible = false
							end
						end
					end
					_amTick += dt
					if _amTick < 3 then return end
					_amTick = 0
					if _isRollingNewStarAmulet() and amuletFolder.Instance and amuletFolder.Instance.Parent and amuletFolder.Instance.Parent.Parent and amuletFolder.Open then
						pcall(_recalcAmulet)
					end
				end))
			end)
			if not _aiOk then
				warn("[AtlasAmuletImpact] init failed: " .. tostring(_aiErr))
			end
		end)()
	end
	local farming = {}
	t8.farming = farming
	; (function()
		local standard = {
			Basic = {}, Bomber = {"Buzz Bomb"}, Brave = {}, Bumble = {"Blue Bomb"},
			Cool = {"Blue Boost"}, Hasty = {"Haste"}, Looker = {"Focus"},
			Rad = {"Red Boost"}, Rascal = {"Red Bomb"}, Stubborn = {"Pollen Mark"},
			Bubble = {"Blue Bomb"}, Bucko = {"Blue Boost"}, Commander = {"Focus", "Buzz Bomb"},
			Demo = {"Buzz Bomb+"}, Exhausted = {"Buzz Bomb", "Token Link"},
			Fire = {"Red Bomb+"}, Frosty = {"Blue Boost", "Blue Bomb+"},
			Honey = {"Honey Gift"}, Rage = {"Rage"}, Riley = {"Red Boost"},
			Shocked = {"Haste", "Token Link"}, Baby = {"Baby Love"},
			Carpenter = {"Pollen Mark", "Honey Mark"}, Demon = {"Red Bomb", "Red Bomb+"},
			Diamond = {"Blue Boost", "Honey Gift+"}, Lion = {"Buzz Bomb+"},
			Music = {"Melody", "Focus", "Token Link"}, Ninja = {"Haste", "Blue Bomb+"},
			Shy = {"Red Boost", "Red Bomb"}, Buoyant = {"Inflate Balloon", "Blue Bomb+"},
			Fuzzy = {"Fuzz Bombs", "Buzz Bomb+"}, Precise = {"Target Practice", "Red Boost"},
			Spicy = {"Inferno", "Rage"}, Tadpole = {"Summon Frog", "Blue Boost"},
			Vector = {"Triangulate", "Pollen Mark+"}, Bear = {"Bear Morph"},
			Cobalt = {"Blue Pulse", "Blue Bomb Sync"}, Crimson = {"Red Pulse", "Red Bomb Sync"},
			Digital = {"Glitch", "Map Corruption"}, Festive = {"Festive Gift", "Red Bomb+", "Honey Mark"},
			Gummy = {"Gumdrop Barrage", "Glob"}, Photon = {"Beamstorm", "Haste"},
			Puppy = {"Fetch", "Puppy Love"}, Tabby = {"Scratch", "Tabby Love"},
			Vicious = {"Impale", "Blue Bomb+"}, Windy = {"White Boost", "Rain Cloud", "Tornado"},
		}
		local giftedOnly = {Tadpole = "Baby Love", Fuzzy = "Pollen Haze", Buoyant = "Surprise Party",
			Spicy = "Flame Fuel", Vector = "Mark Surge"}
		local function sorted(map)
			local keys = {}
			for key in map do table.insert(keys, key) end
			table.sort(keys)
			return keys
		end
		local function abilities(name, def)
			local tokens = {}
			local function add(key, special, seconds)
				if type(key) ~= "string" or key == "" then return end
				if key == "Frog" then key = "Summon Frog"end
				local entry = tokens[key] or {}
				entry.special = special or giftedOnly[name] == key
				if type(seconds) == "number" and seconds > 0 then entry.seconds = seconds end
				tokens[key] = entry
			end
			local function read(list, special)
				if type(list) ~= "table" then return end
				for k, v in list do
					if type(v) == "string" then add(v, special)
					elseif type(v) == "table" and not v.Passive then
						add(v.Name or v.Type or k, special or v.GiftedOnly or v.RequiresGifted, v.Cooldown)
					elseif v == true then add(k, special) end
				end
			end
			read(def.Abilities, false)
			if not next(tokens) then read(standard[name], false) end
			add(giftedOnly[name], true)
			read(def.GiftedAbilities, true)
			return tokens
		end
		local fields = {
			Movespeed = {"Movespeed", "MoveSpeed"},
			Attack = {"AttackDamage", "Attack", "AttackPower", "Damage", "Atk"},
		}
		local function readStat(source, key, live)
			if type(source) ~= "table" then return end
			for _, field in ipairs(fields[key]) do
				local value = source[field]
				if live then
					if type(value) == "number" then return value end
				else
					local base = tonumber(source["Base" .. field])
					if base then return base end
					local levels = source[field .. "ByLevel"]
					if type(value) == "table" then
						levels = value.ByLevel or value
						value = value.Base
					end
					if tonumber(value) then return tonumber(value) end
					if type(levels) == "table" and tonumber(levels[1]) then return tonumber(levels[1]) end
				end
			end
		end
		local function baseStat(def, key)
			return readStat(def.Stats, key) or readStat(def, key)
		end
		local function formatStat(value)
			if not value then return "—"end
			return tostring(math.round(value * 100) / 100)
		end
		local function beeSpeed(cell, level, player)
			local live = readStat(cell.Stats, "Movespeed", true) or readStat(cell, "Movespeed", true)
			if live then return formatStat(live) end
			local base = baseStat(t11.BeeTypes[cell.Type], "Movespeed")
			if not base or level < 1 then return "—"end
			local ninja = tonumber(player.GiftedNinjaBonus)
			local badge = tonumber(player.PlaytimeBadgeBonus)
			local speed = base *(1 + 0.03 *(level - 1)) *(1 +(ninja or 0) +(badge or 0))
			return ((ninja == nil or badge == nil) and "~" or "") .. formatStat(speed)
		end
		local function beeAttack(cell, gifted, player)
			local stats = type(cell.Stats) == "table" and cell.Stats or cell
			local final = tonumber(stats.FinalAttack) or tonumber(cell.FinalAttack)
			if final then return formatStat(final) end
			local def = t11.BeeTypes[cell.Type]
			local base = tonumber(stats.BaseAttackDamage) or tonumber(cell.BaseAttackDamage)
			or tonumber(stats.BaseAttack) or tonumber(cell.BaseAttack)
			or baseStat(def, "Attack")
			if not base then
				return formatStat(readStat(stats, "Attack", true) or readStat(cell, "Attack", true))
			end
			local buffs = tonumber(stats.AttackBuffs) or tonumber(cell.AttackBuffs) or tonumber(player.AttackBuffs)
			local multiplier = tonumber(stats.AttackMultiplier) or tonumber(cell.AttackMultiplier) or tonumber(player.AttackMultiplier)
			local damage =(base +(buffs or 0)) *(multiplier or 1) *(gifted and 1.5 or 1)
			local prefix =(buffs == nil or multiplier == nil) and "~" or ""
			return prefix .. formatStat(damage)
		end
		local function summarize(cells)
			local bees, totals, tokenMap = {}, {}, {}
			for _, cell in ipairs(cells) do
				local bee = bees[cell.name] or {count = 0, gifted = 0, rows = {}, levels = {}, tokens = {}}
				local key = string.format("%03d/%d/%s/%s", cell.level, cell.gifted and 1 or 0, cell.speed, cell.attack)
				local group = bee.levels[key] or {level = cell.level, gifted = cell.gifted, count = 0, speed = cell.speed, attack = cell.attack}
				group.count += 1
				bee.levels[key] = group
				bee.count += 1
				if cell.gifted then bee.gifted += 1 end
				bees[cell.name] = bee
			end
			local bombMergeMap = {
				["Red Bomb+"] = "Red Bomb",
				["Blue Bomb+"] = "Blue Bomb",
				["Buzz Bomb+"] = "Buzz Bomb",
			}
			for name, bee in bees do
				local tokens = abilities(name, t11.BeeTypes[name] or {})
				bee.tokens = tokens
				for _, key in ipairs(sorted(tokens)) do
					local info = tokens[key]
					local n = info.special and bee.gifted or bee.count
					if n > 0 then
						totals[key] =(totals[key] or 0) + n
						table.insert(bee.rows, {name = key, count = n, special = info.special})
						local displayKey = bombMergeMap[key] or key
						local isPlus =(bombMergeMap[key] ~= nil) or (key:sub( - 1) == "+")
						local entry = tokenMap[displayKey]
						if not entry then
							entry = {name = displayKey, total = 0, specialAny = false, specialOnly = true, hasPlus = false, bees = {}}
							tokenMap[displayKey] = entry
						end
						entry.total += n
						if isPlus then entry.hasPlus = true end
						if info.special then entry.specialAny = true else entry.specialOnly = false end
						table.insert(entry.bees, {name = name, count = n, gifted = bee.gifted, special = info.special, plus = isPlus})
					end
				end
			end
			for _, entry in tokenMap do
				table.sort(entry.bees, function(a, b)
					if a.count ~= b.count then return a.count > b.count end
					return a.name < b.name
				end)
			end
			return bees, totals, tokenMap
		end
		local abilityIconIds = {
			["Blue Boost"] = "1442863423",
			["Red Boost"] = "1442859163",
			Haste = "65867881",
			Focus = "1629649299",
			["Baby Love"] = "1472256444",
			Melody = "253828517",
			["Token Link"] = "1629547638",
			["Honey Gift"] = "1472135114",
			["Honey Gift+"] = "1472135114",
			["Inflate Balloon"] = "8083436978",
			["Inflate Balloons"] = "8083436978",
			["Surprise Party"] = "8083943936",
			["Festive Gift"] = "1874564120",
			["Fuzz Bombs"] = "4889322534",
			["Pollen Haze"] = "4889470194",
			["Target Practice"] = "8173559749",
			Inferno = "4519549299",
			["Flame Fuel"] = "4528208186",
			["Summon Frog"] = "4528414666",
			Triangulate = "4519523935",
			["Pollen Mark"] = "2499540966",
			["Pollen Mark+"] = "2499540966",
			["Honey Mark"] = "2499514197",
			["Mark Surge"] = "4528379338",
			Tornado = "3582519526",
			["Bear Morph"] = "1472425802",
		}
		local abilityDarkIcons = {
			Haste = Color3.fromRGB(68, 76, 94),
		}
		local abilityBuffDecals = {
			Rage = {"Rage Icon", nil},
			["White Boost"] = {"White Boost Icon", nil},
			["Red Bomb"] = {"Bomb Combo Icon", Color3.fromRGB(255, 92, 92)},
			["Red Bomb+"] = {"Bomb Combo Icon", Color3.fromRGB(255, 92, 92)},
			["Blue Bomb"] = {"Bomb Combo Icon", Color3.fromRGB(88, 178, 255)},
			["Blue Bomb+"] = {"Bomb Combo Icon", Color3.fromRGB(88, 178, 255)},
			["Buzz Bomb"] = {"Bomb Combo Icon", Color3.fromRGB(246, 224, 152)},
			["Buzz Bomb+"] = {"Bomb Combo Icon", Color3.fromRGB(246, 224, 152)},
		}
		local abilityDefDecals = {
			["Blue Bomb Sync"] = {"BlueBombSyncDecal", Color3.fromRGB(88, 186, 255)},
			["Red Bomb Sync"] = {"RedBombSyncDecal", Color3.fromRGB(255, 96, 96)},
			["Flame Fuel"] = {"Flame Fuel Decal", nil},
		}
		local abilityBadgeColors = {
			["Token Link"] = Color3.fromRGB(168, 224, 255),
			["Honey Gift"] = Color3.fromRGB(255, 206, 72),
			["Honey Gift+"] = Color3.fromRGB(255, 206, 72),
			["Festive Gift"] = Color3.fromRGB(255, 112, 112),
			["Red Bomb"] = Color3.fromRGB(255, 92, 92),
			["Red Bomb+"] = Color3.fromRGB(255, 92, 92),
			["Blue Bomb"] = Color3.fromRGB(88, 178, 255),
			["Blue Bomb+"] = Color3.fromRGB(88, 178, 255),
			["Buzz Bomb"] = Color3.fromRGB(246, 224, 152),
			["Buzz Bomb+"] = Color3.fromRGB(246, 224, 152),
			["Blue Bomb Sync"] = Color3.fromRGB(88, 186, 255),
			["Red Bomb Sync"] = Color3.fromRGB(255, 96, 96),
			["Blue Pulse"] = Color3.fromRGB(78, 156, 255),
			["Red Pulse"] = Color3.fromRGB(255, 86, 96),
			["Rain Cloud"] = Color3.fromRGB(142, 206, 255),
			["Gumdrop Barrage"] = Color3.fromRGB(234, 128, 255),
			Glob = Color3.fromRGB(214, 118, 255),
			Beamstorm = Color3.fromRGB(255, 232, 112),
			Impale = Color3.fromRGB(122, 212, 255),
			Scratch = Color3.fromRGB(242, 172, 92),
			Fetch = Color3.fromRGB(238, 198, 122),
			["Puppy Love"] = Color3.fromRGB(255, 162, 186),
			["Tabby Love"] = Color3.fromRGB(255, 188, 102),
			Glitch = Color3.fromRGB(128, 248, 214),
			["Map Corruption"] = Color3.fromRGB(192, 128, 255),
			Rage = Color3.fromRGB(255, 102, 72),
			["White Boost"] = Color3.fromRGB(242, 246, 255),
			["Pollen Mark+"] = Color3.fromRGB(118, 228, 146),
		}
		local _abModCache, _abModLoaded = nil, false
		local function _getAbilityDefIcon(nameCandidates)
			if not _abModLoaded then
				_abModLoaded = true
				local mod = ReplicatedStorage:FindFirstChild("BeeAbilityDefs")
				if mod and mod:IsA("ModuleScript") then
					local okM, tbl = pcall(require, mod)
					if okM and type(tbl) == "table" then
						_abModCache = tbl
					end
				end
			end
			if type(_abModCache) ~= "table" then return nil, nil end
			for _, nm in ipairs(nameCandidates) do
				local entry = _abModCache[nm]
				if type(entry) == "table" then
					local tex = entry.Icon or entry.Texture or entry.Image or entry.Decal
					if type(tex) == "string" and tex ~= "" then
						local col = typeof(entry.IconColor) == "Color3" and entry.IconColor or (typeof(entry.Color) == "Color3" and entry.Color or nil)
						return tex, col
					end
				end
			end
			return nil, nil
		end
		local function _extractDecalTex(obj)
			if not obj then return nil, nil end
			local dec =(obj:IsA("Decal") or obj:IsA("Texture")) and obj or obj:FindFirstChildWhichIsA("Decal", true)
			if dec and dec.Texture ~= "" then
				return dec.Texture, (dec.Color3 ~= Color3.new(1, 1, 1)) and dec.Color3 or nil
			end
			if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				if obj.Image ~= "" then
					return obj.Image, (obj.ImageColor3 ~= Color3.new(1, 1, 1)) and obj.ImageColor3 or nil
				end
			end
			return nil, nil
		end
		local function resolveAbilityIcon(tokenName)
			local baseName = tokenName:gsub("%+$", "")
			local compactName = tokenName:gsub("%s+", "")
			local compactBase = baseName:gsub("%s+", "")
			local id = abilityIconIds[tokenName] or abilityIconIds[baseName]
			if id then
				return "rbxassetid://" .. id, nil
			end
			local buffsFolder = ReplicatedStorage:FindFirstChild("Buffs")
			local defInfo = abilityBuffDecals[tokenName] or abilityBuffDecals[baseName]
			if defInfo and buffsFolder then
				local d = buffsFolder:FindFirstChild(defInfo[1])
				local tex, col = _extractDecalTex(d)
				if tex then return tex, defInfo[2] or col end
			end
			local abDefs = ReplicatedStorage:FindFirstChild("BeeAbilityDefs")
			local abInfo = abilityDefDecals[tokenName] or abilityDefDecals[baseName]
			if abInfo and abDefs then
				local d = abDefs:FindFirstChild(abInfo[1])
				local tex, col = _extractDecalTex(d)
				if tex then return tex, abInfo[2] or col end
			end
			local modTex, modCol = _getAbilityDefIcon({tokenName, baseName, compactName, compactBase})
			if modTex then
				return modTex, modCol
			end
			if buffsFolder then
				for _, nm in ipairs({tokenName .. " Icon", baseName .. " Icon", tokenName, baseName, compactName, compactBase}) do
					local tex, col = _extractDecalTex(buffsFolder:FindFirstChild(nm))
					if tex then return tex, col end
				end
			end
			if abDefs and not abDefs:IsA("ModuleScript") then
				for _, nm in ipairs({tokenName .. " Decal", baseName .. " Decal", tokenName .. " Icon", baseName .. " Icon", tokenName, baseName, compactName, compactBase}) do
					local tex, col = _extractDecalTex(abDefs:FindFirstChild(nm))
					if tex then return tex, col end
				end
			end
			for _, fName in ipairs({"Collectibles", "AbilityTokens"}) do
				local colFolder = ReplicatedStorage:FindFirstChild(fName)
				if colFolder then
					for _, nm in ipairs({tokenName, baseName, compactName, compactBase}) do
						local tex, col = _extractDecalTex(colFolder:FindFirstChild(nm))
						if tex then return tex, col end
					end
				end
			end
			if BuffTile and BuffTile.GetBuffTile then
				for _, nm in ipairs({tokenName, baseName}) do
					local okB, tile = pcall(BuffTile.GetBuffTile, nm)
					if okB and tile and tile.Obj then
						local img = tile.Obj:FindFirstChildWhichIsA("ImageLabel", true)
						local tex, col = _extractDecalTex(img)
						if tex then return tex, col end
					end
				end
			end
			return nil, nil
		end
		local function resolveEggIcon(key, fallbackDigits)
			local eggFolder = ReplicatedStorage:FindFirstChild("EggTypes")
			local decal = eggFolder and eggFolder:FindFirstChild(key .. "Icon")
			if decal and decal:IsA("Decal") and decal.Texture ~= "" then
				local digits = tostring(decal.Texture):match("%d+")
				if digits then return "rbxassetid://" .. digits end
			end
			local info = t11.EggTypes and t11.EggTypes[key]
			local infoIcon = info and info.Icon
			if infoIcon then
				local digits = tostring(infoIcon):match("%d+")
				if digits then return "rbxassetid://" .. digits end
			end
			return fallbackDigits and ("rbxassetid://" .. fallbackDigits) or ""
		end
		local function boostRarityColor(c)
			if typeof(c) ~= "Color3" then return Color3.fromRGB(184, 192, 206) end
			local h, s, v = c:ToHSV()
			if s > 0.12 then
				return Color3.fromHSV(h, math.clamp(s * 1.18, 0, 1), math.clamp(v * 1.06, 0.45, 1))
			end
			return Color3.fromHSV(h, s, math.clamp(v * 0.94, 0.72, 0.94))
		end
		local function tokenMonogram(name)
			local w1, w2 = name:match("^(%a)%S*%s+(%a)")
			if w1 and w2 then return string.upper(w1 .. w2) end
			return string.upper(name:sub(1, 2))
		end
