const Types = require("@s/types")
const State = require("@s/state")
const Config = require("@s/core/config")
const StateConfig = Config.State

const Services = require("@s/services")
const CoreGui = Services.CoreGui
const TweenService = Services.TweenService
const UserInputService = Services.UserInputService
const WaitWhile = Services.WaitWhile
const Player = Services.LocalPlayer

const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")
const StateListeners = require("@s/listeners/state")
const Hooks = StateListeners.List
const Items = StateListeners.Items

const Locale = require("@s/locale/ru")
const Format = require("@s/utils/format")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
const AddListLayout = Utils.AddListLayout

const CreateBarButton = require("@s/library/elements/button_bar")
const CreateNotification = require("@s/library/features/notification")
const CreateConsole = require("@s/library/features/console")
const CreateSearch = require("@s/library/features/search")

const SetupWindow = require("@s/library/elements/window")
const RenderSchema = require("@s/library/render_schema")

const function random_screen_name(): string
	const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789"
	local result = "UI_"
	for _ = 1, 8 do
		const index = math.random(1, #chars)
		result ..= string.sub(chars, index, index)
	end
	return result
end

const function parse_background(value: any): Color3?
	if type(value) ~= "string" then
		return nil
	end

	const text = string.match(value, "^%s*(.-)%s*$") or ""
	if text == "" then
		return nil
	end

	if string.sub(text, 1, 1) == "#" then
		const ok, color = pcall(Color3.fromHex, text)
		if ok then
			return color
		end
		return nil
	end

	local r, g, b = string.match(text, "^(%d+),%s*(%d+),%s*(%d+)$")
	if not r then
		r, g, b = string.match(text, "^(%d+)%s+(%d+)%s+(%d+)$")
	end

	if r and g and b then
		const rn, gn, bn = tonumber(r), tonumber(g), tonumber(b)
		if rn and gn and bn and rn <= 255 and gn <= 255 and bn <= 255 then
			return Color3.fromRGB(rn, gn, bn)
		end
	end

	return nil
end

return function(title_text: string): Types.UI
	if _G.atlas then
		_G.atlas:Destroy()

		WaitWhile(function()
			return _G.atlas ~= nil
		end, 3)
	end

	const screen = Instance.new("ScreenGui")
	screen.Name = random_screen_name()
	screen.DisplayOrder = -1
	screen.ResetOnSpawn = false
	screen.ScreenInsets = Enum.ScreenInsets.None
	screen.Parent = if not _G.dev and gethui then gethui() else CoreGui
	_G.atlas = screen

	const desktop = screen.AbsoluteSize.X >= 850 and screen.AbsoluteSize.Y >= 500
	State.Desktop = desktop

	const initial_size = if desktop then Vector2.new(780, 440) else Vector2.new(470, 300)
	const minimum_size = Vector2.new(450, 280)
	const tabs: { Types.Tab? } = {}

	export type UIMainFrame = Frame & {
		read Bar: Types.BarInstance,
	}

	const main = Instance.new("Frame") :: UIMainFrame
	main.Active = true
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.Position = UDim2.fromScale(0.5, 0.5)
	main.BackgroundColor3 = Utils.BackgroundColor
	main.BorderSizePixel = 0
	main.ClipsDescendants = true
	AddCorner(main, 6)
	Utils.AddStroke(main, Color3.fromRGB(36, 42, 58), 1)
	main.Parent = screen

	const tabs_frame = Instance.new("Frame")
	tabs_frame.Name = "Tabs"
	tabs_frame.BackgroundColor3 = Utils.TabsBackColor
	tabs_frame.BorderSizePixel = 0
	tabs_frame.Position = UDim2.fromOffset(0, 34)
	tabs_frame.Size = UDim2.new(0, 104, 1, -34)
	AddCorner(tabs_frame, 5)
	tabs_frame.Parent = main

	const tab_buttons = Instance.new("ScrollingFrame")
	tab_buttons.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tab_buttons.BackgroundTransparency = 1
	tab_buttons.BorderSizePixel = 0
	tab_buttons.CanvasSize = UDim2.new()
	tab_buttons.ScrollBarThickness = 0
	tab_buttons.ScrollingDirection = Enum.ScrollingDirection.Y
	tab_buttons.Position = UDim2.fromOffset(6, 6)
	tab_buttons.Size = UDim2.new(1, -6, 1, -12)
	AddPadding(tab_buttons, { Right = 10, Bottom = 10 })
	AddListLayout(tab_buttons, 5)
	tab_buttons.Parent = tabs_frame

	const function update_layout_mode(size: Vector2)
		const new_desktop = size.X >= 700 and size.Y >= 350

		if new_desktop ~= State.Desktop then
			State.Desktop = new_desktop

			const selected = State.SelectedTab
			const tab = if selected then tabs[selected.Index] else nil

			if tab then
				tab.SetLayout(new_desktop)
			end
		end
	end

	const window = SetupWindow(main, title_text, screen, initial_size, minimum_size, {
		OnSizeChanged = update_layout_mode,
		PreviewDrag = true,
	})

	const title_bar = window.Bar
	const title_label = title_bar.TextLabel

	const function SetTitle(value: string?)
		--%S is non whitespace
		const custom_title = if value and value:match("%S") then value else nil
		title_label.Text = Locale.t(custom_title or title_text)
	end

	do -- UI Scale
		const ui_scale = Instance.new("UIScale")
		ui_scale.Scale = 1
		ui_scale.Parent = main

		const function update_ui_scale()
			const user = tonumber(StateConfig.ui_scale) or 100
			const viewport = screen.AbsoluteSize
			const fit = math.clamp(math.min(viewport.X / 560, viewport.Y / 420), 0.7, 1)
			const auto = if State.Desktop then 1 else fit
			const target = math.clamp((user / 100) * auto, 0.5, 1.6)

			TweenService:Create(ui_scale, Utils.Tween16, { Scale = target }):Play()
		end

		update_ui_scale()
		Config.Subscribe("ui_scale", update_ui_scale)
		screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			task.defer(update_ui_scale)
		end)
	end

	do -- Background color
		const function apply_background(value: any)
			const color = parse_background(value)
			if color then
				main.BackgroundColor3 = color
			end
		end

		apply_background(StateConfig.window_background)
		Config.Subscribe("window_background", apply_background)
	end

	State.Notify = CreateNotification(screen)
	local search: Types.Search?

	do -- Dashboard
		const dashboard = Instance.new("Frame")
		dashboard.Name = "Dashboard"
		dashboard.BackgroundColor3 = Utils.FolderColor
		dashboard.BorderSizePixel = 0
		dashboard.Position = UDim2.fromOffset(110, 38)
		dashboard.Size = UDim2.new(1, -118, 0, 26)
		AddCorner(dashboard, 5)
		Utils.AddStroke(dashboard, Color3.fromRGB(38, 44, 60), 1)
		dashboard.Parent = main

		const dashboard_label = Instance.new("TextLabel")
		dashboard_label.BackgroundTransparency = 1
		dashboard_label.Font = Enum.Font.GothamMedium
		dashboard_label.TextColor3 = Color3.fromRGB(214, 224, 240)
		dashboard_label.TextSize = 12
		dashboard_label.TextXAlignment = Enum.TextXAlignment.Left
		dashboard_label.TextTruncate = Enum.TextTruncate.AtEnd
		dashboard_label.Text = ""
		dashboard_label.Position = UDim2.fromOffset(10, 0)
		dashboard_label.Size = UDim2.new(1, -94, 1, 0)
		dashboard_label.Parent = dashboard

		const pause_button = Instance.new("TextButton")
		pause_button.AutoButtonColor = false
		pause_button.BackgroundColor3 = Utils.MainColor()
		pause_button.BorderSizePixel = 0
		pause_button.Font = Enum.Font.GothamBold
		pause_button.TextColor3 = Color3.new(1, 1, 1)
		pause_button.TextSize = 12
		pause_button.Text = "Пауза"
		pause_button.Position = UDim2.new(1, -74, 0, 3)
		pause_button.Size = UDim2.fromOffset(68, 20)
		AddCorner(pause_button, 5)
		Utils.AddStroke(pause_button, Color3.fromRGB(90, 105, 135), 1)
		pause_button.Parent = dashboard

		pause_button.Activated:Connect(function()
			Config.Set("autofarm", StateConfig.autofarm ~= true)
		end)

		const function refresh_pause_button()
			const active = StateConfig.autofarm == true
			pause_button.Text = if active then "Пауза" else "Старт"
			pause_button.BackgroundColor3 = if active then Utils.MainColor() else Utils.ObjectColor
		end

		refresh_pause_button()

		const function get_anomaly_status(): string
			const ok, text = pcall(function()
				for _, data in Items.FieldAnomaly do
					if type(data) == "table" and data.Name then
						return tostring(data.Name)
					end
				end
				return nil
			end)
			return if ok and text then Locale.t(text) else "нет"
		end

		const function get_backpack(): string
			const ok, text = pcall(function()
				const stats = Player.CoreStats
				const capacity = stats.Capacity.Value
				if capacity <= 0 then
					return "—"
				end
				const percent = math.clamp(math.floor(stats.Pollen.Value / capacity * 100), 0, 100)
				return `{percent}%`
			end)
			return if ok and text then text else "—"
		end

		const function get_honey_per_hour(): string
			const ok, text = pcall(function()
				const snapshot = (State :: any).Stats
				if type(snapshot) == "table" and type(snapshot.HoneyPerHour) == "number" then
					return Format.FormatNum(snapshot.HoneyPerHour)
				end
				return "0"
			end)
			return if ok and text then text else "0"
		end

		const function get_task(): string
			const task = State.Task1 or State.Task2
			if task and task.Name then
				return Locale.t(tostring(task.Name))
			end
			return if StateConfig.autofarm == true then "Ожидание" else "Пауза"
		end

		const function update_dashboard()
			const field = State.FarmingFieldName or State.FieldName
			dashboard_label.Text = table.concat({
				`Задача: {get_task()}`,
				`Поле: {if field then Locale.t(field) else "—"}`,
				`Рюкзак: {get_backpack()}`,
				`Мёд/ч: {get_honey_per_hour()}`,
				`Аномалия: {get_anomaly_status()}`,
			}, "  |  ")
			refresh_pause_button()
		end

		update_dashboard()
		Config.Subscribe("autofarm", refresh_pause_button)

		Tasks.Add("dashboard", function()
			while screen.Parent do
				const ok, err = pcall(update_dashboard)
				if not ok then
					warn(`[Atlas 1.3 RU] dashboard: {err}`)
				end
				task.wait(0.25)
			end
		end)
	end

	do -- Mobile toggle mini button
		const mini = Instance.new("TextButton")
		mini.Name = "MiniButton"
		mini.AutoButtonColor = false
		mini.BackgroundColor3 = Utils.FolderColor
		mini.BorderSizePixel = 0
		mini.Text = ""
		mini.Size = UDim2.fromOffset(124, 34)
		mini.Position = UDim2.fromOffset(16, 96)
		mini.Visible = false
		mini.Parent = screen
		AddCorner(mini, 8)
		Utils.AddStroke(mini, Utils.MainColor(), 1)

		const dot = Instance.new("Frame")
		dot.Name = "Status"
		dot.BackgroundColor3 = Color3.fromRGB(245, 200, 80)
		dot.BorderSizePixel = 0
		dot.Position = UDim2.fromOffset(10, 12)
		dot.Size = UDim2.fromOffset(10, 10)
		AddCorner(dot, 999)
		dot.Parent = mini

		const label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Font = Enum.Font.GothamBold
		label.TextColor3 = Color3.fromRGB(235, 242, 255)
		label.TextSize = 13
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = "Atlas 1.3"
		label.Position = UDim2.fromOffset(27, 0)
		label.Size = UDim2.new(1, -35, 1, 0)
		label.Parent = mini

		const drag = Instance.new("UIDragDetector")
		drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		drag.Parent = mini

		local drag_start, position_start
		drag.DragStart:Connect(function(position: Vector2)
			drag_start = position
			position_start = mini.Position
		end)
		drag.DragContinue:Connect(function(position: Vector2)
			if drag_start and position_start then
				const delta = position - drag_start
				mini.Position = position_start + UDim2.fromOffset(delta.X, delta.Y)
			end
		end)
		drag.DragEnd:Connect(function()
			drag_start = nil
			position_start = nil
		end)

		const function update_mini()
			mini.Visible = (not main.Visible) or StateConfig.mobile_toggle == true
			const active = State.Active and StateConfig.autofarm == true
			dot.BackgroundColor3 = if active then Color3.fromRGB(70, 220, 140) else Color3.fromRGB(245, 200, 80)
			dot.Visible = true
		end

		mini.Activated:Connect(function()
			main.Visible = not main.Visible
			update_mini()
		end)

		main:GetPropertyChangedSignal("Visible"):Connect(update_mini)
		Config.Subscribe("mobile_toggle", update_mini)
		Config.Subscribe("autofarm", update_mini)
		Config.Subscribe("start_minimized", function(value)
			if value == true and StateConfig.mobile_toggle == true then
				main.Visible = false
			end
			update_mini()
		end)

		if StateConfig.start_minimized == true and StateConfig.mobile_toggle == true then
			main.Visible = false
		end

		update_mini()

		Tasks.Add("mini_status", function()
			while screen.Parent do
				const ok, err = pcall(update_mini)
				if not ok then
					warn(`[Atlas 1.3 RU] mini: {err}`)
				end
				task.wait(0.5)
			end
		end)
	end

	const console = CreateConsole(screen, main)
	const console_btn = CreateBarButton(title_bar, "Console", UDim2.new(1, -170, 0, 5))
	console_btn.Activated:Connect(console.Toggle)
	State.Console = console

	-- stylua: ignore
	Listeners.Add("keybinds", UserInputService.InputBegan:Connect(function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Semicolon then
			if UserInputService:GetFocusedTextBox() then
				return
			end

			main.Visible = not main.Visible
			return
		end

		if search then
			if input.KeyCode == Enum.KeyCode.Escape and search.IsOpen() then
				search.Close()
				return
			end

			if input.KeyCode == Enum.KeyCode.F and (
				UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
				or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
			) then
				const focused = UserInputService:GetFocusedTextBox()
				if not focused or focused == search.TextBox then
					main.Visible = true
					window.SetCollapsed(false)
					search.Toggle()
				end
			end
		end
	end))

	screen.Destroying:Connect(function()
		State.Active = false
		Listeners.DisconnectAll()
		Tasks.CancelAll()

		pcall(function()
			require("@s/features/init").Cleanup()
		end)

		if _G.dev then
			require("@s/movement/pathfinding/draw_route").Destroy()
		end

		const gyro = State.Gyro
		const root = State.Root

		if gyro then
			gyro:Destroy()
			State.Gyro = nil
		end

		WaitWhile(function()
			return root.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

		for hook in Hooks do
			restorefunction(hook)
		end

		if _G.atlas == screen then
			_G.atlas = nil
		end
	end)

	export type UI = {
		read Screen: ScreenGui,
		read Main: UIMainFrame,
		read TabButtons: ScrollingFrame,
		read Tabs: { Types.Tab? },
		read SetTitle: (string?) -> (),
		read Load: (self: UI, schema: Types.Schema) -> (),
	}

	const Load: index<UI, "Load"> = function(self, schema)
		search = CreateSearch(self)
		const search_btn = CreateBarButton(title_bar, "Search", UDim2.new(1, -102, 0, 5))
		search_btn.Activated:Connect(search.Toggle)

		const search_items = RenderSchema(self, schema)
		search.SetItems(search_items)
	end

	return {
		Screen = screen,
		Main = main,
		TabButtons = tab_buttons,
		Tabs = tabs,

		SetTitle = SetTitle,
		Load = Load,
	}
end
