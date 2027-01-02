-- [AtlasV2 Module] 03_tasks/02_bosses_part1.luau
-- Domain: tasks | Orig Lines: 25696-27169 | Crab, Tunnel Bear, King Beetle, Rare, Boosters, Mondo, Vicious, Commando
				t1:Add("crab", function(p309)
					if u1849 and os.clock() < u1849 then
						return
					end
					if u108 < 35 then
						u1849 = os.clock() + 300
						return
					end
					u1849 = nil
					local v1882 = u60(ClientStatCache.Get)
					local v1883 = u60(ClientMonsterTools.GetMonsterCooldownReduction)
					local RespawnCooldown = t11.MonsterTypes[u60(ClientMonsterTools.GetSpawner, "CoconutCrab").MonsterType.Value].Stats.RespawnCooldown
					local CoconutCrab = v1882.MonsterTimes.CoconutCrab
					local v1886
					if CoconutCrab then
						local v1887 = v1883 and RespawnCooldown *(1 - v1883) or RespawnCooldown
						local v1888 = os.time()- CoconutCrab
						if v1888 < v1887 then
							v1886 = v1887 - v1888
						end
					end
					if v1886 then
						u1849 = os.clock() + v1886
						return
					end
					if v1855(p309) then
						return true
					end
					if not p309.cancelled then
						u1849 = os.clock() + 300
					end
				end, nil, "crab")
				_G._AtlasCrabReady = function()
					if not (t1.tasks and t1.tasks.crab and t12.combat and t12.combat.crab) then return false end
					if (u108 or 0) < 35 then return false end
					if u1849 and os.clock() < u1849 then return false end
					if v137 and not v137("CoconutCrab") then return false end
					return true
				end
			end
			local u1889
			local function v1890(p310)
				t6.status(nil, "Killing Tunnel Bear")
				if v142(p310, "Tunnel Bear") then
					return true
				end
				local vector32 = Vector3.new(403, 7, - 37)
				local entrance = Vector3.new(282.08, 102.46, -20.10)
				local shaft = Vector3.new(283.76, 86.82, -43.16)
				local curHrp = HumanoidRootPart
				local alreadyInTunnel = curHrp and curHrp.Parent and curHrp.Position.Y < 45 and curHrp.Position.X >= 260 and math.abs(curHrp.Position.Z + 42) < 40
				if not alreadyInTunnel then
					if not v133(p310, entrance, "Tunnel Bear") then
						return true
					end
					local deadline = os.clock() + 6
					while true do
						if p310.cancelled or not Humanoid or Humanoid.Health == 0 or not HumanoidRootPart or not HumanoidRootPart.Parent then
							return true
						end
						if os.clock() >= deadline then
							Humanoid:Move(Vector3.zero, false)
							return true
						end
						local delta = shaft - HumanoidRootPart.Position
						local flat = Vector3.new(delta.X, 0, delta.Z)
						if delta.Y >= -2 and flat.Magnitude <= 4 then
							break
						end
						Humanoid:Move(flat.Magnitude > 1 and flat.Unit or Vector3.zero, false)
						RunService.PreRender:Wait()
					end
					Humanoid:Move(Vector3.zero, false)
				end
				if not v133(p310, vector32, "Tunnel Bear") then
					return true
				end
				local function tbFindBear()
					local fallbackM, fallbackR = nil, nil
					local function scan(src)
						if not src then return nil, nil end
						for k in src do
							if typeof(k) == "Instance" and k.Parent and string.find(k.Name, "Tunnel Bear", 1, true) then
								local hrp = k:FindFirstChild("HumanoidRootPart") or (k:IsA("Model") and k.PrimaryPart) or k:FindFirstChildWhichIsA("BasePart")
								if hrp then
									local tgt = k:FindFirstChild("Target")
									if tgt and tgt.Value and tgt.Value.Name == LocalPlayer.Name then
										return k, hrp
									end
									fallbackM, fallbackR = k, hrp
								end
							end
						end
						return nil, nil
					end
					local m, r = scan(t18.tunnelbear)
					if m then return m, r end
					local monsters = workspace:FindFirstChild("Monsters")
					if monsters then
						for _, k in ipairs(monsters:GetChildren()) do
							if string.find(k.Name, "Tunnel Bear", 1, true) then
								local hrp = k:FindFirstChild("HumanoidRootPart") or (k:IsA("Model") and k.PrimaryPart) or k:FindFirstChildWhichIsA("BasePart")
								if hrp then
									local tgt = k:FindFirstChild("Target")
									if tgt and tgt.Value and tgt.Value.Name == LocalPlayer.Name then
										return k, hrp
									end
									fallbackM, fallbackR = k, hrp
								end
							end
						end
					end
					return fallbackM, fallbackR
				end
				local v1893, v1894 = tbFindBear()
				local combat = t12.combat
				if not v1893 then
					local waitStart = os.clock()
					while not p310.cancelled and os.clock()- waitStart < 4.5 do
						RunService.Heartbeat:Wait()
						v1893, v1894 = tbFindBear()
						if v1893 then break end
					end
				end
				if not v1893 or not v1894 then
					if not p310.cancelled then
						u1889 = os.clock() + 30
					end
					return true
				end
				local tbLastPos = v1894.Position
				local tbLastT = os.clock()
				local tbVelX, tbVelZ = 0, 0
				while v1893.Parent do
					if not RunService.Heartbeat:Wait() then
						break
					end
					if p310.cancelled or not HumanoidRootPart or not HumanoidRootPart.Parent or not v1894 or not v1894.Parent then
						return true
					end
					local tunnelBear = combat.stingers and combat.stingers2 and combat.stingers2["Tunnel Bear"]
					if tunnelBear then
						u140({
							Skip = true,
							Stingers = tunnelBear
						})
					end
					local nowT = os.clock()
					local bp = v1894.Position
					local dt = nowT - tbLastT
					if dt >= 0.05 then
						local vx =(bp.X - tbLastPos.X) / dt
						local vz =(bp.Z - tbLastPos.Z) / dt
						local spd = math.sqrt(vx * vx + vz * vz)
						if spd > 1.0 and spd < 65 then
							tbVelX = tbVelX * 0.5 + vx * 0.5
							tbVelZ = tbVelZ * 0.5 + vz * 0.5
						elseif spd <= 1.0 then
							tbVelX = tbVelX * 0.4
							tbVelZ = tbVelZ * 0.4
						end
						tbLastPos = bp
						tbLastT = nowT
					end
					local mp = HumanoidRootPart.Position
					local predX = math.clamp(bp.X + tbVelX * 0.65, 398, 558)
					local predZ = math.clamp(bp.Z + tbVelZ * 0.65, - 64, - 32)
					local dxNow, dzNow = mp.X - bp.X, mp.Z - bp.Z
					local distNow = math.sqrt(dxNow * dxNow + dzNow * dzNow)
					local dxPred, dzPred = mp.X - predX, mp.Z - predZ
					local distPred = math.sqrt(dxPred * dxPred + dzPred * dzPred)
					if distNow < 48 or distPred < 44 then
						local safeZ =(bp.Z > - 48) and - 59 or - 37
						local trappedLeft =(mp.X <= 425 and bp.X > mp.X)
						local trappedRight =(mp.X >= 531 and bp.X < mp.X)
						local tx, tz
						if trappedLeft or trappedRight then
							if math.abs(mp.Z - bp.Z) < 13 and math.abs(mp.Z - safeZ) > 4.5 then
								tx, tz = mp.X, safeZ
							else
								tx, tz = trappedLeft and 553 or 403, safeZ
							end
						else
							tx, tz =(mp.X >= bp.X) and 553 or 403, safeZ
						end
						local dtx, dtz = tx - mp.X, tz - mp.Z
						local tm = math.sqrt(dtx * dtx + dtz * dtz)
						if tm > 0.3 then
							local mv = Vector3.new(dtx / tm, 0, dtz / tm)
							Humanoid:Move(mv, false)
						end
					elseif not _G.AtlasSmartDodgeActive then
						Humanoid:Move(Vector3.zero, false)
					end
				end
				if p310.cancelled then
					return true
				end
				table.clear(p310)
				local now2 = os.clock()
				t1.task1.priority = 0
				local t131 = {
					origin = Vector3.new(709, 6, - 42),
					loot = true,
					loot2 = true,
					ignoreprio = true,
					ignoreflower = true,
					ignorefield = true,
					ignoremask = true,
					ignoremats = true,
					ignoreconvert = true,
					ignorestatus = true
				}
				while true do
					if not (os.clock()- now2 < 10) then
						return true
					end
					if not RunService.Heartbeat:Wait() then
						return true
					end
					if Humanoid.Health == 0 then
						p310.cancelled = nil
						continue
					end
					if p310.cancelled then
						break
					end
					v143("tunnelbear", t131)
				end
				return true
			end
			do
				t3.tunnelbear = function()
					u1889 = nil
					t1:Cancel("tunnelbear", t12.combat.tunnelbear, t1.task1, "cancelled", true)
				end
				t1:Add("tunnelbear", function(p311)
					if u1889 and os.clock() < u1889 then
						return
					end
					if u108 < 15 then
						u1889 = os.clock() + 300
						return
					end
					u1889 = nil
					local v1902 = u60(ClientStatCache.Get)
					local v1903 = u60(ClientMonsterTools.GetMonsterCooldownReduction)
					local RespawnCooldown = t11.MonsterTypes[u60(ClientMonsterTools.GetSpawner, "TunnelBear").MonsterType.Value].Stats.RespawnCooldown
					local TunnelBear = v1902.MonsterTimes.TunnelBear
					local v1906
					if TunnelBear then
						local v1907 = v1903 and RespawnCooldown *(1 - v1903) or RespawnCooldown
						local v1908 = os.time()- TunnelBear
						if v1908 < v1907 then
							v1906 = v1907 - v1908
						end
					end
					if v1906 then
						u1889 = os.clock() + v1906
						return
					end
					if t12.combat.babylove then
						local babyLove = u60(BuffTile.GetBuffInfo, "Baby Love")
						if not babyLove or os.time()- babyLove > 20 then
							if not t12.combat.babylovefarm then
								u1889 = os.clock() + 1
								return
							end
							if"Pineapple Patch" ~= u65 then
								v123("Pineapple Patch")
							end
							t6.status(true, "Farming Baby Love in", "Pineapple Patch", "for Tunnel Bear")
							p311.combofield = true
							return "farm"
						end
					end
					if v1890(p311) then
						return true
					end
					u1889 = os.clock() + 300
				end, nil, "tunnelbear")
			end
			do
				local u1910
				local function v1911(p312)
					local vector32 = Vector3.new(182, 4, 150)
					t6.status(nil, "Killing King Beetle")
					if v142(p312, "King Beetle") or not v133(p312, vector32, "King Beetle") then
						return true
					end
					local v1913 = u144(p312, "kingbeetle")
					local combat = t12.combat
					local s6
					if not v1913 then
						if not p312.cancelled then
							u1910 = os.clock() + 30
						end
						return true
					end
					local vector33 = Vector3.new(132, 4, 160)
					local vector34 = Vector3.new(232, 4, 160)
					local vector35 = Vector3.new(132, 4, 220)
					local vector36 = Vector3.new(232, 4, 220)
					local vector37 = Vector3.new(122, 4, 180)
					local vector38 = Vector3.new(242, 4, 180)
					local vector39 = Vector3.new(182, 4, 240)
					local vector310 = Vector3.new(182, 4, 150)
					local exitTo
					while true do
						if p312.cancelled or not v1913.Parent then
							exitTo = 1
							break
						end
						if not RunService.Heartbeat:Wait() then
							exitTo = 1
							break
						end
						local kingBeetle = combat.stingers and combat.stingers2 and combat.stingers2["King Beetle"]
						if kingBeetle then
							u140({
								Skip = true,
								Stingers = kingBeetle
							})
						end
						if s6 == "down" then
							s6 = "right"
							if u134(nil, p312, vector33, 8) then
								exitTo = 8
								break
							end
							if u134(nil, p312, vector37, 8) then
								exitTo = 9
								break
							end
							wait(1)
							continue
						end
						if s6 == "right" then
							s6 = "up"
							if u134(nil, p312, vector35, 8) then
								exitTo = 6
								break
							end
							if u134(nil, p312, vector39, 8) then
								exitTo = 7
								break
							end
							wait(1)
							continue
						end
						if s6 == "up" then
							s6 = "left"
							if u134(nil, p312, vector36, 8) then
								exitTo = 4
								break
							end
							if u134(nil, p312, vector38, 8) then
								exitTo = 5
								break
							end
							wait(1)
							continue
						end
						if s6 == "left" then
							s6 = "down"
							if u134(nil, p312, vector34, 8) then
								exitTo = 2
								break
							end
							if u134(nil, p312, vector310, 8) then
								exitTo = 3
								break
							end
							wait(1)
							continue
						end
						s6 = "down"
						if not u134(nil, p312, vector310, 8) then
							wait(1)
							continue
						end
						break
					end
					if exitTo ~= 1 then
						if exitTo == 2 then
							return true
						end
						if exitTo == 3 then
							return true
						end
						if exitTo == 4 then
							return true
						end
						if exitTo == 5 then
							return true
						end
						if exitTo == 6 then
							return true
						end
						if exitTo == 7 then
							return true
						end
						if exitTo == 8 then
							return true
						end
						if exitTo == 9 then
							return true
						end
						return true
					end
					if p312.cancelled then
						return true
					end
					table.clear(p312)
					local now2 = os.clock()
					t1.task1.priority = 0
					local t132 = {
						origin = Vector3.new(178, 5, 188),
						range = 50,
						loot = true,
						loot2 = true,
						ignoreprio = true,
						ignoreflower = true,
						ignorefield = true,
						ignoremask = true,
						ignoremats = true,
						ignoreconvert = true,
						ignorestatus = true
					}
					while true do
						if not (os.clock()- now2 < 5) then
							return true
						end
						if not RunService.Heartbeat:Wait() then
							return true
						end
						if Humanoid.Health == 0 then
							p312.cancelled = nil
							continue
						end
						if p312.cancelled then
							break
						end
						v143("kingbeetle", t132)
					end
					return true
				end
				t3.kingbeetle = function()
					u1910 = nil
					t1:Cancel("kingbeetle", t12.combat.kingbeetle, t1.task1, "cancelled", true)
				end
				t1:Add("kingbeetle", function(p313)
					if u1910 then
						if os.clock() < u1910 then
							return
						end
					end
					u1910 = nil
					local v1929 = u60(ClientStatCache.Get)
					local v1930 = u60(ClientMonsterTools.GetMonsterCooldownReduction)
					local RespawnCooldown = t11.MonsterTypes[u60(ClientMonsterTools.GetSpawner, "King Beetle Cave").MonsterType.Value].Stats.RespawnCooldown
					local kingBeetleCave = v1929.MonsterTimes["King Beetle Cave"]
					local v1933
					if kingBeetleCave then
						local v1934 = v1930 and RespawnCooldown *(1 - v1930) or RespawnCooldown
						local v1935 = os.time()- kingBeetleCave
						if v1935 < v1934 then
							v1933 = v1934 - v1935
						end
					end
					if v1933 then
						u1910 = os.clock() + v1933
						return
					end
					if t12.combat.babylove then
						local babyLove = u60(BuffTile.GetBuffInfo, "Baby Love")
						if not babyLove or os.time()- babyLove > 20 then
							if not t12.combat.babylovefarm then
								u1910 = os.clock() + 1
								return
							end
							if"Blue Flower Field" ~= u65 then
								v123("Blue Flower Field")
							end
							t6.status(true, "Farming Baby Love in", "Blue Flower Field", "for King Beetle")
							p313.combofield = true
							return "farm"
						end
					end
					if v1911(p313) then
						return true
					end
					u1910 = os.clock() + 300
				end, nil, "kingbeetle")
			end
		end
		-- Shared auto-detecting buff duration tracker (detects Hive Combo x0.5 halved buff durations automatically)
		t18._buffObs = t18._buffObs or {}
		t18._buffEffDur = t18._buffEffDur or {}
		if t18._buffDurScale == nil then t18._buffDurScale = 1.0 end
		_G._AtlasObserveBuffDuration = function(name, baseDur, tStart, barFrac)
			if not name or not baseDur or baseDur <= 0 then return baseDur end
			local eff = t18._buffEffDur[name] or (baseDur * (t18._buffDurScale or 1.0))
			if type(barFrac) ~= "number" or barFrac <= 0.06 or barFrac >= 0.995 then
				return eff
			end
			local nowClk = os.clock()
			local st = t18._buffObs[name]
			if not st or st.tStart ~= tStart or barFrac > st.lastFrac + 0.05 then
				t18._buffObs[name] = {tStart = tStart, lastFrac = barFrac, lastClk = nowClk, samples = 0}
				return eff
			end
			local dFrac = st.lastFrac - barFrac
			local dTime = nowClk - st.lastClk
			if dFrac >= 0.045 and dTime >= 0.25 then
				local estDur = dTime / dFrac
				local clamped = math.clamp(estDur, baseDur * 0.35, baseDur * 1.35)
				st.lastFrac = barFrac
				st.lastClk = nowClk
				st.samples = (st.samples or 0) + 1
				st.ema = st.ema and (st.ema * 0.6 + clamped * 0.4) or clamped
				if st.samples >= 1 then
					if st.ema <= baseDur * 0.68 then
						t18.hiveComboActive = true
						t18._buffDurScale = 0.5
						t18._buffEffDur[name] = baseDur * 0.5
					elseif st.ema >= baseDur * 0.82 then
						t18.hiveComboActive = false
						t18._buffDurScale = 1.0
						t18._buffEffDur[name] = baseDur
					else
						t18._buffEffDur[name] = st.ema
					end
					return t18._buffEffDur[name]
				end
			end
			return eff
		end
		_G._AtlasGetBuffDur = function(name, baseDur)
			if not baseDur or baseDur <= 0 then return 10 end
			local eff = t18._buffEffDur and t18._buffEffDur[name]
			if eff and eff > 0 then return eff end
			return baseDur * ((t18 and t18._buffDurScale) or 1.0)
		end
		-- Zero-loss rare loot scanner: finds uncollected valuable tokens on workspace.Collectibles (e.g. after Windy/Werewolf/Puffshrooms)
		_G._AtlasScanRareLoot = function(originPos, maxRadius)
			local found = 0
			local colFolder = workspace:FindFirstChild("Collectibles")
			if not colFolder then return 0 end
			local rSq = (maxRadius or 130) ^ 2
			local oPos = originPos or (HumanoidRootPart and HumanoidRootPart.Position)
			for _, part in ipairs(colFolder:GetChildren()) do
				if part:IsA("BasePart") and part.Transparency < 0.55 and (not part.LocalTransparencyModifier or part.LocalTransparencyModifier < 0.55) and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) and not (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(part)) then
					local p = part.Position
					if not (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(p)) and (not oPos or ((p.X - oPos.X)^2 + (p.Z - oPos.Z)^2 <= rSq)) then
						local dec = part:FindFirstChild("FrontDecal") or part:FindFirstChildOfClass("Decal")
						local tex = dec and tostring(dec.Texture) or ""
						local iconId = string.match(tex, "%d+")
						if iconId and t19.rareMode and t19.rareMode(iconId, false) then
							if _G._AtlasShouldIgnoreLeafStickerP3 and _G._AtlasShouldIgnoreLeafStickerP3() and _G._AtlasIsLeafStickerPart and _G._AtlasIsLeafStickerPart(part, iconId, tex, part.Name) then
								continue
							end
							local dbgOk, dbgId = pcall(part.GetDebugId, part)
							local key = "scan_" .. tostring((dbgOk and dbgId) or (math.floor(p.X * 10) .. "_" .. math.floor(p.Z * 10) .. "_" .. iconId))
							if not t18.rare[key] then
								t18.rare[key] = {pos = p, icon = iconId, rainbow = false, inst = part, scannedAt = os.clock()}
								found += 1
							end
						end
					end
				end
			end
			if found > 0 then
				t1.tasks.rare = true
				if t1.task1 and t1.priority.rare and t1.priority.rare < t1.task1.priority then
					t1.context.cancelled = true
				end
			end
			return found
		end
		t1:Add("rare", function(p314)
			if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 then
				return
			end
			local root = HumanoidRootPart
			if t18.genStickerActiveUntil and os.clock() <= t18.genStickerActiveUntil and not t18.genStickerCollected and _G._AtlasScanGenStickerToken then
				pcall(_G._AtlasScanGenStickerToken)
			end
			if next(t18.rare) == nil and _G._AtlasScanRareLoot then
				_G._AtlasScanRareLoot(root.Position, 150)
			end
			local target, targetId, mode
			local best = math.huge
			for id, drop in t18.rare do
				if p314.cancelled then
					return true
				end
				if drop.inst and (not drop.inst.Parent or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[drop.inst]) or (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(drop.inst)) or drop.inst.Transparency >= 0.55 or (drop.inst.LocalTransparencyModifier and drop.inst.LocalTransparencyModifier >= 0.55)) then
					t18.rare[id] = nil
					continue
				end
				if drop.scannedAt and (os.clock() - drop.scannedAt) > (drop.genSticker and 65 or 18) then
					t18.rare[id] = nil
					continue
				end
				local current = drop.genSticker and "gensticker" or t19.rareMode(drop.icon, drop.rainbow)
				if not current then
					t18.rare[id] = nil
					continue
				end
				local delta = drop.pos - root.Position
				local distance = delta.X * delta.X + delta.Z * delta.Z
				if distance < best then
					best, target, targetId, mode = distance, drop, id, current
				end
			end
			if not target then
				if t18.genStickerActiveUntil and os.clock() <= t18.genStickerActiveUntil and not t18.genStickerCollected and _G._AtlasCollectGenSticker then
					_G._AtlasCollectGenSticker(p314)
					return true
				end
				t1.tasks.rare = nil
				return
			end
			local function active()
				if target.inst and (not target.inst.Parent or target.inst.Transparency >= 0.85) then
					return false
				end
				local curM = target.genSticker and "gensticker" or t19.rareMode(target.icon, target.rainbow)
				return not p314.cancelled and root == HumanoidRootPart and root.Parent
				and t18.rare[targetId] == target and curM == mode
			end
			-- Legit fast pickup (no CFrame teleport): direct MoveTo if close on same plane, pathfind if far
			local curPosR = root.Position
			local hDistR = Vector3.new(target.pos.X - curPosR.X, 0, target.pos.Z - curPosR.Z).Magnitude
			local vDiffR = math.abs(target.pos.Y - curPosR.Y)
			if hDistR > 24 or vDiffR > 8 then
				v132(p314, target.pos, "Rare Token")
			else
				local start = os.clock()
				local lastProgPos = curPosR
				local lastProgAt = start
				while active() and os.clock() - start < 3.0 do
					local rp = root.Position
					local remH = Vector3.new(target.pos.X - rp.X, 0, target.pos.Z - rp.Z).Magnitude
					if remH <= 2.2 then
						Humanoid:MoveTo(target.pos)
						if os.clock() - start > 0.35 then
							task.wait(0.02)
						end
					else
						Humanoid:MoveTo(target.pos)
					end
					if (rp - lastProgPos).Magnitude > 0.8 then
						lastProgPos = rp
						lastProgAt = os.clock()
					elseif os.clock() - lastProgAt >= 0.35 and Humanoid then
						Humanoid.Jump = true
						lastProgAt = os.clock()
					end
					RunService.Heartbeat:Wait()
				end
			end
			if target.inst and (not target.inst.Parent or target.inst.Transparency >= 0.85) then
				if target.genSticker then
					t18.genStickerCollected = true
					t18.genStickerActiveUntil = nil
					t18.genStickerTargetPos = nil
				end
				t18.rare[targetId] = nil
			end
			return true
		end, nil, "rare")
		local t133 = {
			["Field Booster"] = {
				["Sunflower Field"] = true,
				["Dandelion Field"] = true,
				["Spider Field"] = true,
				["Clover Field"] = true,
				["Pineapple Patch"] = true,
				["Pumpkin Patch"] = true,
				["Cactus Field"] = true
			},
			["Blue Field Booster"] = {
				["Blue Flower Field"] = true,
				["Bamboo Field"] = true,
				["Pine Tree Forest"] = true,
				["Stump Field"] = true
			},
			["Red Field Booster"] = {
				["Mushroom Field"] = true,
				["Strawberry Field"] = true,
				["Rose Field"] = true,
				["Pepper Patch"] = true
			}
		}
		local u1947
		local function v1948(p315, p316)
			local now2 = os.clock()
			while true do
				if p315 and p315.cancelled or not (os.clock()- now2 < 5) then
					return
				end
				if not RunService.Heartbeat:Wait() then
					return
				end
				for k in t13 do
					local v1951 = p316[k]
					local v1952, v1953 = u60(BuffTile.GetBuffInfo, k .. " Boost")
					if v1953 and (not v1951 or v1951.start < v1952) then
						return true
					end
				end
			end
		end
		do
			local function v1954(p317, p318)
				local v1955 = p317.Eggs[string.gsub(p318, " ", "")]
				return v1955 and v1955 > 0
			end
			local function v1956(p319, p320, p321)
				local v1957 = p319[p320]
				return not v1957 or os.time()- v1957 > p321
			end
			local function v1958(p322, p323)
				if t12.rbc.enabled and u115() then
					u1947 = os.clock() + 1
					return
				end
				local t134 = {}
				local t135 = {}
				local boosters = t12.boosters
				for k in t13 do
					local v1963, v1964 = u60(BuffTile.GetBuffInfo, k .. " Boost")
					if v1963 then
						t135[k] = {
							combo = v1964,
							start = v1963
						}
						if not boosters.fieldsbl or not boosters.fieldsbl[k] then
							table.insert(t134, {
								field = k,
								combo = v1964,
								start = v1963
							})
						end
					end
				end
				table.sort(t134, u114)
				local v1965 = t134[1]
				local wanted = boosters.wanted
				if v1965 then
					wanted -= v1965.combo
				end
				local loadedDice = boosters.allowed["Loaded Dice"]
				local smoothDice = boosters.allowed["Smooth Dice"]
				local fieldDice = boosters.allowed["Field Dice"]
				local Glitter = boosters.allowed.Glitter
				if wanted > 0 and (not v1965 or wanted < boosters.wanted) then
					local t136 = {}
					local v1972
					for _, v in ipairs({
							"Field Booster",
							"Blue Field Booster",
							"Red Field Booster"
						}) do
						if boosters.allowed[v] and (v ~= "Field Booster" or u108 >= 25) and (v ~= "Red Field Booster" or u108 >= 15) then
							local v1975
							local v1976, v1977, v1978 = pairs(t133[v])
							local v1979 = geniter(v1976, v1977, v1978)
							while true do
								local v1980 = table.pack(v1979())
								if not v1980[1] then
									break
								end
								local v1981 = v1980[2]
								if v1965 and v1965.field == v1981 or not (v1965 or not not boosters.fieldsbl and boosters.fieldsbl[v1981]) then
									v1975 = true
									break
								end
							end
							if v1975 then
								local v1982 = workspace.Toys[v]
								local v1983, v1984 = u60(ButtonText, LocalPlayer, v1982)
								if v1983 and v1984 ~= "Red" then
									t136[v] = v1982.Platform.Position
									v1972 = true
								end
							end
						end
					end
					if v1972 and p323 then
						u1947 = os.clock() + 30
						t1.tasks.boostersmaintain = true
						t1:Cancel("boostersmaintain", true, t1.task1, "cancelled")
						return
					end
					if v1972 then
						local v1985
						local v1986
						for k, v in t136 do
							if false then
							else
								local v1990 = u130(p322, HumanoidRootPart.Position, v, t12.vars.cannon)
								if v1990 then
									local n49 = 0
									local v1992, v1993, v1994 = ipairs(v1990)
									for k2, v2 in v1992, v1993, v1994 do
										n49 +=(v2.Position -(k2 == 1 and HumanoidRootPart.Position or v1990[k2 - 1].Position)).magnitude
									end
									if not v1986 or n49 < v1986 then
										v1985 = k
										v1986 = n49
									end
								end
							end
						end
						if v1985 then
							if u112(p322, {
									Name = v1985,
									Position = workspace.Toys[v1985].Platform.Position
								}) then
								return true
							end
							v1948(p322, t135)
							return true
						end
					end
				end
				if loadedDice or smoothDice or fieldDice or Glitter then
					local v1997 = u60(ClientStatCache.Get)
					local PlayerActiveTimes = v1997.PlayerActiveTimes
					local ToyTimes = v1997.ToyTimes
					local field = v1965 and v1965.field or t12.autofarm.field1
					local s7
					local v2002
					local v2003
					if v1965 then
						for _, v in ipairs({
								"Field Booster",
								"Blue Field Booster",
								"Red Field Booster",
								"Loaded Dice",
								"Smooth Dice",
								"Field Dice",
								"Glitter"
							}) do
							local v2006 = string.find(v, "Booster", 1, true) and ToyTimes[v] or PlayerActiveTimes[v]
							if v2006 then
								if math.abs(v1965.start - v2006) <(string.find(v, "Booster", 1, true) and 4 or 1) and (not v2003 or v2003 < v2006) then
									v2003 = v2006
									v2002 = v
								end
							end
						end
					end
					if wanted == 0 and v1965 and (fieldDice or Glitter) then
						local Scale = u60(BuffTile.GetBuffTile, v1965.field .. " Boost").Obj.BG.Bar.Size.Y.Scale
						if Glitter and (v2002 == "Field Dice" or v2002 == "Smooth Dice" or v2002 == "Loaded Dice") and v1956(PlayerActiveTimes, "Glitter", 905) and v1954(v1997, "Glitter") then
							if not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5 then
								s7 = "Glitter"
							end
						elseif fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") then
							if not loadedDice and not smoothDice and Scale < 0.3 and boosters.dicetime < Scale * 15 * 60 or (smoothDice or loadedDice) and Scale * 15 < 2 and Scale * 15 > 0.5 then
								if v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or os.time()- PlayerActiveTimes["Field Dice"] > 720 then
									s7 = "Field Dice"
								elseif Glitter and v1956(PlayerActiveTimes, "Glitter", 905) and v1954(v1997, "Glitter") and (not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5) then
									s7 = "Glitter"
								elseif fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5) and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or os.time()- PlayerActiveTimes["Field Dice"] > 720) then
									s7 = "Field Dice"
								end
							elseif Glitter and v1956(PlayerActiveTimes, "Glitter", 905) and v1954(v1997, "Glitter") and (not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5) then
								s7 = "Glitter"
							elseif fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5) and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or os.time()- PlayerActiveTimes["Field Dice"] > 720) then
								s7 = "Field Dice"
							end
						elseif Glitter and v1956(PlayerActiveTimes, "Glitter", 905) and v1954(v1997, "Glitter") and (not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5) then
							s7 = "Glitter"
						elseif fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (not loadedDice and not smoothDice and Scale * 15 * 60 < boosters.dicetime or (smoothDice or loadedDice) and Scale * 15 < 0.5) and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or os.time()- PlayerActiveTimes["Field Dice"] > 720) then
							s7 = "Field Dice"
						end
					elseif wanted > 0 and (not boosters.required or wanted < boosters.wanted) then
						if loadedDice and not smoothDice and not fieldDice and not Glitter and boosters.wanted <= 3 and v1956(PlayerActiveTimes, "Loaded Dice", 2) and v1954(v1997, "Loaded Dice") then
							s7 = "Loaded Dice"
						elseif not loadedDice and smoothDice and not fieldDice and not Glitter and boosters.wanted <= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") then
							s7 = "Smooth Dice"
						else
							local ok3
							if loadedDice or smoothDice or not fieldDice or Glitter or not v1956(PlayerActiveTimes, "Field Dice", 1) or not v1954(v1997, "Field Dice") then
								if not loadedDice and not smoothDice and not fieldDice and Glitter and v1956(PlayerActiveTimes, "Glitter", 905) and v1954(v1997, "Glitter") then
									s7 = "Glitter"
								elseif loadedDice and wanted >= 3 and v1956(PlayerActiveTimes, "Loaded Dice", 2) and v1954(v1997, "Loaded Dice") then
									if v2002 == "Field Dice" or v2002 == "Smooth Dice" or v2002 == "Loaded Dice" then
										local ok4 = not (not not v1956(PlayerActiveTimes, "Field Dice", 720) and not not v1956(PlayerActiveTimes, "Smooth Dice", 780))
										if ok4 then
											if smoothDice and wanted >= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
												s7 = "Smooth Dice"
											else
												ok3 = not (not not Glitter and not not v1956(PlayerActiveTimes, "Glitter", 905) and not not v1954(v1997, "Glitter"))
												if ok3 then
													if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
														s7 = "Field Dice"
													end
												else
													ok3 = not (not not v1956(PlayerActiveTimes, "Field Dice", 1) and not not v1956(PlayerActiveTimes, "Smooth Dice", 120) and not not v1956(PlayerActiveTimes, "Loaded Dice", 120))
													if ok3 then
														if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
															s7 = "Field Dice"
														end
													else
														s7 = "Glitter"
													end
												end
											end
										else
											ok4 = not v1956(PlayerActiveTimes, "Loaded Dice", 780)
											if ok4 then
												if smoothDice and wanted >= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
													s7 = "Smooth Dice"
												else
													ok3 = not (not not Glitter and not not v1956(PlayerActiveTimes, "Glitter", 905) and not not v1954(v1997, "Glitter"))
													if ok3 then
														if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
															s7 = "Field Dice"
														end
													else
														ok3 = not (not not v1956(PlayerActiveTimes, "Field Dice", 1) and not not v1956(PlayerActiveTimes, "Smooth Dice", 120) and not not v1956(PlayerActiveTimes, "Loaded Dice", 120))
														if ok3 then
															if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
																s7 = "Field Dice"
															end
														else
															s7 = "Glitter"
														end
													end
												end
											else
												s7 = "Loaded Dice"
											end
										end
									else
										s7 = "Loaded Dice"
									end
								elseif smoothDice and wanted >= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
									s7 = "Smooth Dice"
								else
									ok3 = not (not not Glitter and not not v1956(PlayerActiveTimes, "Glitter", 905) and not not v1954(v1997, "Glitter"))
									if ok3 then
										if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
											s7 = "Field Dice"
										end
									else
										ok3 = not (not not v1956(PlayerActiveTimes, "Field Dice", 1) and not not v1956(PlayerActiveTimes, "Smooth Dice", 120) and not not v1956(PlayerActiveTimes, "Loaded Dice", 120))
										if ok3 then
											if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
												s7 = "Field Dice"
											end
										else
											s7 = "Glitter"
										end
									end
								end
							elseif boosters.wanted == 1 then
								s7 = "Field Dice"
							elseif v1965 and u60(BuffTile.GetBuffTile, v1965.field .. " Boost").Obj.BG.Bar.Size.Y.Scale < 0.3 then
								s7 = "Field Dice"
							elseif not loadedDice and not smoothDice and not fieldDice and Glitter and v1956(PlayerActiveTimes, "Glitter", 905) and v1954(v1997, "Glitter") then
								s7 = "Glitter"
							elseif loadedDice and wanted >= 3 and v1956(PlayerActiveTimes, "Loaded Dice", 2) and v1954(v1997, "Loaded Dice") then
								if v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" then
									s7 = "Loaded Dice"
								elseif not v1956(PlayerActiveTimes, "Field Dice", 720) or not v1956(PlayerActiveTimes, "Smooth Dice", 780) then
									if smoothDice and wanted >= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
										s7 = "Smooth Dice"
									else
										ok3 = not (not not Glitter and not not v1956(PlayerActiveTimes, "Glitter", 905) and not not v1954(v1997, "Glitter"))
										if ok3 then
											if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
												s7 = "Field Dice"
											end
										else
											ok3 = not (not not v1956(PlayerActiveTimes, "Field Dice", 1) and not not v1956(PlayerActiveTimes, "Smooth Dice", 120) and not not v1956(PlayerActiveTimes, "Loaded Dice", 120))
											if ok3 then
												if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
													s7 = "Field Dice"
												end
											else
												s7 = "Glitter"
											end
										end
									end
								elseif v1956(PlayerActiveTimes, "Loaded Dice", 780) then
									s7 = "Loaded Dice"
								elseif smoothDice and wanted >= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
									s7 = "Smooth Dice"
								else
									ok3 = not (not not Glitter and not not v1956(PlayerActiveTimes, "Glitter", 905) and not not v1954(v1997, "Glitter"))
									if ok3 then
										if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
											s7 = "Field Dice"
										end
									else
										ok3 = not (not not v1956(PlayerActiveTimes, "Field Dice", 1) and not not v1956(PlayerActiveTimes, "Smooth Dice", 120) and not not v1956(PlayerActiveTimes, "Loaded Dice", 120))
										if ok3 then
											if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
												s7 = "Field Dice"
											end
										else
											s7 = "Glitter"
										end
									end
								end
							elseif smoothDice and wanted >= 2 and v1956(PlayerActiveTimes, "Smooth Dice", 2) and v1954(v1997, "Smooth Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
								s7 = "Smooth Dice"
							elseif not Glitter or not v1956(PlayerActiveTimes, "Glitter", 905) or not v1954(v1997, "Glitter") then
								if fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
									s7 = "Field Dice"
								end
							elseif v1956(PlayerActiveTimes, "Field Dice", 1) and v1956(PlayerActiveTimes, "Smooth Dice", 120) and v1956(PlayerActiveTimes, "Loaded Dice", 120) then
								s7 = "Glitter"
							elseif fieldDice and v1956(PlayerActiveTimes, "Field Dice", 1) and v1954(v1997, "Field Dice") and (v2002 ~= "Field Dice" and v2002 ~= "Smooth Dice" and v2002 ~= "Loaded Dice" or v1956(PlayerActiveTimes, "Field Dice", 720) and v1956(PlayerActiveTimes, "Smooth Dice", 780) and v1956(PlayerActiveTimes, "Loaded Dice", 780)) then
								s7 = "Field Dice"
							end
						end
					end
					if s7 and p323 and (s7 == "Glitter" or s7 == "Loaded Dice") then
						u1947 = os.clock() + 30
						t1.tasks.boostersmaintain = true
						t1:Cancel("boostersmaintain", true, t1.task1, "cancelled")
					elseif s7 and (p323 and (s7 == "Field Dice" or s7 == "Smooth Dice") or not p323 and (s7 == "Glitter" or s7 == "Loaded Dice")) then
						if s7 == "Glitter" or s7 == "Loaded Dice" then
							t6.status(nil, "Using", s7, "for", field, "boost")
							v123(field)
							if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p322) then
								return true
							end
							if v67(HumanoidRootPart.Position) ~= field and (not v132(p322, Position, field) or v67(HumanoidRootPart.Position) ~= field) then
								return true
							end
						else
							t6.status(nil, "Using", s7)
						end
						Events.PlayerActivesCommand:FireServer({
							Name = s7
						})
						PlayerActiveTimes[s7] = os.time()
						v1948(p322, t135)
						return true
					end
				end
				u1947 = os.clock() + 1
			end
			do
				t3.boosters = function()
					u1947 = nil
					local enabled = t12.boosters.enabled
					t1:Cancel("boostersmaintain", enabled, t1.task1, "cancelled", true)
					t1:Cancel("boostedfield", enabled, t1.task1, "cancelled", true)
					if enabled and not t9:Get("boosters") then
						t9:Add("boosters", function()
							local autofarm = t12.autofarm
							local boosters = t12.boosters
							local toys = t12.toys
							while RunService.Heartbeat:Wait() do
								if (not u1947 or u1947 < os.clock()) and autofarm.enabled and u27 and toys.enabled and boosters.enabled and boosters.allowed and t1.task1 then
									if not (t1.priority and t1.priority.boostersmaintain and t1.task1.priority and t1.priority.boostersmaintain < t1.task1.priority) then
										continue
									end
									v1958(nil, true)
								end
							end
						end)
					elseif not enabled then
						t9:Cancel("boosters")
					end
				end
				t1:Add("boostersmaintain", function(p324)
					if not t12.toys.enabled or not t12.boosters.allowed then
						t1.tasks.boostersmaintain = nil
						return
					end
					if v1958(p324) then
						return true
					end
					t1.tasks.boostersmaintain = nil
					u1947 = nil
				end, nil, "boostersmaintain")
			end
			do
				local u2014
				local function v2015(p325, p326)
					if not p326:FindFirstChild("HumanoidRootPart") then
						return true
					end
					local Emote = p326:FindFirstChild("Emote")
					if not Emote then
						return true
					end
					local combat = t12.combat
					local _mTime = tonumber(combat and combat.mondotime) or 0
					if _mTime < 15 then
						local GuiAttachment = p326.Head:FindFirstChild("GuiAttachment")
						if not GuiAttachment then
							return true
						end
						local MonsterGui = GuiAttachment:FindFirstChild("MonsterGui")
						if not MonsterGui then
							return true
						end
						local Scale
						for _, child in ipairs(MonsterGui:GetChildren()) do
							if child.Name == "BarRow" then
								local Bar = child:FindFirstChild("Bar")
								local NumberLabel = Bar and Bar:FindFirstChild("NumberLabel")
								if Bar and NumberLabel and string.find(NumberLabel.Text, "Time", 1, true) then
									Scale = Bar.FillBar.Size.X.Scale
									break
								end
							end
						end
						if not Scale then
							return true
						end
						if _mTime < Scale * 15 then
							u2014 = os.clock() + Scale * 15 - _mTime
							return
						end
					end
					v123("Mountain Top Field", true)
					t6.status(nil, "Killing Mondo Chick")
					if v142(p325, "Mondo Chick") then
						return true
					end
					local t137 = {
						ignoremask = true,
						ignoremats = true,
						ignoreconvert = true,
						ignoresprinklers = true,
						ignoreavoidmobs = true,
						ignorestatus = true
					}
					while p326.Parent do
						if not RunService.Heartbeat:Wait() then
							break
						end
						if p325.cancelled then
							return true
						end
						t137.nowait = Emote.Value == "Hide"
						v143("mondo", t137)
					end
					if p325.cancelled then
						return true
					end
					if combat.lootmondo then
						local now2 = os.clock()
						local t138 = {
							loot = true,
							loot2 = true,
							ignoreflower = true,
							ignoremask = true,
							ignoremats = true,
							ignoreconvert = true,
							ignorestatus = true
						}
						while not p325.cancelled and os.clock()- now2 < 60 do
							if RunService.Heartbeat:Wait() then
								v143("mondo", t138)
								continue
							end
							break
						end
					end
					return true
				end
				t3.mondo = function()
					u2014 = nil
					t1:Cancel("mondo", t12.combat.mondo, t1.task1, "cancelled", true)
				end
				t1:Add("mondo", function(p327)
					if u2014 and os.clock() < u2014 then
						return
					end
					if (u108 or 0) < 25 then
						u2014 = os.clock() + 300
						return
					end
					u2014 = nil
					local mondo = t18.mondo
					if not mondo then
						local mondopreptime = t12.combat.mondoprep and t12.combat.mondopreptime or 0
						local Text = workspace.Clock.SurfaceGui.TextLabel.Text
						local v2031, v2032 = string.match(Text, "(%d+):(%d+)")
						local n50 = 0
						if not (v2031 or v2032) then
							v2032 = string.match(Text, "%d+")
						end
						if v2031 then
							n50 = (tonumber(v2031) or 0) * 60 + (tonumber(v2032) or 0)
						elseif v2032 then
							n50 = tonumber(v2032)
						end
						if n50 == 0 then
							u2014 = os.clock() + 0.5
							return
						end
						if mondopreptime < n50 then
							u2014 = os.clock() + n50 - mondopreptime
							return
						end
						if t12.combat.mondoprep then
							v123("Mountain Top Field", true)
							t6.status(nil, "Preparing to kill Mondo Chick")
							if v142(p327, "Mondo Chick") then
								return true
							end
							local now2 = os.clock()
							local exitTo
							while true do
								if t18.mondo or not (os.clock()- now2 < 60) then
									exitTo = 1
									break
								end
								if RunService.Heartbeat:Wait() then
									if not p327.cancelled then
										v143("mondo")
										continue
									end
								else
									exitTo = 1
									break
								end
								break
							end
							if exitTo ~= 1 then
								return true
							end
							if not t18.mondo then
								return
							end
							mondo = t18.mondo
						end
					end
					if u60(BuffTile.GetBuffInfo, "Mondo Chick Blessing") then
						u2014 = os.clock() + 300
					elseif v2015(p327, mondo) then
						return true
					end
				end, nil, "mondo")
			end
		end
		local function v2036(p328, p329)
			local WaitingThorn = workspace.Particles.WTs:FindFirstChild("WaitingThorn")
			local v2038 = p329[1]
			local v2039 = p329[2]
			local status = t6.status
			local v2041
			local s8 = "Killing Lvl"
			local lvl = v2039.lvl
			local v2044 = v2039.gifted and " Gifted"
			status(v2041, s8, lvl ..(v2044 or ""), "Vicious Bee in", v2039.field)
			v123(v2039.field)
			local t139 = {
				ignoremask = true,
				ignoremats = true,
				ignoreconvert = true,
				ignoresprinklers = true,
				ignoreavoidmobs = true,
				ignorestatus = true
			}
			while not p328.cancelled and v2038.Parent do
				if not RunService.Heartbeat:Wait() then
					break
				end
				if WaitingThorn and WaitingThorn.Parent then
					t139.loot = true
					t139.origin = WaitingThorn.Position + Vector3.new(0, 0, 5)
					t139.range = 6
				else
					t139.loot = nil
					t139.origin = v2039.root.Position
					t139.range = 30
				end
				v143("vicious", t139)
			end
			return true
		end
		t1:Add("vicious", function(p330)
			local v2046 = true
			local viciousold = t18.viciousold
			if viciousold and not viciousold[1].Parent then
				t18.viciousold = nil
			elseif viciousold then
				return v2036(p330, viciousold)
			end
			if t12.combat.viciousdaily then
				local v2048 = u60(ClientStatCache.Get, nil, {
					"SystemTimes",
					"DailyVStingers"
				})
				local v2049 = v2048 and os.time()- v2048
				v2046 = not v2049 or v2049 > 86400
			end
			if not (v2046 or t12.combat.viciousgifted) then
				t1.tasks.vicious = nil
				return
			end
			local t140 = {t18.viciousgifted}
			local viciousold2
			local v2052
			if v2046 and not t12.combat.viciousgifted then
				table.insert(t140, t18.vicious)
			end
			for _, v in ipairs(t140) do
				for k, v2 in v do
					if p330.cancelled then
						return true
					end
					if t12.combat.viciousmin <= v2.lvl and v2.lvl <= t12.combat.viciousmax then
						local Position2 = v2.root.Position
						local v2058 = Position2.X - HumanoidRootPart.Position.X
						local v2059 = Position2.Z - HumanoidRootPart.Position.Z
						local v2060 = v2058 * v2058 + v2059 * v2059
						if not viciousold2 or v2060 < v2052 then
							viciousold2 = {
								k,
								v2
							}
							v2052 = v2060
						end
					end
				end
			end
			if viciousold2 then
				t18.viciousold = viciousold2
				return v2036(p330, viciousold2)
			end
			t1.tasks.vicious = nil
		end, nil, "vicious")
		do
			local u_cmd_cd
			local function findOwnCommando()
				for k in t18.commando do
					if k.Parent then
						local target = k:FindFirstChild("Target")
						local hrp = k:FindFirstChild("HumanoidRootPart")
						if hrp and target and target.Value and target.Value.Name == LocalPlayer.Name then
							return k, hrp
						end
					end
				end
			end
			t3.commando = function()
				u_cmd_cd = nil
				t1:Cancel("commando", t12.combat.killcommando or t12.combat.commandohelp, t1.task1, "cancelled", true)
			end
			t1:Add("commando", function(ctx)
				if u_cmd_cd and os.clock() < u_cmd_cd then
					return
				end
				local combat = t12.combat
				local shouldKill = combat.killcommando and v137("Commando Chick")
				if _G.AtlasRememberEventField then
					_G.AtlasRememberEventField("Commando Chick")
				end
				local helpChick
				if not shouldKill and combat.commandohelp then
					for k in t18.commando do
						if k.Parent then
							local hrp = k:FindFirstChild("HumanoidRootPart")
							if hrp then
								helpChick = k
								break
							end
						end
					end
				end
				if not shouldKill and not helpChick then
					return
				end
				if v142(ctx, "Commando Chick") then
					return true
				end
				if helpChick then
					t6.status(nil, "Helping Commando Chick")
					if not v133(ctx, Vector3.new(470, 49, 165), "Commando Chick") then
						return true
					end
					while not ctx.cancelled and helpChick.Parent and Humanoid.Health > 0 do
						RunService.Heartbeat:Wait()
					end
					if Humanoid.Health == 0 then
						u_cmd_cd = os.clock() + 600
					end
					return true
				end
				t6.status(nil, "Killing Commando Chick")
				u65 = nil
				local basePos = Vector3.new(530, 48, 160)
				local cmdOpts = {
					loot = true,
					ignoreprio = true,
					ignorefield = true,
					ignoreconvert = true,
					ignoresprinklers = true,
					ignoreavoidmobs = true,
					ignorestatus = true,
					ignoremask = true,
					ignoremats = true
				}
				local chick, chickRoot
				if not v133(ctx, basePos, "Commando Chick") then
					return true
				end
				local waitStart = os.clock()
				while not chick and not ctx.cancelled and os.clock()- waitStart < 3 do
					chick, chickRoot = findOwnCommando()
					RunService.Heartbeat:Wait()
				end
				if not chick or not chickRoot then
					u_cmd_cd = os.clock() + 600
					return
				end
				while not ctx.cancelled and chick.Parent and Humanoid.Health > 0 do
					if not RunService.Heartbeat:Wait() then
						break
					end
					if combat.commandoshell then
						local emote = chick:FindFirstChild("Emote")
						if emote and emote.Value == "Hide" then
							v133(ctx, Vector3.new(465, 60, 160), "Commando Shell")
							local hideStart = os.clock()
							while not ctx.cancelled and chick.Parent and os.clock()- hideStart < 4 do
								RunService.Heartbeat:Wait()
							end
							if not v133(ctx, basePos, "Commando Chick") then
								break
							end
							chick, chickRoot = nil, nil
							local reStart = os.clock()
							while not chick and not ctx.cancelled and os.clock()- reStart < 4 do
								chick, chickRoot = findOwnCommando()
								RunService.Heartbeat:Wait()
							end
							if not chick or not chickRoot then
								break
							end
						end
					end
					local avoidList = {
						[chickRoot.Position] = 20
					}
					local useStingers = combat.stingers and combat.stingers2 and combat.stingers2["Commando Chick"]
					local useStarSaw = combat.starsaw and combat.starsaw2 and combat.starsaw2["Commando Chick"]
					if useStingers or useStarSaw then
						u140({
							Skip = true,
							Stingers = useStingers,
							StarSaw = useStarSaw
						})
					end
					cmdOpts.avoid = avoidList
					cmdOpts.origin = nil
					cmdOpts.range = nil
					v143("commando", cmdOpts)
				end
				if Humanoid.Health == 0 then
					u_cmd_cd = os.clock() + 600
				end
				if _G.AtlasReturnEventField then
					_G.AtlasReturnEventField("Commando Chick", "Encounter finished")
				end
				return true
			end, nil, "commando")
		end
