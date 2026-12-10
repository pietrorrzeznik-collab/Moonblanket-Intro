local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local pgui = player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MoonblanketLoader"
ScreenGui.ResetOnSpawn = false
pcall(function()
    ScreenGui.Parent = CoreGui
end)
if not ScreenGui.Parent then
    ScreenGui.Parent = pgui
end

local Background = Instance.new("Frame")
Background.Name = "Background"
Background.Size = UDim2.new(1, 0, 1, 0)
Background.BackgroundColor3 = Color3.fromRGB(8, 8, 15)
Background.BackgroundTransparency = 1
Background.BorderSizePixel = 0
Background.Parent = ScreenGui

for i = 1, 80 do
    local star = Instance.new("Frame")
    star.Name = "MovingStar"
    star.Position = UDim2.new(math.random(), 0, math.random(), 0)
    
    local size = math.random(1, 3)
    star.Size = UDim2.new(0, size, 0, size)
    star.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
    star.BackgroundTransparency = math.random(0.4, 0.8)
    star.BorderSizePixel = 0
    star.Parent = Background
    
    task.spawn(function()
        local speed = 0.01 + (math.random() * 0.02)
        local dirX = (math.random() > 0.5 and 1 or -1) * speed
        local dirY = (math.random() > 0.5 and 1 or -1) * speed
        
        while star and star.Parent do
            local nextX = star.Position.X.Scale + dirX
            local nextY = star.Position.Y.Scale + dirY
            
            if nextX > 1 then nextX = 0 elseif nextX < 0 then nextX = 1 end
            if nextY > 1 then nextY = 0 elseif nextY < 0 then nextY = 1 end
            
            star.Position = UDim2.new(nextX, 0, nextY, 0)
            if math.random() > 0.8 then
                star.BackgroundTransparency = math.random(0.2, 0.9)
            end
            
            task.wait(0.05)
        end
    end)
end

local CenterFrame = Instance.new("Frame")
CenterFrame.Size = UDim2.new(0, 400, 0, 300)
CenterFrame.Position = UDim2.new(0.5, -200, 0.4, -150)
CenterFrame.BackgroundTransparency = 1
CenterFrame.Parent = Background

local Moon = Instance.new("Frame")
Moon.Name = "Moon"
Moon.Size = UDim2.new(0, 110, 0, 110)
Moon.Position = UDim2.new(0.5, -55, 0.3, -55)
Moon.BackgroundColor3 = Color3.fromRGB(190, 200, 255)
Moon.BackgroundTransparency = 1
Moon.BorderSizePixel = 0
Moon.Parent = CenterFrame

local MoonCorner = Instance.new("UICorner")
MoonCorner.CornerRadius = UDim.new(1, 0)
MoonCorner.Parent = Moon

local MoonShadow = Instance.new("Frame")
MoonShadow.Name = "Shadow"
MoonShadow.Size = UDim2.new(0, 110, 0, 110)
MoonShadow.Position = UDim2.new(0.5, -33, 0.3, -55)
MoonShadow.BackgroundColor3 = Color3.fromRGB(8, 8, 15)
MoonShadow.BackgroundTransparency = 1
MoonShadow.BorderSizePixel = 0
MoonShadow.Parent = CenterFrame

local ShadowCorner = Instance.new("UICorner")
ShadowCorner.CornerRadius = UDim.new(1, 0)
ShadowCorner.Parent = MoonShadow

local Title = Instance.new("TextLabel")
Title.Text = "Moonblanket Hub"
Title.Font = Enum.Font.FredokaOne
Title.TextSize = 34
Title.TextColor3 = Color3.fromRGB(235, 240, 255)
Title.TextTransparency = 1
Title.Position = UDim2.new(0.5, -200, 0.65, 0)
Title.Size = UDim2.new(0, 400, 0, 40)
Title.BackgroundTransparency = 1
Title.Parent = CenterFrame

local Status = Instance.new("TextLabel")
Status.Text = "Aligning stars..."
Status.Font = Enum.Font.SourceSansItalic
Status.TextSize = 16
Status.TextColor3 = Color3.fromRGB(140, 150, 180)
Status.TextTransparency = 1
Status.Position = UDim2.new(0.5, -200, 0.78, 0)
Status.Size = UDim2.new(0, 400, 0, 20)
Status.BackgroundTransparency = 1
Status.Parent = CenterFrame

local BarBackground = Instance.new("Frame")
BarBackground.Size = UDim2.new(0, 260, 0, 4)
BarBackground.Position = UDim2.new(0.5, -130, 0.89, 0)
BarBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
BarBackground.BackgroundTransparency = 1
BarBackground.BorderSizePixel = 0
BarBackground.Parent = CenterFrame

local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(1, 0)
BarCorner.Parent = BarBackground

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(120, 140, 255) -- Neon Cosmic Blue
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBackground

local FillCorner = Instance.new("UICorner")
FillCorner.CornerRadius = UDim.new(1, 0)
FillCorner.Parent = BarFill

TweenService:Create(Background, TweenInfo.new(1.2), {BackgroundTransparency = 0}):Play()
task.wait(0.5)

TweenService:Create(Moon, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
TweenService:Create(MoonShadow, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
TweenService:Create(Title, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
TweenService:Create(Status, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
TweenService:Create(BarBackground, TweenInfo.new(1.5), {BackgroundTransparency = 0}):Play()
task.wait(1.5)

local stages = {
    {time = 1.0, text = "Connecting to cosmic database..."},
    {time = 1.2, text = "Validating credentials via FlowAuth..."},
    {time = 0.8, text = "Injecting modules into memory..."},
    {time = 0.5, text = "Ready! Welcome aboard."}
}

local totalBarWidth = 1
for i, stage in ipairs(stages) do
    Status.Text = stage.text
    local targetProgress = UDim2.new((i / #stages) * totalBarWidth, 0, 1, 0)
    local tweenInfo = TweenInfo.new(stage.time, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
    local barTween = TweenService:Create(BarFill, tweenInfo, {Size = targetProgress})
    barTween:Play()
    
    TweenService:Create(Moon, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(190 + (i*15), 200 + (i*13), 255)}):Play()
    barTween.Completed:Wait()
end

task.wait(0.4)

Status.Text = "Successfully loaded!"
local fadeOutInfo = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

TweenService:Create(Moon, fadeOutInfo, {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 0)}):Play()
TweenService:Create(MoonShadow, fadeOutInfo, {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 0)}):Play()
TweenService:Create(Title, fadeOutInfo, {TextTransparency = 1}):Play()
TweenService:Create(Status, fadeOutInfo, {TextTransparency = 1}):Play()
TweenService:Create(BarBackground, fadeOutInfo, {BackgroundTransparency = 1}):Play()
TweenService:Create(BarFill, fadeOutInfo, {BackgroundTransparency = 1}):Play()

local fadeBg = TweenService:Create(Background, TweenInfo.new(1), {BackgroundTransparency = 1})
fadeBg:Play()

fadeBg.Completed:Connect(function()
    ScreenGui:Destroy()
    
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pietrorrzeznik-collab/Moon-Cover-Hub-InTest/refs/heads/main/Moonblanket.lua"))()
   
end)
