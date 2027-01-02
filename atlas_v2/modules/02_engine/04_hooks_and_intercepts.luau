-- [AtlasV2 Module] 02_engine/04_hooks_and_intercepts.luau
-- Domain: engine | Orig Lines: 17396-22126 | Token spawn/collect hooks, QuestionBox ticket confirm, Beesmas & material helpers
								local _isHoneyIcon = (p184.Icon == "rbxassetid://1472135114")
								if _G._AtlasSbLootOnSpawn and p184 and p184.Pos then
									pcall(_G._AtlasSbLootOnSpawn, p184, v840, _iconStrCached, v67(p184.Pos) or "none")
								end
								if not needTokens then
									if _isGenSticker then
										local _prevG = t18.tokensmap[p184.ID]
										if type(_prevG) == "table" then
											local _pf = _prevG[1] and t18.field[_prevG[1]]
											if _pf then
												if _prevG[2] and _pf[_prevG[2]] then _pf[_prevG[2]][p184.ID] = nil end
												if _prevG[3] and _pf[_prevG[3]] then _pf[_prevG[3]][p184.ID] = nil end
												if _pf.questloot then _pf.questloot[p184.ID] = nil end
											end
											if _prevG[4] and t18[_prevG[4]] then t18[_prevG[4]][p184.ID] = nil end
										end
										t18.tokensmap[p184.ID] = {v67(p184.Pos) or "none", nil, nil, "rare", os.clock() + (tonumber(p184.Dur) or 60)}
										return v837(p183, p184)
									end
									if antilag.honeytokens and _isHoneyIcon then
										return
									end
									if antilag.tokens and not antilag.honeytokens then
										return
									end
									return v837(p183, p184)
								end
								local Pos = p184.Pos
								local v839 = v67(Pos) or "none"
								local v841 = t18.field[v839]
								local s2
								local s3
								local s4
								if _isGenSticker then
									s4 = "rare"
								elseif t19.rareMode(v840, p184.Rainbow) then
									s4 = "rare"
									t18.rare[p184.ID] = {pos = Pos, icon = v840, rainbow = p184.Rainbow, At = os.clock()}
									t1.tasks.rare = true
									if t1.task1 and t1.priority and t1.priority.rare and t1.task1.priority and t1.priority.rare < t1.task1.priority then
										t1.context.cancelled = true
									end
								elseif p184.Icon == "rbxassetid://1629547638" then
									v841.tokenlink[p184.ID] = Pos
									s2 = "tokenlink"
								elseif p184.Icon == "rbxassetid://1472135114" or p184.Icon == "rbxassetid://2028574353" then
									v841.treattoken[p184.ID] = Pos
									s2 = "treattoken"
								elseif t67[p184.Icon] or (t18.whiteBoostIconId and v840 == t18.whiteBoostIconId) then
									local bName = t67[p184.Icon] or "White Boost"
									v841.bufftoken[p184.ID] = {
										Position = Pos,
										Buff = bName,
										SpawnedAt = os.clock(),
										Dur = tonumber(p184.Dur) or 4.0
									}
									s2 = "bufftoken"
									local afB = t12 and t12.autofarm
									local asB = t12 and t12.assist
									local _baBoostOn = asB and asB.enabled and asB.smartBoostExt and ((not (afB and afB.enabled)) or (_G._AtlasStopped == true) or (not u27))
									local _afBoostOn = afB and afB.enabled and u27 and afB.smartBoostExt ~= false
									local _effBPrio = (_G._AtlasGetEffBuffPrio and _G._AtlasGetEffBuffPrio(afB, bName)) or 0
									if (_afBoostOn or _baBoostOn) and _effBPrio >= 3 and v839 == u65 then
										local wantB = (_baBoostOn and asB.boostExtAll == true)
											or (bName == "Red Boost" and afB and afB.boostExtRed)
											or (bName == "Blue Boost" and afB and afB.boostExtBlue)
											or (bName == "White Boost" and afB and afB.boostExtWhite)
											or (bName == "Focus" and afB and afB.boostExtFocus)
											or (bName == "Melody" and afB and afB.boostExtMelody)
											or (bName == "Baby Love" and afB and afB.boostExtBabyLove)
											or (bName == "Haste" and afB and afB.boostExtHaste)
											or (bName == "Precision" and afB and afB.boostExtPrecision)
											or (bName == "Bear Morph" and afB and afB.boostExtBearMorph)
											or (bName == "Rage" and afB and afB.boostExtRage)
										if wantB then
											-- Cached buff-info read prevents Honey Storm spawn spikes (hoisted table, 0.15s per-buff cache)
											local skipMaxed = false
											local _maxDef = t18._boostMaxDef
											if not _maxDef then
												_maxDef = {
													["Red Boost"] = {10, 15}, ["Blue Boost"] = {10, 15}, ["White Boost"] = {10, 15},
													["Focus"] = {10, 20}, ["Haste"] = {10, 20}, ["Precision"] = {10, 60},
													["Melody"] = {1, 10}, ["Baby Love"] = {1, 30}, ["Bear Morph"] = {1, 30},
												}
												t18._boostMaxDef = _maxDef
											end
											local md = _maxDef[bName]
											if md then
												local tgtSt = (afB.boostExtTargets and tonumber(afB.boostExtTargets[bName])) or md[1]
												local _biCache = t18._boostInfoCache
												if not _biCache then
													_biCache = {}
													t18._boostInfoCache = _biCache
												end
												local nowBI = os.clock()
												local rec = _biCache[bName]
												if not rec or (nowBI - rec.at) >= 0.15 then
													local okBI, tStart, curStacks = false, nil, 0
													if BuffTile and BuffTile.GetBuffInfo then
														okBI, tStart, curStacks = pcall(u60, BuffTile.GetBuffInfo, bName)
													end
													local leftSec = nil
													if okBI and tStart and type(curStacks) == "number" and curStacks >= tgtSt then
														local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(bName, md[2])) or md[2]
														leftSec = math.max(0, effDur - (os.time() - tStart))
														local tile = BuffTile.GetBuffTile and u60(BuffTile.GetBuffTile, bName) or nil
														local bg = tile and tile.Obj and tile.Obj:FindFirstChild("BG")
														local bar = bg and bg:FindFirstChild("Bar")
														if bar and bar.Size and bar.Size.Y then
															leftSec = math.clamp(bar.Size.Y.Scale, 0, 1) * effDur
														end
													end
													rec = {at = nowBI, ok = okBI, stacks = curStacks, left = leftSec}
													_biCache[bName] = rec
												end
												if rec.ok and type(rec.stacks) == "number" and rec.stacks >= tgtSt and rec.left ~= nil then
													local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(bName, md[2])) or md[2]
													local bThr = (afB.boostExtWarnByBuff and tonumber(afB.boostExtWarnByBuff[bName])) or 2.0
													local effThr = math.min(math.clamp(bThr, 0.2, 10.0), effDur * 0.6)
													if rec.left > effThr + 1.0 then
														skipMaxed = true
													end
												end
											end
											if not skipMaxed then
												local nowS = os.clock()
												local curTgt = t18.smartBoostTarget
												local replace = (not curTgt) or (nowS - (t18.smartBoostAt or 0)) > 0.35
												if not replace and HumanoidRootPart then
													local hp = HumanoidRootPart.Position
													local nd = (Pos.X - hp.X)^2 + (Pos.Z - hp.Z)^2
													local cd = (curTgt.X - hp.X)^2 + (curTgt.Z - hp.Z)^2
													replace = (nd < cd)
												end
												if replace then
													t18.smartBoostTarget = Pos
													t18.smartBoostId = p184.ID
													t18.smartBoostDupedKey = nil
													t18.smartBoostAt = nowS
													t1.tasks.boostext = true
													if t1.task2 and t1.priority.boostext and t1.priority.boostext < t1.task2.priority then
														t1.context.cancelled2 = true
													end
												end
											end
										end
									end
								elseif p184.Rainbow then
									v841.priotoken[p184.ID] = Pos
									v841.priotokenloot[p184.ID] = Pos
									s2 = "priotoken"
									s3 = "priotokenloot"
								elseif _G._AtlasIsQuestNeededToken and _G._AtlasIsQuestNeededToken(v840) then
									-- Boost items actively needed by uncompleted Beesmas quests (e.g. Soft Wax from Puffshrooms!)
									if v841.questloot then v841.questloot[p184.ID] = Pos end
									v841.priotokenloot[p184.ID] = Pos
									v841.priotoken[p184.ID] = Pos
									s2 = "priotoken"
									s3 = "priotokenloot"
								elseif t19.autofarm[v840] then
									v841.priotoken[p184.ID] = Pos
									s2 = "priotoken"
								elseif t19.sprout[v840] then
									v841.priotokenloot[p184.ID] = Pos
									s2 = "priotokenloot"
								else
									v841.token[p184.ID] = Pos
									s2 = "token"
								end
								if t18.combattokens and _G.AtlasCombatTokenIcons then
									local cbMeta = _G.AtlasCombatTokenIcons[v840]
									if cbMeta then
										t18.combattokens[p184.ID] = {
											pos = Pos,
											name = cbMeta[1],
											prio = cbMeta[2],
											exp = os.clock() + p184.Dur
										}
									end
								end
								local _prevTok = t18.tokensmap[p184.ID]
								if type(_prevTok) == "table" then
									local _pf = _prevTok[1] and t18.field[_prevTok[1]]
									if _pf then
										if _prevTok[2] and _pf[_prevTok[2]] then _pf[_prevTok[2]][p184.ID] = nil end
										if _prevTok[3] and _pf[_prevTok[3]] then _pf[_prevTok[3]][p184.ID] = nil end
										if _pf.questloot then _pf.questloot[p184.ID] = nil end
									end
									if _prevTok[4] and t18[_prevTok[4]] then t18[_prevTok[4]][p184.ID] = nil end
								end
								t18.tokensmap[p184.ID] = {
									v839,
									s2,
									s3,
									s4,
									os.clock() + p184.Dur
								}
								if antilag.honeytokens and _isHoneyIcon then
									return
								end
								if not antilag.tokens or antilag.honeytokens then
									return v837(p183, p184)
								end
							elseif p183 == "Collect" then
								-- Immediately mark collected map treasures & purge dead token ESP on the first pickup
								if p184 then
									local srvRecC = (p184.ID ~= nil and t18._tokServerLife) and t18._tokServerLife[p184.ID] or nil
									if p184.ID ~= nil and t18._tokServerLife then
										t18._tokServerLife[p184.ID] = nil
									end
									if p184.ID ~= nil and t18._sbLoot and t18._sbLoot.tokens then
										t18._sbLoot.tokens[p184.ID] = nil
									end
									local destroyedC = false
									if srvRecC and srvRecC.claimed and typeof(srvRecC.claimed) == "Instance" then
										if _G._AtlasHideCollectedPart then
											destroyedC = _G._AtlasHideCollectedPart(srvRecC.claimed)
										else
											_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
											_G._AtlasCollectedParts[srvRecC.claimed] = true
											if srvRecC.claimed.Parent then
												pcall(function() srvRecC.claimed.Transparency = 1; srvRecC.claimed.LocalTransparencyModifier = 1 end)
												destroyedC = true
											end
										end
									end
									if not destroyedC and _G._AtlasTokenEspRemoveAt then
										local okRm, rmCnt = pcall(_G._AtlasTokenEspRemoveAt, typeof(p184.Pos) == "Vector3" and p184.Pos or (srvRecC and srvRecC.pos or nil), p184.ID)
										if okRm and (tonumber(rmCnt) or 0) > 0 then
											destroyedC = true
										end
									elseif not destroyedC and typeof(p184.Pos) == "Vector3" then
										local cfFast = t18._colFolderCache
										if not cfFast or not cfFast.Parent then
											cfFast = workspace:FindFirstChild("Collectibles")
											t18._colFolderCache = cfFast
										end
										if cfFast then
											local pC = p184.Pos
											local bestPart, bestD = nil, 18.0
											for _, cp in ipairs(cfFast:GetChildren()) do
												if cp:IsA("BasePart") then
													local p0 = cp.Position
													local dx, dz, dy = math.abs(p0.X - pC.X), math.abs(p0.Z - pC.Z), math.abs(p0.Y - pC.Y)
													if dx <= 3.6 and dz <= 3.6 and dy <= 5.5 then
														local d = dx * dx + dz * dz + dy * dy
														if d < bestD then
															bestD = d
															bestPart = cp
														end
													end
												end
											end
											if bestPart then
												if _G._AtlasHideCollectedPart then
													_G._AtlasHideCollectedPart(bestPart)
												else
													_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
													_G._AtlasCollectedParts[bestPart] = true
													pcall(function() bestPart.Transparency = 1; bestPart.LocalTransparencyModifier = 1 end)
												end
											end
										end
									end
									local trRec = (p184.ID ~= nil and t18._spawnedTreasureById) and t18._spawnedTreasureById[p184.ID] or nil
									local cPos = (trRec and trRec.pos) or (typeof(p184.Pos) == "Vector3" and p184.Pos or nil)
									local cTid = (trRec and trRec.tid) or p184.TreasureID
									if cTid == nil and cPos and t18.treasureIds then
										for tPos, tid in t18.treasureIds do
											if typeof(tPos) == "Vector3" and math.abs(tPos.X - cPos.X) <= 3.8 and math.abs(tPos.Z - cPos.Z) <= 3.8 and math.abs(tPos.Y - cPos.Y) <= 5.5 then
												cTid = tid
												break
											end
										end
									end
									local nearTrPt = false
									if not trRec and cTid == nil and cPos and t18.treasurePoints then
										for _, pt in ipairs(t18.treasurePoints) do
											if typeof(pt) == "Vector3" and math.abs(pt.X - cPos.X) <= 3.8 and math.abs(pt.Z - cPos.Z) <= 3.8 and math.abs(pt.Y - cPos.Y) <= 5.5 then
												nearTrPt = true
												break
											end
										end
									end
									if trRec or cTid ~= nil or nearTrPt then
										t18._collectedTreasureIds = t18._collectedTreasureIds or {}
										t18._collectedTreasurePos = t18._collectedTreasurePos or {}
										t18._collectedTreasureVecs = t18._collectedTreasureVecs or {}
										t18._claimedTreasureSet = t18._claimedTreasureSet or {}
										if cTid ~= nil then
											t18._collectedTreasureIds[cTid] = true
											t18._collectedTreasureIds[tostring(cTid)] = true
											t18._claimedTreasureSet[cTid] = true
											t18._claimedTreasureSet[tostring(cTid)] = true
										end
										if typeof(cPos) == "Vector3" then
											local pk = string.format("%d,%d,%d", math.floor(cPos.X / 2 + 0.5), math.floor(cPos.Y / 2 + 0.5), math.floor(cPos.Z / 2 + 0.5))
											if not t18._collectedTreasurePos[pk] then
												t18._collectedTreasurePos[pk] = true
												table.insert(t18._collectedTreasureVecs, cPos)
											end
										end
										if _G._AtlasMarkTreasureCollected then
											pcall(_G._AtlasMarkTreasureCollected, cTid, cPos)
										end
										local cfDel = t18._colFolderCache
										if not cfDel or not cfDel.Parent then
											cfDel = workspace:FindFirstChild("Collectibles")
											t18._colFolderCache = cfDel
										end
										if cfDel and typeof(cPos) == "Vector3" then
											for _, cp in ipairs(cfDel:GetChildren()) do
												if cp:IsA("BasePart") then
													local p0 = cp.Position
													if math.abs(p0.X - cPos.X) <= 4.2 and math.abs(p0.Z - cPos.Z) <= 4.2 and math.abs(p0.Y - cPos.Y) <= 6.2 then
														if _G._AtlasHideCollectedPart then
															_G._AtlasHideCollectedPart(cp)
														else
															_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
															_G._AtlasCollectedParts[cp] = true
															pcall(function() cp.Transparency = 1; cp.LocalTransparencyModifier = 1 end)
														end
													end
												end
											end
										end
										if p184.ID ~= nil and t18._spawnedTreasureById then
											t18._spawnedTreasureById[p184.ID] = nil
										end
									end
								end
								if t18.rare and p184 and p184.ID ~= nil and t18.rare[p184.ID] and t18.rare[p184.ID].genSticker then
									t18.genStickerCollected = true
									t18.genStickerActiveUntil = nil
									t18.genStickerTargetPos = nil
									t18.genStickerAttempts = 0
								end
								if t18.smartBoostId and p184 and p184.ID ~= nil and t18.smartBoostId == p184.ID then
									t18.smartBoostTarget = nil
									t18.smartBoostId = nil
									t18.smartBoostDupedKey = nil
									t1.tasks.boostext = nil
								end
								if t18.combattokens and p184 and p184.ID ~= nil then
									t18.combattokens[p184.ID] = nil
								end
								local v845 = (p184 and p184.ID ~= nil) and t18.tokensmap[p184.ID] or nil
								if v845 then
									local v846 = v845[2]
									local v847 = v845[3]
									local v848 = v845[4]
									local v849 = t18.field[v845[1] ]
									t18.tokensmap[p184.ID] = nil
									if v846 then
										v849[v846][p184.ID] = nil
									end
									if v847 then
										v849[v847][p184.ID] = nil
									end
									if v848 then
										t18[v848][p184.ID] = nil
									end
									if v849 and v849.questloot then
										v849.questloot[p184.ID] = nil
									end
								end
								return v837(p183, p184)
							elseif p183 == "Remove" or p183 == "Delete" or p183 == "Despawn" or p183 == "Expire" or p183 == "Destroy" then
								local rId = p184 and p184.ID
								local rPos = (p184 and typeof(p184.Pos) == "Vector3") and p184.Pos or nil
								local destroyedR = false
								if rId ~= nil and t18._tokServerLife then
									local srvRec = t18._tokServerLife[rId]
									if not rPos and srvRec and typeof(srvRec.pos) == "Vector3" then
										rPos = srvRec.pos
									end
									if srvRec and srvRec.claimed and typeof(srvRec.claimed) == "Instance" then
										if _G._AtlasHideCollectedPart then
											destroyedR = _G._AtlasHideCollectedPart(srvRec.claimed)
										else
											_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
											_G._AtlasCollectedParts[srvRec.claimed] = true
											if srvRec.claimed.Parent then
												pcall(function() srvRec.claimed.Transparency = 1; srvRec.claimed.LocalTransparencyModifier = 1 end)
												destroyedR = true
											end
										end
									end
									t18._tokServerLife[rId] = nil
								end
								if not destroyedR and _G._AtlasTokenEspRemoveAt then
									local okRmR, rmCntR = pcall(_G._AtlasTokenEspRemoveAt, rPos, rId)
									if okRmR and (tonumber(rmCntR) or 0) > 0 then
										destroyedR = true
									end
								elseif not destroyedR and typeof(rPos) == "Vector3" then
									local cfRem = t18._colFolderCache
									if not cfRem or not cfRem.Parent then
										cfRem = workspace:FindFirstChild("Collectibles")
										t18._colFolderCache = cfRem
									end
									if cfRem then
										local bestR, bestDR = nil, 18.0
										for _, cp in ipairs(cfRem:GetChildren()) do
											if cp:IsA("BasePart") then
												local p0 = cp.Position
												local dx, dz, dy = math.abs(p0.X - rPos.X), math.abs(p0.Z - rPos.Z), math.abs(p0.Y - rPos.Y)
												if dx <= 3.6 and dz <= 3.6 and dy <= 5.5 then
													local d = dx * dx + dz * dz + dy * dy
													if d < bestDR then
														bestDR = d
														bestR = cp
													end
												end
											end
										end
										if bestR then
											if _G._AtlasHideCollectedPart then
												_G._AtlasHideCollectedPart(bestR)
											else
												_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
												_G._AtlasCollectedParts[bestR] = true
												pcall(function() bestR.Transparency = 1; bestR.LocalTransparencyModifier = 1 end)
											end
										end
									end
								end
								if rId ~= nil then
									if t18.rare then
										t18.rare[rId] = nil
									end
									if t18._spawnedTreasureById then
										t18._spawnedTreasureById[rId] = nil
									end
									if t18.smartBoostId and t18.smartBoostId == rId then
										t18.smartBoostTarget = nil
										t18.smartBoostId = nil
										t18.smartBoostDupedKey = nil
										t1.tasks.boostext = nil
									end
									if t18.combattokens then
										t18.combattokens[rId] = nil
									end
									local rMap = t18.tokensmap and t18.tokensmap[rId]
									if rMap then
										local fRef = t18.field[rMap[1] ]
										t18.tokensmap[rId] = nil
										if fRef then
											if rMap[2] and fRef[rMap[2]] then fRef[rMap[2]][rId] = nil end
											if rMap[3] and fRef[rMap[3]] then fRef[rMap[3]][rId] = nil end
											if fRef.questloot then fRef.questloot[rId] = nil end
										end
										if rMap[4] and t18[rMap[4]] then
											t18[rMap[4]][rId] = nil
										end
									end
								end
								if _G._AtlasTokenEspPrune then
									pcall(_G._AtlasTokenEspPrune, os.clock())
								end
								return v837(p183, p184)
							end
						end))
						t4[Function] = true
					end
				end
				t10.blooms = function(p185)
					local Function2 = _AtlasCore.SafeConnFn(Events.PoppablePlant_Spawn.OnClientEvent)
					local Function3 = _AtlasCore.SafeConnFn(Events.PoppablePlant_Update.OnClientEvent)
					local Function4 = _AtlasCore.SafeConnFn(Events.PoppablePlant_Remove.OnClientEvent)
					local autofarm = t12.autofarm
					local autoquest = t12.autoquest
					local antilag2 = t12.antilag
					local face = t12.face
					if not (autofarm.blooms or autoquest.nearblooms) then
						t1.tasks.blooms = nil
						if not t12.face.blooms then
							t18.bloom = setmetatable({}, {__mode = "k"})
						end
					end
					if p185 and Function2 and Function3 and Function4 and not isfunctionhooked(Function2) then
						local v857
						v857 = hookfunction(Function2, newcclosure(function(p186)
							if autofarm.blooms or autoquest.nearblooms or face.blooms then
								t18.bloom[p186.ID] = {
									Position = p186.Pos,
									At = os.clock()
								}
							end
							if autofarm.blooms then
								t1.tasks.blooms = true
								if t1.task2 and not t1.context.avoid and t1.priority and t1.priority.blooms and t1.task2.priority and t1.priority.blooms < t1.task2.priority then
									t1.context.cancelled2 = true
								end
							end
							if antilag2.blooms then
								return
							end
							return v857(p186)
						end))
						local v858
						v858 = hookfunction(Function3, newcclosure(function(p187, p188)
							if antilag2.blooms then
								return
							end
							return v858(p187, p188)
						end))
						local v859
						v859 = hookfunction(Function4, newcclosure(function(p189)
							t18.bloom[p189] = nil
							return v859(p189)
						end))
						t4[Function2] = true
						t4[Function3] = true
						t4[Function4] = true
					elseif not (p185 or autofarm.blooms or autoquest.nearblooms or face.blooms or antilag2.blooms or not Function2 or not isfunctionhooked(Function2)) then
						_AtlasCore.SafeRestore(Function2)
						_AtlasCore.SafeRestore(Function3)
						_AtlasCore.SafeRestore(Function4)
						t4[Function2] = nil
						t4[Function3] = nil
						t4[Function4] = nil
						t18.bloom = setmetatable({}, {__mode = "k"})
					end
				end
				t10.duped = function(p190)
					local Function2 = _AtlasCore.SafeConnFn(Events.DupedTokenCreate.OnClientEvent)
					local Function3 = _AtlasCore.SafeConnFn(Events.DupedTokenDestroy.OnClientEvent)
					local Function4 = _AtlasCore.SafeConnFn(Events.DupedTokenCharge.OnClientEvent)
					local Function5 = _AtlasCore.SafeConnFn(Events.DupedTokenUncharge.OnClientEvent)
					local autofarm = t12.autofarm
					local autoquest = t12.autoquest
					local assist = t12.assist
					local _wantDupedFarm = autofarm.dupedtokens or autoquest.dupedtokens
					local _baDupedOn = assist and assist.enabled and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27))
					local _anyBoostOn = autofarm.boostExtRed or autofarm.boostExtBlue or autofarm.boostExtWhite or autofarm.boostExtFocus or autofarm.boostExtHaste or autofarm.boostExtRage or autofarm.boostExtPrecision or autofarm.boostExtMelody or autofarm.boostExtBabyLove or autofarm.boostExtBearMorph
					local _wantDupedTrack = _wantDupedFarm
						or (autofarm.smartInspire and autofarm.inspireSrcDuped ~= false and autofarm.inspireIncludeDuped ~= false)
						or (autofarm.smartBoostExt ~= false and _anyBoostOn and autofarm.boostExtIncludeDuped ~= false)
						or (_baDupedOn and (assist.dupedtokens or (assist.smartInspire and autofarm.inspireSrcDuped ~= false and autofarm.inspireIncludeDuped ~= false) or (assist.smartBoostExt and (assist.boostExtAll or _anyBoostOn) and autofarm.boostExtIncludeDuped ~= false)))
					if not _wantDupedFarm then
						t1.tasks.dupedsmiley = nil
						t1.tasks.dupedbear = nil
						t1.tasks.dupedtokens = nil
					end
					if (p190 or _wantDupedTrack) and Function2 and Function3 and Function4 and Function5 and not isfunctionhooked(Function2) then
						local v866
						v866 = hookfunction(Function2, newcclosure(function(p191)
							local _wf = autofarm.dupedtokens or autoquest.dupedtokens
							local _ab = autofarm.boostExtRed or autofarm.boostExtBlue or autofarm.boostExtWhite or autofarm.boostExtFocus or autofarm.boostExtHaste or autofarm.boostExtRage or autofarm.boostExtPrecision or autofarm.boostExtMelody or autofarm.boostExtBabyLove or autofarm.boostExtBearMorph
							local _baOn = assist and assist.enabled and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27))
							local _wt = _wf
								or (autofarm.smartInspire and autofarm.inspireSrcDuped ~= false and autofarm.inspireIncludeDuped ~= false)
								or (autofarm.smartBoostExt ~= false and _ab and autofarm.boostExtIncludeDuped ~= false)
								or (_baOn and (assist.dupedtokens or (assist.smartInspire and autofarm.inspireSrcDuped ~= false and autofarm.inspireIncludeDuped ~= false) or (assist.smartBoostExt and (assist.boostExtAll or _ab) and autofarm.boostExtIncludeDuped ~= false)))
							if _wt and p191 and p191.ID ~= nil then
								local t68 = {
									Position = p191.Pos,
									Icon = p191.Icon or p191.Texture,
									Start = os.clock(),
									Dur = tonumber(p191.Dur)
								}
								local v868 = t19.dupedmap[t68.Icon] or "dupedtokens"
								t18[v868][p191.ID] = t68
								if _wf then
									t1.tasks[v868] = true
									if t1.task2 and not t1.context.avoid and t1.priority[v868] < t1.task2.priority then
										t1.context.cancelled2 = true
									end
								end
							end
							if t12.antilag.dupedtokens then
								return
							end
							return v866(p191)
						end))
						local v869
						local function v870(p192, p193)
							t18.dupedbear[p192] = nil
							t18.dupedsmiley[p192] = nil
							t18.dupedtokens[p192] = nil
							return v869(p192, p193)
						end
						v869 = hookfunction(Function3, newcclosure(v870))
						local v871
						v871 = hookfunction(Function4, newcclosure(function(p194)
							local v872 = t18.dupedtokens[p194] or t18.dupedsmiley[p194] or t18.dupedbear[p194]
							if v872 then
								v872.ChargeStart = os.clock()
							end
							if t12.antilag.dupedtokens then
								return
							end
							return v871(p194)
						end))
						local v873
						v873 = hookfunction(Function5, newcclosure(function(p195)
							local v874 = t18.dupedtokens[p195] or t18.dupedsmiley[p195] or t18.dupedbear[p195]
							if v874 then
								v874.ChargeStart = nil
							end
							if t12.antilag.dupedtokens then
								return
							end
							return v873(p195)
						end))
						t4[Function2] = true
						t4[Function3] = true
						t4[Function4] = true
						t4[Function5] = true
					elseif not (p190 or _wantDupedTrack or t12.antilag.dupedtokens or not Function2 or not isfunctionhooked(Function2)) then
						_AtlasCore.SafeRestore(Function2)
						_AtlasCore.SafeRestore(Function3)
						_AtlasCore.SafeRestore(Function4)
						_AtlasCore.SafeRestore(Function5)
						t4[Function2] = nil
						t4[Function3] = nil
						t4[Function4] = nil
						t4[Function5] = nil
						t18.dupedbear = setmetatable({}, {__mode = "k"})
						t18.dupedsmiley = setmetatable({}, {__mode = "k"})
						t18.dupedtokens = setmetatable({}, {__mode = "k"})
					end
				end
				t10.flowers = function(p196)
					local autofarm = t12.autofarm
					local spOn = (t12.sparkles and t12.sparkles.enabled == true)
					if (p196 or spOn) and not t10:Get("flowers") then
						local Flowers = workspace:FindFirstChild("Flowers")
						if not Flowers then
							return
						end
						t10:Add("flowers", Flowers.DescendantAdded:Connect(function(T)
							local inAntF = u27 and ((t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field") or (t12 and t12.combat and t12.combat.ant))
							local spNow = (t12.sparkles and t12.sparkles.enabled == true and u27)
							if not ((autofarm.enabled and u27) or inAntF or spNow) then
								return
							end
							local l = T.Name
							local _qTasks = t30 and t30.tasks
							local _wantLeaves = autofarm.leaves or spNow or (t12.autoquest and t12.autoquest.enabled and _qTasks and (_qTasks.leaves or _qTasks.sparkles))
							if (l == "LeafBurst" or l == "Sparkles") and _wantLeaves then
								local _prevLeaf = t18.leaves[T.Parent]
								if type(_prevLeaf) ~= "table" then
									_prevLeaf = {}
									t18.leaves[T.Parent] = _prevLeaf
								end
								if l == "Sparkles" then
									_prevLeaf.Sparkles = true
									if spNow and t1 and t1.tasks then
										t1.tasks.leaves = true
									end
								end
								if t1.task2 and not t1.context.avoid and t1.priority and t1.priority.leaves and t1.task2.priority and t1.priority.leaves < t1.task2.priority then
									t1.context.cancelled2 = true
								end
							elseif l == "FireParticles" and (t12.autoquest.ants or inAntF) then
								t18.antfire[T.Parent] = true
							end
						end))
						t10:Add("flowers2", Flowers.DescendantRemoving:Connect(function(c)
							if not t18 or (next(t18.leaves) == nil and next(t18.antfire) == nil) then return end
							local b = c.Name
							if b == "Sparkles" then
								local entry = t18.leaves[c.Parent]
								if type(entry) == "table" then
									entry.Sparkles = nil
									if not (c.Parent and c.Parent:FindFirstChild("LeafBurst")) then
										t18.leaves[c.Parent] = nil
									end
								else
									t18.leaves[c.Parent] = nil
								end
							elseif b == "LeafBurst" then
								local entry = t18.leaves[c.Parent]
								if type(entry) ~= "table" or not entry.Sparkles then
									t18.leaves[c.Parent] = nil
								end
							elseif b == "FireParticles" then
								t18.antfire[c.Parent] = nil
							end
						end))
						-- Seed existing FireParticles and Sparkles already on flowers
						local needAntSeed = (t12.autoquest and t12.autoquest.ants) or (u27 and ((t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field") or (t12 and t12.combat and t12.combat.ant)))
						if needAntSeed or spOn then
							local _aMinS, _aMaxS = t18 and t18._antMin, t18 and t18._antMax
							for _, d in ipairs(Flowers:GetDescendants()) do
								if needAntSeed and d.Name == "FireParticles" and d.Parent then
									local fp = d.Parent:IsA("BasePart") and d.Parent or (d.Parent:IsA("Model") and (d.Parent.PrimaryPart or d.Parent:FindFirstChildWhichIsA("BasePart", true)))
									if fp and (not (_aMinS and _aMaxS) or (fp.Position.X >= _aMinS.X - 12 and fp.Position.X <= _aMaxS.X + 12 and fp.Position.Z >= _aMinS.Z - 12 and fp.Position.Z <= _aMaxS.Z + 12)) then
										t18.antfire[d.Parent] = true
									end
								elseif spOn and d.Name == "Sparkles" and d.Parent then
									local _prevLeaf = t18.leaves[d.Parent]
									if type(_prevLeaf) ~= "table" then
										_prevLeaf = {}
										t18.leaves[d.Parent] = _prevLeaf
									end
									_prevLeaf.Sparkles = true
									if t1 and t1.tasks then t1.tasks.leaves = true end
								end
							end
						end
					elseif p196 and spOn and t10:Get("flowers") then
						-- Already connected: seed any existing Sparkles immediately
						local Flowers = workspace:FindFirstChild("Flowers")
						if Flowers then
							for _, d in ipairs(Flowers:GetDescendants()) do
								if d.Name == "Sparkles" and d.Parent then
									local _prevLeaf = t18.leaves[d.Parent]
									if type(_prevLeaf) ~= "table" then
										_prevLeaf = {}
										t18.leaves[d.Parent] = _prevLeaf
									end
									_prevLeaf.Sparkles = true
									if t1 and t1.tasks then t1.tasks.leaves = true end
								end
							end
						end
					elseif not (p196 or spOn or t12.autofarm.leaves or t12.autoquest.ants or (t12.autoquest and t12.autoquest.enabled and (t12.autoquest.beesmasobjs ~= false or (t30 and t30.tasks and (t30.tasks.sparkles or t30.tasks.leaves))))) then
						t10:Cancel("flowers")
						t10:Cancel("flowers2")
						t18.leaves = setmetatable({}, {__mode = "k"})
						t18.antfire = setmetatable({}, {__mode = "k"})
					end
				end
				t10.hiddenstickers = function(p197)
					local Function2 = _AtlasCore.SafeConnFn(Events.HiddenStickerEvent.OnClientEvent)
					if p197 and Function2 and not isfunctionhooked(Function2) then
						local v880
						v880 = hookfunction(Function2, newcclosure(function(p198)
							v880(p198)
							if type(p198) == "table" and p198.CFrame and t12.toys and t12.toys.enabled and t12.toys.hiddenstickers then
								if _G._AtlasResetHsBackoff then pcall(_G._AtlasResetHsBackoff) end
								t1:Cancel("hiddenstickers", true, t1.task1, "cancelled", true)
							end
						end))
						t4[Function2] = true
					elseif not (p197 or t12.antilag.hiddenstickers or not Function2 or not isfunctionhooked(Function2)) then
						_AtlasCore.SafeRestore(Function2)
						t4[Function2] = nil
					end
				end
				t10:Add("logs", v13("LogService").MessageOut:Connect(function(p199, p200)
					if p200 == Enum.MessageType.MessageError then
						if u37 and string.find(p199, "Luraph Script:", 1, true) then
							u37:Send(HttpService:JSONEncode({
								type = "error",
								message = p199,
								v = built
							}))
						end
					end
				end))
				t10.marks = function(p201)
					local Function2 = _AtlasCore.SafeConnFn(Events.StationEvent.OnClientEvent)
					local autofarm = t12.autofarm
					if p201 and Function2 and not isfunctionhooked(Function2) then
						local v883
						v883 = hookfunction(Function2, newcclosure(function(p202, p203)
							if p203 == "Spawn" and (autofarm.precisemark or autofarm.dupedtokens or autofarm.marks) then
								local mId = p202.Id
								local mModel = p202.Model
								t18.mark[mId] = {
									Position = mModel.Base.Position,
									Radius = p202.Radius,
									Model = mModel,
									At = os.clock()
								}
								if not t12.antilag.marks then
									v883(p202, p203)
								end
								local quickSign = mModel:FindFirstChild("Sign")
								if quickSign then
									local fd = quickSign:FindFirstChild("FrontDecal")
									if fd and string.find(tostring(fd.Texture or ""), "8173559749", 1, true) then
										t18.precisemark[mId] = true
									end
								else
									task.spawn(function()
										if not (mModel and mModel.Parent) then return end
										local Sign = mModel:WaitForChild("Sign", 1)
										if t18 and t18.mark and t18.mark[mId] and Sign and Sign:FindFirstChild("FrontDecal") and string.find(tostring(Sign.FrontDecal.Texture or ""), "8173559749", 1, true) then
											t18.precisemark[mId] = true
										end
									end)
								end
								return
							end
							if p203 == "AnimDestroy" then
								t18.precisemark[p202.Id] = nil
								t18.mark[p202.Id] = nil
							end
							if p203 ~= "AnimDestroy" and t12.antilag.marks then
								return
							end
							return v883(p202, p203)
						end))
						t4[Function2] = true
					elseif not (p201 or autofarm.precisemark or autofarm.dupedtokens or autofarm.marks) then
						if not t12.antilag.marks and Function2 and isfunctionhooked(Function2) then
							_AtlasCore.SafeRestore(Function2)
							t4[Function2] = nil
							t18.precisemark = setmetatable({}, {__mode = "k"})
							t18.mark = setmetatable({}, {__mode = "k"})
						end
					end
				end
				t10.passives = function(p204)
					local Function2 = _AtlasCore.SafeConnFn(Events.PlayerAbilityEvent.OnClientEvent)
					if p204 and Function2 and not isfunctionhooked(Function2) then
						local v886
						v886 = hookfunction(Function2, newcclosure(function(p205)
							for k, v in p205 do
								if k == "X-Flame" then
									if v.Action == "Use" then
										t18.xflame = nil
										t1.tasks.xflame = os.clock() + 12
										if t1.task2 and t1.priority and t1.priority.xflame and t1.task2.priority and t1.priority.xflame < t1.task2.priority then
											t1.context.cancelled2 = true
										end
									elseif v.Action == "Update" then
										t18.xflame = v.Values[1]
									elseif v.Action == "Remove" then
										t18.xflame = nil
									end
								elseif k == "Scorching Star" then
									if v.Action == "Update" then
										t18.scorching = v.Values[1]
									elseif v.Action == "Remove" or v.Action == "Use" then
										t18.scorching = nil
									end
								end
							end
							return v886(p205)
						end))
						t4[Function2] = true
					elseif not p204 and Function2 and isfunctionhooked(Function2) then
						_AtlasCore.SafeRestore(Function2)
						t4[Function2] = nil
						t18.xflame = nil
						t18.scorching = nil
					end
				end
				do
					local Ask = require(game.ReplicatedStorage.Gui.QuestionBox).Ask
					if not isfunctionhooked(Ask) then
						local v890
						v890 = hookfunction(Ask, newcclosure(function(p206, p207)
							if p206 == "Spend 500 billion honey to guarantee 2 passive abilities?" and u27 then
								if t12.autofarm.enabled and t1.task1 and t1.task1.name == "amulet" then
									return t12.amulet.rolldouble and true or false
								end
							end
							if type(p206) == "string" and u27 then
								local qLow = string.lower(p206)
								if string.find(qLow, "pay", 1, true) and string.find(qLow, "50 ticket", 1, true) then
									if t12.stickbug and t12.stickbug.spawnTickets == true and t18 and t18._sbTicketConfirmUntil and os.clock() <= t18._sbTicketConfirmUntil then
										return true
									end
								end
							end
							return v890(p206, p207)
						end))
						t4[Ask] = true
					end
				end
			end
			t10:Add("robloxmenu", v13("GuiService").MenuOpened:Connect(function()
				ScreenGui.Enabled = false
			end))
			t10:Add("robloxmenu2", v13("GuiService").MenuClosed:Connect(function()
				ScreenGui.Enabled = true
			end))
			local function v891(descendant)
				if descendant.Name == "Macroware" then
					u134 = nil
					ScreenGui:Destroy()
				end
			end
			local CoreGui = v13("CoreGui")
			t10:Add("scripts", CoreGui.DescendantAdded:Connect(v891))
			local t69 = {CoreGui}
			do
				if gethui then
					local hui = gethui()
					table.insert(t69, hui)
					t10:Add("scripts_hui", hui.ChildAdded:Connect(v891))
				end
				for _, v in ipairs(t69) do
					if v:FindFirstChild("Macroware") then
						u134 = nil
						ScreenGui:Destroy()
					end
				end
			end
			t30 = {
				tasks = {},
				lastcheck = 0,
				tools = {
					"Scooper",
					"Rake",
					"Clippers",
					"Magnet",
					"Vacuum",
					"Super-Scooper",
					"Pulsar",
					"Electro-Magnet",
					"Scissors",
					"Honey Dipper",
					"Bubble Wand",
					"Scythe",
					"Golden Rake",
					"Spark Staff",
					"Porcelain Dipper",
					"Petal Wand",
					"Tide Popper",
					"Dark Scythe",
					"Gummyballer"
				},
				petalfields = {
					White = {
						"Dandelion Field",
						"Spider Field",
						"Coconut Field"
					},
					Red = {
						"Pepper Patch",
						"Mushroom Field",
						"Strawberry Field",
						"Rose Field"
					},
					Blue = {
						"Pine Tree Forest",
						"Bamboo Field",
						"Blue Flower Field",
						"Stump Field"
					},
					Green = {
						"Cactus Field",
						"Clover Field"
					},
					Pink = {"Strawberry Field"},
					Black = {"Cactus Field"},
					Yellow = {
						"Sunflower Field",
						"Pineapple Patch"
					},
					Grey = {
						"Dandelion Field",
						"Rose Field",
						"Pumpkin Patch"
					},
					Cyan = {
						"Stump Field",
						"Pumpkin Patch",
						"Pineapple Patch",
						"Blue Flower Field"
					},
					Scarlet = {
						"Pepper Patch",
						"Mountain Top Field",
						"Rose Field"
					},
					Violet = {
						"Rose Field",
						"Clover Field"
					},
					Merigold = {
						"Sunflower Field",
						"Mountain Top Field"
					}
				},
				Dialog = function(p208, p209)
					local npcCtrl = LocalPlayer.PlayerGui.Camera.Controllers.NPC
					local OptionFrame = p209.OptionFrame
					local v899 = t30.rbc and os.clock() - t30.rbc < 0.1
					local v900 = not v899
					local v901 = v899
					if v899 and not (string.find(p209.TextBox.Text, "BEEP", 1, true) or string.find(p209.TextBox.Text, "Welcome User", 1, true)) then
						t5.ToggleSwitch(t8.rbc.enabled, false)
						v900 = true
						v901 = nil
					end
					local function _clickNpcSignal(sig)
						local clicked = false
						if type(getconnections) == "function" then
							local okG, conns = pcall(getconnections, sig)
							if okG and type(conns) == "table" and #conns > 0 then
								for _, conn in ipairs(conns) do
									if conn and type(conn.Function) == "function" then
										u60(conn.Function, npcCtrl)
										clicked = true
									end
								end
							end
						end
						if not clicked and type(firesignal) == "function" then
							u60(firesignal, sig)
						end
					end
					local stallTimeout = 10
					local lastText = p209.TextBox.Text
					local lastOptVis = OptionFrame.Visible
					local lastChangeAt = os.clock()
					local nextClickAt = lastChangeAt + 0.28 + math.random() * 0.22
					local pageClicked = false
					while p209.Visible and RunService.Heartbeat:Wait() do
						if p208.cancelled or _G._AtlasStopped then
							return false
						end
						local nowD = os.clock()
						local curText = p209.TextBox.Text
						local curOptVis = OptionFrame.Visible
						if curText ~= lastText or curOptVis ~= lastOptVis then
							lastText = curText
							lastOptVis = curOptVis
							lastChangeAt = nowD
							pageClicked = false
							nextClickAt = nowD + (curOptVis and (0.28 + math.random() * 0.24) or (0.30 + math.random() * 0.26))
						elseif nowD - lastChangeAt >= stallTimeout then
							if t6 and t6.warn then
								t6.warn("NPC dialog stalled")
							end
							return false
						end
						if nowD >= nextClickAt then
							if curOptVis then
								local targetBtn = OptionFrame.Option1
								local pickedCancel = false
								if v900 then
									for _, child in ipairs(OptionFrame:GetChildren()) do
										if child:IsA("TextButton") and child.Visible and string.find(child.Text, "Cancel", 1, true) then
											pickedCancel = true
											targetBtn = child
											break
										end
									end
								elseif v901 and string.find(targetBtn.Text, "Present", 1, true) and OptionFrame.Option2.Visible then
									targetBtn = OptionFrame.Option2
								end
								if not v901 and not pickedCancel then
									local fallbackBtn = (OptionFrame.Option3.Visible and OptionFrame.Option3)
										or (OptionFrame.Option2.Visible and OptionFrame.Option2)
										or nil
									if fallbackBtn then
										targetBtn = fallbackBtn
									end
								end
								_clickNpcSignal(targetBtn.MouseButton1Click)
							else
								_clickNpcSignal(p209.ButtonOverlay.MouseButton1Click)
							end
							pageClicked = true
							nextClickAt = nowD + (pageClicked and (0.72 + math.random() * 0.28) or 0.35)
						end
					end
					return true
				end,
				CheckNpc = function(p210, p211, p212)
					if p211 and p211.onlyBeeBear == true then
						return type(p210) == "string" and string.find(p210, "Bee Bear", 1, true) ~= nil
					end
					if p211 and p211.prioritizeFarmQuest == true then
						return true
					end
					if p212 and p212.Theme == "Xmas" and p211.xmas and p211.xmasall then
						return true
					end
					return p210 == "Black Bear" and not p212.Repeatable and p211.blackbear or p210 == "Mother Bear" and p211.motherbear or p210 == "Panda Bear" and p211.pandabear or p210 == "Science Bear" and p211.sciencebear or p210 == "Dapper Bear" and p211.dapperbear or p210 == "Onett" and p211.onett or p210 == "Spirit Bear" and p211.spiritbear or p210 == "Black Bear" and p212.Repeatable and p211.blackbear2 or p210 == "Brown Bear" and p211.brownbear or p210 == "Bucko Bee" and p211.buckobee or p210 == "Riley Bee" and p211.rileybee or p210 == "Honey Bee" and p211.honeybee or p210 == "Polar Bear" and p211.polarbear or p210 == "Stick Bug" and p211.stickbug or p210 == "Robo Bear" and p211.robobear or string.find(p210, "Gummy Bear", 1, true) and p211.gummybear or string.find(p210, "Bee Bear", 1, true) and p211.beebear
				end,
				Refresh = function(p213)
					local v905 = u60(ClientStatCache.Get)
					local autoquest = t12.autoquest
					local ignoreEnabled = (autoquest.prioritizeFarmQuest == true)
					local smartMode = (autoquest.smartBeesmasAuto ~= false) or ignoreEnabled
					local beesmasObjs = ignoreEnabled or (autoquest.beesmasobjs ~= false)
					local _bq = (type(t12.beesmasQuests) == "table") and t12.beesmasQuests or nil
					-- Auto-detect ALL uncompleted sub-tasks & needed drop items from active Beesmas quests
					local _bqNeeded = {}
					local _bqNeededItems = {}
					local _bqHasAnyXmas = false
					local _bqLabelMap = {
						farmPollen = "Pollen", collectGoo = "Goo", snowflakes = "Snowflakes",
						farmPuffs = "Puffs", farmLobs = "Lobs", balloons = "Balloons",
						standMarks = "Marks", clouds = "Clouds", bubbles = "Bubbles",
						flames = "Flames", leaves = "Leaves", coconuts = "Coconuts",
						fireflies = "Fireflies", meteors = "Meteors",
						softWax = "Soft Wax", hardWax = "Hard Wax", swirledWax = "Swirled Wax", causticWax = "Caustic Wax",
						planters = "Planters", nectars = "Nectars", useItems = "Items",
						craftItems = "Craft", feedBees = "Feed", shareBeans = "Beans",
						focusTokens = "Focus", rageTokens = "Rage", dupedTokens = "Duped", boostBomb = "Boost/Bomb",
						stickBug = "Stick Bug", ants = "Ants", snowbear = "Snowbear",
						roboParty = "Robo Party", mobs = "Mobs", bosses = "Bosses",
						memoryMatch = "MM", toys = "Toys", windShrine = "Shrine",
					}
					local function _noteNeededItem(rawName)
						if not rawName then return end
						local ls = string.lower(tostring(rawName))
						local compact = (ls:gsub("[%s%-_]", ""))
						if compact == "" then return end
						if string.find(compact, "softwax", 1, true) then _bqNeeded.softWax = true; _bqNeeded.farmPuffs = true; _bqNeededItems["softwax"] = true
						elseif string.find(compact, "hardwax", 1, true) then _bqNeeded.hardWax = true; _bqNeeded.farmPuffs = true; _bqNeededItems["hardwax"] = true
						elseif string.find(compact, "swirledwax", 1, true) then _bqNeeded.swirledWax = true; _bqNeededItems["swirledwax"] = true
						elseif string.find(compact, "causticwax", 1, true) then _bqNeeded.causticWax = true; _bqNeededItems["causticwax"] = true
						elseif string.find(compact, "snowflake", 1, true) then _bqNeeded.snowflakes = true; _bqNeededItems["snowflake"] = true
						elseif string.find(compact, "gingerbread", 1, true) then _bqNeededItems["gingerbreadbear"] = true
						elseif string.find(compact, "tropical", 1, true) then _bqNeededItems["tropicaldrink"] = true
						elseif string.find(compact, "blueextract", 1, true) then _bqNeededItems["blueextract"] = true
						elseif string.find(compact, "redextract", 1, true) then _bqNeededItems["redextract"] = true
						elseif string.find(compact, "enzymes", 1, true) or string.find(compact, "enzyme", 1, true) then _bqNeededItems["enzymes"] = true
						elseif string.find(compact, "oil", 1, true) then _bqNeededItems["oil"] = true
						elseif string.find(compact, "glue", 1, true) then _bqNeededItems["glue"] = true
						elseif string.find(compact, "glitter", 1, true) then _bqNeededItems["glitter"] = true
						elseif string.find(compact, "magicbean", 1, true) then _bqNeededItems["magicbean"] = true
						elseif string.find(compact, "neonberry", 1, true) then _bqNeededItems["neonberry"] = true
						elseif string.find(compact, "bitterberry", 1, true) then _bqNeededItems["bitterberry"] = true
						elseif string.find(compact, "mooncharm", 1, true) then _bqNeededItems["mooncharm"] = true
						elseif string.find(compact, "ticket", 1, true) then _bqNeededItems["ticket"] = true
						elseif string.find(compact, "stinger", 1, true) then _bqNeededItems["stinger"] = true
						elseif string.find(compact, "gumdrop", 1, true) then _bqNeededItems["gumdrops"] = true
						elseif string.find(compact, "jellybean", 1, true) then _bqNeededItems["jellybeans"] = true
						elseif string.find(compact, "cloudvial", 1, true) then _bqNeededItems["cloudvial"] = true
						elseif string.find(compact, "fielddice", 1, true) then _bqNeededItems["fielddice"] = true
						elseif string.find(compact, "smoothdice", 1, true) then _bqNeededItems["smoothdice"] = true
						elseif string.find(compact, "microconverter", 1, true) then _bqNeededItems["microconverter"] = true
						elseif string.find(compact, "starjelly", 1, true) then _bqNeededItems["starjelly"] = true
						elseif string.find(compact, "royaljelly", 1, true) then _bqNeededItems["royaljelly"] = true
						else
							_bqNeededItems[compact] = true
						end
					end
					if v905 and v905.Quests and type(v905.Quests.Active) == "table" then
						for _, aq in ipairs(v905.Quests.Active) do
							local qt = t11.QuestTypes[aq.Name]
							if qt and not qt.Hidden and qt.Theme == "Xmas" and qt.NPC then
								local prog = u60(t11.Quests.Progress, nil, qt.Name, v905)
								if type_(prog) == "table" then
									for ti, pv in prog do
										if pv and type(pv[1]) == "number" and pv[1] < 1 then
											local tDef = qt.Tasks and qt.Tasks[ti]
											if tDef then
												_bqHasAnyXmas = true
												local tt = tostring(tDef.Type or "")
												local tgs = ""
												if type_(tDef.Tag) == "string" then tgs = tDef.Tag
												elseif type_(tDef.Tag) == "table" then
													local ps = {}
													for _, tv in tDef.Tag do
														if type_(tv) == "string" then table.insert(ps, tv) end
													end
													tgs = table.concat(ps, " ")
												end
												local ms = string.lower(tostring(tDef.MonsterType or ""))
												local lt = string.lower(tt .. " " .. tgs .. " " .. tostring(tDef.Item or ""))
												if tt == "Collect Pollen" then _bqNeeded.farmPollen = true; _bqNeeded.collectHoney = true
												elseif tt == "Collect Goo" then _bqNeeded.collectGoo = true
												elseif tt == "Defeat Puffshrooms" then _bqNeeded.farmPuffs = true
												elseif tt == "Use Toy" then _bqNeeded.toys = true
												elseif tt == "Match Pairs" then _bqNeeded.memoryMatch = true
												elseif tt == "Donate To Wind Shrine" then _bqNeeded.windShrine = true
												elseif tt == "Craft Ingredients" then _bqNeeded.craftItems = true; _noteNeededItem(tDef.Item or tgs)
												elseif tt == "Share Jelly Beans" then _bqNeeded.shareBeans = true
												elseif tt == "Collect Nectar" then _bqNeeded.nectars = true; _bqNeeded.planters = true
												elseif tt == "Use Items" then _bqNeeded.useItems = true; _bqNeeded.feedBees = true; _noteNeededItem(tDef.Item)
												elseif tt == "Collect Items" then
													if tDef.Source == "Planter" then _bqNeeded.planters = true end
													_noteNeededItem(tDef.Item or tgs)
												elseif tt == "Defeat Monsters" then
													if string.find(ms, "snowbear", 1, true) or string.find(ms, "snow bear", 1, true) then _bqNeeded.snowbear = true
													elseif string.find(ms, "stick bug", 1, true) or string.find(ms, "stickbug", 1, true) then _bqNeeded.stickBug = true
													elseif string.find(ms, "robo party", 1, true) or string.find(ms, "party cog", 1, true) or string.find(ms, "mechsquito", 1, true) or string.find(ms, "cogmower", 1, true) or string.find(ms, "cogturret", 1, true) then _bqNeeded.roboParty = true
													elseif string.find(ms, "ant", 1, true) then _bqNeeded.ants = true
													elseif string.find(ms, "crab", 1, true) or string.find(ms, "snail", 1, true) or string.find(ms, "tunnel", 1, true) or string.find(ms, "king beetle", 1, true) or string.find(ms, "mondo", 1, true) or string.find(ms, "vicious", 1, true) or string.find(ms, "commando", 1, true) or string.find(ms, "windy", 1, true) then _bqNeeded.bosses = true
													else _bqNeeded.mobs = true end
												elseif tt == "Have Total" and type_(tDef.Tag) == "table" and tDef.Tag[1] == "Petals" then
													_bqNeeded.farmLobs = true
												end
												if string.find(lt, "planter", 1, true) then _bqNeeded.planters = true end
												if string.find(lt, "snowflake", 1, true) then _bqNeeded.snowflakes = true; _bqNeededItems["snowflake"] = true end
												if string.find(lt, "bubble", 1, true) then _bqNeeded.bubbles = true end
												if string.find(lt, "flame", 1, true) then _bqNeeded.flames = true end
												if string.find(lt, "leaf", 1, true) or string.find(lt, "leaves", 1, true) then _bqNeeded.leaves = true end
												if string.find(lt, "coconut", 1, true) then _bqNeeded.coconuts = true end
												if string.find(lt, "cloud", 1, true) then _bqNeeded.clouds = true end
												if string.find(lt, "balloon", 1, true) then _bqNeeded.balloons = true end
												if string.find(lt, "firefl", 1, true) or string.find(lt, "sparkle", 1, true) then _bqNeeded.fireflies = true end
												if string.find(lt, "meteor", 1, true) or string.find(lt, "falling star", 1, true) or string.find(lt, "star shower", 1, true) then _bqNeeded.meteors = true end
												if string.find(lt, "lob", 1, true) or string.find(lt, "petal", 1, true) or string.find(lt, "bloom", 1, true) then _bqNeeded.farmLobs = true end
												if string.find(lt, "focus", 1, true) then _bqNeeded.focusTokens = true end
												if string.find(lt, "rage", 1, true) then _bqNeeded.rageTokens = true end
												if string.find(lt, "duped", 1, true) then _bqNeeded.dupedTokens = true end
												if string.find(lt, "mark", 1, true) then _bqNeeded.standMarks = true end
												if string.find(lt, "boost", 1, true) or string.find(lt, "bomb", 1, true) then _bqNeeded.boostBomb = true end
											end
										end
									end
								end
							end
						end
					end
					-- Lazily resolve EggTypes icon IDs once for quest-needed item pickup priority (Soft Wax, Hard Wax, etc.)
					if not _G._AtlasItemIconMap then
						local iconMap = {
							["8277780065"] = "hardwax",
							["8277781666"] = "causticwax",
							["8277783113"] = "swirledwax",
							["8310376128"] = "turpentine",
							["2545746569"] = "oil",
							["2584584968"] = "enzymes",
							["2504978518"] = "glue",
							["2542899798"] = "glitter",
							["3835877932"] = "tropicaldrink",
							["2495935291"] = "redextract",
							["2495936060"] = "blueextract",
							["2529092020"] = "magicbean",
							["6077173317"] = "gingerbreadbear",
							["4483267595"] = "neonberry",
							["1674871631"] = "ticket",
							["2319943273"] = "starjelly",
							["3030569073"] = "cloudvial",
							["4935580111"] = "purplepotion",
							["5144657109"] = "supersmoothie",
						}
						pcall(function()
							local ef = ReplicatedStorage:FindFirstChild("EggTypes")
							if ef then
								for _, ch in ipairs(ef:GetChildren()) do
									if ch:IsA("Decal") or ch:IsA("ImageLabel") then
										local base = ch.Name:gsub("Icon$", "")
										local id = string.match(tostring(ch:IsA("Decal") and ch.Texture or ch.Image), "%d+")
										if id and base ~= "" then
											iconMap[id] = string.lower((base:gsub("[%s%-_]", "")))
										end
									end
								end
							end
						end)
						_G._AtlasItemIconMap = iconMap
					end
					_G._AtlasQuestNeededItems = _bqNeededItems
					_G._AtlasIsQuestNeededToken = function(iconId)
						if not iconId then return false end
						local need = _G._AtlasQuestNeededItems
						if not need or next(need) == nil then return false end
						local map = _G._AtlasItemIconMap
						local key = map and map[tostring(iconId)]
						return (key ~= nil and need[key] == true)
					end
					local _bqNeededLabels = {}
					for bk, lbl in _bqLabelMap do
						if _bqNeeded[bk] then table.insert(_bqNeededLabels, lbl) end
					end
					table.sort(_bqNeededLabels)
					p213.smartBqNeeded = _bqNeeded
					p213.smartBqItems = _bqNeededItems
					p213.smartBqLabels = _bqNeededLabels
					local function _bqOn(key)
						if ignoreEnabled then return true end
						if smartMode and _bqHasAnyXmas then
							return _bqNeeded[key] == true
						end
						if not _bq then return true end
						return _bq[key] ~= false
					end
					local function _aqAllow(flag, isXmasQ, bqKey)
						if ignoreEnabled then return true end
						if isXmasQ and smartMode and _bqHasAnyXmas then
							return bqKey == nil or _bqNeeded[bqKey] == true
						end
						return autoquest[flag] == true
					end
					local function _bqAny(...)
						for i = 1, select("#", ...) do
							if _bqOn(select(i, ...)) then return true end
						end
						return false
					end
					local function _bqItemAllowed(str)
						local ls = string.lower(tostring(str or ""))
						if string.find(ls, "soft wax", 1, true) or string.find(ls, "softwax", 1, true) then
							return _bqOn("softWax")
						elseif string.find(ls, "hard wax", 1, true) or string.find(ls, "hardwax", 1, true) then
							return _bqOn("hardWax")
						elseif string.find(ls, "swirled wax", 1, true) or string.find(ls, "swirledwax", 1, true) then
							return _bqOn("swirledWax")
						elseif string.find(ls, "caustic wax", 1, true) or string.find(ls, "causticwax", 1, true) then
							return _bqOn("causticWax")
						elseif string.find(ls, "snowflake", 1, true) then
							return _bqOn("snowflakes")
						end
						return true
					end
					local list = {}
					local priority = {}
					local planters = {}
					local puffshrooms = {}
					local function _matchObjKind(str)
						if not str or str == "" then
							return nil
						end
						local ls = string.lower(tostring(str))
						if string.find(ls, "snowbear", 1, true) or string.find(ls, "snow bear", 1, true) then
							return _bqOn("snowbear") and "Snowbear" or nil
						elseif string.find(ls, "stick bug", 1, true) or string.find(ls, "stickbug", 1, true) or string.find(ls, "stick nymph", 1, true) then
							return _bqOn("stickBug") and "StickBug" or nil
						elseif string.find(ls, "robo party", 1, true) or string.find(ls, "party cog", 1, true) or string.find(ls, "mechsquito", 1, true) or string.find(ls, "cogmower", 1, true) or string.find(ls, "cogturret", 1, true) then
							return _bqOn("roboParty") and "RoboParty" or nil
						elseif string.find(ls, "snowflake", 1, true) then
							return _bqOn("snowflakes") and "Snowflakes" or nil
						elseif string.find(ls, "bubble", 1, true) then
							return _bqOn("bubbles") and "Bubbles" or nil
						elseif string.find(ls, "flame", 1, true) then
							return _bqOn("flames") and "Flames" or nil
						elseif string.find(ls, "leaf", 1, true) or string.find(ls, "leaves", 1, true) then
							return _bqOn("leaves") and "Leaves" or nil
						elseif string.find(ls, "coconut", 1, true) then
							return _bqOn("coconuts") and "Coconuts" or nil
						elseif string.find(ls, "cloud", 1, true) then
							return _bqOn("clouds") and "Clouds" or nil
						elseif string.find(ls, "balloon", 1, true) then
							return _bqOn("balloons") and "Balloons" or nil
						elseif string.find(ls, "sparkle", 1, true) then
							return _bqOn("fireflies") and "Sparkles" or nil
						elseif string.find(ls, "firefl", 1, true) then
							return _bqOn("fireflies") and "Fireflies" or nil
						elseif string.find(ls, "meteor", 1, true) or string.find(ls, "falling star", 1, true) or string.find(ls, "star shower", 1, true) then
							return _bqOn("meteors") and "Showers" or nil
						end
						return nil
					end
					local function _tagText(tagVal)
						if type_(tagVal) == "string" then
							return tagVal
						elseif type_(tagVal) == "table" then
							local parts = {}
							for _, tv in tagVal do
								if type_(tv) == "string" then
									table.insert(parts, tv)
								end
							end
							return table.concat(parts, " ")
						end
						return ""
					end
					local function _isGenericTokenTag(tagStr)
						local lt = string.lower(tostring(tagStr or ""))
						for _, kw in ipairs({
							"honey", "gift", "festive", "boost", "bomb", "focus", "melody",
							"haste", "mark", "token link", "baby love", "inspire", "ability",
							"tornado", "gumdrop", "treat", "blueberry", "strawberry",
							"pineapple", "sunflower", "honeystorm", "ticket", "gingerbread",
							"royal jelly", "bitterberry", "neonberry", "oil", "enzyme", "glue",
							"tropical", "glitter", "magic bean", "extract", "jelly bean",
							"star", "token", "pollen", "goo"
						}) do
							if string.find(lt, kw, 1, true) then
								return true
							end
						end
						return false
					end
					local function _parsePollenLimit(raw)
						if type(raw) == "number" then return raw > 0 and raw or nil end
						if type(raw) ~= "string" then return nil end
						local s = string.lower((raw:gsub("[%s,]", "")))
						if s == "" then return nil end
						local numStr, suf = string.match(s, "^([%d%.]+)([kmbtq]?)$")
						local num = tonumber(numStr)
						if not num or num <= 0 then return nil end
						local mult = ({k = 1e3, m = 1e6, b = 1e9, t = 1e12, q = 1e15})[suf] or 1
						return num * mult
					end
					local function _fmtShortAmt(val)
						if type(val) ~= "number" or val <= 0 then return "" end
						if val >= 1e15 then return string.format("%.2gQ", val / 1e15) end
						if val >= 1e12 then return string.format("%.2gT", val / 1e12) end
						if val >= 1e9 then return string.format("%.2gB", val / 1e9) end
						if val >= 1e6 then return string.format("%.2gM", val / 1e6) end
						if val >= 1e3 then return string.format("%.2gK", val / 1e3) end
						return tostring(math.floor(val))
					end
					local _activePollenObjItems = {}
					local _activePollenObjKeyMap = {}
					local function _isQuestPollenIgnored(v913, v917, taskIdx, taskType)
						if taskType ~= "Collect Pollen" and taskType ~= "Collect Goo" then return false end
						local desc = v917.Description
						if type_(desc) ~= "string" then desc = u60(desc, v905) end
						local descStr = type_(desc) == "string" and desc or ""
						local amt = v917.Amount
						if type_(amt) == "function" then amt = u60(amt, v905) end
						local amtNum = type_(amt) == "number" and amt or 0
						local qTitle = tostring(v913.DisplayName or v913.Name or "")
						local qNpc = tostring(v913.NPC or "")
						local objKey = tostring(v913.Name or qTitle) .. "::" .. tostring(taskIdx)
						local shortAmt = _fmtShortAmt(amtNum)
						local targetTag = v917.Zone or v917.Color or "Any"
						local objLabel = string.format("%s: %s %s%s", qNpc ~= "" and qNpc or qTitle, shortAmt ~= "" and (shortAmt .. " ") or "", tostring(targetTag), taskType == "Collect Goo" and " Goo" or "")
						if not _activePollenObjKeyMap[objKey] then
							_activePollenObjKeyMap[objKey] = objLabel
							table.insert(_activePollenObjItems, objLabel)
						end
						local igList = autoquest.ignorePollenList
						if type(igList) == "table" and (igList[objLabel] == true or igList[objKey] == true) then
							return true
						end
						local lowDesc = string.lower(descStr)
						local lowDescNoComma = lowDesc:gsub(",", "")
						if taskType == "Collect Pollen" then
							local col = tostring(v917.Color or "")
							if autoquest.ignoreWhitePollen and (col == "White" or string.find(lowDesc, "white pollen", 1, true)) then
								return true
							end
							if autoquest.ignoreRedPollen and (col == "Red" or string.find(lowDesc, "red pollen", 1, true)) then
								return true
							end
							if autoquest.ignoreBluePollen and (col == "Blue" or string.find(lowDesc, "blue pollen", 1, true)) then
								return true
							end
							if autoquest.ignoreMixedPollen and col == "" and not v917.Zone then
								return true
							end
						end
						if type(autoquest.ignorePollenFields) == "table" and v917.Zone and autoquest.ignorePollenFields[v917.Zone] == true then
							return true
						end
						if autoquest.ignorePollenOverEnabled and amtNum > 0 then
							local lim = _parsePollenLimit(autoquest.ignorePollenOver)
							if lim and amtNum >= lim then
								return true
							end
						end
						local customRaw = tostring(autoquest.ignorePollenCustom or "")
						if customRaw ~= "" then
							local hay = string.lower(qTitle .. " " .. qNpc .. " " .. tostring(v917.Zone or "") .. " " .. tostring(v917.Color or "") .. " " .. shortAmt .. " " .. descStr)
							local hayNC = hay:gsub(",", "")
							for pat in string.gmatch(customRaw, "[^,;]+") do
								local tr = (pat:gsub("^%s+", ""):gsub("%s+$", ""))
								if tr ~= "" then
									local lp = string.lower(tr)
									local lpNC = lp:gsub(",", "")
									if string.find(hay, lp, 1, true) or string.find(hayNC, lpNC, 1, true) then
										return true
									end
								end
							end
						end
						return false
					end
					for _, v in ipairs(v905.Quests.Active) do
						local v913 = t11.QuestTypes[v.Name]
						if v913 and not v913.Hidden and v913.NPC and (autoquest.xmas and v913.Theme == "Xmas" or v913.Theme ~= "Xmas") and p213.CheckNpc(v913.NPC, autoquest, v913) then
							local isXmasQ = (v913.Theme == "Xmas")
							local v914 = u60(t11.Quests.Progress, nil, v913.Name, v905)
							if v914 and type_(v914) == "table" then
								for k, v2 in v914 do
									if v2[1] < 1 then
										local v917 = v913.Tasks[k]
										if not v917 then continue end
										local t70 = {}
										local taskType = v917.Type
										local tagStr = _tagText(v917.Tag)
										local mobStr = tostring(v917.MonsterType or "")
										local extraSnowflakeTask = nil
										local _isBossMob = false
										do
											local lm = string.lower(mobStr)
											_isBossMob = string.find(lm, "crab", 1, true) ~= nil
												or string.find(lm, "snail", 1, true) ~= nil
												or string.find(lm, "tunnel", 1, true) ~= nil
												or string.find(lm, "king beetle", 1, true) ~= nil
												or string.find(lm, "mondo", 1, true) ~= nil
												or string.find(lm, "vicious", 1, true) ~= nil
												or string.find(lm, "commando", 1, true) ~= nil
												or string.find(lm, "windy", 1, true) ~= nil
										end
										local _pollenIgnored = _isQuestPollenIgnored(v913, v917, k, taskType)
										if _pollenIgnored then
											-- Skipped by user's Ignore Quest Pollen rules
										elseif _aqAllow("pollen", isXmasQ, "farmPollen") and (not isXmasQ or _bqAny("farmPollen", "collectHoney")) and taskType == "Collect Pollen" then
											t70.Type = "Farm"
										elseif _aqAllow("goo", isXmasQ, "collectGoo") and (not isXmasQ or _bqOn("collectGoo")) and taskType == "Collect Goo" then
											t70.Type = "Goo"
										elseif taskType == "Defeat Monsters" then
											local mobKind = beesmasObjs and _matchObjKind(mobStr) or nil
											if mobKind == "Snowbear" or mobKind == "StickBug" or mobKind == "RoboParty" then
												t70.Type = mobKind
											elseif _aqAllow("ants", isXmasQ, "ants") and (not isXmasQ or _bqOn("ants")) and u108 >= 20 and string.find(mobStr, "Ant", 1, true) then
												t70.Type = "Ant"
											elseif _aqAllow("mobs", isXmasQ, _isBossMob and "bosses" or "mobs") and (not isXmasQ or (_isBossMob and _bqOn("bosses") or (not _isBossMob and _bqOn("mobs")))) then
												t70.Type = "Mob"
											end
										elseif _aqAllow("dupedtokens", isXmasQ, "dupedTokens") and (not isXmasQ or _bqOn("dupedTokens")) and taskType == "Collect Tokens" and tagStr == "Duped Ability" then
											t70.Type = "Duped"
										elseif _aqAllow("ragetokens", isXmasQ, "rageTokens") and (not isXmasQ or _bqOn("rageTokens")) and taskType == "Collect Tokens" and tagStr == "Rage" then
											t70.Type = "Rage"
										elseif _aqAllow("toys", isXmasQ, "toys") and (not isXmasQ or _bqOn("toys")) and taskType == "Use Toy" then
											t70.Type = "Toy"
										elseif _aqAllow("memorymatch", isXmasQ, "memoryMatch") and (not isXmasQ or _bqAny("memoryMatch", "winterMM")) and taskType == "Match Pairs" then
											t70.Type = "Match"
										elseif _aqAllow("windshrine", isXmasQ, "windShrine") and (not isXmasQ or _bqOn("windShrine")) and taskType == "Donate To Wind Shrine" and u108 >= 35 then
											t70.Type = "Donate"
										elseif _aqAllow("craft", isXmasQ, "craftItems") and (not isXmasQ or (_bqOn("craftItems") and _bqItemAllowed(v917.Item or tagStr))) and taskType == "Craft Ingredients" then
											t70.Type = "Craft"
										elseif _aqAllow("sharebeans", isXmasQ, "shareBeans") and (not isXmasQ or _bqOn("shareBeans")) and taskType == "Share Jelly Beans" then
											t70.Type = "Share"
										elseif _aqAllow("puffshrooms", isXmasQ, "farmPuffs") and (not isXmasQ or _bqOn("farmPuffs")) and taskType == "Defeat Puffshrooms" and (not v917.Zone or t13[v917.Zone]) then
											t70.Type = "Puffshrooms"
										elseif _aqAllow("blooms", isXmasQ, "farmLobs") and (not isXmasQ or _bqOn("farmLobs")) and taskType == "Have Total" and type_(v917.Tag) == "table" and v917.Tag[1] == "Petals" then
											t70.Type = "Blooms"
										elseif _aqAllow("rj", isXmasQ, "useItems") and (not isXmasQ or _bqOn("useItems")) and taskType == "Use Items" and v917.Item == "RoyalJelly" then
											t70.Type = "RJ"
										elseif taskType == "Use Items" and v917.Item ~= "RoyalJelly" then
											if (_aqAllow("feedbees", isXmasQ, "feedBees") or _aqAllow("items", isXmasQ, "useItems")) and (not isXmasQ or (_bqAny("feedBees", "useItems") and _bqItemAllowed(v917.Item))) then
												t70.Type = "Items"
											end
											if beesmasObjs and _bqOn("snowflakes") and string.find(string.lower(tostring(v917.Item or "")), "snowflake", 1, true) then
												extraSnowflakeTask = {
													Type = "Snowflakes",
													Theme = v913.Theme,
													Title = v913.DisplayName or v913.Name,
													Description = "Collect Snowflakes",
													NPC = v913.NPC,
													Field = (v917.Zone and t13[v917.Zone]) and v917.Zone or nil
												}
											end
										elseif _aqAllow("levelbees", isXmasQ, nil) and taskType == "Have Bees" and v917.Level then
											t70.Type = "Level"
										elseif _aqAllow("planters", isXmasQ, "planters") and (not isXmasQ or _bqOn("planters")) and taskType == "Collect Tokens" and string.find(tagStr, "Planter", 1, true) then
											t70.Type = "Planter Tokens"
										elseif _aqAllow("planters", isXmasQ, "planters") and (not isXmasQ or (_bqOn("planters") and _bqItemAllowed(v917.Item or tagStr))) and taskType == "Collect Items" and v917.Source == "Planter" then
											t70.Type = "Planter Items"
										elseif (_aqAllow("planters", isXmasQ, "planters") or _aqAllow("nectars", isXmasQ, "nectars")) and (not isXmasQ or _bqOn("nectars")) and taskType == "Collect Nectar" and v917.NectarType then
											t70.Type = "Planter Nectar"
										elseif beesmasObjs then
											local directKind = _matchObjKind(taskType)
											if directKind then
												t70.Type = directKind
											elseif taskType == "Collect Tokens" then
												local tokKind = _matchObjKind(tagStr)
												if tokKind then
													t70.Type = tokKind
												else
													local ltag = string.lower(tagStr)
													local tokAllowed = true
													if isXmasQ then
														if string.find(ltag, "focus", 1, true) then tokAllowed = _bqOn("focusTokens")
														elseif string.find(ltag, "rage", 1, true) then tokAllowed = _bqOn("rageTokens")
														elseif string.find(ltag, "duped", 1, true) then tokAllowed = _bqOn("dupedTokens")
														elseif string.find(ltag, "mark", 1, true) then tokAllowed = _bqOn("standMarks")
														elseif string.find(ltag, "boost", 1, true) or string.find(ltag, "bomb", 1, true) then tokAllowed = _bqOn("boostBomb")
														end
													end
													if tokAllowed and (_isGenericTokenTag(tagStr) or v917.Zone or v917.Color) then
														t70.Type = "Token"
													end
												end
											elseif taskType == "Collect Items" and v917.Source ~= "Planter" then
												local itemStr = tostring(v917.Item or "")
												if isXmasQ and not _bqItemAllowed(itemStr) then
													-- disabled by mini Beesmas quest toggle
												elseif string.find(string.lower(itemStr), "snowflake", 1, true) then
													t70.Type = "Snowflakes"
												elseif v917.Zone or v917.Color then
													t70.Type = "Token"
												end
											elseif taskType == "Have Total" then
												local htKind = _matchObjKind(tagStr)
												if htKind then
													t70.Type = htKind
												elseif string.find(string.lower(tagStr), "duped", 1, true) and t18.corruptedfield and (not isXmasQ or _bqOn("dupedTokens")) then
													t70.Type = "Duped"
												end
											end
										end
										if extraSnowflakeTask then
											table.insert(list, extraSnowflakeTask)
										end
										if t70.Type then
											local Description = v917.Description
											if type_(Description) ~= "string" then
												Description = u60(Description, v905)
											end
											if type_(Description) ~= "string" then
												Description = tostring(taskType or t70.Type)
											end
											if type_(Description) == "string" then
												t70.Theme = v913.Theme
												t70.Description = Description
												t70.Title = v913.DisplayName or v913.Name
												if t70.Type ~= "Farm" and t70.Type ~= "Goo" then
													if t70.Type == "Duped" and t18.corruptedfield then
														t70.Field = t18.corruptedfield
														t70.NPC = v913.NPC
														table.insert(list, t70)
													elseif t70.Type == "Blooms" then
														local field =(v917.Tag[3] == "InByColor" or v917.Tag[3] == "In") and v917.Tag[4]
														local v921
														if field then
															v921 = v917.Tag[5]
														else
															v921 = v917.Tag[3]
														end
														if field and t13[field] then
															t70.Field = field
															t70.NPC = v913.NPC
															table.insert(list, t70)
														elseif not field and v921 then
															t70.Color = v921
															t70.NPC = v913.NPC
															table.insert(list, t70)
														end
													elseif t70.Type == "Puffshrooms" then
														t70.Field = v917.Zone
														table.insert(puffshrooms, t70)
													elseif t70.Type == "Ant" or t70.Type == "Rage" or t70.Type == "Match" or t70.Type == "Snowbear" or t70.Type == "StickBug" or t70.Type == "RoboParty" then
														t70.NPC = v913.NPC
														table.insert(priority, t70)
													elseif t70.Type == "Mob" then
														t70.MonsterType = v917.MonsterType
														t70.NPC = v913.NPC
														table.insert(priority, t70)
													elseif t70.Type == "Toy" then
														t70.Toy = v917.Toy
														t70.NPC = v913.NPC
														table.insert(priority, t70)
													elseif t70.Type == "Snowflakes" or t70.Type == "Bubbles" or t70.Type == "Flames" or t70.Type == "Leaves" or t70.Type == "Sparkles" or t70.Type == "Coconuts" or t70.Type == "Clouds" or t70.Type == "Balloons" or t70.Type == "Fireflies" or t70.Type == "Showers" or t70.Type == "Token" then
														local Amount = v917.Amount
														if type_(Amount) == "function" then
															Amount = u60(Amount, v905)
														end
														t70.Field = (v917.Zone and t13[v917.Zone]) and v917.Zone or nil
														t70.Color = v917.Color
														t70.Tag = tagStr ~= "" and tagStr or nil
														t70.Amount = type_(Amount) == "number" and Amount or nil
														t70.NPC = v913.NPC
														if t70.Type == "Fireflies" or t70.Type == "Showers" then
															table.insert(priority, t70)
														end
														table.insert(list, t70)
													elseif t70.Type == "Planter Tokens" then
														local v922, v923 = string.gsub(tagStr, "Planter In ", "")
														if t13[v922] then
															t70.Field = v922
														elseif v923 == 0 then
															t70.Planter = tagStr
														end
														table.insert(planters, t70)
													elseif t70.Type == "Planter Items" then
														t70.Item = v917.Item
														table.insert(planters, t70)
													elseif t70.Type == "Planter Nectar" then
														t70.NectarType = v917.NectarType
														t70.Progress = v2
														table.insert(planters, t70)
													end
												elseif v917.Zone == "Ant Field" and autoquest.ants and u108 >= 20 then
													t70.Type = "Ant"
													table.insert(priority, t70)
												elseif autoquest.tools and v917.Tag and table.find(t30.tools, v917.Tag) then
													t70.Type = "Tool"
													t70.Tool = v917.Tag
													table.insert(priority, t70)
												elseif v917.Zone and t13[v917.Zone] then
													local Amount = v917.Amount
													if type_(Amount) == "function" then
														Amount = u60(Amount, v905)
													end
													t70.Type2 = "Field"
													t70.Field = v917.Zone
													t70.Amount = Amount
													t70.NPC = v913.NPC
													table.insert(list, t70)
												elseif v917.Color then
													local Amount = v917.Amount
													if type_(Amount) == "function" then
														Amount = u60(Amount, v905)
													end
													t70.Type2 = "Color"
													t70.Color = v917.Color
													t70.Amount = Amount
													t70.NPC = v913.NPC
													table.insert(list, t70)
												end
											end
										end
									end
								end
							end
						end
					end
					local n27 = 0
					if autoquest.bearpriority then
						if autoquest.bearpriority2 then
							for _, v in autoquest.bearpriority2 do
								if v[1] and n27 < v[2] then
									n27 = v[2]
								end
							end
						end
					end
					table.sort(list, function(p214, p215)
						if p213.Current then
							if p214.Title == p213.Current.Title and p214.Description == p213.Current.Description then
								return true
							end
							if p215.Title == p213.Current.Title and p215.Description == p213.Current.Description then
								return false
							end
						end
						local n28 = 0
						local n29 = 0
						if autoquest.bearpriority and autoquest.bearpriority2 then
							local v931 = autoquest.bearpriority2[p214.NPC]
							if v931 then
								if v931[1] then
									n28 +=(n27 + 1 - v931[2]) * 100
								end
							end
							local v932 = autoquest.bearpriority2[p215.NPC]
							if v932 then
								if v932[1] then
									n29 +=(n27 + 1 - v932[2]) * 100
								end
							end
						end
						if p214.Type == "Duped" then
							n28 += 20
						elseif p214.Type == "Snowflakes" or p214.Type == "Showers" or p214.Type == "Fireflies" or p214.Type == "Sparkles" then
							n28 += 14
						elseif p214.Type == "Bubbles" or p214.Type == "Flames" or p214.Type == "Balloons" or p214.Type == "Coconuts" or p214.Type == "Clouds" or p214.Type == "Leaves" or p214.Type == "Token" then
							n28 += 8
						elseif p214.Type2 == "Field" then
							n28 += 2
						elseif p214.Type2 == "Color" then
							n28 += 1
						end
						if p215.Type == "Duped" then
							n29 += 20
						elseif p215.Type == "Snowflakes" or p215.Type == "Showers" or p215.Type == "Fireflies" or p215.Type == "Sparkles" then
							n29 += 14
						elseif p215.Type == "Bubbles" or p215.Type == "Flames" or p215.Type == "Balloons" or p215.Type == "Coconuts" or p215.Type == "Clouds" or p215.Type == "Leaves" or p215.Type == "Token" then
							n29 += 8
						elseif p215.Type2 == "Field" then
							n29 += 2
						elseif p215.Type2 == "Color" then
							n29 += 1
						end
						if p214.Type == "Goo" then
							n28 += 5
						end
						if p215.Type == "Goo" then
							n29 += 5
						end
						if autoquest.xmasprio then
							if p214.Theme == "Xmas" then
								n28 += 25
							end
							if p215.Theme == "Xmas" then
								n29 += 25
							end
						end
						if n29 < n28 then
							return true
						end
						if n28 == n29 and p214.Amount and p215.Amount then
							return p214.Amount < p215.Amount
						end
						return false
					end)
					table.sort(priority, function(p214, p215)
						if autoquest.xmasprio then
							local xa = (p214.Theme == "Xmas") and 1 or 0
							local xb = (p215.Theme == "Xmas") and 1 or 0
							if xa ~= xb then
								return xa > xb
							end
						end
						return false
					end)
					table.sort(planters, function(p216, p217)
						if p216.Type == p217.Type then
							return false
						end
						return p216.Type == "Planter Items"
					end)
					p213.lastcheck = os.clock()
					p213.priority = priority
					p213.list = list
					p213.planters = planters
					p213.puffshrooms = puffshrooms
					p213.activePollenObjs = _activePollenObjItems
					if _G._AtlasSyncSmartBqUI then
						pcall(_G._AtlasSyncSmartBqUI, _bqNeededLabels)
					end
				end
			}
			local _matActiveDur = {
				Stinger = 30,
				Enzymes = 600,
				Oil = 600,
				Glue = 600,
				["Red Extract"] = 600,
				["Blue Extract"] = 600,
				["Tropical Drink"] = 600,
				["Purple Potion"] = 900,
				["Super Smoothie"] = 1200,
				["Cloud Vial"] = 180,
				Snowflake = 600,
				["Jelly Beans"] = 30,
			}
			local _stingerSawLog = {}
			local function _pruneStarSawLog(nowSec)
				local w = 1
				for i = 1, #_stingerSawLog do
					local ts = _stingerSawLog[i]
					if (nowSec - ts) < 35 then
						_stingerSawLog[w] = ts
						w += 1
					end
				end
				for i = w, #_stingerSawLog do
					_stingerSawLog[i] = nil
				end
			end
			local function _canFireStarSawStinger(nowSec)
				_pruneStarSawLog(nowSec)
				return #_stingerSawLog < 3
			end
			local function _recordStarSawStinger(nowSec)
				if #_stingerSawLog >= 16 then
					_pruneStarSawLog(nowSec)
				end
				_stingerSawLog[#_stingerSawLog + 1] = nowSec
			end
			local function _isMaterialBuffActive(matName)
				if not matName or matName == "Gumdrops" then return false end
				if matName == "Cloud Vial" then
					return (u60(BuffTile.GetBuffInfo, "Cloud Boost") ~= nil) or (u60(BuffTile.GetBuffInfo, "Cloud Boost+") ~= nil)
				elseif matName == "Snowflake" then
					return (u60(BuffTile.GetBuffInfo, "Cool Breeze") ~= nil)
				elseif matName == "Jelly Beans" then
					return (u60(BuffTile.GetBuffInfo, "Jelly Bean Sharing") ~= nil) or (u60(BuffTile.GetBuffInfo, "Jelly Beans") ~= nil)
				end
				local tStart, stacks = u60(BuffTile.GetBuffInfo, matName)
				return tStart ~= nil and (type(stacks) ~= "number" or stacks > 0)
			end
			local function _isMaterialActive(matName, activeTimes)
				if not matName or matName == "Gumdrops" then return false end
				if _isMaterialBuffActive(matName) then return true end
				local dur = _matActiveDur[matName]
				local lastT = activeTimes and activeTimes[matName]
				if dur and lastT and (os.time() - lastT) < dur then
					return true
				end
				return false
			end
			local function v933(p218, p219, p220, p221, p222, p223, p224, p225)
				-- Never re-use a material while its buff is already active (except Gumdrops)
				if p218 ~= "Gumdrops" and _isMaterialActive(p218, p219) then
					return
				end
				if p222 then
					if p219[p218] then
						if not ((p221 or 15) *(p220 and 1 or 60) < os.time()- p219[p218]) then
							if p218 ~= "Stinger" then
								if p223 or p224 or p225 then
									if p219[p218] then
										local v934 = os.time()- p219[p218]
										local v935 = p221 or 15
										local v936 = p220 and 1 or 60
										if v935 * v936 < v934 then
											if _isMaterialActive(p218, p219) then
												return
											end
											return true
										end
									elseif not _isMaterialActive(p218, p219) then
										return true
									end
								end
							end
							return
						end
					end
					return true
				elseif p218 ~= "Stinger" then
					if p223 or p224 or p225 then
						if p219[p218] then
							if (p221 or 15) *(p220 and 1 or 60) < os.time()- p219[p218] and not _isMaterialActive(p218, p219) then
								return true
							end
						elseif not _isMaterialActive(p218, p219) then
							return true
						end
					end
				end
			end
			local t71 = {
				"Gumdrops",
				"Stinger",
				"Enzymes",
				"Glue",
				"Oil",
				"Snowflake",
				"Blue Extract",
				"Red Extract",
				"Jelly Beans",
				"Cloud Vial",
				"Tropical Drink",
				"Purple Potion",
				"Super Smoothie"
			}
			local t72 = {
				"Blue Drive",
				"Red Drive",
				"White Drive",
				"Glited Drive"
			}
			do
				u140 = function(p226, p227, p228)
					p227 = p227 or u60(ClientStatCache.Get)
					local PlayerActiveTimes = p227.PlayerActiveTimes
					local popStarAura = u60(BuffTile.GetBuffInfo, "Pop Star Aura")
					local scorchingStarAura = u60(BuffTile.GetBuffInfo, "Scorching Star Aura")
					local gummyStarAura = u60(BuffTile.GetBuffInfo, "Gummy Star Aura")
					local t73 = {t71}
					if p226.RBC then
						table.insert(t73, t72)
					end
					for _, v in ipairs(t73) do
						for _, v2 in ipairs(v) do
							local v948 = p227.Eggs[string.gsub(v2, " ", "")]
							if v948 and not (v948 <= 0) then
								local v949 = v2 == "Gumdrops" or v2 == "Snowflake" or v2 == "Stinger"
								local v950 = v2 == "Gumdrops" and (p226.Gumdrops or u60(BuffTile.GetBuffInfo, "Unlimited Gumdrops")) and (not PlayerActiveTimes[v2] or os.time()- PlayerActiveTimes[v2] > 2.5)
								local nowSec = os.time()
								local hasStarSaw = (p227.Abilities and p227.Abilities["Star Saw"]) and true or false
								if not p226.RBC then
									local materials2 = t12.toys.materials2 and t12.toys.materials2[v2]
									local starSawEnabled = (p226.StarSaw == true) or (t12.toys.materials and materials2 and materials2[1] and materials2[4] and (popStarAura or scorchingStarAura or gummyStarAura))
									local isStarSawStinger = (v2 == "Stinger") and hasStarSaw and starSawEnabled
									local matActive = _isMaterialActive(v2, PlayerActiveTimes)
									local superSmoothieActive = (v2 == "Oil") and _isMaterialActive("Super Smoothie", PlayerActiveTimes) or false
									-- Strict rule: never reuse an already-active material (exception: Star Saw can use a couple of Stingers), and never waste Oil while Super Smoothie is active
									if superSmoothieActive then
										continue
									end
									if v2 ~= "Gumdrops" and matActive and not isStarSawStinger then
										continue
									end
									if isStarSawStinger and matActive and not _canFireStarSawStinger(nowSec) then
										continue
									end
									local allowStarSawNow = isStarSawStinger and (not PlayerActiveTimes[v2] or (nowSec - PlayerActiveTimes[v2]) > 10)
									local allowCombatStinger = (v2 == "Stinger") and p226.Stingers and not matActive and (not PlayerActiveTimes[v2] or (nowSec - PlayerActiveTimes[v2]) > 29)
									local allowCombatEnzymes = (v2 == "Enzymes") and p226.Enzymes and not matActive and (not PlayerActiveTimes[v2] or (nowSec - PlayerActiveTimes[v2]) > 600)
									local allowCombatOil = (v2 == "Oil") and p226.Oil and not matActive and not superSmoothieActive and (not PlayerActiveTimes[v2] or (nowSec - PlayerActiveTimes[v2]) > 600)
									if not v950 and not allowStarSawNow and not allowCombatStinger and not allowCombatEnzymes and not allowCombatOil then
										if p226.Skip or not t12.toys.materials or not materials2 or not materials2[1] then
											continue
										end
										if not v933(v2, PlayerActiveTimes, v949, materials2[2], materials2[3], materials2[4] and popStarAura, materials2[5] and scorchingStarAura, materials2[6] and gummyStarAura) then
											continue
										end
									end
									if isStarSawStinger then
										_recordStarSawStinger(nowSec)
									end
									t6.log("Using material:", v2)
									Events.PlayerActivesCommand:FireServer({
										Name = v2
									})
									PlayerActiveTimes[v2] = nowSec
									continue
								end
								local v952 = string.find(v2, "Drive", 1, true)
								local v953
								local v954
								if not p226.Skip and t12.rbc.materials and t12.rbc.materials2 then
									local v955, v956, v957 = pairs(t12.rbc.materials2)
									local v958 = geniter(v955, v956, v957)
									while true do
										local v959 = table.pack(v958())
										if not v959[1] then
											break
										end
										local v960 = v959[2]
										local v961 = v959[3]
										if type_(v961) ~= "table" then
											continue
										end
										if string.find(v960, "Round ", 1, true) then
											local v962 = tonumber(string.match(v960, "%d+"))
											if not v962 or v962 < 1 or v962 > 25 then
												continue
											end
											if p226.Round ~= v962 then
												continue
											end
											v953 = v961[v2]
											break
										end
										if string.find(v960, "-", 1, true) then
											local v963 = tonumber(string.match(v960, "%d+"))
											local v964 = tonumber(string.match(v960, "%d+", string.find(v960, "-", 1, true) + 1))
											if v963 and v964 and v963 >= 1 and v964 <= 25 and v963 < v964 then
												for i_ = v963, v964 do
													if p226.Round == i_ then
														v953 = v961[v2]
														break
													end
												end
												if not v953 then
													continue
												end
											else
												continue
											end
										else
											for match in string.gmatch(v960, "%d+") do
												local v967 = tonumber(match)
												if v967 >= 1 and v967 <= 25 and p226.Round == v967 then
													v953 = v961[v2]
													break
												end
											end
											if not v953 then
												continue
											end
										end
										break
									end
								end
								if v953 then
									if v953[2] then
										local v968
										local v969, v970, v971 = pairs(v953[2])
										local v972 = geniter(v969, v970, v971)
										while true do
											local v973 = table.pack(v972())
											if not v973[1] then
												break
											elseif p226.Quests[v973[2] ] then
												v968 = true
												break
											end
										end
										if not v968 then
											if not v952 then
												continue
											end
											v954 = true
										end
									else
										if not v952 then
											continue
										end
										v954 = true
									end
								end
								if v952 then
									if not v953 or not v953[1] or not p228 and v953[3] then
										continue
									end
									local v974 = p227.Eggs[string.gsub(v2, " ", "")]
									if not v974 or v974 == 0 then
										continue
									end
									if v954 then
										if not p228 then
											continue
										end
										if not v953[4] or v974 ~= 5 then
											continue
										end
									end
									if v953[6] and v974 - 1 < v953[7] then
										continue
									end
									local v975 = u60(BuffTile.GetBuffInfo, v2)
									if v975 and p228 and v953[5] then
										wait(0.5)
										Humanoid.Health = 0
										LocalPlayer.CharacterAdded:Wait()
										wait(1)
										return
									end
									if not v975 then
										t6.log("Using material:", v2)
										Events.PlayerActivesCommand:FireServer({
											Name = v2
										})
										PlayerActiveTimes[v2] = os.time()
									end
									continue
								end
								local rbcStarSawOn = (p226.StarSaw == true) or (v953 and v953[1] and v953[4] and (popStarAura or scorchingStarAura or gummyStarAura))
								local isRbcStarSawStinger = (v2 == "Stinger") and hasStarSaw and rbcStarSawOn
								local matActiveRbc = _isMaterialActive(v2, PlayerActiveTimes)
								if v2 ~= "Gumdrops" and matActiveRbc and not isRbcStarSawStinger then
									continue
								end
								if isRbcStarSawStinger and matActiveRbc and not _canFireStarSawStinger(nowSec) then
									continue
								end
								local allowRbcStarSawNow = isRbcStarSawStinger and (not PlayerActiveTimes[v2] or (nowSec - PlayerActiveTimes[v2]) > 10)
								if not v950 and not allowRbcStarSawNow then
									if not v953 or not v953[1] then
										continue
									end
									if not (v2 == "Stinger" and v933(v2, PlayerActiveTimes, v949, 29, v953[3])) then
										if v2 == "Stinger" then
											continue
										end
										if not v933(v2, PlayerActiveTimes, v949, v953[3], v953[4], v953[5] and popStarAura, v953[6] and scorchingStarAura, v953[7] and gummyStarAura) then
											continue
										end
									end
								end
								if isRbcStarSawStinger then
									_recordStarSawStinger(nowSec)
								end
								t6.log("Using material:", v2)
								Events.PlayerActivesCommand:FireServer({
									Name = v2
								})
								PlayerActiveTimes[v2] = nowSec
							end
						end
					end
				end
			end
			handlers["Glue Dispenser"] = function(p229, p230)
				if (HumanoidRootPart.Position - p230).magnitude > 500 then
					if not v133(p229, workspace.Toys["Gummy Bee Claimer"].Platform.Position + Vector3.new( - 2, 0, 8), "Gummy Bee Claimer", nil, true) then
						return
					end
					if not t18.gummybee or os.clock()- t18.gummybee > 2 then
						local v976 = u60(ClientStatCache.Get, nil, {
							"PlayerActiveTimes",
							"Gumdrops"
						})
						while not p229.cancelled and v976 and os.time()- v976 < 2 do
							RunService.Heartbeat:Wait()
						end
						wait(0.2)
						v124(p229)
						if p229.cancelled then
							return
						end
						v125()
						local now2 = os.clock()
						while not p229.cancelled and os.clock()- now2 < 1 and (not t18.gummybee or os.clock()- t18.gummybee > 2) do
							RunService.Heartbeat:Wait()
						end
						if p229.cancelled then
							return
						end
					end
					Events.PlayerActivesCommand:FireServer({
						Name = "Gumdrops"
					})
					local now2 = os.clock()
					while not p229.cancelled do
						if os.clock()- now2 < 4 and (HumanoidRootPart.Position - p230).magnitude > 500 then
							RunService.Heartbeat:Wait()
							continue
						end
						break
					end
					if p229.cancelled or (HumanoidRootPart.Position - p230).magnitude > 500 then
						return
					end
					v124(p229)
					if p229.cancelled then
						return
					end
				end
				local now2 = os.clock()
				local Position2 = HumanoidRootPart.Position
				local n30 = 0
				while true do
					if p229.cancelled then
						return
					end
					if (HumanoidRootPart.Position - p230).magnitude < 8 then
						break
					end
					Humanoid:Move(Vector3.new(p230.X - HumanoidRootPart.Position.X, 0, p230.Z - HumanoidRootPart.Position.Z).Unit, false)
					local result = RunService.PreRender:Wait()
					if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position2).magnitude < 0.1) then
						Position2 = HumanoidRootPart.Position
						n30 = 0
						continue
					end
					n30 += result
					if n30 > 0.1 then
						return
					end
				end
				return true
			end
			t18.getBubbleOptWidth = function()
				local tw = t18 and t18.toolWidths
				if tw then
					if tw.waveLast and tw.waveLast > 0 then
						return tw.waveLast, true
					elseif tw.shurikenLast and tw.shurikenLast > 0 then
						return math.min(tw.shurikenLast, 6.0), true
					end
					return tw.fallbackWidth or 10, false
				end
				return 10, false
			end
			t18.pickBestBubbleCorridor = function(hrpPos, fieldName, optWidth, opts)
				local bubble = t18 and t18.bubble
				if not bubble or not hrpPos or not fieldName then
					return nil, nil, nil, false, 0
				end
				opts = opts or {}
				local onlyGold = opts.onlyGold == true
				local minDistSq = opts.minDistSq or 0
				local range = opts.range
				local origin = opts.origin
				local avoid = opts.avoid
				local rangeSq = range and (range * range) or nil
				local extraAhead = opts.extraAhead or 12
				local anyBubble = false
				local candidates = {}
				local fallbackKey, fallbackPos, fallbackD2
				local nowC = os.clock()
				for k, v in bubble do
					if opts.shouldAbort and opts.shouldAbort() then
						return nil, nil, nil, true, 0
					end
					if v.At and (nowC - v.At) > 12 then
						bubble[k] = nil
						continue
					end
					anyBubble = true
					if not onlyGold or v.Gold then
						local pos = v.Position
						if not v.Field then
							v.Field = v67(pos)
							if not v.Field then
								bubble[k] = nil
								continue
							end
						end
						if v.Field == fieldName then
							local dx = pos.X - hrpPos.X
							local dz = pos.Z - hrpPos.Z
							local d2 = dx * dx + dz * dz
							local ok = d2 >= minDistSq
							if ok and rangeSq and origin then
								local ox = pos.X - origin.X
								local oz = pos.Z - origin.Z
								if ox * ox + oz * oz > rangeSq then
									ok = false
								end
							end
							if ok and avoid and v122(pos, avoid) then
								ok = false
							end
							if ok then
								table.insert(candidates, {key = k, pos = pos, d2 = d2})
								if not fallbackPos or d2 < fallbackD2 then
									fallbackKey = k
									fallbackPos = pos
									fallbackD2 = d2
								end
							end
						end
					end
				end
				if#candidates == 0 then
					return nil, nil, nil, anyBubble, 0
				end
				if#candidates == 1 or not optWidth or optWidth <= 0 then
					return fallbackKey, fallbackPos, fallbackD2, anyBubble, #candidates
				end
				if#candidates > 28 then
					table.sort(candidates, function(a, b) return a.d2 < b.d2 end)
				end
				local evalCount = math.min(#candidates, 28)
				local halfW = optWidth * 0.5
				local bestHits = - 1
				local bestD2 = math.huge
				local bestKey, bestPos = fallbackKey, fallbackPos
				local bestDistSq = fallbackD2
				for i = 1, evalCount do
					local c = candidates[i]
					local dx = c.pos.X - hrpPos.X
					local dz = c.pos.Z - hrpPos.Z
					local len = math.sqrt(dx * dx + dz * dz)
					if len > 0.1 then
						local ux, uz = dx / len, dz / len
						local hits = 0
						for j = 1, evalCount do
							local o = candidates[j]
							local ox = o.pos.X - hrpPos.X
							local oz = o.pos.Z - hrpPos.Z
							local proj = ox * ux + oz * uz
							if proj >= - 2 and proj <= len + extraAhead then
								local perp = math.abs(ox * uz - oz * ux)
								if perp <= halfW then
									hits += 1
								end
							end
						end
						if hits > bestHits or (hits == bestHits and c.d2 < bestD2) then
							bestHits = hits
							bestD2 = c.d2
							bestKey = c.key
							bestPos = c.pos
							bestDistSq = c.d2
						end
					end
				end
				return bestKey, bestPos, bestDistSq, anyBubble, bestHits
			end
			local _faceOwnsShiftLock = false
			local _cachedEqTool = ""
			local _cachedEqToolAt = 0
			local _SMART_TOOLS = {"Petal Wand", "Tide Popper", "Dark Scythe", "Gummyballer"}
			local _bcGoldCache = {}
			local _flameAimCands = {}
			local function _getEquippedToolName()
				local nowT = os.clock()
				if (nowT - _cachedEqToolAt) < 0.6 and _cachedEqTool ~= "" then
					return _cachedEqTool
				end
				_cachedEqToolAt = nowT
				local eq = ""
				pcall(function()
					local val = u60(ClientStatCache.Get, nil, "EquippedCollector")
					if type(val) == "string" and val ~= "" then
						eq = val
					elseif Character then
						for i = 1, 4 do
							local nm = _SMART_TOOLS[i]
							if Character:FindFirstChild(nm) then
								eq = nm
								break
							end
						end
					end
				end)
				_cachedEqTool = eq
				return eq
			end
			local _bgOwnsAutoRotate = false
			local _bgLastHumanoid = nil
			local _bgName = "AtlasFaceBodyGyro"
			local function _getActiveHumanoid()
				if Humanoid and Humanoid.Parent then
					return Humanoid
				end
				local ch = LocalPlayer and LocalPlayer.Character
				if ch then
					return ch:FindFirstChildOfClass("Humanoid")
				end
				return nil
			end
			local function _destroyAtlasBodyGyros(hrp)
				if u109 then
					pcall(u109.Destroy, u109)
					u109 = nil
				end
				local ch = LocalPlayer and LocalPlayer.Character
				local targetHrp = hrp or HumanoidRootPart or (ch and ch:FindFirstChild("HumanoidRootPart"))
				if targetHrp and targetHrp.Parent then
					for _, child in ipairs(targetHrp:GetChildren()) do
						if child.ClassName == "BodyGyro" and (child.Name == _bgName or (child.Name == "BodyGyro" and child.P == 50000 and child.D == 500)) then
							pcall(child.Destroy, child)
						end
					end
				end
			end
			local function _restoreAutoRotate(force)
				local prevHum = _bgLastHumanoid
				local curHum = _getActiveHumanoid()
				if not _bgOwnsAutoRotate and not force then
					if prevHum and prevHum.Parent then
						pcall(function() prevHum.AutoRotate = true end)
					end
					_bgLastHumanoid = nil
					return
				end
				local restored = false
				if prevHum and prevHum.Parent then
					if pcall(function() prevHum.AutoRotate = true end) then
						restored = true
					end
				end
				if curHum and curHum.Parent then
					if pcall(function() curHum.AutoRotate = true end) then
						restored = true
					end
				end
				if restored or ((not prevHum or not prevHum.Parent) and (not curHum or not curHum.Parent)) then
					_bgOwnsAutoRotate = false
					_bgLastHumanoid = nil
				end
			end
			local function _releaseBodyGyro(force)
				_destroyAtlasBodyGyros()
				_restoreAutoRotate(force)
			end
			_G._AtlasReleaseBodyGyro = _releaseBodyGyro
			if _AtlasCore and _AtlasCore.RegisterCleanup then
				_AtlasCore.RegisterCleanup(function()
					_releaseBodyGyro(true)
				end)
			end
			v77 = function(p231)
				if p231 and not t9:Get("face") then
					t9:Add("face", function()
						local autofarm = t12.autofarm
						local face = t12.face
						local lastCorridorAt = 0
						local cachedCorridorPos, cachedCorridorD2 = nil, nil
						local function _faceFrameStep(_baSmartNow)
								local curHum = _getActiveHumanoid()
								if not (HumanoidRootPart and HumanoidRootPart.Parent and curHum and curHum.Parent and curHum.Health > 0) then
									_releaseBodyGyro(false)
									return
								end
								if _bgLastHumanoid and _bgLastHumanoid ~= curHum then
									local oldHum = _bgLastHumanoid
									_bgLastHumanoid = nil
									if oldHum.Parent then
										pcall(function() oldHum.AutoRotate = true end)
									end
									_bgOwnsAutoRotate = false
								end
								local hrpPos = HumanoidRootPart.Position
								local v985 = v67(hrpPos)
								local Position2
								local v987
								if v985 == u65 then
									local _smartUsed = false
									if face.smartToolAim or _baSmartNow then
										local eqTool = _getEquippedToolName()
										local eqLow = string.lower(eqTool)
										-- 1) Petal Wand: configurable Fuzz Bombs / Bubbles priority
										if face.smartPetalAim ~= false and string.find(eqLow, "petal", 1, true) then
											_smartUsed = true
											local pOrder = face.petalAimOrder or "Fuzz → Bubbles"
											local tryFuzz = (pOrder ~= "Bubbles Only")
											local tryBubbles = (pOrder ~= "Fuzz Only")
											local fuzzFirst = (pOrder ~= "Bubbles → Fuzz")
											local function _pickFuzz()
												local fuzzbomb = t18.fuzzbomb
												if not fuzzbomb then return end
												for fk, fv in fuzzbomb do
													local pl = fv and fv.Plane
													if pl and pl.Parent then
														local fPos = pl.Position
														if not fv.Field then
															fv.Field = v67(fPos)
														end
														if fv.Field == v985 then
															local dx = fPos.X - hrpPos.X
															local dz = fPos.Z - hrpPos.Z
															local d2 = dx * dx + dz * dz
															if d2 > 9 and (not Position2 or d2 < v987) then
																v987 = d2
																Position2 = fPos
															end
														end
													else
														fuzzbomb[fk] = nil
													end
												end
											end
											local function _pickPetalBubbles()
												local nowF = os.clock()
												local _corInt = _baSmartNow and 0.08 or 0.15
												if (nowF - lastCorridorAt) >= _corInt then
													lastCorridorAt = nowF
													local tw = t18 and t18.toolWidths
													-- Petal Wand petal projectile is roughly half a bubble wide (~4.5 studs)
													local _pDefW = (tw and tw.shurikenFallbackWidth) or 4.5
													local optW = (tw and tw.shurikenLast and tw.shurikenLast > 0) and math.min(tw.shurikenLast, 6.0) or _pDefW
													local _, bestPos, bestD2 = t18.pickBestBubbleCorridor(hrpPos, v985, optW, { minDistSq = 9, extraAhead = 10 })
													cachedCorridorPos = bestPos
													cachedCorridorD2 = bestD2
												end
												if cachedCorridorPos then
													Position2 = cachedCorridorPos
													v987 = cachedCorridorD2
												end
											end
											if fuzzFirst then
												if tryFuzz then _pickFuzz() end
												if not Position2 and tryBubbles then _pickPetalBubbles() end
											else
												if tryBubbles then _pickPetalBubbles() end
												if not Position2 and tryFuzz then _pickFuzz() end
											end
										-- 2) Tide Popper: configurable Gold Balloons / Bubbles priority
										elseif face.smartTideAim ~= false and string.find(eqLow, "tide", 1, true) then
											_smartUsed = true
											local tOrder = face.tideAimOrder or "Gold → Bubbles"
											local tryGold = (tOrder ~= "Bubbles Only")
											local tryBubbles = (tOrder ~= "Gold Only")
											local goldFirst = (tOrder ~= "Bubbles → Gold")
											local function _pickGoldBalloon()
												local balloons = t18.balloon
												if not balloons then return end
												for bk, bv in balloons do
													local body = bv and bv.Body
													if body and body.Parent then
														local bc = body.BrickColor
														local bcName = bc and bc.Name or ""
														local isGold = _bcGoldCache[bcName]
														if isGold == nil then
															isGold = (bcName ~= "" and string.find(string.lower(bcName), "gold", 1, true) ~= nil)
															_bcGoldCache[bcName] = isGold
														end
														if isGold then
															local bPos = body.Position
															if not bv.Field then
																bv.Field = v67(bPos)
															end
															if bv.Field == v985 then
																local dx = bPos.X - hrpPos.X
																local dz = bPos.Z - hrpPos.Z
																local d2 = dx * dx + dz * dz
																if d2 > 16 and (not Position2 or d2 < v987) then
																	v987 = d2
																	Position2 = bPos
																end
															end
														end
													else
														balloons[bk] = nil
													end
												end
											end
											local function _pickTideBubbles()
												local nowF = os.clock()
												local _corInt = _baSmartNow and 0.08 or 0.15
												if (nowF - lastCorridorAt) >= _corInt then
													lastCorridorAt = nowF
													local tw = t18 and t18.toolWidths
													local optW = (tw and tw.waveLast and tw.waveLast > 0) and tw.waveLast or (tw and tw.fallbackWidth or 10)
													local _, bestPos, bestD2 = t18.pickBestBubbleCorridor(hrpPos, v985, optW, { minDistSq = 16 })
													cachedCorridorPos = bestPos
													cachedCorridorD2 = bestD2
												end
												if cachedCorridorPos then
													Position2 = cachedCorridorPos
													v987 = cachedCorridorD2
												end
											end
											if goldFirst then
												if tryGold then _pickGoldBalloon() end
												if not Position2 and tryBubbles then _pickTideBubbles() end
											else
												if tryBubbles then _pickTideBubbles() end
												if not Position2 and tryGold then _pickGoldBalloon() end
											end
										-- 3) Dark Scythe: Smart Flame Extension (pooled candidates, configurable radius)
										elseif face.smartScytheAim ~= false and string.find(eqLow, "dark scythe", 1, true) then
											_smartUsed = true
											local flame = t18.flame
											local nowF = os.clock()
											local refreshAt = tonumber(autofarm.flameRefreshAt) or 1.2
											local careful = autofarm.flameCarefulTool == true
											local clusterR = math.clamp(tonumber(face.flameClusterRadius) or 12, 4, 30)
											local clusterR2 = clusterR * clusterR
											local holdR = math.clamp(tonumber(face.flameHoldDist) or 14.5, 6, 30)
											local holdR2 = holdR * holdR
											local hasFreshNearby = false
											local hasUrgent = false
											local nCands = 0
											if flame then
												for k, v in flame do
													if typeof(k) == "Vector3" and v and v.End then
														local rem = v.End - nowF
														if rem > 0 then
															if not v.Field then
																v.Field = v67(k)
																if not v.Field then
																	flame[k] = nil
																	continue
																end
															end
															if v.Field == v985 then
																local dx = k.X - hrpPos.X
																local dz = k.Z - hrpPos.Z
																local d2 = dx * dx + dz * dz
																if d2 <= 900 then
																	local isUrg = (rem <= refreshAt)
																	if isUrg then
																		hasUrgent = true
																	elseif d2 <= holdR2 then
																		hasFreshNearby = true
																	end
																	if d2 > 16 then
																		nCands += 1
																		local slot = _flameAimCands[nCands]
																		if not slot then
																			slot = {}
																			_flameAimCands[nCands] = slot
																		end
																		slot.pos = k
																		slot.rem = rem
																		slot.d2 = d2
																		slot.urgent = isUrg
																	end
																end
															end
														end
													end
												end
											end
											local bestScore = -1
											local bestRem = math.huge
											local bestD2 = math.huge
											for i = 1, nCands do
												local c = _flameAimCands[i]
												if not (hasUrgent and not c.urgent) then
													local nbrs = 0
													for j = 1, nCands do
														local o = _flameAimCands[j]
														local ox = o.pos.X - c.pos.X
														local oz = o.pos.Z - c.pos.Z
														if (ox * ox + oz * oz) <= clusterR2 then
															nbrs += (o.urgent and 2 or 1)
														end
													end
													if nbrs > bestScore
														or (nbrs == bestScore and c.rem < bestRem - 0.15)
														or (nbrs == bestScore and math.abs(c.rem - bestRem) <= 0.15 and c.d2 < bestD2) then
														bestScore = nbrs
														bestRem = c.rem
														bestD2 = c.d2
														Position2 = c.pos
														v987 = c.d2
													end
												end
											end
											if hasUrgent then
												u31 = nil
												_G._AtlasScytheHoldDig = nil
											elseif (careful or autofarm.flameSmartRefresh) and hasFreshNearby then
												u31 = true
												_G._AtlasScytheHoldDig = true
											else
												u31 = nil
												_G._AtlasScytheHoldDig = nil
											end
										else
											_G._AtlasScytheHoldDig = nil
										end
									else
										_G._AtlasScytheHoldDig = nil
									end
									if not _smartUsed then
										if autofarm.bubblePatternOpt then
											local nowF = os.clock()
											if (nowF - lastCorridorAt) >= 0.15 then
												lastCorridorAt = nowF
												local optW = t18.getBubbleOptWidth()
												local onlyGold = face.gbubbles and not face.bubbles
												local _, bestPos, bestD2 = t18.pickBestBubbleCorridor(hrpPos, v985, optW, {
													onlyGold = onlyGold,
													minDistSq = 36
												})
												cachedCorridorPos = bestPos
												cachedCorridorD2 = bestD2
											end
											if cachedCorridorPos then
												Position2 = cachedCorridorPos
												v987 = cachedCorridorD2
											end
										else
											cachedCorridorPos = nil
											cachedCorridorD2 = nil
											if face.bubbles then
												local bubble = t18.bubble
												for k, v in bubble do
													local Position3 = v.Position
													if not v.Field then
														v.Field = v67(Position3)
														if not v.Field then
															bubble[k] = nil
															continue
														end
													end
													if v.Field == v985 then
														local v992 = Position3.X - hrpPos.X
														local v993 = Position3.Z - hrpPos.Z
														local v994 = v992 * v992 + v993 * v993
														if v994 > 36 and (not Position2 or v987 < v994) then
															v987 = v994
															Position2 = Position3
														end
													end
												end
											end
											if face.gbubbles then
												local bubble = t18.bubble
												for k, v in bubble do
													if v.Gold then
														local Position3 = v.Position
														if not v.Field then
															v.Field = v67(Position3)
															if not v.Field then
																bubble[k] = nil
																continue
															end
														end
														if v.Field == u65 then
															local v999 = Position3.X - hrpPos.X
															local v1000 = Position3.Z - hrpPos.Z
															local v1001 = v999 * v999 + v1000 * v1000
															if v1001 > 36 and (not Position2 or v987 < v1001) then
																v987 = v1001
																Position2 = Position3
															end
														end
													end
												end
											end
										end
										if (face.balloons or face.gballoons) and u60(BuffTile.GetBuffInfo, "Tidal Surge") then
											local bTbl = t18.balloon
											if bTbl then
												for k, v2 in bTbl do
													local body = v2 and v2.Body
													if body and body.Parent then
														local isGold = body.BrickColor and body.BrickColor.Name == "Gold"
														if face.balloons or (face.gballoons and isGold) then
															local Position3 = body.Position
															if not v2.Field then
																v2.Field = v67(Position3)
																if not v2.Field then
																	bTbl[k] = nil
																	continue
																end
															end
															if v2.Field == v985 then
																local v1010 = Position3.X - hrpPos.X
																local v1011 = Position3.Z - hrpPos.Z
																local v1012 = v1010 * v1010 + v1011 * v1011
																if v1012 > 25 and (not Position2 or v987 < v1012) then
																	v987 = v1012
																	Position2 = Position3
																end
															end
														end
													else
														bTbl[k] = nil
													end
												end
											end
										end
										if face.blooms then
											local bloom = t18.bloom
											for k, v in bloom do
												local Position3 = v.Position
												if not v.Field then
													v.Field = v67(Position3)
													if not v.Field then
														bloom[k] = nil
														continue
													end
												end
												if v.Field == v985 then
													local v1017 = Position3.X - hrpPos.X
													local v1018 = Position3.Z - hrpPos.Z
													local v1019 = v1017 * v1017 + v1018 * v1018
													if v1019 > 36 and (not Position2 or v1019 < v987) then
														v987 = v1019
														Position2 = Position3
													end
												end
											end
										end
										if face.fires and face.refresh then
											local flame = t18.flame
											local v1021
											local v1022
											for k, v in flame do
												if v.Active and not v.Dark then
													if not v.Field then
														v.Field = v67(k)
														if not v.Field then
															flame[k] = nil
															continue
														end
													end
													if v.Field == v985 then
														local v1025 = v.End - os.clock()
														local v1026 = k.X - hrpPos.X
														local v1027 = k.Z - hrpPos.Z
														local v1028 = v1026 * v1026 + v1027 * v1027
														if v1025 > 3 and v1028 < 900 then
															v1021 = true
														end
														if v1025 < 3 and v1028 > 25 and v1028 < 900 and (not Position2 or not v1022 or v1028 < v987) then
															v1022 = true
															v987 = v1028
															Position2 = k
														elseif v1028 > 25 and (not Position2 or not v1022 and v1028 < v987) then
															v1022 = nil
															v987 = v1028
															Position2 = k
														end
													end
												end
											end
											if Position2 and v1022 then
												u31 = nil
											else
												u31 = v1021
											end
										elseif face.fires then
											local flame = t18.flame
											for k, v in flame do
												if v.Active and not v.Dark then
													if not v.Field then
														v.Field = v67(k)
														if not v.Field then
															flame[k] = nil
															continue
														end
													end
													if v.Field == v985 then
														local v1032 = k.X - hrpPos.X
														local v1033 = k.Z - hrpPos.Z
														local v1034 = v1032 * v1032 + v1033 * v1033
														if v1034 > 25 and (not Position2 or v1034 < v987) then
															v987 = v1034
															Position2 = k
														end
													end
												end
											end
										end
										if not Position2 and face.center and Position then
											local v1035 = Position.X - hrpPos.X
											local v1036 = Position.Z - hrpPos.Z
											if v1035 * v1035 + v1036 * v1036 > 36 then
												Position2 = Position
											end
										end
									end
								end
								if face.method == "BodyGyro" then
									local dxB = Position2 and (Position2.X - hrpPos.X) or 0
									local dzB = Position2 and (Position2.Z - hrpPos.Z) or 0
									local dist2B = dxB * dxB + dzB * dzB
									if Position2 and dist2B == dist2B and dist2B > 0.04 then
										local BodyGyro = u109
										if not BodyGyro or not BodyGyro.Parent or BodyGyro.Parent ~= HumanoidRootPart then
											_destroyAtlasBodyGyros(HumanoidRootPart)
											BodyGyro = instanceNew("BodyGyro")
											BodyGyro.Name = _bgName
											u109 = BodyGyro
											BodyGyro.D = 500
											BodyGyro.P = 50000
											BodyGyro.Parent = HumanoidRootPart
										end
										-- Disable AutoRotate while aiming so WASD movement in Boost Assist does not fight BodyGyro
										if curHum.AutoRotate then
											curHum.AutoRotate = false
										end
										_bgOwnsAutoRotate = true
										_bgLastHumanoid = curHum
										local flatTarget = Vector3.new(Position2.X, hrpPos.Y, Position2.Z)
										BodyGyro.MaxTorque = Vector3.new(0, math.huge, 0)
										BodyGyro.CFrame = cFrameNew(hrpPos, flatTarget)
									else
										_destroyAtlasBodyGyros(HumanoidRootPart)
										_restoreAutoRotate(false)
									end
								else
									_destroyAtlasBodyGyros(HumanoidRootPart)
									_restoreAutoRotate(false)
									if Position2 then
										_faceOwnsShiftLock = true
										v171(true)
										local CurrentCamera = workspace.CurrentCamera
										if CurrentCamera then
											CurrentCamera.CFrame = lookAt(CurrentCamera.CFrame.Position, Vector3.new(Position2.X, CurrentCamera.CFrame.Position.Y - 30, Position2.Z))
										end
									end
								end
						end
						while true do
							if not (_AtlasCore and _AtlasCore.Active) then
								_releaseBodyGyro(true)
								break
							end
							local _baSmartNow = (t12.assist and t12.assist.enabled and t12.assist.smartToolAim and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27)) and _G._AtlasBoostAssistSmartActive == true and (_AtlasCore and _AtlasCore.Active)) == true
							if (autofarm.enabled and u27 and t1.status == "farm") or _baSmartNow then
								RunService.Heartbeat:Wait()
								if not (_AtlasCore and _AtlasCore.Active) then
									_releaseBodyGyro(true)
									break
								end
								local okStep = pcall(_faceFrameStep, _baSmartNow)
								if not okStep then
									_releaseBodyGyro(false)
								end
							else
								_releaseBodyGyro(false)
								u31 = nil
								_G._AtlasScytheHoldDig = nil
								if _faceOwnsShiftLock then
									_faceOwnsShiftLock = false
									v171(false)
								end
							end
							local _baSmartKeep = (t12.assist and t12.assist.enabled and t12.assist.smartToolAim and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27)) and _G._AtlasBoostAssistSmartActive == true and (_AtlasCore and _AtlasCore.Active)) == true
							if not ((autofarm.enabled and u27 and t1.status == "farm") or _baSmartKeep) then
								cachedCorridorPos = nil
								cachedCorridorD2 = nil
								table.clear(_flameAimCands)
								task.wait(0.25)
							end
						end
					end)
				elseif not (p231 or t12.face.balloons or t12.face.gballoons or t12.face.bubbles or t12.face.gbubbles or t12.face.blooms or t12.face.center or t12.face.fires or t12.face.smartToolAim or (t12.assist and t12.assist.enabled and t12.assist.smartToolAim) or t12.autofarm.bubblePatternOpt) then
					t9:Cancel("face")
					if _faceOwnsShiftLock then
						_faceOwnsShiftLock = false
						v171(false)
					end
					u31 = nil
					_G._AtlasScytheHoldDig = nil
					_releaseBodyGyro(true)
				elseif not p231 then
					local _keepFarm = t12.autofarm and t12.autofarm.enabled and u27 and t1 and t1.status == "farm"
					local _keepBa = t12.assist and t12.assist.enabled and t12.assist.smartToolAim and _G._AtlasBoostAssistSmartActive == true
					if not _keepFarm and not _keepBa then
						_releaseBodyGyro(true)
					end
				end
			end
			t20 = {
				comforting = {
					"Pine Tree Forest",
					"Bamboo Field",
					"Dandelion Field"
				},
				invigorating = {
					"Pepper Patch",
					"Mountain Top Field",
					"Cactus Field",
					"Clover Field"
				},
				refreshing = {
					"Coconut Field",
					"Strawberry Field",
					"Blue Flower Field"
				},
				satisfying = {
					"Pumpkin Patch",
					"Pineapple Patch",
					"Sunflower Field"
				},
				motivating = {
					"Rose Field",
					"Spider Field",
					"Stump Field",
					"Mushroom Field"
				},
				planters = {
					PlasticPlanter = {
						DisplayName = "Plastic Planter",
						GrowthFields = {},
						NectarTypes = {
							satisfying = 1,
							comforting = 1,
							invigorating = 1,
							refreshing = 1,
							motivating = 1
						}
					},
					TicketPlanter = {
						DisplayName = "Ticket Planter",
						GrowthFields = {},
						NectarTypes = {
							satisfying = 2,
							comforting = 2,
							invigorating = 2,
							refreshing = 2,
							motivating = 2
						}
					},
					StickerPlanter = {
						DisplayName = "Sticker Planter",
						GrowthFields = {},
						NectarTypes = {
							satisfying = 2,
							comforting = 2,
							invigorating = 2,
							refreshing = 2,
							motivating = 2
						}
					},
					FestivePlanter = {
						DisplayName = "Festive Planter",
						GrowthFields = {},
						NectarTypes = {
							satisfying = 3,
							comforting = 3,
							invigorating = 3,
							refreshing = 3,
							motivating = 3
						}
					},
					CandyPlanter = {
						DisplayName = "Candy Planter",
						GrowthFields = {
							["Coconut Field"] = 1.25,
							["Strawberry Field"] = 1.25,
							["Pineapple Patch"] = 1.25
						},
						NectarTypes = {
							motivating = 1.2
						}
					},
					["Red ClayPlanter"] = {
						DisplayName = "Red Clay Planter",
						GrowthFields = {
							["Pepper Patch"] = 1.25,
							["Rose Field"] = 1.25,
							["Strawberry Field"] = 1.25,
							["Mushroom Field"] = 1.25
						},
						NectarTypes = {
							invigorating = 1.2,
							satisfying = 1.2
						}
					},
					["Blue ClayPlanter"] = {
						DisplayName = "Blue Clay Planter",
						GrowthFields = {
							["Blue Flower Field"] = 1.25,
							["Pine Tree Forest"] = 1.25,
							["Stump Field"] = 1.25,
							["Bamboo Field"] = 1.25
						},
						NectarTypes = {
							refreshing = 1.2,
							comforting = 1.2
						}
					},
					TackyPlanter = {
						DisplayName = "Tacky Planter",
						GrowthFields = {
							["Sunflower Field"] = 1.25,
							["Mushroom Field"] = 1.25,
							["Dandelion Field"] = 1.25,
							["Clover Field"] = 1.25,
							["Blue Flower Field"] = 1.25
						},
						NectarTypes = {
							satisfying = 1.25,
							comforting = 1.25
						}
					},
					PesticidePlanter = {
						DisplayName = "Pesticide Planter",
						GrowthFields = {
							["Strawberry Field"] = 1.3,
							["Spider Field"] = 1.3,
							["Bamboo Field"] = 1.3
						},
						NectarTypes = {
							motivating = 1.3,
							satisfying = 1.3
						}
					},
					HydroponicPlanter = {
						DisplayName = "Hydroponic Planter",
						GrowthFields = {
							["Blue Flower Field"] = 1.5,
							["Pine Tree Forest"] = 1.5,
							["Stump Field"] = 1.5,
							["Bamboo Field"] = 1.5
						},
						NectarTypes = {
							refreshing = 1.4,
							comforting = 1.4
						}
					},
					["Heat-TreatedPlanter"] = {
						DisplayName = "Heat-Treated Planter",
						GrowthFields = {
							["Pepper Patch"] = 1.5,
							["Rose Field"] = 1.5,
							["Strawberry Field"] = 1.5,
							["Mushroom Field"] = 1.5
						},
						NectarTypes = {
							invigorating = 1.4,
							motivating = 1.4
						}
					},
					PetalPlanter = {
						DisplayName = "Petal Planter",
						GrowthFields = {
							["Sunflower Field"] = 1.5,
							["Dandelion Field"] = 1.5,
							["Spider Field"] = 1.5,
							["Pineapple Patch"] = 1.5,
							["Coconut Field"] = 1.5
						},
						NectarTypes = {
							satisfying = 1.5,
							comforting = 1.5
						}
					},
					PlentyPlanter = {
						DisplayName = "The Planter Of Plenty",
						GrowthFields = {
							["Mountain Top Field"] = 1.5,
							["Coconut Field"] = 1.5,
							["Pepper Patch"] = 1.5,
							["Stump Field"] = 1.5
						},
						NectarTypes = {
							satisfying = 1.5,
							comforting = 1.5,
							invigorating = 1.5,
							refreshing = 1.5,
							motivating = 1.5
						}
					}
				},
				items = {
					Gumdrops = {
						{
							Name = "CandyPlanter",
							DisplayName = "Candy Planter",
							Fields = {
								"Blue Flower Field",
								"Strawberry Field",
								"Pineapple Patch"
							}
						},
						{
							Name = "PlentyPlanter",
							DisplayName = "The Planter Of Plenty"
						},
						{
							Fields = {"Stump Field"}
						}
					},
					Blueberry = {{
							Fields = {
								"Blue Flower Field",
								"Bamboo Field",
								"Stump Field",
								"Pine Tree Forest"
							}
						}},
					Strawberry = {{
							Fields = {
								"Mushroom Field",
								"Strawberry Field",
								"Rose Field",
								"Pepper Patch"
							}
						}},
					Pineapple = {{
							Fields = {"Pineapple Patch"}
						}},
					SunflowerSeed = {
						{
							Name = "TackyPlanter",
							DisplayName = "Tacky Planter"
						},
						{
							Fields = {"Sunflower Field"}
						}
					},
					Honeysuckle = {
						{
							Name = "Blue ClayPlanter",
							DisplayName = "Blue Clay Planter"
						},
						{
							Fields = {
								"Sunflower Field",
								"Blue Flower Field",
								"Rose Field"
							}
						}
					},
					Stinger = {
						{
							Name = "Heat-TreatedPlanter",
							DisplayName = "Heat-Treated Planter",
							Fields = {"Cactus Field"}
						},
						{
							Fields = {
								"Cactus Field",
								"Rose Field"
							}
						}
					},
					Whirligig = {{
							Fields = {"Pine Tree Forest"}
						}},
					["Micro-Converter"] = {
						{
							Name = "PlentyPlanter",
							DisplayName = "The Planter Of Plenty"
						},
						{
							Name = "Blue ClayPlanter",
							DisplayName = "Blue Clay Planter",
							Fields = {"Spider Field"}
						}
					},
					JellyBeans = {
						{
							Name = "PlentyPlanter",
							DisplayName = "The Planter Of Plenty"
						},
						{
							Name = "PetalPlanter",
							DisplayName = "PetalPlanter"
						},
						{
							Name = "CandyPlanter",
							DisplayName = "Candy Planter"
						}
					},
					BlueExtract = {{
							Name = "HydroponicPlanter",
							DisplayName = "Hydroponic Planter"
						}},
					RedExtract = {
						{
							Name = "Heat-TreatedPlanter",
							DisplayName = "Heat-Treated Planter"
						},
						{
							Name = "Red ClayPlanter",
							DisplayName = "Red Clay Planter"
						}
					},
					Glue = {{
							Name = "CandyPlanter",
							DisplayName = "Candy Planter",
							Fields = {"Stump Field"}
						}},
					Oil = {
						{
							Name = "HydroponicPlanter",
							DisplayName = "Hydroponic Planter",
							Fields = {"Sunflower Field"}
						},
						{
							Name = "HydroponicPlanter",
							DisplayName = "Hydroponic Planter"
						},
						{
							Fields = {"Sunflower Field"}
						}
					},
					Enzymes = {
						{
							Name = "Heat-TreatedPlanter",
							DisplayName = "Heat-Treated Planter",
							Fields = {"Pineapple Patch"}
						},
						{
							Name = "Heat-TreatedPlanter",
							DisplayName = "Heat-Treated Planter"
						},
						{
							Fields = {"Pineapple Patch"}
						}
					},
					Neonberry = {
						{
							Name = "PlentyPlanter",
							DisplayName = "The Planter Of Plenty"
						},
						{
							Name = "PesticidePlanter",
							DisplayName = "Pesticide Planter"
						}
					}
				},
				itemsquest = function(p232, p233, p234)
					local v1039 = p234 == "Gumdrops" and (p232 == "PlentyPlanter" or p232 == "CandyPlanter" or p233 == "Stump Field")
					return v1039 or p234 == "Blueberry" and (p233 == "Blue Flower Field" or p233 == "Bamboo Field" or p233 == "Stump Field" or p233 == "Pine Tree Forest") or p234 == "Strawberry" and (p233 == "Mushroom Field" or p233 == "Strawberry Field" or p233 == "Rose Field" or p233 == "Pepper Patch") or p234 == "Pineapple" and p233 == "Pineapple Patch" or p234 == "SunflowerSeed" and (p232 == "TackyPlanter" or p233 == "Sunflower Field") or p234 == "Honeysuckle" and (p232 == "Blue ClayPlanter" or p233 == "Sunflower Field" or p233 == "Blue Flower Field" or p233 == "Rose Field") or p234 == "Stinger" and (p232 == "Heat-TreatedPlanter" and p233 == "Cactus Field" or p233 == "Cactus Field" or p233 == "Rose Field") or p234 == "Whirligig" and p233 == "Pine Tree Forest" or p234 == "Micro-Converter" and (p232 == "PlentyPlanter" or p232 == "Blue ClayPlanter" and p233 == "Spider Field") or p234 == "JellyBeans" and (p232 == "PlentyPlanter" or p232 == "PetalPlanter" or p232 == "CandyPlanter") or p234 == "BlueExtract" and p232 == "HydroponicPlanter" or p234 == "RedExtract" and (p232 == "Heat-TreatedPlanter" or p232 == "Red ClayPlanter") or p234 == "Glue" and p232 == "CandyPlanter" and p233 == "Stump Field" or p234 == "Oil" and (p232 == "HydroponicPlanter" or p233 == "Sunflower Field") or p234 == "Enzymes" and (p232 == "Heat-TreatedPlanter" or p233 == "Pineapple Patch") or p234 == "Neonberry" and (p232 == "PlentyPlanter" or p232 == "PesticidePlanter")
				end,
				timer = function(p235, p236, p237)
					if not p235 or not t12 then
						return p237 and 0 or ""
					end
					local n31
					local v1041
					local _potName = tostring((p235.PotModel and p235.PotModel.Name) or p235.Type or "Planter")
					local _fieldName = p235.Pos and v67 and v67(p235.Pos) or nil
					local _fieldLbl = tostring(_fieldName or "Unknown Field")
					local _growth = tonumber(p235.GrowthPercent) or 0
					if _potName == "Paper Planter" or _potName == "Ticket Planter" or _potName == "Sticker Planter" or _potName == "Festive Planter" then
						v1041 = true
					end
					if not v1041 and t12.autoquest and t12.autoquest.enabled then
						if t12.autoquest.planters and t30 and t30.planters then
							for _, planter in ipairs(t30.planters) do
								if planter.Type == "Planter Items" and t20.itemsquest(p235.Type, _fieldName, planter.Item) or planter.Type == "Planter Tokens" and (not planter.Field or planter.Field == _fieldName) then
									v1041 = true
								end
							end
						end
					end
					local _pCfg = t12.planters
					if not v1041 and _pCfg and _pCfg.method == "Nectar" and _pCfg.nectar and _pCfg.nectar.harvestaftertime then
						local _ptInfo = t11 and t11.PlanterTypes and p235.Type and t11.PlanterTypes[p235.Type]
						local _maxG = _ptInfo and tonumber(_ptInfo.MaxGrowth) or nil
						if _maxG then
							local v1044 = (tonumber(_pCfg.nectar.timetoharvest) or 0) - _growth * _maxG / 3600
							if v1044 < 0 then
								n31 = 0
							else
								n31 = v1044 * 3600
							end
						end
					elseif not v1041 and _pCfg and _pCfg.method == "Cycles" and _pCfg.cycles and _pCfg.cycles.lastcycle then
						local v1045 = _pCfg.cycles["cycle" .. tostring(_pCfg.cycles.lastcycle)]
						if v1045 and v1045.harvestaftertime and _pCfg.cycles.started then
							n31 = (tonumber(v1045.timetoharvest) or 0) * 3600 - (os.time() - _pCfg.cycles.started)
							if n31 < 0 then
								n31 = 0
							end
						end
					end
					if p237 then
						return math.floor(n31 or _growth * 100)
					end
					if not n31 then
						if p236 then
							local _bar = p235.Gui and p235.Gui:FindFirstChild("Bar")
							local _lbl = _bar and _bar:FindFirstChild("TextLabel")
							local _rawTxt = (_lbl and type(_lbl.Text) == "string" and _lbl.Text ~= "") and _lbl.Text or (_potName .. ": " .. math.floor(_growth * 100) .. "%")
							return string.gsub(string.gsub(_rawTxt, " %(", ": "), "%)", "") .. " (" .. _fieldLbl .. ")"
						end
						return math.floor(_growth * 100) .. "%"
					end
					local v1046
					if n31 / 60 >= 60 then
						v1046 = string.format("%02i:%02i:%02i", math.floor(n31 / 60 / 60), math.floor(n31 / 60 % 60), math.floor(n31 % 60))
					elseif n31 > 60 then
						v1046 = string.format("%02i:%02i", math.floor(n31 / 60), math.floor(n31 % 60))
					else
						v1046 = math.floor(n31) .. "s"
					end
					if p236 then
						return _potName .. ": " .. v1046 .. " left" .. " (" .. _fieldLbl .. ")"
					end
					return v1046 .. " left"
				end
			}
			do
				local t75 = {}
				local function v1048(p238, p239)
					if p239 and not t12.webhook.enabled or t12.webhook.url == "" or t2.disconnect then
						return
					end
					local v1049 = os.clock()- now
					if v1049 == 0 then
						v1049 = 1
					end
					local v1050 = LocalPlayer.CoreStats.Honey.Value - Value
					local t76 = {
						honey = math.floor(LocalPlayer.CoreStats.Honey.Value),
						pollen = math.floor(LocalPlayer.CoreStats.Pollen.Value),
						backpack = math.floor(LocalPlayer.CoreStats.Capacity.Value),
						honeypersec = LocalPlayer.PlayerGui.ScreenGui.MeterHUD.HoneyMeter.Bar.PerSecLabel.Text,
						pollenpersec = LocalPlayer.PlayerGui.ScreenGui.MeterHUD.PollenMeter.Bar.PerSecLabel.Text
					}
					local t77 = {
						username = "Atlas BSS",
						avatar_url = v151("icon.png"),
						webhook = t12.webhook.url,
						embeds = {{
								fields = {
									{
										name = "Honey Per Hour:",
										value = v48(v1050 / v1049 * 3600),
										inline = true
									},
									{
										name = "Session Honey:",
										value = v48(v1050),
										inline = true
									},
									{
										name = "Uptime:",
										value = string.format("%02i:%02i:%02i", math.floor(v1049 / 60 / 60), math.floor(v1049 / 60 % 60), math.floor(v1049 % 60)),
										inline = true
									}
								},
								author = {
									name =(p239 and "Honey Update" or "Webhook Test") .. " - " .. identifyexecutor(),
									icon_url = v151("icon.png")
								},
								image = {
									url = "attachment://image.png"
								}
							}}
					}
					local fields = t77.embeds[1].fields
					local t78 = {}
					if t12.webhook.nectars then
						local t79 = {}
						local v1056, v1057, v1058 = pairs(p238.emojis.nectars)
						for k, v in v1056, v1057, v1058 do
							local v1061 = u60(BuffTile.GetBuffTile, k .. " Nectar")
							local BG = v1061 and v1061.Obj:FindFirstChild("BG")
							if BG then
								local v1063 = BG.Bar.Size.Y.Scale * 24 * 60 * 60
								table.insert(t79, v .. " " .. string.format("%02i:%02i:%02i", math.floor(v1063 / 60 / 60), math.floor(v1063 / 60 % 60), math.floor(v1063 % 60)))
							end
						end
						if#t79 > 0 then
							table.insert(fields, {
								name = "Nectars:",
								value = table.concat(t79, "\n"),
								inline = true
							})
						end
					end
					if t12.webhook.planters then
						local t80 = {}
						local emojis = p238.emojis
						local fields2 = emojis.fields
						local planters = emojis.planters
						local nectars = emojis.nectars
						local v1069, v1070, v1071 = ipairs(debug.getupvalue(CheckForNearbyHarvestablePlanters, 1))
						for _, v in v1069, v1070, v1071 do
							if v.IsMine then
								local v1074 = v67(v.Pos)
								if v1074 then
									local Name = v.PotModel.Name
									local v1076 = fields2[v1074] or v1074 .. " "
									if t12.planters.method == "Nectar" then
										for _, v2 in ipairs({
												"Comforting",
												"Motivating",
												"Satisfying",
												"Refreshing",
												"Invigorating"
											}) do
											if table.find(t20[string.lower(v2)], v1074) then
												local v1079 = nectars[v2]
												if v1079 then
													v1076 ..= v1079
												end
												break
											end
										end
									end
									table.insert(t80, tostring(v1076 or "") .. tostring(planters[Name] or (" " .. tostring(Name or ""))) .. " " .. tostring(t20.timer(v) or ""))
								end
							end
						end
						if#t80 > 0 then
							table.insert(fields, {
								name = "Planters:",
								value = table.concat(t80, "\n"),
								inline = true
							})
						end
					end
					if t12.webhook.balloon then
						local _, v1081 = u60(BuffTile.GetBuffInfo, "Balloon Blessing")
						local n32 = 0
						local v1083, v1084, v1085 = ipairs(workspace.Balloons.HiveBalloons:GetChildren())
						for _, v in v1083, v1084, v1085 do
							if v.BalloonRoot.Position.X == LocalPlayer.SpawnPos.Value.Position.X then
								local tonumber_ = tonumber
								local v1089 = string.gsub(v.BalloonBody.GuiAttach.Gui.Bar.TextLabel.Text, ",", "")
								n32 = tonumber_(v1089) or 0
							end
						end
						table.insert(fields, {
							name = "Balloon:",
							value = "Pollen: " .. v48(n32) .. "\nBlessing: " ..(v1081 and "x" .. v1081 or "x0"),
							inline = true
						})
					end
					if t12.webhook.drives then
						local t81 = {}
						local drives = p238.emojis.drives
						local v1092 = u60(ClientStatCache.Get, nil, {
							"MiscInfo",
							"DBDrives",
							"Counts"
						})
						if v1092 then
							local v1093, v1094, v1095 = ipairs(v1092)
							for k, v in v1093, v1094, v1095 do
								table.insert(t81, drives[k] .. " x" ..(v > 500 and 500 or v))
							end
							if#t81 > 0 then
								table.insert(fields, {
									name = "Drives:",
									value = table.concat(t81, "\n"),
									inline = true
								})
							end
						end
					end
					if v137("StumpSnail") then
						local v1098, v1099, v1100 = pairs(t18.stumpsnail)
						local v1101 = geniter(v1098, v1099, v1100)
						while true do
							local v1102 = table.pack(v1101())
							if not v1102[1] then
								break
							end
							local v1103 = v1102[2]
							local Target = v1103:FindFirstChild("Target")
							if Target and Target.Value and Target.Value.Name == LocalPlayer.Name then
								table.insert(fields, {
									name = "Stump Snail:",
									value = v48(v1103.Humanoid.Health),
									inline = true
								})
								break
							end
						end
					end
					if t12.webhook.dappershop then
						local t82 = {}
						local NextUpdate
						local bq = p238.emojis.bq
						local v1108, v1109, v1110 = pairs(u60(t11.CyclingShopTools.GetCache))
						for k, v in v1108, v1109, v1110 do
							if string.match(k, "%d") == "1" then
								NextUpdate = v.NextUpdate
							end
							local DisplayName = v.DisplayName
							local v1114 = bq[DisplayName]
							local Quality = v.Packs[1].Quality
							t82[tonumber(string.match(k, "%d"))] =(v1114 and v1114 .. " " or "") .. DisplayName .. " - " .. math.round(Quality * 5 * 10) / 10 .. " potential"
						end
						if#t82 > 0 then
							table.insert(fields, {
								name = "Dapper Shop:",
								value = "Resets in <t:" .. NextUpdate .. ":R>\n" .. table.concat(t82, "\n"),
								inline = true
							})
						end
					end
					if#fields == 5 or #fields == 8 then
						table.insert(fields, {
							name = utf8.char(8203),
							value = utf8.char(8203),
							inline = true
						})
					end
					if t12.webhook.items then
						local v1116 = p238:items()
						if v1116 and #v1116 > 1000 then
							p238.split(t77, t78, v1116, "Items")
						elseif v1116 then
							table.insert(fields, {
								name = "Items:",
								value = "```" .. v1116 .. "```",
								inline = false
							})
						end
					end
					local json, u1118 = HttpService:JSONEncode({
						username = t77.username,
						avatar_url = t77.avatar_url,
						embeds = t77.embeds
					})
					if u37 then
						local v1119 = math.random(1000000)
						local connection = t10:Add("wsHoneyImg", u37.OnMessage:Connect(function(p240)
							if string.sub(p240, 1, 1) == "h" then
								local ok, result, result2 = pcall(string.unpack, ">I8", string.sub(p240, 2))
								if ok and v1119 == result then
									u1118 = string.sub(p240, result2 + 1)
								end
							end
						end))
						local okSend = pcall(function()
							u37:Send(HttpService:JSONEncode({
								type = "honey_image",
								data = t76,
								id = v1119
							}))
						end)
						if okSend then
							local now2 = os.clock()
							while _AtlasCore and _AtlasCore.Active and u37 and os.clock()- now2 < 5 and not u1118 do
								RunService.Heartbeat:Wait()
							end
						end
						t10:Cancel("wsHoneyImg")
						if u1118 then
							u1118 = v49({
								Method = "POST",
								Url = t12.webhook.url,
								Headers = {
									["Content-Type"] = "multipart/form-data; boundary=boundary"
								},
								Body = [[--boundary
Content-Disposition: form-data; name="payload_json"

]]
								.. json .. "\n" .. [[--boundary
Content-Disposition: form-data; name="file[0]"; filename="image.png"
]]
								.. "Content-Type: image/png\n\n" .. u1118 .. "\n--boundary--"
							}, "Failed to send webhook:")
						else
							t6.error("Failed to get honey image")
						end
					end
					if not (u1118 or v49({
							Method = "POST",
							Url = t12.webhook.url,
							Headers = {
								["Content-Type"] = "application/json"
							},
							Body = json
						}, "Failed to send webhook:")) then
						return
					end
					local v1125, v1126, v1127 = ipairs(t78)
					for _, v in v1125, v1126, v1127 do
						if not v49({
								Method = "POST",
								Url = t12.webhook.url,
								Headers = {
									["Content-Type"] = "application/json"
								},
								Body = HttpService:JSONEncode({
									username = t77.username,
									avatar_url = t77.avatar_url,
									embeds = {v}
								})
							}, "Failed to send webhook2:") then
							break
						end
					end
				end
				u35 = {
					emojis = {
						nectars = {
							Comforting = "<:Comforting:1281650571295719465>",
							Motivating = "<:Motivating:1281650572386107473>",
							Satisfying = "<:Satisfying:1281650573606781039>",
							Refreshing = "<:Refreshing:1281650568460242985>",
							Invigorating = "<:Invigorating:1281650569735442462>"
						},
						planters = {
							["Paper Planter"] = "<:Paper:1304867679072555012>",
							["Ticket Planter"] = "<:Ticket:1277726200524963996>",
							["Sticker Planter"] = "<:Sticker:1277726199069540353>",
							["Festive Planter"] = "<:Festive:1301689282469171272>",
							["Plastic Planter"] = "<:Plastic:1276233244626522176>",
							["Candy Planter"] = "<:Candy:1276233242848133203>",
							["Red Clay Planter"] = "<:RedClay:1276233241229131927>",
							["Blue Clay Planter"] = "<:BlueClay:1276233239769387090>",
							["Tacky Planter"] = "<:Tacky:1276233237815103518>",
							["Pesticide Planter"] = "<:Pesticide:1276233235676008500>",
							["Petal Planter"] = "<:Petal:1276233230927794216>",
							["Heat-Treated Planter"] = "<:HeatTreated:1276233234224517282>",
							["Hydroponic Planter"] = "<:Hydroponic:1276233232794255463>",
							["The Planter Of Plenty"] = "<:ThePlanterOfPlenty:1276233229178896386>"
						},
						fields = {
							["Bamboo Field"] = "<:Bamboo:1291117918691528704>",
							["Blue Flower Field"] = "<:BlueFlower:1291117953722486835>",
							["Cactus Field"] = "<:Cactus:1291117876631175221>",
							["Clover Field"] = "<:Clover:1291117828887285902>",
							["Coconut Field"] = "<:Coconut:1291117831596806296>",
							["Dandelion Field"] = "<:Dandelion:1291117956574478336>",
							["Mountain Top Field"] = "<:MountainTop:1291117830389108768>",
							["Mushroom Field"] = "<:Mushroom:1291117955387494400>",
							["Pepper Patch"] = "<:PepperPatch:1291117871178715318>",
							["Pine Tree Forest"] = "<:PineTreeForest:1291117872419962981>",
							["Pineapple Patch"] = "<:Pineapple:1291117915721957437>",
							["Pumpkin Patch"] = "<:PumpkinPatch:1291117875117031467>",
							["Rose Field"] = "<:Rose:1291117873724522546>",
							["Spider Field"] = "<:Spider:1291117919920722083>",
							["Strawberry Field"] = "<:Strawberry:1291117952434966580>",
							["Stump Field"] = "<:Stump:1291117917261266985>",
							["Sunflower Field"] = "<:Sunflower:1291117957660807300>"
						},
						drives = {
							"<:RedDrive:1324186975573508126>",
							"<:WhiteDrive:1324187006598905876>",
							"<:BlueDrive:1324186900382351421>",
							"<:GlitchedDrive:1324186946313912381>"
						},
						bq = {
							["Autumn Sunhat"] = "<:AutumnSunhat:1348657007359561768>",
							Bandage = "<:Bandage:1348657008995471523>",
							["Bang Snap"] = "<:BangSnap:1348657010756816966>",
							["Bead Lizard"] = "<:BeadLizard:1348657012212502528>",
							Beret = "<:Beret:1348657013613396048>",
							["Bottle Cap"] = "<:BottleCap:1348657048434249818>",
							["Camo Bandana"] = "<:CamoBandana:1348657049910906920>",
							["Camphor Lip Balm"] = "<:CamphorLipBalm:1348657051542224916>",
							["Candy Ring"] = "<:CandyRing:1348657052917960756>",
							["Charm Bracelet"] = "<:CharmBracelet:1348657054402875523>",
							["Demon Talisman"] = "<:DemonTalisman:1348657121482248282>",
							Kazoo = "<:Kazoo:1348657122895859734>",
							Paperclip = "<:Paperclip:1348657124795875388>",
							["Pink Eraser"] = "<:PinkEraser:1348657127152943195>",
							["Rose Headband"] = "<:RoseHeadband:1348657128839188511>",
							["Smiley Sticker"] = "<:SmileySticker:1348657156324593728>",
							Sweatband = "<:Sweatband:1349055477534691420>",
							Thimble = "<:Thimble:1348657158639583352>",
							Thumbtack = "<:Thumbtack:1348657159835222037>",
							Whistle = "<:Whistle:1348657161697497200>"
						}
					},
					default_graph = {
						honey_values = {},
						backpack_values = {},
						static_buff_values = {},
						status_changes = {},
						honey_12h = {},
						field = {},
						gatherTime = 0,
						convertTime = 0,
						otherTime = 0,
						hourGatherTime = 0,
						hourConvertTime = 0,
						hourOtherTime = 0,
						buff_values = {
							haste = {},
							melody = {},
							redboost = {},
							blueboost = {},
							whiteboost = {},
							focus = {},
							bombcombo = {},
							balloonaura = {},
							jbshare = {},
							babylove = {},
							inspire = {},
							bear = {},
							pollenmark = {},
							honeymark = {},
							festivemark = {},
							popstar = {},
							scorchingstar = {},
							gummystar = {},
							guiding = {},
							reindeerfetch = {}
						},
						buff_values2 = {
							coconutcombo = {},
							balloonpollen = {},
							fieldcorruption = {},
							flameheat = {},
							precision = {},
							precisemark = t75
						}
					},
					buff_map = {
						redboost = "Red Boost",
						blueboost = "Blue Boost",
						whiteboost = "White Boost",
						bombcombo = "Bomb Combo",
						balloonaura = "Balloon Aura",
						jbshare = "Jelly Bean Sharing Bonus",
						babylove = "Baby Love",
						pollenmark = "Pollen Mark",
						honeymark = "Honey Mark",
						festivemark = "Festive Mark",
						popstar = "Pop Star Aura",
						scorchingstar = "Scorching Star Aura",
						gummystar = "Gummy Star Aura",
						reindeerfetch = "Reindeer Guidance",
						coconutcombo = "Coconut Combo",
						fieldcorruption = "Field Corruption",
						flameheat = "Flame Heat",
						precisemark = "Precise Mark",
						clock = "Wealth Clock",
						blessing = "Balloon Blessing",
						bloat = "Bubble Bloat",
						tideblessing = "Tide Blessing",
						mondo = "Mondo Chick Blessing"
					},
					stats = {
						["Total Boss Kills"] = 0,
						["Total Bug Kills"] = 0,
						["Total Vicious Kills"] = 0,
						["Total Windy Kills"] = 0,
						["Total Planters"] = 0,
						["Total Sprouts"] = 0,
						["Collected Tickets"] = 0,
						["Quests Done"] = 0,
						Disconnects = 0
					},
					category_map = {
						Treat = "treats",
						["Sunflower Seed"] = "treats",
						Strawberry = "treats",
						Pineapple = "treats",
						Blueberry = "treats",
						Bitterberry = "treats",
						Neonberry = "treats",
						["Moon Charm"] = "treats",
						["Gingerbread Bear"] = "rares",
						["Tropical Drink"] = "rares",
						["Marshmallow Bee"] = "rares",
						["Super Smoothie"] = "rares",
						["Purple Potion"] = "rares",
						["Loaded Dice"] = "rares",
						["Blue Extract"] = "rares",
						["Red Extract"] = "rares",
						["Atomic Treat"] = "rares",
						["Star Treat"] = "rares",
						["Magic Bean"] = "rares",
						Enzymes = "rares",
						Glitter = "rares",
						Glue = "rares",
						Oil = "rares"
					},
					Send = function(p241, p242, p243)
						v49({
							Method = "POST",
							Url = t12.webhook.url,
							Headers = {
								["Content-Type"] = "application/json"
							},
							Body = HttpService:JSONEncode({
								username = "Atlas BSS",
								avatar_url = v151("icon.png"),
								embeds = {{
										description = p242,
										author = {
											name = p241 ..(p243 and " - " .. identifyexecutor() or ""),
											icon_url = v151("icon.png")
										}
									}}
							})
						}, "Failed to send webhook:")
					end,
					getinventory = function(p244)
						local t83 = {}
						local pairs_ = pairs
						local eggs = p244 or u60(ClientStatCache.Get, nil, "Eggs")
						for k, egg in pairs_(eggs) do
							local v1135 = t11.EggTypes[k]
							if v1135 and not v1135.Hidden and not v1135.System and not v1135.HideRow and v1135.DisplayName and not v1135.PlanterTypeDef and egg > 0 then
								t83[v1135.DisplayName] = egg
							end
						end
						return t83
					end,
					split = function(p245, p246, p247, p248)
						local n33 = 0
						local n34 = 0
						for _, embed in ipairs(p245.embeds) do
							if embed.description then
								n34 += #embed.description
							end
						end
						for _, embed in ipairs(p245.embeds) do
							for _, field in ipairs(embed.fields) do
								n34 += #field.value
							end
						end
						local v1144 = string.split(p247, "\n")
						local v1145 = #p245.embeds + 1
						local n35 = 1
						local t84 = {}
						while n35 <= #v1144 do
							if not (n34 + n33 + #v1144[n35] + 1 < 3800) then
								table.insert(p246, {
									author = {
										name = p248,
										icon_url = v151("icon.png")
									},
									description = "```" .. table.concat(t84, "\n") .. "```"
								})
								return
							end
							table.insert(t84, v1144[n35])
							n33 += #v1144[n35]
							n35 += 1
						end
						if#t84 > 0 then
							p245.embeds[v1145] = {
								author = {
									name = p248,
									icon_url = v151("icon.png")
								},
								description = "```" .. table.concat(t84, "\n") .. "```"
							}
						end
					end,
					items = function(p249)
						local v1148 = p249.getinventory()
						local inventory = t2.inventory
						local t85 = {
							eggs = {},
							treats = {},
							waxes = {},
							rares = {},
							others = {}
						}
						local t86 = {}
						local t87 = {}
						for k in v1148 do
							t86[k] = true
						end
						for k in inventory do
							t86[k] = true
						end
						for k in t86 do
							local v1156 =(v1148[k] or 0)-(inventory[k] or 0)
							if v1156 ~= 0 then
								local s5 = "others"
								local v1158 = p249.category_map[k]
								if v1158 then
									s5 = v1158
								elseif string.find(k, "Egg", 1, true) or string.find(k, "Jelly", 1, true) and not string.find(k, "Bean", 1, true) then
									s5 = "eggs"
								elseif k == "Turpentine" or string.find(k, "Wax", 1, true) then
									s5 = "waxes"
								end
								table.insert(t85[s5], k .. ": " .. v1156)
							end
						end
						for _, v in ipairs({
								{
									id = "eggs",
									label = "Eggs"
								},
								{
									id = "treats",
									label = "Treats"
								},
								{
									id = "waxes",
									label = "Waxes"
								},
								{
									id = "rares",
									label = "Rares"
								},
								{
									id = "others",
									label = "Others"
								}
							}) do
							local v1161 = t85[v.id]
							if#v1161 > 0 then
								table.sort(v1161)
								table.insert(t87, v.label .. ":\n" .. table.concat(v1161, "\n"))
							end
						end
						return #t87 > 0 and table.concat(t87, "\n\n")
					end,
					honey = v1048
				}
			end
		end
		local u1162
		local function v1163()
			if true then return end
			local now2 = os.clock()
			local ok, result = pcall(WebSocket.connect, v151(LocalPlayer.UserId, true))
			if not ScreenGui.Parent then
				return
			end
			if not ok then
				t6.error("Failed to connect to websocket:", result)
				wait(15)
				v1163()
				return
			end
			t6.log("Connected to websocket in", math.floor((os.clock()- now2) * 100) / 100, "seconds")
			u37 = result
			t10:Add("wsMsg", u37.OnMessage:Connect(function(p250)
				if not ScreenGui.Parent then
					return
				end
				local v1167 = string.sub(p250, 1, 1)
				if v1167 == "{" then
					local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, p250)
					if not ok2 or not result2.type then
						return
					end
					if result2.type == "error" then
						t6.error(result2.message)
						u37:Send(HttpService:JSONEncode({
							_id = result2._id,
							type = "ack"
						}))
					elseif result2.type == "farm_field" then
						t2.following = true
						if t1.task1 and t1.task1.name == "setfield" then
							t1.context.cancelled = true
						end
						if t13[result2.field] and (not t12.misc.followfieldsbl or not t12.misc.followfieldsbl[result2.field]) then
							t2.followfield = result2.field
						end
						u37:Send(HttpService:JSONEncode({
							_id = result2._id,
							type = "ack"
						}))
					elseif result2.type == "follow_stop" then
						t2.following = nil
						u37:Send(HttpService:JSONEncode({
							_id = result2._id,
							type = "ack"
						}))
					elseif result2.type == "followed" then
						t2.followed = result2.value
						u37:Send(HttpService:JSONEncode({
							_id = result2._id,
							type = "ack"
						}))
					elseif result2.type == "online_users" and t8.dev then
						t8.dev.onlineusers.Text = "Online users: " .. result2.value
						u37:Send(HttpService:JSONEncode({
							_id = result2._id,
							type = "ack"
						}))
					elseif result2.type == "planter_times" then
						t20.timers = result2.data
						u37:Send(HttpService:JSONEncode({
							_id = result2._id,
							type = "ack"
						}))
					end
				elseif v1167 == "g" then
					local v1170 = HttpService
					local JSONEncode = HttpService.JSONEncode
					local t88 = {
						username = "Atlas BSS",
						avatar_url = v151("icon.png")
					}
					local t89 = {
						author = {
							name =(string.sub(p250, 2, 2) == "t" and "Webhook Test" or "Atlas BSS") .. " - " .. identifyexecutor(),
							icon_url = v151("icon.png")
						}
					}
					t89.image = {
						url = "attachment://image.png"
					}
					local embeds = {t89}
					t88.embeds = embeds
					v49({
						Method = "POST",
						Url = t12.webhook.graphurl,
						Headers = {
							["Content-Type"] = "multipart/form-data; boundary=boundary"
						},
						Body = [[--boundary
Content-Disposition: form-data; name="payload_json"

]]
						.. JSONEncode(v1170, t88) .. "\n" .. [[--boundary
Content-Disposition: form-data; name="file[0]"; filename="image.png"
]]
						.. "Content-Type: image/png\n\n" .. string.sub(p250, 3) .. "\n--boundary--"
					}, "Failed to send graph:")
				end
			end))
			t10:Add("wsClose", u37.OnClose:Connect(function()
				if t2 then
					t2.followfield = nil
					t2.following = nil
					t2.followed = nil
					if t1.task1 and t1.task1.name == "setfield" then
						t1.context.cancelled = true
					end
				end
				u37 = nil
				if not (_AtlasCore and _AtlasCore.Active and ScreenGui.Parent) then
					return
				end
				t6.warn("Connection to websocket closed")
				if u1162 then
					u1162 = nil
					return
				end
				wait(15)
				if _AtlasCore and _AtlasCore.Active and ScreenGui.Parent then
					v1163()
				end
			end))
			local follow = t12.misc.follow
			local v1176 = follow and follow ~= "None" and Players:FindFirstChild(follow)
			local json = HttpService:JSONEncode({
				type = "follow",
				data = follow and follow ~= "None" and v1176 and v1176.UserId or nil
			})
			u37:Send(json)
		end
		local function v1178()
			t10:Cancel("wsMsg")
			t10:Cancel("wsClose")
			if u37 then
				u1162 = true
				pcall(function() u37:Close() end)
				u37 = nil
			end
		end
		do
			u79 = function(_)
				if true then
					t9:Cancel("websocket")
					v1178()
					return
				end
				if false then
					v1178()
					t9:Cancel("websocket")
					t9:Add("websocket", v1163)
					return
				end
				t9:Cancel("websocket")
				v1178()
			end
			local u1179 = true
			local key
			local u1181
			local RoboBearPrompt, Box, StartRoundButton, QuestSelectScreen, BeeSelectScreen, UpgradeSelectScreen, EndScreen, MinigameLayer, Dialog, v1191
			local v1192
			do
				local function v1193()
					if true then
						u1179 = nil
						return
					end
					if not (v49({
							Method = "GET",
							Url = "" .. tostring(LocalPlayer.UserId),
							Headers = {
								["X-API-Key"] = key
							}
						}) or v49({
							Method = "POST",
							Url = "",
							Headers = {
								["Content-Type"] = "application/json",
								["X-API-Key"] = key
							},
							Body = HttpService:JSONEncode({
								roblox_account_id = tostring(LocalPlayer.UserId),
								roblox_account_name = LocalPlayer.Name
							})
						}, "Failed to create account in dashboard:")) then
						u1179 = nil
						return
					end
					local v1194 = v49({
						Method = "GET",
						Url = "",
						Headers = {
							["X-API-Key"] = key
						}
					}, "Failed to get account tier for dashboard:")
					if not v1194 then
						u1179 = nil
						return
					end
					local ok, result = pcall(HttpService.JSONDecode, HttpService, v1194)
					if not ok or not result.remote_control then
						u1179 = nil
						return
					end
					local now2 = os.clock()
					local ok2, result2 = pcall(WebSocket.connect, "" .. LocalPlayer.UserId .. "?api_key=" .. key)
					if not ScreenGui.Parent then
						return
					end
					if ok2 then
						t6.log("Connected to dashboard in", math.floor((os.clock()- now2) * 100) / 100, "seconds")
						u116 = result2
						t10:Add("dashWsMsg", u116.OnMessage:Connect(function(p252)
							if not ScreenGui.Parent then
								return
							end
							local ok3, result3 = pcall(HttpService.JSONDecode, HttpService, p252)
							if ok3 and result3.type then
								return
							end
						end))
						t10:Add("dashWsClose", u116.OnClose:Connect(function()
							u116 = nil
							if not (_AtlasCore and _AtlasCore.Active and ScreenGui.Parent) then
								return
							end
							t6.warn("Connection to dashboard closed")
							if u1181 then
								u1181 = nil
								return
							end
							wait(15)
							if _AtlasCore and _AtlasCore.Active and ScreenGui.Parent then
								v1193()
							end
						end))
						return
					end
					t6.error("Failed to connect to dashboard:", result2)
					wait(15)
					if _AtlasCore and _AtlasCore.Active and ScreenGui.Parent then
						v1193()
					end
				end
				local function v1202()
					u1179 = true
					key = nil
					t10:Cancel("dashWsMsg")
					t10:Cancel("dashWsClose")
					if u116 then
						u1181 = true
						pcall(function() u116:Close() end)
						u116 = nil
					end
				end
				do
					u80 = function(p253)
						if p253 and t12.webhook.dashboard and t12.webhook.key ~= "" then
							if not (t12.webhook.key ~= key and u1179) then
								return
							end
							v1202()
							key = t12.webhook.key
							t9:Cancel("websocketrose")
							t9:Add("websocketrose", v1193)
							return
						end
						t9:Cancel("websocketrose")
						v1202()
					end
				end
				t3.dashboard = function(p254)
					if p254 and not t9:Get("dashboard") then
						t9:Add("dashboard", function()
							while true do
								u35:dashboard()
								wait(240)
							end
						end)
					elseif not p254 then
						t9:Cancel("dashboard")
					end
				end
				u35.getmodifier = function(p255, p256, p257)
					local v1203 = string.find(p255, "%", 1, true)
					if v1203 and string.find(p255, "%-%d") then
						if p256 < 1 then
							p256 = 1 - p256
						end
						return "-%", p256 * 100
					end
					if v1203 then
						if p256 > 1 then
							p256 -= 1
						end
						return "+%", p256 * 100
					end
					if p257 == "Mul" then
						return "x", p256
					end
					return "+", p256
				end
				u35.dashboard = function(_)
					if t12.webhook.key == "" or t2.disconnect then
						return
					end
					if not (v49({
							Method = "GET",
							Url = "https://api.gumtune.net/accounts/" .. tostring(LocalPlayer.UserId),
							Headers = {
								["X-API-Key"] = t12.webhook.key
							}
						}) or v49({
							Method = "POST",
							Url = "https://api.gumtune.net/accounts",
							Headers = {
								["Content-Type"] = "application/json",
								["X-API-Key"] = t12.webhook.key
							},
							Body = HttpService:JSONEncode({
								roblox_account_id = tostring(LocalPlayer.UserId),
								roblox_account_name = LocalPlayer.Name
							})
						}, "Failed to create account in dashboard:")) then
						return
					end
					local v1204 = u60(ClientStatCache.Get)
					t2.dashboard = true
					local v1205 = os.clock()- now
					local v1206 = LocalPlayer.CoreStats.Honey.Value - Value
					local t90 = {
						roblox_account_id = tostring(LocalPlayer.UserId),
						honey = LocalPlayer.CoreStats.Honey.Value,
						honey_per_hour = math.floor(v1206 / v1205 * 3600),
						macro_uptime_seconds = math.floor(v1205),
						planter_states = {},
						badges = {}
					}
					for _, v in ipairs({
							"Comforting",
							"Motivating",
							"Satisfying",
							"Refreshing",
							"Invigorating"
						}) do
						local v1210 = u60(BuffTile.GetBuffTile, v .. " Nectar")
						local BG = v1210 and v1210.Obj:FindFirstChild("BG")
						t90["nectar_" .. string.lower(v) .. "_seconds"] = BG and math.floor(BG.Bar.Size.Y.Scale * 24 * 60 * 60) or 0
					end
					for _, v in ipairs(debug.getupvalue(CheckForNearbyHarvestablePlanters, 1)) do
						if v.IsMine then
							table.insert(t90.planter_states, {
								field = v67(v.Pos),
								name = (v.PotModel and v.PotModel.Name) or v.Type or "Planter",
								time_left_seconds = t20.timer(v, nil, true)
							})
						end
					end
					local amulets = {}
					for k, amulet in v1204.Amulets do
						local t91 = {}
						local t92 = {}
						local n36 = 1
						for match in string.gmatch(u60(t11.Amulets, amulet), "[^\r\n]+") do
							if string.find(match, "Passive:") then
								table.insert(t91, string.match(match, "Passive:%s(.+)"))
							else
								local v1221 = amulet.Mods[n36]
								local v1222, v1223 = u35.getmodifier(match, v1221.Value, v1221.Op)
								n36 += 1
								table.insert(t92, {
									name = string.match(match, "%s(.+)"),
									value = math.round(v1223 * 1000) / 1000,
									modifier = v1222
								})
							end
						end
						amulets[string.gsub(string.lower(k), " ", "_")] = {
							tier = string.find(amulet.Type, "Silver", 1, true) and "Silver" or string.find(amulet.Type, "Gold", 1, true) and "Gold" or string.find(amulet.Type, "Diamond", 1, true) and "Diamond" or string.find(amulet.Type, "Supreme", 1, true) and "Supreme" or "Bronze",
							passives = t91,
							stats = t92
						}
					end
					if next(amulets) then
						t90.amulets = amulets
					end
					local v1224 = u60(t11.Badges.GetSets)
					if v1224 then
						local t93 = {
							"Cadet",
							"Hotshot",
							"Ace",
							"Master",
							"Grandmaster"
						}
						for k in v1224 do
							local v1227 = u60(t11.Badges.GetSetData, k, v1204)
							table.insert(t90.badges, {
								name = k,
								tier = v1227.LastTier and t93[v1227.LastTier] or "Junior",
								value = math.floor(v1227.CurrentAmount),
								goal = v1227.GoalAmount
							})
						end
					end
					local beequips = {
						case = {},
						storage = {},
						inbox = {}
					}
					local v1229
					for _, v in ipairs({
							"Case",
							"Storage",
							"Inbox"
						}) do
						for _, v2 in ipairs(v1204.Beequips[v]) do
							if v2.FetchBeequip then
								v2 = u60(v2.FetchBeequip, v2, v1204)
							end
							v1229 = true
							local v1234 = t11.BeequipTypes[v2.T]
							local v1235, v1236, v1237 = u60(v2.GenerateModifiers, v2)
							local t94 = {}
							local t95 = {}
							local v1240 = math.round(v2.Q * 5 * 1000) / 1000
							if v2.W then
								for _, v3 in ipairs(v2.W) do
									table.insert(t94, {
										wax_type = t11.WaxTypes[v3[1] ].Name .. " Wax",
										success = v3[2]
									})
								end
							end
							for _, v3 in v1235 do
								local v1245 = t11.BeeStatModsTypes[v3.Stat]
								local v1246 = u60(v1245.Desc, v3)
								local v1247, v1248 = u35.getmodifier(v1246, v3.Value, v1245.Op)
								table.insert(t95, {
									stat_name = string.match(v1246, "%s(.+)"),
									value = math.round(v1248 * 1000) / 1000,
									modifier = v1247
								})
							end
							for _, v3 in ipairs(v1237) do
								table.insert(t95, {
									stat_name = "+Ability: " .. v3[1],
									value = 0,
									modifier = "+"
								})
							end
							if v1236 then
								for _, v3 in ipairs(v1236) do
									local v1253 = u60(t11.StatModifiers.Description, v3)
									local v1254, v1255 = u35.getmodifier(v1253, v3.Value, v3.Op)
									table.insert(t95, {
										hive_bonus = true,
										stat_name = string.match(v1253, "%s(.+)"),
										value = math.round(v1255 * 1000) / 1000,
										modifier = v1254
									})
								end
							end
							table.insert(beequips[string.lower(v)], {
								name = v1234.DisplayName,
								level = v1234.Requirements.Lvl or 1,
								limit = v1234.EquipLimit or 1,
								potential = v1240 > 5 and 5 or v1240,
								stats = t95,
								waxes = t94
							})
						end
					end
					if v1229 then
						t90.beequips = beequips
					end
					local BlenderState = v1204.BlenderState
					if BlenderState then
						local v1257 = t11.BlenderRecipes[BlenderState.Recipe]
						t90.blender_data = {
							amount = BlenderState.Count,
							item = BlenderState.Recipe,
							ready = math.floor(math.clamp((v1204.PlaytimeAtLoad +(v1204.OfflineProgressTime or 0) +(os.time()- v1204.LoadTime)- BlenderState.StartTime) /(BlenderState.Count * v1257.Time), 0, 1) * BlenderState.Count)
						}
					end
					local t96 = {}
					for k, v in pairs(u60(t11.CyclingShopTools.GetCache)) do
						table.insert(t96, {
							index = tonumber(string.match(k, "%d")),
							name = v.DisplayName,
							potential = math.round(v.Packs[1].Quality * 5 * 100) / 100,
							quest_requirement = v.Requirements and v.Requirements[1].Amount or 0,
							resets_at = v.NextUpdate
						})
					end
					if#t96 > 0 then
						t90.dapper_bear_shop = {
							items = t96
						}
					end
					local stickers = {
						book = {},
						inbox = {}
					}
					for _, v in ipairs({
							"Book",
							"Inbox"
						}) do
						for _, v2 in ipairs(v1204.Stickers[v]) do
							local v1266 = u60(v2.GetTypeDef, v2)
							local v1267 = false
							for _, v3 in ipairs(v1204.Stickers.Stack.IDs) do
								if v1266.ID == v3 then
									v1267 = true
									break
								end
							end
							table.insert(stickers[string.lower(v)], {
								name = v1266.Name,
								stacked = v1267
							})
						end
					end
					if#stickers.book > 0 or #stickers.inbox > 0 then
						t90.stickers = stickers
					end
					local questsCompleted = {}
					for k, questPoolCount in v1204.Totals.QuestPoolCounts do
						if k ~= "Sticker-Seeker" then
							questsCompleted[string.gsub(k, " 2", " ")] = questPoolCount +(k == "Polar Bear" and 1 or 0)
						end
					end
					if v1204.Totals.DBQuests then
						questsCompleted["Dapper Bear"] = v1204.Totals.DBQuests
					end
					if next(questsCompleted) then
						t90.quests_completed = questsCompleted
					end
					local v1273 = u60(t11.ItemPackages.GetCost, {
						Category = "Eggs",
						Type = "Ticket",
						Amount = 1
					}, v1204)
					if v1273 then
						t90.next_ticket_price = v1273.Amount
					end
					v49({
						Headers = {
							["Content-Type"] = "application/json",
							["X-API-Key"] = t12.webhook.key
						},
						Method = "POST",
						Url = "https://api.gumtune.net/macro-stats",
						Body = HttpService:JSONEncode(t90)
					}, "Failed to send macro stats to dashboard:")
					local v1274 = u35.getinventory(v1204.Eggs)
					local inventory = t2.inventory
					local changes = {}
					local t97 = {}
					local t98 = {}
					for k in v1274 do
						t98[k] = true
					end
					for k in inventory do
						t98[k] = true
					end
					for k in t98 do
						local v1282 = v1274[k] or 0
						t97[k] = v1282
						local v1283 = v1282 -(inventory[k] or 0)
						if v1283 ~= 0 then
							changes[k] = v1283
						end
					end
					local t99 = {
						roblox_account_id = tostring(LocalPlayer.UserId),
						inventory = t97
					}
					if next(changes) then
						t99.changes = changes
					end
					v49({
						Headers = {
							["Content-Type"] = "application/json",
							["X-API-Key"] = t12.webhook.key
						},
						Method = "POST",
						Url = "https://api.gumtune.net/inventory",
						Body = HttpService:JSONEncode(t99)
					}, "Failed to send inventory to dashboard:")
					local t100 = {
						roblox_account_id = tostring(LocalPlayer.UserId),
						slots = {}
					}
					local Honeycomb = v1204.Honeycomb
					local v1287 = u60(ClientStatCache.Get, nil, {
						"MiscInfo",
						"DBDrives",
						"Counts"
					})
					for k, v in Honeycomb do
						for k2, v2 in v do
							local t101
							local t102
							local t103
							local v1295 = false
							if v2.Equips then
								for _, equip in ipairs(v2.Equips) do
									local v1298 = t11.BeequipTypes[equip.T]
									local v1299, v1300, v1301 = u60(equip.GenerateModifiers, equip)
									local t104 = {}
									local t105 = {}
									local v1304 = math.round(equip.Q * 5 * 1000) / 1000
									if equip.W then
										for _, v3 in ipairs(equip.W) do
											table.insert(t104, {
												wax_type = t11.WaxTypes[v3[1] ].Name .. " Wax",
												success = v3[2]
											})
										end
									end
									for _, v3 in v1299 do
										local v1309 = t11.BeeStatModsTypes[v3.Stat]
										local v1310 = u60(v1309.Desc, v3)
										local v1311, v1312 = u35.getmodifier(v1310, v3.Value, v1309.Op)
										table.insert(t105, {
											stat_name = string.match(v1310, "%s(.+)"),
											value = math.round(v1312 * 1000) / 1000,
											modifier = v1311
										})
									end
									for _, v3 in ipairs(v1301) do
										table.insert(t105, {
											stat_name = "+Ability: " .. v3[1],
											value = 0,
											modifier = "+"
										})
									end
									if v1300 then
										for _, v3 in ipairs(v1300) do
											local v1317 = u60(t11.StatModifiers.Description, v3)
											local v1318, v1319 = u35.getmodifier(v1317, v3.Value, v3.Op)
											table.insert(t105, {
												hive_bonus = true,
												stat_name = string.match(v1317, "%s(.+)"),
												value = math.round(v1319 * 1000) / 1000,
												modifier = v1318
											})
										end
									end
									t101 = {
										name = v1298.DisplayName,
										level = v1298.Requirements.Lvl or 1,
										limit = v1298.EquipLimit or 1,
										potential = v1304 > 5 and 5 or v1304,
										stats = t105,
										waxes = t104
									}
								end
							end
							if v2.Mutas then
								for k3, muta in v2.Mutas do
									local v1322 = u60(t11.BeeMutations, k3, muta)
									local v1323, v1324 = u35.getmodifier(v1322, muta, t11.BeeMutationTypes[k3].Op)
									t102 = {
										stat_name = string.match(v1322, "%s(.+)"),
										value = math.round(v1324 * 1000) / 1000,
										modifier = v1323
									}
								end
							end
							if v1287 and v2.Type == "Digital" then
								t103 = {}
								for i_, v3 in ipairs(v1287) do
									t103[i_] = {
										name = i_ == 1 and "Red Drive" or i_ == 2 and "White Drive" or i_ == 3 and "Blue Drive" or i_ == 4 and "Glitched Drive",
										count = v3 > 500 and 500 or v3
									}
								end
							end
							for _, trait in ipairs(v2.Traits) do
								if trait == "Gifted" then
									v1295 = true
									break
								end
							end
							table.insert(t100.slots, {
								bee_type = v2.Type .. " Bee",
								is_gifted = v1295,
								mutation = t102,
								beequip = t101,
								drives = t103,
								level = v2.Lvl,
								x = tonumber(string.sub(k, 2)),
								y = tonumber(string.sub(k2, 2))
							})
						end
					end
					if#t100.slots > 0 then
						v49({
							Headers = {
								["Content-Type"] = "application/json",
								["X-API-Key"] = t12.webhook.key
							},
							Method = "POST",
							Url = "https://api.gumtune.net/hive-state",
							Body = HttpService:JSONEncode(t100)
						}, "Failed to send hive state to dashboard:")
					end
					local t106 = {
						roblox_account_id = tostring(LocalPlayer.UserId),
						stickers = {}
					}
					local v1330 = u60(t11.StickerStack.GetStickerStackMap, v1204)
					for k, stickerType in t11.StickerTypes do
						table.insert(t106.stickers, {
							name = k,
							stacked = v1330[k] and true or false,
							category = stickerType.CosmeticType == "Sticker" and "Hive Stickers" or stickerType.CosmeticType .. "s"
						})
					end
					v49({
						Headers = {
							["Content-Type"] = "application/json",
							["X-API-Key"] = t12.webhook.key
						},
						Method = "POST",
						Url = "https://api.gumtune.net/sticker-index",
						Body = HttpService:JSONEncode(t106)
					}, "Failed to send sticker index to dashboard:")
				end
				u35.sendgraph = function(p259, p260)
					if t2.disconnect or (not t12.webhook.graph or t12.webhook.graphurl == "") and (not t12.webhook.dashboard or t12.webhook.key == "") then
						return
					end
					local graph = p259.graph
					local Value4 = LocalPlayer.CoreStats.Honey.Value
					if not graph.honey_values["0"] then
						graph.honey_values["0"] = Value4
					end
					if not graph.status_changes["0"] then
						graph.status_changes["0"] = 3
					end
					local v1335 = os.time()-(p259.start or os.time())
					local v1336 = Value4 - Value
					local v1337 = Value4 - graph.honey_values["0"] >(t2.honey_earned or 0)
					local v1338 = t2.honey_average and v1336 / v1335 * 3600 - t2.honey_average or 0
					local v1339 = v1338 == 0 and "(+0%)" or v1338 > 0 and "(+" .. math.floor(v1338 * 100 / math.abs(t2.honey_average)) .. "%)" or "(" .. math.floor(v1338 * 100 / math.abs(t2.honey_average)) .. "%)"
					t2.honey_earned = Value4 - graph.honey_values["0"]
					t2.honey_average = v1336 / v1335 * 3600
					local t107 = {}
					local v1341, v1342, v1343 = ipairs(debug.getupvalue(CheckForNearbyHarvestablePlanters, 1))
					for _, v in v1341, v1342, v1343 do
						if v.IsMine then
							local v1346, v1347 = v67(v.Pos)
							if v1346 then
								for _, v2 in ipairs({
										"Comforting",
										"Motivating",
										"Satisfying",
										"Refreshing",
										"Invigorating"
									}) do
									if table.find(t20[string.lower(v2)], v1346) then
										v1347 = v2
										break
									end
								end
								table.insert(t107, {
									name = (v.PotModel and v.PotModel.Name) or v.Type or "Planter",
									field = v1346,
									nectar = v1347 or "Unknown",
									time = string.gsub(tostring(t20.timer(v) or ""), " left", "")
								})
							end
						end
					end
					local t108 = {
						time = os.time(),
						status_changes = graph.status_changes,
						honey_12h = graph.honey_12h,
						honey_values = graph.honey_values,
						backpack_values = graph.backpack_values,
						static_buff_values = graph.static_buff_values,
						buff_values = graph.buff_values,
						gatherTime = graph.gatherTime,
						convertTime = graph.convertTime,
						otherTime = graph.otherTime,
						hourGatherTime = graph.hourGatherTime,
						hourConvertTime = graph.hourConvertTime,
						hourOtherTime = graph.hourOtherTime,
						session_total = v1336,
						session_time = v1335,
						hour_increase = v1337,
						honey_change = v1339,
						honey_earned = t2.honey_earned,
						honey_average = t2.honey_average,
						planters = t107,
						statsold = p259.statsold,
						stats = p259.stats
					}
					local passive_ = "popstar"
					local v1352, v1353, v1354 = ipairs({
						"scorchingstar",
						"gummystar"
					})
					local v1355 = geniter(v1352, v1353, v1354)
					while true do
						local v1356 = table.pack(v1355())
						if not v1356[1] then
							break
						end
						local v1357 = v1356[3]
						local v1358 = t108.buff_values[v1357]
						if v1358 then
							for _, v in v1358 do
								if v > 0 then
									passive_ = v1357
									break
								end
							end
							if passive_ == "popstar" then
								continue
							end
						else
							continue
						end
						break
					end
					if passive_ == "scorchingstar" then
						t108.buff_values.popstar = nil
						t108.buff_values.gummystar = nil
					elseif passive_ == "gummystar" then
						t108.buff_values.popstar = nil
						t108.buff_values.scorchingstar = nil
					else
						t108.buff_values.scorchingstar = nil
						t108.buff_values.gummystar = nil
					end
					t108.passive = passive_
					local t109 = {}
					local v1362, v1363, v1364 = pairs(t108.status_changes)
					for k in v1362, v1363, v1364 do
						table.insert(t109, tonumber(k))
					end
					table.sort(t109)
					local v1366, v1367, v1368 = ipairs(t109)
					for k, v in v1366, v1367, v1368 do
						local v1371 = t108.status_changes[tostring(v)]
						local v1372 = t109[k + 1] or 3600
						if v1371 == 1 then
							t108.hourGatherTime += v1372 - v
							t108.gatherTime += v1372 - v
						elseif v1371 == 2 then
							t108.hourConvertTime += v1372 - v
							t108.convertTime += v1372 - v
						else
							t108.hourOtherTime += v1372 - v
							t108.otherTime += v1372 - v
						end
					end
					if p260 then
						graph.hourGatherTime = t108.hourGatherTime
						graph.hourConvertTime = t108.hourConvertTime
						graph.hourOtherTime = t108.hourOtherTime
						graph.gatherTime = t108.gatherTime
						graph.convertTime = t108.convertTime
						graph.otherTime = t108.otherTime
					end
					if t12.webhook.graph and t12.webhook.graphurl ~= "" then
						if u37 then
							t9:Add("graphsend", function()
								u37:Send(HttpService:JSONEncode({
									type = "graph_image",
									test = not p260,
									data = t108
								}))
							end)
						else
							t6.error("Failed to get graph image: Not connected to websocket")
						end
					end
					if t12.webhook.dashboard and t12.webhook.key ~= "" and t2.dashboard then
						t9:Add("graphsend2", function()
							if not t108.statsold then
								t108.statsold = t108.stats
							end
							t108.buff_values = v50(t108.buff_values)
							t108.roblox_account_id = tostring(LocalPlayer.UserId)
							t108.honey_12h = {}
							if next(graph.field) then
								t108.field = graph.field
							end
							if not next(t108.static_buff_values) then
								for _, v in ipairs({
										"Comforting",
										"Motivating",
										"Satisfying",
										"Refreshing",
										"Invigorating"
									}) do
									t108.static_buff_values[string.lower(v)] = 0
								end
							end
							for k, v in graph.buff_values2 do
								t108.buff_values[k] = v
							end
							for k, buffValue in t108.buff_values do
								if not next(buffValue) then
									t108.buff_values[k] = nil
								end
							end
							v49({
								Headers = {
									["Content-Type"] = "application/json",
									["X-API-Key"] = t12.webhook.key
								},
								Method = "POST",
								Url = "https://api.gumtune.net/graph",
								Body = HttpService:JSONEncode(t108)
							}, "Failed to send graph to dashboard:")
						end)
					end
					if not p260 then
						if not t108.buff_values.scorchingstar then
							t108.buff_values.scorchingstar = {}
						end
						if not t108.buff_values.gummystar then
							t108.buff_values.gummystar = {}
						end
						if not t108.buff_values.popstar then
							t108.buff_values.popstar = {}
						end
						t2.honey_earned = nil
						t2.honey_average = nil
					end
				end
				u35.graphtask = function(p261, p262)
					if p262 and not t9:Get("graph") then
						t1.tasks.graphstatus1 = true
						t1.tasks.graphstatus2 = true
						p261.graph = v50(p261.default_graph)
						for k in p261.stats do
							p261.stats[k] = 0
						end
						t9:Add("graph", function()
							p261.hourstart = os.time()
							p261.start = os.time()
							local n37 = - 1
							local v1381
							while true do
								local v1382 = os.time()- p261.hourstart
								local v1383 = math.floor(v1382 / 60)
								local graph = p261.graph
								local Value4 = LocalPlayer.CoreStats.Honey.Value
								local v1386 = math.floor(LocalPlayer.CoreStats.Pollen.Value / LocalPlayer.CoreStats.Capacity.Value * 100)
								if v1386 > 100 then
									v1386 = 100
								end
								graph.honey_values[tostring(v1383)] = Value4
								graph.backpack_values[tostring(v1382)] = v1386
								local v1387 = math.floor(v1383 / 4)
								if math.floor(n37 / 4) < v1387 then
									n37 = v1383
									for i_ = 1, 180 do
										graph.honey_12h[tostring(i_ - 1)] = graph.honey_12h[tostring(i_)]
									end
								end
								graph.honey_12h["180"] = Value4
								local v1389 = tostring(math.floor(v1382 / 6))
								for k, buffValue in graph.buff_values do
									if k == "guiding" then
										local _, v1393 = u60(BuffTile.GetBuffInfo, "Guiding Star Aura")
										if not v1393 then
											local v1394
											v1394, v1393 = u60(BuffTile.GetBuffInfo, "Guiding Star Aura+")
										end
										buffValue[v1389] = v1393 or nil
										continue
									end
									if k ~= "bear" then
										local _, v1396 = u60(BuffTile.GetBuffInfo, p261.buff_map[k] or string.gsub(k, "^%l", string.upper))
										buffValue[v1389] = v1396 or nil
										continue
									end
									local v1397
									local v1398, v1399, v1400 = ipairs(t19.morphs)
									local v1401 = geniter(v1398, v1399, v1400)
									while true do
										local v1402 = table.pack(v1401())
										if not v1402[1] then
											break
										end
										local _, v1404 = u60(BuffTile.GetBuffInfo, v1402[3])
										if v1404 then
											v1397 = v1404
											break
										end
									end
									buffValue[v1389] = v1397 or nil
								end
								for k, v in graph.buff_values2 do
									if k ~= "balloonpollen" then
										if k == "flameheat" then
											local flameHeat = u60(BuffTile.GetBuffTile, "Flame Heat")
											v[v1389] = flameHeat and u60(t11.StatModifiers.ResolveModValue, flameHeat.ScalingMod) or nil
											continue
										end
										local _, v1409 = u60(BuffTile.GetBuffInfo, p261.buff_map[k] or string.gsub(k, "^%l", string.upper))
										v[v1389] = v1409 or nil
										continue
									end
									local v1410
									local v1411, v1412, v1413 = ipairs(workspace.Balloons.HiveBalloons:GetChildren())
									local v1414 = geniter(v1411, v1412, v1413)
									local exitTo
									repeat
										local v1416 = table.pack(v1414())
										if not v1416[1] then
											exitTo = 1
											break
										end
										v1381 = v1416[3]
									until v1381.BalloonRoot.Position.X == LocalPlayer.SpawnPos.Value.Position.X
									if exitTo ~= 1 then
										local tonumber_ = tonumber
										local v1418 = string.gsub(v1381.BalloonBody.GuiAttach.Gui.Bar.TextLabel.Text, ",", "")
										local v1419 = tonumber_(v1418)
										if not v1419 then
											v1419 = nil
											v[v1389] = v1419
											v1410 = true
											if v1410 then
												continue
											end
											v[v1389] = nil
											continue
										end
										v[v1389] = v1419
										v1410 = true
									end
									if v1410 then
										continue
									end
									v[v1389] = nil
								end
								for _, v in ipairs({
										"clock",
										"blessing",
										"bloat",
										"tideblessing",
										"mondo"
									}) do
									local _, v1423 = u60(BuffTile.GetBuffInfo, p261.buff_map[v])
									graph.static_buff_values[v] = v1423 or nil
								end
								for _, v in ipairs({
										"Comforting",
										"Motivating",
										"Satisfying",
										"Refreshing",
										"Invigorating"
									}) do
									local v1426 = u60(BuffTile.GetBuffTile, v .. " Nectar")
									local BG = v1426 and v1426.Obj:FindFirstChild("BG")
									graph.static_buff_values[string.lower(v)] = BG and math.floor(BG.Bar.Size.Y.Scale * 100) or nil
								end
								if not (v1383 > 59) then
									wait(1)
									continue
								end
								p261.stats["Collected Tickets"] =(u60(ClientStatCache.Get, nil, {
									"Eggs",
									"Ticket"
								}) or 0)-(t2.inventory.Ticket or 0)
								p261:sendgraph(true)
								p261.hourstart = os.time()
								p261.statsold = {}
								n37 = - 1
								for k, stat in p261.stats do
									p261.statsold[k] = stat
								end
								local v1430 = v50(p261.default_graph)
								v1430.honey_12h = graph.honey_12h
								v1430.gatherTime = graph.gatherTime
								v1430.convertTime = graph.convertTime
								v1430.otherTime = graph.otherTime
								p261.graph = v1430
							end
						end)
					elseif not p262 then
						if not (t12.webhook.graph or t12.webhook.dashboard) then
							t1.tasks.graphstatus1 = nil
							t1.tasks.graphstatus2 = nil
							t9:Cancel("graph")
						end
					end
				end
				v141 = function(p263, p264, p265)
					local v1431 = string.find(p264, "Mask") and "Accessories"
					v1431 = v1431 or "Collectors"
					local v1432 = string.find(p264, "Mask") and "Accessory" or "Collector"
					local v1433
					local v1434 = u60(ClientStatCache.Get, nil, v1431)
					for _, v in ipairs(v1434) do
						if v == p264 then
							v1433 = true
							break
						end
					end
					if not v1433 then
						return
					end
					if not p265 then
						t6.status(nil, "Equiping", p264)
					end
					for i_ = 1, 4 do
						if (p264 == "Gummy Mask" or p264 == "Gummyballer") and handlers["Glue Dispenser"](p263, t27.GummyBearShop) or (p264 == "Bubble Mask" or p264 == "Tide Popper") and v133(p263, t27.BlueHQ, p264) or (p264 == "Fire Mask" or p264 == "Dark Scythe") and v133(p263, t27.RedHQ, p264) or p264 == "Diamond Mask" and v133(p263, t27.DiamondMaskShop, p264) then
							break
						end
						if p264 == "Demon Mask" then
							if v133(p263, t27.LavaShop, p264) then
								break
							end
						end
						if p264 == "Honey Mask" and v133(p263, t27.MasterRoomShop, p264) or p264 == "Petal Wand" and v133(p263, t27["Petal Shop"], p264) then
							break
						end
						if i_ == 4 then
							return true
						end
					end
					wait(0.25)
					if Events.ItemPackageEvent:InvokeServer("Equip", {
							Type = p264,
							Category = v1432
						}) then
						wait(0.25)
					else
						t6.error("Failed to equip", p264)
					end
				end
				v142 = function(p266, p267)
					local combat = t12.combat
					if combat.demonmask and combat.dmwhitelist and combat.dmwhitelist[p267] and not Character:FindFirstChild("Demon Mask") and v141(p266, "Demon Mask", true) then
						return true
					end
				end
				v143 = function(p268, p269)
					if not u27 or (t18 and t18._stopped) then
						return
					end
					local _nowV143 = os.clock()
					if (_G._AtlasCrabDodgeActive and _G._AtlasCrabDodgeDir and (_nowV143 - (_G._AtlasCrabDodgeAt or 0) < 0.22))
						or (_G.AtlasSmartDodgeActive and _G.AtlasSmartDodgeDir and (_nowV143 - (_G.AtlasSmartDodgeAt or 0) < 0.20)) then
						if Humanoid and Humanoid.Parent and Humanoid.Health > 0 then
							local _dv = (_G._AtlasCrabDodgeActive and (_nowV143 - (_G._AtlasCrabDodgeAt or 0) < 0.22)) and _G._AtlasCrabDodgeDir or _G.AtlasSmartDodgeDir
							if _dv then Humanoid:Move(_dv, false) end
						end
						return
					end
					local ctx = t1.context
					local hasCtx = p269 ~= nil
					table.clear(ctx)
					if hasCtx then
						for k, v in p269 do
							ctx[k] = v
						end
					end
					local comboPrio = t1.priority.combococonut
					local tasks = t1.tasks
					for _, v in ipairs(t1.fallback) do
						if not t12 or not u27 or (t18 and t18._stopped) then
							return
						end
						local tn = v.taskname
						if tn and not tasks[tn] then
							continue
						end
						if v.skipconditions then
							local v1443
							for _, skipcondition in ipairs(v.skipconditions) do
								if ctx[skipcondition] and not (v.name == "lobs" and ctx.allowlobs) then
									v1443 = true
									break
								end
							end
							if v1443 then
								continue
							end
						end
						if comboPrio and comboPrio <= v.priority then
							t1.status = "farm"
						end
						ctx.cancelled = nil
						ctx.cancelled2 = nil
						t1.task2 = v
						local ok, result = pcall(v.fn, ctx)
						t1.task2 = nil
						if not u27 or (t18 and t18._stopped) then
							return
						end
						if ok and result then
							return true
						end
						if not ok and t6 then
							t6.error(result)
							if u37 then
								n1 += 1
								t9:Add(n1, function()
									u37:Send(HttpService:JSONEncode({
										type = "error",
										message = result,
										task = p268 .. "." .. v.name,
										v = built
									}))
								end)
							end
						end
					end
				end
				t9:Add("farm", function()
					local CameraTools = t11.CameraTools
					local autofarm = t12.autofarm
