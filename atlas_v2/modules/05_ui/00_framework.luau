-- [AtlasV2 Module] 05_ui/00_framework.luau
-- Domain: ui | Orig Lines: 44638-50115 | Theme, primitives, widget builders (v3813..v3823), dropdown/slider/colorpicker components
				vector2 = Vector2.new(450, 280)
				vector22 = Vector2.new(450, 280)
				vector23 = Vector2.new(450, 280)
				vector24 = Vector2.new(450, 280)
				tweenInfo = TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
				u89 = nil
				u90 = nil
				u91 = nil
				t23 = {}
				color3 = Color3.fromRGB(21, 22, 23)
				color32 = Color3.fromRGB(30, 30, 30)
				color36 = Color3.fromRGB(42, 42, 42)
				color33 = Color3.fromRGB(52, 53, 56)
				color34 = Color3.fromRGB(65, 67, 71)
				ImageLabel = instanceNew("ImageLabel")
				ImageLabel.Active = true
				ImageLabel.BackgroundColor3 = color3
				ImageLabel.BorderSizePixel = 0
				ImageLabel.ClipsDescendants = true
				ImageLabel.Position = UDim2.fromOffset(5, 100)
				ImageLabel.Size = UDim2.fromOffset(vector22.X, vector22.Y)
				ImageLabel.Parent = ScreenGui
				u32 = ImageLabel
				do
					local UICorner = instanceNew("UICorner")
					UICorner.CornerRadius = UDim.new(0, 4)
					UICorner.Parent = ImageLabel
					local winStroke = instanceNew("UIStroke")
					winStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					winStroke.Color = Color3.fromRGB(65, 67, 71)
					winStroke.Transparency = 0.35
					winStroke.Thickness = 1
					winStroke.Parent = ImageLabel
				end
			end
			t8.fields = {}
			v98 = ScreenGui.AbsoluteSize.X >= 850 and ScreenGui.AbsoluteSize.Y >= 500
			color35 = Color3.fromRGB(41, 74, 122)
			t8.themeColor = t8.themeColor or color35
			v98 = _G.desktop or v98
			v100 = function(p495, p496, p497, p498)
				local clone = t7.bar:Clone()
				local Position2
				local u3758
				local ImageButton = clone.ImageButton
				local UIDragDetector = clone.UIDragDetector
				local Frame4 = clone.Frame
				local visible = true
				local liveTheme = t8.themeColor or color35
				-- Classic Atlas 1.2 dark indigo header with themed accent rail
				clone.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
				Frame4.BackgroundColor3 = liveTheme
				if not p498 then
					table.insert(t8.uicolor, {
						Frame4,
						liveTheme
					})
				end
				clone.TextLabel.Text = p496
				clone.Parent = p495
				UIDragDetector.DragStart:Connect(function(p499)
					u3758 = p499
					Position2 = p495.Position
				end)
				UIDragDetector.DragContinue:Connect(function(c)
					local Z = c - u3758
					p495.Position = UDim2.fromOffset(Position2.X.Offset + Z.X, Position2.Y.Offset + Z.Y)
				end)
				ImageButton.MouseButton1Click:Connect(function()
					visible = not visible
					TweenService:Create(ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
						Rotation = visible and 90 or 180
					}):Play()
					if p497 then
						p497(visible)
					end
				end)
			end
			local Frame4 = instanceNew("Frame")
			Frame4.Name = "Bar"
			Frame4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			Frame4.BorderSizePixel = 0
			Frame4.Size = UDim2.new(1, 0, 0, 26)
			t7.bar = Frame4
			local UICorner = instanceNew("UICorner")
			UICorner.CornerRadius = UDim.new(0, 4)
			UICorner.Parent = Frame4
			local UIDragDetector = instanceNew("UIDragDetector")
			do
				UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
				UIDragDetector.Parent = Frame4
			end
			-- Subtle 4-dot drag handle (matches floating CyFocus windows)
			for dr = 0, 1 do
				for dc = 0, 1 do
					local d = instanceNew("Frame")
					d.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
					d.BackgroundTransparency = 0.45
					d.BorderSizePixel = 0
					d.Size = UDim2.fromOffset(2, 2)
					d.Position = UDim2.fromOffset(7 + dc * 4, 9 + dr * 5)
					d.Parent = Frame4
					local dc2 = instanceNew("UICorner") dc2.CornerRadius = UDim.new(1, 0) dc2.Parent = d
				end
			end
			local TextLabel = instanceNew("TextLabel")
			do
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.TextColor3 = Color3.fromRGB(237, 237, 237)
				TextLabel.TextSize = 12
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Position = UDim2.fromOffset(20, 1)
				TextLabel.Size = UDim2.new(0.55, - 20, 0, 25)
				TextLabel.Parent = Frame4
			end
			local ImageButton = instanceNew("ImageButton")
			do
				ImageButton.BackgroundTransparency = 1
				ImageButton.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
				ImageButton.ImageColor3 = Color3.fromRGB(200, 200, 200)
				ImageButton.Rotation = 90
				ImageButton.Position = UDim2.new(1, - 24, 0, 3)
				ImageButton.Size = UDim2.fromOffset(19, 19)
				ImageButton.Parent = Frame4
			end
			-- Top 2px Signal Crimson accent rail (named Frame for v100 compatibility)
			local Frame5 = instanceNew("Frame")
			Frame5.Name = "Frame"
			Frame5.BackgroundColor3 = color35
			Frame5.BorderSizePixel = 0
			Frame5.Position = UDim2.fromOffset(0, 0)
			Frame5.Size = UDim2.new(1, 0, 0, 2)
			Frame5.Parent = Frame4
			local _barHair = instanceNew("Frame")
			_barHair.Name = "BottomHairline"
			_barHair.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
			_barHair.BackgroundTransparency = 0.48
			_barHair.BorderSizePixel = 0
			_barHair.Position = UDim2.new(0, 0, 1, -1)
			_barHair.Size = UDim2.new(1, 0, 0, 1)
			_barHair.Parent = Frame4
		end
		local TextButton = instanceNew("TextButton")
		TextButton.AutoButtonColor = false
		TextButton.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
		TextButton.BackgroundTransparency = 1
		TextButton.BorderSizePixel = 0
		TextButton.Font = Enum.Font.GothamMedium
		TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		TextButton.TextSize = 11.5
		TextButton.TextXAlignment = Enum.TextXAlignment.Left
		TextButton.Size = UDim2.new(1, 0, 0, 24)
		t7.tabbutton = TextButton
		local UICorner = instanceNew("UICorner")
		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = TextButton
		local _tabAccentBar = instanceNew("Frame")
		_tabAccentBar.Name = "_ActiveAccent"
		_tabAccentBar.AnchorPoint = Vector2.new(0, 0.5)
		_tabAccentBar.Position = UDim2.new(0, 1, 0.5, 0)
		_tabAccentBar.Size = UDim2.fromOffset(2, 14)
		_tabAccentBar.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
		_tabAccentBar.BorderSizePixel = 0
		_tabAccentBar.Visible = false
		_tabAccentBar.Parent = TextButton
		local _tabAccC = instanceNew("UICorner")
		_tabAccC.CornerRadius = UDim.new(1, 0)
		_tabAccC.Parent = _tabAccentBar
		local ImageLabel2 = instanceNew("ImageLabel")
		do
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Position = UDim2.fromOffset(6, 5)
			ImageLabel2.Size = UDim2.fromOffset(13, 13)
			ImageLabel2.Parent = TextButton
			local ScrollingFrame = instanceNew("ScrollingFrame")
			ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
			ScrollingFrame.BackgroundTransparency = 1
			ScrollingFrame.BorderSizePixel = 0
			ScrollingFrame.CanvasSize = UDim2.new()
			ScrollingFrame.ScrollBarThickness = 3
			ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(65, 67, 71)
			ScrollingFrame.ScrollBarImageTransparency = 0.50
			ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
			ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.None
			ScrollingFrame.Position = UDim2.fromOffset(95, 30)
			ScrollingFrame.Size = UDim2.new(1, - 95, 1, - 30)
			t7.tab = ScrollingFrame
			local UIPadding = instanceNew("UIPadding")
			do
				UIPadding.PaddingBottom = UDim.new(0, 5)
				UIPadding.Parent = ScrollingFrame
			end
			local Frame4 = instanceNew("Frame")
			Frame4.BackgroundTransparency = 1
			Frame4.BorderSizePixel = 0
			Frame4.Size = UDim2.new(1, - 5, 1, 0)
			Frame4.Parent = ScrollingFrame
			local UIListLayout = instanceNew("UIListLayout")
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Padding = UDim.new(0, 5)
			UIListLayout.Parent = Frame4
		end
		Frame2 = instanceNew("Frame")
		Frame2.BackgroundColor3 = color36
		Frame2.BackgroundTransparency = 0
		Frame2.BorderSizePixel = 0
		Frame2.ClipsDescendants = true
		Frame2.Size = UDim2.new(1, 0, 0, 24)
		t7.folder = Frame2
		local UICorner2 = instanceNew("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = Frame2
		local _fldStroke = instanceNew("UIStroke")
		_fldStroke.Name = "_CardStroke"
		_fldStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		_fldStroke.Color = Color3.fromRGB(65, 67, 71)
		_fldStroke.Transparency = 0.5
		_fldStroke.Thickness = 1
		_fldStroke.Parent = Frame2
		local TextButton2 = instanceNew("TextButton")
		TextButton2.AutoButtonColor = false
		TextButton2.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
		TextButton2.BorderSizePixel = 0
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.TextColor3 = Color3.fromRGB(237, 237, 237)
		TextButton2.TextSize = 11.5
		TextButton2.TextXAlignment = Enum.TextXAlignment.Left
		TextButton2.Size = UDim2.new(1, 0, 0, 24)
		TextButton2.Parent = Frame2
		local UICorner3 = instanceNew("UICorner")
		do
			UICorner3.CornerRadius = UDim.new(0, 4)
			UICorner3.Parent = TextButton2
		end
		local _fldAcc = instanceNew("Frame")
		_fldAcc.Name = "_FolderAccent"
		_fldAcc.BackgroundColor3 = color35
		_fldAcc.BorderSizePixel = 0
		_fldAcc.Visible = false
		_fldAcc.AnchorPoint = Vector2.new(0, 0.5)
		_fldAcc.Position = UDim2.new(0, 3, 0.5, 0)
		_fldAcc.Size = UDim2.fromOffset(0, 0)
		_fldAcc.Parent = TextButton2
		local _fac = instanceNew("UICorner") _fac.CornerRadius = UDim.new(1, 0) _fac.Parent = _fldAcc
		local ImageLabel3 = instanceNew("ImageLabel")
		do
			ImageLabel3.BackgroundTransparency = 1
			ImageLabel3.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
			ImageLabel3.ImageColor3 = Color3.fromRGB(200, 200, 200)
			ImageLabel3.Rotation = 180
			ImageLabel3.Position = UDim2.new(1, - 24, 0, 2)
			ImageLabel3.Size = UDim2.fromOffset(19, 19)
			ImageLabel3.Parent = TextButton2
		end
		Frame3 = instanceNew("Frame")
		Frame3.Name = "Box"
		Frame3.BackgroundTransparency = 1
		Frame3.BorderSizePixel = 0
		Frame3.ClipsDescendants = true
		Frame3.Position = UDim2.fromOffset(0, 21)
		Frame3.Size = UDim2.new(1, 0, 1, - 21)
		Frame3.Parent = Frame2
		do
			local UICorner4 = instanceNew("UICorner")
			UICorner4.CornerRadius = UDim.new(0, 4)
			UICorner4.Parent = Frame3
		end
	end
	local UIListLayout = instanceNew("UIListLayout")
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 4)
	UIListLayout.Parent = Frame3
	local UIPadding = instanceNew("UIPadding")
	UIPadding.PaddingTop = UDim.new(0, 12)
	UIPadding.PaddingLeft = UDim.new(0, 10)
	UIPadding.Parent = Frame3
	local Frame4 = instanceNew("Frame")
	do
		Frame4.BackgroundColor3 = color36
		Frame4.BorderSizePixel = 0
		Frame4.Position = UDim2.fromOffset(0, 18)
		Frame4.Size = UDim2.new(1, 0, 0, 5)
		Frame4.Visible = false
		Frame4.Parent = Frame2
		local Frame5 = instanceNew("Frame")
		Frame5.BackgroundTransparency = 1
		Frame5.BorderSizePixel = 0
		Frame5.Size = UDim2.new(1, 0, 0, 20)
		t7.ha = Frame5
		local TextButton = instanceNew("TextButton")
		TextButton.AutoButtonColor = false
		TextButton.BackgroundColor3 = color35
		TextButton.BorderSizePixel = 0
		TextButton.ClipsDescendants = true
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextColor3 = Color3.new(1, 1, 1)
		TextButton.TextSize = 13
		TextButton.Size = UDim2.fromOffset(91, 20)
		t7.button = TextButton
		local UICorner = instanceNew("UICorner")
		local TextButton2
		do
			UICorner.CornerRadius = UDim.new(0, 4)
			UICorner.Parent = TextButton
			local TextLabel = instanceNew("TextLabel")
			do
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.TextColor3 = Color3.new(1, 1, 1)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				t7.label = TextLabel
			end
			local Frame6 = instanceNew("Frame")
			Frame6.BackgroundTransparency = 1
			Frame6.BorderSizePixel = 0
			Frame6.Size = UDim2.new(1, - 20, 0, 20)
			t7.switch = Frame6
			TextButton2 = instanceNew("TextButton")
			TextButton2.AutoButtonColor = false
			TextButton2.BackgroundColor3 = color35
			TextButton2.BackgroundTransparency = 0.4
			TextButton2.BorderSizePixel = 0
			TextButton2.Font = Enum.Font.GothamMedium
			TextButton2.TextColor3 = Color3.new(1, 1, 1)
			TextButton2.TextSize = 18
			TextButton2.Text = ""
			TextButton2.Size = UDim2.fromOffset(20, 20)
			TextButton2.Parent = Frame6
		end
		local UICorner2 = instanceNew("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = TextButton2
		local _swStroke = instanceNew("UIStroke")
		_swStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		_swStroke.Color = Color3.fromRGB(65, 67, 71)
		_swStroke.Transparency = 0.40
		_swStroke.Thickness = 1
		_swStroke.Parent = TextButton2
		local TextLabel = instanceNew("TextLabel")
		do
			TextLabel.BackgroundTransparency = 1
			TextLabel.Font = Enum.Font.GothamMedium
			TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
			TextLabel.TextSize = 12
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.Position = UDim2.fromOffset(26, 0)
			TextLabel.Size = UDim2.fromOffset(0, 20)
			TextLabel.Parent = TextButton2
		end
		local Frame6 = instanceNew("Frame")
		Frame6.BackgroundColor3 = color33
		Frame6.BorderSizePixel = 0
		Frame6.Size = UDim2.new(1, - 15, 0, 20)
		t7.textbox = Frame6
		local UICorner3 = instanceNew("UICorner")
		do
			UICorner3.CornerRadius = UDim.new(0, 4)
			UICorner3.Parent = Frame6
		end
		local TextBox = instanceNew("TextBox")
		TextBox.BackgroundTransparency = 1
		TextBox.ClearTextOnFocus = false
		TextBox.Font = Enum.Font.GothamBold
		TextBox.MultiLine = false
		TextBox.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		TextBox.TextColor3 = Color3.fromRGB(237, 237, 237)
		TextBox.TextSize = 13
		TextBox.TextXAlignment = Enum.TextXAlignment.Left
		TextBox.Text = ""
		TextBox.Position = UDim2.fromOffset(10, 0)
		TextBox.Size = UDim2.new(1, - 10, 1, 0)
		TextBox.Parent = Frame6
	end
	local Frame5 = instanceNew("Frame")
	Frame5.Name = "Dropdown"
	Frame5.BackgroundTransparency = 1
	Frame5.BorderSizePixel = 0
	Frame5.Size = UDim2.fromOffset(200, 20)
	t7.dropdown = Frame5
	local TextButton = instanceNew("TextButton")
	TextButton.AutoButtonColor = false
	TextButton.BackgroundColor3 = color33
	TextButton.BorderSizePixel = 0
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
	TextButton.TextSize = 11.5
	TextButton.TextXAlignment = Enum.TextXAlignment.Left
	TextButton.Size = UDim2.new(1, 0, 0, 21)
	TextButton.Parent = Frame5
	local UICorner = instanceNew("UICorner")
	local ScrollingFrame
	do
		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = TextButton
		local ImageLabel2 = instanceNew("ImageLabel")
		do
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4744658743"
			ImageLabel2.Rotation = - 90
			ImageLabel2.Position = UDim2.new(1, - 21, 0.5, - 7)
			ImageLabel2.Size = UDim2.fromOffset(14, 14)
			ImageLabel2.Parent = TextButton
		end
		local Frame6 = instanceNew("Frame")
		Frame6.BackgroundColor3 = color33
		Frame6.BorderSizePixel = 0
		Frame6.Position = UDim2.fromOffset(0, 24)
		Frame6.Size = UDim2.new(1, 0, 1, - 20)
		Frame6.Parent = Frame5
		local UICorner2 = instanceNew("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = Frame6
		ScrollingFrame = instanceNew("ScrollingFrame")
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new()
		ScrollingFrame.ScrollBarThickness = 6
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		ScrollingFrame.Size = UDim2.fromScale(1, 1)
		ScrollingFrame.Parent = Frame6
	end
	ScrollingFrame.ZIndex = 2
	local UIListLayout2 = instanceNew("UIListLayout")
	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout2.Parent = ScrollingFrame
	local UICorner2 = instanceNew("UICorner")
	UICorner2.CornerRadius = UDim.new(0, 4)
	UICorner2.Parent = ScrollingFrame
	local TextButton2 = instanceNew("TextButton")
	do
		TextButton2.AutoButtonColor = false
		TextButton2.BackgroundTransparency = 1
		TextButton2.BackgroundColor3 = color35
		TextButton2.BorderSizePixel = 0
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.TextColor3 = Color3.fromRGB(200, 200, 200)
		TextButton2.TextSize = 14
		TextButton2.TextXAlignment = Enum.TextXAlignment.Left
		TextButton2.Size = UDim2.new(1, 0, 0, 20)
		TextButton2.ZIndex = 2
		t7.dropdownitem = TextButton2
		do
			local UICorner3 = instanceNew("UICorner")
			UICorner3.CornerRadius = UDim.new(0, 4)
			UICorner3.Parent = TextButton2
		end
	end
	Frame = instanceNew("Frame")
	Frame.BackgroundColor3 = color33
	Frame.BorderSizePixel = 0
	Frame.Size = UDim2.new(1, - 15, 0, 20)
	t7.slider = Frame
	local UICorner3 = instanceNew("UICorner")
	do
		UICorner3.CornerRadius = UDim.new(0, 4)
		UICorner3.Parent = Frame
	end
	local TextButton3 = instanceNew("TextButton")
	TextButton3.Transparency = 1
	TextButton3.Size = UDim2.fromScale(1, 1)
	TextButton3.Parent = Frame
	local UIDragDetector = instanceNew("UIDragDetector")
	UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	UIDragDetector.DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine
	UIDragDetector.Parent = TextButton3
end
local Frame2 = instanceNew("Frame")
Frame2.BackgroundColor3 = color34
Frame2.BorderSizePixel = 0
Frame2.Size = UDim2.fromOffset(0, 20)
Frame2.Parent = Frame
local UICorner = instanceNew("UICorner")
UICorner.CornerRadius = UDim.new(0, 4)
UICorner.Parent = Frame2
local TextLabel = instanceNew("TextLabel")
local v3813, v3814, v3815, v3816, v3817, v3818, v3819, v3820, v3821, v3822
local v3823, t211, t212
do
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	TextLabel.TextSize = 11.5
	TextLabel.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel.Position = UDim2.new(0.5, 0, 0.5, - 10)
	TextLabel.Size = UDim2.fromOffset(0, 20)
	TextLabel.Parent = Frame
	local TextLabel2 = instanceNew("TextLabel")
	TextLabel2.Name = "Value"
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Font = Enum.Font.GothamBold
	TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
	TextLabel2.TextSize = 13
	TextLabel2.Text = "0"
	TextLabel2.Position = UDim2.new(1, - 45, 0.5, - 10)
	TextLabel2.Size = UDim2.fromOffset(45, 20)
	TextLabel2.Parent = Frame
	local TextLabel3 = instanceNew("TextLabel")
	TextLabel3.BackgroundTransparency = 1
	TextLabel3.Font = Enum.Font.Ubuntu
	TextLabel3.TextSize = 14
	TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel3.Size = UDim2.fromOffset(0, 15)
	t7.console = TextLabel3
	do
		local Frame3 = instanceNew("Frame")
		Frame3.Active = true
		Frame3.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
		Frame3.BorderSizePixel = 0
		Frame3.ClipsDescendants = true
		Frame3.Position = UDim2.new(0.5, - 150, 0.05, 0)
		Frame3.Size = UDim2.new(0, 300, 0.9, 0)
		t7.modal = Frame3
		local UICorner2 = instanceNew("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = Frame3
		local Frame4 = instanceNew("Frame")
		Frame4.BackgroundTransparency = 1
		Frame4.BorderSizePixel = 0
		Frame4.Position = UDim2.fromOffset(0, 25)
		Frame4.Size = UDim2.new(1, 0, 1, - 25)
		Frame4.Parent = Frame3
		local ScrollingFrame = instanceNew("ScrollingFrame")
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new()
		ScrollingFrame.ScrollBarThickness = 6
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		ScrollingFrame.Size = UDim2.fromScale(1, 1)
		ScrollingFrame.Parent = Frame4
		local UIListLayout = instanceNew("UIListLayout")
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.Padding = UDim.new(0, 4)
		UIListLayout.Parent = ScrollingFrame
		local UIPadding = instanceNew("UIPadding")
		UIPadding.PaddingLeft = UDim.new(0, 10)
		UIPadding.PaddingRight = UDim.new(0, 10)
		UIPadding.PaddingTop = UDim.new(0, 10)
		UIPadding.PaddingBottom = UDim.new(0, 39)
		UIPadding.Parent = ScrollingFrame
		local TextButton = instanceNew("TextButton")
		TextButton.Name = "Close"
		TextButton.AutoButtonColor = false
		TextButton.BackgroundColor3 = color35
		TextButton.BorderSizePixel = 0
		TextButton.Font = Enum.Font.GothamBold
		TextButton.Text = "Close"
		TextButton.TextColor3 = Color3.new(1, 1, 1)
		TextButton.TextSize = 12
		TextButton.Position = UDim2.new(0.5, - 46, 1, - 30)
		TextButton.Size = UDim2.fromOffset(92, 22)
		TextButton.Parent = Frame4
		TextButton.ZIndex = 2
		local UICorner3 = instanceNew("UICorner")
		UICorner3.CornerRadius = UDim.new(0, 5)
		UICorner3.Parent = TextButton
		local TextBox = instanceNew("TextBox")
		TextBox.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		TextBox.BorderSizePixel = 0
		TextBox.Font = Enum.Font.Gotham
		TextBox.TextColor3 = Color3.fromRGB(237, 237, 237)
		TextBox.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		TextBox.TextSize = 12
		TextBox.TextXAlignment = Enum.TextXAlignment.Left
		TextBox.PlaceholderText = "Search..."
		TextBox.Text = ""
		TextBox.ClearTextOnFocus = false
		TextBox.Size = UDim2.new(1, - 20, 0, 24)
		TextBox.Parent = ScrollingFrame
		local UICorner4 = instanceNew("UICorner")
		UICorner4.CornerRadius = UDim.new(0, 5)
		UICorner4.Parent = TextBox
		local tbPad = instanceNew("UIPadding")
		tbPad.PaddingLeft = UDim.new(0, 8)
		tbPad.PaddingRight = UDim.new(0, 8)
		tbPad.Parent = TextBox
		local tbStroke = instanceNew("UIStroke")
		tbStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		tbStroke.Color = Color3.fromRGB(65, 67, 71)
		tbStroke.Transparency = 0.35
		tbStroke.Thickness = 1
		tbStroke.Parent = TextBox
	end
	do
		local Frame3 = instanceNew("Frame")
		Frame3.BackgroundTransparency = 1
		Frame3.BorderSizePixel = 0
		Frame3.Size = UDim2.fromOffset(180, 180)
		t7.colorpicker = Frame3
		local UIDragDetector = instanceNew("UIDragDetector")
		UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		UIDragDetector.Parent = Frame3
		local ImageLabel2 = instanceNew("ImageLabel")
		ImageLabel2.BackgroundTransparency = 1
		ImageLabel2.Image = "rbxassetid://102199950536953"
		ImageLabel2.Size = UDim2.fromScale(1, 1)
		ImageLabel2.Parent = Frame3
		local ImageLabel3 = instanceNew("ImageLabel")
		ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel3.BackgroundTransparency = 1
		ImageLabel3.Image = "rbxassetid://93079291196574"
		ImageLabel3.Size = UDim2.fromOffset(20, 20)
		ImageLabel3.Parent = ImageLabel2
	end
	do
		local Frame3 = instanceNew("Frame")
		Frame3.Active = true
		Frame3.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		Frame3.BackgroundTransparency = 0.03
		Frame3.BorderSizePixel = 0
		Frame3.ClipsDescendants = true
		Frame3.Position = UDim2.fromOffset(v98 and 775 or 475, 100)
		Frame3.Size = UDim2.fromOffset(vector24.X, vector24.Y)
		Frame3.Visible = false
		local UICorner2 = instanceNew("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 10)
		UICorner2.Parent = Frame3
		local _cS = instanceNew("UIStroke")
		_cS.Name = "_AtlasFloatStroke"
		_cS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		_cS.Color = Color3.fromRGB(41, 74, 122)
		_cS.Transparency = 0.48
		_cS.Thickness = 1.15
		_cS.Parent = Frame3
		local _cBar = instanceNew("Frame")
		_cBar.Name = "_AtlasAccentBar"
		_cBar.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
		_cBar.BorderSizePixel = 0
		_cBar.Size = UDim2.new(1, 0, 0, 2)
		_cBar.ZIndex = 10
		_cBar.Parent = Frame3

		local _cHdr = instanceNew("Frame")
		_cHdr.Name = "_AtlasFloatHeader"
		_cHdr.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		_cHdr.BorderSizePixel = 0
		_cHdr.Position = UDim2.fromOffset(0, 2)
		_cHdr.Size = UDim2.new(1, 0, 0, 28)
		_cHdr.Active = true
		_cHdr.ZIndex = 6
		_cHdr.Parent = Frame3
		local _cSep = instanceNew("Frame")
		_cSep.Size = UDim2.new(1, 0, 0, 1)
		_cSep.Position = UDim2.new(0, 0, 1, -1)
		_cSep.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
		_cSep.BackgroundTransparency = 0.48
		_cSep.BorderSizePixel = 0
		_cSep.ZIndex = 7
		_cSep.Parent = _cHdr
		for dr = 0, 1 do
			for dc = 0, 1 do
				local dot = instanceNew("Frame")
				dot.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
				dot.BackgroundTransparency = 0.35
				dot.BorderSizePixel = 0
				dot.Size = UDim2.fromOffset(2, 2)
				dot.Position = UDim2.fromOffset(7 + dc * 4, 10 + dr * 5)
				dot.ZIndex = 7
				dot.Parent = _cHdr
				local dtc = instanceNew("UICorner") dtc.CornerRadius = UDim.new(1, 0) dtc.Parent = dot
			end
		end
		local _cIco = instanceNew("ImageLabel")
		_cIco.BackgroundTransparency = 1
		_cIco.ScaleType = Enum.ScaleType.Fit
		_cIco.Image = "rbxassetid://11804999942"
		_cIco.Size = UDim2.fromOffset(14, 14)
		_cIco.Position = UDim2.new(0, 17, 0.5, -7)
		_cIco.ZIndex = 7
		_cIco.Parent = _cHdr
		local _cTtl = instanceNew("TextLabel")
		_cTtl.BackgroundTransparency = 1
		_cTtl.Position = UDim2.fromOffset(36, 0)
		_cTtl.Size = UDim2.new(1, -92, 1, 0)
		_cTtl.Font = Enum.Font.GothamBold
		_cTtl.TextSize = 11
		_cTtl.TextXAlignment = Enum.TextXAlignment.Left
		_cTtl.TextTruncate = Enum.TextTruncate.AtEnd
		_cTtl.TextColor3 = Color3.fromRGB(237, 237, 237)
		_cTtl.Text = "Atlas Console"
		_cTtl.ZIndex = 7
		_cTtl.Parent = _cHdr
		local _cExp = true
		local _cMinBtn = instanceNew("TextButton")
		_cMinBtn.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
		_cMinBtn.BorderSizePixel = 0
		_cMinBtn.Size = UDim2.fromOffset(20, 17)
		_cMinBtn.Position = UDim2.new(1, -48, 0.5, -8.5)
		_cMinBtn.Font = Enum.Font.GothamBold
		_cMinBtn.TextSize = 12
		_cMinBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
		_cMinBtn.Text = "-"
		_cMinBtn.ZIndex = 8
		_cMinBtn.Parent = _cHdr
		local _cmc = instanceNew("UICorner") _cmc.CornerRadius = UDim.new(0, 4) _cmc.Parent = _cMinBtn
		local _cClsBtn = instanceNew("TextButton")
		_cClsBtn.BackgroundColor3 = Color3.fromRGB(56, 38, 86)
		_cClsBtn.BorderSizePixel = 0
		_cClsBtn.Size = UDim2.fromOffset(20, 17)
		_cClsBtn.Position = UDim2.new(1, -24, 0.5, -8.5)
		_cClsBtn.Font = Enum.Font.GothamBold
		_cClsBtn.TextSize = 11
		_cClsBtn.TextColor3 = Color3.fromRGB(208, 186, 248)
		_cClsBtn.Text = "x"
		_cClsBtn.ZIndex = 8
		_cClsBtn.Parent = _cHdr
		local _ccc = instanceNew("UICorner") _ccc.CornerRadius = UDim.new(0, 4) _ccc.Parent = _cClsBtn
		_cClsBtn.Activated:Connect(function()
			Frame3.Visible = false
			if t8 and t8.debug and t8.debug.console then pcall(t5.ToggleSwitch, t8.debug.console, false, true) end
			if _G._AtlasRefreshTopPins then pcall(_G._AtlasRefreshTopPins) end
		end)
		do
			local _hDrag, _hStart, _wStart = false, nil, nil
			_cHdr.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					_hDrag = true; _hStart = inp.Position; _wStart = Frame3.Position
				end
			end)
			t10:Add("consoleDragChanged", UserInputService.InputChanged:Connect(function(inp)
				if not _hDrag or not _hStart or not _wStart then return end
				if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
					local d = inp.Position - _hStart
					local curSz = (ScreenGui and ScreenGui.AbsoluteSize) or Vector2.new(1280, 720)
					Frame3.Position = UDim2.fromOffset(
						math.clamp(_wStart.X.Offset + d.X, 4, math.max(4, curSz.X - Frame3.Size.X.Offset - 4)),
						math.clamp(_wStart.Y.Offset + d.Y, 4, math.max(4, curSz.Y - Frame3.Size.Y.Offset - 4))
					)
				end
			end))
			t10:Add("consoleDragEnded", UserInputService.InputEnded:Connect(function(inp)
				if _hDrag and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
					_hDrag = false
				end
			end))
		end

		local _cTabBar = instanceNew("Frame")
		_cTabBar.Name = "_AtlasConsoleTabs"
		_cTabBar.BackgroundColor3 = Color3.fromRGB(27, 27, 29)
		_cTabBar.BorderSizePixel = 0
		_cTabBar.Position = UDim2.fromOffset(8, 33)
		_cTabBar.Size = UDim2.new(1, -16, 0, 22)
		_cTabBar.ZIndex = 7
		_cTabBar.Parent = Frame3
		local _ctbC = instanceNew("UICorner") _ctbC.CornerRadius = UDim.new(0, 6) _ctbC.Parent = _cTabBar
		local _ctbL = instanceNew("UIListLayout")
		_ctbL.FillDirection = Enum.FillDirection.Horizontal
		_ctbL.SortOrder = Enum.SortOrder.LayoutOrder
		_ctbL.Padding = UDim.new(0, 3)
		_ctbL.HorizontalAlignment = Enum.HorizontalAlignment.Center
		_ctbL.VerticalAlignment = Enum.VerticalAlignment.Center
		_ctbL.Parent = _cTabBar
		local _ctbP = instanceNew("UIPadding")
		_ctbP.PaddingLeft = UDim.new(0, 3) _ctbP.PaddingRight = UDim.new(0, 3)
		_ctbP.Parent = _cTabBar

		local _activeConsoleTab = "Logic"
		local _consoleCap = 80
		local _consoleTabOrder = {"Loot", "Logic", "Errors"}
		local _consoleTabLogs = {Loot = {}, Logic = {}, Errors = {}}
		local _consoleTabBtns = {}
		local _consoleTabAccents = {
			Loot = Color3.fromRGB(246, 200, 96),
			Logic = Color3.fromRGB(168, 128, 246),
			Errors = Color3.fromRGB(248, 108, 118),
		}
		for idx, tabName in ipairs(_consoleTabOrder) do
			local tb = instanceNew("TextButton")
			tb.Name = "Tab_" .. tabName
			tb.LayoutOrder = idx
			tb.AutoButtonColor = false
			tb.BorderSizePixel = 0
			tb.Size = UDim2.new(1 / 3, -2, 0, 17)
			tb.Font = Enum.Font.GothamBold
			tb.TextSize = 10
			tb.Text = tabName .. " (0)"
			tb.ZIndex = 8
			tb.Parent = _cTabBar
			local tbc = instanceNew("UICorner") tbc.CornerRadius = UDim.new(0, 4) tbc.Parent = tb
			local tbs = instanceNew("UIStroke") tbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border tbs.Thickness = 1 tbs.Transparency = 0.6 tbs.Color = _consoleTabAccents[tabName] tbs.Parent = tb
			_consoleTabBtns[tabName] = {btn = tb, stroke = tbs}
		end

		local ScrollingFrame = instanceNew("ScrollingFrame")
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.XY
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new()
		ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.Never
		ScrollingFrame.ScrollBarThickness = 4
		ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(41, 74, 122)
		ScrollingFrame.ScrollBarImageTransparency = 0.42
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.XY
		ScrollingFrame.Position = UDim2.fromOffset(8, 59)
		ScrollingFrame.Size = UDim2.new(1, -16, 1, -67)
		ScrollingFrame.Parent = Frame3
		local UIListLayout = instanceNew("UIListLayout")
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 3)
		UIListLayout.Parent = ScrollingFrame
		local Frame4 = instanceNew("Frame")
		Frame4.BackgroundTransparency = 1
		Frame4.BorderSizePixel = 0
		Frame4.Position = UDim2.new(1, -18, 1, -18)
		Frame4.Size = UDim2.fromOffset(18, 18)
		Frame4.Active = true
		Frame4.ZIndex = 12
		Frame4.Parent = Frame3
		for gi = 1, 3 do
			local gl = instanceNew("Frame")
			gl.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
			gl.BackgroundTransparency = 0.35
			gl.BorderSizePixel = 0
			gl.AnchorPoint = Vector2.new(0.5, 0.5)
			gl.Rotation = -45
			gl.Size = UDim2.fromOffset(gi * 4 + 2, 1.5)
			gl.Position = UDim2.new(1, -(gi * 3.5), 1, -(gi * 3.5))
			gl.ZIndex = 13
			gl.Parent = Frame4
		end
		do
			local _rDrag, _rStart, _sStart = false, nil, nil
			t10:Add("consoleResizeBegan", Frame4.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					_rDrag = true; _rStart = inp.Position; _sStart = Frame3.Size
				end
			end))
			t10:Add("consoleResizeChanged", UserInputService.InputChanged:Connect(function(inp)
				if not _rDrag or not _rStart or not _sStart then return end
				if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
					local d = inp.Position - _rStart
					local curSz = (ScreenGui and ScreenGui.AbsoluteSize) or Vector2.new(1280, 720)
					local nw = math.clamp(_sStart.X.Offset + d.X, vector23.X, math.max(vector23.X, curSz.X - Frame3.Position.X.Offset - 4))
					local nh = math.clamp(_sStart.Y.Offset + d.Y, vector23.Y, math.max(vector23.Y, curSz.Y - Frame3.Position.Y.Offset - 4))
					vector24 = Vector2.new(nw, nh)
					Frame3.Size = UDim2.fromOffset(nw, nh)
				end
			end))
			t10:Add("consoleResizeEnded", UserInputService.InputEnded:Connect(function(inp)
				if _rDrag and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
					_rDrag = false
				end
			end))
		end
		t10:Add("consoleMinBtn", _cMinBtn.Activated:Connect(function()
			_cExp = not _cExp
			_cMinBtn.Text = _cExp and "-" or "+"
			_cTabBar.Visible = _cExp
			ScrollingFrame.Visible = _cExp
			Frame4.Visible = _cExp
			TweenService:Create(Frame3, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = _cExp and UDim2.fromOffset(vector24.X, vector24.Y) or UDim2.fromOffset(vector24.X, 30)
			}):Play()
		end))
		Frame3.Parent = ScreenGui
		t6.main = Frame3
		local u3853
		local u3854
		local u3855
		local t205 = {}
		local t206 = {}
		local now2 = os.clock()
		local t207 = {}
		local t208 = {}
		local function _classifyConsoleTab(level, text)
			if level == "Error" or level == "Warn" then
				return "Errors"
			end
			local low = string.lower(tostring(text or ""))
			for _, kw in ipairs({
				"error", "fail", "warn", "stuck", "timeout", "unreachable",
				"exception", "died", "unconfirmed", "rejected", "blocked",
				"missing", "cannot", "couldn't", "invalid", "traceback", "nil value"
			}) do
				if string.find(low, kw, 1, true) then
					return "Errors"
				end
			end
			for _, kw in ipairs({
				"snowflake", "gingerbread", "sticker", "beequip", "rare", "loot",
				"drop", "sprout", "puffshroom", "ticket", "egg", "treat", "jelly",
				"nectar", "priorityloot", "token", "collectible", "treasure",
				"present", "amulet", "rune ready", "reward", "picked up", "collected",
				"items received"
			}) do
				if string.find(low, kw, 1, true) then
					return "Loot"
				end
			end
			return "Logic"
		end
		local function _updateConsoleTabVisuals()
			for _, tabName in ipairs(_consoleTabOrder) do
				local ref = _consoleTabBtns[tabName]
				if ref then
					local active = (tabName == _activeConsoleTab)
					local acc = _consoleTabAccents[tabName]
					local cnt = #(_consoleTabLogs[tabName] or {})
					ref.btn.Text = string.format("%s (%d)", tabName, cnt)
					ref.btn.BackgroundColor3 = active and acc:Lerp(Color3.fromRGB(20, 20, 30), 0.72) or Color3.fromRGB(30, 30, 30)
					ref.btn.TextColor3 = active and Color3.fromRGB(250, 250, 255) or Color3.fromRGB(168, 172, 194)
					ref.stroke.Transparency = active and 0.15 or 0.78
				end
			end
		end
		local function _appendVisibleLog(text, color)
			local clone = table.remove(t205) or t7.console:Clone()
			clone.LayoutOrder = 1
			clone.TextColor3 = color
			clone.Text = text
			clone.Parent = ScrollingFrame
			clone.Size = UDim2.fromOffset(clone.TextBounds.X, 15)
			table.insert(t206, clone)
			if #t206 > _consoleCap then
				local old = table.remove(t206, 1)
				if #t205 < (_consoleCap + 20) then
					old.Parent = nil
					table.insert(t205, old)
				else
					old:Destroy()
				end
			end
		end
		local function _renderConsoleTab()
			for _, v in ipairs(t206) do
				if #t205 < (_consoleCap + 20) then
					v.Parent = nil
					table.insert(t205, v)
				else
					v:Destroy()
				end
			end
			table.clear(t206)
			if u3855 then
				u3855.Parent = (_activeConsoleTab == "Logic") and ScrollingFrame or nil
			end
			local entries = _consoleTabLogs[_activeConsoleTab] or {}
			for _, rec in ipairs(entries) do
				_appendVisibleLog(rec.text, rec.color)
			end
			_updateConsoleTabVisuals()
			ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)
		end
		for _, tabName in ipairs(_consoleTabOrder) do
			local ref = _consoleTabBtns[tabName]
			if ref then
				ref.btn.Activated:Connect(function()
					_activeConsoleTab = tabName
					_renderConsoleTab()
				end)
			end
		end
		_updateConsoleTabVisuals()
		t6.clear = function()
			for _, v in ipairs(t206) do
				if #t205 < (_consoleCap + 20) then
					v.Parent = nil
					table.insert(t205, v)
				else
					v:Destroy()
				end
			end
			table.clear(t206)
			for _, tabName in ipairs(_consoleTabOrder) do
				table.clear(_consoleTabLogs[tabName])
			end
			_updateConsoleTabVisuals()
		end
		t6.status = function(p502, ...)
			local value = select("#", ...)
			local v3864 = table.create(value)
			for i_ = 1, value do
				v3864[i_] = tostring(select(i_, ...))
			end
			local text = table.concat(v3864, " ")
			t6._currentText = text
			if u3855 then
				if u3853 ~= text then
					if u3854 then
						t6.log(u3853)
					end
					u3855.Text = text
					u3855.Size = UDim2.fromOffset(u3855.TextBounds.X, 15)
					u3855.Parent = (_activeConsoleTab == "Logic") and ScrollingFrame or nil
					u3854 = not p502
					u3853 = text
				end
			else
				local v3867 = ScrollingFrame.CanvasPosition.Y + ScrollingFrame.AbsoluteSize.Y >= ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
				local clone = table.remove(t205) or t7.console:Clone()
				clone.LayoutOrder = 2
				clone.TextColor3 = Color3.fromRGB(255, 255, 255)
				clone.Text = text
				clone.Parent = (_activeConsoleTab == "Logic") and ScrollingFrame or nil
				clone.Size = UDim2.fromOffset(clone.TextBounds.X, 15)
				u3854 = not p502
				u3855 = clone
				u3853 = text
				if v3867 and _activeConsoleTab == "Logic" then
					ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)
				end
			end
		end
		t6.print = function(p503, p504, ...)
			local value = select("#", ...)
			local v3870 = table.create(value)
			for i_ = 1, value do
				v3870[i_] = tostring(select(i_, ...))
			end
			local v3872 = table.concat(v3870, " ")
			local v3873 = ScrollingFrame.CanvasPosition.Y + ScrollingFrame.AbsoluteSize.Y >= ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
			local v3874 = "[" .. os.date("%X") .. "] [" .. p503 .. "] "
			local cat = _classifyConsoleTab(p503, v3872)
			local bucket = _consoleTabLogs[cat]
			local v3875 = string.split(v3872, "\n")
			for i_, v in ipairs(v3875) do
				local fullLine = i_ == 1 and (v3874 .. v) or v
				table.insert(bucket, {text = fullLine, color = p504})
				if #bucket > _consoleCap then
					local evicted = table.remove(bucket, 1)
					if not t2.disconnect and t12.webhook.enabled and t12.webhook.console and t12.webhook.url ~= "" then
						table.insert(t208, evicted.text)
						if #t208 > 100 then
							local dropW = #t208 - 80
							table.move(t208, dropW + 1, #t208, 1)
							for wi = #t208 - dropW + 1, #t208 do t208[wi] = nil end
						end
						if #t208 >= 20 then
							local v3889 = table.clone(t208)
							table.clear(t208)
							n1 += 1
							t9:Add(n1, function()
								u35.Send("Atlas Console", "```" .. table.concat(v3889, "\n") .. "```", true)
							end)
						end
					end
				end
				if cat == _activeConsoleTab then
					_appendVisibleLog(fullLine, p504)
				end
				if not t2.disconnect and t12.webhook.dashboard and t12.webhook.key ~= "" and t2.dashboard then
					local insert = table.insert
					local v3880 = t207
					local t209 = {}
					local v3882 = DateTime.now()
					do
						local values = table.pack(v, p503, v3882:ToIsoDate())
						table.move(values, 1, values.n, 1, t209)
					end
					insert(v3880, t209)
					if #v3880 > 500 then
						local dropN = #v3880 - 400
						table.move(v3880, dropN + 1, #v3880, 1)
						for di = #v3880 - dropN + 1, #v3880 do v3880[di] = nil end
					end
					if not now2 or os.clock()- now2 >= 40 then
						local v3884 = table.clone(t207)
						table.clear(t207)
						now2 = os.clock()
						local t210 = {}
						for _, v2 in ipairs(v3884) do
							table.insert(t210, {
								timestamp = v2[3],
								log_level = v2[2] == "Warn" and "warning" or v2[2] == "Error" and "error" or "info",
								content = v2[1]
							})
						end
						n1 += 1
						t9:Add(n1, function()
							v49({
								Headers = {
									["Content-Type"] = "application/json",
									["X-API-Key"] = t12.webhook.key
								},
								Method = "POST",
								Url = "https://api.gumtune.net/logs/batch_new",
								Body = HttpService:JSONEncode({
									roblox_account_id = tostring(LocalPlayer.UserId),
									logs = t210
								})
							}, "Failed to send logs to dashboard:")
						end)
					end
				end
			end
			_updateConsoleTabVisuals()
			if v3873 and cat == _activeConsoleTab then
				ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)
			end
		end
	end
	t6.log = function(...)
		t6.print("Info", Color3.fromRGB(255, 255, 255), ...)
	end
	t6.warn = function(...)
		t6.print("Warn", Color3.fromRGB(255, 230, 30), ...)
	end
	t6.error = function(...)
		t6.print("Error", Color3.fromRGB(255, 0, 0), ...)
	end
	do
		local ImageButton = instanceNew("ImageButton")
		ImageButton.BackgroundTransparency = 1
		ImageButton.Image = "rbxasset://textures/ui/TopBar/iconBase.png"
		ImageButton.Position = UDim2.new(0.5, - 22, 0, 12)
		ImageButton.Size = UDim2.fromOffset(44, 44)
		ImageButton.Visible = false
		local UIDragDetector = instanceNew("UIDragDetector")
		UIDragDetector.Parent = ImageButton
		local UICorner2 = instanceNew("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 6)
		UICorner2.Parent = ImageButton
		local ImageLabel2 = instanceNew("ImageLabel")
		ImageLabel2.BackgroundTransparency = 1
		ImageLabel2.Image = "rbxassetid://120901539385431"
		ImageLabel2.Position = UDim2.fromOffset(8, 8)
		ImageLabel2.Size = UDim2.fromOffset(28, 28)
		ImageLabel2.Parent = ImageButton
		ImageButton.Parent = ScreenGui
		local u3894
		UIDragDetector.DragStart:Connect(function(p505)
			u3894 = p505
		end)
		UIDragDetector.DragEnd:Connect(function(p506)
			if (p506 - u3894).magnitude < 4 then
				u32.Visible = not u32.Visible
				if t12.misc.console then
					t6.main.Visible = u32.Visible
				end
				if u42 then
					u42[1].Visible = u32.Visible
				end
			end
		end)
	end
	if UserInputService.KeyboardEnabled then
		t10:Add("keybind", UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if not (gameProcessed or input.KeyCode ~= Enum.KeyCode.RightControl and input.KeyCode ~= Enum.KeyCode.Semicolon) then
				u32.Visible = not u32.Visible
				if t12.misc.console then
					t6.main.Visible = u32.Visible
				end
				if u42 then
					u42[1].Visible = u32.Visible
				end
			end
		end))
	end
	t211 = {
		["Dandelion Field"] = "rbxassetid://2908769047",
		["Sunflower Field"] = "rbxassetid://2908769405",
		["Mushroom Field"] = "rbxassetid://2908769124",
		["Clover Field"] = "rbxassetid://2908768973",
		["Blue Flower Field"] = "rbxassetid://2908768899",
		["Bamboo Field"] = "rbxassetid://2908768829",
		["Spider Field"] = "rbxassetid://2908769301",
		["Strawberry Field"] = "rbxassetid://2908769330",
		["Pineapple Patch"] = "rbxassetid://2908769153",
		["Stump Field"] = "rbxassetid://2908769372",
		["Cactus Field"] = "rbxassetid://2908768937",
		["Pumpkin Patch"] = "rbxassetid://2908769220",
		["Pine Tree Forest"] = "rbxassetid://2908769190",
		["Rose Field"] = "rbxassetid://2908818982",
		["Mountain Top Field"] = "rbxassetid://2908769086",
		["Coconut Field"] = "rbxassetid://2908769010",
		["Pepper Patch"] = "rbxassetid://3835712489",
		None = "rbxassetid://10747384394"
	}
	_G.AtlasBoostIcons = {
		-- Boosts & Buffs (verified from place-20261225-121101-11188906-0.rbxl)
		["Baby Love"] = "rbxassetid://1472256444",
		["Balloon Blessing"] = "rbxassetid://8083443467",
		["Balloon Aura"] = "rbxassetid://8083447646",
		["Blue Boost"] = "rbxassetid://1442863423",
		["Red Boost"] = "rbxassetid://1442859163",
		["White Boost"] = "rbxassetid://3877732821",
		["Bubble Bloat"] = "rbxassetid://5144723635",
		["Bubble Bombs"] = "rbxassetid://3869542612",
		["Cloud Boost"] = "rbxassetid://3582501342",
		["Coconut Combo"] = "rbxassetid://17362698291",
		["Combo Coconuts"] = "rbxassetid://17354253598",
		["Coconut Shield"] = "rbxassetid://3030407727",
		["Conversion Boost"] = "rbxassetid://1472135114",
		["Dark Heat"] = "rbxassetid://4097473201",
		["Flame Heat"] = "rbxassetid://4097473201",
		["Festive Blessing"] = "rbxassetid://2652424740",
		["Festive Mark"] = "rbxassetid://6077288982",
		["Focus"] = "rbxassetid://1629649299",
		["Guiding Star"] = "rbxassetid://5101690723",
		["Gummy Star"] = "rbxassetid://5101328118",
		["Gummyball"] = "rbxassetid://8243095906",
		["Honey Mark"] = "rbxassetid://2499514197",
		["Honeyday"] = "rbxassetid://2659216738",
		["Inspire"] = "rbxassetid://2000457501",
		["Melody"] = "rbxassetid://253828517",
		["Mondo Chick"] = "rbxassetid://4866023853",
		["Petal Storm"] = "rbxassetid://3030408452",
		["Pollen Mark"] = "rbxassetid://2499540966",
		["Pop Star"] = "rbxassetid://5101169717",
		["Precise Mark"] = "rbxassetid://8173559749",
		["Precision"] = "rbxassetid://8172818074",
		["Rage"] = "rbxassetid://1442700745",
		["Robo Party"] = "rbxassetid://12922462485",
		["Scorching Star"] = "rbxassetid://5101327864",
		["Star Saw"] = "rbxassetid://5101566678",
		["Star Shower"] = "rbxassetid://5101364168",
		["Sticker Stack"] = "rbxassetid://15943639398",
		["Tide Blessing"] = "rbxassetid://7052520309",
		["Tide Power"] = "rbxassetid://7052520309",
		["Wealth Clock"] = "rbxassetid://247421299",
		["Polar Power"] = "rbxassetid://247422112",
		["Windy Bee"] = "rbxassetid://3945581808",
		["X-Flame"] = "rbxassetid://2594637519",
		["Haste"] = "rbxassetid://65867881",
		-- Consumables & Crafting
		["Super Smoothie"] = "rbxassetid://5144657109",
		["Purple Potion"] = "rbxassetid://4935580111",
		["Blue Extract"] = "rbxassetid://2495936060",
		["Red Extract"] = "rbxassetid://2495935291",
		["Enzymes"] = "rbxassetid://2584584968",
		["Oil"] = "rbxassetid://2545746569",
		["Glue"] = "rbxassetid://2504978518",
		["Tropical Drink"] = "rbxassetid://3835877932",
		["Glitter"] = "rbxassetid://2542899798",
		["Loaded Dice"] = "rbxassetid://8055428094",
		["Smooth Dice"] = "rbxassetid://8054996680",
		["Field Dice"] = "rbxassetid://2863468407",
		["Stinger"] = "rbxassetid://2314214749",
		["Ticket"] = "rbxassetid://1674871631",
		["Spirit Petal"] = "rbxassetid://3967304192",
		["Snowflake"] = "rbxassetid://6087969886",
		["Cog"] = "rbxassetid://11804999942",
		["Slot-Swapper"] = "rbxassetid://109523888477729",
		["Rune Shards"] = "rbxassetid://104576490572761",
		["Debug Wax"] = "rbxassetid://106257173347427",
		["Nectar Shower"] = "rbxassetid://131089799487446",
		-- Nectars (exact NectarTypes.lua icons)
		["Comforting"] = "rbxassetid://8137322789",
		["Motivating"] = "rbxassetid://8137317537",
		["Satisfying"] = "rbxassetid://8137320184",
		["Refreshing"] = "rbxassetid://8137318809",
		["Invigorating"] = "rbxassetid://8137321630",
		-- NPC Bears
		["Black Bear"] = "rbxassetid://1472491940",
		["Brown Bear"] = "rbxassetid://1472425802",
		["Mother Bear"] = "rbxassetid://2032949183",
		["Panda Bear"] = "rbxassetid://1472580249",
		["Polar Bear"] = "rbxassetid://1472532912",
		["Science Bear"] = "rbxassetid://1489734171",
		["Gummy Bear"] = "rbxassetid://1837410537",
		["Spirit Bear"] = "rbxassetid://3967304192",
		["Dapper Bear"] = "rbxassetid://8310373847",
		["Onett"] = "rbxassetid://2000457501",
		["Bucko Bee"] = "rbxassetid://1442863423",
		["Riley Bee"] = "rbxassetid://1442859163",
		["Bee Bear"] = "rbxassetid://2652424740",
		["Honey Bee"] = "rbxassetid://1472135114",
		["Stick Bug"] = "rbxassetid://134696927769330",
		["Robo Bear"] = "rbxassetid://11804999942",
	}
	task.defer(function()
		pcall(function()
			local bf = ReplicatedStorage:FindFirstChild("Buffs")
			if bf then
				for _, ch in ipairs(bf:GetChildren()) do
					if ch:IsA("Decal") and ch.Texture ~= "" then
						local clean = ch.Name:gsub("%s+Icon$", "")
						local id = tostring(ch.Texture):match("%d+")
						if id then _G.AtlasBoostIcons[clean] = "rbxassetid://" .. id end
					end
				end
			end
		end)
	end)
	do
		t212 = {
			["Paper Planter"] = "rbxassetid://8310368347",
			["Ticket Planter"] = "rbxassetid://8346910600",
			["Sticker Planter"] = "rbxassetid://15742519363",
			["Festive Planter"] = "rbxassetid://8310370747",
			["Plastic Planter"] = "rbxassetid://8284642158",
			["Candy Planter"] = "rbxassetid://8284643507",
			["Red Clay Planter"] = "rbxassetid://8284644329",
			["Blue Clay Planter"] = "rbxassetid://8284645953",
			["Tacky Planter"] = "rbxassetid://8284648621",
			["Pesticide Planter"] = "rbxassetid://8284650236",
			["Petal Planter"] = "rbxassetid://8284657454",
			["Heat-Treated Planter"] = "rbxassetid://8284652694",
			["Hydroponic Planter"] = "rbxassetid://8284655951",
			["The Planter Of Plenty"] = "rbxassetid://8310373847",
			None = "rbxassetid://10747384394"
		}
		local t213 = {
			Blue = "rbxassetid://11782096305",
			Red = "rbxassetid://11782094454",
			White = "rbxassetid://11782092199",
			Glitched = "rbxassetid://11782097887"
		}
		local Frame3 = instanceNew("Frame")
		Frame3.BackgroundColor3 = color32
		Frame3.BackgroundTransparency = 1
		Frame3.BorderSizePixel = 0
		Frame3.Position = UDim2.fromOffset(0, 25)
		Frame3.Size = UDim2.new(0, 90, 1, - 25)
		Frame3.Parent = ImageLabel
		local ScrollingFrame = instanceNew("ScrollingFrame")
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new()
		ScrollingFrame.ScrollBarThickness = 0
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		ScrollingFrame.Position = UDim2.fromOffset(5, 5)
		ScrollingFrame.Size = UDim2.new(1, 0, 1, - 72)
		ScrollingFrame.Parent = Frame3
		local UIPadding = instanceNew("UIPadding")
		UIPadding.PaddingRight = UDim.new(0, 10)
		UIPadding.PaddingBottom = UDim.new(0, 6)
		UIPadding.Parent = ScrollingFrame
		local UIListLayout = instanceNew("UIListLayout")
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 4)
		UIListLayout.Parent = ScrollingFrame
		local bottomTray = instanceNew("Frame")
		bottomTray.Name = "AtlasBottomTabs"
		bottomTray.BackgroundTransparency = 1
		bottomTray.AnchorPoint = Vector2.new(0, 1)
		bottomTray.Position = UDim2.new(0, 5, 1, - 6)
		bottomTray.Size = UDim2.new(1, - 10, 0, 58)
		bottomTray.Parent = Frame3
		local btl = instanceNew("UIListLayout")
		btl.SortOrder = Enum.SortOrder.LayoutOrder
		btl.VerticalAlignment = Enum.VerticalAlignment.Bottom
		btl.Padding = UDim.new(0, 4)
		btl.Parent = bottomTray
		t5._bottomTabTray = bottomTray
		if v98 then
			Frame3.BackgroundTransparency = 0
			ImageLabel.Size = UDim2.fromOffset(750, 407)
			vector2 = Vector2.new(750, 407)
			vector22 = Vector2.new(750, 407)
			local UICorner2 = instanceNew("UICorner")
			UICorner2.CornerRadius = UDim.new(0, 5)
			UICorner2.Parent = Frame3
		end
		local Frame4 = instanceNew("Frame")
		Frame4.Name = "Resize"
		Frame4.BackgroundTransparency = 1
		Frame4.BorderSizePixel = 0
		Frame4.Position = UDim2.new(1, - 20, 1, - 20)
		Frame4.Size = UDim2.fromOffset(20, 20)
		Frame4.Parent = ImageLabel
		Frame4.ZIndex = 4
		for gi = 1, 3 do
			local gl = instanceNew("Frame")
			gl.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
			gl.BackgroundTransparency = 0.35
			gl.BorderSizePixel = 0
			gl.AnchorPoint = Vector2.new(0.5, 0.5)
			gl.Rotation = -45
			gl.Size = UDim2.fromOffset(gi * 4 + 2, 1.5)
			gl.Position = UDim2.new(1, -(gi * 3.5), 1, -(gi * 3.5))
			gl.ZIndex = 5
			gl.Parent = Frame4
		end
		local UIDragDetector = instanceNew("UIDragDetector")
		UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		UIDragDetector.Parent = Frame4
		local Position2
		local u3906
		UIDragDetector.DragStart:Connect(function(p507)
			u3906 = p507
			Position2 = ImageLabel.Position
		end)
		UIDragDetector.DragContinue:Connect(function(c)
			local u = c.X - Position2.X.Offset
			local a = c.Y - Position2.Y.Offset
			if u >= vector2.X and a >= vector2.Y then
				ImageLabel.Size = UDim2.fromOffset(u, a)
				vector22 = Vector2.new(u, a)
			elseif u >= vector2.X then
				ImageLabel.Size = UDim2.fromOffset(u, vector2.Y)
				vector22 = Vector2.new(u, vector2.Y)
			elseif a >= vector2.Y then
				ImageLabel.Size = UDim2.fromOffset(vector2.X, a)
				vector22 = Vector2.new(vector2.X, a)
			else
				ImageLabel.Size = UDim2.fromOffset(vector2.X, vector2.Y)
				vector22 = Vector2.new(vector2.X, vector2.Y)
			end
			for c, v in t23 do
				v.Size = UDim2.fromScale(1, 0)
				t5.RefreshFolder(c)
			end
		end)
		t5._menuExpanded = true
		local _navBtns = {}
		local function _syncNavButtons(expanded)
			local isOn = (expanded ~= false)
			t5._menuExpanded = isOn
			for _, btn in ipairs(_navBtns) do
				if btn and btn.Parent then
					btn.Active = isOn
					btn.AutoButtonColor = isOn
					btn.BackgroundTransparency = isOn and 0.25 or 0.65
					btn.TextTransparency = isOn and 0 or 0.6
					btn.TextColor3 = isOn and Color3.fromRGB(218, 232, 250) or Color3.fromRGB(130, 140, 158)
				end
			end
		end
		v100(ImageLabel, "Atlas v1.3", function(p508)
			Frame4.Visible = p508
			_syncNavButtons(p508)
			TweenService:Create(ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
				Size = p508 and UDim2.fromOffset(vector22.X, vector22.Y) or UDim2.fromOffset(vector22.X, 25)
			}):Play()
		end)
		do
			local _navHistory = {}
			local _navIndex = 0
			local _navBusy = false
			local function _navGo(delta)
				if not t5._menuExpanded then return end
				local targetIdx = _navIndex + delta
				if targetIdx < 1 or targetIdx > #_navHistory then return end
				local tabName = _navHistory[targetIdx]
				local info = t5._tabs and t5._tabs[tabName]
				if info and info.activate then
					_navIndex = targetIdx
					_navBusy = true
					pcall(info.activate)
					_navBusy = false
				end
			end
			t5._pushNavHistory = function(tabName)
				if _navBusy or not tabName then return end
				if _navHistory[_navIndex] == tabName then return end
				for i = #_navHistory, _navIndex + 1, - 1 do
					table.remove(_navHistory, i)
				end
				table.insert(_navHistory, tabName)
				if#_navHistory > 30 then
					table.remove(_navHistory, 1)
				end
				_navIndex = #_navHistory
			end
			local topBar = ImageLabel:FindFirstChild("Bar")
			if topBar then
				local function makeNavBtn(txt, xOff, delta)
					local b = instanceNew("TextButton")
					b.Name = delta < 0 and "NavBack" or "NavForward"
					b.BackgroundColor3 = Color3.fromRGB(28, 23, 24)
					b.BackgroundTransparency = 0.15
					b.BorderSizePixel = 0
					b.Size = UDim2.fromOffset(20, 17)
					b.Position = UDim2.new(1, xOff, 0, 4)
					b.Font = Enum.Font.GothamBold
					b.TextSize = 13
					b.TextColor3 = Color3.fromRGB(237, 237, 237)
					b.Text = txt
					b.ZIndex = 3
					b.Parent = topBar
					local c = instanceNew("UICorner")
					c.CornerRadius = UDim.new(0, 4)
					c.Parent = b
					b.MouseButton1Click:Connect(function() _navGo(delta) end)
					table.insert(_navBtns, b)
					return b
				end
				makeNavBtn("‹", - 74, - 1)
				makeNavBtn("›", - 50, 1)
				_syncNavButtons(t5._menuExpanded)
			end
			if UserInputService.KeyboardEnabled then
				t10:Add("navKeybind", UserInputService.InputBegan:Connect(function(input, gameProcessed)
					if gameProcessed or UserInputService:GetFocusedTextBox() then return end
					local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
					if not ctrl then return end
					if input.KeyCode == Enum.KeyCode.Z then
						_navGo( - 1)
					elseif input.KeyCode == Enum.KeyCode.Y then
						_navGo(1)
					end
				end))
			end
		end
		v3813 = function(p509, p510)
			local clone = t7.ha:Clone()
			if p510 then
				clone.Size = UDim2.new(1, 0, 0, p510)
			end
			clone.Parent = p509.Box
		end
		v3814 = function(p511, p512, p513)
			local clone = t7.label:Clone()
			clone.Text = p511
			clone.Size = UDim2.new(1, 0, 0, 17)
			if p513 then
				t23[p512] = clone
				clone.AutomaticSize = Enum.AutomaticSize.Y
				clone.TextWrapped = true
				clone.Size = UDim2.new(1, 0, 0, TextService:GetTextSize(p511, 13, Enum.Font.GothamMedium, Vector2.new((v98 and vector22.X / 2 or vector22.X)- 47 - 15, 40)).Y)
			end
			clone.Parent = p512.Box
			if t8 and t8.featureSearch and t8.featureSearch.Register then
				t8.featureSearch.Register(p511, p512, clone, false, "Label")
			end
			return clone
		end
		t8.featureSearch = t8.featureSearch or { Entries = {} }
		t8.featureSearch.Register = function(label, folder, row, isFolder, kind)
			local txt = tostring(label or ""):match("^%s*(.-)%s*$") or ""
			if txt == "" or #txt > 90 then return end
			if type(folder) ~= "table" then return end
			table.insert(t8.featureSearch.Entries, {
				Text = txt,
				FolderApi = folder,
				FolderName = folder.FolderName,
				Row = row,
				IsFolder = isFolder == true,
				Kind = kind or (isFolder and "Section" or "Feature"),
			})
		end
		t5._tabs = t5._tabs or {}
		t5._folders = t5._folders or {}
		t5._folderTab = t5._folderTab or {}
		v3815 = function(p514, p515, p516, p517)
			local clone = t7.tabbutton:Clone()
			clone.Text = "   " .. p514
			clone.TextTruncate = Enum.TextTruncate.AtEnd
			local _tabIco = clone:FindFirstChild("ImageLabel")
			if _tabIco then
				_tabIco.Image = ""
				_tabIco.Visible = false
			end
			local clone2, clone3 = t7.tab:Clone()
			local Frame5 = clone2.Frame
			local Frame6
			t7[p514 .. "Tab1"] = clone2
			if v98 and p516 then
				clone3 = t7.tab:Clone()
				Frame6 = clone3.Frame
				t7[p514 .. "Tab2"] = clone3
				clone3.Position = UDim2.new(0.5, 47.5, 0, 30)
				clone2.Size = UDim2.new(0.5, - 47.5, 1, - 30)
				clone3.Size = clone2.Size
			end
			local function activateTab()
				if u91 ~= clone then
					if u89 then u89.Parent = nil end
					if u90 then
						u90.Parent = nil
					end
					if u91 then
						local _oldAcc = u91:FindFirstChild("_ActiveAccent")
						if _oldAcc then _oldAcc.Visible = false end
					local _oldIco = u91:FindFirstChild("ImageLabel")
					if _oldIco then _oldIco.Visible = false end
					TweenService:Create(u91, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = 1,
						TextColor3 = Color3.fromRGB(200, 200, 200)
					}):Play()
				end
				local _newAcc = clone:FindFirstChild("_ActiveAccent")
				if _newAcc then
					_newAcc.BackgroundColor3 = t8.themeColor or color35
					_newAcc.Visible = true
				end
				if _tabIco then
					_tabIco.Visible = false
				end
					clone.BackgroundColor3 = t8.themeColor or color35
					TweenService:Create(clone, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = 0.18,
						TextColor3 = Color3.fromRGB(237, 237, 237)
					}):Play()
					if AtlasV2 and AtlasV2.Store then
						AtlasV2.Store.set("ui:activeTab", p514)
					end
					clone2.Parent = ImageLabel
					u91 = clone
					u89 = clone2
					if v98 and p516 then
						clone3.Parent = ImageLabel
						u90 = clone3
					else
						u90 = nil
					end
					if t5._pushNavHistory then t5._pushNavHistory(p514) end
				end
			end
			t5._tabs[p514] = {
				name = p514,
				button = clone,
				tab1 = clone2,
				tab2 = clone3,
				frame1 = Frame5,
				frame2 = Frame6,
				activate = activateTab,
			}
			t5._folderTab[Frame5] = p514
			if Frame6 then t5._folderTab[Frame6] = p514 end
			clone.MouseEnter:Connect(function()
				if u91 ~= clone then
					TweenService:Create(clone, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = 0.65,
						TextColor3 = Color3.fromRGB(237, 237, 237)
					}):Play()
				end
			end)
			clone.MouseLeave:Connect(function()
				if u91 ~= clone then
					TweenService:Create(clone, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = 1,
						TextColor3 = Color3.fromRGB(200, 200, 200)
					}):Play()
				end
			end)
			clone.MouseButton1Click:Connect(activateTab)
			if p517 then
				local _initAcc = clone:FindFirstChild("_ActiveAccent")
				if _initAcc then
					_initAcc.Visible = false
				end
				TweenService:Create(clone, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundTransparency = 0.82
				}):Play()
				clone2.Parent = ImageLabel
				u91 = clone
				u89 = clone2
				if v98 and p516 then
					clone3.Parent = ImageLabel
					u90 = clone3
				else
					u90 = nil
				end
			end
			clone.Parent = ScrollingFrame
			return Frame5, Frame6
		end
		t5.OpenTab = function(tabName, folderTitle)
			local entry = t5._tabs and t5._tabs[tabName]
			if not entry then return false end
			pcall(entry.activate)
			if folderTitle and t5._folders then
				local folder = t5._folders[tabName .. "::" .. folderTitle]
				if folder then
					if not folder.Open then
						pcall(t5.ToggleFolder, folder, true, false)
					end
					task.defer(function()
						pcall(function()
							local inst = folder.Instance
							if not inst then return end
							local sc = inst.Parent
							while sc and not sc:IsA("ScrollingFrame") do sc = sc.Parent end
							if sc and sc:IsA("ScrollingFrame") then
								local _s = (_G._AtlasGetUiScale and _G._AtlasGetUiScale(sc)) or 1
								local targetY = math.max(0, (inst.AbsolutePosition.Y - sc.AbsolutePosition.Y) / _s + sc.CanvasPosition.Y - 8)
								sc.CanvasPosition = Vector2.new(0, targetY)
							end
							local existing = inst:FindFirstChild("_NavPulse")
							if existing then existing:Destroy() end
							local st = instanceNew("UIStroke")
							st.Name = "_NavPulse"
							st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							st.Color = Color3.fromRGB(110, 210, 255)
							st.Thickness = 1.5
							st.Transparency = 0.1
							st.Parent = inst
							TweenService:Create(st, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Transparency = 1
							}):Play()
							task.delay(1.2, function()
								if st and st.Parent then st:Destroy() end
							end)
						end)
					end)
				end
			end
			return true
		end
		v3816 = function(p518, p519, p520)
			local t214 = {
				Dropdowns = {}
			}
			local clone = t7.folder:Clone()
			local TextButton = clone.TextButton
			local Frame5 = clone.Frame
			local Box = clone.Box
			n1 += 1
			t7[n1] = Box
			Box.Parent = nil
			n1 += 1
			t7[n1] = Frame5
			Frame5.Size = UDim2.new(1, 0, 0, 1)
			Frame5.Position = UDim2.fromOffset(0, 23)
			Frame5.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
			Frame5.BackgroundTransparency = 0.55
			Frame5.Parent = nil
			local _fa = TextButton:FindFirstChild("_FolderAccent")
			if _fa then
				_fa.Visible = false
			end
			TextButton.Text = "  " .. p518
			do
				local _fc = clone:FindFirstChildOfClass("UICorner") or instanceNew("UICorner")
				_fc.CornerRadius = UDim.new(0, 6)
				_fc.Parent = clone
				if not clone:FindFirstChild("_FolderBorder") then
					local _fs = instanceNew("UIStroke")
					_fs.Name = "_FolderBorder"
					_fs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					_fs.Color = Color3.fromRGB(65, 67, 71)
					_fs.Transparency = 0.45
					_fs.Thickness = 1
					_fs.Parent = clone
				end
			end
			-- Pin badges moved to Debug -> Top Bar & Smart Search dropdown list
			local host = v98 and p520 or p519
			clone.Parent = host
			TextButton.MouseButton1Click:Connect(function()
				t5.ToggleFolder(t214, not t214.Open, true)
			end)
			t214.Instance = clone
			t214.Indicator = TextButton.ImageLabel
			t214.Frame = Frame5
			t214.Box = Box
			t214.FolderName = p518
			local tName = t5._folderTab and t5._folderTab[host]
			if tName and t5._folders then
				t5._folders[tName .. "::" .. p518] = t214
			end
			if t8 and t8.featureSearch and t8.featureSearch.Register then
				t8.featureSearch.Register(p518, t214, clone, true, "Section")
			end
			return t214
		end
		local function _getScaleOf(inst)
			local cur = inst
			while cur do
				local sc = cur:FindFirstChildOfClass("UIScale")
				if sc and sc.Scale and sc.Scale > 0.05 then
					return sc.Scale
				end
				cur = cur.Parent
			end
			return 1
		end
		_G._AtlasGetUiScale = _getScaleOf
		t5.GetUiScale = _getScaleOf
		local function _calcFolderHeight(folder)
			local box = folder and folder.Box
			if not box then return folder and (folder._closedHeight or 38) or 38 end
			local uiScale = _getScaleOf(folder.Instance or box)
			local padTop, padBot = 0, 0
			local uiPad = box:FindFirstChildOfClass("UIPadding")
			if uiPad then
				padTop = uiPad.PaddingTop.Offset
				padBot = uiPad.PaddingBottom.Offset
			end
			local closedH = folder._closedHeight or 23
			local boxTop = folder._compactBoxTop and (closedH + 1) or 21
			local headerBase = boxTop + padTop + padBot
			local _gridL = box:FindFirstChildOfClass("UIGridLayout")
			if _gridL then
				local _visCnt = 0
				for _, child in ipairs(box:GetChildren()) do
					if child:IsA("GuiObject") and child.Visible then
						_visCnt += 1
					end
				end
				local _rows = math.ceil(_visCnt / 2)
				local gridSum = _rows * (_gridL.CellSize.Y.Offset + _gridL.CellPadding.Y.Offset)
				local absSum = _gridL.AbsoluteContentSize.Y / uiScale
				return headerBase + math.max(gridSum, absSum) + 12
			end
			local _listL = box:FindFirstChildOfClass("UIListLayout")
			local padY = _listL and _listL.Padding.Offset or 4
			local childSum, visN = 0, 0
			for _, child in ipairs(box:GetChildren()) do
				if child:IsA("GuiObject") and child.Visible then
					local ch = child.AbsoluteSize.Y / uiScale
					if ch <= 0 then
						ch = child.Size.Y.Offset
					end
					childSum += math.max(0, ch)
					visN += 1
				end
			end
			if visN > 1 then
				childSum += (visN - 1) * padY
			end
			local absSum = (_listL and _listL.AbsoluteContentSize.Y or 0) / uiScale
			return headerBase + math.max(childSum, absSum) + 12
		end
		local function _cancelFolderSizeTween(folder)
			if folder and folder._sizeTween then
				pcall(function() folder._sizeTween:Cancel() end)
				folder._sizeTween = nil
			end
		end
		local function _setFolderHeightNow(folder, newH)
			if not (folder and folder.Instance and folder.Instance.Parent) then return end
			_cancelFolderSizeTween(folder)
			folder.StartSize = newH
			folder.Instance.Size = UDim2.new(1, 0, 0, newH)
		end
		local function _hookFolderAutoSize(folder)
			if folder._layoutHooked or not folder.Box then return end
			local layout = folder.Box:FindFirstChildOfClass("UIListLayout") or folder.Box:FindFirstChildOfClass("UIGridLayout")
			if not layout then return end
			folder._layoutHooked = true
			layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if folder.Open and not folder.IgnoreTween and folder.Instance and folder.Instance.Parent and folder.Box and folder.Box.Parent then
					local newH = _calcFolderHeight(folder)
					local curH = folder.Instance.Size.Y.Offset
					if math.abs((folder.StartSize or 0) - newH) >= 2 or (folder.Open and curH < newH - 2) then
						_setFolderHeightNow(folder, newH)
					end
				end
			end)
		end
		t5.RefreshFolder = function(p521)
			if p521.StartSize or p521.Open then
				for k in p521.Dropdowns do
					k.Open = false
					k.Box.Size = UDim2.new(1, 0, 1, - 20)
					k.Objects.CanvasSize = UDim2.new()
					k.Instance.Size =(k.Options and k.Options.Full) and UDim2.new(1, - 4, 0, 20) or UDim2.fromOffset(k.Instance.Size.X.Offset, 20)
					k.Indicator.Rotation = - 90
				end
				_cancelFolderSizeTween(p521)
				local startSize = _calcFolderHeight(p521)
				p521.StartSize = startSize
				local closedH = p521._closedHeight or 23
				local tw = TweenService:Create(p521.Instance, tweenInfo, {
					Size = p521.Open and UDim2.new(1, 0, 0, startSize) or UDim2.new(1, 0, 0, closedH)
				})
				p521._sizeTween = tw
				tw.Completed:Connect(function()
					if p521._sizeTween == tw then p521._sizeTween = nil end
				end)
				tw:Play()
				if p521.Open and not p521.IgnoreTween then
					task.defer(function()
						if p521.Open and p521.Box and p521.Box.Parent and p521.Instance and p521.Instance.Parent then
							local settledH = _calcFolderHeight(p521)
							if settledH > (p521.StartSize or 0) + 1 or math.abs((p521.StartSize or 0) - settledH) >= 2 then
								_setFolderHeightNow(p521, settledH)
							end
						end
					end)
				end
			end
		end
		t5.ToggleFolder = function(p522, p523, p524)
			if p523 and p522.OnFirstOpen then
				local OnFirstOpen = p522.OnFirstOpen
				p522.OnFirstOpen = nil
				OnFirstOpen[1](OnFirstOpen[2], OnFirstOpen[3], OnFirstOpen[4], OnFirstOpen[5])
			end
			_cancelFolderSizeTween(p522)
			local startSize = p522.StartSize or 37
			local closedH = p522._closedHeight or 23
			p522.Open = p523
			p522.Frame.Visible = p523
			if p523 then
				p522.Frame.Size = UDim2.new(1, 0, 0, 1)
				p522.Frame.Position = UDim2.fromOffset(0, closedH)
				p522.Frame.BackgroundColor3 = Color3.fromRGB(65, 67, 71)
				p522.Frame.BackgroundTransparency = 0.55
			end
			if p522._compactBoxTop then
				local boxTop = closedH + 1
				p522.Box.Position = UDim2.fromOffset(0, boxTop)
				p522.Box.Size = UDim2.new(1, 0, 1, -boxTop)
			else
				p522.Box.Position = UDim2.fromOffset(0, 21)
				p522.Box.Size = UDim2.new(1, 0, 1, -21)
			end
			p522.Instance.ClipsDescendants = true
			p522.Box.BackgroundTransparency = p523 and 0.96 or 1
			p522.Box.ClipsDescendants = true
			p522.Box.Parent = p523 and p522.Instance or nil
			p522.Frame.Parent = p523 and p522.Instance or nil
			if not p522.StartSize or p523 and not p522.IgnoreTween then
				startSize = _calcFolderHeight(p522)
				p522.StartSize = startSize
			end
			if p523 then
				_hookFolderAutoSize(p522)
			end
			if p524 then
				local uDim2 = p523 and not p522.IgnoreTween and UDim2.new(1, 0, 0, startSize)
				local tw = TweenService:Create(p522.Instance, tweenInfo, {
					Size = uDim2 or UDim2.new(1, 0, 0, closedH)
				})
				p522._sizeTween = tw
				tw.Completed:Connect(function()
					if p522._sizeTween == tw then p522._sizeTween = nil end
				end)
				tw:Play()
				TweenService:Create(p522.Indicator, tweenInfo, {
					Rotation = p523 and 90 or 180
				}):Play()
			else
				p522.Instance.Size = p523 and not p522.IgnoreTween and UDim2.new(1, 0, 0, startSize) or UDim2.new(1, 0, 0, closedH)
				p522.Indicator.Rotation = p523 and 90 or 180
			end
			-- Re-measure after parented layout settles so AutomaticSize / multi-line rows never clip at the bottom
			if p523 and not p522.IgnoreTween then
				local function _resyncHeight()
					if p522.Open and p522.Box and p522.Box.Parent and p522.Instance and p522.Instance.Parent then
						local settledH = _calcFolderHeight(p522)
						local curH = p522.Instance.Size.Y.Offset
						if math.abs((p522.StartSize or 0) - settledH) >= 2 or curH < settledH - 2 then
							_setFolderHeightNow(p522, settledH)
						end
					end
				end
				task.defer(_resyncHeight)
				task.delay(0.22, _resyncHeight)
			end
		end
		v3817 = function(p525, p526, p527)
			local clone = t7.button:Clone()
			clone.Text = p525
			clone.Size = UDim2.fromOffset(TextService:GetTextSize(p525, 13, Enum.Font.GothamBold, Vector2.new(200, 200)).X + 20, 20)
			clone.Parent = p526.Box
			if t8 and t8.featureSearch and t8.featureSearch.Register then
				t8.featureSearch.Register(p525, p526, clone, false, "Button")
			end
			table.insert(t8.uicolor, {
				clone,
				clone.BackgroundColor3
			})
			clone.MouseButton1Click:Connect(function()
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = "rbxassetid://266543268"
				ImageLabel2.ImageTransparency = 0.5
				ImageLabel2.Parent = clone
				local mouse = LocalPlayer:GetMouse()
				local _rs = _getScaleOf(clone)
				ImageLabel2.Position = UDim2.fromOffset((mouse.X - ImageLabel2.AbsolutePosition.X) / _rs, (mouse.Y - ImageLabel2.AbsolutePosition.Y) / _rs)
				local _cw, _ch = clone.AbsoluteSize.X / _rs, clone.AbsoluteSize.Y / _rs
				local v3942 = math.max(_cw, _ch) * 1.5
				ImageLabel2:TweenSizeAndPosition(UDim2.fromOffset(v3942, v3942), UDim2.new(0.5, - v3942 / 2, 0.5, - v3942 / 2), "Out", "Quad", 0.5, false, nil)
				local tween = TweenService:Create(ImageLabel2, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
					ImageTransparency = 1
				})
				tween:Play()
				p527()
				tween.Completed:Wait()
				ImageLabel2:Destroy()
			end)
			return {Instance = clone}
		end
		v3818 = function(p528, p529, p530, p531, p532, p533, p534)
			local t216 = {}
			local clone = t7.switch:Clone()
			local TextButton = clone.TextButton
			local TextLabel4 = TextButton.TextLabel
			if not p534 then
				table.insert(t8.uicolor, {
					TextButton,
					TextButton.BackgroundColor3
				})
			end
			TextLabel4.Text = p528
			clone.Parent = p529.Box
			if t8 and t8.featureSearch and t8.featureSearch.Register then
				t8.featureSearch.Register(p528, p529, clone, false, "Toggle")
			end
			if p533 and p533.Tooltip then
				local ImageButton = instanceNew("ImageButton")
				ImageButton.AutoButtonColor = false
				ImageButton.BackgroundTransparency = 1
				ImageButton.Image = "rbxassetid://10723415903"
				ImageButton.ImageTransparency = 0.5
				ImageButton.Position = UDim2.new(1, - 15, 0, 2.5)
				ImageButton.Size = UDim2.fromOffset(15, 15)
				ImageButton.Parent = clone
				ImageButton.MouseEnter:Connect(function()
					ImageButton.ImageTransparency = 0.1
				end)
				ImageButton.MouseLeave:Connect(function()
					ImageButton.ImageTransparency = 0.5
				end)
				ImageButton.MouseButton1Click:Connect(function()
					u43(p528, p533.Tooltip, ImageButton)
				end)
			end
			if p533 and p533.Icon then
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = p533.Icon
				ImageLabel2.Position = UDim2.fromOffset(5, 5)
				ImageLabel2.Size = UDim2.fromOffset(12, 12)
				ImageLabel2.Parent = clone
				TextButton.Position = UDim2.fromOffset(22, 0)
			end
			TextButton.MouseButton1Click:Connect(function()
				t5.ToggleSwitch(t216)
			end)
			t216.Callback = p530
			t216.Value1 = p531
			t216.Value2 = p532
			t216.Options = p533
			t216.Toggled = false
			t216.Instance = clone
			t216.TextButton = TextButton
			t216.Title = TextLabel4
			t216.Text = p528
			return t216
		end
		t5.ToggleSwitch = function(p535, p536, p537)
			if p536 ~= nil then
				p535.Toggled = not p536
			end
			local Options = p535.Options
			local v3951
			local Value1 = p535.Value1
			if not p535.Toggled and Options then
				if Options.FaceFires and not t12.face.fires then
					u43(p535.Text, "Face fires must be enabled")
					v3951 = true
				elseif Options.Cannon and t12.vars.movement == "Walk" and not t12.vars.cannon then
					u43(p535.Text, "You must enable the red cannon")
					v3951 = true
				elseif Options.Bee and (not t12.hive.bee or not next(t12.hive.bee)) then
					u43(p535.Text, "No bee selected")
					v3951 = true
				elseif Options.Group then
					local groups = u60(ClientStatCache.Get, nil, "Groups")
					local v3954
					for _, group in ipairs(groups) do
						if group == 3982592 then
							v3954 = true
							break
						end
					end
					if not v3954 then
						u43(p535.Text, "You must join the bss group")
						v3951 = true
					end
				end
				if v3951 then
					if Value1 then
						Value1[p535.Value2] = false
						if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
					end
					return
				end
			end
			local toggled = not p535.Toggled
			p535.TextButton.Text = toggled and utf8.char(10003) or ""
			p535.Toggled = toggled
			if Value1 then
				Value1[p535.Value2] = toggled
				if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			end
			if not p537 then
				local Callback = p535.Callback
				if Callback then
					Callback(toggled)
				end
			end
		end
		v3819 = function(p538, p539, p540, p541, p542, p543)
			local clone = t7.textbox:Clone()
			local TextBox = clone.TextBox
			if p543 and p543.Size then
				clone.Size = UDim2.fromOffset(p543.Size, 20)
			end
			TextBox.PlaceholderText = p538
			clone.Parent = p539.Box
			if t8 and t8.featureSearch and t8.featureSearch.Register then
				t8.featureSearch.Register(p538, p539, clone, false, "Input")
			end
			TextBox.FocusLost:Connect(function()
				if p543 and p543.Number then
					local v3961 = tonumber(TextBox.Text)
					if not v3961 then
						TextBox.Text = ""
						return
					end
					if p541 then
						p541[p542] = v3961
						if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
					end
					if p540 then
						p540(v3961)
					end
				else
					if p541 then
						p541[p542] = TextBox.Text
						if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
					end
					if p540 then
						p540(TextBox.Text)
					end
				end
				if p543 and p543.Clear then
					TextBox.Text = ""
				end
			end)
			return {
				Instance = TextBox,
				Callback = p540,
				Number = p543 and p543.Number,
				Clear = p543 and p543.Clear
			}
		end
		t5.SetTextBox = function(p544, p545)
			local text = p545 or ""
			if p544.Number then
				local v3963 = tonumber(text)
				if not v3963 then
					p544.Instance.Text = ""
					return
				end
				if not p544.Clear then
					p544.Instance.Text = text
				end
				if p544.Callback then
					p544.Callback(v3963)
				end
			else
				if not p544.Clear then
					p544.Instance.Text = text
				end
				if p544.Callback then
					p544.Callback(text)
				end
			end
		end
		v3820 = function(p546, p547, p548, p549, p550, p551, p552, p553)
			local t217 = {}
			local clone = t7.dropdown:Clone()
			if p553 then
				if p553.Width then
					clone.Size = UDim2.fromOffset(p553.Width, 20)
				elseif p553.Full then
					clone.Size = UDim2.new(1, - 4, 0, 20)
				end
			end
			local Frame5 = clone.Frame
			local ScrollingFrame2 = Frame5.ScrollingFrame
			local TextButton = clone.TextButton
			local ImageLabel2 = TextButton.ImageLabel
			TextButton.Text = "   " .. p546
			clone.Parent = p547.Box
			if t8 and t8.featureSearch and t8.featureSearch.Register then
				t8.featureSearch.Register(p546, p547, clone, false, "Dropdown")
			end
			TextButton.MouseButton1Click:Connect(function()
				if t217.ItemCount > 0 then
					t5.ToggleDropdown(t217, p547, not t217.Open)
				end
			end)
			t217.Options = p553
			t217.Callback = p550
			t217.Value1 = p551
			t217.Value2 = p552
			t217.ItemCount = 0
			t217.Items = {}
			t217.Instance = clone
			t217.Indicator = ImageLabel2
			t217.Box = Frame5
			t217.Objects = ScrollingFrame2
			t217.Button = TextButton
			t217.Text = p546
			if p553 and p553.Start then
				t5.AddDropdownItem(t217, p547, p553.Start)
			end
			if p548 == "Players" then
				for _, v in Players:GetPlayers() do
					if v ~= LocalPlayer then
						t5.AddDropdownItem(t217, p547, v.Name)
					end
				end
				n1 += 1
				t10:Add(n1, Players.PlayerAdded:Connect(function(player)
					t5.AddDropdownItem(t217, p547, player.Name)
				end))
				n1 += 1
				t10:Add(n1, Players.PlayerRemoving:Connect(function(player)
					t5.RemoveDropdownItem(t217, player.Name)
				end))
			elseif p548 then
				local v3972 = p548
				if p549 then
					v3972 = {}
					for k in p548 do
						table.insert(v3972, k)
					end
					table.sort(v3972)
				end
				for _, v in ipairs(v3972) do
					t5.AddDropdownItem(t217, p547, v)
				end
			end
			if p553 and p553.Field then
				table.insert(t8.fields, {
					t217,
					p547
				})
			end
			if p547.Dropdowns then
				p547.Dropdowns[t217] = true
			end
			return t217
		end
		local function v3976(p554, p555, p556)
			local v3977 = p554[3]
			local v3978 = v3977 and "       " or "   "
			local v3979 = v3977 and "      " or " "
			return p556 and "   " .. utf8.char(10003) .. v3979 .. p555 or v3978 .. p555, v3977 and (p556 and 20 or 5)
		end
		t5.ToggleDropdown = function(p557, p558, p559)
			p557.Open = p559
			p557.Box.Size = UDim2.new(1, 0, 1, p559 and - 24 or - 20)
			local Options = p557.Options
			local n94 = 0
			if p559 then
				n94 = p557.ItemCount * 20 + 5
				if n94 > 160 then
					p557.Objects.CanvasSize = UDim2.new(1, 0, 1, n94 - 160)
					n94 = 160
				end
			else
				p557.Objects.CanvasSize = UDim2.new()
			end
			local targetH = n94 +(p559 and 24 or 20)
			TweenService:Create(p557.Instance, tweenInfo, {
				Size = Options and Options.Full and UDim2.new(1, - 4, 0, targetH) or UDim2.fromOffset(p557.Instance.Size.X.Offset, targetH)
			}):Play()
			TweenService:Create(p557.Indicator, tweenInfo, {
				Rotation = p559 and 90 or - 90
			}):Play()
			if not p558.IgnoreTween and p558.Instance then
				local n95 = 0
				for k in p558.Dropdowns do
					if k.Open then
						local v3984 = k.ItemCount * 20 + 5
						if v3984 > 160 then
							v3984 = 160
						end
						n95 += v3984 + 4
					end
				end
				TweenService:Create(p558.Instance, tweenInfo, {
					Size = UDim2.new(1, 0, 0, p558.StartSize + n95)
				}):Play()
			end
			if not p559 and Options and Options.Close then
				local t218 = {}
				for k, item in p557.Items do
					if item[2] then
						t218[k] = true
						item[2] = false
						local v3988, v3989 = v3976(item, k, false)
						item[1].Text = v3988
						if v3989 then
							item[3].Position = UDim2.new(0, v3989, 0.5, - 7.5)
						end
					end
				end
				p557.Callback(t218)
			end
		end
		t5.AddDropdownItem = function(p560, p561, p562)
			local clone = t7.dropdownitem:Clone()
			table.insert(t8.uicolor, {
				clone,
				clone.BackgroundColor3
			})
			local Options = p560.Options
			local Callback = p560.Callback
			local Value1 = p560.Value1
			local Value22 = p560.Value2
			local Blacklist = Options and Options.Blacklist
			local v3996 = Blacklist
			local t219 = {
				clone,
				v3996
			}
			p560.Items[p562] = t219
			p560.ItemCount += 1
			if Options and (Options.Field or Options.Planter or Options.Drives or (Options.IconMap and Options.IconMap[p562])) then
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				local _icVal = Options.Field and t211[p562] or Options.Planter and t212[p562] or Options.Drives and t213[p562] or Options.IconMap[p562]
				if type(_icVal) == "table" then
					ImageLabel2.Image = _icVal.image or ""
					ImageLabel2.ImageRectOffset = _icVal.offset or Vector2.zero
					ImageLabel2.ImageRectSize = _icVal.size or Vector2.new(64, 64)
				else
					ImageLabel2.Image = _icVal or ""
				end
				ImageLabel2.ScaleType = Enum.ScaleType.Fit
				ImageLabel2.Position = UDim2.new(0, v3996 and 20 or 5, 0.5, - 7.5)
				ImageLabel2.Size = UDim2.fromOffset(15, 15)
				ImageLabel2.Parent = clone
				ImageLabel2.ZIndex = 2
				t219[3] = ImageLabel2
			end
			clone.Text = v3976(t219, p562, v3996)
			clone.Parent = p560.Objects
			local _cEnter = clone.MouseEnter:Connect(function()
				clone.BackgroundTransparency = 0
			end)
			local _cLeave = clone.MouseLeave:Connect(function()
				clone.BackgroundTransparency = 1
			end)
			local _cClick
			if Options and Options.Multiple then
				_cClick = clone.MouseButton1Click:Connect(function()
					local v3999 = not t219[2]
					t219[2] = v3999
					local v4000, v4001 = v3976(t219, p562, v3999)
					clone.Text = v4000
					if v4001 then
						t219[3].Position = UDim2.new(0, v4001, 0.5, - 7.5)
					end
					if not Options or not Options.Close then
						local t220 = {}
						local v4003
						for k, item in p560.Items do
							local v4006 = item[2]
							if Blacklist and not v4006 or not Blacklist and v4006 then
								t220[k] = true
							end
						end
						if Value1 then
							v4003 = Value1[Value22]
							Value1[Value22] = t220
							if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
						end
						if Callback then
							Callback(t220, v4003)
						end
					end
				end)
			else
				_cClick = clone.MouseButton1Click:Connect(function()
					t5.ToggleDropdown(p560, p561, false)
					local v4007
					if not Options or not Options.Clear then
						local hasBtnIcon = Options and Options.IconMap and Options.IconMap[p562]
						p560.Button.Text =(hasBtnIcon and "       " or "   ") .. p560.Text .. ": " .. p562
					end
					if Value1 then
						v4007 = Value1[Value22]
						Value1[Value22] = p562
						if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
					end
					if Callback then
						Callback(p562, v4007)
					end
				end)
			end
			t219[4] = {_cEnter, _cLeave, _cClick}
		end
		t5.RemoveDropdownItem = function(p563, p564)
			local v4008 = p563.Items[p564]
			if v4008 then
				if type(v4008[4]) == "table" then
					for _, cn in ipairs(v4008[4]) do
						pcall(function() cn:Disconnect() end)
					end
					v4008[4] = nil
				end
				v4008[1]:Destroy()
				p563.Items[p564] = nil
				p563.ItemCount -= 1
			end
		end
		t5.RemoveAllDropdownItems = function(p565)
			for _, item in p565.Items do
				if type(item[4]) == "table" then
					for _, cn in ipairs(item[4]) do
						pcall(function() cn:Disconnect() end)
					end
					item[4] = nil
				end
				item[1]:Destroy()
			end
			p565.Items = {}
			p565.ItemCount = 0
		end
		t5.SetDropdown = function(p566, p567)
			local Options = p566.Options
			local Callback = p566.Callback
			local Value1 = p566.Value1
			local Value22 = p566.Value2
			if Options and Options.Multiple then
				local Blacklist = Options.Blacklist
				if p567 then
					for k, v in p567 do
						local v4018
						if Blacklist then
							v4018 = not v
						else
							v4018 = v
						end
						local v4019 = p566.Items[k]
						if v4019 then
							v4019[2] = v4018
							local v4020, v4021 = v3976(v4019, k, v4018)
							v4019[1].Text = v4020
							if v4021 then
								v4019[3].Position = UDim2.new(0, v4021, 0.5, - 7.5)
							end
						end
					end
				end
				for k in p566.Items do
					if not p567 or rawget(p567, k) == nil then
						local v4023 = Blacklist and true or nil
						local v4024 = p566.Items[k]
						if v4024 then
							v4024[2] = v4023
							local v4025, v4026 = v3976(v4024, k, v4023)
							v4024[1].Text = v4025
							if v4026 then
								v4024[3].Position = UDim2.new(0, v4026, 0.5, - 7.5)
							end
						end
					end
				end
			else
				p566.Button.Text = p567 and "   " .. p566.Text .. ": " .. p567 or "   " .. p566.Text
			end
			local v4027
			if Value1 then
				v4027 = Value1[Value22]
				Value1[Value22] = p567
				if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			end
			if Callback then
				Callback(p567, v4027)
			end
		end
	end
	v3821 = function(p568, p569, p570, p571, p572, p573, p574, p575)
		local t221 = {}
		local X
		local X2
		local clone = t7.slider:Clone()
		clone.Parent = p569.Box
		if t8 and t8.featureSearch and t8.featureSearch.Register then
			t8.featureSearch.Register(p568, p569, clone, false, "Slider")
		end
		local Frame3 = clone.Frame
		local Value4 = clone.Value
		Value4.Position = UDim2.new(1, - 88, 0.5, - 10)
		Value4.Size = UDim2.fromOffset(80, 20)
		Value4.TextXAlignment = Enum.TextXAlignment.Right
		Value4.TextTruncate = Enum.TextTruncate.AtEnd
		local UIDragDetector = clone.TextButton.UIDragDetector
		local Left = p575 and p575.Left
		local Scale = p575 and p575.Scale
		local Decimal = p575 and p575.Decimal
		local Res = p575 and p575.Res
		local TextLabel4 = clone.TextLabel
		TextLabel4.Text = Left and "   " .. p568 or p568
		TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
		if Left then
			TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel4.Position = UDim2.new(0, 0, 0.5, - 10)
			TextLabel4.Size = UDim2.new(1, - 92, 0, 20)
		end
		local ZeroCenter = p575 and p575.ZeroCenter and p571 < 0 and p572 > 0
		local zeroFrac = ZeroCenter and (-p571 / (p572 - p571)) or 0
		local function _sliderScale()
			return (_G._AtlasGetUiScale and _G._AtlasGetUiScale(clone)) or 1
		end
		local function _applySliderBar(val, _wPx)
			if p572 <= p571 then return end
			local vf = math.clamp((val - p571) / (p572 - p571), 0, 1)
			if ZeroCenter then
				local lf = math.min(zeroFrac, vf)
				local sf = math.abs(vf - zeroFrac)
				Frame3.Position = UDim2.new(lf, 0, 0, 0)
				Frame3.Size = UDim2.new(sf, 0, 0, 20)
			else
				Frame3.Position = UDim2.fromOffset(0, 0)
				Frame3.Size = UDim2.new(vf, 0, 0, 20)
			end
		end
		if ZeroCenter then
			local zMark = instanceNew("Frame")
			zMark.Name = "_ZeroMark"
			zMark.BackgroundColor3 = Color3.fromRGB(220, 222, 240)
			zMark.BackgroundTransparency = 0.45
			zMark.BorderSizePixel = 0
			zMark.AnchorPoint = Vector2.new(0.5, 0)
			zMark.Position = UDim2.new(zeroFrac, 0, 0, 1)
			zMark.Size = UDim2.new(0, 2, 1, -2)
			zMark.ZIndex = (Frame3.ZIndex or 1) + 1
			zMark.Parent = clone
		end
		local function _applyDragAtX(screenX)
			local absX = clone.AbsolutePosition.X
			local absW = clone.AbsoluteSize.X
			if not absW or absW <= 0 then return end
			local _sc = _sliderScale()
			local e = math.clamp(screenX - absX, 0, absW)
			local frac = math.clamp(e / absW, 0, 1)
			local rawVal = t221.Min + (frac * (t221.Max - t221.Min))
			local c = Res and (math.floor(math.floor(rawVal / Res + 0.5) * Res * 1000 + 0.5) / 1000) or (Decimal and math.floor(rawVal * 10 + 0.5) / 10 or math.floor(rawVal + 0.5))
			c = math.clamp(c, t221.Min, t221.Max)
			if ZeroCenter then
				_applySliderBar(rawVal, absW / _sc)
			else
				Frame3.Position = UDim2.fromOffset(0, 0)
				Frame3.Size = UDim2.new(frac, 0, 0, 20)
			end
			Value4.Text = (p575 and p575.Format) and p575.Format(c) or c
			local h
			if p573 then
				h = p573[p574]
				p573[p574] = c
			end
			if p570 and h ~= c then
				p570(c)
			end
		end
		UIDragDetector.DragStart:Connect(function(pos)
			X = clone.AbsolutePosition.X
			X2 = clone.AbsoluteSize.X
			if pos and type(pos.X) == "number" then
				_applyDragAtX(pos.X)
			end
		end)
		UIDragDetector.DragContinue:Connect(function(c)
			if not X or not X2 or X2 <= 0 then
				X = clone.AbsolutePosition.X
				X2 = clone.AbsoluteSize.X
			end
			if c and type(c.X) == "number" then
				_applyDragAtX(c.X)
			end
		end)
		UIDragDetector.DragEnd:Connect(function()
			-- Snap indicator smoothly to the final discrete value
			local curV = p573 and p574 and tonumber(p573[p574])
			if curV ~= nil and clone and clone.Parent then
				_applySliderBar(curV, clone.AbsoluteSize.X / _sliderScale())
			end
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
		end)
		clone.TextButton.MouseButton1Down:Connect(function(mx)
			if type(mx) == "number" then
				_applyDragAtX(mx)
			end
		end)
		t221.Options = p575
		t221.Callback = p570
		t221.Value1 = p573
		t221.Value2 = p574
		t221.Min = p571
		t221.Max = p572
		t221.ZeroCenter = ZeroCenter
		t221.ZeroFrac = zeroFrac
		t221.Instance = clone
		t221.Indicator = Frame3
		t221.Value = Value4
		t221.Text = TextLabel4
		local _initN = p573 and p574 and tonumber(p573[p574])
		if _initN ~= nil then
			local initRaw = math.clamp(_initN, p571, p572)
			local initDisp = Res and (math.floor(math.floor(initRaw / Res + 0.5) * Res * 1000 + 0.5) / 1000) or (Decimal and math.floor(initRaw * 10) / 10 or math.floor(initRaw))
			Value4.Text =(p575 and p575.Format) and p575.Format(initDisp) or initDisp
			task.defer(function()
				if clone and clone.Parent and p572 > p571 then
					_applySliderBar(initDisp, clone.AbsoluteSize.X / _sliderScale())
				end
			end)
		end
		return t221
	end
	t5.SetSlider = function(p576, p577, p578, p579)
		local v4043 = math.clamp(p577, p576.Min, p576.Max)
		local Res = p576.Options and p576.Options.Res
		local Decimal = p576.Options and p576.Options.Decimal
		local Scale = p576.Options and p576.Options.Scale
		local text = Res and (math.floor(math.floor(v4043 / Res + 0.5) * Res * 1000 + 0.5) / 1000) or Decimal and math.floor(v4043 * 10 + 0.5) / 10 or math.floor(v4043 + 0.5)
		local span = math.max(0.0001, p576.Max - p576.Min)
		local vf = math.clamp((text - p576.Min) / span, 0, 1)
		if p576.ZeroCenter then
			local zf = p576.ZeroFrac or (-p576.Min / span)
			local lf = math.min(zf, vf)
			local sf = math.abs(vf - zf)
			p576.Indicator.Position = UDim2.new(lf, 0, 0, 0)
			p576.Indicator.Size = UDim2.new(sf, 0, 0, 20)
		else
			p576.Indicator.Position = UDim2.fromOffset(0, 0)
			p576.Indicator.Size = UDim2.new(vf, 0, 0, 20)
		end
		p576.Value.Text =(p576.Options and p576.Options.Format) and p576.Options.Format(text) or text
		local Callback = p576.Callback
		local Value1 = p576.Value1
		local v4049
		if Value1 then
			v4049 = Value1[p576.Value2]
			Value1[p576.Value2] = text
			if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
		end
		if Callback and not (p578 or v4049 == text) then
			Callback(text)
		end
	end
	local function v4050(p580, p581, p582)
		local color36 = Color3.fromHSV(p580, p581, p582)
		local v4052 = math.round(color36.R * 255)
		local v4053 = math.round(color36.G * 255)
		local v4054 = math.round(color36.B * 255)
		return color36, string.format("#%02X%02X%02X", v4052, v4053, v4054), string.format("%d, %d, %d", v4052, v4053, v4054)
	end
	v3822 = function(p583, p584, p585, p586, p587, defaultColor)
		local clone = t7.button:Clone()
		clone.Text = p583
		clone.Size = UDim2.fromOffset(TextService:GetTextSize(p583, 13, Enum.Font.GothamBold, Vector2.new(200, 200)).X + 20, 20)
		clone.Parent = p584.Box
		if t8 and t8.featureSearch and t8.featureSearch.Register then
			t8.featureSearch.Register(p583, p584, clone, false, "Color")
		end
		table.insert(t8.uicolor, {
			clone,
			clone.BackgroundColor3
		})
		clone.MouseButton1Click:Connect(function()
			if u42 then
				u42[1]:Destroy()
				u42 = nil
			end
			local guiInset = v13("GuiService"):GetGuiInset()
			local n96 = 0
			local n97 = 1
			local n98 = 1
			local clone2 = t7.modal:Clone()
			local liveTheme = t8.themeColor or color35
			clone2.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
			local mCorner = clone2:FindFirstChildOfClass("UICorner")
			if mCorner then mCorner.CornerRadius = UDim.new(0, 6) end
			local mStroke = instanceNew("UIStroke")
			mStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			mStroke.Color = liveTheme
			mStroke.Transparency = 0.45
			mStroke.Thickness = 1
			mStroke.Parent = clone2
			clone2.Frame.Close.BackgroundColor3 = liveTheme
			table.insert(t8.uicolor, {clone2.Frame.Close, liveTheme})
			clone2.Position = UDim2.fromOffset(ScreenGui.AbsoluteSize.X / 2 - 112.5, 0.065 * ScreenGui.AbsoluteSize.Y)
			clone2.Size = UDim2.fromOffset(225, 358)
			local vector25 = Vector2.new(225, 358)
			local ScrollingFrame = clone2.Frame.ScrollingFrame
			local _cpTb = ScrollingFrame:FindFirstChild("TextBox")
			if _cpTb then _cpTb:Destroy() end
			v100(clone2, "Color Picker", function(p588)
				TweenService:Create(clone2, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
					Size = p588 and UDim2.fromOffset(vector25.X, vector25.Y) or UDim2.fromOffset(vector25.X, 25)
				}):Play()
			end, false)
			clone2.Destroying:Once(function()
				for i = #t8.uicolor, 1, - 1 do
					local rec = t8.uicolor[i]
					if not rec[1] or not rec[1].Parent or rec[1]:IsDescendantOf(clone2) then
						table.remove(t8.uicolor, i)
					end
				end
			end)
			local clone3 = t7.textbox:Clone()
			local TextBox = clone3.TextBox
			TextBox.PlaceholderText = "Hex"
			clone3.Parent = ScrollingFrame
			local clone4 = t7.textbox:Clone()
			local TextBox2 = clone4.TextBox
			TextBox2.PlaceholderText = "RGB"
			clone4.Parent = ScrollingFrame
			local clone5 = t7.slider:Clone()
			clone5.BackgroundColor3 = Color3.new(255, 255, 255)
			clone5.TextButton.UIDragDetector.Parent = clone5
			clone5.TextButton:Destroy()
			clone5.TextLabel:Destroy()
			clone5.Value:Destroy()
			local ImageLabel2 = instanceNew("ImageLabel")
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Image = "rbxassetid://15702060640"
			ImageLabel2.Size = UDim2.fromOffset(20, 20)
			ImageLabel2.Parent = clone5
			local UIGradient = instanceNew("UIGradient")
			local colorSequenceKeypointNew = ColorSequenceKeypoint.new
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
				colorSequenceKeypointNew(1, Color3.fromHSV(n96, n97, 1))
			})
			UIGradient.Parent = clone5
			clone5.Parent = ScrollingFrame
			local clone6 = t7.ha:Clone()
			clone6.Size = UDim2.new(1, 0, 0, 12)
			clone6.Parent = ScrollingFrame
			local clone7 = t7.colorpicker:Clone()
			local ImageLabel3 = clone7.ImageLabel.ImageLabel
			clone7.Parent = ScrollingFrame
			local function v4074(p589, p590, p591, p592)
				local v4075, v4076, v4077 = v4050(p589, p590, p591)
				TextBox.Text = v4076
				TextBox2.Text = v4077
				if n96 ~= p589 or n97 ~= p590 then
					local colorSequenceKeypointNew2 = ColorSequenceKeypoint.new
					UIGradient.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
						colorSequenceKeypointNew2(1, Color3.fromHSV(p589, p590, 1))
					})
				end
				if not p592 then
					ImageLabel2.Position = UDim2.fromOffset(n98 * clone5.AbsoluteSize.X - ImageLabel2.AbsoluteSize.X / 2, clone5.AbsoluteSize.Y / 2 - ImageLabel2.AbsoluteSize.Y / 2)
					local v4079 = p589 * 2 * 3.1415926535897931 - 3.1415926535897931
					local v4080 = p590 / 2
					ImageLabel3.Position = UDim2.fromScale(math.cos(v4079) * v4080 + 0.5, math.sin(v4079) * v4080 * - 1 + 0.5)
				end
				n96 = p589
				n97 = p590
				n98 = p591
				p586[p587] = {
					p589,
					p590,
					p591
				}
				if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				p585(v4075)
			end
			clone7.UIDragDetector.DragContinue:Connect(function(p593)
				local v4081 =((p593 - guiInset - clone7.AbsolutePosition) / clone7.AbsoluteSize - Vector2.new(0.5, 0.5)) * Vector2.new(1, - 1)
				local v4082 = math.min(v4081.magnitude, 0.5)
				local v4083 =(v4081.magnitude > 0 and v4081.Unit or Vector2.new(0, 0)) * v4082
				ImageLabel3.Position = UDim2.fromScale(v4083.X + 0.5, v4083.Y * - 1 + 0.5)
				v4074(math.clamp((math.atan2(v4083.Y, v4083.X) + 3.1415926535897931) / 6.2831853071795862, 0, 1), math.clamp(v4082 * 2, 0, 1), n98, true)
			end)
			clone5.UIDragDetector.DragContinue:Connect(function(p594)
				ImageLabel2.Position = UDim2.fromOffset(math.clamp(p594.X - guiInset.X - clone5.AbsolutePosition.X, 0, clone5.AbsoluteSize.X)- ImageLabel2.AbsoluteSize.X / 2, clone5.AbsoluteSize.Y / 2 - ImageLabel2.AbsoluteSize.Y / 2)
				v4074(n96, n97, math.clamp((p594.X - guiInset.X - clone5.AbsolutePosition.X) / clone5.AbsoluteSize.X, 0, 1), true)
			end)
			local clone8 = t7.ha:Clone()
			clone8.Size = UDim2.new(1, 0, 0, 12)
			clone8.Parent = ScrollingFrame
			local Frame3 = instanceNew("Frame")
			Frame3.BackgroundTransparency = 1
			Frame3.BorderSizePixel = 0
			Frame3.Size = UDim2.new(1, 0, 0, 20)
			Frame3.Parent = ScrollingFrame
			local UIListLayout = instanceNew("UIListLayout")
			UIListLayout.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.Padding = UDim.new(0, 10)
			UIListLayout.Parent = Frame3
			local Close = clone2.Frame.Close
			local clone9 = Close:Clone()
			clone9.Text = "Reset"
			clone9.Parent = Frame3
			Close.Parent = Frame3
			Close.MouseButton1Click:Connect(function()
				clone2:Destroy()
			end)
			clone9.MouseButton1Click:Connect(function()
				v4074((defaultColor or color35):ToHSV())
			end)
			TextBox2.FocusLost:Connect(function()
				local match, v4090, v4091 = TextBox2.Text:match("^(%d+),%s*(%d+),%s*(%d+)$")
				local v4092 = tonumber(match)
				local v4093 = tonumber(v4090)
				local v4094 = tonumber(v4091)
				if v4092 and v4093 and v4094 and v4092 <= 255 and v4093 <= 255 and v4094 <= 255 then
					v4074(Color3.fromRGB(v4092, v4093, v4094):ToHSV())
					return
				end
				local _, _, v4097 = v4050(n96, n97, n98)
				TextBox2.Text = v4097
			end)
			TextBox.FocusLost:Connect(function()
				local match = TextBox.Text:match("^#?([a-fA-F0-9]+)$")
				if match and (#match == 6 or #match == 3) then
					if#match == 3 then
						match = match:gsub("(.)", "%1%1")
					end
					local v4099 = tonumber(match:sub(1, 2), 16)
					local v4100 = tonumber(match:sub(3, 4), 16)
					local v4101 = tonumber(match:sub(5, 6), 16)
					if v4099 and v4100 and v4101 then
						v4074(Color3.fromRGB(v4099, v4100, v4101):ToHSV())
						return
					end
				end
				local _, v4103 = v4050(n96, n97, n98)
				TextBox2.Text = v4103
			end)
			if p586[p587] then
				v4074(unpack(p586[p587]))
			else
				v4074((defaultColor or color35):ToHSV())
			end
			u42 = {clone2}
			clone2.Parent = ScreenGui
		end)
		return p585
	end
	local t222 = {}
	local function v4105(p595, p596)
		local tb = p596 and p596:FindFirstChild("TextBox")
		if not tb then return end
		local conn
		conn = tb.Changed:Connect(function()
			if not p596.Parent or not tb.Parent then
				if conn then conn:Disconnect() conn = nil end
				return
			end
			local Text = tb.Text
			local qLow = string.lower(Text)
			for _, v in ipairs(p595) do
				if qLow == "" or string.find(string.lower(v[1]), qLow, 1, true) then
					for i_, v2 in ipairs(v) do
						if i_ ~= 1 and v2 then
							v2.Visible = true
						end
					end
				else
					for i_, v2 in ipairs(v) do
						if i_ ~= 1 and v2 then
							v2.Visible = false
						end
					end
				end
			end
			for _, v in ipairs(p595) do
				local v4115
				for i_, v2 in ipairs(v) do
					if i_ ~= 1 then
						if v2 then
							if v2.Visible then
								v2.Visible = false
								v4115 = true
								break
							end
						else
							v4115 = true
							break
						end
					end
				end
				if v4115 then
					break
				end
			end
		end)
		p596.Destroying:Once(function()
			if conn then conn:Disconnect() conn = nil end
		end)
	end
	local function v4118(p597, p598)
		local tb = p598 and p598:FindFirstChild("TextBox")
		if not tb then return end
		local preOpen = nil
		local conn
		p598.Destroying:Once(function()
			if conn then conn:Disconnect() conn = nil end
		end)
		conn = tb:GetPropertyChangedSignal("Text"):Connect(function()
			if not p598.Parent or not tb.Parent then
				if conn then conn:Disconnect() conn = nil end
				return
			end
			local raw = tb.Text or ""
			local q = string.lower((raw:match("^%s*(.-)%s*$")) or "")
			if q == "" then
				for k, items in p597 do
					if k.Instance then k.Instance.Visible = true end
					local firstVis = true
					for _, v2 in ipairs(items) do
						for i_, v3 in ipairs(v2) do
							if i_ ~= 1 and v3 then
								if v3.Name == "HA" and firstVis then
									v3.Visible = false
								else
									v3.Visible = true
								end
							end
						end
						firstVis = false
					end
					if preOpen and preOpen[k] ~= nil then
						t5.ToggleFolder(k, preOpen[k], false)
					elseif not k.IgnoreTween then
						t5.RefreshFolder(k)
					end
				end
				preOpen = nil
				return
			end
			if not preOpen then
				preOpen = {}
				for k in p597 do
					preOpen[k] = k.Open == true
				end
			end
			for k, items in p597 do
				if k.OnFirstOpen then
					local ofo = k.OnFirstOpen
					k.OnFirstOpen = nil
					pcall(ofo[1], ofo[2], ofo[3], ofo[4], ofo[5])
				end
				local fTitle = ""
				if k.Instance then
					local tl = k.Instance:FindFirstChildOfClass("TextLabel")
					if tl and type(tl.Text) == "string" then fTitle = string.lower(tl.Text) end
				end
				local folderHit =(fTitle ~= "" and string.find(fTitle, q, 1, true) ~= nil)
				local anyHit = false
				local firstShown = true
				for _, v2 in ipairs(items) do
					local hit = folderHit or string.find(string.lower(v2[1] or ""), q, 1, true) ~= nil
					if hit then anyHit = true end
					for i_, v3 in ipairs(v2) do
						if i_ ~= 1 and v3 then
							if hit then
								if i_ == 2 and v3.Name == "HA" and firstShown then
									v3.Visible = false
								else
									v3.Visible = true
								end
							else
								v3.Visible = false
							end
						end
					end
					if hit then firstShown = false end
				end
				if k.Instance then
					k.Instance.Visible =(anyHit or folderHit)
				end
				if anyHit or folderHit then
					t5.ToggleFolder(k, true, false)
					task.defer(function()
						if k.Open and k.Box and k.Box.Parent and not k.IgnoreTween then
							t5.RefreshFolder(k)
						end
					end)
				else
					t5.ToggleFolder(k, false, false)
				end
			end
		end)
	end
	local function v4135(p599, p600, p601, p602)
		if u42 then
			u42[1]:Destroy()
			u42 = nil
		end
		local vector25 = Vector2.new(300, 0.9 * ScreenGui.AbsoluteSize.Y)
		local vector26 = Vector2.new(300, 280)
		local v4138 = 0.04 * ScreenGui.AbsoluteSize.Y
		if vector25.Y >= 675 then
			v4138 = 75
			vector25 = Vector2.new(300, p599 == "Select Position" and 600 or vector25.Y - 75)
		end
		if p600 == "Monthly Rewards" then
			vector25 = Vector2.new(348, vector25.Y)
			vector26 = Vector2.new(348, 300)
		end
		local clone = t7.modal:Clone()
		local liveTheme = t8.themeColor or color35
		clone.BackgroundColor3 = Color3.fromRGB(21, 22, 23)
		clone.ZIndex = 20
		local _modalFrame = clone:FindFirstChild("Frame")
		local _modalScroll = _modalFrame and _modalFrame:FindFirstChild("ScrollingFrame")
		local _modalClose = _modalFrame and _modalFrame:FindFirstChild("Close")
		if _modalFrame then
			_modalFrame.ZIndex = 20
			if _modalScroll then
				_modalScroll.ZIndex = 21
			end
			if _modalClose then
				_modalClose.ZIndex = 28
			end
		end
		local modalCorner = clone:FindFirstChildOfClass("UICorner")
		if modalCorner then modalCorner.CornerRadius = UDim.new(0, 10) end
		local modalStroke = instanceNew("UIStroke")
		modalStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		modalStroke.Color = Color3.fromRGB(65, 67, 71)
		modalStroke.Transparency = 0.36
		modalStroke.Thickness = 1.1
		modalStroke.Parent = clone
		clone.Position = UDim2.fromOffset(ScreenGui.AbsoluteSize.X / 2 - vector25.X / 2, v4138)
		clone.Size = UDim2.fromOffset(vector25.X, vector25.Y)
		local ScrollingFrame = clone.Frame.ScrollingFrame
		ScrollingFrame.ScrollBarThickness = 3
		ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(41, 74, 122)
		if ScrollingFrame:FindFirstChild("TextBox") then
			ScrollingFrame.TextBox.PlaceholderText = p600 == "Monthly Rewards" and "Search rewards or planters..." or "Search..."
		end
		local closeBtn = clone.Frame.Close
		closeBtn.BackgroundColor3 = liveTheme
		table.insert(t8.uicolor, {closeBtn, liveTheme})
		local function _pruneModalTheme()
			for i = #t8.uicolor, 1, - 1 do
				local rec = t8.uicolor[i]
				if not rec[1] or not rec[1].Parent or rec[1]:IsDescendantOf(clone) then
					table.remove(t8.uicolor, i)
				end
			end
		end
		clone.Destroying:Once(_pruneModalTheme)
		closeBtn.MouseButton1Click:Connect(function()
			clone:Destroy()
			u42 = nil
			local TextLabel4 = ScreenGui:FindFirstChild("TextLabel")
			if TextLabel4 then
				TextLabel4:Destroy()
			end
		end)
		local Frame3 = instanceNew("Frame")
		Frame3.BackgroundTransparency = 1
		Frame3.BorderSizePixel = 0
		Frame3.Position = UDim2.new(1, - 20, 1, - 20)
		Frame3.Size = UDim2.fromOffset(20, 20)
		Frame3.Parent = clone
		local UIDragDetector = instanceNew("UIDragDetector")
		UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		UIDragDetector.Parent = Frame3
		local Position2
		local u4145
		UIDragDetector.DragStart:Connect(function(p603)
			u4145 = p603
			Position2 = clone.Position
		end)
		UIDragDetector.DragContinue:Connect(function(c)
			local G = c.X - Position2.X.Offset
			local S = c.Y - Position2.Y.Offset
			if G >= vector26.X and S >= vector26.Y then
				clone.Size = UDim2.fromOffset(G, S)
				vector25 = Vector2.new(G, S)
			elseif G >= vector26.X then
				clone.Size = UDim2.fromOffset(G, vector26.Y)
				vector25 = Vector2.new(G, vector26.Y)
			elseif S >= vector26.Y then
				clone.Size = UDim2.fromOffset(vector26.X, S)
				vector25 = Vector2.new(vector26.X, S)
			else
				clone.Size = UDim2.fromOffset(vector26.X, vector26.Y)
				vector25 = Vector2.new(vector26.X, vector26.Y)
			end
		end)
		v100(clone, p600, function(p604)
			Frame3.Visible = p604
			TweenService:Create(clone, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
				Size = p604 and UDim2.fromOffset(vector25.X, vector25.Y) or UDim2.fromOffset(vector25.X, 25)
			}):Play()
		end, false)
		if p599 == "Configure Stickers" then
			t222.Stickers(ScrollingFrame, p601, p602)
		elseif p599 == "Select Position" then
			t222.Bee(ScrollingFrame, p601, p602)
		elseif p600 == "Materials" then
			t222.Materials(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Bee Priority" then
			t222.RBCBeePriority(ScrollingFrame, p601, p602)
		elseif p600 == "RBC Materials" then
			t222.RBCMaterials(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Upgrades" then
			t222.RBCUpgrades(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Boosts" then
			t222.SmileyBoosts(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Priority" then
			t222.BearPriority(ScrollingFrame, p601, p602)
		elseif p600 == "Monthly Rewards" then
			t222.Planters(ScrollingFrame, p601, p602)
		elseif p599 == "Beequips To Buy" then
			t222.BeequipBuy(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Delete" then
			t222.BeequipDelete(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Mutations" then
			t222.Mutations(ScrollingFrame, p601, p602)
		elseif p599 == "Configure Amulet" then
			t222.Amulet(ScrollingFrame, p601, p602, p600)
		end
		local _zBumped = setmetatable({}, {__mode = "k"})
		local function _bumpModalZ(inst)
			if not inst or not inst:IsA("GuiObject") or _zBumped[inst] then return end
			if inst == clone or inst == _modalFrame or inst == _modalScroll or inst == _modalClose or inst == Frame3 then
				_zBumped[inst] = true
				return
			end
			_zBumped[inst] = true
			inst.ZIndex = math.max(21, inst.ZIndex + 20)
		end
		Frame3.ZIndex = 28
		for _, desc in ipairs(clone:GetDescendants()) do
			_bumpModalZ(desc)
		end
		local _mzConn = clone.DescendantAdded:Connect(_bumpModalZ)
		clone.Destroying:Once(function()
			if _mzConn then
				pcall(_mzConn.Disconnect, _mzConn)
				_mzConn = nil
			end
		end)
		u42 = {
			clone,
			t222.Bee
		}
		clone.Parent = ScreenGui
	end
	v3823 = function(p605, p606, p607, p608, p609)
		local clone = t7.button:Clone()
		local iconTex = ""
		if p605 == "Configure Amulet" and type(p606) == "string" then
			pcall(function()
				local amTypes = t11 and t11.AmuletTypes
				local entry = amTypes and amTypes[p606]
				if entry and (entry.Icon or entry.Image) then
					iconTex = tostring(entry.Icon or entry.Image)
				end
				if iconTex == "" then
					local shortKey = p606:gsub(" Amulet$", "")
					for _, folderName in ipairs({"Amulets", "AmuletTypes", "Buffs", "EggTypes"}) do
						local f = ReplicatedStorage:FindFirstChild(folderName)
						if f then
							local obj = f:FindFirstChild(p606) or f:FindFirstChild(shortKey) or f:FindFirstChild(p606 .. " Icon") or f:FindFirstChild(shortKey .. " Icon")
							if obj then
								local dec = obj:IsA("Decal") and obj or obj:FindFirstChildWhichIsA("Decal", true)
								if dec and dec.Texture ~= "" then iconTex = dec.Texture break end
							end
						end
					end
				end
			end)
		end
		if iconTex ~= "" then
			clone.Text = "      " .. p605
			clone.Size = UDim2.fromOffset(TextService:GetTextSize(p605, 13, Enum.Font.GothamBold, Vector2.new(200, 200)).X + 38, 22)
			local ic = instanceNew("ImageLabel")
			ic.BackgroundTransparency = 1
			ic.Size = UDim2.fromOffset(16, 16)
			ic.Position = UDim2.new(0, 5, 0.5, - 8)
			ic.ScaleType = Enum.ScaleType.Fit
			ic.Image = iconTex
			ic.Parent = clone
		else
			clone.Text = p605
			clone.Size = UDim2.fromOffset(TextService:GetTextSize(p605, 13, Enum.Font.GothamBold, Vector2.new(200, 200)).X + 20, 20)
		end
		clone.Parent = p607.Box
		if t8 and t8.featureSearch and t8.featureSearch.Register then
			local _lbl605 = (type(p606) == "string" and p606 ~= "") and (tostring(p605) .. " - " .. p606) or p605
			t8.featureSearch.Register(_lbl605, p607, clone, false, "Button")
		end
		table.insert(t8.uicolor, {
			clone,
			clone.BackgroundColor3
		})
		clone.MouseButton1Click:Connect(function()
			v4135(p605, p606, p608, p609)
		end)
	end
	do
		local t223 = {
			"Blue Drive",
			"Red Drive",
			"White Drive",
			"Glitched Drive",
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
		local t224 = {
			Gumdrops = 2,
			Stinger = 0.5,
			Enzymes = 10,
			Glue = 10,
			Oil = 10,
			Snowflake = 3,
			["Blue Extract"] = 10,
			["Red Extract"] = 10,
			["Jelly Beans"] = 1,
			["Cloud Vial"] = 3,
			["Tropical Drink"] = 10,
			["Purple Potion"] = 15,
			["Super Smoothie"] = 20
		}
		local function v4151(p610)
			local t225 = {}
			for i_, mod in ipairs(t11.AmuletTypes[p610].Mods) do
				if mod.Pool then
					local t226 = {
						Select = type_(mod.Select) == "function" and 2 or mod.Select,
						Chance = mod.Chance,
						Pool = {}
					}
					for _, v in ipairs(mod.Pool) do
						if v.RandomizedParams and v.Params.Color and v.Type == "BeeAttack" and v.Op == "Add" then
							v.Desc = "+1 Bee Attack"
						else
							local Value4 = v.Value
							v.Value = v.Value[2] or v.Value[1]
							local v4159 = u60(t11.StatModifiers.Description, v)
							v.Value = Value4
							v.Desc = v4159
						end
						table.insert(t226.Pool, v)
					end
					table.insert(t225, t226)
				elseif i_ == 1 then
					local v4160 = v50(mod)
					local Value4 = v4160.Value
					v4160.Value = v4160.Value[2] or v4160.Value[1]
					local v4162 = u60(t11.StatModifiers.Description, v4160)
					v4160.Value = Value4
					v4160.Desc = v4162
					table.insert(t225, v4160)
				end
			end
			return t225
		end
		local function v4163(p611, p612, p613, p614, p615, p616, p617, p618)
			local v4164 = p612[p613]
			if not v4164 or type_(v4164) ~= "table" then
				v4164 = {
					false,
					false,
					not p618 and p614 or nil
				}
				p612[p613] = v4164
			end
			local v4165 = v3818(p613, p611, nil, v4164, 1, nil, true)
			v4165.Instance.Size = UDim2.new(1, 0, 0, 20)
			t5.ToggleSwitch(v4165, v4164[1])
			table.insert(p611.Objects, v4165.Instance)
			if p617 then
				local Required = v3818("Required", p611, nil, v4164, 2, nil, true)
				Required.Instance.Size = UDim2.new(1, 0, 0, 20)
				t5.ToggleSwitch(Required, v4164[2])
				table.insert(p611.Objects, Required.Instance)
			end
			if not string.find(p613, "Passive", 1, true) then
				local Minimum = v3821("Minimum", p611, nil, p614, p615, v4164, 3, {
					Left = true,
					Res = p616
				})
				Minimum.Instance.Size = UDim2.new(1, 0, 0, 20)
				t5.SetSlider(Minimum, v4164[3], nil, true)
				table.insert(p611.Objects, Minimum.Instance)
			end
			if p618 then
				local v4168 = v3814("Chance: " .. p618 .. "%", p611)
				table.insert(p611.Objects, v4168)
			end
		end
		local function v4169(p619, p620, p621, p622)
			for i_, v in ipairs(p621) do
				if p622 and i_ == 1 then
					local v4172 = string.match(v.Desc, "%s(.+)")
					p620.P1 = {
						[t16.Modifier(v.Desc, v.Op) .. " " .. v4172] = {
							true,
							true,
							v.Value[1]
						}
					}
				else
					if (p622 and 2 or 1) < i_ then
						local clone = t7.ha:Clone()
						clone.Size = UDim2.new(1, 0, 0, 16)
						clone.Parent = p619.Box
						table.insert(p619.Objects, clone)
					end
					local v4174 = p620["P" .. i_]
					if not v4174 or type_(v4174) ~= "table" then
						v4174 = {}
						p620["P" .. i_] = v4174
					end
					local v4175 = p622 and i_ - 1 or i_
					local v4176 = v3814("Pool " .. v4175, p619)
					v4176.TextSize = 14
					table.insert(p619.Objects, v4176)
					if v.Pool then
						v4176.Text = "Pool " .. v4175 .. ": " .. v.Select .. " Mod(s)"
						for _, v2 in ipairs(v.Pool) do
							local v4179 = v2.Value[1]
							local v4180 = v2.Value[2] or v2.Value[1]
							local Resolution = v2.Resolution or 0.01
							if string.find(v2.Desc, "%", 1, true) then
								v4179 *= 100
								v4180 *= 100
								Resolution *= 100
							end
							local v4182 = string.match(v2.Desc, "%s(.+)")
							local v4183 = v2.Chance and v2.Chance ~= 1 and math.floor(v2.Chance * 100 * 10) / 10 or v.Chance and math.floor(v.Chance * 100 * 10) / 10
							v4163(p619, v4174, t16.Modifier(v2.Desc, v2.Op) .. " " .. v4182, v4179, v4180, Resolution, v4183 or v.Select > 1, v4183)
							wait(0.01)
						end
					else
						local v4184 = v.Value[1]
						local v4185 = v.Value[2] or v.Value[1]
						local Resolution = v.Resolution or 0.01
						if string.find(v.Desc, "%", 1, true) then
							v4184 *= 100
							v4185 *= 100
							Resolution *= 100
						end
						local v4187 = string.match(v.Desc, "%s(.+)")
						local v4188 = v.Chance and v.Chance ~= 1 and math.floor(v.Chance * 100 * 10) / 10
						v4163(p619, v4174, t16.Modifier(v.Desc, v.Op) .. " " .. v4187, v4184, v4185, Resolution, v4188 and true, v4188)
						wait(0.01)
					end
				end
			end
		end
		t222.Amulet = function(p623, p624, p625, p626)
			local u4189 = p624[p625]
			if not u4189 or type_(u4189) ~= "table" then
				u4189 = {}
				p624[p625] = u4189
			end
			local _amTb = p623 and p623:FindFirstChild("TextBox")
			if _amTb then _amTb:Destroy() end
			p623.UIListLayout.Padding = UDim.new(0, 5)
			local v4190 = string.find(p626, "King Beetle", 1, true) or string.find(p626, "Moon", 1, true)
			local v4191 = string.find(p626, "Star Amulet", 1, true)
			if not (v4190 or u4189.Type) then
				u4189.Type = "Bronze"
			end
			local u4192 = v4151(v4190 and p626 or u4189.Type .. " " .. p626)
			local t227 = {
				Box = p623,
				Objects = {}
			}
			local v4194 = v3814("You cannot enable more required mods than available in the pool.", t227)
			v4194.AutomaticSize = Enum.AutomaticSize.Y
			v4194.TextWrapped = true
			local v4195 = v3814("When more mods are enabled (not required) than available in the pool then it is replaced if all the mods in the amulet are wanted.", t227)
			v4195.AutomaticSize = Enum.AutomaticSize.Y
			v4195.TextWrapped = true
			v3813(t227, 5)
			local v4196 = v3814(v4190 and p626 or u4189.Type .. " " .. p626, t227)
			v4196.Font = Enum.Font.GothamBold
			v4196.TextSize = 18
			if not v4190 then
				local t228 = {
					"Bronze",
					"Silver",
					"Gold",
					"Diamond"
				}
				if p626 ~= "Stick Bug Amulet" then
					table.insert(t228, "Supreme")
				end
				local tierMeta = {
					Bronze = {
						short = "Bronze",
						outer = Color3.fromRGB(196, 128, 72),
						inner = Color3.fromRGB(92, 54, 28),
						star = Color3.fromRGB(246, 198, 138),
						ring = Color3.fromRGB(224, 158, 96),
						egg = {"BronzeStarAmuletIcon", "Bronze Star Amulet"},
					},
					Silver = {
						short = "Silver",
						outer = Color3.fromRGB(196, 204, 218),
						inner = Color3.fromRGB(72, 78, 92),
						star = Color3.fromRGB(242, 246, 255),
						ring = Color3.fromRGB(220, 226, 238),
						egg = {"SilverStarAmuletIcon", "Silver Star Amulet"},
					},
					Gold = {
						short = "Gold",
						outer = Color3.fromRGB(238, 194, 68),
						inner = Color3.fromRGB(108, 78, 18),
						star = Color3.fromRGB(255, 240, 152),
						ring = Color3.fromRGB(252, 214, 96),
						egg = {"GoldStarAmuletIcon", "Gold Star Amulet"},
					},
					Diamond = {
						short = "Diamond",
						outer = Color3.fromRGB(92, 212, 248),
						inner = Color3.fromRGB(24, 78, 108),
						star = Color3.fromRGB(204, 246, 255),
						ring = Color3.fromRGB(134, 226, 255),
						egg = {"DiamondStarAmuletIcon", "Diamond Star Amulet"},
					},
					Supreme = {
						short = "Supreme",
						outer = Color3.fromRGB(168, 122, 255),
						inner = Color3.fromRGB(52, 42, 104),
						star = Color3.fromRGB(162, 248, 255),
						ring = Color3.fromRGB(118, 238, 255),
						egg = {"SupremeStarAmuletIcon", "Supreme Star Amulet"},
					},
				}
				local function _findAmuletIcon(tierName)
					local meta = tierMeta[tierName]
					local foundId = nil
					pcall(function()
						local amFolders = {
							ReplicatedStorage:FindFirstChild("Amulets"),
							ReplicatedStorage:FindFirstChild("EggTypes"),
							ReplicatedStorage:FindFirstChild("Buffs"),
							ReplicatedStorage:FindFirstChild("AmuletTypes"),
						}
						local candidates = {
							tierName .. " " .. p626 .. " Icon",
							tierName .. " " .. p626,
							(tierName .. p626 .. "Icon"):gsub("%s+", ""),
							(tierName .. p626):gsub("%s+", ""),
						}
						if meta and meta.egg then
							for _, en in ipairs(meta.egg) do table.insert(candidates, en) end
						end
						for _, fld in ipairs(amFolders) do
							if fld then
								for _, nm in ipairs(candidates) do
									local d = fld:FindFirstChild(nm)
									if d and d:IsA("Decal") and type(d.Texture) == "string" and d.Texture:match("%d+") then
										foundId = "rbxassetid://" .. d.Texture:match("%d+")
										return
									elseif d and d:IsA("ImageLabel") and type(d.Image) == "string" and d.Image:match("%d+") then
										foundId = "rbxassetid://" .. d.Image:match("%d+")
										return
									elseif d and d:IsA("ModuleScript") then
										local okM, mod = pcall(require, d)
										if okM and type(mod) == "table" and type(mod.Icon) == "string" and mod.Icon:match("%d+") then
											foundId = "rbxassetid://" .. mod.Icon:match("%d+")
											return
										end
									end
								end
							end
						end
						-- Fallback: check t11.EggTypes / t11.Amulets data tables
						if t11 and type(t11.EggTypes) == "table" then
							for _, nm in ipairs(candidates) do
								local e = t11.EggTypes[nm]
								local id = e and e.Icon and tostring(e.Icon):match("%d+")
								if id then foundId = "rbxassetid://" .. id; return end
							end
						end
					end)
					return foundId
				end
				local stepperCard = instanceNew("Frame")
				stepperCard.Name = "AmuletTierStepper"
				stepperCard.Size = UDim2.new(1, -4, 0, 78)
				stepperCard.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
				stepperCard.BorderSizePixel = 0
				stepperCard.Parent = p623
				local stcC = instanceNew("UICorner") stcC.CornerRadius = UDim.new(0, 4) stcC.Parent = stepperCard
				local stcS = instanceNew("UIStroke") stcS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border stcS.Color = Color3.fromRGB(65, 67, 71) stcS.Transparency = 0.35 stcS.Thickness = 1 stcS.Parent = stepperCard
				local nSteps = #t228
				local padX = 24
				local trackY = 48
				local trackBg = instanceNew("Frame")
				trackBg.Position = UDim2.new(0, padX, 0, trackY)
				trackBg.Size = UDim2.new(1, -padX * 2, 0, 4)
				trackBg.AnchorPoint = Vector2.new(0, 0.5)
				trackBg.BackgroundColor3 = Color3.fromRGB(58, 60, 64)
				trackBg.BorderSizePixel = 0
				trackBg.ZIndex = 1
				trackBg.Parent = stepperCard
				local tbgC = instanceNew("UICorner") tbgC.CornerRadius = UDim.new(1, 0) tbgC.Parent = trackBg
				local trackFill = instanceNew("Frame")
				trackFill.Size = UDim2.new(0, 0, 1, 0)
				trackFill.BackgroundColor3 = Color3.fromRGB(41, 74, 122)
				trackFill.BorderSizePixel = 0
				trackFill.ZIndex = 2
				trackFill.Parent = trackBg
				local tfC = instanceNew("UICorner") tfC.CornerRadius = UDim.new(1, 0) tfC.Parent = trackFill
				local stepNodes = {}
				local _paintStepper
				local function _selectTier(newTier)
					local oldTier = u4189.Type
					if newTier == oldTier then
						if _paintStepper then _paintStepper() end
						return
					end
					for _, object in ipairs(t227.Objects) do
						object:Destroy()
					end
					t227.Objects = {}
					u4189 = {
						Type = newTier
					}
					p624[p625] = u4189
					v4196.Text = newTier .. " " .. p626
					u4192 = v4151(newTier .. " " .. p626)
					v4169(t227, u4189, u4192, v4191)
					if _paintStepper then _paintStepper() end
				end
				_paintStepper = function()
					local selIdx = 1
					for idx, nm in ipairs(t228) do
						if nm == u4189.Type then selIdx = idx break end
					end
					local selMeta = tierMeta[t228[selIdx]] or tierMeta.Bronze
					local frac = (nSteps > 1) and ((selIdx - 1) / (nSteps - 1)) or 1
					TweenService:Create(trackFill, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						Size = UDim2.new(frac, 0, 1, 0),
						BackgroundColor3 = selMeta.outer,
					}):Play()
					for idx, node in ipairs(stepNodes) do
						local isSel = (idx == selIdx)
						local isPast = (idx <= selIdx)
						local m = node.meta
						node.ring.Color = isSel and m.ring or (isPast and m.outer or Color3.fromRGB(78, 82, 88))
						node.ring.Thickness = isSel and 2 or 1
						node.circle.BackgroundColor3 = isSel and m.outer or (isPast and m.outer:Lerp(Color3.fromRGB(40, 42, 46), 0.4) or Color3.fromRGB(46, 48, 52))
						node.dot.Visible = isSel
						node.lbl.TextColor3 = isSel and Color3.fromRGB(244, 246, 250) or (isPast and Color3.fromRGB(206, 210, 216) or Color3.fromRGB(142, 146, 154))
						node.lbl.Font = isSel and Enum.Font.GothamBold or Enum.Font.GothamMedium
						node.badgeStroke.Transparency = 1
						node.badge.BackgroundTransparency = 1
						node.badge.Size = isSel and UDim2.fromOffset(28, 28) or UDim2.fromOffset(24, 24)
						if node.badgeImg then
							node.badgeImg.ImageTransparency = isSel and 0 or (isPast and 0.12 or 0.45)
						end
						if node.badgeStar then
							node.badgeStar.TextColor3 = isSel and m.star or (isPast and m.outer or Color3.fromRGB(142, 146, 154))
							node.badgeStar.TextSize = isSel and 20 or 16
						end
					end
				end
				for idx, tierName in ipairs(t228) do
					local m = tierMeta[tierName] or tierMeta.Bronze
					local frac = (nSteps > 1) and ((idx - 1) / (nSteps - 1)) or 0.5
					local hit = instanceNew("TextButton")
					hit.Text = ""
					hit.AutoButtonColor = false
					hit.BackgroundTransparency = 1
					hit.AnchorPoint = Vector2.new(0.5, 0)
					hit.Position = UDim2.new(frac, (0.5 - frac) * padX * 2, 0, 2)
					hit.Size = UDim2.fromOffset(48, 74)
					hit.ZIndex = 4
					hit.Parent = stepperCard

					-- Clean unbordered amulet icon above the track node (no circular medallion or background)
					local badge = instanceNew("Frame")
					badge.AnchorPoint = Vector2.new(0.5, 0.5)
					badge.Position = UDim2.new(0.5, 0, 0, 20)
					badge.Size = UDim2.fromOffset(26, 26)
					badge.BackgroundTransparency = 1
					badge.BorderSizePixel = 0
					badge.ZIndex = 3
					badge.Parent = hit
					local bS = instanceNew("UIStroke")
					bS.Transparency = 1
					bS.Thickness = 0
					bS.Parent = badge
					local texId = _findAmuletIcon(tierName)
					local badgeImg, badgeStar
					if texId then
						badgeImg = instanceNew("ImageLabel")
						badgeImg.BackgroundTransparency = 1
						badgeImg.AnchorPoint = Vector2.new(0.5, 0.5)
						badgeImg.Position = UDim2.fromScale(0.5, 0.5)
						badgeImg.Size = UDim2.fromScale(1, 1)
						badgeImg.ScaleType = Enum.ScaleType.Fit
						badgeImg.Image = texId
						badgeImg.ZIndex = 4
						badgeImg.Parent = badge
					else
						badgeStar = instanceNew("TextLabel")
						badgeStar.BackgroundTransparency = 1
						badgeStar.Size = UDim2.fromScale(1, 1)
						badgeStar.Font = Enum.Font.GothamBold
						badgeStar.TextSize = 18
						badgeStar.TextColor3 = m.star
						badgeStar.Text = "★"
						badgeStar.ZIndex = 5
						badgeStar.Parent = badge
					end

					-- Clickable circle node on the track
					local circle = instanceNew("Frame")
					circle.AnchorPoint = Vector2.new(0.5, 0.5)
					circle.Position = UDim2.new(0.5, 0, 0, trackY - 2)
					circle.Size = UDim2.fromOffset(14, 14)
					circle.BackgroundColor3 = Color3.fromRGB(52, 53, 56)
					circle.BorderSizePixel = 0
					circle.ZIndex = 3
					circle.Parent = hit
					local cC = instanceNew("UICorner") cC.CornerRadius = UDim.new(1, 0) cC.Parent = circle
					local cS = instanceNew("UIStroke")
					cS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					cS.Color = Color3.fromRGB(88, 92, 98)
					cS.Thickness = 1.2
					cS.Parent = circle
					local dot = instanceNew("Frame")
					dot.AnchorPoint = Vector2.new(0.5, 0.5)
					dot.Position = UDim2.fromScale(0.5, 0.5)
					dot.Size = UDim2.fromOffset(5, 5)
					dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					dot.BorderSizePixel = 0
					dot.Visible = false
					dot.ZIndex = 4
					dot.Parent = circle
					local dC = instanceNew("UICorner") dC.CornerRadius = UDim.new(1, 0) dC.Parent = dot

					-- Tier label under circle
					local lbl = instanceNew("TextLabel")
					lbl.BackgroundTransparency = 1
					lbl.AnchorPoint = Vector2.new(0.5, 0)
					lbl.Position = UDim2.new(0.5, 0, 0, trackY + 9)
					lbl.Size = UDim2.fromOffset(48, 14)
					lbl.Font = Enum.Font.GothamMedium
					lbl.TextSize = 9.5
					lbl.TextColor3 = Color3.fromRGB(165, 165, 165)
					lbl.Text = m.short
					lbl.ZIndex = 3
					lbl.Parent = hit

					hit.MouseButton1Click:Connect(function()
						_selectTier(tierName)
					end)
					table.insert(stepNodes, {
						name = tierName,
						meta = m,
						badge = badge,
						badgeStroke = bS,
						badgeImg = badgeImg,
						badgeStar = badgeStar,
						circle = circle,
						ring = cS,
						dot = dot,
						lbl = lbl,
					})
				end
				_paintStepper()
			end
			v4169(t227, u4189, u4192, v4191)
		end
		local t229 = {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Mother Bear",
			"Onett",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear"
		}
		if not Value3 then
			table.remove(t229, 1)
		end
		t222.BearPriority = function(p629, p630, p631)
			local v4202 = p630[p631]
			if not v4202 or type_(v4202) ~= "table" then
				v4202 = {}
				p630[p631] = v4202
			end
			local t230 = {}
			local t231 = {
				Box = p629
			}
			v4105(t230, p629)
			for i_, v in ipairs(t229) do
				local t232 = {}
				table.insert(t232, v)
				table.insert(t230, t232)
				if i_ == 1 then
					local priority1IsMoreImportant = v3814("Priority 1 is more important", t231)
					priority1IsMoreImportant.TextXAlignment = Enum.TextXAlignment.Center
					priority1IsMoreImportant.Size = UDim2.new(1, - 15, 0, 17)
				end
				local clone = t7.ha:Clone()
				if i_ == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p629
				table.insert(t232, clone)
				local v4210 = v4202[v]
				if not v4210 or type_(v4210) ~= "table" then
					v4202[v] = {
						false,
						#t229
					}
					v4210 = v4202[v]
				end
				local v4211 = v3818(v, t231, t3.quests, v4210, 1, nil, true)
				v4211.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4211, v4210[1])
				table.insert(t232, v4211.Instance)
				local Priority = v3821("Priority", t231, t3.quests, 1, #t229, v4210, 2, {
					Left = true
				})
				Priority.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.SetSlider(Priority, v4210[2], nil, true)
				table.insert(t232, Priority.Instance)
			end
		end
		t222.Bee = function(p632, p633, p634, p635)
			local v4213 = p633[p634]
			if not v4213 or type_(v4213) ~= "table" then
				v4213 = {}
				p633[p634] = v4213
			end
			local honeycomb, Frame3
			if p635 then
				honeycomb = p635
				Frame3 = p632.Frame.ScrollingFrame.Frame
				for _, child in ipairs(Frame3:GetChildren()) do
					if not child:IsA("UIGridLayout") then
						child:Destroy()
					end
				end
			else
				honeycomb = u60(ClientStatCache.Get, nil, "Honeycomb")
				local _beTb = p632 and p632:FindFirstChild("TextBox")
				if _beTb then _beTb:Destroy() end
				local clone = t7.ha:Clone()
				clone.Name = "Header"
				clone.Size = UDim2.new(1, 0, 0, 4)
				clone.Parent = p632
				Frame3 = instanceNew("Frame")
				Frame3.AutomaticSize = Enum.AutomaticSize.XY
				Frame3.BackgroundTransparency = 1
				Frame3.BorderSizePixel = 0
				Frame3.Parent = p632
				local UIGridLayout = instanceNew("UIGridLayout")
				UIGridLayout.CellSize = UDim2.fromOffset(48, 48)
				UIGridLayout.CellPadding = UDim2.fromOffset(4, 4)
				UIGridLayout.FillDirectionMaxCells = 5
				UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
				UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIGridLayout.Parent = Frame3
			end
			local TextLabel4 = instanceNew("TextLabel")
			TextLabel4.BackgroundTransparency = 1
			TextLabel4.Font = Enum.Font.GothamBold
			TextLabel4.TextColor3 = Color3.fromRGB(255, 229, 0)
			TextLabel4.TextSize = 15
			TextLabel4.TextStrokeTransparency = 0
			TextLabel4.Text = "★"
			TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel4.TextYAlignment = Enum.TextYAlignment.Top
			TextLabel4.Position = UDim2.fromOffset(2, 0)
			local TextLabel5 = instanceNew("TextLabel")
			TextLabel5.BackgroundTransparency = 1
			TextLabel5.Font = Enum.Font.GothamBold
			TextLabel5.TextSize = 13
			TextLabel5.TextStrokeTransparency = 0
			TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel5.TextYAlignment = Enum.TextYAlignment.Bottom
			TextLabel5.Position = UDim2.fromOffset(2, 0)
			TextLabel5.Size = UDim2.fromScale(1, 1)
			local ImageLabel2 = instanceNew("ImageLabel")
			ImageLabel2.AnchorPoint = Vector2.new(1, 1)
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Image = "rbxassetid://11478378840"
			ImageLabel2.Position = UDim2.new(1, - 2, 1, 0)
			ImageLabel2.Size = UDim2.fromScale(0.4, 0.4)
			local t233 = {
				None = Color3.fromRGB(27, 42, 53),
				Red = Color3.fromRGB(234, 75, 71),
				Blue = Color3.fromRGB(91, 159, 237)
			}
			for i_ = 1, 5 do
				local v4225 = honeycomb["x" .. i_]
				for i_2 = 1, 10 do
					local v4227 = v4225 and v4225["y" .. i_2]
					if v4227 then
						local visible = v4213[i_ .. "," .. i_2]
						local v4229 = t11.BeeTypes[v4227.Type]
						local v4230
						local Color
						local v4232, v4233, v4234 = ipairs(v4227.Traits)
						local v4235 = geniter(v4232, v4233, v4234)
						while true do
							local v4236 = table.pack(v4235())
							if not v4236[1] then
								break
							elseif v4236[3] == "Gifted" then
								v4230 = true
								break
							end
						end
						local ImageButton = instanceNew("ImageButton")
						ImageButton.AutoButtonColor = false
						ImageButton.BackgroundColor3 = v4229.RarityColor3
						ImageButton.BorderSizePixel = 0
						ImageButton.LayoutOrder =(10 - i_2) * 5 + i_
						ImageButton.Image = v4229.FaceOutline
						if not v4229.PrecoloredFace then
							ImageButton.ImageColor3 = t233[v4229.ColorType]
						end
						ImageButton.Parent = Frame3
						if v4227.Mutas then
							local v4238, v4239, v4240 = pairs(v4227.Mutas)
							local v4241 = geniter(v4238, v4239, v4240)
							local v4242 = table.pack(v4241())
							if v4242[1] then
								Color = t11.BeeMutationTypes[v4242[2] ].Color
							end
						end
						local clone = TextLabel5:Clone()
						clone.TextColor3 = Color or Color3.fromRGB(255, 255, 255)
						clone.Text = v4227.Lvl
						clone.Parent = ImageButton
						if v4230 then
							TextLabel4:Clone().Parent = ImageButton
						end
						local clone2 = ImageLabel2:Clone()
						clone2.Visible = visible and true or false
						clone2.Parent = ImageButton
						ImageButton.MouseButton1Click:Connect(function()
							visible = not visible
							v4213[i_ .. "," .. i_2] = visible or nil
							clone2.Visible = visible
							if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
						end)
					else
						local Frame4 = instanceNew("Frame")
						Frame4.Name = "x" .. i_ .. "y" .. i_2
						Frame4.LayoutOrder =(10 - i_2) * 5 + i_
						Frame4.BackgroundTransparency = 1
						Frame4.BorderSizePixel = 0
						Frame4.Parent = Frame3
					end
				end
			end
			for i_ = 10, 1, - 1 do
				local v4247 = true
				for i_2 = 1, 5 do
					local v4249 = honeycomb["x" .. i_2]
					if v4249 and v4249["y" .. i_] then
						v4247 = false
						break
					end
				end
				if v4247 then
					for i_2 = 1, 5 do
						Frame3["x" .. i_2 .. "y" .. i_]:Destroy()
					end
				end
			end
			TextLabel4:Destroy()
			TextLabel5:Destroy()
			ImageLabel2:Destroy()
		end
		local t234 = {
			"Bandage",
			"Thimble",
			"Sweatband",
			"Bottle Cap",
			"Paperclip",
			"Thumbtack",
			"Smiley Sticker",
			"Whistle",
			"Camo Bandana",
			"Beret",
			"Bead Lizard",
			"Bang Snap",
			"Kazoo",
			"Pink Eraser",
			"Camphor Lip Balm",
			"Rose Headband",
			"Candy Ring",
			"Charm Bracelet",
			"Demon Talisman",
			"Autumn Sunhat"
		}
		t222.BeequipBuy = function(p636, p637, p638)
			local v4252 = p637[p638]
			if not v4252 or type_(v4252) ~= "table" then
				v4252 = {}
				p637[p638] = v4252
			end
			local t235 = {}
			local t236 = {
				Box = p636
			}
			v4105(t235, p636)
			for i, v in ipairs(t234) do
				local t237 = {}
				table.insert(t237, v)
				table.insert(t235, t237)
				local clone = t7.ha:Clone()
				if i == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p636
				table.insert(t237, clone)
				local v4259 = v4252[v]
				if not v4259 or type_(v4259) ~= "table" then
					v4252[v] = {
						false,
						0
					}
					v4259 = v4252[v]
				end
				local v4260 = v3818("       " .. v, t236, t3.dappershop, v4259, 1, nil, true)
				v4260.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4260, v4259[1])
				table.insert(t237, v4260.Instance)
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = ReplicatedStorage.Beequips.BeequipTypes.Icons[v].Texture
				ImageLabel2.Position = UDim2.fromOffset(25, 0)
				ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel2.Parent = v4260.Instance
				local minimumPotentialToBuy = v3821("Minimum Potential To Buy", t236, t3.dappershop, 0, 5, v4259, 2, {
					Left = true
				})
				minimumPotentialToBuy.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.SetSlider(minimumPotentialToBuy, v4259[2], nil, true)
				table.insert(t237, minimumPotentialToBuy.Instance)
			end
		end
		local t238 = {
			"Bandage",
			"Thimble",
			"Sweatband",
			"Bottle Cap",
			"Paperclip",
			"Thumbtack",
			"Smiley Sticker",
			"Whistle",
			"Camo Bandana",
			"Beret",
			"Bead Lizard",
			"Bang Snap",
			"Kazoo",
			"Pink Shades",
			"Camphor Lip Balm",
			"Pink Eraser",
			"Rose Headband",
			"Candy Ring",
			"Lei",
			"Charm Bracelet",
			"Demon Talisman",
			"Autumn Sunhat",
			"Elf Cap",
			"Single Mitten",
			"Warm Scarf",
			"Peppermint Antennas",
			"Beesmas Top",
			"Pinecone",
			"Icicles",
			"Beesmas Tree Hat",
			"Bubble Light",
			"Snow Tiara",
			"Snowglobe",
			"Reindeer Antlers",
			"Toy Horn",
			"Paper Angel",
			"Toy Drum",
			"Lump Of Coal",
			"Poinsettia",
			"Electric Candle",
			"Festive Wreath"
		}
		t222.BeequipDelete = function(p639, p640, p641)
			local v4264 = p640[p641]
			if not v4264 or type_(v4264) ~= "table" then
				v4264 = {}
				p640[p641] = v4264
			end
			local t239 = {
				Box = p639
			}
			local t240 = {"All"}
			local t241 = {}
			local _bqDelTb = p639 and p639:FindFirstChild("TextBox")
			local _bqDelConn
			local function v4268()
				if not p639.Parent then
					if _bqDelConn then _bqDelConn:Disconnect() _bqDelConn = nil end
					return
				end
				local qTxt = (_bqDelTb and _bqDelTb.Parent) and string.lower(_bqDelTb.Text or "") or ""
				for _, v in ipairs(t241) do
					if not p639.Parent then
						return
					end
					if (t240[1] == "All" or t240[1] == "Enabled" and v[2][1] or t240[1] == "Disabled" and not v[2][1]) and string.find(string.lower(v[1]), qTxt, 1, true) then
						for i_, v2 in ipairs(v) do
							if i_ > 2 then
								v2.Visible = true
							end
						end
					else
						for i_, v2 in ipairs(v) do
							if i_ > 2 then
								v2.Visible = false
							end
						end
					end
				end
				for _, v in ipairs(t241) do
					local v4277
					for i_, v2 in ipairs(v) do
						if i_ > 2 and v2.Visible then
							v2.Visible = false
							v4277 = true
							break
						end
					end
					if v4277 then
						break
					end
				end
			end
			if _bqDelTb then
				_bqDelConn = _bqDelTb.Changed:Connect(v4268)
			end
			v3820("Filter", t239, {
				"All",
				"Enabled",
				"Disabled"
			}, nil, v4268, t240, 1, {
				Width = 150
			}).Button.Text = "   Filter: All"
			local function v4280()
				if t12.misc.bqdel then
					t5.ToggleSwitch(t8.toys.bqdel, false)
					t5.ToggleSwitch(t8.toys.bqdel, true)
				end
			end
			for i, v in ipairs(t238) do
				local t242 = {}
				table.insert(t242, v)
				table.insert(t241, t242)
				local v4284 = v4264[v]
				if not v4284 or type_(v4284) ~= "table" then
					v4264[v] = {
						false,
						1,
						false
					}
					v4284 = v4264[v]
				end
				table.insert(t242, v4284)
				local clone = t7.ha:Clone()
				if i == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p639
				table.insert(t242, clone)
				local v4286 = v3818("       " .. v, t239, v4280, v4284, 1, nil, true)
				v4286.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4286, v4284[1])
				table.insert(t242, v4286.Instance)
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = ReplicatedStorage.Beequips.BeequipTypes.Icons[v].Texture
				ImageLabel2.Position = UDim2.fromOffset(25, 0)
				ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel2.Parent = v4286.Instance
				local alwaysDelete = v3818("Always Delete", t239, v4280, v4284, 3, nil, true)
				alwaysDelete.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(alwaysDelete, v4284[3])
				table.insert(t242, alwaysDelete.Instance)
				local minimumPotentialToKeep = v3821("Minimum Potential To Keep", t239, v4280, 1, 5, v4284, 2, {
					Left = true
				})
				minimumPotentialToKeep.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.SetSlider(minimumPotentialToKeep, v4284[2], nil, true)
				table.insert(t242, minimumPotentialToKeep.Instance)
			end
		end
		t222.Materials = function(p642, p643, p644)
			local v4290 = p643[p644]
			if not v4290 or type_(v4290) ~= "table" then
				v4290 = {}
				p643[p644] = v4290
			end
			local t243 = {}
			local t244 = {
				Box = p642
			}
			v4105(t243, p642)
			for i_, v in ipairs(t223) do
				if not string.find(v, "Drive", 1, true) then
					local t245 = {}
					table.insert(t245, v)
					table.insert(t243, t245)
					local clone = t7.ha:Clone()
					if i_ - 4 == 1 then
						clone.Visible = false
					end
					clone.Size = UDim2.new(1, 0, 0, 12)
					clone.Parent = p642
					table.insert(t245, clone)
					local v4297 = v4290[v]
					if not v4297 or type_(v4297) ~= "table" then
						if v == "Stinger" then
							v4290[v] = {
								false,
								t224[v],
								false,
								false
							}
						else
							v4290[v] = {
								false,
								t224[v],
								false,
								false,
								false,
								false
							}
						end
						v4297 = v4290[v]
					end
					local v4298 = v3818("       " .. v, t244, nil, v4297, 1, nil, true)
					v4298.Instance.Size = UDim2.new(1, - 15, 0, 20)
					t5.ToggleSwitch(v4298, v4297[1])
					table.insert(t245, v4298.Instance)
					local ImageLabel2 = instanceNew("ImageLabel")
					ImageLabel2.BackgroundTransparency = 1
					ImageLabel2.Image = ReplicatedStorage.EggTypes[string.gsub(v, " ", "") .. "Icon"].Texture
					ImageLabel2.Position = UDim2.fromOffset(25, 0)
					ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel2.Parent = v4298.Instance
					local v4300 = v3821("Interval (" ..((v == "Gumdrops" or v == "Stinger" or v == "Snowflake") and "secs)" or "mins)"), t244, nil, v == "Stinger" and 10 or v == "Snowflake" and 3 or v == "Gumdrops" and 2 or 1, 60, v4297, 2, {
						Left = true
					})
					v4300.Instance.Size = UDim2.new(1, - 15, 0, 20)
					t5.SetSlider(v4300, v4297[2], nil, true)
					table.insert(t245, v4300.Instance)
					local useAfterInterval = v3818("Use After Interval", t244, nil, v4297, 3, nil, true)
					useAfterInterval.Instance.Size = UDim2.new(1, - 15, 0, 20)
					t5.ToggleSwitch(useAfterInterval, v4297[3])
					table.insert(t245, useAfterInterval.Instance)
					if v == "Stinger" then
						local v4302 = v3818(v == "Stinger" and "Auto Star Saw" or v, t244, nil, v4297, 4, {
							Tooltip = "This is only when 2nd SSA ability is active"
						}, true)
						v4302.Instance.Size = UDim2.new(1, - 15, 0, 20)
						t5.ToggleSwitch(v4302, v4297[4])
						table.insert(t245, v4302.Instance)
					else
						for i_2, v2 in ipairs({
								"Pop Star",
								"Scorching Star",
								"Gummy Star"
							}) do
							local v4305 = v3818("Use When " .. v2, t244, nil, v4297, i_2 + 3, nil, true)
							v4305.Instance.Size = UDim2.new(1, - 15, 0, 20)
							t5.ToggleSwitch(v4305, v4297[i_2 + 3])
							table.insert(t245, v4305.Instance)
						end
					end
				end
			end
		end
		t222.Mutations = function(p645, p646, p647)
			local v4306 = p646[p647]
			if not v4306 or type_(v4306) ~= "table" then
				v4306 = {}
				p646[p647] = v4306
			end
			local t246 = {}
			local t247 = {
				Box = p645
			}
			v4105(t246, p645)
			local t248 = {}
			for k in t11.BeeMutationTypes do
				table.insert(t248, {
					Name = k,
					Mutation = mutation_
				})
			end
			table.sort(t248, function(p648, p649)
				return p648.Name < p649.Name
			end)
			for i_, v in ipairs(t248) do
				local Name = v.Name
				local v4314 = t11.BeeMutationTypes[Name]
				local t249 = {}
				table.insert(t249, Name)
				table.insert(t246, t249)
				local clone = t7.ha:Clone()
				if i_ == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p645
				table.insert(t249, clone)
				local v4317 = v4314.MinValue[1]
				local v4318 = v4314.MaxValue[2]
				local v4319 =(v4314.Op == "Mul" and "x " or "+ ") .. v4314.DisplayName
				local v4320 = v4306[Name]
				if not v4320 or type_(v4320) ~= "table" then
					v4306[Name] = {
						false,
						v4317
					}
					v4320 = v4306[Name]
				end
				local v4321 = v3818(v4319, t247, nil, v4320, 1, nil, true)
				v4321.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4321, v4320[1])
				table.insert(t249, v4321.Instance)
				local Minimum = v3821("Minimum", t247, nil, v4317, v4318, v4320, 2, {
					Left = true,
					Res = v4314.Interval
				})
				Minimum.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.SetSlider(Minimum, v4320[2], nil, true)
				table.insert(t249, Minimum.Instance)
			end
		end
		local t250 = {
			{
				"Candy Planter",
				{{
						"Glue",
						"10 every week by planting in ",
						"Stump Field",
						" 3 times."
					}}
			},
			{
				"Red Clay Planter",
				{{
						"Stinger",
						"10 every 2 weeks by planting in ",
						"Clover Field",
						", ",
						"Spider Field",
						" and ",
						"Cactus Field"
					}}
			},
			{
				"Tacky Planter",
				{{
						"Loaded Dice",
						"1 every month by planting in ",
						"Mountain Top Field"
					}}
			},
			{
				"Pesticide Planter",
				{
					{
						"Bitterberry",
						"100 every month by planting in ",
						"Strawberry Field"
					},
					{
						"Neonberry",
						"10 every month by planting in ",
						"Stump Field",
						", ",
						"Mountain Top Field",
						" and ",
						"Coconut Field"
					}
				}
			},
			{
				"Heat-Treated Planter",
				{
					{
						"Red Extract",
						"100 every month by planting in ",
						"Mushroom Field",
						", ",
						"Strawberry Field",
						", ",
						"Rose Field",
						" and ",
						"Pepper Patch"
					},
					{
						"Enzymes",
						"100 every month by planting in ",
						"Pineapple Patch",
						" 3 times."
					},
					{
						"Loaded Dice",
						"1 every ~day by planting in ",
						"Mushroom Field"
					}
				}
			},
			{
				"Hydroponic Planter",
				{
					{
						"Blue Extract",
						"100 every month by planting in ",
						"Blue Flower Field",
						", ",
						"Bamboo Field",
						", ",
						"Pine Tree Forest",
						" and ",
						"Stump Field"
					},
					{
						"Oil",
						"100 every month by planting in ",
						"Sunflower Field",
						" 3 times."
					},
					{
						"Loaded Dice",
						"1 every ~day by planting in ",
						"Blue Flower Field"
					}
				}
			},
			{
				"The Planter Of Plenty",
				{{
						"Super Smoothie",
						"10 every month by planting in ",
						"Bamboo Field"
					}}
			}
		}
		local function v4324(p650, p651, p652, p653)
			for i_, v in ipairs(p653) do
				local t251 = {}
				table.insert(p650, t251)
				local v4328 = v[1]
				table.insert(t251, v4328 .. table.concat(v))
				local clone = t7.ha:Clone()
				if i_ == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p651.Box
				table.insert(t251, clone)
				local v4330 = v3818("       " .. v4328, p651, nil, p652, v4328, nil, true)
				v4330.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4330, p652[v4328])
				table.insert(t251, v4330.Instance)
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = ReplicatedStorage.EggTypes[string.gsub(v4328, " ", "") .. "Icon"].Texture
				ImageLabel2.Position = UDim2.fromOffset(25, 0)
				ImageLabel2.Size = UDim2.fromOffset(20, 20)
				ImageLabel2.Parent = v4330.Instance
				local Frame3 = instanceNew("Frame")
				Frame3.BackgroundTransparency = 1
				Frame3.BorderSizePixel = 0
				Frame3.Size = UDim2.new(1, 0, 0, 17)
				Frame3.Parent = p651.Box
				table.insert(t251, Frame3)
				local UIListLayout = instanceNew("UIListLayout")
				UIListLayout.FillDirection = Enum.FillDirection.Horizontal
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout.Wraps = true
				UIListLayout.Parent = Frame3
				for i_2, v2 in ipairs(v) do
					if i_2 > 1 then
						local v4336 = t211[v2]
						if v4336 then
							local Frame4 = instanceNew("Frame")
							Frame4.BackgroundTransparency = 1
							Frame4.BorderSizePixel = 0
							Frame4.Size = UDim2.fromOffset(17, 17)
							Frame4.Parent = Frame3
							local ImageLabel3 = instanceNew("ImageLabel")
							ImageLabel3.BackgroundTransparency = 1
							ImageLabel3.BorderSizePixel = 0
							ImageLabel3.Image = v4336
							ImageLabel3.Size = UDim2.fromOffset(17, 17)
							ImageLabel3.Position = UDim2.fromOffset(0, 0)
							ImageLabel3.Parent = Frame4
						else
							local clone2 = t7.label:Clone()
							clone2.AutomaticSize = Enum.AutomaticSize.X
							clone2.Text = v2
							clone2.TextWrapped = true
							clone2.Size = UDim2.fromOffset(0, 17)
							clone2.Parent = Frame3
						end
					end
				end
			end
		end
		t222.Planters = function(p654, p655, p656)
			local api = t8._monthlyApi
			local rewardsTbl =(api and api.rewards2) or p655[p656]
			if type(rewardsTbl) ~= "table" then
				rewardsTbl = {}
				p655[p656] = rewardsTbl
			end
			if type(rewardsTbl.rewards) ~= "table" then rewardsTbl.rewards = {} end
			if type(rewardsTbl.swirledp) ~= "table" then rewardsTbl.swirledp = {} end
			if type(rewardsTbl.causticp) ~= "table" then rewardsTbl.causticp = {} end
			if rewardsTbl.stickerOnce == nil then rewardsTbl.stickerOnce = false end
			if type(rewardsTbl.stickerField) ~= "string" or rewardsTbl.stickerField == "" then rewardsTbl.stickerField = "Any free field"end
			local searchMap = {}
			p654.UIListLayout.Padding = UDim.new(0, 6)
			v4118(searchMap, p654)
			local function safeRewardIcon(key)
				if key == "Sticker" or key == "StickerPlanter" then
					return "rbxassetid://15742519363"
				end
				if api and api.resolveIcon then
					local ic = api.resolveIcon(key)
					if ic then return ic end
				end
				local clean = string.gsub(tostring(key or ""), " ", "")
				local eggTypes = ReplicatedStorage:FindFirstChild("EggTypes")
				local decal = eggTypes and eggTypes:FindFirstChild(clean .. "Icon")
				if decal and decal:IsA("Decal") and decal.Texture ~= "" then
					return decal.Texture
				end
				return nil
			end
			local eggs =(api and api.getEggs and api.getEggs()) or {}
			local _, _, activePots = nil, nil, nil
			if api and api.getLivePlanters then
				_, _, activePots = api.getLivePlanters()
			end
			local function isPotOwned(potName)
				if api and api.hasPlanter then
					return api.hasPlanter(potName, eggs, activePots)
				end
				return true, false, 0
			end
			local planterOrder = {
				"Sticker Planter",
				"Candy Planter",
				"Red Clay Planter",
				"Tacky Planter",
				"Pesticide Planter",
				"Heat-Treated Planter",
				"Hydroponic Planter",
				"The Planter Of Plenty",
				"Plastic Planter",
				"Blue Clay Planter",
				"Petal Planter",
			}
			local byPlanter = {}
			for _, pn in ipairs(planterOrder) do byPlanter[pn] = {} end
			local descByKey = {}
			for _, pRow in ipairs(t250) do
				local pn = pRow[1]
				for _, rSpec in ipairs(pRow[2]) do
					local rName = rSpec[1]
					local clean = string.gsub(rName, " ", "")
					descByKey[pn .. "::" .. clean] = rSpec
					descByKey[pn .. "::" .. rName] = rSpec
				end
			end
			if api and type(api.entries) == "table" then
				for _, entry in ipairs(api.entries) do
					local pn = entry.planter
					if not byPlanter[pn] then
						byPlanter[pn] = {}
						table.insert(planterOrder, pn)
					end
					table.insert(byPlanter[pn], entry)
				end
			end
			local stickerFields = {"Any free field"}
			if api and type(api.fieldsList) == "table" then
				for _, fn in ipairs(api.fieldsList) do table.insert(stickerFields, fn) end
			elseif type(t13) == "table" then
				local tmp = {}
				for k, v in t13 do
					local nm = type(v) == "string" and v or (type(k) == "string" and k or nil)
					if nm and nm ~= "None" then table.insert(tmp, nm) end
				end
				table.sort(tmp)
				for _, nm in ipairs(tmp) do table.insert(stickerFields, nm) end
			end
			if p654 and p654.UIListLayout then
				p654.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			end
			local _sortedPlanters = {}
			for _oIdx, potName in ipairs(planterOrder) do
				local items = byPlanter[potName]
				if items and #items > 0 then
					local owned, isPlanted = isPotOwned(potName)
					local isOneTime = (potName == "Sticker Planter" or potName == "Paper Planter" or potName == "Ticket Planter" or potName == "Festive Planter")
					table.insert(_sortedPlanters, {potName = potName, items = items, owned = owned, isPlanted = isPlanted, isOneTime = isOneTime, origIdx = _oIdx})
				end
			end
			table.sort(_sortedPlanters, function(a, b)
				if a.isOneTime ~= b.isOneTime then return a.isOneTime and not b.isOneTime end
				if a.owned ~= b.owned then return a.owned and not b.owned end
				return a.origIdx < b.origIdx
			end)
			local _oneTimeHdrAdded = false
			local _periodicHdrAdded = false
			for _sIdx, _sp in ipairs(_sortedPlanters) do
				local potName = _sp.potName
				local items = _sp.items
				local owned, isPlanted = _sp.owned, _sp.isPlanted
				local isOneTime = _sp.isOneTime
				if isOneTime and not _oneTimeHdrAdded then
					_oneTimeHdrAdded = true
					local otLbl = instanceNew("TextLabel")
					otLbl.BackgroundTransparency = 1
					otLbl.Size = UDim2.new(1, -6, 0, 18)
					otLbl.LayoutOrder = 5
					otLbl.Font = Enum.Font.GothamBold
					otLbl.TextSize = 11
					otLbl.TextXAlignment = Enum.TextXAlignment.Left
					otLbl.TextColor3 = Color3.fromRGB(255, 212, 92)
					otLbl.Text = "One-Time Planters"
					otLbl.Parent = p654
				elseif not isOneTime and not _periodicHdrAdded then
					_periodicHdrAdded = true
					local prLbl = instanceNew("TextLabel")
					prLbl.BackgroundTransparency = 1
					prLbl.Size = UDim2.new(1, -6, 0, 18)
					prLbl.LayoutOrder = 95
					prLbl.Font = Enum.Font.GothamBold
					prLbl.TextSize = 11
					prLbl.TextXAlignment = Enum.TextXAlignment.Left
					prLbl.TextColor3 = Color3.fromRGB(142, 224, 178)
					prLbl.Text = "Periodic Planters"
					prLbl.Parent = p654
				end
				local folder = v3816(potName, p654)
				if folder.Instance then
					if isOneTime then
						folder.Instance.LayoutOrder = owned and (10 + _sIdx) or (50 + _sIdx)
					else
						folder.Instance.LayoutOrder = owned and (100 + _sIdx) or (1000 + _sIdx)
					end
				end
				local headerBtn = folder.Instance and folder.Instance:FindFirstChildOfClass("TextButton")
				if not owned and headerBtn then
					for uiI = #t8.uicolor, 1, -1 do
						if t8.uicolor[uiI] and (t8.uicolor[uiI][1] == headerBtn or t8.uicolor[uiI][1] == folder.Frame) then
							table.remove(t8.uicolor, uiI)
						end
					end
					headerBtn.BackgroundColor3 = Color3.fromRGB(58, 30, 34)
					headerBtn.TextColor3 = Color3.fromRGB(204, 134, 142)
					if folder.Frame then folder.Frame.BackgroundColor3 = Color3.fromRGB(42, 22, 26) end
					local _fb = folder.Instance and folder.Instance:FindFirstChild("_FolderBorder")
					if _fb then _fb.Color = Color3.fromRGB(158, 68, 78); _fb.Transparency = 0.25 end
				elseif isOneTime and headerBtn then
					local _fb = folder.Instance and folder.Instance:FindFirstChild("_FolderBorder")
					if _fb then _fb.Color = Color3.fromRGB(238, 192, 68); _fb.Transparency = 0.35 end
				end
				local folderEntries = {}
				searchMap[folder] = folderEntries
				local miniWidth =(#items * 21) +(owned and 0 or 32)
				local potIcon =(potName == "Sticker Planter" and "rbxassetid://15742519363") or (t212 and t212[potName]) or nil
				local headerParent = headerBtn or folder.Instance
				local leftOff = potIcon and 26 or 8
				if headerBtn then
					local titleLbl = instanceNew("TextLabel")
					titleLbl.Name = "PlanterTitle"
					titleLbl.BackgroundTransparency = 1
					titleLbl.Position = UDim2.fromOffset(leftOff, 0)
					titleLbl.Size = UDim2.new(1, -(leftOff + miniWidth + 28), 1, 0)
					titleLbl.Font = headerBtn.Font
					titleLbl.TextSize = headerBtn.TextSize
					titleLbl.TextColor3 = not owned and Color3.fromRGB(214, 138, 146) or (isOneTime and Color3.fromRGB(255, 226, 134) or headerBtn.TextColor3)
					titleLbl.TextXAlignment = Enum.TextXAlignment.Left
					titleLbl.TextYAlignment = Enum.TextYAlignment.Center
					titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
					titleLbl.Text = potName
					titleLbl.ZIndex = 2
					titleLbl.Parent = headerBtn
					headerBtn.Text = ""
				end
				if potIcon then
					local pImg = instanceNew("ImageLabel")
					pImg.BackgroundTransparency = 1
					pImg.ScaleType = Enum.ScaleType.Fit
					pImg.Size = UDim2.fromOffset(17, 17)
					pImg.Position = UDim2.fromOffset(5, 3)
					pImg.Image = potIcon
					if not owned then
						pImg.ImageColor3 = Color3.fromRGB(168, 92, 102)
						pImg.ImageTransparency = 0.45
					end
					pImg.ZIndex = 2
					pImg.Parent = headerParent
				end
				local iconsBar = instanceNew("Frame")
				iconsBar.Name = "RewardMiniIcons"
				iconsBar.BackgroundTransparency = 1
				iconsBar.Size = UDim2.fromOffset(miniWidth, 20)
				iconsBar.Position = UDim2.new(1, -(24 + miniWidth), 0.5, - 10)
				iconsBar.ZIndex = 3
				iconsBar.Parent = headerParent
				local ibLayout = instanceNew("UIListLayout")
				ibLayout.FillDirection = Enum.FillDirection.Horizontal
				ibLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
				ibLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				ibLayout.Padding = UDim.new(0, 3)
				ibLayout.SortOrder = Enum.SortOrder.LayoutOrder
				ibLayout.Parent = iconsBar
				if not owned then
					local missLbl = instanceNew("TextLabel")
					missLbl.LayoutOrder = 0
					missLbl.BackgroundTransparency = 1
					missLbl.Size = UDim2.fromOffset(26, 18)
					missLbl.Font = Enum.Font.GothamBold
					missLbl.TextSize = 9.5
					missLbl.TextXAlignment = Enum.TextXAlignment.Right
					missLbl.TextColor3 = Color3.fromRGB(244, 118, 128)
					missLbl.Text = "нет"
					missLbl.ZIndex = 3
					missLbl.Parent = iconsBar
				end
				local miniBadges = {}
				local rowPainters = {}
				for mIdx, mEntry in ipairs(items) do
					local btn = instanceNew("TextButton")
					btn.LayoutOrder = mIdx
					btn.Size = UDim2.fromOffset(18, 18)
					btn.BorderSizePixel = 0
					btn.AutoButtonColor = false
					btn.Text = ""
					btn.BackgroundColor3 = Color3.fromRGB(24, 28, 36)
					btn.BackgroundTransparency = owned and 0.1 or 0.35
					btn.ZIndex = 4
					btn.Parent = iconsBar
					local bc = instanceNew("UICorner")
					bc.CornerRadius = UDim.new(0, 4)
					bc.Parent = btn
					local bs = instanceNew("UIStroke")
					bs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					bs.Thickness = 1
					bs.Parent = btn
					local img = instanceNew("ImageLabel")
					img.BackgroundTransparency = 1
					img.ScaleType = Enum.ScaleType.Fit
					img.Size = UDim2.fromScale(1, 1)
					img.Image = safeRewardIcon(mEntry.rewardKey) or ""
					img.ZIndex = 4
					img.Parent = btn
					local mark = instanceNew("TextLabel")
					mark.BackgroundTransparency = 1
					mark.AnchorPoint = Vector2.new(0.5, 0.5)
					mark.Position = UDim2.fromScale(0.5, 0.5)
					mark.Size = UDim2.fromScale(1, 1)
					mark.Font = Enum.Font.GothamBlack
					mark.TextScaled = true
					mark.TextStrokeColor3 = Color3.fromRGB(10, 12, 16)
					mark.TextStrokeTransparency = 0.65
					mark.TextTransparency = 0.42
					mark.TextXAlignment = Enum.TextXAlignment.Center
					mark.TextYAlignment = Enum.TextYAlignment.Center
					mark.ZIndex = 5
					mark.Parent = btn
					miniBadges[mIdx] = {btn = btn, stroke = bs, img = img, mark = mark, entry = mEntry}
				end
				local function refreshHeader()
					for _, mb in ipairs(miniBadges) do
						local on = mb.entry.getOn()
						local eEta, _, eState = mb.entry.getETA()
						local isClaimed = (not mb.entry.isStickerOnce and (eState == "claimed" or (eState == nil and eEta ~= nil and eEta > 0)))
						local isMissed = (not mb.entry.isStickerOnce and eState == "missed")
						if not owned then
							mb.mark.Text = on and "!" or "×"
							mb.mark.TextColor3 = Color3.fromRGB(238, 108, 118)
							mb.stroke.Color = Color3.fromRGB(158, 66, 76)
							mb.btn.BackgroundColor3 = Color3.fromRGB(58, 28, 34)
							mb.img.ImageTransparency = 0.55
						elseif not on then
							mb.mark.Text = "×"
							mb.mark.TextColor3 = Color3.fromRGB(162, 166, 178)
							mb.mark.TextTransparency = 0.25
							mb.stroke.Color = Color3.fromRGB(76, 78, 86)
							mb.btn.BackgroundColor3 = Color3.fromRGB(30, 31, 36)
							mb.img.ImageTransparency = 0.62
						elseif mb.entry.isStickerOnce then
							mb.mark.Text = "1×"
							mb.mark.TextColor3 = Color3.fromRGB(255, 224, 92)
							mb.mark.TextTransparency = 0.15
							mb.stroke.Color = Color3.fromRGB(246, 198, 68)
							mb.btn.BackgroundColor3 = Color3.fromRGB(64, 48, 16)
							mb.img.ImageTransparency = 0.05
						elseif isClaimed then
							mb.mark.Text = "✓"
							mb.mark.TextColor3 = Color3.fromRGB(122, 198, 255)
							mb.mark.TextTransparency = 0.2
							mb.stroke.Color = Color3.fromRGB(78, 138, 208)
							mb.btn.BackgroundColor3 = Color3.fromRGB(22, 38, 62)
							mb.img.ImageTransparency = 0.15
						elseif isMissed then
							mb.mark.Text = "?"
							mb.mark.TextColor3 = Color3.fromRGB(255, 196, 92)
							mb.mark.TextTransparency = 0.15
							mb.stroke.Color = Color3.fromRGB(196, 146, 62)
							mb.btn.BackgroundColor3 = Color3.fromRGB(54, 40, 20)
							mb.img.ImageTransparency = 0.2
						else
							mb.mark.Text = "●"
							mb.mark.TextColor3 = Color3.fromRGB(92, 255, 152)
							mb.mark.TextTransparency = 0.15
							mb.stroke.Color = Color3.fromRGB(82, 236, 148)
							mb.btn.BackgroundColor3 = Color3.fromRGB(18, 58, 36)
							mb.img.ImageTransparency = 0
						end
					end
				end
				for mIdx, mb in ipairs(miniBadges) do
					mb.btn.Activated:Connect(function()
						mb.entry.setOn(not mb.entry.getOn())
						refreshHeader()
						if rowPainters[mIdx] then rowPainters[mIdx]() end
						if api and api.refreshSummary then pcall(api.refreshSummary) end
					end)
				end
				for idx, entry in ipairs(items) do
					local sep = t7.ha:Clone()
					sep.Name = "HA"
					sep.Visible =(idx ~= 1)
					sep.Size = UDim2.new(1, 0, 0, 6)
					sep.Parent = folder.Box
					local rowCard = instanceNew("Frame")
					rowCard.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
					rowCard.BackgroundTransparency = owned and 0.08 or 0.22
					rowCard.BorderSizePixel = 0
					rowCard.Size = UDim2.new(1, - 6, 0, entry.isStickerOnce and 72 or 48)
					rowCard.Parent = folder.Box
					local rcc = instanceNew("UICorner")
					rcc.CornerRadius = UDim.new(0, 5)
					rcc.Parent = rowCard
					local rcs = instanceNew("UIStroke")
					rcs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					rcs.Color = Color3.fromRGB(58, 64, 82)
					rcs.Transparency = 0.45
					rcs.Thickness = 1
					rcs.Parent = rowCard
					local rImg = instanceNew("ImageLabel")
					rImg.BackgroundTransparency = 1
					rImg.ScaleType = Enum.ScaleType.Fit
					rImg.Size = UDim2.fromOffset(22, 22)
					rImg.Position = UDim2.fromOffset(6, 5)
					rImg.Image = safeRewardIcon(entry.rewardKey) or ""
					rImg.Parent = rowCard
					local nameL = instanceNew("TextLabel")
					nameL.BackgroundTransparency = 1
					nameL.Position = UDim2.fromOffset(32, 4)
					nameL.Size = UDim2.new(1, - 154, 0, 16)
					nameL.Font = Enum.Font.GothamBold
					nameL.TextSize = 11.5
					nameL.TextXAlignment = Enum.TextXAlignment.Left
					nameL.TextTruncate = Enum.TextTruncate.AtEnd
					nameL.TextColor3 = owned and Color3.fromRGB(242, 246, 255) or Color3.fromRGB(204, 134, 142)
					nameL.Text = entry.displayName ..(entry.isStickerOnce and " (1×)" or "")
					nameL.Parent = rowCard
					local etaL = instanceNew("TextLabel")
					etaL.BackgroundTransparency = 1
					etaL.Position = UDim2.new(1, - 122, 0, 4)
					etaL.Size = UDim2.fromOffset(88, 16)
					etaL.Font = Enum.Font.GothamBold
					etaL.TextSize = 9.5
					etaL.TextXAlignment = Enum.TextXAlignment.Right
					etaL.Parent = rowCard
					local cb = instanceNew("TextButton")
					cb.Size = UDim2.fromOffset(22, 22)
					cb.Position = UDim2.new(1, - 28, 0, 5)
					cb.BorderSizePixel = 0
					cb.Font = Enum.Font.GothamBold
					cb.TextSize = 13
					cb.Parent = rowCard
					local cbc = instanceNew("UICorner")
					cbc.CornerRadius = UDim.new(0, 4)
					cbc.Parent = cb
					local cbs = instanceNew("UIStroke")
					cbs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					cbs.Thickness = 1
					cbs.Parent = cb
					local function paintToggle()
						local on = entry.getOn()
						local etaVal, usedBase, etaState = entry.getETA()
						local isClaimed = (not entry.isStickerOnce and (etaState == "claimed" or (etaState == nil and etaVal ~= nil and etaVal > 0)))
						local isMissed = (not entry.isStickerOnce and etaState == "missed")
						local isReady = (not entry.isStickerOnce and not isClaimed and not isMissed)
						cb.Text = on and "✓" or ""
						cb.TextColor3 = Color3.fromRGB(244, 255, 248)
						if not owned then
							rowCard.BackgroundColor3 = Color3.fromRGB(48, 24, 28)
							rcs.Color = Color3.fromRGB(162, 68, 78)
							rcs.Transparency = 0.25
							cb.BackgroundColor3 = on and Color3.fromRGB(118, 48, 58) or Color3.fromRGB(52, 30, 34)
							cbs.Color = on and Color3.fromRGB(218, 102, 114) or Color3.fromRGB(108, 62, 68)
							rImg.ImageTransparency = 0.55
							nameL.TextColor3 = Color3.fromRGB(212, 140, 148)
							etaL.Text = "Unavailable"
							etaL.TextColor3 = Color3.fromRGB(242, 120, 130)
						elseif not on then
							rowCard.BackgroundColor3 = Color3.fromRGB(24, 25, 29)
							rcs.Color = Color3.fromRGB(52, 54, 62)
							rcs.Transparency = 0.55
							cb.BackgroundColor3 = Color3.fromRGB(36, 38, 44)
							cbs.Color = Color3.fromRGB(68, 70, 80)
							rImg.ImageTransparency = 0.62
							nameL.TextColor3 = Color3.fromRGB(122, 126, 136)
							etaL.Text = isClaimed and ("OFF • " .. ((api and api.fmtShortCD and api.fmtShortCD(etaVal)) or "")) or "OFF"
							etaL.TextColor3 = Color3.fromRGB(154, 108, 112)
						elseif entry.isStickerOnce then
							rowCard.BackgroundColor3 = Color3.fromRGB(48, 38, 18)
							rcs.Color = Color3.fromRGB(246, 202, 68)
							rcs.Transparency = 0.22
							cb.BackgroundColor3 = Color3.fromRGB(152, 116, 28)
							cbs.Color = Color3.fromRGB(255, 224, 96)
							rImg.ImageTransparency = 0
							nameL.TextColor3 = Color3.fromRGB(255, 238, 178)
							etaL.Text = isPlanted and "Planted" or "One-time"
							etaL.TextColor3 = isPlanted and Color3.fromRGB(118, 242, 172) or Color3.fromRGB(255, 220, 96)
						elseif isClaimed then
							rowCard.BackgroundColor3 = Color3.fromRGB(22, 34, 52)
							rcs.Color = Color3.fromRGB(78, 132, 198)
							rcs.Transparency = 0.28
							cb.BackgroundColor3 = Color3.fromRGB(42, 86, 138)
							cbs.Color = Color3.fromRGB(112, 182, 246)
							rImg.ImageTransparency = 0.12
							nameL.TextColor3 = Color3.fromRGB(204, 226, 250)
							etaL.Text = "Claimed • " .. ((api and api.fmtShortCD and api.fmtShortCD(etaVal)) or "—")
							etaL.TextColor3 = Color3.fromRGB(122, 198, 255)
						elseif isMissed then
							rowCard.BackgroundColor3 = Color3.fromRGB(46, 36, 20)
							rcs.Color = Color3.fromRGB(214, 158, 68)
							rcs.Transparency = 0.28
							cb.BackgroundColor3 = Color3.fromRGB(132, 94, 34)
							cbs.Color = Color3.fromRGB(246, 192, 96)
							rImg.ImageTransparency = 0.15
							nameL.TextColor3 = Color3.fromRGB(246, 222, 176)
							etaL.Text = "No drop • " .. ((api and api.fmtShortCD and api.fmtShortCD(etaVal)) or "—")
							etaL.TextColor3 = Color3.fromRGB(255, 204, 108)
						elseif isReady then
							rowCard.BackgroundColor3 = Color3.fromRGB(18, 48, 34)
							rcs.Color = Color3.fromRGB(82, 232, 148)
							rcs.Transparency = 0.18
							cb.BackgroundColor3 = Color3.fromRGB(36, 142, 84)
							cbs.Color = Color3.fromRGB(108, 248, 168)
							rImg.ImageTransparency = 0
							nameL.TextColor3 = Color3.fromRGB(234, 255, 242)
							etaL.Text = (etaState == "ready") and "Ready" or "Unclaimed"
							etaL.TextColor3 = Color3.fromRGB(104, 248, 164)
						else
							etaL.Text = api and api.fmtBaseCD and api.fmtBaseCD(usedBase or entry.baseSec, entry.baseApprox) or "—"
							etaL.TextColor3 = Color3.fromRGB(154, 166, 190)
						end
						refreshHeader()
					end
					rowPainters[idx] = paintToggle
					paintToggle()
					cb.Activated:Connect(function()
						entry.setOn(not entry.getOn())
						paintToggle()
						if api and api.refreshSummary then pcall(api.refreshSummary) end
					end)
					local descLine = instanceNew("Frame")
					descLine.BackgroundTransparency = 1
					descLine.Position = UDim2.fromOffset(32, 26)
					descLine.Size = UDim2.new(1, - 38, 0, 18)
					descLine.Parent = rowCard
					local dList = instanceNew("UIListLayout")
					dList.FillDirection = Enum.FillDirection.Horizontal
					dList.VerticalAlignment = Enum.VerticalAlignment.Center
					dList.Padding = UDim.new(0, 3)
					dList.Parent = descLine
					local rSpec = descByKey[potName .. "::" .. entry.rewardKey] or descByKey[potName .. "::" .. entry.displayName]
					local flds = entry.fields or {entry.field}
					if entry.isStickerOnce then
						local sLbl = instanceNew("TextLabel")
						sLbl.BackgroundTransparency = 1
						sLbl.AutomaticSize = Enum.AutomaticSize.X
						sLbl.Size = UDim2.fromOffset(0, 16)
						sLbl.Font = Enum.Font.Gotham
						sLbl.TextSize = 9.5
						sLbl.TextColor3 = Color3.fromRGB(218, 206, 158)
						sLbl.Text = "Auto-off after 1 plant & harvest"
						sLbl.Parent = descLine
						local ddWrap = instanceNew("Frame")
						ddWrap.BackgroundTransparency = 1
						ddWrap.BorderSizePixel = 0
						ddWrap.Position = UDim2.fromOffset(6, 46)
						ddWrap.Size = UDim2.new(1, - 12, 0, 22)
						ddWrap.ClipsDescendants = true
						ddWrap.Parent = rowCard
						local fldBtn = instanceNew("TextButton")
						fldBtn.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
						fldBtn.BorderSizePixel = 0
						fldBtn.AutoButtonColor = false
						fldBtn.Size = UDim2.new(1, 0, 0, 22)
						fldBtn.Text = ""
						fldBtn.Parent = ddWrap
						local fbc = instanceNew("UICorner")
						fbc.CornerRadius = UDim.new(0, 4)
						fbc.Parent = fldBtn
						local fbst = instanceNew("UIStroke")
						fbst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						fbst.Color = Color3.fromRGB(76, 86, 112)
						fbst.Transparency = 0.35
						fbst.Parent = fldBtn
						local selIcon = instanceNew("ImageLabel")
						selIcon.BackgroundTransparency = 1
						selIcon.ScaleType = Enum.ScaleType.Fit
						selIcon.Size = UDim2.fromOffset(15, 15)
						selIcon.Position = UDim2.fromOffset(6, 3.5)
						selIcon.Parent = fldBtn
						local selLbl = instanceNew("TextLabel")
						selLbl.BackgroundTransparency = 1
						selLbl.Font = Enum.Font.GothamBold
						selLbl.TextSize = 10.5
						selLbl.TextColor3 = Color3.fromRGB(238, 244, 255)
						selLbl.TextXAlignment = Enum.TextXAlignment.Left
						selLbl.TextTruncate = Enum.TextTruncate.AtEnd
						selLbl.Position = UDim2.fromOffset(26, 0)
						selLbl.Size = UDim2.new(1, - 48, 1, 0)
						selLbl.Parent = fldBtn
						local ddArrow = instanceNew("ImageLabel")
						ddArrow.BackgroundTransparency = 1
						ddArrow.Size = UDim2.fromOffset(12, 12)
						ddArrow.Position = UDim2.new(1, - 18, 0.5, - 6)
						ddArrow.Image =(t7.dropdown and t7.dropdown:FindFirstChild("TextButton") and t7.dropdown.TextButton:FindFirstChild("ImageLabel") and t7.dropdown.TextButton.ImageLabel.Image) or "rbxassetid://10709790948"
						ddArrow.Rotation = - 90
						ddArrow.Parent = fldBtn
						local ddScroll = instanceNew("ScrollingFrame")
						ddScroll.BackgroundColor3 = Color3.fromRGB(16, 19, 26)
						ddScroll.BorderSizePixel = 0
						ddScroll.Position = UDim2.fromOffset(0, 24)
						ddScroll.Size = UDim2.new(1, 0, 0, 148)
						ddScroll.ScrollBarThickness = 4
						ddScroll.ScrollBarImageColor3 = Color3.fromRGB(142, 156, 184)
						ddScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
						ddScroll.CanvasSize = UDim2.new()
						ddScroll.Parent = ddWrap
						local dsc = instanceNew("UICorner")
						dsc.CornerRadius = UDim.new(0, 4)
						dsc.Parent = ddScroll
						local dsl = instanceNew("UIListLayout")
						dsl.SortOrder = Enum.SortOrder.LayoutOrder
						dsl.Padding = UDim.new(0, 2)
						dsl.Parent = ddScroll
						local dsp = instanceNew("UIPadding")
						dsp.PaddingTop = UDim.new(0, 3)
						dsp.PaddingBottom = UDim.new(0, 3)
						dsp.PaddingLeft = UDim.new(0, 3)
						dsp.PaddingRight = UDim.new(0, 6)
						dsp.Parent = ddScroll
						local optRows = {}
						local ddOpen = false
						local function syncFieldHeader()
							local cur = tostring(rewardsTbl.stickerField or "Any free field")
							local ic = t211 and t211[cur] or nil
							selIcon.Image = ic or ""
							selIcon.Visible = ic ~= nil
							selLbl.Position = UDim2.fromOffset(ic and 26 or 8, 0)
							selLbl.Size = UDim2.new(1, ic and - 48 or - 30, 1, 0)
							selLbl.Text = "Field: " .. cur
							for fn, oRef in optRows do
								local isSel =(fn == cur)
								oRef.btn.BackgroundColor3 = isSel and Color3.fromRGB(32, 68, 52) or Color3.fromRGB(24, 28, 38)
								oRef.chk.Visible = isSel
							end
						end
						local function setDdOpen(open)
							ddOpen = open
							local listH = math.min(148, (#stickerFields * 22) + 8)
							ddScroll.Size = UDim2.new(1, 0, 0, listH)
							ddWrap.Size = UDim2.new(1, - 12, 0, open and (24 + listH) or 22)
							rowCard.Size = UDim2.new(1, - 6, 0, open and (74 + listH) or 74)
							ddArrow.Rotation = open and 90 or - 90
							task.defer(function()
								if t5.RefreshFolder then t5.RefreshFolder(folder) end
							end)
						end
						for fi, fn in ipairs(stickerFields) do
							local ob = instanceNew("TextButton")
							ob.LayoutOrder = fi
							ob.Size = UDim2.new(1, 0, 0, 20)
							ob.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
							ob.BorderSizePixel = 0
							ob.AutoButtonColor = false
							ob.Text = ""
							ob.Parent = ddScroll
							local obc = instanceNew("UICorner")
							obc.CornerRadius = UDim.new(0, 3)
							obc.Parent = ob
							local fic = t211 and t211[fn] or nil
							if fic then
								local oi = instanceNew("ImageLabel")
								oi.BackgroundTransparency = 1
								oi.ScaleType = Enum.ScaleType.Fit
								oi.Size = UDim2.fromOffset(15, 15)
								oi.Position = UDim2.fromOffset(4, 2.5)
								oi.Image = fic
								oi.Parent = ob
							end
							local ol = instanceNew("TextLabel")
							ol.BackgroundTransparency = 1
							ol.Position = UDim2.fromOffset(fic and 23 or 6, 0)
							ol.Size = UDim2.new(1, fic and - 42 or - 24, 1, 0)
							ol.Font = Enum.Font.GothamMedium
							ol.TextSize = 10
							ol.TextXAlignment = Enum.TextXAlignment.Left
							ol.TextTruncate = Enum.TextTruncate.AtEnd
							ol.TextColor3 = Color3.fromRGB(228, 236, 250)
							ol.Text = fn
							ol.Parent = ob
							local chk = instanceNew("TextLabel")
							chk.BackgroundTransparency = 1
							chk.Size = UDim2.fromOffset(16, 20)
							chk.Position = UDim2.new(1, - 18, 0, 0)
							chk.Font = Enum.Font.GothamBold
							chk.TextSize = 11
							chk.TextColor3 = Color3.fromRGB(98, 240, 162)
							chk.Text = "✓"
							chk.Visible = false
							chk.Parent = ob
							optRows[fn] = {btn = ob, chk = chk}
							ob.Activated:Connect(function()
								rewardsTbl.stickerField = fn
								syncFieldHeader()
								setDdOpen(false)
								if api and api.saveCfg then api.saveCfg() end
								if api and api.refreshSummary then pcall(api.refreshSummary) end
							end)
						end
						syncFieldHeader()
						fldBtn.Activated:Connect(function()
							setDdOpen(not ddOpen)
						end)
					else
						for _, fn in ipairs(flds) do
							local fi = t211 and t211[fn]
							if fi then
								local fImg = instanceNew("ImageLabel")
								fImg.BackgroundTransparency = 1
								fImg.ScaleType = Enum.ScaleType.Fit
								fImg.Size = UDim2.fromOffset(15, 15)
								fImg.Image = fi
								fImg.Parent = descLine
							end
						end
						local fText = instanceNew("TextLabel")
						fText.BackgroundTransparency = 1
						fText.AutomaticSize = Enum.AutomaticSize.X
						fText.Size = UDim2.fromOffset(0, 16)
						fText.Font = Enum.Font.Gotham
						fText.TextSize = 9.5
						fText.TextColor3 = Color3.fromRGB(168, 180, 202)
						fText.Text =(rSpec and rSpec[2] and rSpec[2]:gsub(" by planting in $", "")) or table.concat(flds, ", ")
						fText.Parent = descLine
					end
					local searchBlob = table.concat({
						potName,
						entry.displayName,
						entry.rewardKey or "",
						entry.group or "",
						table.concat(flds, " "),
						entry.isStickerOnce and "sticker one-time 1x стикер" or "",
					}, " ")
					table.insert(folderEntries, {searchBlob, sep, rowCard})
				end
				refreshHeader()
				t5.ToggleFolder(folder, false, false)
			end
		end
		t222.RBCBeePriority = function(p657, p658, p659)
			local v4346 = p658[p659]
			if not v4346 or type_(v4346) ~= "table" then
				v4346 = {}
				p658[p659] = v4346
			end
			local t254 = {}
			local t255 = {}
			local t256 = {"Name"}
			local t257 = {
				Box = p657
			}
			v4105(t254, p657)
			local t258 = {}
			for k in t11.BeeTypes do
				if k ~= "Digital" then
					table.insert(t258, k)
				end
			end
			local t259 = {
				Common = 1,
				Rare = 2,
				Epic = 3,
				Legendary = 4,
				Mythic = 5,
				Event = 6
			}
			table.sort(t258, function(p660, p661)
				local v4354 = t259[t11.BeeTypes[p660].Rarity]
				local v4355 = t259[t11.BeeTypes[p661].Rarity]
				if v4354 == v4355 then
					return p660 < p661
				end
				return v4354 < v4355
			end)
			local v4356 = #t258
			local t260 = {
				"Name",
				"Priority"
			}
			local function v4358(p662)
				for i_, v in ipairs(t254) do
					local layoutOrder = p662 == "Name" and i_ or v4346[v[1] ] and v4346[v[1] ][1] or v4356 + i_
					for i_2, v2 in ipairs(v) do
						if i_2 ~= 1 then
							v2.LayoutOrder = layoutOrder
						end
					end
				end
			end
			v3820("Sort By", t257, t260, nil, v4358, t256, 1, {
				Width = 150
			}).Button.Text = "   Sort By: Name"
			v3820("Load Preset", t257, {
				"Blue",
				"Red",
				"White"
			}, nil, function(p663)
				local v4364 = u34[string.lower(p663) .. "bees"]
				for _, v in ipairs(t255) do
					t5.SetSlider(v[2], v4364[v[1] ] or v4356, nil, true)
					t5.SetSlider(v[3], 1, nil, true)
				end
			end, nil, nil, {
				Width = 150,
				Clear = true
			})
			local v4367 = v3814("Priority 1 is more important\nDigital Bee is always prioritized", t257)
			v4367.TextXAlignment = Enum.TextXAlignment.Center
			v4367.Size = UDim2.new(1, - 15, 0, 34)
			for i_, v in ipairs(t258) do
				local t261 = {}
				table.insert(t261, v)
				table.insert(t254, t261)
				local t262 = {}
				table.insert(t262, v)
				table.insert(t255, t262)
				local clone = t7.ha:Clone()
				if i_ == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p657
				table.insert(t261, clone)
				local v4373 = t11.BeeTypes[v]
				local v4374 = v3814("          " .. v .. " Bee", t257)
				table.insert(t261, v4374)
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundColor3 = v4373.RarityColor3
				ImageLabel2.BorderSizePixel = 0
				ImageLabel2.LayoutOrder = 0
				ImageLabel2.Image = v4373.FaceOutline
				if not v4373.PrecoloredFace then
					ImageLabel2.ImageColor3 = v4373.ColorType == "Red" and Color3.fromRGB(234, 75, 71) or v4373.ColorType == "Blue" and Color3.fromRGB(91, 159, 237) or Color3.fromRGB(27, 42, 53)
				end
				ImageLabel2.Size = UDim2.fromOffset(20, 20)
				ImageLabel2.Position = UDim2.fromOffset(8, - 2)
				ImageLabel2.Parent = v4374
				local UICorner2 = instanceNew("UICorner")
				UICorner2.CornerRadius = UDim.new(0, 4)
				UICorner2.Parent = ImageLabel2
				local v4377 = v4346[v]
				if not v4377 or type_(v4377) ~= "table" then
					v4346[v] = {
						v4356,
						1
					}
					v4377 = v4346[v]
				end
				local Priority = v3821("Priority", t257, function(p664)
					if t256[1] == "Priority" then
						for i_2, v2 in ipairs(t261) do
							if i_2 ~= 1 then
								v2.LayoutOrder = p664
							end
						end
					end
				end, 1, v4356, v4377, 1, {
					Left = true
				})
				Priority.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.SetSlider(Priority, v4377[1], nil, true)
				table.insert(t261, Priority.Instance)
				table.insert(t262, Priority)
				local minimumRound = v3821("Minimum Round", t257, nil, 1, 24, v4377, 2, {
					Left = true
				})
				minimumRound.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.SetSlider(minimumRound, v4377[2], nil, true)
				table.insert(t261, minimumRound.Instance)
				table.insert(t262, minimumRound)
			end
		end
		local t263 = {
			"Honey",
			"Red Pollen",
			"White Pollen",
			"Blue Pollen",
			"Goo",
			"Kill Cogmowers",
			"Kill Mechsquitos",
			"Kill Mega Mechsquitos",
			"Field Cogmowers",
			"Field Mechsquitos",
			"Field Mega Mechsquitos",
			"Field Cogturrets"
		}
		local function v4383(p665, p666, p667)
			for i_, v in ipairs(t223) do
				local t264 = {}
				table.insert(p665, t264)
				table.insert(t264, v)
				local clone = t7.ha:Clone()
				if i_ == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p666.Box
				table.insert(t264, clone)
				local v4388 = p667[v]
				local v4389 = string.find(v, "Drive", 1, true)
				if not v4388 or type_(v4388) ~= "table" then
					if v == "Stinger" then
						p667[v] = {
							false,
							false,
							false,
							false
						}
					elseif v4389 then
						p667[v] = {
							false,
							false,
							true,
							true,
							false,
							false,
							1
						}
					else
						p667[v] = {
							false,
							false,
							t224[v],
							false,
							false,
							false,
							false
						}
					end
					v4388 = p667[v]
				end
				local v4390 = v3818("       " .. v, p666, nil, v4388, 1, nil, true)
				v4390.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4390, v4388[1])
				table.insert(t264, v4390.Instance)
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = ReplicatedStorage.EggTypes[string.gsub(v, " ", "") .. "Icon"].Texture
				ImageLabel2.Position = UDim2.fromOffset(25, 0)
				ImageLabel2.Size = UDim2.fromOffset(20, 20)
				ImageLabel2.Parent = v4390.Instance
				local questRequired = v3820("Quest Required", p666, t263, nil, nil, v4388, 2, {
					Multiple = true
				})
				t5.SetDropdown(questRequired, v4388[2])
				table.insert(t264, questRequired.Instance)
				if v4389 then
					local requireDigitalBee = v3818("Require Digital Bee", p666, nil, v4388, 3, nil, true)
					t5.ToggleSwitch(requireDigitalBee, v4388[3])
					table.insert(t264, requireDigitalBee.Instance)
					local v4394 = v3818("Always Use If Max (with Digital)", p666, nil, v4388, 4, nil, true)
					t5.ToggleSwitch(v4394, v4388[4])
					table.insert(t264, v4394.Instance)
					local v4395 = v3818("Reset To Use Multiple (with Digital)", p666, nil, v4388, 5, nil, true)
					t5.ToggleSwitch(v4395, v4388[5])
					table.insert(t264, v4395.Instance)
					local v4396 = v3818("Only Use If Remaining Is Above Limit", p666, nil, v4388, 6, nil, true)
					t5.ToggleSwitch(v4396, v4388[6])
					table.insert(t264, v4396.Instance)
					local minimumAmountToAlwaysHave = v3821("Minimum Amount To Always Have", p666, nil, 1, 4, v4388, 7, {
						Left = true
					})
					t5.SetSlider(minimumAmountToAlwaysHave, v4388[7], nil, true)
					table.insert(t264, minimumAmountToAlwaysHave.Instance)
				elseif v == "Stinger" then
					local autoStinger = v3818("Auto Stinger", p666, nil, v4388, 3, nil, true)
					t5.ToggleSwitch(autoStinger, v4388[3])
					table.insert(t264, autoStinger.Instance)
					local autoStarSaw = v3818("Auto Star Saw", p666, nil, v4388, 4, nil, true)
					t5.ToggleSwitch(autoStarSaw, v4388[4])
					table.insert(t264, autoStarSaw.Instance)
				else
					local v4400 = v3821("Interval (" ..((v == "Gumdrops" or v == "Stinger" or v == "Snowflake") and "secs)" or "mins)"), p666, nil, v == "Snowflake" and 3 or v == "Gumdrops" and 2 or 1, 60, v4388, 3, {
						Left = true
					})
					t5.SetSlider(v4400, v4388[3], nil, true)
					table.insert(t264, v4400.Instance)
					local useAfterInterval = v3818("Use After Interval", p666, nil, v4388, 4, nil, true)
					t5.ToggleSwitch(useAfterInterval, v4388[4])
					table.insert(t264, useAfterInterval.Instance)
					for i_2, v2 in ipairs({
							"Pop Star",
							"Scorching Star",
							"Gummy Star"
						}) do
						local v4404 = v3818("Use When " .. v2, p666, nil, v4388, i_2 + 4, nil, true)
						t5.ToggleSwitch(v4404, v4388[i_2 + 4])
						table.insert(t264, v4404.Instance)
					end
				end
			end
		end
		local function v4405(p668, p669, p670, p671, p672, p673, p674)
			local v4406 = string.gsub(string.gsub(p671, "Rounds ", ""), "Round ", "")
			local v4407 = p670[v4406]
			if not v4407 or type_(v4407) ~= "table" then
				v4407 = {}
				p670[v4406] = v4407
			end
			local t265 = {}
			local u4409 = v3816(p671, p668)
			v3817("Delete Group", u4409, function()
				p670[v4406] = nil
				if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				u4409.Instance:Destroy()
				u4409 = nil
				t5.ToggleDropdown(p673, {}, false)
				for _, v in ipairs(p672) do
					p674[v] = true
					t5.AddDropdownItem(p673, {}, "Round " .. v)
				end
				for k, item in p673.Items do
					item[1].LayoutOrder = tonumber(string.match(k, "%d+"))
				end
			end)
			p669[u4409] = t265
			u4409.OnFirstOpen = {
				v4383,
				t265,
				u4409,
				v4407
			}
		end
		t222.RBCMaterials = function(p675, p676, p677)
			local v4414 = p676[p677]
			if not v4414 or type_(v4414) ~= "table" then
				v4414 = {}
				p676[p677] = v4414
			end
			local t266 = {}
			local t267 = {
				Box = p675
			}
			p675.UIListLayout.Padding = UDim.new(0, 8)
			v4118(t266, p675)
			local t268 = {}
			for i_ = 1, 25 do
				t268[i_] = true
			end
			local createGroup
			createGroup = v3820("Create Group", t267, nil, nil, function(p678)
				local v4420
				local v4421
				local t269 = {}
				for k in p678 do
					t5.RemoveDropdownItem(createGroup, k)
					local v4424 = tonumber(string.match(k, "%d+"))
					table.insert(t269, v4424)
					if not v4420 or v4424 < v4420 then
						v4420 = v4424
					end
					if not v4421 or v4421 < v4424 then
						v4421 = v4424
					end
				end
				if not v4420 then
					return
				end
				if v4420 == v4421 then
					v4405(p675, t266, v4414, "Round " .. v4420, {v4420}, createGroup, t268)
					return
				end
				local v4425 = true
				for i_ = v4420, v4421 do
					if not p678["Round " .. i_] then
						v4425 = false
						break
					end
				end
				local v4427
				if v4425 then
					v4427 = "Rounds " .. v4420 .. " - " .. v4421
				else
					v4427 = "Rounds "
					table.sort(t269)
					local v4428 = true
					for _, v in ipairs(t269) do
						if v4428 then
							v4428 = false
						else
							v4427 ..= ", "
						end
						v4427 ..= v
					end
				end
				v4405(p675, t266, v4414, v4427, t269, createGroup, t268)
			end, nil, nil, {
				Left = true,
				Width = 150,
				Multiple = true,
				Close = true
			})
			for k, v in v4414 do
				if type_(v) == "table" then
					if string.find(k, "Round ", 1, true) then
						local v4433 = tonumber(string.match(k, "%d+"))
						if v4433 and v4433 >= 1 and v4433 <= 25 then
							t268[v4433] = nil
							v4405(p675, t266, v4414, "Round " .. k, {v4433}, createGroup, t268)
						end
					elseif string.find(k, "-", 1, true) then
						local v4434 = tonumber(string.match(k, "%d+"))
						local v4435 = tonumber(string.match(k, "%d+", string.find(k, "-", 1, true) + 1))
						if v4434 and v4435 and v4434 >= 1 and v4435 <= 25 and v4434 < v4435 then
							local t270 = {}
							for i_ = v4434, v4435 do
								t268[i_] = nil
								table.insert(t270, i_)
							end
							v4405(p675, t266, v4414, "Rounds " .. k, t270, createGroup, t268)
						end
					else
						local t271 = {}
						for match in string.gmatch(k, "%d+") do
							local v4440 = tonumber(match)
							if v4440 and v4440 >= 1 and v4440 <= 25 then
								t268[v4440] = nil
								table.insert(t271, v4440)
							end
						end
						v4405(p675, t266, v4414, "Rounds " .. k, t271, createGroup, t268)
					end
				end
			end
			for k in t268 do
				t5.AddDropdownItem(createGroup, t267, "Round " .. k)
			end
		end
	end
	do
		local t272 = {
			"Common",
			"Rare",
			"Epic",
			"Legendary"
		}
		local t273 = {}
		for i_ = 1, 25 do
			table.insert(t273, "Round " .. i_)
		end
		local function v4445(p679, p680, p681, p682)
			p680.Instance.AutomaticSize = Enum.AutomaticSize.Y
			p680.Instance.Size = UDim2.fromScale(1, 0)
			p680.Box.UIPadding.PaddingBottom = UDim.new(0, 8)
			p680.Box.AutomaticSize = Enum.AutomaticSize.Y
			p680.Box.Size = UDim2.fromScale(1, 0)
			for i_, v in ipairs(p682) do
				local t274 = {}
				table.insert(p679, t274)
				table.insert(t274, v.Name .. v.Description)
				local clone = t7.ha:Clone()
				if i_ == 1 then
					clone.Visible = false
				end
				clone.Size = UDim2.new(1, 0, 0, 12)
				clone.Parent = p680.Box
				table.insert(t274, clone)
				local v4450 = p681[v.Name]
				if not v4450 or type_(v4450) ~= "table" then
					p681[v.Name] = {
						false,
						false,
						v.MaxStacks,
						false
					}
					v4450 = p681[v.Name]
				end
				local v4451 = v3818(v.Name, p680, nil, v4450, 1, nil, true)
				t5.ToggleSwitch(v4451, v4450[1])
				table.insert(t274, v4451.Instance)
				local lockUpgrade = v3818("Lock Upgrade", p680, nil, v4450, 2, nil, true)
				t5.ToggleSwitch(lockUpgrade, v4450[2])
				table.insert(t274, lockUpgrade.Instance)
				if v.MaxStacks > 1 then
					local maximumLevel = v3821("Maximum Level", p680, nil, 1, v.MaxStacks, v4450, 3, {
						Left = true
					})
					t5.SetSlider(maximumLevel, v4450[3], nil, true)
					table.insert(t274, maximumLevel.Instance)
				end
				local roundsToBuyAt = v3820("Rounds To Buy At", p680, t273, nil, nil, v4450, 4, {
					Multiple = true,
					Blacklist = true
				})
				t5.SetDropdown(roundsToBuyAt, v4450[4])
				table.insert(t274, roundsToBuyAt.Instance)
				local t275 = {}
				for i_2, buffMod in ipairs(v.BuffMods) do
					if buffMod.Params and buffMod.Params.Zone then
						t275[i_2] = buffMod.Params.Zone
					end
				end
				if next(t275) then
					local Frame3 = instanceNew("Frame")
					Frame3.AutomaticSize = Enum.AutomaticSize.Y
					Frame3.BackgroundTransparency = 1
					Frame3.BorderSizePixel = 0
					Frame3.Size = UDim2.fromScale(1, 0)
					Frame3.Parent = p680.Box
					table.insert(t274, Frame3)
					local UIListLayout = instanceNew("UIListLayout")
					UIListLayout.FillDirection = Enum.FillDirection.Horizontal
					UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					UIListLayout.Wraps = true
					UIListLayout.Parent = Frame3
					local v4460 = u60(t11.Buffs.GetModDescArray, v.Name, 1)
					for i_2, v2 in ipairs(v4460) do
						local v4463 = v2[1]
						local v4464 = t275[i_2]
						if v4464 then
							v4463 = string.gsub(v4463, v4464 .. " Pollen", "")
						end
						local clone2 = t7.label:Clone()
						clone2.AutomaticSize = Enum.AutomaticSize.X
						clone2.RichText = true
						clone2.Text =(i_2 == 1 and "Buffs: " or ", ") .. "<font color=" ..(v2[2] and "\"#ff6040\"" or "\"#5aff5a\"") .. "> " .. v4463 .. "</font>"
						clone2.TextWrapped = true
						clone2.Size = UDim2.fromOffset(0, 17)
						clone2.Parent = Frame3
						if v4464 then
							local Frame4 = instanceNew("Frame")
							Frame4.BackgroundTransparency = 1
							Frame4.BorderSizePixel = 0
							Frame4.Size = UDim2.fromOffset(12, 17)
							Frame4.Parent = Frame3
							local ImageLabel2 = instanceNew("ImageLabel")
							ImageLabel2.BackgroundTransparency = 1
							ImageLabel2.BorderSizePixel = 0
							ImageLabel2.Image = t211[v4464]
							ImageLabel2.Size = UDim2.fromOffset(17, 17)
							ImageLabel2.Position = UDim2.fromOffset(0, 0)
							ImageLabel2.Parent = Frame4
						end
					end
				else
					local t276 = {}
					local v4469 = u60(t11.Buffs.GetModDescArray, v.Name, 1)
					for _, v2 in ipairs(v4469) do
						table.insert(t276, "<font color=" ..(v2[2] and "\"#ff6040\"" or "\"#5aff5a\"") .. "> " .. v2[1] .. "</font>")
					end
					local clone2 = t7.label:Clone()
					clone2.AutomaticSize = Enum.AutomaticSize.XY
					clone2.RichText = true
					clone2.Text = "Buffs: " .. table.concat(t276, ", ")
					clone2.TextWrapped = true
					clone2.Parent = p680.Box
					table.insert(t274, clone2)
				end
			end
		end
		t222.RBCUpgrades = function(p683, p684, p685)
			local v4473 = p684[p685]
			if not v4473 or type_(v4473) ~= "table" then
				v4473 = {}
				p684[p685] = v4473
			end
			local t277 = {}
			p683.UIListLayout.Padding = UDim.new(0, 8)
			v4118(t277, p683)
			for i_, rbcUpgradeType in ipairs(t11.RBCUpgradeTypes) do
				local t278 = {}
				local v4478 = v3816(t272[i_] .. " Upgrades", p683)
				t277[v4478] = t278
				v4478.OnFirstOpen = {
					v4445,
					t278,
					v4478,
					v4473,
					rbcUpgradeType
				}
				v4478.IgnoreTween = true
			end
		end
	end
	do
		local t279 = {
			"Bear Morph",
			"Baby Love",
			"Inspire",
			"Focus",
			"Red Boost",
			"Blue Boost",
			"Duped Tokens In Field",
			"Amount Of Marks In Field"
		}
		local t280 = {
			["Bear Morph"] = "morph",
			["Baby Love"] = "love",
			Inspire = "inspire",
			Focus = "focus",
			["Red Boost"] = "red",
			["Blue Boost"] = "blue",
			["Duped Tokens In Field"] = "duped",
			["Amount Of Marks In Field"] = "marks"
		}
		t222.SmileyBoosts = function(p686, p687, p688)
			local v4481 = p687[p688]
			if not v4481 or type_(v4481) ~= "table" then
				v4481 = {}
				p687[p688] = v4481
			end
			local t281 = {}
			local t282 = {
				Box = p686
			}
			v4105(t281, p686)
			for i_, v in ipairs(t279) do
				local t283 = {}
				table.insert(t283, v)
				table.insert(t281, t283)
				if v == "Baby Love" then
					table.insert(t283, false)
				else
					local clone = t7.ha:Clone()
					if i_ == 1 then
						clone.Visible = false
					end
					clone.Size = UDim2.new(1, 0, 0, 12)
					clone.Parent = p686
					table.insert(t283, clone)
				end
				local v4488 = t280[v]
				local v4489 = v4481[v4488]
				if not v4489 or type_(v4489) ~= "table" then
					v4481[v4488] = {
						false,
						0
					}
					v4489 = v4481[v4488]
				end
				local v4490 = v3818(v, t282, nil, v4489, 1, nil, true)
				v4490.Instance.Size = UDim2.new(1, - 15, 0, 20)
				t5.ToggleSwitch(v4490, v4489[1])
				table.insert(t283, v4490.Instance)
				if v ~= "Bear Morph" and v ~= "Baby Love" then
					local Minimum = v3821("Minimum", t282, nil, 0, 10, v4489, 2, {
						Left = true
					})
					Minimum.Instance.Size = UDim2.new(1, - 15, 0, 20)
					t5.SetSlider(Minimum, v4489[2], nil, true)
					table.insert(t283, Minimum.Instance)
				end
			end
		end
	end
	t222.Stickers = function(p689, p690, p691)
		local v4492 = p690[p691]
		if not v4492 or type_(v4492) ~= "table" then
			v4492 = {}
			p690[p691] = v4492
		end
		local t284 = {
			Box = p689
		}
		local isStacker = (p691 == "stickers1")
		local isUnstacked = (p691 == "smartStackerList")
		local t285 = { isUnstacked and "Unstacked" or (isStacker and "Donatable" or "All") }
		local t286 = {}
		local _cachedOwnedMap = nil
		local _cachedStackedMap = nil
		local _cachedUnstackedOwnedMap = nil
		local function _buildIdToName()
			local idToName = {}
			if t11 and type(t11.StickerTypes) == "table" then
				for k, def in t11.StickerTypes do
					if type(def) == "table" then
						local nm = type(def.Name) == "string" and def.Name or (type(k) == "string" and k or nil)
						if def.ID ~= nil and nm then
							idToName[def.ID] = nm
						end
					end
				end
			end
			return idToName
		end
		local function _addStickerEntry(target, idToName, entry)
			local function addNameOrId(nm, id)
				if type(nm) == "string" and nm ~= "" then
					target[nm] = true
				end
				if id ~= nil and idToName[id] then
					target[idToName[id]] = true
				end
			end
			if type(entry) == "string" then
				addNameOrId(entry, nil)
				return
			elseif type(entry) == "number" then
				addNameOrId(nil, entry)
				return
			elseif type(entry) ~= "table" then
				return
			end
			if type(entry.GetTypeName) == "function" then
				local okN, nm = pcall(u60, entry.GetTypeName, entry)
				if okN and type(nm) == "string" and nm ~= "" then
					target[nm] = true
				end
			end
			if type(entry.GetTypeDef) == "function" then
				local okD, def = pcall(u60, entry.GetTypeDef, entry)
				if okD and type(def) == "table" then
					addNameOrId(def.Name, def.ID)
				end
			end
			addNameOrId(entry.Name, entry.ID or entry.TypeID)
			if type(entry.Type) == "string" then
				target[entry.Type] = true
			elseif type(entry.Type) == "number" then
				addNameOrId(nil, entry.Type)
			end
		end
		local function _readDonatableStickers()
			local donatable = {}
			pcall(function()
				local idToName = _buildIdToName()
				local st = u60(ClientStatCache.Get)
				if not st then return end
				local stackMap = nil
				if t11 and t11.StickerStack and type(t11.StickerStack.GetStickerStackMap) == "function" then
					local okM, sm = pcall(u60, t11.StickerStack.GetStickerStackMap, st)
					if okM and type(sm) == "table" then
						stackMap = sm
					end
				end
				local gotApi = false
				if t11 and t11.StickerStack and type(t11.StickerStack.GetDonatableStickerFiles) == "function" then
					local okF, files = pcall(u60, t11.StickerStack.GetDonatableStickerFiles, st)
					if okF and type(files) == "table" then
						gotApi = true
						for _, entry in ipairs(files) do
							_addStickerEntry(donatable, idToName, entry)
						end
					end
				end
				if not gotApi then
					local stickers = st.Stickers
					if type(stickers) == "table" then
						for _, bucket in ipairs({"Book", "Inbox"}) do
							local list = stickers[bucket]
							if type(list) == "table" then
								for _, entry in list do
									_addStickerEntry(donatable, idToName, entry)
								end
							end
						end
					end
				end
				if stackMap then
					for nm in pairs(donatable) do
						if stackMap[nm] then
							donatable[nm] = nil
						end
					end
				end
			end)
			return donatable
		end
		local function _readOwnedStickers()
			if isStacker then
				return _readDonatableStickers()
			end
			local owned = {}
			pcall(function()
				local idToName = _buildIdToName()
				local st = u60(ClientStatCache.Get)
				if not st then return end
				local stickers = st.Stickers
				if type(stickers) == "table" then
					for _, bucket in ipairs({"Book", "Inbox"}) do
						local list = stickers[bucket]
						if type(list) == "table" then
							for _, entry in list do
								_addStickerEntry(owned, idToName, entry)
							end
						end
					end
					-- Fallback for flat/alternate schemas if Book & Inbox are absent
					if not next(owned) then
						for k, val in stickers do
							if k ~= "Stack" and k ~= "Book" and k ~= "Inbox" then
								if type(val) == "string" or type(val) == "table" or type(val) == "number" then
									_addStickerEntry(owned, idToName, val)
								elseif type(k) == "string" and (val == true or (type(val) == "number" and val > 0)) then
									owned[k] = true
								end
							end
						end
					end
				end
				-- Also include flat StickerInbox if present in older/alt state
				if type(st.StickerInbox) == "table" then
					for _, entry in st.StickerInbox do
						_addStickerEntry(owned, idToName, entry)
					end
				end
			end)
			return owned
		end
		local function _readStackAndUnstackedOwned()
			local stacked = {}
			local ownedDon = {}
			pcall(function()
				local idToName = _buildIdToName()
				local st = u60(ClientStatCache.Get)
				if not st then return end
				if t11 and t11.StickerStack and type(t11.StickerStack.GetStickerStackMap) == "function" then
					local okM, sm = pcall(u60, t11.StickerStack.GetStickerStackMap, st)
					if okM and type(sm) == "table" then
						for nm, val in pairs(sm) do
							if val then stacked[nm] = true end
						end
					end
				end
				if t11 and t11.StickerStack and type(t11.StickerStack.GetDonatableStickerFiles) == "function" then
					local okF, files = pcall(u60, t11.StickerStack.GetDonatableStickerFiles, st)
					if okF and type(files) == "table" then
						for _, entry in ipairs(files) do
							_addStickerEntry(ownedDon, idToName, entry)
						end
					end
				end
				for nm in pairs(stacked) do
					ownedDon[nm] = nil
				end
			end)
			return stacked, ownedDon
		end
		if isStacker then
			_cachedOwnedMap = _readDonatableStickers()
		elseif isUnstacked then
			_cachedStackedMap, _cachedUnstackedOwnedMap = _readStackAndUnstackedOwned()
			_cachedOwnedMap = _cachedUnstackedOwnedMap
		end
		local emptyHint = nil
		local function _isStickerRowVisible(v, mode)
			if not v[4] then return false end
			local nm = v[1]
			if mode == "All" then
				return true
			elseif mode == "Unstacked" then
				return not (_cachedStackedMap and _cachedStackedMap[nm] == true)
			elseif mode == "Unstacked (Owned)" then
				return (not (_cachedStackedMap and _cachedStackedMap[nm] == true)) and (_cachedUnstackedOwnedMap and _cachedUnstackedOwnedMap[nm] == true) or false
			elseif mode == "Unstacked (Missing)" then
				return (not (_cachedStackedMap and _cachedStackedMap[nm] == true)) and not (_cachedUnstackedOwnedMap and _cachedUnstackedOwnedMap[nm] == true)
			elseif mode == "Donatable" or mode == "Owned" then
				return (_cachedOwnedMap and _cachedOwnedMap[nm] == true) or false
			elseif mode == "Enabled" then
				return v[3] and true or false
			elseif mode == "Disabled" then
				return not v[3]
			end
			return true
		end
		local function _refreshStickerVisibility(mode)
			local visCount = 0
			for _, v in ipairs(t286) do
				local vis = _isStickerRowVisible(v, mode)
				v[2].Visible = vis
				if vis then visCount += 1 end
			end
			if emptyHint then
				if visCount == 0 and (mode == "Donatable" or mode == "Unstacked" or mode == "Unstacked (Owned)" or mode == "Unstacked (Missing)") then
					emptyHint.Text = (mode == "Donatable") and "No donatable stickers" or "No matching unstacked stickers"
					emptyHint.Visible = true
				else
					emptyHint.Visible = false
				end
			end
		end
		local _stkTb = p689 and p689:FindFirstChild("TextBox")
		local _stkConn
		if _stkTb then
			_stkConn = _stkTb.Changed:Connect(function()
				if not p689.Parent or not _stkTb.Parent then
					if _stkConn then _stkConn:Disconnect() _stkConn = nil end
					return
				end
				local mode = t285[1]
				if (mode == "Owned" or mode == "Donatable") and not _cachedOwnedMap then
					_cachedOwnedMap = _readOwnedStickers()
				elseif isUnstacked and not _cachedStackedMap then
					_cachedStackedMap, _cachedUnstackedOwnedMap = _readStackAndUnstackedOwned()
					_cachedOwnedMap = _cachedUnstackedOwnedMap
				end
				local q = string.lower(_stkTb.Text or "")
				local visCount = 0
				for _, v in ipairs(t286) do
					if not p689.Parent then
						return
					end
					local match = (q == "") or (string.find(string.lower(v[1]), q, 1, true) ~= nil)
					v[4] = match
					local vis = _isStickerRowVisible(v, mode)
					v[2].Visible = vis
					if vis then visCount += 1 end
				end
				if emptyHint then
					if visCount == 0 and (mode == "Donatable" or mode == "Unstacked" or mode == "Unstacked (Owned)" or mode == "Unstacked (Missing)") then
						emptyHint.Text = (mode == "Donatable") and "No donatable stickers" or "No matching unstacked stickers"
						emptyHint.Visible = true
					else
						emptyHint.Visible = false
					end
				end
			end)
		end
		if p689 then
			p689.Destroying:Once(function()
				if _stkConn then pcall(_stkConn.Disconnect, _stkConn); _stkConn = nil end
			end)
		end
		local t287 = isUnstacked and {
			"Unstacked",
			"Unstacked (Owned)",
			"Unstacked (Missing)",
			"All",
			"Enabled",
			"Disabled"
		} or (isStacker and {
			"Donatable",
			"All",
			"Enabled",
			"Disabled"
		} or {
			"All",
			"Owned",
			"Enabled",
			"Disabled"
		})
		local function v4501(p692)
			if isUnstacked and (p692 == "Unstacked" or p692 == "Unstacked (Owned)" or p692 == "Unstacked (Missing)") then
				_cachedStackedMap, _cachedUnstackedOwnedMap = _readStackAndUnstackedOwned()
				_cachedOwnedMap = _cachedUnstackedOwnedMap
			elseif p692 == "Owned" or p692 == "Donatable" then
				_cachedOwnedMap = _readOwnedStickers()
			end
			_refreshStickerVisibility(p692)
		end
		v3820("Filter", t284, t287, nil, v4501, t285, 1, {
			Width = isUnstacked and 185 or 150
		}).Button.Text = isUnstacked and "   Filter: Unstacked" or (isStacker and "   Filter: Donatable" or "   Filter: All")
		if isUnstacked or isStacker then
			local _actRow = instanceNew("Frame")
			_actRow.BackgroundTransparency = 1
			_actRow.Size = UDim2.new(1, 0, 0, 24)
			_actRow.Parent = p689
			local _selAllBtn = instanceNew("TextButton")
			_selAllBtn.Size = UDim2.fromOffset(118, 22)
			_selAllBtn.Position = UDim2.fromOffset(0, 0)
			_selAllBtn.BackgroundColor3 = Color3.fromRGB(36, 68, 48)
			_selAllBtn.BorderSizePixel = 0
			_selAllBtn.Font = Enum.Font.Highway
			_selAllBtn.TextSize = 13
			_selAllBtn.TextColor3 = Color3.fromRGB(220, 248, 226)
			_selAllBtn.Text = "Select Visible"
			_selAllBtn.Parent = _actRow
			local _sac = instanceNew("UICorner"); _sac.CornerRadius = UDim.new(0, 4); _sac.Parent = _selAllBtn
			local _clrBtn = instanceNew("TextButton")
			_clrBtn.Size = UDim2.fromOffset(118, 22)
			_clrBtn.Position = UDim2.fromOffset(124, 0)
			_clrBtn.BackgroundColor3 = Color3.fromRGB(68, 36, 40)
			_clrBtn.BorderSizePixel = 0
			_clrBtn.Font = Enum.Font.Highway
			_clrBtn.TextSize = 13
			_clrBtn.TextColor3 = Color3.fromRGB(248, 220, 224)
			_clrBtn.Text = "Clear Visible"
			_clrBtn.Parent = _actRow
			local _crc = instanceNew("UICorner"); _crc.CornerRadius = UDim.new(0, 4); _crc.Parent = _clrBtn
			local _cSel = _selAllBtn.MouseButton1Click:Connect(function()
				for _, v in ipairs(t286) do
					if v[2] and v[2].Visible then
						v[3] = true
						v4492[v[1]] = true
						local ov = v[2]:FindFirstChild("_StkCheck")
						if ov then ov.Visible = true end
					end
				end
				if t3.stacker then pcall(t3.stacker) end
				if _G._AtlasRefreshSmartStackSummary then pcall(_G._AtlasRefreshSmartStackSummary) end
				if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			end)
			local _cClr = _clrBtn.MouseButton1Click:Connect(function()
				for _, v in ipairs(t286) do
					if v[2] and v[2].Visible then
						v[3] = nil
						v4492[v[1]] = nil
						local ov = v[2]:FindFirstChild("_StkCheck")
						if ov then ov.Visible = false end
					end
				end
				if t3.stacker then pcall(t3.stacker) end
				if _G._AtlasRefreshSmartStackSummary then pcall(_G._AtlasRefreshSmartStackSummary) end
				if _G.AtlasSavePreset then pcall(_G.AtlasSavePreset) else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
			end)
			_actRow.Destroying:Once(function()
				pcall(_cSel.Disconnect, _cSel)
				pcall(_cClr.Disconnect, _cClr)
			end)
		end
		local clone = t7.ha:Clone()
		clone.Size = UDim2.new(1, 0, 0, 4)
		clone.Parent = p689
		if isStacker or isUnstacked then
			emptyHint = instanceNew("TextLabel")
			emptyHint.BackgroundTransparency = 1
			emptyHint.Size = UDim2.new(1, 0, 0, 26)
			emptyHint.Font = Enum.Font.Highway
			emptyHint.TextSize = 15
			emptyHint.TextColor3 = Color3.fromRGB(180, 180, 190)
			emptyHint.Text = isUnstacked and "No matching unstacked stickers" or "No donatable stickers"
			emptyHint.Visible = false
			emptyHint.Parent = p689
		end
		local Frame3 = instanceNew("Frame")
		Frame3.AutomaticSize = Enum.AutomaticSize.XY
		Frame3.BackgroundTransparency = 1
		Frame3.BorderSizePixel = 0
		Frame3.Parent = p689
		local UIGridLayout = instanceNew("UIGridLayout")
		UIGridLayout.CellSize = UDim2.fromOffset(52, 52)
		UIGridLayout.CellPadding = UDim2.fromOffset(4, 4)
		UIGridLayout.FillDirectionMaxCells = 20
		UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIGridLayout.Parent = Frame3
		local TextLabel4 = instanceNew("Frame")
		TextLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel4.Position = UDim2.fromScale(0.5, 0.5)
		TextLabel4.Size = UDim2.fromScale(1, 1)
		TextLabel4.BorderSizePixel = 0
		TextLabel4.ClipsDescendants = true
		TextLabel4.ZIndex = 3
		local _ovCorner = instanceNew("UICorner")
		_ovCorner.CornerRadius = UDim.new(0, 6)
		_ovCorner.Parent = TextLabel4
		local function _mkOvBar(px, py, sx, rot, col, strCol)
			local bar = instanceNew("Frame")
			bar.AnchorPoint = Vector2.new(0.5, 0.5)
			bar.Position = UDim2.fromScale(px, py)
			bar.Size = UDim2.new(sx, 0, 0, 5)
			bar.Rotation = rot
			bar.BackgroundColor3 = col
			bar.BorderSizePixel = 0
			bar.ZIndex = 4
			local bc = instanceNew("UICorner")
			bc.CornerRadius = UDim.new(1, 0)
			bc.Parent = bar
			local bs = instanceNew("UIStroke")
			bs.Color = strCol
			bs.Thickness = 1
			bs.Transparency = 0.35
			bs.Parent = bar
			bar.Parent = TextLabel4
		end
		if p691 == "stickers2" then
			TextLabel4.BackgroundColor3 = Color3.fromRGB(160, 24, 24)
			TextLabel4.BackgroundTransparency = 0.72
			_mkOvBar(0.5, 0.5, 1.26, 45, Color3.fromRGB(255, 68, 68), Color3.fromRGB(30, 6, 6))
			_mkOvBar(0.5, 0.5, 1.26, -45, Color3.fromRGB(255, 68, 68), Color3.fromRGB(30, 6, 6))
		else
			TextLabel4.BackgroundColor3 = Color3.fromRGB(20, 145, 72)
			TextLabel4.BackgroundTransparency = 0.72
			_mkOvBar(0.28, 0.67, 0.42, 43, Color3.fromRGB(72, 250, 138), Color3.fromRGB(6, 30, 14))
			_mkOvBar(0.64, 0.50, 0.80, -51.3, Color3.fromRGB(72, 250, 138), Color3.fromRGB(6, 30, 14))
		end
		for k, stickerType in t11.StickerTypes do
			local sName = tostring(stickerType.Name or k)
			local isStarSign = (string.find(tostring(k), "Star Sign", 1, true) ~= nil) or (string.find(sName, "Star Sign", 1, true) ~= nil)
			local allowSticker = (not stickerType.Test and not stickerType.System and not stickerType.HiddenFromIndex)
				and ((isStacker or isUnstacked)
					and (stickerType.CosmeticType == "Sticker" or isStarSign)
					or (stickerType.CosmeticType == "Sticker" and not isStarSign))
			if isUnstacked and allowSticker then
				local skipSkins = (t12 and t12.toys and t12.toys.smartStackerSkipSkins ~= false)
				local skipSigns = (t12 and t12.toys and t12.toys.smartStackerSkipStarSigns == true)
				local isSkin = (string.find(sName, "Cub Skin", 1, true) ~= nil) or (string.find(sName, "Hive Skin", 1, true) ~= nil)
				if (skipSkins and isSkin) or (skipSigns and isStarSign) then
					allowSticker = false
				end
			end
			if allowSticker then
				local buffDesc = tostring(stickerType.StackBuffDesc or "")
				local ImageButton = instanceNew("ImageButton")
				ImageButton.BackgroundTransparency = 1
				ImageButton.LayoutOrder = tonumber(stickerType.SortID) or 0
				ImageButton.Parent = Frame3
				local v4513 = v4492[sName]
				local t288 = {
					sName,
					ImageButton,
					v4513 and true or nil,
					true
				}
				ImageButton.Visible = _isStickerRowVisible(t288, t285[1])
				table.insert(t286, t288)
				local clone2 = TextLabel4:Clone()
				clone2.Name = "_StkCheck"
				clone2.Visible = v4513 and true or false
				clone2.Parent = ImageButton
				if isUnstacked and _cachedUnstackedOwnedMap and _cachedUnstackedOwnedMap[sName] and not (_cachedStackedMap and _cachedStackedMap[sName]) then
					local ownedDot = instanceNew("Frame")
					ownedDot.Size = UDim2.fromOffset(8, 8)
					ownedDot.Position = UDim2.new(1, -10, 0, 2)
					ownedDot.BackgroundColor3 = Color3.fromRGB(80, 235, 130)
					ownedDot.BorderSizePixel = 0
					ownedDot.ZIndex = 5
					local odc = instanceNew("UICorner"); odc.CornerRadius = UDim.new(1, 0); odc.Parent = ownedDot
					ownedDot.Parent = ImageButton
				end
				local ImageLabel2 = instanceNew("ImageLabel")
				ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = stickerType.Image or ""
				ImageLabel2.Position = UDim2.fromScale(0.5, 0.5)
				ImageLabel2.Size = UDim2.fromScale(1, 1)
				ImageLabel2.Parent = ImageButton
				local X = TextService:GetTextSize(sName, 20, Enum.Font.Highway, Vector2.new(500, 200)).X
				local X2 = TextService:GetTextSize(buffDesc, 20, Enum.Font.Highway, Vector2.new(500, 200)).X
				local TextLabel5 = instanceNew("TextLabel")
				TextLabel5.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
				TextLabel5.BackgroundTransparency = 0.3
				TextLabel5.BorderSizePixel = 0
				TextLabel5.TextColor3 = Color3.new(1, 1, 1)
				TextLabel5.Font = Enum.Font.Highway
				TextLabel5.TextSize = 20
				TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
				TextLabel5.Text = (buffDesc ~= "") and (sName .. "\n" .. buffDesc) or sName
				TextLabel5.Size = UDim2.fromOffset(math.max(X, X2) + 10, (buffDesc ~= "") and 40 or 26)
				TextLabel5.ZIndex = 2
				local UICorner2 = instanceNew("UICorner")
				UICorner2.CornerRadius = UDim.new(0, 4)
				UICorner2.Parent = TextLabel5
				local _cEnterS = ImageButton.MouseEnter:Connect(function()
					local guiInset = v13("GuiService"):GetGuiInset()
					ImageLabel2:TweenSize(UDim2.fromScale(1.3, 1.3), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true)
					TextLabel5.Position = UDim2.fromOffset(ImageLabel2.AbsolutePosition.X + ImageLabel2.AbsoluteSize.X / 2 + guiInset.X - TextLabel5.Size.X.Offset / 2, ImageLabel2.AbsolutePosition.Y + guiInset.Y - 25)
					TextLabel5.Parent = ScreenGui
				end)
				local _cLeaveS = ImageButton.MouseLeave:Connect(function()
					ImageLabel2:TweenSize(UDim2.fromScale(1, 1), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true)
					TextLabel5.Parent = nil
				end)
				local _cClickS = ImageButton.MouseButton1Click:Connect(function()
					if v4492[sName] then
						clone2.Visible = false
						t288[3] = nil
						v4492[sName] = nil
					else
						clone2.Visible = true
						t288[3] = true
						v4492[sName] = true
					end
					_refreshStickerVisibility(t285[1])
					t3.stacker()
					if isUnstacked and _G._AtlasRefreshSmartStackSummary then pcall(_G._AtlasRefreshSmartStackSummary) end
					if _G.AtlasSavePreset then _G.AtlasSavePreset() else writefile("atlas1/" .. u62 .. ".json", HttpService:JSONEncode(t12)) end
				end)
				ImageButton.Destroying:Once(function()
					pcall(function() _cEnterS:Disconnect() end)
					pcall(function() _cLeaveS:Disconnect() end)
					pcall(function() _cClickS:Disconnect() end)
					pcall(function() TextLabel5:Destroy() end)
				end)
			end
		end
		_refreshStickerVisibility(t285[1])
		TextLabel4:Destroy()
	end
