-- [AtlasV2 Module] 03_tasks/06_field_and_farming.luau
-- Domain: tasks | Orig Lines: 38770-44512 | Combo Coconut, Follow, Boosted Field, Field Winds, Guiding, Beacon, Snail, Convert, Mask, Precise, Showers, Meteors, Duped, Petals, Boost/Inspire, Lobs, Tokens, Leaves, Flower
		t1:Add("combococonutfield", function(p435)
			local combococonut = t18.combococonut
			local v2969
			local v2970
			for k, v in combococonut do
				if p435.cancelled then
					return true
				end
				if not v.Field then
					v.Field = v67(k)
					if not v.Field then
						combococonut[k] = nil
						continue
					end
				end
				for k2 in t13 do
					if k2 ~= v.Field and not (k2 == "Stump Field" and v137("StumpSnail") or k2 == "Coconut Field" and v137("CoconutCrab") or k2 == "Mountain Top Field" and t18.mondo) then
						local Position2 = workspace.FlowerZones[k2].Position
						local v2975 = Position2.X - HumanoidRootPart.Position.X
						local v2976 = Position2.Z - HumanoidRootPart.Position.Z
						local v2977 = v2975 * v2975 + v2976 * v2976
						if not v2969 or v2977 < v2970 then
							v2969 = k2
							v2970 = v2977
						end
					end
				end
			end
			if not v2969 then
				if not found then
					t1.tasks.combococonutfield = nil
				end
				return
			end
			if v2969 ~= u65 then
				v123(v2969)
			end
			p435.combofield = true
			return "farm"
		end, nil, "combococonutfield")
		t1:Add("follow", function(p436)
			if not t2.followfield or not t2.following then
				local v2978 = workspace:FindFirstChild(t12.misc.follow)
				if v2978 then
					local v2979 = v67(v2978.HumanoidRootPart.Position)
					if v2979 and v2979 ~= t2.followfield and (not t12.misc.followfieldsbl or not t12.misc.followfieldsbl[v2979]) then
						t2.followfield = v2979
					end
				end
			end
			if t2.followfield then
				if not t12.misc.sprinkleronly or t18.sprinklers ~= t2.followfield then
					if t2.followfield ~= u65 then
						v123(t2.followfield)
					end
					t6.status(true, "Following player in", t2.followfield)
					return "farm"
				end
				if t12.misc.sprinkleronly then
					p436.ignoresprinklers = true
				end
			end
		end, nil, "follow")
		u114 = function(p437, p438)
			local combo = p437.combo
			local combo2 = p438.combo
			if combo == combo2 then
				if p437.field == t12.autofarm.field1 then
					combo += 4
				elseif p437.field == "Pepper Patch" or p437.field == "Coconut Field" or p437.field == "Pine Tree Forest" then
					combo += 3
				elseif p437.field == "Rose Field" then
					combo += 2
				elseif p437.field == "Strawberry Field" then
					combo += 1
				end
				if p438.field == t12.autofarm.field1 then
					combo2 += 4
				elseif p438.field == "Pepper Patch" or p438.field == "Coconut Field" or p438.field == "Pine Tree Forest" then
					combo2 += 3
				elseif p438.field == "Rose Field" then
					combo2 += 2
				elseif p438.field == "Strawberry Field" then
					combo2 += 1
				end
			end
			return combo > combo2
		end
		t1:Add("boostedfield", function()
			if not t12.toys.enabled then
				return
			end
			local t189 = {}
			for k in t13 do
				if t12.boosters.fieldsbl and t12.boosters.fieldsbl[k] then
					continue
				end
				if not (k == "Stump Field" and v137("StumpSnail") or k == "Coconut Field" and v137("CoconutCrab") or k == "Mountain Top Field" and not not t18.mondo) then
					local v2984, v2985 = u60(BuffTile.GetBuffInfo, k .. " Boost")
					if v2985 and t12.boosters.min <= v2985 then
						table.insert(t189, {
							field = k,
							combo = v2985,
							start = v2984
						})
					end
				end
			end
			table.sort(t189, u114)
			local v2986 = t189[1]
			if not v2986 then
				return
			end
			if v2986.field ~= u65 then
				v123(v2986.field, true)
			end
			t6.status(true, "Farming", v2986.field, "with +" .. v2986.combo * 100, "% pollen")
			return "farm"
		end, nil, "boostedfield")
		t1:Add("fieldwinds", function()
			if not t12.toys.enabled then
				return
			end
			local t190 = {}
			for k in t13 do
				if not (not not t12.toys.windsfieldsbl and t12.toys.windsfieldsbl[k] or k == "Stump Field" and v137("StumpSnail") or k == "Coconut Field" and v137("CoconutCrab") or k == "Mountain Top Field" and not not t18.mondo) then
					local v2989, v2990 = u60(BuffTile.GetBuffInfo, k .. " Winds")
					if v2990 then
						table.insert(t190, {
							field = k,
							combo = v2990,
							start = v2989
						})
					end
				end
			end
			table.sort(t190, u114)
			local v2991 = t190[1]
			if not v2991 then
				return
			end
			if v2991.field ~= u65 then
				v123(v2991.field, true)
			end
			t6.status(true, "Farming", v2991.field, "with", v2991.combo .. "x winds")
			return "farm"
		end, nil, "fieldwinds")
		t1:Add("guiding", function(p439)
			local guiding = t18.guiding
			local v2993
			local Field
			local v2995
			for k, v in guiding do
				if p439.cancelled then
					return true
				end
				v2993 = true
				local Position2 = k.Position
				if not v.Field then
					v.Field = v67(Position2)
					if not v.Field then
						guiding[k] = nil
						continue
					end
				end
				if not (not not t12.autofarm.guidingfieldsbl and t12.autofarm.guidingfieldsbl[v.Field] or v.Field == "Stump Field" and v137("StumpSnail") or v.Field == "Coconut Field" and v137("CoconutCrab") or v.Field == "Mountain Top Field" and not not t18.mondo) then
					local v2999 = Position2.X - HumanoidRootPart.Position.X
					local v3000 = Position2.Z - HumanoidRootPart.Position.Z
					local v3001 = v2999 * v2999 + v3000 * v3000
					if not Field or v3001 < v2995 then
						Field = v.Field
						v2995 = v3001
					end
				end
			end
			if Field then
				if Field ~= u65 then
					v123(Field, true)
				end
				t6.status(true, "Farming guiding star in", Field)
				return "farm"
			end
			if not v2993 then
				t1.tasks.guiding = nil
			end
		end, nil, "guiding")
		t1:Add("gummybeacon", function()
			local gummybeacon = t18.gummybeacon
			if t12.beesmas.gummybeacon3 and t12.beesmas.gummybeacon3[gummybeacon] then
				t1.tasks.gummybeacon = nil
				return
			end
			if gummybeacon ~= u65 then
				v123(gummybeacon, true)
			end
			t6.status(true, "Farming gummy siege in", gummybeacon)
			return "farm"
		end, nil, "gummybeacon")
		local u3003
		local function _snailCanInterrupt(label)
			local lst = t12 and t12.combat and t12.combat.snailInterrupts
			if type(lst) ~= "table" then
				return label ~= "Toys"
			end
			return lst[label] == true
		end
		local function _snailNeedsBalloonRefresh()
			if not (t12.combat and t12.combat.snailRefreshBalloon) then return false end
			if t18 and t18._snailBalloonRefreshCd and os.clock() < t18._snailBalloonRefreshCd then return false end
			if t18 and t18._lastBalloonConvertAt and (os.clock() - t18._lastBalloonConvertAt) < 90 then return false end
			if u60(ClientStatCache.Get, nil, "HiveBalloon") then return false end
			if not (_G._AtlasHasBuoyantBee and _G._AtlasHasBuoyantBee()) then return false end
			local leftSec = _G._AtlasGetBalloonBlessingLeft and _G._AtlasGetBalloonBlessingLeft() or nil
			if leftSec == nil then return false end
			return leftSec > 0 and leftSec <= 600 -- Active buff with <= 10 min left (50+ min elapsed)
		end
		local function _snailInterruptReady()
			if _snailCanInterrupt("Meteor Shower") and t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors then
				return "meteor"
			end
			if _snailCanInterrupt("Balloon Refresh (<=10m)") and _snailNeedsBalloonRefresh() then
				return "balloon"
			end
			if _snailCanInterrupt("Claim Quests") and t1.tasks and t1.tasks.claimquests then
				return "claimquests"
			end
			if _snailCanInterrupt("Bosses") and t1.tasks and (t1.tasks.mondo or t1.tasks.vicious or t1.tasks.crab or t1.tasks.tunnelbear or t1.tasks.kingbeetle) then
				return "boss"
			end
			if _snailCanInterrupt("Planters") and t1.tasks and t1.tasks.planters then
				return "planters"
			end
			if _snailCanInterrupt("Toys") and t1.tasks and (t1.tasks.toys or t1.tasks.wealthclock) then
				return "toys"
			end
			return nil
		end
		local function v3004(p440)
			-- If a Hive Balloon already exists and needs converting, yield cleanly to Hive instead of running to Stump Field
			if t12.combat and t12.combat.snailRefreshBalloon and t12.convert and t12.convert.balloon and u60(ClientStatCache.Get, nil, "HiveBalloon") then
				local _bbLeftNow = _G._AtlasGetBalloonBlessingLeft and _G._AtlasGetBalloonBlessingLeft() or nil
				local _convThr = math.clamp(tonumber(t12.convert.balloonat) or 30, 1, 59) * 60
				if _bbLeftNow ~= nil and _bbLeftNow > 0 and _bbLeftNow <= _convThr then
					if t18 and (not t18._lastBalloonConvertAt or (os.clock() - t18._lastBalloonConvertAt) >= 15) then
						u3003 = os.clock() + 5
						return true
					end
				end
			end
			if _snailCanInterrupt("Balloon Refresh (<=10m)") and _snailNeedsBalloonRefresh() then
				t6.status(true, "Refreshing Balloon Blessing (Dandelion Field)")
				v123("Dandelion Field", true)
				local rfStart = os.clock()
				local gotBalloon = false
				while not p440.cancelled and (os.clock() - rfStart < 90) do
					if _snailCanInterrupt("Meteor Shower") and t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors then
						return true
					end
					if u60(ClientStatCache.Get, nil, "HiveBalloon") then
						gotBalloon = true
						break
					end
					RunService.Heartbeat:Wait()
					v143("stumpsnail", {ignoremask = false, ignoremats = true, ignoreavoidmobs = true})
				end
				if t18 then
					t18._snailBalloonRefreshCd = os.clock() + (gotBalloon and 120 or 180)
				end
				if gotBalloon then
					-- Hand off directly to convert at Hive; do NOT walk to Stump Field just to get pulled back!
					t6.status(true, "Balloon ready — converting at Hive before Stump Snail")
					u3003 = os.clock() + 6
					return true
				end
			end
			t6.status(true, "Killing Stump Snail")
			if v142(p440, "Stump Snail") then
				return true
			end
			v123("Stump Field")
			if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p440) then
				return true
			end
			if v67(HumanoidRootPart.Position) ~= "Stump Field" and (not v132(p440, Position, "Stump Field") or v67(HumanoidRootPart.Position) ~= "Stump Field") then
				return true
			end
			local function _findSnailTarget(waitSec)
				local deadline = os.clock() + (waitSec or 5)
				while not p440.cancelled do
					local bestM, bestHrp = nil, nil
					if t18 and t18.stumpsnail then
						for m in t18.stumpsnail do
							if typeof(m) == "Instance" and m.Parent then
								local tVal = m:FindFirstChild("Target")
								local mHrp = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
								if mHrp and tVal and tVal.Value and tVal.Value.Name == LocalPlayer.Name then
									bestM, bestHrp = m, mHrp
									break
								end
							else
								t18.stumpsnail[m] = nil
							end
						end
					end
					if not bestM then
						local monsters = workspace:FindFirstChild("Monsters")
						if monsters then
							local myPos = HumanoidRootPart and HumanoidRootPart.Position
							local bestD = math.huge
							local fallbackM, fallbackHrp = nil, nil
							for _, m in ipairs(monsters:GetChildren()) do
								if string.find(m.Name, "Stump Snail", 1, true) then
									local mHrp = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
									local tVal = m:FindFirstChild("Target")
									if mHrp then
										if tVal and tVal.Value and tVal.Value.Name == LocalPlayer.Name then
											bestM, bestHrp = m, mHrp
											break
										elseif myPos and (not tVal or not tVal.Value) then
											local d = (mHrp.Position - myPos).Magnitude
											if d < 95 and d < bestD then
												bestD = d
												fallbackM, fallbackHrp = m, mHrp
											end
										end
									end
								end
							end
							if not bestM and fallbackM then
								bestM, bestHrp = fallbackM, fallbackHrp
							end
						end
					end
					if bestM and bestHrp then
						if t18 and t18.stumpsnail then
							t18.stumpsnail[bestM] = true
							t18.snailold = { bestM, bestHrp }
						end
						return bestM, bestHrp
					end
					if os.clock() >= deadline or not RunService.Heartbeat:Wait() then
						break
					end
				end
				return nil, nil
			end
			local v3005, snailHrp = _findSnailTarget(5)
			if not v3005 then
				if not p440.cancelled then
					u3003 = os.clock() + 30
				end
				return true
			end
			local function _getSnailRadius(model)
				local ok, sz = pcall(function() return model:GetExtentsSize() end)
				if ok and sz then
					return math.clamp(math.max(sz.X, sz.Z) * 0.5 + 3.0, 14, 24)
				end
				return 18.5
			end
			local snailKeepR = _getSnailRadius(v3005)
			_G._AtlasSnailKeepR = snailKeepR
			local fzFolderS = workspace:FindFirstChild("FlowerZones")
			local stumpZone = fzFolderS and fzFolderS:FindFirstChild("Stump Field") or nil
			local stumpFP = stumpZone and stumpZone:IsA("BasePart") and stumpZone.Position or nil
			local stumpHX = stumpZone and stumpZone:IsA("BasePart") and math.max(stumpZone.Size.X * 0.5 - 2, 1) or 0
			local stumpHZ = stumpZone and stumpZone:IsA("BasePart") and math.max(stumpZone.Size.Z * 0.5 - 2, 1) or 0
			local function _inStump(pt)
				if not stumpFP then return true end
				return math.abs(pt.X - stumpFP.X) <= stumpHX and math.abs(pt.Z - stumpFP.Z) <= stumpHZ
			end
			local function _canSnailPreciseMarks()
				if not (_G._AtlasCountPreciseBees and _G._AtlasGetBuffStackAndLeft) then return false end
				local totalP, giftedP = _G._AtlasCountPreciseBees()
				if totalP <= 6 or giftedP < 4 then return false end
				local pStacks, pLeft = _G._AtlasGetBuffStackAndLeft("Precision", 60)
				return pStacks >= 10 and pLeft >= 35
			end
			local function _pickSnailPreciseMark(hrpPos, sPos, canTank)
				if not (t18 and t18.precise) then return nil end
				local nowT = os.clock()
				local bestPos, bestDSq = nil, math.huge
				local beeAggroR = 40
				for k, v in t18.precise do
					if type(v) == "table" and not v.Touched and v.Field == "Stump Field" and typeof(v.Position) == "Vector3" then
						if (not v.End or v.End > nowT) and not (t18.collected and t18.collected[k]) then
							local mp = v.Position
							local dSnail = (Vector3.new(mp.X - sPos.X, 0, mp.Z - sPos.Z)).Magnitude
							-- Stand in Precise Mark ONLY while bees still aggro the Snail (stay within bee aggro radius)
							if dSnail <= beeAggroR and (canTank or dSnail >= (snailKeepR - 1.0)) and _inStump(mp) then
								local dx, dz = mp.X - hrpPos.X, mp.Z - hrpPos.Z
								local dSq = dx * dx + dz * dz
								if dSq < bestDSq then
									bestDSq = dSq
									bestPos = mp
								end
							end
						end
					end
				end
				return bestPos
			end
			local function _pickSnailCombatToken(hrpPos, sPos, canTank, nowT)
				local tokens = t18 and t18.combattokens
				if not tokens then return nil, nil end
				local bestPos, bestName, bestScore = nil, nil, -math.huge
				for id, info in tokens do
					if not info or not info.pos or (info.exp and nowT > info.exp) then
						tokens[id] = nil
					else
						local tp = info.pos
						if math.abs(tp.Y - hrpPos.Y) <= 14 and _inStump(tp) then
							local dSnail = (Vector3.new(tp.X - sPos.X, 0, tp.Z - sPos.Z)).Magnitude
							local allowed = (dSnail <= 44) and (canTank or dSnail >= snailKeepR)
							if allowed then
								local d = (tp - hrpPos).Magnitude
								local sc = (info.prio or 6) * 4.0 / (d * 0.08 + 1.0)
								if sc > bestScore then
									bestScore = sc
									bestPos = tp
									bestName = info.name
								end
							end
						end
					end
				end
				return bestPos, bestName
			end
			local t191 = {
				ignoremask = true,
				ignoremats = true,
				ignoreavoidmobs = true
			}
			local lastIntCheck = os.clock()
			local lastBeeCheck = 0
			local cachedCanPrecise = false
			while not p440.cancelled do
				if not (v3005 and v3005.Parent) then
					break
				end
				if not (snailHrp and snailHrp.Parent) then
					v3005, snailHrp = _findSnailTarget(0.25)
					if not (v3005 and snailHrp) then break end
					snailKeepR = _getSnailRadius(v3005)
					_G._AtlasSnailKeepR = snailKeepR
				end
				local nowI = os.clock()
				if nowI - lastIntCheck >= 1.5 then
					lastIntCheck = nowI
					local intr = _snailInterruptReady()
					if intr then
						_G._AtlasSnailTankToken = false
						t6.status(true, "Stump Snail yielding for", intr)
						return true
					end
				end
				if nowI - lastBeeCheck >= 0.8 then
					lastBeeCheck = nowI
					cachedCanPrecise = _canSnailPreciseMarks()
				end
				if not RunService.PreRender:Wait() then
					break
				end
				local hrpPos = HumanoidRootPart and HumanoidRootPart.Position
				local sPos = snailHrp.Position
				local hpPct = (Humanoid and Humanoid.MaxHealth > 0) and (Humanoid.Health / Humanoid.MaxHealth) or 0
				local canTank = hpPct > 0.40
				local goalPos, goalLabel, isTanking = nil, nil, false
				if hrpPos and Humanoid and Humanoid.Health > 0 then
					-- 1) Combat tokens (allowed to step inside danger zone if HP > 40%)
					local tokPos, tokNm = _pickSnailCombatToken(hrpPos, sPos, canTank, nowI)
					if tokPos then
						goalPos = tokPos
						goalLabel = tokNm and ("Token: " .. tokNm) or "Combat Token"
						local dS = (Vector3.new(tokPos.X - sPos.X, 0, tokPos.Z - sPos.Z)).Magnitude
						isTanking = canTank and (dS < snailKeepR)
					end
					-- 2) Precise Marks (ONLY if Precision==10, Precise>6, Gifted>=4, >=35s left, and inside bee aggro range)
					if not goalPos and cachedCanPrecise then
						local pmPos = _pickSnailPreciseMark(hrpPos, sPos, canTank)
						if pmPos then
							goalPos = pmPos
							goalLabel = "Precise Mark"
						end
					end
					-- 3) Free time: stand in flames / smart Dark Scythe flame extension
					if not goalPos and _G._AtlasFindSafeCombatFlame then
						local flPos, hasScythe = _G._AtlasFindSafeCombatFlame(hrpPos, 48, "Stump Field", function(pt)
							if not _inStump(pt) then return false end
							local dS = (Vector3.new(pt.X - sPos.X, 0, pt.Z - sPos.Z)).Magnitude
							return dS <= 42 and (canTank or dS >= snailKeepR)
						end, sPos, 42)
						if flPos then
							goalPos = flPos
							goalLabel = hasScythe and "Flame (Scythe)" or "Flame Buff"
						end
					end
				end
				_G._AtlasSnailTankToken = isTanking
				if goalPos and hrpPos and Humanoid and Humanoid.Parent then
					local dx, dz = goalPos.X - hrpPos.X, goalPos.Z - hrpPos.Z
					local d = math.sqrt(dx * dx + dz * dz)
					if d > 0.7 then
						Humanoid:Move(Vector3.new(dx / d, 0, dz / d), false)
						if goalLabel then
							t6.status(true, "Killing Stump Snail", goalLabel)
						end
					else
						Humanoid:Move(Vector3.zero, false)
					end
					continue
				end
				v143("stumpsnail", t191)
			end
			_G._AtlasSnailTankToken = false
			return true
		end
		t3.snail = function()
			u3003 = nil
			t1:Cancel("stumpsnail", t12.combat.snail, t1.task1, "cancelled", true)
		end
		t1:Add("stumpsnail", function(p441)
			if u3003 and os.clock() < u3003 then
				return
			end
			if u108 < 10 then
				u3003 = os.clock() + 300
				return
			end
			u3003 = nil
			local v3008 = u60(ClientStatCache.Get)
			local v3009 = u60(ClientMonsterTools.GetMonsterCooldownReduction)
			local RespawnCooldown = t11.MonsterTypes[u60(ClientMonsterTools.GetSpawner, "StumpSnail").MonsterType.Value].Stats.RespawnCooldown
			local StumpSnail = v3008.MonsterTimes.StumpSnail
			local v3012
			if StumpSnail then
				local v3013 = v3009 and RespawnCooldown *(1 - v3009) or RespawnCooldown
				local v3014 = os.time()- StumpSnail
				if v3014 < v3013 then
					v3012 = v3013 - v3014
				end
			end
			if v3012 then
				u3003 = os.clock() + v3012
				return
			end
			if v3004(p441) then
				return true
			end
			u3003 = os.clock() + 300
		end, nil, "stumpsnail")
		local _lastAutoPlanterFieldsRefresh = 0
		t1:Add("planterfield", function()
			local v3015 = debug.getupvalue(CheckForNearbyHarvestablePlanters, 1)
			t18._planterFarmCtx = nil
			if t12.planters.method == "Nectar" then
				local nectarCfg = t12.planters.nectar or {}
				if nectarCfg.farmfieldsauto == true and _G._AtlasRefreshPlanterFarmFields then
					local _nowPf = os.clock()
					if (_nowPf - _lastAutoPlanterFieldsRefresh) >= 1.5 then
						_lastAutoPlanterFieldsRefresh = _nowPf
						pcall(_G._AtlasRefreshPlanterFarmFields)
					end
				end
				local filterTbl = (type(nectarCfg.farmfields) == "table" and next(nectarCfg.farmfields) ~= nil) and nectarCfg.farmfields or nil
				local bestV, bestFld = nil, nil
				for _, v in ipairs(v3015) do
					local g = tonumber(v and v.GrowthPercent) or 0
					if v and v.IsMine and v.Active ~= false and not v.Collected and g < 0.999 and (not v.PotModel or v.PotModel.Parent) then
						local fld = v67(v.Pos)
						if fld and (not filterTbl or filterTbl[fld] == true) then
							bestV, bestFld = v, fld
							break
						end
					end
				end
				if bestV and bestFld then
					if nectarCfg.farmplanterradiuson == true and bestV.Pos then
						t18._planterFarmCtx = {
							origin = bestV.Pos,
							range = math.clamp(tonumber(nectarCfg.farmplanterradius) or 30, 15, 60),
							_planterFarmRadius = true,
						}
					end
					if bestFld ~= u65 then
						v123(bestFld, true)
					end
					t6.status(true, "Farming", bestFld, "(" .. tostring(bestV.Type) .. ")")
					return "farm"
				end
			else
				local planter = t12.planters.manual.planter1.planter
				for _, v in ipairs(v3015) do
					if v.IsMine and v.GrowthPercent < 1 then
						local v3022 = t20[v.Type]
						if not v3022 or v3022.DisplayName ~= planter then
							continue
						end
						local v3023 = v67(v.Pos)
						if v3023 ~= u65 then
							v123(v3023, true)
						end
						t6.status(true, "Farming", v3023, "(" .. v3022.DisplayName .. ")")
						return "farm"
					end
				end
			end
		end, nil, "planterfield")
		local _origQuestsPrio = nil
		local _origQuestsPrioP = nil
		local function _applyQuestPriority()
			if not (t1 and t1.priority and t1.queue) then return end
			if not _origQuestsPrio then _origQuestsPrio = t1.priority.quests or 45 end
			if not _origQuestsPrioP then _origQuestsPrioP = t1.priority.questspriority or 29 end
			local pfq = (t12.autoquest and t12.autoquest.prioritizeFarmQuest == true)
			if pfq then
				-- Place strictly ABOVE Snowflakes and regular Auto Farm (setfield / movetofield),
				-- strictly BELOW bosses / rare / events / sprouts / puffshrooms / mobs / planters!
				local sfPrio = t1.priority.snowflakes or t1.priority.setfield or 47
				local floorPrio = math.max(
					t1.priority.crab or 0,
					t1.priority.tunnelbear or 0,
					t1.priority.kingbeetle or 0,
					t1.priority.rare or 0,
					t1.priority.mondo or 0,
					t1.priority.vicious or 0,
					t1.priority.commando or 0,
					t1.priority.stickbug or 0,
					t1.priority.snowbear or 0,
					t1.priority.roboparty or 0,
					t1.priority.meteorshower or 0,
					t1.priority.fireflies or 0,
					t1.priority.sprouts or 0,
					t1.priority.puffshrooms or 0,
					t1.priority.mobs or 0,
					t1.priority.planters or 0
				)
				local targetQ = (floorPrio + 0.04 < sfPrio) and (sfPrio - 0.02) or math.max(floorPrio + 0.02, sfPrio - 0.02)
				local targetQP = math.max(floorPrio + 0.01, targetQ - 0.01)
				t1.priority.quests = targetQ
				t1.priority.questspriority = targetQP
				t1.tasks.quests = true
				t1.tasks.questspriority = true
			else
				t1.priority.quests = _origQuestsPrio
				t1.priority.questspriority = _origQuestsPrioP
			end
			for _, entry in ipairs(t1.queue) do
				if entry.name == "quests" then entry.priority = t1.priority.quests
				elseif entry.name == "questspriority" then entry.priority = t1.priority.questspriority end
			end
			table.sort(t1.queue, function(a, b) return a.priority < b.priority end)
		end
		_G._AtlasApplyQuestPriority = _applyQuestPriority
		task.delay(0.15, _applyQuestPriority)
		t3.quests = function()
			t30.Current = nil
			t30.lastcheck = 0
			local enabled = (t12.autoquest.enabled or t12.autoquest.prioritizeFarmQuest == true)
			_applyQuestPriority()
			t1:Cancel("questspriority", enabled, t1.task1, "cancelled", true)
			t1:Cancel("quests", enabled, t1.task1, "cancelled", true)
			t10.duped(t12.autoquest.dupedtokens or t12.autoquest.prioritizeFarmQuest == true)
			t10.alerts(t12.autoquest.dupedtokens or t12.autoquest.prioritizeFarmQuest == true)
			local qBeesmas = enabled and (t12.autoquest.beesmasobjs ~= false or t12.autoquest.prioritizeFarmQuest == true)
			t10.flowers(t12.autoquest.ants or qBeesmas)
			if t10.balloons then
				pcall(t10.balloons, qBeesmas or t12.autofarm.balloons)
			end
			if t10.clouds then
				pcall(t10.clouds, qBeesmas or t12.autofarm.clouds)
			end
			t3.puffshrooms()
			t3.planters()
			t3.petals()
		end
		t1:Add("quests", function(p442)
			if os.clock()- t30.lastcheck > 0.25 then
				t30:Refresh()
			end
			t30.tasks = {}
			local autoquest = t12.autoquest
			local function _pickSafeQuestField(vItem, defaultField)
				local f = vItem.Field
				if f and t13[f] and not (f == "Stump Field" and v137("StumpSnail") or f == "Coconut Field" and v137("CoconutCrab") or f == "Mountain Top Field" and t18.mondo) then
					return f
				end
				if vItem.Color == "Blue" then
					local bf = autoquest.bestbluefield
					if bf == "Stump Field" and v137("StumpSnail") then
						local f1 = t12.autofarm and t12.autofarm.field1
						if f1 and f1 ~= "Stump Field" and t13[f1] and t18.bluefieldsmap and t18.bluefieldsmap[f1] then
							bf = f1
						else
							bf = t13["Bamboo Field"] and "Bamboo Field" or "Pine Tree Forest"
						end
					end
					if bf and t13[bf] then
						return bf
					end
				elseif vItem.Color == "Red" then
					if autoquest.bestredfield and t13[autoquest.bestredfield] then
						return autoquest.bestredfield
					end
				elseif vItem.Color == "White" then
					local wf = autoquest.bestwhitefield
					if wf == "Coconut Field" and v137("CoconutCrab") then
						wf = "Spider Field"
					end
					if wf and t13[wf] then
						return wf
					end
				end
				if defaultField and t13[defaultField] and not (defaultField == "Stump Field" and v137("StumpSnail") or defaultField == "Coconut Field" and v137("CoconutCrab") or defaultField == "Mountain Top Field" and t18.mondo) then
					return defaultField
				end
				if t12.autofarm.field1 and t13[t12.autofarm.field1] then
					return t12.autofarm.field1
				end
				return t13["Sunflower Field"] and "Sunflower Field" or (t13["Bamboo Field"] and "Bamboo Field" or "Pine Tree Forest")
			end
			for _, v in ipairs(t30.list) do
				if v.Type ~= "Farm" and v.Type ~= "Goo" then
					if v.Type == "Duped" then
						if not (not (v.Field ~= "Stump Field" or not v137("StumpSnail")) or v.Field == "Coconut Field" and v137("CoconutCrab") or v.Field == "Mountain Top Field" and t18.mondo) then
							if t30.Current ~= v then
								t6.status(true, "Auto Quest: Collecting duped tokens in " .. v.Field .. " (" .. v.Title .. ")")
								v123(v.Field, true)
								t30.Current = v
							end
							t30.tasks.dupedtokens = true
							return "farm"
						end
					end
					if v.Type == "Snowflakes" or v.Type == "Bubbles" or v.Type == "Flames" or v.Type == "Leaves" or v.Type == "Sparkles" or v.Type == "Coconuts" or v.Type == "Clouds" or v.Type == "Balloons" or v.Type == "Fireflies" or v.Type == "Showers" or v.Type == "Token" then
						local defField = nil
						if v.Type == "Coconuts" then
							defField = "Coconut Field"
						elseif v.Type == "Bubbles" or v.Type == "Balloons" then
							defField = autoquest.bestbluefield
						elseif v.Type == "Flames" then
							defField = autoquest.bestredfield
						end
						local targetField = _pickSafeQuestField(v, defField)
						if t30.Current ~= v then
							local label = (v.Type == "Token" and (v.Tag or "tokens")) or string.lower(v.Type)
							t6.status(true, "Auto Quest: Farming " .. label .. " in " .. tostring(targetField) .. " (" .. tostring(v.Title) .. ")")
							v123(targetField, true)
							t30.Current = v
						end
						if v.Type == "Snowflakes" then
							t30.tasks.snowflakes = true
							t30.tasks.token = true
						elseif v.Type == "Bubbles" then
							t30.tasks.bubbles = true
						elseif v.Type == "Flames" then
							t30.tasks.flames = true
						elseif v.Type == "Leaves" then
							t30.tasks.leaves = true
						elseif v.Type == "Sparkles" then
							t30.tasks.sparkles = true
							t30.tasks.leaves = true
							if t10 and t10.flowers then pcall(t10.flowers, true) end
						elseif v.Type == "Coconuts" then
							t30.tasks.coconuts = true
						elseif v.Type == "Clouds" then
							t30.tasks.clouds = true
						elseif v.Type == "Balloons" then
							t30.tasks.balloons = true
						elseif v.Type == "Fireflies" then
							t30.tasks.fireflies = true
						elseif v.Type == "Showers" then
							t30.tasks.showers = true
						elseif v.Type == "Token" then
							t30.tasks.token = true
						end
						return "farm"
					end
					if v.Type ~= "Blooms" then
						continue
					end
					if v.Field then
						if t30.Current ~= v then
							t6.status(true, "Auto Quest: Collecting petals in", v.Field, "(" .. v.Title .. ")")
							v123(v.Field, true)
							t30.Current = v
						end
						if autoquest.nearblooms then
							t30.tasks.blooms = true
						end
						t30.tasks.petals = true
						return "farm"
					end
					if not v.Color then
						continue
					end
					local v3028 = t30.petalfields[v.Color]
					if not v3028 then
						continue
					end
					local v3029
					for _, v2 in ipairs(v3028) do
						if t13[v2] and not (v2 == "Stump Field" and v137("StumpSnail") or v2 == "Coconut Field" and v137("CoconutCrab") or v2 == "Mountain Top Field" and t18.mondo) then
							v3029 = v2
							break
						end
					end
					if not v3029 then
						continue
					end
					if t30.Current ~= v then
						t6.status(true, "Auto Quest: Collecting", string.lower(v.Color) .. " petals in", v3029, "(" .. v.Title .. ")")
						v123(v3029, true)
						t30.Current = v
					end
					if autoquest.nearblooms then
						t30.tasks.blooms = true
					end
					t30.tasks.petals = true
					return "farm"
				end
				if v.Field and not (v.Field == "Stump Field" and v137("StumpSnail") or v.Field == "Coconut Field" and v137("CoconutCrab") or v.Field == "Mountain Top Field" and t18.mondo) then
					if t30.Current ~= v then
						t6.status(true, "Auto Quest: Collecting", v.Type == "Goo" and "goo" or "pollen", "in", v.Field, "(" .. v.Title .. ")")
						v123(v.Field, true)
						t30.Current = v
					end
					if v.Type == "Goo" and autoquest.goomethod == "Gumdrops" then
						p442.Gumdrops = true
					end
					return "farm"
				end
				if v.Color == "Blue" then
					local bestbluefield = autoquest.bestbluefield
					if bestbluefield == "Stump Field" and v137("StumpSnail") then
						local f1 = t12.autofarm and t12.autofarm.field1
						if f1 and f1 ~= "Stump Field" and t13[f1] and t18.bluefieldsmap and t18.bluefieldsmap[f1] then
							bestbluefield = f1
						else
							bestbluefield = t13["Bamboo Field"] and "Bamboo Field" or "Pine Tree Forest"
						end
					end
					if t30.Current ~= v then
						local status = t6.status
						local v3034 = true
						local s13 = "Auto Quest: Collecting"
						local v3036 = v.Type == "Goo" and "goo"
						status(v3034, s13, v3036 or string.lower(v.Color) .. " pollen", "in", bestbluefield, "(" .. v.Title .. ")")
						v123(bestbluefield, true)
						t30.Current = v
					end
					if v.Type == "Goo" and autoquest.goomethod == "Gumdrops" then
						p442.Gumdrops = true
					end
					return "farm"
				end
				if v.Color == "Red" then
					if t30.Current ~= v then
						t6.status(true, "Auto Quest: Collecting", v.Type == "Goo" and "goo" or string.lower(v.Color) .. " pollen", "in", autoquest.bestredfield, "(" .. v.Title .. ")")
						v123(autoquest.bestredfield, true)
						t30.Current = v
					end
					if v.Type == "Goo" and autoquest.goomethod == "Gumdrops" then
						p442.Gumdrops = true
					end
					return "farm"
				end
				if v.Color ~= "White" then
					if not v.Field and v.Type == "Goo" and autoquest.goomethod == "Gumdrops" then
						p442.Gumdrops = true
					end
					continue
				end
				local bestwhitefield = autoquest.bestwhitefield
				if bestwhitefield == "Coconut Field" and v137("CoconutCrab") then
					bestwhitefield = "Spider Field"
				end
				if t30.Current ~= v then
					t6.status(true, "Auto Quest: Collecting", v.Type == "Goo" and "goo" or string.lower(v.Color) .. " pollen", "in", bestwhitefield, "(" .. v.Title .. ")")
					v123(bestwhitefield, true)
					t30.Current = v
				end
				if v.Type == "Goo" and autoquest.goomethod == "Gumdrops" then
					p442.Gumdrops = true
				end
				return "farm"
			end
		end, nil, "quests")
		local u3038
		do
			local function v3039()
				local v3040 = u60(ClientStatCache.Get)
				for k in pairs(u60(t11.Badges.GetSets)) do
					local v3042 = u60(t11.Badges.GetSetData, k, v3040)
					if v3042 and v3042.NextTier and v3042.PercentProgress == 1 then
						t6.log("Claiming", v3042.TierName)
						Events.BadgeEvent:FireServer("Collect", k)
						wait(0.5)
					end
				end
			end
			do
				t3.badgesclaim = function(p443)
					if not p443 or t9:Get("badges") then
						if not p443 then
							t9:Cancel("badges")
						end
					else
						t9:Add("badges", function()
							local autofarm = t12.autofarm
							local v3044
							while RunService.Heartbeat:Wait() do
								if (not v3044 or v3044 < os.clock()) and autofarm.enabled and u27 and t1.task1 and t1.priority and t1.priority.rare and t1.task1.priority and t1.priority.rare < t1.task1.priority then
									v3044 = os.clock() + 2
									v3039()
								end
							end
						end)
					end
				end
			end
			t3.badges = function()
				u3038 = nil
				t1:Cancel("badges", t12.autofarm.badges, t1.task1, "cancelled", true)
			end
			do
				local t192 = {
					"Cadet",
					"Hotshot",
					"Ace",
					"Master",
					"Grandmaster"
				}
				local function v3046(p444, p445)
					local v3047 = p445 or u60(ClientStatCache.Get)
					local autofarm = t12.autofarm
					local v3049
					local GoalAmount
					local CurrentAmount
					for k in t13 do
						if p444.cancelled then
							return true
						end
						if autofarm.badgesbl and autofarm.badgesbl[k] then
							continue
						end
						local v3053 = string.gsub(string.gsub(string.gsub(k, " Field", ""), " Patch", ""), " Forest", "")
						local v3054 = u60(t11.Badges.GetSetData, v3053, v3047)
						if v3054 and v3054.PercentProgress < 1 then
							local t193, LastTier
							if v3049 then
								if autofarm.badgesp == "Highest Level" then
									if v3049.tier <(v3054.LastTier or 0) then
										t193 = {}
										LastTier = v3054.LastTier or 0
										t193.tier = LastTier
										t193.progress = v3054.PercentProgress
										t193.field = k
										t193.name = v3053
										v3049 = t193
										CurrentAmount = v3054.CurrentAmount
										GoalAmount = v3054.GoalAmount
										continue
									end
								end
								if autofarm.badgesp == "Lowest Level" then
									if (v3054.LastTier or 0) < v3049.tier then
										t193 = {}
										LastTier = v3054.LastTier or 0
										t193.tier = LastTier
										t193.progress = v3054.PercentProgress
										t193.field = k
										t193.name = v3053
										v3049 = t193
										CurrentAmount = v3054.CurrentAmount
										GoalAmount = v3054.GoalAmount
										continue
									end
								end
								if autofarm.badgesp ~= "Lowest Pollen Needed" or not (v3054.GoalAmount - v3054.CurrentAmount < GoalAmount - CurrentAmount) then
									continue
								end
							end
							t193 = {}
							LastTier = v3054.LastTier or 0
							t193.tier = LastTier
							t193.progress = v3054.PercentProgress
							t193.field = k
							t193.name = v3053
							v3049 = t193
							CurrentAmount = v3054.CurrentAmount
							GoalAmount = v3054.GoalAmount
						end
					end
					if not v3049 then
						t5.ToggleSwitch(t8.farming.badges, false)
						return
					end
					u3038 = v3049
					if u3038.field ~= u65 then
						v123(u3038.field, true)
					end
					t6.status(true, "Farming", t192[u3038.tier + 1], u3038.name, "Badge", "(" .. math.floor(u3038.progress * 1000) / 10 .. "%)")
					u3038.time = os.clock()
					return "farm"
				end
				t1:Add("badges", function(p446)
					local v3057
					if u3038 and os.clock()- u3038.time > 0.25 then
						v3057 = u60(ClientStatCache.Get)
						local v3058 = u60(t11.Badges.GetSetData, u3038.name, v3057)
						if v3058 and v3058.PercentProgress < 1 then
							if (v3058.LastTier or 0) == u3038.tier then
								u3038.time = os.clock()
								u3038.progress = v3058.PercentProgress
							else
								u3038 = nil
							end
						else
							u3038 = nil
						end
					end
					if not u3038 then
						return v3046(p446, v3057)
					end
					if u3038.field ~= u65 then
						v123(u3038.field, true)
					end
					t6.status(true, "Farming", t192[u3038.tier + 1], u3038.name, "Badge", "(" .. math.floor(u3038.progress * 1000) / 10 .. "%)")
					return "farm"
				end, nil, "badges")
			end
		end
		local autofarm = t12.autofarm
		local now2
		local now3
		do
			local now4
			local _sfoCacheAt, _sfoCacheRes, _sfoCacheKey = 0, nil, ""
			local _necSnapAt, _necByName = 0, {}
			local function _getNectarFracForField(fName)
				if not fName or not _G._AtlasGetFieldNectarInfo or not _G._AtlasGetNectarSnapshot then
					return nil
				end
				local nInfo = _G._AtlasGetFieldNectarInfo(fName)
				if not nInfo or not nInfo.name then return nil end
				local nowTs = os.clock()
				if (nowTs - _necSnapAt) >= 2.0 then
					_necSnapAt = nowTs
					table.clear(_necByName)
					local okS, snap = pcall(_G._AtlasGetNectarSnapshot)
					if okS and type(snap) == "table" then
						for _, row in ipairs(snap) do
							if row and row.name then
								_necByName[row.name] = tonumber(row.frac) or 0
							end
						end
					end
				end
				return _necByName[nInfo.name]
			end
			local function _getFieldBoostStacks(fName)
				if not (fName and BuffTile and BuffTile.GetBuffInfo) then return 0 end
				local okB, _, stacks = pcall(BuffTile.GetBuffInfo, fName .. " Boost")
				if okB and stacks then return tonumber(stacks) or 1 end
				return 0
			end
			local function _smartOverrideField(chosenField)
				if not autofarm.smartFieldOverride then return chosenField end
				local nowTs = os.clock()
				local key = tostring(chosenField) .. "|" .. tostring(autofarm.field1) .. "|" .. tostring(autofarm.field2) .. "|" .. tostring(autofarm.field3) .. "|" .. tostring(autofarm.multiplefields)
				if key == _sfoCacheKey and (nowTs - _sfoCacheAt) < 2.0 and _sfoCacheRes and t13[_sfoCacheRes] then
					return _sfoCacheRes
				end
				local chosenBoost = _getFieldBoostStacks(chosenField)
				local chosenFrac = _getNectarFracForField(chosenField)
				local chosenPointless = (chosenBoost <= 0 and chosenFrac ~= nil and chosenFrac >= 0.98)
				local result = chosenField
				if chosenPointless then
					local cands = {}
					local seenC = {}
					for _, fn in ipairs({autofarm.field1, autofarm.field2, autofarm.field3}) do
						if type(fn) == "string" and fn ~= "None" and fn ~= "" and t13[fn] and not seenC[fn] then
							seenC[fn] = true
							table.insert(cands, fn)
						end
					end
					-- 1. Prefer boosted candidate (tie-break: Field 1)
					local bestBoostF, bestBoostS = nil, 0
					for _, fn in ipairs(cands) do
						local bs = _getFieldBoostStacks(fn)
						if bs > bestBoostS or (bs == bestBoostS and bs > 0 and fn == autofarm.field1) then
							bestBoostS = bs
							bestBoostF = fn
						end
					end
					if bestBoostF then
						result = bestBoostF
					else
						-- 2. Prefer Field 1 if its nectar isn't full
						local f1Frac = _getNectarFracForField(autofarm.field1)
						if autofarm.field1 and t13[autofarm.field1] and (f1Frac == nil or f1Frac < 0.95) then
							result = autofarm.field1
						else
							-- 3. Prefer lowest-nectar enabled candidate below 95%
							local bestLowF, bestLowFrac = nil, 0.95
							for _, fn in ipairs(cands) do
								local nf = _getNectarFracForField(fn)
								if nf ~= nil and nf < bestLowFrac then
									bestLowFrac = nf
									bestLowF = fn
								end
							end
							if bestLowF then
								result = bestLowF
							elseif autofarm.field1 and t13[autofarm.field1] then
								result = autofarm.field1
							end
						end
					end
				end
				_sfoCacheKey = key
				_sfoCacheAt = nowTs
				_sfoCacheRes = result
				return result
			end
			t1:Add("setfield", function()
				local _hpSF = HumanoidRootPart and HumanoidRootPart.Position
				local _aMinSF, _aMaxSF = t18 and t18._antMin, t18 and t18._antMax
				if (t18 and t18._inAntChallenge) or (_hpSF and _aMinSF and _aMaxSF and _hpSF.X >= _aMinSF.X and _hpSF.X <= _aMaxSF.X and _hpSF.Y >= _aMinSF.Y and _hpSF.Y <= _aMaxSF.Y and _hpSF.Z >= _aMinSF.Z and _hpSF.Z <= _aMaxSF.Z) then
					return
				end
				local field1
				if autofarm.multiplefields then
					if not now2 then
						now2 = os.clock()
					end
					if os.clock()- now2 < autofarm.fieldinterval * 60 then
						field1 = autofarm.field1
					elseif autofarm.field2 ~= "None" then
						if not now3 then
							now3 = os.clock()
						end
						if os.clock()- now3 < autofarm.fieldinterval * 60 then
							field1 = autofarm.field2
						end
					end
					if not (field1 or autofarm.field3 == "None") then
						if not now4 then
							now4 = os.clock()
						end
						if os.clock()- now4 < autofarm.fieldinterval * 60 then
							field1 = autofarm.field3
						else
							now2 = os.clock()
							now3 = nil
							now4 = nil
							field1 = autofarm.field1
						end
					end
				end
				local field12 = field1 or autofarm.field1
				if autofarm.smartFieldOverride then
					local overridden = _smartOverrideField(field12)
					if overridden and t13[overridden] then
						field12 = overridden
					end
				end
				if field12 ~= u65 then
					v123(field12, true)
				end
				t6.status(true, "Farming", field12)
				return "farm"
			end)
		end
		do
			local n73 = nil
			local function _honeyThr(c)
				local hv = tonumber(c and c.honeyat) or 100
				return hv >= 100 and 99.9 or hv
			end
			local function v3066()
				local cap = LocalPlayer.CoreStats.Capacity.Value
				local v3067 = (cap and cap > 0) and (LocalPlayer.CoreStats.Pollen.Value / cap * 100) or 0
				local thr = _honeyThr(t12.convert)
				if t12.convert.wait then
					if n73 then
						if v3067 < thr then
							n73 = nil
						end
					elseif (thr >= 95 and 95 or thr) <= v3067 then
						n73 = os.clock()
					elseif v3067 < thr then
						n73 = nil
					end
				end
				return v3067
			end
			local function v3068()
				local Position2 = LocalPlayer.SpawnPos.Value.Position
				local v3070 = Position2.X - HumanoidRootPart.Position.X
				local v3071 = Position2.Z - HumanoidRootPart.Position.Z
				if not (v3070 * v3070 + v3071 * v3071 > 81) then
					return
				end
				Humanoid.Health = 0
				LocalPlayer.CharacterAdded:Wait()
				wait(1)
				return true
			end
			local function v3072(p447, p448)
				if p448.Whirligig and not (os.time()- p448.Whirligig > 180) or not ((LocalPlayer.SpawnPos.Value.Position - HumanoidRootPart.Position).magnitude > 9) then
					return true
				end
				Events.PlayerActivesCommand:FireServer({
					Name = "Whirligig"
				})
				p448.Whirligig = os.time()
				local Position2 = LocalPlayer.SpawnPos.Value.Position
				local now4 = os.clock()
				while true do
					if RunService.Heartbeat:Wait() then
						if p447.cancelled or os.clock()- now4 > 4 then
							break
						end
						local v3075 = Position2.X - HumanoidRootPart.Position.X
						local v3076 = Position2.Z - HumanoidRootPart.Position.Z
						if v3075 * v3075 + v3076 * v3076 < 81 then
							return true
						end
						continue
					end
					return true
				end
			end
			u111 = function(p449, p450, p451)
				if p449.cancelled then
					return
				end
				local v3077 = v3066()
				local convert = t12.convert
				local playerActiveTimes
				local hiveBalloon, bubbleBloat, BG, balloonBlessing, v3084, bubbleBloat2, BG2
				-- Allow balloon conversion according to user's Convert Balloon At (blessing minutes) slider
				local _puffForce = (t18 and t18._puffForceBalloonConvert and os.clock() < t18._puffForceBalloonConvert) or false
				local function _balloonInLast10m()
					if _puffForce then return true end
					local _bbLeft = _G._AtlasGetBalloonBlessingLeft and _G._AtlasGetBalloonBlessingLeft() or nil
					if _bbLeft == nil then
						balloonBlessing, v3084 = u60(BuffTile.GetBuffInfo, "Balloon Blessing")
						if balloonBlessing then _bbLeft = 3600 - (os.time() - balloonBlessing) end
					end
					if _bbLeft == nil or _bbLeft <= 0 then return false end
					local _thrMin = math.clamp(tonumber(convert.balloonat) or 30, 1, 59)
					return _bbLeft <= (_thrMin * 60)
				end
				local _hThr = _honeyThr(convert)
				local function _tryOtherInstants(pAT)
					if type(convert.instants) ~= "table" then return false end
					if convert.instants["Micro Converter"] and (not pAT["Micro-Converter"] or os.time() - pAT["Micro-Converter"] > 5) then
						local eggs = u60(ClientStatCache.Get, nil, "Eggs")
						local mcCnt = (type(eggs) == "table" and tonumber(eggs["Micro-Converter"])) or 0
						if mcCnt > 0 then
							Events.PlayerActivesCommand:FireServer({Name = "Micro-Converter"})
							pAT["Micro-Converter"] = os.time()
							return true
						end
					end
					if Value3 and convert.instants["Honey Wreath"] and Events.ToyEvent then
						if not pAT._atlasHoneyWreathAt or os.time() - pAT._atlasHoneyWreathAt > 1800 then
							pcall(function() Events.ToyEvent:FireServer("Honey Wreath") end)
							pAT._atlasHoneyWreathAt = os.time()
							return true
						end
					end
					if convert.instants["Ticket Converters"] and Events.ToyEvent then
						local tt = u60(ClientStatCache.Get, nil, "ToyTimes")
						for _, tName in ipairs({"Instant Converter A", "Instant Converter B", "Instant Converter C"}) do
							local lastT = (type(tt) == "table" and tonumber(tt[tName])) or 0
							if os.time() - lastT >= 900 then
								pcall(function() Events.ToyEvent:FireServer(tName) end)
								return true
							end
						end
					end
					return false
				end
				if not p450 then
					if p451 and v3077 > 0 then
						return "honey"
					end
					hiveBalloon = (convert.balloon or _puffForce) and u60(ClientStatCache.Get, nil, "HiveBalloon")
					local _bbLast10 = hiveBalloon and _balloonInLast10m() or false
					if p451 and _bbLast10 and not _puffForce then
						if convert.balloonbag then
							return "balloon"
						end
						if convert.balloonbloat then
							bubbleBloat = u60(BuffTile.GetBuffTile, "Bubble Bloat")
							BG = bubbleBloat and bubbleBloat.Obj:FindFirstChild("BG")
							if BG and BG.Bar.Size.Y.Scale > 0.8 then
								return "balloon"
							end
						end
					end
					if _bbLast10 then
						if convert.resetconvert and v3068() then
							return "balloon"
						end
						return "balloon"
					end
					if convert.wait then
						if not n73 or os.clock()- n73 < (tonumber(convert.waittime) or 0) then
							return
						end
					end
					if (_bbLast10 or convert.honey) and _hThr <= v3077 and (not convert.convertfield or n73 == nil or u65 and v67(HumanoidRootPart.Position) == u65 or (HumanoidRootPart.Position - t27.MasterRoomShop).magnitude < 20) then
						if _bbLast10 and convert.balloonbag then
							if convert.resetconvert and v3068() then
								return "balloon"
							end
							return "balloon"
						end
						if _bbLast10 and convert.balloonbloat then
							bubbleBloat2 = u60(BuffTile.GetBuffTile, "Bubble Bloat")
							BG2 = bubbleBloat2 and bubbleBloat2.Obj:FindFirstChild("BG")
							if BG2 and BG2.Bar.Size.Y.Scale > 0.8 then
								if convert.resetconvert then
									if v3068() then
										return "balloon"
									end
								end
								return "balloon"
							end
						end
						if convert.honey and not u60(BuffTile.GetBuffInfo, "Festive Blessing") then
							if convert.resetconvert then
								v3068()
							end
							return "honey"
						end
					end
					return
				end
				playerActiveTimes = u60(ClientStatCache.Get, nil, "PlayerActiveTimes")
				if type(playerActiveTimes) ~= "table" then playerActiveTimes = {} end
				if not playerActiveTimes.Coconut or not (os.time()- playerActiveTimes.Coconut < 10) then
					if not playerActiveTimes["Micro-Converter"] or not (os.time()- playerActiveTimes["Micro-Converter"] < 5) then
						if p450 and convert.honey and _hThr <= v3077 and not u60(BuffTile.GetBuffInfo, "Festive Blessing") then
							if t12.beesmas.snowflake and t12.beesmas.snowflakeat <= v3077 and (not playerActiveTimes.Snowflake or os.time()- playerActiveTimes.Snowflake > 3) then
								if u65 and not (v67(HumanoidRootPart.Position) ~= u65 or u60(BuffTile.GetBuffInfo, "Cool Breeze")) then
									Events.PlayerActivesCommand:FireServer({
										Name = "Snowflake"
									})
									playerActiveTimes.Snowflake = os.time()
									return
								end
							end
							if convert.coconut and convert.coconutat <= v3077 and (not playerActiveTimes.Coconut or os.time()- playerActiveTimes.Coconut > 10) and u65 and v67(HumanoidRootPart.Position) == u65 then
								Events.PlayerActivesCommand:FireServer({
									Name = "Coconut"
								})
								playerActiveTimes.Coconut = os.time()
								return
							end
						end
						if t12.autofarm.pop and (u60(BuffTile.GetBuffInfo, "Pop Star Aura") or u60(BuffTile.GetBuffInfo, "Tidal Surge")) or t12.autofarm.scorching and u60(BuffTile.GetBuffInfo, "Scorching Star Aura") or t12.autofarm.gummy and u60(BuffTile.GetBuffInfo, "Gummy Star Aura") or u60(BuffTile.GetBuffInfo, "Festive Blessing") then
							return
						end
						if p451 and v3077 > 0 then
							return "honey"
						end
						hiveBalloon = (convert.balloon or _puffForce) and u60(ClientStatCache.Get, nil, "HiveBalloon")
						local _bbLast10 = hiveBalloon and _balloonInLast10m() or false
						if p451 and _bbLast10 and not _puffForce then
							if convert.balloonbag then
								return "balloon"
							end
							if convert.balloonbloat then
								bubbleBloat = u60(BuffTile.GetBuffTile, "Bubble Bloat")
								BG = bubbleBloat and bubbleBloat.Obj:FindFirstChild("BG")
								if BG and BG.Bar.Size.Y.Scale > 0.8 then
									return "balloon"
								end
							end
						end
						if _bbLast10 then
							if convert.resetconvert and v3068() then
								return "balloon"
							end
							if p450 and convert.honeymask and not Character:FindFirstChild("Honey Mask") and v141(p449, "Honey Mask") then
								return "restart"
							end
							if p450 and convert.instant and convert.instants then
								if convert.instants.Whirligig and not v3072(p449, playerActiveTimes) then
									return "restart"
								end
							end
							return "balloon"
						end
						if convert.wait then
							if not n73 or os.clock()- n73 < (tonumber(convert.waittime) or 0) then
								return
							end
						end
						if (_bbLast10 or convert.honey) and _hThr <= v3077 and (not convert.convertfield or n73 == nil or u65 and v67(HumanoidRootPart.Position) == u65 or (HumanoidRootPart.Position - t27.MasterRoomShop).magnitude < 20) then
							if _bbLast10 and convert.balloonbag then
								if convert.resetconvert and v3068() then
									return "balloon"
								end
								if p450 and convert.honeymask and not Character:FindFirstChild("Honey Mask") and v141(p449, "Honey Mask") then
									return "restart"
								end
								if p450 and convert.instant and convert.instants and convert.instants.Whirligig and not v3072(p449, playerActiveTimes) then
									return "restart"
								end
								return "balloon"
							end
							if _bbLast10 and convert.balloonbloat then
								bubbleBloat2 = u60(BuffTile.GetBuffTile, "Bubble Bloat")
								BG2 = bubbleBloat2 and bubbleBloat2.Obj:FindFirstChild("BG")
								if BG2 and BG2.Bar.Size.Y.Scale > 0.8 then
									if convert.resetconvert then
										if v3068() then
											return "balloon"
										end
									end
									if convert.honeymask and not Character:FindFirstChild("Honey Mask") and v141(p449, "Honey Mask") then
										return "restart"
									end
									if p450 and convert.instant and convert.instants and convert.instants.Whirligig and not v3072(p449, playerActiveTimes) then
										return "restart"
									end
									return "balloon"
								end
							end
							if convert.honey and not u60(BuffTile.GetBuffInfo, "Festive Blessing") then
								if p450 and convert.instant and _tryOtherInstants(playerActiveTimes) then
									return
								end
								if convert.resetconvert then
									v3068()
								end
								return "honey"
							end
						end
						return
					end
				end
			end
		end
	end
	t1:Add("convert", function(p452, p453)
		local _puffForceTop = (t18 and t18._puffForceBalloonConvert and os.clock() < t18._puffForceBalloonConvert) or false
		if not (not not Value2 and (p453 or _puffForceTop or t12.convert.honey or t12.convert.balloon)) then
			return
		end
		local function _getActiveHive()
			local hc = LocalPlayer and LocalPlayer:FindFirstChild("Honeycomb")
			if hc and hc.Value then
				Value2 = hc.Value
			end
			return Value2
		end
		local function _readConvertState(hiveObj, lastDropAt)
			local phase = ""
			pcall(function()
				if hiveObj and hiveObj:FindFirstChild("Phase") then
					phase = tostring(hiveObj.Phase.Value or "")
				end
			end)
			local apiText = ""
			pcall(function()
				if hiveObj and hiveObj:FindFirstChild("Platform") and t11 and t11.HivesText then
					local txt = u60(t11.HivesText, LocalPlayer, hiveObj.Platform.Value)
					if type(txt) == "string" then
						apiText = txt
					end
				end
			end)
			local guiText = ""
			pcall(function()
				local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
				local sg = pg and pg:FindFirstChild("ScreenGui")
				local ab = sg and sg:FindFirstChild("ActivateButton")
				if ab and ab.Visible ~= false then
					local tb = ab:FindFirstChild("TextBox") or ab:FindFirstChildWhichIsA("TextLabel") or (ab:IsA("TextButton") and ab or nil)
					if tb and type(tb.Text) == "string" then
						guiText = tb.Text
					end
				end
			end)
			local isStopText = (string.find(apiText, "Stop Making Honey", 1, true) ~= nil)
				or (string.find(guiText, "Stop Making Honey", 1, true) ~= nil)
			local isMakeText = (not isStopText) and (
				(string.find(apiText, "Make Honey", 1, true) ~= nil)
				or (string.find(guiText, "Make Honey", 1, true) ~= nil)
			)
			local phaseActive = (phase ~= "" and phase ~= "Idle")
			local pollenDropping = (lastDropAt ~= nil and (os.clock() - lastDropAt) < 2.5)
			local isMaking = phaseActive or isStopText or pollenDropping
			local canPressMake = (not isMaking) and (isMakeText or (apiText == "" and guiText == "" and phase == "Idle"))
			return isMaking, canPressMake, phase, apiText, guiText
		end
		local hiveNow = _getActiveHive()
		if not hiveNow then
			return
		end
		local startMaking = select(1, _readConvertState(hiveNow, nil))
		local v3087 = u111(p452, true, startMaking)
		if not v3087 and p453 then
			v3087 = "honey"
		end
		if not v3087 then
			return
		end
		if v3087 == "restart" then
			return true
		end
		t6.status(true, "Converting", v3087)
		local _lastPollen = nil
		local _lastDropAt = nil
		local _nextPressAt = 0
		local _pressFails = 0
		local _lastErrLogAt = 0
		while u111(p452, nil, true) do
			if not RunService.Heartbeat:Wait() then
				break
			end
			hiveNow = _getActiveHive()
			if not hiveNow then
				break
			end
			if not v133(p452, LocalPlayer.SpawnPos.Value.Position, "Hive", nil, nil, true) then
				return true
			end
			if u35.hourstart and u35.laststatus ~= 2 and (t12.webhook.graph or t12.webhook.dashboard) then
				u35.graph.status_changes[tostring(os.time()- u35.hourstart)] = 2
				u35.laststatus = 2
			end
			if t12.convert.balloon and t12.convert.enzymes and u60(ClientStatCache.Get, nil, "HiveBalloon") then
				u140({
					Skip = true,
					Enzymes = true
				})
			end
			if t12.beesmas.coolbreeze and not u60(BuffTile.GetBuffInfo, "Cool Breeze") then
				local playerActiveTimes = u60(ClientStatCache.Get, nil, "PlayerActiveTimes")
				if type(playerActiveTimes) == "table" and (not playerActiveTimes.Snowflake or os.time()- playerActiveTimes.Snowflake > 3) then
					Events.PlayerActivesCommand:FireServer({
						Name = "Snowflake"
					})
					playerActiveTimes.Snowflake = os.time()
				end
			end
			do
				local curPollen = 0
				pcall(function() curPollen = tonumber(LocalPlayer.CoreStats.Pollen.Value) or 0 end)
				if _lastPollen ~= nil and curPollen < _lastPollen then
					_lastDropAt = os.clock()
				end
				_lastPollen = curPollen
			end
			local isMaking, canPressMake, phase, apiText, guiText = _readConvertState(hiveNow, _lastDropAt)
			if isMaking then
				_pressFails = 0
				_nextPressAt = 0
			elseif os.clock() >= _nextPressAt then
				-- If not yet showing "Make Honey" on the hive button, step onto the hive pad center before pressing
				if not canPressMake then
					local spPos = LocalPlayer.SpawnPos.Value.Position
					if HumanoidRootPart and Humanoid and (HumanoidRootPart.Position - spPos).magnitude > 4.5 then
						pcall(function() Humanoid:MoveTo(spPos) end)
						local nudgeAt = os.clock()
						while not p452.cancelled and (HumanoidRootPart.Position - spPos).magnitude > 4.5 and os.clock() - nudgeAt < 0.8 do
							RunService.Heartbeat:Wait()
						end
						isMaking, canPressMake, phase, apiText, guiText = _readConvertState(hiveNow, _lastDropAt)
					end
				end
				-- Re-check immediately before calling the toggleable hive ButtonEffect
				if not isMaking and canPressMake and not p452.cancelled then
					pcall(u60, t11.Hives, LocalPlayer, hiveNow.Platform.Value)
					local waitAt = os.clock()
					local lastApiCheck = waitAt
					local confirmed = false
					while not p452.cancelled and os.clock() - waitAt < 3.0 do
						RunService.Heartbeat:Wait()
						local curPol = 0
						pcall(function() curPol = tonumber(LocalPlayer.CoreStats.Pollen.Value) or 0 end)
						if _lastPollen ~= nil and curPol < _lastPollen then
							_lastDropAt = os.clock()
						end
						_lastPollen = curPol
						local fastPhase = ""
						pcall(function()
							if hiveNow and hiveNow:FindFirstChild("Phase") then
								fastPhase = tostring(hiveNow.Phase.Value or "")
							end
						end)
						if (fastPhase ~= "" and fastPhase ~= "Idle") or (_lastDropAt ~= nil and (os.clock() - _lastDropAt) < 2.5) then
							confirmed = true
							break
						end
						if os.clock() - lastApiCheck >= 0.2 then
							lastApiCheck = os.clock()
							local mkNow = select(1, _readConvertState(hiveNow, _lastDropAt))
							if mkNow then
								confirmed = true
								break
							end
						end
					end
					if confirmed then
						_pressFails = 0
						_nextPressAt = 0
					else
						_pressFails += 1
						_nextPressAt = os.clock() + math.min(6, 2 + _pressFails * 1.5)
						if os.clock() - _lastErrLogAt >= 8 then
							_lastErrLogAt = os.clock()
							t6.error("Failed to press convert button (Phase:", phase ~= "" and phase or "?", "Btn:", apiText ~= "" and apiText or (guiText ~= "" and guiText or "?"), ")")
						end
					end
				elseif not isMaking then
					_nextPressAt = os.clock() + 1.0
				end
			end
			local now2 = os.clock()
			while not p452.cancelled and os.clock()- now2 < 1 do
				RunService.Heartbeat:Wait()
			end
		end
		local now2 = os.clock()
		local _hadBalloon = u60(ClientStatCache.Get, nil, "HiveBalloon") ~= nil
		while not p452.cancelled and os.clock()- now2 < 5 do
			RunService.Heartbeat:Wait()
		end
		if _hadBalloon and not u60(ClientStatCache.Get, nil, "HiveBalloon") then
			t18._lastBalloonConvertAt = os.clock()
			t18._snailBalloonRefreshCd = os.clock() + 120
			t18._puffBalloonRefreshCd = os.clock() + 120
			t18._puffForceBalloonConvert = nil
		elseif (t12.convert.balloon or _puffForceTop) and not p452.cancelled then
			t18._lastBalloonConvertAt = os.clock()
			t18._snailBalloonRefreshCd = os.clock() + 90
			t18._puffBalloonRefreshCd = os.clock() + 90
			t18._puffForceBalloonConvert = nil
		end
		if p452.cancelled then
			return true
		end
	end, true, nil, {
		"combofield",
		"ignorefield",
		"ignoreconvert"
	})
	t3.mask = function()
		local honeymask = t12.convert.honeymask or t12.beesmas.honeymaskwreath
		t1:Cancel("convert", honeymask, t1.task2, "cancelled2")
		t1:Cancel("mask", t12.combat.demonmask or honeymask, t1.task2, "cancelled", true)
	end
	t1:Add("mask", function(p454)
		local defaultmask = t12.convert.defaultmask
		if defaultmask and defaultmask ~= "" and not Character:FindFirstChild(defaultmask) and v141(p454, defaultmask) then
			return true
		end
	end, true, "mask", {
		"combofield",
		"ignoremask"
	})
	local _farmPosDirOffsets = {
		["Up-Left"]    = {-1, -1}, ["Up"]     = {0, -1}, ["Up-Right"]   = {1, -1},
		["Left"]       = {-1,  0}, ["Center"] = {0,  0}, ["Right"]      = {1,  0},
		["Down-Left"]  = {-1,  1}, ["Down"]   = {0,  1}, ["Down-Right"] = {1,  1},
	}
	local _fpPatCacheKey = ""
	local function _clampToZoneLocal(zone, worldPos, margin)
		local cf = zone.CFrame
		local sz = zone.Size
		local lp = cf:PointToObjectSpace(worldPos)
		local limX = math.max(sz.X * 0.5 - margin, 2)
		local limZ = math.max(sz.Z * 0.5 - margin, 2)
		local cx = math.clamp(lp.X, -limX, limX)
		local cz = math.clamp(lp.Z, -limZ, limZ)
		return cf:PointToWorldSpace(Vector3.new(cx, 0, cz))
	end
	local function _getSavedFarmPos(targetField)
		local af = t12 and t12.autofarm
		if not (af and af.farmposenabled) then return nil end
		local fld = targetField or u65
		local rad = math.clamp(tonumber(af.farmposradius) or 25, 10, 60)
		local mode = af.farmposmode or "Direction"
		local fz = workspace:FindFirstChild("FlowerZones")
		local zone = fz and fld and fz:FindFirstChild(fld)
		if mode == "Custom" and type(af.farmposition) == "table" then
			local fp = af.farmposition
			local x, y, z = tonumber(fp.X), tonumber(fp.Y), tonumber(fp.Z)
			local savedFld = (type(fp.Field) == "string" and fp.Field ~= "") and fp.Field or nil
			if x and z and (not savedFld or not fld or savedFld == fld) then
				local rawP = Vector3.new(x, y or (zone and zone.Position.Y or 0), z)
				local clampedP = (zone and zone:IsA("BasePart")) and _clampToZoneLocal(zone, rawP, 4) or rawP
				return Vector3.new(clampedP.X, zone and zone.Position.Y or clampedP.Y, clampedP.Z), savedFld or fld, rad, "Custom", "Custom", zone
			end
		end
		local dirKey = (type(af.farmposdir) == "string" and _farmPosDirOffsets[af.farmposdir]) and af.farmposdir or "Center"
		local off = _farmPosDirOffsets[dirKey]
		if zone and zone:IsA("BasePart") then
			local cf = zone.CFrame
			local sz = zone.Size
			local edgePad = math.clamp(rad * 0.40, 6, 16)
			local reachX = math.max(sz.X * 0.5 - edgePad, 0)
			local reachZ = math.max(sz.Z * 0.5 - edgePad, 0)
			-- Scale sector center smoothly inside the safe playable area
			local lx = off[1] * math.min(reachX, sz.X * 0.34)
			local lz = off[2] * math.min(reachZ, sz.Z * 0.34)
			local wp = cf:PointToWorldSpace(Vector3.new(lx, 0, lz))
			return Vector3.new(wp.X, zone.Position.Y, wp.Z), fld, rad, dirKey, "Direction", zone
		end
		return nil
	end
	_G._AtlasResolveFarmPos = _getSavedFarmPos
	_G._AtlasInvalidateFarmPosPattern = function()
		_fpPatCacheKey = ""
	end
	t1:Add("movetofield", function(p455)
		local Position2 = HumanoidRootPart.Position
		local _aMinMF, _aMaxMF = t18 and t18._antMin, t18 and t18._antMax
		if (t18 and t18._inAntChallenge) or (_aMinMF and _aMaxMF and Position2.X >= _aMinMF.X and Position2.X <= _aMaxMF.X and Position2.Y >= _aMinMF.Y and Position2.Y <= _aMaxMF.Y and Position2.Z >= _aMinMF.Z and Position2.Z <= _aMaxMF.Z) then
			return true
		end
		-- Never hijack origin/range so tokens, flames, balloons, sprinklers & events stay unrestricted across the field.
		if p455._farmPosApplied then
			p455.origin = nil
			p455.range = nil
			p455._farmPosApplied = nil
		end
		local savedPos = nil
		if not p455.ignorefield and not p455.avoid and not p455.loot and not p455.xflame and not p455.combofield and not p455._planterFarmRadius then
			savedPos = _getSavedFarmPos(u65)
		end
		local v3095, v3096, v3097 = ipairs(t26)
		local v3098 = geniter(v3095, v3096, v3097)
		local exitTo
		local v3100
		while true do
			local v3101 = table.pack(v3098())
			if not v3101[1] then
				exitTo = 1
				break
			end
			v3100 = v3101[3]
			if p455.cancelled or p455.cancelled2 then
				exitTo = 2
				break
			elseif not (v3100.min.X <= Position2.X) or not (Position2.X <= v3100.max.X) or not (v3100.min.Y <= Position2.Y) or not (Position2.Y <= v3100.max.Y) or not (v3100.min.Z <= Position2.Z) or not (Position2.Z <= v3100.max.Z) then
				continue
			end
			break
		end
		if exitTo ~= 1 then
			if exitTo == 2 then
				return true
			end
			if v3100.name == u65 then
				return
			end
		end
		if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p455) then
			return true
		end
		local v3102 = savedPos or Position
		if not savedPos and u65 == "Coconut Field" then
			v3102 += Vector3.new(0, 0, - 10)
		end
		if not v132(p455, v3102, u65) then
			return true
		end
		local Position3 = HumanoidRootPart.Position
		name_2 = nil
		local v3104, v3105, v3106 = ipairs(t26)
		for _, v in v3104, v3105, v3106 do
			if p455.cancelled or p455.cancelled2 then
				return true
			end
			if v.min.X <= Position3.X and Position3.X <= v.max.X and v.min.Y <= Position3.Y and Position3.Y <= v.max.Y and v.min.Z <= Position3.Z and Position3.Z <= v.max.Z then
				if v.name == u65 then
					return
				end
				name_2 = v.name
				return true
			end
		end
		return true
	end, true, nil, {"ignorefield"})
	t1:Add("avoidmondo", function(p456)
		if u65 == "Mountain Top Field" then
			local mondoInst = t18 and t18.mondo
			local HumanoidRootPart2 = mondoInst and mondoInst.Parent and mondoInst:FindFirstChild("HumanoidRootPart")
			if HumanoidRootPart2 then
				local combat = t12.combat
				local mondoChick = combat.stingers and combat.stingers2 and combat.stingers2["Mondo Chick"]
				local mondoChick2 = combat.starsaw and combat.starsaw2 and combat.starsaw2["Mondo Chick"]
				if mondoChick or mondoChick2 then
					u140({
						Skip = true,
						Stingers = mondoChick,
						StarSaw = mondoChick2
					})
				end
				if not p456.avoid then
					p456.avoid = {}
				end
				p456.avoid[HumanoidRootPart2] = 26
				p456.range = nil
				p456.ignoremask = true
				p456.ignoremats = true
				p456.ignoreconvert = true
				p456.ignoresprinklers = true
				p456.ignoreavoidmobs = true
				p456.ignorestatus = true
			end
		end
	end, true, "avoidmondo", {"ignorefield"})
	t1:Add("avoidsnail", function(p457)
		local snailold = t18.snailold
		if snailold and not snailold[1].Parent then
			t18.snailold = nil
		elseif snailold then
			local combat = t12.combat
			local stumpSnail = combat.stingers and combat.stingers2 and combat.stingers2["Stump Snail"]
			local stumpSnail2 = combat.starsaw and combat.starsaw2 and combat.starsaw2["Stump Snail"]
			if stumpSnail or stumpSnail2 then
				u140({
					Skip = true,
					Stingers = stumpSnail,
					StarSaw = stumpSnail2
				})
			end
			if not p457.avoid then
				p457.avoid = {}
			end
			if not _G._AtlasSnailTankToken then
				p457.avoid[snailold[2] ] = _G._AtlasSnailKeepR or 25
			end
			p457.range = nil
			p457.ignoremask = true
			p457.ignoremats = true
			p457.ignoreconvert = true
			p457.ignoresprinklers = true
			p457.ignoreavoidmobs = true
			p457.ignorestatus = true
			return
		end
		local v3117
		for k in t18.stumpsnail do
			local Target = k:FindFirstChild("Target")
			local HumanoidRootPart2 = k:FindFirstChild("HumanoidRootPart")
			if not HumanoidRootPart2 or not Target then
				v3117 = true
			end
			if HumanoidRootPart2 and Target and Target.Value then
				if Target.Value.Name ~= LocalPlayer.Name then
					continue
				end
				t18.snailold = {
					k,
					HumanoidRootPart2
				}
				return true
			end
		end
		if not v3117 then
			t1.tasks.avoidsnail = nil
		end
	end, true, "avoidsnail", {"ignorefield"})
	t1:Add("avoidvicious", function(p458)
		local viciousold = t18.viciousold
		if not viciousold or viciousold[1].Parent then
			if viciousold then
				if not p458.avoid then
					p458.avoid = {}
				end
				p458.origin = viciousold[2].root.Position
				p458.range = 30
				for k, v in t18.avoid do
					p458.avoid[k] = v
				end
				p458.ignoremask = true
				p458.ignoremats = true
				p458.ignoreconvert = true
				p458.ignoresprinklers = true
				p458.ignoreavoidmobs = true
				p458.ignorestatus = true
				local WaitingThorn = workspace.Particles.WTs:FindFirstChild("WaitingThorn")
				if WaitingThorn and WaitingThorn.Parent then
					p458.loot = true
					p458.origin = WaitingThorn.Position + Vector3.new(0, 0, 5)
					p458.range = 6
				end
				return
			end
		else
			t18.viciousold = nil
		end
		for _, v in ipairs({
				t18.viciousgifted,
				t18.vicious
			}) do
			for k, v2 in v do
				if p458.cancelled then
					return true
				end
				if u65 ~= v2.field then
					continue
				end
				t18.viciousold = {
					k,
					v2
				}
				return true
			end
		end
	end, true, "avoidvicious", {"ignorefield"})
	t1:Add("avoidaphid", function(p459)
		local aphidold = t18.aphidold
		if aphidold and not aphidold[1].Parent then
			t18.aphidold = nil
		elseif aphidold then
			local root = aphidold[2].root
			if not p459.avoid then
				p459.avoid = {}
			end
			p459.avoid[root] = 20
			p459.origin = root.Position
			p459.range = 60
			p459.ignoremask = true
			p459.ignoremats = true
			p459.ignoreconvert = true
			p459.ignoresprinklers = true
			p459.ignoreavoidmobs = true
			p459.ignorestatus = true
			return
		end
		for k, v in t18.aphid do
			if u65 ~= v.field then
				continue
			end
			t18.aphidold = {
				k,
				v
			}
			return true
		end
	end, true, "avoidaphid", {"ignorefield"})
	t1:Add("graphstatus2", function()
		if not u35.hourstart then
			return
		end
		if u35.laststatus ~= 1 then
			u35.graph.status_changes[tostring(os.time()- u35.hourstart)] = 1
			u35.laststatus = 1
		end
		if u65 and u35.lastfield ~= u65 then
			u35.graph.field[tostring(os.time()- u35.hourstart)] = u65
			u35.lastfield = u65
		end
	end, true, "graphstatus2", {"ignorestatus"})
	t1:Add("combococonut", function(p460, p461)
		if t12.autofarm.comboamount < 100 then
			local coconutCombo, v3134 = u60(BuffTile.GetBuffInfo, "Coconut Combo")
			if coconutCombo and os.time()- coconutCombo < 10 and t12.autofarm.comboamount <= v3134 then
				return
			end
		end
		local combococonut = t18.combococonut
		local v3136
		local v3137
		if t12.detected.fastcombococonut then
			for k, v in combococonut do
				if p460.cancelled or p460.cancelled2 then
					return true
				end
				v3136 = true
				if not v.Field then
					v.Field = v67(k)
					if not v.Field then
						combococonut[k] = nil
						continue
					end
				end
				if v.Field ~= u65 or not (v.Points >= 30) and not (v.End - os.clock() <= 1.5) or p460.avoid and v122(k, p460.avoid) then
					continue
				end
				v3137 = k
				break
			end
		else
			for k, v in combococonut do
				if p460.cancelled or p460.cancelled2 then
					return true
				end
				v3136 = true
				if not v.Field then
					v.Field = v67(k)
					if not v.Field then
						combococonut[k] = nil
						continue
					end
				end
				if p461 then
					local v3142 = k.X - HumanoidRootPart.Position.X
					local v3143 = k.Z - HumanoidRootPart.Position.Z
					local v3144 = v3142 * v3142 + v3143 * v3143
					local walkspeed2 = math.max(12, (Humanoid and Humanoid.WalkSpeed) or 28)
					local _pingCC = ((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.5
					if v.End - (os.clock() + (math.sqrt(v3144) / walkspeed2) + _pingCC) > 1 then
						continue
					end
				end
				if v.Field ~= u65 or p460.avoid and v122(k, p460.avoid) then
					continue
				end
				v3137 = k
				break
			end
		end
		if not v3137 then
			if not v3136 then
				t1.tasks.combococonut = nil
			end
			return
		end
		if false then
		else
			local now2 = os.clock()
			local Position2 = HumanoidRootPart.Position
			local n74 = 0
			local exitTo
			while true do
				if p460.cancelled or p460.cancelled2 or not combococonut[v3137] then
					exitTo = 1
					break
				end
				local v3154 = v3137.X - HumanoidRootPart.Position.X
				local v3155 = v3137.Z - HumanoidRootPart.Position.Z
				if v3154 * v3154 + v3155 * v3155 < 64 then
					exitTo = 2
					break
				end
				Humanoid:Move(Vector3.new(v3154, 0, v3155).Unit, false)
				local result = RunService.PreRender:Wait()
				if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position2).magnitude < 0.1) then
					Position2 = HumanoidRootPart.Position
					n74 = 0
					continue
				end
				n74 += result
				if n74 > 0.1 then
					break
				end
			end
			if exitTo == 1 then
				return true
			end
			if exitTo ~= 2 then
				return true
			end
		end
		if p461 then
			while not (p460.cancelled or p460.cancelled2 or not combococonut[v3137]) do
				Humanoid:Move(Vector3.zero, false)
				RunService.PreRender:Wait()
			end
		else
			while not (p460.cancelled or p460.cancelled2 or not combococonut[v3137]) do
				RunService.Heartbeat:Wait()
			end
		end
		return true
	end, true, "combococonut", {
		"loot",
		"nowait"
	})
	t1:Add("avoidmobs", function(p462)
		local t194 = {}
		local v3158
		for k in t18.mob do
			local MonsterType = k:FindFirstChild("MonsterType")
			local Value4 = MonsterType and MonsterType.Value
			local Target = k:FindFirstChild("Target")
			local Home = k:FindFirstChild("Home")
			if Value4 and Home and Home.Value and Target and Target.Value and Target.Value.Name == LocalPlayer.Name and (Value4 == "Ladybug" or Value4 == "Rhino Beetle" or Value4 == "Spider" or Value4 == "Mantis" or Value4 == "Scorpion" or Value4 == "Werewolf") then
				v3158 = true
				t194[Home.Value.Name] = Value4
			end
		end
		if v3158 then
			return u2117(p462, t194, true)
		end
		t1.tasks.avoidmobs = nil
	end, true, "avoidmobs", {"ignoreavoidmobs"})
	local function v3164()
		t18.sprinklers = nil
		t1.context.cancelled = true
	end
	t10:Add("died", Humanoid.Died:Connect(v3164))
	t10:Add("character", LocalPlayer.CharacterAdded:Connect(function(character)
		Character = character
		local newHum = character:WaitForChild("Humanoid", 10)
		local newHrp = character:WaitForChild("HumanoidRootPart", 10)
		if not (newHum and newHrp and character.Parent and Character == character) then
			return
		end
		Humanoid = newHum
		HumanoidRootPart = newHrp
		t10:Cancel("died")
		t10:Add("died", Humanoid.Died:Connect(v3164))
	end))
	local function v3165(p463, p464, p465)
		for i_, v in ipairs(p465) do
			if p463.cancelled or p463.cancelled2 then
				return true
			end
			if u134(nil, p463, v, 4) then
				return true
			end
			if i_ > 1 then
				wait(0.1)
				v125()
				wait(0.2)
			else
				wait(0.1)
			end
			v124(p463)
			if p463.cancelled or p463.cancelled2 then
				return true
			end
			Events.PlayerActivesCommand:FireServer({
				Name = "Sprinkler Builder"
			})
			if#p465 > 1 and i_ < #p465 then
				wait(0.8)
			end
		end
	end
	t1:Add("sprinklers", function(p466)
		if t18.sprinklers == u65 or t2.followfield ~= u65 and t12.misc.sprinkleronly then
			return
		end
		local equippedSprinkler = u60(ClientStatCache.Get, nil, "EquippedSprinkler")
		local t195
		local spCenter = Position
		if p466.onesprinkler then
			t195 = {p466.origin}
		elseif equippedSprinkler == "The Supreme Saturator" or equippedSprinkler == "Basic Sprinkler" then
			t195 = {t12.autofarm.sprinklerpos == "Top" and Position + Vector3.new(0, 0, - vector3.Z / 4) or t12.autofarm.sprinklerpos == "Bottom" and Position + Vector3.new(0, 0, vector3.Z / 4) or Position}
		elseif equippedSprinkler == "Silver Soakers" then
			t195 = {
				spCenter + Vector3.new( - 12, 0, - 12),
				spCenter + Vector3.new(12, 0, 12)
			}
		elseif equippedSprinkler == "Golden Gushers" then
			local t196 = {
				spCenter + Vector3.new(12, 0, - 12),
				spCenter + Vector3.new( - 16, 0, - 12),
				spCenter + Vector3.new(0, 0, 12)
			}
			t195 = t196
		elseif equippedSprinkler == "Diamond Drenchers" then
			t195 = {
				spCenter + Vector3.new( - 16, 0, 0),
				spCenter + Vector3.new(16, 0, 0),
				spCenter + Vector3.new(0, 0, 16),
				spCenter + Vector3.new(0, 0, - 16)
			}
		end
		if t195 and v3165(p466, equippedSprinkler, t195) then
			return true
		end
		t18.sprinklers = u65
	end, true, "sprinklers", {
		"combofield",
		"loot",
		"ignoresprinklers"
	})
	t1:Add("materials", u140, true, "materials", {"ignoremats"})
	t1:Add("xflame", function(p467)
		local autofarm = t12.autofarm
		local scorchingStarAura, v3176 = u60(BuffTile.GetBuffInfo, "Scorching Star Aura")
		if not scorchingStarAura or autofarm.scorchingscore ~= 0 and autofarm.scorchingscore < v3176 then
			return
		end
		local precision, v3178 = u60(BuffTile.GetBuffInfo, "Precision")
		if (autofarm.precise or autofarm.precisemark) and v3178 == 10 and (autofarm.trackprecise and (60 -(os.time()- precision) <=(autofarm.precisemin or 30)) or (not autofarm.trackprecise and os.time()- precision > 40)) and t1.tasks.precise then
			local precise = t18.precise
			local v3180
			local v3181
			local v3182
			local v3183
			for k, v in precise do
				if p467.cancelled or p467.cancelled2 then
					return true
				end
				v3180 = true
				if not v.Touched and v.Field == u65 and not t18.collected[k] then
					local Position2 = v.Position
					local v3187 = Position2.X - HumanoidRootPart.Position.X
					local v3188 = Position2.Z - HumanoidRootPart.Position.Z
					local v3189 = v3187 * v3187 + v3188 * v3188
					local _wsP1 = math.max(12, (Humanoid and Humanoid.WalkSpeed) or 28)
					local _pingP1 = ((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.6
					if not (v.End - os.clock() - 0.5 < (math.sqrt(v3189) / _wsP1 + _pingP1)) and (not v3182 or v3189 < v3183) and (not p467.avoid or not v122(Position2, p467.avoid)) then
						v3183 = v3189
						v3182 = Position2
						v3181 = k
					end
				end
			end
			if v3182 and u134(nil, p467, v3182, 6, precise, v3181, nil, t18.collected) then
				return true
			end
			if not v3180 then
				t1.tasks.precise = nil
			end
		end
		if purple then
			local v3190 = t18.field[u65]
			local v3191
			local v3192
			local v3193
			for k, v in v3190.bufftoken do
				if p467.cancelled or p467.cancelled2 then
					return true
				end
				local Position2 = v.Position
				if v.Buff == "Precision" and (p467.ignoreheight or math.abs(Position2.Y - HumanoidRootPart.Position.Y) < 6) then
					local v3197 = Position2.X - HumanoidRootPart.Position.X
					local v3198 = Position2.Z - HumanoidRootPart.Position.Z
					local v3199 = v3197 * v3197 + v3198 * v3198
					if (not v3192 or v3199 < v3193) and (not p467.avoid or not v122(Position2, p467.avoid)) then
						v3191 = k
						v3192 = Position2
						v3193 = v3199
					end
				end
			end
			if v3192 and u134(nil, p467, v3192, 4, v3190.bufftoken, v3191, true) then
				return true
			end
		end
		local t197 = {}
		local flame = t18.flame
		local n75 = 0
		local v3203
		local vector32
		local v3205 = vector3.X * 0.5
		local v3206 = vector3.Z * 0.5
		for k, v in flame do
			if p467.cancelled or p467.cancelled2 then
				return true
			end
			if v.Active then
				if not v.Field then
					v.Field = v67(k)
					if not v.Field then
						flame[k] = nil
						continue
					end
				end
				if v.Field == u65 then
					if p467.range then
						local v3209 = k.X - p467.origin.X
						local v3210 = k.Z - p467.origin.Z
						if p467.range * p467.range < v3209 * v3209 + v3210 * v3210 then
							continue
						end
					end
					t197[k] = true
				end
			end
		end
		for i_ = Position.X - v3205, Position.X + v3205, 3 do
			for i_2 = Position.Z - v3206, Position.Z + v3206, 3 do
				if p467.cancelled or p467.cancelled2 then
					return true
				end
				local n76 = 0
				local n77 = 0
				for k in t197 do
					local v3216 = k.X - i_
					local v3217 = k.Z - i_2
					local v3218 = v3216 * v3216 + v3217 * v3217
					if v3218 <= 225 then
						n76 += 1
						n77 += v3218
					end
				end
				if (n75 < n76 or n76 == n75 and n76 > 0 and n77 < v3203) and not p467.avoid then
					v3203 = n77
					n75 = n76
					vector32 = Vector3.new(i_, 0, i_2)
				end
			end
		end
		if vector32 then
			return u134(true, p467, vector32, 5)
		end
	end, true, "xflame", {"loot"})
	t1:Add("xflamelineup", function(p468)
		if t18.xflame and t18.xflame >= 18 and (t18.scorching and t12.autofarm.xflametokens <= t18.scorching or u60(BuffTile.GetBuffInfo, "Scorching Star Aura")) then
			p468.origin = Position
			p468.range = t18.xflame >= 22 and 30 or 40
			p468.xflame = true
			if t1.tasks.precise then
				local precise = t18.precise
				local v3220
				local v3221
				local v3222
				local v3223
				for k, v in precise do
					if p468.cancelled or p468.cancelled2 then
						return true
					end
					v3220 = true
					if v.Field == u65 then
						local Position2 = v.Position
						local v3227 = Position2.X - p468.origin.X
						local v3228 = Position2.Z - p468.origin.Z
						local v3229 = v3227 * v3227 + v3228 * v3228
						local _pdx2 = Position2.X - HumanoidRootPart.Position.X
						local _pdz2 = Position2.Z - HumanoidRootPart.Position.Z
						local _wsP2 = math.max(12, (Humanoid and Humanoid.WalkSpeed) or 28)
						local _pingP2 = ((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.6
						if not (v.End - os.clock() - 0.5 < (math.sqrt(_pdx2 * _pdx2 + _pdz2 * _pdz2) / _wsP2 + _pingP2)) and (not v3222 or v3229 < v3223) and v3229 < p468.range * p468.range then
							if p468.avoid then
								if v122(Position2, p468.avoid) then
									continue
								end
							end
							v3221 = k
							v3222 = Position2
							v3223 = v3229
						end
					end
				end
				if v3222 then
					if u134(nil, p468, v3222, 6, precise, v3221, nil, t18.collected) then
						return true
					end
					local now2 = os.clock()
					while not p468.cancelled and not p468.cancelled2 and precise[v3221] and os.clock()- now2 < 4 do
						RunService.Heartbeat:Wait()
					end
					return true
				end
				if not v3220 then
					t1.tasks.precise = nil
				end
			end
		end
	end, true, "xflamelineup", {
		"avoid",
		"loot",
		"range",
		"origin"
	})
	t1:Add("preciseavoid", function(p469)
		local autofarm = t12.autofarm
		if not (autofarm.precise or autofarm.precisemark or t12.convert.precisestand and LocalPlayer.CoreStats.Pollen.Value / LocalPlayer.CoreStats.Capacity.Value * 100 >= t12.convert.precisestandat) then
			return
		end
		local precision, v3233 = u60(BuffTile.GetBuffInfo, "Precision")
		local scorchingStarAura = autofarm.scorching and u60(BuffTile.GetBuffInfo, "Scorching Star Aura")
		if scorchingStarAura then
			local n78 = 0
			for _ in t18.precisemark do
				n78 += 1
			end
			if n78 < 3 then
				scorchingStarAura = false
			end
		end
		local _allowPreciseMark = (autofarm.precisemark == true) or (autofarm.smartPreciseMark == true and not (t18 and t18._smartConservePrecision == true))
		local v3237 = not scorchingStarAura and _allowPreciseMark and (v3233 and v3233 >= 10) and os.time() - precision < 30
		local precise = t18.precise
		local v3239
		local v3240
		local v3241
		local v3242
		local n79 = 0
		for k, v in precise do
			if p469.cancelled or p469.cancelled2 then
				return true
			end
			n79 += 1
			if v.Touched or v.Field ~= u65 or t18.collected[k] then
				continue
			end
			local s14 = "Collect"
			if v3237 then
				s14 = nil
				local n80 = 0
				local v3248 = t18.precisegroup[k]
				for k2, v2 in t18.precisegroup do
					if p469.cancelled or p469.cancelled2 then
						return true
					end
					if v3248 == v2 then
						n80 += 1
						local v3251 = precise[k2]
						if v3251 and not v3251.Mark and v3251.Touched then
							s14 = "Collect"
						end
					end
				end
				if not s14 then
					if n80 == 3 and v.Mark then
						s14 = "Purple"
					else
						if not p469.avoid then
							p469.avoid = {}
						end
						p469.avoid[v.Position] = 8
					end
				end
			end
			if s14 then
				local Position2 = v.Position
				local v3253 = Position2.X - HumanoidRootPart.Position.X
				local v3254 = Position2.Z - HumanoidRootPart.Position.Z
				local v3255 = v3253 * v3253 + v3254 * v3254
				local _wsP3 = math.max(12, (Humanoid and Humanoid.WalkSpeed) or 28)
				local _pingP3 = ((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.6
				if not (v.End - os.clock() - 0.5 < (math.sqrt(v3255) / _wsP3 + _pingP3)) and (not v3240 or not (v3241 <= v3255)) then
					if (p469.xflame or p469._planterFarmRadius) and p469.range then
						local v3256 = Position2.X - p469.origin.X
						local v3257 = Position2.Z - p469.origin.Z
						if p469.range * p469.range < v3256 * v3256 + v3257 * v3257 then
							continue
						end
					end
					if not p469.avoid or not v122(Position2, p469.avoid) then
						v3242 = s14
						v3241 = v3255
						v3240 = Position2
						v3239 = k
					end
				end
			end
		end
		if v3240 then
			p469.precise = {
				v3242,
				v3239,
				v3240
			}
		elseif n79 == 0 then
			t1.tasks.precise = nil
		end
	end, true, "precise", {"loot"})
	t1:Add("precisemaintain", function(p470)
		if p470.precise then
			local precision, v3259 = u60(BuffTile.GetBuffInfo, "Precision")
			if not v3259 or v3259 < 10 or (t12.autofarm.trackprecise and (60 -(os.time()- precision) <=(t12.autofarm.precisemin or 30)) or (not t12.autofarm.trackprecise and os.time()- precision > 40)) then
				local v3260
				for _, v in ipairs(t1.fallback) do
					if v.name == "precise" then
						v3260 = v
						break
					end
				end
				t1.task2 = v3260
				return v3260.fn(p470)
			end
		end
	end, true, "precise", {"loot"})
	t1:Add("showers", function(p471, p472)
		local shower = t18.shower
		local smartOn =(t12 and t12.autofarm and t12.autofarm.smartshower ~= false)
		local function flatDist(a, b)
			local dx = b.X - a.X
			local dz = b.Z - a.Z
			return math.sqrt(dx * dx + dz * dz)
		end
		local sCfg = (t12 and t12.autofarm and type(t12.autofarm.showerCfg) == "table") and t12.autofarm.showerCfg or {}
		local function sNum(k, def)
			local v = sCfg[k]
			if type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge then
				return v
			end
			return def
		end
		if t18 and not t18._starEspCleaned then
			t18._starEspCleaned = true
			pcall(function()
				local roots = {
					_G._AtlasGetESPRoot and _G._AtlasGetESPRoot() or nil,
					workspace:FindFirstChild("Terrain"),
					workspace,
				}
				for _, rt in ipairs(roots) do
					local old = rt and rt:FindFirstChild("_AtlasStarShowerESP")
					if old then pcall(old.Destroy, old) end
				end
			end)
		end
		local _shPingAt, _shPingLead = 0, 0.04
		local function getPingLead(nowTs)
			if (nowTs - _shPingAt) >= 0.35 then
				_shPingAt = nowTs
				local ps = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
				_shPingLead = math.clamp((tonumber(ps) or 0.06) * 0.5, 0.02, 0.22)
			end
			return _shPingLead
		end
		local function _syncServerEnd(entry, nowTs, srvNow)
			if srvNow and entry and entry.ServerEnd then
				local rem = entry.ServerEnd - srvNow
				if rem >= -0.5 and rem <= 6.5 then
					entry.End = nowTs + rem
					return rem
				end
				entry.ServerEnd = nil
			end
			return (tonumber(entry and entry.End) or 0) - nowTs
		end
		local function getRadii(entry)
			local r = entry and entry.Radius
			if r and r > 2 then
				return math.clamp(r + sNum("catchRadiusPad", 0.5), sNum("catchRadiusMin", 4.2), sNum("catchRadiusMax", 10.5)),
					math.clamp(r + sNum("edgeRadiusPad", -0.4), sNum("edgeRadiusMin", 3.6), sNum("edgeRadiusMax", 9.5))
			end
			return sNum("defaultCatchRadius", 5.6), sNum("defaultEdgeRadius", 4.9)
		end
		local function hasPlayerGlider()
			if t12 and t12.vars and t12.vars.gliderspeed == false then return false end
			if t18 and t18._hasGliderCache ~= nil then return t18._hasGliderCache end
			local ok = false
			pcall(function()
				if Character and (Character:FindFirstChild("Glider") or Character:FindFirstChild("Parachute")) then
					ok = true; return
				end
				local bp = LocalPlayer and LocalPlayer:FindFirstChild("Backpack")
				if bp and (bp:FindFirstChild("Glider") or bp:FindFirstChild("Parachute")) then
					ok = true; return
				end
				local stats = ClientStatCache and u60(ClientStatCache.Get)
				if type(stats) == "table" and type(stats.EquippedAccessories) == "table" then
					for _, acc in stats.EquippedAccessories do
						local s = string.lower(tostring(acc))
						if string.find(s, "glider", 1, true) or string.find(s, "parachute", 1, true) then
							ok = true; return
						end
					end
				end
				if t12 and t12.vars and t12.vars.gliderspeed == true then
					ok = true
				end
			end)
			if ok and t18 then t18._hasGliderCache = true end
			return ok
		end
		local function isSafePoint(pt)
			if (p471.xflame or p471._planterFarmRadius) and p471.range then
				local ox = pt.X - p471.origin.X
				local oz = pt.Z - p471.origin.Z
				if p471.range * p471.range < ox * ox + oz * oz then
					return false
				end
			end
			if p471.avoid and v122(pt, p471.avoid) then
				return false
			end
			return true
		end
		local function axisEdgePoint(fromPos, fromEdgeR, toPos, toEdgeR)
			local dx = toPos.X - fromPos.X
			local dz = toPos.Z - fromPos.Z
			local d = math.sqrt(dx * dx + dz * dz)
			if d < 0.05 then
				return fromPos
			end
			local offset
			if toEdgeR and d <=(fromEdgeR + toEdgeR) then
				offset = math.clamp(((d - toEdgeR) + fromEdgeR) * 0.5, 0, fromEdgeR)
			else
				offset = fromEdgeR
			end
			local inv = offset / d
			return Vector3.new(fromPos.X + dx * inv, fromPos.Y, fromPos.Z + dz * inv)
		end
		local _cachedShField, _cachedShCenter = nil, nil
		local function getFieldCenter()
			if _cachedShField == u65 and _cachedShCenter then
				return _cachedShCenter
			end
			local fz = workspace:FindFirstChild("FlowerZones")
			local z = u65 and fz and fz:FindFirstChild(u65)
			if z then
				_cachedShField = u65
				_cachedShCenter = z.Position
				return _cachedShCenter
			end
			return nil
		end
		local _shSortFn = function(a, b)
			local aEnd, bEnd = tonumber(a.data and a.data.End) or 0, tonumber(b.data and b.data.End) or 0
			if aEnd ~= bEnd then
				return aEnd < bEnd
			end
			return (tonumber(a.data and a.data.Start) or 0) < (tonumber(b.data and b.data.Start) or 0)
		end
		local function collectCands(now, respectFastFilter)
			local hasAny = false
			local cands = {}
			local _okSrv, _srvNow = pcall(function() return workspace:GetServerTimeNow() end)
			local srvNow = (_okSrv and type(_srvNow) == "number") and _srvNow or nil
			for k, v in shower do
				if p471.cancelled or p471.cancelled2 then
					return hasAny, nil, true
				end
				hasAny = true
				if not v.Field then
					v.Field = v67(k)
					if not v.Field then
						shower[k] = nil
						continue
					end
				end
				local remS = _syncServerEnd(v, now, srvNow)
				if v.Field == u65 and remS > 0 then
					local fastWin = sNum("fastWindowSec", 1)
					if not respectFastFilter or not t12.detected.fastshower or not (remS > fastWin) then
						if isSafePoint(k) then
							local catchR, edgeR = getRadii(v)
							table.insert(cands, {
								key = k,
								pos = k,
								data = v,
								catchR = catchR,
								edgeR = edgeR,
							})
						end
					end
				end
			end
			if #cands > 1 then
				table.sort(cands, _shSortFn)
			end
			return hasAny, cands, false
		end
		local function _turnAccelPenalty(curVel, fromPos, toPos)
			if not curVel then return 0 end
			local vx, vz = curVel.X, curVel.Z
			local vSq = vx * vx + vz * vz
			if vSq < 36 then return 0.04 end
			local dx, dz = toPos.X - fromPos.X, toPos.Z - fromPos.Z
			local dSq = dx * dx + dz * dz
			if dSq < 1 then return 0 end
			local cosA = (vx * dx + vz * dz) / math.sqrt(vSq * dSq)
			if cosA < 0.25 then return 0.08 end
			if cosA < 0.7 then return 0.04 end
			return 0
		end
		-- Use honest actual WalkSpeed (movement loop uses Humanoid:Move, never opens glider)
		local function _effectiveMoveSpeed(ws)
			local minWs = math.max(1, sNum("minWalkSpeed", 16))
			return math.max(minWs, ws or minWs)
		end
		local function canStartStar(c, hrpPos, now, ws, strictWindow, curVel)
			if t12.detected.fastshower then
				return (c.data.End - now) <= sNum("fastWindowSec", 1)
			end
			local effSpd = _effectiveMoveSpeed(ws)
			local d = math.max(0, flatDist(hrpPos, c.pos) - c.catchR)
			if d <= 0 then
				return true
			end
			local dt = d / effSpd + _turnAccelPenalty(curVel, hrpPos, c.pos)
			local pingLead = getPingLead(now)
			local arrive = now + dt + pingLead
			if strictWindow then
				if (p472 and (c.data.End - arrive > sNum("strictLeadSec", 1.2))) then
					return false
				end
				return arrive <= (c.data.End + sNum("arriveSlack", 0.05))
			end
			return arrive <= (c.data.End + sNum("looseArriveSlack", 0.08))
		end
		local function planChain(cands, startPos, startTime, ws, prevStar, requireStartGate, strictWindow, maxDepth, curVel)
			-- Optimal time-windowed route planner using actual WalkSpeed ETA, zero-travel overlap bonus,
			-- ring-edge chaining, and tie-breaking by urgent Inspire/buffs.
			local bestCount = 0
			local bestScore = -1e9
			local bestDist = math.huge
			local bestEnd = math.huge
			local bestFirst = nil
			local bestSecond = nil
			local bestSecondSlack = nil
			local used = {}
			local limit = math.min(#cands, math.max(1, math.floor(sNum("maxCandidates", 14))))
			local effDepth = math.min(maxDepth or math.max(1, math.floor(sNum("maxDepth", 6))), limit)
			local nodes = 0
			local MAX_NODES = math.max(50, math.floor(sNum("maxNodes", 1600)))
			local effSpd = _effectiveMoveSpeed(ws)
			local arriveSlack = sNum("arriveSlack", 0.05)
			local planPing = getPingLead(startTime)
			local depthScore = sNum("depthScore", 100)
			local weightScore = sNum("weightScore", 10)
			local distPenalty = sNum("distPenalty", 0.14)
			local inspPen = sNum("inspirePenalty", 0.045)
			local inspEndPen = sNum("inspireEndPenalty", 0.03)
			local buffEndPen = sNum("buffEndPenalty", 0.015)
			local beesmasW = sNum("beesmasWeight", 1.05)
			local normalW = sNum("normalWeight", 1.25)
			local inspUrgent = t18 and t18._smartInspireUrgentPos or nil
			local buffUrgent = t18 and t18._smartBuffUrgentPos or nil
			local function legTime(a, b, rad, isFirst)
				local d = math.max(0, flatDist(a, b) - rad)
				if d <= 0 then
					return 0, 0
				end
				local extra = isFirst and (_turnAccelPenalty(curVel, a, b) + planPing) or 0
				return d, d / effSpd + extra
			end
			local function starWeight(c)
				if c and c.data and c.data.Kind == "beesmas" then return beesmasW end
				return normalW
			end
			local function routePenalty(firstStar, pathEndPos)
				local pen = 0
				if firstStar and inspUrgent then
					pen += flatDist(firstStar.pos, inspUrgent) * inspPen
				end
				if pathEndPos and inspUrgent then
					pen += flatDist(pathEndPos, inspUrgent) * inspEndPen
				end
				if pathEndPos and buffUrgent then
					pen += flatDist(pathEndPos, buffUrgent) * buffEndPen
				end
				return pen
			end
			local function dfs(curPos, curTime, lastStar, depth, totalDist, totalWeight, first, second, secondSlack)
				nodes += 1
				if nodes > MAX_NODES then return end
				local score = depth * depthScore + totalWeight * weightScore - totalDist * distPenalty - routePenalty(first, curPos)
				if depth > bestCount
					or (depth == bestCount and score > bestScore + 0.05)
					or (depth == bestCount and math.abs(score - bestScore) <= 0.05 and (totalDist < bestDist - 0.05 or (math.abs(totalDist - bestDist) <= 0.05 and first and first.data.End < bestEnd))) then
					bestCount = depth
					bestScore = score
					bestDist = totalDist
					bestEnd = first and first.data.End or math.huge
					bestFirst = first
					bestSecond = second
					bestSecondSlack = secondSlack
				end
				if depth >= effDepth then return end
				local remPossible = 0
				for idx = 1, limit do
					local c = cands[idx]
					if not used[c.key] and c.data.End > curTime - arriveSlack then
						remPossible += 1
					end
				end
				if depth + remPossible < bestCount then return end
				for idx = 1, limit do
					local c = cands[idx]
					if not used[c.key] and c.data.End > curTime - arriveSlack then
						local ok = false
						local nextArr = 0
						local legDist = 0
						if depth == 0 and not lastStar then
							if not requireStartGate or canStartStar(c, curPos, curTime, ws, strictWindow, curVel) then
								local dtLeg
								legDist, dtLeg = legTime(curPos, c.pos, c.catchR, true)
								nextArr = curTime + dtLeg
								ok = nextArr <= (c.data.End + arriveSlack)
							end
						else
							local leavePt = lastStar and axisEdgePoint(lastStar.pos, lastStar.edgeR, c.pos, c.edgeR) or curPos
							local leaveTime = lastStar and math.max(curTime, lastStar.data.End) or curTime
							local dtLeg
							legDist, dtLeg = legTime(leavePt, c.pos, c.catchR, false)
							nextArr = leaveTime + dtLeg
							if nextArr <= (c.data.End + arriveSlack) then
								ok = true
							end
						end
						if ok then
							local slack = c.data.End - nextArr
							used[c.key] = true
							dfs(
								c.pos,
								math.max(nextArr, c.data.End),
								c,
								depth + 1,
								totalDist + legDist,
								totalWeight + starWeight(c),
								first or c,
								(depth == 1 and c) or second,
								(depth == 1 and slack) or secondSlack
							)
							used[c.key] = nil
						end
					end
				end
			end
			if prevStar then
				used[prevStar.key] = true
				dfs(prevStar.pos, math.max(startTime, prevStar.data.End), prevStar, 0, 0, 0, nil, nil, nil)
				used[prevStar.key] = nil
			else
				dfs(startPos, startTime, nil, 0, 0, 0, nil, nil, nil)
			end
			return bestFirst, bestSecond, bestCount, bestSecondSlack
		end
		local function computeStandPoint(star1, star2, fieldCenter, cands)
			if star2 then
				-- Check if multiple upcoming stars overlap star1 (catch 2-3 simultaneously with zero travel)
				local d12 = flatDist(star1.pos, star2.pos)
				if d12 <= (star1.edgeR + star2.edgeR) then
					local cx, cz, cnt = star2.pos.X, star2.pos.Z, 1
					if cands then
						local e1 = star1.data.End or 0
						for i = 1, #cands do
							local c = cands[i]
							if c.key ~= star1.key and c.key ~= star2.key and math.abs((c.data.End or 0) - e1) <= 0.45 then
								if flatDist(star1.pos, c.pos) <= (star1.edgeR + c.edgeR) then
									cx += c.pos.X
									cz += c.pos.Z
									cnt += 1
									if cnt >= 4 then break end
								end
							end
						end
					end
					local targetP = Vector3.new(cx / cnt, star1.pos.Y, cz / cnt)
					local ovPt = axisEdgePoint(star1.pos, star1.edgeR, targetP, (cnt == 1) and star2.edgeR or 0)
					if isSafePoint(ovPt) then
						return ovPt
					end
				end
				local scales = (type(sCfg.edgeScales) == "table" and #sCfg.edgeScales > 0) and sCfg.edgeScales or {1.0, 0.72, 0.42}
				for _, sc in ipairs(scales) do
					if type(sc) == "number" then
						local pt = axisEdgePoint(star1.pos, star1.edgeR * sc, star2.pos, star2.edgeR)
						if isSafePoint(pt) then
							return pt
						end
					end
				end
				return star1.pos
			end
			if fieldCenter then
				local dCenter = flatDist(star1.pos, fieldCenter)
				if dCenter > sNum("centerBiasMinDist", 2) then
					local pt = axisEdgePoint(star1.pos, math.min(star1.edgeR * sNum("centerBiasScale", 0.65), dCenter * 0.5), fieldCenter, nil)
					if isSafePoint(pt) then
						return pt
					end
				end
			end
			return star1.pos
		end
		if not smartOn then
			local v3264
			local v3265
			local v3266
			local Start
			local fastWin = sNum("fastWindowSec", 1)
			local minWs = math.max(1, sNum("minWalkSpeed", 16))
			local arriveSlack = sNum("arriveSlack", 0.05)
			if t12.detected.fastshower then
				for k, v in shower do
					if p471.cancelled or p471.cancelled2 then
						return true
					end
					v3264 = true
					if not v.Field then
						v.Field = v67(k)
						if not v.Field then
							shower[k] = nil
							continue
						end
					end
					if v.Field == u65 and not (v.End - os.clock() > fastWin) and (not v3265 or not (Start <= v.Start)) then
						if isSafePoint(k) then
							v3265 = k
							Start = v.Start
						end
					end
				end
			else
				for k, v in shower do
					if p471.cancelled or p471.cancelled2 then
						return true
					end
					v3264 = true
					if not v.Field then
						v.Field = v67(k)
						if not v.Field then
							shower[k] = nil
							continue
						end
					end
					if v.Field == u65 then
						local v3274 = k.X - HumanoidRootPart.Position.X
						local v3275 = k.Z - HumanoidRootPart.Position.Z
						local v3276 = v3274 * v3274 + v3275 * v3275
						local Start2 = v.Start
						local walkspeed2 = math.max(minWs, Humanoid.WalkSpeed or minWs)
						local v3279 = math.sqrt(v3276) / walkspeed2
						local v3280 = os.clock() + v3279
						if (not p472 or not (v.End - v3280 > fastWin)) and v3280 <= (v.End + arriveSlack) then
							local v3281 = Start2 + v3279 +(v.End - v3280)
							if not v3265 or not (v3266 <= v3281) then
								if isSafePoint(k) then
									v3265 = k
									v3266 = v3281
								end
							end
						end
					end
				end
			end
			if not v3265 then
				if not v3264 then
					t1.tasks.showers = nil
				end
				if t18 then t18._smartStarPlan = nil end
				return
			end
			if t1.task2 then t1.task2.priority = t1.priority.preciseavoid end
			local now2 = os.clock()
			local Position2 = HumanoidRootPart.Position
			local n81 = 0
			local exitTo
			while true do
				if p471.cancelled or p471.cancelled2 or not shower[v3265] then
					exitTo = 1
					break
				end
				local v3292 = v3265.X - HumanoidRootPart.Position.X
				local v3293 = v3265.Z - HumanoidRootPart.Position.Z
				if v3292 * v3292 + v3293 * v3293 < 16 then
					exitTo = 2
					break
				end
				Humanoid:Move(Vector3.new(v3292, 0, v3293).Unit, false)
				local result = RunService.PreRender:Wait()
				if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position2).magnitude < 0.1) then
					Position2 = HumanoidRootPart.Position
					n81 = 0
					continue
				end
				n81 += result
				if n81 > 0.1 then
					break
				end
			end
			if exitTo ~= 2 then
				return true
			end
			if _G._AtlasBrakeHorizontal then _G._AtlasBrakeHorizontal(0.0) end
			if p472 then
				while not p471.cancelled and not p471.cancelled2 and shower[v3265] do
					Humanoid:Move(Vector3.zero, false)
					if _G._AtlasBrakeHorizontal then _G._AtlasBrakeHorizontal(0.0) end
					RunService.PreRender:Wait()
				end
			else
				while not (p471.cancelled or p471.cancelled2 or not shower[v3265]) do
					RunService.Heartbeat:Wait()
				end
			end
			return true
		end
		if not (Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent) then
			return
		end
		local now0 = os.clock()
		local minWs0 = math.max(1, sNum("minWalkSpeed", 16))
		local ws0 = math.max(minWs0, Humanoid.WalkSpeed or minWs0)
		local hrp0 = HumanoidRootPart.Position
		local vel0 = HumanoidRootPart.AssemblyLinearVelocity
		local initDepth = math.max(1, math.floor(sNum("maxDepth", 6)))
		local holdDepth = math.max(1, math.floor(sNum("holdNextDepth", 4)))
		local replanInt = math.max(0.01, sNum("replanInterval", 0.06))
		local holdReplanInt = math.max(0.01, sNum("holdReplanInterval", 0.05))
		local finalPullRem = sNum("finalPullRemSec", 0.42)
		local stuckStart = sNum("stuckMoveStart", 0.25)
		local stuckThresh = sNum("stuckMoveThreshold", 0.1)
		local stuckLimit = sNum("stuckTimeout", 0.18)
		local moveMinD = sNum("moveMinDist", 0.05)
		local holdStopSq = sNum("holdStopDistSq", 0.16)
		local hasAny, allCands, cancelled = collectCands(now0, false)
		if cancelled then
			return true
		end
		if not allCands or #allCands == 0 then
			if not hasAny then
				t1.tasks.showers = nil
			end
			if t18 then t18._smartStarPlan = nil end
			return
		end
		local star1, star2, chainCnt, s2Slack = planChain(allCands, hrp0, now0, ws0, nil, true, true, initDepth, vel0)
		if not star1 then
			if not t12.detected.fastshower and not p472 then
				star1, star2, chainCnt, s2Slack = planChain(allCands, hrp0, now0, ws0, nil, true, false, initDepth, vel0)
			end
		end
		if not star1 then
			if t18 then t18._smartStarPlan = {nextReachable = false, count = #allCands, at = now0} end
			return
		end
		if not star2 then
			local nextBest, _, _, nbSlack = planChain(allCands, star1.pos, math.max(now0, star1.data.End), ws0, star1, false, false, holdDepth, nil)
			if nextBest then
				star2 = nextBest
				s2Slack = nbSlack
			end
		end
		if t18 then
			t18._smartStarPlan = {
				curPos = star1.pos, nextPos = star2 and star2.pos or nil,
				nextReachable = (star2 ~= nil), nextSlack = s2Slack,
				chain = chainCnt, count = #allCands, at = now0,
			}
		end
		if t1.task2 then t1.task2.priority = t1.priority.preciseavoid end
		local fieldCenter = getFieldCenter()
		local standPt = computeStandPoint(star1, star2, fieldCenter, allCands)
		local lastReplan = now0
		local lastSwitchCheck = now0
		local moveStart = os.clock()
		local lastPos = hrp0
		local stuckAcc = 0
		local exitTo
		while true do
			if p471.cancelled or p471.cancelled2 or not shower[star1.key] or not (Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent) then
				exitTo = 1
				break
			end
			local curNow = os.clock()
			local curPos = HumanoidRootPart.Position
			local curVel = HumanoidRootPart.AssemblyLinearVelocity
			local pingLead = getPingLead(curNow)
			local dCenter = flatDist(curPos, star1.pos)
			if dCenter <= star1.catchR then
				exitTo = 2
				break
			end
			local curWsNow = math.max(minWs0, Humanoid.WalkSpeed or minWs0)
			if (curNow - lastReplan) >= replanInt then
				lastReplan = curNow
				-- Bail out only if star1 is clearly unreachable even with grace
				if not t12.detected.fastshower and (dCenter - star1.catchR) / curWsNow > (star1.data.End - curNow) + 0.25 then
					exitTo = 1
					break
				end
				local _, liveCands, cxl = collectCands(curNow, false)
				if cxl then
					return true
				end
				if liveCands and #liveCands > 0 then
					-- Switch target mid-flight if a strictly better chain just spawned
					if not t12.detected.fastshower and (curNow - lastSwitchCheck) >= 0.15 and (star1.data.End - curNow) > 0.7 and dCenter > (star1.catchR + 4) then
						lastSwitchCheck = curNow
						local alt1, alt2, altCnt, altSlack = planChain(liveCands, curPos, curNow, curWsNow, nil, true, true, initDepth, curVel)
						if alt1 and alt1.key ~= star1.key and altCnt > chainCnt then
							star1 = alt1
							star2 = alt2
							chainCnt = altCnt
							s2Slack = altSlack
							standPt = computeStandPoint(star1, star2, fieldCenter, liveCands)
							moveStart = curNow
							lastPos = curPos
							stuckAcc = 0
							continue
						end
					end
					local nextBest, _, _, nbSlack = planChain(liveCands, star1.pos, math.max(curNow, star1.data.End), curWsNow, star1, false, false, holdDepth, nil)
					star2 = nextBest
					s2Slack = nbSlack
					standPt = computeStandPoint(star1, star2, fieldCenter, liveCands)
					if t18 then
						t18._smartStarPlan = {
							curPos = star1.pos, nextPos = star2 and star2.pos or nil,
							nextReachable = (star2 ~= nil), nextSlack = s2Slack,
							chain = chainCnt, count = #liveCands, at = curNow,
						}
					end
				end
			end
			local rem = star1.data.End - curNow
			local moveTarget = (rem <= (finalPullRem + pingLead) and dCenter > (star1.catchR - 0.55)) and star1.pos or standPt
			-- Short velocity-predicted position for crisp braking with zero overshoot
			local predX = curPos.X + curVel.X * 0.055
			local predZ = curPos.Z + curVel.Z * 0.055
			local dx = moveTarget.X - curPos.X
			local dz = moveTarget.Z - curPos.Z
			local dm = math.sqrt(dx * dx + dz * dz)
			if dm > moveMinD then
				local hSpd = math.sqrt(curVel.X * curVel.X + curVel.Z * curVel.Z)
				local pdx, pdz = moveTarget.X - predX, moveTarget.Z - predZ
				local pdm = math.sqrt(pdx * pdx + pdz * pdz)
				local brakeDist = (hSpd * hSpd) / 130
				if dCenter <= (star1.catchR + 2.0) and hSpd > 12 and (dm <= brakeDist or pdm <= 0.65) then
					Humanoid:Move(Vector3.zero, false)
					if _G._AtlasBrakeHorizontal then _G._AtlasBrakeHorizontal(0.05) end
				else
					Humanoid:Move(Vector3.new(dx / dm, 0, dz / dm), false)
				end
			end
			local dt = RunService.PreRender:Wait()
			if not (HumanoidRootPart and HumanoidRootPart.Parent) then
				exitTo = 1
				break
			end
			if (curNow - moveStart > stuckStart) and ((HumanoidRootPart.Position - lastPos).magnitude < stuckThresh) then
				stuckAcc += dt
				if stuckAcc > stuckLimit then
					break
				end
			else
				lastPos = HumanoidRootPart.Position
				stuckAcc = 0
			end
		end
		if exitTo ~= 2 then
			return true
		end
		if _G._AtlasBrakeHorizontal and HumanoidRootPart and HumanoidRootPart.Parent then
			local _bp = HumanoidRootPart.Position
			local _bdx, _bdz = standPt.X - _bp.X, standPt.Z - _bp.Z
			if (_bdx * _bdx + _bdz * _bdz) <= 6.25 then
				_G._AtlasBrakeHorizontal(0.08)
			end
		end
		lastReplan = 0
		while not p471.cancelled and not p471.cancelled2 and shower[star1.key] and Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent do
			local curNow = os.clock()
			local curPos = HumanoidRootPart.Position
			local pingLead = getPingLead(curNow)
			if (curNow - lastReplan) >= holdReplanInt then
				lastReplan = curNow
				local _, liveCands, cxl = collectCands(curNow, false)
				if cxl then
					return true
				end
				if liveCands and #liveCands > 0 then
					local curWs = math.max(minWs0, Humanoid.WalkSpeed or minWs0)
					local nextBest, _, _, nbSlack = planChain(liveCands, star1.pos, math.max(curNow, star1.data.End), curWs, star1, false, false, holdDepth, nil)
					star2 = nextBest
					s2Slack = nbSlack
					standPt = computeStandPoint(star1, star2, fieldCenter, liveCands)
					if t18 then
						t18._smartStarPlan = {
							curPos = star1.pos, nextPos = star2 and star2.pos or nil,
							nextReachable = (star2 ~= nil), nextSlack = s2Slack,
							chain = chainCnt, count = #liveCands, at = curNow,
						}
					end
				end
			end
			local remH = star1.data.End - curNow
			local dCenterH = flatDist(curPos, star1.pos)
			local holdTarget = standPt
			-- Only pull inward toward center if close to drifting outside catch radius
			if remH <= (finalPullRem + pingLead) and dCenterH > (star1.catchR - 0.55) then
				holdTarget = star1.pos
			end
			local dx = holdTarget.X - curPos.X
			local dz = holdTarget.Z - curPos.Z
			local dSq = dx * dx + dz * dz
			if dSq > holdStopSq then
				local dm = math.sqrt(dSq)
				local curV = HumanoidRootPart.AssemblyLinearVelocity
				local hSpd = math.sqrt(curV.X * curV.X + curV.Z * curV.Z)
				local predX = curPos.X + curV.X * 0.055
				local predZ = curPos.Z + curV.Z * 0.055
				local pdx, pdz = holdTarget.X - predX, holdTarget.Z - predZ
				local pdSq = pdx * pdx + pdz * pdz
				local brakeDist = (hSpd * hSpd) / 130
				if hSpd > 10 and (dm <= math.max(brakeDist, hSpd * 0.085) or pdSq <= 0.36) then
					-- Velocity-predicted kinematic braking instead of overshooting across standPt
					Humanoid:Move(Vector3.zero, false)
					if _G._AtlasBrakeHorizontal then _G._AtlasBrakeHorizontal(0.05) end
				else
					Humanoid:Move(Vector3.new(dx / dm, 0, dz / dm), false)
				end
			else
				Humanoid:Move(Vector3.zero, false)
				if _G._AtlasBrakeHorizontal then _G._AtlasBrakeHorizontal(0.0) end
			end
			RunService.PreRender:Wait()
		end
		return true
	end, true, "showers", {
		"loot",
		"nowait"
	})
	t1:Add("precise", function(p473)
		local precise = p473.precise
		if precise then
			local v3296 = t12.convert.precisestand and LocalPlayer.CoreStats.Pollen.Value / LocalPlayer.CoreStats.Capacity.Value * 100 >= t12.convert.precisestandat
			local v3297 = precise[2]
			local v3298 = precise[3]
			local precise2 = t18.precise
			if precise[1] == "Purple" then
				local v3300, v3301 = u129(p473.avoid)
				local v3302 = u130(p473, HumanoidRootPart.Position, v3298, nil, v3300, v3301)
				if p473.cancelled or p473.cancelled2 then
					return true
				end
				if not v3302 then
					t6.warn("No path to precise found")
					t18.collected[v3297] = true
					return true
				end
				for _, v in ipairs(v3302) do
					if u134(nil, p473, v.Position, 4, precise2, v3297) then
						return true
					end
				end
				local v3305 = t12.convert.precisestand and LocalPlayer.CoreStats.Pollen.Value / LocalPlayer.CoreStats.Capacity.Value * 100 >= t12.convert.precisestandat
				t18.collected[v3297] = true
				if v3305 or t12.autofarm.precisemarkstand and not u60(BuffTile.GetBuffInfo, "Scorching Star Aura") then
					local now2 = os.clock()
					t1.task2.priority = t1.priority.preciseavoid
					while not p473.cancelled and not p473.cancelled2 and precise2[v3297] and os.clock()- now2 < 4 do
						RunService.Heartbeat:Wait()
					end
				end
				return true
			end
			if v3296 then
				local now2 = os.clock()
				while v3298 and os.clock()- now2 < 4 do
					if not RunService.Heartbeat:Wait() then
						break
					end
					if p473.cancelled or p473.cancelled2 then
						return true
					end
					if u134(nil, p473, v3298, 6, precise2, v3297, nil, t18.collected) and (p473.cancelled or p473.cancelled2) then
						return true
					end
					local n82 = 0
					local n83 = 0
					local v3310
					local Position2
					local v3312
					for k, v in precise2 do
						if p473.cancelled or p473.cancelled2 then
							return true
						end
						n83 += 1
						if not (v.Touched or v.Field ~= u65 or t18.collected[k] or not not p473.avoid and v122(v.Position, p473.avoid)) then
							local v3315 = v.Position.X - HumanoidRootPart.Position.X
							local v3316 = v.Position.Z - HumanoidRootPart.Position.Z
							local v3317 = v3315 * v3315 + v3316 * v3316
							local _wsPm = math.max(12, (Humanoid and Humanoid.WalkSpeed) or 28)
							local _pingPm = ((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.6
							if not (v.End - os.clock() - 0.5 < (math.sqrt(v3317) / _wsPm + _pingPm)) then
								n82 += 1
								if not Position2 or v3317 < v3312 then
									Position2 = v.Position
									v3312 = v3317
									v3310 = k
								end
							end
						end
					end
					if not (n83 > 2) or n82 ~= 0 then
						v3298 = Position2
						v3297 = v3310
						continue
					end
					local now3 = os.clock()
					t1.task2.priority = t1.priority.preciseavoid
					while not p473.cancelled and not p473.cancelled2 and precise2[v3297] and os.clock()- now3 < 4 do
						RunService.Heartbeat:Wait()
					end
					return true
				end
			elseif u134(true, p473, v3298, 6, precise2, v3297, nil, t18.collected) then
				return true
			end
		end
	end, true, "precise", {"loot"})
	t18._meteorTryTokenLink = function(ctx, fieldName, nextKey, nextPos, nextEndTs)
		if not (t12 and t12.autofarm and t12.autofarm.meteorTokenLink and nextPos and HumanoidRootPart) then
			return false
		end
		local targetField = fieldName or u65
		if not targetField then
			return false
		end
		local nowTs = os.clock()
		local st = t18.meteorTLState
		if not st then
			st = { count = 0, lastKey = nil, lastPos = nil, usedForKey = nil, lastSeenAt = nowTs }
			t18.meteorTLState = st
		end
		if nowTs - (st.lastSeenAt or 0) > 15 then
			st.count = 0
			st.lastKey = nil
			st.lastPos = nil
			st.usedForKey = nil
		end
		st.lastSeenAt = nowTs
		local isNewTarget = false
		if nextKey ~= st.lastKey then
			if not st.lastPos then
				isNewTarget = true
			else
				local px = nextPos.X - st.lastPos.X
				local pz = nextPos.Z - st.lastPos.Z
				if px * px + pz * pz > 16 then
					isNewTarget = true
				end
			end
		end
		if isNewTarget then
			if st.lastKey ~= nil then
				st.count = (st.count or 0) + 1
			end
			st.lastKey = nextKey
			st.lastPos = nextPos
		end
		local need = math.clamp(math.floor((tonumber(t12.autofarm.meteorTokenLinkEvery) or 3) + 0.5), 2, 5)
		if (st.count or 0) < need or st.usedForKey == nextKey then
			return false
		end
		local cur = HumanoidRootPart.Position
		local segX = nextPos.X - cur.X
		local segZ = nextPos.Z - cur.Z
		local segLen = math.sqrt(segX * segX + segZ * segZ)
		if segLen < 8 then
			return false
		end
		local ws = (Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 0) and Humanoid.WalkSpeed or 24
		local bestPos, bestKey, bestTbl, bestDetour, bestCurDist
		local function consider(pos, key, tbl)
			if not pos then return end
			if math.abs(pos.Y - cur.Y) >= 8 then return end
			if ctx and ctx.avoid and v122(pos, ctx.avoid) then return end
			local vx = pos.X - cur.X
			local vz = pos.Z - cur.Z
			local proj = (vx * segX + vz * segZ) / segLen
			if proj < 2 or proj > (segLen - 1) then return end
			local perp = math.abs(vx * segZ - vz * segX) / segLen
			if perp > 16 then return end
			local dCur = math.sqrt(vx * vx + vz * vz)
			local nx = nextPos.X - pos.X
			local nz = nextPos.Z - pos.Z
			local dNext = math.sqrt(nx * nx + nz * nz)
			local detour = (dCur + dNext) - segLen
			if detour > 20 then return end
			if nextEndTs and nextEndTs > 0 and nextEndTs < math.huge then
				if (nextEndTs - nowTs) < ((dCur + dNext) / ws + 0.35) then
					return
				end
			end
			if not bestPos or detour < bestDetour - 0.1 or (math.abs(detour - bestDetour) <= 0.1 and dCur < bestCurDist) then
				bestPos = pos
				bestKey = key
				bestTbl = tbl
				bestDetour = detour
				bestCurDist = dCur
			end
		end
		local f = t18.field and t18.field[targetField]
		local tlTbl = f and f.tokenlink
		if tlTbl then
			for k, pos in tlTbl do
				consider(pos, k, tlTbl)
			end
		end
		if not bestPos then
			local col = workspace:FindFirstChild("Collectibles")
			if col then
				for _, ch in ipairs(col:GetChildren()) do
					if ch:IsA("BasePart") and ch.Transparency < 0.9 then
						local fd = ch:FindFirstChild("FrontDecal")
						if fd and fd:IsA("Decal") and string.find(tostring(fd.Texture), "1629547638", 1, true) then
							if v67(ch.Position) == targetField then
								consider(ch.Position, nil, nil)
							end
						end
					end
				end
			end
		end
		if bestPos then
			st.usedForKey = nextKey
			st.count = 0
			if bestTbl and bestKey ~= nil then
				u134(true, ctx, bestPos, 4, bestTbl, bestKey, true)
			else
				u134(nil, ctx, bestPos, 4)
			end
			return true
		end
		return false
	end
	-- Exact valuable Meteor Shower loot matcher + Token Link vs manual fallback
	_G._AtlasMeteorValuableNames = {
		["ticket"] = true, ["glitter"] = true, ["star jelly"] = true, ["purple potion"] = true,
		["atomic treat"] = true, ["diamond egg"] = true, ["gifted diamond egg"] = true,
		["mythic egg"] = true, ["super smoothie"] = true, ["star treat"] = true, ["star egg"] = true,
		["cool backpack"] = true, ["squashed head bear"] = true, ["royal symbol"] = true,
		["capricorn"] = true, ["aquarius"] = true, ["pisces"] = true, ["aries"] = true,
		["taurus"] = true, ["gemini"] = true, ["cancer"] = true, ["leo"] = true,
		["virgo"] = true, ["libra"] = true, ["scorpio"] = true, ["sagittarius"] = true,
	}
	_G._AtlasMeteorTokenBornAt = _G._AtlasMeteorTokenBornAt or setmetatable({}, {__mode = "k"})
	_G._AtlasMeteorCollectValuable = function(ctx, fieldName)
		if not fieldName or not HumanoidRootPart then return false end
		local col = workspace:FindFirstChild("Collectibles")
		if not col then return false end
		local nowC = os.clock()
		local cur = HumanoidRootPart.Position
		local ws = math.max(16, (Humanoid and Humanoid.WalkSpeed) or 26)
		local bestDrop, bestDist, bestLeft = nil, math.huge, 99
		local linkPos, linkDist = nil, math.huge
		local function _isValuableDecal(tex, obj)
			if string.find(tex, "1674871631", 1, true) then return true end -- Ticket
			local id = string.match(tex, "%d+")
			if id and t19 and t19.rares and t19.rares[id] then return true end
			local nm = string.lower(tostring(obj and obj.Name or ""))
			for key in _G._AtlasMeteorValuableNames do
				if string.find(nm, key, 1, true) then return true end
			end
			if obj then
				local parentTex = obj:FindFirstChild("BackDecal")
				local pNm = parentTex and string.lower(tostring(parentTex.Name)) or ""
				if string.find(pNm, "sign", 1, true) or string.find(pNm, "sticker", 1, true) then return true end
			end
			return false
		end
		for _, ch in ipairs(col:GetChildren()) do
			if ch:IsA("BasePart") and ch.Transparency < 0.85 and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[ch]) and v67(ch.Position) == fieldName then
				local fd = ch:FindFirstChild("FrontDecal") or ch:FindFirstChildOfClass("Decal")
				local tex = fd and tostring(fd.Texture) or ""
				local d = (ch.Position - cur).Magnitude
				if string.find(tex, "1629547638", 1, true) then
					if d < linkDist then
						linkDist = d
						linkPos = ch.Position
					end
				elseif _isValuableDecal(tex, ch) then
					local born = _G._AtlasMeteorTokenBornAt[ch]
					if not born then
						born = nowC
						_G._AtlasMeteorTokenBornAt[ch] = born
					end
					local estLeft = math.max(0, 6.0 - (nowC - born))
					if d < bestDist then
						bestDist = d
						bestDrop = ch.Position
						bestLeft = estLeft
					end
				end
			end
		end
		if not bestDrop then return false end
		local needManualTime = bestDist / ws + 0.35
		-- If Token Link exists and remaining time is comfortable -> collect via Token Link; otherwise collect manually
		if linkPos and bestLeft >= 1.6 and (linkDist / ws + 0.45) <= bestLeft and linkDist < bestDist + 14 then
			u134(nil, ctx, linkPos, 4)
		else
			u134(nil, ctx, bestDrop, 3.5)
		end
		return true
	end
	t1:Add("meteors", function(ctx)
		if not ((t12.autofarm and t12.autofarm.meteors) or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.showers)) or not u65 then
			return
		end
		if t18.meteorUtil then
			local bestKey, bestEntry = t18.meteorUtil.pickBestInField(u65, os.clock(), ctx.avoid)
			if bestEntry and bestEntry.Pos then
				if t18._meteorTryTokenLink and t18._meteorTryTokenLink(ctx, u65, bestKey or bestEntry.Pos, bestEntry.Pos, bestEntry.End) then
					if ctx.cancelled or ctx.cancelled2 then
						return true
					end
				end
				u134(nil, ctx, bestEntry.Pos, 5, t18.meteorfx, bestKey)
				return true
			end
			return
		end
		local bestPos, bestDist
		for disk in t18.meteors do
			if ctx.cancelled or ctx.cancelled2 then
				return true
			end
			if disk.Parent and disk:IsA("BasePart") and v67(disk.Position) == u65 and (not ctx.avoid or not v122(disk.Position, ctx.avoid)) then
				local dx = disk.Position.X - HumanoidRootPart.Position.X
				local dz = disk.Position.Z - HumanoidRootPart.Position.Z
				local d2 = dx * dx + dz * dz
				if not bestPos or d2 < bestDist then
					bestPos = disk.Position
					bestDist = d2
				end
			elseif not disk.Parent then
				t18.meteors[disk] = nil
			end
		end
		if bestPos then
			u134(nil, ctx, bestPos, 5)
			return true
		end
	end, true, "meteors", {"loot"})
	-- Elevate on-field falling meteor priority above showers/precise/tokens
	do
		local mp =(t1.priority.precisemaintain or t1.priority.showers or 12) - 0.1
		t1.priority.meteors = mp
		for _, entry in ipairs(t1.fallback) do
			if entry.name == "meteors" then
				entry.priority = mp
				break
			end
		end
		table.sort(t1.fallback, function(a, b)
			return a.priority < b.priority
		end)
	end
	t1:Add("triangulate", function(ctx)
		if not t12.autofarm.triangulate or not u65 then
			return
		end
		local bestPos, bestDist
		for tri in t18.triangulate do
			if ctx.cancelled or ctx.cancelled2 then
				return true
			end
			if tri.Parent and tri:IsA("BasePart") and v67(tri.Position) == u65 and (not ctx.avoid or not v122(tri.Position, ctx.avoid)) then
				local dx = tri.Position.X - HumanoidRootPart.Position.X
				local dz = tri.Position.Z - HumanoidRootPart.Position.Z
				local d2 = dx * dx + dz * dz
				if not bestPos or d2 < bestDist then
					bestPos = tri.Position
					bestDist = d2
				end
			elseif not tri.Parent then
				t18.triangulate[tri] = nil
			end
		end
		if bestPos then
			u134(nil, ctx, bestPos, 5)
			return true
		end
	end, true, "triangulate", {"loot"})
	t1:Add("puppyball", function(ctx)
		if not t12.autofarm.puppyball or not u65 then
			return
		end
		local rfTime, rfStacks = u60(BuffTile.GetBuffInfo, "Reindeer Fetch")
		if rfStacks and rfStacks >= 10 and rfTime and (os.time()- rfTime) < 15 then
			return
		end
		for ball in t18.puppyball do
			if ctx.cancelled or ctx.cancelled2 then
				return true
			end
			if ball.Parent and ball:IsA("BasePart") and v67(ball.Position) == u65 and (not ctx.avoid or not v122(ball.Position, ctx.avoid)) then
				u134(nil, ctx, ball.Position, 5)
				return true
			elseif not ball.Parent then
				t18.puppyball[ball] = nil
			end
		end
	end, true, "puppyball", {"loot"})
	local t198 = {
		inspire = "Inspire",
		focus = "Focus",
		red = "Red Boost",
		blue = "Blue Boost"
	}
	local color36, Frame2, Frame3
	do
		t1:Add("dupedsmiley", function(p474)
			local _smartSmiley = (t12.autofarm and t12.autofarm.smartSmileyChoice ~= false and t18 and t18._smartWantSmiley == true)
			if not (_smartSmiley or t12.autofarm.dupedtokens or (t12.autoquest.enabled and t30.tasks.dupedtokens)) then
				return
			end
			if t12.autofarm.smartSmileyChoice ~= false and t18 and t18._smartBlockSmiley == true then
				return
			end
			if t12.autofarm.smileyboosts and t12.autofarm.smileyboosts2 then
				for k, v in t12.autofarm.smileyboosts2 do
					if v[1] then
						if k == "morph" then
							local v3325
							local v3326, v3327, v3328 = ipairs(t19.morphs)
							local v3329 = geniter(v3326, v3327, v3328)
							while true do
								local v3330 = table.pack(v3329())
								if not v3330[1] then
									break
								elseif u60(BuffTile.GetBuffInfo, v3330[3]) then
									v3325 = true
									break
								end
							end
							if v3325 then
								continue
							end
							return
						end
						if k == "love" and not u60(BuffTile.GetBuffInfo, "Baby Love") then
							return
						end
						if k == "inspire" or k == "red" or k == "blue" or k == "focus" then
							local v3331, v3332 = u60(BuffTile.GetBuffInfo, t198[k])
							if v3331 and not (v3332 < v[2]) then
								continue
							end
							return
						end
						if k == "duped" then
							local n84 = 0
							local v3334, v3335, v3336 = pairs(t18.dupedbear)
							for _ in v3334, v3335, v3336 do
								n84 += 1
							end
							local v3338, v3339, v3340 = pairs(t18.dupedsmiley)
							for _ in v3338, v3339, v3340 do
								n84 += 1
							end
							local v3342, v3343, v3344 = pairs(t18.dupedtokens)
							for _ in v3342, v3343, v3344 do
								n84 += 1
							end
							if n84 < v[2] then
								return
							end
							continue
						end
						if k ~= "marks" then
							continue
						end
						local n85 = 0
						local v3347, v3348, v3349 = pairs(t18.precisemark)
						for _ in v3347, v3348, v3349 do
							n85 += 1
						end
						local v3351, v3352, v3353 = pairs(t18.mark)
						for _ in v3351, v3352, v3353 do
							n85 += 1
						end
						if n85 < v[2] then
							return
						end
					end
				end
			end
			local dupedsmiley = t18.dupedsmiley
			local v3356
			local v3357
			local v3358
			local v3359
			for k, v in dupedsmiley do
				if p474.cancelled or p474.cancelled2 then
					return true
				end
				v3356 = true
				local Position2 = v.Position
				if not v.Field then
					v.Field = v67(Position2)
					if not v.Field then
						dupedsmiley[k] = nil
						continue
					end
				end
				if v.Field == u65 then
					local v3363 = Position2.X - HumanoidRootPart.Position.X
					local v3364 = Position2.Z - HumanoidRootPart.Position.Z
					local v3365 = v3363 * v3363 + v3364 * v3364
					if not v3358 or not (v3359 <= v3365) then
						if (p474.xflame or p474._planterFarmRadius) and p474.range then
							local v3366 = Position2.X - p474.origin.X
							local v3367 = Position2.Z - p474.origin.Z
							if p474.range * p474.range < v3366 * v3366 + v3367 * v3367 then
								continue
							end
						end
						if not p474.avoid or not v122(Position2, p474.avoid) then
							v3357 = k
							v3358 = v
							v3359 = v3365
						end
					end
				end
			end
			if not v3358 then
				if not v3356 then
					t1.tasks.dupedsmiley = nil
				end
				return
			end
			local now2 = os.clock()
			local Position2 = HumanoidRootPart.Position
			local n86 = 0
			while true do
				if p474.cancelled or p474.cancelled2 or not dupedsmiley[v3357] then
					return true
				end
				local v3371 = v3358.Position.X - HumanoidRootPart.Position.X
				local v3372 = v3358.Position.Z - HumanoidRootPart.Position.Z
				if v3358.ChargeStart or v3371 * v3371 + v3372 * v3372 < 16 then
					while not p474.cancelled and not p474.cancelled2 and v3358.ChargeStart and os.clock()- v3358.ChargeStart <(t12.autofarm.smileytime or 4) do
						RunService.Heartbeat:Wait()
					end
					return true
				end
				Humanoid:Move(Vector3.new(v3371, 0, v3372).Unit, false)
				local result = RunService.PreRender:Wait()
				if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position2).magnitude < 0.1) then
					Position2 = HumanoidRootPart.Position
					n86 = 0
					continue
				end
				n86 += result
				if n86 > 0.1 then
					break
				end
			end
			return true
		end, true, "dupedsmiley", {"loot"})
		local t199 = {
			["Brown Bear Morph"] = "rbxassetid://1472425802",
			["Panda Bear Morph"] = "rbxassetid://1472580249",
			["Polar Bear Morph"] = "rbxassetid://1472532912",
			["Mother Bear Morph"] = "rbxassetid://2032949183",
			["Black Bear Morph"] = "rbxassetid://1472491940",
			["Science Bear Morph"] = "rbxassetid://1489734171",
			["Gummy Bear Morph"] = "rbxassetid://1837410537"
		}
		t1:Add("dupedbear", function(p475)
			local v3375, v3376, v3377, v3378, v3379, v3380, dupedbear, v3382, v3383, v3384, v3385, v3386, v3387, v3388, Position2, v3390, v3391, v3392, v3393, v3394, now2, Position3, n87, v3398, v3399, result
			if t12.autofarm.dupedtokens then
				v3375 = nil
				v3376, v3377, v3378 = ipairs(t19.morphs)
				v3379 = geniter(v3376, v3377, v3378)
				while true do
					local v3401 = table.pack(v3379())
					if not v3401[1] then
						break
					end
					v3380 = v3401[3]
					if u60(BuffTile.GetBuffInfo, v3380) then
						v3375 = t199[v3380]
						break
					end
				end
				dupedbear = t18.dupedbear
				v3382 = nil
				v3383 = nil
				v3384 = nil
				v3385 = nil
				v3386, v3387, v3388 = pairs(dupedbear)
				for k, v in v3386, v3387, v3388 do
					if p475.cancelled or p475.cancelled2 then
						return true
					end
					v3382 = true
					if v3375 ~= v.Icon then
						Position2 = v.Position
						if not v.Field then
							v.Field = v67(Position2)
							if not v.Field then
								dupedbear[k] = nil
								continue
							end
						end
						if v.Field == u65 then
							v3390 = Position2.X - HumanoidRootPart.Position.X
							v3391 = Position2.Z - HumanoidRootPart.Position.Z
							v3392 = v3390 * v3390 + v3391 * v3391
							if not v3384 or not (v3385 <= v3392) then
								if p475.xflame then
									if p475.range then
										v3393 = Position2.X - p475.origin.X
										v3394 = Position2.Z - p475.origin.Z
										if p475.range * p475.range < v3393 * v3393 + v3394 * v3394 then
											continue
										end
									end
								end
								if not p475.avoid or not v122(Position2, p475.avoid) then
									v3383 = k
									v3384 = v
									v3385 = v3392
								end
							end
						end
					end
				end
				if not v3384 then
					if not v3382 then
						t1.tasks.dupedbear = nil
					end
					return
				end
				now2 = os.clock()
				Position3 = HumanoidRootPart.Position
				n87 = 0
				while true do
					if p475.cancelled or p475.cancelled2 or not dupedbear[v3383] then
						return true
					end
					v3398 = v3384.Position.X - HumanoidRootPart.Position.X
					v3399 = v3384.Position.Z - HumanoidRootPart.Position.Z
					local v3404 = v3398 * v3398 + v3399 * v3399
					if not (v3384.ChargeStart or v3404 < 16) then
						Humanoid:Move(Vector3.new(v3398, 0, v3399).Unit, false)
						result = RunService.PreRender:Wait()
						if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position3).magnitude < 0.1) then
							Position3 = HumanoidRootPart.Position
							n87 = 0
							continue
						end
						n87 += result
						if n87 > 0.1 then
							break
						end
					end
					while not (p475.cancelled or p475.cancelled2 or not v3384.ChargeStart) do
						if os.clock()- v3384.ChargeStart < 1 then
							RunService.Heartbeat:Wait()
							continue
						end
						break
					end
					return true
				end
				return true
			end
			if t12.autoquest.enabled then
				if t30.tasks.dupedtokens then
					v3375 = nil
					v3376, v3377, v3378 = ipairs(t19.morphs)
					v3379 = geniter(v3376, v3377, v3378)
					while true do
						local v3405 = table.pack(v3379())
						if not v3405[1] then
							break
						end
						v3380 = v3405[3]
						if u60(BuffTile.GetBuffInfo, v3380) then
							v3375 = t199[v3380]
							break
						end
					end
					dupedbear = t18.dupedbear
					v3382 = nil
					v3383 = nil
					v3384 = nil
					v3385 = nil
					v3386, v3387, v3388 = pairs(dupedbear)
					for k, v in v3386, v3387, v3388 do
						if p475.cancelled or p475.cancelled2 then
							return true
						end
						v3382 = true
						if v3375 ~= v.Icon then
							Position2 = v.Position
							if not v.Field then
								v.Field = v67(Position2)
								if not v.Field then
									dupedbear[k] = nil
									continue
								end
							end
							if v.Field == u65 then
								v3390 = Position2.X - HumanoidRootPart.Position.X
								v3391 = Position2.Z - HumanoidRootPart.Position.Z
								v3392 = v3390 * v3390 + v3391 * v3391
								if not v3384 or not (v3385 <= v3392) then
									if p475.xflame then
										if p475.range then
											v3393 = Position2.X - p475.origin.X
											v3394 = Position2.Z - p475.origin.Z
											if p475.range * p475.range < v3393 * v3393 + v3394 * v3394 then
												continue
											end
										end
									end
									if not p475.avoid or not v122(Position2, p475.avoid) then
										v3383 = k
										v3384 = v
										v3385 = v3392
									end
								end
							end
						end
					end
					if not v3384 then
						if not v3382 then
							t1.tasks.dupedbear = nil
						end
						return
					end
					now2 = os.clock()
					Position3 = HumanoidRootPart.Position
					n87 = 0
					while true do
						if p475.cancelled or p475.cancelled2 or not dupedbear[v3383] then
							return true
						end
						v3398 = v3384.Position.X - HumanoidRootPart.Position.X
						v3399 = v3384.Position.Z - HumanoidRootPart.Position.Z
						if not (v3384.ChargeStart or v3398 * v3398 + v3399 * v3399 < 16) then
							Humanoid:Move(Vector3.new(v3398, 0, v3399).Unit, false)
							result = RunService.PreRender:Wait()
							if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position3).magnitude < 0.1) then
								Position3 = HumanoidRootPart.Position
								n87 = 0
								continue
							end
							n87 += result
							if n87 > 0.1 then
								break
							end
						end
						while not (p475.cancelled or p475.cancelled2 or not v3384.ChargeStart) do
							if os.clock()- v3384.ChargeStart < 1 then
								RunService.Heartbeat:Wait()
								continue
							end
							break
						end
						return true
					end
					return true
				end
			end
		end, true, "dupedbear", {"loot"})
		t3.petals = function()
			if not (t12.autofarm.petals or t12.autofarm.blooms or t12.autoquest.petals) then
				t1.tasks.petals = nil
			end
		end
		t1:Add("petals", function(p476)
			if not (t12.autofarm.petals or not not t12.autoquest.enabled and t30.tasks.petals) then
				return
			end
			local petal = t18.field[u65].petal
			local v3409
			local v3410
			local v3411
			for k in petal do
				if p476.cancelled or p476.cancelled2 then
					return true
				end
				v3409 = true
				local v3413 = k.X - HumanoidRootPart.Position.X
				local v3414 = k.Z - HumanoidRootPart.Position.Z
				local v3415 = v3413 * v3413 + v3414 * v3414
				if not v3410 or not (v3411 <= v3415) then
					if (p476.xflame or p476._planterFarmRadius) and p476.range then
						local v3416 = k.X - p476.origin.X
						local v3417 = k.Z - p476.origin.Z
						if p476.range * p476.range < v3416 * v3416 + v3417 * v3417 then
							continue
						end
					end
					if not p476.avoid or not v122(k, p476.avoid) then
						v3410 = k
						v3411 = v3415
					end
				end
			end
			if v3410 then
				return u134(true, p476, v3410, 5, petal, v3410, true)
			end
			if not v3409 then
				t1.tasks.petals = nil
			end
		end, true, "petals", {"loot"})
		t1:Add("inspireext", function(ctx)
			local afI = t12 and t12.autofarm
			local asI = t12 and t12.assist
			local _baI = asI and asI.enabled and asI.smartInspire and ((not (afI and afI.enabled)) or (_G._AtlasStopped == true) or (not u27))
			if not ((afI and afI.smartInspire and afI.enabled and u27) or _baI) then
				t1.tasks.inspireext = nil
				return
			end
			local tgt = t18.smartInspireTarget
			local partRef = t18.smartInspirePart
			local tgtKey = t18.smartInspireKey or partRef
			local function _clearOwned()
				if t18.smartInspireTarget == tgt and (t18.smartInspireKey == tgtKey or t18.smartInspireKey == nil) then
					t18.smartInspireTarget = nil
					t18.smartInspirePart = nil
					t18.smartInspireKey = nil
					t18.smartInspireDupedKey = nil
					t1.tasks.inspireext = nil
				end
			end
			if not tgt then
				t1.tasks.inspireext = nil
				return
			end
			if u65 and v67(tgt) ~= u65 then
				_clearOwned()
				return
			end
			if ctx.avoid and v122(tgt, ctx.avoid) then
				_clearOwned()
				return
			end
			local movePos = tgt
			if partRef then
				if (not partRef.Parent) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[partRef]) then
					_clearOwned()
					return
				end
				local trNow = math.max(tonumber(partRef.Transparency) or 0, tonumber(partRef.LocalTransparencyModifier) or 0)
				if trNow >= 0.85 then
					_clearOwned()
					return
				end
				movePos = partRef.Position
			end
			local dKey = t18.smartInspireDupedKey
			u134(nil, ctx, movePos, 4)
			if dKey and t18.dupedtokens and t18.dupedtokens[dKey] then
				local dt = t18.dupedtokens[dKey]
				while not (ctx.cancelled or ctx.cancelled2) do
					if dt and dt.ChargeStart and os.clock() - dt.ChargeStart < 1 then
						RunService.Heartbeat:Wait()
						continue
					end
					break
				end
			end
			_clearOwned()
			return true
		end, true, "inspireext", {"loot"})
		t1:Add("boostext", function(ctx)
			local afB = t12 and t12.autofarm
			local asB = t12 and t12.assist
			local _baB = asB and asB.enabled and asB.smartBoostExt and ((not (afB and afB.enabled)) or (_G._AtlasStopped == true) or (not u27))
			local anyB = (_baB and asB.boostExtAll == true) or (afB and (afB.boostExtRed or afB.boostExtBlue or afB.boostExtWhite or afB.boostExtFocus or afB.boostExtHaste or afB.boostExtRage or afB.boostExtPrecision or afB.boostExtMelody or afB.boostExtBabyLove or afB.boostExtBearMorph))
			if not (((afB and afB.smartBoostExt ~= false and afB.enabled and u27) or _baB) and anyB) then
				t1.tasks.boostext = nil
				return
			end
			local tgt = t18.smartBoostTarget
			local at = t18.smartBoostAt or 0
			if not tgt or (os.clock()- at) > 0.85 then
				t18.smartBoostTarget = nil
				t18.smartBoostId = nil
				t18.smartBoostDupedKey = nil
				t18.smartBoostLandAt = nil
				t1.tasks.boostext = nil
				return
			end
			if u65 and v67(tgt) ~= u65 then
				t18.smartBoostTarget = nil
				t18.smartBoostId = nil
				t18.smartBoostDupedKey = nil
				t18.smartBoostLandAt = nil
				t1.tasks.boostext = nil
				return
			end
			if ctx.avoid and v122(tgt, ctx.avoid) then
				return
			end
			if t18.smartBoostPart and _G._AtlasCanReachToken and HumanoidRootPart then
				if not _G._AtlasCanReachToken(t18.smartBoostPart, HumanoidRootPart.Position, os.clock(), Humanoid and Humanoid.WalkSpeed, false, 0.20) then
					t18.smartBoostTarget = nil
					t18.smartBoostPart = nil
					t18.smartBoostId = nil
					t18.smartBoostDupedKey = nil
					t18.smartBoostLandAt = nil
					t1.tasks.boostext = nil
					return
				end
			end
			local dKey = t18.smartBoostDupedKey
			local waitLandAt = t18.smartBoostLandAt
			u134(nil, ctx, tgt, 4)
			if waitLandAt and os.clock() < waitLandAt + 0.35 then
				while not (ctx.cancelled or ctx.cancelled2) and os.clock() < waitLandAt + 0.35 do
					RunService.Heartbeat:Wait()
				end
			elseif dKey and t18.dupedtokens and t18.dupedtokens[dKey] then
				local dt = t18.dupedtokens[dKey]
				while not (ctx.cancelled or ctx.cancelled2) do
					if dt and dt.ChargeStart and os.clock()- dt.ChargeStart < 1 then
						RunService.Heartbeat:Wait()
						continue
					end
					break
				end
			end
			t18.smartBoostTarget = nil
			t18.smartBoostId = nil
			t18.smartBoostDupedKey = nil
			t18.smartBoostLandAt = nil
			t1.tasks.boostext = nil
			return true
		end, true, "boostext", {"loot"})
		do
			local _lp = { dirX = 0, dirZ = 0, sweepAng = 0 }
			_lp.setDir = function(dx, dz)
				local m = math.sqrt(dx * dx + dz * dz)
				if m > 0.5 then
					local ux, uz = dx / m, dz / m
					if _lp.dirX == 0 and _lp.dirZ == 0 then
						_lp.dirX, _lp.dirZ = ux, uz
					else
						local bx = _lp.dirX * 0.45 + ux * 0.55
						local bz = _lp.dirZ * 0.45 + uz * 0.55
						local bm = math.sqrt(bx * bx + bz * bz)
						if bm > 0.05 then
							_lp.dirX, _lp.dirZ = bx / bm, bz / bm
						else
							_lp.dirX, _lp.dirZ = ux, uz
						end
					end
				end
			end
			local _cachedHalfRtt, _cachedPingAt = 0.06, 0
			local function _getHalfRtt(nowT)
				if (nowT - _cachedPingAt) >= 0.5 then
					_cachedPingAt = nowT
					local okP, pSec = pcall(LocalPlayer.GetNetworkPing, LocalPlayer)
					if okP and type(pSec) == "number" and pSec > 0 then
						_cachedHalfRtt = math.clamp(pSec * 0.5, 0.02, 0.30)
					end
				end
				return _cachedHalfRtt
			end
			_lp.getReachable = function(hp, avoid, fldName, allowAnt, maxRange, origin, nowT, excludeKeys)
				local out = {}
				if not hp or not (t18 and t18.predictedLobs) then
					return out
				end
				local ws = (Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 8) and Humanoid.WalkSpeed or 28
				local pingLead = _getHalfRtt(nowT)
				local turnLead = 0.06
				local colSet = _G._AtlasCollectedParts
				local r2 = maxRange and (maxRange * maxRange) or nil
				for k, info in t18.predictedLobs do
					local partGone = info and info.Part and ((colSet and colSet[info.Part]) or not info.Part.Parent or (info.Part:IsA("BasePart") and info.Part.Transparency >= 0.85))
					if not info or not info.LandPos or (info.ExpireAt and info.ExpireAt <= nowT) or partGone then
						t18.predictedLobs[k] = nil
					elseif (not excludeKeys or not excludeKeys[k]) and ((fldName and info.Field == fldName) or (allowAnt and info.Field == "Ant Field")) then
						local lp = info.LandPos
						local eta = math.max(0, (info.LandAt or nowT) - nowT)
						local rem = math.max(0, (info.ExpireAt or (nowT + 2.5)) - nowT)
						local dx, dz = lp.X - hp.X, lp.Z - hp.Z
						local dist = math.sqrt(dx * dx + dz * dz)
						local travel = (dist / ws) + pingLead + (dist > 3 and turnLead or 0)
						if (info.Bounces or 0) > 0 and info.FinalPos and travel > eta + 0.12 then
							local fp = info.FinalPos
							local fdx, fdz = fp.X - hp.X, fp.Z - hp.Z
							local fdist = math.sqrt(fdx * fdx + fdz * fdz)
							local feta = math.max(eta, (info.FinalAt or info.LandAt or nowT) - nowT)
							local fTravel = (fdist / ws) + pingLead + (fdist > 3 and turnLead or 0)
							if fTravel <= feta + 0.22 and (not avoid or not v122(fp, avoid)) then
								lp, dx, dz, dist, eta, travel = fp, fdx, fdz, fdist, feta, fTravel
							end
						end
						local okRange = true
						if r2 and origin then
							local ox, oz = lp.X - origin.X, lp.Z - origin.Z
							okRange = (ox * ox + oz * oz) <= r2
						end
						if okRange and (not avoid or not v122(lp, avoid)) then
							if travel <= rem + 0.08 and travel <= eta + 3.0 then
								out[#out + 1] = {
									key = k,
									info = info,
									landPos = lp,
									dx = dx,
									dz = dz,
									dist = dist,
									eta = eta,
									rem = rem,
									travel = travel,
									slack = math.max(0, eta - travel),
									finishTime = math.max(travel, eta),
								}
							end
						end
					end
				end
				return out
			end
			_lp.segmentClearance = function(ax, az, bx, bz, antEval)
				if not antEval or not antEval.evalPoint then return 999 end
				local minClr = 999
				for s = 1, 4 do
					local t = s * 0.25
					local sx = ax + (bx - ax) * t
					local sz = az + (bz - az) * t
					local _, clr = antEval.evalPoint(sx, sz, antEval.ants, antEval.fires, antEval.mowers, antEval.doorZ)
					if clr < minClr then
						minClr = clr
					end
				end
				return minClr
			end
			_lp.pickBest = function(hp, avoid, fldName, allowAnt, maxRange, origin, nowT, excludeKeys, antEval)
				local list = _lp.getReachable(hp, avoid, fldName, allowAnt, maxRange, origin, nowT, excludeKeys)
				local n = #list
				if n == 0 then return nil, list end
				local best, bestScore = nil, math.huge
				local hasMom = (_lp.dirX ~= 0 or _lp.dirZ ~= 0)
				for i = 1, n do
					local c = list[i]
					local antBonus = 0
					if antEval and antEval.evalPoint then
						local _, endClr = antEval.evalPoint(c.landPos.X, c.landPos.Z, antEval.ants, antEval.fires, antEval.mowers, antEval.doorZ)
						if endClr < 0 then
							continue
						end
						local segClr = _lp.segmentClearance(hp.X, hp.Z, c.landPos.X, c.landPos.Z, antEval)
						if segClr < -1.0 then
							continue
						end
						-- Strongly prefer high-clearance lobs away from arena corners and soon to land
						local cornerPen = 0
						local wx = math.min(c.landPos.X - antEval.aMinX, antEval.aMaxX - c.landPos.X)
						local wz = math.min(c.landPos.Z - antEval.aMinZ, antEval.aMaxZ - c.landPos.Z)
						if wx < 10 and wz < 10 then
							cornerPen = ((10 - wx) + (10 - wz)) * 0.08
						end
						local landUrg = (c.eta <= 0.7) and 0.35 or 0
						antBonus = -math.min(endClr, 18) * 0.07 - math.min(math.max(segClr, 0), 14) * 0.05 - landUrg + cornerPen
					end
					local ux, uz = 0, 0
					if c.dist > 0.25 then
						ux, uz = c.dx / c.dist, c.dz / c.dist
					end
					local chainHits = 0
					local clusterHits = 0
					local minNextDist = 40
					for j = 1, n do
						if i ~= j then
							local o = list[j]
							local nx = o.landPos.X - c.landPos.X
							local nz = o.landPos.Z - c.landPos.Z
							local nd = math.sqrt(nx * nx + nz * nz)
							if nd < minNextDist then minNextDist = nd end
							if nd <= 14 then
								clusterHits = clusterHits + 1
							end
							if c.dist > 0.5 then
								local proj = o.dx * ux + o.dz * uz
								if proj >= 0 and proj <= c.dist + 14 then
									local perp = math.abs(o.dx * uz - o.dz * ux)
									if perp <= 6.0 then
										chainHits = chainHits + 1
									end
								end
							end
						end
					end
					local mom = (hasMom and c.dist > 0.5) and (ux * _lp.dirX + uz * _lp.dirZ) or 0
					local urg = (c.rem < 2.0) and (2.0 - c.rem) * 0.30 or 0
					-- Zero-wait touchdown bonus + server-exact FromFX & selected-lob priority (Atlas 1.3)
					local hitDelta = math.abs(c.eta - c.travel)
					local syncBonus = (c.eta > 0.12 and hitDelta <= 0.35) and 0.45 or ((c.eta >= c.travel) and 0.20 or 0)
					local fxBonus = (c.info and c.info.FromFX) and 0.45 or 0
					local bouncePen = (c.info and not c.info.FromFX and (c.info.ExtraBounces or 0) > 0) and (0.12 * c.info.ExtraBounces) or 0
					local selBonus = (_G._AtlasLobMatchesSelected and _G._AtlasLobMatchesSelected(c.info)) and 0.55 or 0
					local sc = c.finishTime
						- chainHits * 0.58
						- clusterHits * 0.32
						- mom * 0.28
						- urg
						- syncBonus
						- fxBonus
						- selBonus
						+ bouncePen
						+ math.min(minNextDist, 32) * 0.015
						+ antBonus
					if sc < bestScore then
						bestScore = sc
						best = c
					end
				end
				return best, list
			end
			_lp.corridorBonus = function(hp, candPos, lobs)
				if not hp or not lobs or #lobs == 0 then return 0 end
				local sx, sz = candPos.X - hp.X, candPos.Z - hp.Z
				local sLen = math.sqrt(sx * sx + sz * sz)
				if sLen < 0.5 then return 0 end
				local ux, uz = sx / sLen, sz / sLen
				local bonus = 0
				for i = 1, #lobs do
					local l = lobs[i]
					local proj = l.dx * ux + l.dz * uz
					if proj >= -1 and proj <= sLen + 12 then
						local perp = math.abs(l.dx * uz - l.dz * ux)
						if perp <= 6.5 then
							bonus = bonus + 11.0
						end
					end
					local ex, ez = l.landPos.X - candPos.X, l.landPos.Z - candPos.Z
					local ed = math.sqrt(ex * ex + ez * ez)
					if ed <= 11 then
						bonus = bonus + 7.5 * ((11 - ed) / 11)
					end
				end
				return bonus
			end
			_lp.pickOpportunistic = function(hp, goalPos, maxDetourTime, avoid, allowLoot, fldObj, nowT, activeLobKey, excludeKeys, antEval, lobsOnly)
				if not hp or not goalPos or maxDetourTime <= 0.08 then return nil end
				local ws = (Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 8) and Humanoid.WalkSpeed or 28
				local baseDist = Vector3.new(goalPos.X - hp.X, 0, goalPos.Z - hp.Z).Magnitude
				local bestPos, bestScore = nil, -math.huge
				local bestKey, bestBucket = nil, nil
				local function _tryPt(pos, weight, key, bucket)
					if not pos then return end
					if math.abs(pos.Y - hp.Y) > 6.5 then return end
					if avoid and v122(pos, avoid) then return end
					if antEval and antEval.evalPoint then
						local _, ec = antEval.evalPoint(pos.X, pos.Z, antEval.ants, antEval.fires, antEval.mowers, antEval.doorZ)
						if ec < 0 then return end
						if _lp.segmentClearance(hp.X, hp.Z, pos.X, pos.Z, antEval) < -0.5 then return end
						if _lp.segmentClearance(pos.X, pos.Z, goalPos.X, goalPos.Z, antEval) < -0.5 then return end
					end
					local d1 = Vector3.new(pos.X - hp.X, 0, pos.Z - hp.Z).Magnitude
					if d1 < 2.2 then return end
					local d2 = Vector3.new(goalPos.X - pos.X, 0, goalPos.Z - pos.Z).Magnitude
					local detourT = (d1 + d2 - baseDist) / ws
					if detourT <= maxDetourTime then
						local sc = weight - detourT * 8.0 - d1 * 0.08
						if sc > bestScore then
							bestScore = sc
							bestPos = pos
							bestKey = key
							bestBucket = bucket
						end
					end
				end
				if t18 and t18.predictedLobs then
					local _pingLp = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
					for k, info in t18.predictedLobs do
						if k ~= activeLobKey and (not excludeKeys or not excludeKeys[k]) and info and info.LandPos and (not info.ExpireAt or info.ExpireAt > nowT) then
							local eta = math.max(0, (info.LandAt or nowT) - nowT)
							local ldx, ldz = info.LandPos.X - hp.X, info.LandPos.Z - hp.Z
							local lEtaWalk = math.sqrt(ldx * ldx + ldz * ldz) / ws
							local remLife = info.ExpireAt and (info.ExpireAt - nowT) or math.huge
							if eta <= maxDetourTime + 0.15 and remLife >= (lEtaWalk + _pingLp * 0.8 + 0.08) and u65 and info.Field == u65 then
								_tryPt(info.LandPos, 11.5, k, "lob")
							end
						end
					end
				end
				if not lobsOnly and fldObj then
					local igHoney = not allowLoot and (t12 and t12.autofarm and t12.autofarm.ignorehoney)
					for _, bName in ipairs({"tokenlink", "priotokenloot", "priotoken", "bufftoken", "token", "treattoken"}) do
						if bName == "tokenlink" and t18 and t18.inspireBlockTokenLink then continue end
						if bName == "treattoken" and igHoney then continue end
						local bucket = fldObj[bName]
						if bucket then
							local w = (bName == "tokenlink" or bName == "priotokenloot" or bName == "priotoken") and 10.0
								or (bName == "bufftoken" and 8.5 or (bName == "token" and 5.5 or 3.5))
							for k, v in bucket do
								local pos = (bName == "bufftoken") and v.Position or v
								_tryPt(pos, w, k, bName)
							end
						end
					end
				end
				return bestPos, bestKey, bestBucket
			end
			_G._AtlasLobPlanner = _lp
		end
		t1:Add("lobs", function(ctx)
			if t18 and t18._inAntChallenge == true then
				return
			end
			local afL = t12 and t12.autofarm
			local cbL = t12 and t12.combat
			local inAntL = ((t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field") or (ctx and ctx.allowlobs)) and (not cbL or cbL.antFarmLobs ~= false)
			local absLobs = (afL and (afL.lobsAbsolute == true or afL.lobsMode == "absolute")) and not inAntL
			local lobModeOn = afL and (afL.lobsAbsolute == true or afL.collectAllLobs == true or afL.lobs == true or afL.lobsMode == "absolute" or afL.lobsMode == "above_all" or afL.lobsMode == "above_normal" or afL.lobsMode == "normal")
			if not (u27 and (lobModeOn or inAntL) and ((afL and afL.enabled) or inAntL)) then
				t1.tasks.lobs = nil
				return
			end
			if not (t18 and t18.predictedLobs) then
				t18.predictedLobs = {}
			end
			local function _sweepAirLobs()
				if _G._AtlasTrackLobPart and HumanoidRootPart then
					local hpScan = HumanoidRootPart.Position
					local cfScan = workspace:FindFirstChild("Collectibles")
					if cfScan then
						for _, tk in ipairs(cfScan:GetChildren()) do
							if tk:IsA("BasePart") then
								local dy = tk.Position.Y - hpScan.Y
								if dy >= 3.0 and dy <= 120 and (tk.Position - hpScan).Magnitude <= 95 then
									_G._AtlasTrackLobPart(tk, true)
								end
							end
						end
					end
				end
			end
			_sweepAirLobs()
			local planner = _G._AtlasLobPlanner
			local antEval = ctx and ctx.antEval or nil
			local _usedRawMove = false
			local function _stopRawMove()
				if _usedRawMove then
					_usedRawMove = false
					if Humanoid and Humanoid.Parent then
						Humanoid:Move(Vector3.zero, false)
					end
				end
			end
			local _activeLobZone = nil
			if not inAntL and u65 then
				local fzL = workspace:FindFirstChild("FlowerZones")
				_activeLobZone = fzL and fzL:FindFirstChild(u65) or nil
			end
			local function _clampToActiveField(pos)
				if not _activeLobZone or not _activeLobZone.Parent then return pos end
				local zp, zs = _activeLobZone.Position, _activeLobZone.Size
				local hx = math.max(1, zs.X * 0.5 - 1.5)
				local hz = math.max(1, zs.Z * 0.5 - 1.5)
				return Vector3.new(
					math.clamp(pos.X, zp.X - hx, zp.X + hx),
					pos.Y,
					math.clamp(pos.Z, zp.Z - hz, zp.Z + hz)
				)
			end
			local function _validLobVec(v)
				if typeof(v) ~= "Vector3" then return false end
				local x, y, z = v.X, v.Y, v.Z
				return x == x and y == y and z == z and math.abs(x) < 1500 and math.abs(z) < 1500 and y > -60 and y < 450
			end
			local doneKeys = {}
			local chained = 0
			local maxChain = inAntL and 2 or (absLobs and 32 or 12)
			local reevalInterval = absLobs and 0.04 or 0.06
			local directRange = absLobs and 68 or 56
			while chained < maxChain do
				if ctx.cancelled or ctx.cancelled2 then
					break
				end
				if not inAntL and not u65 then
					break
				end
				if chained > 0 and absLobs then
					_sweepAirLobs()
				end
				local nowL = os.clock()
				local hrpPos = HumanoidRootPart and HumanoidRootPart.Position
				if not _validLobVec(hrpPos) then break end
				local bestCand = planner and planner.pickBest(hrpPos, ctx.avoid, u65, inAntL, ctx.range, ctx.origin, nowL, doneKeys, antEval) or nil
				if not bestCand then
					break
				end
				local bestKey = bestCand.key
				local bestInfo = bestCand.info
				local landPos = bestCand.landPos
				if not _validLobVec(landPos) then
					doneKeys[bestKey] = true
					continue
				end
				local interrupted = false
				local yieldedForRefresh = false
				local lastReeval = nowL
				local lobLoopStart = nowL
				local ws = (Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 8) and Humanoid.WalkSpeed or 28
				planner.setDir(landPos.X - hrpPos.X, landPos.Z - hrpPos.Z)
				while true do
					if ctx.cancelled or ctx.cancelled2 then
						interrupted = true
						break
					end
					if not inAntL and not u65 then
						interrupted = true
						break
					end
					-- Instant exit as soon as server sends LocalFX Lob Caught (Atlas 1.3 pattern)
					if not (t18 and t18.predictedLobs and t18.predictedLobs[bestKey]) then
						break
					end
					local tNow = os.clock()
					if inAntL and (tNow - lobLoopStart) >= 0.30 then
						interrupted = true
						yieldedForRefresh = true
						break
					end
					local waitGrace = bestInfo.FromFX and (absLobs and 0.65 or 0.95) or (absLobs and 1.4 or 1.8)
					local arriveBy = (bestInfo.LandAt or tNow) + waitGrace
					if tNow >= arriveBy or (bestInfo.ExpireAt and tNow >= bestInfo.ExpireAt) then
						break
					end
					if bestInfo.Part and (not bestInfo.Part.Parent or (bestInfo.Part:IsA("BasePart") and bestInfo.Part.Transparency >= 0.85)) then
						break
					end
					if bestInfo.LandPos and _validLobVec(bestInfo.LandPos) then
						landPos = bestInfo.LandPos
					end
					local hp = HumanoidRootPart and HumanoidRootPart.Position
					if not _validLobVec(hp) then
						interrupted = true
						break
					end
					if not inAntL and math.abs(landPos.Y - hp.Y) > 10 then
						break
					end
					if ctx.avoid and v122(landPos, ctx.avoid) then
						interrupted = true
						break
					end
					if antEval and planner.segmentClearance and planner.segmentClearance(hp.X, hp.Z, landPos.X, landPos.Z, antEval) < -1.0 then
						interrupted = true
						break
					end
					if (tNow - lastReeval) >= reevalInterval then
						lastReeval = tNow
						local altCand = planner.pickBest(hp, ctx.avoid, u65, inAntL, ctx.range, ctx.origin, tNow, doneKeys, antEval)
						if altCand and altCand.key ~= bestKey and _validLobVec(altCand.landPos) then
							local curD = Vector3.new(landPos.X - hp.X, 0, landPos.Z - hp.Z).Magnitude
							local curFt = math.max(curD / ws, math.max(0, (bestInfo.LandAt or tNow) - tNow))
							if (altCand.dist + 3.5) < curD or (altCand.finishTime + 0.16) < curFt then
								bestKey, bestInfo, landPos = altCand.key, altCand.info, altCand.landPos
								planner.setDir(landPos.X - hp.X, landPos.Z - hp.Z)
							end
						end
					end
					local safeLand = _clampToActiveField(landPos)
					local dxL, dzL = safeLand.X - hp.X, safeLand.Z - hp.Z
					local hDist = math.sqrt(dxL * dxL + dzL * dzL)
					local eta = math.max(0, (bestInfo.LandAt or tNow) - tNow)
					local travel = hDist / ws
					local slack = eta - travel
					-- In Absolute mode, skip all non-lob token detours; only chain onto another lob strictly on the path
					if slack >= 0.08 then
						local fldObj = (not absLobs) and u65 and t18.field and t18.field[u65] or nil
						local oppPos, oppKey, oppBucket = planner.pickOpportunistic(
							hp, safeLand, math.min(slack - 0.04, 1.0), ctx.avoid, ctx.loot, fldObj, tNow, bestKey, doneKeys, antEval, absLobs
						)
						if oppPos and _validLobVec(oppPos) then
							if oppBucket == "lob" then
								doneKeys[oppKey] = true
								if t18.predictedLobs then t18.predictedLobs[oppKey] = nil end
							end
							_stopRawMove()
							planner.setDir(oppPos.X - hp.X, oppPos.Z - hp.Z)
							Humanoid:MoveTo(_clampToActiveField(oppPos))
							RunService.Heartbeat:Wait()
							continue
						elseif antEval and antEval.evalPoint and hDist <= 5.0 then
							local _, curClr = antEval.evalPoint(hp.X, hp.Z, antEval.ants, antEval.fires, antEval.mowers, antEval.doorZ)
							if curClr < 12 then
								local bestSide, bestSideClr = nil, curClr
								for si = 0, 7 do
									local ang = (si / 8) * math.pi * 2
									local sx = safeLand.X + math.cos(ang) * 4.5
									local sz = safeLand.Z + math.sin(ang) * 4.5
									local _, sc = antEval.evalPoint(sx, sz, antEval.ants, antEval.fires, antEval.mowers, antEval.doorZ)
									if sc > bestSideClr + 0.5 then
										bestSideClr = sc
										bestSide = Vector3.new(sx, safeLand.Y, sz)
									end
								end
								if bestSide then
									_stopRawMove()
									Humanoid:MoveTo(bestSide)
									RunService.Heartbeat:Wait()
									continue
								end
							end
						end
					end
					local moveXZ = Vector3.new(safeLand.X, hp.Y, safeLand.Z)
					if hDist <= 1.2 then
						_stopRawMove()
						Humanoid:Move(Vector3.zero, false)
						if (not bestInfo.FromFX) and tNow >= (bestInfo.LandAt or nowL) + (absLobs and 0.05 or 0.10) then
							break
						end
						RunService.Heartbeat:Wait()
					elseif hDist <= (absLobs and 3.8 or 4.0) then
						if bestInfo.FromFX then
							if eta > 0.05 and hDist > 0.25 then
								Humanoid:Move(Vector3.new(dxL / hDist, 0, dzL / hDist), false)
								_usedRawMove = true
							else
								_stopRawMove()
								Humanoid:Move(Vector3.zero, false)
							end
							RunService.PreRender:Wait()
						elseif tNow >= (bestInfo.LandAt or nowL) + (absLobs and 0.05 or 0.10) then
							break
						else
							_stopRawMove()
							RunService.Heartbeat:Wait()
						end
					elseif hDist <= 12.0 and math.abs(safeLand.Y - hp.Y) <= 8 then
						Humanoid:Move(Vector3.new(dxL / hDist, 0, dzL / hDist), false)
						_usedRawMove = true
						RunService.PreRender:Wait()
					elseif hDist <= directRange and math.abs(safeLand.Y - hp.Y) <= 10 then
						_stopRawMove()
						Humanoid:MoveTo(moveXZ)
						RunService.Heartbeat:Wait()
					else
						_stopRawMove()
						u134(nil, ctx, moveXZ, 3)
						RunService.Heartbeat:Wait()
					end
				end
				_stopRawMove()
				if interrupted then
					if yieldedForRefresh then
						return true
					end
					break
				end
				-- Finished/collected: immediately mark done and rush straight to the next lob
				doneKeys[bestKey] = true
				if bestKey and t18.predictedLobs then
					t18.predictedLobs[bestKey] = nil
				end
				chained = chained + 1
			end
			_stopRawMove()
			if t18.predictedLobs and next(t18.predictedLobs) == nil then
				t1.tasks.lobs = nil
			end
			return chained > 0 and true or nil
		end, true, "lobs", {"loot"})
		if _G.AtlasApplyLobsPriority and t12 and t12.autofarm then
			pcall(_G.AtlasApplyLobsPriority, t12.autofarm.lobsAbsolute and "absolute" or (t12.autofarm.lobsMode or t12.autofarm.lobsPriority or 2), t12.autofarm.lobsPrioOffset or 0)
		end
		t1:Add("dupedtokens", function(p477)
			local _asD = t12 and t12.assist
			local _afD = t12 and t12.autofarm
			local _baD = _asD and _asD.enabled and _asD.dupedtokens and ((not (_afD and _afD.enabled)) or (_G._AtlasStopped == true) or (not u27))
			if not (_afD and _afD.dupedtokens) and not _baD then
				if not t12.autoquest.enabled or not t30.tasks.dupedtokens then
					return
				end
			end
			local dupedtokens = t18.dupedtokens
			local v3419
			local v3420
			local v3421
			local v3422
			for k, dupedtoken in dupedtokens do
				if p477.cancelled or p477.cancelled2 then
					return true
				end
				v3419 = true
				if not (os.clock()- dupedtoken.Start < 2) then
					if t19.duped[string.match(dupedtoken.Icon, "%d+")] then
						local Position2 = dupedtoken.Position
						if not dupedtoken.Field then
							dupedtoken.Field = v67(Position2)
							if not dupedtoken.Field then
								dupedtokens[k] = nil
								continue
							end
						end
						if dupedtoken.Field == u65 then
							local v3426 = Position2.X - HumanoidRootPart.Position.X
							local v3427 = Position2.Z - HumanoidRootPart.Position.Z
							local v3428 = v3426 * v3426 + v3427 * v3427
							if not v3421 or not (v3422 <= v3428) then
								if (p477.xflame or p477._planterFarmRadius) and p477.range then
									local v3429 = Position2.X - p477.origin.X
									local v3430 = Position2.Z - p477.origin.Z
									if p477.range * p477.range < v3429 * v3429 + v3430 * v3430 then
										continue
									end
								end
								if not p477.avoid or not v122(Position2, p477.avoid) then
									v3420 = k
									v3421 = dupedtoken
									v3422 = v3428
								end
							end
						end
					else
						dupedtokens[k] = nil
					end
				end
			end
			if not v3421 then
				if not v3419 then
					t1.tasks.dupedtokens = nil
				end
				return
			end
			local now2 = os.clock()
			local Position2 = HumanoidRootPart.Position
			local n88 = 0
			while true do
				if p477.cancelled then
					return true
				end
				if p477.cancelled2 or not dupedtokens[v3420] then
					return true
				end
				local v3434 = v3421.Position.X - HumanoidRootPart.Position.X
				local v3435 = v3421.Position.Z - HumanoidRootPart.Position.Z
				if not (v3421.ChargeStart or v3434 * v3434 + v3435 * v3435 < 16) then
					Humanoid:Move(Vector3.new(v3434, 0, v3435).Unit, false)
					local result = RunService.PreRender:Wait()
					if not (os.clock()- now2 > 0.2) or not ((HumanoidRootPart.Position - Position2).magnitude < 0.1) then
						Position2 = HumanoidRootPart.Position
						n88 = 0
						continue
					end
					n88 += result
					if n88 > 0.1 then
						break
					end
				end
				while not (p477.cancelled or p477.cancelled2) do
					if v3421.ChargeStart and os.clock()- v3421.ChargeStart < 1 then
						RunService.Heartbeat:Wait()
						continue
					end
					break
				end
				return true
			end
			return true
		end, true, "dupedtokens", {"loot"})
		t1:Add("coconuts", function(p478)
			local v3437 = t12.convert.coconut and LocalPlayer.CoreStats.Pollen.Value / LocalPlayer.CoreStats.Capacity.Value * 100 >= t12.convert.coconutat
			local _asC = t12 and t12.assist
			local _afC = t12 and t12.autofarm
			local _baC = _asC and _asC.enabled and _asC.coconuts and ((not (_afC and _afC.enabled)) or (_G._AtlasStopped == true) or (not u27))
			if not (v3437 or (_afC and _afC.coconuts) or _baC or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.coconuts)) then
				return
			end
			local coconut = t18.coconut
			local v3439
			local v3440
			local v3441
			local Start
			if t12.detected.fastcoconut then
				for k, v in coconut do
					if p478.cancelled or p478.cancelled2 then
						return true
					end
					v3439 = true
					if not v.Field then
						v.Field = v67(k)
						if not v.Field then
							coconut[k] = nil
							continue
						end
					end
					if v.Field == u65 and not (v.End - os.clock() > 1) and (not v3440 or not (Start <= v.Start)) then
						if (p478.xflame or p478._planterFarmRadius) and p478.range then
							local v3445 = k.X - p478.origin.X
							local v3446 = k.Z - p478.origin.Z
							if p478.range * p478.range < v3445 * v3445 + v3446 * v3446 then
								continue
							end
						end
						if not p478.avoid or not v122(k, p478.avoid) then
							v3440 = k
							Start = v.Start
						end
					end
				end
			else
				for k, v in coconut do
					if p478.cancelled or p478.cancelled2 then
						return true
					end
					v3439 = true
					if not v.Field then
						v.Field = v67(k)
						if not v.Field then
							coconut[k] = nil
							continue
						end
					end
					if v.Field == u65 then
						local v3449 = k.X - HumanoidRootPart.Position.X
						local v3450 = k.Z - HumanoidRootPart.Position.Z
						local v3451 = v3449 * v3449 + v3450 * v3450
						local Start2 = v.Start
						local walkspeed2 = math.max(12, (Humanoid and Humanoid.WalkSpeed) or 28)
						local _pingCo = ((_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06) * 0.5
						local v3454 = (math.sqrt(v3451) / walkspeed2) + _pingCo
						local v3455 = os.clock() + v3454
						if v3455 < Start2 + 2.5 then
							local v3456 = Start2 + v3454 + (Start2 + 2.5 - v3455)
							if not v3440 or not (v3441 <= v3456) then
								if (p478.xflame or p478._planterFarmRadius) and p478.range then
									local v3457 = k.X - p478.origin.X
									local v3458 = k.Z - p478.origin.Z
									if p478.range * p478.range < v3457 * v3457 + v3458 * v3458 then
										continue
									end
								end
								if not p478.avoid or not v122(k, p478.avoid) then
									v3440 = k
									v3441 = v3456
								end
							end
						end
					end
				end
			end
			if not v3440 then
				if not v3439 then
					t1.tasks.coconuts = nil
				end
				return
			end
			if v3437 or t12.detected.fastcoconut then
				t1.task2.priority = t1.priority.preciseavoid
			end
			if false then
			else
				local now2 = os.clock()
				local Position2 = HumanoidRootPart.Position
				local n89 = 0
				local exitTo
				while true do
					if p478.cancelled or p478.cancelled2 or not coconut[v3440] then
						exitTo = 1
						break
					end
					local v3467 = v3440.X - HumanoidRootPart.Position.X
					local v3468 = v3440.Z - HumanoidRootPart.Position.Z
					if v3467 * v3467 + v3468 * v3468 < 64 then
						exitTo = 2
						break
					end
					local _nowCC = os.clock()
					if (_G._AtlasCrabDodgeActive and (_nowCC - (_G._AtlasCrabDodgeAt or 0) < 0.22)) or (_G.AtlasSmartDodgeActive and (_nowCC - (_G.AtlasSmartDodgeAt or 0) < 0.22)) then
						exitTo = 1
						break
					end
					Humanoid:Move(Vector3.new(v3467, 0, v3468).Unit, false)
					local result = RunService.PreRender:Wait()
					if not (os.clock()- now2 > 0.2) then
						Position2 = HumanoidRootPart.Position
						n89 = 0
						continue
					end
					if not ((HumanoidRootPart.Position - Position2).magnitude < 0.1) then
						Position2 = HumanoidRootPart.Position
						n89 = 0
						continue
					end
					n89 += result
					if n89 > 0.1 then
						break
					end
				end
				if exitTo == 1 then
					return true
				end
				if exitTo ~= 2 then
					return true
				end
			end
			while not (p478.cancelled or p478.cancelled2 or not coconut[v3440]) do
				RunService.Heartbeat:Wait()
			end
			return true
		end, true, "coconuts", {
			"loot",
			"nowait"
		})
		t1:Add("tokenlink", function(p479)
			if t18 and t18.inspireBlockTokenLink then
				return
			end
			local _tlField = u65 and t18.field[u65]
			if not _tlField then
				return
			end
			local tokenlink = _tlField.tokenlink
			local hrpPos = HumanoidRootPart.Position
			local v3471
			local v3472
			local v3473
			for k, v in tokenlink do
				if p479.cancelled or p479.cancelled2 then
					return true
				end
				if p479.ignoreheight or math.abs(v.Y - hrpPos.Y) < 6 then
					local v3476 = v.X - hrpPos.X
					local v3477 = v.Z - hrpPos.Z
					local v3478 = v3476 * v3476 + v3477 * v3477
					if not v3472 or v3478 < v3473 then
						if (p479.xflame or p479._planterFarmRadius) and p479.range then
							local v3479 = v.X - p479.origin.X
							local v3480 = v.Z - p479.origin.Z
							if p479.range * p479.range < v3479 * v3479 + v3480 * v3480 then
								continue
							end
						end
						if not p479.avoid or not v122(v, p479.avoid) then
							v3471 = k
							v3472 = v
							v3473 = v3478
						end
					end
				end
			end
			if not v3472 then
				return
			end
			local minUrgBuffD2
			local hasInspirePending =(t1.tasks.inspireext == true) or ((t18 and t18.inspireTokenCount or 0) > 0)
			local hasBoostExtPending =(t1.tasks.boostext == true)
			if not p479.loot and (hasInspirePending or hasBoostExtPending or next(_tlField.bufftoken)) then
				local nowT = os.time()
				for _, b in _tlField.bufftoken do
					local bp = b.Position
					if p479.ignoreheight or math.abs(bp.Y - hrpPos.Y) < 6 then
						if not p479.avoid or not v122(bp, p479.avoid) then
							local tile = u60(BuffTile.GetBuffTile, b.Buff)
							local dur = tile and tile.TimerDur or 0
							local left =(tile and dur > 0) and (dur -(nowT - tile.TimerStart)) or 0
							if left <= 4 then
								local bx = bp.X - hrpPos.X
								local bz = bp.Z - hrpPos.Z
								local bd2 = bx * bx + bz * bz
								if not minUrgBuffD2 or bd2 < minUrgBuffD2 then
									minUrgBuffD2 = bd2
								end
							end
						end
					end
				end
				if minUrgBuffD2 then
					local tlDist = math.sqrt(v3473)
					local buffDist = math.sqrt(minUrgBuffD2)
					if buffDist + 6 < tlDist then
						return
					end
				end
			end
			return u134(true, p479, v3472, 4, tokenlink, v3471, true)
		end, true, nil, {"ignoreprio"})
		t1:Add("prioritytoken", function(p480, p481)
			local v3481 = u65 and t18.field[u65]
			if not v3481 then
				return
			end
			local hrpPos = HumanoidRootPart.Position
			local bestKey, bestPos, bestBucket
			local bestD2 = math.huge
			local bestScore = math.huge
			if not p481 then
				local nowT = os.time()
				for k, v in v3481.bufftoken do
					if p480.cancelled or p480.cancelled2 then
						return true
					end
					local Position2 = v.Position
					if p480.ignoreheight or math.abs(Position2.Y - hrpPos.Y) < 6 then
						if (p480.xflame or p480._planterFarmRadius) and p480.range then
							local rx = Position2.X - p480.origin.X
							local rz = Position2.Z - p480.origin.Z
							if p480.range * p480.range < rx * rx + rz * rz then
								continue
							end
						end
						if not p480.avoid or not v122(Position2, p480.avoid) then
							local tile = u60(BuffTile.GetBuffTile, v.Buff)
							local dur = tile and tile.TimerDur or 0
							local left =(tile and dur > 0) and (dur -(nowT - tile.TimerStart)) or 0
							if left <= 4 then
								local ratio =(tile and dur > 0) and math.max(0, left / dur) or - 0.5
								if v.Buff == "Focus" or v.Buff == "Red Boost" or v.Buff == "Blue Boost" then
									ratio -= 0.08
								end
								local dx = Position2.X - hrpPos.X
								local dz = Position2.Z - hrpPos.Z
								local d2 = dx * dx + dz * dz
								if not bestPos or ratio < bestScore - 0.005 or (math.abs(ratio - bestScore) <= 0.005 and d2 < bestD2) then
									bestKey = k
									bestPos = Position2
									bestBucket = "bufftoken"
									bestScore = ratio
									bestD2 = d2
								end
							end
						end
					end
				end
			end
			if not bestPos then
				-- Give items needed by active uncompleted Beesmas quests (e.g. Soft Wax during Puffshrooms!) a slightly higher pickup priority
				local qLoot = v3481.questloot
				local bestEffD2 = math.huge
				for k, v in v3481.priotokenloot do
					if p480.cancelled or p480.cancelled2 then
						return true
					end
					if p480.ignoreheight or math.abs(v.Y - hrpPos.Y) < 6 then
						local dx = v.X - hrpPos.X
						local dz = v.Z - hrpPos.Z
						local d2 = dx * dx + dz * dz
						local isQL = (qLoot and qLoot[k] ~= nil)
						local effD2 = isQL and math.max(0, d2 * 0.45 - 64) or d2
						if effD2 < bestEffD2 then
							if (p480.xflame or p480._planterFarmRadius) and p480.range then
								local rx = v.X - p480.origin.X
								local rz = v.Z - p480.origin.Z
								if p480.range * p480.range < rx * rx + rz * rz then
									continue
								end
							end
							if not p480.avoid or not v122(v, p480.avoid) then
								bestBucket = "priotokenloot"
								bestKey = k
								bestPos = v
								bestD2 = d2
								bestEffD2 = effD2
							end
						end
					end
				end
			end
			if not bestPos and not p481 then
				for k, v in v3481.priotoken do
					if p480.cancelled or p480.cancelled2 then
						return true
					end
					if p480.ignoreheight or math.abs(v.Y - hrpPos.Y) < 6 then
						local dx = v.X - hrpPos.X
						local dz = v.Z - hrpPos.Z
						local d2 = dx * dx + dz * dz
						if d2 < bestD2 then
							if (p480.xflame or p480._planterFarmRadius) and p480.range then
								local rx = v.X - p480.origin.X
								local rz = v.Z - p480.origin.Z
								if p480.range * p480.range < rx * rx + rz * rz then
									continue
								end
							end
							if not p480.avoid or not v122(v, p480.avoid) then
								bestBucket = "priotoken"
								bestKey = k
								bestPos = v
								bestD2 = d2
							end
						end
					end
				end
			end
			if bestPos then
				return u134(true, p480, bestPos, 4, v3481[bestBucket], bestKey, true)
			end
		end, true, nil, {"ignoreprio"})
		t1:Add("clouds", function(p482)
			for _, v in ipairs({
					"Cloud Boost",
					"Cloud Boost+"
				}) do
				local v3514 = u60(BuffTile.GetBuffInfo, v)
				if v3514 and os.time()- v3514 < 6 then
					return
				end
			end
			local cloud = t18.cloud
			local v3517
			local v3518
			local Plane
			local v3520
			for k, v in cloud do
				if p482.cancelled or p482.cancelled2 then
					return true
				end
				v3517 = true
				if v.Field == u65 then
					local Position2 = v.Plane.Position
					local v3524 = Position2.X - HumanoidRootPart.Position.X
					local v3525 = Position2.Z - HumanoidRootPart.Position.Z
					local v3526 = v3524 * v3524 + v3525 * v3525
					if not Plane or not (v3520 <= v3526) then
						if p482.range then
							local v3527 = Position2.X - p482.origin.X
							local v3528 = Position2.Z - p482.origin.Z
							if p482.range * p482.range < v3527 * v3527 + v3528 * v3528 then
								continue
							end
						end
						if not p482.avoid or not v122(Position2, p482.avoid) then
							v3518 = k
							Plane = v.Plane
							v3520 = v3526
						end
					end
				end
			end
			if Plane then
				return u134(true, p482, Plane, 8, cloud, v3518, nil, nil, true, true)
			end
			if not v3517 then
				t1.tasks.clouds = nil
			end
		end, true, "clouds", {"loot"})
		t1:Add("blooms", function(p483)
			if not (t12.autofarm.blooms or not not t12.autoquest.enabled and t30.tasks.blooms) then
				return
			end
			local autofarm = t12.autofarm
			if autofarm.scorching and u60(BuffTile.GetBuffInfo, "Scorching Star Aura") or autofarm.pop and u60(BuffTile.GetBuffInfo, "Pop Star Aura") or autofarm.gummy and u60(BuffTile.GetBuffInfo, "Gummy Star Aura") then
				return
			end
			local bloom = t18.bloom
			local v3531
			local v3532
			local v3533
			for k, v in bloom do
				if p483.cancelled or p483.cancelled2 then
					return true
				end
				v3531 = true
				local Position2 = v.Position
				if not v.Field then
					v.Field = v67(Position2)
					if not v.Field then
						bloom[k] = nil
						continue
					end
				end
				if v.Field == u65 then
					local v3537 = Position2.X - HumanoidRootPart.Position.X
					local v3538 = Position2.Z - HumanoidRootPart.Position.Z
					local v3539 = v3537 * v3537 + v3538 * v3538
					if (not v3532 or not (v3533 <= v3539)) and (not p483.avoid or not v122(Position2, p483.avoid)) then
						v3532 = Position2
						v3533 = v3539
					end
				end
			end
			if v3532 then
				p483.origin = v3532
				p483.range = 25
			elseif not v3531 then
				t1.tasks.blooms = nil
			end
		end, true, "blooms", {
			"avoid",
			"loot",
			"range",
			"origin"
		})
		t1:Add("fuzzbombs", function(p484)
			local fuzzbomb = t18.fuzzbomb
			local v3541
			local v3542
			local Plane
			local v3544
			for k, v in fuzzbomb do
				if p484.cancelled or p484.cancelled2 then
					return true
				end
				v3541 = true
				if v.Field == u65 then
					local Position2 = v.Plane.Position
					local v3548 = Position2.X - HumanoidRootPart.Position.X
					local v3549 = Position2.Z - HumanoidRootPart.Position.Z
					local v3550 = v3548 * v3548 + v3549 * v3549
					if not Plane or not (v3544 <= v3550) then
						if p484.range then
							local v3551 = Position2.X - p484.origin.X
							local v3552 = Position2.Z - p484.origin.Z
							if p484.range * p484.range < v3551 * v3551 + v3552 * v3552 then
								continue
							end
						end
						if not p484.avoid or not v122(Position2, p484.avoid) then
							v3542 = k
							Plane = v.Plane
							v3544 = v3550
						end
					end
				end
			end
			if Plane then
				return u134(true, p484, Plane, 2, fuzzbomb, v3542, true, nil, true)
			end
			if not v3541 then
				t1.tasks.fuzzbombs = nil
			end
		end, true, "fuzzbombs", {"loot"})
		t1:Add("bubbles", function(p485)
			if not (t12.autofarm.bubbles or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.bubbles)) then
				if not (not not t12.autofarm.pop and (u60(BuffTile.GetBuffInfo, "Pop Star Aura") or u60(BuffTile.GetBuffInfo, "Tidal Surge"))) then
					return
				end
			end
			local bubble = t18.bubble
			local v3554
			local v3555
			local v3556
			local v3557
			local hrpPos = HumanoidRootPart.Position
			local useOpt = t12.autofarm.bubblePatternOpt == true
			local optWidth = nil
			if useOpt then
				if t18.getBubbleOptWidth then
					optWidth = t18.getBubbleOptWidth()
				else
					local tw = t18.toolWidths
					optWidth =(tw and tw.waveLast and tw.waveLast > 0 and tw.waveLast)
					or (tw and tw.shurikenLast and tw.shurikenLast > 0 and tw.shurikenLast)
					or 10
				end
			end
			if useOpt and t18.pickBestBubbleCorridor then
				local bestKey, bestPos, bestD2, anyBubble = t18.pickBestBubbleCorridor(hrpPos, u65, optWidth, {
					range = p485.range,
					origin = p485.origin,
					avoid = p485.avoid,
					shouldAbort = function()
						return p485.cancelled or p485.cancelled2
					end
				})
				if p485.cancelled or p485.cancelled2 then
					return true
				end
				v3554 = anyBubble
				v3555 = bestKey
				v3556 = bestPos
				v3557 = bestD2
			else
				local candidates = optWidth and {} or nil
				for k, v in bubble do
					if p485.cancelled or p485.cancelled2 then
						return true
					end
					v3554 = true
					local Position2 = v.Position
					if not v.Field then
						v.Field = v67(Position2)
						if not v.Field then
							bubble[k] = nil
							continue
						end
					end
					if v.Field == u65 then
						local v3561 = Position2.X - hrpPos.X
						local v3562 = Position2.Z - hrpPos.Z
						local v3563 = v3561 * v3561 + v3562 * v3562
						local inRange = true
						if p485.range then
							local v3564 = Position2.X - p485.origin.X
							local v3565 = Position2.Z - p485.origin.Z
							if p485.range * p485.range < v3564 * v3564 + v3565 * v3565 then
								inRange = false
							end
						end
						if inRange and (not p485.avoid or not v122(Position2, p485.avoid)) then
							if candidates then
								table.insert(candidates, {key = k, pos = Position2, d2 = v3563})
							end
							if not v3556 or v3563 < v3557 then
								v3555 = k
								v3556 = Position2
								v3557 = v3563
							end
						end
					end
				end
				if candidates and #candidates > 1 then
					local halfW = optWidth * 0.5
					local bestHits = - 1
					local bestD2 = math.huge
					for i = 1, #candidates do
						local c = candidates[i]
						local dx = c.pos.X - hrpPos.X
						local dz = c.pos.Z - hrpPos.Z
						local len = math.sqrt(dx * dx + dz * dz)
						if len > 0.1 then
							local ux, uz = dx / len, dz / len
							local hits = 0
							for j = 1, #candidates do
								local o = candidates[j]
								local ox = o.pos.X - hrpPos.X
								local oz = o.pos.Z - hrpPos.Z
								local proj = ox * ux + oz * uz
								if proj >= - 2 and proj <= len + 12 then
									local perp = math.abs(ox * uz - oz * ux)
									if perp <= halfW then
										hits += 1
									end
								end
							end
							if hits > bestHits or (hits == bestHits and c.d2 < bestD2) then
								bestHits = hits
								bestD2 = c.d2
								v3555 = c.key
								v3556 = c.pos
								v3557 = c.d2
							end
						end
					end
				end
			end
			if v3556 then
				return u134(true, p485, v3556, 8.5, bubble, v3555, true)
			end
			if not v3554 then
				t1.tasks.bubbles = nil
			end
		end, true, "bubbles", {"loot"})
		t1:Add("flames", function(p486)
			local autofarm = t12.autofarm
			local qFlames = t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.flames
			local flameHeat = (autofarm.flames or qFlames) and u60(BuffTile.GetBuffInfo, "Flame Heat")
			local scorchingStarAura
			local v3569
			if autofarm.scorching then
				scorchingStarAura, v3569 = u60(BuffTile.GetBuffInfo, "Scorching Star Aura")
			end
			if not qFlames and (not autofarm.flames or not flameHeat or not (os.time()- flameHeat > 4)) and (not scorchingStarAura or autofarm.scorchingscore ~= 0 and not (v3569 < autofarm.scorchingscore)) then
				return
			end
			local t200 = {}
			local flame = t18.flame
			local v3572
			local n90 = 0
			local v3574
			local vector32
			local v3576 = vector3.X * 0.5
			local v3577 = vector3.Z * 0.5
			for k, v in flame do
				if p486.cancelled or p486.cancelled2 then
					return true
				end
				if v.Active then
					v3572 = true
					if not v.Field then
						v.Field = v67(k)
						if not v.Field then
							flame[k] = nil
							continue
						end
					end
					if v.Field == u65 then
						if p486.range then
							local v3580 = k.X - p486.origin.X
							local v3581 = k.Z - p486.origin.Z
							if p486.range * p486.range < v3580 * v3580 + v3581 * v3581 then
								continue
							end
						end
						t200[k] = true
					end
				end
			end
			if not v3572 then
				t1.tasks.flames = nil
				return
			end
			for i_ = Position.X - v3576, Position.X + v3576, 3 do
				for i_2 = Position.Z - v3577, Position.Z + v3577, 3 do
					if p486.cancelled or p486.cancelled2 then
						return true
					end
					local n91 = 0
					local n92 = 0
					for k in t200 do
						local v3587 = k.X - i_
						local v3588 = k.Z - i_2
						local v3589 = v3587 * v3587 + v3588 * v3588
						if v3589 <= 225 then
							n91 += 1
							n92 += v3589
						end
					end
					if (n90 < n91 or n91 == n90 and n91 > 0 and n92 < v3574) and (not p486.avoid or not v122(Vector3.new(i_, HumanoidRootPart.Position.Y, i_2), p486.avoid)) then
						v3574 = n92
						n90 = n91
						vector32 = Vector3.new(i_, 0, i_2)
					end
				end
			end
			if vector32 then
				return u134(true, p486, vector32, 5)
			end
		end, true, "flames", {"loot"})
		local function v3590(p487)
			local v3591
			for _, v in ipairs(p487) do
				local v3594 = v.x - HumanoidRootPart.Position.X
				local v3595 = v.z - HumanoidRootPart.Position.Z
				local v3596 = v3594 * v3594 + v3595 * v3595
				if not v3591 or v3596 < v3591 then
					v3591 = v3596
				end
			end
			return v3591
		end
		t22 = {
			check = function(p488, p489)
				local items = p488.items
				if not items then
					return true
				end
				local X = p489.X
				local Z = p489.Z
				for _, item in ipairs(items) do
					local v3602 = X - item.x
					local v3603 = Z - item.z
					if v3602 * v3602 + v3603 * v3603 < item.r then
						return true
					end
				end
			end,
			task = function(p490, p491)
				if p491 and not t9:Get("overlap") then
					t9:Add("overlap", function()
						while wait(0.25) do
							if t1.status == "farm" then
								local t201 = {}
								local t202 = {}
								if t12.autofarm.balloons or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.balloons) then
									for k, v in t18.balloon do
										table.insert(t202, {
											"balloon",
											k,
											v
										})
									end
								end
								if t12.autofarm.marks then
									for k, v in t18.mark do
										table.insert(t202, {
											"mark",
											k,
											v
										})
									end
								end
								for i_, v in ipairs(t202) do
									local v3612 = v[3]
									local Position2 = v[1] == "balloon" and v3612.Body.Position or v3612.Position
									local v3614 = v[1] == "balloon" and 10
									v3614 = v3614 or v3612.Radius
									if not v3612.Field then
										v3612.Field = v67(Position2)
										if not v3612.Field then
											t18[v[1] ][v[2] ] = nil
											continue
										end
									end
									if v3612.Field == u65 then
										local t203 = {{
												x = Position2.X,
												z = Position2.Z,
												r = v3614 * v3614
											}}
										for i_2 in ipairs(t202) do
											if i_ ~= i_2 then
												local v3617 = t202[i_2]
												local v3618 = v3617[3]
												local Position3 = v3617[1] == "balloon" and v3618.Body.Position or v3618.Position
												local Radius = v3617[1] == "balloon" and 10 or v3618.Radius
												if not v3618.Field then
													v3618.Field = v67(Position3)
													if not v3618.Field then
														t18[v3617[1] ][v3617[2] ] = nil
														continue
													end
												end
												if v3618.Field == u65 then
													local v3621 = Position2.X - Position3.X
													local v3622 = Position2.Z - Position3.Z
													local v3623 = v3614 + Radius
													if v3621 * v3621 + v3622 * v3622 < v3623 * v3623 then
														table.insert(t203, {
															x = Position3.X,
															z = Position3.Z,
															r = Radius * Radius
														})
													end
												end
											end
										end
										if not (#t201 < #t203) then
											if#t203 ~= #t201 or not (v3590(t203) < v3590(t201)) then
												continue
											end
										end
										t201 = t203
									end
								end
								p490.items = #t201 > 0 and t201 or nil
							else
								p490.items = nil
							end
						end
					end)
				elseif not p491 then
					if not (t12.autofarm.balloons or t12.autofarm.marks or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.balloons)) then
						t9:Cancel("overlap")
					end
				end
			end
		}
		local _farmDirX, _farmDirZ = 0, 0
		t1:Add("token", function(p492)
			local v3624
			local s16
			local v3626
			local v3627
			local v3628
			if p492.ignorefield then
				for _, v in t18.field do
					if p492.loot2 or not (p492.loot or t12.autofarm.ignorehoney) then
						for k, v2 in v.treattoken do
							if p492.cancelled or p492.cancelled2 then
								return true
							end
							if p492.ignoreheight or math.abs(v2.Y - HumanoidRootPart.Position.Y) < 6 then
								local v3633 = v2.X - HumanoidRootPart.Position.X
								local v3634 = v2.Z - HumanoidRootPart.Position.Z
								local v3635 = v3633 * v3633 + v3634 * v3634
								if not v3627 or not (v3628 <= v3635) then
									if p492.range then
										local v3636 = v2.X - p492.origin.X
										local v3637 = v2.Z - p492.origin.Z
										if p492.range * p492.range < v3636 * v3636 + v3637 * v3637 then
											continue
										end
									end
									if (not p492.avoid or not v122(v2, p492.avoid)) and (p492.loot or p492.avoid or not t12.autofarm.balloons and not t12.autofarm.marks or t22:check(v2)) then
										v3624 = v
										s16 = "treattoken"
										v3626 = k
										v3627 = v2
										v3628 = v3635
									end
								end
							end
						end
					end
					for k, v2 in v.bufftoken do
						if p492.cancelled or p492.cancelled2 then
							return true
						end
						local Position2 = v2.Position
						if p492.ignoreheight or math.abs(Position2.Y - HumanoidRootPart.Position.Y) < 6 then
							local v3641 = Position2.X - HumanoidRootPart.Position.X
							local v3642 = Position2.Z - HumanoidRootPart.Position.Z
							local v3643 = v3641 * v3641 + v3642 * v3642
							if not v3627 or not (v3628 <= v3643) then
								if p492.range then
									local v3644 = Position2.X - p492.origin.X
									local v3645 = Position2.Z - p492.origin.Z
									if p492.range * p492.range < v3644 * v3644 + v3645 * v3645 then
										continue
									end
								end
								if (not p492.avoid or not v122(Position2, p492.avoid)) and (p492.avoid or p492.loot or not t12.autofarm.balloons and not t12.autofarm.marks or t22:check(Position2)) then
									v3624 = v
									s16 = "bufftoken"
									v3626 = k
									v3627 = Position2
									v3628 = v3643
								end
							end
						end
					end
					for k, v2 in v.token do
						if p492.cancelled or p492.cancelled2 then
							return true
						end
						if p492.ignoreheight or math.abs(v2.Y - HumanoidRootPart.Position.Y) < 6 then
							local v3648 = v2.X - HumanoidRootPart.Position.X
							local v3649 = v2.Z - HumanoidRootPart.Position.Z
							local v3650 = v3648 * v3648 + v3649 * v3649
							if not v3627 or not (v3628 <= v3650) then
								if p492.range then
									local v3651 = v2.X - p492.origin.X
									local v3652 = v2.Z - p492.origin.Z
									if p492.range * p492.range < v3651 * v3651 + v3652 * v3652 then
										continue
									end
								end
								if (not p492.avoid or not v122(v2, p492.avoid)) and (p492.avoid or p492.loot or not t12.autofarm.balloons and not t12.autofarm.marks or t22:check(v2)) then
									v3624 = v
									s16 = "token"
									v3626 = k
									v3627 = v2
									v3628 = v3650
								end
							end
						end
					end
					if p492.ignoreprio then
						for _, v2 in ipairs({
								"priotoken",
								"priotokenloot",
								"tokenlink"
							}) do
							if v2 == "tokenlink" and t18 and t18.inspireBlockTokenLink then
								continue
							end
							for k, v3 in pairs(v[v2]) do
								if p492.cancelled or p492.cancelled2 then
									return true
								end
								if p492.ignoreheight or math.abs(v3.Y - HumanoidRootPart.Position.Y) < 6 then
									local v3657 = v3.X - HumanoidRootPart.Position.X
									local v3658 = v3.Z - HumanoidRootPart.Position.Z
									local v3659 = v3657 * v3657 + v3658 * v3658
									if not v3627 or not (v3628 <= v3659) then
										if p492.range then
											local v3660 = v3.X - p492.origin.X
											local v3661 = v3.Z - p492.origin.Z
											if p492.range * p492.range < v3660 * v3660 + v3661 * v3661 then
												continue
											end
										end
										if not p492.avoid or not v122(v3, p492.avoid) then
											v3624 = v
											s16 = v2
											v3626 = k
											v3627 = v3
											v3628 = v3659
										end
									end
								end
							end
						end
					end
				end
				-- Parallel lob corridor synergy for ignorefield sweeps (e.g. Ant Challenge & loot)
				if v3627 and _G._AtlasLobPlanner and _G._AtlasLobPlanner.getReachable then
					local hpIf = HumanoidRootPart and HumanoidRootPart.Position
					local lpIf = _G._AtlasLobPlanner
					local lobsIf = lpIf.getReachable(hpIf, p492.avoid, u65, (p492.allowlobs or u65 == "Ant Field"), p492.range, p492.origin, os.clock())
					if #lobsIf > 0 and v3624 then
						local bestScIf = -math.sqrt(v3628 or 0) * 0.65 + lpIf.corridorBonus(hpIf, v3627, lobsIf)
						for _, bName in ipairs({"priotokenloot", "priotoken", "tokenlink", "bufftoken", "token"}) do
							if bName == "tokenlink" and t18 and t18.inspireBlockTokenLink then continue end
							local bk = v3624[bName]
							if bk then
								for tk, tv in bk do
									local tp = (bName == "bufftoken") and tv.Position or tv
									if tp and (p492.ignoreheight or math.abs(tp.Y - hpIf.Y) < 6) and (not p492.avoid or not v122(tp, p492.avoid)) then
										local okR = not p492.range
										if not okR then
											local rx, rz = tp.X - p492.origin.X, tp.Z - p492.origin.Z
											okR = (rx * rx + rz * rz) <= (p492.range * p492.range)
										end
										if okR then
											local dx, dz = tp.X - hpIf.X, tp.Z - hpIf.Z
											local d2 = dx * dx + dz * dz
											local d = math.sqrt(d2)
											local mom = (lpIf.dirX ~= 0 or lpIf.dirZ ~= 0) and d > 0.5 and ((dx * lpIf.dirX + dz * lpIf.dirZ) / d) or 0
											local sc = -d * 0.65 + mom * 3.5 + lpIf.corridorBonus(hpIf, tp, lobsIf)
											if sc > bestScIf + 1.5 then
												bestScIf = sc
												s16 = bName
												v3626 = tk
												v3627 = tp
												v3628 = d2
											end
										end
									end
								end
							end
						end
					end
				end
			else
				v3624 = u65 and t18.field[u65]
				if not v3624 then
					return
				end
				local hrpPos = HumanoidRootPart.Position
				local lpTok = _G._AtlasLobPlanner
				local useSweep = (not p492.loot)
				local sweepCands = useSweep and {} or nil
				local activeLobs = (useSweep and lpTok and lpTok.getReachable)
					and lpTok.getReachable(hrpPos, p492.avoid, u65, (p492.allowlobs or u65 == "Ant Field"), p492.range, p492.origin, os.clock())
					or nil
				local rangeSq = p492.range and (p492.range * p492.range) or nil
				local checkCluster =(not p492.avoid) and (not p492.loot) and (t12.autofarm.balloons or t12.autofarm.marks)
				local function _considerTok(bucket, k, pos, skipCluster)
					if not (p492.ignoreheight or math.abs(pos.Y - hrpPos.Y) < 6) then
						return
					end
					if rangeSq then
						local rx = pos.X - p492.origin.X
						local rz = pos.Z - p492.origin.Z
						if rangeSq < rx * rx + rz * rz then
							return
						end
					end
					if p492.avoid and v122(pos, p492.avoid) then
						return
					end
					if not skipCluster and checkCluster and not t22:check(pos) then
						return
					end
					local dx = pos.X - hrpPos.X
					local dz = pos.Z - hrpPos.Z
					local d2 = dx * dx + dz * dz
					if sweepCands then
						sweepCands[#sweepCands + 1] = {b = bucket, k = k, p = pos, dx = dx, dz = dz, d2 = d2}
					end
					if not v3627 or d2 < v3628 then
						s16 = bucket
						v3626 = k
						v3627 = pos
						v3628 = d2
					end
				end
				if p492.loot2 or not (p492.loot or t12.autofarm.ignorehoney) then
					for k, v in v3624.treattoken do
						if p492.cancelled or p492.cancelled2 then
							return true
						end
						_considerTok("treattoken", k, v, false)
					end
				end
				for k, v in v3624.bufftoken do
					if p492.cancelled or p492.cancelled2 then
						return true
					end
					_considerTok("bufftoken", k, v.Position, false)
				end
				for k, v in v3624.token do
					if p492.cancelled or p492.cancelled2 then
						return true
					end
					_considerTok("token", k, v, false)
				end
				if p492.ignoreprio then
					for _, v in ipairs({
							"priotoken",
							"priotokenloot",
							"tokenlink"
						}) do
						if v == "tokenlink" and t18 and t18.inspireBlockTokenLink then
							continue
						end
						for k, v2 in pairs(v3624[v]) do
							if p492.cancelled or p492.cancelled2 then
								return true
							end
							_considerTok(v, k, v2, true)
						end
					end
				end
				if sweepCands and #sweepCands > 1 then
					local bestScore = - math.huge
					local nC = #sweepCands
					local mdx = (lpTok and lpTok.dirX) or _farmDirX
					local mdz = (lpTok and lpTok.dirZ) or _farmDirZ
					local hasMom = (mdx ~= 0 or mdz ~= 0)
					local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
					local walkSpdT = math.max(16, (Humanoid and Humanoid.WalkSpeed) or 28)
					local distPen = 0.62 + math.min(pingS, 0.35) * 0.60
					local nowTok = os.clock()
					local srvMap = t18 and t18._tokServerLife
					local _bWeight = {
						priotokenloot = 18.0,
						priotoken = 14.0,
						tokenlink = 11.0,
						bufftoken = 5.5,
						token = 1.5,
						treattoken = 0.0,
					}
					local _lastX, _lastZ = t18 and t18._lastPickedTokX, t18 and t18._lastPickedTokZ
					local _lastAt = (t18 and t18._lastPickedTokAt) or 0
					local function _lookupTokRem(pos)
						if not srvMap then return nil end
						local bestD2, bestRem = 6.25, nil
						for _, sv in srvMap do
							if type(sv) == "table" and sv.pos and sv.exp and sv.exp > nowTok then
								if math.abs(sv.pos.Y - pos.Y) <= 6.0 then
									local sx, sz = sv.pos.X - pos.X, sv.pos.Z - pos.Z
									local sd2 = sx * sx + sz * sz
									if sd2 <= bestD2 then
										bestD2 = sd2
										bestRem = sv.exp - nowTok
									end
								end
							end
						end
						return bestRem
					end
					for i = 1, nC do
						local c = sweepCands[i]
						local dist = math.sqrt(c.d2)
						if dist > 0.25 then
							local eta = dist / walkSpdT + (0.06 + pingS * 0.9)
							local remT = _lookupTokRem(c.p)
							local urgBonus = 0
							if remT ~= nil then
								local slack = remT - eta
								if slack < -0.05 then
									urgBonus = -42
								elseif slack <= (2.6 + pingS * 2.0) then
									urgBonus = 15 - math.max(0, slack) * 3.8
								end
							end
							local ux, uz = c.dx / dist, c.dz / dist
							local hits = 0
							local cluster = 0
							local cx, cz = c.dx, c.dz
							for j = 1, nC do
								if i ~= j then
									local o = sweepCands[j]
									local ox, oz = o.dx - cx, o.dz - cz
									if (ox * ox + oz * oz) <= 81 then
										cluster += 1
									end
									local proj = o.dx * ux + o.dz * uz
									if proj >= 0 and proj <= dist + 9 then
										local perp = math.abs(o.dx * uz - o.dz * ux)
										if perp <= 4.2 then
											hits += 1
										end
									end
								end
							end
							local mom = hasMom and (ux * mdx + uz * mdz) or 0
							local revPen = (hasMom and mom < -0.25 and dist > 7 and urgBonus < 6) and -5.0 or 0
							local bBonus = _bWeight[c.b] or 0
							local repPen = 0
							if _lastX and _lastZ and (nowTok - _lastAt) < 1.2 then
								local rx, rz = c.p.X - _lastX, c.p.Z - _lastZ
								if (rx * rx + rz * rz) < 4.0 then
									repPen = -6.0
								end
							end
							local lobBonus = (lpTok and activeLobs and #activeLobs > 0) and lpTok.corridorBonus(hrpPos, c.p, activeLobs) or 0
							local sc = hits * 8.5 + math.min(cluster, 5) * 2.6 + bBonus + mom * 4.4 + revPen + repPen + lobBonus + urgBonus - dist * distPen
							if sc > bestScore then
								bestScore = sc
								s16 = c.b
								v3626 = c.k
								v3627 = c.p
								v3628 = c.d2
							end
						end
					end
				end
			end
			if v3627 then
				local fx = v3627.X - HumanoidRootPart.Position.X
				local fz = v3627.Z - HumanoidRootPart.Position.Z
				local fm = math.sqrt(fx * fx + fz * fz)
				if fm > 0.5 then
					_farmDirX, _farmDirZ = fx / fm, fz / fm
					if _G._AtlasLobPlanner and _G._AtlasLobPlanner.setDir then
						_G._AtlasLobPlanner.setDir(fx, fz)
					end
				end
				if t18 then
					t18._lastPickedTokX = v3627.X
					t18._lastPickedTokZ = v3627.Z
					t18._lastPickedTokAt = os.clock()
				end
				return u134(true, p492, v3627, 4, v3624[s16], v3626, true)
			end
		end, true)
		t1:Add("leaves", function(p493)
			local leaves = t18.leaves
			local spCfg = t12 and t12.sparkles
			local spOn = (spCfg and spCfg.enabled == true)
			local spNeighbor = spOn and (spCfg.neighborFields == true)
			local spOnlyAllowed = spOn and (spCfg.onlyAllowedFields == true)
			local spAllowed = spCfg and type(spCfg.allowedFields) == "table" and spCfg.allowedFields or nil
			local spMaxDist = math.clamp(tonumber(spCfg and spCfg.maxDist) or 220, 40, 400)
			local spMaxDistSq = spMaxDist * spMaxDist
			local _wantSparkle = spOn or (t30 and t30.tasks and t30.tasks.sparkles == true)
			local _wantNormalLeaves = (t12.autofarm and t12.autofarm.leaves) or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.leaves)
			local v3694
			local v3695
			local v3696
			local v3697
			local _bestIsSparkle = false
			local _bestField = nil
			local hrpPos = HumanoidRootPart and HumanoidRootPart.Position
			if not hrpPos then return end
			for k, leave in leaves do
				if p493.cancelled or p493.cancelled2 then
					return true
				end
				if typeof(k) ~= "Instance" or not k.Parent then
					leaves[k] = nil
					continue
				end
				if type(leave) ~= "table" then
					leave = {}
					leaves[k] = leave
				end
				local _isSparkle = (leave.Sparkles == true)
				if not _isSparkle and not _wantNormalLeaves then
					continue
				end
				v3694 = true
				local Position2 = k.Position
				if not leave.Field then
					leave.Field = v67(Position2)
					if not leave.Field then
						leaves[k] = nil
						continue
					end
				end
				local inCurField = (leave.Field == u65)
				local allowRemote = (_isSparkle and spNeighbor and (not spOnlyAllowed or (spAllowed and spAllowed[leave.Field])))
				if inCurField or allowRemote then
					if _isSparkle and spOn and spOnlyAllowed and spAllowed and not spAllowed[leave.Field] and not inCurField then
						continue
					end
					local v3701 = Position2.X - hrpPos.X
					local v3702 = Position2.Z - hrpPos.Z
					local v3703 = v3701 * v3701 + v3702 * v3702
					if _isSparkle and spOn and not inCurField and v3703 > spMaxDistSq then
						continue
					end
					local _better = not v3696
						or (_wantSparkle and _isSparkle and not _bestIsSparkle)
						or ((not _wantSparkle or _isSparkle == _bestIsSparkle) and (
							(inCurField and _bestField ~= u65 and _isSparkle == _bestIsSparkle)
							or (v3703 < v3697)
						))
					if _better then
						if not (_isSparkle and spOn) then
							if (p493.xflame or p493._planterFarmRadius) and p493.range then
								local v3704 = Position2.X - p493.origin.X
								local v3705 = Position2.Z - p493.origin.Z
								if p493.range * p493.range < v3704 * v3704 + v3705 * v3705 then
									continue
								end
							end
						end
						if not p493.avoid or not v122(Position2, p493.avoid) then
							if not (_isSparkle and spOn) and not p493.avoid then
								if not p493.loot and (t12.autofarm.balloons or t12.autofarm.marks) and not t22:check(Position2) then
									continue
								end
							end
							v3695 = k
							v3696 = Position2
							v3697 = v3703
							_bestIsSparkle = _isSparkle
							_bestField = leave.Field
						end
					end
				end
			end
			if not v3696 then
				if not v3694 and not spOn then
					t1.tasks.leaves = nil
				end
				return
			end
			if _bestIsSparkle and spOn and _bestField and _bestField ~= u65 and v132 then
				if not v132(p493, v3696, _bestField) then
					return true
				end
			end
			if u134(nil, p493, v3696, 4, leaves, v3695) then
				return true
			end
			local _wStart = os.clock()
			while not (p493.cancelled or p493.cancelled2 or not leaves[v3695]) and (os.clock() - _wStart < 3.5) do
				RunService.Heartbeat:Wait()
			end
			return true
		end, true, "leaves", {"loot"})
		local avoid
		do
			local u3707
			local u3708
			local function v3709(c)
				local N, Z = 0, 0
				for X, G in c do
					N += 1
					if type_(X) ~= "vector" or avoid[X] ~= G then
						return true
					end
				end
				for c in avoid do
					Z += 1
				end
				if N ~= Z then
					return true
				end
			end
			do
				local _patField = nil
				local _patPts = {}
				local _patIdx = 0
				t1:Add("flower", function(p494)
					local X = vector3.X
					local Z = vector3.Z
					local v3717
					local v3718
					local n93 = 0
					if p494.avoid then
						if not avoid or v3709(p494.avoid) then
							avoid = p494.avoid
							local v3720, v3721 = u129(p494.avoid)
							u3707 = v3720
							u3708 = v3721
						end
						local v3722 = u3707
						local v3723 = u3708
						if next(v3722) then
							local t204 = {}
							for _, v in v3722 do
								table.insert(t204, v)
							end
							if#t204 > 0 then
								local exitTo
								local v3728
								while true do
									if not (n93 < 5) then
										exitTo = 1
										break
									end
									if p494.cancelled or p494.cancelled2 then
										exitTo = 2
										break
									end
									local v3729 = t204[math.random(1, #t204)]
									-- On first pick, bias toward a safe graph node closest to the best predicted lob (if any)
									if n93 == 0 and _G._AtlasLobPlanner and _G._AtlasLobPlanner.pickBest then
										local bestLobF = _G._AtlasLobPlanner.pickBest(HumanoidRootPart.Position, p494.avoid, u65, (u65 == "Ant Field"), p494.range, p494.origin, os.clock())
										if bestLobF then
											local bNode, bNd = nil, math.huge
											for _, gp in ipairs(t204) do
												local gd = (gp.X - bestLobF.landPos.X) * (gp.X - bestLobF.landPos.X) + (gp.Z - bestLobF.landPos.Z) * (gp.Z - bestLobF.landPos.Z)
												if gd < bNd then
													bNd = gd
													bNode = gp
												end
											end
											if bNode then v3729 = bNode end
										end
									end
									n93 += 1
									local v3730 = v3729.X - HumanoidRootPart.Position.X
									local v3731 = v3729.Z - HumanoidRootPart.Position.Z
									if v3730 * v3730 + v3731 * v3731 < 36 then
										continue
									end
									local ok = not p494.range
									if not ok then
										local v3733 = v3729.X - p494.origin.X
										local v3734 = v3729.Z - p494.origin.Z
										ok = not (p494.range * p494.range < v3733 * v3733 + v3734 * v3734)
									end
									if not ok then
										continue
									end
									if p494.avoid or p494.loot or not t12.autofarm.balloons and not t12.autofarm.marks or t22:check(v3729) then
										v3728 = u130(p494, HumanoidRootPart.Position, v3729, nil, v3722, v3723, true)
										if not p494.cancelled and not p494.cancelled2 then
											if v3728 then
												exitTo = 3
												break
											end
											continue
										end
									else
										continue
									end
									break
								end
								if exitTo ~= 1 then
									if exitTo == 2 then
										return true
									end
									if exitTo ~= 3 then
										return true
									end
									for _, v in ipairs(v3728) do
										if u134(nil, p494, v.Position, 4) then
											return true
										end
									end
									return true
								end
							end
						end
						if Humanoid and Humanoid.Parent and HumanoidRootPart and HumanoidRootPart.Parent and p494.avoid then
							local mp = HumanoidRootPart.Position
							local escX, escZ = 0, 0
							for ak, ar in p494.avoid do
								local ap = (typeof(ak) == "Vector3") and ak or (typeof(ak) == "Instance" and ak.Parent and ak.Position) or nil
								if ap then
									local rx, rz = mp.X - ap.X, mp.Z - ap.Z
									local rd = math.sqrt(rx * rx + rz * rz)
									local rad = tonumber(ar) or 20
									if rd < rad + 18 then
										if rd > 0.1 then
											local w = math.max(0.4, (rad + 18 - rd) / math.max(rad, 1))
											escX += (rx / rd) * w
											escZ += (rz / rd) * w
										else
											escX += 1
										end
									end
								end
							end
							local em = math.sqrt(escX * escX + escZ * escZ)
							if em > 0.05 then
								local ux, uz = escX / em, escZ / em
								Humanoid:Move(Vector3.new(ux, 0, uz), false)
								RunService.PreRender:Wait()
								return true
							end
						end
						local waitEnd = os.clock() + 0.04
						while not (p494.cancelled or p494.cancelled2 or os.clock() >= waitEnd) do
							RunService.Heartbeat:Wait()
						end
						return true
					elseif p494.range then
						-- When anchored to a planter, head straight back if drifted outside radius
						if p494._planterFarmRadius and p494.origin then
							local _pdx = HumanoidRootPart.Position.X - p494.origin.X
							local _pdz = HumanoidRootPart.Position.Z - p494.origin.Z
							if (_pdx * _pdx + _pdz * _pdz) > (p494.range * p494.range) then
								v3717 = p494.origin.X
								v3718 = p494.origin.Z
							end
						end
						-- Improved Atlas ranged pattern: prefer safe reachable lob inside range first
						if not v3717 and _G._AtlasLobPlanner and _G._AtlasLobPlanner.pickBest then
							local bestRL = _G._AtlasLobPlanner.pickBest(HumanoidRootPart.Position, p494.avoid, u65, (u65 == "Ant Field"), p494.range, p494.origin, os.clock())
							if bestRL then
								v3717 = bestRL.landPos.X
								v3718 = bestRL.landPos.Z
							end
						end
						while not v3717 and n93 < 100 do
							if p494.cancelled or p494.cancelled2 then
								return true
							end
							local v3737 = Position.X + math.random( - X / 2, X / 2)
							local v3738 = Position.Z + math.random( - Z / 2, Z / 2)
							n93 += 1
							local v3739 = v3737 - p494.origin.X
							local v3740 = v3738 - p494.origin.Z
							local v3741 = v3739 * v3739 + v3740 * v3740
							if v3741 < p494.range * p494.range and v3741 > 36 and (p494.avoid or p494.loot or not t12.autofarm.balloons and not t12.autofarm.marks or t22:check(Vector3.new(v3737, 0, v3738))) then
								v3717 = v3737
								v3718 = v3738
								break
							end
						end
						if not v3717 and (p494._farmPosApplied or p494._planterFarmRadius) and p494.origin then
							v3717 = p494.origin.X + math.random(-4, 4)
							v3718 = p494.origin.Z + math.random(-4, 4)
						end
					else
						local hrpPos = HumanoidRootPart.Position
						local checkClusterF = (not p494.avoid) and (not p494.loot) and (t12.autofarm.balloons or t12.autofarm.marks)
						local lpPat = _G._AtlasLobPlanner
						local activeLobsF = (lpPat and lpPat.getReachable)
							and lpPat.getReachable(hrpPos, p494.avoid, u65, (u65 == "Ant Field"), nil, nil, os.clock())
							or nil
						-- 1) Route straight into the best chained predicted lob when present
						if lpPat and activeLobsF and #activeLobsF > 0 then
							local bestLF = lpPat.pickBest(hrpPos, p494.avoid, u65, (u65 == "Ant Field"), nil, nil, os.clock())
							if bestLF then
								v3717 = bestLF.landPos.X
								v3718 = bestLF.landPos.Z
							end
						end
						-- 2) Improved Regular-Atlas Hybrid Pattern (supports free-time Farm Near Position local orbit clamped inside the field)
						if not v3717 then
							local fpPos, _, fpRad, fpDir, fpMode, fpZone = nil, nil, nil, nil, nil, nil
							if not p494.avoid and not p494.loot and not p494.xflame and not p494.combofield then
								fpPos, _, fpRad, fpDir, fpMode, fpZone = _getSavedFarmPos(u65)
							end
							local patKey = fpPos
								and string.format("%s|FP|%s|%s|%.1f|%.1f|%.0f", tostring(u65), tostring(fpMode), tostring(fpDir), fpPos.X, fpPos.Z, fpRad)
								or tostring(u65)
							if _patField ~= u65 or _fpPatCacheKey ~= patKey or #_patPts == 0 then
								_patField = u65
								_fpPatCacheKey = patKey
								_patPts = {}
								_patIdx = 0
								if fpPos and fpRad then
									local localR = math.max(fpRad * 0.78, 6)
									local nRing = 8
									for oi = 0, nRing - 1 do
										local ang = (oi / nRing) * math.pi * 2
										local rawP = Vector3.new(fpPos.X + math.cos(ang) * localR, fpPos.Y, fpPos.Z + math.sin(ang) * localR)
										local cp = (fpZone and fpZone:IsA("BasePart")) and _clampToZoneLocal(fpZone, rawP, 4) or rawP
										_patPts[#_patPts + 1] = Vector3.new(cp.X, 0, cp.Z)
									end
									-- Center + tight inner cross around the chosen sector
									_patPts[#_patPts + 1] = Vector3.new(fpPos.X, 0, fpPos.Z)
									local ir = localR * 0.45
									for _, ofs in ipairs({{-ir, 0}, {ir, 0}, {0, -ir}, {0, ir}}) do
										local rawP = Vector3.new(fpPos.X + ofs[1], fpPos.Y, fpPos.Z + ofs[2])
										local cp = (fpZone and fpZone:IsA("BasePart")) and _clampToZoneLocal(fpZone, rawP, 4) or rawP
										_patPts[#_patPts + 1] = Vector3.new(cp.X, 0, cp.Z)
									end
								else
									local rx = math.max(X * 0.38, 6)
									local rz = math.max(Z * 0.38, 6)
									local nRing = 10
									for oi = 0, nRing - 1 do
										local ang = (oi / nRing) * math.pi * 2
										_patPts[#_patPts + 1] = Vector3.new(Position.X + math.cos(ang) * rx, 0, Position.Z + math.sin(ang) * rz)
									end
									-- Inner cross points for consistent center sprinkler / mark coverage
									_patPts[#_patPts + 1] = Vector3.new(Position.X - rx * 0.45, 0, Position.Z)
									_patPts[#_patPts + 1] = Vector3.new(Position.X, 0, Position.Z)
									_patPts[#_patPts + 1] = Vector3.new(Position.X + rx * 0.45, 0, Position.Z)
									_patPts[#_patPts + 1] = Vector3.new(Position.X, 0, Position.Z - rz * 0.45)
									_patPts[#_patPts + 1] = Vector3.new(Position.X, 0, Position.Z + rz * 0.45)
								end
							end
							-- If player drifted far outside the free-time sector after grabbing tokens/events, head cleanly back to the anchor
							if fpPos and fpRad then
								local ax, az = hrpPos.X - fpPos.X, hrpPos.Z - fpPos.Z
								if (ax * ax + az * az) > ((fpRad * 1.15) * (fpRad * 1.15)) then
									v3717 = fpPos.X
									v3718 = fpPos.Z
								end
							end
							if not v3717 then
							local fldTok = u65 and t18 and t18.field and t18.field[u65]
							local nPts = #_patPts
							local bestPtF, bestIdxF, bestScF = nil, nil, -math.huge
							local mdx = (lpPat and lpPat.dirX) or _farmDirX
							local mdz = (lpPat and lpPat.dirZ) or _farmDirZ
							local hasMom = (mdx ~= 0 or mdz ~= 0)
							for i = 1, nPts do
								if p494.cancelled or p494.cancelled2 then
									return true
								end
								local candIdx = ((_patIdx + i - 1) % nPts) + 1
								local pt = _patPts[candIdx]
								local dx = pt.X - hrpPos.X
								local dz = pt.Z - hrpPos.Z
								local d2 = dx * dx + dz * dz
								if d2 > 36 and (not checkClusterF or t22:check(pt)) then
									local dist = math.sqrt(d2)
									local ux, uz = dx / dist, dz / dist
									local mom = hasMom and (ux * mdx + uz * mdz) or 0
									local rotBonus = (i <= 3) and (4 - i) * 1.4 or 0
									local lobBonus = (lpPat and activeLobsF and #activeLobsF > 0) and lpPat.corridorBonus(hrpPos, pt, activeLobsF) or 0
									local tokBonus = 0
									if fldTok then
										local tc = 0
										for _, bn in ipairs({"tokenlink", "priotoken", "bufftoken", "token"}) do
											local bkt = fldTok[bn]
											if bkt then
												for _, tv in bkt do
													local tp = (bn == "bufftoken") and tv.Position or tv
													if tp then
														local tx, tz = tp.X - hrpPos.X, tp.Z - hrpPos.Z
														local proj = tx * ux + tz * uz
														if proj >= 0 and proj <= dist + 10 and math.abs(tx * uz - tz * ux) <= 6.5 then
															tokBonus = tokBonus + ((bn == "token") and 2.5 or 4.5)
															tc = tc + 1
															if tc >= 6 then break end
														end
													end
												end
											end
											if tc >= 6 then break end
										end
									end
									local sc = rotBonus + mom * 3.0 + lobBonus + tokBonus - dist * 0.14
									if sc > bestScF then
										bestScF = sc
										bestPtF = pt
										bestIdxF = candIdx
									end
								end
							end
							if bestPtF then
								_patIdx = bestIdxF
								v3717 = bestPtF.X
								v3718 = bestPtF.Z
							end
							end
						end
						-- 3) Original regular-Atlas random safe fallback if cluster restricts all sector points
						if not v3717 then
							while n93 < 60 do
								if p494.cancelled or p494.cancelled2 then
									return true
								end
								local rx = Position.X + math.random( - X / 2, X / 2)
								local rz = Position.Z + math.random( - Z / 2, Z / 2)
								n93 += 1
								local dx = rx - hrpPos.X
								local dz = rz - hrpPos.Z
								if dx * dx + dz * dz > 36 and (not checkClusterF or t22:check(Vector3.new(rx, 0, rz))) then
									v3717 = rx
									v3718 = rz
									break
								end
							end
						end
					end
					if v3717 then
						local fdx = v3717 - HumanoidRootPart.Position.X
						local fdz = v3718 - HumanoidRootPart.Position.Z
						if _G._AtlasLobPlanner and _G._AtlasLobPlanner.setDir then
							_G._AtlasLobPlanner.setDir(fdx, fdz)
						end
						return u134(true, p494, Vector3.new(v3717, 0, v3718), 4)
					end
					local now2 = os.clock()
					t1.task2.priority = t1.priority.preciseavoid
					while not (p494.cancelled or p494.cancelled2 or not (os.clock()- now2 < 0.25)) do
						RunService.Heartbeat:Wait()
					end
					return true
				end, true, nil, {"ignoreflower"})
