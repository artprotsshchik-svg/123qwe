-- [AtlasV2 Module] 03_tasks/03_stickbug_sb.luau
-- Domain: tasks | Orig Lines: 27170-28985 | Modular Stick Bug Challenge Engine (SB: Config/Store/Geo/Loot/Threats/Nav/Summon/Totems/FSM)
		do
			--==================================================================
			-- Modular Stick Bug Challenge Engine (Blackboard + Services + FSM)
			--==================================================================
			local SB = {}

			-- 1) Config Service: single clamped snapshot per tick
			SB.Config = {}
			function SB.Config.read()
				local cfg = (t12 and t12.stickbug) or {}
				local cb = (t12 and t12.combat) or {}
				local legacyLoot = (cfg.loot ~= false)
				local lootSb = (cfg.lootStickBug ~= nil) and (cfg.lootStickBug == true) or legacyLoot
				local lootNm = (cfg.lootNymph ~= nil) and (cfg.lootNymph == true) or legacyLoot
				local lootTt = (cfg.lootTotem ~= nil) and (cfg.lootTotem == true) or legacyLoot
				return {
					raw = cfg,
					combat = cb,
					enabled = (cfg.enabled == true),
					spawnFree = (cfg.spawn == true),
					spawnIntervalSec = math.max(1800, math.floor((tonumber(cfg.spawnInterval) or 2) * 3600)),
					spawnTickets = (cfg.spawnTickets == true),
					ticketSpawns = math.max(1, math.floor(tonumber(cfg.ticketSpawns) or 1)),
					maintain = (cfg.maintain == true),
					totem = (cfg.totem ~= false),
					smartTotemSkip = (cfg.smartTotemSkip ~= false),
					useWhirligig = (cfg.useWhirligig ~= false),
					picSprinkler = (cfg.picSprinkler ~= false),
					tokenPriority = (cfg.tokenPriority ~= false),
					oil = (cfg.oil == true),
					lootSb = lootSb,
					lootNm = lootNm,
					lootTt = lootTt,
					sbDist = math.clamp(tonumber(cfg.sbDist) or 18.5, 8, 40),
					nymphDist = math.clamp(tonumber(cfg.nymphDist) or 15.0, 6, 35),
					spinnerPad = math.clamp(tonumber(cfg.spinnerPad) or 5.5, 1, 18),
					trapDist = math.clamp(tonumber(cfg.trapDist) or tonumber(cb.trapradius) or 14.0, 6, 30),
					dodgeTrigger = math.clamp(tonumber(cfg.dodgeTrigger) or 5.2, 1, 15),
					nymphAirIgnore = math.clamp(tonumber(cfg.nymphAirIgnore) or 16, 6, 35),
					sbAggroMax = math.clamp(tonumber(cfg.sbAggroMax) or 42, 24, 75),
					predMult = math.clamp(tonumber(cfg.sbPredictMult) or 1.0, 0.5, 2.0),
				}
			end

			-- 2) Blackboard / Shared State (lives on t18._sbLoot for auto-cleanup)
			SB.Store = {
				freeCd = nil,
				ticketCd = nil,
				ticketRem = nil,
				lastWhirligigAt = 0,
				cachedField = nil,
				cachedFieldAt = 0,
			}
			function SB.Store.loot()
				if not t18 then return nil end
				if type(t18._sbLoot) ~= "table" then
					t18._sbLoot = {
						tokens = {},
						zones = {},
						recent = {},
						tokCount = 0,
						lastSbPos = nil,
						lastSbAt = 0,
						lastPicPos = nil,
						lastPicAt = 0,
						lastField = nil,
						activeUntil = 0,
						lastPruneAt = 0,
						sweepDirX = 0,
						sweepDirZ = 0,
						seq = 0,
					}
				end
				return t18._sbLoot
			end
			function SB.Store.syncTicketRem(forceReset)
				local target = SB.Config.read().ticketSpawns
				if forceReset or SB.Store.ticketRem == nil then
					SB.Store.ticketRem = target
				end
				return SB.Store.ticketRem
			end
			function SB.Store.prune(nowT)
				local st = SB.Store.loot()
				if not st or (nowT - (st.lastPruneAt or 0)) < 0.35 then return end
				st.lastPruneAt = nowT
				local zones = st.zones
				for i = #zones, 1, -1 do
					local z = zones[i]
					if not z or not z.exp or nowT > z.exp then
						table.remove(zones, i)
					end
				end
				local recent = st.recent
				for i = #recent, 1, -1 do
					local r = recent[i]
					if not r or not r.exp or nowT > r.exp then
						table.remove(recent, i)
					end
				end
				local toks, cnt = st.tokens, 0
				for id, rec in toks do
					if type(rec) ~= "table" or not rec.pos or not rec.exp or nowT > rec.exp then
						toks[id] = nil
					else
						cnt += 1
					end
				end
				if cnt > 220 then
					for id, rec in toks do
						if (rec.exp - nowT) < 5 or (rec.prio or 1) <= 1 then
							toks[id] = nil
							cnt -= 1
							if cnt <= 180 then break end
						end
					end
				end
				st.tokCount = cnt
			end
			function SB.Store.setDodgeOwner(active, nowT)
				if not t18 then return end
				t18._sbDodgeActive = (active == true)
				if active then t18._sbDodgeAt = nowT or os.clock() end
			end
			function SB.Store.setTicketConfirmWindow(sec)
				if not t18 then return end
				if sec and sec > 0 then
					t18._sbTicketConfirmUntil = os.clock() + sec
				else
					t18._sbTicketConfirmUntil = nil
				end
			end

			-- 3) Geometry & World Sensors
			SB.Geo = {}
			function SB.Geo.objPos(inst)
				if typeof(inst) ~= "Instance" or not inst.Parent then return nil end
				local ok, res = pcall(function()
					if inst:IsA("BasePart") then return inst.Position end
					if inst:IsA("Model") then
						if inst.PrimaryPart then return inst.PrimaryPart.Position end
						local p = inst:FindFirstChild("HumanoidRootPart")
							or inst:FindFirstChild("Platform")
							or inst:FindFirstChild("Head")
							or inst:FindFirstChild("Part")
							or inst:FindFirstChildWhichIsA("BasePart", true)
						return p and p.Position or inst:GetPivot().Position
					end
					if inst:IsA("Attachment") then return inst.WorldPosition end
					local p = inst:FindFirstChildWhichIsA("BasePart", true)
					return p and p.Position or nil
				end)
				return (ok and typeof(res) == "Vector3") and res or nil
			end
			function SB.Geo.fieldBounds(fieldName, inset)
				if not fieldName then return false, nil, 0, 0, nil end
				local fz = workspace:FindFirstChild("FlowerZones")
				local part = fz and fz:FindFirstChild(fieldName) or nil
				if not (part and part:IsA("BasePart")) then return false, nil, 0, 0, nil end
				local m = inset or 3
				local fp, fs = part.Position, part.Size
				return true, fp, math.max(fs.X * 0.5 - m, 1), math.max(fs.Z * 0.5 - m, 1), fp.Y
			end
			function SB.Geo.inField(pos, fieldName, margin)
				if not (pos and fieldName) then return false end
				local fz = workspace:FindFirstChild("FlowerZones")
				local part = fz and fz:FindFirstChild(fieldName) or nil
				if not (part and part:IsA("BasePart")) then return false end
				local m = margin or 5
				local fp, fs = part.Position, part.Size
				return math.abs(pos.X - fp.X) <= (fs.X * 0.5 + m)
					and math.abs(pos.Z - fp.Z) <= (fs.Z * 0.5 + m)
					and math.abs(pos.Y - fp.Y) <= 22
			end
			function SB.Geo.clampXZ(pos, hasBounds, fp, halfX, halfZ)
				if not hasBounds then return pos.X, pos.Z end
				return math.clamp(pos.X, fp.X - halfX, fp.X + halfX), math.clamp(pos.Z, fp.Z - halfZ, fp.Z + halfZ)
			end
			function SB.Geo.matchFieldText(txt)
				if type(txt) ~= "string" or txt == "" then return nil end
				local lower = string.lower(txt)
				local best, bestLen = nil, 0
				for fieldName in t13 do
					local fl = string.lower(fieldName)
					if string.find(lower, fl, 1, true) and #fl > bestLen then
						best, bestLen = fieldName, #fl
					end
				end
				if best then return best end
				for fieldName in t13 do
					local sn = string.lower(fieldName)
					sn = string.gsub(sn, "%s+field$", "")
					sn = string.gsub(sn, "%s+forest$", "")
					sn = string.gsub(sn, "%s+patch$", "")
					if #sn >= 4 and string.find(lower, sn, 1, true) and #sn > bestLen then
						best, bestLen = fieldName, #sn
					end
				end
				return best
			end
			function SB.Geo.getSbInfo()
				local pg = LocalPlayer:FindFirstChild("PlayerGui")
				local sg = pg and pg:FindFirstChild("ScreenGui")
				local ci = sg and sg:FindFirstChild("ChallengeInfo")
				return ci and ci:FindFirstChild("SBChallengeInfo") or nil
			end
			function SB.Geo.isInfoActive(sbInfo)
				if not (sbInfo and sbInfo.Parent and sbInfo.Visible) then return false end
				if sbInfo.Position.X.Scale < 0.9 then return true end
				local cam = workspace.CurrentCamera
				local vpX = cam and cam.ViewportSize.X or 1920
				return sbInfo.AbsoluteSize.X > 0 and sbInfo.AbsolutePosition.X < (vpX - 20)
			end
			function SB.Geo.findBoss()
				local function _hrp(m)
					return m:FindFirstChild("HumanoidRootPart") or (m:IsA("Model") and m.PrimaryPart) or m:FindFirstChildWhichIsA("BasePart")
				end
				if t18 and t18.stickbug then
					for k in t18.stickbug do
						if typeof(k) == "Instance" and k.Parent and string.find(k.Name, "Stick", 1, true) then
							local hrp = _hrp(k)
							if hrp then return k, hrp end
						elseif typeof(k) ~= "Instance" or not k.Parent then
							t18.stickbug[k] = nil
						end
					end
				end
				local monsters = workspace:FindFirstChild("Monsters")
				if monsters then
					for _, child in ipairs(monsters:GetChildren()) do
						if string.find(child.Name, "Stick Bug", 1, true) then
							local hrp = _hrp(child)
							if hrp then
								if t18 and t18.stickbug then t18.stickbug[child] = true end
								return child, hrp
							end
						end
					end
				end
				return nil, nil
			end
			function SB.Geo.findPicture()
				local bestInst, bestPos, bestField = nil, nil, nil
				local myPos = HumanoidRootPart and HumanoidRootPart.Position or nil
				local bestDist = math.huge
				local function _consider(inst)
					if typeof(inst) ~= "Instance" or not inst.Parent then return end
					local p = SB.Geo.objPos(inst)
					if not p or p.Y >= 300 then return end
					local d = myPos and (p - myPos).Magnitude or 0
					if d < bestDist then
						bestDist, bestInst, bestPos = d, inst, p
						local fn = v67 and v67(p) or nil
						bestField = (fn and t13[fn]) and fn or nil
					end
				end
				if t18 and t18.stickbugtext then
					for k in t18.stickbugtext do
						if typeof(k) == "Instance" and k.Parent then
							_consider(k)
						else
							t18.stickbugtext[k] = nil
						end
					end
				end
				local particles = workspace:FindFirstChild("Particles")
				if particles then
					for _, child in ipairs(particles:GetChildren()) do
						if child.Name == "PollenHealthBar" then
							if t18 and t18.stickbugtext then t18.stickbugtext[child] = true end
							_consider(child)
						end
					end
				end
				return bestInst, bestPos, bestField
			end
			function SB.Geo.scanTotems()
				local particles = workspace:FindFirstChild("Particles")
				if particles and t18 and t18.totems then
					for _, child in ipairs(particles:GetChildren()) do
						if child.Name == "StickBugTotem" then
							t18.totems[child] = true
						end
					end
				end
				return t18 and t18.totems and next(t18.totems) ~= nil
			end
			function SB.Geo.isTotemTaken(fieldName, tPos)
				local playersSvc = game:GetService("Players")
				if not playersSvc then return false end
				local myPos = HumanoidRootPart and HumanoidRootPart.Position
				for _, plr in ipairs(playersSvc:GetPlayers()) do
					if plr ~= LocalPlayer and plr.Character then
						local pHrp = plr.Character:FindFirstChild("HumanoidRootPart")
						local pHum = plr.Character:FindFirstChildOfClass("Humanoid")
						if pHrp and pHum and pHum.Health > 0 then
							local op = pHrp.Position
							if fieldName and SB.Geo.inField(op, fieldName, 10) then
								return true, plr.Name
							end
							if tPos then
								local toT = Vector3.new(tPos.X - op.X, 0, tPos.Z - op.Z)
								local d = toT.Magnitude
								if d > 0.5 and d <= 75 and math.abs(op.Y - tPos.Y) <= 28 then
									local vel = pHrp.AssemblyLinearVelocity
									local hVel = Vector3.new(vel.X, 0, vel.Z)
									if hVel.Magnitude > 5 and hVel.Unit:Dot(toT.Unit) > 0.58 then
										local myD = myPos and (tPos - myPos).Magnitude or math.huge
										if d < myD + 10 then return true, plr.Name end
									end
								end
							end
						end
					end
				end
				return false, nil
			end
			function SB.Geo.targetField(sbInfo, sbRoot)
				if sbInfo and sbInfo.Parent then
					local tv = sbInfo:FindFirstChild("TargetValue")
					if tv then
						local raw = (tv:IsA("TextLabel") or tv:IsA("TextButton") or tv:IsA("TextBox")) and tv.Text
							or (tv:IsA("StringValue") and tv.Value or nil)
						local m = SB.Geo.matchFieldText(raw)
						if m then
							SB.Store.cachedField, SB.Store.cachedFieldAt = m, os.clock()
							return m
						end
					end
					local nowF = os.clock()
					if SB.Store.cachedField and (nowF - SB.Store.cachedFieldAt) < 1.5 then
						return SB.Store.cachedField
					end
					SB.Store.cachedFieldAt = nowF
					for _, desc in ipairs(sbInfo:GetDescendants()) do
						local raw = (desc:IsA("TextLabel") or desc:IsA("TextBox")) and desc.Text
							or (desc:IsA("StringValue") and desc.Value or nil)
						if raw and raw ~= "" then
							local low = string.lower(raw)
							if not string.find(low, "score", 1, true) and not string.find(low, "level", 1, true) then
								local m = SB.Geo.matchFieldText(raw)
								if m then
									SB.Store.cachedField = m
									return m
								end
							end
						end
					end
				end
				if sbRoot and sbRoot.Parent and sbRoot.Position.Y < 300 then
					local pf = v67(sbRoot.Position)
					if pf and t13[pf] then
						SB.Store.cachedField, SB.Store.cachedFieldAt = pf, os.clock()
						return pf
					end
				end
				return nil
			end

			-- 4) Loot Engine: Source-Tagged Server Classifier + Smooth Arc Sweep
			SB.Loot = {}
			function SB.Loot.packetHint(pkt)
				if type(pkt) ~= "table" then return nil end
				for _, k in ipairs({"Origin", "Source", "Reason", "From", "Mob", "Monster", "Tag"}) do
					local v = pkt[k]
					if typeof(v) == "Instance" then v = v.Name end
					if type(v) == "string" and v ~= "" then
						local lv = string.lower(v)
						if string.find(lv, "totem", 1, true) then return "totem" end
						if string.find(lv, "nymph", 1, true) then return "nymph" end
						if string.find(lv, "stick bug", 1, true) or string.find(lv, "stickbug", 1, true) then return "stickbug" end
					end
				end
				return nil
			end
			function SB.Loot.scoreIcon(aid, iconStr, isRainbow)
				local isHoney = (iconStr == "rbxassetid://1472135114" or aid == "1472135114")
				local isTreat = (iconStr == "rbxassetid://2028574353" or aid == "2028574353")
				local isLink = (iconStr == "rbxassetid://1629547638" or aid == "1629547638")
				local isTicket = (aid == "1674871631")
				local prio = 1
				if isRainbow or (_G._AtlasIsQuestNeededToken and _G._AtlasIsQuestNeededToken(aid)) then
					prio = 4
				elseif isTicket or (t19 and t19.sprout and t19.sprout[aid]) or (t19 and t19.autofarm and t19.autofarm[aid]) then
					prio = 3
				elseif isLink or isTreat then
					prio = 2
				end
				return prio, isHoney, isLink, isTreat
			end
			function SB.Loot.matchZone(pos, nowT, fieldName)
				local st = SB.Store.loot()
				if not (st and pos) then return nil end
				local bestKind, bestPrio, bestDistSq = nil, 0, math.huge
				for i = #st.zones, 1, -1 do
					local z = st.zones[i]
					if z and z.pos and nowT <= (z.exp or 0) then
						local fOk = (not z.field) or (not fieldName) or (z.field == fieldName) or (fieldName == "none")
						if fOk and math.abs(pos.Y - z.pos.Y) <= 18 then
							local dx, dz = pos.X - z.pos.X, pos.Z - z.pos.Z
							local dSq = dx * dx + dz * dz
							local rr = z.r or 22
							if dSq <= (rr * rr) then
								local zp = (z.kind == "totem" and 3) or (z.kind == "nymph" and 2) or 1
								if zp > bestPrio or (zp == bestPrio and dSq < bestDistSq) then
									bestPrio, bestDistSq, bestKind = zp, dSq, z.kind
								end
							end
						end
					end
				end
				return bestKind
			end
			function SB.Loot.recordZone(kind, pos, radius, ttl, fieldName)
				local st = SB.Store.loot()
				if not (st and pos) then return end
				local nowT = os.clock()
				local r = radius or ((kind == "totem" and 24) or (kind == "nymph" and 20) or 28)
				local life = ttl or ((kind == "totem" and 16.0) or (kind == "nymph" and 14.0) or 16.0)
				local fld = fieldName or (v67 and v67(pos)) or st.lastField
				local merged = false
				for i = #st.zones, 1, -1 do
					local z = st.zones[i]
					if z and z.kind == kind and nowT <= z.exp and (z.pos - pos).Magnitude <= 8 then
						z.pos = pos
						z.r = math.max(z.r or r, r)
						z.exp = math.max(z.exp, nowT + life)
						z.field = fld or z.field
						merged = true
						break
					end
				end
				if not merged then
					table.insert(st.zones, {kind = kind, pos = pos, r = r, born = nowT, exp = nowT + life, field = fld})
				end
				st.activeUntil = math.max(st.activeUntil or 0, nowT + life + 4.0)
				-- Retroactively tag drops that spawned right before model destruction
				local rSq = r * r
				for i = #st.recent, 1, -1 do
					local rec = st.recent[i]
					if rec and rec.pos and nowT <= (rec.exp or 0) and (not rec.tagged) then
						local dx, dz = rec.pos.X - pos.X, rec.pos.Z - pos.Z
						if math.abs(rec.pos.Y - pos.Y) <= 18 and (dx * dx + dz * dz) <= rSq then
							local fOk = (not fld) or (not rec.field) or (rec.field == fld) or (rec.field == "none")
							if fOk then
								rec.tagged = true
								st.tokens[rec.id] = {
									id = rec.id, pos = rec.pos, exp = rec.tokExp, kind = kind,
									aid = rec.aid, field = (rec.field ~= "none") and rec.field or fld,
									prio = rec.prio, isHoney = rec.isHoney, isLink = rec.isLink, isTreat = rec.isTreat,
								}
							end
						end
					end
				end
				SB.Store.prune(nowT)
			end
			function SB.Loot.onSpawn(pkt, aid, iconStr, fld)
				local st = SB.Store.loot()
				if not (st and pkt and pkt.Pos) then return end
				local nowT = os.clock()
				if nowT > (st.activeUntil or 0) and #st.zones == 0 then return end
				local pos, id = pkt.Pos, pkt.ID
				if id == nil then
					st.seq = (st.seq or 0) + 1
					id = "sb_" .. tostring(st.seq)
				end
				local tokExp = nowT + math.max(1.5, tonumber(pkt.Dur) or 15)
				local prio, isHoney, isLink, isTreat = SB.Loot.scoreIcon(aid or "", iconStr or "", pkt.Rainbow == true)
				local kind = SB.Loot.packetHint(pkt) or SB.Loot.matchZone(pos, nowT, fld)
				if not kind then
					local isBeeBuff = (_G.AtlasCombatTokenIcons and _G.AtlasCombatTokenIcons[aid] ~= nil) and (not isLink)
					if not isBeeBuff and (isHoney or isTreat or prio >= 3) then
						local checkRefs = {
							{st.lastSbPos, st.lastSbAt, 24},
							{st.lastPicPos, st.lastPicAt, 22},
						}
						for i = 1, #checkRefs do
							local refP, refT, refR = checkRefs[i][1], checkRefs[i][2], checkRefs[i][3]
							if refP and (nowT - (refT or 0)) <= 2.2 and math.abs(pos.Y - refP.Y) <= 18 then
								local dx, dz = pos.X - refP.X, pos.Z - refP.Z
								if (dx * dx + dz * dz) <= (refR * refR) then
									kind = "stickbug"
									break
								end
							end
						end
					end
				end
				if kind then
					st.tokens[id] = {
						id = id, pos = pos, exp = tokExp, kind = kind, aid = aid or "",
						field = (fld and fld ~= "none") and fld or st.lastField,
						prio = prio, isHoney = isHoney, isLink = isLink, isTreat = isTreat,
					}
					st.tokCount = (st.tokCount or 0) + 1
				else
					if #st.recent >= 64 then table.remove(st.recent, 1) end
					table.insert(st.recent, {
						id = id, pos = pos, exp = nowT + 2.2, tokExp = tokExp, aid = aid or "",
						field = fld or "none", prio = prio, isHoney = isHoney,
						isLink = isLink, isTreat = isTreat, tagged = false,
					})
				end
				SB.Store.prune(nowT)
			end
			function SB.Loot.kindAllowed(kind, allow)
				if kind == "totem" then return allow.totem == true end
				if kind == "nymph" then return allow.nymph == true end
				if kind == "stickbug" then return allow.stickbug == true end
				return false
			end
			function SB.Loot.pickNext(myPos, fieldName, allow, opts)
				if not myPos then return nil, 0 end
				local st = SB.Store.loot()
				if not st then return nil, 0 end
				local nowT = os.clock()
				SB.Store.prune(nowT)
				opts = opts or {}
				local visited, skipUntil, safetyFn = opts.visited, opts.skipUntil, opts.safetyFn
				local dirX, dirZ = opts.dirX or st.sweepDirX or 0, opts.dirZ or st.sweepDirZ or 0
				local hasBounds, fp, hx, hz = SB.Geo.fieldBounds(fieldName, 2.0)
				local limSq = (opts.maxR or 95) ^ 2
				local cands, seenPos = {}, {}
				local function _add(id, tp, kind, prio, exp, isLink)
					if not tp or not SB.Loot.kindAllowed(kind, allow) then return end
					if visited and visited[id] then return end
					if skipUntil and skipUntil[id] and nowT < skipUntil[id] then return end
					if math.abs(tp.Y - myPos.Y) > 18 then return end
					if hasBounds and (math.abs(tp.X - fp.X) > (hx + 6) or math.abs(tp.Z - fp.Z) > (hz + 6)) then return end
					local dx, dz = tp.X - myPos.X, tp.Z - myPos.Z
					local dSq = dx * dx + dz * dz
					if dSq <= (4.4 * 4.4) then
						if visited and id ~= nil then visited[id] = true end
						if st.tokens[id] then st.tokens[id] = nil end
						return
					end
					if dSq > limSq then return end
					if safetyFn and not safetyFn(tp) then return end
					local pk = math.floor(tp.X + 0.5) .. "," .. math.floor(tp.Z + 0.5)
					if seenPos[pk] then return end
					seenPos[pk] = true
					table.insert(cands, {
						id = id, pos = tp, kind = kind, prio = prio or 1,
						exp = exp or (nowT + 8), isLink = (isLink == true),
						d = math.sqrt(dSq), dx = dx, dz = dz,
					})
				end
				for id, rec in st.tokens do
					if rec and rec.pos and ((not fieldName) or (not rec.field) or (rec.field == fieldName)) then
						_add(id, rec.pos, rec.kind, rec.prio, rec.exp, rec.isLink)
					end
				end
				if #cands == 0 then
					local col = workspace:FindFirstChild("Collectibles")
					if col then
						for _, ch in ipairs(col:GetChildren()) do
							if ch:IsA("BasePart") and (ch.Transparency or 0) < 0.85 then
								if not (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(ch)) then
									local tp = ch.Position
									local zKind = SB.Loot.matchZone(tp, nowT, fieldName)
									if zKind and SB.Loot.kindAllowed(zKind, allow) then
										local isBlink = (ch.Transparency or 0) >= 0.4
										_add(ch, tp, zKind, 2, isBlink and (nowT + 2.5) or (nowT + 9), false)
									end
								end
							end
						end
					end
				end
				local total = #cands
				if total == 0 then return nil, 0 end
				local hasDir = (dirX * dirX + dirZ * dirZ) > 0.25
				local bestCand, bestCost = nil, math.huge
				for i = 1, total do
					local c = cands[i]
					local cost = c.d
					if c.prio >= 4 then cost -= 18
					elseif c.prio == 3 then cost -= 10
					elseif c.isLink and total >= 3 then cost -= 22
					elseif c.prio == 2 then cost -= 4 end
					local left = c.exp - nowT
					if left <= 3.5 then cost -= 24
					elseif left <= 5.5 then cost -= 10 end
					if hasDir and c.d > 0.5 then
						cost -= ((c.dx * dirX + c.dz * dirZ) / c.d) * 9.0
					end
					if cost < bestCost then
						bestCost, bestCand = cost, c
					end
				end
				return bestCand, total
			end
			function SB.Loot.sweep(ctx, fieldName, maxSec, allow)
				if not (allow.stickbug or allow.nymph or allow.totem) then return end
				local st = SB.Store.loot()
				local lStart, lastFoundAt, limit = os.clock(), os.clock(), (maxSec or 8.5)
				local visited, skipUntil = {}, {}
				local curId, curStartAt = nil, 0
				local dirX, dirZ = st and st.sweepDirX or 0, st and st.sweepDirZ or 0
				if fieldName and t13[fieldName] then v123(fieldName) end
				local hasBounds, fp, hx, hz = SB.Geo.fieldBounds(fieldName, 2.5)
				while not ctx.cancelled and (os.clock() - lStart) < limit do
					if not RunService.Heartbeat:Wait() then break end
					local hrp, hum = HumanoidRootPart, Humanoid
					if not (hrp and hum and hum.Health > 0) then break end
					local myPos, nowT = hrp.Position, os.clock()
					local cand = SB.Loot.pickNext(myPos, fieldName, allow, {
						visited = visited, skipUntil = skipUntil, maxR = 95, dirX = dirX, dirZ = dirZ,
					})
					if cand then
						lastFoundAt = nowT
						if curId ~= cand.id then
							curId, curStartAt = cand.id, nowT
						elseif (nowT - curStartAt) >= 1.65 then
							skipUntil[cand.id] = nowT + 2.8
							curId = nil
							continue
						end
						local tx, tz = SB.Geo.clampXZ(cand.pos, hasBounds, fp, hx, hz)
						local dx, dz = tx - myPos.X, tz - myPos.Z
						local dm = math.sqrt(dx * dx + dz * dz)
						if dm <= 4.4 then
							visited[cand.id] = true
							if st and st.tokens[cand.id] then st.tokens[cand.id] = nil end
							curId = nil
						else
							dirX, dirZ = dx / dm, dz / dm
							if st then st.sweepDirX, st.sweepDirZ = dirX, dirZ end
							hum:Move(Vector3.new(dirX, 0, dirZ), false)
						end
					else
						curId = nil
						hum:Move(Vector3.zero, false)
						if (nowT - lStart) >= 2.2 and (nowT - lastFoundAt) >= 1.25 then break end
					end
				end
				if Humanoid and Humanoid.Parent then
					pcall(function() Humanoid:Move(Vector3.zero, false) end)
				end
			end

			-- 5) Threat & Steering Engine
			SB.Threats = {
				spinSteps = {0.14, 0.28, 0.44, 0.62, 0.80},
				nymphSteps = {0.16, 0.34, 0.54},
				bossFastSteps = {0.20, 0.42, 0.65},
				bossSlowSteps = {0.26, 0.48},
				angles = {},
			}
			for i = 0, 15 do
				local a = (i / 16) * math.pi * 2
				SB.Threats.angles[i + 1] = {math.cos(a), math.sin(a)}
			end
			function SB.Threats.newContext()
				return {
					mobVel = setmetatable({}, {__mode = "k"}),
					spinVel = setmetatable({}, {__mode = "k"}),
					seenMob = setmetatable({}, {__mode = "k"}),
					prevNymphs = {},
					cachedMobs = {},
					cachedProj = {},
					lastScanAt = -1,
					spinners = {},
					traps = {},
					nymphs = {},
					bosses = {},
					picLastPos = nil,
					picSpPlaced = false,
					picSpTries = 0,
					picSpTryAt = 0,
				}
			end
			local function _trackMobVel(tc, inst, pos, nowT)
				local rec = tc.mobVel[inst]
				if rec then
					local dt = nowT - rec.t
					if dt >= 0.015 and dt <= 0.6 then
						local rx, rz = (pos.X - rec.x) / dt, (pos.Z - rec.z) / dt
						local spd = math.sqrt(rx * rx + rz * rz)
						if spd > 95 then
							local sc = 95 / spd
							rx, rz = rx * sc, rz * sc
						end
						rec.vx, rec.vz = rec.vx * 0.35 + rx * 0.65, rec.vz * 0.35 + rz * 0.65
						rec.x, rec.z, rec.t = pos.X, pos.Z, nowT
					elseif dt > 0.6 then
						rec.x, rec.z, rec.vx, rec.vz, rec.t = pos.X, pos.Z, 0, 0, nowT
					end
					return rec.vx, rec.vz
				end
				tc.mobVel[inst] = {x = pos.X, z = pos.Z, vx = 0, vz = 0, t = nowT}
				return 0, 0
			end
			local function _trackSpinOmega(tc, sp, nowT)
				local okCf, rv = pcall(function() return sp.CFrame.RightVector end)
				if not okCf or not rv then return 0 end
				local ang = math.atan2(rv.Z, rv.X)
				local rec = tc.spinVel[sp]
				if rec then
					local dt = nowT - rec.t
					if dt >= 0.015 and dt <= 0.5 then
						local da = ang - rec.a
						while da > math.pi do da -= math.pi * 2 end
						while da < -math.pi do da += math.pi * 2 end
						rec.omega = rec.omega * 0.22 + math.clamp(da / dt, -10.5, 10.5) * 0.78
						rec.a, rec.t = ang, nowT
					elseif dt > 0.5 then
						rec.a, rec.omega, rec.t = ang, 0, nowT
					end
					return rec.omega
				end
				tc.spinVel[sp] = {a = ang, omega = 0, t = nowT}
				return 0
			end
			local function _buildRotBox(tc, inst, nowT, extraLen, extraW)
				if typeof(inst) ~= "Instance" or not inst.Parent then return nil end
				local part = inst:IsA("BasePart") and inst or nil
				if not part then
					local okP, p = pcall(function() return inst:FindFirstChild("Part") or inst:FindFirstChildWhichIsA("BasePart", true) end)
					if okP then part = p end
				end
				if not (part and part.Parent and part:IsA("BasePart")) then return nil end
				local okG, cf, sz, tr = pcall(function() return part.CFrame, part.Size, part.Transparency end)
				if not okG or not cf or not sz or (tr and tr >= 0.92) then return nil end
				local hx, hz = sz.X * 0.5, sz.Z * 0.5
				local longX = hx >= hz
				return {
					part = part, cf = cf, center = cf.Position, longX = longX,
					halfLen = (longX and hx or hz) + (extraLen or 5.5),
					halfW = math.clamp(math.min(sz.X, sz.Z) * 0.5 + (extraW or 4.2), 4.2, 8.5),
					omega = _trackSpinOmega(tc, part, nowT),
					aspect = math.max(sz.X, sz.Z) / math.max(math.min(sz.X, sz.Z), 0.1),
				}
			end
			function SB.Threats.scan(tc, cfg, myPos, nowT, groundY, fieldName)
				table.clear(tc.spinners); table.clear(tc.traps); table.clear(tc.nymphs); table.clear(tc.bosses); table.clear(tc.seenMob)
				local spinLenPad = cfg.spinnerPad
				local spinWPad = math.max(1.5, spinLenPad * 0.82)
				local trapLenPad = math.max(1.5, spinLenPad * 0.82)
				local trapWPad = math.max(1.5, spinLenPad * 0.69)
				local function _scanMob(m)
					if typeof(m) ~= "Instance" or not m.Parent or tc.seenMob[m] then return end
					local nm = m.Name
					local isNymph = string.find(nm, "Nymph", 1, true) ~= nil
					local isBoss = (not isNymph) and (string.find(nm, "Stick Bug", 1, true) ~= nil)
					if not isNymph and not isBoss then return end
					tc.seenMob[m] = true
					local mp = SB.Geo.objPos(m)
					if not mp or mp.Y >= 300 or (mp - myPos).Magnitude > 160 then return end
					local isFalling = isNymph and groundY ~= nil and (mp.Y - groundY) > cfg.nymphAirIgnore
					local vx, vz = _trackMobVel(tc, m, mp, nowT)
					local entry = {inst = m, pos = mp, vx = vx, vz = vz, r = isNymph and cfg.nymphDist or cfg.sbDist, isNymph = isNymph, falling = isFalling}
					if isNymph then
						tc.prevNymphs[m] = {pos = mp, t = nowT}
						if not isFalling then table.insert(tc.nymphs, entry) end
					else
						table.insert(tc.bosses, entry)
					end
				end
				if (nowT - tc.lastScanAt) >= 0.06 then
					tc.lastScanAt = nowT
					table.clear(tc.cachedMobs); table.clear(tc.cachedProj)
					local monsters = workspace:FindFirstChild("Monsters")
					if monsters then
						for _, ch in ipairs(monsters:GetChildren()) do
							if string.find(ch.Name, "Nymph", 1, true) or string.find(ch.Name, "Stick Bug", 1, true) then
								table.insert(tc.cachedMobs, ch)
							end
						end
					end
					local particles = workspace:FindFirstChild("Particles")
					if particles then
						for _, ch in ipairs(particles:GetChildren()) do
							if ch:IsA("BasePart") or ch:IsA("Model") then
								local cn = ch.Name
								if cn == "PollenHealthBar" then
									if t18 and t18.stickbugtext then t18.stickbugtext[ch] = true end
								else
									local cl = string.lower(cn)
									if cn == "Spinner" or string.find(cl, "spin", 1, true) or string.find(cl, "whirl", 1, true) or string.find(cl, "saw", 1, true) or string.find(cl, "blade", 1, true) then
										if ch:IsA("BasePart") then
											if math.max(ch.Size.X, ch.Size.Z) >= 4.0 then t18.spinner[ch] = true else t18.traps[ch] = true end
										else
											local foundBeam = false
											for _, d in ipairs(ch:GetDescendants()) do
												if d:IsA("BasePart") and math.max(d.Size.X, d.Size.Z) >= 4.0 then
													t18.spinner[d] = true; foundBeam = true
												end
											end
											if not foundBeam then t18.traps[ch] = true end
										end
									elseif string.find(cl, "trap", 1, true) or string.find(cl, "splinter", 1, true) then
										t18.traps[ch] = true
									elseif string.find(cl, "thorn", 1, true) or string.find(cl, "spike", 1, true) or string.find(cl, "shockwave", 1, true) then
										table.insert(tc.cachedProj, ch)
									end
								end
							elseif ch.Name == "PollenHealthBar" and t18 and t18.stickbugtext then
								t18.stickbugtext[ch] = true
							end
						end
					end
				end
				if t18 and t18.stickbug then
					for k in t18.stickbug do
						if typeof(k) == "Instance" and k.Parent then _scanMob(k) else t18.stickbug[k] = nil end
					end
				end
				for i = 1, #tc.cachedMobs do
					local cm = tc.cachedMobs[i]
					if cm and cm.Parent then _scanMob(cm) end
				end
				for nmInst, rec in tc.prevNymphs do
					if typeof(nmInst) ~= "Instance" or not nmInst.Parent then
						if rec and rec.pos then SB.Loot.recordZone("nymph", rec.pos, 20, 14.0, fieldName) end
						tc.prevNymphs[nmInst] = nil
					elseif (nowT - (rec.t or 0)) > 6.0 then
						tc.prevNymphs[nmInst] = nil
					end
				end
				for i = 1, #tc.cachedProj do
					local cp = tc.cachedProj[i]
					if cp and cp.Parent then
						local hp = SB.Geo.objPos(cp)
						if hp and (hp - myPos).Magnitude <= 100 then
							table.insert(tc.traps, {pos = hp, r = math.max(cfg.trapDist * 0.78, 9.5)})
						end
					end
				end
				for sp in t18.spinner do
					if typeof(sp) == "Instance" and sp.Parent and sp:IsA("BasePart") then
						if (sp.Position - myPos).Magnitude <= 155 then
							local box = _buildRotBox(tc, sp, nowT, spinLenPad, spinWPad)
							if box then table.insert(tc.spinners, box) end
						end
					else
						t18.spinner[sp] = nil
					end
				end
				for tr in t18.traps do
					local tp = SB.Geo.objPos(tr)
					if tp then
						if (tp - myPos).Magnitude <= 145 then
							local box = _buildRotBox(tc, tr, nowT, trapLenPad, trapWPad)
							if box and (math.abs(box.omega) > 0.08 or box.aspect > 1.45) then
								table.insert(tc.spinners, box)
							else
								table.insert(tc.traps, {pos = tp, r = cfg.trapDist})
							end
						end
					else
						t18.traps[tr] = nil
					end
				end
				local charTrap = Character and Character:FindFirstChild("Splinter Trap")
				if charTrap then
					local ctp = SB.Geo.objPos(charTrap)
					if ctp then table.insert(tc.traps, {pos = ctp, r = math.max(cfg.trapDist, 10.0)}) end
				end
			end
			local function _spinnerClear(s, pt, dtAhead, perpExtra)
				local okRel, rel = pcall(function() return s.cf:PointToObjectSpace(pt) end)
				if not okRel or not rel or math.abs(rel.Y) > 15 then return 999 end
				local rx, rz = rel.X, rel.Z
				if dtAhead ~= 0 and math.abs(s.omega) > 0.03 then
					local ang = -s.omega * dtAhead
					local ca, sa = math.cos(ang), math.sin(ang)
					rx, rz = rel.X * ca - rel.Z * sa, rel.X * sa + rel.Z * ca
				end
				local along = s.longX and math.abs(rx) or math.abs(rz)
				local perp = s.longX and math.abs(rz) or math.abs(rx)
				local dAlong, dPerp = along - s.halfLen, perp - (s.halfW + perpExtra)
				return (dAlong > 0 and dPerp > 0) and math.sqrt(dAlong * dAlong + dPerp * dPerp) or math.max(dAlong, dPerp)
			end
			function SB.Threats.clearance(pt, tc, bnd, cfg)
				local minClear, pm = 999, cfg.predMult
				local spinPerpPad = math.max(1.0, cfg.spinnerPad * 0.44)
				if bnd.has then
					local edge = math.min(bnd.halfX - math.abs(pt.X - bnd.fp.X), bnd.halfZ - math.abs(pt.Z - bnd.fp.Z))
					if edge < 0 then return -100 + edge * 2.5 end
					if edge < 3 then minClear = math.min(minClear, edge - 1.5) end
				end
				for i = 1, #tc.bosses do
					local b = tc.bosses[i]
					local dx, dz = pt.X - b.pos.X, pt.Z - b.pos.Z
					local c = math.sqrt(dx * dx + dz * dz) - b.r
					if c < minClear then minClear = c end
					if b.vx ~= 0 or b.vz ~= 0 then
						local steps = (math.sqrt(b.vx * b.vx + b.vz * b.vz) > 18) and SB.Threats.bossFastSteps or SB.Threats.bossSlowSteps
						for si = 1, #steps do
							local dt = steps[si] * pm
							local pdx, pdz = pt.X - (b.pos.X + b.vx * dt), pt.Z - (b.pos.Z + b.vz * dt)
							local cp = math.sqrt(pdx * pdx + pdz * pdz) - (b.r - 0.5)
							if cp < minClear then minClear = cp end
						end
					end
				end
				for i = 1, #tc.nymphs do
					local n = tc.nymphs[i]
					local dx, dz = pt.X - n.pos.X, pt.Z - n.pos.Z
					local c = math.sqrt(dx * dx + dz * dz) - n.r
					if c < minClear then minClear = c end
					if n.vx ~= 0 or n.vz ~= 0 then
						for si = 1, #SB.Threats.nymphSteps do
							local dt = SB.Threats.nymphSteps[si] * pm
							local pdx, pdz = pt.X - (n.pos.X + n.vx * dt), pt.Z - (n.pos.Z + n.vz * dt)
							local cp = math.sqrt(pdx * pdx + pdz * pdz) - (n.r - 0.4)
							if cp < minClear then minClear = cp end
						end
					end
				end
				for i = 1, #tc.traps do
					local tr = tc.traps[i]
					local dx, dz = pt.X - tr.pos.X, pt.Z - tr.pos.Z
					local c = math.sqrt(dx * dx + dz * dz) - (tr.r + 3.2)
					if c < minClear then minClear = c end
				end
				for i = 1, #tc.spinners do
					local s = tc.spinners[i]
					local c0 = _spinnerClear(s, pt, 0, spinPerpPad)
					if c0 < minClear then minClear = c0 end
					if math.abs(s.omega) > 0.03 then
						for si = 1, #SB.Threats.spinSteps do
							local cs = _spinnerClear(s, pt, SB.Threats.spinSteps[si] * pm, spinPerpPad)
							if cs < minClear then minClear = cs end
						end
					end
				end
				return minClear
			end
			function SB.Threats.pickAnchor(picPosCur, tc, myPos, cfg)
				if picPosCur then return picPosCur, 0, 22 end
				if #tc.bosses > 0 then
					local best, bestD = tc.bosses[1], math.huge
					for i = 1, #tc.bosses do
						local d = (tc.bosses[i].pos - myPos).Magnitude
						if d < bestD then bestD, best = d, tc.bosses[i] end
					end
					return best.pos, cfg.sbDist + 1, math.max(cfg.sbAggroMax, cfg.sbDist + 6)
				end
				if #tc.nymphs > 0 then
					local best, bestD = tc.nymphs[1], math.huge
					for i = 1, #tc.nymphs do
						local d = (tc.nymphs[i].pos - myPos).Magnitude
						if d < bestD then bestD, best = d, tc.nymphs[i] end
					end
					return best.pos, cfg.nymphDist + 1, math.max(cfg.sbAggroMax - 6, cfg.nymphDist + 6)
				end
				return nil, 0, 0
			end
			function SB.Threats.isPathSafe(fromPos, toPos, tc, bnd, cfg, minClr)
				local req = minClr or 0.5
				for s = 1, 4 do
					local f = s * 0.25
					local sp = Vector3.new(fromPos.X + (toPos.X - fromPos.X) * f, fromPos.Y, fromPos.Z + (toPos.Z - fromPos.Z) * f)
					if SB.Threats.clearance(sp, tc, bnd, cfg) < req then
						return false
					end
				end
				return true
			end
			function SB.Threats.pickCombatToken(myPos, maxR, tc, bnd, cfg, anchorPos, anchorMaxR)
				local bestPos, bestScore, now = nil, -math.huge, os.clock()
				local tokens = t18 and t18.combattokens
				if tokens then
					for id, info in tokens do
						if not info or not info.pos or (info.exp and now > info.exp) then
							tokens[id] = nil
						else
							local tp = info.pos
							local inField = (not bnd.has) or (math.abs(tp.X - bnd.fp.X) <= bnd.halfX and math.abs(tp.Z - bnd.fp.Z) <= bnd.halfZ)
							if inField and math.abs(tp.Y - myPos.Y) <= 14 then
								local d = (tp - myPos).Magnitude
								if d >= 2 and d <= maxR and SB.Threats.clearance(tp, tc, bnd, cfg) > 1.4 and SB.Threats.isPathSafe(myPos, tp, tc, bnd, cfg, 0.2) then
									local inAggro = (not anchorPos) or ((tp - anchorPos).Magnitude <= (anchorMaxR + 4))
									local sc = (info.prio or 6) * 3.8 * (inAggro and 1.85 or 0.65) / (d * 0.08 + 1.0)
									if sc > bestScore then bestScore, bestPos = sc, tp end
								end
							end
						end
					end
				end
				return bestPos
			end
			function SB.Threats.steer(myPos, goalPos, tc, bnd, cfg, anchorPos, anchorMinR, anchorMaxR)
				local c0 = SB.Threats.clearance(myPos, tc, bnd, cfg)
				local trapped = c0 < 0
				local rushX, rushZ, rushSpd = 0, 0, 0
				local function _checkRush(list, maxD)
					for i = 1, #list do
						local e = list[i]
						local dx, dz = myPos.X - e.pos.X, myPos.Z - e.pos.Z
						local d = math.sqrt(dx * dx + dz * dz)
						if d > 0.8 and d < maxD then
							local cl = (dx * e.vx + dz * e.vz) / d
							if cl > rushSpd then rushSpd, rushX, rushZ = cl, e.vx, e.vz end
						end
					end
				end
				_checkRush(tc.bosses, 55)
				_checkRush(tc.nymphs, 38)
				local rushLen = math.sqrt(rushX * rushX + rushZ * rushZ)
				if rushLen > 0.5 then rushX, rushZ = rushX / rushLen, rushZ / rushLen end
				local bestX, bestZ, bestSc = nil, nil, -math.huge
				for i = 1, 16 do
					local cx, cz = SB.Threats.angles[i][1], SB.Threats.angles[i][2]
					local p1 = Vector3.new(myPos.X + cx * 4.5, myPos.Y, myPos.Z + cz * 4.5)
					local p2 = Vector3.new(myPos.X + cx * 9.5, myPos.Y, myPos.Z + cz * 9.5)
					local p3 = Vector3.new(myPos.X + cx * 14.5, myPos.Y, myPos.Z + cz * 14.5)
					local c1 = SB.Threats.clearance(p1, tc, bnd, cfg)
					local c2 = SB.Threats.clearance(p2, tc, bnd, cfg)
					local c3 = SB.Threats.clearance(p3, tc, bnd, cfg)
					local sc = math.min(c1, 14) * 2.1 + math.min(c2, 16) * 1.4 + math.min(c3, 18) * 0.8
					if trapped then
						sc += (c1 - c0) * 6.5 + (c2 - c0) * 3.8 + (c3 - c0) * 1.8
						if c1 >= 0 then sc += 16 elseif c2 >= 0 then sc += 9 elseif c3 >= 0 then sc += 4 end
						if c1 < c0 - 0.1 then sc -= 42 end
					else
						if c1 < 0 then sc -= 52 end
						if c2 < 0 then sc -= 30 end
						if c3 < 0 then sc -= 12 end
					end
					if anchorPos and anchorMaxR > 0 and c1 >= 0 and c2 >= 0 then
						local ad = math.sqrt((p2.X - anchorPos.X) ^ 2 + (p2.Z - anchorPos.Z) ^ 2)
						if ad <= anchorMaxR and ad >= anchorMinR then sc += 6.0
						elseif ad > anchorMaxR then sc -= math.min((ad - anchorMaxR) * 0.65, 9.0) end
					end
					if rushSpd > 6 and rushLen > 0.5 then
						sc += (1.0 - math.abs(cx * rushX + cz * rushZ)) * 8.0
					end
					if goalPos and c1 >= 0 then
						local gx, gz = goalPos.X - myPos.X, goalPos.Z - myPos.Z
						local gm = math.sqrt(gx * gx + gz * gz)
						if gm > 0.5 then sc += ((cx * gx + cz * gz) / gm) * 2.8 end
					end
					if trapped and SB.Threats._escX and (os.clock() - (SB.Threats._escAt or 0)) < 0.35 then
						sc += (cx * SB.Threats._escX + cz * SB.Threats._escZ) * 3.2
					end
					if sc > bestSc then bestSc, bestX, bestZ = sc, cx, cz end
				end
				if trapped and bestX and bestZ then
					SB.Threats._escX, SB.Threats._escZ, SB.Threats._escAt = bestX, bestZ, os.clock()
				elseif not trapped then
					SB.Threats._escX, SB.Threats._escZ, SB.Threats._escAt = nil, nil, 0
				end
				return bestX, bestZ
			end
			function SB.Threats.tryPlacePicSprinkler(tc, cfg, picPos, nowT)
				if not (picPos and cfg.picSprinkler and HumanoidRootPart and Humanoid and Humanoid.Health > 0) then return end
				if not tc.picLastPos or (picPos - tc.picLastPos).Magnitude > 26 then
					tc.picLastPos, tc.picSpPlaced, tc.picSpTries, tc.picSpTryAt = picPos, false, 0, 0
				end
				if tc.picSpPlaced or (nowT - tc.picSpTryAt) < 0.85 or (HumanoidRootPart.Position - picPos).Magnitude > 24 then return end
				local eqSp = u60(ClientStatCache.Get, nil, "EquippedSprinkler")
				if not eqSp or eqSp == "" or eqSp == "None" then tc.picSpPlaced = true; return end
				local gFolder = workspace:FindFirstChild("Gadgets")
				if gFolder then
					for _, g in ipairs(gFolder:GetChildren()) do
						local gn = string.lower(tostring(g.Name or ""))
						if string.find(gn, "sprinkler", 1, true) or string.find(gn, "soaker", 1, true) or string.find(gn, "gusher", 1, true) or string.find(gn, "drencher", 1, true) or string.find(gn, "saturator", 1, true) then
							local gp = SB.Geo.objPos(g)
							if gp and (gp - picPos).Magnitude <= 26 then tc.picSpPlaced = true; return end
						end
					end
				end
				if Humanoid.FloorMaterial == Enum.Material.Air then return end
				tc.picSpTryAt = nowT
				tc.picSpTries += 1
				pcall(function() Events.PlayerActivesCommand:FireServer({Name = "Sprinkler Builder"}) end)
				if t6 and t6.status then t6.status(nil, "Stick Bug: Placing sprinkler on 2D target") end
				if tc.picSpTries >= 2 then tc.picSpPlaced = true end
			end

			-- 6) Navigation Service (Whirligig + Cannons + Precision Mushroom Drop)
			SB.Nav = {}
			function SB.Nav.toField(ctx, cfg, fieldName, destPos, label)
				if not fieldName or not t13[fieldName] then return false end
				v123(fieldName)
				local hasB, fp = SB.Geo.fieldBounds(fieldName, 0)
				local myPos = HumanoidRootPart and HumanoidRootPart.Position or nil
				if myPos and SB.Geo.inField(myPos, fieldName, 6) then return true end
				local target = destPos or (hasB and (fp + Vector3.new(0, 3, 0))) or nil
				if not target then return true end
				if Humanoid and Humanoid.Parent then pcall(function() Humanoid:Move(Vector3.zero, false) end) end
				if cfg.useWhirligig and myPos and (os.time() - SB.Store.lastWhirligigAt) > 180 then
					local spVal = LocalPlayer and LocalPlayer:FindFirstChild("SpawnPos")
					local spPos = spVal and spVal.Value and spVal.Value.Position or nil
					if spPos then
						local dCur, dHive = (target - myPos).Magnitude, (target - spPos).Magnitude
						if dCur > 170 and (dHive + 90) < dCur and (myPos - spPos).Magnitude > 60 then
							if (tonumber(u60(ClientStatCache.Get, nil, {"Eggs", "Whirligig"})) or 0) > 0 then
								SB.Store.lastWhirligigAt = os.time()
								pcall(function() Events.PlayerActivesCommand:FireServer({Name = "Whirligig"}) end)
								task.wait(0.6)
							end
						end
					end
				end
				local varsTbl = t12 and t12.vars
				local prevCannon = varsTbl and varsTbl.cannon
				if varsTbl then varsTbl.cannon = true end
				if _M13 and _M13.SetCannon then pcall(_M13.SetCannon, true) end
				local okCall, okMove = pcall(v133, ctx, target, label or fieldName)
				if varsTbl then varsTbl.cannon = prevCannon end
				if _M13 and _M13.SetCannon and prevCannon ~= nil then pcall(_M13.SetCannon, prevCannon == true) end
				return okCall and (okMove ~= false)
			end
			local function _onMushroom(pos, npcPos)
				if not (pos and npcPos) then return false end
				local dx, dz = pos.X - npcPos.X, pos.Z - npcPos.Z
				return (dx * dx + dz * dz) <= (28 * 28) and math.abs(pos.Y - npcPos.Y) <= 10
			end
			local function _walkMushroom(ctx, npcPos, stopDist)
				stopDist = stopDist or 7
				local deadline = os.clock() + 4.5
				while not ctx.cancelled and os.clock() < deadline do
					local hum, hrp = Humanoid, HumanoidRootPart
					if not (hum and hrp and hum.Health > 0 and hrp.Parent) then return false end
					local cp = hrp.Position
					local dx, dz = npcPos.X - cp.X, npcPos.Z - cp.Z
					local dXZ = math.sqrt(dx * dx + dz * dz)
					if dXZ <= stopDist and math.abs(cp.Y - npcPos.Y) <= 10 then
						hum:Move(Vector3.zero, false); return true
					end
					if math.abs(cp.Y - npcPos.Y) > 12 then return false end
					hum:Move(Vector3.new(dx, 0, dz).Unit, false)
					RunService.PreRender:Wait()
				end
				if Humanoid and Humanoid.Parent then Humanoid:Move(Vector3.zero, false) end
				return HumanoidRootPart and _onMushroom(HumanoidRootPart.Position, npcPos) or false
			end
			function SB.Nav.toMushroom(ctx, npcPos)
				local hrp0 = HumanoidRootPart
				if not (hrp0 and npcPos) then return false end
				if _onMushroom(hrp0.Position, npcPos) then return _walkMushroom(ctx, npcPos, 7) end
				local toysF, txtFn = workspace:FindFirstChild("Toys"), (t11 and t11.ToysText or nil)
				local order = {
					{name = "Red Cannon", waitAfter = 0.10, glideDelay = 0.45},
					{name = "Yellow Cannon", waitAfter = 0.35, glideDelay = 0.35},
					{name = "Blue Cannon", waitAfter = 0.35, glideDelay = 0.35},
				}
				local chosen = nil
				for _, spec in ipairs(order) do
					local toy = toysF and toysF:FindFirstChild(spec.name) or nil
					local plat = toy and toy:FindFirstChild("Platform") or nil
					if toy and plat and plat:IsA("BasePart") then
						local locked = false
						if txtFn then
							local okT, _, col = pcall(u60, txtFn, LocalPlayer, toy)
							if okT and col == "Red" then locked = true end
						end
						if not locked then chosen = {toy = toy, plat = plat, spec = spec}; break end
					end
				end
				if not chosen then return v133(ctx, npcPos, "Stick Bug") end
				local varsTbl = t12 and t12.vars
				local prevCannon = varsTbl and varsTbl.cannon
				if varsTbl then varsTbl.cannon = true end
				if _M13 and _M13.SetCannon then pcall(_M13.SetCannon, true) end
				local reached = false
				for _ = 1, 2 do
					if ctx.cancelled then break end
					local hum, hrp = Humanoid, HumanoidRootPart
					if not (hum and hrp and hum.Health > 0 and hrp.Parent) then break end
					if _onMushroom(hrp.Position, npcPos) then reached = true; break end
					t6.status(nil, "Stick Bug: " .. chosen.spec.name)
					local pPos = chosen.plat.Position
					local dv = hrp.Position - pPos
					if (dv.X * dv.X + dv.Z * dv.Z) > 100 or math.abs(dv.Y) > 10 then
						if not (pcall(v133, ctx, pPos, chosen.spec.name) and not ctx.cancelled) then break end
					end
					hum, hrp = Humanoid, HumanoidRootPart
					if not (hum and hrp and hum.Health > 0 and hrp.Parent) then break end
					if txtFn then
						local okT, _, col = pcall(u60, txtFn, LocalPlayer, chosen.toy)
						if okT and col == "Red" then break end
					end
					pcall(u60, t11.Toys, LocalPlayer, chosen.toy)
					local launchT = os.clock()
					task.wait(chosen.spec.waitAfter)
					local airEnd = os.clock() + 1.4
					while not ctx.cancelled and os.clock() < airEnd do
						hum, hrp = Humanoid, HumanoidRootPart
						if not (hum and hrp and hrp.Parent) then break end
						if hum.FloorMaterial == Enum.Material.Air and (os.clock() - launchT) >= chosen.spec.glideDelay then break end
						RunService.PreRender:Wait()
					end
					local gliderOpened, closedOver, lastJump = false, false, 0
					local flyEnd = os.clock() + 9.0
					while not ctx.cancelled and os.clock() < flyEnd do
						hum, hrp = Humanoid, HumanoidRootPart
						if not (hum and hrp and hum.Health > 0 and hrp.Parent) then break end
						local cp = hrp.Position
						local dx, dz = npcPos.X - cp.X, npcPos.Z - cp.Z
						local dXZ = math.sqrt(dx * dx + dz * dz)
						local hasGlider = (hrp:FindFirstChild("SteeringVelocity") ~= nil) or (Character and Character:FindFirstChild("Glider") ~= nil)
						if hasGlider then gliderOpened = true end
						hum:Move((dXZ > 1.5) and Vector3.new(dx, 0, dz).Unit or Vector3.zero, false)
						local velY = hrp.AssemblyLinearVelocity.Y
						if (not gliderOpened) and (not hasGlider) and ((os.clock() - launchT) >= chosen.spec.glideDelay) and (velY <= 22 or cp.Y >= npcPos.Y + 35 or (os.clock() - launchT) >= 1.15) and (os.clock() - lastJump) >= 0.25 then
							lastJump = os.clock()
							hum.Jump = true; RunService.PreRender:Wait()
							if hum and hum.Parent then hum.Jump = false end
							RunService.PreRender:Wait()
							if hum and hum.Parent then hum.Jump = true end
							RunService.PreRender:Wait()
							if hum and hum.Parent then hum.Jump = false end
						end
						if gliderOpened and (not closedOver) and dXZ <= 6.5 and cp.Y >= npcPos.Y - 2 then
							closedOver = true
							hum:Move(Vector3.zero, false)
							if _G._AtlasInstantCloseGlider then
								pcall(_G._AtlasInstantCloseGlider, 0.4)
							else
								hum.Jump = true; RunService.PreRender:Wait()
								if hum and hum.Parent then hum.Jump = false end
							end
						end
						if (os.clock() - launchT) > 0.8 and hum.FloorMaterial ~= Enum.Material.Air then break end
						RunService.PreRender:Wait()
					end
					if Humanoid and Humanoid.Parent then Humanoid:Move(Vector3.zero, false) end
					v124(ctx)
					if HumanoidRootPart and _onMushroom(HumanoidRootPart.Position, npcPos) then reached = true; break end
				end
				if varsTbl then varsTbl.cannon = prevCannon end
				if _M13 and _M13.SetCannon and prevCannon ~= nil then pcall(_M13.SetCannon, prevCannon == true) end
				return reached and _walkMushroom(ctx, npcPos, 7) or false
			end

			-- 7) Summon Service (Free Entry + Paid Ticket Remotes + QuestionBox Auto-Confirm)
			SB.Summon = {}
			function SB.Summon.parseCooldown(text)
				if type(text) ~= "string" or text == "" then return nil end
				local tt = string.match(text, "%(([^)]+)%)") or text
				local clean = string.gsub(tt, "s", "")
				local _, colons = string.gsub(clean, ":", "")
				local d, h, m, s
				if colons == 3 then d, h, m, s = string.match(clean, "(%d+):(%d+):(%d+):(%d+)")
				elseif colons == 2 then h, m, s = string.match(clean, "(%d+):(%d+):(%d+)")
				elseif colons == 1 then m, s = string.match(clean, "(%d+):(%d+)")
				elseif string.find(text, "%(") then s = string.match(clean, "(%d+)") end
				local total = (tonumber(d) or 0) * 86400 + (tonumber(h) or 0) * 3600 + (tonumber(m) or 0) * 60 + (tonumber(s) or 0)
				if total > 0 then return os.time() + total end
				local tl = string.lower(tt)
				local total2 = (tonumber(string.match(tl, "(%d+)%s*d")) or 0) * 86400
					+ (tonumber(string.match(tl, "(%d+)%s*h")) or 0) * 3600
					+ (tonumber(string.match(tl, "(%d+)%s*m")) or 0) * 60
					+ (tonumber(string.match(tl, "(%d+)%s*s")) or 0)
				return (total2 > 0) and (os.time() + total2) or nil
			end
			local function _btnText(btn)
				if not btn then return "" end
				if btn:IsA("TextButton") or btn:IsA("TextLabel") then return tostring(btn.Text or "") end
				local lbl = btn:FindFirstChildWhichIsA("TextLabel", true)
				return lbl and tostring(lbl.Text or "") or ""
			end
			local function _btnDisabled(btn)
				if not btn then return true end
				if btn:IsA("TextButton") then return (btn.TextTransparency or 0) >= 0.35 end
				local lbl = btn:FindFirstChildWhichIsA("TextLabel", true)
				return lbl and (lbl.TextTransparency or 0) >= 0.35 or false
			end
			local function _clickSig(sig, async)
				if not sig then return false end
				local pg = LocalPlayer:FindFirstChild("PlayerGui")
				local cam = pg and pg:FindFirstChild("Camera")
				local ctrls = cam and cam:FindFirstChild("Controllers")
				local npcCtrl = ctrls and ctrls:FindFirstChild("NPC") or nil
				local clicked = false
				if type(getconnections) == "function" then
					local okG, conns = pcall(getconnections, sig)
					if okG and type(conns) == "table" and #conns > 0 then
						for _, conn in ipairs(conns) do
							if conn and type(conn.Function) == "function" then
								if async then task.spawn(function() u60(conn.Function, npcCtrl) end)
								else u60(conn.Function, npcCtrl) end
								clicked = true
							end
						end
					end
				end
				if not clicked and type(firesignal) == "function" then
					if async then task.spawn(function() u60(firesignal, sig) end)
					else u60(firesignal, sig) end
					clicked = true
				end
				return clicked
			end
			local function _clickBtn(btn, async)
				if not btn then return false end
				local ok = false
				pcall(function() if btn.MouseButton1Click and _clickSig(btn.MouseButton1Click, async) then ok = true end end)
				if not ok then
					pcall(function() if btn.Activated and _clickSig(btn.Activated, async) then ok = true end end)
				end
				return ok
			end
			function SB.Summon.findTicketQB()
				local pg = LocalPlayer:FindFirstChild("PlayerGui")
				if not pg then return nil, nil end
				for _, gui in ipairs(pg:GetChildren()) do
					if gui:IsA("ScreenGui") and gui.Enabled then
						for _, d in ipairs(gui:GetDescendants()) do
							if (d:IsA("TextLabel") or d:IsA("TextBox")) and d.Visible then
								local low = string.lower(tostring(d.Text or ""))
								if string.find(low, "pay", 1, true) and string.find(low, "50 ticket", 1, true) then
									local box = d.Parent
									for _ = 1, 3 do
										if not box or box == gui then break end
										local yb = box:FindFirstChild("YesButton", true) or box:FindFirstChild("Yes", true)
										if yb and yb:IsA("GuiButton") and yb.Visible then return box, yb end
										for _, b in ipairs(box:GetDescendants()) do
											if b:IsA("GuiButton") and b.Visible and string.lower(_btnText(b)) == "yes" then
												return box, b
											end
										end
										box = box.Parent
									end
								end
							end
						end
					end
				end
				return nil, nil
			end
			function SB.Summon.confirmTicketQB()
				local box, yb = SB.Summon.findTicketQB()
				if not (box and yb) then return false end
				local clicked = false
				if type(firesignal) == "function" then
					pcall(function() if yb.MouseButton1Click then firesignal(yb.MouseButton1Click); clicked = true end end)
					if not clicked then pcall(function() if yb.Activated then firesignal(yb.Activated); clicked = true end end) end
				end
				return clicked or _clickBtn(yb, true)
			end
			function SB.Summon.firePaidRemotes()
				local ev = Events or ReplicatedStorage:FindFirstChild("Events")
				local talk = ev and ev:FindFirstChild("NPCTalkFinished")
				local sel = ev and ev:FindFirstChild("SelectNPCOption")
				if not (talk and sel) then return false end
				local ok1 = pcall(function() talk:FireServer("Stick Bug", "Stick Bug|M|O|StartFreeStickBugEvent", "Start") end)
				task.wait(0.18)
				local ok2 = pcall(function() sel:FireServer("StartPaidStickBugEvent") end)
				return ok1 or ok2
			end
			function SB.Summon.decideMode(cfg, nowEpoch)
				if cfg.maintain then
					local nTime, nStacks = u60(BuffTile.GetBuffInfo, "Nymph Blessing")
					if nStacks and nStacks >= 250 and nTime and (1800 - (os.time() - nTime)) > 180 then return nil end
				end
				if cfg.spawnFree and (not SB.Store.freeCd or nowEpoch >= SB.Store.freeCd) then
					local ready = true
					local fe = u60(ClientStatCache.Get, nil, {"SystemTimes", "StickBugFreeEntry"})
					if type(fe) == "number" and fe > 0 then
						local elapsed = workspace:GetServerTimeNow() - fe
						if elapsed >= 0 and elapsed < 129600 then
							local rem = 129600 - elapsed
							SB.Store.freeCd = nowEpoch + math.min(rem, cfg.spawnIntervalSec)
							ready = false
							if t6 and t6.status then t6.status(nil, string.format("Stick Bug free CD: %dm", math.ceil(rem / 60))) end
						end
					end
					if ready then return "free" end
				end
				if cfg.spawnTickets then
					local remCount = SB.Store.syncTicketRem(false)
					if remCount > 0 and (not SB.Store.ticketCd or nowEpoch >= SB.Store.ticketCd) then
						local curTickets = tonumber(u60(ClientStatCache.Get, nil, {"Eggs", "Ticket"}))
						if curTickets and curTickets < 50 then
							SB.Store.ticketCd = nowEpoch + 300
							if t6 and t6.log then t6.log(string.format("Stick Bug: need 50 Tickets (have %d)", curTickets)) end
						else
							return "ticket"
						end
					end
				end
				return nil
			end
			local function _isChallengeNowLive()
				local info = SB.Geo.getSbInfo()
				return SB.Geo.isInfoActive(info) or (SB.Geo.findBoss() ~= nil) or SB.Geo.scanTotems() or (SB.Geo.findPicture() ~= nil)
			end
			function SB.Summon.execute(ctx, cfg, mode)
				local npcs = workspace:FindFirstChild("NPCs")
				local npc = (npcs and npcs:FindFirstChild("Stick Bug")) or (t11 and t11.NPCTypes and t11.NPCTypes["Stick Bug"] and t11.NPCTypes["Stick Bug"].Model) or nil
				if not npc then return false end
				local npcPos = (npc:FindFirstChild("Platform") and npc.Platform.Position) or SB.Geo.objPos(npc)
				if not npcPos then return false end
				if _G.AtlasRememberEventField then _G.AtlasRememberEventField("Stick Bug") end
				if v142(ctx, "Stick Bug") then return true end
				t6.status(nil, mode == "ticket" and ("Starting Stick Bug (Ticket, left: " .. tostring(SB.Store.ticketRem or 1) .. ")") or "Starting Stick Bug (Free)")
				if not SB.Nav.toMushroom(ctx, npcPos) then
					if not ctx.cancelled then
						if mode == "ticket" then SB.Store.ticketCd = os.time() + 30 else SB.Store.freeCd = os.time() + 45 end
					end
					return true
				end
				local started, hitCd, outOfTickets, parsedCd, lastQbAt = false, false, false, nil, 0
				if mode == "ticket" then
					SB.Store.setTicketConfirmWindow(25)
					if SB.Summon.confirmTicketQB() then lastQbAt = os.clock() end
					if SB.Summon.firePaidRemotes() then
						local wr = os.clock()
						while not ctx.cancelled and (os.clock() - wr) < 2.8 do
							if _isChallengeNowLive() then started = true; break end
							if (os.clock() - lastQbAt) >= 0.35 and SB.Summon.confirmTicketQB() then lastQbAt = os.clock() end
							RunService.Heartbeat:Wait()
						end
					end
				end
				local dlg = t24 and t24.Dialog
				if not started and not ctx.cancelled and dlg then
					if not dlg.Visible then
						local function _openNpc()
							u60(t11.NPCsButton, LocalPlayer, npc)
							pcall(function()
								local pp = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
								if pp and type(fireproximityprompt) == "function" then fireproximityprompt(pp) end
							end)
						end
						_openNpc()
						local w0, tries = os.clock(), 0
						while not ctx.cancelled and not dlg.Visible and (os.clock() - w0) < 4.5 do
							if mode == "ticket" and (os.clock() - lastQbAt) >= 0.35 and SB.Summon.confirmTicketQB() then lastQbAt = os.clock() end
							if _isChallengeNowLive() then started = true; break end
							if tries < 2 and (os.clock() - w0) > (1.2 + tries * 1.3) then tries += 1; _openNpc() end
							RunService.Heartbeat:Wait()
						end
					end
					if not started and not ctx.cancelled and dlg.Visible then
						local optFrame, textBox, btnOverlay = dlg:FindFirstChild("OptionFrame"), dlg:FindFirstChild("TextBox"), dlg:FindFirstChild("ButtonOverlay")
						local wStart, lastText, lastOptVis, nextClickAt, optClicks = os.clock(), (textBox and textBox.Text or ""), (optFrame and optFrame.Visible or false), os.clock() + 0.25, 0
						while not ctx.cancelled and not started and dlg.Visible and (os.clock() - wStart) < 14 do
							RunService.Heartbeat:Wait()
							if _isChallengeNowLive() then started = true; break end
							local nowD = os.clock()
							if mode == "ticket" and SB.Summon.findTicketQB() then
								if (nowD - lastQbAt) >= 0.35 then SB.Summon.confirmTicketQB(); lastQbAt = nowD end
								nextClickAt = nowD + 0.35; continue
							end
							local curText, curOpt = (textBox and textBox.Text or ""), (optFrame and optFrame.Visible or false)
							if curText ~= lastText or curOpt ~= lastOptVis then
								lastText, lastOptVis, nextClickAt = curText, curOpt, nowD + 0.22
							end
							if nowD < nextClickAt then continue end
							local ctl = string.lower(curText)
							if mode == "ticket" and (string.find(ctl, "not enough ticket", 1, true) or string.find(ctl, "don't have enough ticket", 1, true)) then
								outOfTickets = true
							end
							if curOpt and optFrame then
								local buttons, closeBtn, bestBtn, bestScore = {}, nil, nil, -1
								for _, name in ipairs({"Option1", "Option2", "Option3"}) do
									local b = optFrame:FindFirstChild(name)
									if b and b.Visible then
										local bt = _btnText(b)
										local l = string.lower(bt)
										local info = {name = name, btn = b, lower = l, disabled = _btnDisabled(b), cd = SB.Summon.parseCooldown(bt)}
										table.insert(buttons, info)
										if info.cd and not parsedCd then parsedCd = info.cd end
										local isCancel = string.find(l, "nevermind", 1, true) or string.find(l, "cancel", 1, true) or string.find(l, "bye", 1, true) or string.find(l, "close", 1, true) or string.find(l, "later", 1, true) or string.find(l, "no thanks", 1, true) or l == "no"
										if isCancel and not closeBtn then closeBtn = b end
										local isRobux = string.find(l, "robux", 1, true) ~= nil
										local isTicket = string.find(l, "ticket", 1, true) ~= nil
										if not isCancel and not isRobux then
											if mode == "free" and not isTicket then
												local isStrong = string.find(l, "free", 1, true) or string.find(l, "challenge", 1, true) or string.find(l, "start", 1, true) or string.find(l, "play", 1, true) or string.find(l, "summon", 1, true) or string.find(l, "spawn", 1, true) or string.find(l, "fight", 1, true) or string.find(l, "accept", 1, true) or string.find(l, "bring it", 1, true) or string.find(l, "stick bug", 1, true)
												local isConfirm = string.find(l, "yes", 1, true) or string.find(l, "sure", 1, true) or string.find(l, "okay", 1, true) or l == "ok" or string.find(l, "let's", 1, true) or string.find(l, "talk", 1, true)
												if isStrong or isConfirm then
													if info.disabled or info.cd then if isStrong then hitCd = true end
													else
														local sc = isStrong and (string.find(l, "free", 1, true) and 5 or 3) or 1
														if sc > bestScore then bestScore, bestBtn = sc, b end
													end
												end
											elseif mode == "ticket" then
												local isPay = isTicket or string.find(l, "50", 1, true) or string.find(l, "spend", 1, true) or string.find(l, "pay", 1, true) or string.find(l, "buy", 1, true)
												local isStart = string.find(l, "challenge", 1, true) or string.find(l, "start", 1, true) or string.find(l, "play", 1, true) or string.find(l, "summon", 1, true) or string.find(l, "spawn", 1, true) or string.find(l, "fight", 1, true) or string.find(l, "accept", 1, true) or string.find(l, "confirm", 1, true) or string.find(l, "yes", 1, true) or string.find(l, "sure", 1, true) or string.find(l, "okay", 1, true) or l == "ok"
												local isFree = string.find(l, "free", 1, true) ~= nil
												if isPay or isStart then
													if info.disabled then if isTicket then outOfTickets = true end
													elseif not (isFree and info.cd) then
														local sc = isTicket and 6 or (isPay and 4 or (isFree and 2 or 1))
														if sc > bestScore then bestScore, bestBtn = sc, b end
													end
												end
											end
										end
									end
								end
								if bestBtn and optClicks < 8 then
									optClicks += 1; _clickBtn(bestBtn, mode == "ticket"); nextClickAt = nowD + 0.5
								elseif hitCd or outOfTickets or optClicks >= 8 then
									if closeBtn then _clickBtn(closeBtn) elseif buttons[#buttons] then _clickBtn(buttons[#buttons].btn) end
									break
								else
									local fb = nil
									for _, info in ipairs(buttons) do
										local bad = string.find(info.lower, "robux", 1, true) or string.find(info.lower, "nevermind", 1, true) or string.find(info.lower, "bye", 1, true) or string.find(info.lower, "cancel", 1, true) or info.lower == "no"
										if mode == "free" then bad = bad or string.find(info.lower, "ticket", 1, true) end
										if not info.disabled and not info.cd and not bad then
											fb = info.btn
											if info.name == "Option2" or info.name == "Option1" then break end
										end
									end
									if fb and optClicks < 3 then optClicks += 1; _clickBtn(fb, mode == "ticket"); nextClickAt = nowD + 0.5
									else if closeBtn then _clickBtn(closeBtn) end; break end
								end
							elseif btnOverlay then
								_clickBtn(btnOverlay); nextClickAt = nowD + 0.25
							end
						end
					end
				end
				if not started and not hitCd and not outOfTickets and not ctx.cancelled then
					local wc = os.clock()
					while not ctx.cancelled and (os.clock() - wc) < 4.5 do
						if mode == "ticket" and (os.clock() - lastQbAt) >= 0.35 and SB.Summon.confirmTicketQB() then lastQbAt = os.clock() end
						if _isChallengeNowLive() then started = true; break end
						RunService.Heartbeat:Wait()
					end
				end
				SB.Store.setTicketConfirmWindow(nil)
				if started then
					if mode == "free" then
						SB.Store.freeCd = os.time() + cfg.spawnIntervalSec
						if t6 and t6.log then t6.log("Stick Bug Challenge started (Free / 2h)") end
					else
						local left = math.max(0, SB.Store.syncTicketRem(false) - 1)
						SB.Store.ticketRem = left
						SB.Store.ticketCd = os.time() + 10
						if t6 and t6.log then t6.log(string.format("Stick Bug Challenge started (Ticket, remaining: %d)", left)) end
						if left <= 0 then
							cfg.raw.spawnTickets = false
							if _G._AtlasSyncSbTicketUI then pcall(_G._AtlasSyncSbTicketUI, false) end
							if t6 and t6.log then t6.log("Stick Bug: Ticket spawns completed") end
						end
					end
				elseif mode == "free" then
					SB.Store.freeCd = parsedCd and math.min(parsedCd, os.time() + cfg.spawnIntervalSec) or (os.time() + (hitCd and cfg.spawnIntervalSec or 60))
				else
					SB.Store.ticketCd = os.time() + (outOfTickets and 300 or 45)
					if outOfTickets and t6 and t6.log then t6.log("Stick Bug: Out of tickets or option disabled") end
				end
				return true
			end

			-- 8) Totem Handler
			SB.Totems = {}
			function SB.Totems.clearAll(ctx, cfg)
				SB.Geo.scanTotems()
				local st = SB.Store.loot()
				for totem in t18.totems do
					if ctx.cancelled then return true end
					if typeof(totem) ~= "Instance" or not totem.Parent then
						t18.totems[totem] = nil
						continue
					end
					local tPos = SB.Geo.objPos(totem)
					local fieldName = tPos and v67(tPos) or nil
					if fieldName and t13[fieldName] then
						if cfg.smartTotemSkip then
							local taken, who = SB.Geo.isTotemTaken(fieldName, tPos)
							if taken then
								t6.status(nil, "Stick Bug: Skipping totem in " .. fieldName, who and ("(" .. who .. ")") or "")
								continue
							end
						end
						t6.status(nil, "Stick Bug: Destroying Totem in", fieldName)
						SB.Nav.toField(ctx, cfg, fieldName, tPos, "SB Totem " .. fieldName)
						local tStart, lastPos = os.clock(), tPos
						if st then st.activeUntil = math.max(st.activeUntil or 0, os.clock() + 18) end
						while not ctx.cancelled and totem.Parent and (os.clock() - tStart) < 180 do
							if not RunService.Heartbeat:Wait() then break end
							lastPos = SB.Geo.objPos(totem) or lastPos
							if st then st.activeUntil = math.max(st.activeUntil or 0, os.clock() + 18) end
							if HumanoidRootPart and not SB.Geo.inField(HumanoidRootPart.Position, fieldName, 8) then
								SB.Nav.toField(ctx, cfg, fieldName, lastPos, "SB Totem " .. fieldName)
								continue
							end
							v143("stickbug", {
								origin = lastPos, range = 14, loot = cfg.lootTt, loot2 = cfg.lootTt,
								ignoreprio = cfg.lootTt, ignoreheight = cfg.lootTt,
								ignoreconvert = true, ignoreavoidmobs = true, ignorestatus = true,
							})
						end
						if not totem.Parent and lastPos then
							SB.Loot.recordZone("totem", lastPos, 24, 16.0, fieldName)
						end
						if cfg.lootTt then
							SB.Loot.sweep(ctx, fieldName, 7.5, {stickbug = false, nymph = false, totem = true})
						end
					end
				end
				return false
			end

			-- Global exports (100% backward-compatible with UI & hooks)
			_G._AtlasResetSbTicketRem = function(val)
				SB.Store.ticketRem = math.max(1, math.floor(tonumber(val or SB.Config.read().ticketSpawns) or 1))
				SB.Store.ticketCd = nil
			end
			_G._AtlasRecordSbLootZone = SB.Loot.recordZone
			_G._AtlasSbLootOnSpawn = SB.Loot.onSpawn
			t3.stickbug = function()
				SB.Store.freeCd = nil
				SB.Store.ticketCd = nil
				SB.Store.syncTicketRem(false)
				t1:Cancel("stickbug", SB.Config.read().enabled, t1.task1, "cancelled", true)
			end

			-- 9) Finite State Machine Task Entry
			t1:Add("stickbug", function(ctx)
				local cfg = SB.Config.read()
				cfg.raw.circle, cfg.raw.orbitRadius, cfg.raw.orbitHeight, cfg.raw.orbitSpeed = false, nil, nil, nil
				local sbInfo = SB.Geo.getSbInfo()
				local liveSb, liveSbRoot = SB.Geo.findBoss()
				local picInst, picPos, picField = SB.Geo.findPicture()
				local active = SB.Geo.isInfoActive(sbInfo) or (liveSb ~= nil) or (picInst ~= nil) or SB.Geo.scanTotems()

				-- STATE: SUMMON
				if not active then
					local mode = SB.Summon.decideMode(cfg, os.time())
					if not mode then return end
					return SB.Summon.execute(ctx, cfg, mode)
				end

				-- Resolve initial field
				local fieldName = picField or SB.Geo.targetField(sbInfo, liveSbRoot)
				if not fieldName then
					local wf = os.clock()
					while not ctx.cancelled and not fieldName and (os.clock() - wf) < 2.5 do
						RunService.Heartbeat:Wait()
						sbInfo = SB.Geo.getSbInfo()
						liveSb, liveSbRoot = SB.Geo.findBoss()
						picInst, picPos, picField = SB.Geo.findPicture()
						fieldName = picField or SB.Geo.targetField(sbInfo, liveSbRoot)
					end
				end
				if not fieldName then return end
				if _G.AtlasRememberEventField then _G.AtlasRememberEventField("Stick Bug") end

				-- Initial TOTEM pass
				if cfg.totem and SB.Geo.scanTotems() then
					if SB.Totems.clearAll(ctx, cfg) then return true end
				end
				if v142(ctx, "Stick Bug") then return true end

				-- STATE: FIGHT -> SWEEP -> FINISH
				local tc = SB.Threats.newContext()
				local st = SB.Store.loot()
				local sbStart, lastActiveAt, lastField = os.clock(), os.clock(), fieldName
				local usedRawMove = false
				local function _stopRaw()
					if usedRawMove then
						usedRawMove = false
						if Humanoid and Humanoid.Parent then pcall(function() Humanoid:Move(Vector3.zero, false) end) end
					end
				end

				SB.Nav.toField(ctx, cfg, lastField, picPos, "Stick Bug " .. lastField)
				t6.status(nil, "Stick Bug Challenge in", lastField)

				local okSb, errSb = pcall(function()
					while not ctx.cancelled and (os.clock() - sbStart) < 600 do
						if not RunService.Heartbeat:Wait() then break end
						cfg = SB.Config.read()
						local allow = {stickbug = cfg.lootSb, nymph = cfg.lootNm, totem = cfg.lootTt}
						local curInfo = SB.Geo.getSbInfo()
						local sbModel, sbRoot = SB.Geo.findBoss()
						local curPic, curPicPos, curPicField = SB.Geo.findPicture()
						local hasTotem = cfg.totem and SB.Geo.scanTotems()
						local nowT = os.clock()

						if SB.Geo.isInfoActive(curInfo) or sbModel ~= nil or curPic ~= nil or hasTotem then
							lastActiveAt = nowT
						elseif (nowT - lastActiveAt) > 2.5 then
							break
						end

						-- Transition -> TOTEM
						if hasTotem then
							SB.Store.setDodgeOwner(false); _stopRaw()
							SB.Totems.clearAll(ctx, cfg)
							continue
						end

						-- Update Stick Bug & 2D target burst trackers
						if st then
							st.activeUntil = math.max(st.activeUntil or 0, nowT + 20)
							st.lastField = lastField
							if sbRoot and sbRoot.Parent then
								local sp = sbRoot.Position
								if st.lastSbPos and (sp - st.lastSbPos).Magnitude > 32 then
									SB.Loot.recordZone("stickbug", st.lastSbPos, 28, 15.0, lastField)
								end
								st.lastSbPos, st.lastSbAt = sp, nowT
							elseif st.lastSbPos and (nowT - (st.lastSbAt or 0)) <= 1.5 then
								SB.Loot.recordZone("stickbug", st.lastSbPos, 28, 15.0, lastField)
								st.lastSbAt = 0
							end
							if curPicPos then
								st.lastPicPos, st.lastPicAt = curPicPos, nowT
							elseif st.lastPicPos and (nowT - (st.lastPicAt or 0)) <= 1.5 then
								SB.Loot.recordZone("stickbug", st.lastPicPos, 24, 14.0, lastField)
								st.lastPicAt = 0
							end
						end

						-- Transition -> TRAVEL / SWEEP on field change
						local nextField = curPicField or SB.Geo.targetField(curInfo, sbRoot)
						if nextField and nextField ~= lastField then
							SB.Store.setDodgeOwner(false); _stopRaw()
							local burstPos = (st and st.lastSbPos) or (HumanoidRootPart and HumanoidRootPart.Position)
							if burstPos then SB.Loot.recordZone("stickbug", burstPos, 32, 16.0, lastField) end
							if allow.stickbug or allow.nymph or allow.totem then
								SB.Loot.sweep(ctx, lastField, 8.5, allow)
							end
							lastField = nextField
							if st then st.lastField, st.sweepDirX, st.sweepDirZ = nextField, 0, 0 end
							t6.status(nil, curPic and ("Stick Bug: 2D target in " .. nextField) or ("Chasing Stick Bug to " .. nextField))
							SB.Nav.toField(ctx, cfg, nextField, curPicPos, "Stick Bug " .. nextField)
							continue
						elseif HumanoidRootPart and not SB.Geo.inField(HumanoidRootPart.Position, lastField, 10) then
							SB.Store.setDodgeOwner(false); _stopRaw()
							SB.Nav.toField(ctx, cfg, lastField, curPicPos, "Stick Bug " .. lastField)
							continue
						end

						-- Consumables
						local useStingers = cfg.combat.stingers and cfg.combat.stingers2 and cfg.combat.stingers2["Stick Bug"]
						local useStarSaw = cfg.combat.starsaw and cfg.combat.starsaw2 and cfg.combat.starsaw2["Stick Bug"]
						if useStingers or useStarSaw or cfg.oil then
							u140({Skip = true, Stingers = useStingers, StarSaw = useStarSaw, Oil = cfg.oil})
						end

						-- Sense threats & targets
						local myPos = HumanoidRootPart and HumanoidRootPart.Position or Vector3.zero
						local hasB, fp, halfX, halfZ, groundY = SB.Geo.fieldBounds(lastField, 3)
						local bnd = {has = hasB, fp = fp, halfX = halfX, halfZ = halfZ}
						SB.Threats.scan(tc, cfg, myPos, nowT, groundY, lastField)
						local anchorPos, anchorMinR, anchorMaxR = SB.Threats.pickAnchor(curPicPos, tc, myPos, cfg)

						local lootCand = (allow.stickbug or allow.nymph or allow.totem) and SB.Loot.pickNext(myPos, lastField, allow, {
							maxR = 60,
							safetyFn = function(tp)
								if hasB and (math.abs(tp.X - fp.X) > halfX or math.abs(tp.Z - fp.Z) > halfZ) then return false end
								return SB.Threats.clearance(tp, tc, bnd, cfg) > 1.5
							end,
						}) or nil
						local tokTarget = cfg.tokenPriority and SB.Threats.pickCombatToken(myPos, 54, tc, bnd, cfg, anchorPos, anchorMaxR) or nil
						local flameTarget = (not lootCand and not curPicPos and not tokTarget and _G._AtlasFindSafeCombatFlame)
							and _G._AtlasFindSafeCombatFlame(myPos, 44, lastField, function(tp)
								if hasB and (math.abs(tp.X - fp.X) > halfX or math.abs(tp.Z - fp.Z) > halfZ) then return false end
								return SB.Threats.clearance(tp, tc, bnd, cfg) > 1.5
							end, anchorPos, anchorMaxR) or nil

						local goalPos = (lootCand and lootCand.pos) or tokTarget or curPicPos or flameTarget or anchorPos or (hasB and fp or nil)
						local curClear = SB.Threats.clearance(myPos, tc, bnd, cfg)
						local outsideAggro = (anchorPos ~= nil and anchorMaxR > 0 and ((myPos - anchorPos).Magnitude > anchorMaxR))

						if curPicPos and curClear >= math.min(3.5, cfg.dodgeTrigger * 0.7) then
							SB.Threats.tryPlacePicSprinkler(tc, cfg, curPicPos, nowT)
						end

						-- Action selection: DODGE > DIRECT LOOT ARC > v143 COMBAT
						if (curClear < cfg.dodgeTrigger or outsideAggro) and Humanoid and Humanoid.Health > 0 then
							local dx, dz = SB.Threats.steer(myPos, goalPos, tc, bnd, cfg, anchorPos, anchorMinR, anchorMaxR)
							if dx and dz then
								SB.Store.setDodgeOwner(true, nowT)
								Humanoid:Move(Vector3.new(dx, 0, dz), false)
								usedRawMove = true
							else
								SB.Store.setDodgeOwner(false); _stopRaw()
							end
						elseif lootCand and Humanoid and Humanoid.Health > 0 then
							local lx, lz = SB.Geo.clampXZ(lootCand.pos, hasB, fp, halfX, halfZ)
							local lGoal = Vector3.new(lx, myPos.Y, lz)
							local ldx, ldz = lx - myPos.X, lz - myPos.Z
							local ldm = math.sqrt(ldx * ldx + ldz * ldz)
							if ldm > 0.5 then
								local nx, nz
								if SB.Threats.isPathSafe(myPos, lGoal, tc, bnd, cfg, 0.0) then
									nx, nz = ldx / ldm, ldz / ldm
								else
									nx, nz = SB.Threats.steer(myPos, lGoal, tc, bnd, cfg, anchorPos, anchorMinR, anchorMaxR)
								end
								if nx and nz then
								if st then st.sweepDirX, st.sweepDirZ = nx, nz end
								SB.Store.setDodgeOwner(true, nowT)
								Humanoid:Move(Vector3.new(nx, 0, nz), false)
								usedRawMove = true
								if t6 and t6.status then
									local lbl = (lootCand.kind == "totem" and "Stick Bug: Totem loot in ") or (lootCand.kind == "nymph" and "Stick Bug: Nymph loot in ") or "Stick Bug: Boss loot in "
									t6.status(nil, lbl .. lastField)
								end
								end
							end
						else
							SB.Store.setDodgeOwner(false); _stopRaw()
							local sbAvoid = {}
							for k, v in t18.avoid do
								if typeof(k) == "Vector3" or (typeof(k) == "Instance" and k.Parent and k:IsA("BasePart")) then sbAvoid[k] = v end
							end
							for i = 1, #tc.bosses do sbAvoid[tc.bosses[i].pos] = tc.bosses[i].r end
							for i = 1, #tc.nymphs do sbAvoid[tc.nymphs[i].pos] = tc.nymphs[i].r end
							for i = 1, #tc.traps do sbAvoid[tc.traps[i].pos] = tc.traps[i].r end
							for i = 1, #tc.spinners do sbAvoid[tc.spinners[i].part] = tc.spinners[i].halfW + math.max(1.5, cfg.spinnerPad * 0.72) end
							local opts = {
								loot = allow.stickbug, loot2 = allow.stickbug, ignoreprio = true, ignoreheight = false,
								avoid = sbAvoid, ignoreconvert = true, ignoreavoidmobs = true, ignorestatus = true,
							}
							if curPicPos and (not tokTarget or (tokTarget - myPos).Magnitude > 22) then
								local px, pz = SB.Geo.clampXZ(curPicPos, hasB, fp, halfX, halfZ)
								opts.origin, opts.range = Vector3.new(px, curPicPos.Y, pz), 14
								if t6 and t6.status then t6.status(nil, "Stick Bug: Farming 2D model in", lastField) end
							elseif tokTarget then
								local tx, tz = SB.Geo.clampXZ(tokTarget, hasB, fp, halfX, halfZ)
								opts.origin, opts.range = Vector3.new(tx, tokTarget.Y, tz), 12
							elseif flameTarget then
								local fx, fz = SB.Geo.clampXZ(flameTarget, hasB, fp, halfX, halfZ)
								opts.origin, opts.range = Vector3.new(fx, flameTarget.Y, fz), 7
								if t6 and t6.status then t6.status(nil, "Stick Bug: Flame (Scythe) in", lastField) end
							elseif anchorPos then
								local ax, az = SB.Geo.clampXZ(anchorPos, hasB, fp, halfX, halfZ)
								opts.origin, opts.range = Vector3.new(ax, anchorPos.Y, az), math.max(14, anchorMaxR - 2)
							end
							v143("stickbug", opts)
						end
					end
				end)

				-- Guaranteed teardown on any exit path
				SB.Store.setDodgeOwner(false)
				SB.Store.setTicketConfirmWindow(nil)
				_stopRaw()
				if not okSb then warn("[AtlasStickBug] error: " .. tostring(errSb)) end

				-- STATE: FINAL SWEEP -> FINISH
				cfg = SB.Config.read()
				local endBurst = (st and st.lastSbPos) or (HumanoidRootPart and HumanoidRootPart.Position)
				if endBurst then SB.Loot.recordZone("stickbug", endBurst, 34, 18.0, lastField) end
				if cfg.lootSb or cfg.lootNm or cfg.lootTt then
					SB.Loot.sweep(ctx, lastField, 10.0, {stickbug = cfg.lootSb, nymph = cfg.lootNm, totem = cfg.lootTt})
				end
				if _G.AtlasReturnEventField then _G.AtlasReturnEventField("Stick Bug", "Challenge finished") end
				return true
			end, nil, "stickbug")
		end
