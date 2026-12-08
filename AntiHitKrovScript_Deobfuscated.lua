-- Deobfuscated from WeAreDevs Obfuscator v1.0.0
-- KROV SCRIPTS - ANTI HIT

local TweenService = game:GetService("TweenService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local guiParent = (pcall(function() return gethui() end) and gethui()) or player:WaitForChild("PlayerGui")

local primaryColor = Color3.fromRGB(255, 30, 60)
local glowColor = Color3.fromRGB(255, 90, 120)
local offColor = Color3.fromRGB(45, 12, 18)

local safeCFrames = {
    CFrame.new(4747.71, 70.57, -335.25),
    CFrame.new(3520.94, 70.73, -343.74),
    CFrame.new(2446.02, 70.88, -351.18),
    CFrame.new(1352.11, 71.02, -358.75),
    CFrame.new(544.49, 71.13, -364.34),
}

local antiHitEnabled = false
local promptConnections = {}
local savedHoldDurations = {}
local promptTriggeredConn = nil

local function activateAntiHit()
    local char = player.Character
    if not char then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end

    local camera = Workspace.CurrentCamera
    local oldCFrame = hrp.CFrame
    local oldBreakJoints = hum.BreakJointsOnDeath
    local oldCameraType = camera and camera.CameraType

    local targetCFrame = safeCFrames[math.random(1, #safeCFrames)]
    hum.BreakJointsOnDeath = false

    local diedConn
    diedConn = hum.Changed:Connect(function()
        if hum.Health <= 0 then
            hum.Health = 100
        end
    end)

    if camera then
        camera.CameraType = Enum.CameraType.Scriptable
    end

    local startTime = os.clock()
    local hbConn
    hbConn = RunService.Heartbeat:Connect(function()
        if os.clock() - startTime > 0.35 then
            hbConn:Disconnect()
            if diedConn then
                diedConn:Disconnect()
            end
            hum.Health = 100
            hum.PlatformStand = false
            hrp.CFrame = oldCFrame
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            task.wait(0.02)
            hrp.CFrame = oldCFrame
            hum.BreakJointsOnDeath = oldBreakJoints
            if camera and oldCameraType then
                camera.CameraType = oldCameraType
            end
            return
        end

        hum.Health = 100
        hum.PlatformStand = true
        hrp.CFrame = targetCFrame
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)
end

local function setupPrompt(prompt)
    if typeof(prompt) ~= "Instance" or not prompt:IsA("ProximityPrompt") then return end
    if savedHoldDurations[prompt] == nil then
        savedHoldDurations[prompt] = prompt.HoldDuration
    end
    prompt.HoldDuration = 0
    prompt.RequiresLineOfSight = false
end

local function setAntiHitState(enabled)
    if enabled then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") then
                setupPrompt(obj)
            end
        end

        table.insert(promptConnections, Workspace.DescendantAdded:Connect(function(obj)
            if obj:IsA("ProximityPrompt") then
                setupPrompt(obj)
            end
        end))

        table.insert(promptConnections, ProximityPromptService.PromptShown:Connect(function(prompt)
            setupPrompt(prompt)
        end))
    else
        for _, conn in ipairs(promptConnections) do
            conn:Disconnect()
        end
        promptConnections = {}

        for prompt, oldDuration in pairs(savedHoldDurations) do
            if prompt and prompt.Parent then
                prompt.HoldDuration = oldDuration
            end
        end
        savedHoldDurations = {}
    end
end

-- Intro ScreenGui
local introGui = Instance.new("ScreenGui")
introGui.Name = "KrovIntro"
introGui.ResetOnSpawn = false
introGui.DisplayOrder = 999
introGui.IgnoreGuiInset = true
introGui.Parent = guiParent

local introBg = Instance.new("Frame")
introBg.Size = UDim2.new(1, 0, 1, 0)
introBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
introBg.BorderSizePixel = 0
introBg.ZIndex = 10
introBg.Parent = introGui

local introBgGrad = Instance.new("UIGradient")
introBgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 0, 5)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 0, 5)),
})
introBgGrad.Rotation = 90
introBgGrad.Parent = introBg

local introContainer = Instance.new("Frame")
introContainer.AnchorPoint = Vector2.new(0.5, 0.5)
introContainer.Position = UDim2.new(0.5, 0, 0.46, 0)
introContainer.Size = UDim2.new(0, 320, 0, 90)
introContainer.BackgroundTransparency = 1
introContainer.ZIndex = 11
introContainer.Parent = introBg

local titleText = "KROV"
local letterWidth = 65
local totalWidth = #titleText * letterWidth
local letterLabels = {}

