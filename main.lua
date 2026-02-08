-- [[ LAVI STUDIO V1 - SCRIPT LOADED ]] --

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- [ HAVALI LOADING SCREEN ]
local LoadingGui = Instance.new("ScreenGui", game.CoreGui)
local LoadMain = Instance.new("Frame", LoadingGui)
LoadMain.Size = UDim2.new(0, 300, 0, 100)
LoadMain.Position = UDim2.new(0.5, -150, 0.5, -50)
LoadMain.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
LoadMain.BorderSizePixel = 0

local UICorner = Instance.new("UICorner", LoadMain)
local UIStroke = Instance.new("UIStroke", LoadMain)
UIStroke.Color = Color3.fromRGB(170, 0, 255)
UIStroke.Thickness = 2

local LoadTitle = Instance.new("TextLabel", LoadMain)
LoadTitle.Text = "LAVI STUDIO V1"
LoadTitle.Size = UDim2.new(1, 0, 0, 40)
LoadTitle.TextColor3 = Color3.fromRGB(170, 0, 255)
LoadTitle.Font = Enum.Font.GothamBold
LoadTitle.TextSize = 20
LoadTitle.BackgroundTransparency = 1

local LoadBarBack = Instance.new("Frame", LoadMain)
LoadBarBack.Size = UDim2.new(0.8, 0, 0, 10)
LoadBarBack.Position = UDim2.new(0.1, 0, 0.6, 0)
LoadBarBack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LoadBarBack.BorderSizePixel = 0

local LoadBarFill = Instance.new("Frame", LoadBarBack)
LoadBarFill.Size = UDim2.new(0, 0, 1, 0)
LoadBarFill.BackgroundColor3 = Color3.fromRGB(170, 0, 255)
LoadBarFill.BorderSizePixel = 0

local LoadStatus = Instance.new("TextLabel", LoadMain)
LoadStatus.Text = "Veriler Alınıyor..."
LoadStatus.Size = UDim2.new(1, 0, 0, 20)
LoadStatus.Position = UDim2.new(0, 0, 0.8, 0)
LoadStatus.TextColor3 = Color3.fromRGB(200, 200, 200)
LoadStatus.Font = Enum.Font.Gotham
LoadStatus.TextSize = 12
LoadStatus.BackgroundTransparency = 1

-- Loading Animasyonu
local tweenInfo = TweenInfo.new(3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local tween = TweenService:Create(LoadBarFill, tweenInfo, {Size = UDim2.new(1, 0, 1, 0)})
tween:Play()

task.wait(1)
LoadStatus.Text = "Aimbot Modülleri Yükleniyor..."
task.wait(1)
LoadStatus.Text = "Görseller Hazırlanıyor..."
task.wait(1)
LoadingGui:Destroy()

-- [ ANA SCRIPT AYARLARI ]
_G.LaviSettings = {
    ESP = false, Tracers = false, SilentAim = false,
    NoRecoil = false, RapidFire = false, FOV_Radius = 150,
    Smoothing = 0.1, TargetPart = "Head", TeamCheck = true,
    CurrentColor = Color3.fromRGB(170, 0, 255),
    TracerHue = 0.7, 
    MenuOpen = true, MenuKey = Enum.KeyCode.F
}

local Binding = false
local ESP_OBJS = {}

-- [ RENK GÜNCELLEME ]
RunService.RenderStepped:Connect(function()
    _G.LaviSettings.CurrentColor = Color3.fromHSV(_G.LaviSettings.TracerHue, 1, 1)
end)

-- [ SÜRÜKLEME FONKSİYONU ]
local function MakeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; dragStart = input.Position; startPos = gui.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    gui.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end end)
    UserInputService.InputChanged:Connect(function(input) if input == dragInput and dragging then
        local delta = input.Position - dragStart
        gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end end)
end

-- [ UI ANA YAPI ]
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 450, 0, 380)
MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = true
MakeDraggable(MainFrame)

local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 120, 1, 0); Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 20); Sidebar.BorderSizePixel = 0

local Title = Instance.new("TextLabel", Sidebar)
Title.Size = UDim2.new(1, 0, 0, 40); Title.Text = "LAVI V1"; Title.TextColor3 = Color3.fromRGB(170, 0, 255); Title.Font = Enum.Font.GothamBold; Title.TextSize = 16; Title.BackgroundTransparency = 1

local KeyBtn = Instance.new("TextButton", Sidebar)
KeyBtn.Size = UDim2.new(0.9, 0, 0, 30); KeyBtn.Position = UDim2.new(0.05, 0, 1, -40); KeyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30); KeyBtn.BorderSizePixel = 0; KeyBtn.Text = "TUŞ: " .. _G.LaviSettings.MenuKey.Name; KeyBtn.TextColor3 = Color3.fromRGB(200, 200, 200); KeyBtn.Font = Enum.Font.Gotham; KeyBtn.TextSize = 12
KeyBtn.MouseButton1Click:Connect(function() Binding = true; KeyBtn.Text = "..."; KeyBtn.TextColor3 = Color3.fromRGB(255, 255, 0) end)

