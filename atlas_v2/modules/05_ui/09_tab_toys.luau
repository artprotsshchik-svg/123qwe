-- [AtlasV2 Module] 05_ui/09_tab_toys.luau
-- Domain: ui | Orig Lines: 69954-74378 | Toys, Boosters, Dispensers, Memory Match, Wind Shrine, Shiver, Stickers, Dapper, Condenser, Amulets
local toys = {}
t8.toys = toys
local Toys, v4663 = v3815("Toys", "rbxassetid://15943639398", true)
local amulet, misc, toys2, hive
do
	local _toyCdList = {}
	local function _fmtToyCd(sec)
		sec = math.max(0, math.floor(tonumber(sec) or 0))
		if sec >= 3600 then
			return string.format("%02i:%02i:%02i", sec // 3600, (sec // 60) % 60, sec % 60)
		end
		if sec >= 60 then
			return string.format("%02i:%02i", sec // 60, sec % 60)
		end
		return string.format("%ds", sec)
	end
	local function _attachToyCd(sw, toyKey, defaultCd, sysKey, isGbc)
		if not (sw and sw.Instance and toyKey) then return end
		local opts = sw.Options
		local rightPad = (opts and opts.Tooltip and 18 or 2)
		local cdLbl = instanceNew("TextLabel")
		cdLbl.Name = "_ToyCdPill"
		cdLbl.AnchorPoint = Vector2.new(1, 0.5)
		cdLbl.Position = UDim2.new(1, -rightPad, 0.5, 0)
		cdLbl.Size = UDim2.fromOffset(64, 18)
		cdLbl.BackgroundTransparency = 1
		cdLbl.BorderSizePixel = 0
		cdLbl.Font = Enum.Font.GothamMedium
		cdLbl.TextSize = 12
		cdLbl.TextXAlignment = Enum.TextXAlignment.Right
		cdLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
		cdLbl.Text = "—"
		cdLbl.ZIndex = (sw.TextButton and sw.TextButton.ZIndex or 2) + 3
		cdLbl.Parent = sw.Instance
		if sw.Title then
			sw.Title.TextTruncate = Enum.TextTruncate.AtEnd
			local function _fitToyTitle()
				if not (sw.Instance and sw.Instance.Parent and sw.Title and sw.Title.Parent) then return end
				local rowW = sw.Instance.AbsoluteSize.X
				if rowW > 120 then
					local avail = math.max(48, math.floor(rowW - 26 - rightPad - 66))
					sw.Title.Size = UDim2.fromOffset(avail, 20)
				else
					sw.Title.Size = UDim2.fromOffset(170, 20)
				end
			end
			_fitToyTitle()
			local _fitConn = sw.Instance:GetPropertyChangedSignal("AbsoluteSize"):Connect(_fitToyTitle)
			sw.Instance.Destroying:Once(function()
				if _fitConn then pcall(_fitConn.Disconnect, _fitConn); _fitConn = nil end
			end)
			task.defer(_fitToyTitle)
		end
		table.insert(_toyCdList, {
			pill = cdLbl,
			key = toyKey,
			cd = tonumber(defaultCd) or 0,
			sysKey = sysKey,
			isGbc = isGbc == true,
		})
	end
	_G._AtlasAttachToyCd = _attachToyCd
	local function _refreshToyCds()
		if not _AtlasCore.Active then return end
		local nowSec = os.time()
		local stats = (_G._AtlasGetStatsCached and _G._AtlasGetStatsCached(0.5)) or nil
		if not stats then
			pcall(function() stats = u60(ClientStatCache.Get) end)
		end
		local totalPlay = nil
		if stats and t11 and t11.StatTools and t11.StatTools.GetTotalPlaytime then
			local okTp, tp = pcall(u60, t11.StatTools.GetTotalPlaytime, stats, true)
			if okTp and tonumber(tp) then totalPlay = tonumber(tp) end
		end
		local toysFolder = workspace:FindFirstChild("Toys")
		local metaTbl = t18 and t18._toyMeta
		for _, rec in ipairs(_toyCdList) do
			local pill = rec.pill
			if pill and pill.Parent then
				local toyObj = toysFolder and toysFolder:FindFirstChild(rec.key)
				local meta = metaTbl and metaTbl[rec.key]
				if not toyObj and not meta then
					pill.Text = "—"
					pill.TextColor3 = Color3.fromRGB(130, 136, 154)
				else
					local cdSec, playCdSec = nil, nil
					if meta then
						cdSec = tonumber(meta[1])
						playCdSec = tonumber(meta[2])
					elseif toyObj then
						local cdObj = toyObj:FindFirstChild("Cooldown")
						local pCdObj = not cdObj and toyObj:FindFirstChild("PlaytimeCooldown")
						if cdObj and tonumber(cdObj.Value) then cdSec = tonumber(cdObj.Value) end
						if pCdObj and tonumber(pCdObj.Value) then playCdSec = tonumber(pCdObj.Value) end
					end
					local effCd = (playCdSec and playCdSec > 0) and playCdSec or ((cdSec and cdSec > 0) and cdSec or rec.cd)
					local rem = nil
					local gbcAvail = nil
					if rec.isGbc and stats then
						local pCdObj = toyObj and toyObj:FindFirstChild("PlaytimeCooldown")
						local pCd = (pCdObj and tonumber(pCdObj.Value)) or effCd or 7200
						local tp = totalPlay
						if not tp then
							tp = (stats.Totals and tonumber(stats.Totals.Playtime))
								or (stats.ToyPlaytimes and tonumber(stats.ToyPlaytimes[rec.key]))
						end
						local gbcRem = (stats.Totals and tonumber(stats.Totals.GBCRem)) or 0
						local sysTimes = stats.SystemTimes
						local lastG = (sysTimes and tonumber(sysTimes.GingerbreadPlaytime))
							or (stats.ToyPlaytimes and tonumber(stats.ToyPlaytimes[rec.key]))
						if pCd and pCd > 0 then
							if tp and lastG then
								local raw = (tp - lastG + 10) / pCd + gbcRem
								local avail = math.floor(raw)
								if avail >= 1 then
									rem = 0
									gbcAvail = avail
								else
									rem = math.clamp((1 - (raw - avail)) * pCd, 0, pCd)
								end
							elseif gbcRem >= 1 then
								rem = 0
								gbcAvail = math.floor(gbcRem)
							elseif tp and not lastG then
								-- Never claimed yet / timestamp missing: compute from GBCRem or show ready/cooldown safely
								local raw = (tp % pCd) / pCd + gbcRem
								local avail = math.floor(raw)
								if avail >= 1 then
									rem = 0
									gbcAvail = avail
								else
									rem = math.clamp((1 - raw) * pCd, 0, pCd)
								end
							end
						end
					end
					if rem == nil and rec.key == "Sticker Stack" and stats then
						-- Live Sticker Stack buff duration is the real cooldown (scales with stacked stickers)
						if t11 and t11.StatModifiers and t11.StatModifiers.GetModsBySource then
							local okM, mods = pcall(u60, t11.StatModifiers.GetModsBySource, stats, "Sticker Stack")
							if okM and type(mods) == "table" and mods[1] then
								local m = mods[1]
								local dur = tonumber(m.Dur) or 0
								local stT = tonumber(m.Start) or 0
								if dur > 0 and stT > 0 then
									rem = math.max(0, dur - (nowSec - stT))
								end
							end
						end
						if rem == nil and t11 and t11.StickerStackMachine and t11.StickerStackMachine.IsAnimating then
							local okA, isAnim = pcall(u60, t11.StickerStackMachine.IsAnimating)
							if okA and isAnim then
								rem = 15
							end
						end
						if rem == nil and BuffTile and BuffTile.GetBuffTile then
							local okBt, bt = pcall(u60, BuffTile.GetBuffTile, "Sticker Stack")
							if okBt and bt and bt.Obj and bt.Obj.Parent then
								local bg = bt.Obj:FindFirstChild("BG")
								local bar = bg and bg:FindFirstChild("Bar")
								if bar and bar.Size and bar.Size.Y.Scale > 0.005 then
									rem = math.max(1, math.floor(bar.Size.Y.Scale * effCd))
								end
							end
						end
						if rem == nil then
							local lastS = (stats.SystemTimes and tonumber(stats.SystemTimes.StickerStack))
								or (stats.ToyTimes and (tonumber(stats.ToyTimes["Sticker Stack"]) or tonumber(stats.ToyTimes.StickerStack)))
							if lastS and lastS > 0 then
								rem = math.max(0, effCd - (nowSec - lastS))
							else
								rem = 0
							end
						end
					elseif rem == nil and rec.key == "Sticker Printer" and stats then
						local lastP = (stats.SystemTimes and (tonumber(stats.SystemTimes.StickerPrinter) or tonumber(stats.SystemTimes["Sticker Printer"])))
							or (stats.ToyTimes and (tonumber(stats.ToyTimes["Sticker Printer"]) or tonumber(stats.ToyTimes.StickerPrinter)))
						local pCd = (effCd and effCd > 0) and effCd or 3600
						if lastP and lastP > 0 then
							rem = math.max(0, pCd - (nowSec - lastP))
						else
							rem = 0
						end
					end
					if rem == nil and stats then
						if playCdSec and playCdSec > 0 then
							local lastP = stats.ToyPlaytimes and tonumber(stats.ToyPlaytimes[rec.key])
							if lastP and totalPlay then
								rem = math.max(0, playCdSec - (totalPlay - lastP))
							elseif toyObj then
								rem = 0
							end
						else
							local lastT = nil
							if rec.sysKey and stats.SystemTimes then
								lastT = tonumber(stats.SystemTimes[rec.sysKey])
							end
							if not lastT and stats.ToyTimes then
								lastT = tonumber(stats.ToyTimes[rec.key])
							end
							if lastT and effCd > 0 then
								rem = math.max(0, effCd - (nowSec - lastT))
							elseif toyObj then
								rem = 0
							end
						end
					end
					local locked = false
					if toyObj and ButtonText and not rec.isGbc then
						local okB, bTxt, bCol = pcall(u60, ButtonText, LocalPlayer, toyObj)
						if okB and (not bTxt or bCol == "Red") and (rem == nil or rem <= 0) then
							locked = true
						end
					elseif rec.isGbc and toyObj and ButtonText and rem == nil then
						local okB, bTxt, bCol = pcall(u60, ButtonText, LocalPlayer, toyObj)
						if okB and (not bTxt or bCol == "Red") then
							locked = true
						end
					end
					if locked then
						pill.Text = "ЗАКР."
						pill.TextColor3 = Color3.fromRGB(224, 132, 142)
					elseif rem == nil then
						pill.Text = "—"
						pill.TextColor3 = Color3.fromRGB(150, 160, 180)
					elseif rem <= 0 then
						pill.Text = gbcAvail and ("✅ x" .. tostring(gbcAvail)) or "✅"
						pill.TextColor3 = Color3.fromRGB(130, 225, 155)
					else
						pill.Text = _fmtToyCd(rem)
						pill.TextColor3 = Color3.fromRGB(235, 200, 120)
					end
				end
			end
		end
	end
	_G._AtlasRefreshToyCds = _refreshToyCds
	local function _isToysVisible()
		if not u32 or not u32.Visible then return false end
		local tab = t5 and t5._tabs and t5._tabs["Toys"]
		return tab ~= nil and u89 == tab.tab1
	end
	local _toyCdTick = 0
	if AtlasV2 and AtlasV2.TickBus then
		AtlasV2.TickBus.every(1.0, "toysCdInlineLoop", function()
			if not _AtlasCore.Active or not _isToysVisible() then return end
			pcall(_refreshToyCds)
		end)
	end
	local _toysTabEntry = t5 and t5._tabs and t5._tabs["Toys"]
	if _toysTabEntry and _toysTabEntry.button then
		t10:Add("toysCdTabBtn", _toysTabEntry.button.MouseButton1Click:Connect(function()
			task.defer(function() pcall(_refreshToyCds) end)
		end))
	end
	task.defer(function() pcall(_refreshToyCds) end)

	local dispensers = t12.dispensers
	local memorymatch = t12.memorymatch
	local boosters = t12.boosters
	local beesmas = t12.beesmas
	amulet = t12.amulet
	misc = t12.misc
	toys2 = t12.toys
	hive = t12.hive
	local Toys2 = v3816("Toys", Toys)
	toys.enabled = v3818("Auto Toys", Toys2, function(p729)
		t3.toys("toggle", p729)
	end, toys2, "enabled")
	toys.interrupt = v3818("Allow Gather Interrupt", Toys2, function(p730)
		if toys.intwhitelist then toys.intwhitelist.Instance.Visible = not p730 end
		t5.RefreshFolder(Toys2)
	end, toys2, "interrupt", {
		Tooltip = "If to stop farming when planters\nor other things are ready"
	})
	toys.intwhitelist = v3820("Gather Interrupt Whitelist", Toys2, {
		"Combat",
		"Planters",
		"Quests",
		"Toys"
	}, nil, nil, toys2, "intwhitelist", {
		Multiple = true,
		Width = 250
	})
	t5.ToggleFolder(Toys2, true)
	local Miscellaneous = v3816("Miscellaneous", Toys, v4663)
	for _, v in ipairs({
			{
				"Auto Honeystorm",
				"honeystorm"
			},
			{
				"Auto Wealth Clock",
				"wealthclock"
			},
			{
				"Auto Sprout Summoner",
				"sproutsummoner"
			},
			{
				"Auto Meteor Shower",
				"meteor",
				"Mythic Meteor Shower"
			}
		}) do
		local v4676 = v[1]
		local v4677 = v[2]
		local v4678 = v[3]
		local v4679 = v3818
		local v4680 = v4676
		local v4681 = Miscellaneous
		local function v4682(p731)
			t3.toys(v4678 or string.sub(v4676, 6), p731)
			if p731 and not toys2.enabled then
				t5.ToggleSwitch(toys.enabled, true)
			end
		end
		toys[v4677] = v4679(v4680, v4681, v4682, toys2, v4677, v4676 == "Auto Meteor Shower" and {
			Cannon = true
		} or nil)
		local _miscToyCd = {
			honeystorm = "Honeystorm",
			wealthclock = "Wealth Clock",
			sproutsummoner = "Sprout Summoner",
			meteor = "Mythic Meteor Shower"
		}
		if _miscToyCd[v4677] and _G._AtlasAttachToyCd then
			_G._AtlasAttachToyCd(toys[v4677], _miscToyCd[v4677])
		end
	end
	if v98 then
		t5.ToggleFolder(Miscellaneous, true)
	end
	local Boosters = v3816("Boosters", Toys)
	toys.boosters = v3818("Auto Boosters", Boosters, function(p732)
		t3.boosters(p732)
		if p732 and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
	end, boosters, "enabled", {
		BoostIcon = _G.AtlasBoostIcons["Blue Boost"]
	})
	toys.required = v3818("Require Field Booster", Boosters, t3.boosters, boosters, "required", {
		Tooltip = "Requires a field booster before using\nany other boosters",
		BoostIcon = _G.AtlasBoostIcons["Red Boost"]
	})
	toys.fieldsbl = v3820("Allowed Fields", Boosters, t13, true, t3.boosters, boosters, "fieldsbl", {
		Field = true,
		Multiple = true,
		Blacklist = true
	})
	toys.allowed = v3820("Allowed Boosters", Boosters, {
		"Field Booster",
		"Blue Field Booster",
		"Red Field Booster",
		"Loaded Dice",
		"Smooth Dice",
		"Field Dice",
		"Glitter"
	}, nil, t3.boosters, boosters, "allowed", {
		Multiple = true
	})
	toys.min = v3821("Minimum Field Boost To Farm", Boosters, t3.boosters, 1, 4, boosters, "min", {
		Left = true
	})
	toys.wanted = v3821("Wanted Field Boost", Boosters, t3.boosters, 1, 4, boosters, "wanted", {
		Left = true
	})
	toys.dicetime = v3821("Min Time Left To Roll Dice", Boosters, t3.boosters, 0, 120, boosters, "dicetime", {
		Left = true
	})
	if Value3 then
		local Beesmas = v3816("Beesmas", Toys, v4663)
		for _, v in ipairs({
				{
					"Auto Beesmas Feast",
					"beesmasfeast"
				},
				{
					"Auto Candles",
					"candles",
					"Honeyday Candles"
				},
				{
					"Auto Gingerbread House",
					"gingerbreadhouse"
				},
				{
					"Auto Onett's Lid Art",
					"onettlidart"
				},
				{
					"Auto Samovar",
					"samovar"
				},
				{
					"Auto Stockings",
					"stockings"
				},
				{
					"Auto Snow Machine",
					"snowmachine"
				}
			}) do
			local v4687 = v[1]
			local v4688 = v[2]
			local v4689 = v[3]
			toys[v4688] = v3818(v4687, Beesmas, function(p733)
				t3.toys(v4689 or string.sub(v4687, 6), p733)
				if p733 and not toys2.enabled then
					t5.ToggleSwitch(toys.enabled, true)
				end
			end, beesmas, v4688)
			local _bmToyCd = {
				beesmasfeast = {"Beesmas Feast", 5400},
				candles = {"Honeyday Candles", 14400},
				gingerbreadhouse = {"Gingerbread House", 7200, nil, true},
				onettlidart = {"Onett's Lid Art", 28800},
				samovar = {"Samovar", 21600},
				stockings = {"Stockings", 3600},
				snowmachine = {"Snow Machine", 7200},
			}
			local _bmInfo = _bmToyCd[v4688]
			if _bmInfo and _G._AtlasAttachToyCd then
				_G._AtlasAttachToyCd(toys[v4688], _bmInfo[1], _bmInfo[2], _bmInfo[3], _bmInfo[4])
			end
		end
		v3817("Check Gingerbread House", Beesmas, function()
			local gingerbreadHouse = workspace.Toys["Gingerbread House"]
			local v4691, v4692 = u60(ButtonText, LocalPlayer, gingerbreadHouse)
			if not v4691 or v4692 == "Red" then
				u43("Gingerbread House", 0)
				return
			end
			local v4693 = u60(ClientStatCache.Get)
			local v4694 = u60(t11.StatTools.GetTotalPlaytime, v4693, true) or 0
			local v4695 =(v4694 -(v4693.SystemTimes.GingerbreadPlaytime or v4694) + 10) / gingerbreadHouse.PlaytimeCooldown.Value +(v4693.Totals.GBCRem or 0)
			local v4696 = math.floor(v4695)
			u43("Gingerbread House", "Amount: " .. math.max(v4696, 1) .. "\nTime For Next: " .. math.floor((1 -(v4695 - v4696)) * gingerbreadHouse.PlaytimeCooldown.Value / 60) .. "mins")
		end)
	end
	if Value3 then
		local function v4697()
			t1:Cancel("gummybeacon", beesmas.gummybeacon and t18.gummybeacon, t1.task1, "cancelled", true)
		end
		local gummyBeacon = v3816("Gummy Beacon", Toys, v4663)
		toys.gummybeacon = v3818("Auto Gummy Beacon", gummyBeacon, v4697, beesmas, "gummybeacon")
		toys.gummybeacon2 = v3818("Auto Activate", gummyBeacon, function(p734)
			t3.toys("Gummy Beacon", p734)
		end, beesmas, "gummybeacon2")
		if _G._AtlasAttachToyCd then
			_G._AtlasAttachToyCd(toys.gummybeacon2, "Gummy Beacon", 3600)
		end
		toys.gummybeacon3 = v3820("Allowed Fields", gummyBeacon, t13, true, v4697, beesmas, "gummybeacon3", {
			Field = true,
			Multiple = true,
			Blacklist = true
		})
	end
	local Dispensers = v3816("Dispensers", Toys)
	for _, v in ipairs({
			{
				"Auto Blueberry Dispenser",
				"blueberry",
				{
					Group = true
				}
			},
			{
				"Auto Honey Dispenser",
				"honey",
				{
					Group = true
				}
			},
			{
				"Auto Strawberry Dispenser",
				"strawberry",
				{
					Group = true
				}
			},
			{
				"Auto Treat Dispenser",
				"treat",
				{
					Group = true
				}
			},
			{
				"Auto Coconut Dispenser",
				"coconut"
			},
			{
				"Auto Ant Pass Dispenser",
				"antpass"
			},
			{
				"Auto Robo Pass Dispenser",
				"robopass"
			},
			{
				"Auto Royal Jelly Dispenser",
				"royaljelly",
				{
					Cannon = true
				}
			},
			{
				"Auto Glue Dispenser",
				"glue"
			}
		}) do
		local v4702 = v[1]
		local v4703 = v[2]
		toys[v4703] = v3818(v4702, Dispensers, function(p735)
			local v4704 = string.sub(v4702, 6)
			t3.toys((string.find(v4703, "pass", 1, true) or v4703 == "royaljelly") and "Free " .. v4704 or v4704, p735)
			if p735 and not toys2.enabled then
				t5.ToggleSwitch(toys.enabled, true)
			end
		end, dispensers, v4703, v[3])
		local _dispToyCd = {
			blueberry = {"Blueberry Dispenser", 14400},
			honey = {"Honey Dispenser", 3600},
			strawberry = {"Strawberry Dispenser", 14400},
			treat = {"Treat Dispenser", 3600},
			coconut = {"Coconut Dispenser", 14400},
			antpass = {"Free Ant Pass Dispenser", 7200},
			robopass = {"Free Robo Pass Dispenser", 79200},
			royaljelly = {"Free Royal Jelly Dispenser", 79200},
			glue = {"Glue Dispenser", 79200},
		}
		if _dispToyCd[v4703] and _G._AtlasAttachToyCd then
			_G._AtlasAttachToyCd(toys[v4703], _dispToyCd[v4703][1], _dispToyCd[v4703][2])
		end
	end
	local t297 = {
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
		["Royal Jelly"] = "1471882621"
	}
	local memoryMatch = v3816("Memory Match", Toys)
	toys.blacklist = v3820("Blacklisted Items", memoryMatch, t297, true, function(p736)
		local blacklist = t17.blacklist
		for k, v in t297 do
			blacklist[v] = p736 and p736[k] and true or nil
		end
	end, memorymatch, "blacklist", {
		Multiple = true,
		Width = 250
	})
	for _, v in ipairs({
			{
				"Auto Memory Match",
				"basic"
			},
			{
				"Auto Mega Memory Match",
				"mega"
			},
			{
				"Auto Night Memory Match",
				"night"
			},
			{
				"Auto Extreme Memory Match",
				"extreme"
			}
		}) do
		local v4712 = v[1]
		local v4713 = v[2]
		toys[v4713] = v3818(v4712, memoryMatch, function(p737)
			t3.toys(string.sub(v4712, 6), p737)
			if p737 and not toys2.enabled then
				t5.ToggleSwitch(toys.enabled, true)
			end
		end, memorymatch, v4713)
		local _mmToyCd = {
			basic = {"Memory Match", 7200},
			mega = {"Mega Memory Match", 14400},
			night = {"Night Memory Match", 28800},
			extreme = {"Extreme Memory Match", 28800},
		}
		if _mmToyCd[v4713] and _G._AtlasAttachToyCd then
			_G._AtlasAttachToyCd(toys[v4713], _mmToyCd[v4713][1], _mmToyCd[v4713][2])
		end
	end
	if Value3 then
		toys.wintermm = v3818("Auto Winter Memory Match", memoryMatch, function(p738)
			t3.toys("Winter Memory Match", p738)
			if p738 and not toys2.enabled then
				t5.ToggleSwitch(toys.enabled, true)
			end
		end, beesmas, "wintermm")
		if _G._AtlasAttachToyCd then
			_G._AtlasAttachToyCd(toys.wintermm, "Winter Memory Match", 14400)
		end
	end
end
do
	local windShrine = v3816("Wind Shrine", Toys)
	toys.windshrine = v3818("Auto Wind Shrine", windShrine, function(p739)
		t3.windshrine()
		if p739 and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
	end, toys2, "windshrine")
	if _G._AtlasAttachToyCd then
		_G._AtlasAttachToyCd(toys.windshrine, "Wind Shrine", 3600)
	end
	local function v4715()
		t1:Cancel("fieldwinds", toys2.farmwinds, t1.task1, "cancelled", true)
	end
	toys.farmwinds = v3818("Farm Winds", windShrine, v4715, toys2, "farmwinds")
	toys.windsfieldsbl = v3820("Allowed Fields", windShrine, t13, true, v4715, toys2, "windsfieldsbl", {
		Field = true,
		Multiple = true,
		Blacklist = true
	})
	toys.shrineitem = v3819("Item Name", windShrine, function(p740)
		local v4716 = t11.EggTypes[p740]
		if v4716 and v4716.DonatableToWindShrine then
			t3.windshrine()
			return
		end
		local v4717
		local n100 = - 1
		for k, eggType in t11.EggTypes do
			if eggType.DonatableToWindShrine then
				local v4721 = string.lower(k)
				local v4722 = string.lower(eggType.DisplayName)
				local v4723 = string.lower(p740)
				local n101 = 0
				if v4721 == v4723 or v4722 == v4723 then
					n101 = 100
				elseif string.sub(v4721, 1, #v4723) == v4723 or string.sub(v4722, 1, #v4723) == v4723 then
					n101 = 50
				elseif string.find(v4721, v4723, 1, true) or string.find(v4722, v4723, 1, true) then
					n101 = 10
				end
				if n101 > 0 then
					n101 -= math.min(#k, #eggType.DisplayName) / 100
				end
				if n100 < n101 then
					n100 = n101
					v4717 = k
				end
			end
		end
		if v4717 then
			toys2.shrineitem = v4717
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			toys.shrineitem.Instance.Text = v4717
			t3.windshrine()
		end
	end, toys2, "shrineitem", {
		Size = 200
	})
	toys.shrineamount = v3819("Amount", windShrine, function(p741)
		if p741 > 500 then
			t5.SetTextBox(toys.shrineamount, 500)
		else
			t3.windshrine()
		end
	end, toys2, "shrineamount", {
		Size = 200,
		Number = true
	})
	v3817("Check Favour", windShrine, function()
		local favour = u60(ClientStatCache.Get, nil, {
			"WindShrine",
			"WindyFavor"
		})
		u43("Wind Shrine Favour", "Favour: " .. favour and v48(favour) or 0)
	end)
end
-- ===== Badge Shiver Farmer (Toys tab) =====
do
	local _SHIVER_FILE = "atlas1/badge_shivers.json"
	if toys2.shiverfarm == nil then toys2.shiverfarm = false end

	-- Master Badge Shiver catalog using actual verified script Roblox assets (t211 + _G.AtlasBoostIcons)
	local _fieldIcon = function(fieldName)
		return (t211 and t211[fieldName]) or nil
	end
	local _SHIVERS = {
		-- Verified combo Master Badge Shivers
		{
			id = "combo_sun_bam",
			icon = _fieldIcon("Sunflower Field"),
			icon2 = _fieldIcon("Bamboo Field"),
			label = "Sunflower + Bamboo",
			badges = {"Sunflower", "Bamboo"},
			reqTier = 4,
			donations = {
				{ item = "SunflowerSeed", amount = 500 },
				{ item = "Blueberry",     amount = 500 },
				{ item = "FieldDice",     amount = 10  },
			},
			rewards = {
				{ item = "StarJelly",  amount = 1 },
				{ item = "Glitter",    amount = 3 },
				{ item = "JellyBeans", amount = 10 },
			},
		},
		{
			id = "combo_str_pine",
			icon = _fieldIcon("Strawberry Field"),
			icon2 = _fieldIcon("Pine Tree Forest"),
			label = "Strawberry + Pine Tree",
			badges = {"Strawberry", "Pine Tree"},
			reqTier = 4,
			donations = {
				{ item = "Strawberry",    amount = 500 },
				{ item = "BlueExtract",   amount = 5   },
				{ item = "FieldDice",     amount = 10  },
			},
			rewards = {
				{ item = "StarJelly",      amount = 1 },
				{ item = "Micro-Converter", amount = 6 },
				{ item = "MagicBean",      amount = 5 },
			},
		},
		{
			id = "combo_bam_cac",
			icon = _fieldIcon("Bamboo Field"),
			icon2 = _fieldIcon("Cactus Field"),
			label = "Bamboo + Cactus",
			badges = {"Bamboo", "Cactus"},
			reqTier = 4,
			donations = {
				{ item = "Blueberry",     amount = 500  },
				{ item = "Treat",         amount = 1000 },
				{ item = "FieldDice",     amount = 10   },
			},
			rewards = {
				{ item = "StarJelly", amount = 1 },
				{ item = "MagicBean", amount = 5 },
				{ item = "Treat",     amount = 5000 },
			},
		},
		-- Single-field Master Badge Shivers
		{
			id = "f_sunflower",
			icon = _fieldIcon("Sunflower Field"),
			label = "Sunflower Master",
			badges = {"Sunflower"},
			reqTier = 4,
			donations = { { item = "SunflowerSeed", amount = 500 }, { item = "Treat", amount = 500 } },
		},
		{
			id = "f_dandelion",
			icon = _fieldIcon("Dandelion Field"),
			label = "Dandelion Master",
			badges = {"Dandelion"},
			reqTier = 4,
			donations = { { item = "Pineapple", amount = 500 }, { item = "FieldDice", amount = 5 } },
		},
		{
			id = "f_mushroom",
			icon = _fieldIcon("Mushroom Field"),
			label = "Mushroom Master",
			badges = {"Mushroom"},
			reqTier = 4,
			donations = { { item = "Strawberry", amount = 500 }, { item = "FieldDice", amount = 5 } },
		},
		{
			id = "f_blueflower",
			icon = _fieldIcon("Blue Flower Field"),
			label = "Blue Flower Master",
			badges = {"Blue Flower"},
			reqTier = 4,
			donations = { { item = "Blueberry", amount = 500 }, { item = "FieldDice", amount = 5 } },
		},
		{
			id = "f_clover",
			icon = _fieldIcon("Clover Field"),
			label = "Clover Master",
			badges = {"Clover"},
			reqTier = 4,
			donations = { { item = "FieldDice", amount = 10 }, { item = "Gumdrops", amount = 100 } },
		},
		{
			id = "f_strawberry",
			icon = _fieldIcon("Strawberry Field"),
			label = "Strawberry Master",
			badges = {"Strawberry"},
			reqTier = 4,
			donations = { { item = "Strawberry", amount = 500 }, { item = "RedExtract", amount = 5 } },
		},
		{
			id = "f_spider",
			icon = _fieldIcon("Spider Field"),
			label = "Spider Master",
			badges = {"Spider"},
			reqTier = 4,
			donations = { { item = "Gumdrops", amount = 100 }, { item = "FieldDice", amount = 10 } },
		},
		{
			id = "f_bamboo",
			icon = _fieldIcon("Bamboo Field"),
			label = "Bamboo Master",
			badges = {"Bamboo"},
			reqTier = 4,
			donations = { { item = "Blueberry", amount = 500 }, { item = "BlueExtract", amount = 5 } },
		},
		{
			id = "f_pineapple",
			icon = _fieldIcon("Pineapple Patch"),
			label = "Pineapple Master",
			badges = {"Pineapple"},
			reqTier = 4,
			donations = { { item = "Pineapple", amount = 500 }, { item = "Enzymes", amount = 5 } },
		},
		{
			id = "f_stump",
			icon = _fieldIcon("Stump Field"),
			label = "Stump Master",
			badges = {"Stump"},
			reqTier = 4,
			donations = { { item = "BlueExtract", amount = 5 }, { item = "Blueberry", amount = 500 } },
		},
		{
			id = "f_cactus",
			icon = _fieldIcon("Cactus Field"),
			label = "Cactus Master",
			badges = {"Cactus"},
			reqTier = 4,
			donations = { { item = "Treat", amount = 1000 }, { item = "FieldDice", amount = 10 } },
		},
		{
			id = "f_pumpkin",
			icon = _fieldIcon("Pumpkin Patch"),
			label = "Pumpkin Master",
			badges = {"Pumpkin"},
			reqTier = 4,
			donations = { { item = "SunflowerSeed", amount = 500 }, { item = "Oil", amount = 5 } },
		},
		{
			id = "f_pinetree",
			icon = _fieldIcon("Pine Tree Forest"),
			label = "Pine Tree Master",
			badges = {"Pine Tree"},
			reqTier = 4,
			donations = { { item = "BlueExtract", amount = 5 }, { item = "Blueberry", amount = 500 } },
		},
		{
			id = "f_rose",
			icon = _fieldIcon("Rose Field"),
			label = "Rose Master",
			badges = {"Rose"},
			reqTier = 4,
			donations = { { item = "RedExtract", amount = 5 }, { item = "Strawberry", amount = 500 } },
		},
		{
			id = "f_mountain",
			icon = _fieldIcon("Mountain Top Field"),
			label = "Mountain Top Master",
			badges = {"Mountain Top"},
			reqTier = 4,
			donations = { { item = "FieldDice", amount = 10 }, { item = "Glitter", amount = 1 } },
		},
		{
			id = "f_coconut",
			icon = _fieldIcon("Coconut Field"),
			label = "Coconut Master",
			badges = {"Coconut"},
			reqTier = 4,
			donations = { { item = "Coconut", amount = 50 }, { item = "TropicalDrink", amount = 1 } },
		},
		{
			id = "f_pepper",
			icon = _fieldIcon("Pepper Patch"),
			label = "Pepper Master",
			badges = {"Pepper"},
			reqTier = 4,
			donations = { { item = "RedExtract", amount = 10 }, { item = "Strawberry", amount = 500 } },
		},
		-- Non-field milestone Master Badge Shivers (verified script asset IDs)
		{
			id = "m_playtime",
			icon = "rbxassetid://247421299", -- Wealth Clock
			label = "Playtime Master",
			badges = {"Playtime"},
			reqTier = 4,
			donations = { { item = "Ticket", amount = 10 }, { item = "FieldDice", amount = 10 }, { item = "Treat", amount = 1000 } },
		},
		{
			id = "m_honey",
			icon = "rbxassetid://1472135114", -- Honey
			label = "Honey Master",
			badges = {"Honey"},
			reqTier = 4,
			donations = { { item = "FieldDice", amount = 10 }, { item = "Enzymes", amount = 5 }, { item = "Treat", amount = 1000 } },
		},
		{
			id = "m_battle",
			icon = "rbxassetid://2314214749", -- Stinger / Combat
			label = "Battle Master",
			badges = {"Battle"},
			reqTier = 4,
			donations = { { item = "Stinger", amount = 10 }, { item = "RedExtract", amount = 5 }, { item = "Treat", amount = 1000 } },
		},
		{
			id = "m_goo",
			icon = "rbxassetid://1838129169", -- Gumdrops
			label = "Goo Master",
			badges = {"Goo"},
			reqTier = 4,
			donations = { { item = "Gumdrops", amount = 100 }, { item = "Glue", amount = 3 } },
		},
		{
			id = "m_quest",
			icon = "rbxassetid://1472425802", -- Brown Bear / Quests
			label = "Quest Master",
			badges = {"Quest"},
			reqTier = 4,
			donations = { { item = "JellyBeans", amount = 5 }, { item = "FieldDice", amount = 10 }, { item = "Treat", amount = 1000 } },
		},
		{
			id = "m_ability",
			icon = "rbxassetid://1629649299", -- Focus ability
			label = "Ability Master",
			badges = {"Ability"},
			reqTier = 4,
			donations = { { item = "Oil", amount = 5 }, { item = "FieldDice", amount = 10 }, { item = "Treat", amount = 1000 } },
		},
	}

	local _shiverById = {}
	local _shiverByKey = {}
	local _shiverKeys = {}
	local _shiverIconMap = {}
	for _, def in ipairs(_SHIVERS) do
		def.key = def.label
		_shiverById[def.id] = def
		_shiverByKey[def.key] = def
		if def.icon then _shiverIconMap[def.key] = def.icon end
		table.insert(_shiverKeys, def.key)
	end

	local _state = { queue = {}, claimed = {}, nextId = 1 }
	local _activeAttempt = nil
	local _missCooldown = {} -- shiverId -> os.clock() until retry allowed in auto scan
	local _lastMsg = ""
	local _selectedId = _SHIVERS[1].id

	local function _fmtCd(sec)
		sec = math.max(0, math.ceil(tonumber(sec) or 0))
		if sec <= 0 then return "Ready" end
		local m = math.floor(sec / 60)
		local s = sec % 60
		return string.format("%02d:%02d", m, s)
	end
	local function _fmtShort(n)
		n = tonumber(n) or 0
		if n >= 1e9 then return string.format("%.1fB", n / 1e9) end
		if n >= 1e6 then return string.format("%.1fM", n / 1e6) end
		if n >= 1e3 then return string.format("%.1fK", n / 1e3) end
		return tostring(math.floor(n))
	end
	local function _getEggCounts()
		local ok, eggs = pcall(function() return u60(ClientStatCache.Get, nil, "Eggs") end)
		return (ok and type(eggs) == "table") and eggs or {}
	end
	local _ITEM_ICON_FALLBACK = {
		starjelly     = "rbxassetid://2319943273",
		glitter       = "rbxassetid://2542899798",
		magicbean     = "rbxassetid://2529092020",
		fielddice     = "rbxassetid://2863468407",
		gumdrops      = "rbxassetid://1838129169",
		redextract    = "rbxassetid://2495935291",
		blueextract   = "rbxassetid://2495936060",
		enzymes       = "rbxassetid://2584584968",
		oil           = "rbxassetid://2545746569",
		glue          = "rbxassetid://2504978518",
		tropicaldrink = "rbxassetid://3835877932",
		stinger       = "rbxassetid://2314214749",
		ticket        = "rbxassetid://1674871631",
		treat         = "rbxassetid://2028574353",
		cloudvial     = "rbxassetid://3030569073",
		sunflowerseed = _fieldIcon("Sunflower Field"),
		strawberry    = _fieldIcon("Strawberry Field"),
		blueberry     = _fieldIcon("Blue Flower Field"),
		pineapple     = _fieldIcon("Pineapple Patch"),
		coconut       = _fieldIcon("Coconut Field"),
	}
	local _itemIconCache = {}
	local _eggTypesScanned = false
	local function _normItemKey(s)
		return (string.lower(tostring(s or "")):gsub("[%s%-_]", ""))
	end
	local function _getItemIcon(itemKey)
		if type(itemKey) ~= "string" or itemKey == "" then return nil end
		local nk = _normItemKey(itemKey)
		if _itemIconCache[nk] ~= nil then return _itemIconCache[nk] or nil end
		if not _eggTypesScanned then
			_eggTypesScanned = true
			pcall(function()
				local ef = ReplicatedStorage:FindFirstChild("EggTypes")
				if ef then
					for _, ch in ipairs(ef:GetChildren()) do
						if ch:IsA("Decal") or ch:IsA("ImageLabel") then
							local base = ch.Name:gsub("%s*Icon$", "")
							local tex = ch:IsA("Decal") and ch.Texture or ch.Image
							local id = string.match(tostring(tex or ""), "%d+")
							if id and base ~= "" then
								_itemIconCache[_normItemKey(base)] = "rbxassetid://" .. id
							end
						end
					end
				end
			end)
			if _itemIconCache[nk] then return _itemIconCache[nk] end
		end
		if t11 and type(t11.EggTypes) == "table" then
			local et = t11.EggTypes[itemKey]
			if et and type(et.Icon) == "string" and et.Icon ~= "" then
				local id = string.match(et.Icon, "%d+")
				if id then
					_itemIconCache[nk] = "rbxassetid://" .. id
					return _itemIconCache[nk]
				end
			end
		end
		local fb = _ITEM_ICON_FALLBACK[nk]
		if fb then
			_itemIconCache[nk] = fb
			return fb
		end
		_itemIconCache[nk] = false
		return nil
	end
	local function _isDonatable(itemKey)
		if type(itemKey) ~= "string" or itemKey == "" then return false end
		if t11 and type(t11.EggTypes) == "table" then
			local et = t11.EggTypes[itemKey]
			if et then return et.DonatableToWindShrine == true end
		end
		return true
	end
	local function _pickPreferredDonation(def, eggs)
		if not def or type(def.donations) ~= "table" or #def.donations == 0 then
			return "FieldDice", 10, false
		end
		eggs = eggs or _getEggCounts()
		local fallbackItem, fallbackAmt = def.donations[1].item, def.donations[1].amount
		for _, d in ipairs(def.donations) do
			if _isDonatable(d.item) then
				if not fallbackItem then fallbackItem, fallbackAmt = d.item, d.amount end
				local have = tonumber(eggs[d.item]) or 0
				if have >= d.amount then
					return d.item, d.amount, true
				end
			end
		end
		return fallbackItem, fallbackAmt, ((tonumber(eggs[fallbackItem]) or 0) >= fallbackAmt)
	end

	-- In-game badge progress cache (refreshed at most every 2s)
	local _TIER_NAMES = {"Cadet", "Hotshot", "Ace", "Master", "Grandmaster"}
	local _badgeSetsCache = nil
	local _badgeCacheTs = 0
	local _badgeStatsCache = nil
	local function _normName(s)
		s = string.lower(tostring(s or ""))
		s = s:gsub("field", ""):gsub("patch", ""):gsub("forest", ""):gsub("[^%w]", "")
		return s
	end
	local function _refreshBadgeCache()
		local now = os.clock()
		if _badgeStatsCache and (now - _badgeCacheTs) < 2.0 then return end
		_badgeCacheTs = now
		pcall(function()
			if not (t11 and t11.Badges and t11.Badges.GetSets and t11.Badges.GetSetData) then return end
			if not _badgeSetsCache then
				local sets = u60(t11.Badges.GetSets)
				if type(sets) == "table" then _badgeSetsCache = sets end
			end
			local st = u60(ClientStatCache.Get)
			if type(st) == "table" then _badgeStatsCache = st end
		end)
	end
	local function _getBadgeData(hint)
		if not hint or hint == "" then return nil end
		_refreshBadgeCache()
		if not (_badgeSetsCache and _badgeStatsCache) then return nil end
		local hNorm = _normName(hint)
		local matchedKey = nil
		for k in _badgeSetsCache do
			local kn = _normName(k)
			if kn == hNorm then
				matchedKey = k
				break
			elseif not matchedKey and (string.find(kn, hNorm, 1, true) or string.find(hNorm, kn, 1, true)) then
				matchedKey = k
			end
		end
		if not matchedKey then return nil end
		local ok, d = pcall(function() return u60(t11.Badges.GetSetData, matchedKey, _badgeStatsCache) end)
		if not (ok and type(d) == "table") then return nil end
		local lastTier = tonumber(d.LastTier) or 0
		local tierName = (lastTier > 0 and _TIER_NAMES[lastTier]) or "Junior"
		local cur = tonumber(d.CurrentAmount) or 0
		local goal = tonumber(d.GoalAmount) or 0
		local pct = tonumber(d.PercentProgress)
		if pct == nil then
			pct = (goal > 0) and math.clamp(cur / goal, 0, 1) or 1
		else
			pct = math.clamp(pct, 0, 1)
		end
		return {
			name = matchedKey,
			label = hint,
			lastTier = lastTier,
			tierName = tierName,
			cur = cur,
			goal = goal,
			pct = pct,
		}
	end

	-- Returns: status ("available" | "locked" | "claimed" | "unknown"), summaryText
	local function _evalShiverStatus(def)
		if not def then return "locked", "Unavailable" end
		if _state.claimed[def.id] then
			return "claimed", "Claimed"
		end
		_refreshBadgeCache()
		if not (_badgeSetsCache and _badgeStatsCache) then
			return "unknown", "Stats loading..."
		end
		local reqTier = def.reqTier or 4
		local allOk = true
		local anyMissing = false
		local parts = {}
		for _, bHint in ipairs(def.badges or {}) do
			local bd = _getBadgeData(bHint)
			if not bd then
				anyMissing = true
				allOk = false
				table.insert(parts, bHint .. ": N/A")
			else
				local okT = bd.lastTier >= reqTier
				if not okT then allOk = false end
				if bd.lastTier >= 5 then
					table.insert(parts, bd.label .. ": GM")
				elseif okT then
					table.insert(parts, string.format("%s: %s %d%%", bd.label, bd.tierName, math.floor(bd.pct * 100 + 0.5)))
				else
					table.insert(parts, string.format("%s: %s %d%% (need %s)", bd.label, bd.tierName, math.floor(bd.pct * 100 + 0.5), _TIER_NAMES[reqTier] or "Master"))
				end
			end
		end
		if anyMissing and #parts > 0 then
			return "locked", table.concat(parts, " | ")
		end
		return allOk and "available" or "locked", table.concat(parts, " | ")
	end

	local function _findDefByLegacy(it)
		if not it then return nil end
		if it.shiverId and _shiverById[it.shiverId] then return _shiverById[it.shiverId] end
		local low = string.lower(tostring(it.label or ""))
		for _, def in ipairs(_SHIVERS) do
			if string.lower(def.label) == low or string.find(low, string.lower(def.label), 1, true) then
				return def
			end
		end
		return nil
	end

	local function _saveState()
		pcall(function()
			if type(writefile) ~= "function" then return end
			writefile(_SHIVER_FILE, HttpService:JSONEncode({
				version = 3,
				nextId = _state.nextId,
				queue = _state.queue,
				claimed = _state.claimed,
			}))
		end)
	end
	pcall(function()
		if type(isfile) == "function" and type(readfile) == "function" and isfile(_SHIVER_FILE) then
			local dec = HttpService:JSONDecode(readfile(_SHIVER_FILE))
			if type(dec) == "table" then
				if type(dec.claimed) == "table" then
					_state.claimed = dec.claimed
				end
				if type(dec.queue) == "table" then
					_state.queue = {}
					for _, it in ipairs(dec.queue) do
						local def = _findDefByLegacy(it)
						local sid = (def and def.id) or it.shiverId
						if it.done and sid then
							_state.claimed[sid] = _state.claimed[sid] or { ts = os.time(), msg = it.claimedMsg or it.lastResult or "done" }
						elseif sid and _shiverById[sid] then
							table.insert(_state.queue, {
								id = tonumber(it.id) or _state.nextId,
								shiverId = sid,
								label = _shiverById[sid].label,
								attempts = tonumber(it.attempts) or 0,
								lastResult = it.lastResult,
							})
						end
					end
				end
				_state.nextId = math.max(1, math.floor(tonumber(dec.nextId) or (#_state.queue + 1)))
			end
		end
	end)

	-- Native Atlas folder & minimal controls
	local _folder = v3816("Badge Shiver Farmer", Toys)

	toys.shiverfarm = v3818("Auto Badge Shivers", _folder, function(on)
		t3.windshrine()
		if on and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end, toys2, "shiverfarm", {
		Tooltip = "Runs Wind Shrine donations automatically until 100% of\navailable Badge Shivers are claimed (queued items first)."
	})

	local _statusLbl = v3814("Shrine: Ready", _folder, true)
	local _badgeLbl = v3814("Badge: —", _folder, false)
	_badgeLbl.TextTruncate = Enum.TextTruncate.AtEnd

	local _shiverDd, _shiverBtnIcon, _shiverBtnIcon2, _renderQueue
	_shiverDd = v3820("Badge Shiver", _folder, _shiverKeys, false, function(key)
		local def = _shiverByKey[key]
		if not def then return end
		_selectedId = def.id
		if _renderQueue then _renderQueue() end
	end, nil, nil, {
		Full = true,
		IconMap = _shiverIconMap,
	})
	if _shiverDd and _shiverDd.Button then
		_shiverDd.Button.TextTruncate = Enum.TextTruncate.AtEnd
		_shiverBtnIcon = instanceNew("ImageLabel")
		_shiverBtnIcon.BackgroundTransparency = 1
		_shiverBtnIcon.ScaleType = Enum.ScaleType.Fit
		_shiverBtnIcon.Position = UDim2.new(0, 5, 0.5, -7.5)
		_shiverBtnIcon.Size = UDim2.fromOffset(15, 15)
		_shiverBtnIcon.ZIndex = 2
		_shiverBtnIcon.Visible = false
		_shiverBtnIcon.Parent = _shiverDd.Button

		_shiverBtnIcon2 = instanceNew("ImageLabel")
		_shiverBtnIcon2.BackgroundTransparency = 1
		_shiverBtnIcon2.ScaleType = Enum.ScaleType.Fit
		_shiverBtnIcon2.Position = UDim2.new(0, 21, 0.5, -7.5)
		_shiverBtnIcon2.Size = UDim2.fromOffset(15, 15)
		_shiverBtnIcon2.ZIndex = 2
		_shiverBtnIcon2.Visible = false
		_shiverBtnIcon2.Parent = _shiverDd.Button
	end
	local _ddExtraIcons = {}
	if _shiverDd and _shiverDd.Items then
		for _, def in ipairs(_SHIVERS) do
			if def.icon2 then
				local rec = _shiverDd.Items[def.key]
				local btn = rec and rec[1]
				if btn then
					local ic2 = instanceNew("ImageLabel")
					ic2.BackgroundTransparency = 1
					ic2.ScaleType = Enum.ScaleType.Fit
					ic2.Image = def.icon2
					ic2.Position = UDim2.new(0, 21, 0.5, -7.5)
					ic2.Size = UDim2.fromOffset(15, 15)
					ic2.ZIndex = 2
					ic2.Parent = btn
					_ddExtraIcons[def.id] = ic2
				end
			end
		end
	end

	-- ONLY 1 button total: Add to Queue
	v3817("Add to Queue", _folder, function()
		local def = _shiverById[_selectedId]
		if not def then return end
		if _state.claimed[def.id] then
			_lastMsg = "Already claimed: " .. def.label
			if _renderQueue then _renderQueue() end
			return
		end
		for _, q in ipairs(_state.queue) do
			if q.shiverId == def.id then
				_lastMsg = "Already queued: " .. def.label
				if _renderQueue then _renderQueue() end
				return
			end
		end
		local st = _evalShiverStatus(def)
		local prefItem, prefAmt = _pickPreferredDonation(def, _getEggCounts())
		table.insert(_state.queue, {
			id = _state.nextId,
			shiverId = def.id,
			label = def.label,
			item = prefItem,
			amount = prefAmt,
			attempts = 0,
			lastResult = nil,
		})
		_state.nextId += 1
		if st == "locked" then
			_lastMsg = "Queued (locked): " .. def.label
		else
			_lastMsg = string.format("Added %s (%s× %s)", def.label, _fmtShort(prefAmt), prefItem)
		end
		_saveState()
		if _renderQueue then _renderQueue() end
	end)

	-- Visual strip: current donation -> reward for selected (or actively donating) shiver
	local _previewRow = instanceNew("Frame")
	_previewRow.Name = "ShiverPreviewRow"
	_previewRow.BackgroundTransparency = 1
	_previewRow.BorderSizePixel = 0
	_previewRow.Size = UDim2.new(1, -4, 0, 20)
	_previewRow.Parent = _folder.Box

	local _previewLayout = instanceNew("UIListLayout")
	_previewLayout.FillDirection = Enum.FillDirection.Horizontal
	_previewLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	_previewLayout.SortOrder = Enum.SortOrder.LayoutOrder
	_previewLayout.Padding = UDim.new(0, 4)
	_previewLayout.Parent = _previewRow

	-- Native progress header + thin flat 3px bar
	local _qHdrLbl = v3814("Claimed: 0/0 (0%)", _folder, false)
	local _progTrack = instanceNew("Frame")
	_progTrack.BackgroundColor3 = color33 or Color3.fromRGB(52, 53, 56)
	_progTrack.BorderSizePixel = 0
	_progTrack.Size = UDim2.new(1, -6, 0, 3)
	_progTrack.Parent = _folder.Box
	local _progFill = instanceNew("Frame")
	_progFill.BackgroundColor3 = color35 or Color3.fromRGB(41, 74, 122)
	_progFill.BorderSizePixel = 0
	_progFill.Size = UDim2.new(0, 0, 1, 0)
	_progFill.Parent = _progTrack

	-- Full-completion max verified reward icon strip
	local _maxLootRow = instanceNew("Frame")
	_maxLootRow.Name = "ShiverMaxLootRow"
	_maxLootRow.BackgroundTransparency = 1
	_maxLootRow.BorderSizePixel = 0
	_maxLootRow.Size = UDim2.new(1, -4, 0, 20)
	_maxLootRow.Parent = _folder.Box

	local _maxLootLayout = instanceNew("UIListLayout")
	_maxLootLayout.FillDirection = Enum.FillDirection.Horizontal
	_maxLootLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	_maxLootLayout.SortOrder = Enum.SortOrder.LayoutOrder
	_maxLootLayout.Padding = UDim.new(0, 5)
	_maxLootLayout.Parent = _maxLootRow

	local function _mkMiniChip(parent, order, iconUrl, txt, textColor, imgTrans)
		local wrap = instanceNew("Frame")
		wrap.BackgroundTransparency = 1
		wrap.BorderSizePixel = 0
		wrap.LayoutOrder = order
		wrap.AutomaticSize = Enum.AutomaticSize.X
		wrap.Size = UDim2.fromOffset(0, 18)
		wrap.Parent = parent
		local wl = instanceNew("UIListLayout")
		wl.FillDirection = Enum.FillDirection.Horizontal
		wl.VerticalAlignment = Enum.VerticalAlignment.Center
		wl.SortOrder = Enum.SortOrder.LayoutOrder
		wl.Padding = UDim.new(0, 2)
		wl.Parent = wrap
		if iconUrl and iconUrl ~= "" then
			local ic = instanceNew("ImageLabel")
			ic.BackgroundTransparency = 1
			ic.ScaleType = Enum.ScaleType.Fit
			ic.Image = iconUrl
			ic.ImageTransparency = imgTrans or 0
			ic.Size = UDim2.fromOffset(14, 14)
			ic.LayoutOrder = 1
			ic.Parent = wrap
		end
		if txt and txt ~= "" then
			local tx = instanceNew("TextLabel")
			tx.BackgroundTransparency = 1
			tx.AutomaticSize = Enum.AutomaticSize.X
			tx.Size = UDim2.fromOffset(0, 16)
			tx.Font = Enum.Font.GothamMedium
			tx.TextSize = 11
			tx.TextColor3 = textColor or Color3.fromRGB(224, 222, 234)
			tx.Text = txt
			tx.LayoutOrder = 2
			tx.Parent = wrap
		end
		return wrap
	end
	local function _clearRowChildren(frm)
		for _, ch in ipairs(frm:GetChildren()) do
			if ch:IsA("GuiObject") then ch:Destroy() end
		end
	end
	local _lastPreviewSig = ""
	local _lastMaxSig = ""

	-- Expandable queue list (modeled on Auto Progression: grows dynamically with rows, 1 × per row)
	local _ROW_H = 20
	local _queueHost = instanceNew("Frame")
	_queueHost.Name = "ShiverQueueList"
	_queueHost.BackgroundTransparency = 1
	_queueHost.BorderSizePixel = 0
	_queueHost.Size = UDim2.new(1, -4, 0, 0)
	_queueHost.Visible = false
	_queueHost.ClipsDescendants = true
	_queueHost.Parent = _folder.Box

	local _queueLayout = instanceNew("UIListLayout")
	_queueLayout.FillDirection = Enum.FillDirection.Vertical
	_queueLayout.SortOrder = Enum.SortOrder.LayoutOrder
	_queueLayout.Padding = UDim.new(0, 0)
	_queueLayout.Parent = _queueHost

	local _rowPool = {} -- id -> { frame, lbl, rmBtn, div }
	local _lastQueueH = 0
	local _conns = {}

	local function _findNextEligible(eggs)
		eggs = eggs or _getEggCounts()
		local nowClk = os.clock()
		local firstQueuedPend, firstEligible = nil, nil
		-- 1) Always drain user queue first in order
		for _, it in ipairs(_state.queue) do
			local def = _shiverById[it.shiverId]
			if def and not _state.claimed[def.id] then
				local st = _evalShiverStatus(def)
				local itemKey, amt, hasMats = _pickPreferredDonation(def, eggs)
				it.item = itemKey
				it.amount = amt
				if not firstQueuedPend and st ~= "locked" then
					firstQueuedPend = { id = it.id, shiverId = def.id, label = def.label, item = itemKey, amount = amt, fromQueue = true }
				end
				if st == "available" and hasMats and not firstEligible then
					firstEligible = { id = it.id, shiverId = def.id, label = def.label, item = itemKey, amount = amt, fromQueue = true }
				end
			end
		end
		if firstEligible then return firstEligible, firstQueuedPend end
		-- 2) Auto mode: claim remaining unlocked & unclaimed shivers until 100%
		if toys2.shiverfarm then
			local autoFallback = nil
			for _, def in ipairs(_SHIVERS) do
				if not _state.claimed[def.id] then
					local st = _evalShiverStatus(def)
					if st == "available" then
						local cdUntil = _missCooldown[def.id]
						if not cdUntil or nowClk >= cdUntil then
							local itemKey, amt, hasMats = _pickPreferredDonation(def, eggs)
							if hasMats then
								autoFallback = { id = 0, shiverId = def.id, label = def.label, item = itemKey, amount = amt, fromQueue = false }
								break
							end
						end
					end
				end
			end
			if autoFallback then
				return autoFallback, firstQueuedPend or autoFallback
			end
		end
		return nil, firstQueuedPend
	end

	local function _refreshDropdownColors()
		if not (_shiverDd and _shiverDd.Items) then return end
		for _, def in ipairs(_SHIVERS) do
			local itemRec = _shiverDd.Items[def.key]
			local btn = itemRec and itemRec[1]
			local ic1 = itemRec and itemRec[3]
			local ic2 = _ddExtraIcons[def.id]
			if btn and btn.Parent then
				local st = _evalShiverStatus(def)
				local pad = def.icon2 and "            " or (def.icon and "       " or "   ")
				local imgTrans = (st == "locked") and 0.55 or 0
				if ic1 then ic1.ImageTransparency = imgTrans end
				if ic2 then ic2.ImageTransparency = imgTrans end
				if st == "claimed" then
					btn.Text = pad .. def.label .. " ✓"
					btn.TextColor3 = Color3.fromRGB(130, 210, 155)
				elseif st == "locked" then
					btn.Text = pad .. def.label
					btn.TextColor3 = Color3.fromRGB(115, 115, 128)
				else
					btn.Text = pad .. def.label
					btn.TextColor3 = Color3.fromRGB(232, 228, 240)
				end
			end
		end
		local selDef = _shiverById[_selectedId]
		if selDef and _shiverDd.Button then
			local st = _evalShiverStatus(selDef)
			local suffix = (st == "claimed") and " ✓" or ""
			local imgTrans = (st == "locked") and 0.55 or 0
			if _shiverBtnIcon then
				_shiverBtnIcon.Image = selDef.icon or ""
				_shiverBtnIcon.ImageTransparency = imgTrans
				_shiverBtnIcon.Visible = (selDef.icon ~= nil and selDef.icon ~= "")
			end
			if _shiverBtnIcon2 then
				_shiverBtnIcon2.Image = selDef.icon2 or ""
				_shiverBtnIcon2.ImageTransparency = imgTrans
				_shiverBtnIcon2.Visible = (selDef.icon2 ~= nil and selDef.icon2 ~= "")
			end
			local pad = selDef.icon2 and "            " or (selDef.icon and "       " or "   ")
			_shiverDd.Button.Text = pad .. selDef.label .. suffix
			if st == "claimed" then
				_shiverDd.Button.TextColor3 = Color3.fromRGB(130, 210, 155)
			elseif st == "locked" then
				_shiverDd.Button.TextColor3 = Color3.fromRGB(135, 135, 148)
			else
				_shiverDd.Button.TextColor3 = Color3.fromRGB(236, 232, 244)
			end
		end
	end

	_renderQueue = function()
		local eggs = _getEggCounts()
		local cdLeft = _G._AtlasGetShrineCdLeft and _G._AtlasGetShrineCdLeft() or 0
		local nextElig, firstPend = _findNextEligible(eggs)

		-- Compute overall available/claimed counts across entire master catalog
		local availTotal, claimedAvail = 0, 0
		local lockedTotal = 0
		for _, def in ipairs(_SHIVERS) do
			local st = _evalShiverStatus(def)
			if st == "claimed" then
				availTotal += 1
				claimedAvail += 1
			elseif st == "available" then
				availTotal += 1
			elseif st == "locked" then
				lockedTotal += 1
			end
		end
		local pct = (availTotal > 0) and math.floor(claimedAvail / availTotal * 100 + 0.5) or 0

		_refreshDropdownColors()

		local cdTxt = (cdLeft > 0) and _fmtCd(cdLeft) or "Ready"
		local headTxt
		if availTotal > 0 and claimedAvail >= availTotal then
			headTxt = string.format("Shrine: %s | 100%% available claimed!", cdTxt)
		elseif nextElig then
			local have = tonumber(eggs[nextElig.item]) or 0
			headTxt = string.format("Shrine: %s | Next: %s (%s/%s %s)", cdTxt, tostring(nextElig.label), _fmtShort(have), _fmtShort(nextElig.amount), tostring(nextElig.item))
		elseif firstPend then
			local have = tonumber(eggs[firstPend.item]) or 0
			headTxt = string.format("Shrine: %s | Low mats: %s (%s/%s %s)", cdTxt, tostring(firstPend.label), _fmtShort(have), _fmtShort(firstPend.amount), tostring(firstPend.item))
		else
			headTxt = string.format("Shrine: %s | Idle (no eligible)", cdTxt)
		end
		if _lastMsg ~= "" then
			headTxt = headTxt .. " — " .. _lastMsg
		end
		_statusLbl.Text = headTxt

		-- Badge progress + auto-selected donation for currently selected shiver (single clean line)
		local selDef = _shiverById[_selectedId]
		if selDef then
			local _, bSummary = _evalShiverStatus(selDef)
			local pItem, pAmt = _pickPreferredDonation(selDef, eggs)
			local pHave = tonumber(eggs[pItem]) or 0
			_badgeLbl.Text = string.format("%s • %s× %s (%s)", bSummary, _fmtShort(pAmt), pItem, _fmtShort(pHave))
		else
			_badgeLbl.Text = "Select a Badge Shiver"
		end

		-- Visual 1: Donate -> Reward icon strip (highlights active Wind Shrine donation)
		local isSending = (_activeAttempt ~= nil and (os.clock() - (_activeAttempt.ts or 0)) <= 25)
		local pvDef = (isSending and _activeAttempt.shiverId and _shiverById[_activeAttempt.shiverId]) or selDef
		local pvItem, pvAmt, pvHaveOk
		if isSending and _activeAttempt.item then
			pvItem = _activeAttempt.item
			pvAmt = tonumber(_activeAttempt.amount) or 1
			pvHaveOk = true
		elseif pvDef then
			pvItem, pvAmt, pvHaveOk = _pickPreferredDonation(pvDef, eggs)
		end
		local pvSt = pvDef and _evalShiverStatus(pvDef) or "unknown"
		local pvSig = table.concat({
			isSending and "S" or "I",
			pvDef and pvDef.id or "",
			tostring(pvItem or ""),
			tostring(pvAmt or 0),
			pvHaveOk and "1" or "0",
			pvSt,
		}, "|")
		if pvSig ~= _lastPreviewSig then
			_lastPreviewSig = pvSig
			_clearRowChildren(_previewRow)
			if pvDef and pvItem then
				local ord = 1
				local dCol = isSending and Color3.fromRGB(245, 208, 120) or (pvHaveOk and Color3.fromRGB(224, 222, 234) or Color3.fromRGB(220, 125, 125))
				_mkMiniChip(_previewRow, ord, nil, isSending and "Sending:" or "Donate:", isSending and Color3.fromRGB(245, 208, 120) or Color3.fromRGB(162, 160, 178))
				ord += 1
				_mkMiniChip(_previewRow, ord, _getItemIcon(pvItem), "×" .. _fmtShort(pvAmt), dCol)
				ord += 1
				_mkMiniChip(_previewRow, ord, nil, "→", Color3.fromRGB(130, 128, 148))
				ord += 1
				if pvSt == "claimed" then
					_mkMiniChip(_previewRow, ord, nil, "Claimed ✓", Color3.fromRGB(130, 210, 155))
				elseif type(pvDef.rewards) == "table" and #pvDef.rewards > 0 then
					for _, rw in ipairs(pvDef.rewards) do
						_mkMiniChip(_previewRow, ord, _getItemIcon(rw.item), "×" .. _fmtShort(rw.amount), Color3.fromRGB(165, 232, 185))
						ord += 1
					end
				else
					_mkMiniChip(_previewRow, ord, nil, "Shiver loot", Color3.fromRGB(162, 160, 178))
				end
			end
		end

		-- Visual 2: Progress + full-completion max verified reward strip
		_qHdrLbl.Text = string.format("Claimed: %d/%d available (%d%%) • %d locked", claimedAvail, availTotal, pct, lockedTotal)
		_progFill.Size = UDim2.new(availTotal > 0 and math.clamp(claimedAvail / availTotal, 0, 1) or 0, 0, 1, 0)

		local maxOrder = { "StarJelly", "Glitter", "MagicBean", "Micro-Converter", "JellyBeans", "Treat" }
		local maxTotals, remTotals = {}, {}
		for _, def in ipairs(_SHIVERS) do
			if type(def.rewards) == "table" then
				local isClaimed = (_state.claimed[def.id] ~= nil)
				for _, rw in ipairs(def.rewards) do
					maxTotals[rw.item] = (maxTotals[rw.item] or 0) + rw.amount
					if not isClaimed then
						remTotals[rw.item] = (remTotals[rw.item] or 0) + rw.amount
					end
				end
			end
		end
		local maxParts = {}
		for _, ik in ipairs(maxOrder) do
			table.insert(maxParts, ik .. ":" .. tostring(remTotals[ik] or 0) .. "/" .. tostring(maxTotals[ik] or 0))
		end
		local maxSig = table.concat(maxParts, ",") .. "|" .. tostring(availTotal) .. ":" .. tostring(claimedAvail)
		if maxSig ~= _lastMaxSig then
			_lastMaxSig = maxSig
			_clearRowChildren(_maxLootRow)
			if availTotal > 0 and claimedAvail >= availTotal then
				_mkMiniChip(_maxLootRow, 1, nil, "Full rewards claimed ✓", Color3.fromRGB(130, 210, 155))
			else
				local ord = 1
				_mkMiniChip(_maxLootRow, ord, nil, "Max:", Color3.fromRGB(162, 160, 178))
				ord += 1
				for _, ik in ipairs(maxOrder) do
					local tot = maxTotals[ik] or 0
					if tot > 0 then
						local rem = remTotals[ik] or 0
						local dim = (rem == 0)
						_mkMiniChip(
							_maxLootRow,
							ord,
							_getItemIcon(ik),
							"×" .. _fmtShort(rem > 0 and rem or tot),
							dim and Color3.fromRGB(110, 155, 125) or Color3.fromRGB(232, 228, 240),
							dim and 0.55 or 0
						)
						ord += 1
					end
				end
			end
		end

		-- Render expandable native queue rows (1 × button on the right per row)
		local aliveIds = {}
		for idx, it in ipairs(_state.queue) do
			local def = _shiverById[it.shiverId]
			if def then
				aliveIds[it.id] = true
				local rowObj = _rowPool[it.id]
				if not (rowObj and rowObj.frame and rowObj.frame.Parent) then
					local rf = instanceNew("Frame")
					rf.Name = "ShiverRow"
					rf.BackgroundTransparency = 1
					rf.BorderSizePixel = 0
					rf.Size = UDim2.new(1, 0, 0, _ROW_H)
					rf.LayoutOrder = idx
					rf.Parent = _queueHost

					local div = instanceNew("Frame")
					div.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
					div.BackgroundTransparency = 0.72
					div.BorderSizePixel = 0
					div.Position = UDim2.fromOffset(2, 0)
					div.Size = UDim2.new(1, -4, 0, 1)
					div.Parent = rf

					local ic1 = instanceNew("ImageLabel")
					ic1.BackgroundTransparency = 1
					ic1.ScaleType = Enum.ScaleType.Fit
					ic1.Image = def.icon or ""
					ic1.Position = UDim2.new(0, 2, 0.5, -7)
					ic1.Size = UDim2.fromOffset(14, 14)
					ic1.Visible = (def.icon ~= nil and def.icon ~= "")
					ic1.Parent = rf

					local ic2 = instanceNew("ImageLabel")
					ic2.BackgroundTransparency = 1
					ic2.ScaleType = Enum.ScaleType.Fit
					ic2.Image = def.icon2 or ""
					ic2.Position = UDim2.new(0, 17, 0.5, -7)
					ic2.Size = UDim2.fromOffset(14, 14)
					ic2.Visible = (def.icon2 ~= nil and def.icon2 ~= "")
					ic2.Parent = rf

					local textX = def.icon2 and 34 or (def.icon and 19 or 2)
					local lbl = instanceNew("TextLabel")
					lbl.BackgroundTransparency = 1
					lbl.Position = UDim2.fromOffset(textX, 1)
					lbl.Size = UDim2.new(1, -(textX + 22), 1, -1)
					lbl.Font = Enum.Font.GothamMedium
					lbl.TextSize = 11
					lbl.TextXAlignment = Enum.TextXAlignment.Left
					lbl.TextTruncate = Enum.TextTruncate.AtEnd
					lbl.TextColor3 = Color3.fromRGB(220, 220, 228)
					lbl.Parent = rf

					local rmBtn = instanceNew("TextButton")
					rmBtn.AutoButtonColor = false
					rmBtn.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
					rmBtn.BackgroundTransparency = 1
					rmBtn.BorderSizePixel = 0
					rmBtn.Position = UDim2.new(1, -20, 0.5, -9)
					rmBtn.Size = UDim2.fromOffset(18, 18)
					rmBtn.Font = Enum.Font.GothamMedium
					rmBtn.TextSize = 13
					rmBtn.TextColor3 = Color3.fromRGB(190, 188, 206)
					rmBtn.Text = "×"
					rmBtn.Parent = rf

					local rowId = it.id
					rmBtn.MouseEnter:Connect(function()
						rmBtn.BackgroundTransparency = 0.25
						rmBtn.TextColor3 = Color3.fromRGB(245, 130, 130)
					end)
					rmBtn.MouseLeave:Connect(function()
						rmBtn.BackgroundTransparency = 1
						rmBtn.TextColor3 = Color3.fromRGB(190, 188, 206)
					end)
					rmBtn.Activated:Connect(function()
						for ri, q in ipairs(_state.queue) do
							if q.id == rowId then
								_lastMsg = "Removed: " .. tostring(q.label)
								table.remove(_state.queue, ri)
								_saveState()
								if _renderQueue then _renderQueue() end
								return
							end
						end
					end)

					rowObj = { frame = rf, lbl = lbl, ic1 = ic1, ic2 = ic2, rmBtn = rmBtn, div = div }
					_rowPool[it.id] = rowObj
				else
					rowObj.frame.LayoutOrder = idx
				end
				rowObj.div.Visible = (idx > 1)
				local st = _evalShiverStatus(def)
				local imgTrans = (st == "locked") and 0.55 or 0
				if rowObj.ic1 then rowObj.ic1.ImageTransparency = imgTrans end
				if rowObj.ic2 then rowObj.ic2.ImageTransparency = imgTrans end
				local pItem, pAmt, hasMats = _pickPreferredDonation(def, eggs)
				local isNext = (nextElig and nextElig.fromQueue and nextElig.id == it.id)
				local tag
				if st == "claimed" then
					tag = "✓"
					rowObj.lbl.TextColor3 = Color3.fromRGB(130, 210, 155)
				elseif st == "locked" then
					tag = "LOCKED"
					rowObj.lbl.TextColor3 = Color3.fromRGB(115, 115, 128)
				elseif not hasMats then
					tag = "LOW"
					rowObj.lbl.TextColor3 = Color3.fromRGB(220, 125, 125)
				elseif isNext then
					tag = "NEXT"
					rowObj.lbl.TextColor3 = Color3.fromRGB(244, 242, 250)
				else
					tag = tostring(idx)
					rowObj.lbl.TextColor3 = Color3.fromRGB(205, 205, 215)
				end
				local tryStr = ((it.attempts or 0) > 0 and st ~= "claimed") and string.format(" • try %d", it.attempts) or ""
				rowObj.lbl.Text = string.format("%s — %s× %s [%s]%s", def.label, _fmtShort(pAmt), pItem, tag, tryStr)
			end
		end
		for rid, rowObj in _rowPool do
			if not aliveIds[rid] then
				if rowObj.frame and rowObj.frame.Parent then rowObj.frame:Destroy() end
				_rowPool[rid] = nil
			end
		end

		local targetH = #_state.queue * _ROW_H
		_queueHost.Visible = (#_state.queue > 0)
		_queueHost.Size = UDim2.new(1, -4, 0, targetH)
		if targetH ~= _lastQueueH then
			_lastQueueH = targetH
			if t5.RefreshFolder and not (_shiverDd and _shiverDd.Open) then
				pcall(t5.RefreshFolder, _folder)
			end
		end
	end

	-- Global hooks used by windshrine task (u2118)
	local function _markShiverClaimed(entry, msg)
		if not entry then return end
		local sid = entry.shiverId
		if sid then
			_state.claimed[sid] = { ts = os.time(), msg = msg or "shiver" }
			_missCooldown[sid] = nil
			-- Automatically remove from active queue once claimed
			for i = #_state.queue, 1, -1 do
				if _state.queue[i].shiverId == sid then
					table.remove(_state.queue, i)
				end
			end
		end
		_lastMsg = "Claimed: " .. tostring(entry.label)
		if t6 and t6.log then t6.log("SHIVER CLAIMED: " .. tostring(entry.label) .. (msg and (" | " .. msg) or "")) end
		if t6 and t6.status then t6.status(nil, "SHIVER CLAIMED: " .. tostring(entry.label)) end
		_activeAttempt = nil
		_saveState()
		_renderQueue()
	end
	_G._AtlasPickNextShiver = function(eggs)
		local picked = _findNextEligible(eggs)
		return picked
	end
	_G._AtlasOnShiverAttemptStart = function(entry)
		if not entry then return end
		_activeAttempt = {
			id = entry.id,
			shiverId = entry.shiverId,
			label = entry.label,
			item = entry.item,
			amount = entry.amount,
			ts = os.clock(),
		}
		if entry.fromQueue then
			for _, it in ipairs(_state.queue) do
				if it.id == entry.id then
					it.attempts = (it.attempts or 0) + 1
					it.lastResult = "pending"
					break
				end
			end
		end
		_saveState()
		_renderQueue()
	end
	_G._AtlasOnShiverAttemptResult = function(entry, okDon, donRes)
		if not entry then return end
		if not okDon or donRes == false then
			if entry.fromQueue then
				for _, it in ipairs(_state.queue) do
					if it.id == entry.id then
						it.attempts = math.max(0, (it.attempts or 1) - 1)
						it.lastResult = "failed"
						break
					end
				end
			end
			if entry.shiverId then _missCooldown[entry.shiverId] = os.clock() + 180 end
			_activeAttempt = nil
			_lastMsg = "Donate failed: " .. tostring(donRes)
			_saveState(); _renderQueue()
			return
		end
		if type(donRes) == "string" then
			local lr = string.lower(donRes)
			if string.find(lr, "shiver", 1, true) or string.find(lr, "дрож", 1, true) then
				_markShiverClaimed(entry, donRes)
				return
			end
		end
		local attSid = entry.shiverId
		local attTs = _activeAttempt and _activeAttempt.ts
		task.delay(15, function()
			if _activeAttempt and _activeAttempt.shiverId == attSid and _activeAttempt.ts == attTs then
				if attSid then _missCooldown[attSid] = os.clock() + 3600 end
				_lastMsg = "No shiver (" .. tostring(entry.label) .. ") — trying next"
				if t6 and t6.log then t6.log("Shiver miss: " .. tostring(entry.label) .. " (" .. tostring(entry.amount) .. "x " .. tostring(entry.item) .. ")") end
				_activeAttempt = nil
				_saveState()
				_renderQueue()
			end
		end)
	end

	-- Listen to Wind Shrine shiver alerts in PlayerGui.ScreenGui.Alerts
	pcall(function()
		local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
		local sg = pg and pg:FindFirstChild("ScreenGui")
		local alertsFld = sg and sg:FindFirstChild("Alerts")
		if alertsFld then
			table.insert(_conns, alertsFld.ChildAdded:Connect(function(ch)
				if not ch or not ch:IsA("TextLabel") then return end
				task.defer(function()
					if not (ch and ch.Parent) then return end
					local txt = tostring(ch.Text or "")
					local low = string.lower(txt)
					if string.find(low, "shiver", 1, true) or string.find(low, "дрож", 1, true) then
						if _activeAttempt and (os.clock() - _activeAttempt.ts) <= 25 then
							_markShiverClaimed(_activeAttempt, txt)
						else
							_lastMsg = "Shiver: " .. txt:gsub("<[^>]->", "")
							if t6 and t6.log then t6.log("SHIVER ALERT: " .. txt) end
							_renderQueue()
						end
					end
				end)
			end))
		end
	end)

	-- Live refresh (CD countdown, inventory, badge availability, expandable rows)
	local _uiAlive = true
	task.spawn(function()
		while _uiAlive and _AtlasCore.Active do
			if (not ScreenGui or ScreenGui.Enabled) and (not _folder or _folder.Open) then
				pcall(_renderQueue)
			end
			task.wait(1.0)
		end
	end)
	_AtlasCore.RegisterCleanup(function()
		_uiAlive = false
		for _, c in ipairs(_conns) do
			if c and c.Disconnect then pcall(c.Disconnect, c) end
		end
		table.clear(_conns)
		_G._AtlasPickNextShiver = nil
		_G._AtlasOnShiverAttemptStart = nil
		_G._AtlasOnShiverAttemptResult = nil
		_G._AtlasRunShiverNow = nil
		_G._AtlasGetShrineCdLeft = nil
	end)
	_renderQueue()
end
local Materials = v3816("Materials", Toys)
toys.materials = v3818("Auto Materials", Materials, function(p742)
	t1.tasks.materials = p742 or nil
	if p742 and not toys2.enabled then
		t5.ToggleSwitch(toys.enabled, true)
	end
end, toys2, "materials")
v3823("Configure Materials", "Materials", Materials, toys2, "materials2")
do
	local Stickers = v3816("Stickers", Toys)
	local now2
	toys.stacker = v3818("Auto Sticker Stacker", Stickers, function(p743)
		t3.stacker()
		if p743 and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
	end, toys2, "stacker")
	if _G._AtlasAttachToyCd then
		_G._AtlasAttachToyCd(toys.stacker, "Sticker Stack", 3600, "StickerStack")
	end
	toys.tickets = v3818("Use Tickets If No Sticker", Stickers, t3.stacker, toys2, "tickets")
	if toys2.smartStacker == nil then toys2.smartStacker = false end
	if toys2.smartStackerSkipSkins == nil then toys2.smartStackerSkipSkins = true end
	if toys2.smartStackerSkipStarSigns == nil then toys2.smartStackerSkipStarSigns = false end
	toys.smartStacker = v3818("Smart Auto-Stack Missing", Stickers, function(on)
		if on and not toys2.stacker then
			toys2.stacker = true
			if toys.stacker then pcall(t5.ToggleSwitch, toys.stacker, true, true) end
		end
		if on and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
		t3.stacker()
	end, toys2, "smartStacker", {
		Tooltip = "Automatically detects stickers missing from your Sticker Stack\nand donates them as soon as you obtain them."
	})
	toys.smartStackerSkipSkins = v3818("Smart: Skip Cub/Hive Skins", Stickers, function()
		t3.stacker()
		if _G._AtlasRefreshSmartStackSummary then pcall(_G._AtlasRefreshSmartStackSummary) end
	end, toys2, "smartStackerSkipSkins")
	toys.smartStackerSkipStarSigns = v3818("Smart: Skip Star Signs", Stickers, function()
		t3.stacker()
		if _G._AtlasRefreshSmartStackSummary then pcall(_G._AtlasRefreshSmartStackSummary) end
	end, toys2, "smartStackerSkipStarSigns")
	local _ssLbl = v3814("Stacked: — | Unstacked: — | Selected: 0", Stickers)
	local function _refreshSmartStackSummary()
		if not (_ssLbl and _ssLbl.Parent) then return end
		local selN = 0
		if type(toys2.smartStackerList) == "table" then
			for _, on in pairs(toys2.smartStackerList) do
				if on then selN += 1 end
			end
		end
		if _G._AtlasScanStickers then
			local info = _G._AtlasScanStickers()
			local unstackedN = #(info.ownedUnstacked or {}) + #(info.missingUnowned or {})
			_ssLbl.Text = string.format("Stacked: %d/%d | Unstacked: %d | Selected: %d", info.stackedCount or 0, info.totalCount or 0, unstackedN, selN)
		else
			_ssLbl.Text = string.format("Selected: %d (open to scan)", selN)
		end
	end
	_G._AtlasRefreshSmartStackSummary = _refreshSmartStackSummary
	v3823("Configure Stickers", "Unstacked Stickers", Stickers, toys2, "smartStackerList")
	task.defer(_refreshSmartStackSummary)
	v3823("Configure Stickers", "Stacker Stickers", Stickers, toys2, "stickers1")
	toys.discard = v3818("Auto Discard Stickers", Stickers, v73, toys2, "discard")
	v3823("Configure Stickers", "Discard Stickers", Stickers, toys2, "stickers2")
	toys.printer = v3818("Auto Sticker Printer", Stickers, function(p744)
		t3.toys("Sticker Printer", p744)
		if p744 and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
	end, toys2, "printer")
	if _G._AtlasAttachToyCd then
		_G._AtlasAttachToyCd(toys.printer, "Sticker Printer", 3600, "StickerPrinter")
	end
	local _eggIconMap = {}
	pcall(function()
		local eggFolder = ReplicatedStorage:FindFirstChild("EggTypes")
		for _, label in ipairs({
				"Basic Egg",
				"Silver Egg",
				"Gold Egg",
				"Diamond Egg",
				"Mythic Egg",
				"Star Egg",
				"Gifted Silver Egg",
				"Gifted Gold Egg",
				"Gifted Diamond Egg",
				"Gifted Mythic Egg"
			}) do
			local key = label:gsub("%s+", "")
			local dec = eggFolder and eggFolder:FindFirstChild(key .. "Icon")
			if dec and dec:IsA("Decal") and dec.Texture ~= "" then
				local d = tostring(dec.Texture):match("%d+")
				if d then _eggIconMap[label] = "rbxassetid://" .. d end
			elseif t11.EggTypes and t11.EggTypes[key] and t11.EggTypes[key].Icon then
				local d = tostring(t11.EggTypes[key].Icon):match("%d+")
				if d then _eggIconMap[label] = "rbxassetid://" .. d end
			end
		end
	end)
	toys.printereggs = v3820("Egg Types", Stickers, {
		"Basic Egg",
		"Silver Egg",
		"Gold Egg",
		"Diamond Egg",
		"Mythic Egg",
		"Star Egg",
		"Gifted Silver Egg",
		"Gifted Gold Egg",
		"Gifted Diamond Egg",
		"Gifted Mythic Egg"
	}, nil, function()
		if toys2.printer then
			t3.toys("Sticker Printer", false)
			t3.toys("Sticker Printer", true)
		end
	end, toys2, "printereggs", {
		Multiple = true,
		IconMap = _eggIconMap
	})
	-- Auto Hidden Stickers (native checkbox toggle + live accurate status)
	do
		if toys2.hiddenstickers == nil then toys2.hiddenstickers = false end
		t3.hiddenstickers = function()
			local on = (t12.toys and t12.toys.enabled and t12.toys.hiddenstickers) == true
			if t10 and t10.hiddenstickers then pcall(t10.hiddenstickers, on) end
			if _G._AtlasResetHsBackoff then pcall(_G._AtlasResetHsBackoff) end
			if on then
				t1:Cancel("hiddenstickers", true, t1.task1, "cancelled", true)
			else
				t1.tasks.hiddenstickers = nil
				t1:Cancel("hiddenstickers", false, t1.task1, "cancelled", true)
			end
		end
		toys.hiddenstickers = v3818("Auto Hidden Stickers", Stickers, function(on)
			if on and not toys2.enabled then
				t5.ToggleSwitch(toys.enabled, true)
			end
			t3.hiddenstickers()
			if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
		end, toys2, "hiddenstickers", {
			Tooltip = "Automatically walks to reachable Hidden Stickers\nand clicks them when enabled."
		})
		local _hsStatLbl = v3814("Hidden Stickers: scanning...", Stickers, false)
		_hsStatLbl.TextTruncate = Enum.TextTruncate.AtEnd

		local function _refreshHsLabel()
			if not _hsStatLbl or not _hsStatLbl.Parent then return end
			local cnt, sk, ign = 0, 0, 0
			if _G._AtlasGatherHiddenStickers then
				local list, skip, ignored = _G._AtlasGatherHiddenStickers(true)
				cnt = type(list) == "table" and #list or 0
				sk = tonumber(skip) or 0
				ign = tonumber(ignored) or 0
			end
			local parts = {}
			if sk > 0 then table.insert(parts, string.format("%d Seeker", sk)) end
			if ign > 0 then table.insert(parts, string.format("%d ignored", ign)) end
			local extra = (#parts > 0) and (" • " .. table.concat(parts, " • ")) or ""
			local hsSt = _G._AtlasHiddenStickerState
			if hsSt and hsSt.running then
				_hsStatLbl.Text = string.format("Hidden Stickers: collecting (%d left)%s", cnt, extra)
				_hsStatLbl.TextColor3 = Color3.fromRGB(245, 208, 120)
			elseif cnt > 0 then
				_hsStatLbl.Text = string.format("Hidden Stickers: %d ready%s", cnt, extra)
				_hsStatLbl.TextColor3 = toys2.hiddenstickers and Color3.fromRGB(130, 210, 155) or Color3.fromRGB(215, 212, 224)
			else
				_hsStatLbl.Text = "Hidden Stickers: 0 ready" .. extra
				_hsStatLbl.TextColor3 = Color3.fromRGB(155, 155, 170)
			end
		end

		task.defer(function()
			if toys2.hiddenstickers then
				t3.hiddenstickers()
			end
			_refreshHsLabel()
		end)
		t9:Add("hiddenStickerStatusUI", function()
			while _hsStatLbl and _hsStatLbl.Parent do
				if Stickers.Open then
					pcall(_refreshHsLabel)
				end
				task.wait(1.5)
			end
		end)
		if t5.RefreshFolder then pcall(t5.RefreshFolder, Stickers) end
	end
end
do
	local Progression = v3816("Progression", Toys)
	toys.prog = v3818("Auto Progression", Progression, function(p746)
		t3.progression()
		if p746 and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
	end, toys2, "prog")
	local function v4730(p747)
		t3.progression()
		toys.nextitem.Text = "Next item: ?"
		toys.hiveslot.Text = "Next hive slot: 0?"
		toys2.route = p747
		if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
	end
	do
		if type(t12.options) ~= "table" then t12.options = {} end
		if type(t12.options.progBranches) ~= "table" then t12.options.progBranches = {} end
		local allBranchCandidates = {
			"Petal Wand",
			"Dark Scythe",
			"Tide Popper",
			"Gummyballer",
			"Coconut Canister",
			"Coconut Belt",
			"Petal Belt",
			"Diamond Mask",
			"Demon Mask",
			"Gummy Mask",
			"Gummy Boots",
			"Coconut Clogs",
			"Cobalt Guard",
			"Crimson Guard",
			"HydroponicPlanter",
			"Heat-TreatedPlanter",
			"PetalPlanter",
			"PlentyPlanter",
		}
		local function _isItemOwned(itemName)
			local owned = false
			pcall(function()
				local st = u60(ClientStatCache.Get)
				if not st then return end
				local clean = itemName:gsub("%s+", "")
				if st.Eggs and tonumber(st.Eggs[clean]) and tonumber(st.Eggs[clean]) > 0 then owned = true; return end
				if st.EquippedCollector == itemName or st.EquippedSprinkler == itemName then owned = true; return end
				local eq = st.EquippedAccessories or {}
				for _, v in eq do if v == itemName then owned = true; return end end
				if type(st.Collector) == "table" and st.Collector[itemName] then owned = true; return end
				if type(st.Collectors) == "table" and (st.Collectors[itemName] or table.find(st.Collectors, itemName)) then owned = true; return end
				if type(st.Accessories) == "table" and (st.Accessories[itemName] or table.find(st.Accessories, itemName)) then owned = true; return end
				if type(st.Boots) == "table" and (st.Boots[itemName] or table.find(st.Boots, itemName)) then owned = true; return end
				if type(st.Guards) == "table" and (st.Guards[itemName] or table.find(st.Guards, itemName)) then owned = true; return end
				if type(st.Belts) == "table" and (st.Belts[itemName] or table.find(st.Belts, itemName)) then owned = true; return end
				if type(st.Masks) == "table" and (st.Masks[itemName] or table.find(st.Masks, itemName)) then owned = true; return end
				if type(st.Bags) == "table" and (st.Bags[itemName] or table.find(st.Bags, itemName)) then owned = true; return end
			end)
			return owned
		end
		local function _getUnownedItems()
			local items = {}
			for _, nm in ipairs(allBranchCandidates) do
				if not _isItemOwned(nm) then
					table.insert(items, nm)
				end
			end
			if#items == 0 then
				items = table.clone(allBranchCandidates)
			end
			return items
		end
		local function _getStageName(stage)
			if type(stage) == "string" then return stage end
			if type(stage) == "table" then return stage.a end
			return nil
		end
		local function _estimateReadiness(itemName, stats)
			if not itemName or not stats then return 0 end
			local ok = false
			local pct = 0
			pcall(function()
				local shop = t11 and t11.Shop
				local def = shop and shop[itemName]
				if not def then return end
				local needCnt, sum = 0, 0
				if tonumber(def.Cost) and def.Cost > 0 then
					local h = LocalPlayer and LocalPlayer:FindFirstChild("CoreStats") and tonumber(LocalPlayer.CoreStats.Honey.Value) or 0
					needCnt += 1
					sum += math.clamp(h / def.Cost, 0, 1)
				end
				if type(def.Ingredients) == "table" then
					for _, ing in ipairs(def.Ingredients) do
						local have =(stats.Eggs and tonumber(stats.Eggs[ing.Type])) or 0
						local amt = tonumber(ing.Amount) or 1
						needCnt += 1
						sum += math.clamp(have / amt, 0, 1)
					end
				end
				if needCnt > 0 then pct =(sum / needCnt) * 100; ok = true end
			end)
			return ok and pct or 0
		end
		local progPlanterIcons = {
			["PlentyPlanter"] = "rbxassetid://8310373847",
			["PetalPlanter"] = "rbxassetid://8284657454",
			["HydroponicPlanter"] = "rbxassetid://8284655951",
			["Heat-TreatedPlanter"] = "rbxassetid://8284652694",
			["PesticidePlanter"] = "rbxassetid://8284650236",
			["TackyPlanter"] = "rbxassetid://8284648621",
			["Red ClayPlanter"] = "rbxassetid://8284644329",
			["Blue ClayPlanter"] = "rbxassetid://8284645953",
			["CandyPlanter"] = "rbxassetid://8284643507",
			["PlasticPlanter"] = "rbxassetid://8284642158",
		}
		local progBuffIcons = {
			["Coconut Canister"] = "Coconut Shield Icon",
			["Coconut Belt"] = "Coconut Belt Icon",
			["Petal Belt"] = "Petal Belt Icon",
			["Honeycomb Belt"] = "Honeycomb Belt Icon",
			["Gummy Mask"] = "Gummy Mask Icon",
			["Diamond Mask"] = "Diamond Mask Icon",
			["Demon Mask"] = "Demon Mask Icon",
			["Gummy Boots"] = "Gummy Boots Icon",
			["Coconut Clogs"] = "Coconut Clogs Icon",
			["Cobalt Guard"] = "Cobalt Guard Icon",
			["Crimson Guard"] = "Crimson Guard Icon",
			["Gummyballer"] = "Gummyball Icon",
			["Dark Scythe"] = "Dark Heat Icon",
			["Tide Popper"] = "Tide Power Icon",
		}
		local progAnalogEggIcons = {
			["Petal Wand"] = "SpiritPetalIcon",
		}
		local progIconMap = {}
		local function _resolveProgIcon(key)
			if not key then return nil end
			if progPlanterIcons[key] then return progPlanterIcons[key] end
			local id
			pcall(function()
				local info = t11 and t11.EggTypes and t11.EggTypes[key]
				local eggFolder = ReplicatedStorage:FindFirstChild("EggTypes")
				local clean = key:gsub("%s+", "")
				local decal = eggFolder and (eggFolder:FindFirstChild(key .. "Icon") or eggFolder:FindFirstChild(clean .. "Icon"))
				id =(decal and decal:IsA("Decal") and decal.Texture) or (info and info.Icon)
				if not id and progBuffIcons[key] then
					local buffsFolder = ReplicatedStorage:FindFirstChild("Buffs")
					local bDecal = buffsFolder and buffsFolder:FindFirstChild(progBuffIcons[key])
					if bDecal and bDecal:IsA("Decal") then
						id = bDecal.Texture
					end
				end
				if not id and progAnalogEggIcons[key] and eggFolder then
					local aDecal = eggFolder:FindFirstChild(progAnalogEggIcons[key])
					if aDecal and aDecal:IsA("Decal") then
						id = aDecal.Texture
					end
				end
			end)
			local digits = id and tostring(id):match("%d+")
			return digits and ("rbxassetid://" .. digits) or nil
		end
		local function _refreshProgIcons()
			for _, nm in ipairs(allBranchCandidates) do
				local sp = _G._AtlasGetGoalSprite and _G._AtlasGetGoalSprite(nm)
				if sp then
					progIconMap[nm] = sp
				else
					local ic = _resolveProgIcon(nm)
					if ic then
						progIconMap[nm] = ic
					end
				end
			end
		end
		_refreshProgIcons()
		local unownedItems = _getUnownedItems()
		local bStatus = v3814("Progression: empty (choose Step 1)", Progression, true)
		bStatus.Size = UDim2.new(1, - 6, 0, 17)
		bStatus.AutomaticSize = Enum.AutomaticSize.Y
		bStatus.TextWrapped = true
		local stepDrops = {}
		local stepBtnIcons = {}
		local _syncing = false
		local _syncProgressionChain
		local function _normalizeStages()
			local src = t12.options.progBranches
			local clean = {}
			local seen = {}
			for _, stg in ipairs(src) do
				local nm = _getStageName(stg)
				if nm and nm ~= "" and not seen[nm] and not _isItemOwned(nm) then
					seen[nm] = true
					if type(stg) == "table" and stg.b and stg.b ~= nm then
						table.insert(clean, {a = nm, b = stg.b})
					else
						table.insert(clean, {a = nm})
					end
				end
			end
			t12.options.progBranches = clean
		end
		local function _renderProgressionText()
			local list = t12.options.progBranches
			if#list == 0 then
				bStatus.Text = "Progression: empty (choose Step 1)"
				return
			end
			local st = u60(ClientStatCache.Get)
			local parts = {}
			for _, stage in ipairs(list) do
				local aName = _getStageName(stage)
				local pA = _estimateReadiness(aName, st)
				if type(stage) == "table" and stage.b and stage.b ~= aName then
					local pB = _estimateReadiness(stage.b, st)
					table.insert(parts, string.format("%s (%.0f%%) | %s (%.0f%%)", tostring(aName), pA, tostring(stage.b), pB))
				else
					table.insert(parts, string.format("%s (%.0f%%)", tostring(aName), pA))
				end
			end
			bStatus.Text = "Progression: " .. table.concat(parts, " -> ")
		end
		local stepRemBtns = {}
		local maxSlots = math.max(1, #unownedItems)
		for i = 1, maxSlots do
			local dd
			dd = v3820("Step " .. i, Progression, unownedItems, nil, function(v)
				if _syncing then return end
				if not v or v == "" then return end
				local list = t12.options.progBranches
				list[i] = {a = v}
				local j = i + 1
				while j <= #list do
					if _getStageName(list[j]) == v then
						table.remove(list, j)
					else
						j += 1
					end
				end
				if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
				_syncProgressionChain()
				if _G._AtlasRefreshProgReqs then task.defer(_G._AtlasRefreshProgReqs) end
			end, nil, nil, {Full = true, IconMap = progIconMap})
			if dd.Button then
				dd.Button.TextTruncate = Enum.TextTruncate.AtEnd
				local ic = instanceNew("ImageLabel")
				ic.BackgroundTransparency = 1
				ic.ScaleType = Enum.ScaleType.Fit
				ic.Position = UDim2.new(0, 5, 0.5, - 7.5)
				ic.Size = UDim2.fromOffset(15, 15)
				ic.ZIndex = 2
				ic.Visible = false
				ic.Parent = dd.Button
				stepBtnIcons[i] = ic
				local remBtn = instanceNew("TextButton")
				remBtn.Name = "RemoveProgStep"
				remBtn.Text = "×"
				remBtn.Font = Enum.Font.GothamBold
				remBtn.TextSize = 13
				remBtn.TextColor3 = Color3.fromRGB(255, 168, 160)
				remBtn.BackgroundColor3 = Color3.fromRGB(58, 34, 38)
				remBtn.BackgroundTransparency = 0.15
				remBtn.BorderSizePixel = 0
				remBtn.AutoButtonColor = true
				remBtn.Size = UDim2.fromOffset(16, 16)
				remBtn.Position = UDim2.new(1, - 38, 0.5, - 8)
				remBtn.ZIndex = 6
				remBtn.Visible = false
				remBtn.Parent = dd.Button
				local rbc = instanceNew("UICorner")
				rbc.CornerRadius = UDim.new(0, 3)
				rbc.Parent = remBtn
				local rbs = instanceNew("UIStroke")
				rbs.Color = Color3.fromRGB(115, 58, 64)
				rbs.Transparency = 0.45
				rbs.Thickness = 1
				rbs.Parent = remBtn
				remBtn.Activated:Connect(function()
					if _syncing then return end
					local list = t12.options.progBranches
					if list[i] then
						table.remove(list, i)
						if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
						_syncProgressionChain()
						if _G._AtlasRefreshProgReqs then task.defer(_G._AtlasRefreshProgReqs) end
					end
				end)
				stepRemBtns[i] = remBtn
			end
			dd.Instance.Visible = (i == 1)
			stepDrops[i] = dd
		end
		_syncProgressionChain = function()
			if _syncing then return end
			_syncing = true
			_refreshProgIcons()
			unownedItems = _getUnownedItems()
			_normalizeStages()
			local list = t12.options.progBranches
			local visibleCount = math.min(#list + 1, #stepDrops, math.max(1, #unownedItems))
			local usedBefore = {}
			for i = 1, #stepDrops do
				local dd = stepDrops[i]
				local btnIc = stepBtnIcons[i]
				local remBtn = stepRemBtns[i]
				if i <= visibleCount then
					dd.Instance.Visible = true
					local curStage = list[i]
					local curName = curStage and _getStageName(curStage) or nil
					local avail = {}
					for _, nm in ipairs(unownedItems) do
						if not usedBefore[nm] then
							table.insert(avail, nm)
						end
					end
					if t5.RemoveAllDropdownItems and t5.AddDropdownItem then
						t5.RemoveAllDropdownItems(dd)
						for _, nm in ipairs(avail) do
							t5.AddDropdownItem(dd, Progression, nm)
						end
					end
					local curIcon = curName and progIconMap[curName] or nil
					if btnIc then
						if type(curIcon) == "table" then
							btnIc.Image = curIcon.image or ""
							btnIc.ImageRectOffset = curIcon.offset or Vector2.zero
							btnIc.ImageRectSize = curIcon.size or Vector2.new(64, 64)
							btnIc.Visible = (curIcon.image ~= nil and curIcon.image ~= "")
						else
							btnIc.Image = curIcon or ""
							btnIc.ImageRectOffset = Vector2.zero
							btnIc.ImageRectSize = Vector2.zero
							btnIc.Visible = curIcon ~= nil
						end
					end
					if remBtn then
						remBtn.Visible = (curName ~= nil and curName ~= "")
					end
					if dd.Button then
						local pad = curIcon and "       " or "   "
						if curName then
							if type(curStage) == "table" and curStage.b and curStage.b ~= curName then
								dd.Button.Text = pad .. "Step " .. i .. ": " .. curName .. " | " .. curStage.b
							else
								dd.Button.Text = pad .. "Step " .. i .. ": " .. curName
							end
						else
							dd.Button.Text = "   Step " .. i
						end
					end
					if curName then
						usedBefore[curName] = true
					end
				else
					dd.Instance.Visible = false
					if btnIc then
						btnIc.Image = ""
						btnIc.Visible = false
					end
					if remBtn then
						remBtn.Visible = false
					end
					if dd.Button then
						dd.Button.Text = "   Step " .. i
					end
				end
			end
			_renderProgressionText()
			if t5.RefreshFolder then
				pcall(t5.RefreshFolder, Progression)
			end
			_syncing = false
		end
		task.defer(function()
			_syncProgressionChain()
			if _G._AtlasRefreshProgReqs then pcall(_G._AtlasRefreshProgReqs) end
		end)
		if _G._AtlasGoalsSpriteCallbacks and not _G._AtlasGoalsSpriteSheet then
			table.insert(_G._AtlasGoalsSpriteCallbacks, function()
				if _syncProgressionChain then pcall(_syncProgressionChain) end
			end)
		end
	end
	v3813(Progression, 10)
	toys.hiveslot = v3814("Next hive slot: 0?", Progression)
	toys.nextitem = v3814("Next item: ?", Progression)
	do
		local reqRow = instanceNew("Frame")
		reqRow.Name = "ProgReqMissingRow"
		reqRow.Size = UDim2.new(1, - 4, 0, 0)
		reqRow.AutomaticSize = Enum.AutomaticSize.Y
		reqRow.BackgroundColor3 = Color3.fromRGB(24, 26, 30)
		reqRow.BackgroundTransparency = 0.25
		reqRow.BorderSizePixel = 0
		reqRow.Parent = Progression.Box
		local rrc = instanceNew("UICorner")
		rrc.CornerRadius = UDim.new(0, 4)
		rrc.Parent = reqRow
		local rrs = instanceNew("UIStroke")
		rrs.Color = Color3.fromRGB(65, 67, 71)
		rrs.Transparency = 0.55
		rrs.Thickness = 1
		rrs.Parent = reqRow
		local rrp = instanceNew("UIPadding")
		rrp.PaddingTop = UDim.new(0, 5)
		rrp.PaddingBottom = UDim.new(0, 5)
		rrp.PaddingLeft = UDim.new(0, 6)
		rrp.PaddingRight = UDim.new(0, 6)
		rrp.Parent = reqRow
		local reqLbl = instanceNew("TextLabel")
		reqLbl.Name = "ProgRequirementsLbl"
		reqLbl.Size = UDim2.new(0.5, - 4, 0, 0)
		reqLbl.Position = UDim2.fromOffset(0, 0)
		reqLbl.AutomaticSize = Enum.AutomaticSize.Y
		reqLbl.BackgroundTransparency = 1
		reqLbl.Font = Enum.Font.Gotham
		reqLbl.TextSize = 11
		reqLbl.TextColor3 = Color3.fromRGB(232, 236, 244)
		reqLbl.TextXAlignment = Enum.TextXAlignment.Left
		reqLbl.TextYAlignment = Enum.TextYAlignment.Top
		reqLbl.TextWrapped = true
		reqLbl.RichText = true
		reqLbl.Text = "Requirements: ?"
		reqLbl.Parent = reqRow
		local div = instanceNew("Frame")
		div.Name = "ProgReqDiv"
		div.Size = UDim2.new(0, 1, 1, 0)
		div.Position = UDim2.new(0.5, 0, 0, 0)
		div.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
		div.BackgroundTransparency = 0.55
		div.BorderSizePixel = 0
		div.Parent = reqRow
		local missLbl = instanceNew("TextLabel")
		missLbl.Name = "ProgMissingLbl"
		missLbl.Size = UDim2.new(0.5, - 6, 0, 0)
		missLbl.Position = UDim2.new(0.5, 6, 0, 0)
		missLbl.AutomaticSize = Enum.AutomaticSize.Y
		missLbl.BackgroundTransparency = 1
		missLbl.Font = Enum.Font.Gotham
		missLbl.TextSize = 11
		missLbl.TextColor3 = Color3.fromRGB(232, 236, 244)
		missLbl.TextXAlignment = Enum.TextXAlignment.Left
		missLbl.TextYAlignment = Enum.TextYAlignment.Top
		missLbl.TextWrapped = true
		missLbl.RichText = true
		missLbl.Text = "Missing: ?"
		missLbl.Parent = reqRow
		toys.itemcosts = reqLbl
		toys.itemmissing = missLbl
		local function _onProgLblChanged()
			if Progression and Progression.Open and t5.RefreshFolder then
				task.defer(function()
					if Progression and Progression.Open and t5.RefreshFolder then
						pcall(t5.RefreshFolder, Progression)
					end
				end)
			end
		end
		local _progC1 = reqLbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(_onProgLblChanged)
		local _progC2 = missLbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(_onProgLblChanged)
		reqLbl.Destroying:Once(function()
			if _progC1 then pcall(_progC1.Disconnect, _progC1); _progC1 = nil end
			if _progC2 then pcall(_progC2.Disconnect, _progC2); _progC2 = nil end
		end)
		-- Collapsible sub-ingredients tree directly inside Progression
		local subBar = instanceNew("Frame")
		subBar.Name = "ProgSubBar"
		subBar.Size = UDim2.new(1, - 4, 0, 22)
		subBar.BackgroundTransparency = 1
		subBar.Parent = Progression.Box
		local subToggleBtn = instanceNew("TextButton")
		subToggleBtn.Name = "ProgSubToggleBtn"
		subToggleBtn.Size = UDim2.new(1, - 66, 1, 0)
		subToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 33, 42)
		subToggleBtn.BackgroundTransparency = 0.12
		subToggleBtn.BorderSizePixel = 0
		subToggleBtn.AutoButtonColor = false
		subToggleBtn.Font = Enum.Font.GothamBold
		subToggleBtn.TextSize = 10.5
		subToggleBtn.TextColor3 = Color3.fromRGB(216, 224, 240)
		subToggleBtn.Text = "Состав ▸"
		subToggleBtn.Parent = subBar
		local stc = instanceNew("UICorner")
		stc.CornerRadius = UDim.new(0, 4)
		stc.Parent = subToggleBtn
		local sts = instanceNew("UIStroke")
		sts.Color = Color3.fromRGB(68, 76, 94)
		sts.Transparency = 0.45
		sts.Thickness = 1
		sts.Parent = subToggleBtn
		local subCraftAllBtn = instanceNew("TextButton")
		subCraftAllBtn.Name = "ProgCraftMissingBtn"
		subCraftAllBtn.Size = UDim2.fromOffset(62, 22)
		subCraftAllBtn.Position = UDim2.new(1, - 62, 0, 0)
		subCraftAllBtn.BackgroundColor3 = Color3.fromRGB(46, 68, 112)
		subCraftAllBtn.BackgroundTransparency = 0.1
		subCraftAllBtn.BorderSizePixel = 0
		subCraftAllBtn.AutoButtonColor = false
		subCraftAllBtn.Font = Enum.Font.GothamBold
		subCraftAllBtn.TextSize = 10
		subCraftAllBtn.TextColor3 = Color3.fromRGB(238, 244, 255)
		subCraftAllBtn.Text = "+ Крафт"
		subCraftAllBtn.Parent = subBar
		local scac = instanceNew("UICorner")
		scac.CornerRadius = UDim.new(0, 4)
		scac.Parent = subCraftAllBtn
		local scas = instanceNew("UIStroke")
		scas.Color = Color3.fromRGB(82, 148, 242)
		scas.Transparency = 0.4
		scas.Thickness = 1
		scas.Parent = subCraftAllBtn
		local subTree = instanceNew("ScrollingFrame")
		subTree.Name = "ProgSubTreeFrame"
		subTree.Size = UDim2.new(1, - 4, 0, 0)
		subTree.CanvasSize = UDim2.new()
		subTree.ScrollingDirection = Enum.ScrollingDirection.Y
		subTree.ScrollBarThickness = 3
		subTree.ScrollBarImageColor3 = Color3.fromRGB(76, 86, 108)
		subTree.BackgroundColor3 = Color3.fromRGB(21, 23, 28)
		subTree.BackgroundTransparency = 0.15
		subTree.BorderSizePixel = 0
		subTree.Visible = false
		subTree.Parent = Progression.Box
		local sftc = instanceNew("UICorner")
		sftc.CornerRadius = UDim.new(0, 4)
		sftc.Parent = subTree
		local sfts = instanceNew("UIStroke")
		sfts.Color = Color3.fromRGB(62, 68, 84)
		sfts.Transparency = 0.55
		sfts.Thickness = 1
		sfts.Parent = subTree
		local subOpen = false
		local subExpanded = {}
		local _getRec = function(key)
			if not key then return nil end
			if t11 and t11.GetBlenderRecipe then
				local ok, def = pcall(u60, t11.GetBlenderRecipe, key)
				if ok and type(def) == "table" then return def end
			end
			if t11 and t11.BlenderRecipes and type(t11.BlenderRecipes[key]) == "table" then
				return t11.BlenderRecipes[key]
			end
			return nil
		end
		local function _dispEgg(k)
			return (t11 and t11.EggTypes and t11.EggTypes[k] and t11.EggTypes[k].DisplayName) or tostring(k)
		end
		local function _makeMiniClock(parent, x, y, sz, color)
			local ring = instanceNew("Frame")
			ring.Size = UDim2.fromOffset(sz, sz)
			ring.Position = UDim2.fromOffset(x, y)
			ring.BackgroundColor3 = Color3.fromRGB(26, 22, 12)
			ring.BackgroundTransparency = 0.08
			ring.BorderSizePixel = 0
			ring.ZIndex = 5
			ring.Parent = parent
			local rc = instanceNew("UICorner")
			rc.CornerRadius = UDim.new(1, 0)
			rc.Parent = ring
			local rs = instanceNew("UIStroke")
			rs.Color = color
			rs.Thickness = 1.2
			rs.Parent = ring
			local h1 = instanceNew("Frame")
			h1.BorderSizePixel = 0
			h1.BackgroundColor3 = color
			h1.AnchorPoint = Vector2.new(0.5, 1)
			h1.Position = UDim2.new(0.5, 0, 0.5, 1)
			h1.Size = UDim2.fromOffset(1, math.max(2, math.floor(sz * 0.34)))
			h1.ZIndex = 6
			h1.Parent = ring
			local h2 = instanceNew("Frame")
			h2.BorderSizePixel = 0
			h2.BackgroundColor3 = color
			h2.AnchorPoint = Vector2.new(0, 0.5)
			h2.Position = UDim2.new(0.5, 0, 0.5, 0)
			h2.Size = UDim2.fromOffset(math.max(2, math.floor(sz * 0.28)), 1)
			h2.ZIndex = 6
			h2.Parent = ring
			return ring
		end
		local function _renderProgSubTree()
			if not subTree or not subTree.Parent then return end
			for _, ch in ipairs(subTree:GetChildren()) do
				if ch:IsA("GuiObject") then ch:Destroy() end
			end
			if not subOpen then
				subTree.Visible = false
				subTree.Size = UDim2.new(1, - 4, 0, 0)
				return
			end
			local info = _G._AtlasLastProgCost
			if not info or type(info.list) ~= "table" or #info.list == 0 then
				subTree.Visible = true
				subTree.Size = UDim2.new(1, - 4, 0, 28)
				subTree.CanvasSize = UDim2.fromOffset(0, 28)
				local emptyL = instanceNew("TextLabel")
				emptyL.Size = UDim2.new(1, - 12, 0, 24)
				emptyL.Position = UDim2.fromOffset(6, 2)
				emptyL.BackgroundTransparency = 1
				emptyL.Font = Enum.Font.Gotham
				emptyL.TextSize = 10
				emptyL.TextColor3 = Color3.fromRGB(160, 168, 184)
				emptyL.TextXAlignment = Enum.TextXAlignment.Left
				emptyL.Text = "Нет данных о составе"
				emptyL.Parent = subTree
				return
			end
			local st = info.stats or (ClientStatCache and ClientStatCache.Get and select(2, pcall(u60, ClientStatCache.Get))) or {}
			local eggs = (st and st.Eggs) or {}
			local bMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(st) or {}
			local flat = {}
			local function pushNode(key, need, depth, path)
				if not key or depth > 3 then return end
				local rec = _getRec(key)
				local hasChildren = rec and type(rec.Ingredients) == "table" and #rec.Ingredients > 0
				local have = tonumber(eggs[key]) or 0
				local bInfo = bMap and bMap[key]
				local inB = (bInfo and tonumber(bInfo.total)) or 0
				local id = path .. "/" .. tostring(key)
				table.insert(flat, {
					id = id,
					key = key,
					need = math.max(0, math.ceil(tonumber(need) or 0)),
					have = have,
					inB = inB,
					bInfo = bInfo,
					depth = depth,
					craftable = hasChildren == true,
				})
				if hasChildren and subExpanded[id] then
					local effShort = math.max(0, math.ceil(tonumber(need) or 0) - have - inB)
					local mult = effShort > 0 and effShort or 1
					for _, ing in ipairs(rec.Ingredients) do
						if ing and ing.Type and ing.Type ~= "Honey" then
							pushNode(ing.Type, (tonumber(ing.Amount) or 0) * mult, depth + 1, id)
						end
					end
				end
			end
			for _, cv in ipairs(info.list) do
				if cv and cv.Category ~= "Honey" and cv.Type then
					pushNode(cv.Type, tonumber(cv.Amount) or 0, 0, "root")
				end
			end
			local green = Color3.fromRGB(94, 216, 155)
			local yellow = Color3.fromRGB(246, 206, 92)
			local red = Color3.fromRGB(255, 116, 107)
			local rowH = 22
			local y = 3
			for _, node in ipairs(flat) do
				local indent = node.depth * 11
				local row = instanceNew("Frame")
				row.Size = UDim2.new(1, - 8 - indent, 0, rowH)
				row.Position = UDim2.fromOffset(4 + indent, y)
				row.BackgroundColor3 = Color3.fromRGB(30, 33, 42)
				row.BackgroundTransparency = node.depth == 0 and 0.45 or 0.72
				row.BorderSizePixel = 0
				row.Parent = subTree
				local rcr = instanceNew("UICorner")
				rcr.CornerRadius = UDim.new(0, 3)
				rcr.Parent = row
				if node.depth > 0 then
					local lineG = instanceNew("Frame")
					lineG.BorderSizePixel = 0
					lineG.BackgroundColor3 = Color3.fromRGB(96, 116, 144)
					lineG.Position = UDim2.fromOffset(- 6, 0)
					lineG.Size = UDim2.fromOffset(1, rowH)
					lineG.Parent = row
				end
				local leftX = 4
				if node.craftable then
					local expBtn = instanceNew("TextButton")
					expBtn.Size = UDim2.fromOffset(16, rowH)
					expBtn.Position = UDim2.fromOffset(2, 0)
					expBtn.BackgroundTransparency = 1
					expBtn.Font = Enum.Font.GothamBold
					expBtn.TextSize = 10
					expBtn.TextColor3 = Color3.fromRGB(168, 198, 240)
					expBtn.Text = subExpanded[node.id] and "▾" or "▸"
					expBtn.Parent = row
					expBtn.Activated:Connect(function()
						subExpanded[node.id] = not subExpanded[node.id]
						_renderProgSubTree()
						if Progression and Progression.Open and t5.RefreshFolder then
							pcall(t5.RefreshFolder, Progression)
						end
					end)
					leftX = 18
				end
				local effHave = node.have + node.inB
				local rawShort = math.max(0, node.need - node.have)
				local effShort = math.max(0, node.need - effHave)
				local col = rawShort == 0 and green or (node.inB > 0 and yellow or red)
				if node.inB > 0 and rawShort > 0 then
					_makeMiniClock(row, leftX, 6, 10, yellow)
					leftX += 13
				end
				local canCraftBtn = node.craftable and effShort > 0
				local rightPad = canCraftBtn and 26 or 4
				local nameLbl = instanceNew("TextLabel")
				nameLbl.Size = UDim2.new(1, -(leftX + rightPad + 76), 1, 0)
				nameLbl.Position = UDim2.fromOffset(leftX, 0)
				nameLbl.BackgroundTransparency = 1
				nameLbl.Font = node.depth == 0 and Enum.Font.GothamBold or Enum.Font.Gotham
				nameLbl.TextSize = 10
				nameLbl.TextXAlignment = Enum.TextXAlignment.Left
				nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
				nameLbl.TextColor3 = (node.inB > 0 and rawShort > 0) and yellow or Color3.fromRGB(228, 232, 240)
				nameLbl.Text = _dispEgg(node.key)
				nameLbl.Parent = row
				local cntLbl = instanceNew("TextLabel")
				cntLbl.Size = UDim2.fromOffset(74, rowH)
				cntLbl.Position = UDim2.new(1, -(rightPad + 74), 0, 0)
				cntLbl.BackgroundTransparency = 1
				cntLbl.Font = Enum.Font.GothamBold
				cntLbl.TextSize = 9.5
				cntLbl.TextXAlignment = Enum.TextXAlignment.Right
				cntLbl.TextColor3 = col
				cntLbl.Text = (rawShort == 0) and ("✓ " .. v48(node.need)) or (v48(effHave) .. "/" .. v48(node.need))
				cntLbl.Parent = row
				if canCraftBtn then
					local cb = instanceNew("TextButton")
					cb.Size = UDim2.fromOffset(20, 16)
					cb.Position = UDim2.new(1, - 22, 0, 3)
					cb.BackgroundColor3 = Color3.fromRGB(48, 70, 120)
					cb.BorderSizePixel = 0
					cb.AutoButtonColor = false
					cb.Font = Enum.Font.GothamBold
					cb.TextSize = 11
					cb.TextColor3 = Color3.fromRGB(238, 244, 255)
					cb.Text = "+"
					cb.Parent = row
					local cbc = instanceNew("UICorner")
					cbc.CornerRadius = UDim.new(0, 3)
					cbc.Parent = cb
					cb.Activated:Connect(function()
						local api = _G.AtlasBlender16
						if api and api.enqueue then
							if api.enqueue(node.key, effShort) then
								cb.Text = "✓"
								task.delay(1.0, function()
									if _G._AtlasRefreshProgReqs then pcall(_G._AtlasRefreshProgReqs) end
								end)
							end
						end
					end)
				end
				y += rowH + 2
			end
			y += 2
			local maxH = math.min(220, math.max(28, y))
			subTree.Visible = true
			subTree.Size = UDim2.new(1, - 4, 0, maxH)
			subTree.CanvasSize = UDim2.fromOffset(0, y)
		end
		_G._AtlasRefreshProgSubTree = _renderProgSubTree
		subToggleBtn.Activated:Connect(function()
			subOpen = not subOpen
			subToggleBtn.Text = subOpen and "Состав ▾" or "Состав ▸"
			_renderProgSubTree()
			if Progression and Progression.Open and t5.RefreshFolder then
				pcall(t5.RefreshFolder, Progression)
			end
		end)
		subCraftAllBtn.Activated:Connect(function()
			local api = _G.AtlasBlender16
			local info = _G._AtlasLastProgCost
			if not api or not info or type(info.list) ~= "table" then
				subCraftAllBtn.Text = "Нет"
				task.delay(1.0, function() if subCraftAllBtn and subCraftAllBtn.Parent then subCraftAllBtn.Text = "+ Крафт" end end)
				return
			end
			local st = info.stats or (ClientStatCache and ClientStatCache.Get and select(2, pcall(u60, ClientStatCache.Get))) or {}
			local eggs = (st and st.Eggs) or {}
			local bMap = _G._AtlasGetBlenderItemTotals and _G._AtlasGetBlenderItemTotals(st) or {}
			local orders, seen = {}, {}
			local function collect(key, need, depth)
				if not key or depth > 3 then return end
				local rec = _getRec(key)
				if not rec then return end
				local have = tonumber(eggs[key]) or 0
				local inB = (bMap[key] and tonumber(bMap[key].total)) or 0
				local miss = math.max(0, math.ceil((tonumber(need) or 0) - have - inB))
				if miss <= 0 then return end
				if type(rec.Ingredients) == "table" then
					for _, ing in ipairs(rec.Ingredients) do
						if ing and ing.Type and ing.Type ~= "Honey" then
							collect(ing.Type, (tonumber(ing.Amount) or 0) * miss, depth + 1)
						end
					end
				end
				if seen[key] then
					seen[key].count += miss
				else
					local e = {name = key, count = miss}
					seen[key] = e
					table.insert(orders, e)
				end
			end
			for _, cv in ipairs(info.list) do
				if cv and cv.Category ~= "Honey" and cv.Type then
					collect(cv.Type, tonumber(cv.Amount) or 0, 0)
				end
			end
			if #orders == 0 then
				subCraftAllBtn.Text = "Ок!"
			else
				local added = api.enqueueMany and api.enqueueMany(orders) or 0
				if not api.enqueueMany then
					for _, o in ipairs(orders) do
						if api.enqueue(o.name, o.count) then added += 1 end
					end
				end
				subCraftAllBtn.Text = "+" .. tostring(added)
			end
			task.delay(1.2, function()
				if subCraftAllBtn and subCraftAllBtn.Parent then subCraftAllBtn.Text = "+ Крафт" end
				if _G._AtlasRefreshProgReqs then pcall(_G._AtlasRefreshProgReqs) end
			end)
		end)
		task.spawn(function()
			while Progression and Progression.Instance and Progression.Instance.Parent do
				task.wait(1.5)
				if Progression.Open and (not ScreenGui or ScreenGui.Enabled) and _G._AtlasRefreshProgReqs then
					pcall(_G._AtlasRefreshProgReqs)
				end
			end
		end)
	end
	toys.progfolder = Progression
	-- Move Goals & Blender and Blender Queue directly underneath Progression in Toys left column
	task.defer(function()
		local bf = t8 and t8._blenderFolder
		local eq = t8 and t8._equipmentGoalsFolder
		if not (Progression and Progression.Instance and Progression.Instance.Parent) then return end
		local parentCol = Progression.Instance.Parent
		if eq and eq.Instance then eq.Instance.Parent = parentCol end
		if bf and bf.Instance then bf.Instance.Parent = parentCol end
		local ordered = {}
		for _, ch in ipairs(parentCol:GetChildren()) do
			if ch:IsA("GuiObject") and ch ~= (bf and bf.Instance) and ch ~= (eq and eq.Instance) then
				table.insert(ordered, ch)
			end
		end
		table.sort(ordered, function(a, b)
			return a.LayoutOrder < b.LayoutOrder
		end)
		local seq = 10
		local progOrder = 10
		for _, ch in ipairs(ordered) do
			ch.LayoutOrder = seq
			if ch == Progression.Instance then
				progOrder = seq
			end
			seq += 10
		end
		if eq and eq.Instance then
			eq.Instance.LayoutOrder = progOrder + 1
			if t5.RefreshFolder then pcall(t5.RefreshFolder, eq) end
		end
		if bf and bf.Instance then
			bf.Instance.LayoutOrder = progOrder + 2
			if t5.RefreshFolder then pcall(t5.RefreshFolder, bf) end
		end
		if t5.RefreshFolder then pcall(t5.RefreshFolder, Progression) end
	end)
end
do
	local dapperBearShop = v3816("Dapper Bear Shop", Toys, v4663)
	do
		local HONEY_ICON = "rbxassetid://1472135114"
		local TICKET_ICON = "rbxassetid://1674871631"
		local function _fmtShort(n)
			n = tonumber(n) or 0
			local a = math.abs(n)
			if a >= 1e12 then return string.format("%.2fT", n / 1e12) end
			if a >= 1e9 then return string.format("%.2fB", n / 1e9) end
			if a >= 1e6 then return string.format("%.2fM", n / 1e6) end
			if a >= 1e3 then return string.format("%.1fK", n / 1e3) end
			return tostring(math.floor(n + 0.5))
		end
		local function _fmtClock(sec)
			sec = math.max(0, math.floor(tonumber(sec) or 0))
			if sec >= 3600 then
				return string.format("%dh %02dm", sec // 3600, (sec % 3600) // 60)
			elseif sec >= 60 then
				return string.format("%dm %02ds", sec // 60, sec % 60)
			end
			return string.format("%ds", sec)
		end
		local function _resolveIcon(rawKey, displayName)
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
		local function _getBorderColor(rawKey, displayName)
			local rarity = nil
			pcall(function()
				if t11 and type(t11.BeequipTypes) == "table" then
					local info = t11.BeequipTypes[rawKey]
					if not info and displayName then
						for _, infoV in t11.BeequipTypes do
							if type(infoV) == "table" and infoV.DisplayName == displayName then
								info = infoV
								break
							end
						end
					end
					if type(info) == "table" then rarity = info.Rarity end
				end
			end)
			local pal = {
				Common = Color3.fromRGB(110, 122, 142),
				Rare = Color3.fromRGB(96, 165, 250),
				Epic = Color3.fromRGB(192, 132, 252),
				Legendary = Color3.fromRGB(251, 191, 36),
				Mythic = Color3.fromRGB(251, 113, 133),
				Event = Color3.fromRGB(52, 211, 153),
			}
			return pal[rarity] or Color3.fromRGB(148, 163, 184)
		end
		local function _makeChip(parent, zIdx, bgCol, borderCol, borderTransp, height, iconTex, text, textCol, textSize)
			local chip = instanceNew("Frame")
			chip.BackgroundColor3 = bgCol
			chip.BorderSizePixel = 0
			chip.AutomaticSize = Enum.AutomaticSize.X
			chip.Size = UDim2.fromOffset(0, height)
			chip.ZIndex = zIdx
			chip.Parent = parent
			local cc = instanceNew("UICorner")
			cc.CornerRadius = UDim.new(0, 4)
			cc.Parent = chip
			if borderCol then
				local cs = instanceNew("UIStroke")
				cs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				cs.Color = borderCol
				cs.Transparency = borderTransp or 0.45
				cs.Thickness = 1
				cs.Parent = chip
			end
			local pad = instanceNew("UIPadding")
			pad.PaddingLeft = UDim.new(0, 4)
			pad.PaddingRight = UDim.new(0, 5)
			pad.Parent = chip
			local lay = instanceNew("UIListLayout")
			lay.FillDirection = Enum.FillDirection.Horizontal
			lay.VerticalAlignment = Enum.VerticalAlignment.Center
			lay.SortOrder = Enum.SortOrder.LayoutOrder
			lay.Padding = UDim.new(0, 3)
			lay.Parent = chip
			if iconTex and iconTex ~= "" then
				local ic = instanceNew("ImageLabel")
				ic.BackgroundTransparency = 1
				ic.ScaleType = Enum.ScaleType.Fit
				ic.Size = UDim2.fromOffset(math.max(9, height - 4), math.max(9, height - 4))
				ic.Image = iconTex
				ic.LayoutOrder = 1
				ic.ZIndex = zIdx + 1
				ic.Parent = chip
			end
			local lbl = instanceNew("TextLabel")
			lbl.BackgroundTransparency = 1
			lbl.AutomaticSize = Enum.AutomaticSize.X
			lbl.Size = UDim2.fromOffset(0, height)
			lbl.Font = Enum.Font.GothamBold
			lbl.TextSize = textSize or 8
			lbl.TextColor3 = textCol
			lbl.Text = text
			lbl.LayoutOrder = 2
			lbl.ZIndex = zIdx + 1
			lbl.Parent = chip
			return chip, lbl
		end
		local function _evalEntry(key, v, ctx)
			local slot = tonumber(string.match(tostring(key), "%d+")) or 99
			local pack1 = (type(v.Packs) == "table" and type(v.Packs[1]) == "table") and v.Packs[1] or nil
			local rawBqType = (pack1 and pack1.Type) or key
			local name = tostring(v.DisplayName or rawBqType or key)
			local pot = (pack1 and tonumber(pack1.Quality)) and (math.round(pack1.Quality * 5 * 100) / 100) or 0
			local cycleCount = tonumber(v.CycleCount) or 0
			local cycleLimit = tonumber(v.CycleLimit) or 1
			local bought = cycleCount >= cycleLimit
			local nextUpd = tonumber(v.NextUpdate)
			local remUpd = nextUpd and math.max(0, nextUpd - ctx.nowTs) or nil
			local explicitNotOnSale = (v.Available == false) or (v.OnSale == false)
			local saleState = "ready"
			if bought then
				saleState = "sold"
			elseif explicitNotOnSale then
				saleState = "unavailable"
			elseif remUpd ~= nil and remUpd <= 0 then
				saleState = "refreshing"
			end
			local isReadyForSale = (saleState == "ready")

			local honeyCost = 0
			local ticketCost = 0
			local otherCosts = {}
			local canAffordTicketObj = true
			local canAffordOther = true
			if type(v.Cost) == "table" then
				for _, c in ipairs(v.Cost) do
					if type(c) == "table" then
						local amt = tonumber(c.Amount) or 0
						local cat = tostring(c.Category or "")
						local cType = tostring(c.Type or "")
						if cat == "Honey" then
							honeyCost += amt
						elseif cType == "Ticket" or cat == "Ticket" then
							ticketCost += amt
							if ctx.tickets == nil and ctx.hasItem then
								local okH, hasH = ctx.hasItem(c)
								if okH and not hasH then canAffordTicketObj = false end
							end
						else
							local hasOther = true
							if ctx.hasItem then
								local okH, hasH = ctx.hasItem(c)
								if okH and not hasH then hasOther = false end
							end
							if not hasOther then canAffordOther = false end
							table.insert(otherCosts, {
								text = _fmtShort(amt) .. " " .. (cType ~= "" and cType or cat),
								has = hasOther,
							})
						end
					end
				end
			end
			local canAffordHoney = (honeyCost <= 0) or (ctx.honey >= honeyCost)
			local canAffordTickets = (ticketCost <= 0) or ((ctx.tickets ~= nil) and (ctx.tickets >= ticketCost)) or (ctx.tickets == nil and canAffordTicketObj)
			local canAfford = canAffordHoney and canAffordTickets and canAffordOther

			local questReq = 0
			local reqsList = {}
			if type(v.Requirements) == "table" then
				if #v.Requirements > 0 then
					reqsList = v.Requirements
				elseif v.Requirements.Amount ~= nil or v.Requirements.Type ~= nil then
					reqsList = {v.Requirements}
				end
			end
			local statReqsChecked = false
			local statReqsFailed = false
			for _, req in ipairs(reqsList) do
				if type(req) == "table" then
					local rType = string.lower(tostring(req.Type or ""))
					local amt = tonumber(req.Amount) or 0
					if amt > 0 and (rType == "" or string.find(rType, "quest", 1, true) or string.find(rType, "db", 1, true) or string.find(rType, "dapper", 1, true)) then
						if amt > questReq then questReq = amt end
					end
					if ctx.checkReq then
						local okR, passR = ctx.checkReq(req)
						if okR then
							statReqsChecked = true
							if not passR then statReqsFailed = true end
						end
					end
				end
			end
			local questsMet = true
			if questReq > 0 then
				if ctx.dbQuests ~= nil then
					questsMet = (ctx.dbQuests >= questReq)
				elseif statReqsChecked then
					questsMet = (not statReqsFailed)
				else
					questsMet = nil
				end
			elseif #reqsList > 0 then
				if statReqsChecked then
					questsMet = (not statReqsFailed)
				else
					questsMet = nil
				end
			end
			local reqsOk = (questsMet == true) and (not statReqsFailed)

			local wish = ctx.wishMap and ctx.wishMap[name]
			local want = (type(wish) == "table") and (wish[1] == true)
			local minPot = (type(wish) == "table" and tonumber(wish[2])) or 0
			local slotAllowed = slot <= ctx.allowedSlots

			local canBuy = isReadyForSale and ctx.gateOpen and reqsOk and canAfford
			local tagTxt, tagBg, tagFg
			if saleState == "sold" then
				tagTxt, tagBg, tagFg = "SOLD", Color3.fromRGB(40, 38, 48), Color3.fromRGB(142, 130, 134)
			elseif saleState == "unavailable" then
				tagTxt, tagBg, tagFg = "NOT READY", Color3.fromRGB(58, 28, 32), Color3.fromRGB(244, 134, 134)
			elseif saleState == "refreshing" then
				tagTxt, tagBg, tagFg = "REFRESH", Color3.fromRGB(64, 48, 22), Color3.fromRGB(252, 214, 122)
			elseif not ctx.gateOpen then
				tagTxt, tagBg, tagFg = "LOCKED", Color3.fromRGB(64, 24, 28), Color3.fromRGB(248, 126, 126)
			elseif questsMet == false or statReqsFailed then
				tagTxt, tagBg, tagFg = "NO QUESTS", Color3.fromRGB(72, 24, 30), Color3.fromRGB(255, 132, 132)
			elseif questsMet == nil then
				tagTxt, tagBg, tagFg = "CHECK Q", Color3.fromRGB(58, 48, 22), Color3.fromRGB(244, 206, 126)
			elseif not canAffordHoney and not canAffordTickets then
				tagTxt, tagBg, tagFg = "NO H+T", Color3.fromRGB(72, 30, 24), Color3.fromRGB(252, 146, 118)
			elseif not canAffordHoney then
				tagTxt, tagBg, tagFg = "NO HONEY", Color3.fromRGB(72, 36, 20), Color3.fromRGB(252, 166, 108)
			elseif not canAffordTickets then
				tagTxt, tagBg, tagFg = "", Color3.fromRGB(42, 42, 42), Color3.fromRGB(165, 165, 165)
			elseif not canAffordOther then
				tagTxt, tagBg, tagFg = "NO MATS", Color3.fromRGB(56, 36, 30), Color3.fromRGB(234, 152, 124)
			elseif want and pot >= minPot and slotAllowed then
				tagTxt, tagBg, tagFg = "BUY NOW ★", Color3.fromRGB(78, 54, 16), Color3.fromRGB(255, 224, 112)
			elseif want and pot < minPot then
				tagTxt, tagBg, tagFg = "LOW POT", Color3.fromRGB(54, 36, 22), Color3.fromRGB(240, 192, 138)
			elseif not slotAllowed then
				tagTxt, tagBg, tagFg = "SKIP SLOT", Color3.fromRGB(40, 42, 58), Color3.fromRGB(178, 186, 214)
			else
				tagTxt, tagBg, tagFg = "CAN BUY", Color3.fromRGB(18, 62, 44), Color3.fromRGB(110, 242, 178)
			end

			return {
				key = tostring(key),
				slot = slot,
				rawBqType = rawBqType,
				name = name,
				pot = pot,
				cycleCount = cycleCount,
				cycleLimit = cycleLimit,
				bought = bought,
				saleState = saleState,
				isReadyForSale = isReadyForSale,
				remUpd = remUpd,
				honeyCost = honeyCost,
				ticketCost = ticketCost,
				otherCosts = otherCosts,
				canAffordHoney = canAffordHoney,
				canAffordTickets = canAffordTickets,
				canAfford = canAfford,
				questReq = questReq,
				dbQuests = ctx.dbQuests,
				questsMet = questsMet,
				reqsOk = reqsOk,
				want = want,
				minPot = minPot,
				slotAllowed = slotAllowed,
				canBuy = canBuy,
				tagTxt = tagTxt,
				tagBg = tagBg,
				tagFg = tagFg,
			}
		end
		local function _readContext()
			local okCache, cache = pcall(function() return u60(t11.CyclingShopTools.GetCache) end)
			local honeyVal = 0
			pcall(function() honeyVal = tonumber(LocalPlayer.CoreStats.Honey.Value) or 0 end)
			local stats = nil
			pcall(function()
				if _G._AtlasGetStatsCached then
					stats = _G._AtlasGetStatsCached(0.5)
				else
					stats = u60(ClientStatCache.Get)
				end
			end)
			local ticketsVal = (type(stats) == "table" and type(stats.Eggs) == "table") and tonumber(stats.Eggs.Ticket) or nil
			local dbQuests = (type(stats) == "table" and type(stats.Totals) == "table" and stats.Totals.DBQuests ~= nil) and tonumber(stats.Totals.DBQuests) or nil
			local gateOpen = (t2 and t2.gates and t2.gates.DapperShop) == true
			local wishMap = (t12.misc and t12.misc.bqbuy2) or {}
			local allowedSlots = tonumber(t12.misc and t12.misc.dapperslots) or 5
			local ctx = {
				nowTs = os.time(),
				honey = honeyVal,
				tickets = ticketsVal,
				dbQuests = dbQuests,
				gateOpen = gateOpen,
				wishMap = wishMap,
				allowedSlots = allowedSlots,
				hasItem = function(costObj)
					if not stats or not t11 or not t11.ItemPackages or not t11.ItemPackages.PlayerHas then
						return false, nil
					end
					return pcall(u60, t11.ItemPackages.PlayerHas, costObj, stats)
				end,
				checkReq = function(reqObj)
					if not stats or not t11 or not t11.StatReqs then
						return false, nil
					end
					local okS, resS = pcall(u60, t11.StatReqs, stats, reqObj)
					if okS then
						return true, (resS ~= false and resS ~= nil)
					end
					local okArr, resArr = pcall(u60, t11.StatReqs, stats, {reqObj})
					if okArr then
						return true, (resArr ~= false and resArr ~= nil)
					end
					return false, nil
				end,
			}
			local rows = {}
			local nextUpd = nil
			if okCache and type(cache) == "table" then
				for k, v in cache do
					if type(v) == "table" then
						if v.NextUpdate and (not nextUpd or tonumber(v.NextUpdate) < nextUpd) then
							nextUpd = tonumber(v.NextUpdate)
						end
						table.insert(rows, _evalEntry(k, v, ctx))
					end
				end
				table.sort(rows, function(a, b) return a.slot < b.slot end)
			end
			return ctx, rows, nextUpd
		end
		local function _renderShop(body, opts)
			opts = opts or {}
			local baseZ = body.ZIndex
			local widthInset = tonumber(opts.widthInset) or 4
			local ctx, rows, nextUpd = _readContext()
			local totalH = 0
			local padGap = 4

			if ctx.gateOpen and nextUpd and nextUpd > 0 then
				local hdr = instanceNew("Frame")
				hdr.Name = "DapperRerollBar"
				hdr.Size = UDim2.new(1, -widthInset, 0, 20)
				hdr.BackgroundColor3 = Color3.fromRGB(28, 30, 34)
				hdr.BorderSizePixel = 0
				hdr.LayoutOrder = 0
				hdr.ZIndex = baseZ + 1
				hdr.Parent = body
				local hc = instanceNew("UICorner") hc.CornerRadius = UDim.new(0, 4) hc.Parent = hdr
				local hs = instanceNew("UIStroke")
				hs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				hs.Color = Color3.fromRGB(65, 67, 71)
				hs.Transparency = 0.5
				hs.Thickness = 1
				hs.Parent = hdr
				local rLbl = instanceNew("TextLabel")
				rLbl.Name = "DapperRerollLbl"
				rLbl.BackgroundTransparency = 1
				rLbl.Size = UDim2.new(1, -12, 1, 0)
				rLbl.Position = UDim2.fromOffset(6, 0)
				rLbl.Font = Enum.Font.GothamMedium
				rLbl.TextSize = 11
				rLbl.TextXAlignment = Enum.TextXAlignment.Left
				local rem = math.max(0, math.floor(nextUpd - os.time()))
				rLbl.TextColor3 = rem <= 300 and Color3.fromRGB(245, 208, 120) or Color3.fromRGB(190, 202, 222)
				rLbl.Text = rem > 0 and ("Reroll in: " .. _fmtClock(rem)) or "Reroll: due now"
				rLbl.ZIndex = hdr.ZIndex + 1
				rLbl.Parent = hdr
				totalH += 20 + padGap
			end

			if not ctx.gateOpen then
				local lk = instanceNew("TextLabel")
				lk.Size = UDim2.new(1, -widthInset, 0, 24)
				lk.BackgroundTransparency = 1
				lk.LayoutOrder = 1
				lk.Font = Enum.Font.GothamBold
				lk.TextSize = 10
				lk.TextColor3 = Color3.fromRGB(162, 166, 178)
				lk.Text = "Dapper Bear Shop locked"
				lk.ZIndex = baseZ + 1
				lk.Parent = body
				totalH += 24
			elseif #rows == 0 then
				local em = instanceNew("TextLabel")
				em.Size = UDim2.new(1, -widthInset, 0, 24)
				em.BackgroundTransparency = 1
				em.LayoutOrder = 1
				em.Font = Enum.Font.Gotham
				em.TextSize = 10
				em.TextColor3 = Color3.fromRGB(152, 158, 170)
				em.Text = "Shop cache empty"
				em.ZIndex = baseZ + 1
				em.Parent = body
				totalH += 24
			else
				for idx, r in ipairs(rows) do
					local bqTex = _resolveIcon(r.rawBqType, r.name)
					local isQuestLocked = (not r.bought) and (r.questsMet == false)
					local isDimmed = r.bought or isQuestLocked

					local card = instanceNew("Frame")
					card.Size = UDim2.new(1, -widthInset, 0, 52)
					card.BackgroundColor3 = isDimmed and Color3.fromRGB(28, 29, 31) or Color3.fromRGB(33, 34, 37)
					card.BorderSizePixel = 0
					card.ClipsDescendants = true
					card.LayoutOrder = 10 + idx
					card.ZIndex = baseZ + 1
					card.Parent = body
					local cc = instanceNew("UICorner") cc.CornerRadius = UDim.new(0, 4) cc.Parent = card
					local cs = instanceNew("UIStroke")
					cs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					cs.Color = isDimmed and Color3.fromRGB(52, 53, 56) or Color3.fromRGB(65, 67, 71)
					cs.Transparency = isDimmed and 0.55 or 0.3
					cs.Thickness = 1
					cs.Parent = card

					local icoFrame = instanceNew("Frame")
					icoFrame.Size = UDim2.fromOffset(36, 36)
					icoFrame.Position = UDim2.new(0, 7, 0.5, -18)
					icoFrame.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
					icoFrame.BorderSizePixel = 0
					icoFrame.ZIndex = card.ZIndex + 1
					icoFrame.Parent = card
					local ifc = instanceNew("UICorner") ifc.CornerRadius = UDim.new(0, 4) ifc.Parent = icoFrame
					local ifs = instanceNew("UIStroke")
					ifs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ifs.Color = isDimmed and Color3.fromRGB(52, 53, 56) or Color3.fromRGB(65, 67, 71)
					ifs.Transparency = 0.4
					ifs.Thickness = 1
					ifs.Parent = icoFrame
					if bqTex then
						local bImg = instanceNew("ImageLabel")
						bImg.BackgroundTransparency = 1
						bImg.ScaleType = Enum.ScaleType.Fit
						bImg.Size = UDim2.fromOffset(28, 28)
						bImg.Position = UDim2.fromOffset(4, 4)
						bImg.Image = bqTex
						bImg.ImageColor3 = isDimmed and Color3.fromRGB(160, 162, 168) or Color3.fromRGB(255, 255, 255)
						bImg.ImageTransparency = isDimmed and 0.5 or 0
						bImg.ZIndex = icoFrame.ZIndex + 1
						bImg.Parent = icoFrame
					else
						local mono = instanceNew("TextLabel")
						mono.BackgroundTransparency = 1
						mono.Size = UDim2.fromScale(1, 1)
						mono.Font = Enum.Font.GothamBold
						mono.TextSize = 11
						mono.TextColor3 = Color3.fromRGB(165, 165, 165)
						mono.Text = string.upper(string.sub(r.name, 1, 2))
						mono.ZIndex = icoFrame.ZIndex + 1
						mono.Parent = icoFrame
					end
					local sBadge = instanceNew("TextLabel")
					sBadge.Size = UDim2.fromOffset(13, 12)
					sBadge.Position = UDim2.new(1, -12, 1, -11)
					sBadge.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
					sBadge.BorderSizePixel = 0
					sBadge.Font = Enum.Font.GothamBold
					sBadge.TextSize = 8
					sBadge.TextColor3 = isDimmed and Color3.fromRGB(140, 142, 148) or Color3.fromRGB(237, 237, 237)
					sBadge.Text = tostring(r.slot)
					sBadge.ZIndex = icoFrame.ZIndex + 2
					sBadge.Parent = icoFrame
					local sbgc = instanceNew("UICorner") sbgc.CornerRadius = UDim.new(0, 3) sbgc.Parent = sBadge

					-- Row 1: item name + prominent color-coded Potential badge
					local nmLbl = instanceNew("TextLabel")
					nmLbl.BackgroundTransparency = 1
					nmLbl.Position = UDim2.fromOffset(50, 5)
					nmLbl.Size = UDim2.new(1, -126, 0, 18)
					nmLbl.Font = Enum.Font.GothamBold
					nmLbl.TextSize = 11.5
					nmLbl.TextXAlignment = Enum.TextXAlignment.Left
					nmLbl.TextTruncate = Enum.TextTruncate.AtEnd
					nmLbl.TextColor3 = isDimmed and Color3.fromRGB(142, 145, 152) or Color3.fromRGB(237, 237, 237)
					nmLbl.Text = r.name
					nmLbl.ZIndex = card.ZIndex + 1
					nmLbl.Parent = card

					local pBg, pBr, pFg
					if isDimmed then
						pBg, pBr, pFg = Color3.fromRGB(36, 37, 40), Color3.fromRGB(65, 67, 71), Color3.fromRGB(145, 148, 154)
					elseif r.pot >= 3.5 then
						pBg, pBr, pFg = Color3.fromRGB(62, 50, 20), Color3.fromRGB(238, 194, 68), Color3.fromRGB(255, 226, 112)
					elseif r.pot >= 2.5 then
						pBg, pBr, pFg = Color3.fromRGB(24, 48, 42), Color3.fromRGB(82, 196, 152), Color3.fromRGB(134, 240, 196)
					else
						pBg, pBr, pFg = Color3.fromRGB(48, 49, 53), Color3.fromRGB(78, 82, 88), Color3.fromRGB(224, 226, 232)
					end
					local potChip = instanceNew("Frame")
					potChip.Size = UDim2.fromOffset(66, 20)
					potChip.Position = UDim2.new(1, -72, 0, 5)
					potChip.BackgroundColor3 = pBg
					potChip.BorderSizePixel = 0
					potChip.ZIndex = card.ZIndex + 1
					potChip.Parent = card
					local pcc = instanceNew("UICorner") pcc.CornerRadius = UDim.new(0, 4) pcc.Parent = potChip
					local pcs = instanceNew("UIStroke") pcs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; pcs.Color = pBr; pcs.Transparency = isDimmed and 0.65 or 0.15; pcs.Thickness = 1; pcs.Parent = potChip
					local potLbl = instanceNew("TextLabel")
					potLbl.BackgroundTransparency = 1
					potLbl.Size = UDim2.fromScale(1, 1)
					potLbl.Font = Enum.Font.GothamBold
					potLbl.TextSize = 11.5
					potLbl.TextColor3 = pFg
					potLbl.Text = string.format("★ %.2f", r.pot)
					potLbl.ZIndex = potChip.ZIndex + 1
					potLbl.Parent = potChip

					-- Row 2: clean Atlas 1.3 Honey & Ticket price chips
					local costRow = instanceNew("Frame")
					costRow.BackgroundTransparency = 1
					costRow.Position = UDim2.fromOffset(50, 27)
					costRow.Size = UDim2.new(1, -124, 0, 19)
					costRow.ClipsDescendants = true
					costRow.ZIndex = card.ZIndex + 1
					costRow.Parent = card
					local costLay = instanceNew("UIListLayout")
					costLay.FillDirection = Enum.FillDirection.Horizontal
					costLay.VerticalAlignment = Enum.VerticalAlignment.Center
					costLay.SortOrder = Enum.SortOrder.LayoutOrder
					costLay.Padding = UDim.new(0, 5)
					costLay.Parent = costRow
					local hasCostChip = false
					if r.honeyCost > 0 then
						hasCostChip = true
						local hBg = Color3.fromRGB(48, 49, 53)
						local hBr = (not isDimmed and not r.canAffordHoney) and Color3.fromRGB(196, 86, 86) or Color3.fromRGB(65, 67, 71)
						local hFg = isDimmed and Color3.fromRGB(144, 146, 152) or (r.canAffordHoney and Color3.fromRGB(246, 206, 98) or Color3.fromRGB(234, 107, 112))
						_makeChip(costRow, costRow.ZIndex + 1, hBg, hBr, 0.35, 18, HONEY_ICON, _fmtShort(r.honeyCost), hFg, 9.5)
					end
					if r.ticketCost > 0 then
						hasCostChip = true
						local tBg = Color3.fromRGB(48, 49, 53)
						local tBr = (not isDimmed and not r.canAffordTickets) and Color3.fromRGB(196, 86, 86) or Color3.fromRGB(65, 67, 71)
						local tFg = isDimmed and Color3.fromRGB(144, 146, 152) or (r.canAffordTickets and Color3.fromRGB(242, 232, 162) or Color3.fromRGB(234, 107, 112))
						_makeChip(costRow, costRow.ZIndex + 1, tBg, tBr, 0.35, 18, TICKET_ICON, _fmtShort(r.ticketCost), tFg, 9.5)
					end
					for _, oc in ipairs(r.otherCosts) do
						hasCostChip = true
						local oFg = isDimmed and Color3.fromRGB(144, 146, 152) or (oc.has and Color3.fromRGB(224, 226, 232) or Color3.fromRGB(234, 107, 112))
						_makeChip(costRow, costRow.ZIndex + 1, Color3.fromRGB(48, 49, 53), Color3.fromRGB(65, 67, 71), 0.35, 18, nil, oc.text, oFg, 9)
					end
					if not hasCostChip then
						_makeChip(costRow, costRow.ZIndex + 1, Color3.fromRGB(48, 49, 53), Color3.fromRGB(65, 67, 71), 0.35, 18, nil, "FREE", Color3.fromRGB(200, 200, 200), 9)
					end

					if isQuestLocked then
						-- Clean compact quest requirement badge (no criss-crossed chains)
						local veil = instanceNew("Frame")
						veil.Size = UDim2.fromScale(1, 1)
						veil.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
						veil.BackgroundTransparency = 0.48
						veil.BorderSizePixel = 0
						veil.ZIndex = card.ZIndex + 3
						veil.Parent = card
						local vc = instanceNew("UICorner") vc.CornerRadius = UDim.new(0, 4) vc.Parent = veil
						local qLockTxt = (r.questReq > 0) and ("Q " .. (r.dbQuests ~= nil and tostring(math.floor(r.dbQuests)) or "?") .. "/" .. tostring(r.questReq)) or "LOCKED"
						local lockBadge = instanceNew("Frame")
						lockBadge.AnchorPoint = Vector2.new(1, 0.5)
						lockBadge.Position = UDim2.new(1, -6, 0, 36)
						lockBadge.Size = UDim2.fromOffset(66, 17)
						lockBadge.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
						lockBadge.BorderSizePixel = 0
						lockBadge.ZIndex = card.ZIndex + 4
						lockBadge.Parent = card
						local lbc = instanceNew("UICorner") lbc.CornerRadius = UDim.new(0, 4) lbc.Parent = lockBadge
						local lbs = instanceNew("UIStroke")
						lbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						lbs.Color = Color3.fromRGB(92, 96, 102)
						lbs.Transparency = 0.25
						lbs.Thickness = 1
						lbs.Parent = lockBadge
						local lockLbl = instanceNew("TextLabel")
						lockLbl.BackgroundTransparency = 1
						lockLbl.Size = UDim2.fromScale(1, 1)
						lockLbl.Font = Enum.Font.GothamBold
						lockLbl.TextSize = 9.5
						lockLbl.TextColor3 = Color3.fromRGB(224, 226, 232)
						lockLbl.Text = qLockTxt
						lockLbl.ZIndex = lockBadge.ZIndex + 1
						lockLbl.Parent = lockBadge
					elseif r.saleState ~= "ready" or (r.tagTxt ~= "" and r.tagTxt ~= "NO TIX") then
						local showTxt = (r.saleState == "sold") and ("SOLD " .. tostring(r.cycleCount) .. "/" .. tostring(r.cycleLimit))
							or (r.saleState == "refreshing") and "REFRESH"
							or (r.saleState ~= "ready") and "UNAVAIL"
							or r.tagTxt
						if showTxt and showTxt ~= "" then
							local vBg, vFg = Color3.fromRGB(48, 49, 53), Color3.fromRGB(200, 200, 200)
							if r.bought then
								vBg, vFg = Color3.fromRGB(36, 37, 40), Color3.fromRGB(134, 138, 144)
							elseif r.want and r.pot >= r.minPot and r.canBuy then
								vBg, vFg = Color3.fromRGB(62, 50, 20), Color3.fromRGB(255, 226, 112)
							elseif r.canBuy then
								vBg, vFg = Color3.fromRGB(30, 52, 42), Color3.fromRGB(130, 224, 174)
							end
							local bTag = instanceNew("TextLabel")
							bTag.Size = UDim2.fromOffset(66, 16)
							bTag.Position = UDim2.new(1, -72, 0, 29)
							bTag.BorderSizePixel = 0
							bTag.Font = Enum.Font.GothamBold
							bTag.TextSize = 8
							bTag.BackgroundColor3 = vBg
							bTag.TextColor3 = vFg
							bTag.Text = showTxt
							bTag.ZIndex = card.ZIndex + 1
							bTag.Parent = card
							local btc = instanceNew("UICorner") btc.CornerRadius = UDim.new(0, 4) btc.Parent = bTag
						end
					end
					totalH += 52 + padGap
				end
			end
			return math.max(36, totalH)
		end
		t5._dapper = {
			fmtShort = _fmtShort,
			fmtClock = _fmtClock,
			resolveIcon = _resolveIcon,
			getBorderColor = _getBorderColor,
			evalEntry = _evalEntry,
			readContext = _readContext,
			render = _renderShop,
		}

		local liveWrap = instanceNew("Frame")
		liveWrap.Name = "DapperCurrentShop"
		liveWrap.BackgroundTransparency = 1
		liveWrap.BorderSizePixel = 0
		liveWrap.LayoutOrder = -1
		liveWrap.Size = UDim2.new(1, -10, 0, 48)
		liveWrap.ZIndex = dapperBearShop.Box.ZIndex + 1
		liveWrap.Parent = dapperBearShop.Box
		local liveLay = instanceNew("UIListLayout")
		liveLay.SortOrder = Enum.SortOrder.LayoutOrder
		liveLay.Padding = UDim.new(0, 4)
		liveLay.Parent = liveWrap
		local lastInlineH = 0
		local lastSig = nil
		local cachedNextUpd = nil
		local function _hasOpenDropdown()
			if type(dapperBearShop.Dropdowns) ~= "table" then return false end
			for dd in dapperBearShop.Dropdowns do
				if type(dd) == "table" and dd.Open then return true end
			end
			return false
		end
		local function _buildDapperSig(ctx, rows, nextUpd)
			local parts = {
				tostring(ctx.gateOpen),
				tostring(nextUpd or 0),
				tostring(ctx.allowedSlots or 0),
				tostring(ctx.dbQuests or -1),
			}
			for _, r in ipairs(rows) do
				parts[#parts + 1] = string.format("%s:%s:%s:%s:%s:%.2f",
					tostring(r.slot), tostring(r.name), tostring(r.bought), tostring(r.canBuy), tostring(r.tagTxt or ""), tonumber(r.pot) or 0)
			end
			return table.concat(parts, "|")
		end
		local function _updateRerollLblOnly()
			local bar = liveWrap:FindFirstChild("DapperRerollBar")
			local rLbl = bar and bar:FindFirstChild("DapperRerollLbl")
			if rLbl and cachedNextUpd and cachedNextUpd > 0 then
				local rem = math.max(0, math.floor(cachedNextUpd - os.time()))
				rLbl.TextColor3 = rem <= 300 and Color3.fromRGB(245, 208, 120) or Color3.fromRGB(190, 202, 222)
				rLbl.Text = rem > 0 and ("Reroll in: " .. _fmtClock(rem)) or "Reroll: due now"
				return true
			end
			return false
		end
		local function _refreshInline(force)
			if not liveWrap.Parent then return end
			local ctx, rows, nextUpd = _readContext()
			cachedNextUpd = nextUpd
			local sig = _buildDapperSig(ctx, rows, nextUpd)
			if not force and sig == lastSig then
				_updateRerollLblOnly()
				return
			end
			lastSig = sig
			for _, ch in ipairs(liveWrap:GetChildren()) do
				if not ch:IsA("UIListLayout") then ch:Destroy() end
			end
			local newH = _renderShop(liveWrap, {
				widthInset = 0,
				showAutoBuy = false,
				onCheck = function() task.delay(0.25, function() _refreshInline(true) end) end,
			})
			liveWrap.Size = UDim2.new(1, -10, 0, newH)
			local hChanged = math.abs(newH - lastInlineH) >= 2
			lastInlineH = newH
			if dapperBearShop.Open and hChanged and not _hasOpenDropdown() then
				pcall(t5.RefreshFolder, dapperBearShop)
			end
		end
		t5._dapper.refreshInline = _refreshInline
		_refreshInline(true)
		local wasOpen = dapperBearShop.Open == true
		local accT = 0
		local cdAccT = 0
		t10:Add("dapperInlineRefresh", RunService.Heartbeat:Connect(function(dt)
			if not _AtlasCore.Active or not (liveWrap.Parent and ScreenGui and ScreenGui.Parent) then
				t10:Cancel("dapperInlineRefresh")
				return
			end
			local isOpen = dapperBearShop.Open == true
			if isOpen and not wasOpen then
				wasOpen = true
				accT = 0
				cdAccT = 0
				pcall(_refreshInline, false)
				return
			end
			wasOpen = isOpen
			if not isOpen then return end
			cdAccT += dt
			if cdAccT >= 1.0 then
				cdAccT = 0
				_updateRerollLblOnly()
			end
			accT += dt
			if accT >= 3.0 then
				accT = 0
				pcall(_refreshInline, false)
			end
		end))
	end
	toys.bqbuy = v3818("Auto Buy Beequips", dapperBearShop, function(p749)
		t3.dappershop()
		if p749 and not toys2.enabled then
			t5.ToggleSwitch(toys.enabled, true)
		end
	end, misc, "bqbuy")
	toys.dapperslots = v3821("Allowed Slots", dapperBearShop, t3.dappershop, 1, 5, misc, "dapperslots", {
		Left = true
	})
	v3823("Beequips To Buy", "BQs To Buy", dapperBearShop, misc, "bqbuy2")
	local function v4734(p750)
		local t298 = {}
		for _, v in ipairs({
				"Case",
				"Storage",
				"Inbox"
			}) do
			for _, v2 in ipairs(p750.Beequips[v]) do
				table.insert(t298, {
					v2,
					v
				})
			end
		end
		return t298
	end
	toys.bqdel = v3818("Auto Delete Beequips", dapperBearShop, function(p751)
		if p751 and not t9:Get("beequipsdel") then
			t9:Add("beequipsdel", function()
				while true do
					if not (_AtlasCore and _AtlasCore.Active and ScreenGui and ScreenGui.Parent) then
						break
					end
					if toys2.enabled and misc.bqdel2 then
						local v4740 = u60(ClientStatCache.UpdateIfOlderThan, nil, 29)
						for _, v in ipairs({
								"Storage",
								"Inbox"
							}) do
							for _, v2 in ipairs(v4740.Beequips[v]) do
								if v2.W then
									continue
								end
								local v4745 = t11.BeequipTypes[v2.T]
								local v4746 = misc.bqdel2[v4745.DisplayName]
								local v4747 = v2.Q * 5
								if v4746 and v4746[1] and (v4746[3] or math.floor(v4747) < v4746[2]) then
									t6.log("Discarding", v4745.DisplayName, "with", math.round(v4747 * 10) / 10, "potential")
									Events.BeequipEvent:FireServer("Discard", {
										BeequipIDs = v2.IDs
									})
									wait(0.25)
								end
							end
						end
						wait(30)
					else
						wait(5)
					end
				end
			end)
		elseif not p751 then
			t9:Cancel("beequipsdel")
		end
	end, misc, "bqdel")
	v3823("Configure Delete", "BQs To Delete", dapperBearShop, misc, "bqdel2")
	local FromData = require(ReplicatedStorage.Beequips.BeequipFile).FromData
	local t299 = {}
	local t300 = {}
	local u4751
	local t301 = {
		Soft = 1,
		Hard = 2,
		Caustic = 3,
		Debug = 5
	}
	local function v4753(p752, p753)
		if type_(p752) ~= type_(p753) then
			return false
		end
		if type_(p752) ~= "table" then
			return p752 == p753
		end
		for k, v in p752 do
			if v4753(v, p753[k]) then
				continue
			end
			return false
		end
		for k, v in p753 do
			if v4753(v, p752[k]) then
				continue
			end
			return false
		end
		return true
	end
	local function v4758(p754, p755)
		if misc.realpot then
			local BoxQuality = p754.GeneralInfoGuiBox.BoxQuality
			BoxQuality.Text = " Potential: " .. math.round(p755.Q * 5 * 100) / 100
			BoxQuality.TextLabel.Text = ""
			u4751 = BoxQuality
		end
		if misc.waxpredictor and (not p755.W or #p755.W < 5) then
			spawn(function()
				if setthreadidentity then pcall(setthreadidentity, 8) end
				RunService.Heartbeat:Wait()
				local Frame3 = p754.Frame
				if p754.Menu then
					Frame3 = p754.Menu.Canvas
					Frame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
				else
					Frame3.AutomaticSize = Enum.AutomaticSize.Y
				end
				local clone = Frame3.BeequipWaxRow:Clone()
				for _, child in ipairs(clone:GetChildren()) do
					if string.find(child.Name, "Wax", 1, true) then
						child:Destroy()
					end
				end
				local Frame4 = instanceNew("Frame")
				Frame4.AutomaticSize = Enum.AutomaticSize.Y
				Frame4.BackgroundTransparency = 1
				Frame4.Size = UDim2.fromOffset(clone.Size.X.Offset, 0)
				Frame4.Position = UDim2.fromOffset(clone.Position.X.Offset, clone.Position.Y.Offset + clone.Size.Y.Offset + 4)
				Frame4.Parent = Frame3
				t7.waxpredictor = Frame4
				local UIListLayout = instanceNew("UIListLayout")
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout.Padding = UDim.new(0, 4)
				UIListLayout.Parent = Frame4
				clone.AutomaticSize = Enum.AutomaticSize.Y
				clone.Size = UDim2.fromOffset(clone.Size.X.Offset, 0)
				clone.Position = UDim2.fromOffset(0, 0)
				clone.TitleBar.Text = "Wax Predictor"
				clone.Parent = Frame4
				local UIPadding = instanceNew("UIPadding")
				UIPadding.PaddingLeft = UDim.new(0, 15)
				UIPadding.PaddingRight = UDim.new(0, 15)
				UIPadding.PaddingTop = UDim.new(0, 6)
				UIPadding.PaddingBottom = UDim.new(0, 20)
				UIPadding.Parent = clone
				local UIListLayout2 = instanceNew("UIListLayout")
				UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout2.Padding = UDim.new(0, 4)
				UIListLayout2.Parent = clone
				if p754.Menu then
					local BeequipOptionsRowCase = Frame3.BeequipOptionsRowCase
					Frame4.Position = UDim2.fromOffset(Frame4.Position.X.Offset, BeequipOptionsRowCase.Position.Y.Offset)
					BeequipOptionsRowCase.Size = UDim2.new(1, 0, 0, BeequipOptionsRowCase.Size.Y.Offset)
					BeequipOptionsRowCase.Position = UDim2.fromOffset(0, 0)
					BeequipOptionsRowCase.Parent = Frame4
				end
				local t302 = {
					Box = clone
				}
				local Variant
				local v4771
				local v4772
				local Wax = v3820("Wax", t302, {
					"Soft",
					"Hard",
					"Caustic",
					"Debug"
				}, nil, function(p756)
					local v4774 = t301[p756]
					v4772.Text = "Wax success chance: " .. t11.WaxTypes[v4774].SuccessRate * 100 .. "%"
					table.clear(t300)
					for i_ = 1, 16 do
						local v4776 = v50(p755)
						u60(FromData, v4776)
						if not v4776.W then
							v4776.W = {}
						end
						table.insert(v4776.W, {
							v4774,
							true,
							i_
						})
						local v4777, v4778, v4779 = u60(v4776.GenerateModifiers, v4776)
						local v4780
						for _, v in ipairs(t300) do
							if v4753(v.data[1], v4777) and v4753(v.data[2], v4778) and v4753(v.data[3], v4779) then
								v.count += 1
								v4780 = true
								break
							end
						end
						if not v4780 then
							table.insert(t300, {
								data = {
									v4777,
									v4778,
									v4779
								},
								waxes = v4776.W,
								count = 1
							})
						end
					end
					Variant.Max = #t300
					t5.SetSlider(Variant, 1)
				end, nil, nil, {
					Width = clone.Size.X.Offset - 30
				})
				Variant = v3821("Variant", t302, function(p757)
					for _, v in ipairs(t299) do
						v:Destroy()
					end
					table.clear(t299)
					local v4785 = t300[p757]
					v4771.Text = "Variant chance: " .. math.round(v4785.count / 16 * 100 * 100) / 100 .. "%"
					local W = p755.W
					p755.W = v4785.waxes
					u60(p754.StatsBox.SetBeequipFile, p754.StatsBox, p755)
					local v4787 = u60(p754.StatsBox.UpdateGui, p754.StatsBox)
					p755.W = W
					for _, child in ipairs(v4787:GetChildren()) do
						if string.find(child.Name, "Row", 1, true) then
							table.insert(t299, child)
							child.Size = UDim2.new(1, 0, 0, child.Size.Y.Offset)
							child.Parent = clone
						end
					end
				end, 1, 1, nil, nil, {
					Left = true,
					Scale = true
				})
				v4772 = v3814("Wax success chance: 100%", t302)
				v4772.TextColor3 = Color3.fromRGB(27, 42, 53)
				v4771 = v3814("Variant chance: ?", t302)
				v4771.TextColor3 = Color3.fromRGB(27, 42, 53)
				local color36 = Color3.fromRGB(255, 255, 255)
				local color37 = Color3.fromRGB(150, 165, 173)
				Wax.Button.TextColor3 = color36
				Wax.Button.BackgroundColor3 = color37
				Wax.Box.BackgroundColor3 = color37
				for _, item in Wax.Items do
					item[1].TextColor3 = color36
				end
				Variant.Instance.BackgroundColor3 = color37
				Variant.Instance.TextLabel.TextColor3 = color36
				Variant.Indicator.BackgroundColor3 = Color3.fromRGB(120, 130, 140)
				Variant.Value.TextColor3 = color36
				Variant.Instance.Size = UDim2.new(1, 0, 0, 20)
				t5.SetDropdown(Wax, "Soft")
				t5.SetSlider(Variant, 1)
			end)
		end
	end
	local function v4795()
		if misc.realpot or misc.waxpredictor then
			local ipairs_ = ipairs
			local t303 = {
				require(ReplicatedStorage.Gui.BeequipMenus.BeequipInspector).SetBeequipFile,
				require(ReplicatedStorage.Gui.BQInspector).SetBeequipFile
			}
			for _, v in ipairs_(t303) do
				if not isfunctionhooked(v) then
					local v4800
					v4800 = hookfunction(v, newcclosure(function(p758, p759)
						v4800(p758, p759)
						v4758(p758, p759)
					end))
					t4[v] = true
				end
			end
		else
			local SetBeequipFile = require(ReplicatedStorage.Gui.BeequipMenus.BeequipInspector).SetBeequipFile
			if isfunctionhooked(SetBeequipFile) then
				_AtlasCore.SafeRestore(SetBeequipFile)
				t4[SetBeequipFile] = nil
			end
			local SetBeequipFile2 = require(ReplicatedStorage.Gui.BQInspector).SetBeequipFile
			if isfunctionhooked(SetBeequipFile2) then
				_AtlasCore.SafeRestore(SetBeequipFile2)
				t4[SetBeequipFile2] = nil
			end
			if u4751 and not misc.realpot then
				u4751.Text = " Potential: "
				u4751 = nil
			end
			if t7.waxpredictor and not misc.waxpredictor then
				t7.waxpredictor:Destroy()
				t7.waxpredictor = nil
			end
		end
	end
	toys.realpot = v3818("Show Real Potential", dapperBearShop, function(p760)
		v4795()
		if p760 then
			local UpdateAppearance = require(ReplicatedStorage.Gui.BeequipMenus.BeequipRow).UpdateAppearance
			if not isfunctionhooked(UpdateAppearance) then
				local v4804
				v4804 = hookfunction(UpdateAppearance, newcclosure(function(p761)
					v4804(p761)
					if p761.Gui and p761.Gui.Parent and p761.File then
						p761.Gui.TypeName.Text = t11.BeequipTypes[p761.File.T].DisplayName .. " [⭐" .. math.round(p761.File.Q * 5 * 100) / 100 .. "]"
					end
				end))
				t4[UpdateAppearance] = true
			end
			local Description = require(ReplicatedStorage.ItemPackages.Bundle).Description
			if not isfunctionhooked(Description) then
				local v4806
				v4806 = hookfunction(Description, newcclosure(function(p762)
					local v4807 = u60(t11.CyclingShopTools.GetBundleInfo, p762.Type)
					local v4808 = v4806(p762)
					if v4807 then
						v4808 = string.gsub(v4806(p762), "Potential:[^\n]*", "Potential: " .. math.round(v4807.Packs[1].Quality * 5 * 100) / 100)
					end
					return v4808
				end))
				t4[Description] = true
			end
		else
			local UpdateAppearance = require(ReplicatedStorage.Gui.BeequipMenus.BeequipRow).UpdateAppearance
			if isfunctionhooked(UpdateAppearance) then
				_AtlasCore.SafeRestore(UpdateAppearance)
				t4[UpdateAppearance] = nil
			end
			local Description = require(ReplicatedStorage.ItemPackages.Bundle).Description
			if isfunctionhooked(Description) then
				_AtlasCore.SafeRestore(Description)
				t4[Description] = nil
			end
		end
	end, misc, "realpot")
	toys.waxpredictor = v3818("Show Wax Predictor", dapperBearShop, v4795, misc, "waxpredictor")
end
local nectarCondenser = v3816("Nectar Condenser", Toys, v4663)
toys.condenser = v3818("Auto Nectar Condenser", nectarCondenser, function(p763)
	t3.nectarcondenser()
	if p763 and not toys2.enabled then
		t5.ToggleSwitch(toys.enabled, true)
	end
end, toys2, "condenser")
if _G._AtlasAttachToyCd then
	_G._AtlasAttachToyCd(toys.condenser, "Nectar Condenser", 0)
end
toys.nectars = v3820("Nectars", nectarCondenser, {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating"
}, nil, t3.nectarcondenser, toys2, "nectars", {
	Multiple = true
})
do
	local function v4812()
		t18.moonamuletnextwake = nil
		t18.staramuletnextwake = nil
		t1:Cancel("amulet", amulet.moonenabled or amulet.starenabled, t1.task1, "cancelled", true)
	end
	local autoMoonAmulet = v3816("Auto Moon Amulet", Toys, v4663)
	toys.moonamulet = v3818("Auto Moon Amulet", autoMoonAmulet, v4812, amulet, "moonenabled", {
		Tooltip = "This will stop after finding an amulet\nto replace"
	})
	v3823("Configure Amulet", "Moon Amulet", autoMoonAmulet, amulet, "moon")
	local autoStarAmulet = v3816("Auto Star Amulet", Toys, v4663)
	if amulet.ssaRefreshBalloon == nil then amulet.ssaRefreshBalloon = false end
	if type(amulet.ssaInterrupts) ~= "table" then
		amulet.ssaInterrupts = {
			["Meteor Shower"] = true,
			["Balloon Refresh (<=10m)"] = false,
			["Claim Quests"] = true,
			["Bosses"] = true,
			["Planters"] = true,
			["Toys"] = false,
		}
	end
	if type(amulet.stickerInterrupts) ~= "table" then
		amulet.stickerInterrupts = {
			["Meteor Shower"] = true,
			["Balloon Refresh (<=10m)"] = false,
			["Claim Quests"] = true,
			["Bosses"] = true,
			["Planters"] = true,
			["Toys"] = false,
		}
	end
	if amulet.stickerRefreshBalloon == nil then amulet.stickerRefreshBalloon = false end
	do
		local _intHost = (t8 and t8._allowInterruptsFolder) or autoStarAmulet
		toys.ssaInterrupts = v3820("Auto Star Amulet — Interrupts", _intHost, {
			"Meteor Shower",
			"Balloon Refresh (<=10m)",
			"Claim Quests",
			"Bosses",
			"Planters",
			"Toys",
		}, nil, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, amulet, "ssaInterrupts", {
			Multiple = true,
			Width = 240,
			Tooltip = "Choose which actions are allowed to interrupt Auto Star Amulet."
		})
		toys.starstickerInterrupts = v3820("Star Stickers — Interrupts", _intHost, {
			"Meteor Shower",
			"Balloon Refresh (<=10m)",
			"Claim Quests",
			"Bosses",
			"Planters",
			"Toys",
		}, nil, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, amulet, "stickerInterrupts", {
			Multiple = true,
			Width = 240,
			Tooltip = "Choose which actions are allowed to interrupt Star Stickers rolling."
		})
		if t8 and t8._allowInterruptsFolder and t5.RefreshFolder then
			pcall(t5.RefreshFolder, t8._allowInterruptsFolder)
		end
	end

	-- Header summary card removed per layout spec (keep nil-safe handle)
	local _shcRolls = {Text = "Rolls: --"}
	local _shcTitle = {Text = ""}
	local ssaSummary = {Text = ""}

	toys.staramulet = v3818("Auto Star Amulet", autoStarAmulet, v4812, amulet, "starenabled", {
		Cannon = true,
		Tooltip = "This will stop after finding an amulet\nto replace"
	})
	toys.rolldouble = v3818("Roll Double Passive", autoStarAmulet, nil, amulet, "rolldouble")
	toys.smartpopup = v3818("Smart Stop Popup (SSA)", autoStarAmulet, nil, amulet, "smartPopup16", {
		Tooltip = "Opens a decision popup (Roll Next / Take)\non every Star Amulet roll using Amulet Impact,\nBlue IC balloon model, and Min HPH Accept below"
	})
	t5.ToggleSwitch(toys.smartpopup, amulet.smartPopup16 ~= false, true)
	if type(amulet.minAcceptPct16) ~= "number" then amulet.minAcceptPct16 = 0 end
	toys.ssaminaccept = v3821("Min HPH Accept (%)", autoStarAmulet, function(v)
		local nv = math.clamp(tonumber(v) or 0, -15, 15)
		amulet.minAcceptPct16 = nv
		if _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.syncThreshold then
			_G.AtlasSSAUpgrade.syncThreshold(nv)
		end
		if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) end
	end, - 15, 15, amulet, "minAcceptPct16", {
		Left = true, Res = 0.5,
		Tooltip = "Minimum net HPH % (-15% to +15%) to stop & review.\nBelow this value auto-roll keeps going.\nBlue always requires Pop Star."
	})
	t5.SetSlider(toys.ssaminaccept, amulet.minAcceptPct16, true)
	if _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.registerThresholdSlider then
		_G.AtlasSSAUpgrade.registerThresholdSlider(toys.ssaminaccept)
	end
	if amulet.beesmasMode16 == nil then amulet.beesmasMode16 = true end
	toys.ssabeesmas = v3818("Beesmas (Shower x2.00)", autoStarAmulet, function(on)
		if _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.syncBeesmas then
			_G.AtlasSSAUpgrade.syncBeesmas(on)
		end
	end, amulet, "beesmasMode16", {
		Tooltip = "Assumed Star Shower buff over 55s cycle:\nON (Beesmas, default): x2.00+\nOFF (Normal): x1.40"
	})
	t5.ToggleSwitch(toys.ssabeesmas, amulet.beesmasMode16 ~= false, true)
	if _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.registerBeesmasToggle then
		_G.AtlasSSAUpgrade.registerBeesmasToggle(toys.ssabeesmas)
	end
	amulet.requireIC_RW = false
	toys.ssaRefreshBalloon = v3818("Refresh Balloon Blessing (<=10m)", autoStarAmulet, function(on)
		amulet.stickerRefreshBalloon = (on == true)
		if _G.AtlasSavePreset then _G.AtlasSavePreset() end
	end, amulet, "ssaRefreshBalloon", {
		Tooltip = "Matches Stump Snail behavior: pauses SSA / Star Sticker rolling to refresh\nBalloon Blessing when <=10m remain and Buoyant Bee is in hive."
	})
	v3823("Configure Amulet", "Star Amulet", autoStarAmulet, amulet, "star")
	toys.availablerolls = _shcRolls
	do
		if not amulet.ssaArchetype then amulet.ssaArchetype = "Blue" end
		local ssaProfiles = {
			Blue = {passives = {"Pop Star", "Star Shower"}, stats = {"Blue Pollen", "Convert Rate", "Bee Ability Rate", "Critical Chance", "Pollen"}},
			Red = {passives = {"Scorching Star", "Star Saw"}, stats = {"Red Pollen", "Instant Conversion", "Critical Chance", "Bee Ability Rate", "Pollen"}},
			White = {passives = {"Gummy Star", "Star Saw"}, stats = {"White Pollen", "Instant Conversion", "Critical Chance", "Bee Ability Rate", "Pollen"}},
		}
		local function _refreshSSAArchetype()
			local arch = amulet.ssaArchetype or "Blue"
			local prof = ssaProfiles[arch] or ssaProfiles.Blue
			local eqTxt = "None"
			local score, total = 0, #prof.stats + 1
			pcall(function()
				if t12.amulet.star and t12.amulet.star.Type then
					local genObj = workspace.Toys and workspace.Toys:FindFirstChild(t12.amulet.star.Type .. " Star Amulet Generator")
					local cost = genObj and genObj:FindFirstChild("CostAmount") and genObj.CostAmount.Value or 0
					if cost > 0 then
						_shcRolls.Text = string.format("Rolls: %d", math.floor(LocalPlayer.CoreStats.Honey.Value / cost))
					end
				end
				local st = u60(ClientStatCache.Get)
				local cur = st and st.Amulets and (st.Amulets["Star Amulet"] or st.Amulets.SupremeStarAmulet)
				if cur and type(cur.Mods) == "table" then
					local parts = {}
					for _, m in ipairs(cur.Mods) do
						local okD, d = pcall(u60, t11.StatModifiers.Description, m)
						if okD and type(d) == "string" then table.insert(parts, d) end
					end
					local joined = table.concat(parts, " | ")
					if string.find(joined, prof.passives[1], 1, true) then score += 1 end
					for _, s in ipairs(prof.stats) do
						if string.find(joined, s, 1, true) then score += 1 end
					end
					eqTxt = string.format("%d/%d", score, total)
				end
			end)
			_shcTitle.Text = string.format("SSA • %s (%s match)", arch, eqTxt)
			ssaSummary.Text = string.format("Passives: %s\nPriority: %s", table.concat(prof.passives, " + "), table.concat(prof.stats, ", "))
			if t5.RefreshFolder then t5.RefreshFolder(autoStarAmulet) end
		end
		task.defer(_refreshSSAArchetype)
	end
	do
		-- Star Sticker Auto-Roller: Bronze (Black Star), Gold (Shining Star), Diamond (Cyan Star)
		if type(amulet.stickerTargets) ~= "table" then amulet.stickerTargets = {} end
		if type(amulet.stickerNeeded) ~= "table" then amulet.stickerNeeded = {} end
		if type(amulet.stickerBudget) ~= "string" then amulet.stickerBudget = "10T" end
		if type(amulet.stickerStopMode) ~= "string" then amulet.stickerStopMode = "Stop on All" end
		if amulet.stickerYieldTasks == nil then amulet.stickerYieldTasks = true end
		if amulet.stickerAboveFarm == nil then amulet.stickerAboveFarm = false end

		-- Authoritative BSS mapping (rolls generator & always declines / keeps old amulet)
		local _starStickerOrder = {"Black Star", "Cyan Star", "Shining Star"}
		local _starStickerMap = {
			["Black Star"] = {
				gen = "Bronze Star Amulet Generator",
				amulet = "Bronze Star Amulet",
				defaultCost = 25e6,
				oddsDenom = 100000,
				label = "Bronze",
				shortTier = "Brz",
				color = Color3.fromRGB(214, 152, 98),
			},
			["Cyan Star"] = {
				gen = "Diamond Star Amulet Generator",
				amulet = "Diamond Star Amulet",
				defaultCost = 1e9,
				oddsDenom = 10000,
				label = "Diamond",
				shortTier = "Dia",
				color = Color3.fromRGB(130, 212, 245),
			},
			["Shining Star"] = {
				gen = "Gold Star Amulet Generator",
				amulet = "Gold Star Amulet",
				defaultCost = 250e6,
				oddsDenom = 100000,
				label = "Gold",
				shortTier = "Gld",
				color = Color3.fromRGB(238, 206, 128),
			},
		}
		_G.AtlasStarStickerMap = _starStickerMap
		_G.AtlasStarStickerOrder = _starStickerOrder

		-- Drop any unknown/non-mapped legacy entries so only Bronze/Gold/Diamond targets are active
		for k in amulet.stickerNeeded do
			if not _starStickerMap[k] then amulet.stickerNeeded[k] = nil end
		end
		for k in amulet.stickerTargets do
			if not _starStickerMap[k] then amulet.stickerTargets[k] = nil end
		end

		local _budgetMap = {
			["10B"] = 1e10,
			["50B"] = 5e10,
			["100B"] = 1e11,
			["500B"] = 5e11,
			["1T"] = 1e12,
			["5T"] = 5e12,
			["10T"] = 1e13,
			["25T"] = 2.5e13,
			["50T"] = 5e13,
			["100T"] = 1e14,
			["Unlimited"] = math.huge,
		}
		local _budgetOrder = {"10B", "50B", "100B", "500B", "1T", "5T", "10T", "25T", "50T", "100T", "Unlimited"}

		local function _fmtHoneyShort(n)
			n = tonumber(n) or 0
			if n == math.huge then return "Unlimited" end
			local a = math.abs(n)
			local s
			if a >= 1e12 then
				s = string.format("%.2fT", n / 1e12)
				s = s:gsub("%.00T$", "T"):gsub("(%.[1-9])0T$", "%1T")
				return s
			end
			if a >= 1e9 then
				s = string.format("%.1fB", n / 1e9)
				s = s:gsub("%.0B$", "B")
				return s
			end
			if a >= 1e6 then
				s = string.format("%.1fM", n / 1e6)
				s = s:gsub("%.0M$", "M")
				return s
			end
			return tostring(math.floor(n))
		end

		local function _getSpecCost(spec)
			if not spec then return 0 end
			local price = spec.defaultCost
			pcall(function()
				local gen = workspace.Toys and workspace.Toys:FindFirstChild(spec.gen)
				local cv = gen and gen:FindFirstChild("CostAmount") and tonumber(gen.CostAmount.Value)
				if cv and cv > 0 then
					price = cv
				end
			end)
			return price
		end

		local function _getUnitAvgHoney(nm)
			local spec = _starStickerMap[nm]
			if not spec then return 0 end
			return _getSpecCost(spec) * spec.oddsDenom
		end

		-- Migrate legacy stickerTargets booleans into stickerNeeded counts
		for k, v in amulet.stickerTargets do
			if v and _starStickerMap[k] and (tonumber(amulet.stickerNeeded[k]) or 0) <= 0 then
				amulet.stickerNeeded[k] = 1
			end
		end

		local function _getNeededCount(nm)
			if not _starStickerMap[nm] then return 0 end
			local c = math.floor(tonumber(amulet.stickerNeeded[nm]) or 0)
			if c > 0 then return c end
			if amulet.stickerTargets[nm] then return 1 end
			return 0
		end

		local function _getSelectedTargets()
			local out = {}
			for _, nm in ipairs(_starStickerOrder) do
				if _getNeededCount(nm) > 0 then
					table.insert(out, nm)
				end
			end
			return out
		end

		local function _calcTotalAvgHoney(remainingOnly, foundMap)
			local total = 0
			for _, nm in ipairs(_starStickerOrder) do
				local need = _getNeededCount(nm)
				if need > 0 then
					local qty = need
					if remainingOnly and foundMap then
						qty = math.max(0, need - (foundMap[nm] or 0))
					end
					if qty > 0 then
						total += qty * _getUnitAvgHoney(nm)
					end
				end
			end
			return total
		end

		local function _countOwnedStickers()
			local counts = {}
			local okS, st = pcall(u60, ClientStatCache.Get, nil, "Stickers")
			if not okS or type(st) ~= "table" then return counts end
			local function addFromBucket(bucket)
				if type(bucket) ~= "table" then return end
				for k, v in bucket do
					if type(v) == "table" then
						if type(v.Type) == "string" then
							counts[v.Type] = (counts[v.Type] or 0) + 1
						elseif type(v.Name) == "string" then
							counts[v.Name] = (counts[v.Name] or 0) + 1
						elseif type(k) == "string" and (v.Count or v.Amount) then
							counts[k] = (counts[k] or 0) + (tonumber(v.Count or v.Amount) or 0)
						end
					elseif type(k) == "string" and type(v) == "number" then
						counts[k] = (counts[k] or 0) + v
					end
				end
			end
			addFromBucket(st.Owned)
			addFromBucket(st.Inbox)
			addFromBucket(st.Hidden)
			if type(st.Stack) == "table" and type(st.Stack.IDs) == "table" then
				for _, id in ipairs(st.Stack.IDs) do
					if type(id) == "string" then
						counts[id] = (counts[id] or 0) + 1
					end
				end
			end
			return counts
		end

		v3813(autoStarAmulet, 4)
		local starStickerStatus = v3814("", autoStarAmulet, true)
		starStickerStatus.Visible = false
		starStickerStatus.TextColor3 = Color3.fromRGB(200, 200, 200)

		local _roller = {
			active = false,
			rolls = 0,
			rollsByTier = {},
			spent = 0,
			budget = 1e13,
			budgetLabel = "10T",
			found = {},
			foundCount = 0,
			baseline = {},
			lastAlert = "",
			yieldingTo = nil,
			currentSticker = nil,
			currentTier = nil,
		}

		local _setBtnLabel = function(btnObj, txt, isActive)
			local inst = type(btnObj) == "table" and btnObj.Instance or btnObj
			if inst and inst.Parent then
				inst.Text = txt
				if isActive ~= nil then
					inst.BackgroundColor3 = isActive and Color3.fromRGB(132, 48, 52) or Color3.fromRGB(41, 74, 122)
					local st = inst:FindFirstChildOfClass("UIStroke")
					if st then
						st.Color = isActive and Color3.fromRGB(196, 78, 82) or Color3.fromRGB(65, 67, 71)
					end
				end
			end
		end

		local _updateStickerUI
		local _syncBudgetSlider
		_roller.shouldYield = function()
			if not (amulet.stickerYieldTasks == true) then
				return nil
			end
			if _G._AtlasGetActiveHigherTask then
				return _G._AtlasGetActiveHigherTask()
			end
			return nil
		end

		-- Pick next unfinished sticker sorted by lowest average honey cost (Black 2.5T -> Cyan 10T -> Shining 25T)
		_roller.getNextTarget = function()
			local isHoneyMode = (amulet.stickerStopMode == "By Honey")
			local bestNm, bestSpec, bestAvg = nil, nil, math.huge
			for _, nm in ipairs(_starStickerOrder) do
				local need = _getNeededCount(nm)
				if need > 0 and (isHoneyMode or (_roller.found[nm] or 0) < need) then
					local avg = _getUnitAvgHoney(nm)
					if avg < bestAvg then
						bestAvg = avg
						bestNm = nm
						bestSpec = _starStickerMap[nm]
					end
				end
			end
			return bestNm, bestSpec
		end

		_roller.isDone = function()
			local targets = _getSelectedTargets()
			if #targets == 0 then return true, "No targets selected" end
			if _roller.budget ~= math.huge and _roller.spent >= _roller.budget then
				return true, "Budget reached"
			end
			if amulet.stickerStopMode == "By Honey" then
				return false, nil
			end
			local allHit = true
			for _, nm in ipairs(targets) do
				local need = _getNeededCount(nm)
				if (_roller.found[nm] or 0) < need then
					allHit = false
					break
				end
			end
			if allHit then
				return true, "All target sticker counts reached!"
			end
			return false, nil
		end

		_roller.onAlert = function(msg)
			if not _roller.active or type(msg) ~= "string" then return end
			local targets = _getSelectedTargets()
			for _, nm in ipairs(targets) do
				if string.find(string.lower(msg), string.lower(nm), 1, true) then
					_roller.found[nm] = (_roller.found[nm] or 0) + 1
					_roller.foundCount += 1
					_roller.lastAlert = nm
					u43("Star Stickers", string.format("GOT %s (%d/%d)! (roll #%d)", nm, _roller.found[nm], _getNeededCount(nm), _roller.rolls))
				end
			end
			if _updateStickerUI then pcall(_updateStickerUI) end
		end

		_roller.checkFoundFromStats = function()
			local targets = _getSelectedTargets()
			local cur = _countOwnedStickers()
			local hitAny = false
			for _, nm in ipairs(targets) do
				local diff = (cur[nm] or 0) - (_roller.baseline[nm] or 0)
				if diff > 0 and diff > (_roller.found[nm] or 0) then
					local gain = diff - (_roller.found[nm] or 0)
					_roller.found[nm] = diff
					_roller.foundCount += gain
					_roller.lastAlert = nm
					hitAny = true
					u43("Star Stickers", string.format("GOT %s (%d/%d)! (stat sync, roll #%d)", nm, diff, _getNeededCount(nm), _roller.rolls))
				end
			end
			return hitAny
		end

		_roller.stop = function(reason)
			_roller.active = false
			_roller.yieldingTo = nil
			_roller.currentSticker = nil
			_roller.currentTier = nil
			t1.tasks.starsticker = nil
			if t1.task1 and t1.task1.name == "starsticker" then
				t1.context.cancelled = true
			end
			if reason and reason ~= "" then
				u43("Star Stickers", reason)
			end
			if _updateStickerUI then pcall(_updateStickerUI) end
		end

		_roller.start = function(overrideBudgetLabel)
			local targets = _getSelectedTargets()
			if #targets == 0 then
				u43("Star Stickers", "Set Need >= 1 for at least 1 sticker")
				return
			end
			if overrideBudgetLabel and _budgetMap[overrideBudgetLabel] then
				amulet.stickerBudget = overrideBudgetLabel
				if _syncBudgetSlider then pcall(_syncBudgetSlider, overrideBudgetLabel) end
				if _G.AtlasSavePreset then _G.AtlasSavePreset() end
			end
			local bLbl = amulet.stickerBudget or "10T"
			_roller.budgetLabel = bLbl
			_roller.budget = _budgetMap[bLbl] or 1e13
			_roller.rolls = 0
			_roller.rollsByTier = {}
			_roller.spent = 0
			_roller.found = {}
			_roller.foundCount = 0
			_roller.lastAlert = ""
			_roller.yieldingTo = nil
			_roller.currentSticker = nil
			_roller.currentTier = nil
			_roller.baseline = _countOwnedStickers()
			_roller.active = true
			if _G.AtlasApplyStarStickerPriority then
				pcall(_G.AtlasApplyStarStickerPriority)
			end
			t1.tasks.starsticker = true
			if t1.task1 and t1.task1.name ~= "starsticker" and t1.priority.starsticker and t1.priority.starsticker < t1.task1.priority then
				t1.context.cancelled = true
			end
			if _updateStickerUI then pcall(_updateStickerUI) end
		end

		_G.AtlasStarStickerRoller = _roller

		-- Compact Table Header: Sticker | Tier/Cost | Avg | Need
		local tblHdr = instanceNew("Frame")
		tblHdr.Size = UDim2.new(1, -4, 0, 18)
		tblHdr.BackgroundTransparency = 1
		tblHdr.Parent = autoStarAmulet.Box
		local hName = instanceNew("TextLabel")
		hName.Size = UDim2.new(1, -170, 1, 0)
		hName.Position = UDim2.fromOffset(4, 0)
		hName.BackgroundTransparency = 1
		hName.Font = Enum.Font.GothamBold
		hName.TextSize = 10
		hName.TextXAlignment = Enum.TextXAlignment.Left
		hName.TextColor3 = Color3.fromRGB(165, 178, 204)
		hName.Text = "Sticker"
		hName.Parent = tblHdr
		local hTier = instanceNew("TextLabel")
		hTier.Size = UDim2.fromOffset(66, 18)
		hTier.Position = UDim2.new(1, -166, 0, 0)
		hTier.BackgroundTransparency = 1
		hTier.Font = Enum.Font.GothamBold
		hTier.TextSize = 10
		hTier.TextXAlignment = Enum.TextXAlignment.Center
		hTier.TextColor3 = Color3.fromRGB(165, 178, 204)
		hTier.Text = "Roll"
		hTier.Parent = tblHdr
		local hAvg = instanceNew("TextLabel")
		hAvg.Size = UDim2.fromOffset(50, 18)
		hAvg.Position = UDim2.new(1, -98, 0, 0)
		hAvg.BackgroundTransparency = 1
		hAvg.Font = Enum.Font.GothamBold
		hAvg.TextSize = 10
		hAvg.TextXAlignment = Enum.TextXAlignment.Center
		hAvg.TextColor3 = Color3.fromRGB(165, 178, 204)
		hAvg.Text = "Avg"
		hAvg.Parent = tblHdr
		local hNeed = instanceNew("TextLabel")
		hNeed.Size = UDim2.fromOffset(44, 18)
		hNeed.Position = UDim2.new(1, -46, 0, 0)
		hNeed.BackgroundTransparency = 1
		hNeed.Font = Enum.Font.GothamBold
		hNeed.TextSize = 10
		hNeed.TextXAlignment = Enum.TextXAlignment.Center
		hNeed.TextColor3 = Color3.fromRGB(165, 178, 204)
		hNeed.Text = "Need"
		hNeed.Parent = tblHdr

		local tblWrap = instanceNew("Frame")
		tblWrap.Size = UDim2.new(1, -4, 0, 24)
		tblWrap.BackgroundTransparency = 1
		tblWrap.Parent = autoStarAmulet.Box
		local tblLayout = instanceNew("UIListLayout")
		tblLayout.Padding = UDim.new(0, 2)
		tblLayout.Parent = tblWrap

		local _stickerRowRefs = {}
		local function _rebuildStickerTable()
			for _, ch in ipairs(tblWrap:GetChildren()) do
				if not ch:IsA("UIListLayout") then ch:Destroy() end
			end
			_stickerRowRefs = {}
			for _, nm in ipairs(_starStickerOrder) do
				local spec = _starStickerMap[nm]
				local costVal = _getSpecCost(spec)
				local row = instanceNew("Frame")
				row.Size = UDim2.new(1, 0, 0, 23)
				row.BackgroundColor3 = Color3.fromRGB(22, 27, 37)
				row.BorderSizePixel = 0
				row.Parent = tblWrap
				local rc = instanceNew("UICorner") rc.CornerRadius = UDim.new(0, 4) rc.Parent = row

				local nameBtn = instanceNew("TextButton")
				nameBtn.Size = UDim2.new(1, -170, 1, 0)
				nameBtn.Position = UDim2.fromOffset(4, 0)
				nameBtn.BackgroundTransparency = 1
				nameBtn.Font = Enum.Font.GothamMedium
				nameBtn.TextSize = 11
				nameBtn.TextXAlignment = Enum.TextXAlignment.Left
				nameBtn.TextTruncate = Enum.TextTruncate.AtEnd
				nameBtn.Text = nm
				nameBtn.Parent = row

				local tierTxt = instanceNew("TextLabel")
				tierTxt.Size = UDim2.fromOffset(66, 23)
				tierTxt.Position = UDim2.new(1, -166, 0, 0)
				tierTxt.BackgroundTransparency = 1
				tierTxt.Font = Enum.Font.GothamBold
				tierTxt.TextSize = 10
				tierTxt.TextXAlignment = Enum.TextXAlignment.Center
				tierTxt.TextColor3 = spec.color
				tierTxt.Text = string.format("%s %s", spec.shortTier, _fmtHoneyShort(costVal))
				tierTxt.Parent = row

				local avgTxt = instanceNew("TextLabel")
				avgTxt.Size = UDim2.fromOffset(50, 23)
				avgTxt.Position = UDim2.new(1, -98, 0, 0)
				avgTxt.BackgroundTransparency = 1
				avgTxt.Font = Enum.Font.GothamBold
				avgTxt.TextSize = 10
				avgTxt.TextXAlignment = Enum.TextXAlignment.Center
				avgTxt.TextColor3 = Color3.fromRGB(238, 206, 128)
				avgTxt.Text = _fmtHoneyShort(costVal * spec.oddsDenom)
				avgTxt.Parent = row

				local needBox = instanceNew("TextBox")
				needBox.Size = UDim2.fromOffset(42, 17)
				needBox.Position = UDim2.new(1, -45, 0.5, -8)
				needBox.BackgroundColor3 = Color3.fromRGB(16, 20, 28)
				needBox.BorderSizePixel = 0
				needBox.Font = Enum.Font.GothamBold
				needBox.TextSize = 11
				needBox.TextColor3 = Color3.fromRGB(232, 240, 255)
				needBox.ClearTextOnFocus = false
				needBox.Text = tostring(_getNeededCount(nm))
				needBox.Parent = row
				local nbc = instanceNew("UICorner") nbc.CornerRadius = UDim.new(0, 3) nbc.Parent = needBox

				local function _setNeed(cnt)
					cnt = math.max(0, math.floor(tonumber(cnt) or 0))
					amulet.stickerNeeded[nm] = (cnt > 0) and cnt or nil
					amulet.stickerTargets[nm] = (cnt > 0) and true or nil
					needBox.Text = tostring(cnt)
					if _updateStickerUI then pcall(_updateStickerUI) end
					if _G.AtlasSavePreset then _G.AtlasSavePreset() end
				end
				nameBtn.MouseButton1Click:Connect(function()
					local cur = _getNeededCount(nm)
					_setNeed(cur > 0 and 0 or 1)
				end)
				needBox.FocusLost:Connect(function()
					_setNeed(tonumber(needBox.Text) or 0)
				end)
				_stickerRowRefs[nm] = {nameBtn = nameBtn, tierTxt = tierTxt, avgTxt = avgTxt, needBox = needBox, row = row, spec = spec}
			end
			tblWrap.Size = UDim2.new(1, -4, 0, #_starStickerOrder * 25 + 2)
			if t5.RefreshFolder then pcall(t5.RefreshFolder, autoStarAmulet) end
		end
		_rebuildStickerTable()

		-- Smooth full-width Spend Budget slider + Start/Stop button row underneath
		local _budgetIdxState = { idx = 7 }
		local function _budgetLabelToIdx(lbl)
			for i_, nm in ipairs(_budgetOrder) do
				if nm == lbl then return i_ end
			end
			return 7
		end
		_budgetIdxState.idx = _budgetLabelToIdx(amulet.stickerBudget or "10T")
		toys.starstickerbudget = v3821("Spend Budget", autoStarAmulet, function(val)
			local i_ = math.clamp(math.floor((tonumber(val) or 1) + 0.5), 1, #_budgetOrder)
			local bLbl = _budgetOrder[i_] or "10T"
			amulet.stickerBudget = bLbl
			_roller.budgetLabel = bLbl
			_roller.budget = _budgetMap[bLbl] or 1e13
			if _updateStickerUI then pcall(_updateStickerUI) end
		end, 1, #_budgetOrder, _budgetIdxState, "idx", {
			Left = true,
			Scale = true,
			Res = 1,
			Format = function(v)
				local i_ = math.clamp(math.floor((tonumber(v) or 1) + 0.5), 1, #_budgetOrder)
				return _budgetOrder[i_] or "10T"
			end
		})
		_syncBudgetSlider = function(lbl)
			local i_ = _budgetLabelToIdx(lbl or amulet.stickerBudget or "10T")
			_budgetIdxState.idx = i_
			if toys.starstickerbudget then
				pcall(t5.SetSlider, toys.starstickerbudget, i_, true)
			end
		end
		local _spendBtnRow = instanceNew("Frame")
		_spendBtnRow.Size = UDim2.new(1, -4, 0, 26)
		_spendBtnRow.BackgroundTransparency = 1
		_spendBtnRow.Parent = autoStarAmulet.Box
		local _spendBtnInst = instanceNew("TextButton")
		_spendBtnInst.Name = "AtlasStickerStartBtn"
		_spendBtnInst.Position = UDim2.fromOffset(0, 0)
		_spendBtnInst.Size = UDim2.new(1, 0, 1, 0)
		_spendBtnInst.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
		_spendBtnInst.BorderSizePixel = 0
		_spendBtnInst.Font = Enum.Font.GothamBold
		_spendBtnInst.TextSize = 11
		_spendBtnInst.TextColor3 = Color3.fromRGB(237, 237, 237)
		_spendBtnInst.Text = "Start"
		_spendBtnInst.AutoButtonColor = true
		_spendBtnInst.Parent = _spendBtnRow
		local _sbc = instanceNew("UICorner") _sbc.CornerRadius = UDim.new(0, 4) _sbc.Parent = _spendBtnInst
		local _sbs = instanceNew("UIStroke") _sbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border _sbs.Color = Color3.fromRGB(65, 67, 71) _sbs.Transparency = 0.25 _sbs.Thickness = 1 _sbs.Parent = _spendBtnInst
		_spendBtnInst.MouseButton1Click:Connect(function()
			if _roller.active then
				_roller.stop("Stopped by user")
			else
				_roller.start(amulet.stickerBudget or "10T")
			end
		end)
		local _spendBtn = {Instance = _spendBtnInst}

		if amulet.stickerStopMode ~= "By Honey" and amulet.stickerStopMode ~= "By Sticker" then
			amulet.stickerStopMode = "By Sticker"
		end
		toys.starstickermode = v3820("Stop Mode", autoStarAmulet, {"By Sticker", "By Honey"}, nil, function(val)
			amulet.stickerStopMode = (val == "By Honey") and "By Honey" or "By Sticker"
			if _updateStickerUI then pcall(_updateStickerUI) end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, amulet, "stickerStopMode", {
			Tooltip = "By Sticker: stops once Need counts are collected (continues to next action).\nBy Honey: collects dropped sticker, then resumes rolling until Spend Budget is used."
		})

		toys.starstickerabove = v3818("Priority: Above Auto Farm", autoStarAmulet, function()
			if _G.AtlasApplyStarStickerPriority then pcall(_G.AtlasApplyStarStickerPriority) end
			if _updateStickerUI then pcall(_updateStickerUI) end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, amulet, "stickerAboveFarm", {
			Tooltip = "ON: rolls Bronze (Black Star), Gold (Shining Star) & Diamond (Cyan Star) above Auto Farm.\nOFF: runs as low-priority filler."
		})
		t5.ToggleSwitch(toys.starstickerabove, amulet.stickerAboveFarm ~= false, true)

		toys.starstickeryield = v3818("Yield to Bosses / Meteor", autoStarAmulet, function()
			if _G.AtlasSavePreset then _G.AtlasSavePreset() end
		end, amulet, "stickerYieldTasks", {
			Tooltip = "Pauses between rolls for bosses, Rare drops, or Meteor Shower."
		})
		t5.ToggleSwitch(toys.starstickeryield, amulet.stickerYieldTasks == true, true)

		_updateStickerUI = function()
			local targets = _getSelectedTargets()
			local bLbl = amulet.stickerBudget or "10T"
			for nm, ref in _stickerRowRefs do
				local spec = ref.spec
				local costVal = _getSpecCost(spec)
				local need = _getNeededCount(nm)
				local got = _roller.found[nm] or 0
				local qtyForAvg = (need > 0) and need or 1
				ref.tierTxt.Text = string.format("%s %s", spec.shortTier, _fmtHoneyShort(costVal))
				ref.avgTxt.Text = _fmtHoneyShort(costVal * spec.oddsDenom * qtyForAvg)
				ref.nameBtn.TextColor3 = (need > 0) and Color3.fromRGB(130, 224, 170) or Color3.fromRGB(200, 200, 200)
				ref.nameBtn.Text = (need > 0) and (string.format("● %s (%d/%d)", nm, got, need)) or ("○ " .. nm)
				ref.row.BackgroundColor3 = (need > 0) and Color3.fromRGB(34, 42, 38) or Color3.fromRGB(33, 33, 33)
				if not ref.needBox:IsFocused() then
					ref.needBox.Text = tostring(need)
				end
			end
			if _roller.active then
				_setBtnLabel(_spendBtn, string.format("Stop (%s/%s)", _fmtHoneyShort(_roller.spent), _roller.budgetLabel), true)
				local yTxt = _roller.yieldingTo and (" • Yield → " .. _roller.yieldingTo) or ""
				local curTxt = (_roller.currentTier and _roller.currentSticker) and (_roller.currentTier .. " (" .. _roller.currentSticker .. ")") or string.format("%d target(s)", #targets)
				local remAvg = _calcTotalAvgHoney(true, _roller.found)
				starStickerStatus.Visible = true
				starStickerStatus.Text = string.format("ROLLING %s • #%d • %s/%s • Avg: %s%s", curTxt, _roller.rolls, _fmtHoneyShort(_roller.spent), _roller.budgetLabel, _fmtHoneyShort(remAvg), yTxt)
			else
				_setBtnLabel(_spendBtn, string.format("Start (%s)", bLbl), false)
				starStickerStatus.Visible = false
				starStickerStatus.Text = ""
			end
			if t5.RefreshFolder then pcall(t5.RefreshFolder, autoStarAmulet) end
		end
		_roller.syncUI = _updateStickerUI
		_G.AtlasSyncStarStickerUI = function()
			if _syncBudgetSlider then pcall(_syncBudgetSlider, amulet.stickerBudget or "10T") end
			if toys.starstickerabove then pcall(t5.ToggleSwitch, toys.starstickerabove, amulet.stickerAboveFarm ~= false, true) end
			if toys.starstickeryield then pcall(t5.ToggleSwitch, toys.starstickeryield, amulet.stickerYieldTasks == true, true) end
			if _G.AtlasApplyStarStickerPriority then pcall(_G.AtlasApplyStarStickerPriority) end
			pcall(_updateStickerUI)
		end
		task.defer(_updateStickerUI)
	end
end
do
	local Hive = t8._lvlFolder or v3816("Hive | Level All", t8._hiveTab or Toys, t8._hiveTabR or v4663)
	v3813(Hive, 10)
	v3814("— Auto Bee Slots —", Hive)
	v3823("Select Position", "Bee Position", Hive, hive, "bee")
	local t304 = {}
	for k, beeType in t11.BeeTypes do
		if beeType.Rarity ~= "Event" then
			table.insert(t304, k)
		end
	end
	local t305 = {
		Common = 1,
		Rare = 2,
		Epic = 3,
		Legendary = 4,
		Mythic = 5
	}
	table.sort(t304, function(p764, p765)
		local v4820 = t305[t11.BeeTypes[p764].Rarity]
		local v4821 = t305[t11.BeeTypes[p765].Rarity]
		if v4820 == v4821 then
			return p764 < p765
		end
		return v4820 < v4821
	end)
	local function v4822()
		t18.giftedbasicnextwake = nil
		t18.mutationsnextwake = nil
		t18.lvlupnextwake = nil
		t18.rjnextwake = nil
		t1:Cancel("hive", hive.giftedbasic or hive.rj or hive.mutations or hive.lvlup, t1.task1, "cancelled", true)
	end
	toys.giftedbasic = v3818("Auto Gifted Basic Bee", Hive, v4822, hive, "giftedbasic", {
		Bee = true
	})
	toys.buyeggs = v3818("Purchase Basic Eggs", Hive, v4822, hive, "buyeggs")
	toys.eggsamount = v3821("Amount To Purchase", Hive, nil, 5, 100, hive, "eggsamount", {
		Left = true,
		Res = 5
	})
	toys.buyrj = v3818("Purchase Royal Jelly", Hive, v4822, hive, "buyrj")
	toys.rjamount = v3821("Amount To Purchase", Hive, nil, 10, 100, hive, "rjamount", {
		Left = true,
		Res = 10
	})
	toys.buyall = v3818("Buy All At Once", Hive, nil, hive, "buyall")
	v3814("Warning: Buying all at once using custom amounts that aren't possible in the game (basic eggs >1) could be detected, use at your own risk", Hive, true)
	v3813(Hive, 10)
	local now2
	toys.rj = v3818("Auto Royal Jelly", Hive, function(p766)
		if p766 then
			local settings_ = u60(ClientStatCache.Get, nil, "Settings")
			for _, v in ipairs({
					"RollToLegendary",
					"RollToMythic",
					"RollToMutation",
					"RollToGifted"
				}) do
				if settings_[v] and (not now2 or os.clock()- now2 > 5) then
					now2 = os.clock()
					t5.ToggleSwitch(toys.rj, false, true)
					u43("Auto Royal Jelly", "You have " .. v .. " enabled.\nAre you sure you want to continue?")
					return
				end
			end
		end
		v4822()
	end, hive, "rj", {
		Bee = true
	})
	toys.rjstopgifted = v3818("Stop On Any Gifted", Hive, v4822, hive, "rjstopgifted")
	toys.rjbeetypes = v3820("Bee Types", Hive, t304, nil, v4822, hive, "rjbeetypes", {
		Multiple = true
	})
	toys.rjrarity = v3820("Stop On Bee Rarity", Hive, {
		"Any Common",
		"Any Rare",
		"Any Epic",
		"Any Legendary",
		"Any Mythic"
	}, nil, v4822, hive, "rjrarity", {
		Multiple = true
	})
	v3813(Hive, 10)
	local now3
	local function v4828()
		local settings_ = u60(ClientStatCache.Get, nil, "Settings")
		for _, v in ipairs({
				"RollToLegendary",
				"RollToMythic",
				"RollToGifted"
			}) do
			if settings_[v] and (not now3 or os.clock()- now3 > 5) then
				now3 = os.clock()
				t5.ToggleSwitch(toys.mutations, false, true)
				u43("Auto Mutations", "You have " .. v .. " enabled.\nAre you sure you want to continue?")
				return true
			end
		end
	end
	toys.mutations = v3818("Auto Mutations", Hive, function(p767)
		if not p767 or hive.feedtype ~= "Royal Jelly" or not v4828() then
			v4822()
		end
	end, hive, "mutations", {
		Bee = true
	})
	toys.neonberry = v3818("Use Neonberry", Hive, v4822, hive, "neonberry")
	toys.feedtype = v3820("Feed Type", Hive, {
		"Bitterberry",
		"Royal Jelly"
	}, nil, function(p768)
		local visible = p768 == "Royal Jelly"
		if toys.feedamount and toys.feedamount.Instance then
			toys.feedamount.Instance.Visible = false
		end
		toys.beetypes.Instance.Visible = visible
		t5.RefreshFolder(Hive)
		if not visible or not hive.mutations or not v4828() then
			v4822()
		end
	end, hive, "feedtype")
	toys.feedamount = v3821("Feed Amount", Hive, nil, 1, 200, hive, "feedamount", {
		Left = true
	})
	if toys.feedamount and toys.feedamount.Instance then
		toys.feedamount.Instance.Visible = false
	end
	v3814("Bitterberry mode: Until Mutation", Hive)
	toys.beetypes = v3820("Bee Types", Hive, t304, nil, v4822, hive, "beetypes", {
		Multiple = true
	})
	v3823("Configure Mutations", "Mutations", Hive, hive, "mutations2")
	v3813(Hive, 10)
	toys.lvlup = v3818("Auto Level Up Hive", Hive, v4822, hive, "lvlup")
	toys.lowestFirst = v3818("Lowest Level First", Hive, v4822, hive, "lowestFirst")
	toys.buytreats = v3818("Auto Buy Treats", Hive, v4822, hive, "buytreats")
	toys.buyall2 = v3818("Buy All At Once", Hive, nil, hive, "buyall2")
	toys.targetlvl = v3821("Target Level", Hive, v4822, 2, 25, hive, "targetlvl", {
		Left = true
	})
	toys.honeyneeded = v3814("Honey Needed: 0?", Hive)
	v3817("Refresh Honey", Hive, function()
		local v4833 = u81(nil, true)
		toys.honeyneeded.Text = "Honey Needed: " .. v48(v4833)
	end)
end
