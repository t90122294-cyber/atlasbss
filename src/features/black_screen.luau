const Config = require("@s/core/config")
const StateConfig = Config.State
const Services = require("@s/services")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const CoreGui = Services.CoreGui
const StarterGui = Services.StarterGui

local overlay: ScreenGui? = nil
local is_enabled = false
local syncing = false
local Set: (enabled: boolean) -> ()

const function random_name(): string
	const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789"
	local result = "View_"
	for _ = 1, 6 do
		const index = math.random(1, #chars)
		result ..= string.sub(chars, index, index)
	end
	return result
end

const function parent_gui(): Instance
	if not _G.dev and type(gethui) == "function" then
		const ok, result = pcall(gethui)
		if ok and result then
			return result
		end
	end
	return CoreGui
end

const function set_3d_rendering(enabled: boolean)
	pcall(function()
		(StarterGui :: any):Set3dRenderingEnabled(enabled)
	end)
end

const function create_overlay(): ScreenGui
	const gui = Instance.new("ScreenGui")
	gui.Name = random_name()
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000000
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = parent_gui()

	const background = Instance.new("Frame")
	background.Name = "Background"
	background.BackgroundColor3 = Color3.new(0, 0, 0)
	background.BorderSizePixel = 0
	background.Size = UDim2.fromScale(1, 1)
	background.Active = true
	background.Parent = gui

	const panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Active = true
	panel.BackgroundColor3 = Utils.FolderColor
	panel.BorderSizePixel = 0
	panel.Position = UDim2.new(0.5, -112, 0, 22)
	panel.Size = UDim2.fromOffset(224, 58)
	AddCorner(panel, 10)
	Utils.AddStroke(panel, Utils.MainColor(), 1)
	panel.Parent = gui

	const label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamMedium
	label.TextColor3 = Color3.fromRGB(220, 230, 245)
	label.TextSize = 13
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = "3D-рендер отключён"
	label.Position = UDim2.fromOffset(14, 8)
	label.Size = UDim2.new(1, -28, 0, 18)
	label.Parent = panel

	const button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.BackgroundColor3 = Utils.MainColor()
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextSize = 13
	button.Text = "Вернуть 3D"
	button.Position = UDim2.fromOffset(14, 28)
	button.Size = UDim2.new(1, -28, 0, 24)
	AddCorner(button, 6)
	Utils.AddStroke(button, Color3.fromRGB(110, 160, 210), 1)
	button.Parent = panel

	button.Activated:Connect(function()
		Set(false)
	end)

	do -- Drag panel
		const drag = Instance.new("UIDragDetector")
		drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		drag.Parent = panel

		local drag_start, position_start
		drag.DragStart:Connect(function(position: Vector2)
			drag_start = position
			position_start = panel.Position
		end)
		drag.DragContinue:Connect(function(position: Vector2)
			if drag_start and position_start then
				const delta = position - drag_start
				panel.Position = position_start + UDim2.fromOffset(delta.X, delta.Y)
			end
		end)
		drag.DragEnd:Connect(function()
			drag_start = nil
			position_start = nil
		end)
	end

	return gui
end

const function destroy_overlay()
	if overlay then
		const gui = overlay
		overlay = nil
		pcall(function()
			gui:Destroy()
		end)
	end
end

const function apply_state(enabled: boolean)
	if enabled then
		set_3d_rendering(false)
		if not overlay or not overlay.Parent then
			overlay = create_overlay()
		else
			overlay.Enabled = true
		end
		is_enabled = true
	else
		set_3d_rendering(true)
		destroy_overlay()
		is_enabled = false
	end
end

const function sync_config(enabled: boolean)
	if StateConfig.hide_3d_rendering == enabled or Config.Defaults.hide_3d_rendering == nil then
		return
	end
	pcall(function()
		Config.Set("hide_3d_rendering", enabled)
	end)
end

Set = function(enabled: boolean)
	enabled = enabled == true
	if syncing then
		return
	end

	syncing = true
	const ok, err = pcall(function()
		apply_state(enabled)
		sync_config(enabled)
	end)
	syncing = false

	if not ok then
		warn(`[Atlas 1.3 RU] black_screen: {err}`)
	end
end

const function Cleanup()
	set_3d_rendering(true)
	destroy_overlay()
	is_enabled = false
end

const function Start()
	if StateConfig.hide_3d_rendering == true then
		Set(true)
	end
end

return {
	Set = Set,
	Start = Start,
	Cleanup = Cleanup,
	IsEnabled = function(): boolean
		return is_enabled
	end,
}
