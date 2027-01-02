-- [AtlasV2 Module] 05_ui/12_tab_config.luau
-- Domain: ui | Orig Lines: 75208-78146 | Config, Movement, Settings, Themes, Top Bar & Smart Search
do
	local config = {}
	t8.config = config
	Config, v4886 = v3815("Config", "rbxassetid://10734950309", true)
	pcall(function()
		local cTab = t5._tabs and t5._tabs["Config"]
		if cTab and cTab.button then
			cTab.button.Text = "   Customize"
		end
	end)
	local vars = t12.vars
	local Movement = v3816("Movement", Config)
	vars.movement = "Walk"
	UserSettings().GameSettings.TouchCameraMovementMode = Enum.TouchCameraMovementMode.Classic
	do
		local v4891 = workspace.Gates:FindFirstChild("15 Bee Gate")
		if v4891 then
			v4891.Frame.CanCollide = false
		end
	end
	config.cannon = v3818("Use Red Cannon", Movement, function(p782)
		local _m = _G.AtlasMove13
		if _m and _m.SetCannon then
			_m.SetCannon(p782 == true)
		end
	end, vars, "cannon")
	config.jumpshortcuts = v3818("Use Jump Shortcuts", Movement, function(p783)
		local _m = _G.AtlasMove13
		if _m and _m.SetJumpShortcuts then
			_m.SetJumpShortcuts(p783 == true)
		end
		if p783 then
			local effJP = 0
			pcall(function()
				if Humanoid then
					if Humanoid.UseJumpPower ~= false then
						effJP = tonumber(Humanoid.JumpPower) or 0
					else
						local g = tonumber(workspace.Gravity) or 196.2
						local jh = tonumber(Humanoid.JumpHeight) or 0
						effJP = math.sqrt(math.max(0, 2 * g * jh))
					end
				end
			end)
			if effJP > 0 and effJP < 75 then
				u43("Jump Shortcuts", "Enabled (low JumpPower: " .. math.floor(effJP) .. ", tall ledges need 75+)")
			end
		end
	end, vars, "jumpshortcuts")
	if vars.gliderspeed == nil then
		vars.gliderspeed = true
	end
	config.gliderspeed = v3818("Use Glider For Speed", Movement, nil, vars, "gliderspeed", {
		Tooltip = "Deploys Glider as a speed supplement on long\nor downhill walking segments (if Glider is equipped)\nand closes it cleanly before turning/arriving."
	})
	if vars.antislip == nil then
		vars.antislip = true
	end
	config.antislip = v3818("Anti-Slide (Bear Morph Feel)", Movement, function(on)
		if _G._AtlasSyncAntiSlip then
			_G._AtlasSyncAntiSlip(on == true)
		end
	end, vars, "antislip", {
		Tooltip = "Removes ground sliding and lateral drift on stops\nand sharp turns for crisp Bear Morph-like control.\nLeaves jumping, gliding, cannons, and knockback untouched."
	})
	if vars.gliderCancelEnabled == nil then vars.gliderCancelEnabled = true end
	if vars.gliderCancelMode == nil then vars.gliderCancelMode = "Seconds" end
	if vars.gliderCancelStuds == nil then vars.gliderCancelStuds = 2 end
	if vars.gliderCancelSeconds == nil then vars.gliderCancelSeconds = 0 end
	if vars.gliderOpenOffset == nil then vars.gliderOpenOffset = 0 end
	config.gliderCancelEnabled = v3818("Glider Early Cancel", Movement, nil, vars, "gliderCancelEnabled", {
		Tooltip = "Cancels glider relative to touchdown based on distance (studs), remaining time (seconds, supports negative to hold longer), or both."
	})
	config.gliderCancelMode = v3820("Cancel Mode", Movement, {"Studs", "Seconds", "Both"}, nil, nil, vars, "gliderCancelMode", {Full = true})
	config.gliderCancelStuds = v3821("Cancel Distance (studs)", Movement, nil, 0, 20, vars, "gliderCancelStuds", {
		Left = true,
		Res = 0.1,
		Format = function(v) return string.format("%.1f", v) end
	})
	config.gliderCancelSeconds = v3821("Cancel Offset (s) [Test]", Movement, nil, -1.5, 1.5, vars, "gliderCancelSeconds", {
		Left = true,
		Res = 0.01,
		ZeroCenter = true,
		Format = function(v) return string.format("%+.2fs", v) end
	})
	config.gliderOpenOffset = v3821("Open Offset (s) [Test]", Movement, nil, -0.5, 0.5, vars, "gliderOpenOffset", {
		Left = true,
		Res = 0.01,
		ZeroCenter = true,
		Format = function(v) return string.format("%+.2fs", v) end
	})
	if vars.lootOnWay == nil then
		vars.lootOnWay = true
	end
	config.lootOnWay = v3818("Loot Tokens On The Way", Movement, nil, vars, "lootOnWay", {
		Tooltip = "While traveling (planters, toys, quests, fields),\nroutes through nearby Snowflakes and Special/Must/Prefer\nloot tokens before continuing the task."
	})
	t5.ToggleFolder(Movement, true)
	local Settings = v3816("Settings", Config, v4886)
	local u4918 = u62
	local now2
	config.settingsfolder = Settings
	local selectedConfig = v3820("Selected Config", Settings, nil, nil, function(p787)
		u4918 = p787
	end)
	config.config = selectedConfig
	local _cfgSizeLbl = v3814("Compact Config: ?", Settings)
	local function _refreshCfgSizeLabel()
		if _cfgSizeLbl and _cfgSizeLbl.Parent and _G._AtlasGetConfigSizeInfo then
			local b, kb = _G._AtlasGetConfigSizeInfo()
			_cfgSizeLbl.Text = string.format("Compact Config: %.1f KB (%d B)", kb or 0, b or 0)
		end
	end
	_G._AtlasRefreshCfgSize = _refreshCfgSizeLabel
	_refreshCfgSizeLabel()
	v3819("Autoload For Username", Settings, function(p788)
		if p788 == "" then
			u43("Config", "Invalid username")
		else
			writefile("atlas1-" .. p788 .. ".json", u4918 .. ".json")
			u43("Config", "Set autoload for " .. p788 .. " to " .. u4918)
		end
	end, nil, nil, {
		Clear = true,
		Size = 200
	})
	v3819("Rename Config", Settings, function(p789)
		if p789 == "" or string.lower(p789) == "default" then
			u43("Config", "Invalid config name")
		elseif string.len(p789) > 50 then
			u43("Config", "Config name too long")
		elseif isfile("atlas1/" .. u4918 .. ".json") then
			if _G.AtlasFlushPreset then _G.AtlasFlushPreset() end
			t5.ToggleDropdown(selectedConfig, Settings, false)
			t5.RemoveDropdownItem(selectedConfig, u4918)
			t5.AddDropdownItem(selectedConfig, Settings, p789)
			writefile("atlas1/" .. p789 .. ".json", readfile("atlas1/" .. u4918 .. ".json"))
			delfile("atlas1/" .. u4918 .. ".json")
			if isfile("atlas1/" .. u4918 .. ".json.bak") then
				pcall(writefile, "atlas1/" .. p789 .. ".json.bak", readfile("atlas1/" .. u4918 .. ".json.bak"))
				pcall(delfile, "atlas1/" .. u4918 .. ".json.bak")
			end
			if u62 == u4918 then
				u62 = p789
				writefile("atlas1-" .. LocalPlayer.Name .. ".json", p789 .. ".json")
			end
			u4918 = p789
			t5.SetDropdown(selectedConfig, p789)
			u43("Config", "Renamed config to " .. p789)
		else
			u43("Config", "Config not found")
		end
	end, nil, nil, {
		Clear = true,
		Size = 200
	})
	v3817("Export Config To Clipboard", Settings, function()
		if isfile("atlas1/" .. u4918 .. ".json") then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, readfile("atlas1/" .. u4918 .. ".json"))
			if ok and type(result) == "table" then
				if _G._AtlasExpandConfig then
					result = _G._AtlasExpandConfig(result)
				end
				result.webhook = nil
				result.detected = nil
				if _G._AtlasStripExcludedConfig then
					_G._AtlasStripExcludedConfig(result)
				elseif type(result.toys) == "table" then
					result.toys.stickers1 = nil
					result.toys.stickers2 = nil
					result.toys.smartStackerList = nil
				end
				if _G._AtlasCompactConfig then
					result = _G._AtlasCompactConfig(result)
				end
				setclipboard(HttpService:JSONEncode(result))
				u43("Config", "Exported config " .. u4918 .. " to clipboard")
			else
				u43("Config Error", type_(result) == "string" and result or "Failed to load config")
			end
		else
			u43("Config", "Config not found")
		end
	end)
	v3817("Delete Config", Settings, function()
		if not isfile("atlas1/" .. u4918 .. ".json") then
			u43("Config", "Config not found")
		elseif u62 == u4918 then
			u43("Config", "Cannot delete currently loaded config")
		elseif now2 and not (os.clock()- now2 > 5) then
			t5.ToggleDropdown(selectedConfig, Settings, false)
			t5.RemoveDropdownItem(selectedConfig, u4918)
			delfile("atlas1/" .. u4918 .. ".json")
			if isfile("atlas1/" .. u4918 .. ".json.bak") then
				pcall(delfile, "atlas1/" .. u4918 .. ".json.bak")
			end
			u43("Config", "Deleted config " .. u4918)
			t5.SetDropdown(selectedConfig, u62)
		else
			now2 = os.clock()
			u43("Config Warning", "Are you sure you want to delete\nconfig " .. u4918 .. "?")
		end
	end)
	local function _sanitizeCfgName(raw)
		if type(raw) ~= "string" then return nil, "Invalid config name" end
		local s = string.gsub(raw, "^%s*(.-)%s*$", "%1")
		s = string.gsub(s, "[\\/:*?\"<>|]", "")
		s = string.gsub(s, "%.json$", "")
		s = string.gsub(s, "^%s*(.-)%s*$", "%1")
		if s == "" then return nil, "Enter a config name" end
		local low = string.lower(s)
		if low == "default" or low == "blue_default" then
			return nil, "Reserved config name"
		end
		if string.len(s) > 50 then
			return nil, "Config name too long"
		end
		return s, nil
	end
	local function _listConfigNames()
		local seen = {}
		local out = {}
		if type(listfiles) == "function" then
			local okL, files = pcall(listfiles, "atlas1")
			if okL and type(files) == "table" then
				for _, fp in ipairs(files) do
					local norm = string.gsub(tostring(fp), "\\", "/")
					local base = string.gsub(norm, "^.*/", "")
					local low = string.lower(base)
					if string.find(low, "%.json$") and low ~= "default.json" and low ~= "blue_default.json" and not string.find(low, "%.bak$") then
						local nm = string.gsub(base, "%.json$", "")
						if nm ~= "" and not seen[nm] then
							seen[nm] = true
							table.insert(out, nm)
						end
					end
				end
			end
		end
		if u62 and u62 ~= "" and not seen[u62] then
			seen[u62] = true
			table.insert(out, u62)
		end
		table.sort(out, function(a, b)
			return string.lower(a) < string.lower(b)
		end)
		return out
	end
	local function _syncConfigDropdown(activeName)
		pcall(function()
			if not (selectedConfig and t5.RemoveAllDropdownItems and t5.AddDropdownItem) then return end
			t5.RemoveAllDropdownItems(selectedConfig)
			for _, nm in ipairs(_listConfigNames()) do
				t5.AddDropdownItem(selectedConfig, Settings, nm)
			end
			if activeName and activeName ~= "" then
				t5.SetDropdown(selectedConfig, activeName)
			end
		end)
	end
	local function _fastSaveConfig(rawNewName, silent)
		if not t12 then return false, "Settings not ready" end
		local target = u62
		local switched = false
		if rawNewName ~= nil and string.gsub(tostring(rawNewName), "^%s*(.-)%s*$", "%1") ~= "" then
			local clean, err = _sanitizeCfgName(rawNewName)
			if not clean then
				if not silent then u43("Fast Save", err or "Invalid config name") end
				return false, err
			end
			target = clean
			switched = (target ~= u62)
		end
		if not target or target == "" then
			target = "Preset 1"
		end
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("atlas1") then
				makefolder("atlas1")
			end
		end)
		local okEnc, encoded
		if _G._AtlasEncodeConfig then
			okEnc, encoded = _G._AtlasEncodeConfig()
		else
			okEnc, encoded = pcall(function()
				return HttpService:JSONEncode(t12)
			end)
		end
		if not okEnc or type(encoded) ~= "string" or #encoded < 2 then
			warn("Atlas fast save encode failed: " .. tostring(encoded))
			if not silent then u43("Fast Save", "Failed to encode config") end
			return false, "Encode failed"
		end
		local path = "atlas1/" .. target .. ".json"
		local okW, errW
		if _G._AtlasAtomicWriteConfig then
			okW, errW = _G._AtlasAtomicWriteConfig(path, encoded, true)
		else
			pcall(function()
				if isfile and isfile(path) then
					local old = readfile(path)
					if type(old) == "string" and #old > 10 then
						local okOld, decOld = pcall(HttpService.JSONDecode, HttpService, old)
						if okOld and type(decOld) == "table" then
							writefile(path .. ".bak", old)
						end
					end
				end
			end)
			okW, errW = pcall(writefile, path, encoded)
		end
		if not okW then
			if not silent then u43("Save", "Write failed: " .. tostring(errW)) end
			return false, tostring(errW)
		end
		u62 = target
		u4918 = target
		pcall(writefile, "atlas1-" .. LocalPlayer.Name .. ".json", target .. ".json")
		if _G._AtlasMarkConfigSaved then
			_G._AtlasMarkConfigSaved(encoded)
		end
		if switched then
			_syncConfigDropdown(target)
		end
		if _G._AtlasOnConfigSavedUI then
			pcall(_G._AtlasOnConfigSavedUI, target, os.date("%H:%M:%S"))
		end
		_refreshCfgSizeLabel()
		if not silent then
			local kb = 0
			if _G._AtlasGetConfigSizeInfo then
				local _, kVal = _G._AtlasGetConfigSizeInfo()
				kb = tonumber(kVal) or 0
			end
			u43("Save", string.format("%s%s (%s, %.1f KB)", switched and "Saved as: " or "Saved: ", target, os.date("%H:%M:%S"), kb))
		end
		return true, target
	end
	local function _fastApplyConfig(targetName, allowReload, silent)
		local nm = type(targetName) == "string" and string.gsub(targetName, "^%s*(.-)%s*$", "%1") or ""
		nm = string.gsub(nm, "%.json$", "")
		if nm == "" then
			if not silent then u43("Config", "Config not found") end
			return false, "Not found"
		end
		local path = "atlas1/" .. nm .. ".json"
		local bakPath = path .. ".bak"
		local hasMain = (isfile and isfile(path))
		local hasBak = (isfile and isfile(bakPath))
		if not hasMain and not hasBak then
			if not silent then u43("Config", "Config not found: " .. nm) end
			return false, "Not found"
		end
		if not allowReload and u62 == nm then
			if not silent then u43("Config", "Config " .. nm .. " is already loaded") end
			return false, "Already loaded"
		end
		local wasReload = (u62 == nm)
		-- Only flush dirty state when switching to a DIFFERENT config so reloading reads true disk contents
		if not wasReload and _G.AtlasFlushPreset then
			pcall(_G.AtlasFlushPreset)
		end
		local defOk, defTbl = false, nil
		if isfile and isfile("atlas1/default.json") then
			local okRd, rawDef = pcall(readfile, "atlas1/default.json")
			if okRd and type(rawDef) == "string" then
				rawDef = string.gsub(rawDef, "^\239\187\191", "")
				defOk, defTbl = pcall(HttpService.JSONDecode, HttpService, rawDef)
			end
		end
		local loadedTbl, loadedRaw, decodeErr, usedBak = nil, nil, nil, false
		local candidates = {}
		if hasMain then table.insert(candidates, {path, false}) end
		if hasBak then table.insert(candidates, {bakPath, true}) end
		for _, pair in ipairs(candidates) do
			local okR, rawC = pcall(readfile, pair[1])
			if okR and type(rawC) == "string" then
				local cleanRaw = string.gsub(rawC, "^\239\187\191", "")
				cleanRaw = string.gsub(cleanRaw, "^%s*(.-)%s*$", "%1")
				if #cleanRaw >= 2 then
					local okD, dec = pcall(HttpService.JSONDecode, HttpService, cleanRaw)
					if okD and type(dec) == "table" then
						loadedTbl = dec
						loadedRaw = cleanRaw
						usedBak = pair[2]
						if usedBak then
							pcall(writefile, path, cleanRaw)
						end
						break
					else
						decodeErr = dec
					end
				end
			else
				decodeErr = rawC
			end
		end
		if type(loadedTbl) ~= "table" then
			if not silent then
				u43("Config Error", type_(decodeErr) == "string" and decodeErr or "Failed to decode config")
			end
			return false, tostring(decodeErr)
		end
		t18._suppressPresetSave = true
		if _G._AtlasResetToDefaults then
			_G._AtlasResetToDefaults()
		elseif defOk and type(defTbl) == "table" then
			v63(defTbl)
		end
		v63(loadedTbl)
		u62 = nm
		u4918 = nm
		pcall(writefile, "atlas1-" .. LocalPlayer.Name .. ".json", nm .. ".json")
		local ok3, err3 = pcall(u33, t8)
		if t12 and t12.autofarm and type(t12.autofarm.field1) == "string" and t13 and t13[t12.autofarm.field1] and v123 then
			pcall(v123, t12.autofarm.field1, true)
		end
		task.defer(function()
			t18._suppressPresetSave = false
		end)
		if _G._AtlasMarkConfigSaved then
			local okRe, encNow = false, nil
			if _G._AtlasEncodeConfig then
				okRe, encNow = _G._AtlasEncodeConfig()
			end
			_G._AtlasMarkConfigSaved((okRe and type(encNow) == "string") and encNow or loadedRaw)
		end
		_refreshCfgSizeLabel()
		if not ok3 then
			if not silent then
				u43("Config Error", type_(err3) == "string" and err3 or "Failed to apply config")
			end
			return false, tostring(err3)
		end
		if not silent then
			local msg = wasReload and ("Reloaded config: " .. nm) or ("Applied config: " .. nm)
			if usedBak then msg = msg .. " (backup)" end
			u43("Config", msg)
		end
		return true, nm
	end
	_G.AtlasConfigApi = {
		sanitizeName = _sanitizeCfgName,
		getActiveName = function() return u62 end,
		listConfigs = _listConfigNames,
		fastSave = _fastSaveConfig,
		fastApply = _fastApplyConfig,
		syncDropdown = _syncConfigDropdown,
	}
	local cfgStatusLbl = v3814("Active: " .. tostring(u62 or "Preset 1") .. "  •  Ready", Settings, true)
	cfgStatusLbl.TextColor3 = Color3.fromRGB(165, 165, 165)
	_G._AtlasOnConfigSavedUI = function(name, ts)
		if cfgStatusLbl and cfgStatusLbl.Parent then
			cfgStatusLbl.Text = string.format("Active: %s  •  Saved %s", tostring(name or u62), tostring(ts or os.date("%H:%M:%S")))
			cfgStatusLbl.TextColor3 = Color3.fromRGB(94, 196, 139)
		end
	end
	v3817("Save Config", Settings, function()
		_fastSaveConfig(nil, false)
	end)
	v3819("Save As Config", Settings, function(newNm)
		if newNm == "" then return end
		_fastSaveConfig(newNm, false)
	end, nil, nil, {
		Clear = true,
		Size = 200
	})
	v3817("Load Config", Settings, function()
		local okL = _fastApplyConfig(u4918, true, false)
		if okL and cfgStatusLbl and cfgStatusLbl.Parent then
			cfgStatusLbl.Text = string.format("Active: %s  •  Loaded %s", tostring(u62), os.date("%H:%M:%S"))
			cfgStatusLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
		end
	end)
	v3813(Settings, 10)
	v3820("Create Config", Settings, {
		"Default",
		"Blue",
		"Red"
	}, nil, function(p790)
		local s18 = "Preset 1.json"
		while isfile("atlas1/" .. s18) do
			s18 = string.gsub(s18, "%d+", function(p791)
				return tostring((tonumber(p791) or 0) + 1)
			end)
		end
		if p790 == "Default" then
			writefile("atlas1/" .. s18, readfile("atlas1/default.json"))
		else
			if p790 == "Blue" then
				if isfile("atlas1/blue_default.json") then
					writefile("atlas1/" .. s18, readfile("atlas1/blue_default.json"))
				else
					u43("Config", "Blue config is currently unavailable")
					return
				end
			elseif p790 == "Red" then
				u43("Config", "Red config is currently unavailable")
				return
			end
		end
		t5.AddDropdownItem(selectedConfig, Settings, string.gsub(s18, ".json", ""))
		u43("Config", "Created config " .. string.gsub(s18, ".json", ""))
	end, nil, nil, {
		Clear = true
	})
	v3819("Import Config", Settings, function(p792)
		if p792 ~= "" and string.find(p792, "{", 1, true) and string.find(p792, "}", 1, true) then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, p792)
			if not ok then
				warn(result)
				u43("Config Error", "Failed to import config")
				return
			end
			local s19 = "Preset 1.json"
			while isfile("atlas1/" .. s19) do
				s19 = string.gsub(s19, "%d+", function(p793)
					return tostring((tonumber(p793) or 0) + 1)
				end)
			end
			if _G._AtlasExpandConfig then
				result = _G._AtlasExpandConfig(result)
			end
			result.webhook = nil
			result.detected = nil
			if _G._AtlasStripExcludedConfig then
				_G._AtlasStripExcludedConfig(result)
			elseif type(result.toys) == "table" then
				result.toys.stickers1 = nil
				result.toys.stickers2 = nil
				result.toys.smartStackerList = nil
			end
			if _G._AtlasCompactConfig then
				result = _G._AtlasCompactConfig(result)
			end
			writefile("atlas1/" .. s19, HttpService:JSONEncode(result))
			t5.AddDropdownItem(selectedConfig, Settings, string.gsub(s19, ".json", ""))
			u43("Config", "Imported config as " .. string.gsub(s19, ".json", ""))
		else
			u43("Config", "Invalid config data")
		end
	end, nil, nil, {
		Clear = true,
		Size = 200
	})
	if v98 then
		t5.ToggleFolder(Settings, true)
	end
	local userInterface = v3816("User Interface", Config)
	config.title = v3819("Window Title", userInterface, function(p794)
		u32.Bar.TextLabel.Text = p794
	end, vars, "title", {
		Size = 200
	})
	local color36 = Color3.fromRGB(41, 74, 122)
	local color37 = color36
	local u4937
	config.background = v3819("Window Background", userInterface, function(p795)
		if string.find(p795, "http", 1, true) then
			local failedToDownloadImage = v49({
				Method = "GET",
				Url = p795
			}, "Failed to download image:")
			if failedToDownloadImage then
				writefile("temp.png", failedToDownloadImage)
				p795 = "temp.png"
			else
				p795 = ""
			end
		end
		if string.find(p795, ".", 1, true) and isfile(p795) then
			p795 = getcustomasset(p795)
		end
		u32.Image = p795
		u32.Frame.BackgroundTransparency = p795 == "" and 1 or 0.5
		u4937 = p795 ~= ""
		for k, v in t7 do
			if string.find(k, "Tab", 1, true) then
				for _, child in pairs(v.Frame:GetChildren()) do
					if child.Name == "Frame" then
						child.BackgroundTransparency = p795 == "" and 1 or 0.4
					end
				end
			end
		end
		for _, v in ipairs(t8.uicolor) do
			if v[1] and v[3] then
				pcall(function()
					v[1].BackgroundColor3 = u4937 and color37 or v[2]
				end)
			end
		end
		if config.autocontrast and config.color then
			pcall(config.color, color37)
		end
	end, vars, "background", {
		Size = 200
	})
	config.scale = v3819("Window Scale", userInterface, function(p796)
		p796 = tonumber(p796) or 1
		local UIScale = u32:FindFirstChild("UIScale")
		if not UIScale then
			UIScale = instanceNew("UIScale")
			UIScale.Parent = u32
		end
		local UIScale2 = t6.main:FindFirstChild("UIScale")
		if not UIScale2 then
			UIScale2 = instanceNew("UIScale")
			UIScale2.Parent = t6.main
		end
		if p796 > 2 then
			p796 = 2
		elseif p796 < 0.8 then
			p796 = 0.8
		end
		UIScale.Scale = p796
		UIScale2.Scale = p796
		vars.scale = p796
		task.defer(function()
			if _G._AtlasOnUiScaleChanged then
				for _, fn in ipairs(_G._AtlasOnUiScaleChanged) do
					pcall(fn, p796)
				end
			end
			if t5 and t5._folders and t5.RefreshFolder then
				for _, f in t5._folders do
					if f and f.Open and not f.IgnoreTween and f.Instance and f.Instance.Parent then
						pcall(function()
							local newH = f.StartSize
							if f.Box then
								local sc = f.Instance:FindFirstChildOfClass("UIScale") or u32:FindFirstChild("UIScale")
								local s = (sc and sc.Scale > 0.05) and sc.Scale or 1
								local lay = f.Box:FindFirstChildOfClass("UIListLayout") or f.Box:FindFirstChildOfClass("UIGridLayout")
								if lay then
									newH = 36 + (lay.AbsoluteContentSize.Y / s) + 6
									f.StartSize = newH
									f.Instance.Size = UDim2.new(1, 0, 0, newH)
								end
							end
						end)
					end
				end
			end
		end)
	end, vars, "scale", {
		Size = 200,
		Number = true,
		Clear = true
	})
	local _origTextColor = setmetatable({}, {__mode = "k"})
	local _origImgColor = setmetatable({}, {__mode = "k"})
	local _origStrokeMap = setmetatable({}, {__mode = "k"})
	local _autoContrastOn =(vars.autocontrast ~= false)
	local function _srgbToLin(c)
		return c <= 0.04045 and (c / 12.92) or ((c + 0.055) / 1.055)^2.4
	end
	local function _luminance(col)
		return 0.2126 * _srgbToLin(col.R) + 0.7152 * _srgbToLin(col.G) + 0.0722 * _srgbToLin(col.B)
	end
	local function _contrastRatio(c1, c2)
		local l1, l2 = _luminance(c1), _luminance(c2)
		if l1 < l2 then l1, l2 = l2, l1 end
		return (l1 + 0.05) /(l2 + 0.05)
	end
	local function _safeAccent(rawCol, panelBg)
		if not _autoContrastOn then return rawCol end
		local bg = panelBg or Color3.fromRGB(27, 27, 29)
		if _contrastRatio(rawCol, bg) >= 2.2 then
			return rawCol
		end
		local h, s, v = rawCol:ToHSV()
		for _ = 1, 14 do
			v = math.min(1, v + 0.07)
			if s > 0.85 and v > 0.75 then s = math.max(0.55, s - 0.05) end
			local candidate = Color3.fromHSV(h, s, v)
			if _contrastRatio(candidate, bg) >= 2.5 then
				return candidate
			end
			if v >= 1 then break end
		end
		return Color3.fromHSV(h, s, math.max(v, 0.52))
	end
	local function _bestInk(bg)
		local dark = Color3.fromRGB(21, 22, 23)
		local light = Color3.fromRGB(246, 248, 252)
		return _contrastRatio(dark, bg) >= _contrastRatio(light, bg) and dark or light
	end
	local function _applyContrastToGui(obj, bgColor)
		if not obj or not obj.Parent then return end
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			if _origTextColor[obj] == nil then _origTextColor[obj] = obj.TextColor3 end
			if _autoContrastOn then
				if obj.TextTransparency < 0.85 and _contrastRatio(obj.TextColor3, bgColor) < 4.0 then
					obj.TextColor3 = _bestInk(bgColor)
				end
			else
				obj.TextColor3 = _origTextColor[obj]
			end
		elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
			if obj.Name == "Check" or obj.Name == "ImageLabel" or obj.Name == "Indicator" then
				if _origImgColor[obj] == nil then _origImgColor[obj] = obj.ImageColor3 end
				if _autoContrastOn then
					if obj.ImageTransparency < 0.85 and _contrastRatio(obj.ImageColor3, bgColor) < 3.2 then
						obj.ImageColor3 = _bestInk(bgColor)
					end
				else
					obj.ImageColor3 = _origImgColor[obj]
				end
			end
		end
	end
	local function _applyContrastTree(root)
		if not root or not root.Parent then return end
		for _, d in ipairs(root:GetDescendants()) do
			if (d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox")) and d.Text ~= "" then
				local cur = d
				local bg = nil
				for _ = 1, 6 do
					if not cur or not cur:IsA("GuiObject") then break end
					if cur.BackgroundTransparency < 0.65 then
						bg = cur.BackgroundColor3
						break
					end
					cur = cur.Parent
				end
				if bg then
					if _origTextColor[d] == nil then _origTextColor[d] = d.TextColor3 end
					if _autoContrastOn then
						if _contrastRatio(d.TextColor3, bg) < 4.0 then
							d.TextColor3 = _bestInk(bg)
						end
					else
						d.TextColor3 = _origTextColor[d]
					end
				end
			end
		end
	end
	local function _applyThemeColor(rawCol, skipTree)
		local panelBg =(u32 and u32.Frame and u32.Frame.BackgroundColor3) or Color3.fromRGB(27, 27, 29)
		local col = _safeAccent(rawCol or color36, panelBg)
		local strokeCol = _contrastRatio(col, panelBg) < 3.2 and _bestInk(panelBg) or nil
		t8.themeColor = col
		for i = #t8.uicolor, 1, - 1 do
			local v = t8.uicolor[i]
			local obj = v[1]
			if not obj then
				table.remove(t8.uicolor, i)
			elseif not v[3] or u4937 then
				pcall(function()
					obj.BackgroundColor3 = col
					_applyContrastToGui(obj, col)
					if obj.Parent then
						for _, child in ipairs(obj:GetChildren()) do
							if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") or child:IsA("ImageLabel") or child:IsA("ImageButton") then
								_applyContrastToGui(child, col)
							end
						end
					end
					local isFillerStrip =(obj.Name == "Frame" and ((obj.Size.Y.Offset > 0 and obj.Size.Y.Offset <= 8) or obj.Position.Y.Scale >= 0.8))
					if _autoContrastOn and strokeCol and not isFillerStrip and (obj:IsA("TextButton") or obj.Name == "Frame") and obj.BackgroundTransparency < 0.5 then
						local st = _origStrokeMap[obj]
						if not st or not st.Parent then
							st = obj:FindFirstChildOfClass("UIStroke")
							if not st then
								st = instanceNew("UIStroke")
								st.Name = "_AtlasContrastStroke"
								st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
								st.Thickness = 1
								st.Parent = obj
							end
							_origStrokeMap[obj] = st
						end
						if st.Name == "_AtlasContrastStroke" then
							st.Color = strokeCol
							st.Transparency = 0.78
							st.Enabled = true
						end
					else
						local st = _origStrokeMap[obj]
						if st and st.Parent and st.Name == "_AtlasContrastStroke" then
							st.Enabled = false
						end
					end
				end)
			elseif v[3] and not u4937 then
				pcall(function()
					obj.BackgroundColor3 = v[2]
					local st = _origStrokeMap[obj]
					if st and st.Parent and st.Name == "_AtlasContrastStroke" then
						st.Enabled = false
					end
				end)
			end
		end
		if not skipTree then
			pcall(_applyContrastTree, u32)
			if ScreenGui then
				for _, child in ipairs(ScreenGui:GetChildren()) do
					if child ~= u32 and child:IsA("GuiObject") and child.Visible then
						pcall(_applyContrastTree, child)
					end
				end
			end
		end
	end
	local _atlasDefaultBg = Color3.fromRGB(21, 22, 23)
	local _atlasDefaultAccent = Color3.fromRGB(41, 74, 122)
	local function _applyCustomTheme()
		local bgCol = (type_(vars.bgColor) == "table" and Color3.fromHSV(unpack(vars.bgColor))) or _atlasDefaultBg
		local uiT = math.clamp(tonumber(vars.uiTransparency) or 0, 0, 0.95)
		local barT = math.clamp(tonumber(vars.topBarTransparency) or 0, 0, 0.95)
		if u32 then
			u32.BackgroundColor3 = bgCol
			u32.BackgroundTransparency = uiT
			if u32:FindFirstChild("Frame") and not u4937 then
				u32.Frame.BackgroundColor3 = bgCol
			end
			local bar = u32:FindFirstChild("Bar")
			if bar then
				bar.BackgroundColor3 = Color3.fromRGB(math.clamp(math.round(bgCol.R * 255) + 8, 0, 255), math.clamp(math.round(bgCol.G * 255) + 8, 0, 255), math.clamp(math.round(bgCol.B * 255) + 10, 0, 255))
				bar.BackgroundTransparency = barT
			end
		end
		if t6 and t6.main then
			t6.main.BackgroundColor3 = bgCol
			t6.main.BackgroundTransparency = uiT
			local cb = t6.main:FindFirstChild("Bar") or t6.main:FindFirstChild("_AtlasFloatHeader")
			if cb then cb.BackgroundTransparency = barT end
		end
		if ScreenGui then
			for _, ch in ipairs(ScreenGui:GetChildren()) do
				if ch:IsA("Frame") and (ch.Name == "AtlasMiniWin" or ch.Name == "AtlasFastConfigPopup" or ch.Name == "AtlasSearchResults" or ch.Name == "AtlasPinTip") then
					ch.BackgroundColor3 = bgCol
					ch.BackgroundTransparency = math.clamp(uiT, 0, 0.9)
				end
			end
		end
	end
	_G._AtlasApplyCustomTheme = _applyCustomTheme
	config.color = v3822("Button / Accent Color", userInterface, function(p797)
		color37 = p797 or _atlasDefaultAccent
		_applyThemeColor(color37)
	end, vars, "color")
	config.bgColor = v3822("Background Color", userInterface, function(pBg)
		if pBg then
			local bh, bs, bv = pBg:ToHSV()
			vars.bgColor = {bh, bs, bv}
		else
			vars.bgColor = nil
		end
		_applyCustomTheme()
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end, vars, "bgColor", _atlasDefaultBg)
	config.uiTransparency = v3821("UI Transparency", userInterface, function(v)
		vars.uiTransparency = math.clamp(tonumber(v) or 0, 0, 0.95)
		_applyCustomTheme()
	end, 0, 0.95, vars, "uiTransparency", {Left = true, Res = 0.05})
	config.topBarTransparency = v3821("Top Bar Transparency", userInterface, function(v)
		vars.topBarTransparency = math.clamp(tonumber(v) or 0, 0, 0.95)
		_applyCustomTheme()
	end, 0, 0.95, vars, "topBarTransparency", {Left = true, Res = 0.05})
	v3817("Reset Atlas 1.2 Theme", userInterface, function()
		local ah, as, av = _atlasDefaultAccent:ToHSV()
		local bh, bs, bv = _atlasDefaultBg:ToHSV()
		vars.color = {ah, as, av}
		vars.bgColor = {bh, bs, bv}
		vars.uiTransparency = 0
		vars.topBarTransparency = 0
		color37 = _atlasDefaultAccent
		_applyThemeColor(_atlasDefaultAccent)
		_applyCustomTheme()
		if config.uiTransparency then pcall(t5.SetSlider, config.uiTransparency, 0, true) end
		if config.topBarTransparency then pcall(t5.SetSlider, config.topBarTransparency, 0, true) end
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end)
	config.autocontrast = v3818("Auto Contrast", userInterface, function(on)
		_autoContrastOn = on and true or false
		vars.autocontrast = _autoContrastOn
		_applyThemeColor(color37)
		if t12 then
			pcall(function()
				if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			end)
		end
	end, vars, "autocontrast", {
		Tooltip = "Automatically lifts too-dark theme colors\nand switches text between light/dark for\nreadability (including large settings popups)"
	})
	t5.ToggleSwitch(config.autocontrast, _autoContrastOn, true)
	if ScreenGui then
		t10:Add("autoContrastPopups", ScreenGui.ChildAdded:Connect(function(child)
			if not _autoContrastOn or not child:IsA("GuiObject") then return end
			task.defer(function()
				if child.Parent and _autoContrastOn then
					pcall(_applyContrastTree, child)
				end
			end)
		end))
	end
	if _G.rainbow and type_(_G.rainbow) == "number" then
		t9:Cancel("rainbow")
		t9:Add("rainbow", function()
			while wait() do
				color37 = Color3.fromHSV(os.clock() * _G.rainbow % 1, 1, 1)
				_applyThemeColor(color37, true)
			end
		end)
	end
	if v98 then
		t5.ToggleFolder(userInterface, true)
	end
end
local Credits = v3816("Credits", Config, v4886)
v3814("Script by chris12089", Credits)
v3814("Dashboard by rosegoldisntgay", Credits)
v3814("Thanks to everyone who donated!", Credits)
v3817("Copy Discord", Credits, function()
	setclipboard("discord.gg/atlasbss")
	u43("Discord", "Copied the invite! (discord.gg/atlasbss)")
end)
if v98 then
	t5.ToggleFolder(Credits, true)
end
do
	if type(t12.options) ~= "table" then t12.options = {} end
	if type(t12.options.pinnedActions) ~= "table" then t12.options.pinnedActions = {} end
	if t12.options.smartSearchEnabled == nil then t12.options.smartSearchEnabled = true end
	local pinFolder = v3816("Top Bar & Smart Search", Config, v4886)
	local _openMinis = {} -- key -> {panel, conns, close, refresh, bringFront}
	local _savedMiniPos = {} -- key -> Vector2
	local _savedMiniSize = {} -- key -> Vector2
	local _miniZCounter = 32
	local _miniPinTip = nil
	local _renderTopPins
	local function _resolveBeequipIcon(rawKey, displayName)
		local iconsFld = nil
		pcall(function()
			local bqs = ReplicatedStorage:FindFirstChild("Beequips")
			local bt = bqs and bqs:FindFirstChild("BeequipTypes")
			iconsFld = bt and bt:FindFirstChild("Icons")
		end)
		if iconsFld then
			for _, candidate in ipairs({rawKey, displayName}) do
				if candidate and candidate ~= "" then
					local dec = iconsFld:FindFirstChild(candidate)
					if dec and dec:IsA("Decal") and dec.Texture ~= "" then
						return dec.Texture
					end
					-- Normalized match fallback
					local norm = tostring(candidate):lower():gsub("%W+", "")
					for _, ch in ipairs(iconsFld:GetChildren()) do
						if ch:IsA("Decal") and ch.Name:lower():gsub("%W+", "") == norm and ch.Texture ~= "" then
							return ch.Texture
						end
					end
				end
			end
		end
		if t11 and type(t11.BeequipTypes) == "table" then
			local info = t11.BeequipTypes[rawKey] or (displayName and t11.BeequipTypes[displayName])
			if type(info) == "table" and type(info.Icon) == "string" and info.Icon ~= "" then
				return info.Icon
			end
		end
		return nil
	end
	local function _getBeequipRarityColor(rawKey, displayName)
		local rarity = nil
		pcall(function()
			if t11 and type(t11.BeequipTypes) == "table" then
				local info = t11.BeequipTypes[rawKey]
				if not info and displayName then
					for _, v in t11.BeequipTypes do
						if type(v) == "table" and v.DisplayName == displayName then info = v; break end
					end
				end
				if type(info) == "table" then rarity = info.Rarity end
			end
		end)
		local pal = {
			Common = Color3.fromRGB(148, 163, 184),
			Rare = Color3.fromRGB(96, 165, 250),
			Epic = Color3.fromRGB(192, 132, 252),
			Legendary = Color3.fromRGB(251, 191, 36),
			Mythic = Color3.fromRGB(251, 113, 133),
			Event = Color3.fromRGB(52, 211, 153),
		}
		return pal[rarity] or Color3.fromRGB(251, 191, 36), rarity
	end
	local function _fmtShortNum(n)
		n = tonumber(n) or 0
		local a = math.abs(n)
		if a >= 1e12 then return string.format("%.2fT", n / 1e12) end
		if a >= 1e9 then return string.format("%.2fB", n / 1e9) end
		if a >= 1e6 then return string.format("%.2fM", n / 1e6) end
		if a >= 1e3 then return string.format("%.1fK", n / 1e3) end
		return tostring(math.floor(n + 0.5))
	end
	local function _fmtClockShort(sec)
		sec = math.max(0, math.floor(tonumber(sec) or 0))
		if sec >= 3600 then
			return string.format("%dh %02dm", sec // 3600, (sec % 3600) // 60)
		elseif sec >= 60 then
			return string.format("%dm %02ds", sec // 60, sec % 60)
		end
		return string.format("%ds", sec)
	end
	local function _isMiniOpen(key)
		local e = _openMinis[key]
		return e ~= nil and e.panel ~= nil and e.panel.Parent ~= nil
	end
	local function _closeMiniByKey(key)
		local e = _openMinis[key]
		if not e then return end
		_openMinis[key] = nil
		for _, conn in ipairs(e.conns) do
			if conn and conn.Disconnect then pcall(function() conn:Disconnect() end) end
		end
		table.clear(e.conns)
		if e.panel and e.panel.Parent then
			_savedMiniPos[key] = Vector2.new(e.panel.Position.X.Offset, e.panel.Position.Y.Offset)
			_savedMiniSize[key] = Vector2.new(e.panel.Size.X.Offset, e.panel.Size.Y.Offset)
			e.panel:Destroy()
		end
		if _renderTopPins then pcall(_renderTopPins) end
	end
	local function _closeMini()
		local keys = {}
		for k in _openMinis do table.insert(keys, k) end
		for _, k in ipairs(keys) do _closeMiniByKey(k) end
	end
	local function _bringMiniFront(panel)
		if not (panel and panel.Parent) then return end
		_miniZCounter += 8
		if _miniZCounter > 420 then _miniZCounter = 40 end
		local base = _miniZCounter
		local curBase = panel.ZIndex
		local delta = base - curBase
		panel.ZIndex = base
		for _, d in ipairs(panel:GetDescendants()) do
			if d:IsA("GuiObject") then
				d.ZIndex = math.max(base + 1, d.ZIndex + delta)
			end
		end
	end
	local function _openMini(title, h, buildFn, anchorBtn, meta)
		meta = meta or {}
		local key = meta.pinLabel or title
		if _isMiniOpen(key) then
			_closeMiniByKey(key)
			return
		end
		local savedSz = _savedMiniSize[key]
		local minW = meta.minWidth or 210
		local minH = meta.minHeight or 132
		local panelW = savedSz and math.max(minW, savedSz.X) or (meta.width or 272)
		local panelH = savedSz and math.max(minH, savedSz.Y) or h
		local accent = meta.accent or Color3.fromRGB(41, 74, 122)
		local sgRoot = ScreenGui or u32
		local _sgSc = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(sgRoot)) or 1
		local sgSz = ((sgRoot and sgRoot.AbsoluteSize) or Vector2.new(1280, 720)) / _sgSc
		local openCount = 0
		for _ in _openMinis do openCount += 1 end
		local startX, startY
		if _savedMiniPos[key] then
			startX = math.clamp(_savedMiniPos[key].X, 6, math.max(6, sgSz.X - panelW - 6))
			startY = math.clamp(_savedMiniPos[key].Y, 6, math.max(6, sgSz.Y - panelH - 6))
		else
			local bar = u32 and u32:FindFirstChild("Bar")
			local bp = (bar and bar.AbsolutePosition or Vector2.new(80, 40)) / _sgSc
			local bs = (bar and bar.AbsoluteSize or Vector2.new(720, 26)) / _sgSc
			local baseX = (anchorBtn and anchorBtn.Parent) and (anchorBtn.AbsolutePosition.X / _sgSc) or (bp.X + 92)
			startX = math.clamp(baseX + openCount * 14, 6, math.max(6, sgSz.X - panelW - 6))
			startY = math.clamp(bp.Y + bs.Y + 6 + openCount * 18, 6, math.max(6, sgSz.Y - panelH - 6))
		end

		local entry = {conns = {}, panel = nil}
		local panel = instanceNew("Frame")
		panel.Name = "AtlasFloat_" .. tostring(key):gsub("%W+", "")
		panel:SetAttribute("MiniTitle", title)
		panel:SetAttribute("MiniPinLabel", meta.pinLabel or "")
		panel.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		panel.BackgroundTransparency = 0.03
		panel.BorderSizePixel = 0
		panel.Size = UDim2.fromOffset(panelW, panelH)
		panel.Position = UDim2.fromOffset(startX, startY)
		panel.Active = true
		panel.ClipsDescendants = true
		panel.ZIndex = 30
		panel.Parent = sgRoot
		entry.panel = panel
		_openMinis[key] = entry

		local pc = instanceNew("UICorner") pc.CornerRadius = UDim.new(0, 10) pc.Parent = panel
		local ps = instanceNew("UIStroke")
		ps.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		ps.Color = accent
		ps.Transparency = 0.45
		ps.Thickness = 1.15
		ps.Parent = panel

		-- Soft top accent hairline
		local aBar = instanceNew("Frame")
		aBar.BackgroundColor3 = accent
		aBar.BorderSizePixel = 0
		aBar.Size = UDim2.new(1, 0, 0, 2)
		aBar.ZIndex = 35
		aBar.Parent = panel

		-- Draggable CyFocus Header
		local hdr = instanceNew("Frame")
		hdr.Size = UDim2.new(1, 0, 0, 28)
		hdr.Position = UDim2.fromOffset(0, 2)
		hdr.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		hdr.BorderSizePixel = 0
		hdr.Active = true
		hdr.ZIndex = 31
		hdr.Parent = panel
		local hSep = instanceNew("Frame")
		hSep.Size = UDim2.new(1, 0, 0, 1)
		hSep.Position = UDim2.new(0, 0, 1, -1)
		hSep.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
		hSep.BackgroundTransparency = 0.48
		hSep.BorderSizePixel = 0
		hSep.ZIndex = 32
		hSep.Parent = hdr

		-- 4-dot drag indicator
		for dr = 0, 1 do
			for dc = 0, 1 do
				local dot = instanceNew("Frame")
				dot.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
				dot.BackgroundTransparency = 0.35
				dot.BorderSizePixel = 0
				dot.Size = UDim2.fromOffset(2, 2)
				dot.Position = UDim2.fromOffset(7 + dc * 4, 10 + dr * 5)
				dot.ZIndex = 32
				dot.Parent = hdr
				local dtc = instanceNew("UICorner") dtc.CornerRadius = UDim.new(1, 0) dtc.Parent = dot
			end
		end

		local ttlX = 17
		if meta.icon and meta.icon ~= "" then
			local hIcon = instanceNew("ImageLabel")
			hIcon.BackgroundTransparency = 1
			hIcon.ScaleType = Enum.ScaleType.Fit
			hIcon.Image = meta.icon
			hIcon.Size = UDim2.fromOffset(14, 14)
			hIcon.Position = UDim2.new(0, 17, 0.5, -7)
			hIcon.ZIndex = 32
			hIcon.Parent = hdr
			ttlX = 36
		end
		local ttl = instanceNew("TextLabel")
		ttl.BackgroundTransparency = 1
		ttl.Position = UDim2.fromOffset(ttlX, 0)
		ttl.Size = UDim2.new(1, -(ttlX + (meta.pinLabel and 76 or 30)), 1, 0)
		ttl.Font = Enum.Font.GothamBold
		ttl.TextSize = 11
		ttl.TextXAlignment = Enum.TextXAlignment.Left
		ttl.TextTruncate = Enum.TextTruncate.AtEnd
		ttl.TextColor3 = Color3.fromRGB(237, 237, 237)
		ttl.Text = title
		ttl.ZIndex = 32
		ttl.Parent = hdr

		if meta.pinLabel then
			local unpinBtn = instanceNew("TextButton")
			unpinBtn.BackgroundColor3 = Color3.fromRGB(56, 38, 86)
			unpinBtn.BorderSizePixel = 0
			unpinBtn.Size = UDim2.fromOffset(42, 17)
			unpinBtn.Position = UDim2.new(1, -70, 0.5, -8.5)
			unpinBtn.Font = Enum.Font.GothamBold
			unpinBtn.TextSize = 9
			unpinBtn.TextColor3 = Color3.fromRGB(208, 186, 248)
			unpinBtn.Text = "Unpin"
			unpinBtn.Active = true
			unpinBtn.ZIndex = 33
			unpinBtn.Parent = hdr
			local uc = instanceNew("UICorner") uc.CornerRadius = UDim.new(0, 4) uc.Parent = unpinBtn
			unpinBtn.Activated:Connect(function()
				if _G._AtlasToggleTopPin then pcall(_G._AtlasToggleTopPin, meta.pinLabel) end
				_closeMiniByKey(key)
			end)
		end
		local xBtn = instanceNew("TextButton")
		xBtn.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
		xBtn.BorderSizePixel = 0
		xBtn.Size = UDim2.fromOffset(20, 17)
		xBtn.Position = UDim2.new(1, -24, 0.5, -8.5)
		xBtn.Font = Enum.Font.GothamBold
		xBtn.TextSize = 11
		xBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
		xBtn.Text = "x"
		xBtn.Active = true
		xBtn.ZIndex = 33
		xBtn.Parent = hdr
		local xc = instanceNew("UICorner") xc.CornerRadius = UDim.new(0, 4) xc.Parent = xBtn
		xBtn.Activated:Connect(function() _closeMiniByKey(key) end)

		local body
		if meta.customLayout then
			body = instanceNew("Frame")
			body.BackgroundTransparency = 1
			body.BorderSizePixel = 0
			body.Position = UDim2.fromOffset(7, 35)
			body.Size = UDim2.new(1, -14, 1, -46)
			body.ZIndex = 31
			body.Parent = panel
		else
			body = instanceNew("ScrollingFrame")
			body.BackgroundTransparency = 1
			body.BorderSizePixel = 0
			body.Position = UDim2.fromOffset(7, 35)
			body.Size = UDim2.new(1, -14, 1, -46)
			body.ScrollBarThickness = 3
			body.ScrollBarImageColor3 = accent
			body.ScrollBarImageTransparency = 0.45
			body.AutomaticCanvasSize = Enum.AutomaticSize.Y
			body.CanvasSize = UDim2.new()
			body.ZIndex = 31
			body.Parent = panel
			local bl = instanceNew("UIListLayout")
			bl.Padding = UDim.new(0, 4)
			bl.SortOrder = Enum.SortOrder.LayoutOrder
			bl.Parent = body
		end

		-- Subtle diagonal 3-line corner resize grip on EVERY floating window
		local rGrip = instanceNew("Frame")
		rGrip.BackgroundTransparency = 1
		rGrip.BorderSizePixel = 0
		rGrip.Position = UDim2.new(1, -18, 1, -18)
		rGrip.Size = UDim2.fromOffset(18, 18)
		rGrip.Active = true
		rGrip.ZIndex = 36
		rGrip.Parent = panel
		for gi = 1, 3 do
			local gl = instanceNew("Frame")
			gl.BackgroundColor3 = accent
			gl.BackgroundTransparency = 0.35
			gl.BorderSizePixel = 0
			gl.AnchorPoint = Vector2.new(0.5, 0.5)
			gl.Rotation = -45
			gl.Size = UDim2.fromOffset(gi * 4 + 2, 1.5)
			gl.Position = UDim2.new(1, -(gi * 3.5), 1, -(gi * 3.5))
			gl.ZIndex = 37
			gl.Parent = rGrip
		end

		-- Smooth drag anywhere on header + resize drag on corner grip
		do
			local dragging = false
			local resizing = false
			local dragStart = nil
			local winStart = nil
			local szStart = nil
			table.insert(entry.conns, hdr.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					_bringMiniFront(panel)
					dragging = true
					dragStart = inp.Position
					winStart = panel.Position
				end
			end))
			table.insert(entry.conns, rGrip.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					_bringMiniFront(panel)
					resizing = true
					dragStart = inp.Position
					szStart = panel.Size
				end
			end))
			table.insert(entry.conns, panel.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					_bringMiniFront(panel)
				end
			end))
			table.insert(entry.conns, UserInputService.InputChanged:Connect(function(inp)
				if not dragging and not resizing then return end
				if not (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then return end
				local _dSc = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(sgRoot)) or 1
				local curSz = ((sgRoot and sgRoot.AbsoluteSize) or Vector2.new(1280, 720)) / _dSc
				if dragging and dragStart and winStart then
					local d = (inp.Position - dragStart) / _dSc
					local nx = math.clamp(winStart.X.Offset + d.X, 4, math.max(4, curSz.X - panel.Size.X.Offset - 4))
					local ny = math.clamp(winStart.Y.Offset + d.Y, 4, math.max(4, curSz.Y - panel.Size.Y.Offset - 4))
					panel.Position = UDim2.fromOffset(nx, ny)
					_savedMiniPos[key] = Vector2.new(nx, ny)
				elseif resizing and dragStart and szStart then
					local d = (inp.Position - dragStart) / _dSc
					local nw = math.clamp(szStart.X.Offset + d.X, minW, math.max(minW, curSz.X - panel.Position.X.Offset - 4))
					local nh = math.clamp(szStart.Y.Offset + d.Y, minH, math.max(minH, curSz.Y - panel.Position.Y.Offset - 4))
					panel.Size = UDim2.fromOffset(nw, nh)
					_savedMiniSize[key] = Vector2.new(nw, nh)
					if entry.onResize then pcall(entry.onResize, nw, nh) end
				end
			end))
			table.insert(entry.conns, UserInputService.InputEnded:Connect(function(inp)
				if (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
					dragging = false
					resizing = false
				end
			end))
		end

		local function _populate()
			if not (body and body.Parent) then return end
			for _, ch in ipairs(body:GetChildren()) do
				if not ch:IsA("UIListLayout") and not ch:IsA("UIPadding") then ch:Destroy() end
			end
			buildFn(body, panel, entry)
		end

		local _refreshFn = nil
		if meta.customLayout then
			local okR, rf = pcall(buildFn, body, panel, entry)
			if okR and type(rf) == "function" then _refreshFn = rf end
		else
			_populate()
			_refreshFn = _populate
		end
		entry.refresh = _refreshFn

		if meta.liveRefreshSec and meta.liveRefreshSec > 0 and _refreshFn then
			local acc = 0
			table.insert(entry.conns, RunService.Heartbeat:Connect(function(dt)
				if not (panel and panel.Parent and panel.Visible) then return end
				acc += dt
				if acc >= meta.liveRefreshSec then
					acc = 0
					pcall(_refreshFn)
				end
			end))
		end
		table.insert(entry.conns, panel.Destroying:Once(function()
			if _openMinis[key] == entry then _openMinis[key] = nil end
			for _, conn in ipairs(entry.conns) do
				if conn and conn.Disconnect then pcall(conn.Disconnect, conn) end
			end
			table.clear(entry.conns)
			if _renderTopPins then pcall(_renderTopPins) end
		end))
		_bringMiniFront(panel)
		if _renderTopPins then pcall(_renderTopPins) end
		return entry
	end
	local function _miniToggleBtn(parent, txt, isOn, onClick, accentCol)
		local b = instanceNew("TextButton")
		b.Size = UDim2.new(1, -4, 0, 22)
		b.BackgroundColor3 = isOn and Color3.fromRGB(22, 74, 52) or Color3.fromRGB(24, 30, 42)
		b.BorderSizePixel = 0
		b.Text = ""
		b.ZIndex = parent.ZIndex + 1
		b.Active = true
		b.Parent = parent
		local bc = instanceNew("UICorner") bc.CornerRadius = UDim.new(0, 5) bc.Parent = b
		local bs = instanceNew("UIStroke")
		bs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		bs.Color = isOn and (accentCol or Color3.fromRGB(78, 226, 152)) or Color3.fromRGB(58, 70, 96)
		bs.Transparency = isOn and 0.25 or 0.55
		bs.Thickness = 1
		bs.Parent = b
		local dot = instanceNew("Frame")
		dot.Size = UDim2.fromOffset(7, 7)
		dot.Position = UDim2.new(0, 8, 0.5, -3.5)
		dot.BackgroundColor3 = isOn and (accentCol or Color3.fromRGB(82, 232, 158)) or Color3.fromRGB(98, 112, 138)
		dot.BorderSizePixel = 0
		dot.ZIndex = b.ZIndex + 1
		dot.Parent = b
		local dc = instanceNew("UICorner") dc.CornerRadius = UDim.new(1, 0) dc.Parent = dot
		local tl = instanceNew("TextLabel")
		tl.BackgroundTransparency = 1
		tl.Position = UDim2.fromOffset(20, 0)
		tl.Size = UDim2.new(1, -62, 1, 0)
		tl.Font = Enum.Font.GothamBold
		tl.TextSize = 10
		tl.TextXAlignment = Enum.TextXAlignment.Left
		tl.TextColor3 = Color3.fromRGB(234, 242, 255)
		tl.Text = txt
		tl.ZIndex = b.ZIndex + 1
		tl.Parent = b
		local pill = instanceNew("TextLabel")
		pill.Size = UDim2.fromOffset(34, 14)
		pill.Position = UDim2.new(1, -40, 0.5, -7)
		pill.BackgroundColor3 = isOn and Color3.fromRGB(38, 132, 86) or Color3.fromRGB(38, 44, 62)
		pill.BorderSizePixel = 0
		pill.Font = Enum.Font.GothamBold
		pill.TextSize = 8
		pill.TextColor3 = isOn and Color3.fromRGB(224, 255, 238) or Color3.fromRGB(168, 180, 206)
		pill.Text = isOn and "ON" or "OFF"
		pill.ZIndex = b.ZIndex + 1
		pill.Parent = b
		local plc = instanceNew("UICorner") plc.CornerRadius = UDim.new(0, 4) plc.Parent = pill
		b.Activated:Connect(onClick)
		return b
	end
	local function _miniBarRow(body, iconTex, labelTxt, rightTxt, frac, barCol, subTxt)
		local rowH = subTxt and 34 or 28
		local row = instanceNew("Frame")
		row.Size = UDim2.new(1, -4, 0, rowH)
		row.BackgroundColor3 = Color3.fromRGB(20, 25, 36)
		row.BorderSizePixel = 0
		row.ZIndex = body.ZIndex + 1
		row.Parent = body
		local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 6) rc.Parent = row
		local rs = instanceNew("UIStroke")
		rs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		rs.Color = barCol or Color3.fromRGB(64, 78, 108)
		rs.Transparency = 0.72
		rs.Thickness = 1
		rs.Parent = row
		local tx = 7
		if iconTex and iconTex ~= "" then
			local ic = instanceNew("ImageLabel")
			ic.BackgroundTransparency = 1; ic.ScaleType = Enum.ScaleType.Fit
			ic.Size = UDim2.fromOffset(18, 18); ic.Position = UDim2.new(0, 6, 0.5, -9)
			ic.Image = iconTex; ic.ZIndex = row.ZIndex + 1; ic.Parent = row
			tx = 29
		end
		local tl = instanceNew("TextLabel")
		tl.BackgroundTransparency = 1; tl.Font = Enum.Font.GothamBold; tl.TextSize = 10
		tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextTruncate = Enum.TextTruncate.AtEnd
		tl.TextColor3 = Color3.fromRGB(234, 240, 252)
		tl.Position = UDim2.fromOffset(tx, 3); tl.Size = UDim2.new(1, -(tx + 70), 0, 14)
		tl.Text = labelTxt; tl.ZIndex = row.ZIndex + 1; tl.Parent = row
		if subTxt then
			local sl = instanceNew("TextLabel")
			sl.BackgroundTransparency = 1; sl.Font = Enum.Font.Gotham; sl.TextSize = 9
			sl.TextXAlignment = Enum.TextXAlignment.Left; sl.TextTruncate = Enum.TextTruncate.AtEnd
			sl.TextColor3 = Color3.fromRGB(152, 166, 192)
			sl.Position = UDim2.fromOffset(tx, 16); sl.Size = UDim2.new(1, -(tx + 70), 0, 11)
			sl.Text = subTxt; sl.ZIndex = row.ZIndex + 1; sl.Parent = row
		end
		local rl = instanceNew("TextLabel")
		rl.BackgroundTransparency = 1; rl.Font = Enum.Font.GothamBold; rl.TextSize = 9
		rl.TextXAlignment = Enum.TextXAlignment.Right
		rl.TextColor3 = barCol or Color3.fromRGB(162, 206, 255)
		rl.Position = UDim2.new(1, -68, 0, 4); rl.Size = UDim2.fromOffset(62, 13)
		rl.Text = rightTxt; rl.ZIndex = row.ZIndex + 1; rl.Parent = row
		local trk = instanceNew("Frame")
		trk.BackgroundColor3 = Color3.fromRGB(11, 14, 22); trk.BorderSizePixel = 0
		trk.Position = UDim2.new(0, tx, 1, -6); trk.Size = UDim2.new(1, -(tx + 6), 0, 3)
		trk.ZIndex = row.ZIndex + 1; trk.Parent = row
		local tc = instanceNew("UICorner") tc.CornerRadius = UDim.new(1, 0) tc.Parent = trk
		local fl = instanceNew("Frame")
		fl.BackgroundColor3 = barCol or Color3.fromRGB(98, 178, 255); fl.BorderSizePixel = 0
		fl.Size = UDim2.new(math.clamp(tonumber(frac) or 0, 0, 1), 0, 1, 0)
		fl.ZIndex = trk.ZIndex + 1; fl.Parent = trk
		local fc = instanceNew("UICorner") fc.CornerRadius = UDim.new(1, 0) fc.Parent = fl
		return row
	end
	local pinDefs = {
		{id = "farm", label = "Farm", tip = "Farm Quick Switch", icon = "rbxassetid://3967304192", accent = Color3.fromRGB(74, 222, 128), toggle = function(anchorBtn)
			_openMini("Farm Quick Switch", 248, function(body)
				_miniToggleBtn(body, "Autofarm", t12.autofarm.enabled == true, function()
					if t8.farming and t8.farming.autofarm then t5.ToggleSwitch(t8.farming.autofarm, not t12.autofarm.enabled) end
					local e = _openMinis["Farm"]; if e and e.refresh then pcall(e.refresh) end
				end, Color3.fromRGB(74, 222, 128))
				local fields = {}
				for k in pairs(t13 or {}) do table.insert(fields, k) end
				table.sort(fields)
				for _, fn in ipairs(fields) do
					local isCur = (t12.autofarm.field1 == fn)
					local fb = instanceNew("TextButton")
					fb.Size = UDim2.new(1, -4, 0, 22)
					fb.BackgroundColor3 = isCur and Color3.fromRGB(28, 66, 108) or Color3.fromRGB(20, 25, 36)
					fb.BorderSizePixel = 0
					fb.Text = ""
					fb.Active = true
					fb.ZIndex = body.ZIndex + 1
					fb.Parent = body
					local fbc = instanceNew("UICorner"); fbc.CornerRadius = UDim.new(0, 5); fbc.Parent = fb
					if isCur then
						local fbs = instanceNew("UIStroke") fbs.Color = Color3.fromRGB(98, 188, 255) fbs.Transparency = 0.3 fbs.Thickness = 1 fbs.Parent = fb
					end
					local fic = t211 and t211[fn]
					if fic then
						local im = instanceNew("ImageLabel")
						im.BackgroundTransparency = 1; im.ScaleType = Enum.ScaleType.Fit
						im.Size = UDim2.fromOffset(15, 15); im.Position = UDim2.fromOffset(6, 3.5)
						im.Image = fic; im.ZIndex = fb.ZIndex + 1; im.Parent = fb
					end
					local tl = instanceNew("TextLabel")
					tl.BackgroundTransparency = 1; tl.Font = isCur and Enum.Font.GothamBold or Enum.Font.GothamMedium; tl.TextSize = 10
					tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextColor3 = isCur and Color3.fromRGB(224, 242, 255) or Color3.fromRGB(204, 216, 236)
					tl.Position = UDim2.fromOffset(fic and 26 or 8, 0); tl.Size = UDim2.new(1, -34, 1, 0)
					tl.Text = fn; tl.ZIndex = fb.ZIndex + 1; tl.Parent = fb
					fb.Activated:Connect(function()
						if t8.farming and t8.farming.field1 then t5.SetDropdown(t8.farming.field1, fn) end
						if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset, true) end
						local e = _openMinis["Farm"]; if e and e.refresh then pcall(e.refresh) end
					end)
				end
			end, anchorBtn, {width = 248, icon = "rbxassetid://3967304192", pinLabel = "Farm", accent = Color3.fromRGB(74, 222, 128)})
		end},
		{id = "nectars", label = "Nectars", tip = "Nectar Status", icon = "rbxassetid://131089799487446", accent = Color3.fromRGB(168, 148, 216), toggle = function(anchorBtn)
			_openMini("Nectar Status", 206, function(body)
				local list = (_G._AtlasGetNectarSnapshot and _G._AtlasGetNectarSnapshot()) or {}
				for _, nm in ipairs(list) do
					local mins = math.max(0, math.floor((nm.remSec or 0) / 60 + 0.5))
					local rTxt = string.format("%d%%  %d:%02d", math.floor((nm.frac or 0) * 100 + 0.5), mins // 60, mins % 60)
					_miniBarRow(body, nm.icon, nm.name, rTxt, nm.frac, nm.color)
				end
				if #list == 0 then
					local emp = instanceNew("TextLabel")
					emp.Size = UDim2.new(1, -4, 0, 26); emp.BackgroundTransparency = 1
					emp.Font = Enum.Font.Gotham; emp.TextSize = 10; emp.TextColor3 = Color3.fromRGB(165, 165, 165)
					emp.Text = "No nectar data available"; emp.ZIndex = body.ZIndex + 1; emp.Parent = body
				end
			end, anchorBtn, {width = 264, icon = "rbxassetid://131089799487446", pinLabel = "Nectars", accent = Color3.fromRGB(168, 148, 216), liveRefreshSec = 1.0})
		end},
		{id = "planters", label = "Planters", tip = "Planters Live", icon = "rbxassetid://8310373847", accent = Color3.fromRGB(52, 211, 153), toggle = function(anchorBtn)
			_openMini("Planters Live", 202, function(body)
				_miniToggleBtn(body, "Auto Planters", t12.planters and t12.planters.enabled == true, function()
					if t8.planters and t8.planters.enabled then t5.ToggleSwitch(t8.planters.enabled, not t12.planters.enabled) end
					local e = _openMinis["Planters"]; if e and e.refresh then pcall(e.refresh) end
				end, Color3.fromRGB(52, 211, 153))
				local ok, list = pcall(function()
					local api = t8._monthlyApi
					if api and api.getLivePlanters then return api.getLivePlanters() end
					return nil
				end)
				local shown = 0
				if ok and type(list) == "table" then
					for _, p in ipairs(list) do
						if type(p) == "table" and p.IsMine then
							shown += 1
							local pName = tostring((p.PotModel and p.PotModel.Name) or p.Type or "Planter")
							local pField = tostring(p.Field or (p.Pos and v67 and v67(p.Pos)) or "?")
							local pct = math.clamp(tonumber(p.GrowthPercent) or 0, 0, 1)
							local ico = (t212 and (t212[pName] or t212[p.Type])) or "rbxassetid://8310373847"
							local col = (pct >= 0.999) and Color3.fromRGB(98, 228, 158) or Color3.fromRGB(99, 181, 255)
							local rTxt = (pct >= 0.999) and "READY" or string.format("%.0f%%", pct * 100)
							local nInfo = _G._AtlasGetFieldNectarInfo and _G._AtlasGetFieldNectarInfo(pField, p.NectarType) or nil
							local isDisp = (pName == "Paper Planter" or pName == "Ticket Planter" or pName == "Sticker Planter" or pName == "Festive Planter")
							local _, _, shortType = nil, nil, nil
							if _G._AtlasGetPlanterTypeInfo then
								_, _, shortType = _G._AtlasGetPlanterTypeInfo(pName, pField, t12 and t12.planters and t12.planters.method, t12 and t12.planters and t12.planters.nectar, isDisp)
							end
							local subTxt = pField:gsub("%s+Field$", "")
							if nInfo then subTxt = subTxt .. " • " .. nInfo.name end
							if shortType then subTxt = subTxt .. " • " .. shortType end
							_miniBarRow(body, ico, pName, rTxt, pct, nInfo and nInfo.color or col, subTxt)
						end
					end
				end
				if shown == 0 then
					local empty = instanceNew("TextLabel")
					empty.Size = UDim2.new(1, -4, 0, 24); empty.BackgroundTransparency = 1
					empty.Font = Enum.Font.Gotham; empty.TextSize = 10; empty.TextColor3 = Color3.fromRGB(168, 180, 202)
					empty.Text = "No active planters detected"; empty.ZIndex = body.ZIndex + 1; empty.Parent = body
				end
			end, anchorBtn, {width = 272, icon = "rbxassetid://8310373847", pinLabel = "Planters", accent = Color3.fromRGB(52, 211, 153), liveRefreshSec = 1.0})
		end},
		{id = "time", label = "Time", tip = "Time Breakdown", icon = "rbxassetid://247421299", accent = Color3.fromRGB(168, 148, 216), toggle = function(anchorBtn)
			_openMini("Time Breakdown", 214, function(body)
				local snap = _G._AtlasGetTimeBreakdown and _G._AtlasGetTimeBreakdown() or nil
				if not snap then
					local emp = instanceNew("TextLabel")
					emp.Size = UDim2.new(1, -4, 0, 26); emp.BackgroundTransparency = 1
					emp.Font = Enum.Font.Gotham; emp.TextSize = 10; emp.TextColor3 = Color3.fromRGB(165, 165, 165)
					emp.Text = "Time tracker unavailable"; emp.ZIndex = body.ZIndex + 1; emp.Parent = body
					return
				end
				-- Top active status + Reset
				local hdrRow = instanceNew("Frame")
				hdrRow.Size = UDim2.new(1, -4, 0, 24); hdrRow.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
				hdrRow.BorderSizePixel = 0; hdrRow.ZIndex = body.ZIndex + 1; hdrRow.Parent = body
				local hrc = instanceNew("UICorner") hrc.CornerRadius = UDim.new(0, 6) hrc.Parent = hdrRow
				local hrs = instanceNew("UIStroke") hrs.Color = Color3.fromRGB(65, 67, 71) hrs.Transparency = 0.55 hrs.Thickness = 1 hrs.Parent = hdrRow
				local sDot = instanceNew("Frame")
				sDot.Size = UDim2.fromOffset(7, 7); sDot.Position = UDim2.new(0, 8, 0.5, -3.5)
				sDot.BackgroundColor3 = snap.activeColor; sDot.BorderSizePixel = 0; sDot.ZIndex = hdrRow.ZIndex + 1; sDot.Parent = hdrRow
				local sdc = instanceNew("UICorner") sdc.CornerRadius = UDim.new(1, 0) sdc.Parent = sDot
				local sTxt = instanceNew("TextLabel")
				sTxt.BackgroundTransparency = 1; sTxt.Position = UDim2.fromOffset(20, 0); sTxt.Size = UDim2.new(1, -72, 1, 0)
				sTxt.Font = Enum.Font.GothamBold; sTxt.TextSize = 10; sTxt.TextXAlignment = Enum.TextXAlignment.Left
				sTxt.TextTruncate = Enum.TextTruncate.AtEnd; sTxt.TextColor3 = snap.activeColor
				sTxt.Text = snap.activeLabel .. (snap.activeField and (" · " .. tostring(snap.activeField):gsub("%s+Field$", "")) or "")
				sTxt.ZIndex = hdrRow.ZIndex + 1; sTxt.Parent = hdrRow
				local rstBtn = instanceNew("TextButton")
				rstBtn.Size = UDim2.fromOffset(42, 17); rstBtn.Position = UDim2.new(1, -46, 0.5, -8.5)
				rstBtn.BackgroundColor3 = Color3.fromRGB(42, 42, 42); rstBtn.BorderSizePixel = 0
				rstBtn.Font = Enum.Font.GothamBold; rstBtn.TextSize = 9; rstBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
				rstBtn.Text = "Reset"; rstBtn.ZIndex = hdrRow.ZIndex + 1; rstBtn.Parent = hdrRow
				local rbc = instanceNew("UICorner") rbc.CornerRadius = UDim.new(0, 4) rbc.Parent = rstBtn
				rstBtn.Activated:Connect(function()
					if snap.reset then snap.reset() end
					local e = _openMinis["Time"]; if e and e.refresh then pcall(e.refresh) end
				end)
				-- Stacked proportion bar
				local trk = instanceNew("Frame")
				trk.Size = UDim2.new(1, -4, 0, 7); trk.BackgroundColor3 = Color3.fromRGB(14, 12, 13)
				trk.BorderSizePixel = 0; trk.ClipsDescendants = true; trk.ZIndex = body.ZIndex + 1; trk.Parent = body
				local tc = instanceNew("UICorner") tc.CornerRadius = UDim.new(1, 0) tc.Parent = trk
				local sl = instanceNew("UIListLayout") sl.FillDirection = Enum.FillDirection.Horizontal sl.SortOrder = Enum.SortOrder.LayoutOrder sl.Parent = trk
				for i, r in ipairs(snap.rows) do
					local seg = instanceNew("Frame")
					seg.LayoutOrder = i; seg.BorderSizePixel = 0; seg.BackgroundColor3 = r.color
					seg.Size = UDim2.new(r.frac, 0, 1, 0); seg.ZIndex = trk.ZIndex + 1; seg.Parent = trk
					local rTxt = string.format("%s  %d%%", r.hms, math.floor(r.frac * 100 + 0.5))
					_miniBarRow(body, nil, (r.active and "● " or "") .. r.label, rTxt, r.frac, r.color)
				end
				local totLbl = instanceNew("TextLabel")
				totLbl.Size = UDim2.new(1, -6, 0, 14); totLbl.BackgroundTransparency = 1
				totLbl.Font = Enum.Font.GothamMedium; totLbl.TextSize = 9; totLbl.TextXAlignment = Enum.TextXAlignment.Right
				totLbl.TextColor3 = Color3.fromRGB(165, 165, 165)
				totLbl.Text = "Session total: " .. tostring(snap.totalHms or "00:00:00")
				totLbl.ZIndex = body.ZIndex + 1; totLbl.Parent = body
			end, anchorBtn, {width = 272, icon = "rbxassetid://247421299", pinLabel = "Time", accent = Color3.fromRGB(168, 148, 216), liveRefreshSec = 1.0})
		end},
		{id = "blender", label = "Blender", tip = "Fast Blender", icon = "rbxassetid://5144657109", accent = Color3.fromRGB(41, 74, 122), toggle = function(anchorBtn)
			_openMini("Fast Blender", 292, function(body)
				local api = _G._AtlasFastBlenderApi
				local selectedRecipe = nil
				local qtyVal = 1
				local noticeText = ""
				local noticeCol = Color3.fromRGB(168, 184, 214)
				local noticeToken = 0

				-- Live craft progress card with inline CLAIM button
				local topCard = instanceNew("Frame")
				topCard.Size = UDim2.new(1, 0, 0, 42); topCard.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
				topCard.BorderSizePixel = 0; topCard.ZIndex = body.ZIndex + 1; topCard.Parent = body
				local tcc = instanceNew("UICorner") tcc.CornerRadius = UDim.new(0, 7) tcc.Parent = topCard
				local tcs = instanceNew("UIStroke")
				tcs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; tcs.Thickness = 1
				tcs.Color = Color3.fromRGB(41, 74, 122); tcs.Transparency = 0.72; tcs.Parent = topCard
				local tIcoBox = instanceNew("Frame")
				tIcoBox.Size = UDim2.fromOffset(28, 28); tIcoBox.Position = UDim2.new(0, 6, 0.5, -14)
				tIcoBox.BackgroundColor3 = Color3.fromRGB(26, 21, 22); tIcoBox.BorderSizePixel = 0
				tIcoBox.ZIndex = topCard.ZIndex + 1; tIcoBox.Parent = topCard
				local tibc = instanceNew("UICorner") tibc.CornerRadius = UDim.new(0, 6) tibc.Parent = tIcoBox
				local tIco = instanceNew("ImageLabel")
				tIco.BackgroundTransparency = 1; tIco.ScaleType = Enum.ScaleType.Fit
				tIco.Size = UDim2.fromOffset(22, 22); tIco.Position = UDim2.fromOffset(3, 3)
				tIco.Image = "rbxassetid://5144657109"; tIco.ZIndex = tIcoBox.ZIndex + 1; tIco.Parent = tIcoBox
				local tTitle = instanceNew("TextLabel")
				tTitle.BackgroundTransparency = 1; tTitle.Position = UDim2.fromOffset(40, 4); tTitle.Size = UDim2.new(1, -108, 0, 15)
				tTitle.Font = Enum.Font.GothamBold; tTitle.TextSize = 10; tTitle.TextXAlignment = Enum.TextXAlignment.Left
				tTitle.TextTruncate = Enum.TextTruncate.AtEnd; tTitle.TextColor3 = Color3.fromRGB(237, 237, 237)
				tTitle.Text = "Blender Idle"; tTitle.ZIndex = topCard.ZIndex + 1; tTitle.Parent = topCard
				local tSub = instanceNew("TextLabel")
				tSub.BackgroundTransparency = 1; tSub.Position = UDim2.fromOffset(40, 18); tSub.Size = UDim2.new(1, -108, 0, 12)
				tSub.Font = Enum.Font.Gotham; tSub.TextSize = 9; tSub.TextXAlignment = Enum.TextXAlignment.Left
				tSub.TextTruncate = Enum.TextTruncate.AtEnd; tSub.TextColor3 = Color3.fromRGB(165, 165, 165)
				tSub.Text = "Time left: --"; tSub.ZIndex = topCard.ZIndex + 1; tSub.Parent = topCard
				local claimInline = instanceNew("TextButton")
				claimInline.Size = UDim2.fromOffset(58, 22); claimInline.Position = UDim2.new(1, -64, 0.5, -11)
				claimInline.BackgroundColor3 = Color3.fromRGB(42, 42, 42); claimInline.BorderSizePixel = 0
				claimInline.Font = Enum.Font.GothamBold; claimInline.TextSize = 9
				claimInline.TextColor3 = Color3.fromRGB(41, 74, 122); claimInline.Text = "Q: 0"
				claimInline.Active = true; claimInline.ZIndex = topCard.ZIndex + 2; claimInline.Parent = topCard
				local clic = instanceNew("UICorner") clic.CornerRadius = UDim.new(0, 5) clic.Parent = claimInline
				local pTrk = instanceNew("Frame")
				pTrk.BackgroundColor3 = Color3.fromRGB(21, 22, 23); pTrk.BorderSizePixel = 0
				pTrk.Position = UDim2.new(0, 40, 1, -6); pTrk.Size = UDim2.new(1, -110, 0, 3)
				pTrk.ZIndex = topCard.ZIndex + 1; pTrk.Parent = topCard
				local ptrc = instanceNew("UICorner") ptrc.CornerRadius = UDim.new(1, 0) ptrc.Parent = pTrk
				local pFl = instanceNew("Frame")
				pFl.BackgroundColor3 = Color3.fromRGB(41, 74, 122); pFl.BorderSizePixel = 0
				pFl.Size = UDim2.new(0, 0, 1, 0); pFl.ZIndex = pTrk.ZIndex + 1; pFl.Parent = pTrk
				local pflc = instanceNew("UICorner") pflc.CornerRadius = UDim.new(1, 0) pflc.Parent = pFl

				-- Compact action toolbar: Auto & Claim only (Merge/Clear/Full/Ignore stay in full Blender tab)
				local bar = instanceNew("Frame")
				bar.Size = UDim2.new(1, 0, 0, 22); bar.Position = UDim2.fromOffset(0, 46)
				bar.BackgroundTransparency = 1; bar.ZIndex = body.ZIndex + 1; bar.Parent = body
				local barLay = instanceNew("UIListLayout")
				barLay.FillDirection = Enum.FillDirection.Horizontal; barLay.Padding = UDim.new(0, 4); barLay.Parent = bar
				local function _mkActBtn(txt, wFrac, bg, fg)
					local b = instanceNew("TextButton")
					b.Size = UDim2.new(wFrac, -2, 1, 0); b.BackgroundColor3 = bg; b.BorderSizePixel = 0
					b.Font = Enum.Font.GothamBold; b.TextSize = 9; b.TextColor3 = fg; b.Text = txt
					b.Active = true; b.ZIndex = bar.ZIndex + 1; b.Parent = bar
					local c = instanceNew("UICorner") c.CornerRadius = UDim.new(0, 5) c.Parent = b
					return b
				end
				local autoBtn = _mkActBtn("Auto", 0.5, Color3.fromRGB(42, 42, 42), Color3.fromRGB(224, 214, 208))
				local claimBtn = _mkActBtn("Claim", 0.5, Color3.fromRGB(24, 54, 42), Color3.fromRGB(154, 236, 188))

				-- Search recipes (static so focus never breaks)
				local searchBox = instanceNew("TextBox")
				searchBox.Size = UDim2.new(1, 0, 0, 21); searchBox.Position = UDim2.fromOffset(0, 72)
				searchBox.BackgroundColor3 = Color3.fromRGB(21, 22, 23); searchBox.BorderSizePixel = 0
				searchBox.PlaceholderText = "Find recipe to craft..."
				searchBox.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
				searchBox.Text = ""; searchBox.ClearTextOnFocus = false
				searchBox.Font = Enum.Font.Gotham; searchBox.TextSize = 10
				searchBox.TextColor3 = Color3.fromRGB(237, 237, 237)
				searchBox.ZIndex = body.ZIndex + 1; searchBox.Parent = body
				local sbc = instanceNew("UICorner") sbc.CornerRadius = UDim.new(0, 5) sbc.Parent = searchBox
				local sbp = instanceNew("UIPadding") sbp.PaddingLeft = UDim.new(0, 7) sbp.PaddingRight = UDim.new(0, 7) sbp.Parent = searchBox
				local sbs = instanceNew("UIStroke") sbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; sbs.Thickness = 1; sbs.Transparency = 0.55; sbs.Color = Color3.fromRGB(65, 67, 71); sbs.Parent = searchBox

				-- Compact recipe picker
				local pickScroll = instanceNew("ScrollingFrame")
				pickScroll.Size = UDim2.new(1, 0, 0, 68); pickScroll.Position = UDim2.fromOffset(0, 97)
				pickScroll.BackgroundColor3 = Color3.fromRGB(21, 22, 23); pickScroll.BorderSizePixel = 0
				pickScroll.ScrollBarThickness = 3; pickScroll.ScrollBarImageColor3 = Color3.fromRGB(41, 74, 122)
				pickScroll.ScrollBarImageTransparency = 0.45
				pickScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
				pickScroll.CanvasSize = UDim2.new(); pickScroll.ZIndex = body.ZIndex + 1; pickScroll.Parent = body
				local psc = instanceNew("UICorner") psc.CornerRadius = UDim.new(0, 6) psc.Parent = pickScroll
				local psl = instanceNew("UIListLayout") psl.Padding = UDim.new(0, 2) psl.SortOrder = Enum.SortOrder.LayoutOrder psl.Parent = pickScroll
				local psp = instanceNew("UIPadding") psp.PaddingTop = UDim.new(0, 3) psp.PaddingBottom = UDim.new(0, 3) psp.PaddingLeft = UDim.new(0, 3) psp.PaddingRight = UDim.new(0, 3) psp.Parent = pickScroll

				-- Qty + quick presets + Add
				local qtyRow = instanceNew("Frame")
				qtyRow.Size = UDim2.new(1, 0, 0, 22); qtyRow.Position = UDim2.fromOffset(0, 169)
				qtyRow.BackgroundTransparency = 1; qtyRow.ZIndex = body.ZIndex + 1; qtyRow.Parent = body
				local qtyBox = instanceNew("TextBox")
				qtyBox.Size = UDim2.fromOffset(42, 21); qtyBox.Position = UDim2.fromOffset(0, 0)
				qtyBox.BackgroundColor3 = Color3.fromRGB(21, 22, 23); qtyBox.BorderSizePixel = 0
				qtyBox.Text = "1"; qtyBox.ClearTextOnFocus = false
				qtyBox.Font = Enum.Font.GothamBold; qtyBox.TextSize = 10
				qtyBox.TextColor3 = Color3.fromRGB(237, 237, 237)
				qtyBox.ZIndex = qtyRow.ZIndex + 1; qtyBox.Parent = qtyRow
				local qbc = instanceNew("UICorner") qbc.CornerRadius = UDim.new(0, 5) qbc.Parent = qtyBox
				local qbs = instanceNew("UIStroke") qbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; qbs.Thickness = 1; qbs.Transparency = 0.55; qbs.Color = Color3.fromRGB(65, 67, 71); qbs.Parent = qtyBox
				local qPresets = {{"+1", 1}, {"+5", 5}, {"+10", 10}, {"+50", 50}}
				for pi, pr in ipairs(qPresets) do
					local pb = instanceNew("TextButton")
					pb.Size = UDim2.fromOffset(28, 21); pb.Position = UDim2.fromOffset(45 + (pi - 1) * 31, 0)
					pb.BackgroundColor3 = Color3.fromRGB(42, 42, 42); pb.BorderSizePixel = 0
					pb.Font = Enum.Font.GothamBold; pb.TextSize = 9; pb.TextColor3 = Color3.fromRGB(200, 200, 200)
					pb.Text = pr[1]; pb.ZIndex = qtyRow.ZIndex + 1; pb.Parent = qtyRow
					local prc = instanceNew("UICorner") prc.CornerRadius = UDim.new(0, 4) prc.Parent = pb
					pb.Activated:Connect(function()
						qtyVal = math.max(1, (tonumber(qtyBox.Text) or qtyVal) + pr[2])
						qtyBox.Text = tostring(qtyVal)
					end)
				end
				local addBtn = instanceNew("TextButton")
				addBtn.Size = UDim2.new(1, -172, 0, 21); addBtn.Position = UDim2.fromOffset(172, 0)
				addBtn.BackgroundColor3 = Color3.fromRGB(41, 74, 122); addBtn.BorderSizePixel = 0
				addBtn.Font = Enum.Font.GothamBold; addBtn.TextSize = 10
				addBtn.TextColor3 = Color3.fromRGB(237, 237, 237); addBtn.Text = "+ Queue"
				addBtn.ZIndex = qtyRow.ZIndex + 1; addBtn.Parent = qtyRow
				local adbc = instanceNew("UICorner") adbc.CornerRadius = UDim.new(0, 5) adbc.Parent = addBtn

				local qNote = instanceNew("TextLabel")
				qNote.Size = UDim2.new(1, 0, 0, 14); qNote.Position = UDim2.fromOffset(0, 195)
				qNote.BackgroundTransparency = 1; qNote.Font = Enum.Font.GothamMedium; qNote.TextSize = 9
				qNote.TextXAlignment = Enum.TextXAlignment.Left; qNote.TextTruncate = Enum.TextTruncate.AtEnd
				qNote.TextColor3 = Color3.fromRGB(165, 165, 165)
				qNote.Text = "Queue:"; qNote.ZIndex = body.ZIndex + 1; qNote.Parent = body

				local qScroll = instanceNew("ScrollingFrame")
				qScroll.Size = UDim2.new(1, 0, 1, -211); qScroll.Position = UDim2.fromOffset(0, 211)
				qScroll.BackgroundColor3 = Color3.fromRGB(21, 22, 23); qScroll.BorderSizePixel = 0
				qScroll.ScrollBarThickness = 3; qScroll.ScrollBarImageColor3 = Color3.fromRGB(41, 74, 122)
				qScroll.ScrollBarImageTransparency = 0.45
				qScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
				qScroll.CanvasSize = UDim2.new(); qScroll.ZIndex = body.ZIndex + 1; qScroll.Parent = body
				local qsc = instanceNew("UICorner") qsc.CornerRadius = UDim.new(0, 6) qsc.Parent = qScroll
				local qsl = instanceNew("UIListLayout") qsl.Padding = UDim.new(0, 2) qsl.SortOrder = Enum.SortOrder.LayoutOrder qsl.Parent = qScroll
				local qsp = instanceNew("UIPadding") qsp.PaddingTop = UDim.new(0, 3) qsp.PaddingBottom = UDim.new(0, 3) qsp.PaddingLeft = UDim.new(0, 3) qsp.PaddingRight = UDim.new(0, 3) qsp.Parent = qScroll

				local _renderPick, _refreshStatusAndQueue
				local function _doClaim()
					if not api or not api.claim then return end
					noticeText = "Checking blender..."
					noticeCol = Color3.fromRGB(255, 214, 118)
					local ok, msg = api.claim(function(okC, msgC)
						noticeText = tostring(msgC or "")
						noticeCol = okC and Color3.fromRGB(130, 236, 178) or Color3.fromRGB(255, 148, 148)
					end)
					if not ok then
						noticeText = tostring(msg or "Cannot claim")
						noticeCol = Color3.fromRGB(255, 168, 128)
					end
					_refreshStatusAndQueue()
				end

				_renderPick = function()
					for _, ch in ipairs(pickScroll:GetChildren()) do
						if ch:IsA("TextButton") or ch:IsA("TextLabel") then ch:Destroy() end
					end
					if not api then return end
					local q = string.lower((searchBox.Text or ""):match("^%s*(.-)%s*$") or "")
					local recipes = api.getRecipes() or {}
					if not selectedRecipe and recipes[1] then selectedRecipe = recipes[1] end
					local shown = 0
					for _, nm in ipairs(recipes) do
						local dn = api.displayName(nm)
						if q == "" or string.find(string.lower(dn), q, 1, true) or string.find(string.lower(nm), q, 1, true) then
							shown += 1
							local isSel = (selectedRecipe == nm)
							local rb = instanceNew("TextButton")
							rb.Size = UDim2.new(1, -2, 0, 20)
							rb.BackgroundColor3 = isSel and Color3.fromRGB(64, 50, 118) or Color3.fromRGB(18, 23, 34)
							rb.BorderSizePixel = 0; rb.Text = ""; rb.Active = true
							rb.ZIndex = pickScroll.ZIndex + 1; rb.Parent = pickScroll
							local rbc = instanceNew("UICorner") rbc.CornerRadius = UDim.new(0, 4) rbc.Parent = rb
							local icId = api.getIcon(nm)
							if icId then
								local im = instanceNew("ImageLabel")
								im.BackgroundTransparency = 1; im.ScaleType = Enum.ScaleType.Fit
								im.Size = UDim2.fromOffset(14, 14); im.Position = UDim2.fromOffset(4, 3)
								im.Image = icId; im.ZIndex = rb.ZIndex + 1; im.Parent = rb
							end
							local rl = instanceNew("TextLabel")
							rl.BackgroundTransparency = 1; rl.Position = UDim2.fromOffset(icId and 22 or 6, 0)
							rl.Size = UDim2.new(1, -70, 1, 0); rl.Font = isSel and Enum.Font.GothamBold or Enum.Font.GothamMedium
							rl.TextSize = 10; rl.TextXAlignment = Enum.TextXAlignment.Left; rl.TextTruncate = Enum.TextTruncate.AtEnd
							rl.TextColor3 = isSel and Color3.fromRGB(242, 236, 255) or Color3.fromRGB(206, 218, 238)
							rl.Text = dn; rl.ZIndex = rb.ZIndex + 1; rl.Parent = rb
							local dur = api.getDuration(nm, 1)
							if dur then
								local dl = instanceNew("TextLabel")
								dl.BackgroundTransparency = 1; dl.Position = UDim2.new(1, -46, 0, 0); dl.Size = UDim2.fromOffset(42, 20)
								dl.Font = Enum.Font.Gotham; dl.TextSize = 9; dl.TextXAlignment = Enum.TextXAlignment.Right
								dl.TextColor3 = Color3.fromRGB(152, 166, 194); dl.Text = api.fmtTime(dur)
								dl.ZIndex = rb.ZIndex + 1; dl.Parent = rb
							end
							rb.Activated:Connect(function()
								selectedRecipe = nm
								_renderPick()
							end)
						end
					end
					if shown == 0 then
						local em = instanceNew("TextLabel")
						em.Size = UDim2.new(1, -4, 0, 20); em.BackgroundTransparency = 1
						em.Font = Enum.Font.Gotham; em.TextSize = 9; em.TextColor3 = Color3.fromRGB(146, 160, 184)
						em.Text = "No matching recipes"; em.ZIndex = pickScroll.ZIndex + 1; em.Parent = pickScroll
					end
				end

				_refreshStatusAndQueue = function()
					local snap = _G._AtlasBlenderSnap or {statusText = "Time left: --", queueCount = 0, pct = 0}
					local nm = snap.recipe
					tIco.Image = (api and nm and api.getIcon(nm)) or "rbxassetid://5144657109"
					local disp = (api and nm and api.displayName(nm)) or nm or "Idle"
					tTitle.Text = (snap.count and snap.count > 0 and nm) and (disp .. " x" .. tostring(snap.count)) or "Blender Idle"
					tSub.Text = tostring(snap.statusText or "Time left: --")
					local claimReady = false
					if api and api.getClaimState then
						local okCl, rdy = pcall(api.getClaimState)
						if okCl then claimReady = (rdy == true) end
					end
					if claimReady then
						claimInline.Text = "CLAIM!"
						claimInline.BackgroundColor3 = Color3.fromRGB(28, 128, 78)
						claimInline.TextColor3 = Color3.fromRGB(232, 255, 240)
						tcs.Color = Color3.fromRGB(74, 222, 128); tcs.Transparency = 0.25
						claimBtn.BackgroundColor3 = Color3.fromRGB(34, 138, 86)
						claimBtn.TextColor3 = Color3.fromRGB(234, 255, 242)
					else
						claimInline.Text = snap.active and "ACTIVE" or ("Q: " .. tostring(snap.queueCount or 0))
						claimInline.BackgroundColor3 = snap.active and Color3.fromRGB(22, 54, 42) or Color3.fromRGB(42, 42, 42)
						claimInline.TextColor3 = snap.active and Color3.fromRGB(98, 228, 158) or Color3.fromRGB(41, 74, 122)
						tcs.Color = Color3.fromRGB(41, 74, 122); tcs.Transparency = 0.72
						claimBtn.BackgroundColor3 = Color3.fromRGB(24, 52, 42)
						claimBtn.TextColor3 = Color3.fromRGB(154, 236, 188)
					end
					pFl.Size = UDim2.new(math.clamp(tonumber(snap.pct) or 0, 0, 1), 0, 1, 0)
					pFl.BackgroundColor3 = claimReady and Color3.fromRGB(74, 222, 128) or (snap.active and Color3.fromRGB(98, 228, 158) or Color3.fromRGB(41, 74, 122))

					local isAuto = api and api.isAuto() or false
					autoBtn.Text = isAuto and "Auto: ON" or "Auto: OFF"
					autoBtn.BackgroundColor3 = isAuto and Color3.fromRGB(26, 98, 66) or Color3.fromRGB(42, 42, 42)
					autoBtn.TextColor3 = isAuto and Color3.fromRGB(222, 255, 238) or Color3.fromRGB(200, 200, 200)

					for _, ch in ipairs(qScroll:GetChildren()) do
						if ch:IsA("Frame") or ch:IsA("TextLabel") then ch:Destroy() end
					end
					local qList = api and api.getQueue() or {}
					local apiNote = (api and api.getNote) and api.getNote() or ""
					qNote.Text = (noticeText ~= "" and noticeText) or ((apiNote ~= "" and #qList == 0) and apiNote) or ("Queue (" .. tostring(#qList) .. "):")
					qNote.TextColor3 = (noticeText ~= "" and noticeCol) or Color3.fromRGB(152, 168, 196)
					if #qList == 0 then
						local em = instanceNew("TextLabel")
						em.Size = UDim2.new(1, -4, 0, 22); em.BackgroundTransparency = 1
						em.Font = Enum.Font.Gotham; em.TextSize = 9; em.TextColor3 = Color3.fromRGB(138, 152, 178)
						em.Text = "Queue empty — pick a recipe above"; em.ZIndex = qScroll.ZIndex + 1; em.Parent = qScroll
					else
						for _, qr in ipairs(qList) do
							local row = instanceNew("Frame")
							row.Size = UDim2.new(1, -2, 0, 22); row.BackgroundColor3 = Color3.fromRGB(18, 23, 34)
							row.BorderSizePixel = 0; row.ZIndex = qScroll.ZIndex + 1; row.Parent = qScroll
							local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 4) rc.Parent = row
							local icId = api and api.getIcon(qr.name)
							if icId then
								local im = instanceNew("ImageLabel")
								im.BackgroundTransparency = 1; im.ScaleType = Enum.ScaleType.Fit
								im.Size = UDim2.fromOffset(14, 14); im.Position = UDim2.fromOffset(5, 4)
								im.Image = icId; im.ZIndex = row.ZIndex + 1; im.Parent = row
							end
							local rl = instanceNew("TextLabel")
							rl.BackgroundTransparency = 1; rl.Position = UDim2.fromOffset(icId and 23 or 6, 0)
							rl.Size = UDim2.new(1, -56, 1, 0); rl.Font = Enum.Font.GothamMedium; rl.TextSize = 9
							rl.TextXAlignment = Enum.TextXAlignment.Left; rl.TextTruncate = Enum.TextTruncate.AtEnd
							rl.TextColor3 = qr.phase and Color3.fromRGB(136, 240, 186) or Color3.fromRGB(218, 228, 246)
							local durTxt = (qr.dur and api) and (" · " .. api.fmtTime(qr.dur)) or ""
							rl.Text = ((api and api.displayName(qr.name)) or qr.name) .. " x" .. tostring(qr.count) .. durTxt
							rl.ZIndex = row.ZIndex + 1; rl.Parent = row
							local rx = instanceNew("TextButton")
							rx.Size = UDim2.fromOffset(18, 16); rx.Position = UDim2.new(1, -22, 0.5, -8)
							rx.BackgroundColor3 = Color3.fromRGB(58, 32, 42); rx.BorderSizePixel = 0
							rx.Font = Enum.Font.GothamBold; rx.TextSize = 9; rx.TextColor3 = Color3.fromRGB(255, 178, 178)
							rx.Text = "x"; rx.ZIndex = row.ZIndex + 1; rx.Parent = row
							local rxc = instanceNew("UICorner") rxc.CornerRadius = UDim.new(0, 3) rxc.Parent = rx
							rx.Activated:Connect(function()
								if api then
									local ok, msg
									if qr.phase then
										ok, msg = api.cancelActive()
									else
										ok, msg = api.removeAt(qr.idx)
									end
									noticeToken += 1
									local myTok = noticeToken
									noticeText = tostring(msg or "")
									noticeCol = ok and Color3.fromRGB(136, 232, 178) or Color3.fromRGB(255, 152, 148)
									_refreshStatusAndQueue()
									task.delay(2.2, function()
										if noticeToken == myTok and qNote and qNote.Parent then
											noticeText = ""
											_refreshStatusAndQueue()
										end
									end)
								end
							end)
						end
					end
				end

				searchBox:GetPropertyChangedSignal("Text"):Connect(_renderPick)
				autoBtn.Activated:Connect(function()
					if api then api.toggleAuto(not api.isAuto()) end
					_refreshStatusAndQueue()
				end)
				claimBtn.Activated:Connect(_doClaim)
				claimInline.Activated:Connect(function()
					if api and api.getClaimState then
						local okCl, rdy = pcall(api.getClaimState)
						if okCl and rdy then _doClaim() end
					end
				end)
				addBtn.Activated:Connect(function()
					if not api or not selectedRecipe then return end
					local qn = math.max(1, math.floor(tonumber(qtyBox.Text) or qtyVal or 1))
					qtyVal = qn; qtyBox.Text = tostring(qn)
					local ok, msg = api.addOrder(selectedRecipe, qn)
					noticeToken += 1
					local myTok = noticeToken
					noticeText = ok and (api.displayName(selectedRecipe) .. ": " .. msg) or tostring(msg)
					noticeCol = ok and Color3.fromRGB(130, 236, 178) or Color3.fromRGB(255, 148, 148)
					_refreshStatusAndQueue()
					task.delay(2.2, function()
						if noticeToken == myTok and qNote and qNote.Parent then
							noticeText = ""
							_refreshStatusAndQueue()
						end
					end)
				end)

				_renderPick()
				_refreshStatusAndQueue()
				return _refreshStatusAndQueue
			end, anchorBtn, {width = 272, minWidth = 244, minHeight = 250, icon = "rbxassetid://5144657109", pinLabel = "Blender", accent = Color3.fromRGB(41, 74, 122), customLayout = true, liveRefreshSec = 1.0})
		end},
		{id = "dapper", label = "Dapper", tip = "Dapper Bear Shop", icon = "rbxassetid://6083456614", accent = Color3.fromRGB(156, 162, 176), toggle = function(anchorBtn)
			_openMini("Dapper Bear Shop", 380, function(body)
				if t5._dapper and t5._dapper.render then
					t5._dapper.render(body, {
						widthInset = 4,
					})
				end
			end, anchorBtn, {width = 312, minWidth = 258, minHeight = 180, icon = "rbxassetid://6083456614", pinLabel = "Dapper", accent = Color3.fromRGB(156, 162, 176), liveRefreshSec = 1.5})
		end},
		{id = "items", label = "Items", tip = "Items & Stickers", icon = "rbxassetid://15742519363", accent = Color3.fromRGB(238, 192, 68), toggle = function(anchorBtn)
			_openMini("Items Received", 240, function(body, panel, entry)
				local gridScroll = instanceNew("ScrollingFrame")
				gridScroll.Position = UDim2.fromOffset(0, 0); gridScroll.Size = UDim2.new(1, 0, 1, 0)
				gridScroll.BackgroundTransparency = 1; gridScroll.BorderSizePixel = 0
				gridScroll.ScrollBarThickness = 3; gridScroll.ScrollBarImageColor3 = Color3.fromRGB(250, 204, 21)
				gridScroll.ScrollBarImageTransparency = 0.45
				gridScroll.CanvasSize = UDim2.new(); gridScroll.ZIndex = body.ZIndex + 1; gridScroll.Parent = body

				local empLbl = instanceNew("TextLabel")
				empLbl.Size = UDim2.new(1, 0, 0, 28); empLbl.BackgroundTransparency = 1
				empLbl.Font = Enum.Font.Gotham; empLbl.TextSize = 10; empLbl.TextColor3 = Color3.fromRGB(160, 174, 198)
				empLbl.Text = "No item changes yet"; empLbl.ZIndex = gridScroll.ZIndex + 1; empLbl.Parent = gridScroll

				local fmtCnt = _G._AtlasFormatItemCount or function(n) return tostring(math.floor(math.abs(tonumber(n) or 0))) end
				local function _renderGrid()
					for _, ch in ipairs(gridScroll:GetChildren()) do
						if ch:IsA("Frame") then ch:Destroy() end
					end
					local list = (_G._AtlasGetItemsSnapshot and _G._AtlasGetItemsSnapshot()) or {}
					empLbl.Visible = (#list == 0)
					local viewW = (gridScroll.AbsoluteSize.X > 10 and gridScroll.AbsoluteSize.X) or ((panel.Size.X.Offset > 0 and panel.Size.X.Offset - 14) or 270)
					local cols = math.clamp(math.floor(viewW / 98), 2, 4)
					local rowH, gap = 28, 4
					for i, it in ipairs(list) do
						local colIdx = (i - 1) % cols
						local rowIdx = (i - 1) // cols
						local isPos = (tonumber(it.count) or 0) > 0
						local accent = it.isSticker and Color3.fromRGB(255, 214, 96) or (isPos and Color3.fromRGB(98, 226, 158) or Color3.fromRGB(255, 118, 108))
						local box = instanceNew("Frame")
						box.BorderSizePixel = 0
						box.Size = UDim2.new(1 / cols, -gap, 0, rowH)
						box.Position = UDim2.new(colIdx / cols, 0, 0, rowIdx * (rowH + gap))
						box.BackgroundColor3 = it.isSticker and Color3.fromRGB(50, 40, 16) or (isPos and Color3.fromRGB(18, 42, 32) or Color3.fromRGB(46, 22, 26))
						box.BackgroundTransparency = it.isSticker and 0.06 or 0.1
						box.ZIndex = gridScroll.ZIndex + 1; box.Parent = gridScroll
						local bc = instanceNew("UICorner") bc.CornerRadius = UDim.new(0, 5) bc.Parent = box
						local bs = instanceNew("UIStroke")
						bs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; bs.Thickness = 1
						bs.Color = accent; bs.Transparency = 0.45; bs.Parent = box

						local icoHold = instanceNew("Frame")
						icoHold.BackgroundTransparency = 1; icoHold.Size = UDim2.fromOffset(20, 20); icoHold.Position = UDim2.fromOffset(4, 4)
						icoHold.ZIndex = box.ZIndex + 1; icoHold.Parent = box
						if it.isSticker then
							local sTex = it.icon or (_G._AtlasResolveStickerIcon and _G._AtlasResolveStickerIcon(it.name)) or "rbxassetid://15742519363"
							local sCol = it.rimColor or (_G._AtlasGetStickerTokenColor and _G._AtlasGetStickerTokenColor(it.name)) or Color3.fromRGB(246, 206, 98)
							if _G._AtlasRenderFrontToken then
								_G._AtlasRenderFrontToken(icoHold, sTex, 0, 0, 20, sCol, icoHold.ZIndex + 1)
							else
								local sImg = instanceNew("ImageLabel")
								sImg.BackgroundTransparency = 1; sImg.ScaleType = Enum.ScaleType.Fit
								sImg.Size = UDim2.fromScale(1, 1); sImg.Image = sTex
								sImg.ZIndex = icoHold.ZIndex + 1; sImg.Parent = icoHold
							end
						elseif _G._AtlasRenderItemIcon and it.key then
							pcall(_G._AtlasRenderItemIcon, icoHold, it.key, 0, 0, 20)
							for _, d in ipairs(icoHold:GetDescendants()) do
								if d:IsA("GuiObject") then d.ZIndex = icoHold.ZIndex + 1 end
							end
						elseif it.icon then
							local img = instanceNew("ImageLabel")
							img.BackgroundTransparency = 1; img.ScaleType = Enum.ScaleType.Fit
							img.Size = UDim2.fromScale(1, 1); img.Image = it.icon
							img.ZIndex = icoHold.ZIndex + 1; img.Parent = icoHold
						end
						local tl = instanceNew("TextLabel")
						tl.BackgroundTransparency = 1; tl.Position = UDim2.fromOffset(27, 1); tl.Size = UDim2.new(1, -30, 1, -2)
						tl.Font = Enum.Font.GothamBold; tl.TextSize = 9; tl.TextWrapped = true
						tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextYAlignment = Enum.TextYAlignment.Center
						tl.TextTruncate = Enum.TextTruncate.AtEnd; tl.TextColor3 = accent
						local prefix = it.isSticker and "x" or (isPos and "x" or "-x")
						tl.Text = prefix .. fmtCnt(it.count) .. " " .. tostring(it.name or "")
						tl.ZIndex = box.ZIndex + 1; tl.Parent = box
					end
					local totalRows = math.ceil(#list / cols)
					gridScroll.CanvasSize = UDim2.fromOffset(0, totalRows * (rowH + gap))
				end
				entry.onResize = _renderGrid
				_renderGrid()
				return _renderGrid
			end, anchorBtn, {width = 292, minWidth = 220, minHeight = 150, icon = "rbxassetid://15742519363", pinLabel = "Items", accent = Color3.fromRGB(238, 192, 68), customLayout = true, liveRefreshSec = 1.0})
		end},
		{id = "sb", label = "Stick Bug", tip = "Stick Bug Mini", icon = "rbxassetid://134696927769330", accent = Color3.fromRGB(132, 204, 22), toggle = function(anchorBtn)
			_openMini("Stick Bug Mini", 156, function(body)
				local sb = t12.stickbug or {}
				local items = {
					{"Enable", "sb_enabled", "enabled"},
					{"Auto Spawn", "sb_spawn", "spawn"},
					{"Destroy Totems", "sb_totem", "totem"},
					{"Collect Loot", "sb_loot", "loot"},
				}
				for _, it in ipairs(items) do
					_miniToggleBtn(body, it[1], sb[it[3] ] == true, function()
						if t8.combat and t8.combat[it[2] ] then
							t5.ToggleSwitch(t8.combat[it[2] ], not sb[it[3] ])
						end
						local e = _openMinis["Stick Bug"]; if e and e.refresh then pcall(e.refresh) end
					end, Color3.fromRGB(132, 204, 22))
				end
			end, anchorBtn, {width = 236, icon = "rbxassetid://134696927769330", pinLabel = "Stick Bug", accent = Color3.fromRGB(132, 204, 22)})
		end},
		{id = "console", label = "Console", tip = "Atlas Console", icon = "rbxassetid://11804999942", accent = Color3.fromRGB(41, 74, 122), toggle = function()
			if t6 and t6.main then
				local nextOn = not t6.main.Visible
				t6.main.Visible = nextOn
				if t8.debug and t8.debug.console then pcall(t5.ToggleSwitch, t8.debug.console, nextOn, true) end
				if _renderTopPins then pcall(_renderTopPins) end
			end
		end},
	}
	local pinNames = {}
	for _, pd in ipairs(pinDefs) do table.insert(pinNames, pd.label) end
	v3820("Pinned Top-Bar Actions", pinFolder, pinNames, nil, function()
		if _renderTopPins then _renderTopPins() end
	end, t12.options, "pinnedActions", {Multiple = true})
	v3818("Enable Top-Right Smart Search", pinFolder, function()
		if _renderTopPins then _renderTopPins() end
	end, t12.options, "smartSearchEnabled")
	t5.ToggleFolder(pinFolder, true)
	local topBar = u32 and u32:FindFirstChild("Bar")
	local pinHolder, searchHolder, searchResults
	if topBar then
		pinHolder = instanceNew("Frame")
		pinHolder.Name = "AtlasPinnedBar"
		pinHolder.BackgroundTransparency = 1
		pinHolder.ClipsDescendants = true
		pinHolder.Size = UDim2.new(1, - 370, 0, 20)
		pinHolder.Position = UDim2.fromOffset(92, 2.5)
		pinHolder.ZIndex = 10
		pinHolder.Active = false
		pinHolder.Parent = topBar
		local pl = instanceNew("UIListLayout")
		pl.FillDirection = Enum.FillDirection.Horizontal
		pl.Padding = UDim.new(0, 4)
		pl.VerticalAlignment = Enum.VerticalAlignment.Center
		pl.Parent = pinHolder
		-- Fast Save + Fast Config Finder/Apply buttons on top bar
		local fastSaveBtn = instanceNew("TextButton")
		fastSaveBtn.Name = "AtlasFastSaveBtn"
		fastSaveBtn.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
		fastSaveBtn.BackgroundTransparency = 0.08
		fastSaveBtn.BorderSizePixel = 0
		fastSaveBtn.Size = UDim2.fromOffset(40, 17)
		fastSaveBtn.Position = UDim2.new(1, - 274, 0, 4)
		fastSaveBtn.Font = Enum.Font.GothamBold
		fastSaveBtn.TextSize = 10
		fastSaveBtn.TextColor3 = Color3.fromRGB(237, 237, 237)
		fastSaveBtn.Text = "Save"
		fastSaveBtn.Active = true
		fastSaveBtn.ZIndex = 12
		fastSaveBtn.Parent = topBar
		local fsC = instanceNew("UICorner") fsC.CornerRadius = UDim.new(0, 4) fsC.Parent = fastSaveBtn
		local _saveFlashTok = 0
		local function _flashFastSave(ok, label)
			_saveFlashTok += 1
			local tok = _saveFlashTok
			fastSaveBtn.Text = label or (ok and "Saved!" or "Err")
			fastSaveBtn.BackgroundColor3 = ok and Color3.fromRGB(52, 148, 92) or Color3.fromRGB(168, 42, 42)
			task.delay(1.15, function()
				if _saveFlashTok == tok and fastSaveBtn and fastSaveBtn.Parent then
					fastSaveBtn.Text = "Save"
					fastSaveBtn.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
				end
			end)
		end
		local function _triggerFastSave()
			local api = _G.AtlasConfigApi
			if not api then
				if _G.AtlasSavePreset then
					_G.AtlasSavePreset(true)
					_flashFastSave(true, "Saved!")
				else
					_flashFastSave(false, "N/A")
				end
				return
			end
			local ok = api.fastSave(nil, false)
			_flashFastSave(ok, ok and "Saved!" or "Err")
		end
		fastSaveBtn.Activated:Connect(_triggerFastSave)

		local fastCfgBtn = instanceNew("TextButton")
		fastCfgBtn.Name = "AtlasFastCfgBtn"
		fastCfgBtn.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
		fastCfgBtn.BackgroundTransparency = 0
		fastCfgBtn.BorderSizePixel = 0
		fastCfgBtn.Size = UDim2.fromOffset(38, 17)
		fastCfgBtn.Position = UDim2.new(1, - 230, 0, 4)
		fastCfgBtn.Font = Enum.Font.GothamBold
		fastCfgBtn.TextSize = 10
		fastCfgBtn.TextColor3 = Color3.fromRGB(237, 237, 237)
		fastCfgBtn.Text = "Cfg"
		fastCfgBtn.Active = true
		fastCfgBtn.ZIndex = 12
		fastCfgBtn.Parent = topBar
		local fcC = instanceNew("UICorner") fcC.CornerRadius = UDim.new(0, 4) fcC.Parent = fastCfgBtn
		local fcS = instanceNew("UIStroke") fcS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border fcS.Color = Color3.fromRGB(65, 67, 71) fcS.Transparency = 0.25 fcS.Thickness = 1 fcS.Parent = fastCfgBtn

		searchHolder = instanceNew("TextBox")
		searchHolder.Name = "AtlasSmartSearch"
		searchHolder.PlaceholderText = "Search..."
		searchHolder.Text = ""
		searchHolder.ClearTextOnFocus = false
		searchHolder.Font = Enum.Font.Gotham
		searchHolder.TextSize = 11
		searchHolder.TextColor3 = Color3.fromRGB(237, 237, 237)
		searchHolder.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		searchHolder.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		searchHolder.BackgroundTransparency = 0.08
		searchHolder.BorderSizePixel = 0
		searchHolder.Size = UDim2.fromOffset(106, 17)
		searchHolder.Position = UDim2.new(1, - 188, 0, 4)
		searchHolder.Active = true
		searchHolder.ZIndex = 12
		searchHolder.Parent = topBar
		local sc = instanceNew("UICorner")
		sc.CornerRadius = UDim.new(0, 4)
		sc.Parent = searchHolder
		local shS = instanceNew("UIStroke")
		shS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		shS.Color = Color3.fromRGB(65, 67, 71)
		shS.Transparency = 0.45
		shS.Thickness = 1
		shS.Parent = searchHolder
		searchResults = instanceNew("ScrollingFrame")
		searchResults.Name = "AtlasSmartSearchResults"
		searchResults.Visible = false
		searchResults.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
		searchResults.BorderSizePixel = 0
		searchResults.Size = UDim2.fromOffset(220, 180)
		searchResults.Position = UDim2.new(1, - 224, 0, 28)
		searchResults.ScrollBarThickness = 4
		searchResults.ScrollBarImageColor3 = Color3.fromRGB(65, 67, 71)
		searchResults.AutomaticCanvasSize = Enum.AutomaticSize.Y
		searchResults.CanvasSize = UDim2.new()
		searchResults.Active = true
		searchResults.ZIndex = 30
		searchResults.Parent = ScreenGui or u32
		local srC = instanceNew("UICorner")
		srC.CornerRadius = UDim.new(0, 6)
		srC.Parent = searchResults
		local srS = instanceNew("UIStroke")
		srS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		srS.Color = Color3.fromRGB(65, 67, 71)
		srS.Transparency = 0.3
		srS.Thickness = 1
		srS.Parent = searchResults
		local srL = instanceNew("UIListLayout")
		srL.SortOrder = Enum.SortOrder.LayoutOrder
		srL.Padding = UDim.new(0, 2)
		srL.Parent = searchResults
		local srPad = instanceNew("UIPadding")
		srPad.PaddingTop = UDim.new(0, 3)
		srPad.PaddingBottom = UDim.new(0, 3)
		srPad.PaddingLeft = UDim.new(0, 3)
		srPad.PaddingRight = UDim.new(0, 3)
		srPad.Parent = searchResults
		local clearSearchBtn = instanceNew("TextButton")
		clearSearchBtn.Name = "ClearSearch"
		clearSearchBtn.AutoButtonColor = false
		clearSearchBtn.BackgroundTransparency = 1
		clearSearchBtn.Font = Enum.Font.GothamBold
		clearSearchBtn.Text = "×"
		clearSearchBtn.TextColor3 = Color3.fromRGB(176, 174, 204)
		clearSearchBtn.TextSize = 13
		clearSearchBtn.Position = UDim2.new(1, - 16, 0, 0)
		clearSearchBtn.Size = UDim2.fromOffset(15, 17)
		clearSearchBtn.Visible = false
		clearSearchBtn.ZIndex = 13
		clearSearchBtn.Parent = searchHolder
		local function _syncSearchPos()
			if not (searchResults and searchResults.Parent and topBar and topBar.Parent) then return end
			local _sc = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(searchResults.Parent)) or 1
			local bp = topBar.AbsolutePosition / _sc
			local bs = topBar.AbsoluteSize / _sc
			searchResults.Position = UDim2.fromOffset(bp.X + bs.X - 224, bp.Y + bs.Y + 3)
		end
		_syncSearchPos()
		local _srPosC = topBar:GetPropertyChangedSignal("AbsolutePosition"):Connect(_syncSearchPos)
		local _srSizC = topBar:GetPropertyChangedSignal("AbsoluteSize"):Connect(_syncSearchPos)
		searchResults.Destroying:Once(function()
			if _srPosC then pcall(_srPosC.Disconnect, _srPosC); _srPosC = nil end
			if _srSizC then pcall(_srSizC.Disconnect, _srSizC); _srSizC = nil end
		end)
		_G._AtlasOnUiScaleChanged = _G._AtlasOnUiScaleChanged or {}
		table.insert(_G._AtlasOnUiScaleChanged, _syncSearchPos)

		-- Fast Config Finder & Apply popup (under Cfg button)
		do
			local cfgPopup = instanceNew("Frame")
			cfgPopup.Name = "AtlasFastConfigPopup"
			cfgPopup.Visible = false
			cfgPopup.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
			cfgPopup.BorderSizePixel = 0
			cfgPopup.Size = UDim2.fromOffset(244, 248)
			cfgPopup.Active = true
			cfgPopup.ZIndex = 35
			cfgPopup.Parent = ScreenGui or u32
			local cpC = instanceNew("UICorner") cpC.CornerRadius = UDim.new(0, 6) cpC.Parent = cfgPopup
			local cpS = instanceNew("UIStroke") cpS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border cpS.Color = Color3.fromRGB(65, 67, 71) cpS.Transparency = 0.25 cpS.Thickness = 1 cpS.Parent = cfgPopup

			local function _syncCfgPos()
				if not (cfgPopup and cfgPopup.Parent and topBar and topBar.Parent) then return end
				local _sc = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(cfgPopup.Parent)) or 1
				local bp = topBar.AbsolutePosition / _sc
				local bs = topBar.AbsoluteSize / _sc
				cfgPopup.Position = UDim2.fromOffset(math.max(4, bp.X + bs.X - 260), bp.Y + bs.Y + 3)
			end
			_syncCfgPos()
			table.insert(_G._AtlasOnUiScaleChanged, _syncCfgPos)
			local _cfPosC = topBar:GetPropertyChangedSignal("AbsolutePosition"):Connect(_syncCfgPos)
			local _cfSizC = topBar:GetPropertyChangedSignal("AbsoluteSize"):Connect(_syncCfgPos)
			cfgPopup.Destroying:Once(function()
				if _cfPosC then pcall(_cfPosC.Disconnect, _cfPosC); _cfPosC = nil end
				if _cfSizC then pcall(_cfSizC.Disconnect, _cfSizC); _cfSizC = nil end
			end)

			local hdr = instanceNew("TextLabel")
			hdr.BackgroundTransparency = 1
			hdr.Position = UDim2.fromOffset(8, 5)
			hdr.Size = UDim2.new(1, - 34, 0, 16)
			hdr.Font = Enum.Font.GothamBold
			hdr.TextSize = 11
			hdr.TextXAlignment = Enum.TextXAlignment.Left
			hdr.TextTruncate = Enum.TextTruncate.AtEnd
			hdr.TextColor3 = Color3.fromRGB(237, 237, 237)
			hdr.Text = "Fast Config"
			hdr.ZIndex = 36
			hdr.Parent = cfgPopup

			local closeBtn = instanceNew("TextButton")
			closeBtn.BackgroundTransparency = 1
			closeBtn.Position = UDim2.new(1, - 22, 0, 4)
			closeBtn.Size = UDim2.fromOffset(18, 18)
			closeBtn.Font = Enum.Font.GothamBold
			closeBtn.TextSize = 13
			closeBtn.TextColor3 = Color3.fromRGB(176, 174, 204)
			closeBtn.Text = "×"
			closeBtn.ZIndex = 36
			closeBtn.Parent = cfgPopup
			closeBtn.Activated:Connect(function() cfgPopup.Visible = false end)

			local cfgSearch = instanceNew("TextBox")
			cfgSearch.PlaceholderText = "Find config... (Enter = Apply)"
			cfgSearch.Text = ""
			cfgSearch.ClearTextOnFocus = false
			cfgSearch.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
			cfgSearch.BorderSizePixel = 0
			cfgSearch.Position = UDim2.fromOffset(7, 25)
			cfgSearch.Size = UDim2.new(1, - 14, 0, 22)
			cfgSearch.Font = Enum.Font.Gotham
			cfgSearch.TextSize = 11
			cfgSearch.TextColor3 = Color3.fromRGB(237, 237, 237)
			cfgSearch.PlaceholderColor3 = Color3.fromRGB(142, 118, 110)
			cfgSearch.ZIndex = 36
			cfgSearch.Parent = cfgPopup
			local csC = instanceNew("UICorner") csC.CornerRadius = UDim.new(0, 4) csC.Parent = cfgSearch
			local csS = instanceNew("UIStroke") csS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border csS.Color = Color3.fromRGB(65, 67, 71) csS.Transparency = 0.5 csS.Thickness = 1 csS.Parent = cfgSearch
			local csP = instanceNew("UIPadding") csP.PaddingLeft = UDim.new(0, 6) csP.PaddingRight = UDim.new(0, 6) csP.Parent = cfgSearch

			local cfgList = instanceNew("ScrollingFrame")
			cfgList.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
			cfgList.BorderSizePixel = 0
			cfgList.Position = UDim2.fromOffset(7, 51)
			cfgList.Size = UDim2.new(1, - 14, 1, - 84)
			cfgList.ScrollBarThickness = 4
			cfgList.ScrollBarImageColor3 = Color3.fromRGB(65, 67, 71)
			cfgList.AutomaticCanvasSize = Enum.AutomaticSize.Y
			cfgList.CanvasSize = UDim2.new()
			cfgList.ZIndex = 36
			cfgList.Parent = cfgPopup
			local clC = instanceNew("UICorner") clC.CornerRadius = UDim.new(0, 4) clC.Parent = cfgList
			local clLay = instanceNew("UIListLayout") clLay.Padding = UDim.new(0, 2) clLay.Parent = cfgList
			local clPad = instanceNew("UIPadding") clPad.PaddingTop = UDim.new(0, 3) clPad.PaddingBottom = UDim.new(0, 3) clPad.PaddingLeft = UDim.new(0, 3) clPad.PaddingRight = UDim.new(0, 3) clPad.Parent = cfgList

			local saveNameBox = instanceNew("TextBox")
			saveNameBox.PlaceholderText = "Save name (blank = overwrite)"
			saveNameBox.Text = ""
			saveNameBox.ClearTextOnFocus = false
			saveNameBox.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
			saveNameBox.BorderSizePixel = 0
			saveNameBox.Position = UDim2.new(0, 7, 1, - 28)
			saveNameBox.Size = UDim2.new(1, - 68, 0, 22)
			saveNameBox.Font = Enum.Font.Gotham
			saveNameBox.TextSize = 10
			saveNameBox.TextColor3 = Color3.fromRGB(237, 237, 237)
			saveNameBox.PlaceholderColor3 = Color3.fromRGB(142, 118, 110)
			saveNameBox.ZIndex = 36
			saveNameBox.Parent = cfgPopup
			local snC = instanceNew("UICorner") snC.CornerRadius = UDim.new(0, 4) snC.Parent = saveNameBox
			local snS = instanceNew("UIStroke") snS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border snS.Color = Color3.fromRGB(65, 67, 71) snS.Transparency = 0.5 snS.Thickness = 1 snS.Parent = saveNameBox
			local snP = instanceNew("UIPadding") snP.PaddingLeft = UDim.new(0, 6) snP.PaddingRight = UDim.new(0, 6) snP.Parent = saveNameBox

			local saveAsBtn = instanceNew("TextButton")
			saveAsBtn.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
			saveAsBtn.BorderSizePixel = 0
			saveAsBtn.Position = UDim2.new(1, - 57, 1, - 28)
			saveAsBtn.Size = UDim2.fromOffset(50, 22)
			saveAsBtn.Font = Enum.Font.GothamBold
			saveAsBtn.TextSize = 10
			saveAsBtn.TextColor3 = Color3.fromRGB(237, 237, 237)
			saveAsBtn.Text = "Save"
			saveAsBtn.ZIndex = 36
			saveAsBtn.Parent = cfgPopup
			local saC = instanceNew("UICorner") saC.CornerRadius = UDim.new(0, 4) saC.Parent = saveAsBtn

			local _topMatchCfg = nil
			local function _renderCfgList()
				local api = _G.AtlasConfigApi
				local active = api and api.getActiveName() or u62 or "?"
				hdr.Text = "Fast Config  •  " .. tostring(active)
				for _, ch in ipairs(cfgList:GetChildren()) do
					if ch:IsA("TextButton") or ch:IsA("TextLabel") then ch:Destroy() end
				end
				_topMatchCfg = nil
				local q = string.lower((cfgSearch.Text or ""):match("^%s*(.-)%s*$") or "")
				local names = api and api.listConfigs() or {}
				local shown = 0
				for _, nm in ipairs(names) do
					if q == "" or string.find(string.lower(nm), q, 1, true) then
						shown += 1
						if not _topMatchCfg then _topMatchCfg = nm end
						local isAct = (nm == active)
						local row = instanceNew("TextButton")
						row.Size = UDim2.new(1, - 4, 0, 22)
						row.BackgroundColor3 = isAct and Color3.fromRGB(56, 24, 22) or Color3.fromRGB(24, 19, 21)
						row.BorderSizePixel = 0
						row.Font = isAct and Enum.Font.GothamBold or Enum.Font.GothamMedium
						row.TextSize = 11
						row.TextXAlignment = Enum.TextXAlignment.Left
						row.TextTruncate = Enum.TextTruncate.AtEnd
						row.TextColor3 = isAct and Color3.fromRGB(248, 212, 186) or Color3.fromRGB(224, 214, 208)
						row.Text = isAct and ("  ● " .. nm .. "  (reload)") or ("  " .. nm)
						row.ZIndex = 37
						row.Parent = cfgList
						local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 4) rc.Parent = row
						row.Activated:Connect(function()
							if not api then return end
							local ok = api.fastApply(nm, true, false)
							if ok then
								_renderCfgList()
								cfgPopup.Visible = false
								_flashFastSave(true, "Loaded")
							end
						end)
					end
				end
				if shown == 0 then
					local emp = instanceNew("TextLabel")
					emp.Size = UDim2.new(1, - 4, 0, 24)
					emp.BackgroundTransparency = 1
					emp.Font = Enum.Font.Gotham
					emp.TextSize = 10
					emp.TextColor3 = Color3.fromRGB(165, 165, 165)
					emp.Text = "No matching configs"
					emp.ZIndex = 37
					emp.Parent = cfgList
				end
			end
			local function _doSaveFromPopup()
				local api = _G.AtlasConfigApi
				if not api then return end
				local rawNm = (saveNameBox.Text or ""):match("^%s*(.-)%s*$") or ""
				local ok = api.fastSave(rawNm ~= "" and rawNm or nil, false)
				if ok then
					saveNameBox.Text = ""
					_renderCfgList()
					_flashFastSave(true, "Saved!")
				else
					_flashFastSave(false, "Err")
				end
			end
			cfgSearch:GetPropertyChangedSignal("Text"):Connect(_renderCfgList)
			cfgSearch.FocusLost:Connect(function(enterPressed)
				if enterPressed and _topMatchCfg and _G.AtlasConfigApi then
					local ok = _G.AtlasConfigApi.fastApply(_topMatchCfg, true, false)
					if ok then
						_renderCfgList()
						cfgPopup.Visible = false
						_flashFastSave(true, "Loaded")
					end
				end
			end)
			saveAsBtn.Activated:Connect(_doSaveFromPopup)
			saveNameBox.FocusLost:Connect(function(enterPressed)
				if enterPressed then _doSaveFromPopup() end
			end)
			fastCfgBtn.Activated:Connect(function()
				if searchResults then searchResults.Visible = false end
				local nextVis = not cfgPopup.Visible
				cfgPopup.Visible = nextVis
				if nextVis then
					_syncCfgPos()
					cfgSearch.Text = ""
					_renderCfgList()
					task.defer(function()
						if cfgPopup.Visible and cfgSearch and cfgSearch.Parent then
							pcall(function() cfgSearch:CaptureFocus() end)
						end
					end)
				end
			end)
			if u32 then
				u32:GetPropertyChangedSignal("Visible"):Connect(function()
					if u32 and not u32.Visible then
						if searchResults then searchResults.Visible = false end
						if cfgPopup then cfgPopup.Visible = false end
					end
				end)
			end
			if UserInputService and UserInputService.KeyboardEnabled then
				t10:Add("fastSaveKeybind", UserInputService.InputBegan:Connect(function(input, gameProcessed)
					if gameProcessed or UserInputService:GetFocusedTextBox() then return end
					if not (u32 and u32.Visible) then return end
					if input.KeyCode == Enum.KeyCode.S then
						local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
						if ctrl then
							_triggerFastSave()
						end
					end
				end))
			end
		end

		local searchMatches = {}
		local searchButtons = {}
		local selectedSearchIndex = 1
		local _featureTabAliases = {
			Planters = "Nectars planters",
			RBC = "Robo Bear rbc",
			Webhook = "Integrations discord",
			Config = "Settings customize debug",
			["Session Info"] = "Session hive goals stats items",
			Debug = "Settings config customize movement",
		}
		local function _updateSearchSelection()
			for idx, btn in ipairs(searchButtons) do
				local active = idx == selectedSearchIndex
				if btn:GetAttribute("_BaseTrans") then
					btn.BackgroundTransparency = active and 0 or btn:GetAttribute("_BaseTrans")
				else
					btn.BackgroundTransparency = active and 0.12 or 1
				end
				if active and btn:GetAttribute("_ActiveCol") then
					btn.BackgroundColor3 = btn:GetAttribute("_ActiveCol")
				elseif btn:GetAttribute("_BaseCol") then
					btn.BackgroundColor3 = btn:GetAttribute("_BaseCol")
				end
			end
			local btn = searchButtons[selectedSearchIndex]
			if btn and searchResults and searchResults.Visible then
				task.defer(function()
					if not (btn and btn.Parent and searchResults and searchResults.Parent) then return end
					local _sc = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(searchResults)) or 1
					local top = (btn.AbsolutePosition.Y - searchResults.AbsolutePosition.Y) / _sc + searchResults.CanvasPosition.Y
					local bottom = top + btn.AbsoluteSize.Y / _sc
					if top < searchResults.CanvasPosition.Y then
						searchResults.CanvasPosition = Vector2.new(0, math.max(0, top))
					elseif bottom > searchResults.CanvasPosition.Y + searchResults.AbsoluteWindowSize.Y / _sc then
						searchResults.CanvasPosition = Vector2.new(0, math.max(0, bottom - searchResults.AbsoluteWindowSize.Y / _sc))
					end
				end)
			end
		end
		local function _closeSmartSearch(clearText)
			if searchResults then searchResults.Visible = false end
			if clearText and searchHolder then
				searchHolder.Text = ""
			end
		end
		local function _buildFolderLookup()
			local map = {}
			for fKey, fObj in pairs(t5._folders or {}) do
				local tName, fTitle = tostring(fKey):match("^(.-)::(.*)$")
				if not fTitle then
					fTitle = tostring(fKey)
					tName = fObj and fObj.Instance and fObj.Instance.Parent and t5._folderTab and t5._folderTab[fObj.Instance.Parent]
				end
				if fObj and tName then
					local tabInfo = t5._tabs and t5._tabs[tName]
					local isHiddenAlias = tabInfo and tabInfo.button and tabInfo.button.Visible == false
					if not map[fObj] or not isHiddenAlias then
						map[fObj] = { Tab = tName, FolderName = fTitle, FolderApi = fObj, TabInfo = tabInfo }
					end
				end
			end
			return map
		end
		local function _selectFeatureEntry(entry)
			_closeSmartSearch(true)
			if searchHolder then
				pcall(function() searchHolder:ReleaseFocus() end)
			end
			if entry.Tab and t5.OpenTab then
				pcall(t5.OpenTab, entry.Tab, entry.FolderName)
			elseif entry.TabInfo and entry.TabInfo.activate then
				pcall(entry.TabInfo.activate)
			end
			if entry.FolderApi and not entry.FolderApi.Open and t5.ToggleFolder then
				pcall(t5.ToggleFolder, entry.FolderApi, true, true)
			end
			if entry.Row and not entry.IsTab then
				local targetRow = entry.Row
				task.spawn(function()
					task.wait(0.16)
					if not (targetRow and targetRow.Parent) then return end
					local sc = targetRow.Parent
					while sc and not sc:IsA("ScrollingFrame") do
						sc = sc.Parent
					end
					if sc and sc:IsA("ScrollingFrame") then
						local _s = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(sc)) or 1
						local top = (targetRow.AbsolutePosition.Y - sc.AbsolutePosition.Y) / _s + sc.CanvasPosition.Y - 18
						local maxTop = math.max(0, sc.AbsoluteCanvasSize.Y / _s - sc.AbsoluteWindowSize.Y / _s)
						sc.CanvasPosition = Vector2.new(0, math.clamp(top, 0, maxTop))
					end
					local old = targetRow:FindFirstChild("GlobalSearchHighlight")
					if old then old:Destroy() end
					local hl = instanceNew("UIStroke")
					hl.Name = "GlobalSearchHighlight"
					hl.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					hl.Color = Color3.fromRGB(113, 174, 255)
					hl.Thickness = 1.5
					hl.Transparency = 0.05
					hl.Parent = targetRow
					TweenService:Create(hl, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						Transparency = 1
					}):Play()
					task.delay(1.6, function()
						if hl and hl.Parent == targetRow then hl:Destroy() end
					end)
				end)
			end
		end
		local function _addResultButton(order, titleText, routeText, onSelect, baseCol, activeCol, baseTrans, titleCol, routeCol)
			local btn = instanceNew("TextButton")
			btn.Name = "SearchResult"
			btn.AutoButtonColor = false
			btn.BackgroundColor3 = baseCol or Color3.fromRGB(41, 74, 122)
			btn.BackgroundTransparency = baseTrans or 1
			btn.BorderSizePixel = 0
			btn.Size = UDim2.new(1, - 2, 0, 29)
			btn.Text = ""
			btn.LayoutOrder = order
			btn.Active = true
			btn.ZIndex = 31
			btn:SetAttribute("_BaseTrans", baseTrans or 1)
			btn:SetAttribute("_BaseCol", baseCol or Color3.fromRGB(41, 74, 122))
			btn:SetAttribute("_ActiveCol", activeCol or Color3.fromRGB(41, 74, 122))
			btn.Parent = searchResults
			local bc = instanceNew("UICorner")
			bc.CornerRadius = UDim.new(0, 3)
			bc.Parent = btn
			local tLbl = instanceNew("TextLabel")
			tLbl.BackgroundTransparency = 1
			tLbl.Font = Enum.Font.GothamSemibold
			tLbl.Text = tostring(titleText)
			tLbl.TextColor3 = titleCol or Color3.fromRGB(238, 243, 250)
			tLbl.TextSize = 11
			tLbl.TextXAlignment = Enum.TextXAlignment.Left
			tLbl.TextTruncate = Enum.TextTruncate.AtEnd
			tLbl.Position = UDim2.fromOffset(7, 1)
			tLbl.Size = UDim2.new(1, - 14, 0, 14)
			tLbl.ZIndex = 32
			tLbl.Parent = btn
			local rLbl = instanceNew("TextLabel")
			rLbl.BackgroundTransparency = 1
			rLbl.Font = Enum.Font.Gotham
			rLbl.Text = tostring(routeText)
			rLbl.TextColor3 = routeCol or Color3.fromRGB(152, 174, 204)
			rLbl.TextSize = 9
			rLbl.TextXAlignment = Enum.TextXAlignment.Left
			rLbl.TextTruncate = Enum.TextTruncate.AtEnd
			rLbl.Position = UDim2.fromOffset(7, 14)
			rLbl.Size = UDim2.new(1, - 14, 0, 12)
			rLbl.ZIndex = 32
			rLbl.Parent = btn
			local _did = false
			local function _fire()
				if _did then return end
				_did = true
				onSelect()
			end
			btn.MouseEnter:Connect(function()
				selectedSearchIndex = order
				_updateSearchSelection()
			end)
			btn.MouseButton1Down:Connect(_fire)
			btn.Activated:Connect(_fire)
			table.insert(searchButtons, btn)
			table.insert(searchMatches, _fire)
		end
		local function _runSmartSearch()
			local q = string.lower((searchHolder.Text or ""):match("^%s*(.-)%s*$") or "")
			if clearSearchBtn then
				clearSearchBtn.Visible = q ~= ""
			end
			for _, ch in ipairs(searchResults:GetChildren()) do
				if ch.Name == "SearchResult" or ch.Name == "NoResults" or ch:IsA("TextButton") or ch:IsA("TextLabel") then
					ch:Destroy()
				end
			end
			table.clear(searchMatches)
			table.clear(searchButtons)
			selectedSearchIndex = 1
			searchResults.CanvasPosition = Vector2.new(0, 0)
			if q == "" or not t12.options.smartSearchEnabled then
				searchResults.Visible = false
				return
			end
			local tokens = {}
			for tok in string.gmatch(q, "%S+") do
				table.insert(tokens, tok)
			end
			local order = 0
			-- Fast Config actions inside global Search
			local api = _G.AtlasConfigApi
			if api then
				if string.find("fast save config сейв", q, 1, true) then
					order += 1
					local activeN = api.getActiveName() or "?"
					_addResultButton(
						order,
						"Fast Save: " .. tostring(activeN),
						"Config Action",
						function()
							_closeSmartSearch(true)
							_triggerFastSave()
						end,
						Color3.fromRGB(58, 40, 92),
						Color3.fromRGB(82, 56, 128),
						0.12,
						Color3.fromRGB(246, 228, 218),
						Color3.fromRGB(204, 188, 232)
					)
				end
				for _, nm in ipairs(api.listConfigs()) do
					if order >= 30 then break end
					if string.find(string.lower(nm), q, 1, true) then
						order += 1
						local isAct = nm == api.getActiveName()
						_addResultButton(
							order,
							"Cfg: " .. nm,
							isAct and "Active Config  ›  Reload" or "Config  ›  Apply",
							function()
								_closeSmartSearch(true)
								local ok = api.fastApply(nm, true, false)
								_flashFastSave(ok, ok and "Loaded" or "Err")
							end,
							Color3.fromRGB(40, 26, 24),
							Color3.fromRGB(68, 42, 36),
							0.12,
							Color3.fromRGB(238, 196, 156),
							Color3.fromRGB(186, 152, 132)
						)
					end
				end
			end
			local folderMap = _buildFolderLookup()
			local candidates = {}
			local seenKey = {}
			local function _scoreEntry(textLower, routeLower, aliasLower)
				local labelAt = string.find(textLower, q, 1, true)
				local routeAt = string.find(routeLower, q, 1, true)
				local aliasAt = aliasLower ~= "" and string.find(aliasLower, q, 1, true) or nil
				if labelAt == 1 then return 1 end
				if routeAt == 1 or aliasAt == 1 then return 2 end
				if labelAt then return 3 end
				if #tokens > 1 then
					local hay = textLower .. " " .. routeLower .. " " .. aliasLower
					local allOk = true
					for _, tok in ipairs(tokens) do
						if not string.find(hay, tok, 1, true) then
							allOk = false
							break
						end
					end
					if allOk then return 4 end
				end
				if routeAt then return 5 end
				if aliasAt then return 6 end
				return nil
			end
			-- Tabs
			local _seenTabBtns = {}
			for tabName, tabInfo in pairs(t5._tabs or {}) do
				if not (tabInfo and tabInfo.button and _seenTabBtns[tabInfo.button]) then
					if not (tabInfo and tabInfo.button and tabInfo.button.Visible == false) then
						if tabInfo and tabInfo.button then _seenTabBtns[tabInfo.button] = true end
						local tStr = tostring(tabName)
						local aliasLower = string.lower(_featureTabAliases[tStr] or "")
						local sc = _scoreEntry(string.lower(tStr), string.lower(tStr), aliasLower)
						if sc then
							table.insert(candidates, {
								Text = tStr,
								Tab = tStr,
								TabInfo = tabInfo,
								IsTab = true,
								SearchScore = sc,
								Route = "Section",
							})
						end
					end
				end
			end
			-- Features & Folders registered via atlas1.2 featureSearch
			local regEntries = t8 and t8.featureSearch and t8.featureSearch.Entries or {}
			for _, entry in ipairs(regEntries) do
				local resolved = entry.FolderApi and folderMap[entry.FolderApi] or nil
				local tName = resolved and resolved.Tab or entry.Tab
				local fName = resolved and resolved.FolderName or entry.FolderName
				local tabInfo = resolved and resolved.TabInfo or (tName and t5._tabs and t5._tabs[tName])
				if tName and not (tabInfo and tabInfo.button and tabInfo.button.Visible == false) then
					local textLower = string.lower(tostring(entry.Text or ""))
					local routeStr = tostring(tName) .. " " .. tostring(fName or "")
					local aliasLower = string.lower(_featureTabAliases[tName] or "")
					local sc = _scoreEntry(textLower, string.lower(routeStr), aliasLower)
					if sc then
						local dedupe = tostring(tName) .. "::" .. tostring(fName or "") .. "::" .. textLower .. "::" .. tostring(entry.IsFolder)
						if not seenKey[dedupe] then
							seenKey[dedupe] = true
							local routeDisp = entry.IsFolder and (tName .. "  ›  Folder") or (tName .. "  ›  " .. tostring(fName or ""))
							table.insert(candidates, {
								Text = entry.Text,
								Tab = tName,
								FolderName = fName,
								FolderApi = resolved and resolved.FolderApi or entry.FolderApi,
								TabInfo = tabInfo,
								Row = entry.Row,
								IsFolder = entry.IsFolder,
								SearchScore = sc,
								Route = routeDisp,
							})
						end
					end
				end
			end
			-- Fallback folders not yet in featureSearch.Entries
			for fObj, info in folderMap do
				local fStr = tostring(info.FolderName or "")
				local tStr = tostring(info.Tab or "")
				local dedupe = tStr .. "::" .. fStr .. "::" .. string.lower(fStr) .. "::true"
				if not seenKey[dedupe] then
					local aliasLower = string.lower(_featureTabAliases[tStr] or "")
					local sc = _scoreEntry(string.lower(fStr), string.lower(tStr .. " " .. fStr), aliasLower)
					if sc then
						seenKey[dedupe] = true
						table.insert(candidates, {
							Text = fStr,
							Tab = tStr,
							FolderName = fStr,
							FolderApi = fObj,
							TabInfo = info.TabInfo,
							Row = fObj.Instance,
							IsFolder = true,
							SearchScore = sc,
							Route = tStr .. "  ›  Folder",
						})
					end
				end
			end
			table.sort(candidates, function(left, right)
				if left.SearchScore ~= right.SearchScore then return left.SearchScore < right.SearchScore end
				if left.IsTab ~= right.IsTab then return left.IsTab end
				if left.IsFolder ~= right.IsFolder then return left.IsFolder end
				if left.Text ~= right.Text then return left.Text < right.Text end
				return (tostring(left.Tab) .. tostring(left.FolderName or "")) < (tostring(right.Tab) .. tostring(right.FolderName or ""))
			end)
			for _, entry in ipairs(candidates) do
				if order >= 30 then break end
				order += 1
				_addResultButton(
					order,
					entry.Text,
					entry.Route,
					function()
						_selectFeatureEntry(entry)
					end,
					Color3.fromRGB(41, 74, 122),
					Color3.fromRGB(41, 74, 122),
					1,
					Color3.fromRGB(238, 243, 250),
					Color3.fromRGB(152, 174, 204)
				)
			end
			if order == 0 then
				local empty = instanceNew("TextLabel")
				empty.Name = "NoResults"
				empty.BackgroundTransparency = 1
				empty.Font = Enum.Font.Gotham
				empty.Text = "No matching features"
				empty.TextColor3 = Color3.fromRGB(167, 181, 201)
				empty.TextSize = 11
				empty.TextXAlignment = Enum.TextXAlignment.Left
				empty.Size = UDim2.new(1, - 6, 0, 26)
				empty.ZIndex = 31
				empty.Parent = searchResults
			end
			_syncSearchPos()
			searchResults.Visible = true
			_updateSearchSelection()
		end
		searchHolder:GetPropertyChangedSignal("Text"):Connect(_runSmartSearch)
		clearSearchBtn.MouseButton1Click:Connect(function()
			searchHolder.Text = ""
			pcall(function() searchHolder:CaptureFocus() end)
		end)
		if UserInputService and UserInputService.KeyboardEnabled then
			t10:Add("globalFeatureSearchKeys", UserInputService.InputBegan:Connect(function(input)
				if UserInputService:GetFocusedTextBox() ~= searchHolder then return end
				if input.KeyCode == Enum.KeyCode.Escape then
					_closeSmartSearch(true)
					pcall(function() searchHolder:ReleaseFocus() end)
				elseif input.KeyCode == Enum.KeyCode.Down and #searchButtons > 0 then
					selectedSearchIndex = selectedSearchIndex % #searchButtons + 1
					_updateSearchSelection()
				elseif input.KeyCode == Enum.KeyCode.Up and #searchButtons > 0 then
					selectedSearchIndex = (selectedSearchIndex - 2) % #searchButtons + 1
					_updateSearchSelection()
				elseif input.KeyCode == Enum.KeyCode.Return and searchMatches[selectedSearchIndex] then
					searchMatches[selectedSearchIndex]()
				end
			end))
		end
		searchHolder.FocusLost:Connect(function()
			task.delay(0.2, function()
				if searchResults then searchResults.Visible = false end
			end)
		end)
	end
	local function _hidePinTip()
		if _miniPinTip and _miniPinTip.Parent then _miniPinTip:Destroy() end
		_miniPinTip = nil
	end
	local function _showPinTip(btn, text)
		_hidePinTip()
		if not (btn and btn.Parent and ScreenGui) then return end
		local tip = instanceNew("TextLabel")
		tip.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
		tip.BorderSizePixel = 0
		tip.Size = UDim2.fromOffset(math.max(46, #text * 6 + 14), 18)
		tip.Position = UDim2.fromOffset(btn.AbsolutePosition.X, btn.AbsolutePosition.Y + btn.AbsoluteSize.Y + 4)
		tip.Font = Enum.Font.GothamBold
		tip.TextSize = 9
		tip.TextColor3 = Color3.fromRGB(237, 237, 237)
		tip.Text = text
		tip.ZIndex = 60
		tip.Parent = ScreenGui
		local tc = instanceNew("UICorner") tc.CornerRadius = UDim.new(0, 4) tc.Parent = tip
		local ts = instanceNew("UIStroke") ts.Color = Color3.fromRGB(41, 74, 122) ts.Transparency = 0.28 ts.Thickness = 1 ts.Parent = tip
		_miniPinTip = tip
	end
	local function _refreshFolderPinBadges()
		local activeMap = t12.options.pinnedActions or {}
		for lbl, ref in pairs(t5._pinButtons or {}) do
			local on = activeMap[lbl] == true
			if ref.btn and ref.btn.Parent then
				ref.btn.BackgroundColor3 = on and Color3.fromRGB(58, 40, 92) or Color3.fromRGB(42, 42, 42)
				ref.stroke.Color = on and Color3.fromRGB(41, 74, 122) or Color3.fromRGB(94, 88, 126)
				ref.stroke.Transparency = on and 0.15 or 0.52
				ref.head.BackgroundColor3 = on and Color3.fromRGB(228, 218, 252) or Color3.fromRGB(176, 174, 204)
				ref.stem.BackgroundColor3 = on and Color3.fromRGB(228, 218, 252) or Color3.fromRGB(176, 174, 204)
			end
		end
	end
	_G._AtlasRefreshPinBadges = _refreshFolderPinBadges
	_G._AtlasRefreshTopPins = function() if _renderTopPins then _renderTopPins() end end
	_G._AtlasIsTopPinned = function(lbl)
		return type(t12.options.pinnedActions) == "table" and t12.options.pinnedActions[lbl] == true
	end
	_G._AtlasToggleTopPin = function(lbl)
		if type(t12.options.pinnedActions) ~= "table" then t12.options.pinnedActions = {} end
		if t12.options.pinnedActions[lbl] then
			t12.options.pinnedActions[lbl] = nil
		else
			t12.options.pinnedActions[lbl] = true
		end
		if _renderTopPins then _renderTopPins() end
		_refreshFolderPinBadges()
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end
	_renderTopPins = function()
		_hidePinTip()
		if not pinHolder then return end
		for _, ch in ipairs(pinHolder:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		if searchHolder then
			searchHolder.Visible = t12.options.smartSearchEnabled ~= false
		end
		local activeMap = t12.options.pinnedActions or {}
		if activeMap["Hive"] then activeMap["Hive"] = nil end
		if activeMap["Bosses"] then activeMap["Bosses"] = nil end
		if activeMap["Session"] then activeMap["Session"] = nil end
		for _, pd in ipairs(pinDefs) do
			if activeMap[pd.label] then
				local isOpen = _isMiniOpen(pd.label)
					or (pd.id == "console" and t6 and t6.main and t6.main.Visible == true)
				local acc = pd.accent or Color3.fromRGB(41, 74, 122)
				local b = instanceNew("TextButton")
				b.BackgroundColor3 = isOpen and Color3.fromRGB(52, 38, 82) or Color3.fromRGB(33, 33, 33)
				b.BorderSizePixel = 0
				b.Size = UDim2.fromOffset(24, 19)
				b.Text = ""
				b.Active = true
				b.ZIndex = 12
				b.Parent = pinHolder
				local c = instanceNew("UICorner") c.CornerRadius = UDim.new(0, 5) c.Parent = b
				local st = instanceNew("UIStroke")
				st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				st.Thickness = 1
				st.Color = isOpen and acc or Color3.fromRGB(65, 67, 71)
				st.Transparency = isOpen and 0.12 or 0.48
				st.Parent = b
				if pd.icon and pd.icon ~= "" then
					local im = instanceNew("ImageLabel")
					im.BackgroundTransparency = 1
					im.ScaleType = Enum.ScaleType.Fit
					im.Size = UDim2.fromOffset(13, 13)
					im.Position = UDim2.new(0.5, -6.5, 0.5, isOpen and -7.5 or -6.5)
					im.Image = pd.icon
					im.ZIndex = 13
					im.Parent = b
				else
					b.Text = string.sub(pd.label, 1, 1)
					b.Font = Enum.Font.GothamBold
					b.TextSize = 9
					b.TextColor3 = Color3.fromRGB(237, 237, 237)
				end
				if isOpen then
					local ind = instanceNew("Frame")
					ind.Size = UDim2.fromOffset(10, 2)
					ind.Position = UDim2.new(0.5, -5, 1, -3)
					ind.BackgroundColor3 = acc
					ind.BorderSizePixel = 0
					ind.ZIndex = 14
					ind.Parent = b
					local ic = instanceNew("UICorner") ic.CornerRadius = UDim.new(1, 0) ic.Parent = ind
				end
				b.MouseEnter:Connect(function()
					st.Color = acc; st.Transparency = 0.06
					b.BackgroundColor3 = Color3.fromRGB(44, 42, 62)
					_showPinTip(b, pd.tip or pd.label)
				end)
				b.MouseLeave:Connect(function()
					st.Color = isOpen and acc or Color3.fromRGB(65, 67, 71)
					st.Transparency = isOpen and 0.12 or 0.48
					b.BackgroundColor3 = isOpen and Color3.fromRGB(52, 38, 82) or Color3.fromRGB(33, 33, 33)
					_hidePinTip()
				end)
				b.Activated:Connect(function()
					_hidePinTip()
					pcall(pd.toggle, b)
				end)
			end
		end
		_refreshFolderPinBadges()
	end
	if t6 and t6.main then
		t6.main:GetPropertyChangedSignal("Visible"):Connect(function()
			if _renderTopPins then pcall(_renderTopPins) end
		end)
	end
	_renderTopPins()