for i = 1, #titleText do
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, letterWidth, 1, 0)
    lbl.Position = UDim2.new(0, (introContainer.Size.X.Offset / 2) - (totalWidth / 2) + (i - 1) * letterWidth, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = titleText:sub(i, i)
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = 64
    lbl.TextColor3 = primaryColor
    lbl.TextTransparency = 1
    lbl.TextStrokeTransparency = 1
    lbl.TextStrokeColor3 = glowColor
    lbl.ZIndex = 11
    lbl.Parent = introContainer
    letterLabels[i] = lbl
end

local introLine = Instance.new("Frame")
introLine.AnchorPoint = Vector2.new(0.5, 0.5)
introLine.Position = UDim2.new(0.5, 0, 0.46, 58)
introLine.Size = UDim2.new(0, 0, 0, 2)
introLine.BackgroundColor3 = primaryColor
introLine.BorderSizePixel = 0
introLine.BackgroundTransparency = 0.15
introLine.ZIndex = 11
introLine.Parent = introBg

local lineCorner = Instance.new("UICorner")
lineCorner.CornerRadius = UDim.new(1, 0)
lineCorner.Parent = introLine

local lineGrad = Instance.new("UIGradient")
lineGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 45, 70)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 160, 175)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 45, 70)),
})
lineGrad.Parent = introLine

local subLabel = Instance.new("TextLabel")
subLabel.AnchorPoint = Vector2.new(0.5, 0.5)
subLabel.Position = UDim2.new(0.5, 0, 0.46, 84)
subLabel.Size = UDim2.new(0, 400, 0, 20)
subLabel.BackgroundTransparency = 1
subLabel.Text = "K R O V S C R I P T S"
subLabel.Font = Enum.Font.GothamMedium
subLabel.TextSize = 14
subLabel.TextColor3 = Color3.fromRGB(220, 80, 100)
subLabel.TextTransparency = 1
subLabel.ZIndex = 11
subLabel.Parent = introBg

-- Intro Animations
for i, lbl in ipairs(letterLabels) do
    task.delay(0.25 + (i - 1) * 0.22, function()
        TweenService:Create(lbl, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            TextTransparency = 0,
            TextStrokeTransparency = 0.55,
        }):Play()
        TweenService:Create(lbl, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
            TextSize = 72,
        }):Play()
        task.delay(0.18, function()
            TweenService:Create(lbl, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {
                TextSize = 64,
            }):Play()
        end)
    end)
end

task.delay(1.15, function()
    TweenService:Create(introLine, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {
        Size = UDim2.new(0, 300, 0, 2),
    }):Play()
end)

task.delay(1.45, function()
    TweenService:Create(subLabel, TweenInfo.new(0.5), {
        TextTransparency = 0,
    }):Play()
end)

task.delay(2.9, function()
    for _, lbl in ipairs(letterLabels) do
        TweenService:Create(lbl, TweenInfo.new(0.4), {
            TextTransparency = 1,
            TextStrokeTransparency = 1,
        }):Play()
    end
    TweenService:Create(subLabel, TweenInfo.new(0.4), {
        TextTransparency = 1,
    }):Play()
    TweenService:Create(introLine, TweenInfo.new(0.4), {
        Size = UDim2.new(0, 0, 0, 2),
        BackgroundTransparency = 1,
    }):Play()
    TweenService:Create(introBg, TweenInfo.new(0.7), {
        BackgroundTransparency = 1,
    }):Play()
end)

task.delay(3.7, function()
    introGui:Destroy()
end)

-- Main GUI
if guiParent:FindFirstChild("KrovScripts") then
    guiParent.KrovScripts:Destroy()
end

local mainGui = Instance.new("ScreenGui")
mainGui.Name = "KrovScripts"
mainGui.ResetOnSpawn = false
mainGui.Parent = guiParent

local width = 220
local height = 140

local glowFrame = Instance.new("Frame")
glowFrame.Size = UDim2.new(0, width + 24, 0, height + 24)
glowFrame.Position = UDim2.new(0.5, -(width + 24) / 2, 0.4, -(height + 24) / 2)
glowFrame.BackgroundColor3 = primaryColor
glowFrame.BackgroundTransparency = 0.85
glowFrame.BorderSizePixel = 0
glowFrame.ZIndex = 1
glowFrame.Parent = mainGui

