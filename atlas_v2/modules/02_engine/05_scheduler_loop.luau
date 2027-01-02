-- [AtlasV2 Module] 02_engine/05_scheduler_loop.luau
-- Domain: engine | Orig Lines: 22127-22285 | Main priority scheduler loop with AtlasV2.Scheduler error isolation & circuit breaker
					local v1450 = t1
					while RunService.Heartbeat:Wait() do
						v1450.status = nil
						if u27 and not (t18 and t18._stopped) and not _G._AtlasStopped and autofarm.enabled then
							if Humanoid.Health == 0 then
								if t18 then
									t18._inAntChallenge = false
									t18._lastInAntAt = nil
								end
								LocalPlayer.CharacterAdded:Wait()
								wait(1)
								continue
							end
							table.clear(v1450.context)
							local _hrpPosAnt = HumanoidRootPart and HumanoidRootPart.Position
							local _nowAnt = os.clock()
							local _antToy = workspace:FindFirstChild("Toys") and workspace.Toys:FindFirstChild("Ant Challenge")
							local _antBusyVal = (_antToy and _antToy:FindFirstChild("Busy") and _antToy.Busy.Value == true) or false
							local _inAntBoundsNow = (_hrpPosAnt ~= nil and v1191 ~= nil and v1192 ~= nil
								and _hrpPosAnt.X >= v1191.X and _hrpPosAnt.X <= v1192.X
								and _hrpPosAnt.Y >= v1191.Y and _hrpPosAnt.Y <= v1192.Y
								and _hrpPosAnt.Z >= v1191.Z and _hrpPosAnt.Z <= v1192.Z) or false
							if _inAntBoundsNow then
								if t18 then t18._lastInAntAt = _nowAnt end
							end
							local _antGrace = (not _inAntBoundsNow)
								and t18 and t18._inAntChallenge == true
								and _antBusyVal
								and (_hrpPosAnt ~= nil and _hrpPosAnt.Z > 556)
								and (t18._lastInAntAt ~= nil and (_nowAnt - t18._lastInAntAt) < 0.75)
							if not _inAntBoundsNow and not _antGrace and t18 and t18._inAntChallenge then
								t18._inAntChallenge = false
								t18._lastInAntAt = nil
							end
							local _antLocked = _inAntBoundsNow or _antGrace
							if not _antLocked then
								local _pl16 = _G.AtlasPriorityLoot
								if _G._AtlasSuperLootLock then
									task.wait(0.08)
									continue
								end
								if _pl16 and _pl16.enabled and _pl16.enabled() and Humanoid.Health > 0 and not CameraTools.PlayerFrozen then
									local okPl, didPl = pcall(_pl16.run, v1450.context)
									if okPl and didPl then
										continue
									end
								end
								local _b16 = _G.AtlasBlender16
								if _b16 and _b16.isBusy and _b16.isBusy() then
									task.wait(0.08)
									continue
								end
								if _b16 and _b16.needsTrip and _b16.needsTrip() then
									_b16.runCycle(v1450.context)
									continue
								end
								local _ml16 = _G.AtlasMapLoot
								if _ml16 and _ml16.busy then
									task.wait(0.1)
									continue
								end
								if _ml16 and _ml16.run and t12.toys and t12.toys.maploot and Humanoid.Health > 0 and not CameraTools.PlayerFrozen then
									local okMl, didMl = pcall(_ml16.run, v1450.context)
									if okMl and didMl then
										continue
									end
								end
							end
							local name_3
							for _, v in ipairs(v1450.queue) do
								if not t12 then
									return
								end
								if not u27 or (t18 and t18._stopped) or _G._AtlasStopped then
									v1450.task1 = nil
									v1450.task2 = nil
									break
								end
								if _antLocked and v.name ~= "menus" then
									continue
								end
								if v.taskname and not v1450.tasks[v.taskname] or CameraTools.PlayerFrozen and v.name ~= "menus" then
									continue
								end
								if v.skipconditions then
									local v1454
									for _, skipcondition in ipairs(v.skipconditions) do
										if v1450.context[skipcondition] then
											v1454 = true
											break
										end
									end
									if v1454 then
										continue
									end
								end
								v1450.context.cancelled = nil
								v1450.task2 = nil
								v1450.task1 = v
								local ok, result = AtlasV2.Scheduler.run(v.name, v.fn, v1450.context)
								v1450.status = nil
								if not u27 or (t18 and t18._stopped) or _G._AtlasStopped then
									v1450.task1 = nil
									v1450.task2 = nil
									break
								end
								if ok and result then
									if result == "farm" then
										name_3 = v.name
									end
									break
								end
								if not ok and t6 then
									t6.error(result)
									if u37 then
										n1 += 1
										t9:Add(n1, function()
											u37:Send(HttpService:JSONEncode({
												type = "error",
												message = result,
												task = v.name,
												v = built
											}))
										end)
									end
								end
							end
							if name_3 and u27 and not (t18 and t18._stopped) and not _G._AtlasStopped then
								local _pFarmCtx = (name_3 == "planterfield" and t18 and t18._planterFarmCtx) or nil
								v143(name_3, _pFarmCtx)
							end
						elseif u27 and not (t18 and t18._stopped) and not _G._AtlasStopped and Humanoid.Health > 0 and not CameraTools.PlayerFrozen and (
							(t12.snowflakes and t12.snowflakes.enabled and v1450.tasks.snowflakes)
							or (_G.AtlasStarStickerRoller and _G.AtlasStarStickerRoller.active and v1450.tasks.starsticker)
						) then
							table.clear(v1450.context)
							local wantTask = (_G.AtlasStarStickerRoller and _G.AtlasStarStickerRoller.active and v1450.tasks.starsticker) and "starsticker" or "snowflakes"
							local targetEntry
							for _, v in ipairs(v1450.queue) do
								if v.name == wantTask then
									targetEntry = v
									break
								end
							end
							if targetEntry then
								v1450.context.cancelled = nil
								v1450.task2 = nil
								v1450.task1 = targetEntry
								local ok, result = AtlasV2.Scheduler.run(wantTask, targetEntry.fn, v1450.context)
								v1450.status = nil
								if not ok and t6 then
									t6.error(result)
								end
							end
						elseif u27 and _G.AtlasBlender16 and t12.options and t12.options.blender
							and Humanoid.Health > 0 and not CameraTools.PlayerFrozen
							and _G.AtlasBlender16.needsTrip and _G.AtlasBlender16.needsTrip() then
							_G.AtlasBlender16.runCycle({standalone = true})
						elseif u27 and t3.blender and t3.blender.run and t12.toys.enabled and t12.toys.autoblender
							and Humanoid.Health > 0 and not CameraTools.PlayerFrozen then
							t3.blender.run({standalone = true})
						end
					end
				end)
