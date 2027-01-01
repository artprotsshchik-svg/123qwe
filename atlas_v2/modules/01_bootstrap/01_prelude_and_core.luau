-- [AtlasV2 Module] 01_bootstrap/01_prelude_and_core.luau
-- Domain: bootstrap | Orig Lines: 3-695 | geniter, upvalue table, _AtlasCore bridged to AtlasV2, t1 scheduler, logger, ScreenGui
local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)
		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end
	return function()
		local r = table.pack(f(s, c))
		if r[1] == nil then
			return false
		end
		c = r[1]
		return true, table.unpack(r, 1, r.n)
	end
end
local data_ = data
local type_ = type
local CFrame_ = CFrame
local mutation_ = mutation
local task_ = task
local name_ = name
local wait, instanceNew, spawn, v13, ReplicatedStorage, UserInputService, TweenService, HttpService, TextService, RunService
local Lighting, Players, LocalPlayer, t1, t2, t3, t4, u27, now, Value
local Value2, u31, u32, u33, u34, u35, n1, u37, ScreenGui, t5
local t6, t7, u42, u43, t8, Character, Humanoid, HumanoidRootPart, v48, v49
local v50, t9, t10, t11, ClientStatCache, ClientMonsterTools, CheckForNearbyHarvestablePlanters, ButtonText, Value3, Events
local u60, t12, u62, v63, Position, u65, t13, v67, u68, u69
local t14, t15, t16, v73, t17, t18, t19, v77, t20, u79
local u80, u81, t21, t22, vector2, vector22, vector23, vector24, tweenInfo, u89
local u90, u91, t23, color3, color32, color33, color34, ImageLabel, v98, color35
local v100, Frame, BuffTile, t27, v132, v133, _AtlasCore
do
	local Instance_ = Instance
	wait = task_ and task_.wait
	instanceNew = Instance_ and Instance_.new
	local delay = task_ and task_.delay
	spawn = task_ and task_.spawn
	local cancel = task_ and task_.cancel
	local fromMatrix = CFrame_ and CFrame_.fromMatrix
	local cFrameNew = CFrame_ and CFrame_.new
	local t24, u108, u109, u110, u111, u112, u113, u114, u115, u116
	local t25, name_2, vector3, t26, v122, v123, v124, v125, u126
	local handlers, u129, u130, v131, u134, t28, t29
	local v137, u138, t30, u140, v141, v142, v143, u144
	do
		local lookAt = CFrame_ and CFrame_.lookAt
		local Color = task_ and task_.Color
		local Zone = task_ and task_.Zone
		local Type = task_ and task_.Type
		while not game:IsLoaded() do
			wait()
		end
		v13 = function(p1)
			local svc = game:GetService(p1)
			return cloneref and cloneref(svc) or svc
		end
		_AtlasCore = {
			Active = true,
			CleanupHooks = {},
			ModuleCache = {},
			SafeService = v13,
			WaitWhile = function(condFn, timeout)
				local rs = RunService or v13("RunService")
				local limit = os.clock() + (tonumber(timeout) or 2)
				while condFn() do
					if not _AtlasCore.Active or os.clock() >= limit then
						return false
					end
					rs.Heartbeat:Wait()
				end
				return true
			end,
			SafeRequire = function(mod)
				if mod == nil then return nil end
				local cached = _AtlasCore.ModuleCache[mod]
				if cached ~= nil then
					return cached ~= false and cached or nil
				end
				local ok, res = pcall(require, mod)
				if ok and res ~= nil then
					_AtlasCore.ModuleCache[mod] = res
					return res
				end
				_AtlasCore.ModuleCache[mod] = false
				return nil
			end,
			SafeConnFn = function(sig)
				if not sig or not getconnections then return nil end
				local ok, conns = pcall(getconnections, sig)
				if ok and type(conns) == "table" and conns[1] then
					return conns[1].Function
				end
				return nil
			end,
			SafeRestore = function(fn)
				if not fn or not restorefunction then return end
				pcall(restorefunction, fn)
			end,
			RegisterCleanup = function(fn)
				if type(fn) == "function" then
					if AtlasV2 and AtlasV2.Lifecycle then
						AtlasV2.Lifecycle.add(fn, "legacy_cleanup")
					else
						table.insert(_AtlasCore.CleanupHooks, fn)
					end
				end
			end,
			RunCleanup = function()
				for i = #_AtlasCore.CleanupHooks, 1, -1 do
					local fn = _AtlasCore.CleanupHooks[i]
					_AtlasCore.CleanupHooks[i] = nil
					pcall(fn)
				end
				if AtlasV2 and AtlasV2.Lifecycle then
					AtlasV2.Lifecycle.shutdown("cleanup")
				end
			end,
		}
		_G._AtlasRegisterCleanup = _AtlasCore.RegisterCleanup
		_G._AtlasWaitWhile = _AtlasCore.WaitWhile
		v13("VirtualInputManager")
		ReplicatedStorage = v13("ReplicatedStorage")
		UserInputService = v13("UserInputService")
		local TeleportService = v13("TeleportService")
		TweenService = v13("TweenService")
		HttpService = v13("HttpService")
		local VirtualUser = v13("VirtualUser")
		local v151
		do
			TextService = v13("TextService")
			local StarterGui = v13("StarterGui")
			RunService = v13("RunService")
			Lighting = v13("Lighting")
			Players = v13("Players")
			LocalPlayer = Players.LocalPlayer
			while not LocalPlayer.PlayerGui:FindFirstChild("LoadingScreenGui") or LocalPlayer.PlayerGui.LoadingScreenGui.LoadingMessage.Visible do
				RunService.Heartbeat:Wait()
			end
			v151 = function(p2, p3)
				if p2 ~= "rewrite.lua" then
					if p3 then
						return ""
					end
					return _G.weburl and _G.weburl .. "/" .. p2 or "https://chris12089.github.io/atlas/" .. p2
				end
				return _G.githuburl and _G.githuburl .. "/" .. p2 or "https://raw.githubusercontent.com/Chris12089/atlasbss/main/" .. p2
			end
			t1 = {
				queue = {},
				fallback = {},
				context = {},
				tasks = {},
				priority = {},
				lastpriority = 0,
				Add = function(p4, p5, p6, p7, p8, p9)
					local v153 = p7 and "fallback"
					v153 = v153 or "queue"
					local lastpriority = p4.lastpriority + 1
					p4.priority[p5] = lastpriority
					p4.lastpriority = lastpriority
					table.insert(p4[v153], {
						name = p5,
						taskname = p8,
						skipconditions = p9,
						priority = lastpriority,
						fn = p6
					})
					table.sort(p4[v153], function(p10, p11)
						return p10.priority < p11.priority
					end)
					if AtlasV2 and AtlasV2.EventBus then AtlasV2.EventBus.emit("task:registered", p5, lastpriority) end
				end,
				Cancel = function(p12, p13, p14, p15, p16, p17)
					if p17 then
						p12.tasks[p13] = p14 or nil
					end
					if p15 and not p12.context[p16] and (p14 and p12.priority[p13] <= p15.priority or not p14 and p15.name == p13 and p12.priority[p13] == p15.priority) then
						p12.context[p16] = true
					end
				end,
				CancelAll = function(p12)
					if type(p12.context) == "table" then
						p12.context.cancelled = true
						p12.context.cancelled2 = true
					end
					if type(p12.tasks) == "table" then
						table.clear(p12.tasks)
					end
					p12.task1 = nil
					p12.task2 = nil
				end
			}
			t24 = {
				MinigameLayer = LocalPlayer.PlayerGui.ScreenGui.MinigameLayer,
				Dialog = LocalPlayer.PlayerGui.ScreenGui.NPC
			}
			t2 = {}
			t3 = {}
			t4 = {}
			u27 = nil
			now = nil
			Value = nil
			u108 = nil
			Value2 = nil
			u31 = nil
			u109 = nil
			u32 = nil
			u33 = nil
			u110 = nil
			u111 = nil
			u112 = nil
			u113 = nil
			u114 = nil
			u34 = nil
			u115 = nil
			u35 = nil
			n1 = 0
			u37 = nil
			u116 = nil
			if _G.atlas then
				_G.atlas:Destroy()
				local now2 = os.clock()
				while _G.atlas and os.clock()- now2 < 3 do
					RunService.Heartbeat:Wait()
				end
			end
			ScreenGui = instanceNew("ScreenGui")
			ScreenGui.DisplayOrder = - 1
			ScreenGui.ScreenInsets = Enum.ScreenInsets.None
			ScreenGui.Parent = gethui and gethui() or v13("CoreGui")
			_G.atlas = ScreenGui
			t5 = {}
			t6 = {}
			t7 = {}
			u42 = nil
			local u156
			local u156Anchor
			u43 = function(p18, p19, pAnchor)
				local msgText = tostring(p19 == nil and "" or p19)
				if pAnchor and u156 and u156.Parent and u156Anchor == pAnchor then
					u156:Destroy()
					u156 = nil
					u156Anchor = nil
					return
				end
				if u156 then
					u156:Destroy()
					u156 = nil
					u156Anchor = nil
				end
				local v157, v158 = string.gsub(msgText, "\n", " ")
				t6.log(p18 .. ":", v157)
				if pAnchor and typeof(pAnchor) == "Instance" and pAnchor:IsA("GuiObject") then
					local tipW = 280
					local card = instanceNew("Frame")
					card.Name = "AtlasTooltip"
					card.BackgroundColor3 = Color3.fromRGB(18, 21, 30)
					card.BackgroundTransparency = 0.06
					card.BorderSizePixel = 0
					card.AutomaticSize = Enum.AutomaticSize.Y
					card.Size = UDim2.fromOffset(tipW, 0)
					card.ZIndex = 500
					card.ClipsDescendants = false
					local corner = instanceNew("UICorner")
					corner.CornerRadius = UDim.new(0, 6)
					corner.Parent = card
					local stroke = instanceNew("UIStroke")
					stroke.Color = Color3.fromRGB(108, 122, 166)
					stroke.Transparency = 0.35
					stroke.Thickness = 1
					stroke.Parent = card
					local pad = instanceNew("UIPadding")
					pad.PaddingTop = UDim.new(0, 7)
					pad.PaddingBottom = UDim.new(0, 7)
					pad.PaddingLeft = UDim.new(0, 9)
					pad.PaddingRight = UDim.new(0, 9)
					pad.Parent = card
					local layout = instanceNew("UIListLayout")
					layout.SortOrder = Enum.SortOrder.LayoutOrder
					layout.Padding = UDim.new(0, 3)
					layout.Parent = card
					local titleLbl = instanceNew("TextLabel")
					titleLbl.BackgroundTransparency = 1
					titleLbl.Font = Enum.Font.GothamBold
					titleLbl.TextColor3 = Color3.fromRGB(240, 244, 255)
					titleLbl.TextSize = 13
					titleLbl.TextWrapped = true
					titleLbl.TextXAlignment = Enum.TextXAlignment.Left
					titleLbl.AutomaticSize = Enum.AutomaticSize.Y
					titleLbl.Size = UDim2.new(1, 0, 0, 0)
					titleLbl.LayoutOrder = 1
					titleLbl.ZIndex = 501
					titleLbl.Text = tostring(p18)
					titleLbl.Parent = card
					local bodyLbl = instanceNew("TextLabel")
					bodyLbl.BackgroundTransparency = 1
					bodyLbl.Font = Enum.Font.Gotham
					bodyLbl.TextColor3 = Color3.fromRGB(210, 218, 236)
					bodyLbl.TextSize = 12
					bodyLbl.TextWrapped = true
					bodyLbl.TextXAlignment = Enum.TextXAlignment.Left
					bodyLbl.AutomaticSize = Enum.AutomaticSize.Y
					bodyLbl.Size = UDim2.new(1, 0, 0, 0)
					bodyLbl.LayoutOrder = 2
					bodyLbl.ZIndex = 501
					bodyLbl.Text = msgText
					bodyLbl.Parent = card
					local function positionCard()
						if not card.Parent or not pAnchor.Parent then return end
						local uiScale = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(ScreenGui)) or 1
						if not uiScale or uiScale <= 0 then uiScale = 1 end
						local guiOrigin = ScreenGui.AbsolutePosition
						local viewSize = ScreenGui.AbsoluteSize / uiScale
						local ax = (pAnchor.AbsolutePosition.X - guiOrigin.X) / uiScale
						local ay = (pAnchor.AbsolutePosition.Y - guiOrigin.Y) / uiScale
						local aw = pAnchor.AbsoluteSize.X / uiScale
						local ah = pAnchor.AbsoluteSize.Y / uiScale
						local estH = (card.AbsoluteSize.Y > 0) and (card.AbsoluteSize.Y / uiScale) or (36 + (v158 + 1) * 16)
						local tx = ax + aw + 8
						if tx + tipW > viewSize.X - 8 then
							tx = ax - tipW - 8
						end
						tx = math.clamp(tx, 8, math.max(8, viewSize.X - tipW - 8))
						local ty = math.clamp(ay + ah * 0.5 - estH * 0.5, 8, math.max(8, viewSize.Y - estH - 8))
						card.Position = UDim2.fromOffset(tx, ty)
					end
					u156 = card
					u156Anchor = pAnchor
					card.Parent = ScreenGui
					positionCard()
					task.defer(positionCard)
					task.delay(7, function()
						if card and card.Parent then
							card:Destroy()
						end
						if u156 == card then
							u156 = nil
							u156Anchor = nil
						end
					end)
					return
				end
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.AnchorPoint = Vector2.new(1, 1)
				ImageLabel2.SliceCenter = Rect.new(512, 512, 512, 512)
				ImageLabel2.ScaleType = Enum.ScaleType.Slice
				ImageLabel2.Image = "rbxassetid://11942813307"
				ImageLabel2.ImageColor3 = Color3.fromRGB(1, 1, 1)
				ImageLabel2.ImageTransparency = 0.3
				ImageLabel2.Position = UDim2.new(1, - 8, 1, - 8)
				ImageLabel2.Size = UDim2.fromOffset(v158 >= 2 and 270 or 250, v158 >= 2 and 80 or 60)
				local UIPadding = instanceNew("UIPadding")
				UIPadding.PaddingLeft = UDim.new(0, 7)
				UIPadding.Parent = ImageLabel2
				local TextLabel = instanceNew("TextLabel")
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.TextColor3 = Color3.new(1, 1, 1)
				TextLabel.TextSize = 14
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Text = p18
				TextLabel.Position = UDim2.fromOffset(10, v158 > 0 and 7.5 or 10)
				TextLabel.Size = UDim2.fromOffset(230, 20)
				TextLabel.Parent = ImageLabel2
				local TextLabel2 = instanceNew("TextLabel")
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Font = Enum.Font.GothamMedium
				TextLabel2.TextColor3 = Color3.new(1, 1, 1)
				TextLabel2.TextSize = 13
				TextLabel2.TextWrapped = true
				TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel2.Text = msgText
				TextLabel2.Position = UDim2.fromOffset(10, v158 >= 2 and 37.5 or v158 == 1 and 27.5 or 30)
				TextLabel2.Size = UDim2.fromOffset(230, 20)
				TextLabel2.Parent = ImageLabel2
				u156 = ImageLabel2
				u156Anchor = nil
				ImageLabel2.Parent = ScreenGui
				delay(4, function()
					if ImageLabel2 and ImageLabel2.Parent then
						ImageLabel2:Destroy()
					end
					if u156 == ImageLabel2 then
						u156 = nil
					end
				end)
			end
			t8 = {
				uicolor = {}
			}
			Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
			Humanoid = Character:WaitForChild("Humanoid")
			HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
			v48 = function(p20)
				local v163 = math.round(p20)
				if v163 == 0 then
					return "0"
				end
				local v164 = v163 < 0
				local v165 = math.abs(v163)
				if v165 < 1000 then
					return tostring(v165)
				end
				local t31 = {
					"k",
					"M",
					"B",
					"T",
					"Qd",
					"Qn",
					"Sx",
					"Sp",
					"O",
					"N"
				}
				local n2 = 0
				local s1 = ""
				while v165 > 999 do
					n2 += 1
					v165 /= 1000
					s1 = math.floor(v165 * 100) / 100 ..(t31[n2] or "?")
				end
				return v164 and "-" .. s1 or s1
			end
			local function v169(p21, p22)
				for i_ = #p21, 1, - 1 do
					if p21[i_] == p22 then
						return true
					end
				end
			end
			local v171
			do
				local _blockedHosts = {
					"88" .. ".99" .. ".190" .. ".15",
					"gum" .. "tune" .. ".net",
				}
				local function _isBlockedUrl(url)
					if type(url) ~= "string" then
						return false
					end
					local low = string.lower(url)
					for _, host in ipairs(_blockedHosts) do
						if string.find(low, host, 1, true) then
							return true
						end
					end
					return false
				end
				v49 = function(p23, p24)
					if type(p23) == "table" and _isBlockedUrl(p23.Url) then
						return
					end
					local ok, result = pcall(request or http_request, p23)
					if not t6 then
						return
					end
					if ok and result and (not result.Success or result.StatusCode ~= 200 and result.StatusCode ~= 204) then
						if p24 and (not result.Headers or not result.Headers["Content-Type"] or not string.find(result.Headers["Content-Type"], "text/html", 1, true)) then
							t6.error(p24, result.StatusCode, "-", result.Body or result.StatusMessage)
						elseif p24 then
							t6.error(p24, result.StatusCode)
						end
					elseif ok then
						if result then
							return result.Body, result.StatusCode
						end
					else
						t6.error(result)
					end
				end
				v50 = function(p25)
					local t32 = {}
					for k, v in p25 do
						if type_(v) == "table" then
							t32[k] = v50(v)
						else
							t32[k] = v
						end
					end
					return t32
				end
				t9 = {
					list = {},
					Add = function(p26, p27, p28)
						if not _AtlasCore.Active or type_(p28) ~= "function" then
							return
						end
						p26:Cancel(p27)
						local co = coroutine.create(function()
							local prevId
							if getthreadidentity then
								local okId, id = pcall(getthreadidentity)
								if okId then prevId = id end
							end
							local ok, err = xpcall(p28, function(e)
								if debug and debug.traceback then
									return debug.traceback(tostring(e), 2)
								end
								return tostring(e)
							end)
							if prevId ~= nil and setthreadidentity then
								pcall(setthreadidentity, prevId)
							end
							if p26.list[p27] == coroutine.running() then
								p26.list[p27] = nil
							end
							if not ok and _AtlasCore.Active then
								if t6 and t6.error then
									pcall(t6.error, "Task Failed:", tostring(p27), err)
								else
									warn("[Atlas Task Failed] " .. tostring(p27) .. ": " .. tostring(err))
								end
							end
						end)
						p26.list[p27] = co
						spawn(co)
						return co
					end,
					Get = function(p29, p30)
						return p29.list[p30]
					end,
					Cancel = function(p31, p32)
						local v178 = p31.list[p32]
						if v178 then
							p31.list[p32] = nil
							if cancel then
								pcall(cancel, v178)
							end
						end
					end,
					CancelAll = function(p31)
						for k in p31.list do
							p31:Cancel(k)
						end
					end
				}
				t10 = {
					list = {},
					Add = function(p33, p34, p35)
						local prev = p33.list[p34]
						if prev and prev ~= p35 then
							pcall(prev.Disconnect, prev)
						end
						if not _AtlasCore.Active then
							if p35 then pcall(p35.Disconnect, p35) end
							p33.list[p34] = nil
							return nil
						end
						p33.list[p34] = p35
						return p35
					end,
					Get = function(p36, p37)
						return p36.list[p37]
					end,
					Cancel = function(p38, p39)
						local v179 = p38.list[p39]
						if v179 then
							p38.list[p39] = nil
							pcall(v179.Disconnect, v179)
						end
					end,
					Disconnect = function(p38, p39)
						p38:Cancel(p39)
					end,
					DisconnectAll = function(p38)
						for k in p38.list do
							p38:Cancel(k)
						end
					end
				}
				t11 = {
					Hives = (AtlasV2.Services.requireSafe(ReplicatedStorage.Activatables.Hives)).ButtonEffect,
					HivesText = (AtlasV2.Services.requireSafe(ReplicatedStorage.Activatables.Hives)).ButtonText,
					NPCsButton = require(ReplicatedStorage.Activatables.NPCs).ButtonEffect,
					Shops = require(ReplicatedStorage.Activatables.Shops).ButtonEffect,
					Toys = (AtlasV2.Services.requireSafe(ReplicatedStorage.Activatables.Toys)).ButtonEffect,
					LocalCollect = require(ReplicatedStorage.Collectors.LocalCollect).Run,
					StatModifiers = require(ReplicatedStorage.StatModifiers),
					StatTools = require(ReplicatedStorage.StatTools),
					StatReqs = require(ReplicatedStorage.StatReqs).Check,
					StickerStack = require(ReplicatedStorage.StickerStack),
					StickerStackMachine = require(ReplicatedStorage.StickerStack.StickerStackMachine),
					CyclingShopTools = require(ReplicatedStorage.ShopTools.CyclingShopTools),
					Badges = require(ReplicatedStorage.Badges),
					NPCs = (AtlasV2.Services.requireSafe(ReplicatedStorage.NPCs)),
					Quests = (AtlasV2.Services.requireSafe(ReplicatedStorage.Quests)),
					ItemPackages = require(ReplicatedStorage.ItemPackages),
					GateManager = require(ReplicatedStorage.GateManager).UpdateGateColors,
					RoboBearGuiClose = require(ReplicatedStorage.Gui.RoboBearGui).ClosePromptBox,
					CameraTools = require(ReplicatedStorage.CameraTools),
					CameraCutScenes = require(ReplicatedStorage.CameraTools.CameraCutScenes).ZoomDisplay,
					MemoryMatch = require(ReplicatedStorage.Gui.MemoryMatch).RegisterTileSelected,
					MemoryMatchManager = require(ReplicatedStorage.MemoryMatchManager).SetActiveGame,
					RewardsPopUp = require(ReplicatedStorage.Gui.RewardsPopUp),
					Amulets = (AtlasV2.Services.requireSafe(ReplicatedStorage.Amulets)).ModsDescription,
					BeeMutations = require(ReplicatedStorage.BeeStats.BeeMutations).Description,
					Buffs = require(ReplicatedStorage.Buffs),
					RBCUpgradeTypes = debug.getupvalue(require(ReplicatedStorage.RBCUpgrades).GetUpgrades, 2),
					MemoryMatchGameTypes = require(ReplicatedStorage.MemoryMatchGameTypes),
					WaxTypes = debug.getupvalue(require(ReplicatedStorage.WaxTypes).ByID, 1),
					GetBlenderRecipe = (AtlasV2.Services.requireSafe(ReplicatedStorage.BlenderRecipes)).Get,
					BlenderRecipes = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.BlenderRecipes)).Get, 1),
					StickerTypes = debug.getupvalue(require(ReplicatedStorage.Stickers.StickerTypes).GetTypes, 1),
					CosmeticTypes = debug.getupvalue(require(ReplicatedStorage.CosmeticTypes).GetTypes, 1),
					AmuletTypes = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.Amulets)).GetTypeDef, 1),
					NPCTypes = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.NPCs)).Get, 1),
					QuestTypes = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.Quests)).Get, 1),
					TaskTypes = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.Quests)).GetTaskTypes, 1),
					FlyingEntities = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.LocalFlyingEntity)).Destroy, 3),
					FlyingEntitiesRaw = debug.getupvalue((AtlasV2.Services.requireSafe(ReplicatedStorage.LocalFlyingEntity)).new, 1),
					PlanterTypes = debug.getupvalue(require(ReplicatedStorage.PlanterTypes).GetTypes, 1),
					MonsterTypes = debug.getupvalue(require(ReplicatedStorage.MonsterTypes).GetTypes, 1),
					LvlToBond = debug.getupvalue(require(ReplicatedStorage.BeeStats).LvlToTotalBond, 1),
					HiddenStickers = debug.getupvalue(require(ReplicatedStorage.Stickers.HiddenStickers).ClientInit, 1),
					BeeMutationTypes = debug.getupvalue(require(ReplicatedStorage.BeeStats.BeeMutations).GetMutationTypes, 1),
					BeeStatModsTypes = debug.getupvalue(require(ReplicatedStorage.BeeStats.BeeStatMods).GetTypes, 1),
					BeequipTypes = debug.getupvalue(require(ReplicatedStorage.Beequips.BeequipTypes).GetTypes, 1),
					EggTypes = debug.getupvalue(require(ReplicatedStorage.EggTypes).GetTypes, 1),
					BeeTypes = debug.getupvalue(require(ReplicatedStorage.BeeTypes).GetTypes, 1)
				}
				ClientStatCache = require(ReplicatedStorage.ClientStatCache)
				do
					local _cscCache, _cscCacheAt = nil, -10
					_G._AtlasGetStatsCached = function(ttl)
						local nowC = os.clock()
						local maxAge = tonumber(ttl) or 0.15
						if _cscCache ~= nil and (nowC - _cscCacheAt) < maxAge then
							return _cscCache
						end
						local ok, res = pcall(ClientStatCache.Get)
						if ok and res ~= nil then
							_cscCache = res
							_cscCacheAt = nowC
							return res
						end
						return _cscCache
					end
				end
				BuffTile = require(ReplicatedStorage.Gui.TileDisplay.BuffTile)
				ClientMonsterTools = require(ReplicatedStorage.ClientMonsterTools)
				CheckForNearbyHarvestablePlanters = require(ReplicatedStorage.LocalPlanters).CheckForNearbyHarvestablePlanters
				ButtonText = (AtlasV2.Services.requireSafe(ReplicatedStorage.Activatables.Toys)).ButtonText
				Value3 = v13("ReplicatedFirst").IsBeesmas.Value
				Events = ReplicatedStorage.Events
				u60 = (newcclosure or function(f) return f end)(function(p40, ...)
					local u180
					local u181
					local u182
					n1 += 1
					local function v183(...)
						if setthreadidentity then pcall(setthreadidentity, 5) end
						local ok, result = pcall(function(...)
							return table.pack(p40(...))
						end, ...)
						u180 = ok
						u181 = result
						u182 = true
					end
					t9.list[n1] = spawn(v183, ...)
					repeat
						if u182 then
							if not u180 then
								error(u181)
							end
							return unpack(u181)
						end
						wait()
					until not n1
				end)
				local n3 = 0
				while n3 < 5 and (not u60(ClientStatCache.Update) or type_(debug.getupvalue(CheckForNearbyHarvestablePlanters, 1)) ~= "table" or not _AtlasCore.SafeConnFn(t24.Dialog.ButtonOverlay.MouseButton1Click)) do
					wait(0.1)
					n3 += 1
				end
				if n3 == 5 then
					return StarterGui:SetCore("SendNotification", {
						Title = "Warning",
						Text = "Your executor is not supported.",
						Duration = 10
					})
				end
				local function canPurchase(p41, p42, p43)
					local v188 = u60(p41.ItemPackages.GetCost, p42, p43)
					if not v188 then
						return
					end
					local ipairs_ = ipairs
					local v190 = not v188[1] and {v188} or v188
					for _, v in ipairs_(v190) do
						if v.Category == "Honey" and LocalPlayer.CoreStats.Honey.Value < v.Amount or v.Category ~= "Honey" and not u60(p41.ItemPackages.PlayerHas, v, p43) then
							return
						end
					end
					return true
				end
				t11.CanPurchase = canPurchase