local glowCorner = Instance.new("UICorner")
glowCorner.CornerRadius = UDim.new(0, 20)
glowCorner.Parent = glowFrame

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, width, 0, height)
mainFrame.Position = UDim2.new(0.5, -width / 2, 0.4, -height / 2)
mainFrame.BackgroundColor3 = Color3.fromRGB(28, 9, 14)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Active = true
mainFrame.ZIndex = 2
mainFrame.Parent = mainGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new(Color3.fromRGB(28, 9, 14), Color3.fromRGB(12, 4, 7))
mainGrad.Rotation = 135
mainGrad.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = primaryColor
mainStroke.Thickness = 1.6
mainStroke.Transparency = 0.1
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Parent = mainFrame

local strokeGrad = Instance.new("UIGradient")
strokeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 30, 60)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(80, 5, 15)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 100, 130)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(80, 5, 15)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 30, 60)),
})
strokeGrad.Parent = mainStroke

local scanContainer = Instance.new("Frame")
scanContainer.Size = UDim2.new(1, 0, 1, 0)
scanContainer.BackgroundTransparency = 1
scanContainer.ZIndex = 2
scanContainer.Parent = mainFrame

for i = 0, 6 do
    local scanLine = Instance.new("Frame")
    scanLine.Size = UDim2.new(1, 0, 0, 1)
    scanLine.Position = UDim2.new(0, 0, i * 0.16, 0)
    scanLine.BackgroundColor3 = primaryColor
    scanLine.BackgroundTransparency = 0.94
    scanLine.BorderSizePixel = 0
    scanLine.ZIndex = 2
    scanLine.Parent = scanContainer
end

local topHighlight = Instance.new("Frame")
topHighlight.Size = UDim2.new(1, 0, 0, 14)
topHighlight.Position = UDim2.new(0, 0, 0, -20)
topHighlight.BackgroundColor3 = primaryColor
topHighlight.BackgroundTransparency = 0.82
topHighlight.BorderSizePixel = 0
topHighlight.ZIndex = 3
topHighlight.Parent = mainFrame

local highlightGrad = Instance.new("UIGradient")
highlightGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 30, 60)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 150, 170)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 30, 60)),
})
highlightGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.3),
    NumberSequenceKeypoint.new(1, 1),
})
highlightGrad.Rotation = 90
highlightGrad.Parent = topHighlight

local dragArea = Instance.new("Frame")
dragArea.Size = UDim2.new(1, 0, 0, 36)
dragArea.Position = UDim2.new(0, 0, 0, 0)
dragArea.BackgroundTransparency = 1
dragArea.ZIndex = 7
dragArea.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 22)
titleLabel.Position = UDim2.new(0, 0, 0, 6)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "K     R      O       V"
titleLabel.TextColor3 = Color3.fromRGB(255, 240, 242)
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Center
titleLabel.ZIndex = 5
titleLabel.Parent = mainFrame

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 2)
divider.Position = UDim2.new(0, 12, 0, 32)
divider.BackgroundColor3 = primaryColor
divider.BorderSizePixel = 0
divider.ZIndex = 4
divider.Parent = mainFrame

local dividerGrad = Instance.new("UIGradient")
dividerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 5, 12)),
    ColorSequenceKeypoint.new(0.5, primaryColor),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 5, 12)),
})
dividerGrad.Parent = divider

local featureTitle = Instance.new("TextLabel")
featureTitle.Size = UDim2.new(0, 120, 0, 16)
featureTitle.Position = UDim2.new(0, 12, 0, 42)
featureTitle.BackgroundTransparency = 1
featureTitle.Text = "ANTI HIT"
featureTitle.TextColor3 = Color3.fromRGB(255, 220, 230)
featureTitle.Font = Enum.Font.GothamBlack
featureTitle.TextSize = 13
featureTitle.TextXAlignment = Enum.TextXAlignment.Left
featureTitle.ZIndex = 4
featureTitle.Parent = mainFrame

local featureDesc = Instance.new("TextLabel")
featureDesc.Size = UDim2.new(1, -24, 0, 36)
featureDesc.Position = UDim2.new(0, 12, 0, 60)
featureDesc.BackgroundTransparency = 1
featureDesc.Text = "هذي الميزة لما تشغلها تخلي الوحوش ماتلحقك أبداً"
featureDesc.TextColor3 = Color3.fromRGB(215, 125, 140)
featureDesc.Font = Enum.Font.GothamBold
featureDesc.TextSize = 11
featureDesc.TextWrapped = true
featureDesc.TextXAlignment = Enum.TextXAlignment.Left
featureDesc.TextYAlignment = Enum.TextYAlignment.Top
featureDesc.ZIndex = 4
featureDesc.Parent = mainFrame

