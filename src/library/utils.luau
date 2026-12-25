const INDICATOR = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const SETTINGS_ICON = "rbxassetid://10734950309"
const INDENT_ICON = "rbxassetid://10709812485"

local MAIN_COLOR = Color3.fromRGB(70, 185, 255)
const ORIGINAL_COLOR = MAIN_COLOR

const BACKGROUND_COLOR = Color3.fromRGB(16, 18, 25)
const MODAL_BACKGROUND_COLOR = Color3.fromRGB(20, 23, 32)
const TABS_BACK_COLOR = Color3.fromRGB(20, 23, 32)
const MODAL_TABS_BACK_COLOR = Color3.fromRGB(24, 27, 37)
const FOLDER_COLOR = Color3.fromRGB(24, 27, 37)
const OBJECT_COLOR = Color3.fromRGB(32, 36, 48)
const OBJECT_LIGHT_COLOR = Color3.fromRGB(45, 50, 66)
const STROKE_COLOR = Color3.fromRGB(42, 48, 64)

const function AddCorner(parent: Instance, radius: number)
	const corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = parent
	return corner
end

const function AddStroke(parent: Instance, color: Color3?, thickness: number?): UIStroke
	const stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Color = color or STROKE_COLOR
	stroke.Thickness = thickness or 1
	stroke.Parent = parent
	return stroke
end

const function AddListLayout(parent: Instance, padding: number)
	const layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, padding)
	layout.Parent = parent
	return layout
end

export type PaddingValues = {
	Top: number?,
	Bottom: number?,
	Left: number?,
	Right: number?,
}

-- stylua: ignore
--- `values`: Optional `Top`, `Bottom`, `Left` and `Right` offsets in pixels.
const function AddPadding(parent: Instance, values: PaddingValues)
	const padding = Instance.new("UIPadding")
	if values.Top then    padding.PaddingTop = UDim.new(0, values.Top) end
	if values.Bottom then padding.PaddingBottom = UDim.new(0, values.Bottom) end
	if values.Left then   padding.PaddingLeft = UDim.new(0, values.Left) end
	if values.Right then  padding.PaddingRight = UDim.new(0, values.Right) end
	padding.Parent = parent
	return padding
end

-- stylua: ignore
const function CenteredPosition(viewport: Vector2, size: Vector2): UDim2
	return UDim2.fromOffset(
		math.max(8, (viewport.X - size.X) / 2),
		math.max(8, (viewport.Y - size.Y) / 2)
	)
end

const accent_backgrounds: {
	[GuiObject]: boolean?,
} = setmetatable({}, { __mode = "k" })

const function BindMainColor(instance: GuiObject)
	instance.BackgroundColor3 = MAIN_COLOR
	accent_backgrounds[instance] = true

	instance.Destroying:Once(function()
		accent_backgrounds[instance] = nil
	end)
end

const function SetMainColor(color: Color3)
	if color ~= MAIN_COLOR then
		MAIN_COLOR = color

		for instance in accent_backgrounds do
			instance.BackgroundColor3 = color
		end
	end
end

return {
	Indicator = INDICATOR,
	SettingsIcon = SETTINGS_ICON,
	IndentIcon = INDENT_ICON,

	OriginalColor = ORIGINAL_COLOR,
	BackgroundColor = BACKGROUND_COLOR,
	ModalBackgroundColor = MODAL_BACKGROUND_COLOR,
	TabsBackColor = TABS_BACK_COLOR,
	ModalTabsBackColor = MODAL_TABS_BACK_COLOR,
	FolderColor = FOLDER_COLOR,
	ObjectColor = OBJECT_COLOR,
	ObjectLightColor = OBJECT_LIGHT_COLOR,
	StrokeColor = STROKE_COLOR,

	MainColor = function()
		return MAIN_COLOR
	end,

	SetMainColor = SetMainColor,
	BindMainColor = BindMainColor,

	AddCorner = AddCorner,
	AddStroke = AddStroke,
	AddListLayout = AddListLayout,
	AddPadding = AddPadding,
	CenteredPosition = CenteredPosition,

	Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
