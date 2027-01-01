-- [AtlasV2 Module] 05_ui/16_menu_rebuild.luau
-- Domain: ui | Complete unified Atlas v1.3.0 menu rebuild pass + Runtime Health card
	do
		pcall(function()
			-- Official Atlas v1.3.0 palette (from atas3.luau module a.V)
			local T = (AtlasV2 and AtlasV2.Theme) or {
				bgShell     = Color3.fromRGB(21, 22, 23),   -- BackgroundColor
				bgModal     = Color3.fromRGB(27, 27, 29),   -- ModalBackgroundColor
				bgSidebar   = Color3.fromRGB(30, 30, 30),   -- TabsBackColor
				bgModalBar  = Color3.fromRGB(33, 33, 33),   -- ModalTabsBackColor
				bgCard      = Color3.fromRGB(42, 42, 42),   -- FolderColor
				bgCardHdr   = Color3.fromRGB(33, 33, 33),   -- ModalTabsBackColor
				bgControl   = Color3.fromRGB(52, 53, 56),   -- ObjectColor
				bgHover     = Color3.fromRGB(65, 67, 71),   -- ObjectLightColor
				border      = Color3.fromRGB(65, 67, 71),   -- ObjectLightColor
				borderSoft  = Color3.fromRGB(52, 53, 56),   -- ObjectColor
				textPrimary = Color3.fromRGB(237, 237, 237),
				textMuted   = Color3.fromRGB(200, 200, 200),
				textDim     = Color3.fromRGB(165, 165, 165),
				accent      = Color3.fromRGB(41, 74, 122),  -- MainColor
				success     = Color3.fromRGB(94, 196, 139),
				warning     = Color3.fromRGB(240, 177, 79),
				danger      = Color3.fromRGB(234, 107, 112),
				cornerPx    = 4,
			}

			local function _rgbKey(c)
				return math.floor(c.R * 255 + 0.5) .. "," .. math.floor(c.G * 255 + 0.5) .. "," .. math.floor(c.B * 255 + 0.5)
			end

			-- Remap ALL non-1.3 chrome colors (purple/indigo/obsidian/beige) -> exact 1.3 tokens.
			-- Semantic status/data colors (green/amber/red/bee/nectar/pollen) are intentionally untouched.
			local _bgRemap = {
				["10,13,18"] = T.bgShell,
				["13,17,24"] = T.bgSidebar,
				["15,15,22"] = T.bgShell,
				["16,18,24"] = T.bgShell,
				["17,22,31"] = T.bgCard,
				["18,18,26"] = T.bgShell,
				["19,19,27"] = T.bgShell,
				["20,20,28"] = T.bgShell,
				["20,24,34"] = T.bgModal,
				["20,26,37"] = T.bgCardHdr,
				["22,22,30"] = T.bgShell,
				["24,24,34"] = T.bgModal,
				["24,31,44"] = T.bgControl,
				["26,26,36"] = T.bgCardHdr,
				["28,28,38"] = T.bgSidebar,
				["30,30,42"] = T.bgSidebar,
				["31,40,56"] = T.bgHover,
				["34,34,48"] = T.bgCardHdr,
				["36,34,52"] = T.bgControl,
				["36,36,50"] = T.bgCard,
				["40,38,56"] = T.bgControl,
				["40,40,56"] = T.bgCard,
				["41,52,72"] = T.border,
				["44,78,124"] = T.accent,
				["48,46,66"] = T.bgControl,
				["59,130,246"] = T.accent,
				["68,64,92"] = T.border,
				["96,68,168"] = T.accent,
				["108,69,173"] = T.accent,
				["112,84,184"] = T.accent,
				["122,90,200"] = T.accent,
				["138,102,212"] = T.accent,
				["36,24,22"] = T.bgControl,
				["26,24,36"] = T.bgCard,
				["32,32,46"] = T.bgControl,
				["16,18,26"] = T.bgShell,
				["16,20,28"] = T.bgShell,
				["18,22,32"] = T.bgShell,
				["22,27,37"] = T.bgCard,
				["22,27,38"] = T.bgCard,
				["24,30,44"] = T.bgCard,
			}
			local _txtRemap = {
				["142,156,182"] = T.textDim,
				["156,154,186"] = T.textDim,
				["178,166,226"] = T.textMuted,
				["212,212,228"] = T.textMuted,
				["224,214,210"] = T.textMuted,
				["230,224,220"] = T.textMuted,
				["232,224,220"] = T.textPrimary,
				["234,234,244"] = T.textPrimary,
				["238,242,248"] = T.textPrimary,
				["244,244,252"] = T.textPrimary,
				["238,196,156"] = T.textPrimary,
			}
			local _strokeRemap = {
				["41,52,72"] = T.border,
				["49,63,88"] = T.border,
				["68,64,92"] = T.border,
				["78,74,104"] = T.border,
				["96,92,126"] = T.border,
				["98,72,62"] = T.border,
				["108,69,173"] = T.accent,
				["118,92,186"] = T.border,
				["138,102,212"] = T.accent,
			}

			local function _styleOne(inst)
				if not inst or not inst.Parent then return end
				if inst:IsA("GuiObject") then
					if inst.BackgroundTransparency < 0.99 then
						local mapped = _bgRemap[_rgbKey(inst.BackgroundColor3)]
						if mapped then
							inst.BackgroundColor3 = mapped
						end
					end
					if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
						local tm = _txtRemap[_rgbKey(inst.TextColor3)]
						if tm then
							inst.TextColor3 = tm
						end
						if inst.Font == Enum.Font.SourceSans or inst.Font == Enum.Font.Highway or inst.Font == Enum.Font.Ubuntu then
							inst.Font = Enum.Font.GothamMedium
						elseif inst.Font == Enum.Font.SourceSansBold then
							inst.Font = Enum.Font.GothamBold
						end
					end
				elseif inst:IsA("UICorner") then
					-- Normalize non-circular rounded corners to crisp Atlas 1.3 4px
					local cr = inst.CornerRadius
					if cr.Scale == 0 and cr.Offset > 4 then
						inst.CornerRadius = UDim.new(0, 4)
					end
				elseif inst:IsA("UIStroke") then
					local sm = _strokeRemap[_rgbKey(inst.Color)]
					if sm then
						inst.Color = sm
					end
					if inst.Thickness > 1.25 then
						inst.Thickness = 1
					end
				elseif inst:IsA("ScrollingFrame") then
					inst.ScrollBarImageColor3 = T.border
					inst.ScrollBarImageTransparency = 0.35
					if inst.ScrollBarThickness > 4 then
						inst.ScrollBarThickness = 3
					end
				end
			end

			-- 1. Add Atlas V2 Runtime Health card inside Debug tab (styled in exact 1.3)
			local dbgTab = t5 and t5._tabs and t5._tabs["Debug"]
			if dbgTab and (dbgTab.frame2 or dbgTab.frame1) and v3816 and v3814 and v3817 then
				local host = dbgTab.frame2 or dbgTab.frame1
				local hFolder = v3816("Atlas V2 Runtime Health", host)
				if hFolder and hFolder.Instance then
					hFolder.Instance.LayoutOrder = 1
				end
				local lVer    = v3814("Engine: Atlas V2." .. tostring((AtlasV2 and AtlasV2.VERSION) or "2.1"), hFolder)
				local lRuns   = v3814("Scheduler: -- runs | -- errors", hFolder)
				local lSlow   = v3814("Slowest task: --", hFolder)
				local lBreak  = v3814("Open breakers: 0", hFolder)
				local lBus    = v3814("TickBus: -- subs | -- ticks", hFolder)
				local lCache  = v3814("WorldCache: -- folders | -- hits", hFolder)

				v3817("Reset Circuit Breakers", hFolder, function()
					if AtlasV2 and AtlasV2.Scheduler then
						AtlasV2.Scheduler.resetBreaker()
					end
				end)
				v3817("Flush Config & Clear Cache", hFolder, function()
					if _G.AtlasFlushPreset then pcall(_G.AtlasFlushPreset) end
					if AtlasV2 and AtlasV2.WorldCache then AtlasV2.WorldCache.invalidate() end
					if _G._AtlasPruneInvalidTokens then pcall(_G._AtlasPruneInvalidTokens, os.clock(), false, true) end
				end)

				if AtlasV2 and AtlasV2.TickBus then
					AtlasV2.TickBus.every(1.5, "ui_runtime_health", function()
						if not (dbgTab.tab1 and dbgTab.tab1.Parent) then return end
						local rep = AtlasV2.Scheduler.getHealthReport()
						local up = math.floor(rep.uptimeSec)
						local hh = math.floor(up / 3600)
						local mm = math.floor((up % 3600) / 60)
						local ss = up % 60
						if lVer and lVer.Text ~= nil then
							lVer.Text = string.format("Engine: Atlas V2 %s  |  Up %02d:%02d:%02d", tostring(rep.version), hh, mm, ss)
						end
						if lRuns and lRuns.Text ~= nil then
							lRuns.Text = string.format("Scheduler: %d runs  |  %d errors", rep.totalRuns, rep.totalErrors)
						end
						if lSlow and lSlow.Text ~= nil then
							local s = rep.slowest[1]
							lSlow.Text = s and string.format("Slowest: %s (%.1f ms)", tostring(s.name), s.maxMs) or "Slowest: < 50 ms"
						end
						if lBreak and lBreak.Text ~= nil then
							local nB = #rep.openBreakers
							lBreak.Text = nB > 0 and ("Open breakers: " .. table.concat(rep.openBreakers, ", ")) or "Open breakers: 0"
						end
						if lBus and lBus.Text ~= nil and rep.tickBus then
							lBus.Text = string.format("TickBus: %d subs  |  %d ticks", rep.tickBus.subscribers, rep.tickBus.ticks)
						end
						if lCache and lCache.Text ~= nil and rep.worldCache then
							lCache.Text = string.format("WorldCache: %d folders  |  %d hits", rep.worldCache.cachedFolders, rep.worldCache.hits)
						end
					end)
				end
			end

			-- 2. Sweep entire ScreenGui (main shell + floating bars + popups + modals)
			if ScreenGui and ScreenGui.Parent then
				for _, desc in ScreenGui:GetDescendants() do
					_styleOne(desc)
				end
			elseif u32 and u32.Parent then
				u32.BackgroundColor3 = T.bgShell
				for _, desc in u32:GetDescendants() do
					_styleOne(desc)
				end
			end

			-- 3. Unify main window shell explicitly in Atlas 1.3
			if u32 and u32.Parent then
				u32.BackgroundColor3 = T.bgShell
				local winStroke = u32:FindFirstChildOfClass("UIStroke")
				if winStroke then
					winStroke.Color = T.border
					winStroke.Transparency = 0.35
					winStroke.Thickness = 1
				end
				local winCorner = u32:FindFirstChildOfClass("UICorner")
				if winCorner then
					winCorner.CornerRadius = UDim.new(0, 4)
				end
			end

			-- 4. Unify every registered tab (including off-tree inactive tabs) in exact 1.3
			local liveAcc = (t8 and t8.themeColor) or T.accent
			if t5 and t5._tabs then
				local seenTabs = {}
				for tName, tObj in t5._tabs do
					if tObj and not seenTabs[tObj] then
						seenTabs[tObj] = true
						if tObj.tab1 then
							_styleOne(tObj.tab1)
							for _, d in tObj.tab1:GetDescendants() do
								_styleOne(d)
							end
						end
						if tObj.tab2 then
							_styleOne(tObj.tab2)
							for _, d in tObj.tab2:GetDescendants() do
								_styleOne(d)
							end
						end
						if tObj.button then
							local btn = tObj.button
							local isActive = (u91 == btn)
							btn.BackgroundColor3 = liveAcc
							btn.BackgroundTransparency = isActive and 0.18 or 1
							btn.TextColor3 = isActive and T.textPrimary or T.textMuted
							local bc = btn:FindFirstChildOfClass("UICorner")
							if bc then bc.CornerRadius = UDim.new(0, 4) end
							local acc = btn:FindFirstChild("_ActiveAccent")
							if acc then
								acc.BackgroundColor3 = liveAcc
								acc.Visible = isActive
							end
							local ico = btn:FindFirstChild("ImageLabel")
							if ico then
								ico.Visible = false
								ico.Image = ""
							end
							if type(btn.Text) == "string" then
								btn.Text = "   " .. string.gsub(btn.Text, "^%s+", "")
							end
						end
					end
				end
			end

			-- 5. Unify every folder card (all tabs) in exact Atlas 1.3
			if t5 and t5._folders then
				for _, fObj in t5._folders do
					local card = fObj and fObj.Instance
					if card and card:IsA("Frame") then
						card.BackgroundColor3 = T.bgCard
						card.BackgroundTransparency = 0
						local cc = card:FindFirstChildOfClass("UICorner")
						if cc then cc.CornerRadius = UDim.new(0, 4) end
						local st = card:FindFirstChild("_CardStroke") or card:FindFirstChildOfClass("UIStroke")
						if not st then
							st = instanceNew("UIStroke")
							st.Name = "_CardStroke"
							st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							st.Parent = card
						end
						st.Color = T.border
						st.Transparency = 0.5
						st.Thickness = 1
						local hdr = card:FindFirstChildOfClass("TextButton")
						if hdr then
							hdr.BackgroundColor3 = T.bgCardHdr
							if not hdr:GetAttribute("_CompactStyled") then
								hdr.TextColor3 = T.textPrimary
							end
							local hc = hdr:FindFirstChildOfClass("UICorner")
							if hc then hc.CornerRadius = UDim.new(0, 4) end
						end
					end
				end
			end

			-- 6. Track active tab for visibility-gated refresh loops
			if AtlasV2 and AtlasV2.Store and t5 and t5._tabs then
				for tName, tObj in t5._tabs do
					if tObj and tObj.button and tObj.button == u91 then
						AtlasV2.Store.set("ui:activeTab", tName)
						break
					end
				end
			end
		end)
	end
