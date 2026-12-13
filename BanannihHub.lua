const function getService(name)
    const service = game:GetService(name)
    return if cloneref then cloneref(service) else service
end

-- Services
const UserInputService = getService("UserInputService")
const HttpService = getService("HttpService")
const TweenService = getService("TweenService")
const Players = getService("Players")
const CoreGui = getService("CoreGui")
const RunService = getService("RunService")
const GuiService = getService("GuiService")

-- Creating folders and fonts for ui
const MainFolder = "Banannih Hub"

const hasFilesystem = type(makefolder) == "function" and type(isfolder) == "function" and type(writefile) == "function"
const hasAssetCloner = type(getcustomasset) == "function" or type(get_custom_asset) == "function"

if not hasFilesystem or not hasAssetCloner then
    return warn("Your executor is trash and does not support getcustomasset!")
end

pcall(makefolder, MainFolder)

const HubId = 90215166517629
const success, objects = pcall(function()
    return game:GetObjects("rbxassetid://" .. HubId)
end)

local BanannihHubUi = nil

if success and objects and objects[1] then
    BanannihHubUi = objects[1]
else
    warn("Failed to load hub Ui, that's sad..")
end

if gethui then
	BanannihHubUi.Parent = gethui()
elseif syn and syn.protect_gui then 
	syn.protect_gui(BanannihHubUi)
	BanannihHubUi.Parent = CoreGui
elseif CoreGui:FindFirstChild("RobloxGui") then
	BanannihHubUi.Parent = CoreGui:FindFirstChild("RobloxGui")
else
	BanannihHubUi.Parent = CoreGui
end
getgenv().CurrentlyRunningStuff = getgenv().CurrentlyRunningStuff or {}

if getgenv().BanannihHubUi and getgenv().BanannihHubUi ~= nil then
coroutine.wrap(function(...)
    pcall(function()
        getgenv().BanannihHubUi:Destroy()
        getgenv().BanannihHubUi = nil
        for _, thread in pairs(getgenv().CurrentlyRunningStuff) do
            if typeof(thread) == "thread" then
                pcall(task.cancel, thread)
            end
        end
        table.clear(getgenv().CurrentlyRunningStuff)
        getgenv().BanannihHubUi = BanannihHubUi
    end)
end)()
else
	getgenv().BanannihHubUi = BanannihHubUi
end

if BanannihHubUi.Enabled == false then BanannihHubUi.Enabled = true end
BanannihHubUi.ZIndexBehavior = Enum.ZIndexBehavior.Sibling -- Ik it will be this by default, but just to be safe
const Main = BanannihHubUi.Main
const TabList = Main.TabList
const Elements = Main.Elements
const Drag = Main.Drag
const Notice = BanannihHubUi.Notice
const HideHubButton = Main.HideHub.ActualButton -- I am LAZY to redo and make it look better, just ignore this shit, man
const CloseUIButton = Main.CloseHub
const TabTemplates = TabList.Templates
const ElementsTemplates = Elements.Templates

for _, v in Elements:GetChildren() do
    if v:IsA("CanvasGroup") then
        v:Destroy()
    end
end

for _, v in TabList:GetChildren() do
    if v:IsA("TextButton") then
        if v.Name == "Placeholder" then
        else
            v:Destroy()
        end
    end
end

const HubLibrary = {
    Theme = {
        Default = {}, -- color and do some stuff yeah

    }
}

local SelectedTheme = HubLibrary.Theme.Default
local ToggleUiKey = Enum.KeyCode.RightControl

const function ChangeTheme(Theme)
    if typeof(Theme) == 'string' then
		SelectedTheme = HubLibrary.Theme[Theme]
	elseif typeof(Theme) == 'table' then
		SelectedTheme = Theme
	end

    -- change every element color and style yeah

end
local Exist = true
local CurrentlyRunningStuff = getgenv().CurrentlyRunningStuff


-- Hide AND Close Hub Ui stuff yeah
local UIposBeforeClosing = nil
local animating = false

