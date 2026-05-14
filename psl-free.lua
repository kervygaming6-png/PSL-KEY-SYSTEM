-- FREE PSL HUB SCRIPT - LIMITED FEATURES
local v0 = loadstring(game:HttpGet("https://raw.githubusercontent.com/memejames/elerium-v2-ui-library/refs/heads/main/Library", true))()
local v1 = v0:AddWindow("FREE PSL HUB 🆓", {
    main_color = Color3.fromRGB(100, 100, 100),
    min_size = Vector2.new(310, 450),
    can_resize = false,
    scrollable = true
})

local v2 = v1:AddTab("INFO ℹ️")
v2:AddLabel("🆓 FREE PSL HUB 🆓")
v2:AddLabel("Owner: Kev ❄️")
v2:AddLabel("Script: FREE VERSION (LIMITED)")
local vu3 = v2:AddLabel("⭐ Basic Access ⭐")
task.spawn(function()
    while true do
        vu3.TextColor3 = Color3.fromHSV(tick() * 0.22 % 1, 0.6, 0.8)
        task.wait(0.02)
    end
end)
v2:AddLabel("════════════════════════════════")
v2:AddLabel("FREE FEATURES:")
v2:AddLabel("✅ Auto Punch (Limited)")
v2:AddLabel("✅ Fast Punch")
v2:AddLabel("✅ Basic Stats")
v2:AddLabel("✅ Anti Knockback")
v2:AddLabel("❌ Auto Farm (PAID)")
v2:AddLabel("❌ Auto Rebirth (PAID)")
v2:AddLabel("❌ Kill Players (PAID)")
v2:AddLabel("❌ Spy System (PAID)")
v2:AddLabel("════════════════════════════════")
v2:AddLabel("Upgrade to PAID for full access!")
v2:AddButton("Copy Discord", function()
    setclipboard("https://discord.gg/3h9Apg8AQ")
    print("Discord link copied!")
end)

-- STATS TAB
local statsTab = v1:AddTab("💪 STATS")
statsTab:AddLabel("════════════════════════════════")
statsTab:AddLabel("⏱️ TIME TRACKING")
local vu5 = statsTab:AddLabel("Time Spent: 0d 0h 0m 0s")
local vu6 = os.time()
local function vu14(p7)
    local v8 = math.floor(p7 / 86400)
    local v9 = p7 % 86400
    local v10 = math.floor(v9 / 3600)
    local v11 = v9 % 3600
    local v12 = math.floor(v11 / 60)
    local v13 = v11 % 60
    return string.format("%dd %dh %dm %ds", v8, v10, v12, v13)
end
task.spawn(function()
    while task.wait(1) do
        vu5.Text = "Time Spent: " .. vu14(os.time() - vu6)
    end
end)
statsTab:AddLabel("════════════════════════════════")
statsTab:AddLabel("📊 BASIC INFO")
statsTab:AddLabel("Player: " .. game.Players.LocalPlayer.Name)
local vu16 = game.Players.LocalPlayer.leaderstats.Rebirths.Value
local vu17 = statsTab:AddLabel("Rebirths: " .. vu16)

-- MAIN TAB
local Main = v1:AddTab("📑 MAIN")
local v124 = Main:AddFolder("💪 Auto Punch")
v124:AddSwitch("Auto Punch", function(p125)
    local vu126 = game.Players.LocalPlayer
    local function v132(p127, p128)
        local v129 = vu126:FindFirstChild("Backpack")
        local v130 = vu126.Character or vu126.CharacterAdded:Wait()
        local v131 = v129 and v129:FindFirstChild(p127)
        if v131 then
            v131.Parent = v130
            if p128 then
                v131.Parent = v129
            end
        end
    end
    if p125 then
        v132("Punch", false)
        local v133 = not vu126.Backpack:FindFirstChild("Punch") and vu126.Character
        if v133 then
            v133 = vu126.Character:FindFirstChild("Punch")
        end
        _G.punchanim = true
        local v134 = vu126
        while _G.punchanim do
            if v133 then
                if v133.Parent ~= v134.Character then
                    v133.Parent = v134.Character
                end
                v133:Activate()
                task.wait()
            else
                _G.punchanim = false
            end
        end
    else
        _G.punchanim = false
    end
end)
v124:AddSwitch("Fast Punch 👊", function(p135)
    local v136 = game.Players.LocalPlayer
    local v137 = v136.Backpack:FindFirstChild("Punch")
    local v138 = game.Workspace:FindFirstChild(v136.Name)
    local v139
    if v138 then
        v139 = v138:FindFirstChild("Punch")
    else
        v139 = nil
    end
    if p135 then
        if v137 and v137:FindFirstChild("attackTime") then
            v137.attackTime.Value = 0
        elseif v139 and v139:FindFirstChild("attackTime") then
            v139.attackTime.Value = 0
        end
    elseif v137 and v137:FindFirstChild("attackTime") then
        v137.attackTime.Value = 0.35
    elseif v139 and v139:FindFirstChild("attackTime") then
        v139.attackTime.Value = 0.35
    end
end):Set(false)

Main:AddLabel("════════════════════════════════")
Main:AddLabel("⚠️ PAID FEATURES LOCKED")
Main:AddLabel("❌ Auto Farm (Upgrade for this)")
Main:AddLabel("❌ Auto Equip (Upgrade for this)")

-- KILLS TAB
local killsTab = v1:AddTab("💀 COMBAT")
killsTab:AddLabel("════════════════════════════════")
killsTab:AddLabel("⚔️ BASIC COMBAT")
killsTab:AddSwitch("Anti Knockback", function(p228)
    if p228 then
        local v229 = game.Players.LocalPlayer.Name
        local v230 = game.Workspace:FindFirstChild(v229):FindFirstChild("HumanoidRootPart")
        local v231 = Instance.new("BodyVelocity")
        v231.MaxForce = Vector3.new(100000, 0, 100000)
        v231.Velocity = Vector3.new(0, 0, 0)
        v231.P = 1250
        v231.Parent = v230
    else
        local v232 = game.Players.LocalPlayer.Name
        local v233 = game.Workspace:FindFirstChild(v232):FindFirstChild("HumanoidRootPart"):FindFirstChild("BodyVelocity")
        if v233 and v233.MaxForce == Vector3.new(100000, 0, 100000) then
            v233:Destroy()
        end
    end
end)

killsTab:AddLabel("════════════════════════════════")
killsTab:AddLabel("⭐ Upgrade to PAID for:")
killsTab:AddLabel("✅ Kill All Players")
killsTab:AddLabel("✅ Auto Kill Player")
killsTab:AddLabel("✅ Spy Player")
killsTab:AddLabel("✅ Full Combat System")

print("✅ FREE PSL HUB LOADED!")
print("⭐ Upgrade to PAID for full features!")
print("Press G to toggle GUI")