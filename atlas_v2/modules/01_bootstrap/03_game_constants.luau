-- [AtlasV2 Module] 01_bootstrap/03_game_constants.luau
-- Domain: bootstrap | Orig Lines: 1621-4153 | Fields, bee/item tables, quest & map helpers
				u62 = nil
				do
					local function _isPureArray(tbl)
						if type_(tbl) ~= "table" then return false end
						local count = 0
						for k in tbl do
							if type_(k) ~= "number" or k < 1 or math.floor(k) ~= k then
								return false
							end
							count += 1
						end
						return count > 0 and count == #tbl
					end
					local function _sanitizeForJson(val, seen)
						local tv = typeof(val)
						if tv == "boolean" or tv == "string" then
							return val
						elseif tv == "number" then
							if val ~= val or val == math.huge or val == -math.huge then
								return 0
							end
							return val
						elseif tv ~= "table" then
							return nil
						end
						seen = seen or {}
						if seen[val] then
							return nil
						end
						seen[val] = true
						local hasStrKey = false
						local hasNumKey = false
						local maxIdx = 0
						local numCount = 0
						for k in val do
							local tk = type_(k)
							if tk == "string" then
								hasStrKey = true
							elseif tk == "number" and k >= 1 and math.floor(k) == k then
								hasNumKey = true
								numCount += 1
								if k > maxIdx then maxIdx = k end
							else
								hasStrKey = true
							end
						end
						local out = {}
						if hasNumKey and not hasStrKey and numCount == maxIdx then
							for i = 1, maxIdx do
								local sv = _sanitizeForJson(val[i], seen)
								if sv ~= nil then
									out[#out + 1] = sv
								end
							end
						else
							for k, v in val do
								local tk = type_(k)
								local sk = (tk == "string" or tk == "number") and tostring(k) or nil
								if sk ~= nil then
									local sv = _sanitizeForJson(v, seen)
									if sv ~= nil then
										out[sk] = sv
									end
								end
							end
						end
						seen[val] = nil
						return out
					end
					local function _deepCopyVal(v)
						if type_(v) ~= "table" then return v end
						local c = {}
						for k, item in v do
							c[k] = _deepCopyVal(item)
						end
						return c
					end
					local _cfgDefaults = _deepCopyVal(t12)
					local function _tablesEqual(a, b, seen)
						if a == b then return true end
						local ta, tb = type_(a), type_(b)
						if ta ~= tb or ta ~= "table" then return false end
						seen = seen or {}
						if seen[a] then return true end
						seen[a] = true
						for k, va in a do
							if not _tablesEqual(va, b[k], seen) then
								seen[a] = nil
								return false
							end
						end
						for k in b do
							if a[k] == nil then
								seen[a] = nil
								return false
							end
						end
						seen[a] = nil
						return true
					end
					local _CFG_EXCLUDED = {
						toys = {
							stickers1 = true,
							stickers2 = true,
							smartStackerList = true,
						},
					}
					local _CFG_SHORT = {
						autofarm = "af", autoquest = "aq", antilag = "al", assist = "as",
						beesmas = "bm", boosters = "bs", combat = "cb", convert = "cv",
						detected = "dt", face = "fc", goals = "gl", hive = "hv",
						misc = "ms", planters = "pl", puffshrooms = "pf", rbc = "rb",
						snowflakes = "sf", sparkles = "sp", sprouts = "sr", tokenesp = "te",
						toys = "ty", vars = "vr", webhook = "wh", amulet = "am",
						enabled = "e", field1 = "f1", field2 = "f2", field3 = "f3",
						fieldinterval = "fi", multiplefields = "mf", smartFieldOverride = "sfo",
						autorotatefield = "ar", sprinklers = "sk", autodig = "ad",
						combococonuts = "cc", showers = "sh", showersOverride = "so",
						showersIdleSec = "si", sprinkler = "spr", refreshBalloon = "rbn",
						neighborFields = "nf", onlyAllowedFields = "oaf", allowedFields = "alf",
						maxDist = "md", stuckCooldown = "sc", maxTokenAge = "mta",
						returnToFiveGate = "rfg", priorityMode = "pm", preferColor = "pc",
						clusterPriority = "cp", highlvlpriority = "hlp", maintain = "mt",
						mintime = "mn", fieldsbl = "fb", priorityfields = "pfs",
						ignoreCommonWhenMany = "icwm", ignoreRareWhenMany = "irwm",
						ignoreMinCount = "imc", clusterRadius = "cr", rareSwapDist = "rsd",
						lootDelay = "ldy", lootWindow = "lwn", lootRadius = "lrd",
						refreshBalloonMin = "rbm", petalAimOrder = "pao", tideAimOrder = "tao",
						flameClusterRadius = "fcr", flameUrgentDist = "fud", flameHoldDist = "fhd",
						alertPuffMinLvl = "apml", alertBalloonBlessingMode = "abm",
						alertBalloonBlessingWaitHive = "abw", alertBalloonBlessingDelay = "abd",
						scanInterval = "tsi", p2SnowflakeDist = "p2d", p1NudgeCooldown = "p1c",
						lootTable = "lt", tokenRules = "tr", tokenEnabled = "ten",
						spawnAlerts = "sa", alertSprout = "aS", alertVicious = "aV",
						alertWindy = "aW", alertPuffshroom = "aP", goldcogAlert = "aG",
						autoCleanDeadTokens = "acd", watchdog = "wd", watchdogsec = "wds",
						autorejoin = "arj", memRejoin = "mrj", console = "cn",
						anonymous = "an", mobiletoggle = "mg", farmposenabled = "fpe",
						farmposition = "fp", farmposradius = "fpr", farmposmode = "fpm",
						farmposdir = "fpd", sprinklerpos = "spp", smartshower = "ss",
						smartcoconut = "smc", smartcombo = "scb", gliderspeed = "gs",
						antislip = "asl", jumpshortcuts = "js", cannon = "cn2",
						walkspeed = "ws", wsenabled = "wse", smartws = "sws",
						autocontrast = "ac", uiTransparency = "uit", topBarTransparency = "tbt",
						bgColor = "bgc", color = "col", title = "ttl", background = "bg",
						smartStacker = "ssk", smartStackerSkipSkins = "sss",
						smartStackerSkipStarSigns = "ssg", smartStackerBlacklist = "ssb",
						stacker = "stk", discard = "dsc", blenderOrders = "bo",
						autoblender = "ab", honey = "hn", honeyat = "ha",
						_atlasDelta = "_d", _atlasReplace = "_r",
					}
					local _CFG_LONG = {}
					for fullK, shortK in _CFG_SHORT do
						_CFG_LONG[shortK] = fullK
					end
					local function _stripExcluded(tbl)
						if type_(tbl) ~= "table" then return end
						for sect, keys in _CFG_EXCLUDED do
							local sub = tbl[sect]
							if type_(sub) == "table" then
								for k in keys do
									sub[k] = nil
								end
							end
						end
					end
					local function _compactVal(v, seen)
						local tv = type_(v)
						if tv == "number" then
							if v ~= v or v == math.huge or v == -math.huge then return 0 end
							if math.abs(v) < 1e6 and v ~= math.floor(v) then
								return math.floor(v * 10000 + 0.5) / 10000
							end
							return v
						elseif tv ~= "table" then
							return v
						end
						seen = seen or {}
						if seen[v] then return nil end
						seen[v] = true
						local out = {}
						for k, val in v do
							local nk = (type_(k) == "string" and _CFG_SHORT[k]) or k
							out[nk] = _compactVal(val, seen)
						end
						seen[v] = nil
						return out
					end
					local function _expandVal(v, seen)
						if type_(v) ~= "table" then return v end
						seen = seen or {}
						if seen[v] then return nil end
						seen[v] = true
						local out = {}
						for k, val in v do
							if k == "_c" then continue end
							local nk = (type_(k) == "string" and _CFG_LONG[k]) or k
							out[nk] = _expandVal(val, seen)
						end
						seen[v] = nil
						return out
					end
					_G._AtlasStripExcludedConfig = function(tbl)
						_stripExcluded(tbl)
						return tbl
					end
					_G._AtlasCompactConfig = function(tbl)
						if type_(tbl) ~= "table" then return tbl end
						local c = _compactVal(tbl)
						if type_(c) == "table" then c._c = 1 end
						return c
					end
					_G._AtlasExpandConfig = function(tbl)
						if type_(tbl) == "table" and tbl._c == 1 then
							return _expandVal(tbl)
						end
						return tbl
					end
					local function _buildDelta(cur, def, seen, excl)
						if type_(cur) ~= "table" or type_(def) ~= "table" then
							return cur
						end
						seen = seen or {}
						if seen[cur] then return nil end
						seen[cur] = true
						local out = {}
						local changed = false
						local hasRemoved = false
						for k, vd in def do
							if k ~= "_atlasDelta" and k ~= "_atlasReplace" and not (excl and excl[k]) and cur[k] == nil then
								hasRemoved = true
								changed = true
								break
							end
						end
						if hasRemoved then
							for k, vc in cur do
								if k ~= "_atlasDelta" and k ~= "_atlasReplace" and not (excl and excl[k]) then
									out[k] = _deepCopyVal(vc)
								end
							end
							out._atlasReplace = 1
							seen[cur] = nil
							return out, true
						end
						for k, vc in cur do
							if k == "_atlasDelta" or k == "_atlasReplace" or (excl and excl[k]) then
								continue
							end
							local vd = def[k]
							local subExcl = (not excl) and _CFG_EXCLUDED[k] or nil
							if type_(vc) == "table" then
								if type_(vd) == "table" then
									if _isPureArray(vc) or _isPureArray(vd) then
										if not _tablesEqual(vc, vd) then
											out[k] = _deepCopyVal(vc)
											changed = true
										end
									elseif next(vc) == nil then
										if next(vd) ~= nil then
											out[k] = {}
											changed = true
										end
									else
										local sub, subChanged = _buildDelta(vc, vd, seen, subExcl)
										if subChanged then
											out[k] = sub
											changed = true
										end
									end
								elseif next(vc) ~= nil then
									local cp = _deepCopyVal(vc)
									if subExcl and type_(cp) == "table" then
										for ek in subExcl do cp[ek] = nil end
									end
									if next(cp) ~= nil then
										out[k] = cp
										changed = true
									end
								else
									out[k] = {}
									changed = true
								end
							elseif vc ~= vd then
								out[k] = vc
								changed = true
							end
						end
						seen[cur] = nil
						return out, changed
					end
					local function _safeEncodeConfig(tbl, useDelta)
						local targetTbl = tbl
						if useDelta and tbl == t12 and type_(_cfgDefaults) == "table" then
							local delta = _buildDelta(t12, _cfgDefaults, nil, nil)
							if type_(delta) == "table" then
								delta._atlasDelta = 1
								targetTbl = delta
							end
						else
							targetTbl = _deepCopyVal(tbl)
							_stripExcluded(targetTbl)
						end
						local okSan, clean = pcall(_sanitizeForJson, targetTbl)
						if not okSan or type_(clean) ~= "table" then
							return false, "sanitize failed: " .. tostring(clean)
						end
						_stripExcluded(clean)
						local compact = _compactVal(clean)
						if type_(compact) == "table" then
							compact._c = 1
							clean = compact
						end
						return pcall(HttpService.JSONEncode, HttpService, clean)
					end
					_G._AtlasEncodeConfig = function(fullMode)
						return _safeEncodeConfig(t12, not fullMode)
					end
					_G._AtlasGetConfigDefaults = function()
						return _deepCopyVal(_cfgDefaults)
					end
					-- Reset dst in-place so UI controls and module upvalues keep valid table references!
					local function _resetTableInPlace(dst, def)
						if type_(dst) ~= "table" or type_(def) ~= "table" then return end
						for k in dst do
							if def[k] == nil then
								dst[k] = nil
							end
						end
						for k, vDef in def do
							if type_(vDef) == "table" then
								if type_(dst[k]) == "table" then
									_resetTableInPlace(dst[k], vDef)
								else
									dst[k] = _deepCopyVal(vDef)
								end
							else
								dst[k] = vDef
							end
						end
					end
					local function _deepMergeInto(dst, src, parentKey)
						if type_(dst) ~= "table" or type_(src) ~= "table" then return end
						if src._atlasReplace == 1 then
							table.clear(dst)
						end
						for k, vSrc in src do
							if k == "_atlasDelta" or k == "_atlasReplace" then
								continue
							end
							if vSrc ~= nil then
								if parentKey == "toys" and k == "blenderOrders" then
									local target = (type_(dst[k]) == "table") and dst[k] or {}
									table.clear(target)
									if type_(vSrc) == "table" then
										for _, row in ipairs(vSrc) do
											if type_(row) == "table" and type_(row.Recipe) == "string" and type_(row.Count) == "number" then
												table.insert(target, _deepCopyVal(row))
											end
										end
									end
									dst[k] = target
								elseif type_(vSrc) == "table" then
									if _isPureArray(vSrc) then
										if type_(dst[k]) == "table" then
											table.clear(dst[k])
											for i = 1, #vSrc do
												dst[k][i] = _deepCopyVal(vSrc[i])
											end
										else
											dst[k] = _deepCopyVal(vSrc)
										end
									elseif next(vSrc) == nil then
										if type_(dst[k]) == "table" then
											table.clear(dst[k])
										else
											dst[k] = {}
										end
									elseif type_(dst[k]) == "table" then
										_deepMergeInto(dst[k], vSrc, k)
									else
										dst[k] = _deepCopyVal(vSrc)
									end
								else
									dst[k] = vSrc
								end
							end
						end
					end
					_G._AtlasResetToDefaults = function()
						if type_(_cfgDefaults) == "table" then
							_resetTableInPlace(t12, _cfgDefaults)
						end
					end
					v63 = function(p44, resetFirst)
						if type_(p44) ~= "table" then return end
						if p44._c == 1 then
							p44 = _expandVal(p44)
						end
						if type_(p44) ~= "table" then return end
						_stripExcluded(p44)
						if resetFirst or p44._atlasDelta == 1 then
							_G._AtlasResetToDefaults()
						end
						_deepMergeInto(t12, p44, nil)
					end
					if not isfolder("atlas1") then
						makefolder("atlas1")
					end
					if not (isfile and isfile("atlas1/default.json")) then
						local okDef, encDef = _safeEncodeConfig(_cfgDefaults, false)
						if okDef and type_(encDef) == "string" then
							pcall(writefile, "atlas1/default.json", encDef)
						end
					end
				end
				if not (isfile and isfile("atlas1/blue_default.json")) then
					writefile("atlas1/blue_default.json", table.concat({
					"{\"hive\":{\"buyall\":false,\"rjamount\":100,\"mutations2\":{\"AbilityRate\":[false,1.01],\"InstantConversion\":[false,0.08],\"GatherMul\":[false,1.1",
					"],\"ConvRateMul\":[false,1.1],\"AttackMul\":[false,1.05],\"AttackAdd\":[false,1],\"Movespeed\":[false,2],\"GatherAdd\":[false,2],\"CriticalChance\"",
					":[false,0.01],\"Energy\":[false,1.1],\"ConvRateAdd\":[false,20]},\"mutations\":false,\"neonberry\":false,\"buyeggs\":true,\"lvlup\":false,\"buyrj\":t",
					"rue,\"feedtype\":\"Bitterberry\",\"buytreats\":true,\"rj\":false,\"eggsamount\":10,\"bee\":false,\"rjbeetypes\":false,\"lowestFirst\":true,\"rjrarity\":f",
					"alse,\"feedamount\":50,\"beetypes\":false,\"giftedbasic\":false,\"rjstopgifted\":false,\"targetlvl\":8,\"buyall2\":true},\"misc\":{\"mobiletoggle\":fal",
					"se,\"console\":false,\"bqbuy\":false,\"watchdogsec\":45,\"anonymous\":false,\"follow\":false,\"dapperslots\":5,\"autorejoin\":false,\"bqdel\":false,\"bq",
					"buy2\":false,\"bqdel2\":false,\"realpot\":false,\"waxpredictor\":false,\"watchdog\":false,\"followfieldsbl\":false,\"sprinkleronly\":false},\"combat\"",
					":{\"windydegrade\":true,\"stingers2\":{\"Coconut Crab\":true},\"attackboxhz\":30,\"predicttime\":10,\"safecbextend\":true,\"werewolf\":false,\"starsaw",
					"2\":false,\"aphid\":true,\"showattackboxes\":false,\"kingbeetle\":true,\"spider\":false,\"vicious\":true,\"predictcolor\":[0.12,0.92,1],\"craboil\":tr",
					"ue,\"showhazardtimers\":true,\"antpass\":false,\"windymax\":25,\"ladybug\":false,\"lootmondo\":false,\"commandoshell\":true,\"smartdodgemargin\":4,\"t",
					"unnelbear\":true,\"viciousmax\":12,\"beetle\":false,\"avoidmobs\":true,\"smartdodgejump\":false,\"commandohelp\":false,\"dmwhitelist\":false,\"mobSha",
					"pe\":\"Auto\",\"scorpion\":false,\"mondo\":true,\"windy\":true,\"safecbwarnsec\":4,\"vialsmin\":5,\"trapradius\":14,\"attackboxalpha\":65,\"viciousignore",
					"\":false,\"attackboxcolor\":[0,0.85,1],\"trapcolor\":[0.82,0.85,1],\"mantis\":false,\"smartdodge\":true,\"snail\":false,\"windymin\":1,\"viciousmin\":",
					"4,\"ant\":false,\"vialsdonate\":false,\"demonmask\":false,\"mondotime\":15,\"crab\":true,\"safecbshow\":true,\"attackTint\":[0.9916666150093079,0.784",
					"3137383460999,1],\"mobTransparency\":58,\"safecbtokens\":true,\"mondoprep\":false,\"killcommando\":false,\"mondopreptime\":20,\"viciousgifted\":fal",
					"se,\"showmobpredict\":false,\"stingers\":true,\"starsaw\":false,\"babylovefarm\":false,\"attackboxtypes\":false,\"windymaxkills\":9,\"showtraps\":fal",
					"se,\"crabBuffPrep\":false,\"babylove\":false,\"viciousdaily\":true,\"mobESP\":true,\"mobTargets\":{\"Party Cogturret\":true,\"Cogmower\":true,\"Ant\":t",
					"rue,\"Stick Bug Totem\":true,\"Fire Ant\":true,\"Party Mechsquito\":true,\"Army Ant\":true,\"Cogturret\":true,\"Gold Cogmower\":true,\"Party Cogmowe",
					"r\":true,\"Slime\":true,\"Giant Ant\":true,\"Flying Ant\":true,\"Mega Mechsquito\":true,\"Party Mega Mechsquito\":true,\"Mechsquito\":true,\"Stick Ny",
					"mph\":true,\"Stick Bug\":true,\"Coconut Crab\":true,\"Commando Chick\":true,\"Zombie\":true,\"Gifted Vicious Bee\":true,\"Mondo Chick\":true,\"Viciou",
					"s Bee\":true},\"hitboxhotkey\":\"None\",\"mobTint\":false,\"safecbmargin\":4},\"dispensers\":{\"coconut\":false,\"blueberry\":false,\"royaljelly\":false",
					",\"treat\":false,\"honey\":false,\"robopass\":false,\"glue\":false,\"strawberry\":false,\"antpass\":false},\"autoquest\":{\"planters\":false,\"feedbees\"",
					":false,\"windshrine\":false,\"rileybee\":false,\"ragetokens\":true,\"gummybear\":false,\"bearpriority\":false,\"xmas\":false,\"enabled\":true,\"memory",
					"match\":true,\"nearblooms\":false,\"onett\":false,\"items\":false,\"beebear\":false,\"blackbear2\":false,\"pollen\":true,\"petals\":false,\"puffshrooms",
					"\":true,\"bestwhitefield\":\"Pumpkin Patch\",\"goomethod\":\"Gumdrops\",\"levelbees\":false,\"sharebeans\":false,\"pandabear\":false,\"claim\":false,\"be",
					"stredfield\":\"Rose Field\",\"bearpriority2\":{\"Science Bear\":[false,9],\"Riley Bee\":[false,9],\"Black Bear\":[false,9],\"Onett\":[false,9],\"Brow",
					"n Bear\":[false,9],\"Bucko Bee\":[false,9],\"Mother Bear\":[false,9],\"Polar Bear\":[false,9],\"Spirit Bear\":[false,9]},\"bestbluefield\":\"Pine T",
					"ree Forest\",\"dupedtokens\":false,\"toys\":false,\"claimall\":true,\"spiritbear\":false,\"brownbear\":false,\"ants\":false,\"blackbear\":false,\"allow",
					"edplanters\":false,\"goo\":true,\"mobs\":true,\"xmasprio\":false,\"rj\":false,\"honeybee\":false,\"treats\":false,\"craft\":false,\"motherbear\":false,\"",
					"stickbug\":false,\"sciencebear\":false,\"dapperbear\":false,\"tools\":false,\"buckobee\":false,\"rjbl\":false,\"polarbear\":false},\"face\":{\"directio",
					"n\":\"South\",\"balloons\":true,\"blooms\":false,\"bubbles\":true,\"refresh\":false,\"shiftlock\":false,\"gballoons\":true,\"gbubbles\":true,\"center\":tr",
					"ue,\"fires\":false,\"method\":\"BodyGyro\"},\"convert\":{\"waittime\":15,\"coconut\":false,\"instant\":false,\"resetconvert\":false,\"balloonat\":50,\"hon",
					"ey\":true,\"convertfield\":false,\"instants\":false,\"festivegift\":false,\"precisestand\":false,\"balloon\":true,\"honeyat\":100,\"wait\":false,\"prec",
					"isestandat\":75,\"defaultmask\":\"Diamond Mask\",\"honeymask\":false,\"coconutat\":85,\"balloonbag\":false,\"enzymes\":false,\"balloonbloat\":false},\"",
					"boosters\":{\"enabled\":false,\"wanted\":1,\"required\":false,\"fieldsbl\":false,\"allowed\":false,\"dicetime\":90,\"min\":1},\"vars\":{\"scale\":1,\"outsi",
					"defield\":true,\"jumpshortcuts\":false,\"wsenabled\":true,\"smartcombo\":true,\"autocontrast\":true,\"walkspeed\":53,\"walkspeed2\":90,\"smartcoconut",
					"\":true,\"cannon\":false,\"title\":\"\",\"movement\":\"Walk\",\"smartws\":true,\"background\":\"#4135efe\",\"smartshower\":true,\"color\":[0.704209850616491",
					",0.5677821040153503,0.19607843458652496]},\"sprouts\":{\"enabled\":false,\"raritybl\":false,\"plant\":false,\"amount\":false,\"plantday\":false,\"le",
					"ft\":0,\"collect\":true,\"plantnight\":false},\"assist\":{\"enabled\":true,\"combococonuts\":false,\"showers\":true},\"stickbug\":{\"enabled\":false,\"to",
					"tem\":false,\"orbitSpeed\":1.9,\"maintain\":false,\"orbitRadius\":42,\"loot\":false,\"orbitHeight\":20,\"tokenPriority\":true,\"circle\":false,\"spawn\"",
					":false},\"amulet\":{\"antold\":false,\"ant\":false,\"snailold\":false,\"smartPopup16\":true,\"minAcceptPct16\":0,\"requireIC_RW\":true,\"moon\":{\"P2\":{",
					"\"+% Bond From Treats\":[false,false,3],\"+% White Pollen\":[false,false,20]},\"P3\":{\"+% Pineapple Patch Pollen\":[false,false,50],\"+% Pollen",
					"\":[false,false,1],\"+% Honey Per Pollen\":[false,false,2],\"+% Bee Gather Pollen\":[false,false,10],\"+% Tool Pollen\":[false,false,10],\"+% I",
					"nstant Conversion\":[false,false,1],\"+% Bond From Battle\":[false,false,5]},\"P1\":{\"+ Capacity\":[false,false,25000]}},\"kbold\":false,\"star\"",
					":{\"P2\":{\"x Convert Rate\":[false,false,1.05],\"+% Blue Pollen\":[false,false,15],\"+% Bee Ability Rate\":[true,false,1],\"+% Instant Conversi",
					"on\":[false,false,3],\"+% White Pollen\":[false,false,15],\"+% Pollen\":[false,false,5],\"+% Bee Gather Pollen\":[false,false,15],\"+% Critical",
					" Chance\":[false,false,1],\"+% Red Pollen\":[false,false,15]},\"Type\":\"Supreme\",\"P3\":{\"+Passive: Star Shower\":[true,true,1],\"+Passive: Guid",
					"ing Star\":[false,false,1],\"+Passive: Gummy Star\":[false,false,1],\"+Passive: Scorching Star\":[false,false,1],\"+Passive: Star Saw\":[false",
					",false,1],\"+Passive: Pop Star\":[true,true,1]},\"P1\":{\"x Capacity\":[true,true,2.5]}},\"snail2\":false,\"kb2\":false,\"starenabled\":false,\"kb\":",
					"false,\"rolldouble\":true,\"cog\":false,\"ant2\":false,\"cogold\":false,\"ssaArchetype\":\"Blue\",\"beesmasMode16\":true,\"moonenabled\":false,\"cog2\":f",
					"alse,\"snail\":false},\"memorymatch\":{\"night\":false,\"basic\":false,\"mega\":false,\"extreme\":false,\"blacklist\":false},\"rbc\":{\"passcooldown\":0,",
					"\"upgrades\":false,\"mask\":false,\"goldcog\":true,\"disableround\":false,\"redtool\":\"Dark Scythe\",\"bluemask\":\"Diamond Mask\",\"cogconvert\":false,",
					"\"cogupgrades\":true,\"rerollupgrades\":false,\"enabled\":false,\"buypass\":false,\"whitemask\":\"Gummy Mask\",\"upgrades2\":{\"Overfit: Red\":[false,f",
					"alse,10,false],\"GPU\":[false,false,3,false],\"Crypto\":[false,false,3,false],\"Bluetooth\":[false,false,1,false],\"Base-15\":[false,false,10,f",
					"alse],\"Refactor\":[false,false,10,false],\"Invert\":[false,false,1,false],\"Virtual Pet\":[false,false,1,false],\"Stack Overflow\":[false,fals",
					"e,1,false],\"The Cloud\":[false,false,3,false],\"Equalize\":[false,false,1,false],\"Sharpen\":[false,false,10,false],\"Bruteforce\":[false,fals",
					"e,1,false],\"NFT\":[false,false,1,false],\"Saturate\":[false,false,3,false],\"Codec\":[false,false,1,false],\"Overfit: White\":[false,false,10,",
					"false],\"Botnet\":[false,false,1,false],\"Furnace\":[false,false,1,false],\"RGB\":[false,false,1,false],\"Fluid Simulation\":[false,false,1,fal",
					"se],\"Overfit: Blue\":[false,false,10,false],\"Reboot\":[false,false,1,false],\"White Noise\":[false,false,1,false],\"beeBay\":[false,false,1,f",
					"alse],\"Pop-Up\":[false,false,1,false],\"Demarcate\":[false,false,1,false],\"Trojan\":[false,false,10,false],\"Blue Screen\":[false,false,1,fal",
					"se],\"Expansion\":[false,false,100,false],\"Network\":[false,false,1,false],\"Synchronize\":[false,false,1,false],\"Respec: White\":[false,fals",
					"e,2,false],\"Torrent\":[false,false,1,false],\"Pseudo-RNG\":[false,false,1,false],\"Multithread\":[false,false,1,false],\"Bandwidth\":[false,fa",
					"lse,1,false],\"Corrupt\":[false,false,1,false],\"Overclock\":[false,false,1,false],\"SSD: Red\":[false,false,3,false],\"Respec: Red\":[false,fa",
					"lse,2,false],\"Iterate\":[false,false,100,false],\"Dynamo\":[false,false,10,false],\"HDD\":[false,false,1,false],\"Router\":[false,false,10,fal",
					"se],\"Commit\":[false,false,2,false],\"Credit\":[false,false,3,false],\"Normalize\":[false,false,1,false],\"Optimize\":[false,false,25,false],\"",
					"Wifi\":[false,false,10,false],\"Client-Side\":[false,false,1,false],\"Respec: Blue\":[false,false,2,false],\"SSD: Blue\":[false,false,3,false]",
					",\"Proxy\":[false,false,1,false],\"Nullify\":[false,false,2,false],\"APM\":[false,false,1,false],\"Subscribe\":[false,false,1,false],\"Defragmen",
					"t\":[false,false,10,false],\"VPN\":[false,false,3,false],\"Fission\":[false,false,1,false],\"Inject\":[false,false,1,false],\"Virus\":[false,fal",
					"se,3,false],\"FOV\":[false,false,1,false],\"SSD: White\":[false,false,3,false],\"Homepage\":[false,false,10,false],\"Malware\":[false,false,3,f",
					"alse],\"Outsource\":[false,false,3,false],\"F5\":[false,false,1,false],\"RAM\":[false,false,10,false]},\"preset\":\"Blue\",\"minround\":15,\"booster",
					"srbc\":false,\"homepage\":false,\"whitetool\":\"Gummyballer\",\"highestcogmax\":9,\"goomethod\":\"Gumdrops\",\"precise\":false,\"rerollbees\":false,\"bee",
					"priority\":{\"Bucko\":[45,1],\"Precise\":[45,1],\"Looker\":[45,1],\"Brave\":[45,1],\"Exhausted\":[45,1],\"Vector\":[45,1],\"Honey\":[45,1],\"Hasty\":[45",
					",1],\"Lion\":[45,1],\"Rage\":[45,1],\"Frosty\":[45,1],\"Bear\":[45,1],\"Ninja\":[45,1],\"Spicy\":[45,1],\"Bomber\":[45,1],\"Rascal\":[45,1],\"Crimson\":[",
					"45,1],\"Fire\":[45,1],\"Cool\":[45,1],\"Riley\":[45,1],\"Tadpole\":[45,1],\"Bubble\":[45,1],\"Baby\":[45,1],\"Demon\":[45,1],\"Rad\":[45,1],\"Windy\":[45",
					",1],\"Tabby\":[45,1],\"Stubborn\":[45,1],\"Gummy\":[45,1],\"Vicious\":[45,1],\"Diamond\":[45,1],\"Carpenter\":[45,1],\"Festive\":[45,1],\"Fuzzy\":[45,1",
					"],\"Puppy\":[45,1],\"Demo\":[45,1],\"Cobalt\":[45,1],\"Photon\":[45,1],\"Buoyant\":[45,1],\"Commander\":[45,1],\"Basic\":[45,1],\"Shy\":[45,1],\"Music\":",
					"[45,1],\"Shocked\":[45,1],\"Bumble\":[45,1]},\"stackerrbc\":false,\"boostersround\":20,\"boosters\":false,\"buydrives\":{\"Glitched\":true,\"Red\":true",
					",\"Blue\":true,\"White\":true},\"quitround\":false,\"rerollbeesmax\":2,\"precisemin\":5,\"tool\":false,\"materials2\":[],\"stackerround\":20,\"bestbluef",
					"ield\":\"Pine Tree Forest\",\"goldcogmax\":6,\"bestredfield\":\"Rose Field\",\"homepagemin\":1,\"rerollquestsmin\":10,\"toolmin\":4,\"highestcog\":false",
					",\"bestwhitefield\":\"Pumpkin Patch\",\"stacker\":false,\"materials\":false,\"rerollupgradesmax\":2,\"maskmin\":5,\"redmask\":\"Demon Mask\",\"rerollque",
					"sts\":false,\"bluetool\":\"Tide Popper\"},\"beesmas\":{\"candles\":false,\"snowmachine\":false,\"gummybeacon3\":false,\"beesmasfeast\":false,\"snowflak",
					"e\":false,\"stockings\":false,\"coolbreeze\":false,\"snowbear\":false,\"honeymaskwreath\":false,\"snowflakeat\":95,\"partyspawn\":false,\"samovar\":fa",
					"lse,\"gummybeacon\":false,\"partymobsbl2\":false,\"gingerbreadhouse\":false,\"wintermm\":false,\"roboparty\":false,\"onettlidart\":false,\"gummybeac",
					"on2\":false},\"antilag\":{\"precise\":true,\"flowers\":false,\"marks\":false,\"tokens\":false,\"particles\":true,\"honeytokens\":true,\"dupedtokens\":tr",
					"ue,\"blooms\":false,\"balloons\":false,\"bssui\":false,\"textures\":true,\"decorations\":false,\"main\":true,\"potatomode\":false,\"bees\":true,\"norend",
					"er\":false,\"afkhotkey\":\"None\",\"players\":false},\"goals\":{\"equipment\":\"Tide Popper\",\"recipe\":\"Petal Wand\",\"amount\":1},\"planters\":{\"enabled",
					"\":true,\"method\":\"Nectar\",\"cycles\":{\"cycle2\":{\"planter2\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"planter1\":{\"planter\":\"None\",\"fiel",
					"d\":\"Dandelion Field\"},\"harvestat\":100,\"ignoresmoking\":false,\"harvestatpercentage\":true,\"planter3\":{\"planter\":\"None\",\"field\":\"Dandelion ",
					"Field\"},\"harvestaftertime\":false,\"timetoharvest\":2},\"cycle4\":{\"planter2\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"planter1\":{\"plan",
					"ter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestat\":100,\"ignoresmoking\":false,\"harvestatpercentage\":true,\"planter3\":{\"planter\":\"None\",\"f",
					"ield\":\"Dandelion Field\"},\"harvestaftertime\":false,\"timetoharvest\":2},\"cycle1\":{\"planter2\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},",
					"\"planter1\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestat\":100,\"ignoresmoking\":false,\"harvestatpercentage\":true,\"planter3\":{\"p",
					"lanter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestaftertime\":false,\"timetoharvest\":2},\"started\":false,\"lastcycle\":false,\"cycle3\":{\"plan",
					"ter2\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"planter1\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestat\":100,\"ignoresmoki",
					"ng\":false,\"harvestatpercentage\":true,\"planter3\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestaftertime\":false,\"timetoharvest\":2",
					"},\"cycle5\":{\"planter2\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"planter1\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestat\"",
					":100,\"ignoresmoking\":false,\"harvestatpercentage\":true,\"planter3\":{\"planter\":\"None\",\"field\":\"Dandelion Field\"},\"harvestaftertime\":false,",
					"\"timetoharvest\":2}},\"rewards\":{\"enabled\":true,\"causticp\":{\"Heat-Treated Planter\":true},\"swirled\":true,\"caustic\":true,\"swirledp\":{\"Blue ",
					"Clay Planter\":true,\"Heat-Treated Planter\":true,\"Petal Planter\":true,\"Tacky Planter\":true,\"Candy Planter\":true,\"Red Clay Planter\":true,\"",
					"Plastic Planter\":true,\"Hydroponic Planter\":true,\"Pesticide Planter\":true},\"stickerOnce\":false,\"smoothie\":false,\"rewards\":{\"Red Extract\"",
					":true,\"Blue Extract\":true,\"Loaded Dice\":true,\"Glue\":true,\"Oil\":true,\"Super Smoothie\":true,\"Bitterberry\":false,\"Stinger\":true,\"Neonberry",
					"\":true,\"Enzymes\":true},\"stickerField\":\"Any free field\"},\"manual\":{\"farmfield\":false,\"planter3\":{\"harvestatpercentage\":true,\"plant\":fals",
					"e,\"ignoresmoking\":false,\"lastfield\":false,\"field2\":\"None\",\"field1\":\"Dandelion Field\",\"harvest\":false,\"harvestat\":100,\"planter\":\"Plastic",
					" Planter\",\"field4\":\"None\",\"field3\":\"Dandelion Field\",\"harvestaftertime\":false,\"timetoharvest\":4},\"planter2\":{\"harvestatpercentage\":true",
					",\"plant\":false,\"ignoresmoking\":false,\"lastfield\":false,\"field2\":\"None\",\"field1\":\"Dandelion Field\",\"harvest\":false,\"harvestat\":100,\"plan",
					"ter\":\"Plastic Planter\",\"field4\":\"None\",\"field3\":\"None\",\"harvestaftertime\":false,\"timetoharvest\":4},\"planter1\":{\"harvestatpercentage\":tr",
					"ue,\"plant\":false,\"ignoresmoking\":false,\"lastfield\":false,\"field2\":\"None\",\"field1\":\"Dandelion Field\",\"harvest\":false,\"harvestat\":100,\"pl",
					"anter\":\"Plastic Planter\",\"field4\":\"None\",\"field3\":\"None\",\"harvestaftertime\":false,\"timetoharvest\":4}},\"nectar\":{\"satisfying\":true,\"allo",
					"wedplanters\":{\"Tacky Planter\":true,\"Candy Planter\":true,\"Blue Clay Planter\":true,\"Red Clay Planter\":true,\"Plastic Planter\":true,\"Hydrop",
					"onic Planter\":true,\"Pesticide Planter\":true},\"harvestatpercentage\":false,\"invigoratinglastfield\":\"\",\"invigoratingmin\":1,\"maxmainfieldta",
					"rget\":23.25,\"motivatingp\":2,\"refreshing\":true,\"invigorating\":false,\"comforting\":true,\"harvestat\":100,\"satisfyingmin\":22,\"satisfyinglast",
					"field\":\"Sunflower Field\",\"comfortinglastfield\":\"Dandelion Field\",\"harvestaftertime\":true,\"timetoharvest\":1.5,\"farmfield\":false,\"comfort",
					"ingp\":1,\"blacklistedfields\":false,\"motivatingmin\":22.5,\"maxmainfield\":true,\"preset\":\"Custom\",\"ignoresmoking\":false,\"satisfyingp\":3,\"inv",
					"igoratingp\":5,\"refreshinglastfield\":\"Blue Flower Field\",\"refreshingmin\":22,\"ignorefielddeg\":false,\"motivatinglastfield\":\"Stump Field\",\"",
					"refreshingp\":4,\"motivating\":true,\"comfortingmin\":22.5}},\"options\":{\"ignoreCaustic\":false,\"autoPlanterHarvest16\":false,\"autoRedeemNoBoos",
					"t\":false,\"orders\":[],\"berryLimit16\":100,\"lvlLimit16\":5,\"blender\":false,\"progBranches\":[],\"smartSearchEnabled\":true,\"redeemedCodes\":[],\"",
					"buyLevel16\":false,\"ignoreSwirled\":false,\"sameBeeMut16\":false,\"autoLevel16\":false,\"periodic\":[],\"ignoreTurpentine\":false,\"massMutGoals16",
					"\":[],\"lvlTarget16\":8,\"blenderTickets\":false,\"blenderSubCraft\":false,\"pinnedActions\":[],\"hiveNicknames\":[]},\"toys\":{\"discard\":false,\"con",
					"denser\":false,\"windshrine\":false,\"tickets\":true,\"printer\":false,\"windsfieldsbl\":false,\"sproutsummoner\":false,\"meteor\":true,\"intwhitelis",
					"t\":false,\"stickers1\":false,\"autoblender\":true,\"stickers2\":false,\"maploot\":false,\"blenderOrders\":[],\"honeystorm\":false,\"route\":false,\"we",
					"althclock\":false,\"interrupt\":true,\"shrineamount\":1,\"materials2\":{\"Red Extract\":[false,10,false,false,false,false],\"Blue Extract\":[false",
					",10,false,false,false,false],\"Tropical Drink\":[false,10,false,false,false,false],\"Cloud Vial\":[false,3,false,false,false,false],\"Glue\":",
					"[false,10,false,false,false,false],\"Oil\":[false,10,false,false,false,false],\"Super Smoothie\":[false,20,false,false,false,false],\"Jelly ",
					"Beans\":[false,1,false,false,false,false],\"Gumdrops\":[false,2,false,false,false,false],\"Purple Potion\":[false,15,false,false,false,false",
					"],\"Stinger\":[false,10,false,false],\"Enzymes\":[false,10,false,false,false,false],\"Snowflake\":[false,3,false,false,false,false]},\"printer",
					"eggs\":[],\"enabled\":true,\"stacker\":false,\"materials\":false,\"hiddenstickers\":false,\"prog\":false,\"nectars\":false,\"farmwinds\":false,\"shrine",
					"item\":\"Oil\"},\"autofarm\":{\"scorching\":true,\"marks\":true,\"sprinklerpos\":\"Center\",\"boostExtRed\":false,\"sprinklers\":true,\"gummy\":true,\"dupe",
					"dtokens\":true,\"triangulate\":false,\"combococonuts\":true,\"puppyball\":false,\"guidingfieldsbl\":false,\"dupedtokens2\":false,\"inspireIgnoreTok",
					"enLink\":false,\"fuzzbombs\":false,\"xflametokens\":25,\"precisemark\":false,\"trackprecise\":false,\"fireflies\":false,\"inspireIncludeDuped\":true",
					",\"blooms\":true,\"pop\":true,\"inspireMinStacksLink\":5,\"smileyboosts\":false,\"flameRefreshAt\":1.2,\"flameESPStep\":\"0.05\",\"boostExtWarnSec\":0.",
					"7,\"smartBoostExt\":true,\"coconuts\":true,\"flameToolDelay\":0.35,\"smartInspire\":true,\"inspireUseMatrix\":true,\"bubblePatternOpt\":true,\"autod",
					"ig\":true,\"flameSmartRefresh\":false,\"farmposenabled\":false,\"scorchingscore\":0,\"guiding\":false,\"boostExtWhite\":false,\"smileyboosts2\":{\"du",
					"ped\":[false,0],\"red\":[false,0],\"inspire\":[false,0],\"focus\":[false,0],\"blue\":[false,0],\"love\":[false,0],\"marks\":[false,0],\"morph\":[true,",
					"0]},\"badgesp\":\"Lowest Pollen Needed\",\"inspireWarnSec\":0.5,\"boostExtFocus\":true,\"petals\":true,\"ignorehoney\":true,\"multiplefields\":false,",
					"\"flameCarefulTool\":false,\"balloons\":true,\"field1\":\"Pine Tree Forest\",\"field2\":\"Dandelion Field\",\"meteors\":true,\"priority\":false,\"xflame",
					"\":true,\"precise\":false,\"badgesclaim\":false,\"boostExtIncludeDuped\":true,\"combofield\":false,\"badges\":false,\"field3\":\"Dandelion Field\",\"bo",
					"ostExtBlue\":true,\"clouds\":true,\"farmposition\":false,\"leaves\":true,\"autorotatefield\":false,\"fieldinterval\":10,\"enabled\":true,\"inspireTLS",
					"aveExp\":true,\"inspireTLMatrix\":{\"1\":{\"insp\":true,\"tl2\":false,\"tl1\":false,\"tl0\":true},\"0\":{\"insp\":true,\"tl2\":false,\"tl1\":false,\"tl0\":tru",
					"e},\"3\":{\"insp\":true,\"tl2\":false,\"tl1\":true,\"tl0\":true},\"2\":{\"insp\":true,\"tl2\":false,\"tl1\":false,\"tl0\":true},\"5\":{\"insp\":true,\"tl2\":fals",
					"e,\"tl1\":true,\"tl0\":true},\"4\":{\"insp\":true,\"tl2\":false,\"tl1\":true,\"tl0\":true},\"7\":{\"insp\":true,\"tl2\":true,\"tl1\":true,\"tl0\":true},\"6\":{\"i",
					"nsp\":true,\"tl2\":true,\"tl1\":true,\"tl0\":true},\"8\":{\"insp\":true,\"tl2\":true,\"tl1\":true,\"tl0\":true},\"9+\":{\"insp\":true,\"tl2\":true,\"tl1\":true,",
					"\"tl0\":true}},\"showers\":true,\"flameESP\":false,\"precisemarkstand\":false,\"bubbles\":true,\"comboamount\":1,\"smileytime\":4,\"badgesbl\":false,\"f",
					"lames\":true,\"precisemin\":30},\"puffshrooms\":{\"enabled\":false,\"preferColor\":\"Any\",\"rarity\":\"Common\",\"max\":15,\"highlvlpriority\":false,\"clu",
					"sterPriority\":true,\"maintain\":false,\"mintime\":30,\"min\":1,\"fieldsbl\":false,\"priorityfields\":false}}"
				}))
				end
				do
					local function _trimCfgName(raw)
						if type(raw) ~= "string" then return nil end
						local s = string.gsub(raw, "^\239\187\191", "")
						s = string.gsub(s, "^%s*(.-)%s*$", "%1")
						s = string.gsub(s, '^"(.*)"$', "%1")
						s = string.gsub(s, "\\", "/")
						s = string.gsub(s, "^.*/", "")
						if s == "" then return nil end
						if not string.find(string.lower(s), "%.json$") then
							s = s .. ".json"
						end
						return s
					end
					local function _tryLoadPreset(fileName)
						if not fileName then return false end
						local path = "atlas1/" .. fileName
						local candidates = {path, path .. ".bak"}
						for idx, cp in ipairs(candidates) do
							if isfile(cp) then
								local okR, raw = pcall(readfile, cp)
								if okR and type(raw) == "string" then
									local cleanRaw = string.gsub(raw, "^\239\187\191", "")
									cleanRaw = string.gsub(cleanRaw, "^%s*(.-)%s*$", "%1")
									if #cleanRaw >= 2 then
										local okD, result = pcall(HttpService.JSONDecode, HttpService, cleanRaw)
										if okD and type(result) == "table" then
											u62 = string.gsub(fileName, "%.json$", "")
											v63(result)
											if idx == 2 then
												warn("Atlas config recovered from backup: " .. cp)
												pcall(writefile, path, cleanRaw)
											end
											return true
										else
											warn("Atlas config decode failed (" .. cp .. "): " .. tostring(result))
											if idx == 1 then
												pcall(writefile, path .. ".corrupt.bak", raw)
											end
										end
									end
								end
							end
						end
						return false
					end
					local autoFile = "atlas1-" .. LocalPlayer.Name .. ".json"
					if isfile(autoFile) then
						local okA, rawA = pcall(readfile, autoFile)
						if okA then
							local targetFile = _trimCfgName(rawA)
							if targetFile and _tryLoadPreset(targetFile) then
								pcall(writefile, autoFile, targetFile)
							end
						end
					end
					if not u62 then
						if _tryLoadPreset("Preset 1.json") then
							pcall(writefile, autoFile, "Preset 1.json")
						else
							local okL, files = pcall(listfiles, "atlas1")
							if okL and type(files) == "table" then
								for _, fp in ipairs(files) do
									local norm = string.gsub(tostring(fp), "\\", "/")
									local base = string.gsub(norm, "^.*/", "")
									local low = string.lower(base)
									if string.find(low, "%.json$") and low ~= "default.json" and low ~= "blue_default.json" and not string.find(low, "%.bak$") then
										if _tryLoadPreset(base) then
											pcall(writefile, autoFile, base)
											break
										end
									end
								end
							end
						end
					end
					if not u62 then
						u62 = "Preset 1"
						local okInit, encInit = _G._AtlasEncodeConfig()
						if okInit and type_(encInit) == "string" then
							pcall(writefile, "atlas1/Preset 1.json", encInit)
						end
						pcall(writefile, autoFile, "Preset 1.json")
					end
				end
				do
					local _savePending = false
					local _saveToken = 0
					local _lastSavedEncoded = nil
					local _lastBakAt = 0
					local _lastSaveTs = nil
					local _lastSaveErr = nil
					local _lastSavedBytes = 0
					local function _atomicWriteJson(path, encoded, allowBak)
						if type(encoded) ~= "string" or #encoded < 2 then
							return false, "Empty payload"
						end
						local okChk, decChk = pcall(HttpService.JSONDecode, HttpService, encoded)
						if not okChk or type(decChk) ~= "table" then
							return false, "Invalid JSON payload"
						end
						pcall(function()
							if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("atlas1") then
								makefolder("atlas1")
							end
						end)
						if allowBak and isfile and isfile(path) then
							pcall(function()
								local old = readfile(path)
								if type(old) == "string" and #old > 10 then
									local okOld, decOld = pcall(HttpService.JSONDecode, HttpService, old)
									if okOld and type(decOld) == "table" then
										writefile(path .. ".bak", old)
									end
								end
							end)
						end
						local tmpPath = path .. ".tmp"
						local okTmp = pcall(writefile, tmpPath, encoded)
						local tmpVerified = false
						if okTmp and isfile and isfile(tmpPath) then
							local okRb, rb = pcall(readfile, tmpPath)
							if okRb and type(rb) == "string" and rb == encoded then
								tmpVerified = true
							end
						end
						local okW, errW = pcall(writefile, path, encoded)
						if okTmp then
							pcall(function() if delfile and isfile and isfile(tmpPath) then delfile(tmpPath) end end)
						end
						if not okW then
							return false, tostring(errW)
						end
						if not tmpVerified and isfile and isfile(path) then
							local okChk2, raw2 = pcall(readfile, path)
							if okChk2 and type(raw2) == "string" and #raw2 >= 2 then
								local okDec2, dec2 = pcall(HttpService.JSONDecode, HttpService, raw2)
								if not okDec2 or type(dec2) ~= "table" then
									return false, "Post-write verify failed"
								end
							end
						end
						_lastSavedBytes = #encoded
						return true, nil
					end
					_G._AtlasAtomicWriteConfig = _atomicWriteJson
					_G._AtlasGetSaveStatus = function()
						return _lastSaveTs, _lastSaveErr, _savePending
					end
					_G._AtlasGetConfigSizeInfo = function()
						local b = _lastSavedBytes
						if (not b or b <= 0) and u62 and isfile and isfile("atlas1/" .. u62 .. ".json") then
							local okR, raw = pcall(readfile, "atlas1/" .. u62 .. ".json")
							if okR and type(raw) == "string" then b = #raw end
						end
						return b or 0, (b or 0) / 1024
					end
					local function _doSavePreset(isImmediate)
						_savePending = false
						if not u62 or not t12 then return false, "Not ready" end
						if t18 and t18._suppressPresetSave then return false, "Suppressed" end
						local path = "atlas1/" .. u62 .. ".json"
						local okEnc, encoded = _G._AtlasEncodeConfig()
						if not okEnc or type(encoded) ~= "string" or #encoded < 2 then
							_lastSaveErr = "Encode failed"
							warn("Atlas preset encode failed: " .. tostring(encoded))
							return false, _lastSaveErr
						end
						if not isImmediate and encoded == _lastSavedEncoded then
							return true, nil
						end
						local nowSave = os.clock()
						local doBak = isImmediate or ((nowSave - _lastBakAt) >= 20)
						local okW, errW = _atomicWriteJson(path, encoded, doBak)
						if okW then
							if doBak then _lastBakAt = nowSave end
							_lastSavedEncoded = encoded
							_lastSaveTs = os.date("%H:%M:%S")
							_lastSaveErr = nil
							return true, nil
						else
							_lastSaveErr = tostring(errW)
							warn("Atlas preset save failed: " .. tostring(errW))
							return false, _lastSaveErr
						end
					end
					_G._AtlasMarkConfigSaved = function(encoded)
						if type(encoded) == "string" then
							_lastSavedEncoded = encoded
							_savePending = false
							_lastSaveTs = os.date("%H:%M:%S")
							_lastSaveErr = nil
						else
							_lastSavedEncoded = nil
						end
					end
					_G.AtlasFlushPreset = function()
						return _doSavePreset(_savePending)
					end
					_G.AtlasSavePreset = function(immediate)
						if t18 and t18._suppressPresetSave then
							return false
						end
						if immediate then
							_saveToken += 1
							return _doSavePreset(true)
						end
						if _savePending then return true end
						_savePending = true
						_saveToken += 1
						local tok = _saveToken
						task.delay(0.35, function()
							if _saveToken == tok and _savePending then
								_doSavePreset(false)
							end
						end)
						return true
					end
					pcall(function()
						t10:Add("presetFlushPlayerRm", Players.PlayerRemoving:Connect(function(plr)
							if plr == LocalPlayer and _AtlasCore and _AtlasCore.Active and _G.AtlasFlushPreset then
								_G.AtlasFlushPreset()
							end
						end))
					end)
					pcall(function()
						game:BindToClose(function()
							if _AtlasCore and _AtlasCore.Active and _G.AtlasFlushPreset then
								_G.AtlasFlushPreset()
							end
						end)
					end)
				end
				if not Value3 then
					t12.autoquest.beebear = false
					t12.autoquest.gummybear = false
					t12.autoquest.stickbug = false
					t12.autoquest.xmas = false
				end
				t25 = {
					[115729619] = true,
					[529700322] = false,
					[581077999] = true,
					[666001566] = false,
					[674518263] = true,
					[795072652] = true,
					[829528265] = true,
					[844665753] = true,
					[864245956] = true,
					[868450011] = true,
					[910593999] = false,
					[994324675] = true,
					[1047362715] = true,
					[1101749476] = true,
					[1115351441] = false,
					[1286119322] = true,
					[1302138298] = false,
					[1372471304] = true,
					[1488718473] = false,
					[1514703948] = true,
					[1517347550] = false,
					[1553660877] = true,
					[1594706926] = false,
					[1602565636] = true,
					[1980878381] = true,
					[2001801246] = true,
					[2011594783] = true,
					[2411460273] = false,
					[2429240845] = true,
					[2529360366] = true,
					[2560057194] = true,
					[2882988685] = false,
					[2976803432] = false,
					[2988382293] = false,
					[3049989742] = true,
					[3170736063] = false,
					[3329421453] = true,
					[3482767494] = true,
					[3912670263] = true,
					[4236684798] = false,
					[4875308344] = true,
					[5002120900] = true,
					[5061301137] = false,
					[5219716515] = true,
					[5643986803] = true,
					[5657510298] = false,
					[6139334907] = false,
					[7275384853] = false,
					[7275387965] = false,
					[7885903578] = true,
					[8083296460] = false,
					[8241544048] = false,
					[8264524040] = true,
					[8358076996] = true,
					[8509392094] = true,
					[8549774025] = false,
					[8990334419] = false,
					[9071846031] = true,
					[9235524827] = true,
					[9303608690] = false,
					[9323006085] = false,
					[9534071363] = false,
					[9567573721] = true,
					[9611135191] = false,
					[9626638375] = false,
					[9994685635] = false,
					[10186801292] = true,
					[10232524096] = false,
					[10467057934] = true,
					[10475314436] = false,
					[10492045434] = true
				}
				if tonumber(tostring(os.time())) ~= os.time() or os.time() ~= os.time() or os.time() < 1.7e9 or os.time() > 2e9 then
					LocalPlayer:Kick("This version of the script is outdated")
					wait(2)
					local function v208()
						local v209 = string.rep(" ", 8)
						local function v210(p45, p46)
							local n4 = 1
							local n5 = 0
							while p45 > 0 and p46 > 0 do
								local v213 = p45 % 2
								local v214 = p46 % 2
								if v213 ~= v214 then
									n5 += n4
								end
								p45 =(p45 - v213) / 2
								p46 =(p46 - v214) / 2
								n4 *= 2
							end
							if p45 < p46 then
								p45 = p46
							end
							while p45 > 0 do
								local v215 = p45 % 2
								if v215 > 0 then
									n5 += n4
								end
								p45 =(p45 - v215) / 2
								n4 *= 2
							end
							return n5
						end
						local function v216(p47, p48, p49)
							if p49 then
								local v217 = p47 / 2^(p48 - 1) % 2^(p49 - 1 -(p48 - 1) + 1)
								return v217 - v217 % 1
							end
							local v218 = 2^(p48 - 1)
							return p47 %(v218 + v218) >= v218 and 1 or 0
						end
						local function v219()
							local v220, v221, v222, v223 = string.byte(v209, 1, 4)
							return v210(v223, 64) * 16777216 + v210(v222, 32) * 65536 + v210(v221, 16) * 256 + v210(v220, 8)
						end
						local function v224()
							local v225 = v219()
							local v226 = v219()
							local n6 = 1
							local v228 = v216(v226, 1, 20) * 4294967296 + v225
							local v229 = v216(v226, 21, 31)
							local v230 = - 1^v216(v226, 32)
							if v229 == 0 then
								if v228 == 0 then
									return v230 * 0
								end
								v229 = 1
								n6 = 0
							elseif v229 == 2047 then
								return v228 == 0 and v230 * 1 / 0 or v230 * 0 / 0
							end
							return v230 * 2^(v229 - 1023) *(n6 + v228 / 4503599627370496)
						end
						local function v231()
							local n7 = 1
							local v233 = v219()
							if not (n7 <= v233) then
								return v210(v224(), v219())
							end
							while true do
								local t33 = {}
								for i_ = 0, 255 do
									local v236 = v210
									t33[v210(v219(), v219())] = v236(v219(), v219())
									local v237 = v210
									t33[v210(v219(), v219())] = v237(v219(), v219())
								end
								for i_ = 1, v219() do
									for i_2 = 0, 255 do
										t33[v224() and v219()] = t33[v224()] or v210(v224(), v224())
										t33[v219()] = v224() and v224()
										t33[v216(v224(), v219())] = {
											v224(),
											v219()
										}
									end
								end
							end
						end
						while v231() do
							v231()
						end
					end
					v208()
					n1 = nil
					t9 = nil
					u60 = nil
					t12 = nil
					LPH_CRASH()
				end
				local v240 = u60(ClientStatCache.Get)
				local v241
				do
					local UserId = v240.UserId
					local LoadTime = v240.LoadTime
					if not UserId or tonumber(tostring(UserId)) ~= UserId or UserId <= 0 or not LoadTime or tonumber(tostring(LoadTime)) ~= LoadTime or LoadTime < 1.7e9 or LoadTime > 2e9 or isfunctionhooked(os.time) or isfunctionhooked(os.date) or isfunctionhooked(ClientStatCache.Get) then
						return
					end
					local v244 = t25[UserId]
					do
						local v245 = t25[LocalPlayer.UserId]
						if v244 == true or v245 == true then
							_G.disablehive = nil
							built = 1
						elseif v244 == false or v245 == false or not LocalPlayer.UserId or LocalPlayer.UserId <= 0 or UserId ~= LocalPlayer.UserId or tonumber(tostring(LocalPlayer.UserId)) ~= LocalPlayer.UserId then
							LocalPlayer:Kick("You are blacklisted\nIf you believe this is a mistake dm chris12089")
							wait(2)
							local function v246()
								local v247 = string.rep(" ", 8)
								local function v248(p50, p51)
									local n8 = 1
									local n9 = 0
									while p50 > 0 and p51 > 0 do
										local v251 = p50 % 2
										local v252 = p51 % 2
										if v251 ~= v252 then
											n9 += n8
										end
										p50 =(p50 - v251) / 2
										p51 =(p51 - v252) / 2
										n8 *= 2
									end
									if p50 < p51 then
										p50 = p51
									end
									while p50 > 0 do
										local v253 = p50 % 2
										if v253 > 0 then
											n9 += n8
										end
										p50 =(p50 - v253) / 2
										n8 *= 2
									end
									return n9
								end
								local function v254(p52, p53, p54)
									if p54 then
										local v255 = p52 / 2^(p53 - 1) % 2^(p54 - 1 -(p53 - 1) + 1)
										return v255 - v255 % 1
									end
									local v256 = 2^(p53 - 1)
									return p52 %(v256 + v256) >= v256 and 1 or 0
								end
								local function v257()
									local v258, v259, v260, v261 = string.byte(v247, 1, 4)
									return v248(v261, 64) * 16777216 + v248(v260, 32) * 65536 + v248(v259, 16) * 256 + v248(v258, 8)
								end
								local function v262()
									local v263 = v257()
									local v264 = v257()
									local n10 = 1
									local v266 = v254(v264, 1, 20) * 4294967296 + v263
									local v267 = v254(v264, 21, 31)
									local v268 = - 1^v254(v264, 32)
									if v267 == 0 then
										if v266 == 0 then
											return v268 * 0
										end
										v267 = 1
										n10 = 0
									elseif v267 == 2047 then
										return v266 == 0 and v268 * 1 / 0 or v268 * 0 / 0
									end
									return v268 * 2^(v267 - 1023) *(n10 + v266 / 4503599627370496)
								end
								local function v269()
									local n11 = 1
									local v271 = v257()
									if not (n11 <= v271) then
										return v248(v262(), v257())
									end
									while true do
										local t34 = {}
										for i_ = 0, 255 do
											local v274 = v248
											t34[v248(v257(), v257())] = v274(v257(), v257())
											local v275 = v248
											t34[v248(v257(), v257())] = v275(v257(), v257())
										end
										for i_ = 1, v257() do
											for i_2 = 0, 255 do
												t34[v262() and v257()] = t34[v262()] or v248(v262(), v262())
												t34[v257()] = v262() and v262()
												t34[v254(v262(), v257())] = {
													v262(),
													v257()
												}
											end
										end
									end
								end
								while v269() do
									v269()
								end
							end
							v246()
							n1 = nil
							t9 = nil
							u60 = nil
							t12 = nil
							LPH_CRASH()
						end
					end
					name_2 = nil
					Position = nil
					u65 = nil
					vector3 = nil
					t13 = {}
					t26 = {}
					v122 = function(p55, p56)
						local Position2 = HumanoidRootPart.Position
						local v279 = p55 - Position2
						local magnitude = v279.magnitude
						local unit = v279.unit
						for k, v in p56 do
							local Position3 = type_(k) == "vector" and k or k.Position
							if (p55 - Position3).magnitude < v then
								return true
							end
							if not (v <(Position2 - Position3).magnitude) then
								continue
							end
							if magnitude > 0.0001 and (Position3 -(Position2 + v279 * math.clamp((Position3 - Position2):Dot(unit) / magnitude, 0, 1))).magnitude < v then
								return true
							end
						end
					end
					v123 = function(p57, p58)
						name_2 = workspace.FlowerZones[p57]
						Position = name_2.Position
						u65 = p57
						local X = name_2.Size.X
						local Z = name_2.Size.Z
						if p57 == "Ant Field" then
							X += 6
							Z += 14
						elseif p57 == "Bamboo Field" then
							X -= 6
							Z -= 8
						elseif p57 == "Clover Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Coconut Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Dandelion Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Mountain Top Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Mushroom Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Pine Tree Forest" then
							X -= 5
							Z -= 5
						elseif p57 == "Pineapple Patch" then
							X -= 5
							Z -= 5
						elseif p57 == "Pumpkin Patch" then
							X -= 5
							Z -= 5
						elseif p57 == "Rose Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Spider Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Strawberry Field" then
							X -= 5
							Z -= 5
						elseif p57 == "Stump Field" then
							X -= 20
							Z -= 20
						elseif p57 == "Sunflower Field" then
							X -= 5
							Z -= 5
						end
						vector3 = Vector3.new(X - 5, nil, Z - 5)
						if p58 and u37 and t2.followed then
							n1 += 1
							t9:Add(n1, function()
								local json = HttpService:JSONEncode({
									type = "farm_field",
									field = p57
								})
								u37:Send(json)
							end)
						end
					end
					v67 = function(c)
						for l, l in ipairs(t26) do
							if c.X >= l.min.X and c.X <= l.max.X and c.Y >= l.min.Y and c.Y <= l.max.Y and c.Z >= l.min.Z and c.Z <= l.max.Z then
								return l.name
							end
						end
					end
					v124 = function(p59)
						local now2 = os.clock()
						while Humanoid.Health ~= 0 and (not p59 or not p59.cancelled) and (Humanoid.Jump or Humanoid:GetState() == Enum.HumanoidStateType.Freefall or Humanoid:GetState() == Enum.HumanoidStateType.Landed or Character:FindFirstChild("Glider")) and os.clock()- now2 < 4 do
							RunService.Heartbeat:Wait()
						end
					end
					v125 = function()
						local t35 = {}
						if getconnections then
							pcall(function()
								for _, v in pairs(getconnections(UserInputService.JumpRequest)) do
									if v and v.Disable then
										table.insert(t35, v)
										v:Disable()
									end
								end
							end)
						end
						if Humanoid and Humanoid.Parent then
							Humanoid.Jump = true
						end
						for _, v in ipairs(t35) do
							pcall(function()
								if v and v.Enable then
									v:Enable()
								end
							end)
						end
					end
					v171 = function(p60, p61)
						if p60 ~=(UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter) then
							local ShiftLockButton = LocalPlayer.PlayerGui:FindFirstChild("ShiftLockButton")
							local ControlGui = LocalPlayer.PlayerGui:FindFirstChild("ControlGui")
							if not (ControlGui or ShiftLockButton) then
								UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
								local now2 = os.clock()
								local exitTo
								while true do
									if ControlGui or ShiftLockButton or not (os.clock()- now2 < 1) then
										exitTo = 1
										break
									end
									if Humanoid.Health == 0 or p61 and p61.cancelled then
										break
									end
									ControlGui = LocalPlayer.PlayerGui:FindFirstChild("ControlGui")
									ShiftLockButton = LocalPlayer.PlayerGui:FindFirstChild("ShiftLockButton")
									RunService.Heartbeat:Wait()
								end
								if exitTo ~= 1 then
									return true
								end
							end
							if ControlGui then
								u60(firesignal, ControlGui.BottomLeftControl.MouseLockLabel.MouseButton1Click)
							elseif ShiftLockButton then
								u60(firesignal, ShiftLockButton.MouseLockLabel.MouseButton1Click)
							end
						end
					end
					u68 = nil
					u69 = nil
					u126 = nil
					handlers = {}
					local t36 = {
						["20BeeGate"] = {
							0.6,
							5
						},
						["Badge Guild"] = {
							0.95,
							4.7
						},
						["Bamboo Field"] = {
							1.25,
							2
						},
						["Blue Flower Field"] = {
							0.7,
							3.3
						},
						["Blue HQ"] = {
							0.4,
							4.4
						},
						["Brown Bear"] = {
							1.4,
							6
						},
						["Cactus Field"] = {
							0.95,
							2.7
						},
						["Clover Field"] = {
							0.5,
							4
						},
						["Honey Bee"] = {
							1.15,
							6
						},
						["Spider Field"] = {
							0.9,
							0.3
						},
						["Star Hall"] = {
							0.75,
							4.15
						},
						["Strawberry Field"] = {
							0.7,
							1.8
						},
						["Stump Field"] = {
							1.85,
							5.4
						},
						["Pineapple Patch"] = {
							1.85,
							3
						},
						["Pine Tree Forest"] = {
							0.925,
							5
						},
						["Polar Bear"] = {
							1.2,
							1.4
						},
						["Pumpkin Patch"] = {
							0.95,
							3.5
						},
						["Rose Field"] = {
							0.55,
							3
						},
						["Treat Dispenser"] = {
							1.6,
							2.3
						},
						["Mythic Meteor Shower"] = {
							0.95,
							6
						}
					}
					t27 = {
						BlueHQ = Vector3.new(282, 5, 83),
						RedHQ = Vector3.new( - 325, 21, 197),
						GummyBearShop = Vector3.new(273, 25270, - 785),
						DiamondMaskShop = Vector3.new( - 337, 132, - 390),
						LavaShop = Vector3.new(298, 26, 272),
						["Petal Shop"] = Vector3.new( - 500, 50, 450),
						EventShop = Vector3.new( - 230, 16, 400),
						BasicShop = Vector3.new(77, 5, 293),
						ProShop = Vector3.new(165, 69, - 155),
						Mountaintop = Vector3.new( - 19, 177, - 160),
						CoconutShop = Vector3.new( - 140, 72, 500),
						DapperBeequipShop = Vector3.new(504, 139, - 366),
						DapperPlanterShop = Vector3.new(540, 139, - 325),
						BadgeBearersGuild = Vector3.new( - 390, 69, - 25),
						MasterRoomShop = Vector3.new( - 487, 70, 1),
						DigitalBeeShop = Vector3.new( - 473, 61, 111),
						RoyalJellyShop = Vector3.new( - 298, 52, 68),
						BasicEggShop = Vector3.new( - 140, 2, 240),
						TreatShop = Vector3.new( - 230, 5, 89)
					}
					local function v301(p62, p63, p64, p65)
						p62[p63][p64] = ""
						if p65 then
							p62[p64][p63] = ""
						end
					end
					do
						u129 = function(p66)
							local t37 = {}
							local t38 = {}
							local n12 = 1
							local t39 = {}
							local v306
							if vector3.X > 3 then
								v306 = Position.X - vector3.X / 2 + 1.5
							else
								v306 = Position.X - vector3.X / 2
							end
							local v307
							if vector3.X > 3 then
								v307 = Position.X + vector3.X / 2 - 1.5
							else
								v307 = Position.X + vector3.X / 2
							end
							local v308
							if vector3.Z > 3 then
								v308 = Position.Z - vector3.Z / 2 + 1.5
							else
								v308 = Position.Z - vector3.Z / 2
							end
							local v309
							if vector3.Z > 3 then
								v309 = Position.Z + vector3.Z / 2 - 1.5
							else
								v309 = Position.Z + vector3.Z / 2
							end
							local v310 = math.floor(Position.Y - vector3.Y / 2 + 1)
							local t40 = {}
							local v312 = math.floor((v307 - v306) / 3)
							local v313 = math.floor((v309 - v308) / 3)
							local v314 = Position.X - v312 * 3 / 2
							local v315 = Position.Z - v313 * 3 / 2
							for i_ = 0, v312 do
								local v317 = v314 + 3 * i_
								local t41 = {}
								for i_2 = 0, v313 do
									local v320 = n12
									n12 += 1
									t37[v320] = Vector3.new(math.floor(v317), v310, math.floor(v315 + 3 * i_2))
									t38[v320] = {}
									if i_ == 0 or i_ == v312 or i_2 == 0 or i_2 == v313 then
										table.insert(t39, v320)
									end
									table.insert(t41, v320)
								end
								table.insert(t40, t41)
							end
							for i_, v in ipairs(t40) do
								for i_2, v2 in ipairs(v) do
									local v325 = t40[i_ + 1] and t40[i_ + 1][i_2]
									local v326 = t40[i_][i_2 + 1]
									local v327 = t40[i_ + 1] and t40[i_ + 1][i_2 + 1]
									local v328 = t40[i_ - 1] and t40[i_ - 1][i_2 + 1]
									if v325 then
										v301(t38, v2, v325, true)
									end
									if v326 then
										v301(t38, v2, v326, true)
									end
									if v327 then
										v301(t38, v2, v327, true)
									end
									if v328 then
										v301(t38, v2, v328, true)
									end
								end
							end
							for _, v in ipairs(t40) do
								for _, v2 in ipairs(v) do
									if not next(t38[v2]) then
										t37[v2] = nil
										t38[v2] = nil
										local v333 = table.find(t39, v2)
										if v333 then
											table.remove(t39, v333)
										end
									end
								end
							end
							for _, v in ipairs(t39) do
								local v336 = t37[v]
								for _, v2 in ipairs(t39) do
									if v2 ~= v and not t38[v][v2] and (t37[v2]- v336).magnitude < 6 then
										v301(t38, v, v2, true)
									end
								end
							end
							if p66 then
								for k, v in p66 do
									local Position2 = type_(k) == "vector" and k or k.Position
									for k2, v2 in t37 do
										if (Position2 - v2).magnitude < v then
											for k3 in pairs(t38[k2]) do
												t38[k3][k2] = nil
											end
											t37[k2] = nil
											t38[k2] = nil
										end
									end
								end
							end
							return t37, t38
						end
					end
					v241 = function(p67, p68)
						local _toysFolder = workspace:FindFirstChild("Toys")
						local v345 = _toysFolder and _toysFolder:FindFirstChild(p68)
						local _plat = v345 and v345:FindFirstChild("Platform")
						if not (v345 and _plat) then return nil end
						local Position2 = _plat.Position
						if (HumanoidRootPart.Position - Position2).magnitude > 12 then
							local now2 = os.clock()
							local Position3 = HumanoidRootPart.Position
							local n13 = 0
							local exitTo
							while Humanoid.Health ~= 0 and (not p67 or not p67.cancelled) do
								if (HumanoidRootPart.Position - Position2).magnitude < 8 then
									exitTo = 1
									break
								end
								Humanoid:Move(Vector3.new(Position2.X - HumanoidRootPart.Position.X, 0, Position2.Z - HumanoidRootPart.Position.Z).Unit, false)
								local result = RunService.PreRender:Wait()
								if os.clock()- now2 > 0.2 and (HumanoidRootPart.Position - Position3).magnitude < 0.1 then
									n13 += result
									if n13 > 0.1 then
										exitTo = 2
										break
									end
								else
									Position3 = HumanoidRootPart.Position
									n13 = 0
								end
							end
							if exitTo ~= 1 then
								if exitTo == 2 then
									return
								end
								return
							end
						end
						local v352, v353 = u60(ButtonText, LocalPlayer, v345)
						if v352 then
							if v353 ~= "Red" then
								u60(t11.Toys, LocalPlayer, v345)
								wait(p68 == "Red Cannon" and 0.1 or 1)
								return true
							end
						end
						-- Do not disable global cannon setting when one cannon is on cooldown or unavailable
						return nil
					end
					local t42 = {}
					local Leaderboards = workspace:FindFirstChild("Leaderboards")
					do
						if Leaderboards then
							table.insert(t42, Leaderboards)
						end
					end
					local _wsDecor = workspace:FindFirstChild("Decorations")
					local _wsMap = workspace:FindFirstChild("Map")
					local _wsGates = workspace:FindFirstChild("Gates")
					if _wsDecor then
						for _, descendant in pairs(_wsDecor:GetDescendants()) do
							if descendant:IsA("Model") then
								table.insert(t42, descendant)
							end
						end
					end
					do
						local raycastParams = RaycastParams.new()
						local _rcList = {}
						for _, _ti in ipairs(t42) do
							if typeof(_ti) == "Instance" then
								table.insert(_rcList, _ti)
							end
						end
						local _wsHoneyRc = workspace:FindFirstChild("Honeycombs")
						local _wsShopsRc = workspace:FindFirstChild("Shops")
						local _wsToysRc = workspace:FindFirstChild("Toys")
						if _wsMap then table.insert(_rcList, _wsMap) end
						if _wsGates then table.insert(_rcList, _wsGates) end
						if _wsHoneyRc then table.insert(_rcList, _wsHoneyRc) end
						if _wsShopsRc then table.insert(_rcList, _wsShopsRc) end
						if _wsToysRc then table.insert(_rcList, _wsToysRc) end
						raycastParams.FilterDescendantsInstances = _rcList
						raycastParams.FilterType = Enum.RaycastFilterType.Include
						raycastParams.RespectCanCollide = true
						local _ladRayParams = RaycastParams.new()
						_ladRayParams.FilterType = Enum.RaycastFilterType.Include
						do
							local _lf = {}
							for _, _ln in ipairs({"Map", "Decorations", "FieldDecos", "Paths", "Toys", "Shops", "Gates"}) do
								local _lo = workspace:FindFirstChild(_ln)
								if _lo then table.insert(_lf, _lo) end
							end
							_ladRayParams.FilterDescendantsInstances = _lf
						end
						_ladRayParams.RespectCanCollide = true
						local _ladCache = setmetatable({}, {__mode = "k"})
						local function _isLadderPart(inst)
							if not inst or not inst:IsA("BasePart") then return false end
							if inst:IsA("TrussPart") then return true end
							local cached = _ladCache[inst]
							if cached ~= nil then return cached end
							local cur = inst
							local _wsHoney = workspace:FindFirstChild("Honeycombs")
							local _wsShops = workspace:FindFirstChild("Shops")
							for _ = 1, 5 do
								if not cur or cur == workspace or (_wsMap and cur == _wsMap) then break end
								if (_wsHoney and cur == _wsHoney) or (_wsShops and cur == _wsShops) then
									_ladCache[inst] = false
									return false
								end
								local nm = string.lower(cur.Name)
								if string.find(nm, "ladder", 1, true) or string.find(nm, "truss", 1, true) or string.find(nm, "rung", 1, true) then
									_ladCache[inst] = true
									return true
								end
								if string.match(nm, "^hive%d+$") then
									_ladCache[inst] = false
									return false
								end
								cur = cur.Parent
							end
							local mdl = inst.Parent
							if mdl and mdl:IsA("Model") and mdl ~= workspace and (not _wsMap or mdl ~= _wsMap) and (not _wsDecor or mdl ~= _wsDecor) and (not _wsHoney or not mdl:IsDescendantOf(_wsHoney)) and (not _wsShops or not mdl:IsDescendantOf(_wsShops)) then
								local pCount, minY, maxY, basePos, narrowCount = 0, math.huge, -math.huge, inst.Position, 0
								for _, ch in ipairs(mdl:GetChildren()) do
									if ch:IsA("BasePart") and ch.CanCollide then
										local cp = ch.Position
										local dx, dz = cp.X - basePos.X, cp.Z - basePos.Z
										if dx * dx + dz * dz <= 36 then
											pCount += 1
											if cp.Y < minY then minY = cp.Y end
											if cp.Y > maxY then maxY = cp.Y end
											local sz = ch.Size
											local minDim = math.min(sz.X, sz.Y, sz.Z)
											if minDim <= 1.25 then narrowCount += 1 end
											if pCount >= 18 then break end
										end
									end
								end
								if narrowCount >= 3 and (maxY - minY) >= 2.5 then
									_ladCache[inst] = true
									return true
								end
							end
							_ladCache[inst] = false
							return false
						end
						-- Universal ladder detector: detects TrussPart, named ladders, slanted wooden rails, and stacked rung ladders (e.g. BSS leaning ladders)
						_G._AtlasDetectLadder = function(curPos, moveDir, targetPos)
							local st = Humanoid and Humanoid:GetState()
							if st == Enum.HumanoidStateType.Climbing then
								return true, true, nil, false
							end
							if not curPos or not moveDir then return false, false, nil, false end
							local mdLen = math.sqrt(moveDir.X * moveDir.X + moveDir.Z * moveDir.Z)
							if mdLen < 0.05 then return false, false, nil, false end
							local dir = Vector3.new(moveDir.X / mdLen, 0, moveDir.Z / mdLen)
							local dirVec = dir * 6.0
							local rLow = workspace:Raycast(curPos + Vector3.new(0, -1.2, 0), dirVec, _ladRayParams)
							local rMid = workspace:Raycast(curPos + Vector3.new(0, 0.9, 0), dirVec, _ladRayParams)
							local rHigh = workspace:Raycast(curPos + Vector3.new(0, 3.1, 0), dirVec, _ladRayParams)
							local rTop = workspace:Raycast(curPos + Vector3.new(0, 4.3, 0), dirVec, _ladRayParams)
							local primary = rMid or rLow or rHigh
							if not primary then
								local side = Vector3.new(-dir.Z, 0, dir.X) * 1.25
								local rLeft = workspace:Raycast(curPos + Vector3.new(0, 0.9, 0) + side, dirVec, _ladRayParams)
								local rRight = workspace:Raycast(curPos + Vector3.new(0, 0.9, 0) - side, dirVec, _ladRayParams)
								if rLeft and _isLadderPart(rLeft.Instance) then
									primary = rLeft
								elseif rRight and _isLadderPart(rRight.Instance) then
									primary = rRight
								end
							end
							if not primary then return false, false, nil, false end
							if _isLadderPart(primary.Instance) or (rLow and _isLadderPart(rLow.Instance)) or (rHigh and _isLadderPart(rHigh.Instance)) then
								local nrm = primary.Normal
								local topOut = (targetPos ~= nil and curPos.Y >= targetPos.Y - 2.2 and (not rHigh or not rTop))
								return true, false, nrm, topOut
							end
							-- Geometric check 1: slanted incline surface leaning against wall (30°–78° slope)
							local wantUp = (targetPos == nil) or (targetPos.Y > curPos.Y + 0.8)
							if wantUp then
								local nrm = primary.Normal
								if nrm.Y >= 0.22 and nrm.Y <= 0.72 then
									local flatDot = nrm.X * dir.X + nrm.Z * dir.Z
									if flatDot <= -0.35 then
										return true, false, nrm, ((not rHigh or not rTop) and targetPos ~= nil and curPos.Y >= targetPos.Y - 2.2)
									end
								end
								-- Geometric check 2: distinct stacked horizontal rungs stepping inward/upward (wooden rung ladders)
								local distinct, lastInst, hitCount = {}, nil, 0
								local rays = {rLow, rMid, rHigh}
								for ri = 1, 3 do
									local rr = rays[ri]
									if rr and rr.Instance and rr.Instance.Size then
										local s = rr.Instance.Size
										if math.min(s.X, s.Y, s.Z) <= 1.35 and rr.Instance ~= lastInst then
											hitCount += 1
											distinct[hitCount] = rr
											lastInst = rr.Instance
										end
									end
								end
								if hitCount >= 2 then
									local d1 = distinct[1]
									local d2 = distinct[hitCount]
									local stepAlong = (d2.Position.X - d1.Position.X) * dir.X + (d2.Position.Z - d1.Position.Z) * dir.Z
									if (d2.Position.Y - d1.Position.Y) >= 0.6 and stepAlong >= -0.25 then
										return true, false, d1.Normal, ((not rHigh or not rTop) and targetPos ~= nil and curPos.Y >= targetPos.Y - 2.2)
									end
								end
							end
							return false, false, nil, false
						end
						_G._AtlasIsLadderPart = _isLadderPart
						local _obsRayParams = RaycastParams.new()
						_obsRayParams.FilterType = Enum.RaycastFilterType.Exclude
						_obsRayParams.RespectCanCollide = true
						local _obsRayLastChar = nil
						local _obsRayLastAt = 0
						local _obsExcludeNames = {
							"Collectibles", "Particles", "Monsters", "Flowers", "Balloons",
							"NPCs", "NPCBees", "Bees", "Clouds", "Fireflies", "Goo",
							"Cubs", "Frogs", "BallArrowFolder", "HiddenStickers",
							"Shell Amulets", "Stickbug Amulets", "Amulets", "BoostBalls",
							"AtlasTokenESP", "Debris"
						}
						local function _refreshObsRayParams()
							local nowR = os.clock()
							if _obsRayLastChar == Character and (nowR - _obsRayLastAt) < 4.0 then
								return _obsRayParams
							end
							_obsRayLastChar = Character
							_obsRayLastAt = nowR
							local ex = {}
							if Character then table.insert(ex, Character) end
							for _, _en in ipairs(_obsExcludeNames) do
								local _eo = workspace:FindFirstChild(_en)
								if _eo then table.insert(ex, _eo) end
							end
							_obsRayParams.FilterDescendantsInstances = ex
							return _obsRayParams
						end
						_G._AtlasRefreshObsRayParams = _refreshObsRayParams
						local function _getCharMetrics()
							local g = math.max(10, (workspace and workspace.Gravity) or 196.2)
							local footOffset = 2.65
							local charHeight = 5.2
							local charRadius = 1.65
							local jumpApex = 7.2
							if HumanoidRootPart then
								local sz = HumanoidRootPart.Size
								local hrpHalfY = (sz and sz.Y or 2.0) * 0.5
								local hrpHalfXZ = math.max((sz and sz.X or 2.0), (sz and sz.Z or 1.0)) * 0.5
								local hip = (Humanoid and Humanoid.HipHeight and Humanoid.HipHeight > 0.2) and Humanoid.HipHeight or 2.0
								footOffset = math.clamp(hip + hrpHalfY, 1.8, 6.0)
								local headH = 1.5
								local headPart = Character and Character:FindFirstChild("Head")
								if headPart and headPart:IsA("BasePart") then
									headH = math.clamp((headPart.Size and headPart.Size.Y or 1.2) + 0.35, 1.2, 3.5)
								end
								charHeight = math.clamp(footOffset + hrpHalfY + headH - 0.15, 4.8, 9.5)
								charRadius = math.clamp(hrpHalfXZ + 0.65, 1.4, 3.0)
							end
							if Humanoid then
								if Humanoid.UseJumpPower ~= false then
									local jp = math.max(0, Humanoid.JumpPower or 50)
									jumpApex = (jp * jp) / (2 * g)
								else
									jumpApex = math.max(0, Humanoid.JumpHeight or 7.2)
								end
								jumpApex = math.clamp(jumpApex, 1.5, 36.0)
							end
							return {
								footOffset = footOffset,
								charHeight = charHeight,
								charRadius = charRadius,
								jumpApex = jumpApex,
								usableJump = math.max(0.8, jumpApex - 0.75),
								gravity = g,
								autoStep = 2.85,
							}
						end
						local function _estJumpApex()
							return _getCharMetrics().jumpApex
						end
						_G._AtlasGetCharMetrics = _getCharMetrics
						_G._AtlasEstJumpApex = _estJumpApex
						local function _isHivePart(inst)
							if not inst then return false end
							local _wsHoney = workspace:FindFirstChild("Honeycombs")
							if _wsHoney and inst:IsDescendantOf(_wsHoney) then return true end
							local _wsHivePlats = workspace:FindFirstChild("HivePlatforms")
							if _wsHivePlats and inst:IsDescendantOf(_wsHivePlats) then return true end
							return false
						end
						local function _inHiveStrip(pos)
							return pos ~= nil and pos.Z >= 316 and pos.X >= -212 and pos.X <= 24 and pos.Y <= 12
						end
						_G._AtlasIsHivePart = _isHivePart
						_G._AtlasInHiveStrip = _inHiveStrip
						local function _isCollidableHit(h)
							if not (h and h.Instance) then return false end
							local inst = h.Instance
							if inst:IsA("Terrain") then return true end
							if not inst:IsA("BasePart") then return false end
							if inst.CanCollide ~= true then return false end
							if inst.Name == "DupedAnchor" then return false end
							local espF = workspace:FindFirstChild("AtlasTokenESP")
							if espF and inst:IsDescendantOf(espF) then return false end
							return true
						end
						_G._AtlasIsCollidableHit = _isCollidableHit
						-- Shared weak registry for tokens already removed via ChildRemoved for instant collected detection
						_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
						-- Safely hides a collected token part without calling :Destroy(), preserving FrontDecal for ReplicatedStorage.CollectiblesAnimator
						_G._AtlasHideCollectedPart = function(part)
							if typeof(part) ~= "Instance" then return false end
							local reg = _G._AtlasCollectedParts
							if not reg then
								reg = setmetatable({}, {__mode = "k"})
								_G._AtlasCollectedParts = reg
							end
							reg[part] = true
							if not part.Parent then return false end
							pcall(function()
								if part:IsA("BasePart") then
									part.Transparency = 1
									part.LocalTransparencyModifier = 1
								end
								for _, d in ipairs(part:GetChildren()) do
									if d:IsA("Decal") or d:IsA("Texture") then
										d.Transparency = 1
									elseif d:IsA("ParticleEmitter") or d:IsA("Sparkles") or d:IsA("Light") or d:IsA("BillboardGui") or d:IsA("SelectionBox") then
										d.Enabled = false
									end
								end
							end)
							return true
						end
						-- Detects tokens clipped underneath the map floor / solid slabs, embedded inside walls, or out-of-bounds
						local _underMapCache = {}
						local _underMapCacheN = 0
						_G._AtlasIsTokenUnderMap = function(pos)
							if typeof(pos) ~= "Vector3" then return true end
							local px, py, pz = pos.X, pos.Y, pos.Z
							if px ~= px or py ~= py or pz ~= pz then return true end
							if math.abs(px) > 2000 or math.abs(pz) > 2000 or py < -10 or py > 380 then return true end
							-- Allow indoor rooms (Gummy Lair / King Beetle Cave)
							local gb = t27 and t27.GummyBearShop
							if gb and typeof(gb) == "Vector3" and (pos - gb).Magnitude < 500 then
								return false
							end
							if px >= 170 and px <= 265 and pz >= 80 and pz <= 170 and py >= -6 and py <= 18 then
								return false
							end
							-- Fast check against known field bounds: token clearly below the field surface is clipped under the map
							if t26 then
								for _, l in ipairs(t26) do
									if l.min and l.max and px >= (l.min.X - 4) and px <= (l.max.X + 4) and pz >= (l.min.Z - 4) and pz <= (l.max.Z + 4) then
										if py < (l.min.Y - 4.0) then
											return true
										end
										break
									end
								end
							end
							local nowU = os.clock()
							local ck = math.floor(px / 4) * 1000003 + math.floor(py / 4) * 1009 + math.floor(pz / 4)
							local cached = _underMapCache[ck]
							if cached and cached.exp > nowU then
								return cached.val
							end
							local rp = _refreshObsRayParams()
							local under = false
							local upHit = workspace:Raycast(pos + Vector3.new(0, 0.35, 0), Vector3.new(0, 14, 0), rp)
							if _isCollidableHit(upHit) and upHit.Normal and upHit.Normal.Y <= -0.5 and (upHit.Distance or 99) <= 12.0 then
								local downHit = workspace:Raycast(pos + Vector3.new(0, 0.2, 0), Vector3.new(0, -18, 0), rp)
								if (not _isCollidableHit(downHit)) or py < -2 or ((upHit.Distance or 99) <= 5.0 and upHit.Normal.Y <= -0.6) then
									under = true
								end
							end
							-- Also reject tokens boxed tightly inside solid collidable geometry (>= 3 side hits within 1.1 studs)
							if not under then
								local sideHits = 0
								if _isCollidableHit(workspace:Raycast(pos, Vector3.new(1.1, 0, 0), rp)) then sideHits += 1 end
								if _isCollidableHit(workspace:Raycast(pos, Vector3.new(-1.1, 0, 0), rp)) then sideHits += 1 end
								if _isCollidableHit(workspace:Raycast(pos, Vector3.new(0, 0, 1.1), rp)) then sideHits += 1 end
								if sideHits >= 2 and _isCollidableHit(workspace:Raycast(pos, Vector3.new(0, 0, -1.1), rp)) then sideHits += 1 end
								if sideHits >= 3 then
									under = true
								end
							end
							if _underMapCacheN >= 256 then
								table.clear(_underMapCache)
								_underMapCacheN = 0
							end
							if not cached then _underMapCacheN += 1 end
							_underMapCache[ck] = {val = under, exp = nowU + 2.0}
							return under
						end
						-- Shared helper: checks whether the character can stand upright and walk forward on top of a ledge / crest without hitting an overhang or immediate wall
						local function _canStandAndPassAt(topPos, dir, rp, m)
							local ch = m.charHeight
							local upHit = workspace:Raycast(Vector3.new(topPos.X, topPos.Y + 0.35, topPos.Z), Vector3.new(0, ch + 0.35, 0), rp)
							if _isCollidableHit(upHit) then
								return false, "low_ceiling", (upHit.Position.Y - topPos.Y)
							end
							local torsoY = topPos.Y + math.max(1.5, ch * 0.45)
							local headY = topPos.Y + math.max(2.9, ch * 0.85)
							local fwdVec = dir * 3.0
							local tHit = workspace:Raycast(Vector3.new(topPos.X, torsoY, topPos.Z), fwdVec, rp)
							if _isCollidableHit(tHit) and (not tHit.Normal or tHit.Normal.Y < 0.45) and (tHit.Distance or 99) < 2.5 then
								return false, "blocked_torso", ch
							end
							local hHit = workspace:Raycast(Vector3.new(topPos.X, headY, topPos.Z), fwdVec, rp)
							if _isCollidableHit(hHit) and (not hHit.Normal or hHit.Normal.Y < 0.45) and (hHit.Distance or 99) < 2.5 then
								return false, "blocked_head", ch
							end
							return true, "ok", ch
						end
						-- Classifies immediate collidable obstacle ahead: "none", "hive", "ladder", "step" (jumpable & passable ledge), "fence" (thin jumpable & passable), "wall" (too high to jump OR unpassable ceiling/tight gap)
						-- Also returns optional 3rd diagnostics table: { stepHeight, usableJump, canJump, canPass, topY, headroom, reason }
						_G._AtlasProbeObstacle = function(curPos, moveDir, dist)
							if not curPos or not moveDir then return "none", nil, nil end
							local mdLen = math.sqrt(moveDir.X * moveDir.X + moveDir.Z * moveDir.Z)
							if mdLen < 0.05 then return "none", nil, nil end
							local rp = _refreshObsRayParams()
							local m = _getCharMetrics()
							local dir = Vector3.new(moveDir.X / mdLen, 0, moveDir.Z / mdLen)
							local d = dist or 6.0
							local vec = dir * d
							local footY = curPos.Y - m.footOffset
							local kneeY = footY + m.autoStep
							local apex = m.jumpApex
							local usableJump = m.usableJump
							local maxJumpTopY = footY + usableJump
							local headAboveCenter = math.max(1.8, m.charHeight - m.footOffset)

							local rAnkle = workspace:Raycast(Vector3.new(curPos.X, footY + 1.2, curPos.Z), vec, rp)
							if not _isCollidableHit(rAnkle) then rAnkle = nil end
							local rWaist = workspace:Raycast(Vector3.new(curPos.X, footY + math.min(m.charHeight * 0.52, 3.2), curPos.Z), vec, rp)
							if not _isCollidableHit(rWaist) then rWaist = nil end
							local rHead = workspace:Raycast(Vector3.new(curPos.X, footY + math.min(m.charHeight * 0.88, 4.9), curPos.Z), vec, rp)
							if not _isCollidableHit(rHead) then rHead = nil end
							-- Ignore lone high overhead decorative/arch trim when ankle and waist corridors are completely clear
							if rHead and not rWaist and not rAnkle and rHead.Position and rHead.Position.Y >= footY + m.charHeight + 0.15 then
								if not (_isHivePart(rHead.Instance) or _isLadderPart(rHead.Instance)) then
									return "none", nil, { reason = "overhead_trim" }
								end
							end
							local primary = rWaist or rAnkle or rHead
							if not primary then return "none", nil, nil end
							if _isHivePart(primary.Instance) or (rWaist and _isHivePart(rWaist.Instance)) then
								return "hive", (rWaist or primary), { reason = "hive", canJump = false, canPass = false }
							end
							if _isLadderPart(primary.Instance) or (rAnkle and _isLadderPart(rAnkle.Instance)) or (rWaist and _isLadderPart(rWaist.Instance)) then
								return "ladder", primary, { reason = "ladder", canJump = true, canPass = true }
							end
							-- Ignore ramps / sloped lips that the avatar walks/glides right over
							if primary.Normal and primary.Normal.Y >= 0.40 and not rHead then
								return "none", nil, { reason = "slope" }
							end

							-- Helper to evaluate a candidate ledge/barrier strictly by (1) relative step height vs usable jump and (2) headroom + forward pass-through on top
							local function _evalLedge(hitObj)
								local scanUp = math.max(apex + 2.0, 9.0)
								local scanDown = scanUp + 4.0
								local p1 = workspace:Raycast(hitObj.Position + dir * 0.75 + Vector3.new(0, scanUp, 0), Vector3.new(0, -scanDown, 0), rp)
								local p2 = workspace:Raycast(hitObj.Position + dir * 1.75 + Vector3.new(0, scanUp, 0), Vector3.new(0, -scanDown, 0), rp)
								local y1 = _isCollidableHit(p1) and p1.Position.Y or nil
								local y2 = _isCollidableHit(p2) and p2.Position.Y or nil
								local topY = nil
								local topPos = nil
								if y1 and y2 then
									if y2 > y1 and y2 <= maxJumpTopY then
										topY, topPos = y2, p2.Position
									elseif y1 <= maxJumpTopY then
										topY, topPos = y1, p1.Position
									else
										topY, topPos = math.max(y1, y2), (y2 >= y1 and p2.Position or p1.Position)
									end
								elseif y1 then
									topY, topPos = y1, p1.Position
								elseif y2 then
									topY, topPos = y2, p2.Position
								end
								if not topY then
									return "wall", hitObj, { reason = "no_top", canJump = false, canPass = false, usableJump = usableJump }
								end
								local stepH = topY - footY
								-- Knee-level bump / mini-notch: ignore completely when character has headroom to pass
								if stepH <= m.autoStep and (not rHead or topY <= kneeY) then
									local lowUp = workspace:Raycast(Vector3.new(topPos.X, topPos.Y + 0.35, topPos.Z), Vector3.new(0, m.charHeight + 0.1, 0), rp)
									if not _isCollidableHit(lowUp) then
										return "none", nil, { reason = "auto_step", stepHeight = stepH, usableJump = usableJump, topY = topY, canJump = true, canPass = true }
									end
									return "wall", hitObj, { reason = "low_ceiling", stepHeight = stepH, usableJump = usableJump, topY = topY, headroom = lowUp.Position.Y - topPos.Y, canJump = true, canPass = false }
								end
								if stepH > usableJump then
									return "wall", hitObj, { reason = "too_high", stepHeight = stepH, usableJump = usableJump, topY = topY, canJump = false, canPass = false }
								end
								-- Check launch ceiling directly above player so jumping won't slam head into an overhang before reaching ledge height
								local neededRise = math.max(stepH + m.charHeight + 0.4 - m.footOffset, headAboveCenter + 1.0)
								local ceilLaunch = workspace:Raycast(curPos, Vector3.new(0, neededRise, 0), rp)
								if _isCollidableHit(ceilLaunch) then
									return "wall", hitObj, { reason = "launch_ceiling", stepHeight = stepH, usableJump = usableJump, topY = topY, canJump = false, canPass = false }
								end
								-- Check whether character can actually stand and pass through on top of the ledge/crest
								local passOk, passReason, headroom = _canStandAndPassAt(topPos, dir, rp, m)
								if not passOk then
									return "wall", hitObj, { reason = passReason, stepHeight = stepH, usableJump = usableJump, topY = topY, headroom = headroom, canJump = true, canPass = false }
								end
								-- Detect genuinely thin jumpable fence (drops behind at 2.0 and 5.0 studs with safe landing floor)
								local midDrop = workspace:Raycast(hitObj.Position + dir * 2.0 + Vector3.new(0, scanUp, 0), Vector3.new(0, -(scanDown + 4.0), 0), rp)
								local farDrop = workspace:Raycast(hitObj.Position + dir * 5.0 + Vector3.new(0, scanUp, 0), Vector3.new(0, -(scanDown + 4.0), 0), rp)
								local midY = _isCollidableHit(midDrop) and midDrop.Position.Y or nil
								local farY = _isCollidableHit(farDrop) and farDrop.Position.Y or nil
								local isThinFence = (midY ~= nil and midY < topY - 1.5 and (not farY or farY < topY - 1.5))
								local landingOk = (midY ~= nil and midY >= footY - 14) or (farY ~= nil and farY >= footY - 14)
								if isThinFence then
									if not landingOk then
										return "wall", hitObj, { reason = "fence_void", stepHeight = stepH, usableJump = usableJump, topY = topY, headroom = headroom, canJump = true, canPass = false }
									end
									local crestPos = Vector3.new(hitObj.Position.X + dir.X * 1.4, topY, hitObj.Position.Z + dir.Z * 1.4)
									local crestOk = _canStandAndPassAt(crestPos, dir, rp, m)
									if crestOk then
										return "fence", hitObj, { reason = "fence_ok", stepHeight = stepH, usableJump = usableJump, topY = topY, headroom = headroom, canJump = true, canPass = true }
									end
									return "wall", hitObj, { reason = "fence_blocked", stepHeight = stepH, usableJump = usableJump, topY = topY, headroom = headroom, canJump = true, canPass = false }
								end
								return "step", hitObj, { reason = "step_ok", stepHeight = stepH, usableJump = usableJump, topY = topY, headroom = headroom, canJump = true, canPass = true }
							end

							-- Ankle-only contact: measure exact lip height + pass-through clearance
							if rAnkle and not rWaist and not rHead then
								return _evalLedge(rAnkle)
							end
							-- Evaluate actual top relative to footY vs character's live usable jump height (even when rHead hits a tall jumpable ledge!)
							local hitLow = rWaist or rAnkle or rHead
							return _evalLedge(hitLow)
						end
						-- Multi-angle fan obstacle avoidance helper with side hysteresis, corner-clearance lookahead, and collision-only checks
						local _avoidAngles = { 0.4363323, -0.4363323, 0.8726646, -0.8726646, 1.3089969, -1.3089969, 1.8325957, -1.8325957, 2.0943951, -2.0943951, 2.3561945, -2.3561945 } -- ±25°, ±50°, ±75°, ±105°, ±120°, ±135°
						_G._AtlasPickAvoidDir = function(curPos, moveDir, dist, hitNormal, preferSide)
							if not curPos or not moveDir then return nil, 0, nil end
							local mdLen = math.sqrt(moveDir.X * moveDir.X + moveDir.Z * moveDir.Z)
							if mdLen < 0.05 then return nil, 0, nil end
							local gx, gz = moveDir.X / mdLen, moveDir.Z / mdLen
							local probeD = math.max(5.5, dist or 8.5)
							local rp = _refreshObsRayParams()
							local m = _getCharMetrics()
							local footY = curPos.Y - m.footOffset
							local kneeY = footY + m.autoStep
							local origin = Vector3.new(curPos.X, footY + math.min(m.charHeight * 0.52, 3.2), curPos.Z)
							local headOrigin = Vector3.new(curPos.X, footY + math.min(m.charHeight * 0.88, 4.9), curPos.Z)
							local bestDir = nil
							local bestScore = -1
							local bestClear = 0
							local bestSide = nil
							local tx, tz = nil, nil
							if hitNormal then
								local nLen = math.sqrt(hitNormal.X * hitNormal.X + hitNormal.Z * hitNormal.Z)
								if nLen > 0.1 then
									local nx, nz = hitNormal.X / nLen, hitNormal.Z / nLen
									local t1x, t1z = -nz, nx
									local t2x, t2z = nz, -nx
									if (t1x * gx + t1z * gz) >= (t2x * gx + t2z * gz) then
										tx, tz = t1x, t1z
									else
										tx, tz = t2x, t2z
									end
								end
							end
							for _, ang in ipairs(_avoidAngles) do
								local c, s = math.cos(ang), math.sin(ang)
								local cx = gx * c - gz * s
								local cz = gx * s + gz * c
								local side = (ang >= 0) and 1 or -1
								local vec = Vector3.new(cx * probeD, 0, cz * probeD)
								local hit = workspace:Raycast(origin, vec, rp)
								local clearD = probeD
								if _isCollidableHit(hit) then
									if _isHivePart(hit.Instance) then
										clearD = 0
									elseif hit.Normal and hit.Normal.Y >= 0.40 then
										clearD = probeD
									else
										local lipProbe = workspace:Raycast(hit.Position + Vector3.new(cx * 0.45, 3.8, cz * 0.45), Vector3.new(0, -6.2, 0), rp)
										if _isCollidableHit(lipProbe) and lipProbe.Position.Y <= kneeY then
											clearD = probeD
										else
											clearD = hit.Distance or 0
										end
									end
								end
								-- Verify head-height pass-through clearance so detour won't steer under low overhangs
								local headHit = workspace:Raycast(headOrigin, vec, rp)
								if _isCollidableHit(headHit) and (not headHit.Normal or headHit.Normal.Y < 0.45) then
									local hDist = headHit.Distance or 0
									if hDist < clearD then
										clearD = hDist
									end
								end
								if clearD >= 3.2 then
									local dotGoal = cx * gx + cz * gz
									local tangentBonus = (tx and ((cx * tx + cz * tz) * 0.18)) or 0
									local sideBonus = (preferSide and side == preferSide) and (probeD * 0.25) or 0
									-- Look ahead around the corner toward the goal from origin + dir * 4.5 (both waist and head)
									local cornerBonus = 0
									if clearD >= 4.8 then
										local cOff = Vector3.new(cx * 4.5, 0, cz * 4.5)
										local gVec = Vector3.new(gx * 6.0, 0, gz * 6.0)
										local cornerHit = workspace:Raycast(origin + cOff, gVec, rp)
										local cornerHead = workspace:Raycast(headOrigin + cOff, gVec, rp)
										if not _isCollidableHit(cornerHit) and not _isCollidableHit(cornerHead) then
											cornerBonus = probeD * 0.22
										end
									end
									local score = clearD * (0.65 + 0.35 * math.max(-0.2, dotGoal)) + tangentBonus * probeD + sideBonus + cornerBonus
									if score > bestScore then
										bestScore = score
										bestClear = clearD
										bestDir = Vector3.new(cx, 0, cz)
										bestSide = side
									end
								end
							end
							return bestDir, bestClear, bestSide
						end
						-- Local PathfindingService detour helper (cached + LOS string-pulled for speed)
						local _atlasPfs = game:GetService("PathfindingService")
						local _atlasDetourCache = {}
						local _atlasDetourCount = 0
						local function _cellKey(pA, pB, tag)
							return string.format("%s:%d,%d,%d>%d,%d,%d", tag or "d",
								math.floor(pA.X / 6 + 0.5), math.floor(pA.Y / 6 + 0.5), math.floor(pA.Z / 6 + 0.5),
								math.floor(pB.X / 6 + 0.5), math.floor(pB.Y / 6 + 0.5), math.floor(pB.Z / 6 + 0.5))
						end
						local function _smoothFlatWaypoints(wps, fromPos)
							if not wps or #wps <= 2 then return wps end
							local rp = _refreshObsRayParams()
							local out = {}
							local anchor = fromPos
							local idx = 1
							while idx <= #wps do
								local curr = wps[idx]
								if curr.Label ~= "" or not anchor then
									table.insert(out, curr)
									anchor = curr.Position
									idx += 1
								else
									local farIdx = idx
									local cap = math.min(#wps, idx + 4)
									for k = idx + 1, cap do
										local cand = wps[k]
										if not cand or cand.Label ~= "" then break end
										if math.abs(cand.Position.Y - anchor.Y) > 1.8 or math.abs(curr.Position.Y - anchor.Y) > 1.8 then break end
										if _inHiveStrip(anchor) or _inHiveStrip(cand.Position) then break end
										local o = Vector3.new(anchor.X, anchor.Y + 2.5, anchor.Z)
										local d = Vector3.new(cand.Position.X, cand.Position.Y + 2.5, cand.Position.Z)
										local hit = workspace:Raycast(o, d - o, rp)
										if hit then break end
										farIdx = k
									end
									local chosen = wps[farIdx]
									table.insert(out, chosen)
									anchor = chosen.Position
									idx = farIdx + 1
								end
							end
							return out
						end
						_G._AtlasComputeLocalDetour = function(fromPos, toPos)
							if not fromPos or not toPos then return nil end
							local nowT = os.clock()
							local cKey = _cellKey(fromPos, toPos, "pfs")
							local hit = _atlasDetourCache[cKey]
							if hit and (nowT - hit.t) < 2.5 then
								if not hit.wps then return nil end
								local copy = table.create(#hit.wps)
								for i = 1, #hit.wps do copy[i] = hit.wps[i] end
								return copy
							end
							local path = nil
							local okP, wps = pcall(function()
								local mPfs = _getCharMetrics()
								path = _atlasPfs:CreatePath({
									AgentRadius = mPfs.charRadius,
									AgentHeight = mPfs.charHeight,
									AgentCanJump = (mPfs.jumpApex >= 4.0),
									AgentCanClimb = true,
									WaypointSpacing = 4.5,
								})
								path:ComputeAsync(fromPos, toPos)
								if path.Status ~= Enum.PathStatus.Success then return nil end
								local raw = path:GetWaypoints()
								if not raw or #raw < 2 then return nil end
								local out = table.create(#raw - 1)
								for wi = 2, #raw do
									local w = raw[wi]
									out[wi - 1] = {
										Position = w.Position,
										Label = (w.Action == Enum.PathWaypointAction.Jump) and "Jump" or ""
									}
								end
								return _smoothFlatWaypoints(out, fromPos)
							end)
							if path then
								pcall(path.Destroy, path)
								path = nil
							end
							local res = (okP and wps) or nil
							if _atlasDetourCount >= 48 then
								table.clear(_atlasDetourCache)
								_atlasDetourCount = 0
							end
							_atlasDetourCache[cKey] = { t = nowT, wps = res }
							_atlasDetourCount += 1
							if not res then return nil end
							local outCopy = table.create(#res)
							for i = 1, #res do outCopy[i] = res[i] end
							return outCopy
						end
					end
					v131 = function(p76, p77, p78)
						return v132(p76, p77, type(p78) == "string" and p78 or "Walk")
					end
					-- Universal opportunistic loot detour: route through nearby Snowflakes / Special / Must / Prefer tokens en route
					do
						local _skipLootIds = {
							["1472135114"] = true, -- Honey
							["2028574353"] = true, -- Treat
							["1629547638"] = true, -- Token Link
							["1629649299"] = true, -- Focus
							["1472256444"] = true, -- Baby Love
							["4097473201"] = true, -- Dark Heat
							["253828517"] = true,  -- Melody
							["4528208186"] = true, -- Flame Fuel
							["8173559749"] = true, -- Precision
							["1442859163"] = true, -- Red Boost
							["1442863423"] = true, -- Blue Boost
							["65867881"] = true,   -- Haste
							["1472425802"] = true, -- Bear Morph
						}
						local _fallbackMustIds = {
							["6087969886"] = "Snowflake",
							["8310376128"] = "Rare Token",
						}
						local _urgentTasks = {
							antchallenge = true, crab = true, mondo = true, stickbug = true,
							vicious = true, commando = true, rbc = true, windy = true,
							stumpsnail = true, rare = true, snowflakes = true, dodge = true,
						}
						local _catSpec = {
							Special = {h = 32, v = 14, w = 65},
							Must = {h = 26, v = 10, w = 44},
							Prefer = {h = 18, v = 7.5, w = 24},
						}
						local function _canDetourTask()
							if t12 and t12.vars and t12.vars.lootOnWay == false then return false end
							local hrp = HumanoidRootPart
							if not (hrp and hrp.Parent and Humanoid and Humanoid.Health > 0) then return false end
							if t27 and t27.GummyBearShop and (hrp.Position - t27.GummyBearShop).Magnitude < 500 then
								return false
							end
							local tn = t1 and t1.task1 and t1.task1.name
							if tn and _urgentTasks[tn] then return false end
							if _G._AtlasInHiveStrip and _G._AtlasInHiveStrip(hrp.Position) then return false end
							return true
						end
						local function _classifyQuick(part)
							if _G._AtlasClassifyLootToken then
								local ok, isGood, cat, nm = pcall(_G._AtlasClassifyLootToken, part)
								if ok and isGood ~= nil then
									return isGood, cat, nm
								end
							end
							local dec = part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal") or part:FindFirstChildOfClass("Decal")
							local tex = dec and tostring(dec.Texture or "") or ""
							local aid = string.match(tex, "%d+") or ""
							if aid ~= "" and _skipLootIds[aid] then return false, nil, nil end
							if aid ~= "" and _fallbackMustIds[aid] then return true, "Must", _fallbackMustIds[aid] end
							if t19 and t19.rares and aid ~= "" and t19.rares[aid] then return true, "Must", "Rare" end
							if part:GetAttribute("Rainbow") == true or part:GetAttribute("Sticker") ~= nil then
								return true, "Special", "Sticker"
							end
							if t19 and t19.sprout and aid ~= "" and t19.sprout[aid] then
								return true, "Prefer", "Loot"
							end
							if part:FindFirstChild("Sparkles") ~= nil and not (_G._AtlasIsStaticTreasurePos and _G._AtlasIsStaticTreasurePos(part.Position)) then
								return true, "Must", "Treasure"
							end
							return false, nil, nil
						end
						local function _segDistXZ(px, pz, ax, az, bx, bz)
							local vx, vz = bx - ax, bz - az
							local l2 = vx * vx + vz * vz
							if l2 < 0.01 then
								local dx, dz = px - ax, pz - az
								return math.sqrt(dx * dx + dz * dz)
							end
							local t = math.clamp(((px - ax) * vx + (pz - az) * vz) / l2, 0, 1)
							local cx, cz = ax + t * vx, az + t * vz
							local dx, dz = px - cx, pz - cz
							return math.sqrt(dx * dx + dz * dz)
						end
						local _oppColRef = nil
						_G._AtlasFindOpportunisticLoot = function(curPos, segEnd, finalDest, badMap, atArrival)
							if not _canDetourTask() then return nil end
							if not _oppColRef or not _oppColRef.Parent then
								_oppColRef = workspace:FindFirstChild("Collectibles")
							end
							local colFolder = _oppColRef
							if not colFolder then return nil end
							local nowT = os.clock()
							local best, bestScore = nil, -1e9
							local dest = finalDest or segEnd or curPos
							local sEnd = segEnd or dest
							local colVecs = t18 and t18._collectedTreasureVecs
							local hasColVecs = type(colVecs) == "table" and #colVecs > 0
							local tIds = t18 and t18.treasureIds
							local hasTIds = type(tIds) == "table" and next(tIds) ~= nil
							local cSet = t18 and t18._claimedTreasureSet
							for _, part in ipairs(colFolder:GetChildren()) do
								if part:IsA("BasePart") and part.Transparency < 0.50 and not (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.50) and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) then
									local badUntil = badMap and badMap[part]
									if not badUntil or nowT >= badUntil then
										local pp = part.Position
										if pp.X == pp.X and pp.Y == pp.Y and pp.Z == pp.Z and not (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(pp)) then
											local vCur = math.abs(pp.Y - curPos.Y)
											if vCur <= 16 then
												local dxC, dzC = pp.X - curPos.X, pp.Z - curPos.Z
												local hCurSq = dxC * dxC + dzC * dzC
												if hCurSq <= 1296 then
													local hCur = math.sqrt(hCurSq)
													local isGood, cat, nm = _classifyQuick(part)
													if isGood and cat then
														local spec = _catSpec[cat] or _catSpec.Prefer
														local maxH = atArrival and math.min(spec.h, 24) or spec.h
														local maxV = atArrival and math.min(spec.v, 8.5) or spec.v
														if hCur <= maxH and vCur <= maxV then
															local skipStatic = false
															if (hasColVecs or (cSet and hasTIds)) and part:FindFirstChild("Sparkles") ~= nil then
																-- Skip already-collected/claimed map treasures during route pickup
																if hasColVecs then
																	for i = 1, #colVecs do
																		local cv = colVecs[i]
																		if math.abs(cv.X - pp.X) <= 3.8 and math.abs(cv.Z - pp.Z) <= 3.8 and math.abs(cv.Y - pp.Y) <= 5.5 then
																			skipStatic = true
																			break
																		end
																	end
																end
																if not skipStatic and cSet and hasTIds then
																	for tPos, tid in tIds do
																		if typeof(tPos) == "Vector3" and math.abs(tPos.X - pp.X) <= 3.8 and math.abs(tPos.Z - pp.Z) <= 3.8 and math.abs(tPos.Y - pp.Y) <= 5.5 and (cSet[tid] or cSet[tostring(tid)]) then
																			skipStatic = true
																			break
																		end
																	end
																end
															end
															if not skipStatic and not (_G._AtlasInHiveStrip and _G._AtlasInHiveStrip(pp)) then
																local segD = atArrival and hCur or _segDistXZ(pp.X, pp.Z, curPos.X, curPos.Z, sEnd.X, sEnd.Z)
																local ddx, ddz = pp.X - dest.X, pp.Z - dest.Z
																local dDestThr = maxH * 0.8
																-- Prefer tokens right along the route or right beside the destination
																if atArrival or segD <= maxH * 0.72 or hCur <= 15 or (ddx * ddx + ddz * ddz) <= (dDestThr * dDestThr) then
																	local obsBlocked = false
																	if _G._AtlasProbeObstacle and hCur > 4.5 then
																		local obs = _G._AtlasProbeObstacle(curPos, Vector3.new(dxC, 0, dzC), math.min(hCur - 1.5, 9))
																		if obs == "wall" or obs == "hive" then
																			obsBlocked = true
																		end
																	end
																	if not obsBlocked then
																		local sc = spec.w - segD * 0.85 - hCur * 0.35 - vCur * 1.1
																		if sc > bestScore then
																			bestScore = sc
																			best = {part = part, pos = pp, cat = cat, name = nm or cat}
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
							return best
						end
						_G._AtlasTryPickupLootOnWay = function(ctx, info, closeGliderFn, badMap, maxSec)
							if not (info and info.part and info.part.Parent) then return false end
							local part = info.part
							local st = os.clock()
							local limit = maxSec or 2.0
							local hrp0 = HumanoidRootPart
							if not (hrp0 and hrp0.Parent and Humanoid) then return false end
							if closeGliderFn and _G._AtlasShouldCancelGlider then
								local p0, tp0 = hrp0.Position, part.Position
								local dx0, dz0 = tp0.X - p0.X, tp0.Z - p0.Z
								if _G._AtlasShouldCancelGlider(math.sqrt(dx0 * dx0 + dz0 * dz0), nil) then
									pcall(closeGliderFn, 0.9)
								end
							end
							-- Lightweight snowflake pass: just walk straight through the token with zero dwell or extra checks
							if info.name == "Snowflake" then
								while not (ctx and ctx.cancelled) and Humanoid and Humanoid.Health > 0 and os.clock() - st < math.min(limit, 1.5) do
									if not part.Parent or part.Transparency >= 0.50 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) then return true end
									local cur = HumanoidRootPart
									if not (cur and cur.Parent) then break end
									local tp = part.Position
									local rp = cur.Position
									local dx, dz = tp.X - rp.X, tp.Z - rp.Z
									local dSq = dx * dx + dz * dz
									local dGl = math.sqrt(dSq)
									if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(dGl, nil) and _G._AtlasInstantCloseGlider and Character and Character:FindFirstChild("Glider") then
										_G._AtlasInstantCloseGlider(0.9)
									end
									Humanoid:MoveTo(tp)
									if dSq <= 10.24 and math.abs(tp.Y - rp.Y) <= 5.5 then
										return true
									end
									RunService.PreRender:Wait()
								end
								return (not part.Parent or part.Transparency >= 0.50 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) == true)
							end
							local lastP = hrp0.Position
							local lastPT = st
							local closeHoldAt = nil
							while not (ctx and ctx.cancelled) and Humanoid and Humanoid.Health > 0 and os.clock() - st < limit do
								if not part.Parent or part.Transparency >= 0.50 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) then
									return true
								end
								local cur = HumanoidRootPart
								if not (cur and cur.Parent) then break end
								local rp = cur.Position
								local tp = part.Position
								Humanoid:MoveTo(tp)
								local hD = Vector3.new(tp.X - rp.X, 0, tp.Z - rp.Z).Magnitude
								local vD = math.abs(tp.Y - rp.Y)
								if hD <= 2.3 and vD <= 4.5 then
									closeHoldAt = closeHoldAt or os.clock()
									if os.clock() - closeHoldAt >= 0.08 then
										return (not part.Parent or part.Transparency >= 0.50 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) == true)
									end
								else
									closeHoldAt = nil
								end
								if (rp - lastP).Magnitude > 0.65 then
									lastP = rp
									lastPT = os.clock()
								elseif os.clock() - lastPT >= 0.40 then
									if os.clock() - st >= 0.95 then
										break
									end
									Humanoid.Jump = true
									lastPT = os.clock()
								end
								RunService.PreRender:Wait()
							end
							if part and part.Parent and part.Transparency < 0.50 and not (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.50) and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) then
								if badMap then badMap[part] = os.clock() + 14 end
								return false
							end
							return true
						end
					end
				end
				u110 = function(p90)
					if v169(u60(ClientStatCache.Get, nil, "Accessories"), "Gummy Mask") then
						local gummyBear = workspace.NPCs["Gummy Bear"]
						if not v133(p90, gummyBear.Platform.Position, "Gummy Bear", nil, true) then
							return
						end
						u60(t11.NPCsButton, LocalPlayer, gummyBear)
						local Dialog = t24.Dialog
						local OptionFrame = Dialog.OptionFrame
						local now2 = os.clock()
						while not Dialog.Visible and os.clock()- now2 < 2 do
							RunService.Heartbeat:Wait()
						end
						if not Dialog.Visible then
							return
						end
						local _gbNpcCtrl = LocalPlayer.PlayerGui.Camera.Controllers.NPC
						local function _gbClick(sig)
							local clicked = false
							if type(getconnections) == "function" then
								local okG, conns = pcall(getconnections, sig)
								if okG and type(conns) == "table" and #conns > 0 then
									for _, conn in ipairs(conns) do
										if conn and type(conn.Function) == "function" then
											u60(conn.Function, _gbNpcCtrl)
											clicked = true
										end
									end
								end
							end
							if not clicked and type(firesignal) == "function" then
								u60(firesignal, sig)
							end
						end
						local _gbLastTxt, _gbLastOpt, _gbLastChg, _gbNextAct = Dialog.TextBox.Text, OptionFrame.Visible, os.clock(), os.clock() + 0.25 + math.random() * 0.2
						while Dialog.Visible and not p90.cancelled and RunService.Heartbeat:Wait() do
							local curTxt, curOpt = Dialog.TextBox.Text, OptionFrame.Visible
							local nowG = os.clock()
							if curTxt ~= _gbLastTxt or curOpt ~= _gbLastOpt then
								_gbLastTxt, _gbLastOpt, _gbLastChg = curTxt, curOpt, nowG
								_gbNextAct = nowG + 0.28 + math.random() * 0.22
							elseif nowG - _gbLastChg >= 10 then
								break
							end
							if nowG >= _gbNextAct then
								if curOpt then
									local btn = OptionFrame.Option3.Visible and OptionFrame.Option3 or OptionFrame.Option2.Visible and OptionFrame.Option2 or OptionFrame.Option1
									_gbClick(btn.MouseButton1Click)
								else
									_gbClick(Dialog.ButtonOverlay.MouseButton1Click)
								end
								_gbNextAct = nowG + 0.65 + math.random() * 0.25
							end
						end
						local now3 = os.clock()
						while (HumanoidRootPart.Position - gummyBear.Platform.Position).magnitude < 500 and os.clock()- now3 < 2 do
							RunService.Heartbeat:Wait()
						end
					else
						Humanoid.Health = 0
						LocalPlayer.CharacterAdded:Wait()
						wait(1)
					end
					return not p90.cancelled
				end
				handlers.KingBeetle = function(p101)
					if workspace.Decorations.Misc:FindFirstChild("Blue Flower 5") then
						if u134(nil, p101, Vector3.new(227, 4, 120), 2) then
							return
						end
						wait(0.35)
						v125()
						if u134(nil, p101, Vector3.new(219, 18, 132), 2) then
							return
						end
						if u134(nil, p101, Vector3.new(219, 4, 150), 2) then
							return
						end
					else
						if u134(nil, p101, Vector3.new(219, 4, 125), 2) then
							return
						end
						wait(0.35)
						v125()
						if u134(nil, p101, Vector3.new(219, 4, 150), 2) then
							return
						end
					end
				end
				handlers.Night = function(p102, p103)
					wait(0.25)
					v125()
					local now2 = os.clock()
					while true do
						if not (os.clock()- now2 < 1) then
							v124(p102)
							return true
						end
						if Humanoid.Health == 0 or p102 and p102.cancelled then
							break
						end
						local v454 = p103.X - HumanoidRootPart.Position.X
						local v455 = p103.Z - HumanoidRootPart.Position.Z
						if not (v454 * v454 + v455 * v455 < 16) then
							Humanoid:Move(Vector3.new(v454, 0, v455).Unit, false)
							RunService.PreRender:Wait()
							continue
						end
						v124(p102)
						return true
					end
				end
				handlers.Drop = function(p104)
					wait(0.5)
					v124(p104)
					return true
				end
				handlers.Wait = function(p105, p106)
					wait(0.2)
					local now2 = os.clock()
					local exitTo
					while true do
						if not (os.clock()- now2 < 0.2) then
							exitTo = 1
							break
						end
						if Humanoid.Health == 0 or p105 and p105.cancelled then
							break
						end
						local v458 = p106.X - HumanoidRootPart.Position.X
						local v459 = p106.Z - HumanoidRootPart.Position.Z
						if not (v458 * v458 + v459 * v459 < 16) then
							Humanoid:Move(Vector3.new(v458, 0, v459).Unit, false)
							RunService.PreRender:Wait()
							continue
						end
						exitTo = 1
						break
					end
					if exitTo ~= 1 then
						return
					end
					local now3 = os.clock()
					local v461 = p106 + Vector3.new(0, 0, 2)
					while true do
						if not (os.clock()- now3 < 0.2) then
							return true
						end
						if Humanoid.Health == 0 or p105 and p105.cancelled then
							break
						end
						local v462 = v461.X - HumanoidRootPart.Position.X
						local v463 = v461.Z - HumanoidRootPart.Position.Z
						if v462 * v462 + v463 * v463 < 16 then
							return true
						end
						Humanoid:Move(Vector3.new(v462, 0, v463).Unit, false)
						RunService.PreRender:Wait()
					end
				end
				handlers.Glider = function(p107)
					local function fireJumpReq()
						local ok = false
						if firesignal then
							if u60 then ok = pcall(u60, firesignal, UserInputService.JumpRequest) end
							if not ok then ok = pcall(firesignal, UserInputService.JumpRequest) end
							if ok then return true end
						end
						if getconnections then
							local fired = false
							pcall(function()
								for _, conn in pairs(getconnections(UserInputService.JumpRequest)) do
									if conn and conn.Fire then
										conn:Fire()
										fired = true
									elseif conn and conn.Function then
										task.spawn(conn.Function)
										fired = true
									end
								end
							end)
							if fired then return true end
						end
						local vimOk = pcall(function()
							local vim = game:GetService("VirtualInputManager")
							vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
							RunService.Heartbeat:Wait()
							vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
						end)
						if vimOk then return true end
						Humanoid.Jump = true
						RunService.Heartbeat:Wait()
						Humanoid.Jump = false
						return false
					end
					local now2 = os.clock()
					for attempt = 1, 2 do
						if Humanoid.Health == 0 or p107 and p107.cancelled then
							return
						end
						if Character:FindFirstChild("Glider") then
							return true
						end
						local st = Humanoid:GetState()
						local startedAir =(st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping)
						if startedAir then
							fireJumpReq()
						else
							Humanoid.Jump = true
							RunService.Heartbeat:Wait()
							Humanoid.Jump = false
						end
						local stepAt = os.clock()
						while os.clock()- stepAt <(startedAir and 0.06 or 0.25) do
							if Humanoid.Health == 0 or p107 and p107.cancelled then
								return
							end
							if Character:FindFirstChild("Glider") then
								return true
							end
							local elapsed = os.clock()- stepAt
							local curSt = Humanoid:GetState()
							local inAir =(curSt == Enum.HumanoidStateType.Freefall or curSt == Enum.HumanoidStateType.Jumping)
							if (startedAir and elapsed >= 0.06) or (not startedAir and elapsed >= 0.07 and inAir) then
								break
							end
							RunService.Heartbeat:Wait()
						end
						if Humanoid.Health == 0 or p107 and p107.cancelled then
							return
						end
						if Character:FindFirstChild("Glider") then
							return true
						end
						fireJumpReq()
						local waitAt = os.clock()
						while os.clock()- waitAt < 0.45 do
							if Humanoid.Health == 0 or p107 and p107.cancelled then
								return
							end
							if Character:FindFirstChild("Glider") then
								return true
							end
							RunService.Heartbeat:Wait()
						end
						if attempt >= 2 or os.clock()- now2 >= 1.1 then
							return
						end
					end
				end
				handlers.DiamondGlider = function(p108, p109)
					wait(0.3)
					if not handlers.Glider(p108) then
						return
					end
					local now2 = os.clock()
					while true do
						if not (os.clock()- now2 < 2.6) then
							Humanoid.Jump = true
							Humanoid.Jump = false
							v124(p108)
							return true
						end
						if Humanoid.Health == 0 or p108 and p108.cancelled then
							break
						end
						local v466 = p109.X - HumanoidRootPart.Position.X
						local v467 = p109.Z - HumanoidRootPart.Position.Z
						if not (v466 * v466 + v467 * v467 < 16) then
							Humanoid:Move(Vector3.new(v466, 0, v467).Unit, false)
							RunService.PreRender:Wait()
							continue
						end
						Humanoid.Jump = true
						Humanoid.Jump = false
						v124(p108)
						return true
					end
				end
				handlers.Diamond = function(p110, p111)
					wait(0.3)
					if not handlers.Glider(p110) then
						return
					end
					local now2 = os.clock()
					while true do
						if not (os.clock()- now2 < 0.8) then
							Humanoid.Jump = true
							Humanoid.Jump = false
							v124(p110)
							return true
						end
						if Humanoid.Health == 0 then
							break
						end
						if p110 then
							if p110.cancelled then
								break
							end
						end
						local v469 = p111.X - HumanoidRootPart.Position.X
						local v470 = p111.Z - HumanoidRootPart.Position.Z
						if not (v469 * v469 + v470 * v470 < 16) then
							Humanoid:Move(Vector3.new(v469, 0, v470).Unit, false)
							RunService.PreRender:Wait()
							continue
						end
						Humanoid.Jump = true
						Humanoid.Jump = false
						v124(p110)
						return true
					end
				end
				handlers.Diamond1 = function(p112, p113)
					if v171(true, p112) then
						return
					end
					local CurrentCamera = workspace.CurrentCamera
					CurrentCamera.CFrame = fromMatrix(CurrentCamera.CFrame.Position, Vector3.new(1, 0, 0), Vector3.new(0, 1, - 0.5))
					wait(0.2)
					if v171(false, p112) then
						return
					end
					return handlers.Diamond(p112, p113)
				end
				handlers.Diamond2 = function(p114, p115)
					if u134(nil, p114, Vector3.new( - 340, 132, - 378), 5) or v171(true, p114) then
						return
					end
					local CurrentCamera = workspace.CurrentCamera
					CurrentCamera.CFrame = fromMatrix(CurrentCamera.CFrame.Position, Vector3.new(1, 0, 0), Vector3.new(0, - 1, - 0.5))
					wait(0.2)
					if v171(false, p114) then
						return
					end
					return handlers.Diamond(p114, p115)
				end
				handlers.Diamond3 = function(p116, p117)
					if v171(true, p116) then
						return
					end
					local CurrentCamera = workspace.CurrentCamera
					CurrentCamera.CFrame = fromMatrix(CurrentCamera.CFrame.Position, Vector3.new(1, 0, 0), Vector3.new(0, - 1, - 0.5))
					wait(0.2)
					if v171(false, p116) then
						return
					end
					return handlers.Diamond(p116, p117)
				end
				handlers.MultiJump = function(p118, p119)
					local now2 = os.clock()
					while Humanoid.Health ~= 0 and not (not not p118 and p118.cancelled or os.clock()- now2 > 2) do
						local v475 = p119.X - HumanoidRootPart.Position.X
						local v476 = p119.Z - HumanoidRootPart.Position.Z
						if v475 * v475 + v476 * v476 < 16 then
							return true
						end
						if math.abs(HumanoidRootPart.Position.Y - p119.Y) > 2 then
							v125()
						end
						Humanoid:Move(Vector3.new(v475, 0, v476).Unit, false)
						RunService.PreRender:Wait()
					end
				end
				handlers.CoconutJump = function(p120, p121)
					local now2 = os.clock()
					local v478 = p121 + Vector3.new(0, 0, 10)
					while Humanoid.Health ~= 0 and not (not not p120 and p120.cancelled or os.clock()- now2 > 2) do
						local v479 = v478.X - HumanoidRootPart.Position.X
						local v480 = v478.Z - HumanoidRootPart.Position.Z
						if Humanoid:GetState() == Enum.HumanoidStateType.Landed and math.abs(HumanoidRootPart.Position.Y - v478.Y) < 2 then
							return true
						end
						v125()
						Humanoid:Move(Vector3.new(v479, 0, v480).Unit, false)
						RunService.PreRender:Wait()
					end
				end
				handlers.BluePortal = function(p122)
					return v241(p122, "Blue Portal")
				end
				handlers.RedPortal = function(p123)
					return v241(p123, "Red Portal")
				end
				local function blueCannon(p124)
					return v241(p124, "Blue Cannon")
				end
				handlers.BlueCannon = blueCannon
				handlers.YellowCannon = function(p125)
					return v241(p125, "Yellow Cannon")
				end
				handlers.Slingshot = function(p126)
					return v241(p126, "Slingshot")
				end
				handlers["Mountain Top Field"] = function(p127, p128)
					if not v241(p127, "Red Cannon") then
						return
					end
					local now2 = os.clock()
					while true do
						if not (os.clock()- now2 < 2.25) then
							v124(p127)
							return true
						end
						if not RunService.Heartbeat:Wait() then
							v124(p127)
							return true
						end
						if Humanoid.Health == 0 or p127 and p127.cancelled then
							break
						end
						local v483 = p128.X - HumanoidRootPart.Position.X
						local v484 = p128.Z - HumanoidRootPart.Position.Z
						if not (v483 * v483 + v484 * v484 < 16) then
							continue
						end
						v124(p127)
						return true
					end
				end
				handlers.Cannon = function(p129, p130, p131)
					if not v241(p129, "Red Cannon") then
						return
					end
					wait(p131[1])
					Humanoid.Jump = true
					RunService.PreRender:Wait()
					Humanoid.Jump = false
					local now2 = os.clock()
					while true do
						if os.clock()- now2 < p131[2] then
							if Humanoid.Health == 0 or p129 and p129.cancelled then
								break
							end
							local v486 = p130.X - HumanoidRootPart.Position.X
							local v487 = p130.Z - HumanoidRootPart.Position.Z
							if v486 * v486 + v487 * v487 > 25 then
								Humanoid:Move(Vector3.new(v486, 0, v487).Unit, false)
								RunService.PreRender:Wait()
								continue
							end
							v124(p129)
							return true
						end
						v124(p129)
						return true
					end
				end
				handlers.Reset = function(pR, pPos)
					if pR and pR.cancelled then
						return
					end
					if pPos and HumanoidRootPart and (HumanoidRootPart.Position - pPos).Magnitude <= 14 then
						return true
					end
					if not Humanoid then
						return
					end
					local oldChar = Character
					Humanoid.Health = 0
					local t0 = os.clock()
					while os.clock() - t0 < 8 do
						if pR and pR.cancelled then
							return
						end
						if Character and Character ~= oldChar and HumanoidRootPart and Humanoid and Humanoid.Health > 0 then
							task.wait(0.35)
							return true
						end
						RunService.Heartbeat:Wait()
					end
					return false
				end
				-- =====================================================================
				-- ATLAS 1.3 MOVEMENT ENGINE (ported from atas3.luau, pure Luau)
				-- Modules: a.C (walk/jump/land), a.D (ShiftLock), a.bm/bn/bo (A*),
				--          a.bx/bz (3D k-d tree + LOS), a.bs (Glider physics DP),
				--          a.bp/bq/br/bt/bu/bv/bw (toy/cannon/special dispatch),
				--          a.bF (Pathfind), a.bG (Move/FarmParticle)
				-- =====================================================================
