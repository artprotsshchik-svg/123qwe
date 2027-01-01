-- [AtlasV2 Module] 05_ui/13_tab_onetime.luau
-- Domain: ui | Orig Lines: 78147-78745 | One-Time Map Treasures & Promo Codes
	local OneTime, OneTimeR = v3815("One-Time", "", true)
	pcall(function()
		local ot = t5._tabs["One-Time"]
		if ot and ot.button then
			if t5._bottomTabTray then
				ot.button.Parent = t5._bottomTabTray
			end
			ot.button.LayoutOrder = 10
			ot.button.Size = UDim2.new(1, 0, 0, 26)
			ot.button.Text = "   Rewards"
			local ico = ot.button:FindFirstChild("ImageLabel")
			if ico then ico.Visible = false end
		end
	end)
	local trBox = v3816("Map Treasures", OneTime)
	toys2.maploot = false
	; (function()
		local _collectBusy = false
		local _collectCtx = nil
		local _renderTreasures
		local trCollectBtn
		local function _setTrBtn(txt)
			pcall(function()
				if trCollectBtn and trCollectBtn.Instance then
					trCollectBtn.Instance.Text = txt
					local w = TextService:GetTextSize(txt, 13, Enum.Font.GothamBold, Vector2.new(260, 200)).X + 20
					trCollectBtn.Instance.Size = UDim2.fromOffset(math.max(76, w), 20)
				end
			end)
		end
		trCollectBtn = v3817("Собрать", trBox, function()
			if _collectBusy then
				if _collectCtx then _collectCtx.cancelled = true end
				if _G.AtlasMapLoot and _G.AtlasMapLoot.stop then
					pcall(_G.AtlasMapLoot.stop)
				end
				_setTrBtn("Стоп...")
				return
			end
			if not (_G.AtlasMapLoot and _G.AtlasMapLoot.collectAll) then
				_setTrBtn("Нет модуля")
				task.delay(1.5, function() if not _collectBusy then _setTrBtn("Собрать") end end)
				return
			end
			_collectBusy = true
			_collectCtx = {cancelled = false}
			if t1 then
				t1.task1 = nil
				t1.task2 = nil
				if t1.context then
					t1.context.cancelled = true
					t1.context.cancelled2 = true
				end
			end
			_setTrBtn("Сбор... (Стоп)")
			task.spawn(function()
				local ok, res, failCnt = pcall(function()
					return _G.AtlasMapLoot.collectAll(_collectCtx, function(n)
						if _collectBusy then _setTrBtn("Сбор " .. tostring(n) .. " (Стоп)") end
						if _renderTreasures then pcall(_renderTreasures) end
					end)
				end)
				local wasCancelled = _collectCtx and _collectCtx.cancelled
				_collectBusy = false
				_collectCtx = nil
				if not ok then
					if t6 and t6.error then pcall(t6.error, "MapLoot: " .. tostring(res)) end
					_setTrBtn("Ошибка")
					task.delay(1.8, function() if not _collectBusy then _setTrBtn("Собрать") end end)
				elseif not wasCancelled and (tonumber(failCnt) or 0) > 0 then
					_setTrBtn("Готово (ош: " .. tostring(failCnt) .. ")")
					task.delay(2.2, function() if not _collectBusy then _setTrBtn("Собрать") end end)
				elseif not wasCancelled and (tonumber(res) or 0) == 0 then
					_setTrBtn("Выполнено")
					task.delay(1.6, function() if not _collectBusy then _setTrBtn("Собрать") end end)
				else
					_setTrBtn("Собрать")
				end
				if _renderTreasures then pcall(_renderTreasures) end
			end)
		end)
		v3817("Сброс ошибок", trBox, function()
			if _G.AtlasMapLoot and _G.AtlasMapLoot.clearFailed then
				pcall(_G.AtlasMapLoot.clearFailed)
			end
			if _renderTreasures then pcall(_renderTreasures) end
		end)
		local trScroll = instanceNew("ScrollingFrame")
		trScroll.Size = UDim2.new(1, - 4, 0, 220)
		trScroll.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		trScroll.BackgroundTransparency = 0
		trScroll.BorderSizePixel = 0
		trScroll.ScrollBarThickness = 3
		trScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		trScroll.CanvasSize = UDim2.new()
		trScroll.Parent = trBox.Box
		local trScC = instanceNew("UICorner")
		trScC.CornerRadius = UDim.new(0, 4)
		trScC.Parent = trScroll
		local trScS = instanceNew("UIStroke")
		trScS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		trScS.Color = Color3.fromRGB(65, 67, 71)
		trScS.Transparency = 0.45
		trScS.Thickness = 1
		trScS.Parent = trScroll
		local trPad = instanceNew("UIPadding")
		trPad.PaddingTop = UDim.new(0, 6)
		trPad.PaddingBottom = UDim.new(0, 6)
		trPad.PaddingLeft = UDim.new(0, 6)
		trPad.PaddingRight = UDim.new(0, 6)
		trPad.Parent = trScroll
		local trWrap = instanceNew("UIListLayout")
		trWrap.Padding = UDim.new(0, 6)
		trWrap.SortOrder = Enum.SortOrder.LayoutOrder
		trWrap.Parent = trScroll
		local trAllDone = instanceNew("TextLabel")
		trAllDone.LayoutOrder = 0
		trAllDone.BackgroundTransparency = 1
		trAllDone.Size = UDim2.new(1, 0, 0, 18)
		trAllDone.Font = Enum.Font.GothamBold
		trAllDone.TextSize = 11
		trAllDone.TextXAlignment = Enum.TextXAlignment.Left
		trAllDone.TextColor3 = Color3.fromRGB(200, 200, 200)
		trAllDone.Text = "Собрано: 0 / 0"
		trAllDone.Visible = true
		trAllDone.Parent = trScroll
		local trGridWrap = instanceNew("Frame")
		trGridWrap.LayoutOrder = 1
		trGridWrap.BackgroundTransparency = 1
		trGridWrap.Size = UDim2.new(1, 0, 0, 0)
		trGridWrap.AutomaticSize = Enum.AutomaticSize.Y
		trGridWrap.Parent = trScroll
		local trGrid = instanceNew("UIGridLayout")
		trGrid.CellSize = UDim2.fromOffset(78, 32)
		trGrid.CellPadding = UDim2.fromOffset(4, 4)
		trGrid.SortOrder = Enum.SortOrder.LayoutOrder
		trGrid.Parent = trGridWrap
		local _KNOWN_ABILITY_ICONS = {
			["1442863423"] = true,
			["1442859163"] = true,
			["1629649299"] = true,
			["1472256444"] = true,
			["253828517"] = true,
			["65867881"] = true,
			["4528208186"] = true,
			["8173559749"] = true,
			["4097473201"] = true,
			["2000457501"] = true,
			["1629547638"] = true,
			["2319943273"] = true,
			["1442725244"] = true,
			["1442764904"] = true,
			["2028574353"] = true,
			["2028603146"] = true,
			["2028453802"] = true,
			["1952683491"] = false,
		}
		local function _findNear(tbl, pt, maxDist)
			if not tbl then return nil end
			if tbl[pt] ~= nil then return tbl[pt] end
			local bestVal, bestD = nil, maxDist or 3.5
			for kPos, val in tbl do
				if typeof(kPos) == "Vector3" then
					local d =(kPos - pt).Magnitude
					if d <= bestD then
						bestD = d
						bestVal = val
					end
				end
			end
			return bestVal
		end
		local function _makeChip(order, iconTex, amount, isError, isClaimed)
			local chip = instanceNew("Frame")
			chip.LayoutOrder = order
			if isClaimed then
				chip.BackgroundColor3 = Color3.fromRGB(28, 36, 32)
			elseif isError then
				chip.BackgroundColor3 = Color3.fromRGB(54, 26, 28)
			else
				chip.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
			end
			chip.BorderSizePixel = 0
			chip.Parent = trGridWrap
			local cc = instanceNew("UICorner")
			cc.CornerRadius = UDim.new(0, 4)
			cc.Parent = chip
			local cs = instanceNew("UIStroke")
			cs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			cs.Thickness = 1
			if isClaimed then
				cs.Color = Color3.fromRGB(72, 138, 96)
				cs.Transparency = 0.45
			elseif isError then
				cs.Color = Color3.fromRGB(214, 82, 82)
				cs.Transparency = 0.2
			else
				cs.Color = Color3.fromRGB(65, 67, 71)
				cs.Transparency = 0.3
			end
			cs.Parent = chip
			local img = instanceNew("ImageLabel")
			img.BackgroundTransparency = 1
			img.Size = UDim2.fromOffset(20, 20)
			img.Position = UDim2.new(0, 6, 0.5, - 10)
			img.ScaleType = Enum.ScaleType.Fit
			img.Image = iconTex
			if isClaimed then
				img.ImageColor3 = Color3.fromRGB(165, 195, 175)
				img.ImageTransparency = 0.45
			elseif isError then
				img.ImageColor3 = Color3.fromRGB(240, 150, 150)
				img.ImageTransparency = 0.2
			end
			img.Parent = chip
			local cntL = instanceNew("TextLabel")
			cntL.BackgroundTransparency = 1
			cntL.Position = UDim2.new(0, 28, 0, (isError or isClaimed) and 2 or 0)
			cntL.Size = UDim2.new(1, - 31, (isError or isClaimed) and 0.52 or 1, 0)
			cntL.Font = Enum.Font.GothamBold
			cntL.TextSize = (isError or isClaimed) and 10 or 11
			cntL.TextXAlignment = Enum.TextXAlignment.Left
			if isClaimed then
				cntL.TextColor3 = Color3.fromRGB(132, 196, 152)
			elseif isError then
				cntL.TextColor3 = Color3.fromRGB(255, 200, 200)
			else
				cntL.TextColor3 = Color3.fromRGB(237, 237, 237)
			end
			cntL.Text = "x" .. tostring(amount or 1)
			cntL.Parent = chip
			if isError then
				local errL = instanceNew("TextLabel")
				errL.BackgroundTransparency = 1
				errL.Position = UDim2.new(0, 28, 0.5, - 1)
				errL.Size = UDim2.new(1, - 31, 0.5, 0)
				errL.Font = Enum.Font.GothamBold
				errL.TextSize = 9
				errL.TextXAlignment = Enum.TextXAlignment.Left
				errL.TextColor3 = Color3.fromRGB(234, 107, 112)
				errL.Text = "Ошибка"
				errL.Parent = chip
			elseif isClaimed then
				local okL = instanceNew("TextLabel")
				okL.BackgroundTransparency = 1
				okL.Position = UDim2.new(0, 28, 0.5, - 1)
				okL.Size = UDim2.new(1, - 31, 0.5, 0)
				okL.Font = Enum.Font.GothamBold
				okL.TextSize = 8.5
				okL.TextXAlignment = Enum.TextXAlignment.Left
				okL.TextColor3 = Color3.fromRGB(94, 196, 139)
				okL.Text = "✓ Собрано"
				okL.Parent = chip
			end
		end
		_renderTreasures = function()
			for _, ch in ipairs(trGridWrap:GetChildren()) do
				if ch:IsA("Frame") then ch:Destroy() end
			end
			local pts =(t18 and t18.treasurePoints) or {}
			local tIds =(t18 and t18.treasureIds) or {}
			local tIcons =(t18 and t18.treasureIcons) or {}
			local tAmounts =(t18 and t18.treasureAmounts) or {}
			local claimed = u60(ClientStatCache.Get, nil, "Treasures")
			if type(claimed) ~= "table" then claimed = {} end
			local claimedSet = {}
			for k, v in claimed do
				if type(k) == "number" then
					if v == true then
						claimedSet[k] = true
						claimedSet[tostring(k)] = true
					elseif v ~= false and v ~= nil then
						claimedSet[v] = true
						claimedSet[tostring(v)] = true
						claimedSet[k] = true
						claimedSet[tostring(k)] = true
					end
				elseif v ~= false and v ~= nil then
					claimedSet[k] = true
					claimedSet[tostring(k)] = true
				end
			end
			local colIds = (t18 and t18._collectedTreasureIds) or {}
			local colVecs = (t18 and t18._collectedTreasureVecs) or {}
			local function _isTidClaimed(tid, pt)
				if tid ~= nil and (claimedSet[tid] == true or claimedSet[tostring(tid)] == true or colIds[tid] == true or colIds[tostring(tid)] == true) then
					return true
				end
				if pt and #colVecs > 0 then
					for i = 1, #colVecs do
						local cv = colVecs[i]
						if typeof(cv) == "Vector3" and math.abs(cv.X - pt.X) <= 3.8 and math.abs(cv.Z - pt.Z) <= 3.8 and math.abs(cv.Y - pt.Y) <= 5.5 then
							return true
						end
					end
				end
				return false
			end
			local isFailedFn = (_G.AtlasMapLoot and _G.AtlasMapLoot.isFailed) or nil
			local liveByIdx = {}
			local extraLive = {}
			local colFolder = workspace:FindFirstChild("Collectibles")
			if colFolder then
				for _, body in ipairs(colFolder:GetChildren()) do
					if body:IsA("BasePart") and body.Transparency < 0.7 then
						local dec = body:FindFirstChild("FrontDecal")
						if dec and dec:IsA("Decal") and dec.Texture ~= "" then
							local iconTex = tostring(dec.Texture)
							local iconId = iconTex:match("%d+")
							local tid = _findNear(tIds, body.Position, 3.5)
							local amt = _findNear(tAmounts, body.Position, 3.5)
							local isAbility = iconId and (_KNOWN_ABILITY_ICONS[iconId] == true)
							local matchedIdx = nil
							if not (isAbility and tid == nil) then
								local bestD = 3.5
								for pIdx, pt in ipairs(pts) do
									local d =(body.Position - pt).Magnitude
									if d <= bestD then
										bestD = d
										matchedIdx = pIdx
									end
								end
							end
							local isDone = _isTidClaimed(tid, body.Position)
							if not isDone then
								if matchedIdx then
									liveByIdx[matchedIdx] = {tid = tid, icon = iconTex, amt = amt or 1, pos = body.Position}
								elseif tid ~= nil then
									table.insert(extraLive, {tid = tid, icon = iconTex, amt = amt or 1, pos = body.Position})
								end
							end
						end
					end
				end
			end
			local allList = {}
			local seenTid = {}
			local seenExtra = {}
			local claimedCount, totalCount = 0, 0
			local function _validIcon(iconTex)
				if type(iconTex) ~= "string" or iconTex == "" then return nil end
				local id = iconTex:match("%d+")
				if not id or id == "0" then return nil end
				return id
			end
			for idx, pt in ipairs(pts) do
				local tid = _findNear(tIds, pt, 3.5)
				local rawIcon = _findNear(tIcons, pt, 3.5)
				local amt = _findNear(tAmounts, pt, 3.5) or 1
				local liveObj = liveByIdx[idx]
				if liveObj then
					if not rawIcon or rawIcon == "" then rawIcon = liveObj.icon end
					if tid == nil then tid = liveObj.tid end
					if liveObj.amt and liveObj.amt > amt then amt = liveObj.amt end
				end
				local iconId = _validIcon(rawIcon)
				local isClaimed = _isTidClaimed(tid, pt)
				-- Only keep real tokens: currently live OR explicitly claimed with valid id+icon
				if iconId and (liveObj ~= nil or (isClaimed and tid ~= nil)) then
					if tid == nil or not seenTid[tid] then
						if tid ~= nil then seenTid[tid] = true end
						local isErr = (not isClaimed) and ((isFailedFn and isFailedFn("pt:" .. tostring(idx), tid, (liveObj and liveObj.pos) or pt)) == true)
						totalCount += 1
						if isClaimed then claimedCount += 1 end
						table.insert(allList, {id = iconId, icon = rawIcon, amt = amt, idx = idx, err = isErr, claimed = isClaimed})
					end
				end
			end
			for _, lt in ipairs(extraLive) do
				if not (lt.tid and (seenExtra[lt.tid] or seenTid[lt.tid])) then
					if lt.tid then seenExtra[lt.tid] = true end
					local iconId = _validIcon(lt.icon)
					if iconId then
						local isErr = (isFailedFn and isFailedFn(lt.tid and ("tid:" .. tostring(lt.tid)) or nil, lt.tid, lt.pos)) == true
						totalCount += 1
						table.insert(allList, {id = iconId, icon = lt.icon, amt = lt.amt or 1, idx = 999, err = isErr, claimed = false})
					end
				end
			end
			table.sort(allList, function(a, b)
				if a.claimed ~= b.claimed then return (not a.claimed) end
				if a.err ~= b.err then return (a.err and 1 or 0) < (b.err and 1 or 0) end
				if a.id ~= b.id then return a.id < b.id end
				return a.idx < b.idx
			end)
			trAllDone.Visible = true
			if totalCount == 0 then
				trAllDone.Text = "Нет доступных токенов"
				trAllDone.TextColor3 = Color3.fromRGB(165, 165, 165)
			elseif claimedCount >= totalCount then
				trAllDone.Text = string.format("✓ Всё собрано (%d / %d)", claimedCount, totalCount)
				trAllDone.TextColor3 = Color3.fromRGB(94, 196, 139)
			else
				trAllDone.Text = string.format("Собрано: %d / %d  (осталось %d)", claimedCount, totalCount, totalCount - claimedCount)
				trAllDone.TextColor3 = Color3.fromRGB(200, 200, 200)
			end
			trGridWrap.Visible = (#allList > 0)
			local order = 0
			for _, rec in ipairs(allList) do
				order += 1
				_makeChip(order, rec.icon, rec.amt, rec.err, rec.claimed)
			end
		end
		t5.ToggleFolder(trBox, true)
		task.defer(_renderTreasures)
		t9:Add("treasureCounterOT", function()
			while trScroll and trScroll.Parent do
				if OneTime.Parent and OneTime.Parent.Parent and trBox.Open then
					pcall(_renderTreasures)
				end
				task.wait(5)
			end
		end)
	end)()
	if type(t12.options) ~= "table" then t12.options = {} end
	if type(t12.options.redeemedCodes) ~= "table" then t12.options.redeemedCodes = {} end
	if t12.options.autoRedeemNoBoost == nil then t12.options.autoRedeemNoBoost = false end
	local nonBoostCodes = {
		{code = "38217",              items = {{icon = "rbxassetid://1674871631", txt = "×5",  tip = "5 Tickets"}}},
		{code = "BopMaster",          items = {{icon = "rbxassetid://1674871631", txt = "×5",  tip = "5 Tickets"}}},
		{code = "Connoisseur",        items = {{icon = "rbxassetid://1674871631", txt = "×5",  tip = "5 Tickets"}}},
		{code = "Crawlers",           items = {{icon = "rbxassetid://1674871631", txt = "×5",  tip = "5 Tickets"}}},
		{code = "Roof",               items = {{icon = "rbxassetid://1674871631", txt = "×5",  tip = "5 Tickets"}}},
		{code = "Wax",                items = {{icon = "rbxassetid://1674871631", txt = "×5",  tip = "5 Tickets"}, {icon = "rbxassetid://1472135114", txt = "5k", tip = "5,000 Honey"}}},
		{code = "Nectar", group = true, items = {{icon = "rbxassetid://1472135114", txt = "5k", tip = "5,000 Honey"}}},
		{code = "BeesBuzz123",        items = {{icon = "rbxassetid://3036899811", txt = "×1",  tip = "Cloud Vial"}, {icon = "rbxassetid://3080740120", txt = "×5", tip = "5 Bitterberries"}, {icon = "rbxassetid://1838129169", txt = "×10", tip = "10 Gumdrops"}}},
		{code = "GumdropsForScience", group = true, items = {{icon = "rbxassetid://1838129169", txt = "×15", tip = "15 Gumdrops"}}},
		{code = "FOURtunate", group = true, items = {{icon = "rbxassetid://2529092020", txt = "×1", tip = "Marshmallow Bee"}, {icon = "rbxassetid://2028574353", txt = "×4", tip = "4x Treats/Fruits"}}},
	}
	local fieldBoostCodes = {
		{code = "15MMembers",  group = true, items = {
			{icon = "rbxassetid://2908768829", txt = "Bmb 15m", tip = "Bamboo Boost", dur = true},
			{icon = "rbxassetid://2908818982", txt = "Ros 15m", tip = "Rose Boost", dur = true},
			{icon = "rbxassetid://2908769010", txt = "Coc 15m", tip = "Coconut Boost", dur = true},
			{icon = "rbxassetid://3945581808", txt = "Winds 30m", tip = "Field Winds", dur = true},
		}},
		{code = "ThreeBeeVee", group = true, items = {
			{icon = "rbxassetid://2908769086", txt = "Mtn ×3 15m", tip = "3x Mountain Top Boost", dur = true},
			{icon = "rbxassetid://3945581808", txt = "W×13 30m", tip = "13x Field Winds", dur = true},
		}},
		{code = "ClubBean",    group = true, items = {
			{icon = "rbxassetid://2908769153", txt = "Pin ×2 15m", tip = "2x Pineapple Patch Boost", dur = true},
			{icon = "rbxassetid://2529092020", txt = "Bean", tip = "Magic Bean"},
		}},
	}
	t12.options.autoRedeemNoBoost = false
	; (function()
		local codesBox = v3816("Promo Codes", OneTime, OneTimeR)
		local _redeemBusy = false
		local _codeRowRefs = {}
		local function _isRedeemed(cName)
			local r = t12.options.redeemedCodes
			if r[cName] then return true end
			local low = string.lower(cName)
			for k, v in r do
				if v and string.lower(tostring(k)) == low then return true end
			end
			return false
		end
		local function _countLeft(list)
			local left = 0
			for _, entry in ipairs(list) do
				if not _isRedeemed(entry.code) then left += 1 end
			end
			return left
		end
		local function _saveRedeemed()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end
		local function _fireCode(cName)
			local ok = pcall(function()
				Events.PromoCodeEvent:FireServer(cName)
			end)
			if ok then
				t12.options.redeemedCodes[cName] = true
				_saveRedeemed()
			end
			return ok
		end
		local statusLbl = v3814(string.format("Non-boost left: %d/%d  |  Boost codes: %d/%d", _countLeft(nonBoostCodes), #nonBoostCodes, _countLeft(fieldBoostCodes), #fieldBoostCodes), codesBox, true)
		local nbBtn
		local function _refreshCodeUI()
			local nbLeft = _countLeft(nonBoostCodes)
			local fbLeft = _countLeft(fieldBoostCodes)
			statusLbl.Text = string.format("Non-boost left: %d/%d  |  Boost codes: %d/%d", nbLeft, #nonBoostCodes, fbLeft, #fieldBoostCodes)
			if nbBtn and nbBtn.Instance then
				nbBtn.Instance.Text = nbLeft > 0 and string.format("Redeem Non-Boost (%d)", nbLeft) or "Non-Boost: Done"
			end
			for cName, rr in _codeRowRefs do
				local used = _isRedeemed(cName)
				if rr.useBtn then
					rr.useBtn.Text = used and "✓" or "Use"
					rr.useBtn.BackgroundColor3 = used and Color3.fromRGB(32, 46, 38) or Color3.fromRGB(41, 74, 122)
					rr.useBtn.TextColor3 = used and Color3.fromRGB(94, 196, 139) or Color3.fromRGB(237, 237, 237)
					rr.useBtn.Active = not used
					rr.useBtn.AutoButtonColor = not used
				end
				if rr.card then
					rr.card.BackgroundTransparency = used and 0.45 or 0
					rr.card.BackgroundColor3 = used and Color3.fromRGB(27, 28, 30) or Color3.fromRGB(42, 42, 42)
					rr.card.LayoutOrder = used and (rr.baseOrder + 500) or rr.baseOrder
				end
				if rr.title then
					rr.title.TextColor3 = used and Color3.fromRGB(130, 146, 136) or Color3.fromRGB(237, 237, 237)
					rr.title.Text = used and (cName .. "  (✓ used)") or (cName .. (rr.isGroup and "  [G]" or ""))
				end
			end
		end
		local function _redeemGroup(list, btnObj, label)
			if _redeemBusy then return end
			local toSend = {}
			for _, entry in ipairs(list) do
				if not _isRedeemed(entry.code) then
					table.insert(toSend, entry)
				end
			end
			if #toSend == 0 then
				statusLbl.Text = label .. ": already redeemed"
				return
			end
			_redeemBusy = true
			task.spawn(function()
				local sentCnt = 0
				for idx, entry in ipairs(toSend) do
					if btnObj and btnObj.Instance then
						btnObj.Instance.Text = string.format("%s %d/%d...", label, idx, #toSend)
					end
					if _fireCode(entry.code) then
						sentCnt += 1
					else
						break
					end
					task.wait(0.6)
				end
				_redeemBusy = false
				_refreshCodeUI()
				if t6 and t6.log then pcall(t6.log, string.format("Promo Codes (%s): sent %d/%d", label, sentCnt, #toSend)) end
			end)
		end
		nbBtn = v3817("Redeem Non-Boost", codesBox, function()
			_redeemGroup(nonBoostCodes, nbBtn, "Non-Boost")
		end)
		if nbBtn and nbBtn.Instance then
			nbBtn.Instance.Size = UDim2.new(1, -4, 0, 24)
		end
		local codeScroll = instanceNew("ScrollingFrame")
		codeScroll.Size = UDim2.new(1, -4, 0, 220)
		codeScroll.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		codeScroll.BackgroundTransparency = 0
		codeScroll.BorderSizePixel = 0
		codeScroll.ScrollBarThickness = 3
		codeScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		codeScroll.CanvasSize = UDim2.new()
		codeScroll.Parent = codesBox.Box
		local csc = instanceNew("UICorner") csc.CornerRadius = UDim.new(0, 4) csc.Parent = codeScroll
		local css = instanceNew("UIStroke") css.ApplyStrokeMode = Enum.ApplyStrokeMode.Border css.Color = Color3.fromRGB(65, 67, 71) css.Transparency = 0.45 css.Thickness = 1 css.Parent = codeScroll
		local csp = instanceNew("UIPadding") csp.PaddingTop = UDim.new(0, 4) csp.PaddingBottom = UDim.new(0, 4) csp.PaddingLeft = UDim.new(0, 4) csp.PaddingRight = UDim.new(0, 4) csp.Parent = codeScroll
		local csl = instanceNew("UIListLayout") csl.Padding = UDim.new(0, 3) csl.SortOrder = Enum.SortOrder.LayoutOrder csl.Parent = codeScroll
		local _rowOrder = 0
		local function _addCodeSection(titleText, list, isBoost)
			_rowOrder += 10
			local hdrOrder = _rowOrder
			local hdr = instanceNew("TextLabel")
			hdr.LayoutOrder = hdrOrder
			hdr.Size = UDim2.new(1, 0, 0, 15)
			hdr.BackgroundTransparency = 1
			hdr.Font = Enum.Font.GothamBold
			hdr.TextSize = 9.5
			hdr.TextXAlignment = Enum.TextXAlignment.Left
			hdr.TextColor3 = isBoost and Color3.fromRGB(158, 206, 255) or Color3.fromRGB(200, 200, 200)
			hdr.Text = "  " .. titleText
			hdr.Parent = codeScroll
			local localIdx = 0
			for _, entry in ipairs(list) do
				localIdx += 1
				local baseOrder = hdrOrder + localIdx
				local card = instanceNew("Frame")
				card.LayoutOrder = baseOrder
				card.Size = UDim2.new(1, 0, 0, 38)
				card.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
				card.BorderSizePixel = 0
				card.Parent = codeScroll
				local cc = instanceNew("UICorner") cc.CornerRadius = UDim.new(0, 4) cc.Parent = card
				local cs = instanceNew("UIStroke") cs.Thickness = 1 cs.Transparency = 0.45 cs.Color = Color3.fromRGB(65, 67, 71) cs.Parent = card

				local title = instanceNew("TextLabel")
				title.BackgroundTransparency = 1
				title.Position = UDim2.fromOffset(6, 2)
				title.Size = UDim2.new(1, -56, 0, 14)
				title.Font = Enum.Font.GothamBold
				title.TextSize = 10
				title.TextXAlignment = Enum.TextXAlignment.Left
				title.TextTruncate = Enum.TextTruncate.AtEnd
				title.TextColor3 = Color3.fromRGB(237, 237, 237)
				title.Text = entry.code .. (entry.group and "  [G]" or "")
				title.Parent = card

				local itemsRow = instanceNew("Frame")
				itemsRow.BackgroundTransparency = 1
				itemsRow.Position = UDim2.fromOffset(6, 18)
				itemsRow.Size = UDim2.new(1, -54, 0, 17)
				itemsRow.Parent = card
				local irLay = instanceNew("UIListLayout")
				irLay.FillDirection = Enum.FillDirection.Horizontal
				irLay.Padding = UDim.new(0, 3)
				irLay.VerticalAlignment = Enum.VerticalAlignment.Center
				irLay.Parent = itemsRow
				for _, it in ipairs(entry.items or {}) do
					local pill = instanceNew("Frame")
					pill.AutomaticSize = Enum.AutomaticSize.X
					pill.Size = UDim2.fromOffset(0, 16)
					pill.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
					pill.BorderSizePixel = 0
					pill.Parent = itemsRow
					local pc = instanceNew("UICorner") pc.CornerRadius = UDim.new(0, 4) pc.Parent = pill
					local pp = instanceNew("UIPadding") pp.PaddingLeft = UDim.new(0, 3) pp.PaddingRight = UDim.new(0, 4) pp.Parent = pill
					local pl = instanceNew("UIListLayout") pl.FillDirection = Enum.FillDirection.Horizontal pl.Padding = UDim.new(0, 2) pl.VerticalAlignment = Enum.VerticalAlignment.Center pl.Parent = pill
					if it.icon and it.icon ~= "" then
						local im = instanceNew("ImageLabel")
						im.BackgroundTransparency = 1
						im.ScaleType = Enum.ScaleType.Fit
						im.Size = UDim2.fromOffset(12, 12)
						im.Image = it.icon
						im.Parent = pill
					end
					local tx = instanceNew("TextLabel")
					tx.BackgroundTransparency = 1
					tx.AutomaticSize = Enum.AutomaticSize.X
					tx.Size = UDim2.fromOffset(0, 14)
					tx.Font = Enum.Font.GothamBold
					tx.TextSize = 8.5
					tx.TextColor3 = it.dur and Color3.fromRGB(162, 218, 255) or Color3.fromRGB(224, 224, 224)
					tx.Text = tostring(it.txt or "")
					tx.Parent = pill
				end

				local useBtn = instanceNew("TextButton")
				useBtn.AutoButtonColor = true
				useBtn.AnchorPoint = Vector2.new(1, 0.5)
				useBtn.Position = UDim2.new(1, -5, 0.5, 0)
				useBtn.Size = UDim2.fromOffset(40, 24)
				useBtn.BorderSizePixel = 0
				useBtn.Font = Enum.Font.GothamBold
				useBtn.TextSize = 10
				useBtn.Text = "Use"
				useBtn.Parent = card
				local ubc = instanceNew("UICorner") ubc.CornerRadius = UDim.new(0, 4) ubc.Parent = useBtn
				local cCode = entry.code
				useBtn.MouseButton1Click:Connect(function()
					if _redeemBusy or _isRedeemed(cCode) then return end
					if _fireCode(cCode) then
						statusLbl.Text = "Sent code: " .. cCode
					end
					_refreshCodeUI()
				end)
				_codeRowRefs[cCode] = {card = card, title = title, useBtn = useBtn, baseOrder = baseOrder, isGroup = entry.group == true}
			end
			_rowOrder += 600
		end
		_addCodeSection("NON-BOOST CODES", nonBoostCodes, false)
		_addCodeSection("FIELD BOOST CODES", fieldBoostCodes, true)
		t5.ToggleFolder(codesBox, true)
		task.defer(function()
			_refreshCodeUI()
			if t5.RefreshFolder then
				pcall(t5.RefreshFolder, trBox)
				pcall(t5.RefreshFolder, codesBox)
			end
		end)
	end)()