local toggleBg = Instance.new("Frame")
toggleBg.Size = UDim2.new(0, 44, 0, 22)
toggleBg.Position = UDim2.new(1, -56, 0, 40)
toggleBg.BackgroundColor3 = offColor
toggleBg.BorderSizePixel = 0
toggleBg.ZIndex = 4
toggleBg.Parent = mainFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(1, 0)
toggleCorner.Parent = toggleBg

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(120, 20, 35)
toggleStroke.Thickness = 1.2
toggleStroke.Parent = toggleBg

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, 0, 1, 0)
toggleBtn.BackgroundTransparency = 1
toggleBtn.Text = ""
toggleBtn.ZIndex = 6
toggleBtn.Parent = toggleBg

local toggleKnob = Instance.new("Frame")
toggleKnob.Size = UDim2.new(0, 16, 0, 16)
toggleKnob.Position = UDim2.new(0, 3, 0.5, -8)
toggleKnob.BackgroundColor3 = Color3.fromRGB(220, 190, 200)
toggleKnob.BorderSizePixel = 0
toggleKnob.ZIndex = 5
toggleKnob.Parent = toggleBg

local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = toggleKnob

local knobStroke = Instance.new("UIStroke")
knobStroke.Color = Color3.fromRGB(255, 255, 255)
knobStroke.Thickness = 1
knobStroke.Transparency = 0.4
knobStroke.Parent = toggleKnob

local function updateToggleVisual(state)
    if state then
        TweenService:Create(toggleBg, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {
            BackgroundColor3 = primaryColor,
        }):Play()
        TweenService:Create(toggleStroke, TweenInfo.new(0.25), {
            Color = glowColor,
        }):Play()
        TweenService:Create(toggleKnob, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = UDim2.new(1, -19, 0.5, -8),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
    else
        TweenService:Create(toggleBg, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {
            BackgroundColor3 = offColor,
        }):Play()
        TweenService:Create(toggleStroke, TweenInfo.new(0.25), {
            Color = Color3.fromRGB(120, 20, 35),
        }):Play()
        TweenService:Create(toggleKnob, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {
            Position = UDim2.new(0, 3, 0.5, -8),
            BackgroundColor3 = Color3.fromRGB(220, 190, 200),
        }):Play()
    end
end

toggleBtn.MouseButton1Click:Connect(function()
    antiHitEnabled = not antiHitEnabled
    updateToggleVisual(antiHitEnabled)
    setAntiHitState(antiHitEnabled)

    if antiHitEnabled and not promptTriggeredConn then
        promptTriggeredConn = ProximityPromptService.PromptTriggered:Connect(function()
            if antiHitEnabled then
                activateAntiHit()
            end
        end)
    end
end)

local footerLabel = Instance.new("TextLabel")
footerLabel.Size = UDim2.new(1, 0, 0, 14)
footerLabel.Position = UDim2.new(0, 0, 1, -18)
footerLabel.BackgroundTransparency = 1
footerLabel.Text = "KROV SCRIPTS  •  IN YOUTUBE"
footerLabel.TextColor3 = Color3.fromRGB(170, 60, 75)
footerLabel.Font = Enum.Font.GothamBold
footerLabel.TextSize = 8.5
footerLabel.TextXAlignment = Enum.TextXAlignment.Center
footerLabel.ZIndex = 4
footerLabel.Parent = mainFrame

-- Dragging Logic
local dragging = false
local dragStart = nil
local startPos = nil

dragArea.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
        glowFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X - 12,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y - 12
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Background Ambient Animations
mainFrame.Size = UDim2.new(0, 0, 0, 0)
glowFrame.Size = UDim2.new(0, 0, 0, 0)

task.spawn(function()
    while mainFrame.Parent do
        TweenService:Create(glowFrame, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 0.72,
        }):Play()
        task.wait(1.5)
        if not mainFrame.Parent then break end
        TweenService:Create(glowFrame, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 0.88,
        }):Play()
        task.wait(1.5)
    end
end)

task.spawn(function()
    local pos = 0
    local conn
    conn = RunService.RenderStepped:Connect(function(dt)
        if not topHighlight.Parent then
            conn:Disconnect()
            return
        end
        pos = (pos + dt * 0.28) % 1.3
        topHighlight.Position = UDim2.new(0, 0, pos, 0)
    end)
end)

task.spawn(function()
    while titleLabel.Parent do
        TweenService:Create(titleLabel, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            TextColor3 = glowColor,
        }):Play()
        task.wait(1.2)
        if not titleLabel.Parent then break end
        TweenService:Create(titleLabel, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            TextColor3 = Color3.fromRGB(255, 240, 242),
        }):Play()
        task.wait(1.2)
    end
end)

task.delay(3.3, function()
    TweenService:Create(mainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, width, 0, height),
    }):Play()
    TweenService:Create(glowFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, width + 24, 0, height + 24),
    }):Play()
end)