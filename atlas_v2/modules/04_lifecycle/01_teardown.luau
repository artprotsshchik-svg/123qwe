-- [AtlasV2 Module] 04_lifecycle/01_teardown.luau
-- Domain: lifecycle | Orig Lines: 44513-44637 | ScreenGui.Destroying integrated with AtlasV2.Lifecycle.shutdown
				ScreenGui.Destroying:Once(function()
					_AtlasCore.Active = false
					u27 = nil
					if t1 and t1.CancelAll then
						t1:CancelAll()
					elseif t1 and t1.context then
						t1.context.cancelled = true
						t1.context.cancelled2 = true
					end
					if u80 then pcall(u80, false) end
					if u79 then pcall(u79, false) end
					if Humanoid and Humanoid.Parent then
						pcall(Humanoid.Move, Humanoid, Vector3.zero, false)
						if HumanoidRootPart and HumanoidRootPart.Parent then
							pcall(Humanoid.MoveTo, Humanoid, HumanoidRootPart.Position)
						end
					end
					if HumanoidRootPart and HumanoidRootPart.Parent then
						local now2 = os.clock()
						while HumanoidRootPart.Parent and HumanoidRootPart.AssemblyLinearVelocity.Magnitude > 0.1 and (os.clock() - now2) < 1.2 do
							RunService.Heartbeat:Wait()
						end
					end
					if t10 and t10.DisconnectAll then
						t10:DisconnectAll()
					end
					if t9 and t9.CancelAll then
						t9:CancelAll()
					end
					_AtlasCore.RunCleanup()
					if AtlasV2 and AtlasV2.Lifecycle and AtlasV2.Lifecycle.shutdown then
						pcall(AtlasV2.Lifecycle.shutdown, "destroy")
					end
					if t4 then
						for k in t4 do
							_AtlasCore.SafeRestore(k)
						end
					end
					if t7 then
						for _, v in t7 do
							pcall(function() if v and v.Destroy then v:Destroy() end end)
						end
					end
					if _G._AtlasReleaseBodyGyro then
						pcall(_G._AtlasReleaseBodyGyro, true)
					end
					if u109 then
						pcall(function() u109:Destroy() end)
						u109 = nil
					end
					if Humanoid and Humanoid.Parent then
						pcall(function() Humanoid.AutoRotate = true end)
					end
					_G.loading = nil
					_G.AtlasStopTasks = nil
					_G.AtlasFullStop = nil
					_G._AtlasRegisterCleanup = nil
					_G._AtlasWaitWhile = nil
					_G._AtlasHandleLobFX = nil
					_G._AtlasTrackLobPart = nil
					_G._AtlasEnsureLobTracker = nil
					_G._AtlasLobPlanner = nil
					_G._AtlasLobReject = nil
					_G._AtlasCollectedParts = nil
					_G._AtlasHideCollectedPart = nil
					_G._AtlasPuffLootIconMap = nil
					_G._AtlasPuffStickerNames = nil
					_G._AtlasPuffStickerIdMap = nil
					if t18 and type(t18) == "table" then
						pcall(table.clear, t18)
					end
					if _AtlasCore and type(_AtlasCore.ModuleCache) == "table" then
						pcall(table.clear, _AtlasCore.ModuleCache)
					end
					t24 = nil
					u129 = nil
					t11 = nil
					u60 = nil
					t12 = nil
					t2 = nil
					t10 = nil
					t9 = nil
					t3 = nil
					u32 = nil
					u43 = nil
					u68 = nil
					u69 = nil
					u126 = nil
					t14 = nil
					t15 = nil
					t28 = nil
					t29 = nil
					handlers = nil
					u130 = nil
					t27 = nil
					t25 = nil
					u33 = nil
					u110 = nil
					t30 = nil
					u111 = nil
					u112 = nil
					u2118 = nil
					u144 = nil
					u2117 = nil
					u113 = nil
					t21 = nil
					u81 = nil
					u114 = nil
					u34 = nil
					u115 = nil
					u140 = nil
					u35 = nil
					u79 = nil
					u80 = nil
					t8 = nil
					t13 = nil
					t26 = nil
					u138 = nil
					t20 = nil
					t1 = nil
					t18 = nil
					t19 = nil
					n1 = nil
					u37 = nil
					u116 = nil
					_G.atlas = nil
					do
						local _gDrop = {}
						for gk in _G do
							if type(gk) == "string" and (string.sub(gk, 1, 5) == "Atlas" or string.sub(gk, 1, 6) == "_Atlas") then
								_gDrop[#_gDrop + 1] = gk
							end
						end
						for i_ = 1, #_gDrop do
							_G[_gDrop[i_]] = nil
						end
					end
				end)