const function CloseUi()
	animating = true
	UIposBeforeClosing = Main.Position
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = Main.Position + UDim2.new(0,0,0.1,0)}):Play()
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupColor3 = Color3.fromRGB(0,0,0)}):Play()
	const waittween = TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupTransparency = 1})
	waittween:Play()
	waittween.Completed:Wait()
	Main.Visible = false
	animating = false
	Notice.Visible = true
	task.wait(2)
	if Notice.Visible == true then Notice.Visible = false end
end

const function OpenUi()
	Notice.Visible = false
	animating = true
	Main.Visible = true
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UIposBeforeClosing}):Play()
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupColor3 = Color3.fromRGB(255,255,255)}):Play()
	const waittween = TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupTransparency = 0})
	waittween:Play()
	waittween.Completed:Wait()
	animating = false
end

CloseUIButton.MouseButton1Click:Connect(function()
	-- Do some stuff yk yk
	Notice.TextLabel.Text = "You <b>closed</b> Bunannih Hub, execute hub script <b>again</b> if it was a mistake"
	Notice.Visible = true
	animating = true
	UIposBeforeClosing = Main.Position
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = Main.Position + UDim2.new(0,0,0.1,0)}):Play()
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupColor3 = Color3.fromRGB(0,0,0)}):Play()
	const waittween = TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupTransparency = 1})
	waittween:Play()
	waittween.Completed:Wait()
	Main.Visible = false
	animating = false
	Notice.Visible = true
	task.wait(2)
	getgenv().BanannihHubUi = nil
	BanannihHubUi:Destroy()
end)

HideHubButton.MouseButton1Click:Connect(function()
	if not animating then
		if Main.Visible then
			CloseUi()
		end
	end
end)

--Drag ui stuff yeah
local DRAG_TOGGLE = nil
local DRAG_SPEED = 0.25
local DRAG_START = nil
local START_POS = nil

const function updateInput(input)
	const delta = input.Position - DRAG_START
	const position = UDim2.new(
		START_POS.X.Scale,
		START_POS.X.Offset + delta.X,
		START_POS.Y.Scale,
		START_POS.Y.Offset + delta.Y
	)
	TweenService:Create(Main, TweenInfo.new(DRAG_SPEED, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = position}):Play() -- Variant 1
	--TweenService:Create(Main, TweenInfo.new(DRAG_SPEED, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {Position = position}):Play() -- Variant 2
	--TweenService:Create(Main, TweenInfo.new(DRAG_SPEED, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = position}):Play() -- Variant 3
end

Drag.InputBegan:Connect(function(input)
	if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then 
		DRAG_TOGGLE = true
		DRAG_START = input.Position
		START_POS = Main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				DRAG_TOGGLE = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		if DRAG_TOGGLE then
			updateInput(input)
		end 
	end
end)
-- Drag stuff yeah END

UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.RightControl then
		if not animating then
			if Main.Visible then
				CloseUi()
			else
				OpenUi()
			end
		end
	end
end)
-- Hide AND Close Hub Ui stuff yeah END

