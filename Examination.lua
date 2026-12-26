local HubLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/testakker/Roblox/refs/heads/main/BanannihHub.lua"))()

local Window = HubLib:CreateWindow({
    Theme = "Default",
    ToggleUIKeybind = Enum.KeyCode.RightControl, -- The keybind to toggle the UI visibility (Enum.KeyCode)
    ConfigurationSaving = {
      Enabled = true, -- Save ALL CONFIGS, LIKE ALL (ONLY FOR DEBUGGING, DONT SET TO false FOR ACTUAL USE, IT WILL CAUSE PROBLEMS)
      FolderName = nil, -- Create a custom folder for your hub/game inside Banannih Hub folder
      FileName = "Big Banannih Hub" -- Create a custom file that will have all setting in it (if nil then will have name of placeId)
   },
   -- No key system :)
})

local plr = game.Players.LocalPlayer
local character = plr.Character or plr.CharacterAdded:Wait()
local StateModuleTemplate = require(game:GetService("StarterPlayer").StarterCharacterScripts.ClientHandler.State)
local QTE_Event = game:GetService("ReplicatedStorage").Events.QTEInput

local MainTab = Window:CreateTab("Main", 0) -- Image id, currently doesn't work, leave it at 0 for now, will be working later

local infstaminaval = false
local QTE = false
local Gift = false

local InfStaminaToggle = MainTab:CreateToggle({
   Name = "InfStamina (saves after character death)",
   CurrentValue = false,
   Flag = "InfStaminaToggle", -- currently useless
   Callback = function(Value)
        infstaminaval = Value
        pcall(function()
            if Value == true and not plr.Character:GetAttribute("HasTestakkerScript") then
                local m = require(plr.Character.ClientHandler.State)
                m.stamina.max = math.huge
                m.stamina.current = math.huge
                m.stamina.regenDelay = 0
            elseif Value == false and plr.Character then
                plr.Character:SetAttribute("HasTestakkerScript", nil)
                local m = require(plr.Character.ClientHandler.State)
                m.stamina.max = StateModuleTemplate.stamina.max
                m.stamina.current = StateModuleTemplate.stamina.current
                m.stamina.regenDelay = StateModuleTemplate.stamina.regenDelay
                plr.PlayerGui.Gui.statusFrame.stamina.bar.Size = UDim2.new(1,0,1,0)
            end
        end)
   end,
})

local QTEToggle = MainTab:CreateToggle({
   Name = "QTE (works on ANY QTE event)",
   CurrentValue = false,
   Flag = "QTEToggle", -- currently useless
   Callback = function(Value)
        QTE = Value
   end,
})

local GiftToggle = MainTab:CreateToggle({
   Name = "Auto teleport and collect Gifts on the map",
   CurrentValue = false,
   Flag = "GiftToggle", -- currently useless
   Callback = function(Value)
        Gift = Value
   end,
})

const Folder = workspace.GiftSpawns
task.spawn(function()
while task.wait(.1) do
    if Gift then

    for i, v in Folder:GetChildren() do
        if not Gift then break end
        if character and character:FindFirstChild("Humanoid") then
            if not character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Humanoid").Health <= 0 then repeat task.wait(1) until character:FindFirstChild("HumanoidRootPart") and character:FindFirstChild("Humanoid").Health > 0 end
            character:FindFirstChild("HumanoidRootPart").CFrame = v.CFrame * CFrame.new(0, -5, 0)
            for _, child in workspace:GetDescendants() do
                if child.Name == "Gift" then
                    pcall(function()
                    for t=10-1, 0, -1 do
                        fireproximityprompt(child:FindFirstChildOfClass("ProximityPrompt"))
                        task.wait(.05)
                    end
                    end)
                    task.wait(0.1)
                end
            end
            task.wait(1.5)
        end
    end

    end
end
end)
plr.CharacterAdded:Connect(function(char)
    character = char
    if char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("ClientHandler") and char:FindFirstChild("ClientHandler"):FindFirstChild("State") and infstaminaval then

        local m = require(plr.Character.ClientHandler.State)
        m.stamina.max = math.huge
        m.stamina.current = math.huge
        m.stamina.regenDelay = 0

        char:SetAttribute("HasTestakkerScript")
    else
        repeat task.wait() until char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("ClientHandler") and char:FindFirstChild("ClientHandler"):FindFirstChild("State") and infstaminaval

        local m = require(plr.Character.ClientHandler.State)
        m.stamina.max = math.huge
        m.stamina.current = math.huge
        m.stamina.regenDelay = 0
    end
end)


QTE_Event.OnClientEvent:Connect(function(inp)
if QTE == true then
game:GetService("ReplicatedStorage").Events.QTEResult:FireServer(
    tostring(inp)
)
end
end)
