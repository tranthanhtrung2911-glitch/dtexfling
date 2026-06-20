local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

----------------------------------------------------------------
-- 1. THIẾT KẾ GIAO DIỆN (GUI) THON GỌN, HIỆN ĐẠI & VIỀN ĐEN
----------------------------------------------------------------

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DtexWalkFling"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Nút mở/ẩn menu (Thiết kế bo góc + Viền đen)
local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0, 110, 0, 36)
toggleButton.Position = UDim2.new(0, 20, 0, 20)
toggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
toggleButton.TextColor3 = Color3.fromRGB(240, 240, 240)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Text = "Mở Menu"
toggleButton.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 6)
toggleCorner.Parent = toggleButton

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Thickness = 1.5
toggleStroke.Color = Color3.fromRGB(0, 0, 0)
toggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
toggleStroke.Parent = toggleButton

-- Khung chính (Main Frame) - Thon gọn vừa vặn PC/Mobile
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 260, 0, 200)
mainFrame.Position = UDim2.new(0.5, -130, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BackgroundTransparency = 1
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = mainFrame

-- Viền đen sắc nét bao quanh GUI theo yêu cầu tấm ảnh
local frameStroke = Instance.new("UIStroke")
frameStroke.Thickness = 2
frameStroke.Color = Color3.fromRGB(0, 0, 0)
frameStroke.Transparency = 1
frameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
frameStroke.Parent = mainFrame

-- Tiêu đề "dtex fling"
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 35)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "dtex fling"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 18
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextTransparency = 1
titleLabel.Parent = mainFrame

-- Nút Bật/Tắt Fling đổi màu mượt mà
local flingButton = Instance.new("TextButton")
flingButton.Name = "FlingButton"
flingButton.Size = UDim2.new(0, 210, 0, 44)
flingButton.Position = UDim2.new(0.5, -105, 0, 50)
flingButton.BackgroundColor3 = Color3.fromRGB(150, 25, 25) -- Đỏ sẫm ban đầu
flingButton.TextColor3 = Color3.fromRGB(255, 255, 255)
flingButton.TextSize = 20
flingButton.Font = Enum.Font.GothamBold
flingButton.Text = "TẮT"
flingButton.BackgroundTransparency = 1
flingButton.TextTransparency = 1
flingButton.Parent = mainFrame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = flingButton

local buttonStroke = Instance.new("UIStroke")
buttonStroke.Thickness = 1.5
buttonStroke.Color = Color3.fromRGB(0, 0, 0)
buttonStroke.Transparency = 1
buttonStroke.Parent = flingButton

-- Nhãn hiển thị Sức mạnh
local powerLabel = Instance.new("TextLabel")
powerLabel.Name = "PowerLabel"
powerLabel.Size = UDim2.new(1, 0, 0, 25)
powerLabel.Position = UDim2.new(0, 0, 0, 110)
powerLabel.BackgroundTransparency = 1
powerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
powerLabel.TextSize = 14
powerLabel.Font = Enum.Font.GothamBold
powerLabel.Text = "Fling Power: 41663"
powerLabel.TextTransparency = 1
powerLabel.Parent = mainFrame

-- Thanh trượt (Slider Bar)
local sliderBar = Instance.new("Frame")
sliderBar.Name = "SliderBar"
sliderBar.Size = UDim2.new(0, 210, 0, 10)
sliderBar.Position = UDim2.new(0.5, -105, 0, 150)
sliderBar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
sliderBar.BackgroundTransparency = 1
sliderBar.Parent = mainFrame

local sliderBarCorner = Instance.new("UICorner")
sliderBarCorner.CornerRadius = UDim.new(1, 0)
sliderBarCorner.Parent = sliderBar

local sliderBarStroke = Instance.new("UIStroke")
sliderBarStroke.Thickness = 1
sliderBarStroke.Color = Color3.fromRGB(0, 0, 0)
sliderBarStroke.Transparency = 1
sliderBarStroke.Parent = sliderBar

-- Cục kéo tròn màu xanh dương
local sliderButton = Instance.new("TextButton")
sliderButton.Name = "SliderButton"
sliderButton.Size = UDim2.new(0, 18, 0, 18)
sliderButton.Position = UDim2.new(0.4, -9, 0.5, -9)
sliderButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
sliderButton.Text = ""
sliderButton.BackgroundTransparency = 1
sliderButton.Parent = sliderBar

local sliderBtnCorner = Instance.new("UICorner")
sliderBtnCorner.CornerRadius = UDim.new(1, 0)
sliderBtnCorner.Parent = sliderButton

local sliderBtnStroke = Instance.new("UIStroke")
sliderBtnStroke.Thickness = 1
sliderBtnStroke.Color = Color3.fromRGB(0, 0, 0)
sliderBtnStroke.Transparency = 1
sliderBtnStroke.Parent = sliderButton

----------------------------------------------------------------
-- 2. TÍNH NĂNG MỞ / ẨN KHI ẤN NÚT (TOGGLE MENU)
----------------------------------------------------------------

local isMenuOpen = false
local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

