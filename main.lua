-- PSL HUB KEY SYSTEM - MAIN LOADER
-- This is the main entry point with key validation

local ValidateKey = loadstring(game:HttpGet("https://raw.githubusercontent.com/kervygaming6-png/PSL-KEY-SYSTEM/main/key.lua", true))()

-- Key Input UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeyInputGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame (Small & Mobile Friendly)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 310, 0, 250)
mainFrame.Position = UDim2.new(0.5, -155, 0.5, -125)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Make it draggable
local UserInputService = game:GetService("UserInputService")
local dragging = false
local dragStart
local startPos

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = startPos + UDim2.new(0, delta.X, 0, delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 18
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "🔑 PSL HUB KEY"
titleLabel.BorderSizePixel = 0
titleLabel.Parent = mainFrame

-- Info Label
local infoLabel = Instance.new("TextLabel")
infoLabel.Name = "InfoLabel"
infoLabel.Size = UDim2.new(1, -20, 0, 40)
infoLabel.Position = UDim2.new(0, 10, 0, 50)
infoLabel.BackgroundTransparency = 1
infoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
infoLabel.TextSize = 12
infoLabel.Font = Enum.Font.Gotham
infoLabel.Text = "Get key from lootlabs.org\nor use test keys"
infoLabel.TextWrapped = true
infoLabel.Parent = mainFrame

-- Text Box
local textBox = Instance.new("TextBox")
textBox.Name = "KeyInput"
textBox.Size = UDim2.new(1, -20, 0, 35)
textBox.Position = UDim2.new(0, 10, 0, 100)
textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextSize = 12
textBox.Font = Enum.Font.Gotham
textBox.PlaceholderText = "Paste your key here..."
textBox.Parent = mainFrame

-- Submit Button
local submitButton = Instance.new("TextButton")
submitButton.Name = "SubmitButton"
submitButton.Size = UDim2.new(1, -20, 0, 35)
submitButton.Position = UDim2.new(0, 10, 0, 145)
submitButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
submitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
submitButton.TextSize = 14
submitButton.Font = Enum.Font.GothamBold
submitButton.Text = "✓ SUBMIT KEY"
submitButton.BorderSizePixel = 0
submitButton.Parent = mainFrame

-- Submit Button Click Event
submitButton.MouseButton1Click:Connect(function()
    local enteredKey = textBox.Text:lower()
    
    if enteredKey == "" then
        infoLabel.Text = "❌ Please enter a key!"
        infoLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        return
    end
    
    local isValid, scriptType = ValidateKey(enteredKey)
    
    if isValid then
        infoLabel.Text = "✅ Key Valid! Loading..."
        infoLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        
        task.wait(1.5)
        
        -- Load the main script based on type
        if scriptType == "paid" then
            print("Loading PAID PSL Script...")
            loadstring(game:HttpGet("https://raw.githubusercontent.com/kervygaming6-png/PSL-KEY-SYSTEM/main/psl-paid.lua", true))()
        else
            print("Loading FREE PSL Script...")
            loadstring(game:HttpGet("https://raw.githubusercontent.com/kervygaming6-png/PSL-KEY-SYSTEM/main/psl-free.lua", true))()
        end
        
        screenGui:Destroy()
    else
        infoLabel.Text = "❌ Invalid Key! Try again."
        infoLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        textBox.Text = ""
    end
end)

print("PSL Hub Key System Loaded!")
print("Test keys: test123 (paid), demo456 (free)")