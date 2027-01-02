-- [AtlasV2 Module] 02_engine/03_combat_and_dodge.luau
-- Domain: engine | Orig Lines: 15610-17395 | Per-boss dodge profiles, flame clusterer, mob taxonomy, 16-angle steering
						-- Clean up any legacy Mob / Attackbox ESP folders (all Mob ESP removed)
						pcall(function()
							local oldAb = workspace:FindFirstChild("AtlasAttackHitboxes")
							if oldAb then oldAb:Destroy() end
							local oldMob = workspace:FindFirstChild("AtlasMobESP")
							if oldMob then oldMob:Destroy() end
						end)
						if _abFolder and _abFolder.Parent then
							pcall(function() _abFolder:Destroy() end)
						end
						_abFolder = nil
						_G.AtlasAttackBoxFolder = nil
						local particles = workspace:FindFirstChild("Particles")
						if particles then
							for _, child in ipairs(particles:GetChildren()) do
								local cn = child.Name
								if cn == "Spinner" then
									local sp = child:IsA("BasePart") and child or child:FindFirstChild("Part") or child:FindFirstChildWhichIsA("BasePart", true)
									if sp then
										t18.spinner[sp] = true
									end
								elseif cn == "Gust" or cn == "TornadoInstance" then
									t18.tornado[child] = true
								elseif cn == "WarningDisk" and child:IsA("BasePart") and (child.Transparency or 0) < 0.98 and (math.max(child.Size.X, child.Size.Z) > 30 or (child:IsA("Part") and child.Shape == Enum.PartType.Cylinder and math.max(child.Size.X, child.Size.Y, child.Size.Z) > 30)) and (next(t18.cococrab) ~= nil or u65 == "Coconut Field") then
									t18.crabcocodisk[child] = true
								elseif cn == "Grenade" then
									t18.grenades[child] = t18.grenades[child] or os.clock()
									_abGrenadeTime[child] = _abGrenadeTime[child] or os.clock()
								else
									local cl = string.lower(cn)
									if string.find(cl, "trap", 1, true) or string.find(cl, "splinter", 1, true) then
										t18.traps[child] = true
									elseif string.find(cl, "snowball", 1, true) and (t18.snowbear and next(t18.snowbear) ~= nil) and t18.snowballs then
										t18.snowballs[child] = os.clock()
									elseif (cn == "Spike" or string.find(cl, "viciousspike", 1, true) or string.find(cl, "impale", 1, true) or (string.find(cl, "spike", 1, true) and ((t18.vicious and next(t18.vicious) ~= nil) or (t18.viciousgifted and next(t18.viciousgifted) ~= nil)))) and t18.spikes then
										t18.spikes[child] = os.clock()
									end
								end
							end
						end
						t10:Add("attackboxes_dodge", RunService.PreSimulation:Connect(function()
							if _G._AtlasCrabCustomDodge == true then
								return
							end
							if _G._AtlasCrabDodgeActive and _G._AtlasCrabDodgeDir and (os.clock() - (_G._AtlasCrabDodgeAt or 0) < 0.22) and Humanoid and Humanoid.Health > 0 then
								Humanoid:Move(_G._AtlasCrabDodgeDir, false)
								if _G._AtlasCrabDodgeJump then
									local nowJ = os.clock()
									if nowJ - _abLastJumpAt >= 0.65 and Humanoid.FloorMaterial ~= Enum.Material.Air then
										_abLastJumpAt = nowJ
										Humanoid.Jump = true
									end
								end
								return
							end
							if _abLastDodgeDir and (os.clock()- _abLastDodgeAt < 0.18) and (_abLastUseSmartDodge or (t12 and t12.combat and t12.combat.smartdodge)) and Humanoid and Humanoid.Health > 0 then
								Humanoid:Move(_abLastDodgeDir, false)
								if _abLastDodgeJump and (t12 and t12.combat and t12.combat.smartdodgejump == true) then
									local nowJ = os.clock()
									if nowJ - _abLastJumpAt >= 0.36 and Humanoid.FloorMaterial ~= Enum.Material.Air then
										_abLastJumpAt = nowJ
										Humanoid.Jump = true
									end
								end
							elseif _abLastDodgeDir and (os.clock()- _abLastDodgeAt >= 0.18) then
								_abLastDodgeDir = nil
								_abLastDodgeJump = false
							end
						end))
						-- Per-boss automatic dodge profiles & Emergency Coconut Shield risk check
						local _bossDodgeProfiles = {
							stickbug   = { margin = 10.0, tokens = true,  jump = false, allowShieldRisk = true  }, -- avoid traps, spinners, nymphs, body; clear totems while hiding
							tunnelbear = { margin = 14.5, tokens = false, jump = false, allowShieldRisk = false }, -- ONE-SHOTS: zero damage allowed, large distance
							kingbeetle = { margin = 8.5,  tokens = true,  jump = false, allowShieldRisk = false }, -- predictive dodge; tokens only if strictly safe
							mondo      = { margin = 8.0,  tokens = true,  jump = false, allowShieldRisk = true  }, -- balanced margin so player can circle Mondo without getting pinned in corners
							crab       = { margin = 10.0, tokens = true,  jump = false, allowShieldRisk = true  }, -- max 1 hit; dodge claws, coconuts, body + Precise Mark
							stumpsnail = { margin = 5.5,  tokens = true,  jump = false, allowShieldRisk = true  }, -- body dodge + combat tokens + gifted Precise Mark
							vicious    = { margin = 7.0,  tokens = true,  jump = false, allowShieldRisk = false }, -- small body + spikes + safe combat tokens
							commando   = { margin = 9.0,  tokens = true,  jump = false, allowShieldRisk = false }, -- bombs + body; prefer outside shell
							snowbear   = { margin = 11.0, tokens = true,  jump = false, allowShieldRisk = false }, -- scaling body + snowballs + tokens
							roboparty  = { margin = 9.5,  tokens = true,  jump = false, allowShieldRisk = false }, -- mosquitoes, cogmowers, rolling gears + tokens
							mobs       = { margin = 5.0,  tokens = true,  jump = false, allowShieldRisk = false }, -- regular mobs: steer around horizontally, never jump over
						}
						_G._AtlasBossDodgeProfiles = _bossDodgeProfiles
						_G._AtlasCanRiskCoconutShield = function(taskName)
							local cbCfg = t12 and t12.combat
							if not (cbCfg and cbCfg.coconutShieldRisk) then return false end
							local prof = _bossDodgeProfiles[taskName]
							if not (prof and prof.allowShieldRisk) then return false end
							local okS, shieldOn = pcall(function()
								return BuffTile and BuffTile.GetBuffInfo and (u60(BuffTile.GetBuffInfo, "Coconut Shield") ~= nil or u60(BuffTile.GetBuffInfo, "Emergency Coconut Shield") ~= nil)
							end)
							return okS and shieldOn == true
						end
						_G._AtlasHasBuoyantBee = function()
							local ok, res = pcall(function()
								local hc = u60(ClientStatCache.Get, nil, "Honeycomb")
								if type(hc) ~= "table" then return false end
								for _, col in hc do
									if type(col) == "table" then
										for _, cell in col do
											if type(cell) == "table" and tostring(cell.Type or "") == "Buoyant" then
												return true
											end
										end
									end
								end
								return false
							end)
							return ok and res == true
						end
						_G._AtlasCountPreciseBees = function()
							local total, gifted = 0, 0
							local ok = pcall(function()
								local hc = u60(ClientStatCache.Get, nil, "Honeycomb")
								if type(hc) ~= "table" then return end
								for _, col in hc do
									if type(col) == "table" then
										for _, cell in col do
											if type(cell) == "table" and tostring(cell.Type or "") == "Precise" then
												total += 1
												local isG = false
												if type(cell.Traits) == "table" then
													for _, tr in cell.Traits do
														if tr == "Gifted" then
															isG = true
															break
														end
													end
												elseif cell.Gifted == true then
													isG = true
												end
												if isG then
													gifted += 1
												end
											end
										end
									end
								end
							end)
							if not ok then return 0, 0 end
							return total, gifted
						end
						_G._AtlasGetBuffStackAndLeft = function(buffName, maxDur)
							if not BuffTile or not BuffTile.GetBuffInfo then return 0, 0 end
							local tStart, stacks = u60(BuffTile.GetBuffInfo, buffName)
							local st = (type(stacks) == "number") and math.floor(stacks) or (tStart and 1 or 0)
							local left = 0
							if type(tStart) == "number" and maxDur then
								left = math.max(0, maxDur - (os.time() - tStart))
							end
							return st, left
						end
						_G._AtlasHasDarkScythe = function()
							local ok, res = pcall(function()
								local eq = u60(ClientStatCache.Get, nil, "EquippedCollector")
								if tostring(eq or "") == "Dark Scythe" then return true end
								if Character and Character:FindFirstChild("Dark Scythe") then return true end
								return false
							end)
							return ok and res == true
						end
						_G._AtlasHasFlameSpawners = function()
							if _G._AtlasHasDarkScythe and _G._AtlasHasDarkScythe() then return true end
							local ok, res = pcall(function()
								if Character and (Character:FindFirstChild("Demon Mask") or Character:FindFirstChild("Fire Mask")) then
									return true
								end
								local hc = u60(ClientStatCache.Get, nil, "Honeycomb")
								if type(hc) ~= "table" then return false end
								for _, col in hc do
									if type(col) == "table" then
										for _, cell in col do
											if type(cell) == "table" then
												local bt = tostring(cell.Type or "")
												if bt == "Spicy" or bt == "Demon" or bt == "Fire" then
													return true
												end
											end
										end
									end
								end
								return false
							end)
							return ok and res == true
						end
						_G._AtlasIsP3SpecialPart = function(part)
							if typeof(part) ~= "Instance" or not part.Parent or not part:IsA("BasePart") then return false end
							if part.Transparency >= 0.8 then return false end
							if _G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(part) then return false end
							local dec = part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal") or part:FindFirstChildOfClass("Decal")
							local tex = dec and tostring(dec.Texture or "") or ""
							local iconId = string.match(tex, "%d+") or ""
							if _G._AtlasShouldIgnoreLeafStickerP3 and _G._AtlasShouldIgnoreLeafStickerP3() then
								if _G._AtlasIsLeafStickerPart and _G._AtlasIsLeafStickerPart(part, iconId, tex, part.Name) then
									return false
								end
							end
							if _G._AtlasClassifyLootToken then
								local ok, isGood, cat = pcall(_G._AtlasClassifyLootToken, part)
								if ok and isGood ~= nil then
									return (isGood == true and cat == "Special")
								end
							end
							if part:GetAttribute("Rainbow") == true or part:GetAttribute("Sticker") ~= nil then
								return true
							end
							if t19 and t19.rares and iconId ~= "" and t19.rares[iconId] then
								return true
							end
							if part:FindFirstChild("Sparkles") ~= nil and not (_G._AtlasIsStaticTreasurePos and _G._AtlasIsStaticTreasurePos(part.Position)) then
								return true
							end
							return false
						end
						_G._AtlasPickSafeP3Loot = function(hrpPos, maxR, fieldName, isSafeFn, maxHeight)
							if not hrpPos then return nil end
							local col = workspace:FindFirstChild("Collectibles")
							if not col then return nil end
							local hLim = maxHeight or 14
							local bestPos, bestDSq = nil, math.huge
							local fzFolder = fieldName and workspace:FindFirstChild("FlowerZones") or nil
							local fzPart = fzFolder and fzFolder:FindFirstChild(fieldName) or nil
							local fp, hx, hz
							if fzPart and fzPart:IsA("BasePart") then
								fp = fzPart.Position
								hx = fzPart.Size.X * 0.5 + 3
								hz = fzPart.Size.Z * 0.5 + 3
							end
							for _, ch in ipairs(col:GetChildren()) do
								if _G._AtlasIsP3SpecialPart(ch) then
									local tp = ch.Position
									if math.abs(tp.Y - hrpPos.Y) <= hLim then
										local inFld = (not fp) or (math.abs(tp.X - fp.X) <= hx and math.abs(tp.Z - fp.Z) <= hz)
										if inFld then
											local dx, dz = tp.X - hrpPos.X, tp.Z - hrpPos.Z
											local dSq = dx * dx + dz * dz
											if dSq <= (maxR * maxR) and dSq < bestDSq then
												if not isSafeFn or isSafeFn(tp) then
													bestDSq = dSq
													bestPos = tp
												end
											end
										end
									end
								end
							end
							return bestPos
						end
						_G._AtlasFindSafeCombatFlame = function(hrpPos, maxR, fieldName, isSafeFn, anchorPos, anchorMaxR)
							if not (hrpPos and t18 and t18.flame) then return nil, false end
							local hasScythe = _G._AtlasHasDarkScythe and _G._AtlasHasDarkScythe() or false
							if not hasScythe and not (_G._AtlasHasFlameSpawners and _G._AtlasHasFlameSpawners()) then
								return nil, false
							end
							local cands = {}
							for k, v in t18.flame do
								if typeof(k) == "Vector3" and v and v.Active then
									if not v.Field and v67 then
										v.Field = v67(k)
									end
									if not fieldName or v.Field == fieldName then
										local dx, dz = k.X - hrpPos.X, k.Z - hrpPos.Z
										local dSq = dx * dx + dz * dz
										if dSq <= (maxR * maxR) then
											local inAggro = (not anchorPos) or (not anchorMaxR) or (anchorMaxR <= 0)
												or (((k.X - anchorPos.X) ^ 2 + (k.Z - anchorPos.Z) ^ 2) <= (anchorMaxR * anchorMaxR))
											if inAggro and (not isSafeFn or isSafeFn(k)) then
												table.insert(cands, k)
											end
										end
									end
								end
							end
							if #cands == 0 then return nil, hasScythe end
							-- Pick the flame with the most neighbor flames (best for Dark Scythe extension / Flame Fuel buff)
							local bestPos, bestCnt, bestDSq = nil, -1, math.huge
							for i = 1, #cands do
								local c = cands[i]
								local cnt = 0
								for j = 1, #cands do
									local o = cands[j]
									local nx, nz = o.X - c.X, o.Z - c.Z
									if (nx * nx + nz * nz) <= 144 then -- within 12 studs
										cnt += 1
									end
								end
								local dx, dz = c.X - hrpPos.X, c.Z - hrpPos.Z
								local dSq = dx * dx + dz * dz
								if cnt > bestCnt or (cnt == bestCnt and dSq < bestDSq) then
									bestCnt = cnt
									bestDSq = dSq
									bestPos = c
								end
							end
							return bestPos, hasScythe
						end
						local _abOff012 = Vector3.new(0, 0.12, 0)
						local _abOff015 = Vector3.new(0, 0.15, 0)
						local _abOff018 = Vector3.new(0, 0.18, 0)
						local _abOff020 = Vector3.new(0, 0.2, 0)
						local _abOff022 = Vector3.new(0, 0.22, 0)
						local _abPad015 = Vector3.new(0.15, 0.15, 0.15)
						local _abPad025 = Vector3.new(0.25, 0.25, 0.25)
						local _abFzFolder = nil
						local _abMaxDistSq = 40000
						_abPrevUsed, _abPrevRingUsed, _abPrevWireUsed, _abPrevLabelUsed = 0, 0, 0, 0
						local function _abWithinDistSq(p, q, dSq)
							local dx, dy, dz = p.X - q.X, p.Y - q.Y, p.Z - q.Z
							return (dx * dx + dy * dy + dz * dz) <= dSq
						end
						local _abShieldCacheAt, _abShieldCacheTask, _abShieldCacheVal = 0, nil, false
						local _abParticlesRef, _abFzFieldName, _abFzPartRef = nil, nil, nil
						local _abUrgentCol = Color3.fromRGB(255, 75, 75)
						local _avoidCatColors = {
							-- Regular Mobs
							["Ladybug"] = Color3.fromRGB(224, 78, 72),
							["Rhino Beetle"] = Color3.fromRGB(112, 134, 212),
							["Spider"] = Color3.fromRGB(148, 118, 198),
							["Mantis"] = Color3.fromRGB(108, 206, 132),
							["Scorpion"] = Color3.fromRGB(224, 152, 72),
							["Werewolf"] = Color3.fromRGB(178, 154, 146),
							["Ant"] = Color3.fromRGB(218, 108, 86),
							["Giant Ant"] = Color3.fromRGB(236, 84, 68),
							["Other Mobs"] = Color3.fromRGB(168, 142, 224),
							-- Bosses & Mini-Bosses
							["Coconut Crab"] = Color3.fromRGB(238, 118, 78),
							["King Beetle"] = Color3.fromRGB(132, 106, 232),
							["Stump Snail"] = Color3.fromRGB(196, 132, 224),
							["Tunnel Bear"] = Color3.fromRGB(214, 92, 92),
							["Mondo Chick"] = Color3.fromRGB(242, 206, 86),
							["Commando Chick"] = Color3.fromRGB(132, 196, 112),
							["Vicious Bee"] = Color3.fromRGB(116, 178, 255),
							["Gifted Vicious Bee"] = Color3.fromRGB(154, 118, 255),
							["Windy Bee"] = Color3.fromRGB(204, 218, 242),
							["Snowbear"] = Color3.fromRGB(142, 218, 248),
							["Stick Bug"] = Color3.fromRGB(152, 196, 98),
							["Stick Nymph"] = Color3.fromRGB(186, 218, 128),
							["Aphid"] = Color3.fromRGB(122, 228, 168),
							-- Robo / Flying Mobs
							["Cogmower"] = Color3.fromRGB(196, 168, 122),
							["Golden Cogmower"] = Color3.fromRGB(246, 206, 92),
							["Cogturret"] = Color3.fromRGB(218, 132, 102),
							["Mechsquito"] = Color3.fromRGB(158, 188, 232),
							["Mega Mechsquito"] = Color3.fromRGB(196, 122, 238),
							-- Non-Mob Hazards
							["Spinners"] = Color3.fromRGB(238, 152, 72),
							["Tornado"] = Color3.fromRGB(212, 192, 148),
							["Crab Claws"] = Color3.fromRGB(236, 128, 72),
							["Crab Coconuts"] = Color3.fromRGB(226, 182, 92),
							["Warning Disks"] = Color3.fromRGB(232, 138, 78),
							["Grenades"] = Color3.fromRGB(238, 78, 86),
							["Cog Saw"] = Color3.fromRGB(214, 158, 106),
							["Traps"] = Color3.fromRGB(196, 118, 218),
						}
						local _abBossCatMap = {
							tunnelbear = "Tunnel Bear",
							kingbeetle = "King Beetle",
							stumpsnail = "Stump Snail",
							aphid = "Aphid",
							snowbear = "Snowbear",
							commando = "Commando Chick",
							windymob = "Windy Bee",
							viciousgifted = "Gifted Vicious Bee",
						}
						local _abFlyingCatMap = {
							cog = "Cogmower",
							partycog = "Cogmower",
							goldcog = "Golden Cogmower",
							cogturret = "Cogturret",
							partycogturret = "Cogturret",
							mech = "Mechsquito",
							partymech = "Mechsquito",
							megamech = "Mega Mechsquito",
							partymegamech = "Mega Mechsquito",
						}
						local _abMobCatCache = setmetatable({}, {__mode = "k"})
						local function _abResolveMobCat(mob)
							if typeof(mob) ~= "Instance" then return "Other Mobs" end
							local cached = _abMobCatCache[mob]
							if cached then return cached end
							local mt = mob:FindFirstChild("MonsterType")
							local nm = (mt and type(mt.Value) == "string" and mt.Value ~= "") and mt.Value or mob.Name
							local res = "Other Mobs"
							if string.find(nm, "Ladybug", 1, true) then res = "Ladybug"
							elseif string.find(nm, "Rhino", 1, true) then res = "Rhino Beetle"
							elseif string.find(nm, "Spider", 1, true) then res = "Spider"
							elseif string.find(nm, "Mantis", 1, true) then res = "Mantis"
							elseif string.find(nm, "Scorpion", 1, true) then res = "Scorpion"
							elseif string.find(nm, "Werewolf", 1, true) then res = "Werewolf"
							elseif string.find(nm, "Giant Ant", 1, true) then res = "Giant Ant"
							elseif string.find(nm, "Fire Ant", 1, true) then res = "Ant"
							elseif string.find(nm, "Army Ant", 1, true) then res = "Ant"
							elseif string.find(nm, "Ant", 1, true) then res = "Ant"
							elseif string.find(nm, "Nymph", 1, true) then res = "Stick Nymph"
							elseif string.find(nm, "Vicious", 1, true) then res = string.find(nm, "Gifted", 1, true) and "Gifted Vicious Bee" or "Vicious Bee"
							elseif string.find(nm, "Windy", 1, true) then res = "Windy Bee" end
							_abMobCatCache[mob] = res
							return res
						end
						local function _abApplyLocalOffset(basePos, mainCF, ox, oy, oz)
							if ox == 0 and oy == 0 and oz == 0 then
								return basePos
							end
							if typeof(mainCF) == "CFrame" then
								local lv = mainCF.LookVector
								local fx, fz = lv.X, lv.Z
								local fm = math.sqrt(fx * fx + fz * fz)
								if fm > 0.05 then
									fx, fz = fx / fm, fz / fm
								else
									local rv = mainCF.RightVector
									local rvx, rvz = rv.X, rv.Z
									local rm = math.sqrt(rvx * rvx + rvz * rvz)
									if rm > 0.05 then
										fx, fz = rvz / rm, -rvx / rm
									else
										return Vector3.new(basePos.X + ox, basePos.Y + oy, basePos.Z + oz)
									end
								end
								local rx, rz = -fz, fx
								return Vector3.new(basePos.X + rx * ox + fx * oz, basePos.Y + oy, basePos.Z + rz * ox + fz * oz)
							end
							return Vector3.new(basePos.X + ox, basePos.Y + oy, basePos.Z + oz)
						end
						local _abMobCylPool, _abMobCylUsed, _abMobCylPrev = {}, 0, 0
						local _abMobCylFolder = nil
						local _abMobCylCol = Color3.fromRGB(255, 84, 68)
						local _abMobCylHeight = 60
						local function _abHideMobCyls(fromIdx)
							for ci = (fromIdx or 1), #_abMobCylPool do
								local cp = _abMobCylPool[ci]
								if cp and cp.Parent then
									cp.Transparency = 1
								end
							end
						end
						local function _abClearMobCyls()
							for ci = #_abMobCylPool, 1, -1 do
								local cp = _abMobCylPool[ci]
								if cp and cp.Parent then pcall(cp.Destroy, cp) end
								_abMobCylPool[ci] = nil
							end
							if _abMobCylFolder and _abMobCylFolder.Parent then
								pcall(_abMobCylFolder.Destroy, _abMobCylFolder)
							end
							_abMobCylFolder = nil
							_abMobCylUsed, _abMobCylPrev = 0, 0
						end
						local function _abDrawMobTallCyl(floorCenter, floorY, radius)
							if not radius or radius <= 0.2 then return end
							if not _abMobCylFolder or not _abMobCylFolder.Parent then
								local f = workspace:FindFirstChild("_AtlasMobDodgeCyls")
								if not f then
									f = instanceNew("Folder")
									f.Name = "_AtlasMobDodgeCyls"
									f.Parent = workspace
								end
								_abMobCylFolder = f
							end
							_abMobCylUsed += 1
							local part = _abMobCylPool[_abMobCylUsed]
							if not part or not part.Parent then
								part = instanceNew("Part")
								part.Name = "MobDodgeCyl"
								part.Shape = Enum.PartType.Cylinder
								part.Anchored = true
								part.CanCollide = false
								part.CanTouch = false
								part.CanQuery = false
								part.CastShadow = false
								part.Material = Enum.Material.Neon
								part.Color = _abMobCylCol
								part.Parent = _abMobCylFolder
								_abMobCylPool[_abMobCylUsed] = part
							end
							local diam = radius * 2
							part.Size = Vector3.new(_abMobCylHeight, diam, diam)
							part.CFrame = CFrame.new(floorCenter.X, floorY + _abMobCylHeight * 0.5, floorCenter.Z) * CFrame.Angles(0, 0, math.pi * 0.5)
							part.Color = _abMobCylCol
							part.Transparency = 0.72
						end
						local _abOrbitSign = 1
						local _abDodgeStuckAt = 0
						local _abDodgeStuckPos = nil
						local _abDodgeRayParams = RaycastParams.new()
						_abDodgeRayParams.FilterType = Enum.RaycastFilterType.Exclude
						_abDodgeRayParams.RespectCanCollide = true
						local _abDodgeRayFilter = {}
						local _abDodgeRayLastChar = nil
						local _abDodgeRayLastFld = nil
						local _abDodgeExclRefs = {}
						local _abDodgeExclNames = {"Monsters", "Collectibles", "Particles", "FlowerZones", "Balloons"}
						t10:Add("attackboxes", RunService.Heartbeat:Connect(function()
							if not _AtlasCore.Active or _G._AtlasStopped or (t18 and t18._stopped) then
								if #_abPool > 0 or #_abRingPool > 0 or #_abWirePool > 0 or #_abLabelPool > 0 or _abFolder then
									_abTrimPools(0, 0, 0, 0)
								end
								if #_abMobCylPool > 0 or _abMobCylFolder then
									_abClearMobCyls()
								end
								return
							end
							local cb = t12 and t12.combat
							local curTask = t1 and t1.task1 and t1.task1.name or nil
							if (t18 and t18._inAntChallenge == true) or curTask == "Ant Challenge" then
								_abWasDodging = false
								_abLastDodgeDir = nil
								_abLastDodgeAt = 0
								_abLastDodgeJump = false
								_abEscapeDir = nil
								_abEscapeAt = 0
								_G.AtlasSmartDodgeActive = false
								_G.AtlasSmartDodgeDir = nil
								_G.AtlasSmartDodgeAt = 0
								_G.AtlasSafeTokenActive = false
								_G.AtlasSafeTokenDir = nil
								_G.AtlasSafeTokenAt = 0
								return
							end
							local _isCrabFight = (curTask == "crab") or (u65 == "Coconut Field" and t18 and t18.cococrab and next(t18.cococrab) ~= nil)
							local autoProf = (curTask and _bossDodgeProfiles[curTask]) or (_isCrabFight and _bossDodgeProfiles.crab) or nil
							local autoActive = (autoProf ~= nil)
							local shieldRiskNow = false
							if autoActive and _G._AtlasCanRiskCoconutShield then
								local _nowSh = os.clock()
								local _shTask = _isCrabFight and "crab" or curTask
								if _shTask ~= _abShieldCacheTask or (_nowSh - _abShieldCacheAt) >= 0.25 then
									_abShieldCacheTask = _shTask
									_abShieldCacheAt = _nowSh
									_abShieldCacheVal = _G._AtlasCanRiskCoconutShield(_shTask) == true
								end
								shieldRiskNow = _abShieldCacheVal
							end
							local avoidCfg = cb and cb.avoidCfg
							local showAvoidESP = false
							local showAvoidLabels = false
							if (not cb and not _isCrabFight) or (not autoActive and not (cb and (cb.smartdodge or cb.safecbtokens))) then
								for i = 1, _abPrevUsed do
									local p = _abPool[i]
									if p and p.Parent then p.Transparency = 1 end
								end
								for i = 1, _abPrevRingUsed do
									local e = _abRingPool[i]
									if e and e.sg and e.sg.Parent then e.sg.Enabled = false end
								end
								for i = 1, _abPrevWireUsed do
									local e = _abWirePool[i]
									if e and e.sb and e.sb.Parent then e.sb.Visible = false end
								end
								for i = 1, _abPrevLabelUsed do
									local e = _abLabelPool[i]
									if e and e.bb and e.bb.Parent then e.bb.Enabled = false end
								end
								_abPrevUsed, _abPrevRingUsed, _abPrevWireUsed, _abPrevLabelUsed = 0, 0, 0, 0
								if #_abPool > 0 or #_abRingPool > 0 or #_abWirePool > 0 or #_abLabelPool > 0 or _abFolder then
									local _nowTrim = os.clock()
									if _abIdleTrimAt == 0 then
										_abIdleTrimAt = _nowTrim
									elseif (_nowTrim - _abIdleTrimAt) >= 8.0 then
										_abTrimPools(0, 0, 0, 0)
										_abIdleTrimAt = 0
									end
								end
								_abLastDodgeDir = nil
								_abLastDodgeAt = 0
								_abLastDodgeJump = false
								_abEscapeDir = nil
								_abEscapeAt = 0
								_G.AtlasSmartDodgeActive = false
								_G.AtlasSmartDodgeDir = nil
								_G.AtlasSmartDodgeAt = 0
								_G.AtlasSafeTokenActive = false
								_G.AtlasSafeTokenDir = nil
								_G.AtlasSafeTokenAt = 0
								return
							end
							local crabCustomOwned = (_G._AtlasCrabCustomDodge == true) and _isCrabFight
							if crabCustomOwned then
								_abWasDodging = false
								_abLastDodgeDir = nil
								_abLastDodgeAt = 0
								_abLastDodgeJump = false
								_abEscapeDir = nil
								_abEscapeAt = 0
								_G.AtlasSmartDodgeActive = false
								_G.AtlasSmartDodgeDir = nil
								_G.AtlasSmartDodgeAt = 0
								_G.AtlasSafeTokenActive = false
								_G.AtlasSafeTokenDir = nil
								_G.AtlasSafeTokenAt = 0
								return
							end
							local useSmartDodge = (autoActive and not shieldRiskNow) or (cb and cb.smartdodge == true) or _isCrabFight
							local useSafeTokens = (autoActive and autoProf.tokens) or (cb and cb.safecbtokens == true)
							_abLastUseSmartDodge = useSmartDodge
							if _abLastDodgeDir and (os.clock()- _abLastDodgeAt < 0.22) and useSmartDodge and Humanoid and Humanoid.Health > 0 then
								Humanoid:Move(_abLastDodgeDir, false)
							end
							local nowClock = os.clock()
							local hz = math.clamp(tonumber(cb.attackboxhz) or 30, 5, 60)
							local dodgingNow = (_abLastDodgeDir ~= nil and (nowClock - _abLastDodgeAt) < 0.6)
							local hasActiveHazard = dodgingNow or ((_abHazardCount or 0) > 0) or ((_abActiveSpinnerCount or 0) > 0) or (autoActive and (_abDodgePointCount or 0) > 0)
							local tickHz = hasActiveHazard and math.min(math.max(hz, 36), 60) or (autoActive and math.min(math.max(hz, 24), 36) or math.min(hz, 6))
							if nowClock - _abLastTick <(1 / tickHz) then
								return
							end
							_abLastTick = nowClock
							local myPos = HumanoidRootPart and HumanoidRootPart.Position
							if not myPos then
								return
							end
							_abUpdateColor()
							_abUsed = 0
							_abRingUsed = 0
							_abWireUsed = 0
							_abLabelUsed = 0
							_abMobCylUsed = 0
							local showHit = false
							local showPred = false
							local showTraps = false
							local showTimers = false
							local showMobDodgeCyl = (cb and cb.showMobDodgeCyl == true) or false
							local smartDodge = useSmartDodge
							local safeTokens = useSafeTokens
							local safeCbMargin = autoActive and math.max(autoProf.margin - 2, 4) or math.clamp(tonumber(cb.safecbmargin) or 6, 3, 16)
							local safeCbShow = false
							local dodgeMargin = autoActive and autoProf.margin or math.clamp(tonumber(cb.smartdodgemargin) or 4, 2, 12)
							local predSec = math.clamp((tonumber(cb.predicttime) or 10) / 10, 0.2, 2.5)
							local trapRad = math.clamp(tonumber(cb.trapradius) or 14, 4, 35)
							local rawTrans = math.clamp((tonumber(cb.attackboxalpha) or 65) / 100, 0.1, 0.92)
							local fillAlpha = math.clamp(0.76 + rawTrans * 0.20, 0.78, 0.96)
							local edgeAlpha = math.clamp(rawTrans * 0.50, 0.08, 0.65)
							local maxDistSq = _abMaxDistSq
							local urgentCol = _abUrgentCol
							local dodgeX, dodgeZ = 0, 0
							local dodgeHit = false
							local dodgeJumpUrgent = false
							local _mondoCenterPos = nil
							local _mondoSafeRad = 0
							_abDodgePointCount = 0
							_abHazardCount = 0
							_abPredMobCount = 0
							_abActiveSpinnerCount = 0
							_abHazardTick = nowClock
							local function _abRecordPredMob(key, pos, rad, isNymph)
								if not safeTokens or not key or not pos then
									return
								end
								if math.abs(pos.Y - myPos.Y) > 26 or not _abWithinDistSq(pos, myPos, 16900) then
									return
								end
								local st = _abPrevPos[key]
								local vx, vz, omega, avgSpd = 0, 0, 0, 0
								if st and st.samples and st.samples >= 2 then
									vx, vz = st.vx or 0, st.vz or 0
									omega = st.omega or 0
									avgSpd = st.avgSpd or 0
								end
								local spd = math.sqrt(vx * vx + vz * vz)
								local pattern = "IDLE"
								local isLunge = false
								if spd >= 2.0 then
									local tx, tz = myPos.X - pos.X, myPos.Z - pos.Z
									local td = math.sqrt(tx * tx + tz * tz)
									local cosToMe =(td > 0.5) and ((vx * tx + vz * tz) /(spd * td)) or 0
									if avgSpd > 2.0 and spd > avgSpd * 1.38 and cosToMe > 0.45 then
										pattern = "LUNGE"
										isLunge = true
									elseif cosToMe > 0.55 then
										pattern = "CHASE"
									elseif math.abs(omega) > 0.4 and math.abs(omega) < 6.0 then
										pattern = "ORBIT"
									else
										pattern = "PATROL"
									end
								end
								_abPredMobCount += 1
								local slot = _abPredMobs[_abPredMobCount]
								if slot then
									slot.x, slot.y, slot.z = pos.X, pos.Y, pos.Z
									slot.vx, slot.vz, slot.omega = vx, vz, omega
									slot.r, slot.spd, slot.pattern, slot.isLunge, slot.isNymph = rad, spd, pattern, isLunge, isNymph == true
								else
									_abPredMobs[_abPredMobCount] = {x = pos.X, y = pos.Y, z = pos.Z, vx = vx, vz = vz, omega = omega, r = rad, spd = spd, pattern = pattern, isLunge = isLunge, isNymph = isNymph == true}
								end
							end
							local function _abGetAvoidEntry(cat)
								local cats = avoidCfg and avoidCfg.cats
								return cats and cats[cat] or nil
							end
							local function _abApplyAvoidOverride(cat, hPos, baseRad, isCustom, mainCF)
								local entry = _abGetAvoidEntry(cat)
								if type(entry) ~= "table" then
									return hPos, baseRad, true
								end
								if isCustom then
									return hPos, math.max(1.0, baseRad), entry.show ~= false
								end
								local ox = tonumber(entry.offsetX) or 0
								local oz = tonumber(entry.offsetZ) or 0
								local rAdd = tonumber(entry.radiusAdd) or 0
								local outPos = _abApplyLocalOffset(hPos, mainCF, ox, 0, oz)
								local outRad = math.max(1.0, baseRad + rAdd)
								return outPos, outRad, entry.show ~= false
							end
							local function _abAddDodge(hPos, hRad, dodgeOnly, canJumpMob, catName, partLabel, isCustom, mainCF, customMargin)
								local effCat = catName or (dodgeOnly and "Other Mobs" or "Warning Disks")
								local entry = _abGetAvoidEntry(effCat)
								local _ignoreHideCrab = _isCrabFight and (effCat == "Coconut Crab" or effCat == "Crab Claws" or effCat == "Crab Coconuts")
								if not isCustom and not _ignoreHideCrab and type(entry) == "table" and not partLabel and entry.hideMain == true then
									return
								end
								local adjPos, adjRad, catVisible = _abApplyAvoidOverride(effCat, hPos, hRad, isCustom, mainCF)
								local effMargin = (customMargin ~= nil) and customMargin or dodgeMargin
								local safeR = math.max(1.0, adjRad + effMargin)
								if showAvoidESP and catVisible and _abWithinDistSq(adjPos, myPos, maxDistSq) then
									local rCol = _avoidCatColors[effCat] or _abColor
									local ringPos = Vector3.new(adjPos.X, adjPos.Y + 0.18, adjPos.Z)
									-- Inner ring: exact damage hitbox; outer ring: safe dodge margin
									_abDrawRing(ringPos, adjRad, 0.08, 0.88, rCol, isCustom and 4 or 5)
									if safeR > adjRad + 0.5 then
										_abDrawRing(ringPos + Vector3.new(0, 0.04, 0), safeR, 0.48, 0.96, rCol, 2)
									end
									if showAvoidLabels then
										local lblTxt = partLabel and string.format("%s · %s %.1f/%.1f", effCat, partLabel, adjRad, safeR) or string.format("%s %.1f/%.1f", effCat, adjRad, safeR)
										_abDrawLabel(Vector3.new(adjPos.X, adjPos.Y + 1.6, adjPos.Z), lblTxt, rCol)
									end
								end
								if not smartDodge and not safeTokens then
									return
								end
								if not dodgeOnly then
									_abHazardCount += 1
									local hSlot = _abHazards[_abHazardCount]
									if hSlot then
										hSlot.x, hSlot.y, hSlot.z, hSlot.r = adjPos.X, adjPos.Y, adjPos.Z, adjRad
									else
										_abHazards[_abHazardCount] = {x = adjPos.X, y = adjPos.Y, z = adjPos.Z, r = adjRad}
									end
								end
								if not smartDodge or math.abs(myPos.Y - adjPos.Y) > 28 then
									return
								end
								local rx = myPos.X - adjPos.X
								local rz = myPos.Z - adjPos.Z
								local distSq = rx * rx + rz * rz
								local trackR = safeR + 14
								if distSq < trackR * trackR then
									_abDodgePointCount += 1
									local dp = _abDodgePoints[_abDodgePointCount]
									if dp then
										dp.x, dp.z, dp.r, dp.m = adjPos.X, adjPos.Z, adjRad, effMargin
									else
										_abDodgePoints[_abDodgePointCount] = {x = adjPos.X, z = adjPos.Z, r = adjRad, m = effMargin}
									end
								end
								if distSq < safeR * safeR then
									local dist = math.sqrt(distSq)
									local w =(safeR - dist) / safeR + 0.35
									if dist > 0.05 then
										dodgeX +=(rx / dist) * w
										dodgeZ +=(rz / dist) * w
									else
										dodgeX += w
									end
									if canJumpMob == true and dist < adjRad + math.max(effMargin * 0.85, 4.5) then
										dodgeJumpUrgent = true
									end
									dodgeHit = true
								end
							end
							local function _abAddBoxDodge(cf, sz, floorY, dodgeOnly, catName, partLabel, customMargin)
								if typeof(cf) ~= "CFrame" or typeof(sz) ~= "Vector3" then return end
								local sx, szZ = sz.X, sz.Z
								local maxXZ = math.max(sx, szZ)
								local minXZ = math.max(0.5, math.min(sx, szZ))
								if maxXZ / minXZ < 1.35 or maxXZ < 3.0 then
									local bRad = math.max(1.0, maxXZ * 0.5)
									_abAddDodge(Vector3.new(cf.Position.X, floorY, cf.Position.Z), bRad, dodgeOnly, false, catName, partLabel, false, cf, customMargin)
									return
								end
								local rel = cf:PointToObjectSpace(myPos)
								local hx, hz = sx * 0.5, szZ * 0.5
								local insideX = math.abs(rel.X) <= hx
								local insideZ = math.abs(rel.Z) <= hz
								if insideX and insideZ then
									-- Inside elongated hitbox: push straight out through the nearest face
									local remX = hx - math.abs(rel.X)
									local remZ = hz - math.abs(rel.Z)
									local sgn = (remX <= remZ) and (rel.X >= 0 and 1 or -1) or (rel.Z >= 0 and 1 or -1)
									local edgeLocal = (remX <= remZ) and Vector3.new(sgn * hx, 0, rel.Z) or Vector3.new(rel.X, 0, sgn * hz)
									local outNormW = cf:VectorToWorldSpace((remX <= remZ) and Vector3.new(sgn, 0, 0) or Vector3.new(0, 0, sgn))
									local onx, onz = outNormW.X, outNormW.Z
									local onm = math.sqrt(onx * onx + onz * onz)
									if onm > 0.01 and smartDodge and math.abs(myPos.Y - floorY) <= 28 then
										onx, onz = onx / onm, onz / onm
										local pushW = math.max(0.85, (math.min(remX, remZ) + 1.5) / math.max(minXZ * 0.5, 1.0))
										dodgeX += onx * pushW * 1.4
										dodgeZ += onz * pushW * 1.4
										dodgeHit = true
									end
									local edgeW = cf:PointToWorldSpace(edgeLocal)
									_abAddDodge(Vector3.new(edgeW.X, floorY, edgeW.Z), math.max(1.0, math.min(hx, hz)), dodgeOnly, false, catName, partLabel, false, cf, customMargin)
								else
									local closestW = cf:PointToWorldSpace(Vector3.new(math.clamp(rel.X, -hx, hx), 0, math.clamp(rel.Z, -hz, hz)))
									_abAddDodge(Vector3.new(closestW.X, floorY, closestW.Z), 1.0, dodgeOnly, false, catName, partLabel, false, cf, customMargin)
								end
							end
							local function _abAddLiveHitParts(hitParts, floorY, dodgeOnly, catName, customMargin, skipPart)
								if not hitParts then return end
								local limit = math.min(#hitParts, 8)
								for hi = 1, limit do
									local hp = hitParts[hi]
									if hp and hp.Parent and hp ~= skipPart and hp:IsA("BasePart") then
										local hcf, hsz = hp.CFrame, hp.Size
										if _abWithinDistSq(hcf.Position, myPos, maxDistSq) then
											_abAddBoxDodge(hcf, hsz, floorY, dodgeOnly, catName, hp.Name, customMargin)
										end
									end
								end
							end
							local function _abApplyCustomParts(catName, mainPos, mainCF, dodgeOnly)
								local entry = _abGetAvoidEntry(catName)
								if type(entry) ~= "table" or type(entry.customParts) ~= "table" or #entry.customParts == 0 then
									return
								end
								for ci = 1, #entry.customParts do
									local cp = entry.customParts[ci]
									if type(cp) == "table" and cp.show ~= false then
										local cpPos = _abApplyLocalOffset(mainPos, mainCF, tonumber(cp.ox) or 0, tonumber(cp.oy) or 0, tonumber(cp.oz) or 0)
										local cpRad = math.max(1.0, tonumber(cp.r) or 4)
										_abAddDodge(cpPos, cpRad, dodgeOnly, false, catName, cp.name or ("Part " .. ci), true, mainCF)
									end
								end
							end
							local allowSpinVis = _abAllowed("Stick Bug Spinners")
							if showHit or showAvoidESP or smartDodge or safeTokens then
								for sp in t18.spinner do
									if typeof(sp) == "Instance" and sp.Parent and sp:IsA("BasePart") then
										if _abWithinDistSq(sp.Position, myPos, maxDistSq) then
											_abActiveSpinnerCount += 1
											_abActiveSpinners[_abActiveSpinnerCount] = sp
											if showHit and allowSpinVis then
												_abDrawWireBox(sp.CFrame, sp.Size + _abPad015, edgeAlpha, fillAlpha, _abColor, 0.08)
												if showTimers then
													_abDrawLabel(sp.Position + Vector3.new(0, sp.Size.Y * 0.5 + 1.2, 0), "SPINNER", _abColor)
												end
											end
											if smartDodge then
												local rel = sp.CFrame:PointToObjectSpace(myPos)
												local hx = sp.Size.X * 0.5
												local hz = sp.Size.Z * 0.5
												local longX = hx >= hz
												local beamHalfWidth = math.clamp(math.min(sp.Size.X, sp.Size.Z) * 0.5 + 1.8, 2.2, 5.5)
												local spCfg = avoidCfg and avoidCfg.cats and avoidCfg.cats["Spinners"]
												local spOx = spCfg and (tonumber(spCfg.offsetX) or 0) or 0
												local spOz = spCfg and (tonumber(spCfg.offsetZ) or 0) or 0
												local spRAdd = spCfg and (tonumber(spCfg.radiusAdd) or 0) or 0
												local spAdjRad = math.max(1.0, beamHalfWidth + spRAdd)
												local spOffsetWorld = _abApplyLocalOffset(Vector3.zero, sp.CFrame, spOx, 0, spOz)
												local adjMyPos = (spOx ~= 0 or spOz ~= 0) and (myPos - spOffsetWorld) or myPos
												local adjRel = (spOx ~= 0 or spOz ~= 0) and sp.CFrame:PointToObjectSpace(adjMyPos) or rel
												local withinLen = longX and (math.abs(adjRel.X) <= hx + 3.0) or (math.abs(adjRel.Z) <= hz + 3.0)
												local perpDist = longX and math.abs(adjRel.Z) or math.abs(adjRel.X)
												local yDist = math.abs(adjRel.Y)
												local closestLocal = Vector3.new(math.clamp(adjRel.X, - hx, hx), 0, math.clamp(adjRel.Z, - hz, hz))
												local closestWorld = sp.CFrame:PointToWorldSpace(closestLocal)
												if withinLen and yDist <= 10 and perpDist <=(spAdjRad + dodgeMargin + 3.0) then
													local adjClosePos, adjCloseRad, spVis = _abApplyAvoidOverride("Spinners", closestWorld, beamHalfWidth, false, sp.CFrame)
													local safeR = math.max(1.0, adjCloseRad + dodgeMargin)
													if showAvoidESP and spVis and _abWithinDistSq(adjClosePos, myPos, maxDistSq) then
														local rCol = _avoidCatColors["Spinners"] or _abColor
														_abDrawRing(Vector3.new(adjClosePos.X, adjClosePos.Y + 0.18, adjClosePos.Z), safeR, 0.22, 0.92, rCol, 6)
														if showAvoidLabels then
															_abDrawLabel(Vector3.new(adjClosePos.X, adjClosePos.Y + 1.6, adjClosePos.Z), string.format("Spinners %.1f", safeR), rCol)
														end
													end
													local perpSign = longX and (adjRel.Z >= 0 and 1 or - 1) or (adjRel.X >= 0 and 1 or - 1)
													local localNormal = longX and Vector3.new(0, 0, perpSign) or Vector3.new(perpSign, 0, 0)
													local worldNormal = sp.CFrame:VectorToWorldSpace(localNormal)
													local wnx, wnz = worldNormal.X, worldNormal.Z
													local wnm = math.sqrt(wnx * wnx + wnz * wnz)
													if wnm > 0.01 then
														wnx, wnz = wnx / wnm, wnz / wnm
														local w = math.max(0.45, (safeR - perpDist) / math.max(safeR, 1) + 0.55)
														dodgeX += wnx * w * 1.6
														dodgeZ += wnz * w * 1.6
														_abDodgePointCount += 1
														local dp = _abDodgePoints[_abDodgePointCount]
														local ox, oz = myPos.X - wnx *(perpDist + 0.5), myPos.Z - wnz *(perpDist + 0.5)
														if dp then
															dp.x, dp.z, dp.r = ox, oz, adjCloseRad
														else
															_abDodgePoints[_abDodgePointCount] = {x = ox, z = oz, r = adjCloseRad}
														end
														dodgeHit = true
													end
												else
													_abAddDodge(closestWorld, beamHalfWidth, false, false, "Spinners", nil, false, sp.CFrame)
												end
											elseif showAvoidESP then
												local rel = sp.CFrame:PointToObjectSpace(myPos)
												local hx, hz = sp.Size.X * 0.5, sp.Size.Z * 0.5
												local beamHalfWidth = math.clamp(math.min(sp.Size.X, sp.Size.Z) * 0.5 + 1.8, 2.2, 5.5)
												local closestWorld = sp.CFrame:PointToWorldSpace(Vector3.new(math.clamp(rel.X, - hx, hx), 0, math.clamp(rel.Z, - hz, hz)))
												_abAddDodge(closestWorld, beamHalfWidth, false, false, "Spinners", nil, false, sp.CFrame)
											end
										end
									else
										t18.spinner[sp] = nil
									end
								end
							end
							local allowTorVis = _abAllowed("Windy Tornado")
							if showHit or showPred or showAvoidESP or smartDodge or safeTokens then
								for tor in t18.tornado do
									if typeof(tor) == "Instance" and tor.Parent then
										local cf, sz, realRad = _abGetBounds(tor)
										local tp = cf and cf.Position or _abGetPos(tor)
										if tp and _abWithinDistSq(tp, myPos, maxDistSq) then
											local tRad = math.clamp(realRad or 8, 4, 16)
											if showHit and allowTorVis then
												local groundY = tp.Y -((sz and sz.Y or 8) * 0.5)
												local cylH = math.clamp((sz and sz.Y or 8) * 0.55, 2.8, 7.0)
												_abDrawCylinderZone(tp, groundY, cylH, tRad, edgeAlpha, fillAlpha, _abColor)
												if showTimers then
													_abDrawLabel(tp + Vector3.new(0, (sz and sz.Y or 8) * 0.5 + 1.5, 0), "TORNADO", _abColor)
												end
											end
											local vp = tor:IsA("BasePart") and tor or (tor:IsA("Model") and (tor.PrimaryPart or tor:FindFirstChild("Plane") or tor:FindFirstChild("Part")))
											local pp =(showPred or smartDodge or safeTokens) and _abPredict(tor, tp, tRad, nowClock, predSec, fillAlpha, edgeAlpha, vp, nil, showPred and allowTorVis, 70, 18) or nil
											_abAddDodge(tp, tRad, false, false, "Tornado", nil, false, cf)
											if pp then
												_abAddDodge(pp, tRad * 0.8, false, false, "Tornado", nil, false, cf)
											end
										end
									else
										t18.tornado[tor] = nil
									end
								end
							end
							local allowCrabVis = _abAllowed("Crab Claws")
							if showHit or showAvoidESP or smartDodge or safeTokens then
								for crab in t18.cococrab do
									if typeof(crab) == "Instance" and crab.Parent then
										local ccf, csz, cRad, _, cSrc, cHitParts = _abGetMobBox(crab)
										if ccf and _abWithinDistSq(ccf.Position, myPos, maxDistSq) then
											local fy = _abGetFloorY(crab, ccf, csz, nowClock)
											local dmgR = _abGetRealAttackRadius(crab, cRad or 8)
											if showHit and allowCrabVis then
												_abDrawCylinderZone(ccf.Position, fy, math.clamp(csz.Y * 0.4, 2.5, 4.5), dmgR, edgeAlpha, 0.94, _abColor)
											end
											local _crabBodyMargin = _isCrabFight and 6.0 or dodgeMargin
											local _crabClawMargin = _isCrabFight and 5.5 or dodgeMargin
											local _crabPosF = Vector3.new(ccf.Position.X, fy, ccf.Position.Z)
											_abAddDodge(_crabPosF, dmgR, false, false, "Coconut Crab", nil, false, ccf, _crabBodyMargin)
											if cHitParts and (cSrc == "explicit" or cSrc == "touch" or cSrc == "cantouch") then
												_abAddLiveHitParts(cHitParts, fy, false, "Coconut Crab", _crabBodyMargin)
											end
											_abApplyCustomParts("Coconut Crab", _crabPosF, ccf, false)
											local _crabHomeDx, _crabHomeDz = ccf.Position.X - (-260), ccf.Position.Z - 420
											local _crabOffHome = (_crabHomeDx * _crabHomeDx + _crabHomeDz * _crabHomeDz) > 36
											local _crabPP = smartDodge and _abPredict(crab, _crabPosF, dmgR, nowClock, math.max(predSec * 0.4, 0.35), fillAlpha, edgeAlpha, crab:FindFirstChild("HumanoidRootPart"), nil, false, 65, 18) or nil
											if _crabPP then
												_abAddDodge(Vector3.new(_crabPP.X, fy, _crabPP.Z), dmgR * 0.9, false, false, "Coconut Crab", nil, false, ccf, _crabBodyMargin)
											end
											if _crabOffHome or _crabPP then
												local _lv = ccf.LookVector
												local _fx, _fz = _lv.X, _lv.Z
												local _fm = math.sqrt(_fx * _fx + _fz * _fz)
												if _fm > 0.05 then _fx, _fz = _fx / _fm, _fz / _fm else _fx, _fz = 0, 1 end
												local _toFldX, _toFldZ = -260 - ccf.Position.X, 463 - ccf.Position.Z
												if (_fx * _toFldX + _fz * _toFldZ) < -0.15 then
													_fx, _fz = -_fx, -_fz
												end
												local _rx, _rz = -_fz, _fx
												local _arcBase = _crabPP and Vector3.new(_crabPP.X, fy, _crabPP.Z) or _crabPosF
												_abAddDodge(Vector3.new(_arcBase.X + _fx * 15 - _rx * 15, fy, _arcBase.Z + _fz * 15 - _rz * 15), 10.5, false, false, "Crab Claws", "LeftArc", false, ccf, _crabClawMargin)
												_abAddDodge(Vector3.new(_arcBase.X + _fx * 15 + _rx * 15, fy, _arcBase.Z + _fz * 15 + _rz * 15), 10.5, false, false, "Crab Claws", "RightArc", false, ccf, _crabClawMargin)
												_abAddDodge(Vector3.new(_arcBase.X + _fx * 16, fy, _arcBase.Z + _fz * 16), 11.0, false, false, "Crab Claws", "FrontArc", false, ccf, _crabClawMargin)
											end
											local clawParts = _abGetCrabClaws(crab, nowClock)
											local crabEntry = _abGetAvoidEntry("Coconut Crab")
											local clawsEntry = _abGetAvoidEntry("Crab Claws")
											t18._avoidSeenClaws = t18._avoidSeenClaws or {}
											for i = 1, #clawParts do
												local d = clawParts[i]
												if d and d.Parent then
													local clawKey = d.Name or ("Claw" .. i)
													t18._avoidSeenClaws[clawKey] = true
													local clawHidden = (not _isCrabFight) and ((crabEntry and type(crabEntry.hiddenParts) == "table" and crabEntry.hiddenParts[clawKey] == true) or (clawsEntry and type(clawsEntry.hiddenParts) == "table" and clawsEntry.hiddenParts[clawKey] == true))
													if not clawHidden then
														if showHit and allowCrabVis then
															_abDrawWireBox(d.CFrame, d.Size + _abPad025, edgeAlpha, fillAlpha - 0.04, _abColor, 0.08)
														end
														if smartDodge or showAvoidESP then
															local rel = d.CFrame:PointToObjectSpace(myPos)
															local hx, hy, hz = d.Size.X * 0.5, d.Size.Y * 0.5, d.Size.Z * 0.5
															local closestW = d.CFrame:PointToWorldSpace(Vector3.new(math.clamp(rel.X, -hx, hx), math.clamp(rel.Y, -hy, hy), math.clamp(rel.Z, -hz, hz)))
															local clawRad = math.clamp(math.max(d.Size.X, d.Size.Z) * 0.45 + 2.5, 4.0, 11.5)
															_abAddDodge(Vector3.new(closestW.X, fy, closestW.Z), clawRad, false, false, "Crab Claws", clawKey, false, d.CFrame, _crabClawMargin)
															local clawPosF = Vector3.new(d.Position.X, fy, d.Position.Z)
															local clawPP = smartDodge and _abPredict(d, clawPosF, clawRad, nowClock, math.max(predSec * 0.45, 0.35), fillAlpha, edgeAlpha, d, nil, false, 110, 26) or nil
															if clawPP then
																_abAddDodge(Vector3.new(clawPP.X, fy, clawPP.Z), clawRad + 1.5, false, false, "Crab Claws", clawKey, false, d.CFrame, _crabClawMargin)
															end
														end
													end
												end
											end
										end
									end
								end
							end
							local allowCocoVis = _abAllowed("Crab Coconuts")
							local _crabCocoMargin = _isCrabFight and 4.5 or dodgeMargin
							if showHit or showAvoidESP or smartDodge or safeTokens then
								if _isCrabFight and (nowClock - (t18._abCrabScanAt or 0) >= 0.15) then
									t18._abCrabScanAt = nowClock
									if not _abParticlesRef or not _abParticlesRef.Parent then
										_abParticlesRef = workspace:FindFirstChild("Particles")
									end
									local _ptF = _abParticlesRef
									if _ptF then
										for _, _pc in ipairs(_ptF:GetChildren()) do
											if _pc:IsA("BasePart") and (_pc.Transparency or 0) < 0.98 and math.abs(_pc.Position.Y - myPos.Y) < 20 then
												local _ps = _pc.Size
												local _pd = math.max(_ps.X, _ps.Z)
												if _pc:IsA("Part") and _pc.Shape == Enum.PartType.Cylinder then
													_pd = math.max(_ps.X, _ps.Y, _ps.Z)
												end
												if _pd > 28 and not (_pc.BrickColor and _pc.BrickColor.Name == "Royal purple" and _pd <= 36) then
													if not t18.crabcocodisk[_pc] then
														t18.crabcocodisk[_pc] = true
														if t18._crabDiag then t18._crabDiag.diskScanned += 1 end
														if t1 and t1.context then t1.context.cancelled2 = true end
													end
												end
											end
										end
									end
								end
								for pos, info in t18.crabcoconut do
									if typeof(pos) == "Vector3" then
										if type(info) ~= "table" or (type(info.End) == "number" and nowClock > info.End + 0.55) then
											t18.crabcoconut[pos] = nil
										elseif _abWithinDistSq(pos, myPos, maxDistSq) then
											local cRad = math.max(20, (type(info) == "table" and tonumber(info.Radius)) or 20)
											if showHit and allowCocoVis then
												_abDrawRing(pos + _abOff015, cRad, edgeAlpha, fillAlpha, _abColor)
												if type(info) == "table" and info.Start and info.End and info.End > info.Start then
													local prog = math.clamp((nowClock - info.Start) /(info.End - info.Start), 0.05, 1)
													_abDrawRing(pos + _abOff022, cRad * prog, edgeAlpha, 0.96, urgentCol, 3)
													if showTimers then
														local rem = math.max(0, info.End - nowClock)
														_abDrawLabel(pos + Vector3.new(0, 1.5, 0), string.format("%.1fs", rem), rem < 0.6 and urgentCol or _abColor)
													end
												end
											end
											_abAddDodge(pos, cRad, false, false, "Crab Coconuts", nil, false, nil, _crabCocoMargin)
										end
									end
								end
								if _isCrabFight or next(t18.cococrab) ~= nil or u65 == "Coconut Field" then
									for disk in t18.crabcocodisk do
										if typeof(disk) == "Instance" and disk.Parent and disk:IsA("BasePart") then
											if _abWithinDistSq(disk.Position, myPos, maxDistSq) then
												local dMax = math.max(disk.Size.X, disk.Size.Z)
												if disk:IsA("Part") and disk.Shape == Enum.PartType.Cylinder then
													dMax = math.max(disk.Size.X, disk.Size.Y, disk.Size.Z)
												end
												local dRad = math.max(20, dMax * 0.5)
												if showHit and allowCocoVis then
													_abDrawRing(disk.Position + _abOff012, dRad, edgeAlpha, fillAlpha, _abColor)
												end
												_abAddDodge(disk.Position, dRad, false, false, "Crab Coconuts", nil, false, nil, _crabCocoMargin)
											end
										else
											t18.crabcocodisk[disk] = nil
										end
									end
								end
							end
							local allowDiskVis = _abAllowed("Warning Disks")
							if showHit or showAvoidESP or smartDodge or safeTokens then
								for k, r in t18.avoid do
									if typeof(k) == "Vector3" and type(r) == "number" and _abWithinDistSq(k, myPos, maxDistSq) then
										local drawR =(r == 8) and 5 or r
										if showHit and allowDiskVis then
											_abDrawRing(k + _abOff012, drawR, edgeAlpha, fillAlpha, _abColor)
										end
										_abAddDodge(k, drawR, false, false, "Warning Disks")
									elseif typeof(k) == "Instance" and not t18.spinner[k] and k.Parent and k:IsA("BasePart") and _abWithinDistSq(k.Position, myPos, maxDistSq) then
										local br = math.max(1.5, math.max(k.Size.X, k.Size.Z) * 0.5)
										if showHit and allowDiskVis then
											local isRound = (k:IsA("Part") and (k.Shape == Enum.PartType.Cylinder or k.Shape == Enum.PartType.Ball)) or (math.abs(k.Size.X - k.Size.Z) < 1.5 and k.Size.Y < 2.2)
											if isRound then
												_abDrawRing(k.Position + _abOff012, br, edgeAlpha, fillAlpha, _abColor)
											else
												_abDrawWireBox(k.CFrame, k.Size, edgeAlpha, fillAlpha, _abColor, 0.06)
											end
										end
										_abAddDodge(k.Position, br, false, false, "Warning Disks", nil, false, k.CFrame)
									end
								end
							end
							local allowMobVis = _abAllowed("Mobs")
							local tbNearestPos, tbNearestDistSq = nil, math.huge
							if showHit or showPred or showAvoidESP or smartDodge or safeTokens or showMobDodgeCyl then
								for mob in t18.mob do
									if typeof(mob) == "Instance" and mob.Parent then
										local cf, sz, realRad, rootPart, boxSrc, hitParts = _abGetMobBox(mob)
										if cf and _abWithinDistSq(cf.Position, myPos, maxDistSq) then
											local dmgR = _abGetRealAttackRadius(mob, realRad)
											local fy = _abGetFloorY(mob, cf, sz, nowClock)
											local floorCenter = Vector3.new(cf.Position.X, fy, cf.Position.Z)
											local mobCylR = math.max(2.0, dmgR + dodgeMargin)
											if showMobDodgeCyl then
												_abDrawMobTallCyl(floorCenter, fy, mobCylR)
											end
											if showHit and allowMobVis then
												_abDrawCylinderZone(floorCenter, fy, math.clamp(sz.Y * 0.4, 1.4, 3.0), dmgR, edgeAlpha, 0.94, _abColor)
											end
											local pp =(showPred or smartDodge or safeTokens) and _abPredict(mob, floorCenter, math.min(dmgR, 12), nowClock, predSec, fillAlpha, edgeAlpha, rootPart, nil, showPred and allowMobVis, 55, 14) or nil
											local canJumpMob = false
											local mobCat = _abResolveMobCat(mob)
											if hitParts and (boxSrc == "explicit" or boxSrc == "touch" or boxSrc == "cantouch") then
												_abAddLiveHitParts(hitParts, fy, true, mobCat)
												_abAddDodge(floorCenter, dmgR, true, canJumpMob, mobCat, nil, false, cf)
											else
												_abAddBoxDodge(cf, sz, fy, true, mobCat, nil)
												if dmgR > realRad + 0.5 then
													_abAddDodge(floorCenter, dmgR, true, canJumpMob, mobCat, nil, false, cf)
												end
											end
											-- Enforce cylinder keep-out / active run-out for mobs when avoidmobs or cylinder is enabled
											if cb and (cb.avoidmobs or showMobDodgeCyl) and not (curTask == "mobs") then
												local mrx, mrz = myPos.X - floorCenter.X, myPos.Z - floorCenter.Z
												local mdSq = mrx * mrx + mrz * mrz
												if mdSq < mobCylR * mobCylR then
													local md = math.sqrt(mdSq)
													local pushW = math.max(1.35, ((mobCylR - md) / mobCylR) + 0.9)
													if md > 0.05 then
														dodgeX += (mrx / md) * pushW
														dodgeZ += (mrz / md) * pushW
													else
														dodgeX += pushW
													end
													dodgeHit = true
												end
											end
											_abApplyCustomParts(mobCat, floorCenter, cf, true)
											if pp then
												_abAddDodge(pp, dmgR * 0.9, true, canJumpMob, mobCat, nil, false, cf)
											end
											_abRecordPredMob(mob, floorCenter, dmgR, false)
										end
									else
										t18.mob[mob] = nil
									end
								end
								for _, grpKey in ipairs(_abBossGroups) do
									local tbl = t18[grpKey]
									if tbl then
										local isStick = grpKey == "stickbug"
										local isTunnelBearGrp = grpKey == "tunnelbear"
										local isFastBoss = grpKey == "windymob" or grpKey == "vicious" or grpKey == "viciousgifted" or grpKey == "aphid"
										local bossDodgePad = isTunnelBearGrp and 10 or 5
										for mob, meta in tbl do
											local target = typeof(mob) == "Instance" and mob or (type(meta) == "table" and meta.root)
											local cf, sz, realRad, rootPart, bBoxSrc, bHitParts = _abGetMobBox(target)
											if cf and _abWithinDistSq(cf.Position, myPos, maxDistSq) then
												local isNymph = isStick and typeof(target) == "Instance" and string.find(target.Name, "Nymph", 1, true) ~= nil
												local dmgR = _abGetRealAttackRadius(target, realRad)
												local fy = _abGetFloorY(target, cf, sz, nowClock)
												local floorCenter = Vector3.new(cf.Position.X, fy, cf.Position.Z)
												if isTunnelBearGrp then
													local dx, dz = floorCenter.X - myPos.X, floorCenter.Z - myPos.Z
													local dsq = dx * dx + dz * dz
													if dsq < tbNearestDistSq then
														tbNearestDistSq = dsq
														tbNearestPos = floorCenter
													end
												end
												if showHit and allowMobVis then
													local cylH = isNymph and 1.6 or math.clamp(sz.Y * 0.35, 2.2, 5.0)
													_abDrawCylinderZone(floorCenter, fy, cylH, dmgR, edgeAlpha, 0.93, _abColor)
												end
												local pp = nil
												if showPred or smartDodge or safeTokens then
													local pRad = isNymph and math.clamp(dmgR, 3.0, 8.5) or math.clamp(dmgR, 2.5, 16.0)
													local spdCap = isFastBoss and 65 or (isNymph and 48 or 45)
													local stepCap = isFastBoss and 16 or (isNymph and 13 or 12)
													pp = _abPredict(target, floorCenter, pRad, nowClock, predSec, fillAlpha, edgeAlpha, rootPart, nil, showPred and allowMobVis, spdCap, stepCap)
												end
												local bossCat = _abBossCatMap[grpKey]
												if grpKey == "stickbug" then
													bossCat = isNymph and "Stick Nymph" or "Stick Bug"
												elseif grpKey == "vicious" then
													local isGifted = (type(meta) == "table" and meta.gifted == true) or (typeof(target) == "Instance" and string.find(target.Name, "Gifted", 1, true) ~= nil)
													bossCat = isGifted and "Gifted Vicious Bee" or "Vicious Bee"
												end
												bossCat = bossCat or "Other Mobs"
												local _sbCfgAb = t12 and t12.stickbug
												local _sbPadMain = bossDodgePad
												local _sbPadPred = bossDodgePad * 0.6
												if grpKey == "stickbug" and _sbCfgAb then
													if isNymph then
														local nd = tonumber(_sbCfgAb.nymphDist)
														if nd then
															_sbPadMain = math.clamp(nd - dmgR, 1.5, 28)
															_sbPadPred = math.clamp(_sbPadMain * 0.72, 1.0, 22)
														else
															_sbPadMain, _sbPadPred = 3.5, 2.5
														end
													else
														local sbd = tonumber(_sbCfgAb.sbDist)
														if sbd then
															_sbPadMain = math.clamp(sbd - dmgR, 2.5, 32)
															_sbPadPred = math.clamp(_sbPadMain * 0.6, 1.5, 24)
														end
													end
												elseif isNymph then
													_sbPadMain, _sbPadPred = 3.5, 2.5
												end
												_abAddDodge(floorCenter, dmgR + _sbPadMain, true, false, bossCat, nil, false, cf)
												if bHitParts and (bBoxSrc == "explicit" or bBoxSrc == "touch" or bBoxSrc == "cantouch") then
													_abAddLiveHitParts(bHitParts, fy, true, bossCat, isNymph and math.max(dodgeMargin - 1, 2) or dodgeMargin)
												end
												_abApplyCustomParts(bossCat, floorCenter, cf, true)
												if pp then
													_abAddDodge(pp, dmgR * 0.95 + _sbPadPred, true, false, bossCat, nil, false, cf)
												end
												_abRecordPredMob(target, floorCenter, dmgR, isNymph)
											end
										end
									end
								end
								if t18.mondo and typeof(t18.mondo) == "Instance" and t18.mondo.Parent then
									local cf, sz, realRad, rootPart, mBoxSrc, mHitParts = _abGetMobBox(t18.mondo)
									if cf and _abWithinDistSq(cf.Position, myPos, maxDistSq) then
										local dmgR = _abGetRealAttackRadius(t18.mondo, realRad)
										local fy = _abGetFloorY(t18.mondo, cf, sz, nowClock)
										local floorCenter = Vector3.new(cf.Position.X, fy, cf.Position.Z)
										_mondoCenterPos = floorCenter
										local _mBodyR = math.clamp(dmgR + 2.0, 14.0, 22.0)
										local _mMargin = (curTask == "mondo" or u65 == "Mountain Top Field") and 7.5 or dodgeMargin
										_mondoSafeRad = _mBodyR + _mMargin
										if showHit and allowMobVis then
											_abDrawCylinderZone(floorCenter, fy, math.clamp(sz.Y * 0.38, 2.2, 4.5), dmgR, edgeAlpha, 0.93, _abColor)
										end
										local pp =(showPred or smartDodge or safeTokens) and _abPredict(t18.mondo, floorCenter, math.clamp(dmgR, 3, 14), nowClock, predSec, fillAlpha, edgeAlpha, rootPart, nil, showPred and allowMobVis, 85, 20) or nil
										_abAddDodge(floorCenter, _mBodyR, true, false, "Mondo Chick", nil, false, cf, _mMargin)
										if mHitParts and (mBoxSrc == "explicit" or mBoxSrc == "touch" or mBoxSrc == "cantouch") then
											_abAddLiveHitParts(mHitParts, fy, true, "Mondo Chick", math.min(_mMargin, 6.5))
										end
										_abApplyCustomParts("Mondo Chick", floorCenter, cf, true)
										if pp then
											_abAddDodge(pp, math.clamp(dmgR * 0.85, 11.0, 18.0), true, false, "Mondo Chick", nil, false, cf, math.min(_mMargin, 6.5))
										end
										_abRecordPredMob(t18.mondo, floorCenter, dmgR, false)
									end
								end
								if showHit or showAvoidESP or smartDodge or safeTokens then
									for g, gVal in t18.grenades do
										if typeof(g) == "Instance" and g.Parent and g:IsA("BasePart") then
											if _abWithinDistSq(g.Position, myPos, maxDistSq) then
												_abAddDodge(g.Position, 15, false, false, "Grenades", nil, false, g.CFrame)
												if showHit then
													_abDrawRing(g.Position + _abOff015, 15, edgeAlpha, fillAlpha, _abColor)
													if showTimers then
														local t0 = type(gVal) == "number" and gVal or _abGrenadeTime[g]
														if not t0 then
															t0 = nowClock
															_abGrenadeTime[g] = t0
														end
														local rem = math.max(0, 2.0 -(nowClock - t0))
														_abDrawLabel(g.Position + Vector3.new(0, 1.8, 0), string.format("GREN %.1fs", rem), rem < 0.7 and urgentCol or _abColor)
													end
												end
											end
										else
											t18.grenades[g] = nil
										end
									end
									for saw in t18.cogsaw do
										local cf, sz, realRad = _abGetBounds(saw)
										local sp = cf and cf.Position or _abGetPos(saw)
										if sp and _abWithinDistSq(sp, myPos, maxDistSq) then
											local sRad = math.clamp(realRad or 8, 3, 12)
											if showHit then
												if cf and sz then
													_abDrawWireBox(cf, sz, edgeAlpha, fillAlpha, _abColor, 0.06)
												else
													_abDrawRing(sp + _abOff015, sRad, edgeAlpha, fillAlpha, _abColor)
												end
											end
											if cf and sz then
												_abAddBoxDodge(cf, sz, sp.Y, false, "Cog Saw", nil)
											else
												_abAddDodge(sp, sRad, false, false, "Cog Saw", nil, false, cf)
											end
										end
									end
									if t18.snowballs then
										for sb, sbAt in t18.snowballs do
											if typeof(sb) == "Instance" and sb.Parent then
												local scf, ssz, sRad = _abGetBounds(sb)
												local sp = scf and scf.Position or _abGetPos(sb)
												if sp and _abWithinDistSq(sp, myPos, maxDistSq) then
													local ballR = math.clamp(sRad or 7.5, 4.0, 16.0)
													local vp = sb:IsA("BasePart") and sb or (sb:IsA("Model") and (sb.PrimaryPart or sb:FindFirstChildWhichIsA("BasePart", true))) or nil
													local bpp = (smartDodge or safeTokens) and _abPredict(sb, sp, ballR, nowClock, math.max(predSec * 0.6, 0.4), fillAlpha, edgeAlpha, vp, nil, false, 110, 28) or nil
													_abAddDodge(sp, ballR, false, false, "Snowbear", "Snowball", false, scf)
													if bpp then
														_abAddDodge(bpp, ballR * 0.9, false, false, "Snowbear", "SnowballPred", false, scf)
													end
												elseif type(sbAt) == "number" and (nowClock - sbAt) > 6.0 then
													t18.snowballs[sb] = nil
												end
											else
												t18.snowballs[sb] = nil
											end
										end
									end
									if t18.spikes then
										for spk, spkAt in t18.spikes do
											if typeof(spk) == "Instance" and spk.Parent then
												local scf, ssz, sRad = _abGetBounds(spk)
												local sp = scf and scf.Position or _abGetPos(spk)
												if sp and _abWithinDistSq(sp, myPos, maxDistSq) then
													local spikeR = math.clamp(sRad or 7.5, 4.5, 16.0)
													if scf and ssz then
														_abAddBoxDodge(scf, ssz, sp.Y, false, "Vicious Bee", "Spike")
													end
													_abAddDodge(sp, spikeR, false, false, "Vicious Bee", "Spike", false, scf)
												elseif type(spkAt) == "number" and (nowClock - spkAt) > 5.0 then
													t18.spikes[spk] = nil
												end
											else
												t18.spikes[spk] = nil
											end
										end
									end
								end
								for _, fk in ipairs(_abFlyingGroups) do
									local ft = t18[fk]
									if ft then
										local flyCat = _abFlyingCatMap[fk] or "Other Mobs"
										for _, ent in ft do
											local entInst = type(ent) == "table" and ent.Part or (typeof(ent) == "Instance" and ent or nil)
											local cf, sz, realRad, _, fBoxSrc, fHitParts = _abGetMobBox(entInst)
											local ep = cf and cf.Position or _abGetPos(ent)
											if ep and _abWithinDistSq(ep, myPos, maxDistSq) then
												local fRad = math.clamp(realRad or 5, 2.5, 12)
												if fHitParts and (fBoxSrc == "explicit" or fBoxSrc == "touch" or fBoxSrc == "cantouch") then
													_abAddLiveHitParts(fHitParts, ep.Y, true, flyCat)
												end
												_abAddDodge(ep, fRad, true, false, flyCat, nil, false, cf)
												_abApplyCustomParts(flyCat, ep, cf, true)
												if showHit then
													_abDrawRing(ep + _abOff015, fRad, edgeAlpha, fillAlpha, _abColor)
												end
												if showPred or smartDodge or safeTokens then
													local nxt = type(ent) == "table" and ent.Moving and ent.PosNext or nil
													local vp = type(ent) == "table" and ent.Part or (typeof(ent) == "Instance" and ent:FindFirstChild("Body") or nil)
													local fpp = _abPredict(ent, ep, fRad, nowClock, predSec, fillAlpha, edgeAlpha, vp, nxt, showPred, 70, 18)
													if fpp then
														_abAddDodge(fpp, fRad * 0.9, true, false, flyCat, "Pred", false, cf)
													end
												end
											end
										end
									end
								end
							end
							if showTraps or showAvoidESP or smartDodge or safeTokens then
								for trap in t18.traps do
									if typeof(trap) == "Instance" and trap.Parent then
										local cf, sz = _abGetBounds(trap)
										local tp = cf and cf.Position or _abGetPos(trap)
										if tp and _abWithinDistSq(tp, myPos, maxDistSq) then
											if showTraps then
												_abDrawRing(tp + _abOff018, trapRad, edgeAlpha, fillAlpha, _abTrapColor)
												if showTimers then
													_abDrawLabel(tp + Vector3.new(0, 2.0, 0), "TRAP", _abTrapColor)
												end
											end
											if cf and sz and math.max(sz.X, sz.Z) > trapRad * 1.4 then
												_abAddBoxDodge(cf, sz, tp.Y, false, "Traps", nil)
											else
												_abAddDodge(tp, trapRad, false, false, "Traps", nil, false, cf)
											end
										end
									else
										t18.traps[trap] = nil
									end
								end
								if t18.antfire and next(t18.antfire) ~= nil then
									for afObj in t18.antfire do
										if typeof(afObj) == "Instance" and afObj.Parent then
											local ap = _abGetPos(afObj)
											if ap and _abWithinDistSq(ap, myPos, maxDistSq) then
												_abAddDodge(ap, 5.0, false, false, "Traps", "Fire")
											end
										else
											t18.antfire[afObj] = nil
										end
									end
								end
								for totem in t18.totems do
									if typeof(totem) == "Instance" and totem.Parent then
										local cf = _abGetBounds(totem)
										local tp = cf and cf.Position or _abGetPos(totem)
										if tp and _abWithinDistSq(tp, myPos, maxDistSq) then
											if showTraps then
												_abDrawRing(tp + _abOff018, trapRad, edgeAlpha, fillAlpha, _abTrapColor)
											end
										end
									end
								end
								local charTrap = Character and Character:FindFirstChild("Splinter Trap")
								if charTrap then
									local ctp = _abGetPos(charTrap)
									if ctp and ((ctp.X - myPos.X) ^ 2 + (ctp.Z - myPos.Z) ^ 2) > 2.25 then
										_abAddDodge(ctp, math.max(trapRad, 10.0), false, false, "Traps", "Splinter Trap")
									end
									if showTraps then
										_abDrawRing((ctp or myPos) + _abOff020, trapRad, edgeAlpha, fillAlpha, _abTrapColor)
										if showTimers then
											_abDrawLabel((ctp or myPos) + Vector3.new(0, 2.6, 0), "SPLINTER", _abTrapColor)
										end
									end
								end
							end
							local _curTaskName = t1.task1 and t1.task1.name
							local _isCombatNow = _curTaskName == "stickbug" or _curTaskName == "crab" or _curTaskName == "mondo" or _curTaskName == "vicious" or _curTaskName == "snowbear" or _curTaskName == "commando" or _curTaskName == "roboparty" or _curTaskName == "antchallenge" or _curTaskName == "tunnelbear" or _curTaskName == "kingbeetle" or _curTaskName == "stumpsnail" or _curTaskName == "mobs" or _curTaskName == "windymob" or _curTaskName == "rare"
							local function _abIsPtSafeLive(px, pz, extraPad)
								local pad = extraPad or 0
								for pi = 1, _abDodgePointCount do
									local tp = _abDodgePoints[pi]
									local sr = tp.r + (tp.m ~= nil and tp.m or dodgeMargin) + pad
									local dx, dz = px - tp.x, pz - tp.z
									if (dx * dx + dz * dz) < (sr * sr) then return false end
								end
								return true
							end
							local function _abIsPathSafeLive(ax, az, bx, bz, extraPad)
								for s = 1, 4 do
									local f = s * 0.25
									if not _abIsPtSafeLive(ax + (bx - ax) * f, az + (bz - az) * f, extraPad) then
										return false
									end
								end
								return true
							end
							_G._AtlasIsHazardSafePt = function(pt, extraPad)
								if not pt then return false end
								return _abIsPtSafeLive(pt.X, pt.Z, extraPad)
							end
							_G._AtlasIsHazardPathSafe = function(fromPos, toPos, extraPad)
								if not fromPos or not toPos then return false end
								return _abIsPathSafeLive(fromPos.X, fromPos.Z, toPos.X, toPos.Z, extraPad)
							end
							local safeTokPos, safeTokName, safeTokReason = nil, nil, nil
							local collectedThisTick = false
							if safeTokens and Humanoid and Humanoid.Health > 0 and t1.status ~= "convert" and t1.status ~= "hive" and (_isCombatNow or _abPredMobCount > 0 or _abHazardCount > 0 or _abActiveSpinnerCount > 0) then
								local okTok, pTok, nTok, _, rTok = pcall(_abFindSafeCombatToken, myPos, 58, safeCbMargin)
								if okTok and pTok then
									safeTokPos, safeTokName, safeTokReason = pTok, nTok, rTok
								end
							end
							local tokDirX, tokDirZ = 0, 0
							if safeTokPos then
								local tdx, tdz = safeTokPos.X - myPos.X, safeTokPos.Z - myPos.Z
								local tdm = math.sqrt(tdx * tdx + tdz * tdz)
								if tdm > 0.5 then
									tokDirX, tokDirZ = tdx / tdm, tdz / tdm
								end
							end
							if not _abFzFolder or not _abFzFolder.Parent then
								_abFzFolder = workspace:FindFirstChild("FlowerZones")
							end
							local fzFolderC = _abFzFolder
							if u65 ~= _abFzFieldName or (_abFzPartRef and not _abFzPartRef.Parent) then
								_abFzFieldName = u65
								_abFzPartRef = (u65 and fzFolderC and fzFolderC:FindFirstChild(u65)) or nil
							end
							local fzPartC = _abFzPartRef
							local hasFieldBounds = fzPartC and fzPartC:IsA("BasePart") or false
							local fpC, halfXC, halfZC
							local inFieldBounds = false
							if hasFieldBounds then
								fpC = fzPartC.Position
								local fsC = fzPartC.Size
								halfXC, halfZC = math.max(fsC.X * 0.5 - 3, 1), math.max(fsC.Z * 0.5 - 3, 1)
								inFieldBounds =(math.abs(myPos.X - fpC.X) <= halfXC + 5 and math.abs(myPos.Z - fpC.Z) <= halfZC + 5)
							end
							local _sbOwnsDodgeNow = (_curTaskName == "stickbug" and t18 and t18._sbDodgeActive == true and (nowClock - (t18._sbDodgeAt or 0)) < 0.35)
							if smartDodge and dodgeHit and not _sbOwnsDodgeNow and Humanoid and Humanoid.Health > 0 then
								local insideAny = false
								local insideCore = false
								local nearestC0 = math.huge
								local nearestIdx = nil
								for pi = 1, _abDodgePointCount do
									local tp = _abDodgePoints[pi]
									local sr = tp.r + (tp.m ~= nil and tp.m or dodgeMargin)
									local d0 = math.sqrt((myPos.X - tp.x) ^ 2 + (myPos.Z - tp.z) ^ 2)
									local c0 = d0 - sr
									if c0 < nearestC0 then
										nearestC0 = c0
										nearestIdx = pi
									end
									if c0 < 0 then
										insideAny = true
									end
									if d0 < tp.r then
										insideCore = true
									end
								end
								if not insideAny then
									_abEscapeDir = nil
									_abEscapeAt = 0
								end
								local mag = math.sqrt(dodgeX * dodgeX + dodgeZ * dodgeZ)
								local baseX, baseZ
								if mag > 0.01 then
									baseX, baseZ = dodgeX / mag, dodgeZ / mag
								elseif insideAny and _abEscapeDir then
									baseX, baseZ = _abEscapeDir.X, _abEscapeDir.Z
								elseif nearestIdx then
									local p0 = _abDodgePoints[nearestIdx]
									local rx0, rz0 = myPos.X - p0.x, myPos.Z - p0.z
									local d0 = math.sqrt(rx0 * rx0 + rz0 * rz0)
									if d0 > 0.05 then
										if insideAny then
											baseX, baseZ = rx0 / d0, rz0 / d0
										else
											baseX, baseZ = -rz0 / d0, rx0 / d0
										end
									else
										baseX, baseZ = 1, 0
									end
								else
									baseX, baseZ = 1, 0
								end
								local keepEsc = insideAny and _abEscapeDir ~= nil and (nowClock - _abEscapeAt) < 0.45
								local dirX, dirZ = baseX, baseZ
								local s1, s2, s3 = 4.0, 8.5, math.clamp(dodgeMargin + 6.5, 10, 16)
								local baseAng = math.atan2(baseZ, baseX)
								local bestScore = -math.huge
								local prevEscScore = -math.huge
								local prevEscDelta = -math.huge
								local _mOrbitX, _mOrbitZ = 0, 0
								local _hasMondoOrbit = false
								if _mondoCenterPos and (_curTaskName == "mondo" or u65 == "Mountain Top Field") then
									local mrx, mrz = myPos.X - _mondoCenterPos.X, myPos.Z - _mondoCenterPos.Z
									local md = math.sqrt(mrx * mrx + mrz * mrz)
									if md > 0.2 and md < (_mondoSafeRad + 14) then
										local nxM, nzM = mrx / md, mrz / md
										_mOrbitX, _mOrbitZ = -nzM * _abOrbitSign, nxM * _abOrbitSign
										if _abLastDodgeDir then
											local dLeft = (_mOrbitX * _abLastDodgeDir.X + _mOrbitZ * _abLastDodgeDir.Z)
											if dLeft < -0.35 then
												_abOrbitSign = -_abOrbitSign
												_mOrbitX, _mOrbitZ = -_mOrbitX, -_mOrbitZ
											end
										end
										_hasMondoOrbit = true
									end
								end
								local _dodgeCands = {}
								for si = 0, 15 do
									local ang = baseAng + si * (math.pi * 0.125)
									local cx, cz = math.cos(ang), math.sin(ang)
									local nx1, nz1 = myPos.X + cx * s1, myPos.Z + cz * s1
									local nx2, nz2 = myPos.X + cx * s2, myPos.Z + cz * s2
									local nx3, nz3 = myPos.X + cx * s3, myPos.Z + cz * s3
									local worstClr = 40
									local endClr = 40
									local enterPen = 0
									local escGain = 0
									for pi = 1, _abDodgePointCount do
										local tp = _abDodgePoints[pi]
										local sr = tp.r + (tp.m ~= nil and tp.m or dodgeMargin)
										local c0 = math.sqrt((myPos.X - tp.x) ^ 2 + (myPos.Z - tp.z) ^ 2) - sr
										local c1 = math.sqrt((nx1 - tp.x) ^ 2 + (nz1 - tp.z) ^ 2) - sr
										local c2 = math.sqrt((nx2 - tp.x) ^ 2 + (nz2 - tp.z) ^ 2) - sr
										local c3 = math.sqrt((nx3 - tp.x) ^ 2 + (nz3 - tp.z) ^ 2) - sr
										local minC = math.min(c1, c2, c3)
										if minC < worstClr then worstClr = minC end
										if c3 < endClr then endClr = c3 end
										if c0 < 0 then
											-- Already inside this circle: reward outward escape progress instead of flat-penalizing all directions
											escGain += (c1 - c0) * 6.5 + (c2 - c0) * 3.8 + (c3 - c0) * 1.8
											if c1 >= 0 then
												escGain += 12.0
											elseif c2 >= 0 then
												escGain += 7.0
											elseif c3 >= 0 then
												escGain += 3.5
											end
											if c1 < c0 - 0.05 then
												enterPen += (c0 - c1) * 14.0
											end
											if c2 < c0 - 0.05 then
												enterPen += (c0 - c2) * 8.0
											end
										elseif c0 < 3.0 and c1 < c0 - 0.1 then
											enterPen += (c0 - c1) * 16.0
										elseif minC < 0 then
											enterPen += (-minC) * 10.0 + 18.0
										end
									end
									local score = math.min(worstClr, 16) * 2.2 + math.min(endClr, 18) * 1.4 + (cx * baseX + cz * baseZ) * 2.4 + escGain - enterPen
									if keepEsc then
										local dotEsc = cx * _abEscapeDir.X + cz * _abEscapeDir.Z
										score += dotEsc * 3.2
									end
									if _abLastDodgeDir and not insideCore then
										local dotPrev = cx * _abLastDodgeDir.X + cz * _abLastDodgeDir.Z
										if dotPrev > 0 and worstClr >= -0.5 then
											score += dotPrev * 2.4
										end
									end
									if _hasMondoOrbit and not insideCore then
										score += (cx * _mOrbitX + cz * _mOrbitZ) * 4.2
									end
									if not insideAny and safeTokPos and worstClr >= 1.5 then
										score += (cx * tokDirX + cz * tokDirZ) * 3.5
									end
									if inFieldBounds then
										local ox = math.abs(nx3 - fpC.X) - halfXC
										local oz = math.abs(nz3 - fpC.Z) - halfZC
										if insideAny then
											-- Soften border penalty while trapped so the player can step past the field edge to exit the circle
											if ox > 0 then score -= ox * 0.4 + 1.0 end
											if oz > 0 then score -= oz * 0.4 + 1.0 end
										elseif _isCrabFight or _isCombatNow or autoActive then
											if ox > 0 then score -= ox * 1.2 + 3 end
											if oz > 0 then score -= oz * 1.2 + 3 end
										else
											if ox > 0 then score -= ox * 2.2 + 8 end
											if oz > 0 then score -= oz * 2.2 + 8 end
										end
									end
									_dodgeCands[#_dodgeCands + 1] = { x = cx, z = cz, s = score }
									if score > bestScore then
										bestScore = score
										dirX, dirZ = cx, cz
									end
								end
								-- Wall/corner check: avoid running straight into walls/fences while dodging
								if #_dodgeCands > 1 and (insideAny or _hasMondoOrbit or autoActive) then
									local rDirty = (_abDodgeRayLastChar ~= Character) or (_abDodgeRayLastFld ~= _abFolder)
									for ei = 1, 5 do
										local ref = _abDodgeExclRefs[ei]
										if not ref or not ref.Parent then
											ref = workspace:FindFirstChild(_abDodgeExclNames[ei])
											if ref ~= _abDodgeExclRefs[ei] then
												_abDodgeExclRefs[ei] = ref
												rDirty = true
											end
										end
									end
									if rDirty then
										_abDodgeRayLastChar = Character
										_abDodgeRayLastFld = _abFolder
										table.clear(_abDodgeRayFilter)
										for ei = 1, 5 do
											local ref = _abDodgeExclRefs[ei]
											if ref then _abDodgeRayFilter[#_abDodgeRayFilter + 1] = ref end
										end
										if Character then _abDodgeRayFilter[#_abDodgeRayFilter + 1] = Character end
										if _abFolder then _abDodgeRayFilter[#_abDodgeRayFilter + 1] = _abFolder end
										_abDodgeRayParams.FilterDescendantsInstances = _abDodgeRayFilter
									end
									table.sort(_dodgeCands, function(a, b) return a.s > b.s end)
									local rayOrig = Vector3.new(myPos.X, myPos.Y + 1.0, myPos.Z)
									local pickedClear = false
									for ci = 1, math.min(6, #_dodgeCands) do
										local cand = _dodgeCands[ci]
										local okR, hitR = pcall(workspace.Raycast, workspace, rayOrig, Vector3.new(cand.x * 8.0, 0, cand.z * 8.0), _abDodgeRayParams)
										if not (okR and hitR and hitR.Distance < 5.5) then
											dirX, dirZ = cand.x, cand.z
											pickedClear = true
											break
										end
									end
									if not pickedClear then
										_abOrbitSign = -_abOrbitSign
									end
								end
								-- Detect stuck against a wall/corner while dodging and flip orbit side immediately
								if _abWasDodging and Humanoid.FloorMaterial ~= Enum.Material.Air then
									if not _abDodgeStuckPos then
										_abDodgeStuckPos = myPos
										_abDodgeStuckAt = nowClock
									elseif (nowClock - _abDodgeStuckAt) >= 0.14 then
										local mvD = Vector3.new(myPos.X - _abDodgeStuckPos.X, 0, myPos.Z - _abDodgeStuckPos.Z).Magnitude
										_abDodgeStuckPos = myPos
										_abDodgeStuckAt = nowClock
										if mvD < 0.35 then
											_abOrbitSign = -_abOrbitSign
											_abEscapeDir = nil
											_abEscapeAt = 0
											dirX, dirZ = -dirZ, dirX
										end
									end
								else
									_abDodgeStuckPos = myPos
									_abDodgeStuckAt = nowClock
								end
								if insideAny and _abEscapeDir and (nowClock - _abEscapeAt) < 0.30 then
									local ex, ez = _abEscapeDir.X, _abEscapeDir.Z
									local enx1, enz1 = myPos.X + ex * s1, myPos.Z + ez * s1
									local enx2, enz2 = myPos.X + ex * s2, myPos.Z + ez * s2
									local enx3, enz3 = myPos.X + ex * s3, myPos.Z + ez * s3
									local okKeep = true
									prevEscDelta = 0
									for pi = 1, _abDodgePointCount do
										local tp = _abDodgePoints[pi]
										local sr = tp.r + (tp.m ~= nil and tp.m or dodgeMargin)
										local c0 = math.sqrt((myPos.X - tp.x) ^ 2 + (myPos.Z - tp.z) ^ 2) - sr
										local c1 = math.sqrt((enx1 - tp.x) ^ 2 + (enz1 - tp.z) ^ 2) - sr
										if c0 < 0 then
											prevEscDelta += (c1 - c0)
											if c1 < c0 - 0.1 then
												okKeep = false
												break
											end
										elseif c1 < 0 then
											okKeep = false
											break
										end
									end
									local bnx1, bnz1 = myPos.X + dirX * s1, myPos.Z + dirZ * s1
									local bestDelta = 0
									for pi = 1, _abDodgePointCount do
										local tp = _abDodgePoints[pi]
										local sr = tp.r + (tp.m ~= nil and tp.m or dodgeMargin)
										local c0 = math.sqrt((myPos.X - tp.x) ^ 2 + (myPos.Z - tp.z) ^ 2) - sr
										local c1 = math.sqrt((bnx1 - tp.x) ^ 2 + (bnz1 - tp.z) ^ 2) - sr
										if c0 < 0 then
											bestDelta += (c1 - c0)
										end
									end
									if okKeep and prevEscDelta > 0.15 and (bestDelta - prevEscDelta) < 1.2 then
										dirX, dirZ = ex, ez
									end
								end
								local allowJump = (not autoActive or autoProf.jump == true) and (cb and cb.smartdodgejump == true)
								local wantJump = allowJump and dodgeJumpUrgent
								if tbNearestPos and myPos.X >= 385 and myPos.X <= 575 and myPos.Z >= -75 and myPos.Z <= -20 then
									local safeZ = (tbNearestPos.Z > -48) and -59 or -37
									local trappedLeft = (myPos.X <= 425 and tbNearestPos.X > myPos.X)
									local trappedRight = (myPos.X >= 531 and tbNearestPos.X < myPos.X)
									local tx, tz
									if trappedLeft or trappedRight then
										if math.abs(myPos.Z - tbNearestPos.Z) < 13 and math.abs(myPos.Z - safeZ) > 4.5 then
											tx, tz = myPos.X, safeZ
										else
											tx, tz = trappedLeft and 553 or 403, safeZ
										end
									else
										tx, tz = (myPos.X >= tbNearestPos.X) and 553 or 403, safeZ
									end
									local dxT, dzT = tx - myPos.X, tz - myPos.Z
									local mT = math.sqrt(dxT * dxT + dzT * dzT)
									if mT > 0.1 then
										dirX, dirZ = dxT / mT, dzT / mT
									end
								end
								local dVec = Vector3.new(dirX, 0, dirZ)
								if insideAny then
									_abEscapeDir = dVec
									_abEscapeAt = nowClock
								end
								_abLastDodgeDir = dVec
								_abLastDodgeAt = nowClock
								_abLastDodgeJump = wantJump
								if (_isCrabFight or _isCombatNow or autoActive or insideAny or insideCore) and t1 and t1.context then
									t1.context.cancelled2 = true
								end
								Humanoid:Move(dVec, false)
								if wantJump and nowClock - _abLastJumpAt >= 0.36 and Humanoid.FloorMaterial ~= Enum.Material.Air then
									_abLastJumpAt = nowClock
									Humanoid.Jump = true
								end
								_abWasDodging = true
								_G.AtlasSmartDodgeActive = true
								_G.AtlasSmartDodgeDir = dVec
								_G.AtlasSmartDodgeAt = nowClock
								if safeTokPos and not insideAny then
									_abSafeTokenTarget = safeTokPos
									_abWasCollecting = true
									collectedThisTick = true
									_G.AtlasSafeTokenActive = true
									_G.AtlasSafeTokenDir = dVec
									_G.AtlasSafeTokenAt = nowClock
								else
									_abWasCollecting = false
									_G.AtlasSafeTokenActive = false
									_G.AtlasSafeTokenDir = nil
								end
							elseif _abWasDodging then
								_abWasDodging = false
								_abLastDodgeDir = nil
								_abLastDodgeAt = 0
								_abLastDodgeJump = false
								_abEscapeDir = nil
								_abEscapeAt = 0
								_abDodgeStuckPos = nil
								_abDodgeStuckAt = 0
								_G.AtlasSmartDodgeActive = false
								_G.AtlasSmartDodgeDir = nil
								_G.AtlasSmartDodgeAt = 0
							end
							if safeTokPos and not dodgeHit and not _sbOwnsDodgeNow and not (_G._AtlasCrabDodgeActive and (nowClock - (_G._AtlasCrabDodgeAt or 0) < 0.18)) and Humanoid and Humanoid.Health > 0 and _abIsPathSafeLive(myPos.X, myPos.Z, safeTokPos.X, safeTokPos.Z, 0) then
								_abSafeTokenTarget = safeTokPos
								collectedThisTick = true
								local dx, dz = safeTokPos.X - myPos.X, safeTokPos.Z - myPos.Z
								local dm = math.sqrt(dx * dx + dz * dz)
								if dm > 2.2 then
									local dirX, dirZ = dx / dm, dz / dm
									if inFieldBounds then
										local nx, nz = myPos.X + dirX * 4, myPos.Z + dirZ * 4
										if math.abs(nx - fpC.X) > halfXC then dirX = 0 end
										if math.abs(nz - fpC.Z) > halfZC then dirZ = 0 end
										local nm = math.sqrt(dirX * dirX + dirZ * dirZ)
										if nm > 0.01 then dirX, dirZ = dirX / nm, dirZ / nm else dirX, dirZ = 0, 0 end
									end
									if dirX ~= 0 or dirZ ~= 0 then
										local tokVec = Vector3.new(dirX, 0, dirZ)
										Humanoid:Move(tokVec, false)
										_abWasCollecting = true
										_G.AtlasSafeTokenActive = true
										_G.AtlasSafeTokenDir = tokVec
										_G.AtlasSafeTokenAt = nowClock
									end
								end
								if safeCbShow and (showHit or showPred) then
									_abDrawLine(Vector3.new(myPos.X, myPos.Y - 1.8, myPos.Z), Vector3.new(safeTokPos.X, safeTokPos.Y + 0.25, safeTokPos.Z), 0.22, edgeAlpha + 0.05, _abCombatCol)
									_abDrawRing(Vector3.new(safeTokPos.X, safeTokPos.Y + 0.22, safeTokPos.Z), 2.8, edgeAlpha, fillAlpha, _abCombatCol, 6)
									if showTimers and safeTokName then
										_abDrawLabel(safeTokPos + Vector3.new(0, 2.2, 0), (safeTokReason or "SAFE") .. ": " .. safeTokName, _abCombatCol)
									end
								end
							end
							if not collectedThisTick and _abWasCollecting then
								_abWasCollecting = false
								_abSafeTokenTarget = nil
								_G.AtlasSafeTokenActive = false
								_G.AtlasSafeTokenDir = nil
								_G.AtlasSafeTokenAt = 0
							end
							for i = _abUsed + 1, _abPrevUsed do
								local p = _abPool[i]
								if p and p.Parent then p.Transparency = 1 end
							end
							for i = _abRingUsed + 1, _abPrevRingUsed do
								local e = _abRingPool[i]
								if e and e.sg and e.sg.Parent then e.sg.Enabled = false end
							end
							for i = _abWireUsed + 1, _abPrevWireUsed do
								local e = _abWirePool[i]
								if e and e.sb and e.sb.Parent then e.sb.Visible = false end
							end
							for i = _abLabelUsed + 1, _abPrevLabelUsed do
								local e = _abLabelPool[i]
								if e and e.bb and e.bb.Parent then e.bb.Enabled = false end
							end
							if _abMobCylUsed < _abMobCylPrev then
								_abHideMobCyls(_abMobCylUsed + 1)
							end
							if not showMobDodgeCyl and #_abMobCylPool > 0 then
								_abClearMobCyls()
							end
							_abMobCylPrev = _abMobCylUsed
							_abPrevUsed, _abPrevRingUsed, _abPrevWireUsed, _abPrevLabelUsed = _abUsed, _abRingUsed, _abWireUsed, _abLabelUsed
							_abIdleTrimAt = 0
							if (#_abRingPool > _abRingUsed + 8 or #_abPool > _abUsed + 12 or #_abWirePool > _abWireUsed + 8 or #_abLabelPool > _abLabelUsed + 8) then
								local _nowActTrim = os.clock()
								if not _abFolder then
									_abTrimPools(0, 0, 0, 0)
								elseif (_nowActTrim - (_abFolder:GetAttribute("TrimAt") or 0)) >= 12.0 then
									_abFolder:SetAttribute("TrimAt", _nowActTrim)
									_abTrimPools(math.max(6, _abUsed + 4), math.max(4, _abRingUsed + 3), math.max(4, _abWireUsed + 3), math.max(4, _abLabelUsed + 3))
								end
							end
						end))
					end
				end)()
			end
			t10.puppyball = function(enabled)
				if enabled then
					for _, child in ipairs(workspace:GetChildren()) do
						if child.Name == "ReindeerBall" or child.Name == "TennisBall" then
							t18.puppyball[child] = true
						end
					end
					t10:Add("puppyball", workspace.ChildAdded:Connect(function(child)
						if (child.Name == "ReindeerBall" or child.Name == "TennisBall") and t18 then
							t18.puppyball[child] = true
						end
					end))
					t10:Add("puppyball2", workspace.ChildRemoved:Connect(function(child)
						if (child.Name == "ReindeerBall" or child.Name == "TennisBall") and t18 then
							t18.puppyball[child] = nil
						end
					end))
				else
					t10:Cancel("puppyball")
					t10:Cancel("puppyball2")
					if t18 and t18.puppyball then
						table.clear(t18.puppyball)
					end
				end
			end
			t10.rbcmobs = function(p166)
				local Function = _AtlasCore.SafeConnFn(Events.FlyingEntityMove.OnClientEvent)
				local Function2 = _AtlasCore.SafeConnFn(Events.FlyingEntityMoveToPart.OnClientEvent)
				local Function3 = _AtlasCore.SafeConnFn(Events.FlyingEntityCreate.OnClientEvent)
				local Function4 = _AtlasCore.SafeConnFn(Events.FlyingEntityDestroy.OnClientEvent)
				local new = (AtlasV2.Services.requireSafe(ReplicatedStorage.LocalFlyingEntity)).new
				if p166 and Function and Function2 and Function3 and Function4 and not isfunctionhooked(Function) then
					local v815 = os.clock()- 10
					hookfunction(Function, newcclosure(function(p167, p168, p169)
						local v816 = t11.FlyingEntitiesRaw[p167]
						if v816 and (v816.TypeName ~= "Bee" or not t12.antilag.bees) then
							v816:MoveTo(p168, p169)
							if os.clock()- v815 > 1 and (v816.TypeName == "Cogmower" or v816.TypeName == "Cogturret") and t1.status == "farm" and t1.task1.name == "rbc" then
								t1.context.cancelled2 = true
							end
						end
					end))
					hookfunction(Function2, newcclosure(function(p170, p171, p172, p173, p174, p175, p176, p177)
						local v817 = t11.FlyingEntitiesRaw[p170]
						if v817 and not (v817.TypeName == "Bee" and t12.antilag.bees) then
							if os.clock()- v815 > 1 and (v817.TypeName == "Cogmower" or v817.TypeName == "Cogturret") and t1.status == "farm" and t1.task1.name == "rbc" then
								t1.context.cancelled2 = true
								u60(t6.log, 2, v817.TypeName, p171, p172, p173, p174, p175, p176, p177)
							end
							v817:MoveToPart(p171, p172, p173, p174, p175, p176, p177)
						end
					end))
					hookfunction(Function3, newcclosure(function(p178, p179, p180, p181)
						local v818 = new(p178, p179, p180, p181)
						local TypeName = p181.TypeName
						if TypeName ~= "Bee" then
							local ClientParams = p181.ClientParams
							local v821 = TypeName == "Cogmower" and (ClientParams and (ClientParams.Gold and "goldcog" or ClientParams.Party and "partycog") or "cog") or TypeName == "Cogturret" and (ClientParams and ClientParams.Party and "partycogturret" or "cogturret") or TypeName == "Mechsquito" and (ClientParams and (ClientParams.Party and "partymech" or "mech") or "mech") or TypeName == "Mega Mechsquito" and (ClientParams and (ClientParams.Party and "partymegamech" or "megamech") or "megamech")
							if v821 then
								t18[v821][p178] = v818
								t18.rbcmap[p178] = v821
								if v821 == "goldcog" and _G._AtlasOnGoldCogSpawn then
									pcall(_G._AtlasOnGoldCogSpawn, p178, v818)
								end
							end
						end
					end))
					hookfunction(Function4, newcclosure(function(p182)
						local v822 = t11.FlyingEntitiesRaw[p182]
						if v822 then
							if v822.TypeName ~= "Bee" then
								local v823 = t18.rbcmap[p182]
								if v823 then
									t18[v823][p182] = nil
									t18.rbcmap[p182] = nil
									if v823 == "goldcog" and _G._AtlasOnGoldCogDestroy then
										pcall(_G._AtlasOnGoldCogDestroy, p182)
									end
								end
							end
							v822:Destroy()
						end
					end))
					t4[Function] = true
					t4[Function2] = true
					t4[Function3] = true
					t4[Function4] = true
					for _, v in ipairs({
							"LocalCogmowers",
							"LocalCogturrets",
							"LocalMechsquitos",
							"LocalMegaMechsquitos"
						}) do
						local v826 = getupvalue(require(ReplicatedStorage.LocalAnimation[v]).Init, 1)
						if v826 then
							for _, v2 in ipairs(v826) do
								local Name = v2.Model.Name
								local v830 = string.find(Name, "Party")
								local v831 = string.find(Name, "Gold")
								local v832 = string.find(Name, "Cogmower") and (v831 and "goldcog" or v830 and "partycog" or "cog") or string.find(Name, "Cogturret") and (v830 and "partycogturret" or "cogturret") or string.find(Name, "Mechsquito") and (v830 and "partymech" or "mech") or string.find(Name, "Mega Mechsquito") and (v830 and "partymegamech" or "megamech")
								if v832 then
									local Entity = v2.Entity
									t18[v832][Entity.ID] = Entity
									t18.rbcmap[Entity.ID] = v832
								end
							end
						end
					end
				elseif not (p166 or t12.rbc.enabled or t12.beesmas.roboparty or t12.antilag.bees or not Function or not isfunctionhooked(Function)) then
					_AtlasCore.SafeRestore(Function)
					_AtlasCore.SafeRestore(Function2)
					_AtlasCore.SafeRestore(Function3)
					_AtlasCore.SafeRestore(Function4)
					t4[Function] = nil
					t4[Function2] = nil
					t4[Function3] = nil
					t4[Function4] = nil
					t18.rbcmap = setmetatable({}, {__mode = "k"})
					t18.goldcog = setmetatable({}, {__mode = "k"})
					t18.cog = setmetatable({}, {__mode = "k"})
					t18.cogturret = setmetatable({}, {__mode = "k"})
					t18.mech = setmetatable({}, {__mode = "k"})
					t18.megamech = setmetatable({}, {__mode = "k"})
					t18.partycog = setmetatable({}, {__mode = "k"})
					t18.partycogturret = setmetatable({}, {__mode = "k"})
					t18.partymech = setmetatable({}, {__mode = "k"})
					t18.partymegamech = setmetatable({}, {__mode = "k"})
				end
			end
			local t67 = {
				["rbxassetid://1629649299"] = "Focus",
				["rbxassetid://1472256444"] = "Baby Love",
				["rbxassetid://4097473201"] = "Dark Heat",
				["rbxassetid://253828517"] = "Melody",
				["rbxassetid://4528208186"] = "Flame Fuel",
				["rbxassetid://8173559749"] = "Precision",
				["rbxassetid://8172818074"] = "Precision",
				["rbxassetid://1442859163"] = "Red Boost",
				["rbxassetid://1442863423"] = "Blue Boost",
				["rbxassetid://65867881"] = "Haste",
				["rbxassetid://1472425802"] = "Bear Morph"
			}
			local Function = _AtlasCore.SafeConnFn(Events.CollectibleEvent.OnClientEvent)
			do
				local antilag = t12.antilag
				do
					if Function and not isfunctionhooked(Function) then
						local v837
						v837 = hookfunction(Function, newcclosure(function(p183, p184)
							if p183 == "Spawn" then
								if p184.TreasureID and p184.Pos then
									t18.treasureIds[p184.Pos] = p184.TreasureID
									t18._spawnedTreasureById = t18._spawnedTreasureById or {}
									t18._spawnedTreasureById[p184.ID] = { tid = p184.TreasureID, pos = p184.Pos }
									if p184.Icon then
										t18.treasureIcons = t18.treasureIcons or {}
										t18.treasureIcons[p184.Pos] = p184.Icon
									end
									if p184.Amount ~= nil then
										t18.treasureAmounts = t18.treasureAmounts or {}
										t18.treasureAmounts[p184.Pos] = tonumber(p184.Amount) or 1
									end
									return v837(p183, p184)
								end
								if not p184.Dur then
									return
								end
								do
									local _sDur = tonumber(p184.Dur)
									if _sDur and _sDur > 0 and p184.Pos and typeof(p184.Pos) == "Vector3" then
										local _nowSrv = os.clock()
										local _srvMap = t18._tokServerLife
										if not _srvMap then
											_srvMap = {}
											t18._tokServerLife = _srvMap
										end
										local _srvKey = p184.ID
										if _srvKey == nil then
											local _sq = (t18._tokServerSeq or 0) + 1
											t18._tokServerSeq = _sq
											_srvKey = "seq:" .. tostring(_sq)
										end
										local _rawIcon = tostring(p184.Icon or "")
										local _aidC = t18._iconAidCache
										if not _aidC then _aidC = {}; t18._iconAidCache = _aidC; t18._iconAidCount = 0 end
										local _srvAid = _aidC[_rawIcon]
										if _srvAid == nil then
											_srvAid = string.match(_rawIcon, "%d+") or ""
											if (t18._iconAidCount or 0) > 256 then
												table.clear(_aidC)
												t18._iconAidCount = 0
											end
											_aidC[_rawIcon] = _srvAid
											t18._iconAidCount = (t18._iconAidCount or 0) + 1
										end
										_srvMap[_srvKey] = {
											id = p184.ID,
											pos = p184.Pos,
											aid = _srvAid,
											born = _nowSrv,
											dur = _sDur,
											exp = _nowSrv + _sDur,
											claimed = nil,
										}
										if (_nowSrv - (t18._tokServerPruneAt or 0)) >= 2.0 then
											t18._tokServerPruneAt = _nowSrv
											for _k, _v in _srvMap do
												if type(_v) ~= "table" or not _v.exp or _v.exp ~= _v.exp or (_v.exp + 1.5) <= _nowSrv then
													_srvMap[_k] = nil
												elseif _v.claimed and typeof(_v.claimed) == "Instance" and not _v.claimed.Parent then
													_v.claimed = nil
												end
											end
										end
									end
								end
								local _genWin = (t18.genStickerActiveUntil ~= nil and os.clock() <= t18.genStickerActiveUntil and not t18.genStickerCollected)
								local _stkRollOn = (_G.AtlasStarStickerRoller and _G.AtlasStarStickerRoller.active) == true
								local needTokens =(t12.autofarm.enabled and u27) or (t12.combat and t12.combat.safecbtokens)
								local _isNearGenArea = false
								if p184.Pos and (_genWin or _stkRollOn or p184.Rainbow) and _G._AtlasIsNearGenStickerArea then
									_isNearGenArea = _G._AtlasIsNearGenStickerArea(p184.Pos, 70)
								end
								local _isGenSticker = false
								local _iconStrCached = tostring(p184.Icon or "")
								if p184.Pos and (_isNearGenArea or p184.Rainbow) then
									local _isBasicDrop = (_iconStrCached == "rbxassetid://1472135114" or _iconStrCached == "rbxassetid://2028574353" or _iconStrCached == "rbxassetid://1629547638" or t67[_iconStrCached] ~= nil)
									if p184.Rainbow and (_genWin or _stkRollOn or _isNearGenArea) then
										_isGenSticker = true
									elseif _genWin and _isNearGenArea and not _isBasicDrop and not (_G._AtlasIsStaticTreasurePos and _G._AtlasIsStaticTreasurePos(p184.Pos)) then
										_isGenSticker = true
									end
								end
								local _aidMap = t18._iconAidCache
								if not _aidMap then _aidMap = {}; t18._iconAidCache = _aidMap; t18._iconAidCount = 0 end
								local v840 = _aidMap[_iconStrCached]
								if v840 == nil then
									v840 = string.match(_iconStrCached, "%d+") or ""
									if (t18._iconAidCount or 0) > 256 then table.clear(_aidMap); t18._iconAidCount = 0 end
									_aidMap[_iconStrCached] = v840
									t18._iconAidCount = (t18._iconAidCount or 0) + 1
								end
								if _isGenSticker then
									t18.rare[p184.ID] = {pos = p184.Pos, icon = v840, rainbow = p184.Rainbow, genSticker = true, scannedAt = os.clock()}
									t18.genStickerTargetPos = p184.Pos
									t18.genStickerActiveUntil = math.max(t18.genStickerActiveUntil or 0, os.clock() + 60)
									t18.genStickerCollected = false
									t1.tasks.rare = true
									if t1.task1 and t1.task1.name ~= "starsticker" and t1.task1.name ~= "rare" and t1.priority.rare and t1.priority.rare < t1.task1.priority then
										t1.context.cancelled = true
									end
								end