local function toggleMenuAnimate()
	isMenuOpen = not isMenuOpen
	toggleButton.Text = isMenuOpen and "Ẩn Menu" or "Mở Menu"
	
	if isMenuOpen then
		mainFrame.Visible = true
		TweenService:Create(mainFrame, tweenInfo, {BackgroundTransparency = 0}):Play()
		TweenService:Create(frameStroke, tweenInfo, {Transparency = 0}):Play()
		TweenService:Create(titleLabel, tweenInfo, {TextTransparency = 0}):Play()
		TweenService:Create(flingButton, tweenInfo, {BackgroundTransparency = 0, TextTransparency = 0}):Play()
		TweenService:Create(buttonStroke, tweenInfo, {Transparency = 0}):Play()
		TweenService:Create(powerLabel, tweenInfo, {TextTransparency = 0}):Play()
		TweenService:Create(sliderBar, tweenInfo, {BackgroundTransparency = 0}):Play()
		TweenService:Create(sliderBarStroke, tweenInfo, {Transparency = 0}):Play()
		TweenService:Create(sliderButton, tweenInfo, {BackgroundTransparency = 0}):Play()
		TweenService:Create(sliderBtnStroke, tweenInfo, {Transparency = 0}):Play()
	else
		local fadeTween = TweenService:Create(mainFrame, tweenInfo, {BackgroundTransparency = 1})
		TweenService:Create(frameStroke, tweenInfo, {Transparency = 1}):Play()
		TweenService:Create(titleLabel, tweenInfo, {TextTransparency = 1}):Play()
		TweenService:Create(flingButton, tweenInfo, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
		TweenService:Create(buttonStroke, tweenInfo, {Transparency = 1}):Play()
		TweenService:Create(powerLabel, tweenInfo, {TextTransparency = 1}):Play()
		TweenService:Create(sliderBar, tweenInfo, {BackgroundTransparency = 1}):Play()
		TweenService:Create(sliderBarStroke, tweenInfo, {Transparency = 1}):Play()
		TweenService:Create(sliderButton, tweenInfo, {BackgroundTransparency = 1}):Play()
		TweenService:Create(sliderBtnStroke, tweenInfo, {Transparency = 1}):Play()
		
		fadeTween.Completed:Connect(function()
			if not isMenuOpen then mainFrame.Visible = false end
		end)
		fadeTween:Play()
	end
end

toggleButton.MouseButton1Click:Connect(toggleMenuAnimate)

----------------------------------------------------------------
-- 3. KÉO THẢ TỰ DO KHÔNG BỊ KHÓA (PC & MOBILE COMFORTABLE)
----------------------------------------------------------------

local draggingGui = false
local dragInput, dragStart, startPos

mainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingGui = true
		dragStart = input.Position
		startPos = mainFrame.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then draggingGui = false end
		end)
	end
end)

mainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and draggingGui then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

----------------------------------------------------------------
-- 4. ĐIỀU KHIỂN SLIDER POWER
----------------------------------------------------------------

local flingActive = false
local minPower = 5000
local maxPower = 200000
local currentPower = 41663

local draggingSlider = false

sliderButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local barAbsolutePosition = sliderBar.AbsolutePosition.X
		local barAbsoluteSize = sliderBar.AbsoluteSize.X
		local mouseX = input.Position.X
		
		local percentage = math.clamp((mouseX - barAbsolutePosition) / barAbsoluteSize, 0, 1)
		sliderButton.Position = UDim2.new(percentage, -9, 0.5, -9)
		
		currentPower = math.floor(minPower + (percentage * (maxPower - minPower)))
		powerLabel.Text = "Fling Power: " .. tostring(currentPower)
	end
end)

----------------------------------------------------------------
-- 5. LOGIC WALK FLING CHUẨN (HỖ TRỢ R6 & R15)
----------------------------------------------------------------

flingButton.MouseButton1Click:Connect(function()
	flingActive = not flingActive
	if flingActive then
		flingButton.Text = "BẬT"
		TweenService:Create(flingButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 150, 25)}):Play()
	else
		flingButton.Text = "TẮT"
		TweenService:Create(flingButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(150, 25, 25)}):Play()
	end
end)

RunService.Heartbeat:Connect(function()
	local character = localPlayer.Character
	if not character then return end
	
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoidRootPart or not humanoid then return end

	if flingActive then
		-- Tắt va chạm tạm thời để đi xuyên qua đối thủ và kích hoạt lực đẩy
		for _, part in ipairs(character:GetChildren()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
		
		-- Cơ chế Walk Fling: Chỉ truyền lực góc (AngularVelocity) cực đại để tác động vật lý lên người chạm phải.
		-- Không làm thay đổi vận tốc tuyến tính (LinearVelocity), giúp bạn di chuyển mượt mà không xoay vặn cơ thể hay giật camera.
		humanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, currentPower, 0)
		
		-- Ép trạng thái về Physics để đảm bảo lực tác động chuẩn lên R6 lẫn R15 khi va chạm
		humanoid:ChangeState(Enum.HumanoidStateType.Physics)
	end
end)
