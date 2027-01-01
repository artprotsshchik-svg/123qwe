-- [AtlasV2 Module] 05_ui/14_tab_support.luau
-- Domain: ui | Orig Lines: 78746-78878 | Support / Alt Utilities & Follow Player
	; (function()
		local Alts, AltsR = v3815("Support", "", true)
		pcall(function()
			local at = t5._tabs["Support"]
			if at then
				t5._tabs["Alts"] = at
				if at.button then
					if t5._bottomTabTray then
						at.button.Parent = t5._bottomTabTray
					end
					at.button.LayoutOrder = 20
					at.button.Size = UDim2.new(1, 0, 0, 26)
					at.button.Text = "   Support"
					local ico = at.button:FindFirstChild("ImageLabel")
					if ico then ico.Visible = false end
				end
			end
			for _, pane in ipairs({Alts, AltsR}) do
				if pane then
					local l = pane:FindFirstChildOfClass("UIListLayout")
					if l then l.VerticalAlignment = Enum.VerticalAlignment.Top end
					local pad = pane:FindFirstChildOfClass("UIPadding") or instanceNew("UIPadding")
					pad.PaddingBottom = UDim.new(0, 10)
					pad.PaddingTop = UDim.new(0, 4)
					pad.Parent = pane
				end
			end
		end)
		local altBox = v3816("Alt Utilities", Alts)
		local altStatus = v3814("Alt utilities", altBox)
		altStatus.Size = UDim2.new(1, - 4, 0, 18)
		v3817("Copy Current Field", altBox, function()
			local f = tostring(u65 or "")
			if f ~= "" and setclipboard then
				pcall(setclipboard, f)
				altStatus.Text = "Copied field: " .. f
			else
				altStatus.Text = "No active field"
			end
		end)
		v3817("Sync Stop Everything", altBox, function()
			if t8.home and t8.home.stop_everything then
				t5.ToggleSwitch(t8.home.stop_everything, true)
				altStatus.Text = "Stopped all tasks"
			end
		end)
		t5.ToggleFolder(altBox, true)
		local afAlt = t12.autofarm
		local farmRefs = t8.farming or {}
		local altComboBox = v3816("Combo Coconuts (Alt)", Alts)
		local altComboToggle, altComboAmt
		altComboToggle = v3818("Farm Combo Coconuts", altComboBox, function(on)
			if not on then
				t1.tasks.combococonut = nil
			end
			if farmRefs.combococonuts and not t8._syncingCombo then
				t8._syncingCombo = true
				pcall(t5.ToggleSwitch, farmRefs.combococonuts, on, true)
				t8._syncingCombo = false
			end
		end, afAlt, "combococonuts")
		farmRefs.combofield = v3818("Change Field (Alt)", altComboBox, nil, afAlt, "combofield", {
			Icon = "rbxassetid://10709812485"
		})
		altComboAmt = v3821("Maximum Combo Amount", altComboBox, function(val)
			if farmRefs.comboamount and not t8._syncingCombo then
				t8._syncingCombo = true
				pcall(t5.SetSlider, farmRefs.comboamount, val, true)
				t8._syncingCombo = false
			end
		end, 1, 100, afAlt, "comboamount", {
			Left = true
		})
		v3814("Set this to 100 to always farm", altComboBox)
		t8._syncAltCombo = function(kind, val)
			if kind == "on" and altComboToggle then
				t5.ToggleSwitch(altComboToggle, val, true)
			elseif kind == "amt" and altComboAmt then
				t5.SetSlider(altComboAmt, val, true)
			end
		end
		t5.ToggleFolder(altComboBox, true)
		local miscAlt = t12.misc
		local followPlayer = v3816("Follow Player", Alts, AltsR)
		v3814("Won't work if hide other players is ON", followPlayer)
		farmRefs.follow = v3820("Follow Player", followPlayer, "Players", nil, function(p721)
			t2.followfield = nil
			t2.following = nil
			t2.followed = nil
			t1.tasks.follow = p721 and p721 ~= "None" and true or nil
			if u37 then
				local v4564 = p721 and p721 ~= "None" and Players:FindFirstChild(p721)
				local json = HttpService:JSONEncode({
					type = "follow",
					data = p721 and p721 ~= "None" and v4564 and v4564.UserId or nil
				})
				u37:Send(json)
			end
		end, miscAlt, "follow", {
			Start = "None"
		})
		local function _resetFollow()
			t2.followfield = nil
			t1:Cancel("follow", miscAlt.follow, t1.task1, "cancelled")
		end
		farmRefs.followfieldsbl = v3820("Allowed Fields", followPlayer, t13, true, _resetFollow, miscAlt, "followfieldsbl", {
			Field = true,
			Multiple = true,
			Blacklist = true
		})
		farmRefs.sprinkleronly = v3818("Place Sprinkler Only", followPlayer, _resetFollow, miscAlt, "sprinkleronly")
		t5.ToggleFolder(followPlayer, true)
		pcall(function()
			local gsFolder = t8._guidingStarFolder
			if gsFolder and gsFolder.Instance then
				gsFolder.Instance.Parent = AltsR or Alts
				if t5._folders then
					t5._folders["Support::Guiding Star Settings"] = gsFolder
					t5._folders["Farming::Guiding Star Settings"] = nil
				end
				t5.ToggleFolder(gsFolder, true)
				if t5.RefreshFolder then pcall(t5.RefreshFolder, gsFolder) end
			end
		end)
		task.defer(function()
			if t5.RefreshFolder then
				pcall(t5.RefreshFolder, altBox)
				pcall(t5.RefreshFolder, altComboBox)
				pcall(t5.RefreshFolder, followPlayer)
			end
		end)
	end)()
end