local IsThisTabFirstToBeCreated = true
local CurrentAnimatedTab = nil
function HubLibrary:CreateWindow(Settings)
    if HubLibrary.Theme[Settings.Theme] then 
        SelectedTheme = HubLibrary.Theme[Settings.Theme]
    end

    const success, result = pcall(function()
        return Settings.ToggleUIKeybind.EnumType == Enum.KeyCode
    end)
    
    if success and result then
        ToggleUiKey = result
    end

    -- Window
    const Window = {}

    function Window:CreateTab(Name, img)
        local TabObj = TabTemplates:FindFirstChild("Template"):Clone()
        TabObj.Parent = TabList
        TabObj.Name = Name
        TabObj.Title.Text = Name
        TabObj.Visible = true

		local CanvasList = ElementsTemplates:FindFirstChild("ExampleTabList"):Clone()
		CanvasList.Name = Name.."TabList"
		CanvasList.Visible = false
		CanvasList.Parent = Elements
		if IsThisTabFirstToBeCreated == true then
			IsThisTabFirstToBeCreated = false
			CanvasList.Visible = true
		end
			

		local List = CanvasList.List


        -- Tab
        const Tab = {}

		-- Tab Switched
		TabObj.MouseButton1Click:Connect(function()
			pcall(function()
				CurrentAnimatedTab = CanvasList
				for _, elem in Elements:GetChildren() do
					task.spawn(function()
						if elem:IsA("CanvasGroup") then
							if elem.Name == CanvasList.Name and (elem.Visible == true or CurrentAnimatedTab == elem)  then
							else
								TweenService:Create(elem, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupColor3 = Color3.fromRGB(0,0,0)}):Play()
								const waittween = TweenService:Create(elem, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupTransparency = 1})
								waittween:Play()
								waittween.Completed:Wait()
								elem.Visible = false
							end
						end
					end)
				end
				task.wait(0.3)
				CanvasList.Visible = true
				TweenService:Create(CanvasList, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupColor3 = Color3.fromRGB(255,255,255)}):Play()
				const waittween = TweenService:Create(CanvasList, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupTransparency = 0})
				waittween:Play()
				waittween.Completed:Wait()
			end)
		end)

        -- Toggle
        function Tab:CreateToggle(ToggleSettings)
            local ToggleValue = {}
            -- Doing this, so if ToggleSettings.CurrentValue is alredy True, it will execute code inside Callback func
			if ToggleSettings.CurrentValue == true then
				print("THIS IS TEST! "..ToggleSettings.CurrentValue)
	            const success, response = pcall(function() 
	                const anothercall = task.spawn(function() ToggleSettings.Callback(ToggleSettings.CurrentValue) end)
	                table.insert(CurrentlyRunningStuff, anothercall) -- PLEASE remember and ADD a feature in setting that lets you disable currently running functions if they were running but plr setted toggle val to false
	            end)
			end

            local Toggle = ElementsTemplates:FindFirstChild("Toggle"):Clone()
            Toggle.Parent = List
            Toggle.Name = ToggleSettings.Name
            Toggle.Title.Text = ToggleSettings.Name
            Toggle.Visible = true

            -- Stuff for Animating
            const ToggleModel = Toggle.ToggleModel
            const ball = ToggleModel.Frame
            const ToggleGreenBack = ToggleModel.ToggleGreenBack
            const BtnActivate = ToggleModel.BtnActivate
            const folder = ToggleGreenBack.Folder
            const t = TweenService
            const function AnimateToBlack()
                for _, v in folder:GetChildren() do
                    task.delay(0.05, function() v.Visible = true end)
                end

                const ballpos = UDim2.new(0.03, 0,0.071, 0)
                ToggleGreenBack.UIGradient.Enabled = false
                t:Create(ball, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {Position = ballpos}):Play()
                t:Create(ball.Shadow, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(21,21,21)}):Play()
                t:Create(ball.Shadow, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {Transparency = 0}):Play()
                t:Create(ToggleModel, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {Transparency = 1}):Play()
                t:Create(ToggleGreenBack, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {Transparency = 0}):Play()
                t:Create(ToggleGreenBack, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(34,34,34)}):Play()
            end

            const function AnimateToGreen()
            	for _, v in folder:GetChildren() do
                    task.delay(0.07, function() v.Visible = false end)
                end
                const ballpos = UDim2.new(0.56, 0,0.071, 0)--0.4, 0,0.857, 0 for a joke
                ToggleGreenBack.UIGradient.Enabled = true
                t:Create(ball, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {Position = ballpos}):Play()
                t:Create(ball.Shadow, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(149, 229, 125)}):Play()
                t:Create(ball.Shadow, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {Transparency = 0.69}):Play()
                t:Create(ToggleModel, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {Transparency = 0}):Play()
                t:Create(ToggleGreenBack, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {Transparency = 0.35}):Play()
                t:Create(ToggleGreenBack, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(255,255,255)}):Play()
            end

            if ToggleSettings.CurrentValue == true then
                AnimateToGreen()
            else
                AnimateToBlack()
            end

            BtnActivate.MouseButton1Click:Connect(function()
                if ToggleSettings.CurrentValue == true then
                    ToggleSettings.CurrentValue = false
                    AnimateToBlack()
                else 
                    ToggleSettings.CurrentValue = true
                    AnimateToGreen()
                end

                const Success, Response = pcall(function()

					--if debugX then warn('Running toggle \''..ToggleSettings.Name..'\' (Interact)') end
                    const call = task.spawn(function() ToggleSettings.Callback(ToggleSettings.CurrentValue) end)
                    table.insert(CurrentlyRunningStuff, call)
				    end)
            end)

            return ToggleSettings
        end

        -- Slider
        function Tab:CreateSlider(SliderSettings)
            local SliderValue = {}

            local Slider = ElementsTemplates:FindFirstChild("Slider"):Clone()
            Slider.Parent = List
			Slider.Name = SliderSettings.Name
			Slider.Title.Text = SliderSettings.Name
			Slider.Visible = true

            const Canvas = Slider.Frame.CanvasGroup
            local Sliderbar = Canvas.sliderbar
            local Sliderbtn = Slider.Frame.sliderbtn
            local value = Sliderbtn.value

            local ClickSound = Instance.new("Sound")
            ClickSound.Name = "SliderTickSound"
            ClickSound.SoundId = "rbxassetid://10066931761" 
            ClickSound.Volume = 0.5
            ClickSound.Pitch = 1.2
            ClickSound.Parent = game:GetService("SoundService")

            const function updateSlider(percentage, playSound)
                percentage = math.clamp(percentage,0,1)
                
                local targetPosition = UDim2.new(percentage-1,0,0,0)
                const MinValue = SliderSettings.Range[1]
                const MaxValue = SliderSettings.Range[2]
                const Increment = SliderSettings.Increment
                local rawValue = MinValue + (MaxValue - MinValue) * percentage

                local snappedValue = math.round(rawValue / Increment) * Increment

                snappedValue = math.clamp(snappedValue, MinValue, MaxValue)

                local snappedPercentage = (snappedValue - MinValue) / (MaxValue - MinValue)
                
                TweenService:Create(Sliderbar, TweenInfo.new(0.05, Enum.EasingStyle.Quint), {Position = targetPosition}):Play()
                Sliderbtn.Position = UDim2.new(percentage,0,0.5,0)
                --local currentFOV = math.round(MIN_FOV + (MAX_FOV - MIN_FOV) * percentage)
                value.Text = tostring(tonumber(string.format("%.2f", snappedValue)))
                if playSound and snappedValue ~= SliderSettings.CurrentValue then
                    local Success, Response = pcall(function()
						SliderSettings.Callback(snappedValue)
					end)
                    local e_sound = ClickSound:Clone()
                    e_sound.Parent = game:GetService("SoundService")
                    e_sound:Play()
                    game:GetService("Debris"):AddItem(e_sound, 1)
                    SliderSettings.CurrentValue = snappedValue
                end
            end

            const function SetSliderValue(targetValue, shouldPlaySound)
                const MinValue = SliderSettings.Range[1]
                const MaxValue = SliderSettings.Range[2]
                const calculatedPercentage = (targetValue - MinValue) / (MaxValue - MinValue)
                updateSlider(calculatedPercentage, shouldPlaySound)
            end

            SetSliderValue(SliderSettings.CurrentValue, false)

            local isDragging = false
            const function startDrag(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then --and not checkcaller()
                    isDragging = true
                end
            end

            Canvas.ignore.InputBegan:Connect(startDrag)
            Slider.Frame.sliderbtn.InputBegan:Connect(startDrag)

            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    isDragging = false
                end
            end)

            UserInputService.InputChanged:Connect(function(input)
                if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then --and not checkcaller()
                    local sliderWidth = Canvas.ignore.AbsoluteSize.X
                    local mouseX = input.Position.X - Canvas.ignore.AbsolutePosition.X
                    local newPercentage = mouseX / sliderWidth

                    updateSlider(newPercentage, true)
                end
            end)

            return SliderSettings
        end

        return Tab
    end

    return Window
end

return HubLibrary