local Container = Instance.new("Frame", MainFrame)
Container.Size = UDim2.new(1, -130, 1, -10); Container.Position = UDim2.new(0, 125, 0, 5); Container.BackgroundTransparency = 1

local Tabs = { Aim = Instance.new("ScrollingFrame", Container), Visuals = Instance.new("ScrollingFrame", Container), Mods = Instance.new("ScrollingFrame", Container) }
for name, t in pairs(Tabs) do t.Size = UDim2.new(1, 0, 1, 0); t.BackgroundTransparency = 1; t.Visible = (name == "Aim"); t.ScrollBarThickness = 0; t.CanvasSize = UDim2.new(0,0,1.8,0) end

-- [ FONKSİYON YAPICILAR ]
local function CreateSlider(parent, text, min, max, default, callback)
    local sFrame = Instance.new("Frame", parent); sFrame.Size = UDim2.new(0.95, 0, 0, 40); sFrame.BackgroundTransparency = 1; sFrame.Position = UDim2.new(0,0,0, #parent:GetChildren() * 45)
    local label = Instance.new("TextLabel", sFrame); label.Size = UDim2.new(1, 0, 0, 15); label.Text = text .. ": " .. default; label.TextColor3 = Color3.new(1,1,1); label.BackgroundTransparency = 1; label.Font = Enum.Font.Gotham; label.TextSize = 11
    local bar = Instance.new("Frame", sFrame); bar.Size = UDim2.new(1, 0, 0, 4); bar.Position = UDim2.new(0, 0, 0.7, 0); bar.BackgroundColor3 = Color3.fromRGB(40, 40, 40); bar.BorderSizePixel = 0
    local fill = Instance.new("Frame", bar); fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0); fill.BackgroundColor3 = Color3.fromRGB(170, 0, 255); fill.BorderSizePixel = 0
    local btn = Instance.new("TextButton", bar); btn.Size = UDim2.new(0, 12, 0, 12); btn.Position = UDim2.new((default-min)/(max-min), -6, 0.5, -6); btn.Text = ""; btn.BackgroundColor3 = Color3.new(1,1,1); btn.BorderSizePixel = 0
    local drag = false
    btn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = true end end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end end)
    RunService.RenderStepped:Connect(function() if drag then
        local p = math.clamp((UserInputService:GetMouseLocation().X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = min + (max-min) * p
        fill.Size = UDim2.new(p, 0, 1, 0); btn.Position = UDim2.new(p, -6, 0.5, -6); label.Text = string.format("%s: %.1f", text, val); callback(val)
    end end)
end

local function AddToggle(parent, txt, key)
    local btn = Instance.new("TextButton", parent); btn.Size = UDim2.new(0.95, 0, 0, 30); btn.Position = UDim2.new(0,0,0,#parent:GetChildren()*35); btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25); btn.BorderSizePixel = 0; btn.Font = Enum.Font.Gotham; btn.TextSize = 12
    local function up() btn.Text = txt .. ": " .. (_G.LaviSettings[key] and "AÇIK" or "KAPALI"); btn.TextColor3 = _G.LaviSettings[key] and Color3.fromRGB(170, 0, 255) or Color3.fromRGB(200, 200, 200) end
    btn.MouseButton1Click:Connect(function() _G.LaviSettings[key] = not _G.LaviSettings[key] up() end); up()
end

local function AddTabBtn(txt, y, target)
    local b = Instance.new("TextButton", Sidebar); b.Size = UDim2.new(1, 0, 0, 40); b.Position = UDim2.new(0,0,0,y); b.BackgroundColor3 = Color3.fromRGB(20,20,20); b.BorderSizePixel = 0; b.Text = txt; b.TextColor3 = Color3.new(0.8,0.8,0.8); b.Font = Enum.Font.Gotham
    b.MouseButton1Click:Connect(function() for _,t in pairs(Tabs) do t.Visible = false end Tabs[target].Visible = true end)
end

AddTabBtn("AIMBOT", 50, "Aim"); AddTabBtn("VISUALS", 95, "Visuals"); AddTabBtn("MODS", 140, "Mods")

-- [ TAB İÇERİKLERİ ]
AddToggle(Tabs.Aim, "SILENT AIM", "SilentAim")
AddToggle(Tabs.Aim, "TAKIM KONTROLÜ", "TeamCheck")
CreateSlider(Tabs.Aim, "FOV BOYUTU", 10, 800, 150, function(v) _G.LaviSettings.FOV_Radius = v end)
CreateSlider(Tabs.Aim, "YUMUŞAKLIK", 0, 1, 0.1, function(v) _G.LaviSettings.Smoothing = v end)

AddToggle(Tabs.Visuals, "ESP KUTUSU", "ESP")
AddToggle(Tabs.Visuals, "TRACERS (ÇİZGİ)", "Tracers")
CreateSlider(Tabs.Visuals, "RENK AYARI (HUE)", 0, 1, 0.7, function(v) _G.LaviSettings.TracerHue = v end)

AddToggle(Tabs.Mods, "NO RECOIL", "NoRecoil")
AddToggle(Tabs.Mods, "RAPID FIRE", "RapidFire")

-- [ DRAWING LOGIC ]
local FOVCircle = Drawing.new("Circle"); FOVCircle.Thickness = 2; FOVCircle.Visible = true

local function CreateESP(plr)
    if plr == LocalPlayer then return end
    local b = Drawing.new("Square"); b.Thickness = 1; b.Filled = false
    local t = Drawing.new("Line"); t.Thickness = 1
    ESP_OBJS[plr] = {Box = b, Tracer = t}
end

RunService.RenderStepped:Connect(function()
    FOVCircle.Visible = not _G.LaviSettings.MenuOpen and _G.LaviSettings.SilentAim
    FOVCircle.Radius = _G.LaviSettings.FOV_Radius; FOVCircle.Position = UserInputService:GetMouseLocation()
    FOVCircle.Color = _G.LaviSettings.CurrentColor
    
    for plr, obj in pairs(ESP_OBJS) do
        local char = plr.Character
        local sameTeam = (_G.LaviSettings.TeamCheck and plr.Team == LocalPlayer.Team)
        
        if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 and not sameTeam then
            local pos, vis = Camera:WorldToViewportPoint(char.HumanoidRootPart.Position)
            if _G.LaviSettings.ESP and vis then
                local h = math.abs(Camera:WorldToViewportPoint(char.HumanoidRootPart.Position + Vector3.new(0,3,0)).Y - Camera:WorldToViewportPoint(char.HumanoidRootPart.Position - Vector3.new(0,3,0)).Y)
                obj.Box.Visible = true; obj.Box.Size = Vector2.new(h*0.6, h); obj.Box.Position = Vector2.new(pos.X - (h*0.6)/2, pos.Y - h/2); obj.Box.Color = _G.LaviSettings.CurrentColor
            else obj.Box.Visible = false end
            
            if _G.LaviSettings.Tracers and vis then
                obj.Tracer.Visible = true; obj.Tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y); obj.Tracer.To = Vector2.new(pos.X, pos.Y); obj.Tracer.Color = _G.LaviSettings.CurrentColor
            else obj.Tracer.Visible = false end
        else
            obj.Box.Visible = false; obj.Tracer.Visible = false
        end
    end

    if _G.LaviSettings.SilentAim and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) and not _G.LaviSettings.MenuOpen then
        local target = nil; local maxDist = _G.LaviSettings.FOV_Radius
        for _, p in pairs(Players:GetPlayers()) do
            local isTeammate = (_G.LaviSettings.TeamCheck and p.Team == LocalPlayer.Team)
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild(_G.LaviSettings.TargetPart) and not isTeammate then
                local pp, onScreen = Camera:WorldToViewportPoint(p.Character[_G.LaviSettings.TargetPart].Position)
                if onScreen then
                    local dist = (Vector2.new(pp.X, pp.Y) - UserInputService:GetMouseLocation()).Magnitude
                    if dist < maxDist then maxDist = dist; target = p end
                end
            end
        end
        if target then 
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Character[_G.LaviSettings.TargetPart].Position), _G.LaviSettings.Smoothing) 
        end
    end
end)

-- [ INPUT ]
UserInputService.InputBegan:Connect(function(input, gpe)
    if Binding then
        _G.LaviSettings.MenuKey = input.KeyCode; Binding = false
        KeyBtn.Text = "TUŞ: " .. input.KeyCode.Name; KeyBtn.TextColor3 = Color3.new(1,1,1)
        return
    end
    if not gpe and input.KeyCode == _G.LaviSettings.MenuKey then
        _G.LaviSettings.MenuOpen = not _G.LaviSettings.MenuOpen
        MainFrame.Visible = _G.LaviSettings.MenuOpen
        UserInputService.MouseIconEnabled = _G.LaviSettings.MenuOpen
    end
end)

for _, p in pairs(Players:GetPlayers()) do CreateESP(p) end
Players.PlayerAdded:Connect(CreateESP)
Players.PlayerRemoving:Connect(function(p) if ESP_OBJS[p] then ESP_OBJS[p].Box:Remove(); ESP_OBJS[p].Tracer:Remove(); ESP_OBJS[p] = nil end end)
