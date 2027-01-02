-- [AtlasV2 Module] 03_tasks/04_events_and_world.luau
-- Domain: tasks | Orig Lines: 28986-33192 | Snowbear, Robo Party, Meteor Shower, Fireflies, Snowflakes, Sprouts, Puffshrooms, Interrupt, Mobs
		do
			local u_sbear_cd
			local function findOwnSnowbear()
				for k in t18.snowbear do
					if k.Parent then
						local target = k:FindFirstChild("Target")
						if target and target.Value and target.Value.Name == LocalPlayer.Name then
							local hrp = k:FindFirstChild("HumanoidRootPart")
							if hrp then
								return k, hrp
							end
						end
					end
				end
			end
			t3.snowbear = function()
				u_sbear_cd = nil
				t1:Cancel("snowbear", t12.beesmas.snowbear, t1.task1, "cancelled", true)
			end
			t1:Add("snowbear", function(ctx)
				if (u108 or 0) < 5 then
					return
				end
				local sb, sbRoot = findOwnSnowbear()
				if sb and _G.AtlasRememberEventField then
					_G.AtlasRememberEventField("Snowbear")
				end
				if not sb then
					if u_sbear_cd and os.clock() < u_sbear_cd then
						return
					end
					local toy = workspace.Toys:FindFirstChild("Snowbear")
					if not toy then
						u_sbear_cd = os.clock() + 300
						return
					end
					local bTxt, bCol = u60(ButtonText, LocalPlayer, toy)
					if not bTxt or bCol == "Red" then
						u_sbear_cd = os.clock() + 60
						return
					end
					if v142(ctx, "Snowbear") then
						return true
					end
					local plat = toy:FindFirstChild("Platform") or toy:FindFirstChildWhichIsA("BasePart")
					if not plat or not v133(ctx, plat.Position, "Snowbear") then
						return true
					end
					u60(t11.Toys, LocalPlayer, toy)
					local wStart = os.clock()
					while not ctx.cancelled and os.clock()- wStart < 4 do
						sb, sbRoot = findOwnSnowbear()
						if sb then
							break
						end
						RunService.Heartbeat:Wait()
					end
					if not sb then
						u_sbear_cd = os.clock() + 60
						return
					end
				end
				if v142(ctx, "Snowbear") then
					return true
				end
				t6.status(nil, "Killing Snowbear")
				v123("Spider Field")
				local combat = t12.combat
				local startTime = os.clock()
				while not ctx.cancelled and sb.Parent and os.clock()- startTime < 60 do
					if not RunService.Heartbeat:Wait() then
						break
					end
					local useStingers = combat.stingers and combat.stingers2 and combat.stingers2.Snowbear
					local useStarSaw = combat.starsaw and combat.starsaw2 and combat.starsaw2.Snowbear
					if useStingers or useStarSaw then
						u140({
							Skip = true,
							Stingers = useStingers,
							StarSaw = useStarSaw
						})
					end
					v143("snowbear", {
						loot = true,
						avoid = sbRoot and sbRoot.Parent and {
							[sbRoot.Position] = sbRoot.Size.X + 20
						} or nil,
						ignoreconvert = true,
						ignoreavoidmobs = true,
						ignorestatus = true
					})
				end
				local lStart = os.clock()
				while not ctx.cancelled and os.clock()- lStart < 8 do
					if not RunService.Heartbeat:Wait() then
						break
					end
					v143("snowbear", {
						ignoreprio = true,
						loot = true,
						loot2 = true,
						ignoreconvert = true,
						ignorestatus = true
					})
				end
				if _G.AtlasReturnEventField then
					_G.AtlasReturnEventField("Snowbear", "Encounter finished")
				end
				return true
			end, nil, "snowbear")
		end
		do
			local u_rp_cd
			local rpTrackers = {
				{"Party Cogmower", "partycog"},
				{"Party Cogturret", "partycogturret"},
				{"Party Mechsquito", "partymech"},
				{"Party Mega Mechsquito", "partymegamech"}
			}
			local function getPartyMobPos(obj)
				if typeof(obj) == "table" then
					if obj.Alive == false then
						return nil
					end
					if obj.Part and obj.Part.Parent then
						return obj.Part.Position
					end
					return obj.Pos
				elseif typeof(obj) == "Instance" then
					local body = obj:FindFirstChild("Body")
					if body then
						return body.Position
					end
				end
			end
			local function findPartyMob(targetField)
				local bl = t12.beesmas.partymobsbl2
				local best
				for _, info in ipairs(rpTrackers) do
					local mobName, trackerKey = info[1], info[2]
					if not bl or not bl[mobName] then
						for _, obj in pairs(t18[trackerKey]) do
							local pos = getPartyMobPos(obj)
							if pos then
								local fieldName = v67(pos)
								if fieldName and t13[fieldName] and ((not targetField) or fieldName == targetField) then
									local dist =(pos - HumanoidRootPart.Position).Magnitude
									if not best or dist < best.d then
										best = {
											name = mobName,
											d = dist,
											pos = pos,
											field = fieldName
										}
									end
								end
							end
						end
						if best then
							return best
						end
					end
				end
			end
			t3.roboparty = function()
				u_rp_cd = nil
				if t12.beesmas.roboparty then
					t10.rbcmobs(true)
				end
				t1:Cancel("roboparty", t12.beesmas.roboparty, t1.task1, "cancelled", true)
			end
			t1:Add("roboparty", function(ctx)
				local mob = findPartyMob()
				if mob and _G.AtlasRememberEventField then
					_G.AtlasRememberEventField("Robo Party")
				end
				if not mob then
					if not t12.beesmas.partyspawn then
						return
					end
					if u_rp_cd and os.clock() < u_rp_cd then
						return
					end
					local toy = workspace.Toys:FindFirstChild("Robo Party Cake")
					if not toy then
						u_rp_cd = os.clock() + 300
						return
					end
					local bTxt, bCol = u60(ButtonText, LocalPlayer, toy)
					if not bTxt or bCol == "Red" then
						u_rp_cd = os.clock() + 60
						return
					end
					if v142(ctx, "Robo Party") then
						return true
					end
					local plat = toy:FindFirstChild("Platform") or toy:FindFirstChildWhichIsA("BasePart")
					if not plat or not v133(ctx, plat.Position, "Robo Party Cake") then
						return true
					end
					u60(t11.Toys, LocalPlayer, toy)
					local wStart = os.clock()
					while not ctx.cancelled and os.clock()- wStart < 8 do
						mob = findPartyMob()
						if mob then
							break
						end
						RunService.Heartbeat:Wait()
					end
					if not mob then
						u_rp_cd = os.clock() + 60
						return
					end
				end
				if v142(ctx, "Robo Party") then
					return true
				end
				local combat = t12.combat
				local field = mob.field
				local mobName = mob.name
				local lastSeen = os.clock()
				t6.status(nil, "Robo Party: Killing", mobName, "in", field)
				v123(field)
				while not ctx.cancelled and os.clock()- lastSeen < 4 do
					if not RunService.Heartbeat:Wait() then
						break
					end
					mob = findPartyMob(field)
					if mob then
						lastSeen = os.clock()
						if mob.name ~= mobName then
							mobName = mob.name
							t6.status(nil, "Robo Party: Killing", mobName, "in", field)
						end
					end
					local avoidMap = {}
					for _, info in ipairs(rpTrackers) do
						for _, obj in pairs(t18[info[2] ]) do
							local p = getPartyMobPos(obj)
							if p then
								avoidMap[p] = 20
							end
						end
					end
					local useStingers = combat.stingers and combat.stingers2 and combat.stingers2["Robo Party"]
					local useStarSaw = combat.starsaw and combat.starsaw2 and combat.starsaw2["Robo Party"]
					if useStingers or useStarSaw then
						u140({
							Skip = true,
							Stingers = useStingers,
							StarSaw = useStarSaw
						})
					end
					v143("roboparty", {
						loot = true,
						avoid = avoidMap,
						origin = mob and mob.pos or nil,
						range = mob and 34 or nil,
						ignoreconvert = true,
						ignoreavoidmobs = true,
						ignorestatus = true
					})
				end
				if _G.AtlasReturnEventField then
					_G.AtlasReturnEventField("Robo Party", "Party finished")
				end
				return true
			end, nil, "roboparty")
		end
		do
			local function shouldYieldToHigherTask()
				-- Yield Meteor Shower to an active Stick Bug Challenge when enabled
				if t12 and t12.stickbug and t12.stickbug.enabled and t1 and t1.tasks and t1.tasks.stickbug then
					local pg = LocalPlayer:FindFirstChild("PlayerGui")
					local sg = pg and pg:FindFirstChild("ScreenGui")
					local ci = sg and sg:FindFirstChild("ChallengeInfo")
					local sbInfo = ci and ci:FindFirstChild("SBChallengeInfo")
					local sbUiActive = sbInfo and sbInfo.Visible and sbInfo.Position.X.Scale < 0.9
					local sbMobActive = t18 and t18.stickbug and next(t18.stickbug) ~= nil
					if sbUiActive or sbMobActive then
						return true
					end
				end
				-- Active meteor showers take top priority over other farming/mob tasks
				if t12 and t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors then
					return false
				end
				if t1.tasks.rare and t18.rare and next(t18.rare) ~= nil then
					return true
				end
				if t1.tasks.mondo and t12.combat and t12.combat.mondo and t18.mondo then
					return true
				end
				if t1.tasks.vicious and t12.combat and t12.combat.vicious and ((t18.vicious and next(t18.vicious) ~= nil) or (t18.viciousgifted and next(t18.viciousgifted) ~= nil)) then
					return true
				end
				return false
			end
			t3.meteors = function(en)
				local st = t18 and t18.meteorState
				if en and t18 and t18.meteorUtil then
					if st then st.cancel = nil end
					t18.meteorUtil.scanParticles()
					local nextTarget = t18.meteorUtil.pickNextField(os.clock())
					if nextTarget then
						t1.tasks.meteors = true
						if t1.task1 and t1.priority.meteorshower and t1.priority.meteorshower < t1.task1.priority then
							t1.context.cancelled = true
						end
					else
						t1.tasks.meteors = nil
					end
				else
					if st then st.cancel = true end
					t1.tasks.meteors = nil
					if t1.task1 and t1.task1.name == "meteorshower" then
						t1.context.cancelled = true
					end
					if t1.task2 and t1.task2.name == "meteors" then
						t1.context.cancelled2 = true
					end
				end
			end
			t1:Add("meteorshower", function(ctx)
				local mu = t18 and t18.meteorUtil
				if not (t12.autofarm.meteors or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.showers)) or not mu then
					t1.tasks.meteors = nil
					return
				end
				local nowTs = os.clock()
				mu.scanParticles()
				local target = mu.pickNextField(nowTs)
				if not target then
					t1.tasks.meteors = nil
					return
				end
				if _G.AtlasRememberEventField then
					_G.AtlasRememberEventField("Meteor Shower")
				end
				local showerStart = os.clock()
				local st = t18.meteorState
				if st then st.cancel = nil end
				local lastScanAt = nowTs
				local fallCtx = {
					ignoreconvert = true,
					ignoremask = true,
					ignoresprinklers = true,
					ignoremats = true,
					ignorestatus = true,
					ignoreheight = true,
					ignoreflower = true,
					nowait = true,
					loot2 = true
				}
				local lootCtx = {
					loot = true,
					loot2 = true,
					ignoreconvert = true,
					ignoremask = true,
					ignoresprinklers = true,
					ignoremats = true,
					ignorestatus = true,
					ignoreheight = true,
					ignoreflower = true
				}
				local function _wantMeteors()
					return (t12.autofarm and t12.autofarm.meteors) or (t12.autoquest and t12.autoquest.enabled and t30 and t30.tasks and t30.tasks.showers)
				end
				while not ctx.cancelled and not (st and st.cancel) and _wantMeteors() and not shouldYieldToHigherTask() and (os.clock()- showerStart < 180) do
					if Humanoid.Health == 0 then
						return true
					end
					local currentField = target.field
					local leadIn = target.soonestEnd and (target.soonestEnd - os.clock()) or nil
					if leadIn and leadIn > 0 then
						t6.status(nil, "Meteor Shower: Incoming in", currentField)
					else
						t6.status(nil, "Meteor Shower: Active in", currentField)
					end
					t6.log("Meteor Shower: Heading to", currentField)
					v123(currentField)
					if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(ctx) then
						return true
					end
					local fieldPhaseStart = os.clock()
					local lastSeenInField = fieldPhaseStart
					local sawInField = false
					local yielded = false
					while not ctx.cancelled and not (st and st.cancel) and _wantMeteors() and (os.clock()- fieldPhaseStart < 90) do
						if not RunService.Heartbeat:Wait() or Humanoid.Health == 0 then
							return true
						end
						if shouldYieldToHigherTask() then
							yielded = true
							break
						end
						local loopNow = os.clock()
						if loopNow - lastScanAt >= 0.2 then
							mu.scanParticles()
							lastScanAt = loopNow
						end
						mu.prune(loopNow)
						local hasHere = mu.hasField(currentField, loopNow)
						if hasHere then
							sawInField = true
							lastSeenInField = loopNow
						end
						local onField =(v67(HumanoidRootPart.Position) == currentField)
						if not onField then
							-- If another reachable active field is clearly closer while we're still running, switch
							local altTarget = mu.pickNextField(loopNow)
							if altTarget and altTarget.field ~= currentField and altTarget.canReach ~= false and (not hasHere or (target.dist and altTarget.dist < target.dist - 60)) then
								target = altTarget
								sawInField = false
								break
							end
							if target.pos then
								v132(ctx, target.pos, "Meteor Shower")
							else
								v143("meteorshower", fallCtx)
							end
							if ctx.cancelled then break end
						elseif t1.tasks.avoidmobs or t1.tasks.avoidmondo or t1.tasks.avoidsnail or t1.tasks.avoidvicious or t1.tasks.avoidaphid then
							v143("meteorshower", fallCtx)
							if ctx.cancelled then break end
						else
							local bestKey, bestEntry = mu.pickBestInField(currentField, loopNow)
							if bestEntry and bestEntry.Pos then
								local dx = bestEntry.Pos.X - HumanoidRootPart.Position.X
								local dz = bestEntry.Pos.Z - HumanoidRootPart.Position.Z
								if dx * dx + dz * dz > 36 then
									if t18._meteorTryTokenLink and t18._meteorTryTokenLink(ctx, currentField, bestKey or bestEntry.Pos, bestEntry.Pos, bestEntry.End) then
										if ctx.cancelled then break end
									end
									u134(nil, ctx, bestEntry.Pos, 5, t18.meteorfx, bestKey)
									if ctx.cancelled then break end
								else
									v143("meteorshower", {
										loot = true,
										loot2 = true,
										ignoreconvert = true,
										ignoremask = true,
										ignoresprinklers = true,
										ignoremats = true,
										ignorestatus = true,
										ignoreheight = true,
										ignoreflower = true,
										ignoreprio = true,
										origin = bestEntry.Pos,
										range = 7
									})
									if ctx.cancelled then break end
								end
							elseif hasHere then
								v143("meteorshower", fallCtx)
								if ctx.cancelled then break end
							end
						end
						if not hasHere then
							if not onField then
								local _nearDrop = target.pos and ((HumanoidRootPart.Position - target.pos).Magnitude <= 90)
								if not _nearDrop or (loopNow - fieldPhaseStart) >= 6 then
									break
								end
								sawInField = true
								break
							end
							local nextPreview = mu.pickNextField(loopNow, currentField)
							local urgentNext = nextPreview and ((nextPreview.soonestEnd - loopNow) <= mu.estimateTravelTime(nextPreview.pos))
							local grace = urgentNext and 0.2 or (sawInField and 1.1 or 1.4)
							if loopNow - lastSeenInField >= grace then
								break
							end
						end
					end
					if yielded or ctx.cancelled or (st and st.cancel) or not _wantMeteors() then
						break
					end
					-- Skip the loot phase if no confirmed meteor was actually seen in this field (prevents 0-sec Incoming -> Looting spam)
					if not sawInField then
						local nextNow = os.clock()
						mu.scanParticles()
						target = mu.pickNextField(nextNow)
						if not target then
							break
						end
						continue
					end
					local lootStart = os.clock()
					local lastLootHit = lootStart
					local backToSameField = false
					local nextTarget = nil
					t6.status(nil, "Meteor Shower: Looting", currentField)
					while not ctx.cancelled and not (st and st.cancel) and _wantMeteors() and (os.clock()- lootStart < 10) do
						if not RunService.Heartbeat:Wait() or Humanoid.Health == 0 then
							return true
						end
						if shouldYieldToHigherTask() then
							yielded = true
							break
						end
						local loopNow = os.clock()
						if loopNow - lastScanAt >= 0.2 then
							mu.scanParticles()
							lastScanAt = loopNow
						end
						mu.prune(loopNow)
						if mu.hasField(currentField, loopNow) then
							backToSameField = true
							target = mu.pickNextField(loopNow) or {
								field = currentField,
								soonestEnd = loopNow + 4
							}
							break
						end
						nextTarget = mu.pickNextField(loopNow, currentField)
						-- Check for valuable Meteor Shower drops (Token Link if available & safe time, else manual direct pickup)
						if _G._AtlasMeteorCollectValuable and v67(HumanoidRootPart.Position) == currentField then
							_G._AtlasMeteorCollectValuable(ctx, currentField)
							if ctx.cancelled then break end
						end
						if nextTarget then
							local leadTime = nextTarget.soonestEnd - loopNow
							local travelTime = mu.estimateTravelTime(nextTarget.pos)
							local hasLootNow = mu.hasFieldLoot(currentField)
							if leadTime <= travelTime or (not hasLootNow and (loopNow - lastLootHit >= 1.2)) then
								break
							end
						end
						local didLoot = v143("meteorshower", lootCtx)
						if ctx.cancelled then break end
						if didLoot then
							lastLootHit = os.clock()
						end
						local finishNow = os.clock()
						local hasLoot = mu.hasFieldLoot(currentField)
						local lastImpactTs =(st and st.fieldLastImpact and st.fieldLastImpact[currentField]) or lootStart
						if nextTarget then
							if not hasLoot and (finishNow - lastLootHit >= 0.75) then
								break
							end
						else
							local lootSettled =(not hasLoot) and (finishNow - lastLootHit >= 1.2) and (finishNow - lastImpactTs >= 1.6)
							local anyRecentImpact =(st and st.lastImpactAt) or lastImpactTs
							local waveGapDone =(finishNow - anyRecentImpact >= 4.0)
							if lootSettled and waveGapDone then
								break
							end
						end
					end
					if yielded then
						break
					end
					if backToSameField then
						continue
					end
					local afterNow = os.clock()
					mu.scanParticles()
					target = mu.pickNextField(afterNow)
					if not target then
						break
					end
					t6.log("Meteor Shower: Next field ->", target.field)
				end
				if not mu.pickNextField(os.clock()) then
					t1.tasks.meteors = nil
				end
				if _G.AtlasReturnEventField then
					_G.AtlasReturnEventField("Meteor Shower", "Meteor Shower finished")
				end
				return true
			end, nil, "meteors")
			-- Prioritize active Meteor Showers above events/farm, but strictly below core UI/hive/amulet & bosses
			do
				local topPrio = (t1.priority.commando or t1.priority.vicious or t1.priority.rare or 14) + 0.1
				local stickPrio = t1.priority.stickbug or t1.priority.snowbear or t1.priority.roboparty
				if stickPrio and topPrio >= stickPrio then
					topPrio = stickPrio - 0.1
				end
				t1.priority.meteorshower = topPrio
				for _, entry in ipairs(t1.queue) do
					if entry.name == "meteorshower" then
						entry.priority = topPrio
						break
					end
				end
				table.sort(t1.queue, function(a, b)
					return a.priority < b.priority
				end)
			end
		end
		do
			local function findActiveFirefly(recent)
				local best, bestDist
				local containers = {
					workspace:FindFirstChild("NPCBees"),
					workspace:FindFirstChild("Fireflies")
				}
				for _, c in ipairs(containers) do
					if c then
						for _, obj in ipairs(c:GetChildren()) do
							if obj.Name == "Firefly" and obj:IsA("BasePart") then
								local seen = recent and recent[obj]
								if not seen or os.clock()- seen > 2 then
									local bv = obj:FindFirstChild("BodyVelocity")
									if bv and bv.Velocity == Vector3.zero then
										local d =(obj.Position - HumanoidRootPart.Position).Magnitude
										if not best or d < bestDist then
											best = obj
											bestDist = d
										end
									end
								end
							end
						end
					end
				end
				return best
			end
			t3.fireflies = function()
				t1:Cancel("fireflies", t12.autofarm.fireflies, t1.task1, "cancelled", true)
			end
			t1:Add("fireflies", function(ctx)
				local clockTime = game:GetService("Lighting").ClockTime
				if clockTime > 5 and clockTime < 19 then
					return
				end
				local ff = findActiveFirefly()
				if not ff then
					return
				end
				local fieldName = v67(ff.Position)
				if not fieldName or not t13[fieldName] then
					return
				end
				local recent = {}
				local startTime = os.clock()
				t6.status(nil, "Fireflies: Found in", fieldName)
				v123(fieldName)
				while not ctx.cancelled and os.clock()- startTime < 120 do
					if not RunService.Heartbeat:Wait() then
						break
					end
					ff = findActiveFirefly(recent)
					if not ff then
						break
					end
					recent[ff] = os.clock()
					local fField = v67(ff.Position)
					if fField and t13[fField] then
						v123(fField)
						u134(nil, ctx, ff.Position, 4)
					end
				end
				return true
			end, nil, "fireflies")

			-- Standalone Snowflake Farmer: independent from Auto Farm, realistic travel-time selection, dynamic chase re-eval, yields to Toys/Combat/Planters, returns to 5 Bee Gate, optional Balloon Blessing refresh
			local _sfOk, _sfErr = pcall(function()
			if type(t12.snowflakes) ~= "table" then
				t12.snowflakes = {
					enabled = false,
					maxDist = 220,
					stuckCooldown = 45,
					maxTokenAge = 30,
					returnToFiveGate = true,
					refreshBalloon = true,
					neighborFields = false,
					onlyAllowedFields = true,
					allowedFields = {
						["Bamboo Field"] = true,
						["Spider Field"] = true,
						["Strawberry Field"] = true,
					}
				}
			end
			if t12.snowflakes.returnToFiveGate == nil then t12.snowflakes.returnToFiveGate = true end
			if t12.snowflakes.refreshBalloon == nil then t12.snowflakes.refreshBalloon = true end
			if t12.snowflakes.neighborFields == nil then t12.snowflakes.neighborFields = false end
			if t12.snowflakes.onlyAllowedFields == nil then t12.snowflakes.onlyAllowedFields = true end
			if type(t12.snowflakes.allowedFields) ~= "table" then
				t12.snowflakes.allowedFields = {
					["Bamboo Field"] = true,
					["Spider Field"] = true,
					["Strawberry Field"] = true,
				}
			end
			-- Yield only to genuinely ACTIVE bosses / rare drops / Meteor Shower (never to menu toggle flags on cooldown)
			local function _hasLiveEntries(tbl)
				return type(tbl) == "table" and next(tbl) ~= nil
			end
			local function _getBalloonBlessingLeft()
				if not BuffTile or not BuffTile.GetBuffInfo then return nil end
				local bbStart, bbStacks = u60(BuffTile.GetBuffInfo, "Balloon Blessing")
				if not bbStart or (type(bbStacks) == "number" and bbStacks <= 0) then
					return nil
				end
				local effDur = 3600
				local leftSec = nil
				pcall(function()
					local tile = BuffTile.GetBuffTile and u60(BuffTile.GetBuffTile, "Balloon Blessing") or nil
					if tile and tonumber(tile.TimerDur) and tile.TimerDur > 0 then
						effDur = tonumber(tile.TimerDur)
					end
					if tile and tonumber(tile.TimerStart) and effDur > 0 then
						local rem = effDur - (os.time() - tonumber(tile.TimerStart))
						if rem >= -5 and rem <= effDur + 60 then
							leftSec = math.max(0, rem)
						end
					end
					local bg = tile and tile.Obj and tile.Obj:FindFirstChild("BG")
					local bar = bg and bg:FindFirstChild("Bar")
					if bar and bar.Size and bar.Size.Y then
						local frac = math.clamp(bar.Size.Y.Scale, 0, 1)
						if frac > 0 then
							leftSec = frac * effDur
						elseif leftSec == nil then
							leftSec = 0
						end
					end
				end)
				if leftSec == nil then
					if type(bbStart) == "number" and bbStart > 0 then
						leftSec = math.max(0, effDur - (os.time() - bbStart))
					else
						return nil
					end
				end
				if leftSec <= 0 then return nil end
				return leftSec
			end
			_G._AtlasGetBalloonBlessingLeft = _getBalloonBlessingLeft
			local _sfProtectedNames = {
				planters = true,
				planterfield = true,
				planterloot = true,
				harvest = true,
				harvestplanter = true,
				loot = true,
				rare = true,
				priorityloot = true,
			}
			local function _sfProtectedTaskActive()
				if _G._AtlasSuperLootLock == true then return "priorityloot" end
				if t18 and t18._harvestingPlanter then return "planters" end
				if t18 and t18._planterLootUntil and os.clock() < t18._planterLootUntil then return "planterloot" end
				local curName = t1 and t1.task1 and t1.task1.name
				if curName and _sfProtectedNames[curName] then return curName end
				return nil
			end
			local function _sfCanInterrupt(label)
				local lst = t12 and t12.snowflakes and t12.snowflakes.interrupts
				if type(lst) ~= "table" then return true end
				if next(lst) == nil then return false end
				return lst[label] == true
			end
			local function _getActiveHigherTask(filterFn)
				if _G._AtlasSuperLootLock == true then
					return "priorityloot"
				end
				if t18 and (t18._harvestingPlanter or (t18._planterLootUntil and os.clock() < t18._planterLootUntil)) then
					return "planters"
				end
				if _G.AtlasPriorityLoot and _G.AtlasPriorityLoot.enabled and _G.AtlasPriorityLoot.enabled() and _G.AtlasPriorityLoot.scanHigherThanSnowflake then
					local okPL, plList = pcall(_G.AtlasPriorityLoot.scanHigherThanSnowflake, false)
					if okPL and plList and #plList > 0 then
						return "priorityloot"
					end
				end
				if t18 and _hasLiveEntries(t18.rare) then
					if t1 and t1.tasks then t1.tasks.rare = true end
					if not filterFn or filterFn("Rare Tokens") then return "rare" end
				end
				if t1 and t1.tasks and t1.tasks.planters and (t1.task1 and (t1.task1.name == "planters" or t1.task1.name == "planterfield")) then
					if not filterFn or filterFn("Planters") then return "planters" end
				end
				if t12.autofarm and t12.autofarm.meteors and t1.tasks and t1.tasks.meteors and t18 and t18.meteorUtil and t18.meteorUtil.pickNextField then
					local okM, nxtM = pcall(t18.meteorUtil.pickNextField, os.clock())
					if okM and nxtM then
						if not filterFn or filterFn("Meteor Shower") then return "meteorshower" end
					end
				end
				if t1 and t1.tasks and t12.combat and (not filterFn or filterFn("Bosses")) then
					if t1.tasks.mondo and t12.combat.mondo and t18 and t18.mondo then
						return "mondo"
					end
					if t1.tasks.vicious and t12.combat.vicious and t18 and (_hasLiveEntries(t18.vicious) or _hasLiveEntries(t18.viciousgifted)) then
						return "vicious"
					end
					if t1.tasks.crab and t12.combat.crab and (u108 or 0) >= 35 and v137 and v137("CoconutCrab") then
						return "crab"
					end
					if t1.tasks.tunnelbear and t12.combat.tunnelbear and (u108 or 0) >= 15 and v137 and v137("TunnelBear") then
						return "tunnelbear"
					end
					if t1.tasks.kingbeetle and t12.combat.kingbeetle and v137 and v137("King Beetle Cave") then
						return "kingbeetle"
					end
					if t1.tasks.commando and (t12.combat.killcommando or t12.combat.commandohelp) and t18 and _hasLiveEntries(t18.commando) then
						return "commando"
					end
				end
				if t1 and t1.tasks and t1.tasks.mobs and t12.combat and _G._AtlasHasReadyMobs and _G._AtlasHasReadyMobs() then
					if not filterFn or filterFn("Kill Monsters") then return "mobs" end
				end
				if t1 and t1.tasks and t12.stickbug and t12.stickbug.enabled and t18 and _hasLiveEntries(t18.stickbug) then
					if not filterFn or filterFn("Stick Bug") then return "stickbug" end
				end
				if t1 and t1.tasks and t12.beesmas and t12.beesmas.snowbear and t18 and _hasLiveEntries(t18.snowbear) then
					if not filterFn or filterFn("Snowbear") then return "snowbear" end
				end
				if t1 and t1.tasks and t12.beesmas and t12.beesmas.roboparty and t18 and _hasLiveEntries(t18.roboparty) then
					if not filterFn or filterFn("Robo Party") then return "roboparty" end
				end
				return nil
			end
			_G._AtlasGetActiveHigherTask = _getActiveHigherTask
			local _sfYieldCache = { val = nil, ts = -1 }
			local function _sfShouldYield(forceRefresh)
				-- Planter harvesting / planter loot / priority loot ALWAYS block snowflakes unconditionally (O(1))
				local prot = _sfProtectedTaskActive()
				if prot then
					_sfYieldCache.val = prot
					_sfYieldCache.ts = os.clock()
					return prot
				end
				local nowC = os.clock()
				if not forceRefresh and _sfYieldCache.ts >= 0 and (nowC - _sfYieldCache.ts) < 0.22 then
					return _sfYieldCache.val
				end
				-- Allow Interrupt For has absolute priority over snowflakes (throttled to avoid per-frame scans)
				local res = _getActiveHigherTask(_sfCanInterrupt)
				_sfYieldCache.val = res
				_sfYieldCache.ts = nowC
				return res
			end
			-- Lightweight O(1) check for FX event listeners: never scans Collectibles or calls v137
			_G._AtlasSfBlocked = function()
				if _sfProtectedTaskActive() ~= nil then return true end
				return _sfYieldCache.val ~= nil and (os.clock() - _sfYieldCache.ts) < 1.0
			end
			local function _sfNeedsBalloonRefresh()
				if not (t12.snowflakes and t12.snowflakes.refreshBalloon ~= false) then return false end
				if u60(ClientStatCache.Get, nil, "HiveBalloon") then return false end
				if not (_G._AtlasHasBuoyantBee and _G._AtlasHasBuoyantBee()) then return false end
				local leftSec = _getBalloonBlessingLeft()
				return leftSec ~= nil and leftSec > 0 and leftSec <= 600
			end
			local function _getFiveBeeGatePos()
				local gates = workspace:FindFirstChild("Gates")
				if gates then
					local g5 = gates:FindFirstChild("5 Bee Gate")
					if not g5 then
						for _, ch in ipairs(gates:GetChildren()) do
							if string.find(ch.Name, "5 Bee", 1, true) then
								g5 = ch
								break
							end
						end
					end
					if g5 then
						if g5:IsA("BasePart") then return g5.Position + Vector3.new(0, 3, 0) end
						if g5:IsA("Model") then
							local door = g5:FindFirstChild("Door")
							if door and door:IsA("BasePart") then
								return Vector3.new(door.Position.X, door.Position.Y - door.Size.Y * 0.5 + 3, door.Position.Z)
							end
							local bestPart, bestY = nil, math.huge
							for _, d in ipairs(g5:GetDescendants()) do
								if d:IsA("BasePart") and d.CanCollide == true and d.Position.Y < bestY then
									bestY = d.Position.Y
									bestPart = d
								end
							end
							if bestPart then
								return Vector3.new(bestPart.Position.X, bestPart.Position.Y + 3, bestPart.Position.Z)
							end
							local pp = g5.PrimaryPart or g5:FindFirstChildWhichIsA("BasePart", true)
							if pp then return pp.Position + Vector3.new(0, 3, 0) end
						end
					end
				end
				local rpG = _G._AtlasRefreshObsRayParams and _G._AtlasRefreshObsRayParams() or nil
				if rpG then
					local okG, hitG = pcall(function()
						return workspace:Raycast(Vector3.new(0, 80, -196), Vector3.new(0, -100, 0), rpG)
					end)
					if okG and hitG and hitG.Position then
						return hitG.Position + Vector3.new(0, 3, 0)
					end
				end
				return Vector3.new(0, 22, -196)
			end
			local function _sfPosKey(pos)
				return math.floor(pos.X / 4) .. ":" .. math.floor(pos.Z / 4)
			end
			local function _isSnowflakeBlacklisted(ch, pos, nowTs)
				t18.snowflakeBlacklist = t18.snowflakeBlacklist or {}
				t18.snowflakePosBlacklist = t18.snowflakePosBlacklist or {}
				if ch and t18.snowflakeBlacklist[ch] then
					if t18.snowflakeBlacklist[ch] > nowTs then
						return true
					end
					t18.snowflakeBlacklist[ch] = nil
				end
				if pos then
					local pk = _sfPosKey(pos)
					local exp = t18.snowflakePosBlacklist[pk]
					if exp then
						if exp > nowTs then
							return true
						end
						t18.snowflakePosBlacklist[pk] = nil
					end
				end
				return false
			end
			local function _blacklistSnowflake(ch, pos, nowTs, cooldown)
				t18.snowflakeBlacklist = t18.snowflakeBlacklist or {}
				t18.snowflakePosBlacklist = t18.snowflakePosBlacklist or {}
				local cd = math.clamp(tonumber(cooldown) or (t12.snowflakes and tonumber(t12.snowflakes.stuckCooldown)) or 45, 10, 300)
				if ch then
					t18.snowflakeBlacklist[ch] = nowTs + cd
				end
				if pos then
					t18.snowflakePosBlacklist[_sfPosKey(pos)] = nowTs + cd
				end
			end
			local function _checkSnowflakeStale(ch, pos, isGrounded, nowTs)
				if not ch then return false end
				t18.snowflakeFirstSeen = t18.snowflakeFirstSeen or {}
				local maxAge = math.clamp((t12.snowflakes and tonumber(t12.snowflakes.maxTokenAge)) or 30, 15, 120)
				local rec = t18.snowflakeFirstSeen[ch]
				if not rec then
					t18.snowflakeFirstSeen[ch] = { pos = pos, seenAt = nowTs, movedAt = nowTs, tries = 0 }
					return false
				end
				if (pos - rec.pos).Magnitude > 0.6 then
					rec.pos = pos
					rec.movedAt = nowTs
					return false
				end
				local staticDur = nowTs - (rec.movedAt or rec.seenAt or nowTs)
				if (isGrounded and staticDur >= maxAge) or (not isGrounded and staticDur >= 3.0) then
					_blacklistSnowflake(ch, pos, nowTs)
					return true
				end
				return false
			end
			local function _sfStaticAge(ch, nowTs)
				local rec = ch and t18.snowflakeFirstSeen and t18.snowflakeFirstSeen[ch]
				if not rec then return 0 end
				return math.max(0, nowTs - (rec.movedAt or rec.seenAt or nowTs))
			end
			local function _findFieldXZ(pos, pad)
				local p = pad or 12
				local bestName, bestDist = nil, math.huge
				if t26 then
					for _, l in ipairs(t26) do
						if pos.X >= (l.min.X - p) and pos.X <= (l.max.X + p) and pos.Z >= (l.min.Z - p) and pos.Z <= (l.max.Z + p) then
							local cx = (l.min.X + l.max.X) * 0.5
							local cz = (l.min.Z + l.max.Z) * 0.5
							local d = math.abs(pos.X - cx) + math.abs(pos.Z - cz)
							if d < bestDist then
								bestDist = d
								bestName = l.name
							end
						end
					end
				end
				return bestName
			end
			local function _isSnowFieldSafe(fieldName)
				local sfCfg = t12 and t12.snowflakes
				if not sfCfg or sfCfg.neighborFields ~= true then
					local activeFld = (type(u65) == "string" and u65 ~= "") and u65 or nil
					if not activeFld and t12 and t12.autofarm and t12.autofarm.enabled == true and type(t12.autofarm.field1) == "string" and t12.autofarm.field1 ~= "" then
						activeFld = t12.autofarm.field1
					end
					if not activeFld and HumanoidRootPart then
						activeFld = v67(HumanoidRootPart.Position) or _findFieldXZ(HumanoidRootPart.Position, 18)
					end
					if activeFld and (not fieldName or fieldName ~= activeFld) then
						return false
					end
				end
				if sfCfg and sfCfg.onlyAllowedFields ~= false and type(sfCfg.allowedFields) == "table" then
					if not fieldName or not sfCfg.allowedFields[fieldName] then
						return false
					end
				end
				if not fieldName then return true end
				if fieldName == "Stump Field" and v137("StumpSnail") then return false end
				if fieldName == "Coconut Field" and v137("CoconutCrab") then return false end
				if fieldName == "Mountain Top Field" and t18.mondo then return false end
				return true
			end
			local function _fieldGroundY(fieldName, fallbackY)
				local fz = workspace:FindFirstChild("FlowerZones")
				local zone = fieldName and fz and fz:FindFirstChild(fieldName)
				if zone then return zone.Position.Y + 3 end
				return fallbackY
			end
			local function _isSnowflakePart(ch)
				if not ch or not ch.Parent or not ch:IsA("BasePart") then return false end
				if _G._AtlasCollectedParts and _G._AtlasCollectedParts[ch] then return false end
				if ch.Transparency >= 0.50 or (ch.LocalTransparencyModifier and ch.LocalTransparencyModifier >= 0.50) then return false end
				if _G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(ch.Position) then return false end
				for _, child in ipairs(ch:GetChildren()) do
					if child:IsA("Decal") and string.find(tostring(child.Texture), "6087969886", 1, true) then
						return true
					end
				end
				return false
			end
			_G._AtlasFindSnowflakeFieldXZ = _findFieldXZ
			local _sfRayParams = nil
			local _sfRayRefreshAt = 0
			local _sfRayInitFailed = false
			local function _getSfRayParams()
				if _sfRayInitFailed then return nil end
				if not _sfRayParams then
					local okP, rp = pcall(function()
						local p = RaycastParams.new()
						p.FilterType = Enum.RaycastFilterType.Exclude
						p.RespectCanCollide = true
						return p
					end)
					if not okP or not rp then
						_sfRayInitFailed = true
						return nil
					end
					_sfRayParams = rp
					_sfRayRefreshAt = 0
				end
				local nowR = os.clock()
				if nowR >= _sfRayRefreshAt then
					_sfRayRefreshAt = nowR + 1.5
					local excl = {}
					if Character then table.insert(excl, Character) end
					local col = workspace:FindFirstChild("Collectibles")
					if col then table.insert(excl, col) end
					local prt = workspace:FindFirstChild("Particles")
					if prt then table.insert(excl, prt) end
					pcall(function() _sfRayParams.FilterDescendantsInstances = excl end)
				end
				return _sfRayParams
			end
			local function _raycastSnowGroundY(x, startY, z, fallbackY)
				local rp = _getSfRayParams()
				if not rp then return fallbackY end
				local okRay, res = pcall(function()
					return workspace:Raycast(Vector3.new(x, startY, z), Vector3.new(0, -48, 0), rp)
				end)
				if okRay and res and res.Position then
					return res.Position.Y + 2.4
				end
				return fallbackY
			end
			local function _estimateTravelTime(originPos, targetPos, curField, targetField)
				local dx = targetPos.X - originPos.X
				local dz = targetPos.Z - originPos.Z
				local hd = math.sqrt(dx * dx + dz * dz)
				local dy = targetPos.Y - originPos.Y
				local ws = (Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 8) and Humanoid.WalkSpeed or 28
				local effSpeed = ws
				-- Use measured Atlas glider speed when long enough & flat/downhill
				if hd >= 32 and dy <= 3.5 and t12.vars and t12.vars.gliderspeed ~= false then
					local gSpd = math.clamp((t18 and t18._gliderSpeedEst) or (ws * 1.45), ws, math.max(ws, 130))
					effSpeed = ws * 0.35 + gSpd * 0.65
				end
				local climbPen = dy > 3 and (dy / 18) or 0
				local navOverhead = (targetField and curField and targetField ~= curField and hd > 52) and 0.65 or 0
				local arrivalBuf = 0.22
				return (hd / effSpeed) + climbPen + navOverhead + arrivalBuf, hd
			end
			local function _isPathDirectlyClear(fromPos, toPos)
				local dy = toPos.Y - fromPos.Y
				if math.abs(dy) > 7.5 then return false end
				local delta = Vector3.new(toPos.X - fromPos.X, 0, toPos.Z - fromPos.Z)
				local hd = delta.Magnitude
				if hd < 1.5 then return true end
				local rp = _getSfRayParams()
				if not rp then return true end
				local okRay, hit = pcall(function()
					return workspace:Raycast(fromPos + Vector3.new(0, 1.5, 0), delta, rp)
				end)
				if okRay and hit then
					return false
				end
				return true
			end
			local function _updateSnowflakePrediction(ch, nowTs)
				t18.snowflakeTrack = t18.snowflakeTrack or {}
				local pos = ch.Position
				local tr = t18.snowflakeTrack[ch]
				local fld = v67(pos) or _findFieldXZ(pos, 18)
				if not fld and tr and tr.field then fld = tr.field end
				local baseGroundY = _fieldGroundY(fld, pos.Y)
				local groundY = (tr and tr.groundY and tr.groundRayAt and (nowTs - tr.groundRayAt) < 0.35) and tr.groundY or _raycastSnowGroundY(pos.X, math.max(pos.Y, baseGroundY + 12), pos.Z, baseGroundY)
				local isGrounded = math.abs(pos.Y - groundY) <= 5.0
				local landPos = Vector3.new(pos.X, isGrounded and pos.Y or groundY, pos.Z)
				local eta = 0
				if not isGrounded then
					local vx, vy, vz, ay = 0, -4.5, 0, 0
					local okVel, av = pcall(function() return ch.AssemblyLinearVelocity end)
					if okVel and typeof(av) == "Vector3" and av.Magnitude > 0.25 and av.Magnitude < 90 then
						vx, vy, vz = av.X, av.Y, av.Z
					end
					if tr and tr.lastPos and tr.lastTime then
						local dt = nowTs - tr.lastTime
						if dt >= 0.03 and dt <= 1.2 then
							local dp = pos - tr.lastPos
							local rawVx, rawVy, rawVz = dp.X / dt, dp.Y / dt, dp.Z / dt
							local alpha = math.clamp(1 - math.exp(-dt * 14), 0.25, 0.85)
							if tr.vy then
								local rawAy = math.clamp((rawVy - tr.vy) / dt, -18, 6)
								ay = tr.ay and (tr.ay * (1 - alpha * 0.6) + rawAy * (alpha * 0.6)) or rawAy
							end
							vx = tr.vx and (tr.vx * (1 - alpha) + rawVx * alpha) or rawVx
							vy = tr.vy and (tr.vy * (1 - alpha) + rawVy * alpha) or rawVy
							vz = tr.vz and (tr.vz * (1 - alpha) + rawVz * alpha) or rawVz
						elseif tr.vx then
							vx, vy, vz, ay = tr.vx, tr.vy, tr.vz, tr.ay or 0
						end
					end
					if vy < -0.4 or ay < -0.8 then
						local fallDist = math.max(0, pos.Y - groundY)
						-- Exact kinematic time-to-ground: fallDist = v0*t + 0.5*aDown*t^2
						local vDown = math.max(0, -vy)
						local aDown = math.max(0, -ay)
						local tLand
						if aDown > 0.15 then
							local disc = vDown * vDown + 2 * aDown * fallDist
							tLand = math.clamp((math.sqrt(math.max(0, disc)) - vDown) / aDown, 0.05, 8.5)
						else
							tLand = math.clamp(fallDist / math.max(1.5, vDown), 0.05, 8.5)
						end
						local predX = pos.X + math.clamp(vx * tLand, -34, 34)
						local predZ = pos.Z + math.clamp(vz * tLand, -34, 34)
						local predPos = Vector3.new(predX, groundY, predZ)
						local predFld = v67(predPos) or _findFieldXZ(predPos, 18)
						if predFld then
							fld = predFld
							baseGroundY = _fieldGroundY(predFld, groundY)
						end
						-- Snap final landing prediction onto actual surface height
						groundY = (tr and tr.predGroundY and tr.lastPredPos and (Vector3.new(predX, 0, predZ) - tr.lastPredPos).Magnitude < 2.0 and tr.groundRayAt and (nowTs - tr.groundRayAt) < 0.35)
							and tr.predGroundY
							or _raycastSnowGroundY(predX, math.max(pos.Y, baseGroundY + 14), predZ, baseGroundY)
						landPos = Vector3.new(predX, groundY, predZ)
						local finalDist = math.max(0, pos.Y - groundY)
						if aDown > 0.15 then
							local discF = vDown * vDown + 2 * aDown * finalDist
							eta = math.clamp((math.sqrt(math.max(0, discF)) - vDown) / aDown, 0.05, 8.5)
						else
							eta = math.clamp(finalDist / math.max(1.5, vDown), 0.05, 8.5)
						end
						tr = tr or {}
						tr.predGroundY = groundY
						tr.lastPredPos = Vector3.new(predX, 0, predZ)
					else
						eta = math.clamp(math.max(0, pos.Y - groundY) / 4.5, 0.15, 8.5)
						tr = tr or {}
					end
					tr.vx, tr.vy, tr.vz, tr.ay = vx, vy, vz, ay
				else
					tr = tr or {}
					tr.vx, tr.vy, tr.vz, tr.ay = 0, 0, 0, 0
				end
				tr.lastPos = pos
				tr.lastTime = nowTs
				tr.groundY = groundY
				tr.groundRayAt = nowTs
				tr.landPos = landPos
				tr.landAt = nowTs + eta
				tr.field = fld
				tr.isGrounded = isGrounded
				t18.snowflakeTrack[ch] = tr
				return landPos, fld, tr.landAt, isGrounded
			end
			local function _scoreSnowflakeCandidate(originPos, curField, maxDist, nowTs, ch, landPos, fld, landAt, isGrounded, fxInfo)
				local travelTime, hd = _estimateTravelTime(originPos, landPos, curField, fld)
				if hd > maxDist then return nil end
				local eta = math.max(0, landAt - nowTs)
				local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
				local maxAge = math.clamp((t12.snowflakes and tonumber(t12.snowflakes.maxTokenAge)) or 30, 15, 120)
				local remWindow
				if isGrounded then
					remWindow = math.max(0, maxAge - _sfStaticAge(ch, nowTs))
					if fxInfo and fxInfo.End then
						remWindow = math.min(remWindow, math.max(0, fxInfo.End - nowTs))
					end
				else
					-- For falling/predicted snowflakes: landing ETA + ground lifetime window
					local groundLife = fxInfo and 3.0 or math.min(maxAge, 14)
					if fxInfo and fxInfo.End then
						remWindow = math.max(0, fxInfo.End - nowTs)
					else
						remWindow = eta + groundLife
					end
				end
				local margin = remWindow - travelTime
				-- Tier 4: cannot make it in time (ping-aware margin) -> IGNORE completely
				local reqMargin = (hd <= 14) and math.max(0.05, pingS * 0.5) or (0.20 + pingS)
				if margin < reqMargin then
					return nil
				end
				-- Strict 3 reachable tiers:
				-- Tier 1: already exists on the ground & reachable in time
				-- Tier 2: already exists in the air (live Collectible/Particle) & reachable in time
				-- Tier 3: predicted future drop (FromFX) & reachable in time
				local tier = fxInfo and 3 or (isGrounded and 1 or 2)
				local finishTime = math.max(travelTime, eta)
				local sameFieldBonus = (fld and curField and fld == curField) and -0.45 or 0
				local marginBonus = -math.min(margin, 4.0) * 0.06
				local urgencyBonus = (isGrounded and remWindow < 6.0 and margin >= (0.30 + pingS)) and -0.40 or 0
				local flowBonus = 0
				if HumanoidRootPart and hd > 2.0 then
					local okMv, mv = pcall(function() return HumanoidRootPart.AssemblyLinearVelocity end)
					if okMv and typeof(mv) == "Vector3" then
						local hSpd = math.sqrt(mv.X * mv.X + mv.Z * mv.Z)
						if hSpd > 8 then
							local dot = ((landPos.X - originPos.X) * mv.X + (landPos.Z - originPos.Z) * mv.Z) / (hd * hSpd)
							if dot > 0.25 then flowBonus = -dot * 0.30 end
						end
					end
				end
				local score = finishTime + sameFieldBonus + marginBonus + urgencyBonus + flowBonus
				return score, hd, travelTime, margin, finishTime, tier
			end
			local function _findBestSnowflake(originPos, maxDist, nowTs, skipMap, maxEtaOverride)
				local candidates = {}
				local realPositions = {}
				local curField = v67(originPos) or _findFieldXZ(originPos, 18)
				local col = workspace:FindFirstChild("Collectibles")
				if col then
					for _, ch in ipairs(col:GetChildren()) do
						if (not skipMap or not skipMap[ch]) and _isSnowflakePart(ch) and not _isSnowflakeBlacklisted(ch, ch.Position, nowTs) then
							local landPos, fld, landAt, isGrounded = _updateSnowflakePrediction(ch, nowTs)
							if (not maxEtaOverride or (landAt - nowTs) <= maxEtaOverride) and not _isSnowflakeBlacklisted(ch, landPos, nowTs) and not _checkSnowflakeStale(ch, ch.Position, isGrounded, nowTs) and _isSnowFieldSafe(fld) then
								local sc, hd, tt, margin, ft, tier = _scoreSnowflakeCandidate(originPos, curField, maxDist, nowTs, ch, landPos, fld, landAt, isGrounded, nil)
								if sc then
									table.insert(realPositions, landPos)
									table.insert(candidates, {
										Part = ch,
										Pos = landPos,
										Field = fld,
										LandAt = landAt,
										IsGrounded = isGrounded,
										FromFX = false,
										Tier = tier,
										Score = sc,
										Dist = hd,
										TravelTime = tt,
										FinishTime = ft,
										Margin = margin
									})
								end
							end
						end
					end
				end
				local parts = workspace:FindFirstChild("Particles")
				if parts then
					for _, ch in ipairs(parts:GetChildren()) do
						if (not skipMap or not skipMap[ch]) and ch:IsA("BasePart") and (string.find(ch.Name, "Snowflake", 1, true) or _isSnowflakePart(ch)) and ch.Transparency < 0.55 and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[ch]) and not (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(ch.Position)) and not _isSnowflakeBlacklisted(ch, ch.Position, nowTs) then
							local landPos, fld, landAt, isGrounded = _updateSnowflakePrediction(ch, nowTs)
							if not isGrounded and (not maxEtaOverride or (landAt - nowTs) <= maxEtaOverride) and not (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(landPos)) and not _isSnowflakeBlacklisted(ch, landPos, nowTs) and not _checkSnowflakeStale(ch, ch.Position, false, nowTs) and _isSnowFieldSafe(fld) then
								local sc, hd, tt, margin, ft, tier = _scoreSnowflakeCandidate(originPos, curField, maxDist, nowTs, ch, landPos, fld, landAt, false, nil)
								if sc then
									table.insert(realPositions, landPos)
									table.insert(candidates, {
										Part = ch,
										Pos = landPos,
										Field = fld,
										LandAt = landAt,
										IsGrounded = false,
										FromFX = false,
										Tier = tier,
										Score = sc + 0.10,
										Dist = hd,
										TravelTime = tt,
										FinishTime = ft,
										Margin = margin
									})
								end
							end
						end
					end
				end
				if t18.snowflake then
					for k, info in t18.snowflake do
						if info and info.Pos and (not info.End or info.End > nowTs) and (not skipMap or not skipMap[k]) and not (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(info.Pos)) and not _isSnowflakeBlacklisted(nil, info.Pos, nowTs) then
							-- Skip FX duplicates when a live Collectible/Particle snowflake is already within 8 studs
							local dup = false
							for _, rp in ipairs(realPositions) do
								if (rp - info.Pos).Magnitude <= 8.0 then
									dup = true
									break
								end
							end
							if not dup then
								local fld = info.Field or v67(info.Pos) or _findFieldXZ(info.Pos, 18)
								if _isSnowFieldSafe(fld) then
									local landAt = info.LandAt or nowTs
									if not maxEtaOverride or (landAt - nowTs) <= maxEtaOverride then
										local isGrounded = (landAt - nowTs) <= 0.1
										local sc, hd, tt, margin, ft, tier = _scoreSnowflakeCandidate(originPos, curField, maxDist, nowTs, nil, info.Pos, fld, landAt, isGrounded, info)
										if sc then
											table.insert(candidates, {
												Key = k,
												Pos = info.Pos,
												Field = fld,
												LandAt = landAt,
												IsGrounded = isGrounded,
												FromFX = true,
												Tier = tier,
												Score = sc,
												Dist = hd,
												TravelTime = tt,
												FinishTime = ft,
												Margin = margin
											})
										end
									end
								end
							end
						end
					end
				end
				-- Strict 4-tier selection: Tier 1 (grounded & reachable) > Tier 2 (live falling & reachable) > Tier 3 (predicted drop & reachable)
				-- Within the same tier, lowest finish time + gentle cluster tie-break wins.
				local nC = #candidates
				local best, bestTier, bestScore = nil, 99, math.huge
				for i = 1, nC do
					local c = candidates[i]
					local chainCnt = 0
					for j = 1, nC do
						if i ~= j then
							local o = candidates[j]
							local dx = o.Pos.X - c.Pos.X
							local dz = o.Pos.Z - c.Pos.Z
							if (dx * dx + dz * dz) <= 1024 then -- 32 studs radius
								chainCnt = chainCnt + 1
								if chainCnt >= 3 then break end
							end
						end
					end
					local finalScore = c.Score - (chainCnt * 0.22)
					c.Score = finalScore
					local cTier = c.Tier or 3
					if cTier < bestTier or (cTier == bestTier and finalScore < bestScore) then
						bestTier = cTier
						bestScore = finalScore
						best = c
					end
				end
				return best
			end
			-- Expose smart snowflake engine globally so Snow Machine reuses identical prediction & selection logic
			_G._AtlasFindBestSnowflake = _findBestSnowflake
			_G._AtlasUpdateSnowflakePrediction = _updateSnowflakePrediction
			_G._AtlasBlacklistSnowflake = _blacklistSnowflake
			_G._AtlasCheckSnowflakeStale = _checkSnowflakeStale
			t3.snowflakes = function(en)
				if not en then
					t1.tasks.snowflakes = nil
					if t18.snowflake then table.clear(t18.snowflake) end
					if t18.snowflakeTrack then table.clear(t18.snowflakeTrack) end
				else
					t1.tasks.snowflakes = true
				end
				t1:Cancel("snowflakes", en, t1.task1, "cancelled", true)
			end
			-- Lightweight background watcher (0.25s): keeps Snowflake Farm respecting Allow Interrupt & protected planter/loot tasks without racing priorityloot
			task.spawn(function()
				while true do
					task.wait(0.25)
					if u27 and not _G._AtlasStopped and not (t18 and t18._stopped) and t12.snowflakes and t12.snowflakes.enabled then
						local higher = _sfShouldYield(true)
						if higher then
							-- Allow Interrupt / protected planter loot has absolute priority: cancel active snowflake run cleanly
							if t1.task1 and t1.task1.name == "snowflakes" and t1.context then
								t1.context.cancelled = true
							end
						elseif HumanoidRootPart and Humanoid and Humanoid.Health > 0 then
							t1.tasks.snowflakes = true
							local curName = t1.task1 and t1.task1.name
							local isBossCore = curName == "crab" or curName == "tunnelbear" or curName == "kingbeetle" or curName == "mondo" or curName == "vicious" or curName == "commando" or curName == "rbc" or curName == "hive" or curName == "amulet" or curName == "starsticker"
							if curName and curName ~= "snowflakes" and not _sfProtectedNames[curName] and not isBossCore and t1.priority.snowflakes and t1.priority.snowflakes < t1.task1.priority then
								t1.context.cancelled = true
							end
						end
					end
				end
			end)
			t1:Add("snowflakes", function(ctx)
				if not (t12.snowflakes and t12.snowflakes.enabled) then
					t1.tasks.snowflakes = nil
					return
				end
				if _sfShouldYield() then
					return
				end
				local prevU65 = u65
				local prevAutoFarm = t12.autofarm and t12.autofarm.enabled
				-- Balloon Blessing refresh (mirroring Stump Snail pattern): farm Dandelion Field if <= 10m left, Buoyant Bee present, no HiveBalloon
				if _sfNeedsBalloonRefresh() then
					t6.status(nil, "Snowflakes:", "Refreshing Balloon Blessing (Dandelion)")
					v123("Dandelion Field", true)
					local rfStart = os.clock()
					while not ctx.cancelled and t12.snowflakes and t12.snowflakes.enabled and (os.clock() - rfStart < 90) do
						if _sfShouldYield() then
							if not prevAutoFarm then u65 = prevU65 end
							return true
						end
						if u60(ClientStatCache.Get, nil, "HiveBalloon") then
							break
						end
						RunService.Heartbeat:Wait()
						v143("snowflakes", {ignoremask = false, ignoremats = true, ignoreavoidmobs = true})
					end
					if not prevAutoFarm then u65 = prevU65 end
				end
				local maxDist = math.clamp(tonumber(t12.snowflakes.maxDist) or 220, 40, 400)
				local skip = {}
				local startTime = os.clock()
				local curField = v67(HumanoidRootPart.Position) or _findFieldXZ(HumanoidRootPart.Position, 18)
				local didCollectAny = false
				local pendingTarget = _findBestSnowflake(HumanoidRootPart.Position, maxDist, os.clock(), nil)
				local target = pendingTarget
				while not ctx.cancelled and t12.snowflakes and t12.snowflakes.enabled and (os.clock() - startTime < 90) do
					local higherNow = _sfShouldYield()
					if higherNow then
						if higherNow == "priorityloot" and _G.AtlasPriorityLoot and _G.AtlasPriorityLoot.run and not (_G.AtlasPriorityLoot.busy and _G.AtlasPriorityLoot.busy()) and not _G._AtlasSuperLootLock then
							pcall(_G.AtlasPriorityLoot.run, ctx)
						end
						-- Always yield & exit cleanly so scheduler handles higher tasks with zero spin
						task.wait(0.15)
						break
					end
					if _sfNeedsBalloonRefresh() then
						break
					end
					if Humanoid.Health == 0 then
						ctx.cancelled = nil
						RunService.Heartbeat:Wait()
						continue
					end
					local nowTs = os.clock()
					if pendingTarget then
						target = pendingTarget
						pendingTarget = nil
					else
						target = _findBestSnowflake(HumanoidRootPart.Position, maxDist, nowTs, skip)
					end
					if not target then
						-- Check for rare/higher-priority tokens even while waiting for snowflakes
						if _G._AtlasScanRareLoot and HumanoidRootPart then
							local okR, foundR = pcall(_G._AtlasScanRareLoot, HumanoidRootPart.Position, math.max(140, maxDist))
							if okR and foundR and foundR > 0 then
								break
							end
						end
						-- Return toward 5 Bee Gate only when neighboring fields are enabled
						local allowGateRet = (t12.snowflakes and t12.snowflakes.neighborFields == true)
						if allowGateRet and not ctx.cancelled and not _sfShouldYield() and (t12.snowflakes and t12.snowflakes.returnToFiveGate ~= false) then
							local gatePos = _getFiveBeeGatePos()
							if (HumanoidRootPart.Position - gatePos).Magnitude > 18 then
								local gateCtx = { cancelled = false }
								local gateWatching = true
								local interruptedSf = nil
								task.spawn(function()
									while gateWatching do
										task.wait(0.08)
										if not gateWatching then break end
										if ctx.cancelled or not (t12.snowflakes and t12.snowflakes.enabled) or _sfShouldYield() then
											gateCtx.cancelled = true
											break
										end
										if HumanoidRootPart and Humanoid and Humanoid.Health > 0 then
											local curP = HumanoidRootPart.Position
											if _G._AtlasScanRareLoot then
												local okR, foundR = pcall(_G._AtlasScanRareLoot, curP, math.max(140, maxDist))
												if okR and foundR and foundR > 0 then
													gateCtx.cancelled = true
													break
												end
											end
											local okS, foundS = pcall(_findBestSnowflake, curP, maxDist, os.clock(), nil)
											if okS and foundS then
												interruptedSf = foundS
												gateCtx.cancelled = true
												if _G._AtlasInstantCloseGlider and Character and Character:FindFirstChild("Glider") then
													local sdX, sdZ = foundS.Pos.X - curP.X, foundS.Pos.Z - curP.Z
													local sdDist = math.sqrt(sdX * sdX + sdZ * sdZ)
													if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(sdDist, nil) then
														_G._AtlasInstantCloseGlider(0.9)
													end
												end
												break
											end
										end
									end
								end)
								t6.status(nil, "Snowflakes:", "Returning to 5 Bee Gate")
								v133(gateCtx, gatePos, "5 Bee Gate")
								gateWatching = false
								if interruptedSf and not ctx.cancelled and not _sfShouldYield() then
									pendingTarget = interruptedSf
									continue
								end
							end
						end
						-- Stay inside Snowflake Farm while enabled instead of falling back to main field farming
						if t12.snowflakes and t12.snowflakes.enabled and not ctx.cancelled and not _sfShouldYield() then
							t6.status(nil, "Snowflakes:", "Waiting for snowflakes...")
							task.wait(0.15)
							continue
						end
						break
					end
					local chaseKey = target.Part or target.Key
					local hrpStart = HumanoidRootPart.Position
					local hStartDist = Vector3.new(target.Pos.X - hrpStart.X, 0, target.Pos.Z - hrpStart.Z).Magnitude
					if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(hStartDist, nil) and _G._AtlasInstantCloseGlider and Character and Character:FindFirstChild("Glider") then
						_G._AtlasInstantCloseGlider(0.9)
					end
					local directClear = (hStartDist <= 65) and _isPathDirectlyClear(hrpStart, target.Pos)
					local needNav = (not directClear) or (target.Field and target.Field ~= curField and hStartDist > 36) or hStartDist > 36 or math.abs(hrpStart.Y - target.Pos.Y) > 7.5
					if target.Field then
						curField = target.Field
						v123(curField)
					end
					t6.status(nil, "Snowflakes:", target.IsGrounded and "Collecting in" or "Predicting in", target.Field or "Field")
					if needNav then
						local navCtx = { cancelled = false }
						local navWatching = true
						local navPreempt = nil
						task.spawn(function()
							while navWatching do
								task.wait(0.08)
								if not navWatching then break end
								if ctx.cancelled or not (t12.snowflakes and t12.snowflakes.enabled) then
									navCtx.cancelled = true
									break
								end
								local hrpW = HumanoidRootPart
								if hrpW and _G._AtlasScanRareLoot then
									local okR, foundR = pcall(_G._AtlasScanRareLoot, hrpW.Position, math.max(140, maxDist))
									if okR and foundR and foundR > 0 then
										navPreempt = "rare"
										navCtx.cancelled = true
										break
									end
								end
								local hy = _sfShouldYield()
								if hy then
									navPreempt = hy
									navCtx.cancelled = true
									break
								end
							end
						end)
						local navOk = v133(navCtx, target.Pos, target.Field or "Snowflake")
						navWatching = false
						if navPreempt then
							if navPreempt == "rare" then
								task.wait(0.08)
								break
							end
							task.wait(0.12)
							break
						end
						if not navOk then
							_blacklistSnowflake(target.Part, target.Pos, os.clock())
							if chaseKey then skip[chaseKey] = true end
							if target.Key and t18.snowflake then t18.snowflake[target.Key] = nil end
							RunService.Heartbeat:Wait()
							continue
						end
						-- Post-navigation override: immediately re-pick the nearest reachable snowflake from our new position
						local postNow = os.clock()
						local postPos = HumanoidRootPart.Position
						local postBest = _findBestSnowflake(postPos, maxDist, postNow, skip)
						if postBest and (postBest.Part or postBest.Key) ~= chaseKey then
							target = postBest
							chaseKey = target.Part or target.Key
							if target.Field then
								curField = target.Field
								v123(curField)
							end
						end
					end
					local chaseStart = os.clock()
					local lastReeval = chaseStart
					local lastMoveToAt = 0
					local reachedClose = false
					local failedToPick = false
					local switchedTarget = false
					local isSimpleToken = (target.Part ~= nil and target.IsGrounded == true)
					local simpleBestDist = math.huge
					local simpleProgAt = chaseStart
					local simpleNavTried = (needNav == true)
					local fallNavTried = (needNav == true)
					local maxWait = isSimpleToken and 2.5 or math.clamp((target.LandAt - chaseStart) + 3.0, 2.0, 10.0)
					while not ctx.cancelled and t12.snowflakes and t12.snowflakes.enabled and (os.clock() - chaseStart) < maxWait do
						if not RunService.Heartbeat:Wait() then
							if not prevAutoFarm then u65 = prevU65 end
							return true
						end
						if Humanoid.Health == 0 then
							ctx.cancelled = nil
							break
						end
						local tNow = os.clock()
						local hrpPos = HumanoidRootPart.Position
						if isSimpleToken then
							if (tNow - lastReeval) >= 0.08 then
								lastReeval = tNow
								if _G._AtlasScanRareLoot then
									local okR, foundR = pcall(_G._AtlasScanRareLoot, hrpPos, math.max(140, maxDist))
									if okR and foundR and foundR > 0 then
										switchedTarget = true
										break
									end
								end
								local hyS = _sfShouldYield()
								if hyS then
									switchedTarget = false
									break
								end
							end
							-- Lightweight pass-through: walk straight through existing token with no spin or re-scoring; bail immediately if collected or clipped under map
							if not target.Part.Parent or target.Part.Transparency >= 0.50 or (target.Part.LocalTransparencyModifier and target.Part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[target.Part]) then
								didCollectAny = true
								if chaseKey then skip[chaseKey] = true end
								if target.Key and t18.snowflake then t18.snowflake[target.Key] = nil end
								pendingTarget = _findBestSnowflake(hrpPos, maxDist, tNow, skip)
								switchedTarget = (pendingTarget ~= nil)
								break
							end
							local tp = target.Part.Position
							if _G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(tp) then
								_blacklistSnowflake(target.Part, tp, tNow)
								failedToPick = true
								break
							end
							local sdx, sdz = tp.X - hrpPos.X, tp.Z - hrpPos.Z
							local sDistSq = sdx * sdx + sdz * sdz
							local sDistG = math.sqrt(sDistSq)
							if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(sDistG, nil) and _G._AtlasInstantCloseGlider and Character and Character:FindFirstChild("Glider") then
								_G._AtlasInstantCloseGlider(0.9)
							end
							if sDistSq <= 10.24 and math.abs(tp.Y - hrpPos.Y) <= 6.0 then
								reachedClose = true
								didCollectAny = true
								if chaseKey then skip[chaseKey] = true end
								if target.Key and t18.snowflake then t18.snowflake[target.Key] = nil end
								pendingTarget = _findBestSnowflake(hrpPos, maxDist, tNow, skip)
								switchedTarget = (pendingTarget ~= nil)
								break
							end
							local sDist = math.sqrt(sDistSq)
							if sDist <= simpleBestDist - 0.5 then
								simpleBestDist = sDist
								simpleProgAt = tNow
							elseif (tNow - simpleProgAt) >= 0.45 then
								if not simpleNavTried then
									simpleNavTried = true
									local navRetryOk = v133(ctx, tp, target.Field or "Snowflake")
									if navRetryOk then
										simpleBestDist = math.huge
										simpleProgAt = os.clock()
										continue
									end
								end
								failedToPick = true
								break
							end
							Humanoid:MoveTo(tp)
							continue
						end
						if _sfShouldYield() then
							switchedTarget = true
							break
						end
						-- Falling snowflake live re-selection
						if (tNow - lastReeval) >= 0.08 then
							lastReeval = tNow
							if _G._AtlasScanRareLoot then
								local okR, foundR = pcall(_G._AtlasScanRareLoot, hrpPos, math.max(120, maxDist))
								if okR and foundR and foundR > 0 then
									switchedTarget = true
									break
								end
							end
							if _sfShouldYield() then
								switchedTarget = true
								break
							end
							local liveCurFld = v67(hrpPos) or _findFieldXZ(hrpPos, 18)
							local curFxInfo = (target.FromFX and target.Key and t18.snowflake) and t18.snowflake[target.Key] or nil
							local curSc, curHd, curTt, curMargin, curFt = _scoreSnowflakeCandidate(hrpPos, liveCurFld, maxDist, tNow, target.Part, target.Pos, target.Field, target.LandAt, target.IsGrounded, curFxInfo)
							if curSc then
								target.Score = curSc
								target.Dist = curHd
								target.TravelTime = curTt
								target.FinishTime = curFt
								target.Margin = curMargin
							end
							local curUnreachable = (not curSc) or (curMargin < 0)
							local better = _findBestSnowflake(hrpPos, maxDist, tNow, skip)
							if curUnreachable then
								if chaseKey then skip[chaseKey] = true end
								if target.Key and t18.snowflake then t18.snowflake[target.Key] = nil end
								if better and (better.Part or better.Key) ~= chaseKey then
									pendingTarget = better
									switchedTarget = true
								end
								break
							end
							if better then
								local betterKey = better.Part or better.Key
								if betterKey and betterKey ~= chaseKey then
									local sinceStart = tNow - chaseStart
									local canSwap = (sinceStart >= 0.22) or (better.Dist <= 14)
									if canSwap then
										local closerReachable = (better.Dist + 4.5) < curHd
										local fasterPickup = (better.FinishTime or math.huge) + 0.25 < (curFt or math.huge)
										local betterScore = (better.Score + 0.20) < curSc
										if closerReachable or fasterPickup or betterScore then
											pendingTarget = better
											switchedTarget = true
											break
										end
									end
								end
							end
						end
						local destPos = target.Pos
						local stillValid = true
						local grounded = target.IsGrounded
						local landAt = target.LandAt
						if target.Part then
							if not target.Part.Parent or target.Part.Transparency >= 0.50 or (target.Part.LocalTransparencyModifier and target.Part.LocalTransparencyModifier >= 0.50) or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[target.Part]) or (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(target.Part.Position)) then
								stillValid = false
							else
								local lp, lf, la, ig = _updateSnowflakePrediction(target.Part, tNow)
								destPos, landAt, grounded = lp, la, ig
								if lf then target.Field = lf end
								target.Pos = lp
								target.LandAt = la
								target.IsGrounded = ig
								if ig then isSimpleToken = true end
							end
						elseif target.Key and t18.snowflake then
							if not t18.snowflake[target.Key] then
								stillValid = false
							end
						end
						if not stillValid then
							didCollectAny = true
							if chaseKey then skip[chaseKey] = true end
							if target.Key and t18.snowflake then t18.snowflake[target.Key] = nil end
							-- Same-frame seamless handover to next best snowflake (zero stop-and-wait)
							pendingTarget = _findBestSnowflake(hrpPos, maxDist, tNow, skip)
							switchedTarget = (pendingTarget ~= nil)
							break
						end
						local hDist = Vector3.new(destPos.X - hrpPos.X, 0, destPos.Z - hrpPos.Z).Magnitude
						if _G._AtlasShouldCancelGlider and _G._AtlasShouldCancelGlider(hDist, nil) and _G._AtlasInstantCloseGlider and Character and Character:FindFirstChild("Glider") then
							_G._AtlasInstantCloseGlider(0.9)
						end
						if hDist > 3.2 then
							if hDist <= 42 and _isPathDirectlyClear(hrpPos, destPos) then
								if (tNow - lastMoveToAt) >= 0.05 then
									lastMoveToAt = tNow
									Humanoid:MoveTo(destPos)
								end
							else
								local uAborted = u134(nil, ctx, destPos, 2.5)
								if uAborted then
									if not fallNavTried then
										fallNavTried = true
										if not v133(ctx, destPos, target.Field or "Snowflake") then
											failedToPick = true
											break
										end
									else
										failedToPick = true
										break
									end
								end
							end
						else
							reachedClose = true
							if grounded then
								didCollectAny = true
								if chaseKey then skip[chaseKey] = true end
								if target.Key and t18.snowflake then t18.snowflake[target.Key] = nil end
								pendingTarget = _findBestSnowflake(hrpPos, maxDist, tNow, skip)
								switchedTarget = (pendingTarget ~= nil)
								break
							else
								local waitLeft = landAt - tNow
								if waitLeft >= 1.35 then
									local sideSkip = chaseKey and { [chaseKey] = true } or nil
									local side = _findBestSnowflake(hrpPos, 38, tNow, sideSkip)
									if side and (side.Part or side.Key) ~= chaseKey and (side.TravelTime or 99) + 0.55 <= waitLeft then
										pendingTarget = side
										switchedTarget = true
										break
									end
								end
								if tNow > landAt + 2.0 then
									failedToPick = true
									break
								end
							end
						end
					end
					if switchedTarget then
						continue
					end
					if failedToPick or (not reachedClose and target.Part and target.Part.Parent and target.Part.Transparency < 0.50 and not (target.Part.LocalTransparencyModifier and target.Part.LocalTransparencyModifier >= 0.50) and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[target.Part])) then
						local rec = target.Part and t18.snowflakeFirstSeen and t18.snowflakeFirstSeen[target.Part]
						if rec then
							rec.tries = (rec.tries or 0) + 1
						end
						if failedToPick or not rec or rec.tries >= 2 then
							_blacklistSnowflake(target.Part, target.Pos, os.clock())
						end
					end
					if chaseKey then
						skip[chaseKey] = true
						if target.Key and t18.snowflake then
							t18.snowflake[target.Key] = nil
						end
					end
				end
				if not prevAutoFarm then
					u65 = prevU65
				end
				if not (t12.snowflakes and t12.snowflakes.enabled) then
					t1.tasks.snowflakes = nil
				else
					t1.tasks.snowflakes = true
				end
				return true
			end, nil, "snowflakes")
			-- Keep Snowflakes below Planters (never interrupts planter loot/harvest), Rare, and Meteor Shower, above normal farming
			task.defer(function()
				if not (t1 and t1.priority and t1.queue) then return end
				local floorRef = math.max(t1.priority.fireflies or t1.priority.meteorshower or 16, t1.priority.planters or 0)
				local ceilRef = math.min(
					t1.priority.sprouts or 999,
					t1.priority.toys or 999,
					t1.priority.setfield or 999,
					t1.priority.movetofield or 999
				)
				local targetPrio = (floorRef + 0.25 < ceilRef) and (floorRef + 0.25) or math.max(floorRef + 0.05, ceilRef - 0.1)
				t1.priority.snowflakes = targetPrio
				for _, entry in ipairs(t1.queue) do
					if entry.name == "snowflakes" then
						entry.priority = t1.priority.snowflakes
					end
				end
				table.sort(t1.queue, function(a, b) return a.priority < b.priority end)
				if t12.snowflakes and t12.snowflakes.enabled then
					t1.tasks.snowflakes = true
				end
			end)
			end)
			if not _sfOk then
				warn("Atlas Snowflakes init warning: " .. tostring(_sfErr))
			end
		end
		local t141 = {
			["Sage green"] = 1,
			["Light grey metallic"] = 2,
			["Medium blue"] = 3,
			Alder = 4
		}
		local u2062
		local t142 = {
			"Basic",
			"Rare",
			"Moon",
			"Gummy",
			"Epic+"
		}
		local function v2064()
			local n51 = 0
			for _ in t18.sprout do
				n51 += 1
			end
			return n51
		end
		local function v2067(p331)
			local v2068
			local v2069
			local v2070
			local v2071
			for k, v in t18.sprout do
				if p331.cancelled then
					return true
				end
				v2068 = true
				local Field = v.Field
				local Rarity = v.Rarity
				if Field and (Field == t12.autofarm.field1 or not t12.sprouts.fieldsbl or not t12.sprouts.fieldsbl[Field]) and (Field ~= "Stump Field" or not v137("StumpSnail")) and (Field ~= "Coconut Field" or not v137("CoconutCrab")) and (Field ~= "Mountain Top Field" or not t18.mondo) and (Field == t12.autofarm.field1 or not t12.sprouts.raritybl or Rarity == 1 and not t12.sprouts.raritybl.Basic or Rarity == 2 and not t12.sprouts.raritybl.Rare or Rarity == 3 and not t12.sprouts.raritybl.Moon or Rarity == 4 and not t12.sprouts.raritybl.Gummy or Rarity == 5 and not t12.sprouts.raritybl["Epic+"]) then
					local v2076 = k.Position.X - HumanoidRootPart.Position.X
					local v2077 = k.Position.Z - HumanoidRootPart.Position.Z
					local v2078 = v2076 * v2076 + v2077 * v2077
					if not v2069 or v2071.Rarity < Rarity or v2078 < v2070 then
						v2069 = k
						v2070 = v2078
						v2071 = v
					end
				end
			end
			return v2068, v2069, v2071
		end
		do
			t3.sprouts = function()
				local farmOn = t12.sprouts.enabled or t12.sprouts.plant
				local alertOn = (t12.misc and t12.misc.spawnAlerts ~= false and t12.misc.alertSprout ~= false)
				local enabled = farmOn or alertOn
				if not enabled or t10:Get("sprouts") then
					if not enabled then
						t10:Cancel("sprouts")
						t10:Cancel("sprouts2")
						t18.sprout = setmetatable({}, {__mode = "k"})
					end
				else
					local Sprouts = workspace:FindFirstChild("Sprouts")
					if not Sprouts then
						return
					end
					t10:Add("sprouts", Sprouts.ChildAdded:Connect(function(child)
						if child.Name == "Sprout" then
							local v2081 = t141[child.BrickColor.Name] or 5
							local sField = v67(child.Position)
							if _G._AtlasSpawnAlert then
								local rName = t142[v2081] or "Sprout"
								_G._AtlasSpawnAlert("Sprout", rName .. " Sprout in " .. tostring(sField or "Unknown Field"), child, "alertSprout")
							end
							if not (t12.sprouts.enabled or t12.sprouts.plant) then
								return
							end
							t1.tasks.sprouts = true
							t18.sprout[child] = {
								Rarity = v2081,
								Field = sField
							}
							if not u2062 and t1.task1 and ((t1.task1.name ~= "sprouts" or not t18.sproutold) and t1.priority and t1.priority.sprouts and t1.task1.priority and t1.priority.sprouts < t1.task1.priority or t1.task1.name == "sprouts" and t18.sproutold and t18.sproutold[2] and (tonumber(t18.sproutold[2].Rarity) or 0) < (tonumber(v2081) or 0)) then
								t1.context.cancelled = true
							end
						end
					end))
					t10:Add("sprouts2", Sprouts.ChildRemoved:Connect(function(T)
						if T.Name == "Sprout" then
							t18.sprout[T] = nil
							if _G._AtlasRemoveAlertByInst then
								pcall(_G._AtlasRemoveAlertByInst, T)
							end
						end
					end))
					t9:Add("sprouts", function()
						for _, child in ipairs(Sprouts:GetChildren()) do
							if child.Name == "Sprout" then
								t18.sprout[child] = {
									Rarity = t141[child.BrickColor.Name] or 5,
									Field = v67(child.Position)
								}
								t1:Cancel("sprouts", true, t1.task1, "cancelled", true)
							end
						end
					end)
				end
				t18.sproutold = nil
				if t12.sprouts.plant then
					t1.tasks.sprouts = true
				end
				t1:Cancel("sprouts", t1.tasks.sprouts, t1.task1, "cancelled")
				if not enabled then
					if t1.task1 and t1.task1.name == "sprouts" then
						t1.context.cancelled = true
					end
				end
			end
		end
		local function v2084(p332, p333, p334, p335)
			if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p332) then
				return true
			end
			v123(p334.Field)
			while not p332.cancelled and p333.Parent do
				if RunService.Heartbeat:Wait() then
					v143("sprouts")
					continue
				end
				break
			end
			if p332.cancelled then
				return true
			end
			u2062 = true
			t1.task1.priority = 0
			local now2, now3, v2087 = os.clock()
			local t143 = {
				loot = true
			}
			while true do
				if not (os.clock()- now2 < 20) then
					u2062 = nil
					return true
				end
				if not RunService.Heartbeat:Wait() then
					u2062 = nil
					return true
				end
				if Humanoid.Health == 0 then
					p332.cancelled = nil
					continue
				end
				if p332.cancelled then
					return true
				end
				if not p335 or t12.sprouts.collect then
					if v143("sprouts", t143) then
						now3 = os.clock()
					end
					if now3 and os.clock()- now3 > 1 then
						u2062 = nil
						return true
					end
				end
				if v2087 then
					for k, v in t18.sprout do
						if v.Field ~= p334.Field then
							continue
						end
						u2062 = nil
						t18.sproutold = {
							k,
							v
						}
						t6.status(nil, "Farming", t142[v.Rarity], "Sprout in", v.Field)
						return v2084(p332, k, v, true)
					end
				end
				if t12.sprouts.plant and t12.autofarm.field1 == p334.Field and t12.sprouts.amount and t12.sprouts.left > 0 and (p334.Field ~= "Stump Field" or not v137("StumpSnail")) and (p334.Field ~= "Coconut Field" or not v137("CoconutCrab")) and (p334.Field ~= "Mountain Top Field" or not t18.mondo) and (not t12.sprouts.plantday and not t12.sprouts.plantnight or t12.sprouts.plantnight and (Lighting.ClockTime >= 19 or Lighting.ClockTime <= 5) or t12.sprouts.plantday and Lighting.ClockTime < 19 and Lighting.ClockTime > 5) then
					local v2091
					for _, v in t18.sprout do
						if v.Field == p334.Field then
							v2091 = true
							break
						end
					end
					if not v2091 then
						local v2094 = u60(ClientStatCache.Get)
						local magicBean = v2094.PlayerActiveTimes["Magic Bean"]
						if v2094.Eggs.MagicBean and v2094.Eggs.MagicBean > 0 and (not magicBean or os.time()- magicBean > 5) then
							local sprouts = t12.sprouts
							sprouts.amount -= 1
							local sprouts2 = t12.sprouts
							sprouts2.left -= 1
							if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
							t8.farming.sproutsleft.Text = "Amount Left: " .. t12.sprouts.left
							Events.PlayerActivesCommand:FireServer({
								Name = "Magic Bean"
							})
							v2094.PlayerActiveTimes["Magic Bean"] = os.time()
							local stats = u35.stats
							stats["Total Sprouts"] += 1
							t6.log("Planting sprout in", p334.Field)
							now2 = os.clock()
							now3 = nil
							v2087 = true
						end
					end
				end
			end
		end
		local function v2099(p336)
			local n52 = 0
			for _ in t18.sprout do
				n52 += 1
			end
			local v2102 = v67(HumanoidRootPart.Position) == t12.autofarm.field1
			local v2103 = u60(ClientStatCache.Get)
			if v2103.Eggs.MagicBean and v2103.Eggs.MagicBean > 0 then
				t6.status(nil, "Planting sprout in", t12.autofarm.field1)
				v123(t12.autofarm.field1)
				if not v2102 then
					if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p336) then
						return true
					end
					if not v132(p336, Position, t12.autofarm.field1) or v67(HumanoidRootPart.Position) ~= t12.autofarm.field1 then
						return true
					end
				end
				local magicBean = v2103.PlayerActiveTimes["Magic Bean"]
				if magicBean and os.time()- magicBean < 5 then
					local now2 = os.clock()
					while not p336.cancelled and os.clock()- now2 < 5 do
						if not RunService.Heartbeat:Wait() then
							break
						end
					end
					if p336.cancelled then
						return true
					end
					if n52 < v2064() then
						return true
					end
				end
				local sprouts = t12.sprouts
				sprouts.amount -= 1
				local sprouts2 = t12.sprouts
				sprouts2.left -= 1
				if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				t8.farming.sproutsleft.Text = "Amount Left: " .. t12.sprouts.left
				Events.PlayerActivesCommand:FireServer({
					Name = "Magic Bean"
				})
				v2103.PlayerActiveTimes["Magic Bean"] = os.time()
				local now2 = os.clock()
				while not p336.cancelled and v2064() <= n52 and os.clock()- now2 < 2 do
					RunService.Heartbeat:Wait()
				end
				if p336.cancelled or n52 < v2064() then
					return true
				end
			end
		end
		t1:Add("sprouts", function(p337)
			local sproutold = t18.sproutold
			if sproutold and not sproutold[1].Parent then
				t18.sproutold = nil
			elseif sproutold then
				return v2084(p337, sproutold[1], sproutold[2])
			end
			local v2110, v2111, v2112 = v2067(p337)
			if p337.cancelled then
				return true
			end
			if v2112 then
				t18.sproutold = {
					v2111,
					v2112
				}
				local stats = u35.stats
				stats["Total Sprouts"] += 1
				t6.status(nil, "Farming", t142[v2112.Rarity], "Sprout in", v2112.Field)
				return v2084(p337, v2111, v2112)
			end
			if not t12.sprouts.plant or not t12.sprouts.amount or not (t12.sprouts.left > 0) or t12.autofarm.field1 == "Stump Field" and v137("StumpSnail") or t12.autofarm.field1 == "Coconut Field" and v137("CoconutCrab") or t12.autofarm.field1 == "Mountain Top Field" and t18.mondo then
				if not v2110 then
					t1.tasks.sprouts = nil
				end
				return
			end
			if not t12.sprouts.plantday and not t12.sprouts.plantnight or t12.sprouts.plantnight and (Lighting.ClockTime >= 19 or Lighting.ClockTime <= 5) or t12.sprouts.plantday and Lighting.ClockTime < 19 and Lighting.ClockTime > 5 then
				return v2099(p337)
			end
			if not v2110 then
				t1.tasks.sprouts = nil
			end
		end, nil, "sprouts")
	end
	local t144 = {
		Common = 1,
		Rare = 2,
		Epic = 3,
		Legendary = 4,
		Mythic = 5
	}
	local u2115
	local t145 = {}
	local u2117, u2118
	do
		for k, v in t144 do
			t145[v] = k
		end
		local function v2121(p338)
			local puffshroom = t18.puffshroom
			local v2123
			local v2124
			local v2125
			local v2126
			local v2127
			local puffshrooms = t12.puffshrooms
			local _eligibleCands = {}
			for k, v in puffshroom do
				if p338.cancelled then
					return true
				end
				v2123 = true
				local n53 = 0
				local Text = v.timeleft.Text
				local _, v2134 = string.gsub(Text, ":", "")
				if v2134 > 0 or string.find(Text, "s", 1, true) then
					local v2135
					local v2136
					if v2134 == 1 then
						v2135, v2136 = string.match(Text, "(%d+):(%d+)")
					else
						v2136 = string.match(Text, "%d+")
					end
					local _v2135n = v2135 and tonumber(v2135)
					if _v2135n then
						n53 += _v2135n * 60
					end
					local _v2136n = v2136 and tonumber(v2136)
					if _v2136n then
						n53 += _v2136n
					end
				end
				if not (n53 < puffshrooms.mintime) and not (puffshrooms.max < v.level) and not (v.level < puffshrooms.min) then
					if not v.Field then
						v.Field = v67(v.Position)
						if not v.Field then
							puffshroom[k] = nil
							continue
						end
					end
					if not (not not puffshrooms.fieldsbl and puffshrooms.fieldsbl[v.Field]) then
						if not (v.Field == "Stump Field" and v137("StumpSnail") or v.Field == "Coconut Field" and v137("CoconutCrab") or v.Field == "Mountain Top Field" and not not t18.mondo) then
							local v2137 = v.Position.X - HumanoidRootPart.Position.X
							local v2138 = v.Position.Z - HumanoidRootPart.Position.Z
							local v2139 = v2137 * v2137 + v2138 * v2138
							_eligibleCands[#_eligibleCands + 1] = {
								k = k,
								v = v,
								distSq = v2139,
								dist = math.sqrt(v2139)
							}
						end
					end
				end
			end
			local _minRarReq = t144[puffshrooms.rarity] or 1
			local _totalSafeCount = #_eligibleCands
			-- If only 1 safe puffshroom exists, do NOT filter it by rarity or ignore toggles
			if _totalSafeCount > 1 and _minRarReq > 1 then
				local _w = 0
				for _i = 1, _totalSafeCount do
					local _c = _eligibleCands[_i]
					if (tonumber(_c.v.rarity) or 1) >= _minRarReq then
						_w += 1
						_eligibleCands[_w] = _c
					end
				end
				for _i = _w + 1, _totalSafeCount do
					_eligibleCands[_i] = nil
				end
			end
			local _eligibleCount = #_eligibleCands
			local _minIgnCnt = math.clamp(tonumber(puffshrooms.ignoreMinCount) or 2, 2, 8)
			local _ignoreCommonNow = (_totalSafeCount > 1) and (_eligibleCount >= _minIgnCnt) and (puffshrooms.ignoreCommonWhenMany == true)
			local _ignoreRareNow = (_totalSafeCount > 1) and (_eligibleCount >= _minIgnCnt) and (puffshrooms.ignoreRareWhenMany == true)
			local _rareSwapDist = math.clamp(tonumber(puffshrooms.rareSwapDist) or 95, 20, 200)
			local _clusterR = math.clamp(tonumber(puffshrooms.clusterRadius) or 45, 15, 120)
			local _clusterR2 = _clusterR * _clusterR
			for _, _cand in ipairs(_eligibleCands) do
				if p338.cancelled then
					return true
				end
				local k = _cand.k
				local v = _cand.v
				local v2139 = _cand.distSq
				local _dist = _cand.dist
				local _rar = tonumber(v.rarity) or 1
				if (_ignoreCommonNow and _rar == 1) or (_ignoreRareNow and _rar == 2) then
					continue
				end
				local priorityfields = t12.autoquest.enabled and t30.tasks.puffshrooms == v.Field or puffshrooms.priorityfields and puffshrooms.priorityfields[v.Field]
				local _mode = puffshrooms.priorityMode or "Epic+"
				-- Epic+ ALWAYS highest priority; Rare & Common share the same default base priority
				local _pfScore
				if _rar >= 5 then
					_pfScore = 10500
				elseif _rar == 4 then
					_pfScore = 7500
				elseif _rar == 3 then
					_pfScore = 5000
				else
					_pfScore = 1000
					-- Rare gets only a modest proximity bonus when nearby (<= rareSwapDist or same field)
					if _rar == 2 then
						if _dist <= _rareSwapDist then
							_pfScore += (1 - (_dist / _rareSwapDist)) * 120
						end
						if u65 and v.Field == u65 then
							_pfScore += 45
						end
					end
				end
				if priorityfields then _pfScore += 600 end
				-- Resolve target color (explicit preferColor, or active field u65 color in "Color" mode)
				local _prefCol = puffshrooms.preferColor or "Any"
				local _targetCol = _prefCol
				if _targetCol == "Any" and _mode == "Color" and u65 and t18 then
					if t18.redfields and table.find(t18.redfields, u65) then
						_targetCol = "Red"
					elseif t18.bluefields and table.find(t18.bluefields, u65) then
						_targetCol = "Blue"
					elseif t18.whitefields and table.find(t18.whitefields, u65) then
						_targetCol = "White"
					end
				end
				if _targetCol ~= "Any" and t18 then
					local colList = (_targetCol == "Red" and t18.redfields) or (_targetCol == "Blue" and t18.bluefields) or (_targetCol == "White" and t18.whitefields)
					if colList and table.find(colList, v.Field) then
						_pfScore += (_mode == "Color") and 900 or 320
					end
				end
				if u65 and v.Field == u65 then
					_pfScore += (_mode == "Dense") and 220 or 100
				end
				-- Dense cluster score weighted by proximity to the player (nearby dense > far dense)
				if puffshrooms.clusterPriority ~= false or _mode == "Dense" then
					local nearbyClose = 0
					local sameFieldExtra = 0
					local epicNearby = 0
					local vx, vz = v.Position.X, v.Position.Z
					local vField = v.Field
					for _, _other in ipairs(_eligibleCands) do
						local k2 = _other.k
						local v2 = _other.v
						if k2 ~= k and v2 and v2.Position then
							local _rar2 = tonumber(v2.rarity) or 1
							if (_ignoreCommonNow and _rar2 == 1) or (_ignoreRareNow and _rar2 == 2) then
								continue
							end
							local dx, dz = v2.Position.X - vx, v2.Position.Z - vz
							if (dx * dx + dz * dz) <= _clusterR2 then
								nearbyClose += 1
								if _rar2 >= 3 then
									epicNearby += 1
								end
							elseif vField and v2.Field == vField then
								sameFieldExtra += 1
								if _rar2 >= 3 then
									epicNearby += 1
								end
							end
						end
					end
					local _density = math.min(nearbyClose, 8) + math.min(sameFieldExtra, 4) * 0.35
					if _density > 0 then
						local _dn = _dist / 140
						local _clusterProx = 1 / (1 + _dn * _dn)
						local perUnit = (_mode == "Dense") and 520 or 260
						_pfScore += _density * perUnit * _clusterProx
						if _mode == "Dense" and epicNearby > 0 then
							_pfScore += math.min(epicNearby, 3) * 150 * _clusterProx
						end
					end
				end
				if puffshrooms.highlvlpriority then
					_pfScore += (tonumber(v.level) or 1) * 20
				end
				_pfScore -= math.min(_dist, 900) * ((_mode == "Dense") and 1.6 or 1.1)
				local _bestScore = v2124 and v2126 and (v2126._pfScore or -1e9) or -1e9
				if not v2124 or _pfScore > _bestScore then
					v._pfScore = _pfScore
					v2124 = k
					v2125 = v2139
					v2126 = v
					v2127 = priorityfields
				end
			end
			if v2124 then
				return v2123, v2124, v2126
			end
			local puffshroomspore = t18.puffshroomspore
			for k, v in puffshroomspore do
				if p338.cancelled then
					return true
				end
				v2123 = true
				if not v.Field then
					v.Field = v67(k)
					if not v.Field then
						puffshroomspore[k] = nil
						continue
					end
				end
				local v2144 = k.X - HumanoidRootPart.Position.X
				local v2145 = k.Z - HumanoidRootPart.Position.Z
				local v2146 = v2144 * v2144 + v2145 * v2145
				if not v2124 or v2146 < v2125 then
					v2124 = k
					v2125 = v2146
					v2126 = v
				end
			end
			return v2123, v2124, v2126, true
		end
		t3.puffshrooms = function()
			local _aqOn = t12.autoquest.enabled or t12.autoquest.prioritizeFarmQuest == true
			local farmOn = t12.puffshrooms.enabled or t12.autoquest.puffshrooms or t12.autoquest.prioritizeFarmQuest == true or (_aqOn and t12.autoquest.smartBeesmasAuto ~= false and t30 and t30.smartBqNeeded and t30.smartBqNeeded.farmPuffs)
			local alertOn = (t12.misc and t12.misc.spawnAlerts ~= false and t12.misc.alertPuffshroom ~= false)
			local enabled = farmOn or alertOn
			if enabled and not t10:Get("puffshrooms") then
				local Happenings = workspace:FindFirstChild("Happenings")
				if not Happenings then
					return
				end
				local Puffshrooms = Happenings:FindFirstChild("Puffshrooms")
				if not Puffshrooms then
					return
				end
				local function _fastChild(parent, name, timeout)
					if not parent then return nil end
					local found = parent:FindFirstChild(name)
					if found then return found end
					return parent:WaitForChild(name, timeout or 1.2)
				end
				local function _registerPuffChild(child, isSpawn)
					local PuffballTop = _fastChild(child, "Puffball Top", 1.2)
					if not PuffballTop then return end
					local Attachment = _fastChild(PuffballTop, "Attachment", 1.2)
					if not Attachment then return end
					local Gui = _fastChild(Attachment, "Gui", 1.2)
					if not Gui then return end
					local NameRow = _fastChild(Gui, "NameRow", 1.2)
					if not NameRow then return end
					local PuffballStem = _fastChild(child, "Puffball Stem", 1.2)
					if not PuffballStem then return end
					local TextLbl = _fastChild(NameRow, "TextLabel", 1.0)
					if not TextLbl then return end
					local Text = TextLbl.Text or ""
					if not string.find(Text, "Puffshroom", 1, true) then
						local _tEnd = os.clock() + 0.5
						while os.clock() < _tEnd and child.Parent do
							task.wait(0.05)
							Text = TextLbl.Text or ""
							if string.find(Text, "Puffshroom", 1, true) then break end
						end
					end
					local v2161 = t144[string.match(Text, "(%a*)%s+Puffshroom") or "Common"] or 1
					local v2162 = tonumber(string.match(Text, "Lvl (%d+)")) or 1
					local pField = v67(PuffballStem.Position)
					-- Alert immediately as soon as name + position are known (before waiting on BarRow)
					if _G._AtlasSpawnAlert then
						local pRarityName = t145[v2161] or "Common"
						_G._AtlasSpawnAlert("Puffshroom", pRarityName .. " Puffshroom (Lvl " .. tostring(v2162) .. ") in " .. tostring(pField or "Unknown Field"), child, "alertPuffshroom")
					end
					local _aqNowP = t12.autoquest.enabled or t12.autoquest.prioritizeFarmQuest == true
					local _farmPuffNow = t12.puffshrooms.enabled or t12.autoquest.puffshrooms or t12.autoquest.prioritizeFarmQuest == true or (_aqNowP and t12.autoquest.smartBeesmasAuto ~= false and t30 and t30.smartBqNeeded and t30.smartBqNeeded.farmPuffs)
					if not _farmPuffNow then return end
					local v2155
					for _, child2 in ipairs(Gui:GetChildren()) do
						if child2.Name ~= "BarRow" then continue end
						local Bar = _fastChild(child2, "Bar", 1.0)
						if not Bar then break end
						local NumberLabel = _fastChild(Bar, "NumberLabel", 1.0)
						if not NumberLabel then break end
						if Bar.FillBar.BackgroundColor3 ~= Color3.fromRGB(157, 114, 73) then continue end
						v2155 = NumberLabel
						break
					end
					if not v2155 or not t18 then return end
					local t146 = {
						Position = PuffballStem.Position,
						Field = pField,
						timeleft = v2155,
						rarity = v2161,
						level = v2162
					}
					t18.puffshroom[child] = t146
					t1.tasks.puffshrooms = true
					if not isSpawn then
						t1:Cancel("puffshrooms", true, t1.task1, "cancelled", true)
						return
					end
					if not u2115 and t1.task1 then
						if t1.task1.name == "puffshrooms" and t18.puffold or not (t1.priority and t1.priority.puffshrooms and t1.task1.priority and t1.priority.puffshrooms < t1.task1.priority) then
							local curRar = tonumber(t18.puffold and t18.puffold[2] and t18.puffold[2].rarity) or 0
							local newRar = tonumber(v2161) or 0
							local pfCfg = t12.puffshrooms
							local _minRarReq = t144[pfCfg and pfCfg.rarity] or 1
							local _rareSwapD = math.clamp(tonumber(pfCfg and pfCfg.rareSwapDist) or 95, 20, 200)
							local isNearbyRare = (newRar == 2 and curRar < 2 and HumanoidRootPart and (PuffballStem.Position - HumanoidRootPart.Position).Magnitude <= _rareSwapD)
							local curIgnoredNow = (newRar >= _minRarReq and newRar > curRar) and ((curRar == 1 and pfCfg.ignoreCommonWhenMany == true) or (curRar == 2 and pfCfg.ignoreRareWhenMany == true))
							local shouldSwap = (newRar >= 3 and curRar < newRar) or isNearbyRare or curIgnoredNow
							if t1.task1.name == "puffshrooms" and t18.puffold and t18.puffold[2] and shouldSwap then
								local n54 = 0
								local Text2 = v2155.Text
								local _, v2167 = string.gsub(Text2, ":", "")
								if v2167 > 0 or string.find(Text2, "s", 1, true) then
									local v2168, v2169
									if v2167 == 1 then
										v2168, v2169 = string.match(Text2, "(%d+):(%d+)")
									else
										v2169 = string.match(Text2, "%d+")
									end
									local _v2168n = v2168 and tonumber(v2168)
									if _v2168n then n54 += _v2168n * 60 end
									local _v2169n = v2169 and tonumber(v2169)
									if _v2169n then n54 += _v2169n end
								end
								if n54 < pfCfg.mintime or pfCfg.max < v2162 or v2162 < pfCfg.min then
									return
								end
								if not t146.Field then
									t146.Field = v67(PuffballStem.Position)
									if not t146.Field then
										t18.puffshroom[child] = nil
										return
									end
								end
								t1.context.cancelled = true
							end
						else
							t1.context.cancelled = true
						end
					end
				end
				t10:Add("puffshrooms", Puffshrooms.ChildAdded:Connect(function(child)
					_registerPuffChild(child, true)
				end))
				t10:Add("puffshrooms2", Puffshrooms.ChildRemoved:Connect(function(c)
					t18.puffshroom[c] = nil
					if _G._AtlasRemoveAlertByInst then
						pcall(_G._AtlasRemoveAlertByInst, c)
					end
				end))
				_G._AtlasRescanPuffAlerts = function()
					if not (Puffshrooms and Puffshrooms.Parent) then return end
					for _, child in ipairs(Puffshrooms:GetChildren()) do
						task.spawn(_registerPuffChild, child, false)
					end
				end
				t9:Add("puffshrooms", function()
					for _, child in ipairs(Puffshrooms:GetChildren()) do
						task.spawn(_registerPuffChild, child, false)
					end
				end)
			elseif not enabled then
				_G._AtlasRescanPuffAlerts = nil
				t10:Cancel("puffshrooms")
				t10:Cancel("puffshrooms2")
				t18.puffshroom = setmetatable({}, {__mode = "k"})
			end
			t18.puffold = nil
			t1:Cancel("puffshrooms", farmOn, t1.task1, "cancelled", true)
		end
		local function _identifyPuffDrop(part)
			if not (part and part.Parent and part:IsA("BasePart")) then return nil, false end
			local stkAttr = part:GetAttribute("Sticker")
			if stkAttr ~= nil then
				local sn = tostring(stkAttr):lower():gsub("[^%w]", "")
				local sMap = _G._AtlasPuffStickerNames
				if sMap and sMap[sn] then return sMap[sn], true end
				return "Puffshroom Stickers", true
			end
			if part:GetAttribute("Beequip") ~= nil then
				return "Beequips", false
			end
			local dec = part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal") or part:FindFirstChildOfClass("Decal")
			local tex = dec and tostring(dec.Texture or "") or ""
			local aid = string.match(tex, "%d+")
			if not aid then return nil, false end
			local pStkIds = _G._AtlasPuffStickerIdMap
			if pStkIds and pStkIds[aid] then
				return pStkIds[aid], true
			end
			local pMap = _G._AtlasPuffLootIconMap
			if pMap and pMap[aid] then
				return pMap[aid], false
			end
			local gMap = _G.AtlasItemNameByIconId
			if gMap and gMap[aid] then
				local gn = gMap[aid]
				if gn == "Honey token" then return "Honey", false end
				return gn, false
			end
			return nil, false
		end
		local function _distPtToSegXZ(p, a, b)
			if not b then
				local dx, dz = p.X - a.X, p.Z - a.Z
				return math.sqrt(dx * dx + dz * dz)
			end
			local abx, abz = b.X - a.X, b.Z - a.Z
			local ab2 = abx * abx + abz * abz
			if ab2 < 1e-3 then
				local dx, dz = p.X - a.X, p.Z - a.Z
				return math.sqrt(dx * dx + dz * dz)
			end
			local t = math.clamp(((p.X - a.X) * abx + (p.Z - a.Z) * abz) / ab2, 0, 1)
			local cx, cz = a.X + abx * t, a.Z + abz * t
			local dx, dz = p.X - cx, p.Z - cz
			return math.sqrt(dx * dx + dz * dz)
		end
		local function _sweepPuffLoot(ctx, popPos, nextPos)
			local lootCfg = t12.puffshrooms and t12.puffshrooms.lootTable
			if type(lootCfg) ~= "table" then return 0 end
			local colF = workspace:FindFirstChild("Collectibles")
			if not (colF and HumanoidRootPart and Humanoid) then return 0 end
			local collectedCnt = 0
			local tried = {}
			local tEnd = os.clock() + 4.5
			while not ctx.cancelled and os.clock() < tEnd and HumanoidRootPart and Humanoid.Health > 0 do
				local hrpPos = HumanoidRootPart.Position
				local bestPart, bestPos, bestScore = nil, nil, math.huge
				local origin = popPos or hrpPos
				for _, part in ipairs(colF:GetChildren()) do
					if not tried[part] and part:IsA("BasePart") and part.Transparency < 0.55 and (not part.LocalTransparencyModifier or part.LocalTransparencyModifier < 0.55) and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[part]) and not (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(part)) then
						local p = part.Position
						local dOrigin = (p.X - origin.X)^2 + (p.Z - origin.Z)^2
						if dOrigin <= (75 * 75) and not (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(p)) then
							local itemName, isStk = _identifyPuffDrop(part)
							if itemName then
								local rule = lootCfg[itemName]
								local stkRule = isStk and lootCfg["Puffshroom Stickers"] or nil
								local wantReq = (type(rule) == "table" and rule.req == true) or (type(stkRule) == "table" and stkRule.req == true)
								local wantNear = (type(rule) == "table" and rule.near == true) or (type(stkRule) == "table" and stkRule.near == true)
								local pick = false
								local dPlayer = math.sqrt((p.X - hrpPos.X)^2 + (p.Z - hrpPos.Z)^2)
								if wantReq then
									pick = true
								elseif wantNear then
									local dSeg = _distPtToSegXZ(p, hrpPos, nextPos)
									if dPlayer <= 15 or dSeg <= 15 then
										pick = true
									end
								end
								if pick then
									local score = dPlayer + (wantReq and 0 or 500)
									if score < bestScore then
										bestScore = score
										bestPart = part
										bestPos = p
									end
								end
							end
						end
					end
				end
				if not bestPart then break end
				tried[bestPart] = true
				local wEnd = os.clock() + 1.8
				local lastMoveToAt = 0
				while not ctx.cancelled and os.clock() < wEnd and bestPart.Parent and bestPart.Transparency < 0.55 and not (_G._AtlasCollectedParts and _G._AtlasCollectedParts[bestPart]) and HumanoidRootPart and Humanoid.Health > 0 do
					local cp = HumanoidRootPart.Position
					local dx, dz = bestPos.X - cp.X, bestPos.Z - cp.Z
					if (dx * dx + dz * dz) <= 18 then
						break
					end
					local nowM = os.clock()
					if (nowM - lastMoveToAt) >= 0.25 then
						lastMoveToAt = nowM
						pcall(Humanoid.MoveTo, Humanoid, bestPos)
					end
					RunService.Heartbeat:Wait()
				end
				collectedCnt += 1
				RunService.Heartbeat:Wait()
			end
			return collectedCnt
		end
		local function _puffNeedsBalloonConvert()
			if not (t12.puffshrooms and t12.puffshrooms.refreshBalloon == true) then return nil end
			if t18 and t18._puffBalloonRefreshCd and os.clock() < t18._puffBalloonRefreshCd then return nil end
			if t18 and t18._lastBalloonConvertAt and (os.clock() - t18._lastBalloonConvertAt) < 90 then return nil end
			local leftSec = _G._AtlasGetBalloonBlessingLeft and _G._AtlasGetBalloonBlessingLeft() or nil
			local _rbMin = math.clamp(tonumber(t12.puffshrooms.refreshBalloonMin) or 10, 1, 55)
			if leftSec == nil or leftSec <= 0 or leftSec > (_rbMin * 60) then return nil end
			if u60(ClientStatCache.Get, nil, "HiveBalloon") then
				return "convert"
			end
			if _G._AtlasHasBuoyantBee and _G._AtlasHasBuoyantBee() then
				return "refresh"
			end
			return nil
		end
		local function v2183(p339, p340, p341)
			t6.status(nil, "Farming lvl", p341.level, string.lower(t145[p341.rarity]), "puffshroom in", p341.Field)
			if p341.Field ~= u65 then
				v123(p341.Field, true)
			end
			if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p339) then
				return true
			end
			if not u111(p339, true, Value2.Phase.Value ~= "Idle") and v67(HumanoidRootPart.Position) ~= p341.Field and (not v132(p339, p341.Position, p341.Field) or v67(HumanoidRootPart.Position) ~= p341.Field) then
				return true
			end
			local t147 = {
				onesprinkler = true,
				origin = p341.Position,
				range = 25
			}
			while not p339.cancelled and p340.Parent do
				local _pbMid = _puffNeedsBalloonConvert()
				if _pbMid == "convert" then
					if t18 then t18._puffForceBalloonConvert = os.clock() + 15 end
					t6.status(nil, "Puffshrooms:", "Converting Balloon Blessing (<=10m)")
					return nil
				elseif _pbMid == "refresh" then
					return nil
				end
				if RunService.Heartbeat:Wait() then
					v143("puffshrooms", t147)
					continue
				end
				break
			end
			u2115 = true
			if not p339.cancelled then
				local _nextPos = nil
				local _okN, _, _, _nInfo = pcall(v2121, p339)
				if _okN and type(_nInfo) == "table" and typeof(_nInfo.Position) == "Vector3" then
					_nextPos = _nInfo.Position
				end
				local _pDelay = math.clamp(tonumber(t12.puffshrooms and t12.puffshrooms.lootDelay) or 0.18, 0.05, 1.0)
				local _pWin = math.clamp(tonumber(t12.puffshrooms and t12.puffshrooms.lootWindow) or 2.5, 0.5, 6.0)
				task.wait(_pDelay)
				_sweepPuffLoot(p339, p341.Position, _nextPos)
				local now4 = os.clock()
				local v2189
				for _, v in ipairs(t1.fallback) do
					if v.name == "prioritytoken" then
						v2189 = v
						break
					end
				end
				if v2189 then
					while not p339.cancelled and os.clock()- now4 < _pWin do
						if RunService.Heartbeat:Wait() then
							t1.context.cancelled2 = nil
							t1.task2 = v2189
							local v2192 = v2189.fn(t1.context, true)
							t1.task2 = nil
							if v2192 then
								continue
							end
						end
						break
					end
				end
			end
			u2115 = nil
			return true
		end
		t1:Add("puffshrooms", function(p342)
			local puffold = t18.puffold
			if puffold and not puffold[1].Parent then
				-- Zero-loss recovery: sweep configured & rare loot right where the Puffshroom just popped
				local popPos = (puffold[2] and puffold[2].Position) or (HumanoidRootPart and HumanoidRootPart.Position)
				t18.puffold = nil
				local _nextPos = nil
				local _okN, _, _, _nInfo = pcall(v2121, p342)
				if _okN and type(_nInfo) == "table" and typeof(_nInfo.Position) == "Vector3" then
					_nextPos = _nInfo.Position
				end
				if popPos then
					local _pDelay = math.clamp(tonumber(t12.puffshrooms and t12.puffshrooms.lootDelay) or 0.18, 0.05, 1.0)
					task.wait(_pDelay)
					_sweepPuffLoot(p342, popPos, _nextPos)
				end
				if _G._AtlasScanRareLoot and popPos then
					local _pRad = math.clamp(tonumber(t12.puffshrooms and t12.puffshrooms.lootRadius) or 85, 25, 150)
					if _G._AtlasScanRareLoot(popPos, _pRad) > 0 then
						return true
					end
				end
			end
			local _pbMode = _puffNeedsBalloonConvert()
			if _pbMode == "convert" then
				if t18 then t18._puffForceBalloonConvert = os.clock() + 15 end
				t6.status(nil, "Puffshrooms:", "Converting Balloon Blessing (<=10m)")
				return
			elseif _pbMode == "refresh" then
				t6.status(nil, "Puffshrooms:", "Refreshing Balloon Blessing (Dandelion)")
				v123("Dandelion Field", true)
				local rfStart = os.clock()
				local gotBalloon = false
				while not p342.cancelled and (os.clock() - rfStart < 90) do
					if u60(ClientStatCache.Get, nil, "HiveBalloon") then
						gotBalloon = true
						break
					end
					RunService.Heartbeat:Wait()
					v143("puffshrooms", {ignoremask = false, ignoremats = true, ignoreavoidmobs = true})
				end
				if gotBalloon then
					if t18 then t18._puffForceBalloonConvert = os.clock() + 15 end
					t6.status(nil, "Puffshrooms:", "Converting Balloon Blessing (<=10m)")
					return
				elseif t18 then
					t18._puffBalloonRefreshCd = os.clock() + 90
				end
			end
			if t18.puffold then
				return v2183(p342, t18.puffold[1], t18.puffold[2])
			end
			local _aqActive = (t12.autoquest.enabled or t12.autoquest.prioritizeFarmQuest == true)
			if _aqActive and os.clock()- t30.lastcheck > 0.25 then
				t30:Refresh()
			end
			local _smartPuffNeed = _aqActive and t12.autoquest.smartBeesmasAuto ~= false and t30.smartBqNeeded and t30.smartBqNeeded.farmPuffs == true
			if not (t12.puffshrooms.enabled or (_aqActive and (t30.tasks.puffshrooms or _smartPuffNeed))) then
				if _aqActive then
					for _, puffshroom in ipairs(t30.puffshrooms) do
						t30.tasks.puffshrooms = puffshroom.Field or true
					end
				end
				if not _aqActive or not (t30.tasks.puffshrooms or _smartPuffNeed) then
					return
				end
			end
			if t12.puffshrooms.maintain and not t30.tasks.puffshrooms then
				local puffshroomBlessing, v2197 = u60(BuffTile.GetBuffInfo, "Puffshroom Blessing")
				if puffshroomBlessing and v2197 == 100 and os.time()- puffshroomBlessing < 7500 then
					t1.tasks.puffshrooms = nil
					return
				end
			end
			local v2198, v2199, v2200, v2201 = v2121(p342)
			if p342.cancelled then
				return true
			end
			if v2200 and not v2201 then
				t18.puffold = {
					v2199,
					v2200
				}
				return v2183(p342, v2199, v2200)
			end
			if not v2200 then
				if not v2198 then
					t1.tasks.puffshrooms = nil
				end
				return
			end
			v123(v2200.Field, true)
			return "farm"
		end, nil, "puffshrooms")
		t1:Add("interrupt", function(p343)
			if v67(HumanoidRootPart.Position) ~= u65 then
				return
			end
			local autofarm = t12.autofarm
			if (autofarm.scorching and (t18.scorching and t18.scorching >= 26 or u60(BuffTile.GetBuffInfo, "Scorching Star Aura")) or autofarm.pop and u60(BuffTile.GetBuffInfo, "Pop Star Aura") or autofarm.gummy and u60(BuffTile.GetBuffInfo, "Gummy Star Aura")) and (u65 and (HumanoidRootPart.Position - Position).magnitude < 200 or (HumanoidRootPart.Position - LocalPlayer.SpawnPos.Value.Position).magnitude < 50) then
				p343.passive = true
				return
			end
			if not t12.toys.interrupt then
				p343.nointerrupt = true
			end
		end)
		local t149 = {}
		local t150, t151, u2206, u2207, v2208
		do
			local u2209
			local t152 = {
				ladybug = {
					MushroomBush = {
						0,
						"Mushroom Field"
					},
					["Ladybug Bush"] = {
						0,
						"Clover Field"
					},
					["Ladybug Bush 2"] = {
						5,
						"Strawberry Field"
					},
					["Ladybug Bush 3"] = {
						5,
						"Strawberry Field"
					}
				},
				beetle = {
					["Rhino Bush"] = {
						0,
						"Clover Field"
					},
					["Rhino Cave 1"] = {
						0,
						"Blue Flower Field"
					},
					["Rhino Cave 2"] = {
						5,
						"Bamboo Field"
					},
					["Rhino Cave 3"] = {
						5,
						"Bamboo Field"
					},
					PineappleBeetle = {
						10,
						"Pineapple Patch"
					}
				},
				spider = {
					["Spider Cave"] = {
						5,
						"Spider Field"
					}
				},
				mantis = {
					PineappleMantis1 = {
						10,
						"Pineapple Patch"
					},
					ForestMantis1 = {
						15,
						"Pine Tree Forest"
					},
					ForestMantis2 = {
						15,
						"Pine Tree Forest"
					}
				},
				scorpion = {
					RoseBush = {
						15,
						"Rose Field"
					},
					RoseBush2 = {
						15,
						"Rose Field"
					}
				},
				werewolf = {
					WerewolfCave = {
						15,
						"Cactus Field"
					}
				}
			}
			local t153 = {
				MushroomBush = 5,
				["Ladybug Bush"] = 5,
				["Ladybug Bush 2"] = 5,
				["Ladybug Bush 3"] = 5,
				["Rhino Bush"] = 5,
				["Rhino Cave 1"] = 5,
				["Rhino Cave 2"] = 5,
				["Rhino Cave 3"] = 5,
				PineappleBeetle = 5,
				["Spider Cave"] = 30,
				PineappleMantis1 = 30,
				ForestMantis1 = 30,
				ForestMantis2 = 30,
				RoseBush = 30,
				RoseBush2 = 30,
				WerewolfCave = 60
			}
			do
				local function v2212(p344, p345, p346, p347, p348)
					local v2213
					local v2214
					local v2215
					local v2216
					local Mobs
					for k, v in p346 do
						if p344.cancelled then
							return
						end
						local magnitude
						local v2221
						local Position2 = v.Position
						if p348 then
							magnitude = p347 and p347[p348] and p347[p348][k] or nil
						else
							v2221 = u130(p344, p345, Position2, t12.vars.cannon)
							if p344.cancelled then
								return
							end
							if v2221 then
								magnitude = 0
								for i_, v2 in ipairs(v2221) do
									magnitude +=(v2.Position -(i_ == 1 and p345 or v2221[i_ - 1].Position)).magnitude
								end
							end
						end
						if not v2216 or v.Mobs.WerewolfCave and (Mobs.ForestMantis1 or Mobs.ForestMantis2) or magnitude and magnitude < v2216 then
							v2216 = magnitude
							v2213 = k
							v2215 = Position2
							Mobs = v.Mobs
							v2214 = v2221
						end
					end
					return v2213, v2215, Mobs, v2214
				end
				local function v2225(p349, p350)
					local t154 = {}
					local Position2 = HumanoidRootPart.Position
					local Both
					local v2229
					if t12.vars.movement == "Walk" then
						if t12.vars.cannon and t12.vars.jumpshortcuts then
							Both = t29.Both
						elseif t12.vars.cannon then
							Both = t29.Cannon
						elseif t12.vars.jumpshortcuts then
							Both = t29.Jump
						else
							Both = t29.Default
						end
					end
					while next(p350) do
						if p349.cancelled then
							return
						end
						local v2230, v2231, v2232, v2233 = v2212(p349, Position2, p350, Both, v2229)
						if not v2230 then
							return
						end
						Position2 = v2231
						p350[v2230] = nil
						v2229 = v2230
						table.insert(t154, {
							Field = v2230,
							Mobs = v2232,
							Waypoints = v2233,
							Position = v2231
						})
					end
					return t154
				end
				local function v2234(p351, p352)
					local t155 = {}
					local v2236
					local v2237
					for k, v in t149 do
						if not (u108 < v[3]) then
							local v2240 = p351.MonsterTimes[k]
							local v2241
							if v2240 then
								local v2242 =(p352 and v[2] *(1 - p352) or v[2]) + t153[k]
								local v2243 = os.time()- v2240
								if v2243 < v2242 then
									v2241 = v2242 - v2243
								end
							end
							if v2241 then
								v2237 = v2237 and math.min(v2237, v2241) or v2241
							else
								v2236 = true
								if not t155[v[4] ] then
									t155[v[4] ] = {
										Mobs = {}
									}
								end
								t155[v[4] ].Position = workspace.FlowerZones[v[4] ].Position
								t155[v[4] ].Mobs[k] = v[1]
							end
						end
					end
					return v2236, v2237, t155
				end
				do
					local _readyMobsAt = 0
					local _readyMobsVal = false
					_G._AtlasHasReadyMobs = function()
						local nowM = os.clock()
						if (nowM - _readyMobsAt) < 0.5 then return _readyMobsVal end
						_readyMobsAt = nowM
						if not next(t149) then
							_readyMobsVal = false
							return false
						end
						local okS, st = pcall(u60, ClientStatCache.Get)
						if not okS or not st then
							_readyMobsVal = false
							return false
						end
						local okR, red = pcall(u60, ClientMonsterTools.GetMonsterCooldownReduction)
						local okC, ready = pcall(v2234, st, okR and red or nil)
						_readyMobsVal = (okC and ready == true)
						return _readyMobsVal
					end
				end
				do
					u2117 = function(p353, p354, p355, p356)
						local Position2 = p355 and Position or p354.Position
						local Field = p355 and u65 or p354.Field
						local Mobs = p355 and p354 or p354.Mobs
						local t156 = {}
						for _, Mob in Mobs do
							table.insert(t156, Mob)
						end
						local v2250 = #t156
						if not p355 then
							t6.status(nil, "Killing", table.concat(t156, ", "), "in", Field)
						end
						if not p355 or p356 then
							if (HumanoidRootPart.Position - t27.GummyBearShop).magnitude < 500 and not u110(p353) then
								return true
							end
							if v67(HumanoidRootPart.Position) ~= Field and (not v132(p353, Position2, Field) or v67(HumanoidRootPart.Position) ~= Field) then
								return true
							end
						end
						local t157 = {}
						local u2252
						local s9
						t9:Add("mobs", function()
							while not (p353.cancelled or not not p355 and p353.cancelled2) do
								for k in t18.mob do
									local Target = k:FindFirstChild("Target")
									local HumanoidRootPart2 = k:FindFirstChild("HumanoidRootPart")
									if HumanoidRootPart2 and Target and Target.Value and Target.Value.Name == LocalPlayer.Name then
										t157[k] = HumanoidRootPart2.Position
										u2252 = true
									end
								end
								RunService.Heartbeat:Wait()
							end
						end)
						local now2 = os.clock()
						while not (u2252 or p353.cancelled or not not p355 and p353.cancelled2) do
							if os.clock()- now2 < 5 then
								RunService.Heartbeat:Wait()
								continue
							end
							break
						end
						if p353.cancelled or p355 and p353.cancelled2 then
							t9:Cancel("mobs")
							return true
						end
						if not u2252 then
							local v2258 = os.clock() + 60
							u2209 = u2209 and math.min(u2209, v2258) or v2258
							t9:Cancel("mobs")
							return true
						end
						local exitTo2
						while true do
							if not RunService.Heartbeat:Wait() then
								exitTo2 = 1
								break
							end
							if p353.cancelled or p355 and p353.cancelled2 or os.clock()- now2 > 60 or v67(HumanoidRootPart.Position) ~= Field then
								exitTo2 = 2
								break
							end
							local n55 = 0
							for k, killtime in t18.killtimes do
								if Mobs[k] and os.time()- killtime < 60 then
									n55 += 1
								end
							end
							if v2250 <= n55 then
								exitTo2 = 1
								break
							end
							local v2263
							if Field == "Pine Tree Forest" then
								if s9 and s9 ~= "left" then
									s9 = "left"
									v2263 = Position2 + Vector3.new(0, 0, 15)
								else
									s9 = "right"
									v2263 = Position2 - Vector3.new(0, 0, 15)
								end
							else
								v2263 = Position2
							end
							local v2264 = v2263.X - HumanoidRootPart.Position.X
							local v2265 = v2263.Z - HumanoidRootPart.Position.Z
							if not (v2264 * v2264 + v2265 * v2265 > 64) then
								wait(0.5)
								v125()
								wait(1)
								continue
							end
							local now3 = os.clock()
							local Position3 = HumanoidRootPart.Position
							local n56 = 0
							local exitTo
							while true do
								if p353.cancelled or p355 and p353.cancelled2 then
									exitTo = 1
									break
								end
								local v2270 = v2263.X - HumanoidRootPart.Position.X
								local v2271 = v2263.Z - HumanoidRootPart.Position.Z
								if v2270 * v2270 + v2271 * v2271 < 64 then
									exitTo = 2
									break
								end
								Humanoid:Move(Vector3.new(v2270, 0, v2271).Unit, false)
								local result = RunService.PreRender:Wait()
								if not (os.clock()- now3 > 0.2) or not ((HumanoidRootPart.Position - Position3).magnitude < 0.1) then
									Position3 = HumanoidRootPart.Position
									n56 = 0
									continue
								end
								n56 += result
								if n56 > 0.1 then
									break
								end
							end
							if exitTo == 1 then
								exitTo2 = 3
								break
							elseif exitTo == 2 then
								wait(0.5)
								v125()
								wait(1)
								continue
							end
							break
						end
						if exitTo2 ~= 1 then
							if exitTo2 == 2 then
								t9:Cancel("mobs")
								return true
							end
							if exitTo2 == 3 then
								return true
							end
							return true
						end
						t9:Cancel("mobs")
						local t158 = {}
						for _, v in t157 do
							table.insert(t158, v)
						end
						local t159 = {
							range = 25,
							loot = true,
							loot2 = true,
							ignoreprio = true,
							ignoreflower = true,
							ignorefield = true,
							ignoremask = true,
							ignoremats = true,
							ignorestatus = true
						}
						if p355 then
							t1.task1 = {
								name = "mobs",
								priority = 0
							}
						end
						t1.task1.priority = 0
						for i_, v in ipairs(t158) do
							if p353.cancelled then
								return true
							end
							t159.origin = v
							local now3, now4 = os.clock()
							if i_ == 1 then
								while not p353.cancelled and os.clock()- now3 < 4 do
									if RunService.Heartbeat:Wait() then
										if v143("mobs", t159) then
											now4 = os.clock()
										end
										if not now4 or not (os.clock()- now4 > 0.25) then
											continue
										end
									end
									break
								end
							else
								while not p353.cancelled and os.clock()- now3 < 4 and v143("mobs", t159) do
									RunService.Heartbeat:Wait()
								end
							end
						end
						t1.task1.priority = t1.priority.mobs
					end
					t3.mobs = function(p357, p358)
						if p358 then
							local v2281 = u60(ClientStatCache.Get)
							local v2282 = u60(ClientMonsterTools.GetMonsterCooldownReduction)
							for k, v in pairs(t152[p357]) do
								local v2285 = u60(ClientMonsterTools.GetSpawner, k)
								if v2285 then
									local Value4 = v2285.MonsterType.Value
									local v2287 = t11.MonsterTypes[Value4]
									if v2287.Stats.RespawnCooldown then
										t149[k] = {
											Value4,
											v2287.Stats.RespawnCooldown,
											v[1],
											v[2]
										}
										t1.tasks.mobs = true
										if v[1] <= u108 then
											local v2288 =(v2282 and v2287.Stats.RespawnCooldown *(1 - v2282) or v2287.Stats.RespawnCooldown) + t153[k]
											local v2289 = v2281.MonsterTimes[k]
											if v2289 and v2288 < os.time()- v2289 then
												u2209 = nil
												if t1.task1 and t1.priority and t1.priority.mobs and t1.task1.priority and t1.priority.mobs <= t1.task1.priority then
													t1.context.cancelled = true
												end
											end
										end
									end
								end
							end
						else
							for k in pairs(t152[p357]) do
								t149[k] = nil
							end
							if not next(t149) then
								t1.tasks.mobs = nil
							end
							u2209 = nil
							if t1.task1 and t1.task1.name == "mobs" then
								t1.context.cancelled = true
							end
						end
					end
					t1:Add("mobs", function(p359)
						if p359.nointerrupt and (not t12.toys.intwhitelist or not t12.toys.intwhitelist.Combat) then
							return
						end
						if t12.snowflakes and t12.snowflakes.enabled and type(t12.snowflakes.interrupts) == "table" and not t12.snowflakes.interrupts["Kill Monsters"] and t1.task1 and t1.task1.name == "snowflakes" then
							return
						end
						-- Run field mobs AFTER the active farm cycle completes (unless converting or idle)
						if t12.combat.mobsAfterFarm ~= false and t12.autofarm and t12.autofarm.enabled and u27 and t12.combat.mobs then
							local pStats = u60(ClientStatCache.Get)
							local pol = LocalPlayer.CoreStats and LocalPlayer.CoreStats.Pollen and LocalPlayer.CoreStats.Pollen.Value or 0
							local cap = LocalPlayer.CoreStats and LocalPlayer.CoreStats.Capacity and LocalPlayer.CoreStats.Capacity.Value or 1
							local bagPct = cap > 0 and (pol / cap) or 1
							if bagPct < 0.88 and u65 and v67(HumanoidRootPart.Position) == u65 then
								t18._mobsPendingAfterFarm = true
								return
							end
						end
						if u2209 and os.clock() < u2209 then
							return
						end
						u2209 = nil
						t18._mobsPendingAfterFarm = nil
						local v2291 = u60(ClientStatCache.Get)
						local v2292 = u60(ClientMonsterTools.GetMonsterCooldownReduction)
						local v2293, v2294, v2295 = v2234(v2291, v2292)
						if not v2293 then
							u2209 = os.clock() +(v2294 or 300)
							return
						end
						local v2296 = v2225(p359, v2295)
						if not v2296 then
							return
						end
						for _, v in ipairs(v2296) do
							if p359.cancelled or u2117(p359, v) then
								if _G._AtlasScanRareLoot and HumanoidRootPart then
									task.wait(0.15)
									_G._AtlasScanRareLoot(HumanoidRootPart.Position, 95)
								end
								return true
							end
						end
						-- Sweep rare drops after mob wave (Werewolf / random Windy Bee)
						if _G._AtlasScanRareLoot and HumanoidRootPart then
							task.wait(0.15)
							_G._AtlasScanRareLoot(HumanoidRootPart.Position, 110)
						end
						u2209 = os.clock() +(v2294 or 300)
						return true
					end, nil, "mobs", {"passive"})
				end
				do
					local u2299
					local function v2300(p360, p361, p362, p363)
						if not p361 or p361.Collected or p361.Active == false then
							return true
						end
						if p361._retryAt and os.clock() < p361._retryAt then
							return false
						end
						t6.status(nil, "Harvesting", p362, "in", p363)
						if not v133(p360, p361.Pos, p362) then
							return true
						end
						local isFull = (tonumber(p361.GrowthPercent) or 0) >= 0.999
						local beforeEggs = nil
						if isFull and _G.AtlasPlanters16 and _G.AtlasPlanters16.snapshotEggs then
							local okS, snap = pcall(_G.AtlasPlanters16.snapshotEggs)
							if okS and type(snap) == "table" then
								beforeEggs = snap
							end
						end
						local prevPrio = t1.task1 and t1.task1.priority
						if t1.task1 then
							t1.task1.priority = 0
						end
						local now2, v2302 = os.clock()
						Events.PlanterModelCollect:FireServer(p361.ActorID)
						local potModel = p361.PotModel
						local harvestConfirmed = false
						while os.clock() - now2 < 10 do
							RunService.Heartbeat:Wait()
							if p361.Active == false or (potModel and not potModel.Parent) then
								harvestConfirmed = true
								break
							end
							if Humanoid.Health == 0 then
								p360.cancelled = nil
								continue
							end
							if p360.cancelled then
								if t1.task1 then t1.task1.priority = prevPrio or t1.priority.planters end
								return true
							end
						end
						if not harvestConfirmed then
							p361._retryAt = os.clock() + 15
							t6.warn("Failed to harvest", p362, "in", p363)
							if t1.task1 then t1.task1.priority = prevPrio or t1.priority.planters end
							return true
						end
						p361.Collected = true
						p361._retryAt = nil
						local stats = u35.stats
						stats["Total Planters"] += 1
						v123(p363)
						local now3 = os.clock()
						local t160 = {
							loot = true,
							loot2 = true,
							ignoreflower = true,
							ignoremats = true,
							ignoreconvert = true,
							ignorestatus = true
						}
						while true do
							if not (os.clock() - now3 < 8) then
								break
							end
							if not RunService.Heartbeat:Wait() then
								break
							end
							if Humanoid.Health == 0 then
								p360.cancelled = nil
								v2302 = os.clock() + 300
								now3 = os.clock() - 12
								continue
							end
							if p360.cancelled then
								break
							end
							if v143("planters", t160) then
								v2302 = os.clock()
							end
							if v2302 and os.clock() - v2302 > 0.35 then
								break
							end
						end
						if isFull and _G.AtlasPlanters16 and _G.AtlasPlanters16.recordHarvest then
							pcall(_G.AtlasPlanters16.recordHarvest, {
								full = true,
								name = p361.Type or p362,
								field = p363,
								collected = true
							}, beforeEggs)
						end
						if t1.task1 then
							t1.task1.priority = t1.priority.planters
						end
						return true
					end
					local _planterFailCD = {}
					local function v2306(p364, p365, p366, p367)
						if not p365 or p365 == "None" or not p366 or p366 == "None" then
							return false
						end
						local fz = workspace:FindFirstChild("FlowerZones")
						local zonePart = fz and fz:FindFirstChild(p366)
						if not zonePart then
							return false
						end
						local nowPcd = os.clock()
						local failKey = tostring(p365) .. "\0" .. tostring(p366)
						local failUntil = _planterFailCD[failKey]
						if failUntil and nowPcd < failUntil then
							return false
						end
						for fk, fu in _planterFailCD do
							if fu <= nowPcd then _planterFailCD[fk] = nil end
						end
						t6.status(nil, "Planting", p365, "in", p366, p367 and "(" .. p367 .. ")" or "")
						if not v133(p364, zonePart.Position, p366) then
							_planterFailCD[failKey] = os.clock() + 15
							return false
						end
						if p364.cancelled then
							return false
						end
						local hrpNow = HumanoidRootPart
						if not (hrpNow and hrpNow.Parent) or v67(hrpNow.Position) ~= p366 then
							_planterFailCD[failKey] = os.clock() + 15
							return false
						end
						Events.PlayerActivesCommand:FireServer({
							Name = p365
						})
						local now2 = os.clock()
						while true do
							if p364.cancelled or not (os.clock() - now2 < 10) then
								_planterFailCD[failKey] = os.clock() + 15
								return false
							end
							if not RunService.Heartbeat:Wait() then
								return false
							end
							for _, v in ipairs(debug.getupvalue(CheckForNearbyHarvestablePlanters, 1)) do
								if v and v.IsMine and v.PotModel and v.PotModel.Name == p365 then
									_planterFailCD[failKey] = nil
									return true
								end
							end
						end
					end
					local function v2310(p368, p369)
						if not p369 then return nil end
						for _, v in ipairs(p368) do
							if v and v.IsMine then
								local pName = v.PotModel and v.PotModel.Name
								if pName == p369 then
									return v
								end
								if type(v.Type) == "string" and (v.Type == p369 or (v.Type .. " Planter") == p369 or (v.Type .. "Planter") == string.gsub(p369, "%s+", "")) then
									return v
								end
							end
						end
					end
					local function v2313()
						local v2314 = debug.getupvalue(CheckForNearbyHarvestablePlanters, 1)
						local n57 = 0
						for _, v in ipairs(v2314) do
							if v.IsMine then
								n57 += 1
							end
						end
						if n57 < 3 then
							return v2314
						end
					end
					local function v2318(p370)
						for k, planter in t20.planters do
							if planter.DisplayName == p370 then
								return k
							end
						end
					end
					local function v2321(p371, p372, p373, p374, p375)
						local n58 = 0
						local v2323
						local v2324
						local v2325 = p372 and {} or t13
						if p372 then
							for _, v in ipairs(p372) do
								if t13[v] then
									v2325[v] = true
								end
							end
						end
						for k in v2325 do
							local v2329
							local v2330, v2331, v2332 = ipairs(p371)
							local v2333 = geniter(v2330, v2331, v2332)
							while true do
								local v2334 = table.pack(v2333())
								if not v2334[1] then
									break
								end
								local v2335 = v2334[3]
								if v2335.IsMine and v67(v2335.Pos) == k then
									v2329 = true
									break
								end
							end
							if not v2329 then
								local v2336
								local DisplayName
								if p373 then
									local v2338 = t20.planters[p373]
									v2336 = v2338.GrowthFields[k] or 0
									DisplayName = v2338.DisplayName
								else
									local v2339, v2340, v2341 = pairs(t20.planters)
									for k2, v in v2339, v2340, v2341 do
										local DisplayName2 = v.DisplayName
										if p374[DisplayName2] and p375[k2] and not v2310(p371, DisplayName2) then
											v2336 = v.GrowthFields[k] or 0
											DisplayName = DisplayName2
										end
									end
								end
								if v2336 and n58 < v2336 then
									n58 = v2336
									v2323 = DisplayName
									v2324 = k
								end
							end
						end
						return v2323, v2324
					end
					local function v2345(p376, p377)
						local n59 = 0
						local t161 = {}
						local lastcycle
						local v2349
						local rewards = t12.planters.rewards
						local hasPeriodic = false
						if t12.options and type(t12.options.periodic) == "table" then
							for _, v in t12.options.periodic do if v then hasPeriodic = true break end end
						end
						if not hasPeriodic and type(rewards.rewards) == "table" then
							for _, v in rewards.rewards do if v then hasPeriodic = true break end end
						end
						if rewards.enabled and not rewards.smoothie and not rewards.stickerOnce and not hasPeriodic and (not rewards.swirled or not rewards.swirledp or not next(rewards.swirledp)) and (not rewards.caustic or not rewards.causticp or not next(rewards.causticp)) then
							t5.ToggleSwitch(t8.planters.enabled, false)
							u43("Auto Monthly Rewards", "You must select at least one planter")
						end
						-- TIER 1 (Highest): Monthly Rewards / Periodic planter tasks
						if rewards.enabled then
							local _mApi = t8 and t8._monthlyApi
							if _mApi and type(_mApi.entries) == "table" then
								-- Protect ALL active periodic/monthly-reward planters until 100%, and harvest ready ones in Tier 1
								local _normPot = _mApi.getEggKey or function(x) return x end
								for i_ = #p377, 1, -1 do
									local rp = p377[i_]
									local rpName = rp and ((rp.PotModel and rp.PotModel.Name) or rp.Type)
									local rpKey = rpName and _normPot(rpName) or nil
									if rp and rp.IsMine and rp.Active ~= false and not rp.Collected and rpName and not t161[rpName] then
										local rpFld = v67(rp.Pos)
										local matchedReward = nil
										for _, ent in ipairs(_mApi.entries) do
											if ent.getOn and ent.getOn() and _normPot(ent.planter) == rpKey then
												local fldMatch = ent.isStickerOnce or not ent.fields or #ent.fields == 0 or table.find(ent.fields, rpFld) ~= nil
												if fldMatch then
													matchedReward = ent.displayName
													break
												end
											end
										end
										if not matchedReward and (rpName == "Paper Planter" or rpName == "Ticket Planter" or rpName == "Sticker Planter" or rpName == "Festive Planter") then
											matchedReward = rpName
										end
										if matchedReward then
											if (tonumber(rp.GrowthPercent) or 0) >= 0.999 then
												local _detail = matchedReward .. " (" .. rpName .. " @ " .. tostring(rpFld) .. ")"
												t18._activePlanterTask = { kind = "periodic", label = "Periodic: Monthly Rewards", detail = _detail, ts = os.clock() }
												t6.status(nil, "Periodic: Monthly Rewards — Harvesting", _detail)
												if v2300(p376, rp, rpName, rpFld) then
													return true
												end
											else
												-- Mark periodic planter as protected so Nectar/Cycles/Manual NEVER harvest it before 100%
												t161[rpName] = true
											end
										end
									end
								end
								-- Check if any enabled periodic/reward entry is currently due to plant
								local _liveMine = 0
								for _, _pl in ipairs(p377) do
									if _pl and _pl.IsMine and _pl.Active ~= false and not _pl.Collected and (not _pl.PotModel or _pl.PotModel.Parent) then
										_liveMine += 1
									end
								end
								if _liveMine < 3 and _G.AtlasPlanters16 and _G.AtlasPlanters16.plantNextDue then
									local _dueEntry = nil
									for _, ent in ipairs(_mApi.entries) do
										if ent.getOn and ent.getOn() then
											local eta = ent.getETA and ent.getETA() or nil
											if eta == nil or eta <= 0 then
												local eggs = _mApi.getEggs and _mApi.getEggs() or {}
												local activePots = {}
												if _mApi.getLivePlanters then
													local _, _, _ap = _mApi.getLivePlanters()
													if type(_ap) == "table" then activePots = _ap end
												end
												local owned, isPlanted = true, false
												if _mApi.hasPlanter then
													owned, isPlanted = _mApi.hasPlanter(ent.planter, eggs, activePots)
												end
												if owned and not isPlanted then
													_dueEntry = ent
													break
												end
											end
										end
									end
									if _dueEntry then
										local _detail = _dueEntry.displayName .. " (" .. _dueEntry.planter .. ")"
										t18._activePlanterTask = { kind = "periodic", label = "Periodic: Monthly Rewards", detail = _detail, ts = os.clock() }
										t6.status(nil, "Periodic: Monthly Rewards — Planting", _detail)
										local _res = _G.AtlasPlanters16.plantNextDue()
										if type(_res) == "string" and string.find(_res, "Planted", 1, true) then
											t18._activePlanterTask.detail = string.gsub(_res, "^Planted%s+", "")
											return true
										end
									end
								end
							end
						end
						if t12.planters.enabled then
							if t12.planters.method == "Nectar" then
								local nectar = t12.planters.nectar
								if nectar.comforting or nectar.motivating or nectar.satisfying or nectar.refreshing or nectar.invigorating then
									if not (nectar.harvestatpercentage or nectar.harvestaftertime) then
										t5.ToggleSwitch(t8.planters.enabled, false)
										u43("Auto Planters", "You must select a harvest condition")
									end
								else
									t5.ToggleSwitch(t8.planters.enabled, false)
									u43("Auto Planters", "You must select at least one nectar type")
								end
							elseif t12.planters.method == "Cycles" then
								local cycles = t12.planters.cycles
								if cycles.lastcycle and cycles.started then
									local v2353 = cycles["cycle" .. cycles.lastcycle]
									if not (v2353.harvestatpercentage or v2353.harvestaftertime) then
										u43("Auto Planters", "You must select a harvest condition")
										t5.ToggleSwitch(t8.planters.enabled, false)
									elseif v2353.harvestaftertime and v2353.timetoharvest * 3600 < os.time()- cycles.started then
										if cycles.lastcycle == 5 then
											lastcycle = 1
										else
											lastcycle = cycles.lastcycle + 1
										end
									elseif v2353.harvestatpercentage then
										local v2354
										local v2355, v2356, v2357 = ipairs(p377)
										local v2358 = geniter(v2355, v2356, v2357)
										while true do
											local v2359 = table.pack(v2358())
											if not v2359[1] then
												break
											elseif (v2359[3]).GrowthPercent * 100 < v2353.harvestat then
												v2354 = true
												break
											end
										end
										if v2354 or cycles.lastcycle ~= 5 then
											if not v2354 then
												lastcycle = cycles.lastcycle + 1
											end
										else
											lastcycle = 1
										end
									end
								else
									lastcycle = 1
								end
								if lastcycle then
									local n60 = 0
									local v2361 = cycles["cycle" .. lastcycle]
									for i_ = 1, 3 do
										if v2361["planter" .. i_].planter == "None" then
											n60 += 1
										end
									end
									if n60 == 3 and lastcycle == 1 then
										t5.ToggleSwitch(t8.planters.enabled, false)
										u43("Auto Planters", "You must select at least one planter\nfor cycle 1")
									else
										if n60 == 3 then
											cycles.lastcycle = lastcycle
											if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
											return true
										end
										if not (v2361.harvestatpercentage or v2361.harvestaftertime) then
											u43("Auto Planters", "You must select a harvest condition")
											t5.ToggleSwitch(t8.planters.enabled, false)
										end
									end
								end
							elseif t12.planters.method == "Manual" then
								local v2363
								local v2364
								for i_ = 1, 3 do
									local v2366 = t12.planters.manual["planter" .. i_]
									if v2366.plant then
										v2364 = true
									end
									if v2366.harvest then
										if v2366.harvestatpercentage or v2366.harvestaftertime then
											v2363 = true
										else
											t5.ToggleSwitch(t8.planters.manual["harvest" .. i_], false)
											u43("Auto Planters", "You must select a harvest condition")
										end
									end
								end
								if v2363 then
									if not v2364 then
										t5.ToggleSwitch(t8.planters.enabled, false)
										u43("Auto Planters", "You must enable at least one planter to plant")
									end
								else
									t5.ToggleSwitch(t8.planters.enabled, false)
									u43("Auto Planters", "You must enable at least one planter to harvest")
								end
							end
						end
						local _doQuestNectars = (t12.autoquest.enabled and (t12.autoquest.nectars or t12.autoquest.planters))
						if t12.autoquest.enabled and t12.autoquest.planters and (not t12.autoquest.allowedplanters or not next(t12.autoquest.allowedplanters)) then
							t5.ToggleSwitch(t8.quests.planters, false)
							u43("Auto Quest Planters", "You must select at least one planter")
							return
						end
						if _doQuestNectars and os.clock()- t30.lastcheck > 0.25 then
							t30:Refresh()
						end
						if _doQuestNectars and t30.planters[1] then
							local v2367, v2368, v2369 = ipairs(t30.planters)
							for _, v in v2367, v2368, v2369 do
								if t12.autoquest.planters and v.Type == "Planter Items" then
									local v2372, v2373, v2374 = ipairs(p377)
									for _, v2 in v2372, v2373, v2374 do
										local v2377 = v67(v2.Pos)
										if t20.itemsquest(v2.Type, v2377, v.Item) then
											local Name = v2.PotModel.Name
											if (tonumber(v2.GrowthPercent) or 0) >= 0.999 then
												t18._activePlanterTask = { kind = "quest_planter", label = "Quest Planter", detail = v.Title .. ": " .. tostring(v.Item), ts = os.clock() }
												if v2300(p376, v2, Name, v2377) then
													return true
												end
												continue
											end
											t161[Name] = true
										end
									end
									continue
								end
								if t12.autoquest.planters and v.Type == "Planter Tokens" then
									local v2379, v2380, v2381 = ipairs(p377)
									for _, v2 in v2379, v2380, v2381 do
										local Name = v2.PotModel.Name
										if (tonumber(v2.GrowthPercent) or 0) >= 0.999 then
											local v2385 = v67(v2.Pos)
											t18._activePlanterTask = { kind = "quest_planter", label = "Quest Planter", detail = v.Title .. ": Tokens", ts = os.clock() }
											if v2300(p376, v2, Name, v2385) then
												return true
											end
											continue
										end
										if not v.Field or v.Field == v67(v2.Pos) then
											t161[Name] = true
										end
									end
									continue
								end
								if v.Type == "Planter Nectar" then
									local v2386 = string.lower(v.NectarType)
									local v2387, v2388, v2389 = ipairs(p377)
									for _, v2 in v2387, v2388, v2389 do
										local v2392 = v67(v2.Pos)
										if table.find(t20[v2386], v2392) then
											local Name = v2.PotModel.Name
											if (tonumber(v2.GrowthPercent) or 0) >= 0.999 then
												t18._activePlanterTask = { kind = "quest_nectar", label = "Quest Nectar", detail = tostring(v.Title) .. ": " .. tostring(v.NectarType), ts = os.clock() }
												if v2300(p376, v2, Name, v2392) then
													return true
												end
												continue
											end
											t161[Name] = true
										end
									end
								end
							end
						end
						local function _isDisposablePlanter(pObj, fallbackName)
							local function _matchDisp(s)
								if type(s) ~= "string" then return false end
								local c = string.gsub(s, "%s+", "")
								return c == "PaperPlanter" or c == "TicketPlanter" or c == "StickerPlanter" or c == "FestivePlanter"
							end
							if _matchDisp(fallbackName) then return true end
							if pObj then
								if _matchDisp(pObj.Type) then return true end
								if pObj.PotModel and _matchDisp(pObj.PotModel.Name) then return true end
							end
							return false
						end
						if t12.planters.enabled then
							if t12.planters.method == "Nectar" then
								local nectar = t12.planters.nectar
								-- Always harvest ready disposable/special reward planters ahead of normal nectar planters (only at 100%)
								for i_ = #p377, 1, -1 do
									local rp = p377[i_]
									local rpName = rp and rp.PotModel and rp.PotModel.Name
									if rp and rp.IsMine and not t161[rpName] then
										if _isDisposablePlanter(rp, rpName) and (tonumber(rp.GrowthPercent) or 0) >= 0.999 then
											local rpFld = v67(rp.Pos)
											t18._activePlanterTask = { kind = "periodic", label = "Periodic: Monthly Rewards", detail = rpName .. " @ " .. tostring(rpFld), ts = os.clock() }
											t6.status(nil, "Periodic: Monthly Rewards — Harvesting", rpName, "in", rpFld)
											if v2300(p376, rp, rpName, rpFld) then
												return true
											end
										end
									end
								end
								local v2395 = #p377
								local n61 = - 1
								for i_ = v2395, 1, - 1 do
									local v2398 = p377[i_]
									local Name = v2398.PotModel.Name
									if v2398.IsMine then
										if t161[Name] or nectar.ignoresmoking and v2398.Puffshroom or _isDisposablePlanter(v2398, Name) and (tonumber(v2398.GrowthPercent) or 0) < 0.999 then
											continue
										end
										v2349 = true
										if v2398.GrowthPercent ~= 1 and (not nectar.harvestatpercentage or not (nectar.harvestat <= v2398.GrowthPercent * 100)) then
											if not nectar.harvestaftertime or not (nectar.timetoharvest <= v2398.GrowthPercent * t11.PlanterTypes[v2398.Type].MaxGrowth / 3600) then
												continue
											end
										end
										local v2400 = v67(v2398.Pos)
										local v2401
										local v2402, v2403, v2404 = ipairs({
											"comforting",
											"motivating",
											"satisfying",
											"refreshing",
											"invigorating"
										})
										local v2405 = geniter(v2402, v2403, v2404)
										while true do
											local v2406 = table.pack(v2405())
											if not v2406[1] then
												break
											end
											local v2407 = v2406[3]
											if table.find(t20[v2407], v2400) then
												v2401 = v2407
												break
											end
										end
										if v2401 then
											nectar[v2401 .. "lastfield"] = v2400
											if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
										end
										if v2300(p376, v2398, Name, v2400) then
											return true
										end
									end
								end
							elseif t12.planters.method == "Cycles" and lastcycle then
								local cycles = t12.planters.cycles
								local v2409 = cycles["cycle" .. lastcycle]
								local v2410 = #p377
								local n62 = - 1
								for i_ = v2410, 1, - 1 do
									local v2413 = p377[i_]
									local Name = v2413.PotModel.Name
									if v2413.IsMine and not t161[Name] and (not v2409.ignoresmoking or not v2413.Puffshroom) and (not _isDisposablePlanter(v2413, Name) or (tonumber(v2413.GrowthPercent) or 0) >= 0.999) then
										v2349 = true
										if v2413.GrowthPercent ~= 1 and (not v2409.harvestatpercentage or not (v2409.harvestat <= v2413.GrowthPercent * 100)) and (not v2409.harvestaftertime or not cycles.started or not (v2409.timetoharvest * 3600 < os.time()- cycles.started)) then
											continue
										end
										local v2415 = v67(v2413.Pos)
										if v2300(p376, v2413, Name, v2415) then
											return true
										end
									end
								end
							elseif t12.planters.method == "Manual" then
								for i_ = 1, 3 do
									local v2417 = t12.planters.manual["planter" .. i_]
									if v2417.harvest then
										local planter = v2417.planter
										local v2419 = v2310(p377, planter)
										if not v2419 or t161[planter] or v2417.ignoresmoking and v2419.Puffshroom or _isDisposablePlanter(v2419, planter) and (tonumber(v2419.GrowthPercent) or 0) < 0.999 then
											continue
										end
										v2349 = true
										if v2419.GrowthPercent ~= 1 and (not v2417.harvestatpercentage or not (v2417.harvestat <= v2419.GrowthPercent * 100)) and (not v2417.harvestaftertime or not (v2417.timetoharvest <= v2419.GrowthPercent * t11.PlanterTypes[v2419.Type].MaxGrowth / 3600)) then
											continue
										end
										local v2420 = v67(v2419.Pos)
										t12.planters.manual["planter" .. i_].lastfield = v2420
										if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
										if v2300(p376, v2419, planter, v2420) then
											return true
										end
									end
								end
							end
						end
						local v2421, v2422, v2423 = ipairs(p377)
						for _, v in v2421, v2422, v2423 do
							if v.IsMine then
								n59 += 1
							end
						end
						if n59 < 3 then
							local v2426 = u60(ClientStatCache.Get, nil, {
								"Totals",
								"Purchases",
								"Eggs"
							})
							local t162 = {}
							if type(v2426) == "table" then
								for k in pairs(v2426) do
									if string.find(k, "Planter", 1, true) then
										t162[k] = true
									end
								end
							end
							-- Also detect planters currently owned in inventory (Eggs) even if not in Purchases
							local _curEggs = u60(ClientStatCache.Get, nil, "Eggs")
							if type(_curEggs) == "table" then
								for k, amt in pairs(_curEggs) do
									if type(amt) == "number" and amt > 0 and string.find(k, "Planter", 1, true) then
										t162[k] = true
									end
								end
							end
							-- Also detect planters currently planted on fields (even if missing from inventory)
							for _, _pv in ipairs(p377) do
								if _pv and _pv.IsMine then
									local _pk = _pv.Type or (_pv.PotModel and _pv.PotModel.Name and v2318(_pv.PotModel.Name))
									if _pk then
										t162[_pk] = true
									end
								end
							end
							-- Build auto-allowed table: all owned permanent planters + toggled limited-use planters
							local _limCfg = (t12.planters and t12.planters.nectar and t12.planters.nectar.limitedPlanters) or {}
							local _autoAllowed = {}
							if t20 and type(t20.planters) == "table" then
								for _pk, _pv in pairs(t20.planters) do
									local _dn = _pv and _pv.DisplayName
									if _dn and t162[_pk] then
										local _isLim = (_dn == "Paper Planter" or _dn == "Ticket Planter" or _dn == "Sticker Planter" or _dn == "Festive Planter")
										if not _isLim or _limCfg[_dn] == true then
											_autoAllowed[_dn] = true
										end
									end
								end
							end
							if _doQuestNectars and t30.planters[1] then
								local allowedplanters = (t12.autoquest.allowedplanters and next(t12.autoquest.allowedplanters)) and t12.autoquest.allowedplanters or _autoAllowed
								local v2433, v2434, v2435 = ipairs(t30.planters)
								for _, v in v2433, v2434, v2435 do
									if t12.autoquest.planters and v.Type == "Planter Items" then
										local v2438 = t20.items[v.Item]
										if not v2438 then
											continue
										end
										local v2439
										local v2440
										local v2441, v2442, v2443 = ipairs(v2438)
										local v2444 = geniter(v2441, v2442, v2443)
										while true do
											local v2445 = table.pack(v2444())
											if not v2445[1] then
												break
											end
											local v2446 = v2445[3]
											if v2446.DisplayName and (not allowedplanters[v2446.DisplayName] or not t162[v2446.Name] or v2310(p377, v2446.DisplayName)) then
												continue
											end
											v2439, v2440 = v2321(p377, v2446.Fields, v2446.Name, allowedplanters, t162)
											if v2439 then
												break
											end
										end
										if not v2439 then
											continue
										end
										local v2447 = v2306(p376, v2439, v2440, v.Title .. ": " .. v.Item)
										if p376.cancelled then
											return true
										end
										if not v2447 then
											continue
										end
										p377 = v2313()
										if p377 then
											continue
										end
										return
									end
									if v.Type == "Planter Tokens" then
										local Planter = v.Planter
										local v2449 = Planter and v2318(Planter)
										if v2449 and (not allowedplanters[Planter] or not t162[v2449] or v2310(p377, Planter)) then
											continue
										end
										local v2450 = v2449 and Planter
										local Field = v.Field
										if not v2450 or not Field then
											v2450, Field = v2321(p377, v.Field and {v.Field}, v2449, allowedplanters, t162)
										end
										if not v2450 or not Field then
											continue
										end
										local v2452 = v2306(p376, v2450, Field, v.Title .. ": Tokens")
										if p376.cancelled then
											return true
										end
										if not v2452 then
											continue
										end
										p377 = v2313()
										if p377 then
											continue
										end
										return
									end
									if v.Type == "Planter Nectar" then
										local v2453 = string.lower(v.NectarType)
										local v2454 = t20[v2453]
										local v2455 = v.Progress[3]- v.Progress[2]
										local n63 = 0
										local v2457, v2458, v2459 = ipairs(p377)
										for _, v2 in v2457, v2458, v2459 do
											if v2.IsMine and table.find(v2454, v67(v2.Pos)) then
												local pInfo = v2.Type and t20.planters[v2.Type]
												local mult = (pInfo and pInfo.NectarTypes and pInfo.NectarTypes[v2453]) or 1
												n63 += mult
											end
										end
										local _qBl = t12.planters and t12.planters.nectar and t12.planters.nectar.blacklistedfields
										while n63 * 3600 < v2455 do
											local n64 = 0
											local v2463
											local v2464
											local v2465, v2466, v2467 = ipairs(v2454)
											for _, v2 in v2465, v2466, v2467 do
												if t13[v2] and (not _qBl or not _qBl[v2]) then
													local v2470
													local v2471, v2472, v2473 = ipairs(p377)
													local v2474 = geniter(v2471, v2472, v2473)
													while true do
														local v2475 = table.pack(v2474())
														if not v2475[1] then
															break
														end
														local v2476 = v2475[3]
														if v2476.IsMine and v67(v2476.Pos) == v2 then
															v2470 = true
															break
														end
													end
													if not v2470 then
														local v2477, v2478, v2479 = pairs(t20.planters)
														for k, v3 in v2477, v2478, v2479 do
															local DisplayName = v3.DisplayName
															if allowedplanters[DisplayName] and t162[k] then
																if not v2310(p377, DisplayName) then
																	local v2483 = v3.NectarTypes[v2453] or 0
																	local v2484 = v3.GrowthFields[v2] or 0
																	if n64 < v2483 + v2484 then
																		n64 = v2483 + v2484
																		v2463 = DisplayName
																		v2464 = v2
																	end
																end
															end
														end
													end
												end
											end
											if not v2463 then
												break
											end
											local v2485 = v2306(p376, v2463, v2464, v.Title .. ": " .. v.NectarType)
											if p376.cancelled then
												return true
											end
											if not v2485 then
												break
											end
											local pKey = v2318(v2463)
											local pInfo = pKey and t20.planters[pKey]
											n63 += (pInfo and pInfo.NectarTypes and pInfo.NectarTypes[v2453]) or 1
											p377 = v2313()
											if p377 then
												continue
											end
											return
										end
									end
								end
							end
							if t12.planters.enabled then
								if t12.planters.method == "Nectar" then
									local nectar = t12.planters.nectar
									local allowedplanters = _autoAllowed
									local n65 = 0
									local exitTo
									while true do
										if not (n65 < 4) then
											exitTo = 1
											break
										end
										local t163 = {}
										n65 += 1
										local _mainField = nectar.maxmainfield and t12.autofarm and t12.autofarm.field1 or nil
										local _mainTarget = math.clamp(tonumber(nectar.maxmainfieldtarget) or 23.5, 20, 24)
										local _mainNectar
										local _mainFieldBusy = false
										local _mainFieldValid = false
										local _anyOtherBelowMin = false
										if _mainField and t13[_mainField] and (not nectar.blacklistedfields or not nectar.blacklistedfields[_mainField]) then
											for _, _nName in ipairs({"comforting", "motivating", "satisfying", "refreshing", "invigorating"}) do
												if nectar[_nName] and t20[_nName] and table.find(t20[_nName], _mainField) then
													_mainNectar = _nName
													_mainFieldValid = true
													break
												end
											end
										end
										if _mainFieldValid then
											for _, _pl in ipairs(p377) do
												if _pl.IsMine and v67(_pl.Pos) == _mainField then
													_mainFieldBusy = true
													break
												end
											end
										end
										local _mainHrs = 0
										local _scanList = {}
										local v2491, v2492, v2493 = ipairs({
											"Comforting",
											"Motivating",
											"Satisfying",
											"Refreshing",
											"Invigorating"
										})
										for _, v in v2491, v2492, v2493 do
											local v2496 = string.lower(v)
											if nectar[v2496] then
												local n66 = 0
												local v2498, v2499, v2500 = ipairs(p377)
												for _, v2 in v2498, v2499, v2500 do
													if v2.IsMine and table.find(t20[v2496], v67(v2.Pos)) then
														n66 += 1
													end
												end
												local okTile, v2503 = pcall(u60, BuffTile.GetBuffTile, v .. " Nectar")
												local BG = okTile and v2503 and v2503.Obj and v2503.Obj:FindFirstChild("BG")
												local Bar = BG and BG:FindFirstChild("Bar")
												local v2505 = Bar and (Bar.Size.Y.Scale * 24) or 0
												local _minHrs = tonumber(nectar[v2496 .. "min"]) or 0
												if v2496 == _mainNectar then
													_mainHrs = v2505
												elseif v2505 < _minHrs then
													_anyOtherBelowMin = true
												end
												table.insert(_scanList, {
													name = v2496,
													nectar = v2505,
													p = tonumber(nectar[v2496 .. "p"]) or 5,
													count = n66,
													minHrs = _minHrs
												})
											end
										end
										local _questNectarSet = {}
										if (nectar.questNectarHighPrio or (t12.autoquest.enabled and t12.autoquest.nectars)) and t30 and type(t30.planters) == "table" then
											for _, qpl in ipairs(t30.planters) do
												if qpl and qpl.Type == "Planter Nectar" and type(qpl.NectarType) == "string" then
													_questNectarSet[string.lower(qpl.NectarType)] = true
												end
											end
										end
										local _mainHealthy = _mainHrs >= 18
										local _boostOthersFull = math.clamp(tonumber(nectar.boostothersfull) or 22, 16, 24)
										local _boostTarget = nil
										local _boostTargetHrs = math.huge
										if #_scanList >= 2 then
											for _, _it in ipairs(_scanList) do
												if nectar[_it.name .. "boost"] == true then
													local _itBoostLow = math.clamp(tonumber(nectar[_it.name .. "boostlow"]) or 2, 0.25, 16)
													if _it.nectar < _itBoostLow then
														local _otherCount = 0
														local _otherFullCount = 0
														for _, _oth in ipairs(_scanList) do
															if _oth.name ~= _it.name then
																_otherCount += 1
																if _oth.nectar >= _boostOthersFull then
																	_otherFullCount += 1
																end
															end
														end
														if _otherCount >= 1 and _otherFullCount == _otherCount and _it.nectar < _boostTargetHrs then
															_boostTarget = _it.name
															_boostTargetHrs = _it.nectar
														end
													end
												end
											end
										end
										for _, _it in ipairs(_scanList) do
											local _isQuestNectar = _questNectarSet[_it.name] == true
											local _isBoost3 = (_boostTarget ~= nil and _it.name == _boostTarget and not _isQuestNectar)
											local _isMain = _mainFieldValid and _it.name == _mainNectar
											local _effMin = _isMain and math.max(_it.minHrs, _mainTarget) or _it.minHrs
											local _preferMain = _isMain and not _mainFieldBusy and not _isQuestNectar and not (_boostTarget ~= nil and _it.name ~= _boostTarget)
											local _pinMain = _preferMain and (_it.nectar < _mainTarget or not _anyOtherBelowMin)
											local _isCrit = _mainFieldValid and _it.nectar < math.min(_it.minHrs, 4) and _it.nectar < _it.minHrs
											local _eligible
											local _tier
											if _isQuestNectar then
												_tier = -1
											elseif _isBoost3 then
												_tier = 0
											elseif _isCrit and (_mainHealthy or _isMain) then
												_tier = 1
											elseif _pinMain then
												_tier = 2
											elseif _it.nectar < _effMin then
												_tier = 3
											else
												_tier = 4
											end
											if _isBoost3 then
												_eligible = _it.count < 3
											elseif _isQuestNectar then
												_eligible = _it.count < 2
											elseif _isMain then
												if not _mainFieldBusy then
													_eligible = _pinMain or _it.count == 0
												else
													_eligible = _it.count == 1 and _it.nectar < _it.minHrs and _it.nectar <(_mainTarget - 3)
												end
											else
												_eligible = _it.count == 0 or (_it.count == 1 and _it.nectar < _it.minHrs)
											end
											if _eligible then
												local _entry = {
													name = _it.name,
													nectar = _it.nectar,
													p = _it.p,
													effMin = _effMin,
													preferMain = _preferMain,
													pinMain = _pinMain,
													boost3 = _isBoost3,
													tier = _tier
												}
												table.insert(t163, _entry)
												if _it.nectar < _effMin and (not _isMain or not _mainFieldBusy or _it.nectar <(_mainTarget - 3)) then
													table.insert(t163, _entry)
												end
											end
										end
										table.sort(t163, function(p378, p379)
											if p378.tier == -1 or p379.tier == -1 or p378.boost3 or p379.boost3 then
												if p378.tier ~= p379.tier then
													return p378.tier < p379.tier
												end
												return p378.nectar < p379.nectar
											end
											if _mainFieldValid then
												if p378.tier ~= p379.tier then
													return p378.tier < p379.tier
												end
												if p378.p ~= p379.p then
													return p378.p < p379.p
												end
												if p378.nectar ~= p379.nectar then
													return p378.nectar < p379.nectar
												end
												return p378.name < p379.name
											end
											local n67 = 0
											local n68 = 0
											if p378.nectar < p379.nectar then
												n67 += 1
											else
												n68 += 1
											end
											if p378.nectar <(p378.effMin or nectar[p378.name .. "min"]) then
												if p378.p < p379.p then
													n67 += 1
												else
													n68 += 1
												end
												n67 += 2
											end
											if p379.nectar <(p379.effMin or nectar[p379.name .. "min"]) then
												if p378.p < p379.p then
													n67 += 1
												else
													n68 += 1
												end
												n68 += 2
											end
											return n67 > n68
										end)
										local v2508, v2509, v2510 = ipairs(t163)
										local exitTo2
										for _, v in v2508, v2509, v2510 do
											local n69 = v.preferMain and - 1 or 0
											local v2515
											local v2516
											local name_3 = v.name
											local _candFields = v.preferMain and {_mainField} or t20[name_3]
											local _allowDegPasses = (v.boost3 and not v.preferMain and not nectar.ignorefielddeg) and {false, true} or {false}
											for _, _ignoreDegFallback in ipairs(_allowDegPasses) do
												local v2518, v2519, v2520 = ipairs(_candFields)
												for _, v2 in v2518, v2519, v2520 do
													if t13[v2] then
														local v2523
														local v2524, v2525, v2526 = ipairs(p377)
														local v2527 = geniter(v2524, v2525, v2526)
														while true do
															local v2528 = table.pack(v2527())
															if not v2528[1] then
																break
															end
															local v2529 = v2528[3]
															if v2529.IsMine and v67(v2529.Pos) == v2 then
																v2523 = true
																break
															end
														end
														if not v2523 and (_ignoreDegFallback or v.preferMain or nectar.ignorefielddeg or nectar[name_3 .. "lastfield"] ~= v2) and (not nectar.blacklistedfields or not nectar.blacklistedfields[v2]) then
															local v2530, v2531, v2532 = pairs(t20.planters)
															for k, v3 in v2530, v2531, v2532 do
																local DisplayName = v3.DisplayName
																if allowedplanters[DisplayName] and t162[k] and not v2310(p377, DisplayName) then
																	local v2536 = v3.NectarTypes[name_3] or 0
																	local v2537 = v3.GrowthFields[v2] or 0
																	if n69 < v2536 + v2537 then
																		n69 = v2536 + v2537
																		v2515 = DisplayName
																		v2516 = v2
																	end
																end
															end
														end
													end
												end
												if v2515 then
													break
												end
											end
											if v2515 then
												local v2538 = v2306(p376, v2515, v2516, v.boost3 and (name_3 .. " 3x") or name_3)
												if p376.cancelled then
													exitTo2 = 1
													break
												elseif v2538 then
													exitTo2 = 2
													break
												end
											end
										end
										if exitTo2 == 1 then
											exitTo = 2
											break
										end
										if exitTo2 == 2 then
											p377 = v2313()
											if p377 then
												continue
											end
										else
											break
										end
										break
									end
									if exitTo ~= 1 then
										if exitTo == 2 then
											return true
										end
										return
									end
								elseif t12.planters.method == "Cycles" and (lastcycle or #p377 < 3) then
									local cycles = t12.planters.cycles
									local v2540 = lastcycle and cycles["cycle" .. lastcycle] or cycles["cycle" .. cycles.lastcycle]
									for i_ = 1, 3 do
										local v2542 = v2540["planter" .. i_]
										local planter = v2542.planter
										if planter ~= "None" and t162[v2318(planter)] and not v2310(p377, planter) then
											local field = v2542.field
											if not field or field == "None" or not t13[field] then
												continue
											end
											local v2545
											local v2546, v2547, v2548 = ipairs(p377)
											for _, v in v2546, v2547, v2548 do
												if v.IsMine and v67(v.Pos) == field then
													v2545 = true
													break
												end
											end
											if v2545 then
												continue
											end
											local v2551 = v2306(p376, planter, field)
											if p376.cancelled then
												return true
											end
											if not v2551 then
												continue
											end
											if lastcycle then
												cycles.lastcycle = lastcycle
											end
											cycles.started = os.time()
											if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
											p377 = v2313()
											if p377 then
												continue
											end
											return
										end
									end
								elseif t12.planters.method == "Manual" then
									for i_ = 1, 3 do
										local v2553 = t12.planters.manual["planter" .. i_]
										local planter = v2553.planter
										if v2553.plant and t162[v2318(planter)] and not v2310(p377, planter) then
											local field1 = v2553.field1
											if v2553.lastfield == v2553.field1 and v2553.field2 ~= "None" then
												field1 = v2553.field2
											elseif v2553.lastfield ~= v2553.field2 or v2553.field3 == "None" then
												if v2553.lastfield == v2553.field3 and v2553.field4 ~= "None" then
													field1 = v2553.field4
												end
											else
												field1 = v2553.field3
											end
											if not field1 or field1 == "None" or not t13[field1] then
												continue
											end
											local v2556
											local v2557, v2558, v2559 = ipairs(p377)
											for _, v in v2557, v2558, v2559 do
												if v.IsMine and v67(v.Pos) == field1 then
													v2556 = true
													break
												end
											end
											if v2556 then
												continue
											end
											local _plantedManual = v2306(p376, planter, field1)
											if p376.cancelled then
												return true
											end
											if not _plantedManual then
												continue
											end
											p377 = v2313()
											if p377 then
												continue
											end
											return
										end
									end
								end
							end
						end
						u2299 = os.clock() +(v2349 and 1 or 300)
					end
					t3.planters = function()
						u2299 = nil
						t1:Cancel("planters", t12.planters.enabled or t12.autoquest.planters or t12.autoquest.nectars, t1.task1, "cancelled", true)
						t1:Cancel("planterfield", t12.planters.enabled and (t12.planters.method == "Nectar" and t12.planters.nectar.farmfield or t12.planters.method == "Manual" and t12.planters.manual.farmfield), t1.task1, "cancelled", true)
					end
