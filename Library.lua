local cloneref = cloneref or function(object)
	return object
end

local function service(name)
	return cloneref(game:GetService(name))
end

local Players = service("Players")
local TweenService = service("TweenService")
local UserInputService = service("UserInputService")
local RunService = service("RunService")
local TextService = service("TextService")
local HttpService = service("HttpService")

local env = type(getgenv) == "function" and getgenv() or _G

local Out, InOut = Enum.EasingDirection.Out, Enum.EasingDirection.InOut
local Quint, Quad, Back, Linear =
	Enum.EasingStyle.Quint, Enum.EasingStyle.Quad, Enum.EasingStyle.Back, Enum.EasingStyle.Linear

local FONT = "rbxasset://fonts/families/SourceSansPro.json"
local REGULAR = Font.new(FONT, Enum.FontWeight.Regular)
local SEMIBOLD = Font.new(FONT, Enum.FontWeight.SemiBold)
local BOLD = Font.new(FONT, Enum.FontWeight.Bold)

local PRESS = {
	[Enum.UserInputType.MouseButton1] = true,
	[Enum.UserInputType.Touch] = true,
}

local MOVE = {
	[Enum.UserInputType.MouseMovement] = true,
	[Enum.UserInputType.Touch] = true,
}

local ROLES = {
	"Background",
	"Panel",
	"Section",
	"Row",
	"Field",
	"Button",
	"Accent",
	"Heading",
	"Tag",
	"Text",
	"SubText",
	"Scroll",
	"Good",
	"Warn",
	"Danger",
}

local THEMES = {
	Amethyst = {
		Background = "050506",
		Panel = "0B0B0E",
		Section = "121216",
		Row = "18181D",
		Field = "09090B",
		Button = "26242E",
		Accent = "C4A7FF",
		Heading = "D9C8FF",
		Tag = "8F84AE",
		Text = "F5F3FA",
		SubText = "A7A3B5",
		Good = "8FE3B0",
		Warn = "F5D084",
		Danger = "FF7D93",
		Shade = "D6C2FF",
		Scroll = "8476A8",
	},
	Frost = {
		Flat = true,
		Background = "040F1B",
		Panel = "0A1526",
		Section = "16243E",
		Row = "0C1B2F",
		Field = "050E19",
		Button = "213550",
		Accent = "63C2FF",
		Heading = "5EEAD4",
		Tag = "FDBA74",
		Text = "E8F6FF",
		SubText = "AEC2D8",
		Good = "5EEAA0",
		Warn = "FDD274",
		Danger = "FF7A85",
	},
	Midnight = {
		Background = "07070F",
		Panel = "0E0E1A",
		Section = "1B1B30",
		Row = "121222",
		Field = "08080F",
		Button = "2C2C4C",
		Accent = "8B8CFF",
		Heading = "C4B5FD",
		Tag = "F9A8D4",
		Text = "F0F0FF",
		SubText = "B4B4D2",
		Good = "6EE7B7",
		Warn = "FCD34D",
		Danger = "FB7185",
	},
	Sakura = {
		Background = "150A12",
		Panel = "1E101A",
		Section = "36202F",
		Row = "271624",
		Field = "140911",
		Button = "4B2B40",
		Accent = "FF8FC0",
		Heading = "FFC2DA",
		Tag = "FFD6A5",
		Text = "FFF1F7",
		SubText = "D3B4C5",
		Good = "8CE8B4",
		Warn = "FFD98A",
		Danger = "FF6B7F",
	},
	Emerald = {
		Background = "04120D",
		Panel = "0A1C15",
		Section = "163327",
		Row = "0D251B",
		Field = "05130D",
		Button = "1F4A38",
		Accent = "4ADE94",
		Heading = "BEF264",
		Tag = "FDE68A",
		Text = "ECFFF6",
		SubText = "A9CCBC",
		Good = "4ADE94",
		Warn = "FACC15",
		Danger = "FB7171",
	},
	Ember = {
		Background = "130A06",
		Panel = "1D110B",
		Section = "382115",
		Row = "28170F",
		Field = "120904",
		Button = "50301F",
		Accent = "FF9D5C",
		Heading = "FFD166",
		Tag = "FF8080",
		Text = "FFF4EC",
		SubText = "D6BBA9",
		Good = "9BE27A",
		Warn = "FFD166",
		Danger = "FF6B5E",
	},
	Crimson = {
		Background = "10070A",
		Panel = "1A0D11",
		Section = "331A21",
		Row = "231217",
		Field = "0F0609",
		Button = "4A242E",
		Accent = "FF5C72",
		Heading = "FFA3AE",
		Tag = "FFC48A",
		Text = "FFF0F2",
		SubText = "D1B0B6",
		Good = "7FE0A3",
		Warn = "FFCB6B",
		Danger = "FF5C5C",
	},
	Graphite = {
		Background = "0B0B0C",
		Panel = "131315",
		Section = "232327",
		Row = "18181B",
		Field = "0B0B0D",
		Button = "34343A",
		Accent = "E4E4E7",
		Heading = "A1A1AA",
		Tag = "FBBF24",
		Text = "FAFAFA",
		SubText = "B4B4BC",
		Good = "86EFAC",
		Warn = "FDE047",
		Danger = "FCA5A5",
	},
}

local THEME_ORDER = { "Amethyst", "Frost", "Midnight", "Sakura", "Emerald", "Ember", "Crimson", "Graphite" }

local PAINTED = {
	BackgroundColor3 = true,
	TextColor3 = true,
	ImageColor3 = true,
	PlaceholderColor3 = true,
	ScrollBarImageColor3 = true,
	Color = true,
}

local Library = {
	Version = "1.0.0",
	Flags = {},
	Windows = {},
	Themes = THEMES,
	ThemeName = "Amethyst",
	Theme = {},
	Scale = 1,
	Speed = 1,
	Animations = true,
	Effects = true,
	Unloaded = false,
}

local connections = {}
local unloadCallbacks = {}
local repaints = {}
local scalers = {}

local function toColor(value)
	if typeof(value) == "Color3" then
		return value
	end
	if type(value) == "string" then
		local ok, color = pcall(Color3.fromHex, value)
		return ok and color or nil
	end
	return nil
end

local function readTheme(source, into)
	for _, name in ROLES do
		into[name] = toColor(source[name]) or into[name]
	end
	return into
end

local function wearTheme(source)
	local theme = Library.Theme
	readTheme(THEMES.Amethyst, theme)
	readTheme(source, theme)
	theme.Flat = source.Flat and true or false
	theme.Scroll = toColor(source.Scroll) or theme.SubText
	theme.Shade = toColor(source.Shade) or Color3.fromRGB(196, 196, 196)
end

wearTheme(THEMES.Amethyst)

local function flat()
	return Library.Theme.Flat or not Library.Effects
end

local function glossColor()
	return flat() and ColorSequence.new(Color3.new(1, 1, 1))
		or ColorSequence.new(Library.Theme.Shade, Color3.new(1, 1, 1))
end

local function track(signal, callback)
	local connection = signal:Connect(callback)
	table.insert(connections, connection)
	return connection
end

local function call(where, callback, ...)
	if type(callback) ~= "function" then
		return
	end
	task.spawn(function(...)
		local ok, message = xpcall(callback, debug.traceback, ...)
		if not ok then
			warn(`[Yuki] {where}: {message}`)
		end
	end, ...)
end

local function tween(object, time, goal, style, direction)
	if not Library.Animations then
		for property, value in goal do
			object[property] = value
		end
		return nil
	end
	local animation =
		TweenService:Create(object, TweenInfo.new(time / Library.Speed, style or Quint, direction or Out), goal)
	animation:Play()
	return animation
end

local moving = setmetatable({}, { __mode = "k" })

local function glide(object, time, goal)
	if time then
		moving[object] = os.clock() + time / Library.Speed
		tween(object, time, goal)
	elseif moving[object] and os.clock() < moving[object] then
		tween(object, 0.01, goal)
	else
		for property, value in goal do
			object[property] = value
		end
	end
end

local function after(time, callback)
	if not Library.Animations then
		callback()
		return
	end
	task.delay(time / Library.Speed, callback)
end

local function role(object, property, name, time)
	object:SetAttribute(property, name)
	local animation = time and tween(object, time, { [property] = Library.Theme[name] })
	if animation then
		animation.Completed:Once(function(state)
			if state == Enum.PlaybackState.Completed then
				object[property] = Library.Theme[object:GetAttribute(property)]
			end
		end)
	else
		object[property] = Library.Theme[name]
	end
end

local function make(class, properties, children)
	local object = Instance.new(class)
	if object:IsA("GuiObject") then
		object.BorderSizePixel = 0
		object.BackgroundColor3 = Color3.new(1, 1, 1)
		if object:IsA("GuiButton") then
			object.AutoButtonColor = false
		end
		if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
			object.Text = ""
			object.FontFace = REGULAR
			object.TextSize = 17
			object.BackgroundTransparency = 1
		elseif object:IsA("ImageLabel") or object:IsA("ImageButton") then
			object.BackgroundTransparency = 1
		end
	end
	local parent
	for property, value in properties do
		if property == "Parent" then
			parent = value
		elseif property == "Paint" then
			for target, name in value do
				role(object, target, name)
			end
		else
			object[property] = value
		end
	end
	for _, child in children or {} do
		child.Parent = object
	end
	object.Parent = parent
	return object
end

local function corner(radius)
	return make("UICorner", { CornerRadius = UDim.new(0, radius) })
end

local function pill()
	return make("UICorner", { CornerRadius = UDim.new(1, 0) })
end

local function stroke(name, transparency, thickness)
	return make("UIStroke", {
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		Paint = { Color = name },
	})
end

local function padding(top, right, bottom, left)
	return make("UIPadding", {
		PaddingTop = UDim.new(0, top),
		PaddingRight = UDim.new(0, right),
		PaddingBottom = UDim.new(0, bottom),
		PaddingLeft = UDim.new(0, left),
	})
end

local function list(gap, direction, vertical, horizontal)
	return make("UIListLayout", {
		Padding = UDim.new(0, gap),
		FillDirection = direction or Enum.FillDirection.Vertical,
		VerticalAlignment = vertical or Enum.VerticalAlignment.Top,
		HorizontalAlignment = horizontal or Enum.HorizontalAlignment.Left,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
end

local function fadeLine(vertical)
	return make("UIGradient", {
		Rotation = vertical and 90 or 0,
		Transparency = vertical and NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.32, 0),
			NumberSequenceKeypoint.new(0.75, 0),
			NumberSequenceKeypoint.new(1, 1),
		}) or NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.52, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
	})
end

local function depth(object, property)
	if object then
		property = property or "Enabled"
		object:SetAttribute("Depth", property)
		object[property] = not flat()
	end
	return object
end

local function gloss(rotation)
	local gradient = make("UIGradient", { Rotation = rotation or 0, Color = glossColor() })
	gradient:SetAttribute("Gloss", true)
	return gradient
end

local function effect(class, properties)
	local ok, object = pcall(Instance.new, class)
	if not ok then
		return nil
	end
	for property, value in properties do
		if property == "Paint" then
			for target, name in value do
				role(object, target, name)
			end
		else
			pcall(function()
				object[property] = value
			end)
		end
	end
	return object
end

local function shadow(blur, transparency, drop, name)
	return depth(effect("UIShadow", {
		BlurRadius = UDim.new(0, blur),
		Transparency = transparency,
		Offset = UDim2.fromOffset(0, drop or 0),
		Color = Color3.new(),
		Paint = name and { Color = name } or nil,
	}))
end

local function edge(transparency)
	return depth(stroke("Text", transparency or 0.93))
end

local hasShapes, shapes = pcall(function()
	return Enum.GradientType
end)

local function radial(near, far, reach)
	if not hasShapes then
		return nil
	end
	return effect("UIGradient", {
		Type = shapes.Radial,
		Scale = reach or 1,
		Transparency = NumberSequence.new(near, far),
	})
end

local function quiet(scroll)
	local token = 0
	scroll.ScrollBarImageTransparency = 0.8
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		token += 1
		local current = token
		if Library.Animations then
			tween(scroll, 0.12, { ScrollBarImageTransparency = 0.25 }, Quad)
			task.delay(0.7, function()
				if token == current then
					tween(scroll, 0.5, { ScrollBarImageTransparency = 0.8 }, Quad)
				end
			end)
		end
	end)
	return scroll
end

local function scaler(parent)
	local object = make("UIScale", { Scale = Library.Scale, Parent = parent })
	table.insert(scalers, object)
	return object
end

local function native(pixels)
	return pixels / Library.Scale
end

local ICONS =
	[[;a-arrow-down:1:771:0;a-arrow-up:1:0:771;a-large-small:1:771:257;accessibility:1:257:771;activity:1:514:771;activity-square:1:771:514;air-vent:1:820:0;airplay:1:771:49;alarm-check:1:49:771;alarm-clock:1:257:820;alarm-clock-check:1:0:820;alarm-clock-minus:1:820:257;alarm-clock-off:1:771:306;alarm-clock-plus:1:306:771;alarm-minus:1:820:514;alarm-plus:1:771:563;alarm-smoke:1:563:771;album:1:514:820;alert-circle:1:869:0;alert-octagon:1:820:49;alert-triangle:1:771:98;align-center:1:0:869;align-center-horizontal:1:98:771;align-center-vertical:1:49:820;align-end-horizontal:1:869:257;align-end-vertical:1:820:306;align-horizontal-distribute-center:1:771:355;align-horizontal-distribute-end:1:355:771;align-horizontal-distribute-start:1:306:820;align-horizontal-justify-center:1:257:869;align-horizontal-justify-end:1:869:514;align-horizontal-justify-start:1:820:563;align-horizontal-space-around:1:771:612;align-horizontal-space-between:1:612:771;align-justify:1:563:820;align-left:1:514:869;align-right:1:918:0;align-start-horizontal:1:869:49;align-start-vertical:1:820:98;align-vertical-distribute-center:1:771:147;align-vertical-distribute-end:1:147:771;align-vertical-distribute-start:1:98:820;align-vertical-justify-center:1:49:869;align-vertical-justify-end:1:0:918;align-vertical-justify-start:1:918:257;align-vertical-space-around:1:869:306;align-vertical-space-between:1:820:355;ambulance:1:771:404;ampersand:1:404:771;ampersands:1:355:820;anchor:1:306:869;angry:1:257:918;annoyed:1:918:514;antenna:1:869:563;anvil:1:820:612;aperture:1:771:661;app-window:1:612:820;app-window-mac:1:661:771;apple:1:563:869;archive:1:918:49;archive-restore:1:514:918;archive-x:1:967:0;area-chart:1:869:98;armchair:1:820:147;arrow-big-down:1:196:771;arrow-big-down-dash:1:771:196;arrow-big-left:1:98:869;arrow-big-left-dash:1:147:820;arrow-big-right:1:0:967;arrow-big-right-dash:1:49:918;arrow-big-up:1:918:306;arrow-big-up-dash:1:967:257;arrow-down:1:967:49;arrow-down-0-1:1:869:355;arrow-down-1-0:1:820:404;arrow-down-a-z:1:771:453;arrow-down-circle:1:453:771;arrow-down-from-line:1:404:820;arrow-down-left:1:257:967;arrow-down-left-from-circle:1:355:869;arrow-down-left-square:1:306:918;arrow-down-narrow-wide:1:967:514;arrow-down-right:1:820:661;arrow-down-right-from-circle:1:918:563;arrow-down-right-square:1:869:612;arrow-down-square:1:771:710;arrow-down-to-dot:1:710:771;arrow-down-to-line:1:661:820;arrow-down-up:1:612:869;arrow-down-wide-narrow:1:563:918;arrow-down-z-a:1:514:967;arrow-left:1:98:918;arrow-left-circle:1:918:98;arrow-left-from-line:1:869:147;arrow-left-right:1:820:196;arrow-left-square:1:196:820;arrow-left-to-line:1:147:869;arrow-right:1:453:820;arrow-right-circle:1:49:967;arrow-right-from-line:1:967:306;arrow-right-left:1:918:355;arrow-right-square:1:869:404;arrow-right-to-line:1:820:453;arrow-up:1:967:355;arrow-up-0-1:1:404:869;arrow-up-1-0:1:355:918;arrow-up-a-z:1:306:967;arrow-up-circle:1:967:563;arrow-up-down:1:918:612;arrow-up-from-dot:1:869:661;arrow-up-from-line:1:820:710;arrow-up-left:1:661:869;arrow-up-left-from-circle:1:771:759;arrow-up-left-square:1:710:820;arrow-up-narrow-wide:1:612:918;arrow-up-right:1:918:147;arrow-up-right-from-circle:1:563:967;arrow-up-right-square:1:967:98;arrow-up-square:1:869:196;arrow-up-to-line:1:196:869;arrow-up-wide-narrow:1:147:918;arrow-up-z-a:1:98:967;arrows-up-from-line:1:918:404;asterisk:1:869:453;at-sign:1:453:869;atom:1:404:918;audio-lines:1:355:967;audio-waveform:1:967:612;award:1:918:661;axe:1:869:710;axis-3d:1:820:759;baby:1:771:808;backpack:1:710:869;badge:1:661:967;badge-alert:1:661:918;badge-cent:1:612:967;badge-check:1:967:147;badge-dollar-sign:1:918:196;badge-euro:1:196:918;badge-help:1:147:967;badge-indian-rupee:1:967:404;badge-info:1:918:453;badge-japanese-yen:1:453:918;badge-minus:1:404:967;badge-percent:1:967:661;badge-plus:1:918:710;badge-pound-sterling:1:869:759;badge-russian-ruble:1:820:808;badge-swiss-franc:1:771:857;badge-x:1:710:918;baggage-claim:1:967:196;ban:1:196:967;banana:1:967:453;banknote:1:453:967;bar-chart:1:967:759;bar-chart-2:1:967:710;bar-chart-3:1:918:759;bar-chart-4:1:869:808;bar-chart-big:1:820:857;bar-chart-horizontal:1:710:967;bar-chart-horizontal-big:1:771:906;barcode:1:918:808;baseline:1:869:857;bath:1:820:906;battery:1:967:857;battery-charging:1:771:955;battery-full:1:967:808;battery-low:1:918:857;battery-medium:1:869:906;battery-warning:1:820:955;beaker:1:918:906;bean:1:967:906;bean-off:1:869:955;bed:2:771:0;bed-double:1:918:955;bed-single:1:967:955;beef:2:0:771;beer:2:257:771;beer-off:2:771:257;bell:2:820:257;bell-dot:2:771:514;bell-electric:2:514:771;bell-minus:2:820:0;bell-off:2:771:49;bell-plus:2:49:771;bell-ring:2:0:820;between-horizontal-end:2:771:306;between-horizontal-start:2:306:771;between-vertical-end:2:257:820;between-vertical-start:2:820:514;bike:2:771:563;binary:2:563:771;biohazard:2:514:820;bird:2:869:0;bitcoin:2:820:49;blend:2:771:98;blinds:2:98:771;blocks:2:49:820;bluetooth:2:771:355;bluetooth-connected:2:0:869;bluetooth-off:2:869:257;bluetooth-searching:2:820:306;bold:2:355:771;bolt:2:306:820;bomb:2:257:869;bone:2:869:514;book:2:820:612;book-a:2:820:563;book-audio:2:771:612;book-check:2:612:771;book-copy:2:563:820;book-dashed:2:514:869;book-down:2:918:0;book-headphones:2:869:49;book-heart:2:820:98;book-image:2:771:147;book-key:2:147:771;book-lock:2:98:820;book-marked:2:49:869;book-minus:2:0:918;book-open:2:820:355;book-open-check:2:918:257;book-open-text:2:869:306;book-plus:2:771:404;book-text:2:404:771;book-type:2:355:820;book-up:2:257:918;book-up-2:2:306:869;book-user:2:918:514;book-x:2:869:563;bookmark:2:514:918;bookmark-check:2:771:661;bookmark-minus:2:661:771;bookmark-plus:2:612:820;bookmark-x:2:563:869;boom-box:2:967:0;bot:2:869:98;bot-message-square:2:918:49;box:2:771:196;box-select:2:820:147;boxes:2:196:771;braces:2:147:820;brackets:2:98:869;brain:2:967:257;brain-circuit:2:49:918;brain-cog:2:0:967;brick-wall:2:918:306;briefcase:2:771:453;briefcase-business:2:869:355;briefcase-medical:2:820:404;bring-to-front:2:453:771;brush:2:404:820;bug:2:257:967;bug-off:2:355:869;bug-play:2:306:918;building:2:918:563;building-2:2:967:514;bus:2:820:661;bus-front:2:869:612;cable:2:710:771;cable-car:2:771:710;cake:2:612:869;cake-slice:2:661:820;calculator:2:563:918;calendar:2:355:918;calendar-check:2:967:49;calendar-check-2:2:514:967;calendar-clock:2:918:98;calendar-days:2:869:147;calendar-fold:2:820:196;calendar-heart:2:196:820;calendar-minus:2:98:918;calendar-minus-2:2:147:869;calendar-off:2:49:967;calendar-plus:2:918:355;calendar-plus-2:2:967:306;calendar-range:2:869:404;calendar-search:2:820:453;calendar-x:2:404:869;calendar-x-2:2:453:820;camera:2:967:563;camera-off:2:306:967;candlestick-chart:2:918:612;candy:2:771:759;candy-cane:2:869:661;candy-off:2:820:710;cannabis:2:710:820;captions:2:612:918;captions-off:2:661:869;car:2:918:147;car-front:2:563:967;car-taxi-front:2:967:98;caravan:2:869:196;carrot:2:196:869;case-lower:2:147:918;case-sensitive:2:98:967;case-upper:2:967:355;cassette-tape:2:918:404;cast:2:869:453;castle:2:453:869;cat:2:404:918;cctv:2:355:967;check:2:710:869;check-check:2:967:612;check-circle:2:869:710;check-circle-2:2:918:661;check-square:2:771:808;check-square-2:2:820:759;chef-hat:2:661:918;cherry:2:612:967;chevron-down:2:196:918;chevron-down-circle:2:967:147;chevron-down-square:2:918:196;chevron-first:2:147:967;chevron-last:2:967:404;chevron-left:2:404:967;chevron-left-circle:2:918:453;chevron-left-square:2:453:918;chevron-right:2:869:759;chevron-right-circle:2:967:661;chevron-right-square:2:918:710;chevron-up:2:710:918;chevron-up-circle:2:820:808;chevron-up-square:2:771:857;chevrons-down:2:967:196;chevrons-down-up:2:661:967;chevrons-left:2:967:453;chevrons-left-right:2:196:967;chevrons-right:2:967:710;chevrons-right-left:2:453:967;chevrons-up:2:869:808;chevrons-up-down:2:918:759;chrome:2:820:857;church:2:771:906;cigarette:2:967:759;cigarette-off:2:710:967;circle:3:771:355;circle-alert:2:918:808;circle-arrow-down:2:869:857;circle-arrow-left:2:820:906;circle-arrow-out-down-left:2:771:955;circle-arrow-out-down-right:2:967:808;circle-arrow-out-up-left:2:918:857;circle-arrow-out-up-right:2:869:906;circle-arrow-right:2:820:955;circle-arrow-up:2:967:857;circle-check:2:869:955;circle-check-big:2:918:906;circle-chevron-down:2:967:906;circle-chevron-left:2:918:955;circle-chevron-right:2:967:955;circle-chevron-up:3:771:0;circle-dashed:3:0:771;circle-divide:3:771:257;circle-dollar-sign:3:257:771;circle-dot:3:514:771;circle-dot-dashed:3:771:514;circle-ellipsis:3:820:0;circle-equal:3:771:49;circle-fading-plus:3:49:771;circle-gauge:3:0:820;circle-help:3:820:257;circle-minus:3:771:306;circle-off:3:306:771;circle-parking:3:820:514;circle-parking-off:3:257:820;circle-pause:3:771:563;circle-percent:3:563:771;circle-play:3:514:820;circle-plus:3:869:0;circle-power:3:820:49;circle-slash:3:98:771;circle-slash-2:3:771:98;circle-stop:3:49:820;circle-user:3:869:257;circle-user-round:3:0:869;circle-x:3:820:306;circuit-board:3:355:771;citrus:3:306:820;clapperboard:3:257:869;clipboard:3:49:869;clipboard-check:3:869:514;clipboard-copy:3:820:563;clipboard-edit:3:771:612;clipboard-list:3:612:771;clipboard-minus:3:563:820;clipboard-paste:3:514:869;clipboard-pen:3:869:49;clipboard-pen-line:3:918:0;clipboard-plus:3:820:98;clipboard-signature:3:771:147;clipboard-type:3:147:771;clipboard-x:3:98:820;clock:3:771:661;clock-1:3:0:918;clock-10:3:918:257;clock-11:3:869:306;clock-12:3:820:355;clock-2:3:771:404;clock-3:3:404:771;clock-4:3:355:820;clock-5:3:306:869;clock-6:3:257:918;clock-7:3:918:514;clock-8:3:869:563;clock-9:3:820:612;cloud:3:918:306;cloud-cog:3:661:771;cloud-download:3:612:820;cloud-drizzle:3:563:869;cloud-fog:3:514:918;cloud-hail:3:967:0;cloud-lightning:3:918:49;cloud-moon:3:820:147;cloud-moon-rain:3:869:98;cloud-off:3:771:196;cloud-rain:3:147:820;cloud-rain-wind:3:196:771;cloud-snow:3:98:869;cloud-sun:3:0:967;cloud-sun-rain:3:49:918;cloud-upload:3:967:257;cloudy:3:869:355;clover:3:820:404;club:3:771:453;code:3:355:869;code-2:3:453:771;code-xml:3:404:820;codepen:3:306:918;codesandbox:3:257:967;coffee:3:967:514;cog:3:918:563;coins:3:869:612;columns:3:661:820;columns-2:3:820:661;columns-3:3:771:710;columns-4:3:710:771;combine:3:612:869;command:3:563:918;compass:3:514:967;component:3:967:49;computer:3:918:98;concierge-bell:3:869:147;cone:3:820:196;construction:3:196:820;contact:3:49:967;contact-2:3:147:869;contact-round:3:98:918;container:3:967:306;contrast:3:918:355;cookie:3:869:404;cooking-pot:3:820:453;copy:3:918:612;copy-check:3:453:820;copy-minus:3:404:869;copy-plus:3:355:918;copy-slash:3:306:967;copy-x:3:967:563;copyleft:3:869:661;copyright:3:820:710;corner-down-left:3:771:759;corner-down-right:3:710:820;corner-left-down:3:661:869;corner-left-up:3:612:918;corner-right-down:3:563:967;corner-right-up:3:967:98;corner-up-left:3:918:147;corner-up-right:3:869:196;cpu:3:196:869;creative-commons:3:147:918;credit-card:3:98:967;croissant:3:967:355;crop:3:918:404;cross:3:869:453;crosshair:3:453:869;crown:3:404:918;cuboid:3:355:967;cup-soda:3:967:612;currency:3:918:661;cylinder:3:869:710;database:3:710:869;database-backup:3:820:759;database-zap:3:771:808;delete:3:661:918;dessert:3:612:967;diameter:3:967:147;diamond:3:196:918;diamond-percent:3:918:196;dice-1:3:147:967;dice-2:3:967:404;dice-3:3:918:453;dice-4:3:453:918;dice-5:3:404:967;dice-6:3:967:661;dices:3:918:710;diff:3:869:759;disc:3:661:967;disc-2:3:820:808;disc-3:3:771:857;disc-album:3:710:918;divide:3:967:453;divide-circle:3:967:196;divide-square:3:196:967;dna:3:967:710;dna-off:3:453:967;dock:3:918:759;dog:3:869:808;dollar-sign:3:820:857;donut:3:771:906;door-closed:3:710:967;door-open:3:967:759;dot:3:918:808;download:3:820:906;download-cloud:3:869:857;drafting-compass:3:771:955;drama:3:967:808;dribbble:3:918:857;drill:3:869:906;droplet:3:820:955;droplets:3:967:857;drum:3:918:906;drumstick:3:869:955;dumbbell:3:967:906;ear:3:967:955;ear-off:3:918:955;earth:4:0:771;earth-lock:4:771:0;eclipse:4:771:257;egg:4:514:771;egg-fried:4:257:771;egg-off:4:771:514;ellipsis:4:771:49;ellipsis-vertical:4:820:0;equal:4:0:820;equal-not:4:49:771;eraser:4:820:257;euro:4:771:306;expand:4:306:771;external-link:4:257:820;eye:4:771:563;eye-off:4:820:514;facebook:4:563:771;factory:4:514:820;fan:4:869:0;fast-forward:4:820:49;feather:4:771:98;fence:4:98:771;ferris-wheel:4:49:820;figma:4:0:869;file:4:820:661;file-archive:4:869:257;file-audio:4:771:355;file-audio-2:4:820:306;file-axis-3d:4:355:771;file-badge:4:257:869;file-badge-2:4:306:820;file-bar-chart:4:820:563;file-bar-chart-2:4:869:514;file-box:4:771:612;file-check:4:563:820;file-check-2:4:612:771;file-clock:4:514:869;file-code:4:869:49;file-code-2:4:918:0;file-cog:4:820:98;file-diff:4:771:147;file-digit:4:147:771;file-down:4:98:820;file-edit:4:49:869;file-heart:4:0:918;file-image:4:918:257;file-input:4:869:306;file-json:4:771:404;file-json-2:4:820:355;file-key:4:355:820;file-key-2:4:404:771;file-line-chart:4:306:869;file-lock:4:918:514;file-lock-2:4:257:918;file-minus:4:820:612;file-minus-2:4:869:563;file-music:4:771:661;file-output:4:661:771;file-pen:4:563:869;file-pen-line:4:612:820;file-pie-chart:4:514:918;file-plus:4:918:49;file-plus-2:4:967:0;file-question:4:869:98;file-scan:4:820:147;file-search:4:196:771;file-search-2:4:771:196;file-signature:4:147:820;file-sliders:4:98:869;file-spreadsheet:4:49:918;file-stack:4:0:967;file-symlink:4:967:257;file-terminal:4:918:306;file-text:4:869:355;file-type:4:771:453;file-type-2:4:820:404;file-up:4:453:771;file-video:4:355:869;file-video-2:4:404:820;file-volume:4:257:967;file-volume-2:4:306:918;file-warning:4:967:514;file-x:4:869:612;file-x-2:4:918:563;files:4:771:710;film:4:710:771;filter:4:612:869;filter-x:4:661:820;fingerprint:4:563:918;fire-extinguisher:4:514:967;fish:4:869:147;fish-off:4:967:49;fish-symbol:4:918:98;flag:4:98:918;flag-off:4:820:196;flag-triangle-left:4:196:820;flag-triangle-right:4:147:869;flame:4:967:306;flame-kindling:4:49:967;flashlight:4:869:404;flashlight-off:4:918:355;flask-conical:4:453:820;flask-conical-off:4:820:453;flask-round:4:404:869;flip-horizontal:4:306:967;flip-horizontal-2:4:355:918;flip-vertical:4:918:612;flip-vertical-2:4:967:563;flower:4:820:710;flower-2:4:869:661;focus:4:771:759;fold-horizontal:4:710:820;fold-vertical:4:661:869;folder:4:404:967;folder-archive:4:612:918;folder-check:4:563:967;folder-clock:4:967:98;folder-closed:4:918:147;folder-cog:4:869:196;folder-dot:4:196:869;folder-down:4:147:918;folder-edit:4:98:967;folder-git:4:918:404;folder-git-2:4:967:355;folder-heart:4:869:453;folder-input:4:453:869;folder-kanban:4:404:918;folder-key:4:355:967;folder-lock:4:967:612;folder-minus:4:918:661;folder-open:4:820:759;folder-open-dot:4:869:710;folder-output:4:771:808;folder-pen:4:710:869;folder-plus:4:661:918;folder-root:4:612:967;folder-search:4:918:196;folder-search-2:4:967:147;folder-symlink:4:196:918;folder-sync:4:147:967;folder-tree:4:967:404;folder-up:4:918:453;folder-x:4:453:918;folders:4:967:661;footprints:4:918:710;forklift:4:869:759;form-input:4:820:808;forward:4:771:857;frame:4:710:918;framer:4:661:967;frown:4:967:196;fuel:4:196:967;fullscreen:4:967:453;function-square:4:453:967;gallery-horizontal:4:918:759;gallery-horizontal-end:4:967:710;gallery-thumbnails:4:869:808;gallery-vertical:4:771:906;gallery-vertical-end:4:820:857;gamepad:4:967:759;gamepad-2:4:710:967;gantt-chart:4:869:857;gantt-chart-square:4:918:808;gauge:4:771:955;gauge-circle:4:820:906;gavel:4:967:808;gem:4:918:857;ghost:4:869:906;gift:4:820:955;git-branch:4:918:906;git-branch-plus:4:967:857;git-commit-horizontal:4:869:955;git-commit-vertical:4:967:906;git-compare:4:967:955;git-compare-arrows:4:918:955;git-fork:5:771:0;git-graph:5:0:771;git-merge:5:771:257;git-pull-request:5:49:771;git-pull-request-arrow:5:257:771;git-pull-request-closed:5:771:514;git-pull-request-create:5:820:0;git-pull-request-create-arrow:5:514:771;git-pull-request-draft:5:771:49;github:5:0:820;gitlab:5:820:257;glass-water:5:771:306;glasses:5:306:771;globe:5:771:563;globe-2:5:257:820;globe-lock:5:820:514;goal:5:563:771;grab:5:514:820;graduation-cap:5:869:0;grape:5:820:49;grid-2x2:5:771:98;grid-3x3:5:98:771;grip:5:869:257;grip-horizontal:5:49:820;grip-vertical:5:0:869;group:5:820:306;guitar:5:771:355;ham:5:355:771;hammer:5:306:820;hand:5:563:820;hand-coins:5:257:869;hand-heart:5:869:514;hand-helping:5:820:563;hand-metal:5:771:612;hand-platter:5:612:771;handshake:5:514:869;hard-drive:5:820:98;hard-drive-download:5:918:0;hard-drive-upload:5:869:49;hard-hat:5:771:147;hash:5:147:771;haze:5:98:820;hdmi-port:5:49:869;heading:5:355:820;heading-1:5:0:918;heading-2:5:918:257;heading-3:5:869:306;heading-4:5:820:355;heading-5:5:771:404;heading-6:5:404:771;headphones:5:306:869;headset:5:257:918;heart:5:661:771;heart-crack:5:918:514;heart-handshake:5:869:563;heart-off:5:820:612;heart-pulse:5:771:661;heater:5:612:820;help-circle:5:563:869;helping-hand:5:514:918;hexagon:5:967:0;highlighter:5:918:49;history:5:869:98;home:5:820:147;hop:5:196:771;hop-off:5:771:196;hospital:5:147:820;hotel:5:98:869;hourglass:5:49:918;ice-cream:5:869:355;ice-cream-2:5:0:967;ice-cream-bowl:5:967:257;ice-cream-cone:5:918:306;image:5:306:918;image-down:5:820:404;image-minus:5:771:453;image-off:5:453:771;image-plus:5:404:820;image-up:5:355:869;images:5:257:967;import:5:967:514;inbox:5:918:563;indent:5:771:710;indent-decrease:5:869:612;indent-increase:5:820:661;indian-rupee:5:710:771;infinity:5:661:820;info:5:612:869;inspection-panel:5:563:918;instagram:5:514:967;italic:5:967:49;iteration-ccw:5:918:98;iteration-cw:5:869:147;japanese-yen:5:820:196;joystick:5:196:820;kanban:5:49:967;kanban-square:5:98:918;kanban-square-dashed:5:147:869;key:5:869:404;key-round:5:967:306;key-square:5:918:355;keyboard:5:453:820;keyboard-music:5:820:453;lamp:5:869:661;lamp-ceiling:5:404:869;lamp-desk:5:355:918;lamp-floor:5:306:967;lamp-wall-down:5:967:563;lamp-wall-up:5:918:612;land-plot:5:820:710;landmark:5:771:759;languages:5:710:820;laptop:5:563:967;laptop-2:5:661:869;laptop-minimal:5:612:918;lasso:5:918:147;lasso-select:5:967:98;laugh:5:869:196;layers:5:98:967;layers-2:5:196:869;layers-3:5:147:918;layout:5:967:612;layout-dashboard:5:967:355;layout-grid:5:918:404;layout-list:5:869:453;layout-panel-left:5:453:869;layout-panel-top:5:404:918;layout-template:5:355:967;leaf:5:918:661;leafy-green:5:869:710;library:5:710:869;library-big:5:820:759;library-square:5:771:808;life-buoy:5:661:918;ligature:5:612:967;lightbulb:5:918:196;lightbulb-off:5:967:147;line-chart:5:196:918;link:5:918:453;link-2:5:967:404;link-2-off:5:147:967;linkedin:5:453:918;list:5:869:808;list-checks:5:404:967;list-collapse:5:967:661;list-end:5:918:710;list-filter:5:869:759;list-minus:5:820:808;list-music:5:771:857;list-ordered:5:710:918;list-plus:5:661:967;list-restart:5:967:196;list-start:5:196:967;list-todo:5:967:453;list-tree:5:453:967;list-video:5:967:710;list-x:5:918:759;loader:5:710:967;loader-2:5:820:857;loader-circle:5:771:906;locate:5:869:857;locate-fixed:5:967:759;locate-off:5:918:808;lock:5:918:857;lock-keyhole:5:771:955;lock-keyhole-open:5:820:906;lock-open:5:967:808;log-in:5:869:906;log-out:5:820:955;lollipop:5:967:857;luggage:5:918:906;m-square:5:869:955;magnet:5:967:906;mail:6:820:0;mail-check:5:918:955;mail-minus:5:967:955;mail-open:6:771:0;mail-plus:6:0:771;mail-question:6:771:257;mail-search:6:257:771;mail-warning:6:771:514;mail-x:6:514:771;mailbox:6:771:49;mails:6:49:771;map:6:306:771;map-pin:6:820:257;map-pin-off:6:0:820;map-pinned:6:771:306;martini:6:257:820;maximize:6:771:563;maximize-2:6:820:514;medal:6:563:771;megaphone:6:869:0;megaphone-off:6:514:820;meh:6:820:49;memory-stick:6:771:98;menu:6:49:820;menu-square:6:98:771;merge:6:0:869;message-circle:6:563:820;message-circle-code:6:869:257;message-circle-dashed:6:820:306;message-circle-heart:6:771:355;message-circle-more:6:355:771;message-circle-off:6:306:820;message-circle-plus:6:257:869;message-circle-question:6:869:514;message-circle-reply:6:820:563;message-circle-warning:6:771:612;message-circle-x:6:612:771;message-square:6:355:820;message-square-code:6:514:869;message-square-dashed:6:918:0;message-square-diff:6:869:49;message-square-dot:6:820:98;message-square-heart:6:771:147;message-square-more:6:147:771;message-square-off:6:98:820;message-square-plus:6:49:869;message-square-quote:6:0:918;message-square-reply:6:918:257;message-square-share:6:869:306;message-square-text:6:820:355;message-square-warning:6:771:404;message-square-x:6:404:771;messages-square:6:306:869;mic:6:820:612;mic-2:6:257:918;mic-off:6:918:514;mic-vocal:6:869:563;microscope:6:771:661;microwave:6:661:771;milestone:6:612:820;milk:6:514:918;milk-off:6:563:869;minimize:6:918:49;minimize-2:6:967:0;minus:6:771:196;minus-circle:6:869:98;minus-square:6:820:147;monitor:6:404:820;monitor-check:6:196:771;monitor-dot:6:147:820;monitor-down:6:98:869;monitor-off:6:49:918;monitor-pause:6:0:967;monitor-play:6:967:257;monitor-smartphone:6:918:306;monitor-speaker:6:869:355;monitor-stop:6:820:404;monitor-up:6:771:453;monitor-x:6:453:771;moon:6:306:918;moon-star:6:355:869;more-horizontal:6:257:967;more-vertical:6:967:514;mountain:6:869:612;mountain-snow:6:918:563;mouse:6:563:918;mouse-pointer:6:612:869;mouse-pointer-2:6:820:661;mouse-pointer-click:6:771:710;mouse-pointer-square:6:661:820;mouse-pointer-square-dashed:6:710:771;move:6:453:820;move-3d:6:514:967;move-diagonal:6:918:98;move-diagonal-2:6:967:49;move-down:6:196:820;move-down-left:6:869:147;move-down-right:6:820:196;move-horizontal:6:147:869;move-left:6:98:918;move-right:6:49:967;move-up:6:869:404;move-up-left:6:967:306;move-up-right:6:918:355;move-vertical:6:820:453;music:6:967:563;music-2:6:404:869;music-3:6:355:918;music-4:6:306:967;navigation:6:771:759;navigation-2:6:869:661;navigation-2-off:6:918:612;navigation-off:6:820:710;network:6:710:820;newspaper:6:661:869;nfc:6:612:918;notebook:6:869:196;notebook-pen:6:563:967;notebook-tabs:6:967:98;notebook-text:6:918:147;notepad-text:6:147:918;notepad-text-dashed:6:196:869;nut:6:967:355;nut-off:6:98:967;octagon:6:404:918;octagon-alert:6:918:404;octagon-pause:6:869:453;octagon-x:6:453:869;option:6:355:967;orbit:6:967:612;outdent:6:918:661;package:6:918:196;package-2:6:869:710;package-check:6:820:759;package-minus:6:771:808;package-open:6:710:869;package-plus:6:661:918;package-search:6:612:967;package-x:6:967:147;paint-bucket:6:196:918;paint-roller:6:147:967;paintbrush:6:918:453;paintbrush-2:6:967:404;palette:6:453:918;palmtree:6:404:967;panel-bottom:6:771:857;panel-bottom-close:6:967:661;panel-bottom-dashed:6:918:710;panel-bottom-inactive:6:869:759;panel-bottom-open:6:820:808;panel-left:6:967:453;panel-left-close:6:710:918;panel-left-dashed:6:661:967;panel-left-inactive:6:967:196;panel-left-open:6:196:967;panel-right:6:820:857;panel-right-close:6:453:967;panel-right-dashed:6:967:710;panel-right-inactive:6:918:759;panel-right-open:6:869:808;panel-top:6:869:857;panel-top-close:6:771:906;panel-top-dashed:6:710:967;panel-top-inactive:6:967:759;panel-top-open:6:918:808;panels-left-bottom:6:820:906;panels-right-bottom:6:771:955;panels-top-left:6:967:808;paperclip:6:918:857;parentheses:6:869:906;parking-circle:6:967:857;parking-circle-off:6:820:955;parking-meter:6:918:906;parking-square:6:967:906;parking-square-off:6:869:955;party-popper:6:918:955;pause:7:0:771;pause-circle:6:967:955;pause-octagon:7:771:0;paw-print:7:771:257;pc-case:7:257:771;pen:7:771:49;pen-line:7:771:514;pen-square:7:514:771;pen-tool:7:820:0;pencil:7:820:257;pencil-line:7:49:771;pencil-ruler:7:0:820;pentagon:7:771:306;percent:7:771:563;percent-circle:7:306:771;percent-diamond:7:257:820;percent-square:7:820:514;person-standing:7:563:771;phone:7:0:869;phone-call:7:514:820;phone-forwarded:7:869:0;phone-incoming:7:820:49;phone-missed:7:771:98;phone-off:7:98:771;phone-outgoing:7:49:820;pi:7:820:306;pi-square:7:869:257;piano:7:771:355;pickaxe:7:355:771;picture-in-picture:7:257:869;picture-in-picture-2:7:306:820;pie-chart:7:869:514;piggy-bank:7:820:563;pilcrow:7:612:771;pilcrow-square:7:771:612;pill:7:563:820;pin:7:918:0;pin-off:7:514:869;pipette:7:869:49;pizza:7:820:98;plane:7:98:820;plane-landing:7:771:147;plane-takeoff:7:147:771;play:7:918:257;play-circle:7:49:869;play-square:7:0:918;plug:7:404:771;plug-2:7:869:306;plug-zap:7:771:404;plug-zap-2:7:820:355;plus:7:257:918;plus-circle:7:355:820;plus-square:7:306:869;pocket:7:869:563;pocket-knife:7:918:514;podcast:7:820:612;pointer:7:661:771;pointer-off:7:771:661;popcorn:7:612:820;popsicle:7:563:869;pound-sterling:7:514:918;power:7:820:147;power-circle:7:967:0;power-off:7:918:49;power-square:7:869:98;presentation:7:771:196;printer:7:196:771;projector:7:147:820;proportions:7:98:869;puzzle:7:49:918;pyramid:7:0:967;qr-code:7:967:257;quote:7:918:306;rabbit:7:869:355;radar:7:820:404;radiation:7:771:453;radical:7:453:771;radio:7:306:918;radio-receiver:7:404:820;radio-tower:7:355:869;radius:7:257:967;rail-symbol:7:967:514;rainbow:7:918:563;rat:7:869:612;ratio:7:820:661;receipt:7:869:147;receipt-cent:7:771:710;receipt-euro:7:710:771;receipt-indian-rupee:7:661:820;receipt-japanese-yen:7:612:869;receipt-pound-sterling:7:563:918;receipt-russian-ruble:7:514:967;receipt-swiss-franc:7:967:49;receipt-text:7:918:98;rectangle-ellipsis:7:820:196;rectangle-horizontal:7:196:820;rectangle-vertical:7:147:869;recycle:7:98:918;redo:7:918:355;redo-2:7:49:967;redo-dot:7:967:306;refresh-ccw:7:820:453;refresh-ccw-dot:7:869:404;refresh-cw:7:404:869;refresh-cw-off:7:453:820;refrigerator:7:355:918;regex:7:306:967;remove-formatting:7:967:563;repeat:7:820:710;repeat-1:7:918:612;repeat-2:7:869:661;replace:7:710:820;replace-all:7:771:759;reply:7:612:918;reply-all:7:661:869;rewind:7:563:967;ribbon:7:967:98;rocket:7:918:147;rocking-chair:7:869:196;roller-coaster:7:196:869;rotate-3d:7:147:918;rotate-ccw:7:967:355;rotate-ccw-square:7:98:967;rotate-cw:7:869:453;rotate-cw-square:7:918:404;route:7:404:918;route-off:7:453:869;router:7:355:967;rows:7:820:759;rows-2:7:967:612;rows-3:7:918:661;rows-4:7:869:710;rss:7:771:808;ruler:7:710:869;russian-ruble:7:661:918;sailboat:7:612:967;salad:7:967:147;sandwich:7:918:196;satellite:7:147:967;satellite-dish:7:196:918;save:7:918:453;save-all:7:967:404;scale:7:404:967;scale-3d:7:453:918;scaling:7:967:661;scan:7:967:196;scan-barcode:7:918:710;scan-eye:7:869:759;scan-face:7:820:808;scan-line:7:771:857;scan-search:7:710:918;scan-text:7:661:967;scatter-chart:7:196:967;school:7:453:967;school-2:7:967:453;scissors:7:820:857;scissors-line-dashed:7:967:710;scissors-square:7:869:808;scissors-square-dashed-bottom:7:918:759;screen-share:7:710:967;screen-share-off:7:771:906;scroll:7:918:808;scroll-text:7:967:759;search:7:918:857;search-check:7:869:857;search-code:7:820:906;search-slash:7:771:955;search-x:7:967:808;send:7:967:857;send-horizontal:7:869:906;send-to-back:7:820:955;separator-horizontal:7:918:906;separator-vertical:7:869:955;server:8:771:0;server-cog:7:967:906;server-crash:7:918:955;server-off:7:967:955;settings:8:771:257;settings-2:8:0:771;shapes:8:257:771;share:8:514:771;share-2:8:771:514;sheet:8:820:0;shell:8:771:49;shield:8:869:0;shield-alert:8:49:771;shield-ban:8:0:820;shield-check:8:820:257;shield-ellipsis:8:771:306;shield-half:8:306:771;shield-minus:8:257:820;shield-off:8:820:514;shield-plus:8:771:563;shield-question:8:563:771;shield-x:8:514:820;ship:8:771:98;ship-wheel:8:820:49;shirt:8:98:771;shopping-bag:8:49:820;shopping-basket:8:0:869;shopping-cart:8:869:257;shovel:8:820:306;shower-head:8:771:355;shrink:8:355:771;shrub:8:306:820;shuffle:8:257:869;sigma:8:820:563;sigma-square:8:869:514;signal:8:918:0;signal-high:8:771:612;signal-low:8:612:771;signal-medium:8:563:820;signal-zero:8:514:869;signpost:8:820:98;signpost-big:8:869:49;siren:8:771:147;skip-back:8:147:771;skip-forward:8:98:820;skull:8:49:869;slack:8:0:918;slash:8:918:257;slice:8:869:306;sliders:8:404:771;sliders-horizontal:8:820:355;sliders-vertical:8:771:404;smartphone:8:257:918;smartphone-charging:8:355:820;smartphone-nfc:8:306:869;smile:8:869:563;smile-plus:8:918:514;snail:8:820:612;snowflake:8:771:661;sofa:8:661:771;soup:8:612:820;space:8:563:869;spade:8:514:918;sparkle:8:967:0;sparkles:8:918:49;speaker:8:869:98;speech:8:820:147;spell-check:8:196:771;spell-check-2:8:771:196;spline:8:147:820;split:8:0:967;split-square-horizontal:8:98:869;split-square-vertical:8:49:918;spray-can:8:967:257;sprout:8:918:306;square:8:869:710;square-activity:8:869:355;square-arrow-down:8:453:771;square-arrow-down-left:8:820:404;square-arrow-down-right:8:771:453;square-arrow-left:8:404:820;square-arrow-out-down-left:8:355:869;square-arrow-out-down-right:8:306:918;square-arrow-out-up-left:8:257:967;square-arrow-out-up-right:8:967:514;square-arrow-right:8:918:563;square-arrow-up:8:771:710;square-arrow-up-left:8:869:612;square-arrow-up-right:8:820:661;square-asterisk:8:710:771;square-bottom-dashed-scissors:8:661:820;square-check:8:563:918;square-check-big:8:612:869;square-chevron-down:8:514:967;square-chevron-left:8:967:49;square-chevron-right:8:918:98;square-chevron-up:8:869:147;square-code:8:820:196;square-dashed-bottom:8:147:869;square-dashed-bottom-code:8:196:820;square-dashed-kanban:8:98:918;square-dashed-mouse-pointer:8:49:967;square-divide:8:967:306;square-dot:8:918:355;square-equal:8:869:404;square-function:8:820:453;square-gantt-chart:8:453:820;square-kanban:8:404:869;square-library:8:355:918;square-m:8:306:967;square-menu:8:967:563;square-minus:8:918:612;square-mouse-pointer:8:869:661;square-parking:8:771:759;square-parking-off:8:820:710;square-pen:8:710:820;square-percent:8:661:869;square-pi:8:612:918;square-pilcrow:8:563:967;square-play:8:967:98;square-plus:8:918:147;square-power:8:869:196;square-radical:8:196:869;square-scissors:8:147:918;square-sigma:8:98:967;square-slash:8:967:355;square-split-horizontal:8:918:404;square-split-vertical:8:869:453;square-stack:8:453:869;square-terminal:8:404:918;square-user:8:967:612;square-user-round:8:355:967;square-x:8:918:661;squircle:8:820:759;squirrel:8:771:808;stamp:8:710:869;star:8:967:147;star-half:8:661:918;star-off:8:612:967;step-back:8:918:196;step-forward:8:196:918;stethoscope:8:147:967;sticker:8:967:404;sticky-note:8:918:453;stop-circle:8:453:918;store:8:404:967;stretch-horizontal:8:967:661;stretch-vertical:8:918:710;strikethrough:8:869:759;subscript:8:820:808;subtitles:8:771:857;sun:8:967:453;sun-dim:8:710:918;sun-medium:8:661:967;sun-moon:8:967:196;sun-snow:8:196:967;sunrise:8:453:967;sunset:8:967:710;superscript:8:918:759;swatch-book:8:869:808;swiss-franc:8:820:857;switch-camera:8:771:906;sword:8:710:967;swords:8:967:759;syringe:8:918:808;table:8:820:955;table-2:8:869:857;table-cells-merge:8:820:906;table-cells-split:8:771:955;table-columns-split:8:967:808;table-properties:8:918:857;table-rows-split:8:869:906;tablet:8:918:906;tablet-smartphone:8:967:857;tablets:8:869:955;tag:8:967:906;tags:8:918:955;tally-1:8:967:955;tally-2:9:771:0;tally-3:9:0:771;tally-4:9:771:257;tally-5:9:257:771;tangent:9:771:514;target:9:514:771;telescope:9:820:0;tent:9:49:771;tent-tree:9:771:49;terminal:9:820:257;terminal-square:9:0:820;test-tube:9:257:820;test-tube-2:9:771:306;test-tube-diagonal:9:306:771;test-tubes:9:820:514;text:9:771:98;text-cursor:9:563:771;text-cursor-input:9:771:563;text-quote:9:514:820;text-search:9:869:0;text-select:9:820:49;theater:9:98:771;thermometer:9:869:257;thermometer-snowflake:9:49:820;thermometer-sun:9:0:869;thumbs-down:9:820:306;thumbs-up:9:771:355;ticket:9:612:771;ticket-check:9:355:771;ticket-minus:9:306:820;ticket-percent:9:257:869;ticket-plus:9:869:514;ticket-slash:9:820:563;ticket-x:9:771:612;timer:9:918:0;timer-off:9:563:820;timer-reset:9:514:869;toggle-left:9:869:49;toggle-right:9:820:98;tornado:9:771:147;torus:9:147:771;touchpad:9:49:869;touchpad-off:9:98:820;tower-control:9:0:918;toy-brick:9:918:257;tractor:9:869:306;traffic-cone:9:820:355;train-front:9:404:771;train-front-tunnel:9:771:404;train-track:9:355:820;tram-front:9:306:869;trash:9:918:514;trash-2:9:257:918;tree-deciduous:9:869:563;tree-palm:9:820:612;tree-pine:9:771:661;trees:9:661:771;trello:9:612:820;trending-down:9:563:869;trending-up:9:514:918;triangle:9:869:98;triangle-alert:9:967:0;triangle-right:9:918:49;trophy:9:820:147;truck:9:771:196;turtle:9:196:771;tv:9:98:869;tv-2:9:147:820;twitch:9:49:918;twitter:9:0:967;type:9:967:257;umbrella:9:869:355;umbrella-off:9:918:306;underline:9:820:404;undo:9:404:820;undo-2:9:771:453;undo-dot:9:453:771;unfold-horizontal:9:355:869;unfold-vertical:9:306:918;ungroup:9:257:967;university:9:967:514;unlink:9:869:612;unlink-2:9:918:563;unlock:9:771:710;unlock-keyhole:9:820:661;unplug:9:710:771;upload:9:612:869;upload-cloud:9:661:820;usb:9:563:918;user:9:661:869;user-2:9:514:967;user-check:9:918:98;user-check-2:9:967:49;user-circle:9:820:196;user-circle-2:9:869:147;user-cog:9:147:869;user-cog-2:9:196:820;user-minus:9:49:967;user-minus-2:9:98:918;user-plus:9:918:355;user-plus-2:9:967:306;user-round:9:967:563;user-round-check:9:869:404;user-round-cog:9:820:453;user-round-minus:9:453:820;user-round-plus:9:404:869;user-round-search:9:355:918;user-round-x:9:306:967;user-search:9:918:612;user-square:9:820:710;user-square-2:9:869:661;user-x:9:710:820;user-x-2:9:771:759;users:9:967:98;users-2:9:612:918;users-round:9:563:967;utensils:9:869:196;utensils-crossed:9:918:147;utility-pole:9:196:869;variable:9:147:918;vault:9:98:967;vegan:9:967:355;venetian-mask:9:918:404;vibrate:9:453:869;vibrate-off:9:869:453;video:9:355:967;video-off:9:404:918;videotape:9:967:612;view:9:918:661;voicemail:9:869:710;volume:9:661:918;volume-1:9:820:759;volume-2:9:771:808;volume-x:9:710:869;vote:9:612:967;wallet:9:147:967;wallet-2:9:967:147;wallet-cards:9:918:196;wallet-minimal:9:196:918;wallpaper:9:967:404;wand:9:404:967;wand-2:9:918:453;wand-sparkles:9:453:918;warehouse:9:967:661;washing-machine:9:918:710;watch:9:869:759;waves:9:820:808;waypoints:9:771:857;webcam:9:710:918;webhook:9:967:196;webhook-off:9:661:967;weight:9:196:967;wheat:9:453:967;wheat-off:9:967:453;whole-word:9:967:710;wifi:9:869:808;wifi-off:9:918:759;wind:9:820:857;wine:9:710:967;wine-off:9:771:906;workflow:9:967:759;worm:9:918:808;wrap-text:9:869:857;wrench:9:820:906;x:9:869:906;x-circle:9:771:955;x-octagon:9:967:808;x-square:9:918:857;youtube:9:820:955;zap:9:918:906;zap-off:9:967:857;zoom-in:9:869:955;zoom-out:9:967:906;]]
local SHEETS = {
	16898612629,
	16898612819,
	16898613044,
	16898613353,
	16898613509,
	16898613613,
	16898613699,
	16898613777,
	16898613869,
}

local iconCache = {}

local function findIcon(name)
	if iconCache[name] ~= nil then
		return iconCache[name]
	end
	local found = false
	if string.match(name, "^[%w%-]+$") then
		local _, last = string.find(ICONS, `;{name}:`, 1, true)
		if last then
			local sheet, x, y = string.match(ICONS, "^(%d+):(%d+):(%d+);", last + 1)
			found = {
				Image = `rbxassetid://{SHEETS[tonumber(sheet)]}`,
				Offset = Vector2.new(tonumber(x), tonumber(y)),
				Size = Vector2.new(48, 48),
			}
		end
	end
	iconCache[name] = found
	return found
end

local function assetImage(value)
	if type(value) == "number" then
		return `rbxassetid://{value}`
	end
	if type(value) == "string" and (string.find(value, "://", 1, true) or string.find(value, "^rbxasset")) then
		return value
	end
	return nil
end

local function icon(value, size, properties)
	local entry = type(value) == "string" and findIcon(value)
	local image = entry and entry.Image or assetImage(value)
	local object
	if image then
		object = make("ImageLabel", {
			Size = UDim2.fromOffset(size, size),
			Image = image,
			ImageRectOffset = entry and entry.Offset or Vector2.zero,
			ImageRectSize = entry and entry.Size or Vector2.zero,
			ScaleType = Enum.ScaleType.Fit,
		})
		if entry then
			role(object, "ImageColor3", "Text")
		end
	else
		object = make("TextLabel", {
			Size = UDim2.fromOffset(size, size),
			Text = tostring(value or ""),
			TextSize = size,
			FontFace = BOLD,
			Paint = { TextColor3 = "Text" },
		})
	end
	for property, setting in properties or {} do
		if property == "Transparency" then
			object[image and "ImageTransparency" or "TextTransparency"] = setting
		elseif property == "Role" then
			if entry or not image then
				role(object, image and "ImageColor3" or "TextColor3", setting)
			end
		else
			object[property] = setting
		end
	end
	return object
end

local function setIcon(object, name)
	local entry = findIcon(name)
	if entry and object:IsA("ImageLabel") then
		object.Image = entry.Image
		object.ImageRectOffset = entry.Offset
		object.ImageRectSize = entry.Size
	end
end

local function escape(text)
	return (string.gsub(text, "[&<>]", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;" }))
end

local function colored(text, name)
	return `<font color="#{Library.Theme[name]:ToHex()}">{text}</font>`
end

local widths = {}

local function textWidth(text, size, face)
	local scale = Library.Scale
	local drawn = math.max(1, math.floor(size * scale + 0.001))
	local key = `{drawn}|{scale}|{face.Weight.Value}|{text}`
	if widths[key] then
		return widths[key]
	end
	local params = make("GetTextBoundsParams", { Text = text, Size = drawn, Font = face, Width = 100000 })
	local ok, bounds = pcall(TextService.GetTextBoundsAsync, TextService, params)
	params:Destroy()
	if not ok then
		return #text * size * 0.45
	end
	widths[key] = bounds.X / scale
	return widths[key]
end

local function splitLinks(text)
	local parts, position = {}, 1
	while true do
		local first, last, body = string.find(text, "%[%[(.-)%]%]", position)
		if not first then
			break
		end
		if first > position then
			table.insert(parts, { Text = string.sub(text, position, first - 1) })
		end
		local flag, label = string.match(body, "^(.-)|(.+)$")
		table.insert(parts, { Flag = flag or body, Text = label })
		position = last + 1
	end
	if position <= #text then
		table.insert(parts, { Text = string.sub(text, position) })
	end
	return parts
end

local function hasLinks(text)
	return string.find(text, "%[%[.-%]%]") ~= nil
end

local function plainText(text)
	return (
		string.gsub(text, "%[%[(.-)%]%]", function(body)
			local label = string.match(body, "|(.+)$")
			local target = Library.Flags[body]
			return label or target and target.Title or body
		end)
	)
end

local function clean(name)
	return (string.gsub(tostring(name), '[%c\\/:*?"<>|]', ""))
end

local files = type(writefile) == "function"
	and type(readfile) == "function"
	and type(isfile) == "function"
	and type(isfolder) == "function"
	and type(makefolder) == "function"

local memory = {}

local function ensureFolder(path)
	if not files then
		return
	end
	local current = ""
	for part in string.gmatch(path, "[^/]+") do
		current = current == "" and part or `{current}/{part}`
		if not isfolder(current) then
			makefolder(current)
		end
	end
end

local function readJson(path)
	local ok, result = pcall(function()
		local text
		if files then
			text = isfile(path) and readfile(path) or nil
		else
			text = memory[path]
		end
		return text and HttpService:JSONDecode(text)
	end)
	return ok and type(result) == "table" and result or nil
end

local function writeJson(path, value)
	local ok, message = pcall(function()
		local text = HttpService:JSONEncode(value)
		if files then
			ensureFolder(string.match(path, "^(.*)/[^/]+$") or "")
			writefile(path, text)
		else
			memory[path] = text
		end
	end)
	if not ok then
		warn(`[Yuki] could not save {path}: {message}`)
	end
	return ok
end

local function removeFile(path)
	if not files then
		memory[path] = nil
	elseif type(delfile) == "function" and isfile(path) then
		pcall(delfile, path)
	end
end

local function listJson(folder)
	local names = {}
	if not files then
		for path in memory do
			local name = string.match(path, "([^/]+)%.json$")
			if name and string.sub(path, 1, #folder) == folder then
				table.insert(names, name)
			end
		end
	elseif type(listfiles) == "function" and isfolder(folder) then
		local ok, found = pcall(listfiles, folder)
		for _, path in ok and found or {} do
			local name = string.match(path, "([^/\\]+)%.json$")
			if name then
				table.insert(names, name)
			end
		end
	end
	table.sort(names)
	return names
end

local function copy(text)
	local write = type(setclipboard) == "function" and setclipboard or toclipboard
	if type(write) ~= "function" then
		return false
	end
	return (pcall(write, text))
end

local function guiParent()
	if type(gethui) == "function" then
		local ok, holder = pcall(gethui)
		if ok and typeof(holder) == "Instance" then
			return holder
		end
	end
	local ok, core = pcall(function()
		local holder = service("CoreGui")
		local probe = Instance.new("Folder")
		probe.Parent = holder
		probe:Destroy()
		return holder
	end)
	if ok then
		return core
	end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local gui, layer, notices

local function ensureGui()
	if gui then
		return gui
	end
	gui = make("ScreenGui", {
		Name = "Yuki",
		DisplayOrder = 1000,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	layer = make("Frame", {
		Name = "Layer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 20,
		Parent = gui,
	})
	notices = make("Frame", {
		Name = "Notices",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -16, 1, -16),
		Size = UDim2.fromOffset(320, 0),
		BackgroundTransparency = 1,
		ZIndex = 30,
		Parent = gui,
	})
	scaler(notices)
	gui.Parent = guiParent()
	return gui
end

local function viewport()
	local camera = workspace.CurrentCamera
	return camera and camera.ViewportSize or Vector2.new(1280, 720)
end

local popover

local function closePopover()
	local current = popover
	if not current then
		return
	end
	popover = nil
	current.Catcher:Destroy()
	if current.OnClose then
		current.OnClose()
	end
	tween(current.Frame, 0.16, { Size = UDim2.fromOffset(current.Width, 0) })
	tween(current.Stroke, 0.16, { Transparency = 1 })
	after(0.16, function()
		current.Frame:Destroy()
	end)
end

local function openPopover(anchor, width, height, onClose, whole)
	closePopover()
	local scale = Library.Scale
	local screen = layer.AbsoluteSize
	local loose = typeof(anchor) == "Vector2"
	local at = (loose and anchor or anchor.AbsolutePosition) - layer.AbsolutePosition
	local size = loose and Vector2.new(width * scale, 0) or anchor.AbsoluteSize
	local below = screen.Y - (at.Y + size.Y) - 12
	local above = at.Y - 12
	local up = below < height * scale and above > below or whole == "up" and above >= height * scale
	height = whole and height or math.max(40, math.min(height, (up and above or below) / scale))
	local x = math.clamp(at.X + size.X - width * scale, 8, math.max(8, screen.X - width * scale - 8))
	local y = up and at.Y - 5 or at.Y + size.Y + 5
	if whole then
		y = up and math.max(y, height * scale + 8) or math.min(y, screen.Y - height * scale - 8)
	end

	local catcher = make("TextButton", {
		Size = UDim2.fromScale(1, 1),
		ZIndex = 1,
		Parent = layer,
	})
	local border = stroke("Button")
	local frame = make("Frame", {
		AnchorPoint = Vector2.new(0, up and 1 or 0),
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(width, 0),
		ClipsDescendants = true,
		Active = true,
		ZIndex = 2,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = layer,
	}, { corner(6), border, shadow(28, 0.35, 10) })
	make("UIScale", { Scale = scale, Parent = frame })
	local body = make("Frame", {
		AnchorPoint = Vector2.new(0, up and 1 or 0),
		Position = UDim2.fromScale(0, up and 1 or 0),
		Size = UDim2.fromOffset(width, height),
		BackgroundTransparency = 1,
		Parent = frame,
	})
	popover = {
		Anchor = anchor,
		Catcher = catcher,
		Frame = frame,
		Stroke = border,
		Width = width,
		OnClose = onClose,
	}
	catcher.MouseButton1Down:Connect(closePopover)
	catcher.MouseButton2Down:Connect(closePopover)
	tween(frame, 0.24, { Size = UDim2.fromOffset(width, height) })
	return body, height
end

local function drag(target, onStart, onMove, onStop)
	target.InputBegan:Connect(function(input)
		if not PRESS[input.UserInputType] or input.UserInputState ~= Enum.UserInputState.Begin then
			return
		end
		if onStart(input) == false then
			return
		end
		local moved, ended
		local function stop()
			moved:Disconnect()
			ended:Disconnect()
			if onStop then
				onStop()
			end
		end
		moved = UserInputService.InputChanged:Connect(function(change)
			if Library.Unloaded then
				moved:Disconnect()
				return
			end
			if change == input or input.UserInputType ~= Enum.UserInputType.Touch and MOVE[change.UserInputType] then
				onMove(change)
			end
		end)
		ended = UserInputService.InputEnded:Connect(function(change)
			local touch = input.UserInputType == Enum.UserInputType.Touch
			if change == input or not touch and change.UserInputType == input.UserInputType then
				stop()
			end
		end)
	end)
end

local function hover(target, enter, leave)
	target.MouseEnter:Connect(enter)
	target.MouseLeave:Connect(leave)
end

local function ripple(button, input)
	if not Library.Animations then
		return
	end
	local size = button.AbsoluteSize
	local at = input and Vector2.new(input.Position.X, input.Position.Y) - button.AbsolutePosition or size / 2
	local span = native(size.X) * 2
	local circle = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(native(at.X), native(at.Y)),
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 0.8,
		Paint = { BackgroundColor3 = "Text" },
		Parent = button,
	}, { pill() })
	tween(circle, 0.5, { Size = UDim2.fromOffset(span, span), BackgroundTransparency = 1 })
	after(0.5, function()
		circle:Destroy()
	end)
end

local function menuRow(body, y, entry)
	local row = make("TextButton", {
		Position = UDim2.fromOffset(5, y),
		Size = UDim2.new(1, -10, 0, 26),
		Paint = { BackgroundColor3 = "Accent" },
		Parent = body,
	}, { corner(4) })
	icon(entry.Icon or "circle", 16, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Transparency = 0.2,
		Role = entry.Danger and "Danger" or entry.Chosen and "Accent" or "Text",
		Parent = row,
	})
	make("TextLabel", {
		Position = UDim2.fromOffset(29, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Text = entry.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Paint = { TextColor3 = entry.Danger and "Danger" or "Text" },
		Parent = row,
	})
	hover(row, function()
		tween(row, 0.12, { BackgroundTransparency = 0.82 })
	end, function()
		tween(row, 0.2, { BackgroundTransparency = 1 })
	end)
	row.Activated:Connect(function()
		closePopover()
		entry.Callback()
	end)
end

local function openMenu(at, entries, width)
	width = width or 190
	local body = openPopover(at, width, #entries * 28 + 10)
	for index, entry in entries do
		menuRow(body, 6 + (index - 1) * 28, entry)
	end
end

local tip = { Token = 0 }

local function hideTip()
	tip.Token += 1
	local frame = tip.Frame
	if frame then
		tip.Frame = nil
		frame:Destroy()
	end
end

local function showTip(target, text, beside)
	hideTip()
	local token = tip.Token
	task.delay(beside and 0.1 or 0.45, function()
		if tip.Token ~= token or Library.Unloaded or not target:IsDescendantOf(gui) then
			return
		end
		local width = math.min(260, math.ceil(textWidth(text, 15, REGULAR)) + 20)
		if tip.Token ~= token or Library.Unloaded then
			return
		end
		local at = target.AbsolutePosition - layer.AbsolutePosition
		local size = target.AbsoluteSize
		local low = not beside and at.Y < 40 * Library.Scale
		local spot = beside and Vector2.new(at.X + size.X + 8, at.Y + size.Y / 2)
			or Vector2.new(at.X + size.X / 2, low and at.Y + size.Y + 7 or at.Y - 7)
		local room = layer.AbsoluteSize.X
		local half = width * Library.Scale / 2
		if not beside then
			spot = Vector2.new(math.clamp(spot.X, half + 6, math.max(half + 6, room - half - 6)), spot.Y)
		end
		local border = stroke("Text", 1)
		local frame = make("Frame", {
			AnchorPoint = beside and Vector2.new(0, 0.5) or Vector2.new(0.5, low and 0 or 1),
			Position = UDim2.fromOffset(spot.X + (beside and -5 or 0), spot.Y + (beside and 0 or 5)),
			Size = UDim2.fromOffset(width, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 50,
			Paint = { BackgroundColor3 = "Button" },
			Parent = layer,
		}, { corner(5), border, padding(4, 10, 5, 10), shadow(16, 0.5, 5) })
		make("UIScale", { Scale = Library.Scale, Parent = frame })
		local label = make("TextLabel", {
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Text = text,
			TextSize = 15,
			TextTransparency = 1,
			TextWrapped = true,
			Paint = { TextColor3 = "Text" },
			Parent = frame,
		})
		tip.Frame = frame
		tween(frame, 0.18, { Position = UDim2.fromOffset(spot.X, spot.Y), BackgroundTransparency = 0 })
		tween(border, 0.18, { Transparency = 0.85 })
		tween(label, 0.18, { TextTransparency = 0 })
	end)
end

local function hint(target, text, beside)
	hover(target, function()
		local words = type(text) == "function" and text() or text
		if type(words) == "string" and words ~= "" then
			showTip(target, words, beside)
		end
	end, hideTip)
end

local function commas(number)
	local whole, rest = string.match(tostring(number), "^(-?%d+)(.*)$")
	if not whole then
		return tostring(number)
	end
	whole = string.gsub(string.reverse(whole), "(%d%d%d)", "%1,")
	return (string.gsub(string.reverse(whole), "^(-?),", "%1")) .. rest
end

local function same(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then
		return a == b
	end
	for key, value in a do
		if not same(value, b[key]) then
			return false
		end
	end
	for key in b do
		if a[key] == nil then
			return false
		end
	end
	return true
end

local Element = {}
Element.__index = Element

local Build = {}

local function kind(name)
	local class = setmetatable({ Kind = name }, { __index = Element })
	class.__index = class
	return class
end

local function newCard(section)
	section.Order += 1
	local frame = make("Frame", {
		Name = "Card",
		Size = UDim2.new(1, 0, 0, 34),
		ClipsDescendants = true,
		LayoutOrder = section.Order,
		Visible = false,
		Paint = { BackgroundColor3 = "Row" },
		Parent = section.Body,
	}, { corner(4), edge(0.94) })
	local stack = make("Frame", {
		Name = "Stack",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = frame,
	}, { list(6) })
	local glow = make("Frame", {
		Name = "Glow",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 5,
		Paint = { BackgroundColor3 = "Accent" },
		Parent = frame,
	}, { corner(4) })
	local card = { Frame = frame, Stack = stack, Glow = glow, Items = {}, Order = 0, Height = 0 }
	table.insert(section.Cards, card)
	hover(frame, function()
		section.Window:Light(card)
	end, function()
		if section.Window.Lit == card then
			section.Window:Light(nil)
		end
	end)
	return card
end

local function newItem(host, class, flag, options, control)
	local section = host.Section or host
	local window = section.Window
	local card = host.Card or newCard(section)
	card.Order += 1
	local frame = make("Frame", {
		Name = options.Title or class.Kind,
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundTransparency = 1,
		LayoutOrder = card.Order,
		Parent = card.Stack,
	})
	local reserved = control and control > 0 and control + 12 or 0
	local title = make("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(11, 5),
		Size = UDim2.new(1, -22 - reserved, 0, 17),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = BOLD,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Paint = { TextColor3 = options.Risky and "Danger" or "Text" },
		Parent = frame,
	})
	local description = make("TextLabel", {
		Name = "Description",
		Position = UDim2.fromOffset(17, 25),
		ZIndex = 3,
		Size = UDim2.new(1, -35 - reserved, 0, 16),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextSize = 16,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Paint = { TextColor3 = "SubText" },
		Parent = frame,
	})
	local self = setmetatable({
		Flag = flag,
		Options = options,
		Callback = options.Callback,
		Listeners = {},
		LinkButtons = {},
		Section = section,
		Tab = section.Tab,
		Window = window,
		Card = card,
		Frame = frame,
		TitleLabel = title,
		DescriptionLabel = description,
		Reserved = reserved,
		Height = 34,
		Shown = options.Visible ~= false,
		Visible = true,
		Disabled = false,
	}, class)
	table.insert(card.Items, self)
	table.insert(window.Elements, self)
	hover(frame, function()
		window.Hovered = self
	end, function()
		if window.Hovered == self then
			window.Hovered = nil
		end
	end)
	frame.TouchLongPress:Connect(function(points, state)
		if state == Enum.UserInputState.Begin and points[1] then
			window:OpenMenu(self, points[1])
		end
	end)
	if options.Tooltip then
		hint(frame, options.Tooltip)
	end

	title:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:Fit()
	end)
	description:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:Fit()
	end)

	if flag then
		if Library.Flags[flag] then
			warn(`[Yuki] flag "{flag}" is used twice`)
		end
		Library.Flags[flag] = self
	end
	self:SetTitle(options.Title or "")
	self:SetDescription(options.Description or "")
	if options.ShowWhen then
		table.insert(window.Conditional, self)
	end
	if options.Disabled then
		self:SetDisabled(true)
	end
	if not self.Shown or options.ShowWhen and window.Ready then
		self:Refresh()
	end
	section:Refit()
	return self
end

local function titled(title, options)
	if type(title) == "table" then
		return title
	end
	options = type(options) == "table" and table.clone(options) or { Callback = options }
	options.Title = options.Title or title
	return options
end

local function read(flag, options, name)
	if type(flag) == "table" then
		options, flag = flag, flag.Flag
	elseif options == nil then
		options = { Title = flag }
		flag = nil
	elseif type(options) == "string" then
		options = { Title = options }
	end
	if name and type(options) ~= "table" then
		error(`Add{name} needs a table of options`, 4)
	end
	return flag, options
end

function Element:Fit()
	local titleHeight, textHeight = 0, 0
	if self.TitleLabel.Visible then
		titleHeight = math.max(1, math.round(native(self.TitleLabel.AbsoluteSize.Y) / 17)) * 17
	end
	if self.DescriptionLabel.Visible then
		textHeight = math.max(1, math.round(native(self.DescriptionLabel.AbsoluteSize.Y) / 16)) * 16
	end
	local text = titleHeight + textHeight + (titleHeight > 0 and textHeight > 0 and 3 or 0)
	local top, height = 3, 0
	if self.Below then
		top = 5
		local start = text > 0 and top + text + 5 or 6
		self.Below.Position = UDim2.new(0, 11, 0, start)
		height = start + self.BelowHeight + 6
	else
		height = math.max(self.Minimum or 34, top + text + 6)
		if textHeight == 0 or height > top + text + 6 then
			top = math.floor((height - text) / 2)
		end
	end
	self.TitleLabel.Position = UDim2.fromOffset(11, top)
	self.DescriptionLabel.Position = UDim2.fromOffset(17, top + titleHeight + (titleHeight > 0 and 3 or 0))
	if self.Height ~= height then
		self.Height = height
		self.Frame.Size = UDim2.new(1, 0, 0, height)
		self.Section:Refit()
	end
end

function Element:Reserve(width)
	self.Reserved = width
	self.TitleLabel.Size = UDim2.new(1, -22 - width, 0, 17)
	self.DescriptionLabel.Size = UDim2.new(1, -35 - width, 0, 16)
	self:LayoutLinks()
	self:Fit()
end

function Element:SetTitle(text)
	self.Title = tostring(text)
	self.TitleLabel.Text = self.Title
	self.TitleLabel.Visible = self.Title ~= ""
	self:Fit()
	return self
end

function Element:SetDescription(text)
	self.Description = tostring(text)
	local label = self.DescriptionLabel
	label.Visible = self.Description ~= ""
	self.Links = hasLinks(self.Description) and splitLinks(self.Description) or nil
	if self.Links then
		label.RichText = true
		label.TextWrapped = false
		if not table.find(self.Window.Linked, self) then
			table.insert(self.Window.Linked, self)
		end
		self:LayoutLinks()
	else
		for _, button in self.LinkButtons do
			button:Destroy()
		end
		self.LinkButtons = {}
		label.RichText = false
		label.TextWrapped = true
		label.Text = self.Description
	end
	self:Fit()
	return self
end

function Element:LayoutLinks()
	if not self.Links then
		return
	end
	local width = self.Window:CardWidth() - 35 - self.Reserved
	local lines, current = {}, { Text = "", Runs = {} }
	local function push(word, flag, gap)
		local joined = current.Text .. (gap and " " or "") .. word
		if current.Text ~= "" and gap and textWidth(joined, 16, REGULAR) > width then
			table.insert(lines, current)
			current = { Text = "", Runs = {} }
			gap = false
			joined = word
		end
		local last = current.Runs[#current.Runs]
		if last and last.Flag == flag then
			last.Text ..= (gap and " " or "") .. word
		else
			if gap and last then
				last.Text ..= last.Flag and "" or " "
			end
			table.insert(current.Runs, {
				Text = word,
				Flag = flag,
				Lead = gap and last and last.Flag and " " or "",
				Start = #joined - #word,
			})
		end
		current.Text = joined
	end
	local spaced = false
	for _, part in self.Links do
		local target = part.Flag and Library.Flags[part.Flag]
		local text = part.Text or target and target.Title or part.Flag
		for lead, word in string.gmatch(text, "(%s*)(%S+)") do
			push(word, part.Flag, spaced or lead ~= "")
			spaced = false
		end
		spaced = string.match(text, "%s$") ~= nil
	end
	table.insert(lines, current)

	for _, button in self.LinkButtons do
		button:Destroy()
	end
	self.LinkButtons = {}
	local output = {}
	for index, line in lines do
		local pieces = {}
		for _, run in line.Runs do
			local text = escape(run.Text)
			if run.Flag then
				text = colored(`<u>{text}</u>`, "Accent")
				local left = run.Start > 0 and textWidth(string.sub(line.Text, 1, run.Start), 16, REGULAR) or 0
				local button = make("TextButton", {
					Position = UDim2.fromOffset(left - 2, (index - 1) * 16 - 1),
					Size = UDim2.fromOffset(textWidth(run.Text, 16, REGULAR) + 4, 18),
					ZIndex = 4,
					Parent = self.DescriptionLabel,
				})
				button.Activated:Connect(function()
					self.Window:Reveal(run.Flag)
				end)
				table.insert(self.LinkButtons, button)
			end
			table.insert(pieces, run.Lead .. text)
		end
		table.insert(output, table.concat(pieces))
	end
	self.DescriptionLabel.Text = table.concat(output, "\n")
end

function Element:Refresh()
	local visible = self.Shown
	local rule = self.Options.ShowWhen
	if visible and rule then
		if type(rule) == "function" then
			local ok, result = pcall(rule)
			visible = ok and result and true or false
		else
			local flag, expected = rule, true
			if type(rule) == "table" then
				flag, expected = rule[1], rule[2]
			end
			local target = Library.Flags[flag]
			local value = target and target.Value
			if type(value) == "table" and target.Has then
				visible = target:Has(expected)
			else
				visible = value == expected
			end
		end
	end
	if self.Visible ~= visible then
		self.Visible = visible
		self.Frame.Visible = visible
		self.Section:Refit(true)
	end
end

function Element:SetVisible(visible)
	self.Shown = visible and true or false
	self:Refresh()
	return self
end

function Element:SetDisabled(disabled)
	disabled = disabled and true or false
	if self.Mirror then
		self.Mirror:SetDisabled(disabled)
	end
	if self.Disabled == disabled then
		return self
	end
	self.Disabled = disabled
	if not self.Shade then
		self.Shade = make("TextButton", {
			Name = "Shade",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 10,
			Paint = { BackgroundColor3 = "Row" },
			Parent = self.Frame,
		})
	end
	if disabled then
		self.Shade.Visible = true
		tween(self.Shade, 0.2, { BackgroundTransparency = 0.45 })
	else
		tween(self.Shade, 0.2, { BackgroundTransparency = 1 })
		after(0.2, function()
			self.Shade.Visible = self.Disabled
		end)
	end
	return self
end

function Element:Get()
	return self.Value
end

function Element:OnChanged(callback)
	table.insert(self.Listeners, callback)
	return self
end

function Element:Emit()
	local where = self.Flag or self.Title
	call(where, self.Callback, self.Value)
	for _, listener in self.Listeners do
		call(where, listener, self.Value)
	end
end

function Element:Edit(...)
	self.Window:Remember(self)
	self:Set(...)
end

function Element:Commit(value, silent)
	self.Value = value
	if not silent then
		self:Emit()
	end
	if self.Mirror then
		self.Mirror:Load(self:Save(), true)
	end
	self.Window:CheckVisibility()
	if self.Flag then
		self.Window:QueueSave()
	end
end

function Element:Save()
	return self.Value
end

function Element:Load(value, silent)
	self:Set(value, silent)
end

function Element:Reset()
	if self.Set and self.Default ~= nil then
		self:Set(self.Default)
	end
	return self
end

function Element:Reveal()
	self.Window:Reveal(self)
	return self
end

function Element:Destroy()
	if self.Mirror then
		self.Mirror:Destroy()
		self.Mirror = nil
	end
	if self.Source and self.Source.Mirror == self then
		self.Source.Mirror = nil
	end
	local function drop(from, value)
		local index = table.find(from, value or self)
		if index then
			table.remove(from, index)
		end
	end
	if self.Keybind then
		drop(self.Window.Keys, self.Keybind)
		if self.Keybind.Flag and Library.Flags[self.Keybind.Flag] == self.Keybind then
			Library.Flags[self.Keybind.Flag] = nil
		end
	end
	drop(self.Window.Keys)
	if self.Window.Hovered == self then
		self.Window.Hovered = nil
	end
	drop(self.Card.Items)
	drop(self.Window.Elements)
	drop(self.Window.Conditional)
	drop(self.Window.Linked)
	if self.Flag and Library.Flags[self.Flag] == self then
		Library.Flags[self.Flag] = nil
	end
	if Library.Listening == self then
		Library.Listening = nil
	end
	self.Frame:Destroy()
	if #self.Card.Items == 0 then
		drop(self.Section.Cards, self.Card)
		self.Window:DropLight(self.Card)
		self.Card.Frame:Destroy()
	end
	self.Section:Refit(true)
end

local function rightSide(self, width, height)
	return make("Frame", {
		Name = "Control",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -11, 0.5, 0),
		Size = UDim2.fromOffset(width, height),
		BackgroundTransparency = 1,
		ZIndex = 3,
		Parent = self.Frame,
	})
end

local function under(self, height)
	self.Below = make("Frame", {
		Name = "Control",
		Position = UDim2.fromOffset(11, 45),
		Size = UDim2.new(1, -22, 0, height),
		BackgroundTransparency = 1,
		ZIndex = 3,
		Parent = self.Frame,
	})
	self.BelowHeight = height
	self:Fit()
	return self.Below
end

local function field(properties)
	local border = stroke("Text", 0.8)
	properties.Paint = properties.Paint or { BackgroundColor3 = "Field" }
	local button = make("TextButton", properties, { corner(5), border })
	button.BackgroundTransparency = 0
	button.ClipsDescendants = true
	hover(button, function()
		tween(border, 0.15, { Transparency = math.min(0.5, border:GetAttribute("Rest") or 0.8) })
	end, function()
		tween(border, 0.25, { Transparency = border:GetAttribute("Rest") or 0.8 })
	end)
	return button, border
end

local Toggle = kind("Toggle")

function Build:AddToggle(flag, options)
	flag, options = read(flag, options, "Toggle")
	local chip = options.Keybind ~= nil and 58 or 0
	local self = newItem(self, Toggle, flag, options, 43 + chip)
	self.Minimum = 37

	local hit = make("TextButton", {
		Name = "Hit",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		Parent = self.Frame,
	})
	local side = rightSide(self, 43 + chip, 29)
	local border = stroke("Text", 0.8)
	local track = make("Frame", {
		Name = "Track",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(1, 0.5),
		Size = UDim2.fromOffset(43, 23),
		Paint = { BackgroundColor3 = "Field" },
		Parent = side,
	}, { pill(), border, gloss() })
	local glow = shadow(12, 1, 0, "Accent")
	if glow then
		glow.Parent = track
	end
	self.Glow = glow
	local knob = make("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		Parent = track,
	}, { pill() })
	self.Track, self.Knob, self.Border = track, knob, border

	hit.Activated:Connect(function()
		self:Edit(not self.Value)
	end)
	hit.InputBegan:Connect(function(input)
		if PRESS[input.UserInputType] then
			self:Render(0.2, 20)
		end
	end)
	hit.InputEnded:Connect(function(input)
		if PRESS[input.UserInputType] then
			self:Render(0.25)
		end
	end)
	hover(hit, function()
		tween(border, 0.15, { Transparency = self.Value and 1 or 0.5 })
	end, function()
		self:Render(0.25)
	end)

	self.Default = options.Default and true or false
	self.Value = self.Default
	self:Render()
	if chip > 0 then
		self.Keybind = self:AttachKey(side, options.Keybind)
	end
	self.Side = side
	return self
end

function Toggle:AddKey(default)
	if self.Keybind then
		return self.Keybind
	end
	self:Reserve(43 + 58 + 12)
	self.Side.Size = UDim2.fromOffset(43 + 58, 29)
	self.Keybind = self:AttachKey(self.Side, default)
	self.Keybind.Added = true
	return self.Keybind
end

function Toggle:RemoveKey()
	local key = self.Keybind
	if not key then
		return self
	end
	self.Keybind = nil
	if Library.Listening == key then
		Library.Listening = nil
	end
	local index = table.find(self.Window.Keys, key)
	if index then
		table.remove(self.Window.Keys, index)
	end
	if key.Flag and Library.Flags[key.Flag] == key then
		Library.Flags[key.Flag] = nil
		if self.Window.Stored then
			self.Window.Stored[key.Flag] = nil
		end
	end
	key.Button:Destroy()
	self.Side.Size = UDim2.fromOffset(43, 29)
	self:Reserve(43 + 12)
	self.Window:QueueSave()
	return self
end

function Toggle:Render(time, width)
	width = width or 16
	local on = self.Value
	local goal = {
		Position = UDim2.new(0, on and 40 - width or 3, 0.5, 0),
		Size = UDim2.fromOffset(width, 16),
	}
	role(self.Track, "BackgroundColor3", on and "Accent" or "Field", time)
	if time then
		tween(self.Knob, time, goal)
		tween(self.Border, time, { Transparency = on and 1 or 0.8 })
		if self.Glow then
			tween(self.Glow, time, { Transparency = on and 0.62 or 1 })
		end
	else
		self.Knob.Position = goal.Position
		self.Knob.Size = goal.Size
		self.Border.Transparency = on and 1 or 0.8
		if self.Glow then
			self.Glow.Transparency = on and 0.62 or 1
		end
	end
end

function Toggle:Set(value, silent)
	value = value and true or false
	if value == self.Value then
		self:Render(0.25)
		return self
	end
	self.Value = value
	self:Render(0.3)
	self:Commit(value, silent)
	return self
end

function Toggle:Toggle()
	return self:Set(not self.Value)
end

local Slider = kind("Slider")

function Build:AddSlider(flag, options)
	flag, options = read(flag, options, "Slider")
	local self = newItem(self, Slider, flag, options)
	self.Min = options.Min or 0
	self.Max = options.Max or 100
	self.Step = options.Step or (self.Max - self.Min <= 1 and 0.01 or 1)
	local below = under(self, 31)

	local area = make("TextButton", {
		Name = "Area",
		Size = UDim2.new(1, -140, 1, 0),
		Parent = below,
	})
	local track = make("Frame", {
		Name = "Track",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, 0, 0, 7),
		Paint = { BackgroundColor3 = "Field" },
		Parent = area,
	}, { pill() })
	self.Fill = make("Frame", {
		Name = "Fill",
		Size = UDim2.new(0, 8, 1, 0),
		Paint = { BackgroundColor3 = "Accent" },
		Parent = track,
	}, { pill(), gloss() })
	self.Knob = make("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		ZIndex = 2,
		Parent = area,
	}, { pill() })
	self.Glow = shadow(14, 1, 0, "Accent")
	if self.Glow then
		self.Glow.Parent = self.Knob
	end
	local function lift(size, transparency, time, style)
		tween(self.Knob, time, { Size = UDim2.fromOffset(size, size) }, style)
		if self.Glow then
			tween(self.Glow, time, { Transparency = transparency })
		end
	end

	local function stepper(name, image, position, direction)
		local button = field({
			Name = name,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, position, 0.5, 0),
			Size = UDim2.fromOffset(29, 29),
			Parent = below,
		})
		local glyph = icon(image, 16, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Transparency = 0.12,
			Parent = button,
		})
		local held, ran, at = 0, false, nil
		local function release()
			held += 1
			tween(glyph, 0.2, { Size = UDim2.fromOffset(16, 16) })
		end
		button.MouseButton1Down:Connect(function()
			held += 1
			local token = held
			ran, at = false, self.Tab.Scroll.CanvasPosition
			tween(glyph, 0.12, { Size = UDim2.fromOffset(12, 12) })
			task.delay(0.4, function()
				local wait = 0.09
				while
					held == token
					and self.Tab.Scroll.CanvasPosition == at
					and not Library.Unloaded
					and button.Parent
				do
					ran = true
					self:Edit(self.Value + self.Step * direction)
					task.wait(wait)
					wait = math.max(0.02, wait * 0.94)
				end
			end)
		end)
		button.Activated:Connect(function()
			if not ran and (not at or self.Tab.Scroll.CanvasPosition == at) then
				self:Edit(self.Value + self.Step * direction)
			end
		end)
		button.MouseButton1Up:Connect(release)
		button.MouseLeave:Connect(release)
		return button
	end
	stepper("Minus", "minus", -99, -1)
	stepper("Plus", "plus", 0, 1)

	local box = field({
		Name = "Value",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -32, 0.5, 0),
		Size = UDim2.fromOffset(64, 29),
		Parent = below,
	})
	local input = make("TextBox", {
		Size = UDim2.new(1, -8, 1, 0),
		Position = UDim2.fromOffset(4, 0),
		ClearTextOnFocus = false,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Paint = { TextColor3 = "Text" },
		Parent = box,
	})
	self.Input = input
	input.Focused:Connect(function()
		input.Text = tostring(self.Value)
		input.CursorPosition = #input.Text + 1
		input.SelectionStart = 1
	end)
	input.FocusLost:Connect(function()
		local number = tonumber((string.match(input.Text, "-?[%d%.]+")))
		if number then
			self:Edit(number)
		end
		self:Render()
	end)

	local function follow(change)
		local left = area.AbsolutePosition.X + 8 * Library.Scale
		local span = area.AbsoluteSize.X - 16 * Library.Scale
		local ratio = span > 0 and math.clamp((change.Position.X - left) / span, 0, 1) or 0
		self:Edit(self.Min + (self.Max - self.Min) * ratio)
	end
	local from, live
	local function rest()
		if not live then
			lift(16, 1, 0.25)
		end
	end
	local function take()
		live = true
		self.Tab.Scroll.ScrollingEnabled = false
		lift(20, 0.25, 0.2, Back)
	end
	drag(area, function(change)
		from, live = change.Position, false
		if change.UserInputType ~= Enum.UserInputType.Touch then
			take()
			follow(change)
		end
		return true
	end, function(change)
		if not live and from then
			local moved = change.Position - from
			if math.abs(moved.X) > 8 and math.abs(moved.X) > math.abs(moved.Y) then
				take()
			elseif math.abs(moved.Y) > 8 then
				from = nil
			end
		end
		if live then
			follow(change)
		end
	end, function()
		if not live and from and not popover then
			follow({ Position = from })
		end
		self.Tab.Scroll.ScrollingEnabled = true
		live = false
		rest()
	end)
	hover(area, function()
		if not live then
			lift(18, 0.6, 0.15)
		end
	end, rest)

	self.Default = self:Snap(options.Default or self.Min)
	self.Value = self.Default
	self:Render()
	return self
end

function Slider:Snap(value)
	value = tonumber(value) or self.Min
	if value ~= value then
		value = self.Min
	end
	if self.Step <= 0 then
		return math.clamp(value, self.Min, self.Max)
	end
	local steps = math.round((value - self.Min) / self.Step)
	local snapped = math.clamp(self.Min + steps * self.Step, self.Min, self.Max)
	if value >= self.Max then
		snapped = self.Max
	end
	local decimals = 0
	for _, number in { self.Step, self.Min, self.Max } do
		local digits = string.match(string.format("%.6f", number), "%.(%d-)0*$")
		decimals = math.max(decimals, #digits)
	end
	return tonumber(string.format(`%.{decimals}f`, snapped))
end

function Slider:Format(value)
	local options = self.Options
	if type(options.Format) == "function" then
		local ok, text = pcall(options.Format, value)
		if ok then
			return tostring(text)
		end
	end
	return `{options.Prefix or ""}{value}{options.Suffix or ""}`
end

function Slider:Render(time)
	local span = self.Max - self.Min
	local ratio = span ~= 0 and math.clamp((self.Value - self.Min) / span, 0, 1) or 0
	local at = UDim.new(ratio, 8 - 16 * ratio)
	local fill = { Size = UDim2.new(at, UDim.new(1, 0)) }
	local knob = { Position = UDim2.new(at, UDim.new(0.5, 0)) }
	if time then
		tween(self.Fill, time, fill)
		tween(self.Knob, time, knob)
	else
		self.Fill.Size = fill.Size
		self.Knob.Position = knob.Position
	end
	if not self.Input:IsFocused() then
		self.Input.Text = self:Format(self.Value)
	end
end

function Slider:Set(value, silent)
	value = self:Snap(value)
	if value == self.Value then
		self:Render(0.12)
		return self
	end
	self.Value = value
	self:Render(0.12)
	self:Commit(value, silent)
	return self
end

function Slider:SetRange(min, max, step)
	self.Min = min or self.Min
	self.Max = max or self.Max
	self.Step = step or self.Step
	if self.Mirror then
		self.Mirror:SetRange(min, max, step)
	end
	local value = self:Snap(self.Value)
	if value ~= self.Value then
		self:Set(value)
	else
		self:Render(0.2)
	end
	return self
end

local Dropdown = kind("Dropdown")

function Build:AddDropdown(flag, options)
	flag, options = read(flag, options, "Dropdown")
	local width = options.Width or 190
	local self = newItem(self, Dropdown, flag, options, width)
	self.Minimum = 42
	self.Multi = options.Multi and true or false
	self.Values = table.clone(options.Values or {})
	self.Players = options.Players and true or false

	local side = rightSide(self, width, 29)
	local button = field({ Name = "Field", Size = UDim2.fromScale(1, 1), Parent = side })
	self.Label = make("TextLabel", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -38, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Paint = { TextColor3 = "Text" },
		Parent = button,
	})
	self.Arrow = icon("chevron-down", 18, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -7, 0.5, 0),
		Transparency = 0.25,
		Parent = button,
	})
	self.Field = button
	button.Activated:Connect(function(input)
		ripple(button, input)
		if popover and popover.Anchor == button then
			closePopover()
		else
			self:Open()
		end
	end)

	if self.Players then
		self:ReadPlayers()
		track(Players.PlayerAdded, function()
			self:ReadPlayers()
		end)
		track(Players.PlayerRemoving, function(player)
			self:ReadPlayers(player)
		end)
	end
	self.Default = self:Accept(options.Default)
	self.Value = self.Multi and table.clone(self.Default) or self.Default
	self:Render()
	return self
end

function Dropdown:ReadPlayers(leaving)
	local names = {}
	for _, player in Players:GetPlayers() do
		if player ~= leaving and (self.Options.IncludeSelf or player ~= Players.LocalPlayer) then
			table.insert(names, player.Name)
		end
	end
	table.sort(names)
	self:SetValues(names)
end

function Dropdown:Accept(value)
	if self.Multi then
		local wanted, kept = {}, {}
		if type(value) == "table" then
			for key, item in value do
				if type(key) == "number" then
					wanted[item] = true
				elseif item then
					wanted[key] = true
				end
			end
		elseif value ~= nil then
			wanted[value] = true
		end
		for _, item in self.Values do
			if wanted[item] then
				wanted[item] = nil
				table.insert(kept, item)
				if self.Options.Limit and #kept >= self.Options.Limit then
					break
				end
			end
		end
		return kept
	end
	if value ~= nil and table.find(self.Values, value) then
		return value
	end
	return nil
end

function Dropdown:Has(value)
	if self.Multi then
		return table.find(self.Value, value) ~= nil
	end
	return self.Value == value
end

function Dropdown:Text(value)
	local names = self.Options.Names
	return tostring(names and names[value] or value)
end

function Dropdown:Render()
	local text
	if self.Multi then
		local parts = {}
		for _, value in self.Value do
			table.insert(parts, self:Text(value))
		end
		text = #parts > 0 and table.concat(parts, ", ") or nil
	else
		text = self.Value ~= nil and self:Text(self.Value) or nil
	end
	self.Label.Text = text or self.Options.Placeholder or "None"
	self.Label.TextTransparency = text and 0 or 0.35
	if self.Redraw then
		self.Redraw()
	end
end

function Dropdown:Set(value, silent, waiting)
	local accepted = self:Accept(value)
	if self.Waiting ~= waiting and self.Flag then
		self.Window:QueueSave()
	end
	self.Waiting = waiting
	if same(accepted, self.Value) then
		self:Render()
		return self
	end
	self.Value = accepted
	self:Render()
	self:Commit(accepted, silent)
	return self
end

function Dropdown:Load(value, silent)
	local count = type(value) == "table" and #value or 1
	local accepted = self:Accept(value)
	local got = self.Multi and #accepted or accepted ~= nil and 1 or 0
	self:Set(value, silent, got < count and value or nil)
end

function Dropdown:Save()
	return self.Waiting or self.Value
end

function Dropdown:Pick(value)
	self.Waiting = nil
	if not self.Multi then
		if self.Value == value then
			if self.Options.AllowNone then
				self:Edit(nil)
			end
		else
			self:Edit(value)
		end
		closePopover()
		return
	end
	local wanted = table.clone(self.Value)
	local index = table.find(wanted, value)
	if index then
		table.remove(wanted, index)
	elseif not self.Options.Limit or #wanted < self.Options.Limit then
		table.insert(wanted, value)
	end
	self:Edit(wanted)
end

function Dropdown:SetValues(values)
	self.Values = table.clone(values)
	if self.Mirror then
		self.Mirror:SetValues(values)
	end
	if self.Waiting ~= nil then
		self:Load(self.Waiting)
	elseif self.Value == nil and not self.Multi then
		self:Render()
	else
		self:Set(self.Value)
	end
	if self.Redraw then
		self.Redraw(true)
	end
	return self
end

function Dropdown:Open()
	local rowHeight = 28
	local searching = self.Options.Search
	if searching == nil then
		searching = #self.Values > 8
	end
	local top = searching and 38 or 5
	local count = math.clamp(#self.Values, 1, 9)
	local width = math.max(self.Options.Width or 190, 210)
	local body, height = openPopover(self.Field, width, top + count * rowHeight + 5, function()
		self.Redraw = nil
		tween(self.Arrow, 0.25, { Rotation = 0 })
	end)
	tween(self.Arrow, 0.25, { Rotation = 180 })

	local shown = self.Values
	local query
	if searching then
		local bar = make("Frame", {
			Position = UDim2.fromOffset(5, 5),
			Size = UDim2.new(1, -10, 0, 28),
			Paint = { BackgroundColor3 = "Field" },
			Parent = body,
		}, { corner(4) })
		icon("search", 16, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 7, 0.5, 0),
			Transparency = 0.35,
			Parent = bar,
		})
		query = make("TextBox", {
			Position = UDim2.fromOffset(30, 0),
			Size = UDim2.new(1, -36, 1, 0),
			PlaceholderText = "Search...",
			ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
			Paint = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
			Parent = bar,
		})
	end
	local scroll = make("ScrollingFrame", {
		Position = UDim2.fromOffset(5, top),
		Size = UDim2.new(1, -7, 0, height - top - 5),
		BackgroundTransparency = 1,
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.new(),
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		Paint = { ScrollBarImageColor3 = "Scroll" },
		Parent = body,
	})
	local empty = make("TextLabel", {
		Size = UDim2.new(1, -5, 0, rowHeight),
		Text = "Nothing found",
		TextTransparency = 0.35,
		Visible = false,
		Paint = { TextColor3 = "Text" },
		Parent = scroll,
	})

	local rows = {}
	local function draw()
		local first = math.floor(native(scroll.CanvasPosition.Y) / rowHeight)
		for index, row in rows do
			local slot = first + index
			local value = shown[slot]
			row.Value = value
			row.Button.Visible = value ~= nil
			if value ~= nil then
				local chosen = self:Has(value)
				row.Button.Position = UDim2.fromOffset(0, (slot - 1) * rowHeight + 1)
				row.Label.Text = self:Text(value)
				row.Label.TextTransparency = chosen and 0 or 0.25
				row.Check.Visible = chosen
				if row.Chosen ~= chosen or row.Shown ~= value then
					row.Button.BackgroundTransparency = chosen and 0.72 or 1
					row.Chosen, row.Shown = chosen, value
				end
			end
		end
	end
	local needed = math.ceil((height - top) / rowHeight) + 2
	for _ = 1, needed do
		local row = {}
		row.Button = make("TextButton", {
			Size = UDim2.new(1, -5, 0, rowHeight - 2),
			Visible = false,
			Paint = { BackgroundColor3 = "Accent" },
			Parent = scroll,
		}, { corner(4) })
		row.Label = make("TextLabel", {
			Position = UDim2.fromOffset(8, 0),
			Size = UDim2.new(1, -34, 1, 0),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Paint = { TextColor3 = "Text" },
			Parent = row.Button,
		})
		row.Check = icon("check", 16, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -7, 0.5, 0),
			Role = "Accent",
			Visible = false,
			Parent = row.Button,
		})
		hover(row.Button, function()
			tween(row.Button, 0.12, { BackgroundTransparency = row.Chosen and 0.62 or 0.87 })
		end, function()
			tween(row.Button, 0.2, { BackgroundTransparency = row.Chosen and 0.72 or 1 })
		end)
		row.Button.Activated:Connect(function()
			if row.Value ~= nil then
				self:Pick(row.Value)
			end
		end)
		table.insert(rows, row)
	end
	local function filter()
		local text = query and string.lower(query.Text) or ""
		if text == "" then
			shown = self.Values
		else
			shown = {}
			for _, value in self.Values do
				if string.find(string.lower(self:Text(value)), text, 1, true) then
					table.insert(shown, value)
				end
			end
		end
		empty.Visible = #shown == 0
		scroll.CanvasSize = UDim2.fromOffset(0, #shown * rowHeight)
		draw()
	end
	quiet(scroll)
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(draw)
	if query then
		query:GetPropertyChangedSignal("Text"):Connect(function()
			scroll.CanvasPosition = Vector2.zero
			filter()
		end)
	end
	self.Redraw = function(refilter)
		if refilter then
			filter()
		else
			draw()
		end
	end
	filter()
	local current = not self.Multi and self.Value ~= nil and table.find(shown, self.Value)
	if current and current > count then
		scroll.CanvasPosition = Vector2.new(0, (current - count) * rowHeight * Library.Scale)
	end
	if query and not UserInputService.TouchEnabled then
		query:CaptureFocus()
	end
end

local Input = kind("Input")

function Build:AddInput(flag, options)
	flag, options = read(flag, options, "Input")
	local wide = options.Wide and true or false
	local width = options.Width or 190
	local self = newItem(self, Input, flag, options, not wide and width or nil)
	self.Minimum = 42
	local holder = wide and under(self, 31) or rightSide(self, width, 29)
	local button, border = field({ Name = "Field", Size = UDim2.fromScale(1, 1), Parent = holder })
	local box = make("TextBox", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -20, 1, 0),
		PlaceholderText = options.Placeholder or "",
		ClearTextOnFocus = options.Clear and true or false,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClipsDescendants = true,
		Paint = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
		Parent = button,
	})
	self.Box = box
	button.Activated:Connect(function()
		box:CaptureFocus()
	end)
	box.Focused:Connect(function()
		border:SetAttribute("Rest", 0.1)
		role(border, "Color", "Accent", 0.15)
		tween(border, 0.15, { Transparency = 0.1 })
	end)
	box.FocusLost:Connect(function(enter)
		border:SetAttribute("Rest", nil)
		role(border, "Color", "Text", 0.2)
		tween(border, 0.2, { Transparency = 0.8 })
		if box.Text ~= self.Value then
			self:Edit(box.Text)
		end
		if enter and options.OnEnter then
			call(self.Title, options.OnEnter, self.Value)
		end
	end)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		local text = box.Text
		if options.Numeric then
			text = string.gsub(text, "[^%d%.%-]", "")
		end
		if options.MaxLength and #text > options.MaxLength then
			text = string.sub(text, 1, options.MaxLength)
		end
		if text ~= box.Text then
			box.Text = text
		elseif options.Live and box:IsFocused() and text ~= self.Value then
			if not options.Numeric or text == "" or tonumber(text) then
				self:Commit(text)
			end
		end
	end)
	self.Default = tostring(options.Default or "")
	self.Value = self.Default
	box.Text = self.Value
	return self
end

function Input:Set(value, silent)
	value = tostring(value == nil and "" or value)
	if self.Options.Numeric and value ~= "" and not tonumber(value) then
		value = self.Value
	end
	self.Box.Text = value
	if value ~= self.Value then
		self:Commit(value, silent)
	end
	return self
end

local KEY_NAMES = {
	MouseButton1 = "MB1",
	MouseButton2 = "MB2",
	MouseButton3 = "MB3",
	LeftControl = "L Ctrl",
	RightControl = "R Ctrl",
	LeftShift = "L Shift",
	RightShift = "R Shift",
	LeftAlt = "L Alt",
	RightAlt = "R Alt",
	Backquote = "`",
	Escape = "Esc",
	PageUp = "PgUp",
	PageDown = "PgDn",
	Return = "Enter",
}

local DIGITS = { "Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
for index, name in DIGITS do
	KEY_NAMES[name] = tostring(index - 1)
end

local KEY_CODES = {}
for name, short in KEY_NAMES do
	KEY_CODES[short] = name
end

local function keyName(value)
	if typeof(value) == "EnumItem" then
		return value.Name
	end
	if type(value) == "string" and value ~= "" and value ~= "None" then
		return KEY_CODES[value] or value
	end
	return nil
end

local function inputKey(input)
	if input.UserInputType == Enum.UserInputType.Keyboard or string.find(input.UserInputType.Name, "Gamepad") then
		return input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode.Name or nil
	end
	if string.find(input.UserInputType.Name, "MouseButton") then
		return input.UserInputType.Name
	end
	return nil
end

local function keyText(name)
	return name and (KEY_NAMES[name] or name) or "None"
end

local Keybind = kind("Keybind")
local MODES = { "Toggle", "Hold", "Press" }

local function buildKey(self, parent, width)
	local button, border = field({
		Name = "Key",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(width, width < 60 and 23 or 29),
		TextSize = width < 60 and 15 or 17,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Paint = { BackgroundColor3 = "Button", TextColor3 = "Text" },
		Parent = parent,
	})
	self.Button, self.Border = button, border
	button.Activated:Connect(function(input)
		if input and input.UserInputType == Enum.UserInputType.MouseButton2 then
			return
		end
		task.defer(function()
			self:Listen()
		end)
	end)
	table.insert(self.Window.Keys, self)
	self:Render()
end

function Build:AddKeybind(flag, options)
	flag, options = read(flag, options, "Keybind")
	local self = newItem(self, Keybind, flag, options, 100)
	self.Minimum = 42
	self.Mode = options.Mode or "Toggle"
	self.FixedMode = options.FixedMode
	self.Active = false
	self.Value = keyName(options.Default)
	self.Default = self.Value
	buildKey(self, rightSide(self, 100, 29), 100)
	return self
end

function Element:AttachKey(parent, default)
	local flag = self.Flag and `{self.Flag}Key`
	if flag and Library.Flags[flag] then
		flag = `{self.Flag}@Key`
	end
	local key = setmetatable({
		Title = `{self.Title} key`,
		Flag = flag or nil,
		Options = {},
		Listeners = {},
		Window = self.Window,
		Owner = self,
		Mode = "Toggle",
		Active = false,
		Value = keyName(default),
	}, Keybind)
	key.Default = key.Value
	key.Callback = nil
	if key.Flag then
		Library.Flags[key.Flag] = key
		table.insert(self.Window.Hidden, key)
	end
	buildKey(key, parent, 50)
	return key
end

function Keybind:Render()
	self.Button.Text = Library.Listening == self and "..." or keyText(self.Value)
	self.Button.TextTransparency = self.Value and 0 or 0.35
end

function Keybind:Listen()
	if Library.Listening then
		Library.Listening:StopListening()
	end
	Library.Listening = self
	self.Border:SetAttribute("Rest", 0)
	role(self.Border, "Color", "Accent", 0.15)
	tween(self.Border, 0.15, { Transparency = 0 })
	self:Render()
end

function Keybind:StopListening()
	if Library.Listening == self then
		Library.Listening = nil
	end
	self.Border:SetAttribute("Rest", nil)
	role(self.Border, "Color", "Text", 0.2)
	tween(self.Border, 0.2, { Transparency = 0.8 })
	self:Render()
end

function Keybind:Capture(input)
	local name = inputKey(input)
	if not name then
		return
	end
	if name == "Escape" then
		self:StopListening()
		return
	end
	if name == "Backspace" or name == "Delete" then
		name = nil
	end
	self:StopListening()
	self:Edit(name)
end

function Keybind:SetMode(mode)
	if table.find(MODES, mode) and mode ~= self.Mode then
		self.Mode = mode
		if self.Active then
			self.Active = false
			call(self.Title, self.Callback, false)
		end
		self.Window:QueueSave()
	end
	return self
end

function Keybind:Set(value, silent)
	value = keyName(value)
	if value ~= self.Value then
		self.Value = value
		self:Render()
		if not silent then
			call(self.Title, self.Options.OnRebind, value)
			for _, listener in self.Listeners do
				call(self.Title, listener, value)
			end
		end
		self.Window:QueueSave()
	else
		self:Render()
	end
	return self
end

function Keybind:Emit() end

function Keybind:Reset()
	return self:Set(self.Default)
end

function Keybind:IsActive()
	return self.Active
end

function Keybind:Down()
	if self.Owner then
		if self.Owner.Disabled then
			return
		end
		if self.Mode == "Hold" then
			self.Held = true
			self.Owner:Set(true)
		else
			self.Owner:Toggle()
		end
		return
	end
	if self.Disabled then
		return
	end
	if self.Mode == "Press" then
		call(self.Title, self.Callback, true)
		return
	end
	self.Active = self.Mode == "Hold" or not self.Active
	call(self.Title, self.Callback, self.Active)
end

function Keybind:Up()
	local held = self.Held
	self.Held = false
	if self.Mode ~= "Hold" then
		return
	end
	if self.Owner then
		if held then
			self.Owner:Set(false)
		end
	elseif self.Active then
		self.Active = false
		call(self.Title, self.Callback, false)
	end
end

function Keybind:Save()
	return { Key = self.Value or "None", Mode = self.Mode }
end

function Keybind:Load(value, silent)
	if type(value) ~= "table" then
		value = { Key = value }
	end
	self:SetMode(value.Mode)
	self:Set(value.Key, silent)
end

local ColorPicker = kind("ColorPicker")

function Build:AddColorPicker(flag, options)
	flag, options = read(flag, options, "ColorPicker")
	local self = newItem(self, ColorPicker, flag, options, 43)
	self.Minimum = 37
	self.Alpha = options.Alpha or 0
	self.HasAlpha = options.Alpha ~= nil
	local side = rightSide(self, 43, 23)
	self.Swatch = field({ Name = "Swatch", Size = UDim2.fromScale(1, 1), Parent = side })
	self.Swatch.Activated:Connect(function()
		if popover and popover.Anchor == self.Swatch then
			closePopover()
		else
			self:Open()
		end
	end)
	self.Default = typeof(options.Default) == "Color3" and options.Default or Color3.new(1, 1, 1)
	self.DefaultAlpha = self.Alpha
	self.Value = self.Default
	self.Hue, self.Sat, self.Val = self.Value:ToHSV()
	self:Render()
	return self
end

function ColorPicker:Render()
	self.Swatch.BackgroundColor3 = self.Value
	self.Swatch:SetAttribute("BackgroundColor3", nil)
	if self.Redraw then
		self.Redraw()
	end
end

function ColorPicker:Set(value, alpha, silent)
	if type(value) == "string" then
		local ok, color = pcall(Color3.fromHex, value)
		value = ok and color or nil
	end
	if typeof(value) ~= "Color3" then
		return self
	end
	if type(alpha) == "boolean" then
		silent, alpha = alpha, nil
	end
	alpha = math.clamp(alpha or self.Alpha, 0, 1)
	if value:ToHex() == self.Value:ToHex() and alpha == self.Alpha then
		return self
	end
	if value ~= self.Value then
		local hue, sat, val = value:ToHSV()
		if sat > 0 and val > 0 then
			self.Hue = hue
		end
		if val > 0 then
			self.Sat = sat
		end
		self.Val = val
	end
	self.Value, self.Alpha = value, alpha
	self:Render()
	self:Commit(value, silent)
	return self
end

function ColorPicker:Reset()
	return self:Set(self.Default, self.DefaultAlpha)
end

function ColorPicker:Emit()
	local where = self.Flag or self.Title
	call(where, self.Callback, self.Value, self.Alpha)
	for _, listener in self.Listeners do
		call(where, listener, self.Value, self.Alpha)
	end
end

function ColorPicker:Save()
	return { Hex = self.Value:ToHex(), Alpha = self.Alpha }
end

function ColorPicker:Load(value, silent)
	if type(value) == "table" then
		self:Set(value.Hex, tonumber(value.Alpha), silent)
	else
		self:Set(value, nil, silent)
	end
end

function ColorPicker:Open()
	local extra = self.HasAlpha and 22 or 0
	local body = openPopover(self.Swatch, 230, 212 + extra, function()
		self.Redraw = nil
	end, true)
	local plane = make("TextButton", {
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(210, 130),
		ClipsDescendants = true,
		Parent = body,
	}, {
		corner(4),
		make("Frame", { Name = "White", Size = UDim2.fromScale(1, 1) }, {
			corner(4),
			make("UIGradient", { Transparency = NumberSequence.new(0, 1) }),
		}),
		make("Frame", { Name = "Black", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new() }, {
			corner(4),
			make("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }),
		}),
	})
	plane.BackgroundTransparency = 0
	local function dot(parent, zindex)
		return make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(12, 12),
			ZIndex = zindex or 3,
			Parent = parent,
		}, {
			pill(),
			make("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }),
		})
	end
	local point = dot(plane)
	local function bar(y)
		local frame = make("TextButton", {
			Position = UDim2.fromOffset(10, y),
			Size = UDim2.fromOffset(210, 12),
			Parent = body,
		}, { pill() })
		frame.BackgroundTransparency = 0
		return frame, dot(frame)
	end
	local hues = {}
	for index = 0, 6 do
		table.insert(hues, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6 % 1, 1, 1)))
	end
	local hueBar, huePoint = bar(150)
	make("UIGradient", { Color = ColorSequence.new(hues), Parent = hueBar })
	local alphaBar, alphaPoint, alphaFill
	if self.HasAlpha then
		alphaBar, alphaPoint = bar(172)
		role(alphaBar, "BackgroundColor3", "Field")
		alphaFill = make("Frame", { Size = UDim2.fromScale(1, 1), Parent = alphaBar }, {
			pill(),
			make("UIGradient", { Transparency = NumberSequence.new(1, 0) }),
		})
	end
	local preview = make("Frame", {
		Position = UDim2.fromOffset(10, 172 + extra),
		Size = UDim2.fromOffset(43, 29),
		Parent = body,
	}, { corner(5), stroke("Text", 0.8) })
	local hexField = field({
		Position = UDim2.fromOffset(61, 172 + extra),
		Size = UDim2.fromOffset(159, 29),
		Parent = body,
	})
	local hex = make("TextBox", {
		Size = UDim2.new(1, -20, 1, 0),
		Position = UDim2.fromOffset(10, 0),
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = hexField,
	})
	self.Redraw = function()
		local pure = Color3.fromHSV(self.Hue, 1, 1)
		plane.BackgroundColor3 = pure
		point.Position = UDim2.fromScale(self.Sat, 1 - self.Val)
		point.BackgroundColor3 = self.Value
		huePoint.Position = UDim2.fromScale(self.Hue, 0.5)
		huePoint.BackgroundColor3 = pure
		preview.BackgroundColor3 = self.Value
		preview.BackgroundTransparency = self.Alpha
		if alphaBar then
			alphaFill.BackgroundColor3 = self.Value
			alphaPoint.Position = UDim2.fromScale(1 - self.Alpha, 0.5)
			alphaPoint.BackgroundColor3 = self.Value
		end
		if not hex:IsFocused() then
			hex.Text = `#{string.upper(self.Value:ToHex())}`
		end
	end
	local function ratio(target, input)
		local at = Vector2.new(input.Position.X, input.Position.Y) - target.AbsolutePosition
		return math.clamp(at.X / target.AbsoluteSize.X, 0, 1), math.clamp(at.Y / target.AbsoluteSize.Y, 0, 1)
	end
	local function apply(alpha)
		self.Window:Remember(self)
		self.Value = Color3.fromHSV(self.Hue, self.Sat, self.Val)
		self.Alpha = alpha or self.Alpha
		self:Render()
		self:Commit(self.Value)
	end
	local function pickPlane(input)
		local x, y = ratio(plane, input)
		self.Sat, self.Val = x, 1 - y
		apply()
	end
	local function pickHue(input)
		self.Hue = math.min(ratio(hueBar, input), 0.9999)
		apply()
	end
	drag(plane, pickPlane, pickPlane)
	drag(hueBar, pickHue, pickHue)
	if alphaBar then
		local function pickAlpha(input)
			apply(1 - (ratio(alphaBar, input)))
		end
		drag(alphaBar, pickAlpha, pickAlpha)
	end
	hex.FocusLost:Connect(function()
		self:Edit((string.gsub(hex.Text, "%s", "")))
		if self.Redraw then
			self.Redraw()
		end
	end)
	self.Redraw()
end

local Button = kind("Button")

local function buttonWidth(text, options)
	local width = textWidth(text, 17, REGULAR)
	if type(options.Confirm) == "string" then
		width = math.max(width, textWidth(options.Confirm, 17, REGULAR))
	end
	return math.max(72, math.ceil(width) + 28)
end

function Build:AddButton(title, callback)
	local options = titled(title, callback)
	local text = options.Text or "Run"
	local width = buttonWidth(text, options)
	local self = newItem(self, Button, options.Flag, options, width)
	if self.Flag then
		self.Fixed = true
	end
	self.Minimum = 42
	self.Text = text
	local side = rightSide(self, width, 29)
	local button, border = field({
		Name = "Button",
		Size = UDim2.fromScale(1, 1),
		Text = text,
		Paint = {
			BackgroundColor3 = options.Primary and "Accent" or "Button",
			TextColor3 = options.Primary and "Background" or "Text",
		},
		Parent = side,
	})
	if options.Primary then
		button.FontFace = BOLD
		border.Transparency = 1
		border:SetAttribute("Rest", 1)
		gloss().Parent = button
		local glow = shadow(14, 0.65, 0, "Accent")
		if glow then
			glow.Parent = button
		end
	end
	self.Side, self.Button, self.Border = side, button, border
	button.Activated:Connect(function(input)
		ripple(button, input)
		self:Press()
	end)
	return self
end

function Button:Press()
	if self.Disabled then
		return self
	end
	if self.Options.Confirm and not self.Asking then
		self.Asking = true
		self.Button.Text = type(self.Options.Confirm) == "string" and self.Options.Confirm or "Sure?"
		role(self.Button, "TextColor3", self.Options.Primary and "Background" or "Danger", 0.15)
		task.delay(2.5, function()
			self:Calm()
		end)
		return self
	end
	self:Calm()
	self:Emit()
	return self
end

function Button:Calm()
	if self.Asking then
		self.Asking = false
		self.Button.Text = self.Text
		role(self.Button, "TextColor3", self.Options.Primary and "Background" or "Text", 0.2)
	end
end

function Button:SetText(text)
	self.Text = tostring(text)
	self.Button.Text = self.Text
	local width = buttonWidth(self.Text, self.Options)
	self.Side.Size = UDim2.fromOffset(width, 29)
	self:Reserve(width + 12)
	return self
end

local Priority = kind("Priority")

function Build:AddPriority(flag, options)
	flag, options = read(flag, options, "Priority")
	local self = newItem(self, Priority, flag, options)
	self.Values = table.clone(options.Values or {})
	self.Default = table.clone(options.Default or self.Values)
	self.Rows = {}
	under(self, 28)
	self.Value = self:Accept(self.Default)
	self:Rebuild()
	return self
end

function Priority:Accept(value)
	local order, seen = {}, {}
	for _, item in type(value) == "table" and value or {} do
		if not seen[item] and table.find(self.Values, item) then
			seen[item] = true
			table.insert(order, item)
		end
	end
	for _, item in self.Values do
		if not seen[item] then
			seen[item] = true
			table.insert(order, item)
		end
	end
	return order
end

function Priority:Place(time, skip)
	for index, item in self.Value do
		local row = self.Rows[item]
		row.Number.Text = tostring(index)
		if row ~= skip then
			local goal = { Position = UDim2.fromOffset(0, (index - 1) * 32) }
			if time then
				tween(row.Frame, time, goal)
			else
				row.Frame.Position = goal.Position
			end
		end
	end
end

function Priority:Rebuild()
	for _, row in self.Rows do
		row.Frame:Destroy()
	end
	self.Rows = {}
	for _, item in self.Value do
		local border = stroke("Text", 0.8)
		local frame = make("TextButton", {
			Name = tostring(item),
			Size = UDim2.new(1, 0, 0, 28),
			Paint = { BackgroundColor3 = "Field" },
			Parent = self.Below,
		}, { corner(5), border })
		frame.BackgroundTransparency = 0
		local row = { Frame = frame }
		row.Number = make("TextLabel", {
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(0, 22, 1, 0),
			FontFace = BOLD,
			TextSize = 15,
			Paint = { TextColor3 = "Heading" },
			Parent = frame,
		})
		make("TextLabel", {
			Position = UDim2.fromOffset(34, 0),
			Size = UDim2.new(1, -66, 1, 0),
			Text = tostring(item),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Paint = { TextColor3 = "Text" },
			Parent = frame,
		})
		icon("grip-vertical", 16, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Transparency = 0.45,
			Parent = frame,
		})
		hover(frame, function()
			tween(border, 0.15, { Transparency = 0.45 })
		end, function()
			tween(border, 0.25, { Transparency = 0.8 })
		end)
		local grab, before = 0, nil
		drag(frame, function(input)
			local right = frame.AbsolutePosition.X + frame.AbsoluteSize.X
			if input.UserInputType == Enum.UserInputType.Touch and input.Position.X < right - 44 * Library.Scale then
				return false
			end
			self.Tab.Scroll.ScrollingEnabled = false
			grab = input.Position.Y - frame.AbsolutePosition.Y
			before = table.clone(self.Value)
			frame.ZIndex = 5
			role(frame, "BackgroundColor3", "Button", 0.15)
			return true
		end, function(input)
			local top = native(input.Position.Y - grab - self.Below.AbsolutePosition.Y)
			top = math.clamp(top, 0, (#self.Value - 1) * 32)
			frame.Position = UDim2.fromOffset(0, top)
			local target = math.round(top / 32) + 1
			local index = table.find(self.Value, item)
			if index and target ~= index then
				table.remove(self.Value, index)
				table.insert(self.Value, target, item)
				self:Place(0.2, row)
			end
		end, function()
			self.Tab.Scroll.ScrollingEnabled = true
			frame.ZIndex = 1
			role(frame, "BackgroundColor3", "Field", 0.2)
			self:Place(0.2)
			if before and not same(before, self.Value) then
				self.Window:Remember(self, before)
				self:Commit(table.clone(self.Value))
			end
		end)
		self.Rows[item] = row
	end
	self:Place()
	self.BelowHeight = math.max(28, #self.Value * 32 - 4)
	self.Below.Size = UDim2.new(1, -22, 0, self.BelowHeight)
	self:Fit()
end

function Priority:Set(value, silent)
	local order = self:Accept(value)
	if not same(order, self.Value) then
		self.Value = order
		self:Place(0.25)
		self:Commit(order, silent)
	end
	return self
end

function Priority:SetValues(values)
	self.Values = table.clone(values)
	self.Value = self:Accept(self.Value)
	self:Rebuild()
	return self
end

local Text = kind("Text")

function Build:AddText(title, description)
	local options = title
	if type(title) ~= "table" then
		options = { Title = title, Description = description }
	end
	return newItem(self, Text, nil, options)
end

local Stat = kind("Stat")

function Build:AddStat(title, value)
	local options = title
	if type(title) ~= "table" then
		options = { Title = title, Value = value }
	end
	local self = newItem(self, Stat, nil, options, options.Width or 200)
	self.Label = make("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Paint = { TextColor3 = options.Role or "Accent" },
		Parent = rightSide(self, options.Width or 200, 20),
	})
	self:Set(options.Value)
	return self
end

function Stat:Show(value)
	local format = self.Options.Format
	if type(format) == "function" then
		local ok, text = pcall(format, value)
		value = ok and text or value
	elseif type(value) == "number" then
		value = commas(value)
	end
	self.Label.Text = tostring(value == nil and "-" or value)
end

function Stat:Set(value, name)
	local from = self.Value
	self.Value = value
	self.Rolling = (self.Rolling or 0) + 1
	local token = self.Rolling
	if
		Library.Animations
		and type(from) == "number"
		and type(value) == "number"
		and from ~= value
		and value % 1 == 0
	then
		task.spawn(function()
			local started = os.clock()
			while self.Rolling == token and not Library.Unloaded do
				local time = math.min(1, (os.clock() - started) / 0.45)
				self:Show(math.round(from + (value - from) * (1 - (1 - time) ^ 3)))
				if time == 1 then
					break
				end
				task.wait()
			end
		end)
	else
		self:Show(value)
	end
	if name then
		role(self.Label, "TextColor3", name, 0.2)
	end
	return self
end

local Progress = kind("Progress")

function Build:AddProgress(title, options)
	options = titled(title, options)
	local self = newItem(self, Progress, nil, options)
	self.Max = options.Max or 100
	local below = under(self, 20)
	self.Label = make("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 116, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Paint = { TextColor3 = "Text" },
		Parent = below,
	})
	local rail = make("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, -128, 0, 7),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Field" },
		Parent = below,
	}, { pill() })
	self.Fill = make("Frame", {
		Size = UDim2.fromScale(0, 1),
		Paint = { BackgroundColor3 = options.Role or "Accent" },
		Parent = rail,
	}, { pill(), gloss() })
	self:Set(options.Value or 0)
	return self
end

function Progress:Set(value, max)
	self.Max = max or self.Max
	self.Value = tonumber(value) or 0
	local ratio = self.Max > 0 and math.clamp(self.Value / self.Max, 0, 1) or 0
	tween(self.Fill, 0.35, { Size = UDim2.fromScale(ratio, 1) })
	local format = self.Options.Format
	local ok, text = false, nil
	if type(format) == "function" then
		ok, text = pcall(format, self.Value, self.Max)
	end
	self.Label.Text = ok and tostring(text) or `{self.Value} / {self.Max}`
	return self
end

local Log = kind("Log")
local LOG_ROLES = { good = "Good", warn = "Warn", bad = "Danger", info = "Accent" }

function Build:AddLog(title, options)
	options = titled(title, options)
	local self = newItem(self, Log, nil, options)
	local below = under(self, options.Height or 140)
	local box = make("Frame", {
		Size = UDim2.fromScale(1, 1),
		Paint = { BackgroundColor3 = "Field" },
		Parent = below,
	}, { corner(5), stroke("Text", 0.8) })
	self.Layout = list(2)
	self.Scroll = make("ScrollingFrame", {
		Position = UDim2.fromOffset(8, 6),
		Size = UDim2.new(1, -12, 1, -12),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = 0,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		Paint = { ScrollBarImageColor3 = "Scroll" },
		Parent = box,
	}, { self.Layout })
	quiet(self.Scroll)
	self.Lines = {}
	self.Count = 0
	self.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		local scroll = self.Scroll
		local total = native(self.Layout.AbsoluteContentSize.Y)
		local bottom = scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y - scroll.CanvasPosition.Y < 30
		scroll.CanvasSize = UDim2.fromOffset(0, total)
		if bottom then
			scroll.CanvasPosition = Vector2.new(0, 1e6)
		end
	end)
	return self
end

function Log:Push(text, name)
	self.Count += 1
	local label = make("TextLabel", {
		Size = UDim2.new(1, -8, 0, 16),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = self.Count,
		RichText = true,
		Text = `<font transparency="0.5">{os.date("%H:%M:%S")}</font>  {escape(tostring(text))}`,
		TextSize = 15,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = LOG_ROLES[name] or "SubText" },
		Parent = self.Scroll,
	})
	table.insert(self.Lines, label)
	if #self.Lines > (self.Options.Limit or 100) then
		table.remove(self.Lines, 1):Destroy()
	end
	return self
end

function Log:Clear()
	for _, label in self.Lines do
		label:Destroy()
	end
	self.Lines = {}
	return self
end

local Choice = kind("Choice")

function Build:AddChoice(flag, options)
	flag, options = read(flag, options, "Choice")
	local self = newItem(self, Choice, flag, options)
	self.Values = table.clone(options.Values or {})
	local count = math.max(1, #self.Values)
	local bar = make("Frame", {
		Name = "Bar",
		Size = UDim2.fromScale(1, 1),
		Paint = { BackgroundColor3 = "Field" },
		Parent = under(self, 31),
	}, { corner(5), stroke("Text", 0.85) })
	self.Thumb = make("Frame", {
		Name = "Thumb",
		Size = UDim2.new(1 / count, -6, 1, -6),
		BackgroundTransparency = 0.05,
		Paint = { BackgroundColor3 = "Accent" },
		Parent = bar,
	}, { corner(4), gloss(), shadow(12, 0.72, 0, "Accent") })
	self.Labels = {}
	for index, value in self.Values do
		local label = make("TextButton", {
			Name = tostring(value),
			Position = UDim2.fromScale((index - 1) / count, 0),
			Size = UDim2.fromScale(1 / count, 1),
			FontFace = SEMIBOLD,
			Text = options.Names and options.Names[value] or tostring(value),
			TextSize = 16,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 2,
			Paint = { TextColor3 = "SubText" },
			Parent = bar,
		})
		label.Activated:Connect(function()
			self:Edit(value)
		end)
		self.Labels[index] = label
	end
	self.Default = options.Default ~= nil and options.Default or self.Values[1]
	self.Value = self.Default
	self:Render()
	return self
end

function Choice:Render(time)
	local index = table.find(self.Values, self.Value) or 1
	local goal = UDim2.new((index - 1) / math.max(1, #self.Values), 3, 0, 3)
	if time then
		tween(self.Thumb, time, { Position = goal })
	else
		self.Thumb.Position = goal
	end
	for position, label in self.Labels do
		role(label, "TextColor3", position == index and "Background" or "SubText", time)
	end
end

function Choice:Set(value, silent)
	if value ~= self.Value and table.find(self.Values, value) then
		self.Value = value
		self:Render(0.32)
		self:Commit(value, silent)
	end
	return self
end

local Graph = kind("Graph")

function Build:AddGraph(title, options)
	options = titled(title, options)
	local self = newItem(self, Graph, nil, options)
	self.Count = options.Points or 48
	self.Points = {}
	self.Bars = {}
	local box = make("Frame", {
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Field" },
		Parent = under(self, options.Height or 96),
	}, { corner(5), stroke("Text", 0.88) })
	for index = 1, self.Count do
		self.Bars[index] = make("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new((index - 1) / self.Count, 2, 1, 0),
			Size = UDim2.new(1 / self.Count, -2, 0, 0),
			Paint = { BackgroundColor3 = "Accent" },
			Parent = box,
		}, {
			corner(2),
			make("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.05, 0.85) }),
		})
	end
	self.Label = make("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -11, 0, 5),
		Size = UDim2.fromOffset(200, 17),
		FontFace = SEMIBOLD,
		TextXAlignment = Enum.TextXAlignment.Right,
		Paint = { TextColor3 = "Accent" },
		Parent = self.Frame,
	})
	for _, value in options.Values or {} do
		self:Push(value)
	end
	return self
end

function Graph:Push(value)
	value = tonumber(value) or 0
	self.Value = value
	table.insert(self.Points, value)
	if #self.Points > self.Count then
		table.remove(self.Points, 1)
	end
	local low, high = self.Options.Min or math.huge, self.Options.Max or -math.huge
	for _, point in self.Points do
		low, high = math.min(low, point), math.max(high, point)
	end
	local span = high - low
	local gap = self.Count - #self.Points
	for index, bar in self.Bars do
		local point = self.Points[index - gap]
		local ratio = point and (span > 0 and (point - low) / span or 0.5) or 0
		tween(bar, 0.25, { Size = UDim2.new(1 / self.Count, -2, point and 0.08 + ratio * 0.8 or 0, 0) })
	end
	local format = self.Options.Format
	local ok, text = false, nil
	if type(format) == "function" then
		ok, text = pcall(format, value)
	end
	self.Label.Text = ok and tostring(text) or commas(value)
	return self
end

function Graph:Clear()
	self.Points = {}
	for _, bar in self.Bars do
		tween(bar, 0.25, { Size = UDim2.new(1 / self.Count, -2, 0, 0) })
	end
	self.Label.Text = ""
	return self
end

local Picture = kind("Image")

function Build:AddImage(image, height)
	local options = image
	if type(image) ~= "table" then
		options = { Image = image, Height = height }
	end
	local self = newItem(self, Picture, nil, options)
	self.Label = make("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		Image = assetImage(options.Image) or "",
		ScaleType = options.Crop and Enum.ScaleType.Crop or Enum.ScaleType.Fit,
		Parent = under(self, options.Height or 140),
	}, { corner(5) })
	return self
end

function Picture:Set(image)
	self.Label.Image = assetImage(image) or ""
	return self
end

local StatBar = kind("StatBar")
StatBar.Save = false

function Build:AddStatBar(flag, options)
	flag, options = read(flag, options, "StatBar")
	local self = newItem(self, StatBar, flag, options)
	self.Max = options.Max or 100
	local below = under(self, 28)
	local barRole = options.Role or "Accent"
	local rail = make("Frame", {
		Size = UDim2.new(1, -128, 0, 14),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Field" },
		Parent = below,
	}, { corner(7), stroke("Text", 0.88) })
	self.Fill = make("Frame", {
		Size = UDim2.fromScale(0, 1),
		Paint = { BackgroundColor3 = barRole },
		Parent = rail,
	}, { corner(7), gloss(90) })
	self.BarLabel = make("TextLabel", {
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 1, 0),
		FontFace = SEMIBOLD,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 2,
		Paint = { TextColor3 = "Text" },
		Parent = rail,
	})
	self.ValueLabel = make("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 116, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Paint = { TextColor3 = barRole },
		Parent = below,
	})
	self:Set(options.Value or 0, options.Max)
	return self
end

function StatBar:Set(value, max)
	self.Max = max or self.Max
	self.Value = tonumber(value) or 0
	local ratio = self.Max > 0 and math.clamp(self.Value / self.Max, 0, 1) or 0
	tween(self.Fill, 0.35, { Size = UDim2.fromScale(ratio, 1) })
	local format = self.Options.Format
	local ok, text = false, nil
	if type(format) == "function" then
		ok, text = pcall(format, self.Value, self.Max, ratio)
	end
	if ok then
		self.BarLabel.Text = tostring(text)
	else
		self.BarLabel.Text = `{commas(math.round(self.Value))} / {commas(self.Max)}`
	end
	local pct = math.round(ratio * 100)
	self.ValueLabel.Text = `{pct}%`
	return self
end

local DataTable = kind("Table")

function Build:AddTable(title, options)
	options = titled(title, options)
	local self = newItem(self, DataTable, nil, options)
	local headers = options.Headers or {}
	self.Top = #headers > 0 and 24 or 0
	local below = under(self, options.Height or self.Top)
	local box = make("Frame", {
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Field" },
		Parent = below,
	}, { corner(5), stroke("Text", 0.88) })
	self.Layout = list(0)
	self.Scroll = make("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = 0,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		Paint = { ScrollBarImageColor3 = "Scroll" },
		Parent = box,
	}, { self.Layout })
	quiet(self.Scroll)
	self.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		self.Scroll.CanvasSize = UDim2.fromOffset(0, native(self.Layout.AbsoluteContentSize.Y))
	end)
	self.Rows = {}
	if #headers > 0 then
		local headerFrame = make("Frame", {
			Size = UDim2.new(1, 0, 0, 24),
			LayoutOrder = 0,
			Paint = { BackgroundColor3 = "Section" },
			Parent = self.Scroll,
		})
		for col, header in headers do
			make("TextLabel", {
				Position = UDim2.new((col - 1) / #headers, 10, 0, 0),
				Size = UDim2.new(1 / #headers, -20, 1, 0),
				FontFace = BOLD,
				TextSize = 14,
				Text = tostring(header),
				TextXAlignment = col == 1 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right,
				Paint = { TextColor3 = "Heading" },
				Parent = headerFrame,
			})
		end
	end
	for _, row in options.Rows or {} do
		self:AddRow(row)
	end
	return self
end

function DataTable:Grow()
	if not self.Options.Height then
		self.BelowHeight = self.Top + #self.Rows * 22
		self.Below.Size = UDim2.new(1, -22, 0, self.BelowHeight)
		self:Fit()
	end
end

function DataTable:AddRow(cells, color)
	local index = #self.Rows + 1
	local headers = self.Options.Headers or {}
	local cols = math.max(#cells, #headers, 1)
	local rowFrame = make("Frame", {
		Size = UDim2.new(1, 0, 0, 22),
		LayoutOrder = index,
		BackgroundTransparency = index % 2 == 0 and 0.5 or 1,
		Paint = { BackgroundColor3 = "Row" },
		Parent = self.Scroll,
	})
	local labels = {}
	for col, cell in cells do
		labels[col] = make("TextLabel", {
			Position = UDim2.new((col - 1) / cols, 10, 0, 0),
			Size = UDim2.new(1 / cols, -20, 1, 0),
			TextSize = 14,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = tostring(cell),
			TextXAlignment = col == 1 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right,
			Paint = { TextColor3 = col == 1 and (color or "Text") or "SubText" },
			Parent = rowFrame,
		})
	end
	local row = { Frame = rowFrame, Labels = labels }
	table.insert(self.Rows, row)
	self:Grow()
	return row
end

function DataTable:Clear()
	for _, row in self.Rows do
		row.Frame:Destroy()
	end
	self.Rows = {}
	self:Grow()
	return self
end

function DataTable:SetRow(index, cells)
	local row = self.Rows[index]
	if not row then
		return self
	end
	for col, cell in cells do
		if row.Labels[col] then
			row.Labels[col].Text = tostring(cell)
		end
	end
	return self
end

local LivePanel = kind("LivePanel")

function Build:AddLivePanel(title, options)
	options = titled(title, options)
	local self = newItem(self, LivePanel, nil, options)
	local columns = options.Columns or 2
	local rowHeight = options.RowHeight or 48
	local rows = options.Rows or {}
	local gridRows = math.ceil(#rows / columns)
	local height = gridRows * rowHeight + (gridRows - 1) * 4 + 8
	local below = under(self, height)
	local grid = make("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Parent = below,
	})
	self.Cells = {}
	for index, row in rows do
		local col = (index - 1) % columns
		local gridRow = math.floor((index - 1) / columns)
		local cellFrame = make("Frame", {
			Position = UDim2.new(col / columns, col * 5 / columns, 0, gridRow * (rowHeight + 4) + 4),
			Size = UDim2.new(1 / columns, -5 * (columns - 1) / columns, 0, rowHeight),
			Paint = { BackgroundColor3 = "Field" },
			Parent = grid,
		}, { corner(5), stroke("Text", 0.9) })
		local valueLabel = make("TextLabel", {
			Position = UDim2.fromOffset(8, 4),
			Size = UDim2.new(1, -16, 0, 22),
			FontFace = BOLD,
			TextSize = 20,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = tostring(row.Value or "-"),
			Paint = { TextColor3 = row.Role or "Accent" },
			Parent = cellFrame,
		})
		local nameLabel = make("TextLabel", {
			Position = UDim2.fromOffset(8, 26),
			Size = UDim2.new(1, -16, 0, 16),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = tostring(row.Title or ""),
			Paint = { TextColor3 = "SubText" },
			Parent = cellFrame,
		})
		self.Cells[row.Key or row.Title or index] = {
			Frame = cellFrame,
			Value = valueLabel,
			Name = nameLabel,
		}
	end
	return self
end

function LivePanel:SetValue(key, value, colorRole)
	local cell = self.Cells[key]
	if not cell then
		return self
	end
	cell.Value.Text = tostring(value)
	if colorRole then
		role(cell.Value, "TextColor3", colorRole, 0.2)
	end
	return self
end

local Badge = kind("Badge")

function Build:AddBadge(title, options)
	options = titled(title, options)
	local self = newItem(self, Badge, nil, options)
	local tags = options.Tags or { { Text = options.Text or "", Role = options.Role or "Accent" } }
	local below = under(self, 26)
	self.TagLayout = list(6, Enum.FillDirection.Horizontal)
	self.TagLayout.Parent = below
	self.Tags = {}
	for index, tag in tags do
		local plate = make("Frame", {
			LayoutOrder = index,
			Size = UDim2.fromOffset(0, 22),
			AutomaticSize = Enum.AutomaticSize.X,
			Paint = { BackgroundColor3 = tag.Role or "Accent" },
			Parent = below,
		}, { pill() })
		make("UIPadding", {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
			Parent = plate,
		})
		make("TextLabel", {
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			FontFace = BOLD,
			TextSize = 13,
			Text = tostring(tag.Text),
			Paint = { TextColor3 = "Background" },
			Parent = plate,
		})
		table.insert(self.Tags, plate)
	end
	return self
end

local StatusGrid = kind("StatusGrid")

function Build:AddStatusGrid(title, options)
	options = titled(title, options)
	local self = newItem(self, StatusGrid, nil, options)
	local columns = options.Columns or 3
	local items = options.Items or {}
	local rowHeight = 44
	local gridRows = math.ceil(#items / columns)
	local height = gridRows * rowHeight + (gridRows - 1) * 5
	local below = under(self, height)
	self.Cells = {}
	for index, item in items do
		local col = (index - 1) % columns
		local gridRow = math.floor((index - 1) / columns)
		local cellFrame = make("Frame", {
			Position = UDim2.new(col / columns, col * 5 / columns, 0, gridRow * (rowHeight + 5)),
			Size = UDim2.new(1 / columns, -5 * (columns - 1) / columns, 0, rowHeight),
			Paint = { BackgroundColor3 = "Field" },
			Parent = below,
		}, { corner(4) })
		local valueLabel = make("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 5),
			Size = UDim2.new(1, -8, 0, 20),
			FontFace = BOLD,
			TextSize = 18,
			Text = tostring(item.Value or "-"),
			Paint = { TextColor3 = "Text" },
			Parent = cellFrame,
		})
		local nameLabel = make("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 26),
			Size = UDim2.new(1, -8, 0, 14),
			TextSize = 12,
			Text = tostring(item.Title or ""),
			Paint = { TextColor3 = "SubText" },
			Parent = cellFrame,
		})
		local key = item.Key or item.Title or index
		self.Cells[key] = { Frame = cellFrame, Value = valueLabel, Name = nameLabel }
	end
	return self
end

function StatusGrid:SetValue(key, value)
	local cell = self.Cells[key]
	if cell then
		cell.Value.Text = tostring(value)
	end
	return self
end

local function restore(element)
	local window, flag = element.Window, element.Flag
	if not flag or not window.Ready or element.Kind == "Button" then
		return element
	end
	local saved = {}
	for _, name in { flag, `{flag}Key`, `{flag}@Key` } do
		saved[name] = window.Stored[name]
	end
	window:Import(saved, true)
	if table.find(window.Prefs.Pins, flag) then
		window:DrawPins()
	end
	if element.Value ~= nil and not element.Options.Silent then
		task.defer(function()
			if Library.Flags[flag] == element then
				element:Emit()
			end
		end)
	end
	return element
end

for name, builder in Build do
	Build[name] = function(...)
		return restore(builder(...))
	end
	Element[name] = Build[name]
end

local Section = {}
Section.__index = Section
for name, builder in Build do
	Section[name] = builder
end

local Tab = {}
Tab.__index = Tab

local Window = {}
Window.__index = Window

local TOP = 34
local SIDE = 190
local SLIM = 36
local GAP = 5
local CARD = 44

local SHAPES = {
	Classic = { Size = Vector2.new(770, 808), Columns = 1 },
	Wide = { Size = Vector2.new(1040, 640), Columns = 2 },
	Tabs = { Size = Vector2.new(900, 620), Columns = 2, Top = true },
	Slim = { Size = Vector2.new(480, 640), Columns = 1 },
}

local function newSection(tab, options)
	tab.Count += 1
	if type(options) ~= "table" then
		options = { Title = options }
	end
	local frame = make("Frame", {
		Name = options.Title or "Section",
		Size = UDim2.new(1, -8, 0, 28),
		ClipsDescendants = true,
		LayoutOrder = tab.Count,
		Paint = { BackgroundColor3 = "Section" },
	}, { corner(5), edge(0.95) })
	local header = make("TextButton", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 28),
		Parent = frame,
	})
	local function bar(size)
		return make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(8, 13.5),
			Size = size,
			BackgroundTransparency = 0.3,
			Paint = { BackgroundColor3 = "Heading" },
			Parent = header,
		})
	end
	bar(UDim2.fromOffset(6, 3))
	local upright = bar(UDim2.fromOffset(3, 0))
	local title = make("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(15, 0),
		Size = UDim2.fromOffset(0, 28),
		AutomaticSize = Enum.AutomaticSize.X,
		TextXAlignment = Enum.TextXAlignment.Left,
		FontFace = BOLD,
		Text = options.Title or "",
		Paint = { TextColor3 = "Heading" },
		Parent = header,
	})
	local line = make("Frame", {
		Name = "Line",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0, 13.5),
		Size = UDim2.new(1, -30, 0, 3),
		BackgroundTransparency = 0.3,
		Paint = { BackgroundColor3 = "Heading" },
		Parent = header,
	}, { fadeLine() })
	local function fitLine()
		line.Size = UDim2.new(1, -(15 + math.ceil(native(title.AbsoluteSize.X)) + 7 + 5), 0, 3)
	end
	title:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLine)
	hover(header, function()
		tween(line, 0.2, { BackgroundTransparency = 0 })
	end, function()
		tween(line, 0.3, { BackgroundTransparency = 0.3 })
	end)

	local self = setmetatable({
		Title = options.Title or "",
		Tab = tab,
		Window = tab.Window,
		Frame = frame,
		TitleLabel = title,
		Upright = upright,
		Cards = {},
		Order = 0,
		Open = options.Open ~= false,
		Height = 28,
		Side = options.Side == "Left" and 1 or options.Side == "Right" and 2 or (tab.Count - 1) % 2 + 1,
	}, Section)
	frame.Parent = tab.Columns[tab.Window.Columns == 2 and self.Side or 1]
	self.Body = make("Frame", {
		Name = "Body",
		Position = UDim2.fromOffset(5, 34),
		Size = UDim2.new(1, -11, 0, 0),
		BackgroundTransparency = 1,
		Parent = frame,
	}, { list(6) })
	upright.Size = UDim2.fromOffset(3, self.Open and 0 or 6)
	header.Activated:Connect(function()
		self:SetOpen(not self.Open)
	end)
	table.insert(tab.Sections, self)
	self:Refit()
	return self
end

function Section:Refit(animated)
	self.Animated = self.Animated or animated
	if self.Queued then
		return
	end
	self.Queued = true
	task.defer(function()
		self.Queued = false
		if not Library.Unloaded and not self.Gone then
			self:Layout()
		end
	end)
end

function Section:Layout()
	local smooth = self.Animated and self.Window.Current == self.Tab
	self.Animated = false
	local total, count = 0, 0
	for _, card in self.Cards do
		local height, shown = 0, 0
		for _, item in card.Items do
			if item.Visible then
				height += item.Height
				shown += 1
			end
		end
		if shown > 0 then
			height += (shown - 1) * 6
			total += height
			count += 1
		end
		if card.Height ~= height then
			card.Height = height
			local goal = { Size = UDim2.new(1, 0, 0, height) }
			if height > 0 then
				card.Frame.Visible = true
			end
			glide(card.Frame, smooth and 0.28 or nil, goal)
			if smooth then
				if height == 0 then
					after(0.28, function()
						card.Frame.Visible = card.Height > 0
					end)
				end
			else
				card.Frame.Visible = height > 0
			end
		end
	end
	total += math.max(0, count - 1) * 6
	self.Body.Size = UDim2.new(1, -11, 0, total)
	local height = 28
	if self.Open and count > 0 then
		height = 28 + 6 + total + 5
	end
	if height ~= self.Height then
		self.Height = height
		local goal = { Size = UDim2.new(1, -8, 0, height) }
		glide(self.Frame, smooth and 0.32 or nil, goal)
	end
	self.Tab:Refit(smooth)
end

function Section:SetOpen(open)
	open = open and true or false
	if self.Open ~= open then
		self.Open = open
		tween(self.Upright, 0.25, { Size = UDim2.fromOffset(3, open and 0 or 6) })
		self:Refit(true)
	end
	return self
end

function Section:SetTitle(text)
	self.Title = tostring(text)
	self.TitleLabel.Text = self.Title
	return self
end

function Section:SetVisible(visible)
	self.Frame.Visible = visible and true or false
	self.Tab:Refit(true)
	return self
end

function Section:Destroy()
	for index = #self.Cards, 1, -1 do
		local items = self.Cards[index].Items
		for item = #items, 1, -1 do
			items[item]:Destroy()
		end
	end
	self.Gone = true
	local index = table.find(self.Tab.Sections, self)
	if index then
		table.remove(self.Tab.Sections, index)
	end
	self.Frame:Destroy()
	self.Tab:Refit()
end

function Tab:Arrange()
	local two = self.Window.Columns == 2
	local left, right = self.Columns[1], self.Columns[2]
	right.Visible = two
	left.Size = UDim2.new(two and 0.5 or 1, two and 1 or 0, 0, left.Size.Y.Offset)
	for _, section in self.Sections do
		section.Frame.Parent = two and section.Side == 2 and right or left
	end
	self:Refit()
end

function Tab:Refit(smooth)
	local heights = { 0, 0 }
	for _, section in self.Sections do
		if section.Frame.Visible then
			local column = self.Window.Columns == 2 and section.Side or 1
			heights[column] += section.Height + GAP
		end
	end
	for index, column in self.Columns do
		column.Size = UDim2.new(column.Size.X.Scale, column.Size.X.Offset, 0, heights[index])
	end
	local total = math.max(heights[1], heights[2], GAP)
	local size = UDim2.fromOffset(0, total)
	local shrinks = total < self.Canvas
	self.Canvas = total
	if smooth and shrinks then
		after(0.32, function()
			if self.Canvas == total then
				self.Scroll.CanvasSize = size
			end
		end)
	else
		self.Scroll.CanvasSize = size
	end
end

function Tab:AddSection(options)
	return newSection(self, options or "Section")
end

function Tab:AddTab(title)
	if self.Pinned then
		error("a pinned tab cannot hold other tabs", 2)
	end
	assert(not self.Parent, "a sub tab cannot hold another tab")
	return self.Window:MakeTab(title, nil, self)
end

function Tab:Select()
	self.Window:SelectTab(self)
	return self
end

function Tab:SetVisible(visible)
	self.Shown = visible and true or false
	local window = self.Window
	window:LayoutSidebar()
	local current = window.Current
	if not self.Shown and current and (current == self or current.Parent == self) then
		for _, tab in window.Order do
			if tab.Shown then
				window:SelectTab(tab, true)
				break
			end
		end
	end
	return self
end

function Window:CardWidth()
	local width = self.Width - self.Side - GAP * 3
	return self.Columns == 2 and math.floor((width - 6) / 2) - 18 or width - 25
end

function Window:MakeEntry(tab, holder)
	local child = tab.Parent ~= nil
	local button = make("TextButton", {
		Name = tab.Title,
		Size = UDim2.new(1, child and -35 or -10, 0, 22),
		ZIndex = 2,
		Parent = holder,
	})
	local label = make("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(child and 9 or 27, 0),
		Size = UDim2.new(1, child and -13 or -30, 1, 0),
		FontFace = child and REGULAR or BOLD,
		Text = tab.Title,
		TextTransparency = 0.29,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = button,
	})
	local picture
	if tab.Icon then
		picture = icon(tab.Icon, 18, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0, 13, 0.5, 0),
			Transparency = 0.33,
			Parent = button,
		})
	end
	if not child and not tab.Icon then
		tab.Letter = make("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			FontFace = BOLD,
			Text = string.upper(string.match(tab.Title, utf8.charpattern) or ""),
			TextTransparency = 0.2,
			Visible = false,
			Paint = { TextColor3 = "Text" },
			Parent = button,
		})
	end
	if child then
		tab.Dot = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(5, 5),
			BackgroundTransparency = 0.4,
			Visible = false,
			Paint = { BackgroundColor3 = "Text" },
			Parent = button,
		}, { pill() })
	end
	hint(button, function()
		return self.Compact and (tab.Pinned or not self.Top) and tab.Title or nil
	end, true)
	tab.Button, tab.Label, tab.Picture = button, label, picture
	button.Activated:Connect(function()
		self:SelectTab(tab)
	end)
	hover(button, function()
		if self.Current ~= tab then
			tween(label, 0.15, { TextTransparency = 0.05 })
		end
	end, function()
		self:DrawEntry(tab)
	end)
end

function Window:DrawEntry(tab)
	local on = self.Current == tab
	tween(tab.Label, 0.25, { TextTransparency = on and 0 or 0.29 })
	if tab.Picture then
		local property = tab.Picture:IsA("ImageLabel") and "ImageTransparency" or "TextTransparency"
		tween(tab.Picture, 0.25, { [property] = on and 0 or 0.33 })
		if tab.Picture:GetAttribute("ImageColor3") then
			role(tab.Picture, "ImageColor3", on and not flat() and "Accent" or "Text", 0.25)
		end
	end
	if tab.Dot then
		tween(tab.Dot, 0.25, { BackgroundTransparency = on and 0 or 0.4 })
	end
end

function Window:MakeTab(title, picture, parent)
	local options = type(title) == "table" and title or { Title = title, Icon = picture }
	local tab = setmetatable({
		Title = options.Title or "Tab",
		Icon = not parent and options.Icon or nil,
		Parent = parent,
		Window = self,
		Tabs = {},
		Sections = {},
		Count = 0,
		Canvas = 0,
		Shown = true,
	}, Tab)
	local page = make("Frame", {
		Name = tab.Title,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = self.Pages,
	})
	tab.Page = page
	local crumbs = make("Frame", {
		Name = "Path",
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 0, 27),
		BackgroundTransparency = 1,
		Parent = page,
	}, { list(0, Enum.FillDirection.Horizontal, Enum.VerticalAlignment.Center) })
	if parent then
		local back = make("TextButton", {
			Size = UDim2.fromOffset(0, 24),
			AutomaticSize = Enum.AutomaticSize.X,
			FontFace = BOLD,
			RichText = true,
			Text = `<u>{escape(parent.Title)}</u>`,
			TextSize = 21,
			LayoutOrder = 1,
			Paint = { TextColor3 = "Accent" },
			Parent = crumbs,
		})
		back.Activated:Connect(function()
			self:SelectTab(parent)
		end)
	end
	make("TextLabel", {
		Size = UDim2.fromOffset(0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		FontFace = BOLD,
		Text = parent and ` / {tab.Title}` or tab.Title,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextSize = 21,
		LayoutOrder = 2,
		Paint = { TextColor3 = "Text" },
		Parent = crumbs,
	})
	tab.Scroll = make("ScrollingFrame", {
		Name = "Scroll",
		Position = UDim2.fromOffset(0, 34),
		Size = UDim2.new(1, 0, 1, -34),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 3,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		Paint = { ScrollBarImageColor3 = "Scroll" },
		Parent = page,
	}, { padding(0, 0, 0, 6) })
	tab.Columns, tab.Stacks = {}, {}
	for index = 1, 2 do
		tab.Stacks[index] = list(GAP)
		tab.Columns[index] = make("Frame", {
			Name = index == 1 and "Left" or "Right",
			Position = UDim2.new(index == 1 and 0 or 0.5, index == 1 and 0 or -2, 0, 0),
			Size = UDim2.new(0.5, index == 1 and 1 or 2, 0, 0),
			BackgroundTransparency = 1,
			Parent = tab.Scroll,
		}, { tab.Stacks[index] })
	end
	tab:Arrange()
	quiet(tab.Scroll)
	tab.Scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		closePopover()
		hideTip()
	end)

	self:MakeEntry(tab, options.Pinned and self.Footer or self.Entries)
	if options.Pinned then
		tab.Pinned = true
		tab.Button.Position = UDim2.fromOffset(5, 6)
	elseif parent then
		local wire = {}
		for _, name in { "Down", "Across" } do
			wire[name] = make("Frame", {
				Name = name,
				BackgroundTransparency = 0.67,
				Paint = { BackgroundColor3 = "Text" },
				Parent = self.Entries,
			})
		end
		tab.Wire = wire
		table.insert(parent.Tabs, tab)
	elseif options.First then
		table.insert(self.Order, 1, tab)
	else
		table.insert(self.Order, tab)
	end
	table.insert(self.Tabs, tab)
	self:LayoutSidebar()
	if not self.Current and not tab.Pinned and not options.First then
		self:SelectTab(tab, true)
	end
	return tab
end

function Window:AddTab(title, picture)
	return self:MakeTab(title, picture)
end

function Window:AddCategory(title)
	local frame = make("Frame", {
		Name = title,
		Size = UDim2.new(1, -10, 0, 22),
		BackgroundTransparency = 1,
		Parent = self.Entries,
	})
	local label = make("TextLabel", {
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		TextXAlignment = Enum.TextXAlignment.Left,
		FontFace = BOLD,
		Text = string.upper(title),
		TextSize = 13,
		Paint = { TextColor3 = "Heading" },
		Parent = frame,
	})
	local line = make("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(1, 0.5),
		Size = UDim2.new(1, -20, 0, 2),
		BackgroundTransparency = 0.3,
		Paint = { BackgroundColor3 = "Heading" },
		Parent = frame,
	}, { fadeLine() })
	local function fitLine()
		if self.Compact then
			line.Size = UDim2.new(1, -6, 0, 1)
			line.Position = UDim2.new(1, -3, 0.5, 0)
			line.BackgroundTransparency = 0.8
		else
			line.Position = UDim2.fromScale(1, 0.5)
			line.BackgroundTransparency = 0.3
			line.Size = UDim2.new(1, -(6 + math.ceil(native(label.AbsoluteSize.X)) + 7), 0, 2)
		end
	end
	label:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLine)
	table.insert(self.Order, { Category = true, Frame = frame, Label = label, Line = line, FitLine = fitLine })
	self:LayoutSidebar()
	return self
end

function Window:LayoutTabs()
	local x = 6
	local function place(tab, shown, inset)
		tab.Button.Visible = shown
		tab.Label.Visible = true
		if tab.Letter then
			tab.Letter.Visible = false
		end
		if shown then
			local child = tab.Parent ~= nil
			tab.X = x
			tab.Wide = math.ceil(textWidth(tab.Title, 17, child and REGULAR or BOLD)) + inset
			tab.Button.Position = UDim2.fromOffset(x, 6)
			tab.Button.Size = UDim2.fromOffset(tab.Wide, 22)
			x += tab.Wide + 4
		end
	end
	for _, entry in self.Order do
		if entry.Category then
			entry.Frame.Visible = false
		else
			place(entry, entry.Shown, 38)
			for _, child in entry.Tabs do
				child.Wire.Down.Visible = false
				child.Wire.Across.Visible = false
				child.Dot.Visible = false
				place(child, entry.Shown and child.Shown, 20)
			end
		end
	end
	self.Header.TextTransparency = 1
	if self.SettingsTab then
		self.SettingsTab.Label.Visible = false
	end
	self.Entries.CanvasSize = UDim2.fromOffset(x + 2, 0)
	self:PlaceMarker()
end

function Window:LayoutSidebar()
	self.Entries.ScrollingDirection = self.Top and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
	if self.Top then
		return self:LayoutTabs()
	end
	local compact = self.Compact
	local y = self.Header.Visible and not compact and 29 or 6
	self.Header.TextTransparency = compact and 1 or 0
	for _, entry in self.Order do
		if entry.Category then
			entry.Frame.Visible = true
			entry.Frame.Position = UDim2.fromOffset(5, y)
			entry.Label.Visible = not compact
			entry.FitLine()
			y += compact and 20 or 28
			entry.Frame.Size = UDim2.new(1, -10, 0, compact and 14 or 22)
		else
			entry.Button.Visible = entry.Shown
			entry.Label.Visible = not compact
			if entry.Letter then
				entry.Letter.Visible = compact
			end
			if entry.Shown then
				entry.Y = y
				entry.Button.Position = UDim2.fromOffset(5, y)
				entry.Button.Size = UDim2.new(1, -10, 0, 22)
				y += 28
			end
			local from = y - 6
			for _, child in entry.Tabs do
				local shown = entry.Shown and child.Shown
				child.Button.Visible = shown
				child.Wire.Down.Visible = shown and not compact
				child.Wire.Across.Visible = shown and not compact
				child.Label.Visible = not compact
				child.Dot.Visible = compact
				if shown then
					child.Y = y
					child.Button.Position = UDim2.fromOffset(compact and 5 or 30, y)
					child.Button.Size = UDim2.new(1, compact and -10 or -35, 0, 22)
					child.Wire.Down.Position = UDim2.fromOffset(18, from)
					child.Wire.Down.Size = UDim2.fromOffset(1, y + 11 - from)
					child.Wire.Across.Position = UDim2.fromOffset(18, y + 10)
					child.Wire.Across.Size = UDim2.fromOffset(10, 1)
					from = y + 11
					y += 28
				end
			end
		end
	end
	if self.SettingsTab then
		self.SettingsTab.Label.Visible = not compact
	end
	self.Entries.CanvasSize = UDim2.fromOffset(0, y)
	self:PlaceMarker()
end

function Window:PlaceMarker(time)
	local tab = self.Current
	if not tab then
		return
	end
	local marker, other = self.Marker, self.PinnedMarker
	if tab.Pinned then
		marker, other = other, marker
	end
	local goal = {
		Position = UDim2.fromOffset(tab.Parent and not self.Compact and 30 or 5, tab.Pinned and 6 or tab.Y or 0),
		Size = UDim2.new(1, tab.Parent and not self.Compact and -35 or -10, 0, 22),
	}
	if self.Top and not tab.Pinned then
		goal.Position = UDim2.fromOffset(tab.X or 6, 6)
		goal.Size = UDim2.fromOffset(tab.Wide or 0, 22)
	end
	glide(marker, marker.BackgroundTransparency < 0.95 and time or nil, goal)
	tween(marker, time or 0.01, { BackgroundTransparency = flat() and 0.71 or 0.6 })
	tween(other, time or 0.01, { BackgroundTransparency = 1 })
	for _, frame in { marker, other } do
		local bar = frame:FindFirstChild("Bar")
		if bar then
			tween(bar, time or 0.01, { BackgroundTransparency = frame == marker and 0 or 1 })
		end
	end
end

function Window:SelectTab(tab, silent)
	if type(tab) == "string" then
		for _, candidate in self.Tabs do
			if candidate.Title == tab then
				tab = candidate
				break
			end
		end
	end
	if type(tab) ~= "table" or self.Current == tab then
		return self
	end
	closePopover()
	hideTip()
	local previous = self.Current
	self.Current = tab
	if previous then
		previous.Page.Visible = false
		if not silent then
			table.insert(self.History, previous)
			if #self.History > 40 then
				table.remove(self.History, 1)
			end
		end
	end
	for _, candidate in self.Tabs do
		if candidate == tab or candidate == previous then
			self:DrawEntry(candidate)
		end
	end
	tab.Page.Visible = true
	if previous then
		tab.Page.Position = UDim2.fromOffset(0, 12)
		tween(tab.Page, 0.4, { Position = UDim2.new() })
		for _, stack in tab.Stacks do
			stack.Padding = UDim.new(0, 26)
			tween(stack, 0.5, { Padding = UDim.new(0, GAP) })
		end
		self.PageCover.BackgroundTransparency = self.Glass and 0.35 or 0
		tween(self.PageCover, 0.3, { BackgroundTransparency = 1 }, Quad)
	end
	self:PlaceMarker(0.35)
	self:DrawBack()
	local top = tab.Y
	if self.Top then
		if tab.X and not tab.Pinned then
			local shown = native(self.Entries.AbsoluteWindowSize.X)
			local at = native(self.Entries.CanvasPosition.X)
			if shown > 0 and (tab.X < at or tab.X + tab.Wide > at + shown) then
				local goal = math.max(0, tab.X + tab.Wide / 2 - shown / 2) * Library.Scale
				tween(self.Entries, 0.3, { CanvasPosition = Vector2.new(goal, 0) })
			end
		end
	elseif top and not tab.Pinned then
		local entries = self.Entries
		local shown = native(entries.AbsoluteWindowSize.Y)
		local at = native(entries.CanvasPosition.Y)
		if shown > 0 and (top < at or top + 28 > at + shown) then
			tween(entries, 0.3, { CanvasPosition = Vector2.new(0, math.max(0, top - shown / 2) * Library.Scale) })
		end
	end
	return self
end

function Window:DrawBack()
	tween(self.BackIcon, 0.2, { ImageTransparency = #self.History > 0 and 0 or 0.15 })
end

function Window:Back()
	local previous = table.remove(self.History)
	while
		previous and (previous == self.Current or not previous.Shown or previous.Parent and not previous.Parent.Shown)
	do
		previous = table.remove(self.History)
	end
	if previous then
		self:SelectTab(previous, true)
	end
	self:DrawBack()
	return self
end

function Window:Reveal(target)
	if type(target) == "string" then
		target = Library.Flags[target]
	end
	if type(target) ~= "table" then
		return self
	end
	if target.Owner then
		target = target.Owner
	end
	self:SetOpen(true)
	self:SetMinimized(false)
	if target.Page then
		return self:SelectTab(target)
	end
	local section = target.Section or target
	self:SelectTab(section.Tab)
	section:SetOpen(true)
	task.delay(0.05, function()
		if self.Current ~= section.Tab or Library.Unloaded then
			return
		end
		local scroll = section.Tab.Scroll
		local top = 0
		for _, other in section.Tab.Sections do
			if other == section then
				break
			elseif other.Frame.Visible and (self.Columns == 1 or other.Side == section.Side) then
				top += other.Height + GAP
			end
		end
		if target.Card then
			top += 34
			for _, card in section.Cards do
				if card == target.Card then
					break
				elseif card.Height > 0 then
					top += card.Height + 6
				end
			end
			for _, item in target.Card.Items do
				if item == target then
					break
				elseif item.Visible then
					top += item.Height + 6
				end
			end
		end
		local window = native(scroll.AbsoluteWindowSize.Y)
		local limit = math.max(0, section.Tab.Canvas - window)
		local goal = math.clamp(top - window * 0.3, 0, limit) * Library.Scale
		tween(scroll, 0.4, { CanvasPosition = Vector2.new(0, goal) })
		if target.Card then
			local glow = target.Card.Glow
			glow.BackgroundTransparency = 1
			tween(glow, 0.3, { BackgroundTransparency = 0.78 }, Quad)
			task.delay(0.45 / Library.Speed, function()
				tween(glow, 0.9, { BackgroundTransparency = 1 }, Quad)
			end)
		end
	end)
	return self
end

function Window:CheckVisibility()
	for _, element in self.Conditional do
		element:Refresh()
	end
end

local function score(text, query)
	text = string.lower(text)
	if text == query then
		return 100
	end
	local at = string.find(text, query, 1, true)
	if at == 1 then
		return 80
	elseif at then
		return string.sub(text, at - 1, at - 1) == " " and 65 or 45
	end
	local position = 1
	for index = 1, #query do
		local found = string.find(text, string.sub(query, index, index), position, true)
		if not found then
			return 0
		end
		position = found + 1
	end
	return #query >= 3 and 12 or 0
end

function Window:Find(query)
	query = string.lower((string.match(query, "^%s*(.-)%s*$")))
	local results = {}
	if query == "" then
		return results
	end
	local function add(target, title, tab, path, extra, bias)
		local points = score(title, query)
		if extra and extra ~= "" and points < 30 and string.find(string.lower(extra), query, 1, true) then
			points = 30
		end
		if points > 0 then
			table.insert(results, {
				Target = target,
				Title = title,
				Path = path,
				Icon = tab.Icon or tab.Parent and tab.Parent.Icon or "circle",
				Score = points + bias,
				Index = #results,
			})
		end
	end
	local function path(tab)
		return tab.Parent and `{tab.Parent.Title} / {tab.Title}` or tab.Title
	end
	for _, tab in self.Tabs do
		if tab.Shown then
			add(tab, tab.Title, tab, tab.Parent and tab.Parent.Title or "Page", nil, 3)
			for _, section in tab.Sections do
				if section.Title ~= "" and section.Frame.Visible then
					add(section, section.Title, tab, path(tab), nil, 1)
				end
			end
		end
	end
	for _, element in self.Elements do
		if element.Title ~= "" and element.Visible and element.Tab.Shown and not element.Source then
			local where = path(element.Tab)
			if element.Section.Title ~= "" then
				where = `{where} / {element.Section.Title}`
			end
			local words = element.Options.Keywords
			if type(words) == "table" then
				words = table.concat(words, " ")
			end
			add(element, element.Title, element.Tab, where, `{words or ""} {plainText(element.Description)}`, 2)
		end
	end
	table.sort(results, function(a, b)
		if a.Score ~= b.Score then
			return a.Score > b.Score
		end
		return a.Index < b.Index
	end)
	return results
end

function Window:BuildSearch(topbar)
	local box = make("TextBox", {
		Name = "Search",
		Position = UDim2.fromOffset(268, 0),
		Size = UDim2.new(1, -268 - 110, 1, 0),
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		PlaceholderText = "Search features...",
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Paint = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
		Parent = topbar,
	})
	self.SearchBox = box
	local glass = icon("search", 20, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(250, 17),
		Transparency = 0.35,
		Parent = topbar,
	})
	local chip = field({
		Name = "Shortcut",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -39, 0.5, 0),
		Size = UDim2.fromOffset(56, 23),
		Text = "Ctrl K",
		ZIndex = 3,
		Paint = { BackgroundColor3 = "Button", TextColor3 = "Text" },
		Parent = topbar,
	})
	chip.Visible = UserInputService.KeyboardEnabled
	chip.Activated:Connect(function()
		task.defer(box.CaptureFocus, box)
	end)

	local shade = make("TextButton", {
		Name = "Shade",
		Position = UDim2.fromOffset(0, TOP),
		Size = UDim2.new(1, 0, 1, -TOP),
		Visible = false,
		ZIndex = 8,
		Paint = { BackgroundColor3 = "Background" },
		Parent = self.Body,
	})
	shade.BackgroundTransparency = 1
	local panelBorder = stroke("Button")
	local panel = make("Frame", {
		Name = "Results",
		Position = UDim2.fromOffset(self.Side + GAP * 2, TOP + GAP),
		Size = UDim2.new(1, -self.Side - GAP * 3, 0, 0),
		ClipsDescendants = true,
		Visible = false,
		Active = true,
		ZIndex = 9,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = self.Body,
	}, { corner(6), panelBorder, shadow(30, 0.3, 12) })
	self.Results = panel
	local function panelSize(height)
		return UDim2.new(1, -self.Side - GAP * 3, 0, height)
	end
	local none = make("TextLabel", {
		Size = UDim2.new(1, 0, 0, 44),
		Text = "Nothing matches that",
		TextTransparency = 0.3,
		Visible = false,
		Paint = { TextColor3 = "Text" },
		Parent = panel,
	})

	local LIMIT = 8
	local rows, results, selected, open = {}, {}, 1, false

	local function close()
		if not open then
			return
		end
		open = false
		tween(panel, 0.18, { Size = panelSize(0) })
		tween(shade, 0.18, { BackgroundTransparency = 1 })
		after(0.18, function()
			if not open then
				panel.Visible = false
				shade.Visible = false
			end
		end)
	end
	local function go(result)
		close()
		box.Text = ""
		box:ReleaseFocus()
		if result then
			self:Reveal(result.Target)
		end
	end
	local function mark()
		for index, row in rows do
			tween(row.Button, 0.12, { BackgroundTransparency = index == selected and 0.72 or 1 })
		end
	end
	local function drawSwitch(index, time)
		local row = rows[index]
		local target = results[index] and results[index].Target
		local switch = target ~= nil and target.Kind == "Toggle"
		row.Switch.Visible = switch
		if switch then
			role(row.Switch, "BackgroundColor3", target.Value and "Accent" or "Field", time)
			local goal = { Position = UDim2.new(0, target.Value and 19 or 3, 0.5, 0) }
			if time then
				tween(row.Knob, time, goal)
			else
				row.Knob.Position = goal.Position
			end
		end
	end
	local function flip(index)
		local target = results[index] and results[index].Target
		if target and target.Kind == "Toggle" and not target.Disabled then
			target:Edit(not target.Value)
			drawSwitch(index, 0.2)
			return true
		end
		return false
	end
	for index = 1, LIMIT do
		local row = {}
		row.Button = make("TextButton", {
			Position = UDim2.fromOffset(5, 5 + (index - 1) * 44),
			Size = UDim2.new(1, -10, 0, 42),
			Visible = false,
			Paint = { BackgroundColor3 = "Accent" },
			Parent = panel,
		}, { corner(4) })
		row.Icon = icon("circle", 18, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0, 18, 0.5, 0),
			Transparency = 0.25,
			Parent = row.Button,
		})
		row.Title = make("TextLabel", {
			Position = UDim2.fromOffset(38, 4),
			Size = UDim2.new(1, -46, 0, 18),
			FontFace = SEMIBOLD,
			RichText = true,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			Paint = { TextColor3 = "Text" },
			Parent = row.Button,
		})
		row.Path = make("TextLabel", {
			Position = UDim2.fromOffset(38, 21),
			Size = UDim2.new(1, -46, 0, 16),
			TextSize = 15,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			Paint = { TextColor3 = "SubText" },
			Parent = row.Button,
		})
		row.Switch = make("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -9, 0.5, 0),
			Size = UDim2.fromOffset(34, 18),
			Visible = false,
			ZIndex = 3,
			Paint = { BackgroundColor3 = "Field" },
			Parent = row.Button,
		}, { pill(), gloss(), stroke("Text", 0.85) })
		row.Switch.BackgroundTransparency = 0
		row.Knob = make("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 3, 0.5, 0),
			Size = UDim2.fromOffset(12, 12),
			Parent = row.Switch,
		}, { pill() })
		row.Switch.Activated:Connect(function()
			flip(index)
		end)
		row.Button.MouseEnter:Connect(function()
			selected = index
			mark()
		end)
		row.Button.Activated:Connect(function()
			go(results[index])
		end)
		rows[index] = row
	end
	local function show()
		local query = string.lower((string.match(box.Text, "^%s*(.-)%s*$")))
		if query == "" then
			close()
			return
		end
		self:SetMinimized(false)
		results = self:Find(query)
		selected = 1
		local count = math.min(#results, LIMIT)
		for index, row in rows do
			local result = results[index]
			row.Button.Visible = result ~= nil and index <= LIMIT
			if result then
				local first, last = string.find(string.lower(result.Title), query, 1, true)
				if first then
					row.Title.Text = escape(string.sub(result.Title, 1, first - 1))
						.. colored(escape(string.sub(result.Title, first, last)), "Accent")
						.. escape(string.sub(result.Title, last + 1))
				else
					row.Title.Text = escape(result.Title)
				end
				row.Path.Text = result.Path
				setIcon(row.Icon, result.Icon)
				drawSwitch(index)
			end
		end
		none.Visible = count == 0
		mark()
		if not open then
			open = true
			closePopover()
			panel.Visible = true
			shade.Visible = true
			tween(shade, 0.2, { BackgroundTransparency = 0.35 })
		end
		local room = self.Height - TOP - GAP * 2
		local height = count == 0 and 44 or count * 44 + 8
		tween(panel, 0.24, { Size = panelSize(math.min(height, room)) })
	end
	self.CloseSearch = function()
		box.Text = ""
		box:ReleaseFocus()
		close()
	end
	self.MoveSearch = function(step)
		if open and #results > 0 then
			selected = (selected - 1 + step) % math.min(#results, LIMIT) + 1
			mark()
		end
	end
	box:GetPropertyChangedSignal("Text"):Connect(show)
	box.Focused:Connect(function()
		tween(glass, 0.2, { ImageTransparency = 0 })
		show()
	end)
	box.FocusLost:Connect(function(enter)
		tween(glass, 0.2, { ImageTransparency = 0.35 })
		if enter and open then
			local shift = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
				or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
			if shift and flip(selected) then
				task.defer(box.CaptureFocus, box)
			else
				go(results[selected])
			end
		end
	end)
	shade.Activated:Connect(self.CloseSearch)
end

function Window:SetTitle(title, tag)
	self.Title = title or self.Title
	self.Tag = tag == nil and self.Tag or tag
	self:DrawTitle()
	return self
end

function Window:DrawTitle()
	local text = colored(escape(self.Title), "Accent")
	if self.Tag and self.Tag ~= "" then
		text ..= " " .. colored(escape(self.Tag), "Tag")
	end
	self.TitleLabel.Text = text
	if self.FitTitle then
		self.FitTitle()
	end
end

function Window:SetGame(text)
	self.Header.Text = string.upper(text or "")
	self.Header.Visible = self.Header.Text ~= ""
	self:LayoutSidebar()
	return self
end

function Window:Clamp()
	local screen = viewport()
	local scale = Library.Scale
	local half = self.Width * scale / 2
	local x = math.clamp(self.X, 60 - half, math.max(60 - half, screen.X + half - 60))
	local y = math.clamp(self.Y, 0, math.max(0, screen.Y - TOP * scale))
	self.X, self.Y = math.round(x), math.round(y)
	return UDim2.fromOffset(self.X, self.Y)
end

function Window:Fill(width, height)
	self.Width, self.Height = width, height
	self.Body.Size = UDim2.fromOffset(width, height)
	self.FitTitle()
	self:FitSide()
	self:FitColumns()
	for _, element in self.Linked do
		element:LayoutLinks()
	end
end

function Window:Resize(width, height)
	self.Wanted = Vector2.new(width, height)
	return self:Reshape(width, height)
end

function Window:FitScreen()
	local screen = viewport()
	if screen.X < 200 then
		return self
	end
	local scale = Library.Scale
	local width = math.min(self.Wanted.X, (screen.X - 24) / scale)
	local height = math.min(self.Wanted.Y, (screen.Y - 48) / scale)
	local button = self.Floating
	if button then
		local at = button.AbsolutePosition + button.AbsoluteSize / 2 - layer.AbsolutePosition
		local x = math.clamp(at.X, 24, math.max(24, screen.X - 24))
		local y = math.clamp(at.Y, 24, math.max(24, screen.Y - 24))
		button.Position = UDim2.fromOffset(x, y)
	end
	width, height = math.max(480, math.floor(width)), math.max(280, math.floor(height))
	local half = width * scale / 2
	self.X = math.clamp(self.X, half, math.max(half, screen.X - half))
	self.Y = math.clamp(self.Y, 0, math.max(0, screen.Y - (self.Minimized and TOP or height) * scale))
	for _, panel in self.Panels do
		panel:Layout()
	end
	return self:Reshape(width, height)
end

function Window:FitColumns()
	local room = (self.Width - self.Side - GAP * 3 - 6) / 2 - 18
	local columns = SHAPES[self.Shape].Columns == 2 and room >= 300 and 2 or 1
	if columns ~= self.Columns then
		self.Columns = columns
		for _, tab in self.Tabs do
			tab:Arrange()
		end
	end
end

function Window:SetShape(name)
	local shape = SHAPES[name]
	if not shape then
		warn(`[Yuki] there is no window shape called {name}`)
		return self
	end
	closePopover()
	self.Shape = name
	self.Prefs.Shape = name
	self.Prefs.Size = nil
	self.Wanted = shape.Size
	self.Entries.CanvasPosition = Vector2.zero
	self:FitScreen()
	self:SavePrefs()
	if self.ShapeDropdown and self.ShapeDropdown.Value ~= name then
		self.ShapeDropdown:Set(name, true)
	end
	return self
end

function Window:Reshape(width, height)
	self:Fill(math.max(480, math.round(width)), math.max(280, math.round(height)))
	local goal = { Size = UDim2.fromOffset(self.Width, self.Minimized and TOP or self.Height), Position = self:Clamp() }
	tween(self.Root, 0.2, goal)
	return self
end

function Window:SetMinimized(minimized)
	minimized = minimized and true or false
	if self.Minimized == minimized then
		return self
	end
	self.Minimized = minimized
	closePopover()
	setIcon(self.MinimizeIcon, minimized and "plus" or "minus")
	self.Grip.Visible = not minimized
	tween(self.Root, 0.38, {
		Position = self:Clamp(),
		Size = UDim2.fromOffset(self.Width, minimized and TOP or self.Height),
	})
	return self
end

function Window:SetOpen(open)
	open = open and true or false
	if self.Open == open then
		return self
	end
	self.Open = open
	hideTip()
	self.Motion += 1
	local token = self.Motion
	local root, cover = self.Root, self.Cover
	local full = UDim2.fromOffset(self.Width, self.Minimized and TOP or self.Height)
	local short = UDim2.fromOffset(self.Width, TOP)
	local rest = self:Clamp()
	closePopover()
	self.Modal.Visible = open
	if not open then
		self:FreeMouse()
	end
	if open then
		root.Visible = true
		root.Size = short
		root.Position = rest + UDim2.fromOffset(0, 14)
		cover.BackgroundTransparency = 0
		self.Body.Visible = true
		tween(root, 0.18, { BackgroundTransparency = self.Glass and 0.3 or 0 }, Quad)
		tween(self.Outline, 0.3, { Transparency = 0.15 }, Quad)
		for object, goal in self.Halo do
			tween(object, 0.5, { Transparency = goal }, Quad)
		end
		self:Sweep()
		tween(root, 0.45, { Size = full, Position = rest })
		tween(cover, 0.35, { BackgroundTransparency = 1 }, Quad)
	else
		if self.CloseSearch then
			self.CloseSearch()
		end
		tween(cover, 0.14, { BackgroundTransparency = 0 }, Quad)
		tween(root, 0.28, { Size = short, Position = rest + UDim2.fromOffset(0, 14) }, Quint, InOut)
		after(0.16, function()
			if self.Motion ~= token then
				return
			end
			self.Body.Visible = false
			tween(cover, 0.14, { BackgroundTransparency = 1 }, Quad)
			tween(root, 0.14, { BackgroundTransparency = 1 }, Quad)
			tween(self.Outline, 0.14, { Transparency = 1 }, Quad)
			for object in self.Halo do
				tween(object, 0.14, { Transparency = 1 }, Quad)
			end
		end)
		after(0.32, function()
			if self.Motion == token then
				root.Visible = false
			end
		end)
	end
	return self
end

function Window:HoldMouse()
	if self.Open and not UserInputService.MouseIconEnabled then
		self.IconHidden = true
		UserInputService.MouseIconEnabled = true
	end
end

function Window:FreeMouse()
	if self.IconHidden then
		self.IconHidden = false
		UserInputService.MouseIconEnabled = false
	end
end

function Window:Toggle()
	return self:SetOpen(not self.Open)
end

function Window:SetSnow(on)
	on = on and true or false
	self.Snowing = on
	tween(self.SnowIcon, 0.25, { ImageTransparency = on and 0 or 0.12, Rotation = on and 60 or 0 })
	role(self.SnowIcon, "ImageColor3", on and "Accent" or "Text", 0.25)
	if not on then
		for _, flake in self.Flakes do
			tween(flake.Frame, 0.4, { BackgroundTransparency = 1 })
		end
		return self
	end
	if #self.Flakes == 0 then
		for _ = 1, 46 do
			local size = math.random(2, 4)
			table.insert(self.Flakes, {
				X = math.random(),
				Y = math.random(),
				Size = size,
				Fall = 14 + size * 9 + math.random() * 8,
				Sway = math.random() * math.pi * 2,
				Frame = make("Frame", {
					Size = UDim2.fromOffset(size, size),
					BackgroundTransparency = 1,
					Paint = { BackgroundColor3 = "Text" },
					Parent = self.Sky,
				}, { pill() }),
			})
		end
	end
	for _, flake in self.Flakes do
		tween(flake.Frame, 0.8, { BackgroundTransparency = 0.88 - flake.Size * 0.11 })
	end
	return self
end

function Window:StepSnow(delta)
	if not self.Snowing or not self.Open then
		return
	end
	local width, height = self.Width, self.Height
	local now = os.clock()
	for _, flake in self.Flakes do
		flake.Y += flake.Fall * delta / height
		if flake.Y > 1.02 then
			flake.Y = -0.02
			flake.X = math.random()
		end
		flake.Frame.Position =
			UDim2.fromOffset(flake.X * width + math.sin(now * 0.8 + flake.Sway) * 9, flake.Y * height)
	end
end

local NOTICE = {
	info = { "info", "Accent" },
	good = { "circle-check", "Good" },
	warn = { "triangle-alert", "Warn" },
	bad = { "circle-x", "Danger" },
}

local shown = {}

local function stackNotices()
	local y = 0
	for index = #shown, 1, -1 do
		local notice = shown[index]
		tween(notice.Frame, 0.35, { Position = UDim2.new(0, 0, 1, -y) })
		y += notice.Height + 8
	end
end

function Library:Notify(options, time)
	if type(options) ~= "table" then
		options = { Text = tostring(options), Time = time }
	end
	local words = options.Text or options.Description
	ensureGui()
	local look = NOTICE[options.Kind] or NOTICE.info
	time = options.Time or 5
	local border = stroke("Button")
	local slot = make("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.fromOffset(320, 60),
		BackgroundTransparency = 1,
		Parent = notices,
	})
	local card = make("TextButton", {
		Position = UDim2.fromOffset(350, 0),
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = slot,
	}, { corner(6), border, shadow(26, 0.4, 8) })
	card.BackgroundTransparency = 0
	icon(options.Icon or look[1], 20, { Position = UDim2.fromOffset(11, 10), Role = look[2], Parent = card })
	local title = make("TextLabel", {
		Position = UDim2.fromOffset(40, 9),
		Size = UDim2.new(1, -52, 0, 17),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = BOLD,
		Text = options.Title or "",
		TextWrapped = true,
		Visible = options.Title ~= nil,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = card,
	})
	local body = make("TextLabel", {
		Position = UDim2.fromOffset(40, 28),
		Size = UDim2.new(1, -52, 0, 16),
		AutomaticSize = Enum.AutomaticSize.Y,
		Text = words or "",
		TextSize = 16,
		TextWrapped = true,
		Visible = words ~= nil,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "SubText" },
		Parent = card,
	})
	local timer = make("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundTransparency = 0.3,
		Paint = { BackgroundColor3 = look[2] },
		Parent = card,
	}, { fadeLine() })
	local notice = { Frame = slot, Height = 60 }
	table.insert(shown, notice)
	local function fit()
		local head = title.Visible and math.round(native(title.AbsoluteSize.Y)) or 0
		local text = body.Visible and math.round(native(body.AbsoluteSize.Y)) or 0
		body.Position = UDim2.fromOffset(40, 9 + head + (head > 0 and 2 or 0))
		local height = math.max(40, 9 + head + (head > 0 and text > 0 and 2 or 0) + text + 12)
		if height ~= notice.Height then
			notice.Height = height
			slot.Size = UDim2.fromOffset(320, height)
			stackNotices()
		end
	end
	title:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	body:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	fit()
	function notice.Close()
		local index = table.find(shown, notice)
		if not index then
			return
		end
		table.remove(shown, index)
		tween(card, 0.28, { Position = UDim2.fromOffset(350, 0) }, Quint, Enum.EasingDirection.In)
		after(0.28, function()
			slot:Destroy()
		end)
		stackNotices()
	end
	card.Activated:Connect(function()
		if options.Callback then
			call("notification", options.Callback)
		end
		notice.Close()
	end)
	stackNotices()
	tween(card, 0.45, { Position = UDim2.new() })
	if time > 0 then
		TweenService:Create(timer, TweenInfo.new(time, Linear), { Size = UDim2.fromOffset(0, 2) }):Play()
		task.delay(time, notice.Close)
	else
		timer.Visible = false
	end
	return notice
end

function Library:Dialog(options)
	ensureGui()
	closePopover()
	local scale = Library.Scale
	local shade = make("TextButton", {
		Name = "Dialog",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 10,
		BackgroundColor3 = Color3.new(),
		Parent = layer,
	})
	shade.BackgroundTransparency = 1
	local border = stroke("Button")
	local card = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 16),
		Size = UDim2.fromOffset(380, 120),
		Active = true,
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = shade,
	}, { corner(7), border, shadow(50, 0.2, 18) })
	make("UIScale", { Scale = scale, Parent = card })
	local title = make("TextLabel", {
		Position = UDim2.fromOffset(16, 14),
		Size = UDim2.new(1, -32, 0, 21),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = BOLD,
		Text = options.Title or "",
		TextSize = 21,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = card,
	})
	local text = make("TextLabel", {
		Position = UDim2.fromOffset(16, 42),
		Size = UDim2.new(1, -32, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Text = options.Text or "",
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Paint = { TextColor3 = "SubText" },
		Parent = card,
	})
	local row = make("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 16, 1, -14),
		Size = UDim2.new(1, -32, 0, 31),
		BackgroundTransparency = 1,
		Parent = card,
	}, { list(8, Enum.FillDirection.Horizontal, Enum.VerticalAlignment.Center, Enum.HorizontalAlignment.Right) })
	local function fit()
		local head = math.round(native(title.AbsoluteSize.Y))
		local body = options.Text and math.round(native(text.AbsoluteSize.Y)) or 0
		text.Position = UDim2.fromOffset(16, 14 + head + 6)
		card.Size = UDim2.fromOffset(380, 14 + head + 6 + body + 18 + 31 + 14)
	end
	title:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	text:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	fit()
	local dialog = { Open = true }
	function dialog.Close()
		if not dialog.Open then
			return
		end
		dialog.Open = false
		tween(shade, 0.2, { BackgroundTransparency = 1 })
		tween(card, 0.2, { Position = UDim2.new(0.5, 0, 0.5, 24), Size = UDim2.new(card.Size.X, UDim.new(0, 0)) })
		tween(border, 0.15, { Transparency = 1 })
		after(0.2, function()
			shade:Destroy()
		end)
	end
	for index, entry in options.Buttons or { { Text = "OK" } } do
		local label = entry.Text or "OK"
		local button = field({
			Size = UDim2.fromOffset(math.max(84, math.ceil(textWidth(label, 17, REGULAR)) + 30), 29),
			LayoutOrder = index,
			Text = label,
			Paint = {
				BackgroundColor3 = entry.Kind == "main" and "Accent" or "Button",
				TextColor3 = entry.Kind == "bad" and "Danger" or entry.Kind == "main" and "Background" or "Text",
			},
			Parent = row,
		})
		button.Activated:Connect(function(input)
			ripple(button, input)
			dialog.Close()
			call("dialog", entry.Callback)
		end)
	end
	tween(shade, 0.25, { BackgroundTransparency = 0.45 }, Quad)
	tween(card, 0.35, { Position = UDim2.fromScale(0.5, 0.5) })
	return dialog
end

function Window:Notify(options, time)
	return Library:Notify(options, time)
end

function Window:Dialog(options)
	return Library:Dialog(options)
end

function Window:ProfilePath(name)
	return `{self.Folder}/profiles/{clean(name or self.Prefs.Profile)}.json`
end

function Window:Profiles()
	local names = listJson(`{self.Folder}/profiles`)
	if not table.find(names, self.Prefs.Profile) then
		table.insert(names, 1, self.Prefs.Profile)
	end
	return names
end

function Window:Savers()
	local list = {}
	for flag, element in Library.Flags do
		if element.Window == self and element.Save and element.Load and element.Options.Save ~= false then
			if element.Kind ~= "Button" then
				list[flag] = element
			end
		end
	end
	return list
end

function Window:Export()
	local data = {}
	for flag, element in self:Savers() do
		local value = element:Save()
		if value == nil then
			value = false
		end
		data[flag] = value
	end
	return data
end

local function restock(element)
	if element.Default == nil and element.Kind == "Dropdown" then
		element:Set(nil)
	else
		element:Reset()
	end
end

function Window:Swap()
	local data = readJson(self:ProfilePath()) or {}
	self.Stored = data
	for flag, element in self:Savers() do
		if data[flag] == nil then
			if element.Added then
				element.Owner:RemoveKey()
			else
				restock(element)
			end
		end
	end
	table.clear(self.Past)
	table.clear(self.Future)
	return self:Import(data)
end

function Window:Import(data, silent)
	for flag, value in data do
		local owner = not Library.Flags[flag]
			and Library.Flags[string.match(flag, "^(.*)@Key$") or string.match(flag, "^(.*)Key$") or ""]
		if
			owner
			and owner.Window == self
			and owner.Kind == "Toggle"
			and type(value) == "table"
			and value.Key ~= "None"
		then
			owner:AddKey()
		end
	end
	for flag, element in self:Savers() do
		local value = data[flag]
		if value ~= nil then
			local ok, message = pcall(element.Load, element, value, silent)
			if not ok then
				warn(`[Yuki] could not load {flag}: {message}`)
			end
		end
	end
	return self
end

function Window:Save(name)
	if Library.Unloaded then
		return false
	end
	local data = self:Export()
	for flag, value in self.Stored or {} do
		if data[flag] == nil and not Library.Flags[flag] then
			data[flag] = value
		end
	end
	self.Stored = data
	return writeJson(self:ProfilePath(name), data)
end

function Window:QueueSave()
	if self.SaveToken or not self.Ready or not self.Prefs.AutoSave then
		return
	end
	local token = {}
	self.SaveToken = token
	task.delay(0.8, function()
		if self.SaveToken == token and self.Ready and not Library.Unloaded then
			self.SaveToken = nil
			self:Save()
		end
	end)
end

function Window:FlushSave()
	if self.SaveToken and self.Ready then
		self.SaveToken = nil
		self:Save()
	end
	self:WritePrefs()
end

function Window:WritePrefs()
	local changed = {}
	for key, value in self.Prefs do
		if not same(value, self.Stock[key]) then
			changed[key] = value
		end
	end
	return writeJson(`{self.Folder}/ui.json`, changed)
end

function Window:SavePrefs()
	self.PrefsToken = (self.PrefsToken or 0) + 1
	local token = self.PrefsToken
	task.delay(0.6, function()
		if self.PrefsToken == token and not Library.Unloaded then
			self:WritePrefs()
		end
	end)
end

function Window:Load()
	if self.Ready then
		return self
	end
	local data = readJson(self:ProfilePath())
	self.Stored = data or {}
	if data then
		self:Import(data, true)
	end
	for _, element in self.Linked do
		element:LayoutLinks()
	end
	self:CheckVisibility()
	self:DrawPins()
	self.Ready = true
	for _, element in table.clone(self.Elements) do
		if element.Flag and element.Value ~= nil and element.Kind ~= "Button" and not element.Options.Silent then
			element:Emit()
		end
	end
	return self
end

function Window:UseProfile(name)
	name = clean(name)
	if name == "" or name == self.Prefs.Profile then
		return self
	end
	if self.SaveToken then
		self.SaveToken = nil
		self:Save()
	end
	self.Prefs.Profile = name
	self:SavePrefs()
	if readJson(self:ProfilePath()) then
		self:Swap()
	else
		self:Save()
	end
	return self
end

function Window:DeleteProfile(name)
	removeFile(self:ProfilePath(name))
	if name == self.Prefs.Profile then
		self.Prefs.Profile = "default"
		self:SavePrefs()
		self:Swap()
	end
	return self
end

function Window:ResetFlags()
	for _, element in self:Savers() do
		restock(element)
	end
	return self
end

function Window:BuildSettings()
	local prefs = self.Prefs
	local tab = self:MakeTab({ Title = "UI Setting", Icon = "cog", Pinned = true })
	self.SettingsTab = tab

	local interface = tab:AddSection("Interface")
	interface:AddKeybind({
		Title = "Toggle UI",
		Description = "Shows and hides this window.",
		Default = prefs.ToggleKey,
		FixedMode = true,
		OnRebind = function(key)
			prefs.ToggleKey = key or "None"
			self:SavePrefs()
		end,
	})
	interface:AddToggle({
		Title = "Toggle UI Button",
		Description = "Keeps a small button on screen that opens the window. Made for phones.",
		Default = prefs.Button,
		Callback = function(on)
			prefs.Button = on
			self.Floating.Visible = on
			self:SavePrefs()
		end,
	})
	interface:AddSlider({
		Title = "UI Scale",
		Description = "Size of the whole window.",
		Min = 50,
		Max = 150,
		Step = 5,
		Default = math.round(prefs.Scale * 100),
		Suffix = "%",
		Callback = function(value)
			prefs.Scale = value / 100
			self:SavePrefs()
			self.ScaleToken = (self.ScaleToken or 0) + 1
			local token = self.ScaleToken
			task.delay(0.35, function()
				if self.ScaleToken == token then
					Library:SetScale(prefs.Scale)
				end
			end)
		end,
	})
	local motion = interface:AddToggle({
		Title = "Animations",
		Description = "Turn this off for instant changes on slow devices.",
		Default = prefs.Animations,
		Callback = function(on)
			prefs.Animations = on
			Library.Animations = on
			self:SavePrefs()
		end,
	})
	motion:AddSlider({
		Title = "Animation Speed",
		Min = 0.5,
		Max = 3,
		Step = 0.1,
		Default = prefs.Speed,
		Suffix = "x",
		Callback = function(value)
			prefs.Speed = value
			Library.Speed = value
			self:SavePrefs()
		end,
	})

	self:BuildLooks(tab)

	local colors = tab:AddSection("Colors")
	local pickers = {}
	local updating = false
	local function sync()
		updating = true
		for name, picker in pickers do
			picker:Set(Library.Theme[name], nil, true)
		end
		updating = false
	end
	local names = table.clone(THEME_ORDER)
	for name in THEMES do
		if not table.find(names, name) then
			table.insert(names, name)
		end
	end
	local preset = colors:AddDropdown({
		Title = "Preset",
		Description = "Ready made color sets.",
		Values = names,
		Default = prefs.Theme,
		Callback = function(name)
			if name then
				prefs.Theme = name
				prefs.Colors = {}
				Library:SetTheme(name)
				sync()
				self:SavePrefs()
			end
		end,
	})
	self.PresetDropdown = preset
	local custom = tab:AddSection({ Title = "Custom Colors", Open = false })
	for _, name in ROLES do
		pickers[name] = custom:AddColorPicker({
			Title = name == "SubText" and "Description Text" or name == "Scroll" and "Scroll Bar" or name,
			Default = Library.Theme[name],
			Callback = function(color)
				if not updating then
					prefs.Colors[name] = color:ToHex()
					Library:SetColor(name, color)
					self:SavePrefs()
				end
			end,
		})
	end
	custom:AddButton({
		Title = "Reset Colors",
		Description = "Goes back to the chosen preset.",
		Text = "Reset",
		Callback = function()
			prefs.Colors = {}
			Library:SetTheme(prefs.Theme)
			sync()
			self:SavePrefs()
		end,
	})
	self.SyncColors = sync

	local config = tab:AddSection("Config")
	config:AddToggle({
		Title = "Auto Save",
		Description = "Writes every change to the current profile.",
		Default = prefs.AutoSave,
		Callback = function(on)
			prefs.AutoSave = on
			self:SavePrefs()
			self:QueueSave()
		end,
	})
	local profile
	profile = config:AddDropdown({
		Title = "Profile",
		Description = "Each profile keeps its own set of features.",
		Values = self:Profiles(),
		Default = prefs.Profile,
		Callback = function(name)
			if name then
				self:UseProfile(name)
			end
		end,
	})
	local function refresh()
		profile.Values = self:Profiles()
		profile.Value = prefs.Profile
		profile:Render()
	end
	config:AddInput({
		Title = "New Profile",
		Description = "Type a name and press Enter to start one from the current settings.",
		Placeholder = "Name",
		MaxLength = 32,
		OnEnter = function(name)
			name = clean(name)
			if name ~= "" then
				self:Save(name)
				self:UseProfile(name)
				refresh()
				Library:Notify({ Title = "Profile created", Text = name, Kind = "good", Time = 3 })
			end
		end,
	})
	config:AddButton({
		Title = "Save Now",
		Text = "Save",
		Callback = function()
			local ok = self:Save()
			Library:Notify({
				Title = ok and "Saved" or "Could not save",
				Text = `Profile: {prefs.Profile}`,
				Kind = ok and "good" or "bad",
				Time = 3,
			})
		end,
	})
	config:AddButton({
		Title = "Copy Config to Clipboard",
		Text = "Copy",
		Callback = function()
			local ok = copy(HttpService:JSONEncode(self:Export()))
			Library:Notify({
				Text = ok and "Config copied." or "This executor cannot write to the clipboard.",
				Kind = ok and "good" or "bad",
				Time = 3,
			})
		end,
	})
	config:AddInput({
		Title = "Import Config",
		Description = "Paste a copied config and press Enter.",
		Placeholder = "Paste here",
		OnEnter = function(text)
			local ok, data = pcall(HttpService.JSONDecode, HttpService, text)
			if ok and type(data) == "table" then
				self:Import(data)
			end
			Library:Notify({
				Text = ok and type(data) == "table" and "Config imported." or "That is not a valid config.",
				Kind = ok and type(data) == "table" and "good" or "bad",
				Time = 3,
			})
		end,
	})
	config:AddButton({
		Title = "Reset Features",
		Description = "Puts every feature back to its default.",
		Text = "Reset",
		Confirm = true,
		Callback = function()
			self:ResetFlags()
		end,
	})
	config:AddButton({
		Title = "Delete Profile",
		Text = "Delete",
		Confirm = true,
		Callback = function()
			self:DeleteProfile(prefs.Profile)
			refresh()
		end,
	})

	local script = tab:AddSection("Script")
	script:AddButton({
		Title = "Unload",
		Description = "Closes the window and stops the script.",
		Text = "Unload",
		Confirm = true,
		Callback = function()
			Library:Unload()
		end,
	})
end

function Library:SetScale(scale)
	scale = math.clamp(tonumber(scale) or 1, 0.4, 2)
	closePopover()
	self.Scale = scale
	for index = #scalers, 1, -1 do
		local object = scalers[index]
		if object.Parent then
			object.Scale = scale
		else
			table.remove(scalers, index)
		end
	end
	for _, window in self.Windows do
		window:FitScreen()
		for _, element in window.Linked do
			element:LayoutLinks()
		end
	end
	return self
end

local repainting = false

function Library:Repaint()
	if repainting or not gui then
		return
	end
	repainting = true
	RunService.Heartbeat:Once(function()
		repainting = false
		if Library.Unloaded then
			return
		end
		for _, object in gui:GetDescendants() do
			for property, name in object:GetAttributes() do
				if PAINTED[property] and Library.Theme[name] then
					object[property] = Library.Theme[name]
				elseif property == "Depth" then
					object[name] = not flat()
				elseif property == "Gloss" then
					object.Color = glossColor()
				end
			end
		end
		for _, callback in repaints do
			callback()
		end
	end)
end

function Library:SetTheme(theme)
	local source = type(theme) == "table" and theme or THEMES[theme]
	if not source then
		warn(`[Yuki] there is no theme called {theme}`)
		return self
	end
	if type(theme) == "string" then
		self.ThemeName = theme
	end
	wearTheme(source)
	self:Repaint()
	return self
end

function Library:AddTheme(name, theme)
	THEMES[name] = theme
	if not table.find(THEME_ORDER, name) then
		table.insert(THEME_ORDER, name)
	end
	for _, window in self.Windows do
		if window.PresetDropdown then
			window.PresetDropdown:SetValues(THEME_ORDER)
			if window.WantedTheme == name then
				local colors = window.Prefs.Colors
				window.WantedTheme = nil
				window.PresetDropdown:Set(name)
				window.Prefs.Colors = colors
				readTheme(colors, self.Theme)
				window.SyncColors()
			end
		end
	end
	return self
end

function Library:SetColor(name, color)
	if table.find(ROLES, name) then
		readTheme({ [name] = color }, self.Theme)
		self:Repaint()
	end
	return self
end

function Library:Get(flag)
	local element = self.Flags[flag]
	return element and element.Value
end

function Library:Set(flag, value)
	local element = self.Flags[flag]
	if element then
		element:Set(value)
	end
	return self
end

function Library:OnUnload(callback)
	table.insert(unloadCallbacks, callback)
	return self
end

function Library:Unload()
	if self.Unloaded then
		return
	end
	for _, window in self.Windows do
		pcall(window.FlushSave, window)
		window:FreeMouse()
	end
	self.Unloaded = true
	for _, callback in unloadCallbacks do
		call("unload", callback)
	end
	for _, connection in connections do
		connection:Disconnect()
	end
	table.clear(connections)
	table.clear(self.Flags)
	table.clear(self.Windows)
	table.clear(scalers)
	table.clear(repaints)
	if gui then
		gui:Destroy()
		gui = nil
	end
end

local function listen()
	track(UserInputService.InputBegan, function(input)
		local listening = Library.Listening
		if listening then
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				listening:StopListening()
			else
				listening:Capture(input)
			end
			return
		end
		local focused = UserInputService:GetFocusedTextBox()
		for _, window in Library.Windows do
			if focused and focused == window.SearchBox then
				if input.KeyCode == Enum.KeyCode.Down then
					window.MoveSearch(1)
				elseif input.KeyCode == Enum.KeyCode.Up then
					window.MoveSearch(-1)
				elseif input.KeyCode == Enum.KeyCode.Escape then
					window.CloseSearch()
				end
			end
		end
		if focused then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton2 and not popover then
			for _, window in Library.Windows do
				if window.Open and window.Inside and window.Hovered then
					window:OpenMenu(window.Hovered, input.Position)
					return
				end
			end
		end
		local name = inputKey(input)
		if not name then
			return
		end
		for _, window in Library.Windows do
			if name == window.Prefs.ToggleKey then
				window:Toggle()
			elseif window.Open and window:Shortcut(name, input) then
				continue
			else
				for _, key in window.Keys do
					if key.Value == name then
						key:Down()
					end
				end
			end
		end
	end)
	track(UserInputService.InputEnded, function(input)
		local name = inputKey(input)
		for _, window in Library.Windows do
			for _, key in window.Keys do
				if name and key.Value == name then
					key:Up()
				end
			end
		end
	end)
	track(UserInputService.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			for _, window in Library.Windows do
				window:MoveLight(input.Position)
			end
		end
	end)
	local room = viewport()
	track(gui:GetPropertyChangedSignal("AbsoluteSize"), function()
		if viewport() == room then
			return
		end
		room = viewport()
		closePopover()
		task.defer(function()
			for _, window in Library.Windows do
				window:FitScreen()
			end
		end)
	end)
	track(RunService.RenderStepped, function(delta)
		for _, window in Library.Windows do
			window:HoldMouse()
			window:StepSnow(delta)
			window:StepHud(delta)
		end
	end)
end

local listeningStarted = false

function Library:KeySystem(options)
	options = options or {}
	ensureGui()
	local scale = Library.Scale
	local shade = make("TextButton", {
		Name = "KeyGate",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 50,
		BackgroundColor3 = Color3.new(),
		Parent = gui,
	})
	shade.BackgroundTransparency = 0.3
	local card = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 20),
		Size = UDim2.fromOffset(380, 0),
		Active = true,
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = shade,
	}, { corner(8), stroke("Button"), shadow(50, 0.2, 18) })
	make("UIScale", { Scale = scale, Parent = card })
	local top = 0
	if options.Image then
		local banner = make("ImageLabel", {
			Size = UDim2.new(1, 0, 0, 100),
			Image = assetImage(options.Image) or "",
			ScaleType = Enum.ScaleType.Crop,
			Parent = card,
		}, { corner(8) })
		make("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 40),
			Parent = banner,
		}, { make("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }), })
		top = 100
	end
	local heading = make("TextLabel", {
		Position = UDim2.fromOffset(20, top + 16),
		Size = UDim2.new(1, -40, 0, 24),
		FontFace = BOLD,
		TextSize = 22,
		Text = options.Title or "Key System",
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = card,
	})
	local subtitle = make("TextLabel", {
		Position = UDim2.fromOffset(20, top + 42),
		Size = UDim2.new(1, -40, 0, 16),
		TextSize = 15,
		Text = options.Subtitle or "Enter your key to continue.",
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "SubText" },
		Parent = card,
	})
	local inputBorder = stroke("Text", 0.75)
	local inputBox = make("TextBox", {
		Position = UDim2.fromOffset(20, top + 68),
		Size = UDim2.new(1, -40, 0, 36),
		FontFace = REGULAR,
		TextSize = 16,
		PlaceholderText = options.Placeholder or "Paste your key here",
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Field", TextColor3 = "Text", PlaceholderColor3 = "SubText" },
		Parent = card,
	}, { corner(6), inputBorder, padding(0, 10, 0, 10) })
	inputBox.BackgroundTransparency = 0
	local notice = make("TextLabel", {
		Position = UDim2.fromOffset(20, top + 110),
		Size = UDim2.new(1, -40, 0, 16),
		TextSize = 14,
		Text = "",
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Danger" },
		Parent = card,
	})
	local buttonY = top + 132
	local submit = make("TextButton", {
		Position = UDim2.fromOffset(20, buttonY),
		Size = UDim2.new(1, -40, 0, 34),
		FontFace = BOLD,
		TextSize = 16,
		Text = options.ButtonText or "Redeem",
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Accent", TextColor3 = "Background" },
		Parent = card,
	}, { corner(6), gloss() })
	submit.BackgroundTransparency = 0
	hover(submit, function()
		tween(submit, 0.15, { BackgroundTransparency = 0.1 })
	end, function()
		tween(submit, 0.2, { BackgroundTransparency = 0 })
	end)
	local copyButton
	if options.Link then
		copyButton = make("TextButton", {
			Position = UDim2.fromOffset(20, buttonY + 40),
			Size = UDim2.new(1, -40, 0, 28),
			FontFace = SEMIBOLD,
			TextSize = 14,
			Text = options.LinkText or "Get a key",
			Paint = { TextColor3 = "Accent" },
			Parent = card,
		})
		copyButton.Activated:Connect(function()
			if setclipboard then
				setclipboard(options.Link)
			end
			call("keylink", options.LinkCallback)
		end)
		buttonY += 34
	end
	local totalHeight = buttonY + 54
	card.Size = UDim2.fromOffset(380, 0)
	tween(card, 0.4, { Size = UDim2.fromOffset(380, totalHeight) }, Back)
	card.Position = UDim2.new(0.5, 0, 0.5, 20)
	tween(card, 0.4, { Position = UDim2.new(0.5, 0, 0.5, 0) })
	local passed = false
	local function validate()
		if passed then
			return
		end
		local key = inputBox.Text
		if key == "" then
			notice.Text = "Please enter a key."
			return
		end
		if options.Key then
			if type(options.Key) == "table" then
				local found = false
				for _, k in options.Key do
					if key == k then
						found = true
						break
					end
				end
				if not found then
					notice.Text = options.WrongText or "Invalid key."
					return
				end
			elseif key ~= options.Key then
				notice.Text = options.WrongText or "Invalid key."
				return
			end
		end
		if options.Callback then
			local ok, result = pcall(options.Callback, key)
			if not ok or result == false then
				notice.Text = options.WrongText or "Invalid key."
				return
			end
		end
		passed = true
		notice.Text = ""
		role(notice, "TextColor3", "Good")
		notice.Text = options.CorrectText or "Key accepted!"
		tween(card, 0.3, { Position = UDim2.new(0.5, 0, 0.5, -20) })
		after(0.6, function()
			tween(shade, 0.3, { BackgroundTransparency = 1 })
			tween(card, 0.3, { Size = UDim2.fromOffset(380, 0) })
			after(0.35, function()
				shade:Destroy()
			end)
		end)
	end
	submit.Activated:Connect(validate)
	inputBox.FocusLost:Connect(function(enter)
		if enter then
			validate()
		end
	end)
	while not passed and not Library.Unloaded do
		task.wait(0.1)
	end
end

function Library:CreateWindow(options)
	local started = os.clock()
	while (not workspace.CurrentCamera or viewport().X < 2) and os.clock() - started < 15 do
		task.wait()
	end
	options = options or {}
	local title = options.Title or "Yuki"
	local running = env.YukiWindows
	if type(running) ~= "table" then
		running = {}
		env.YukiWindows = running
	end
	if running[title] and running[title] ~= Library then
		pcall(running[title].Unload, running[title])
	end
	running[title] = Library

	local folder = options.Folder or `Yuki/{clean(title)}`
	local touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local screen = viewport()
	local prefs = {
		Theme = options.Theme or self.ThemeName,
		Colors = {},
		Pins = {},
		Effects = options.Effects ~= false,
		Glass = options.Glass and true or false,
		Shape = SHAPES[options.Shape] and options.Shape or "Classic",
		Compact = false,
		HideName = false,
		Watermark = false,
		KeyList = false,
		Scale = options.Scale or math.clamp(math.min((screen.X - 24) / 480, screen.Y < 500 and 0.8 or 1), 0.5, 1),
		Speed = 1,
		Animations = true,
		Snow = options.Snow and true or false,
		Button = touch,
		ToggleKey = keyName(options.ToggleKey) or "RightControl",
		AutoSave = options.AutoSave ~= false,
		Profile = "default",
	}
	local stock = {}
	for key, value in prefs do
		stock[key] = type(value) == "table" and table.clone(value) or value
	end
	for key, value in readJson(`{folder}/ui.json`) or {} do
		if prefs[key] == nil or type(value) == type(prefs[key]) then
			prefs[key] = value
		end
	end
	local wanted = prefs.Theme
	if not THEMES[wanted] then
		prefs.Theme = "Amethyst"
	end
	self.Animations = prefs.Animations
	self.Effects = prefs.Effects
	self.Speed = math.clamp(prefs.Speed, 0.1, 10)
	self:SetScale(prefs.Scale)
	self:SetTheme(prefs.Theme)
	readTheme(prefs.Colors, self.Theme)
	ensureGui()

	if not SHAPES[prefs.Shape] then
		prefs.Shape = stock.Shape
	end
	local size = prefs.Shape == stock.Shape and options.Size or SHAPES[prefs.Shape].Size
	if typeof(size) == "UDim2" then
		size = Vector2.new(size.X.Offset, size.Y.Offset)
	end
	if type(prefs.Size) == "table" and tonumber(prefs.Size[1]) and tonumber(prefs.Size[2]) then
		size = Vector2.new(prefs.Size[1], prefs.Size[2])
	end
	local width = math.max(480, math.min(size.X, (screen.X - 24) / self.Scale))
	local height = math.max(280, math.min(size.Y, (screen.Y - 48) / self.Scale))
	width, height = math.floor(width), math.floor(height)

	local window = setmetatable({
		Title = title,
		Tag = options.Tag,
		Folder = folder,
		Prefs = prefs,
		Stock = stock,
		Width = width,
		Height = height,
		Wanted = size,
		WantedTheme = wanted ~= prefs.Theme and wanted or nil,
		X = screen.X / 2,
		Y = math.max(0, (screen.Y - height * self.Scale) / 2),
		Tabs = {},
		Order = {},
		Elements = {},
		Conditional = {},
		Linked = {},
		Keys = {},
		Hidden = {},
		History = {},
		Flakes = {},
		Past = {},
		Future = {},
		Halo = {},
		Side = SIDE,
		Shape = prefs.Shape,
		Columns = 1,
		Panels = {},
		Compact = false,
		Pinning = options.Pins ~= false,
		ShowFlags = options.ShowFlags and true or false,
		Glass = prefs.Glass,
		Motion = 0,
		Open = false,
		Minimized = false,
		Ready = false,
	}, Window)
	if type(prefs.Place) == "table" and tonumber(prefs.Place[1]) and tonumber(prefs.Place[2]) then
		window.X, window.Y = prefs.Place[1], prefs.Place[2]
	end

	local outline = stroke("Button")
	local root = make("Frame", {
		Name = title,
		AnchorPoint = Vector2.new(0.5, 0),
		Size = UDim2.fromOffset(width, height),
		Active = true,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 10,
		Paint = { BackgroundColor3 = "Background" },
		Parent = gui,
	}, { corner(6), outline })
	root.BackgroundTransparency = 1
	outline.Transparency = 1
	scaler(root)
	window.Root, window.Outline = root, outline
	window:BuildHalo()
	window.Modal = make("TextButton", { Name = "Modal", Modal = true, Visible = false, Parent = gui })
	window.Body = make("Frame", {
		Name = "Body",
		Size = UDim2.fromOffset(width, height),
		BackgroundTransparency = 1,
		Parent = root,
	})
	window.Sky = make("Frame", {
		Name = "Sky",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 5,
		Parent = root,
	})
	window.Cover = make("Frame", {
		Name = "Cover",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 6,
		Paint = { BackgroundColor3 = "Background" },
		Parent = root,
	}, { corner(6) })

	local topbar = make("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, TOP),
		Active = true,
		ZIndex = 4,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = window.Body,
	}, { corner(6) })
	local logo = options.Icon or "snowflake"
	icon(logo, 22, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(20, 17),
		Role = findIcon(logo) and "Accent" or nil,
		Parent = topbar,
	})
	window.TitleLabel = make("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(38, 0),
		Size = UDim2.new(0, 112, 1, 0),
		FontFace = BOLD,
		RichText = true,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = topbar,
	})
	local strip = make("Frame", {
		Name = "Tools",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Parent = topbar,
	})
	window:DrawTitle()
	table.insert(repaints, function()
		window:DrawTitle()
		window:PlaceMarker()
		if window.Current then
			window:DrawEntry(window.Current)
		end
		if window.SyncColors then
			window.SyncColors()
			window.PresetDropdown:Set(Library.ThemeName, true)
		end
		for _, element in window.Linked do
			element:LayoutLinks()
		end
	end)
	window.SnowIcon = icon("snowflake", 19, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(160, 17),
		Transparency = 0.12,
		Parent = strip,
	})
	local snowButton = make("TextButton", {
		Name = "Snow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(160, 17),
		Size = UDim2.fromOffset(28, 28),
		ZIndex = 3,
		Parent = strip,
	})
	function window.FitTitle()
		local wide = textWidth(window.Title .. (window.Tag and window.Tag ~= "" and ` {window.Tag}` or ""), 17, BOLD)
			+ 4
		local extra = math.clamp(math.ceil(wide) - 112, 0, math.clamp(window.Width - 480, 0, 150))
		local x = math.min(38 + math.ceil(wide) + 14, 164)
		window.TitleLabel.Size = UDim2.new(0, 112 + extra, 1, 0)
		window.SnowIcon.Position = UDim2.fromOffset(x, 17)
		snowButton.Position = UDim2.fromOffset(x, 17)
		strip.Position = UDim2.fromOffset(extra, 0)
		strip.Size = UDim2.new(1, -extra, 1, 0)
	end
	snowButton.Activated:Connect(function()
		if window.SnowToggle then
			window.SnowToggle:Toggle()
		else
			window:SetSnow(not window.Snowing)
		end
	end)

	window.BackIcon = icon("chevron-left", 24, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(212, 17),
		Parent = strip,
	})
	local back = make("TextButton", {
		Name = "Back",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(212, 17),
		Size = UDim2.fromOffset(28, 30),
		ZIndex = 3,
		Parent = strip,
	})
	back.Activated:Connect(function()
		tween(window.BackIcon, 0.1, { Position = UDim2.fromOffset(208, 17) })
		after(0.1, function()
			tween(window.BackIcon, 0.25, { Position = UDim2.fromOffset(212, 17) })
		end)
		window:Back()
	end)
	make("Frame", {
		Name = "Divider",
		Position = UDim2.fromOffset(229, 5),
		Size = UDim2.fromOffset(2, 24),
		BackgroundTransparency = 0.67,
		Paint = { BackgroundColor3 = "Text" },
		Parent = strip,
	}, { fadeLine(true) })

	window.MinimizeIcon = icon("minus", 20, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -17, 0.5, 0),
		Transparency = 0.18,
		Parent = strip,
	})
	local minimize = make("TextButton", {
		Name = "Minimize",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromOffset(TOP, TOP),
		ZIndex = 3,
		Parent = strip,
	})
	hover(minimize, function()
		tween(window.MinimizeIcon, 0.15, { ImageTransparency = 0 })
	end, function()
		tween(window.MinimizeIcon, 0.25, { ImageTransparency = 0.18 })
	end)
	minimize.Activated:Connect(function()
		window:SetMinimized(not window.Minimized)
	end)

	window.Topbar = topbar
	window.SideIcon = icon("panel-left-close", 17, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(186, 17),
		Transparency = 0.45,
		Parent = strip,
	})
	window.SideButton = make("TextButton", {
		Name = "Compact",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(186, 17),
		Size = UDim2.fromOffset(24, 30),
		ZIndex = 3,
		Parent = strip,
	})
	window.SideButton.Activated:Connect(function()
		window:SetCompact(not prefs.Compact)
	end)
	hover(window.SideButton, function()
		tween(window.SideIcon, 0.15, { ImageTransparency = 0.1 })
	end, function()
		tween(window.SideIcon, 0.25, { ImageTransparency = 0.45 })
	end)
	hint(window.SideButton, "Compact sidebar  (Ctrl B)")
	hint(snowButton, "Snow")
	hint(back, "Back")
	hint(minimize, function()
		return window.Minimized and "Restore" or "Minimise"
	end)

	local side = make("Frame", {
		Name = "Sidebar",
		Position = UDim2.fromOffset(GAP, TOP + GAP),
		Size = UDim2.new(0, SIDE, 1, -(TOP + GAP) - (GAP + TOP + GAP)),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = window.Body,
	}, { corner(4) })
	window.Sidebar = side
	window.Entries = make("ScrollingFrame", {
		Name = "Entries",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		ScrollBarThickness = 2,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		Paint = { ScrollBarImageColor3 = "Scroll" },
		Parent = side,
	})
	quiet(window.Entries)
	window.Header = make("TextLabel", {
		Name = "Game",
		Position = UDim2.fromOffset(6, 4),
		Size = UDim2.new(1, -11, 0, 22),
		FontFace = BOLD,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = window.Entries,
	})
	window.Footer = make("Frame", {
		Name = "Pinned",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, GAP, 1, -GAP),
		Size = UDim2.fromOffset(SIDE, TOP),
		Paint = { BackgroundColor3 = "Panel" },
		Parent = window.Body,
	}, { corner(4) })
	window.Card = make("TextButton", {
		Name = "Player",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, GAP, 1, -GAP - TOP - GAP),
		Size = UDim2.fromOffset(SIDE, CARD),
		ClipsDescendants = true,
		Visible = false,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = window.Body,
	}, { corner(4) })
	window.Card.BackgroundTransparency = 0
	window.Card.Activated:Connect(function()
		window:OpenProfile()
	end)
	hover(window.Card, function()
		window:LightCard(true)
	end, function()
		window:LightCard(false)
	end)
	local function marker(parent)
		local frame = make("Frame", {
			Name = "Marker",
			Size = UDim2.new(1, -10, 0, 22),
			Paint = { BackgroundColor3 = "Accent" },
			Parent = parent,
		}, {
			corner(4),
			depth(make("UIGradient", {
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(1, 0.72),
				}),
			})),
		})
		frame.BackgroundTransparency = 1
		depth(
			make("Frame", {
				Name = "Bar",
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.fromScale(0, 0.5),
				Size = UDim2.fromOffset(3, 14),
				BackgroundTransparency = 1,
				Paint = { BackgroundColor3 = "Accent" },
				Parent = frame,
			}, { pill() }),
			"Visible"
		)
		return frame
	end
	window.Marker = marker(window.Entries)
	window.PinnedMarker = marker(window.Footer)

	window.Pages = make("Frame", {
		Name = "Pages",
		Position = UDim2.fromOffset(SIDE + GAP * 2, TOP + GAP),
		Size = UDim2.new(1, -SIDE - GAP * 3, 1, -TOP - GAP * 2),
		ClipsDescendants = true,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = window.Body,
	}, { corner(4) })
	window.PageCover = make("Frame", {
		Name = "PageCover",
		Position = window.Pages.Position,
		Size = window.Pages.Size,
		ZIndex = 2,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = window.Body,
	}, { corner(4) })
	window.PageCover.BackgroundTransparency = 1

	window:BuildSearch(strip)

	window.Grip = make("TextButton", {
		Name = "Grip",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(26, 26),
		ClipsDescendants = true,
		ZIndex = 7,
		Parent = window.Body,
	})
	local slope = make("Frame", {
		Name = "Slope",
		Position = UDim2.fromOffset(11, 11),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 0.7,
		Paint = { BackgroundColor3 = "Scroll" },
		Parent = window.Grip,
	}, {
		make("UIGradient", {
			Rotation = 45,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.499, 1),
				NumberSequenceKeypoint.new(0.501, 0),
				NumberSequenceKeypoint.new(1, 0),
			}),
		}),
	})
	hover(window.Grip, function()
		tween(slope, 0.15, { BackgroundTransparency = 0.2 })
	end, function()
		tween(slope, 0.25, { BackgroundTransparency = 0.7 })
	end)

	local grab
	local function keepPlace()
		prefs.Place = { window.X, window.Y }
		prefs.Size = { window.Wanted.X, window.Wanted.Y }
		window:SavePrefs()
	end
	for _, handle in { topbar, window.SearchBox } do
		local pressed, moved
		drag(handle, function(input)
			closePopover()
			pressed, moved = input.Position, false
			grab = Vector2.new(input.Position.X - window.X, input.Position.Y - window.Y)
			return true
		end, function(input)
			if not moved and (input.Position - pressed).Magnitude < 6 then
				return
			end
			moved = true
			window.X = input.Position.X - grab.X
			window.Y = input.Position.Y - grab.Y
			tween(root, 0.12, {
				Position = window:Clamp(),
				Size = UDim2.fromOffset(window.Width, window.Minimized and TOP or window.Height),
			}, Quad)
		end, function()
			if moved then
				keepPlace()
				if handle == window.SearchBox then
					task.defer(handle.ReleaseFocus, handle)
				end
			end
		end)
	end

	local from
	drag(window.Grip, function(input)
		closePopover()
		from = {
			At = input.Position,
			Width = window.Width,
			Height = window.Height,
			Left = window.X - window.Width * Library.Scale / 2,
		}
		return true
	end, function(input)
		local scale = Library.Scale
		local room = viewport()
		local wide = math.clamp(from.Width + (input.Position.X - from.At.X) / scale, 480, math.max(480, room.X / scale))
		local tall =
			math.clamp(from.Height + (input.Position.Y - from.At.Y) / scale, 280, math.max(280, room.Y / scale))
		window.X = from.Left + wide * scale / 2
		window:Fill(math.round(wide), math.round(tall))
		window.Wanted = Vector2.new(window.Width, window.Height)
		root.Size = UDim2.fromOffset(window.Width, window.Height)
		root.Position = UDim2.fromOffset(window.X, window.Y)
	end, keepPlace)

	local floating = make("TextButton", {
		Name = "Open",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 46, 0.35, 0),
		Size = UDim2.fromOffset(46, 46),
		Visible = prefs.Button,
		ZIndex = 11,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = gui,
	}, { corner(10), stroke("Button") })
	floating.BackgroundTransparency = 0
	icon(logo, 26, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Role = findIcon(logo) and "Accent" or nil,
		Parent = floating,
	})
	scaler(floating)
	window.Floating = floating
	local hold, travelled
	drag(floating, function(input)
		hold = Vector2.new(input.Position.X, input.Position.Y) - (floating.AbsolutePosition + floating.AbsoluteSize / 2)
		travelled = 0
		return true
	end, function(input)
		local goal = Vector2.new(input.Position.X, input.Position.Y) - hold - layer.AbsolutePosition
		travelled += (goal - (floating.AbsolutePosition + floating.AbsoluteSize / 2 - layer.AbsolutePosition)).Magnitude
		floating.Position = UDim2.fromOffset(goal.X, goal.Y)
	end)
	floating.Activated:Connect(function()
		if (travelled or 0) < 12 then
			window:Toggle()
		end
	end)

	table.insert(self.Windows, window)
	window:SetGame(options.Game or "")
	window:FitSide(true)
	window:FitColumns()
	if options.Player then
		window:SetPlayer(options.Player)
	end
	if options.Settings ~= false then
		window:BuildSettings()
	end
	window:SetGlass(prefs.Glass)
	if not listeningStarted then
		listeningStarted = true
		listen()
	end
	if prefs.Snow then
		window:SetSnow(true)
	end
	window:DrawHud()
	if options.Open ~= false then
		window:SetOpen(true)
	end
	return window
end

local PINNABLE = {
	Toggle = true,
	Slider = true,
	Dropdown = true,
	Input = true,
	ColorPicker = true,
	Choice = true,
}

function Window:BuildHalo()
	local root = self.Root
	local function halo(object, goal)
		if object then
			object.Transparency = 1
			object.Parent = root
			self.Halo[object] = goal
		end
	end
	halo(shadow(56, 1, 20), 0.3)
	halo(shadow(80, 1, 0, "Accent"), 0.86)

	root.MouseEnter:Connect(function()
		self.Inside = true
	end)
	root.MouseLeave:Connect(function()
		self.Inside = false
		self:Light(nil)
	end)
	if not hasShapes then
		return
	end
	self.Shine = stroke("Accent", 1, 2)
	self.ShineGradient = effect("UIGradient", {
		Type = shapes.Conical,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.62, 1),
			NumberSequenceKeypoint.new(0.97, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
	})
	self.ShineGradient.Parent = self.Shine
	self.Shine.Parent = root

	self.SpotGradient = radial(0.86, 1, 0.85)
	self.Spot = make("Frame", {
		Name = "Spot",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Paint = { BackgroundColor3 = "Accent" },
	}, { corner(4), self.SpotGradient })
	self.RimGradient = radial(0.25, 1, 0.9)
	self.Rim = stroke("Accent", 1)
	self.RimGradient.Parent = self.Rim
end

function Window:Sweep()
	local shine = self.Shine
	if not shine or flat() or not Library.Animations then
		return
	end
	self.ShineGradient.Rotation = -120
	shine.Transparency = 0
	tween(self.ShineGradient, 1.5, { Rotation = 260 }, Quad, InOut)
	after(0.95, function()
		tween(shine, 0.55, { Transparency = 1 }, Quad)
	end)
end

function Window:Light(card)
	if not self.Spot or (card and flat()) then
		card = nil
	end
	if self.Lit == card then
		return
	end
	self.Lit = card
	if card then
		self.Spot.Parent = card.Frame
		self.Rim.Parent = card.Frame
	end
	tween(self.Spot, 0.22, { BackgroundTransparency = card and 0 or 1 }, Quad)
	tween(self.Rim, 0.22, { Transparency = card and 0 or 1 }, Quad)
end

function Window:DropLight(card)
	if self.Lit == card then
		self.Lit = nil
	end
	if self.Spot and self.Spot.Parent == card.Frame then
		self.Spot.Parent = nil
		self.Rim.Parent = nil
	end
end

function Window:MoveLight(position)
	local card = self.Lit
	if not card then
		return
	end
	local at, size = card.Frame.AbsolutePosition, card.Frame.AbsoluteSize
	if size.X > 0 and size.Y > 0 then
		local offset = Vector2.new((position.X - at.X) / size.X - 0.5, (position.Y - at.Y) / size.Y - 0.5)
		self.SpotGradient.Offset = offset
		self.RimGradient.Offset = offset
	end
end

local function timeLeft(value)
	if type(value) ~= "number" then
		return value and tostring(value) or nil
	end
	local left = value - os.time()
	if left <= 0 then
		return "Expired"
	elseif left >= 86400 then
		return `{math.floor(left / 86400)}d left`
	elseif left >= 3600 then
		return `{math.floor(left / 3600)}h left`
	end
	return `{math.max(1, math.floor(left / 60))}m left`
end

function Window:SideSize()
	if self.Top then
		return UDim2.new(1, -(SLIM + GAP) * (self.Player and 2 or 1) - GAP * 2, 0, TOP)
	end
	local card = self.Player and CARD + GAP or 0
	return UDim2.new(0, self.Side, 1, -(TOP + GAP) - (GAP + TOP + GAP) - card)
end

function Window:DrawFace(parent, size, position)
	local frame = make("Frame", {
		Name = "Face",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = position,
		Size = UDim2.fromOffset(size, size),
		Paint = { BackgroundColor3 = "Button" },
		Parent = parent,
	}, { pill(), stroke("Accent", 0.45) })
	if self.Prefs.HideName then
		icon("user", math.floor(size * 0.6), {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Role = "SubText",
			Parent = frame,
		})
		return
	end
	local id = Players.LocalPlayer.UserId
	make("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		Image = assetImage(self.Player.Image) or `rbxthumb://type=AvatarHeadShot&id={id}&w=150&h=150`,
		Parent = frame,
	}, { pill() })
end

function Window:PlayerNames()
	if self.Prefs.HideName then
		return "Hidden", "@hidden"
	end
	local me = Players.LocalPlayer
	return self.Player.Name or me.DisplayName, `@{me.Name}`
end

function Window:LightCard(on)
	if self.CardArrow then
		tween(self.CardArrow, on and 0.15 or 0.25, { ImageTransparency = on and 0.1 or 0.55 })
	end
end

function Window:DrawCard()
	local player, card = self.Player, self.Card
	card.Visible = player ~= nil
	self.CardArrow, self.CardTime = nil, nil
	for _, child in card:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	if not player then
		return
	end
	if self.Compact then
		self:DrawFace(card, 26, UDim2.fromScale(0.5, 0.5))
		return
	end
	self:DrawFace(card, 30, UDim2.new(0, 22, 0.5, 0))
	make("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(45, 4),
		Size = UDim2.new(1, -68, 0, 19),
		FontFace = BOLD,
		Text = self:PlayerNames(),
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Paint = { TextColor3 = "Text" },
		Parent = card,
	})
	local line = make("Frame", {
		Name = "Line",
		Position = UDim2.fromOffset(45, 22),
		Size = UDim2.new(1, -68, 0, 17),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = card,
	}, { list(6, Enum.FillDirection.Horizontal, Enum.VerticalAlignment.Center) })
	make("TextLabel", {
		Name = "Plan",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		FontFace = SEMIBOLD,
		LayoutOrder = 1,
		Text = tostring(player.Plan),
		TextSize = 15,
		Paint = { TextColor3 = "Accent" },
		Parent = line,
	})
	local left = timeLeft(player.Expires)
	if left then
		self.CardTime = make("TextLabel", {
			Name = "Expires",
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			LayoutOrder = 2,
			Text = left,
			TextSize = 15,
			Paint = { TextColor3 = left == "Expired" and "Danger" or "SubText" },
			Parent = line,
		})
	end
	self.CardArrow = icon("chevron-up", 16, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Transparency = 0.55,
		Parent = card,
	})
end

function Window:SetPlayer(options)
	if options then
		local player = self.Player or { Plan = "Free" }
		for key, value in type(options) == "table" and options or {} do
			player[key] = value
		end
		self.Player = player
	else
		self.Player = nil
	end
	self:DrawCard()
	self.Sidebar.Size = self:SideSize()
	if self.Player and not self.CardClock then
		self.CardClock = true
		task.spawn(function()
			while not Library.Unloaded do
				local label = self.CardTime
				local left = self.Player and timeLeft(self.Player.Expires)
				if label and left and label.Text ~= left then
					label.Text = left
					role(label, "TextColor3", left == "Expired" and "Danger" or "SubText")
				end
				task.wait(5)
			end
		end)
	end
	return self
end

function Window:SetNameHidden(hidden)
	self.Prefs.HideName = hidden and true or false
	self:DrawCard()
	self:SavePrefs()
	return self
end

function Window:OpenProfile()
	local player = self.Player
	if not player then
		return self
	end
	local hidden = self.Prefs.HideName
	local id = tostring(Players.LocalPlayer.UserId)
	local left = timeLeft(player.Expires)
	local rows = { { "Plan", tostring(player.Plan), "Accent" } }
	if left then
		table.insert(rows, { "Expires", left, left == "Expired" and "Danger" or "Text" })
	end
	table.insert(rows, { "User ID", hidden and "Hidden" or id })
	for _, detail in player.Details or {} do
		local value = detail[2]
		if type(value) == "function" then
			local ok, result = pcall(value)
			value = ok and result or ""
		end
		table.insert(rows, { tostring(detail[1]), tostring(value) })
	end
	local actions = table.clone(player.Actions or {})
	table.insert(actions, {
		Text = hidden and "Show my name" or "Hide my name",
		Icon = hidden and "eye" or "eye-off",
		Callback = function()
			self:SetNameHidden(not hidden)
		end,
	})
	table.insert(actions, {
		Text = "Copy user ID",
		Icon = "copy",
		Callback = function()
			copy(id)
		end,
	})

	local anchor = self.Compact and self.Card.AbsolutePosition or self.Card
	local body = openPopover(anchor, SIDE, 64 + #rows * 24 + #actions * 28 + 12, nil, "up")
	self:DrawFace(body, 40, UDim2.fromOffset(30, 32))
	local name, user = self:PlayerNames()
	for index, text in { name, user } do
		make("TextLabel", {
			Position = UDim2.fromOffset(59, index == 1 and 13 or 32),
			Size = UDim2.new(1, -67, 0, 19),
			FontFace = index == 1 and BOLD or REGULAR,
			Text = text,
			TextSize = index == 1 and 17 or 15,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			Paint = { TextColor3 = index == 1 and "Text" or "SubText" },
			Parent = body,
		})
	end
	local y = 62
	for _, entry in rows do
		make("TextLabel", {
			Position = UDim2.fromOffset(11, y),
			Size = UDim2.new(0.42, -11, 0, 24),
			Text = entry[1],
			TextSize = 16,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			Paint = { TextColor3 = "SubText" },
			Parent = body,
		})
		make("TextLabel", {
			Position = UDim2.new(0.42, 4, 0, y),
			Size = UDim2.new(0.58, -15, 0, 24),
			FontFace = SEMIBOLD,
			Text = entry[2],
			TextSize = 16,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Right,
			Paint = { TextColor3 = entry[3] or "Text" },
			Parent = body,
		})
		y += 24
	end
	y += 6
	for _, entry in actions do
		menuRow(body, y, entry)
		y += 28
	end
	return self
end

function Window:FitSide(instant)
	local top = SHAPES[self.Shape].Top or false
	local narrow = top or self.Width < 640
	local compact = narrow or self.Prefs.Compact
	if self.SideButton then
		self.SideButton.Visible = not narrow
		self.SideIcon.Visible = not narrow
	end
	if compact == self.Compact and top == self.Top and not instant then
		return self
	end
	self.Compact, self.Top = compact, top
	self.Side = top and -GAP or compact and SLIM or SIDE
	hideTip()
	local function move(object, goal)
		if instant then
			for property, value in goal do
				object[property] = value
			end
		else
			tween(object, 0.35, goal)
		end
	end
	local bar = top and TOP + GAP or 0
	local pages = {
		Position = UDim2.fromOffset(self.Side + GAP * 2, TOP + GAP + bar),
		Size = UDim2.new(1, -self.Side - GAP * 3, 1, -TOP - GAP * 2 - bar),
	}
	move(self.Sidebar, { Size = self:SideSize() })
	move(self.Card, {
		Position = top and UDim2.new(1, -(SLIM + GAP) * 2, 0, TOP + GAP + TOP) or UDim2.new(0, GAP, 1, -GAP - TOP - GAP),
		Size = UDim2.fromOffset(top and SLIM or self.Side, top and TOP or CARD),
	})
	self:DrawCard()
	move(self.Footer, {
		Position = top and UDim2.new(1, -SLIM - GAP, 0, TOP + GAP + TOP) or UDim2.new(0, GAP, 1, -GAP),
		Size = UDim2.fromOffset(top and SLIM or self.Side, TOP),
	})
	move(self.Pages, pages)
	move(self.PageCover, pages)
	self.Results.Position = UDim2.fromOffset(self.Side + GAP * 2, TOP + GAP)
	setIcon(self.SideIcon, compact and "panel-left-open" or "panel-left-close")
	self:LayoutSidebar()
	for _, element in self.Linked do
		element:LayoutLinks()
	end
	return self
end

function Window:SetCompact(compact)
	self.Prefs.Compact = compact and true or false
	self:FitSide()
	self:SavePrefs()
	if self.CompactToggle and self.CompactToggle.Value ~= self.Prefs.Compact then
		self.CompactToggle:Set(self.Prefs.Compact, true)
	end
	return self
end

function Window:SetGlass(glass)
	glass = glass and true or false
	self.Glass = glass
	if glass and not self.Blur then
		self.Blur = effect("UIBlur", {})
		if self.Blur then
			self.Blur.Parent = self.Root
		end
	end
	if self.Blur then
		self.Blur.Enabled = glass
	end
	for _, panel in { self.Topbar, self.Sidebar, self.Card, self.Footer, self.Pages } do
		tween(panel, 0.3, { BackgroundTransparency = glass and 0.4 or 0 })
	end
	if self.Open then
		tween(self.Root, 0.3, { BackgroundTransparency = glass and 0.3 or 0 })
	end
	return self
end

function Window:Remember(element, value)
	if not self.Ready or self.Undoing then
		return
	end
	element = element.Source or element
	if not element.Flag then
		return
	end
	local now = os.clock()
	local last = self.Past[#self.Past]
	if last and last.Element == element and now - last.Time < 1 then
		last.Time = now
		return
	end
	if value == nil then
		value = element:Save()
	end
	table.insert(self.Past, { Element = element, Value = value, Time = now })
	if #self.Past > 80 then
		table.remove(self.Past, 1)
	end
	table.clear(self.Future)
end

function Window:Step(from, into, word)
	while #from > 0 do
		local step = table.remove(from)
		local element = step.Element
		local current = element:Save()
		if Library.Flags[element.Flag] == element and not same(current, step.Value) then
			table.insert(into, { Element = element, Value = current, Time = 0 })
			self.Undoing = true
			element:Load(step.Value)
			self.Undoing = false
			Library:Notify({
				Title = word,
				Text = element.Title,
				Icon = word == "Undone" and "undo-2" or "redo-2",
				Time = 2,
			})
			return true
		end
	end
	return false
end

function Window:Undo()
	self:Step(self.Past, self.Future, "Undone")
	return self
end

function Window:Redo()
	self:Step(self.Future, self.Past, "Redone")
	return self
end

function Window:Shortcut(name)
	local held = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
		or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
	if not held then
		return false
	end
	if name == "K" then
		task.defer(self.SearchBox.CaptureFocus, self.SearchBox)
		return true
	end
	if not self.Inside then
		return false
	end
	if name == "Z" then
		self:Undo()
	elseif name == "Y" then
		self:Redo()
	elseif name == "B" and self.Width >= 640 then
		self:SetCompact(not self.Prefs.Compact)
	else
		return false
	end
	return true
end

function Window:OpenMenu(element, at)
	element = element.Source or element
	if element.Disabled then
		return
	end
	hideTip()
	local entries = {}
	local function add(text, picture, callback, extra)
		local entry = extra or {}
		entry.Text, entry.Icon, entry.Callback = text, picture, callback
		table.insert(entries, entry)
	end
	local key = element.Kind == "Keybind" and element or element.Keybind
	if element.Kind == "Toggle" and not key then
		add("Set Key", "keyboard", function()
			local made = element:AddKey()
			task.defer(made.Listen, made)
		end)
	end
	if key and not key.FixedMode then
		for _, mode in MODES do
			local chosen = key.Mode == mode
			add(`Mode: {mode}`, chosen and "circle-check" or "circle", function()
				key:SetMode(mode)
			end, { Chosen = chosen })
		end
	end
	if element.Keybind and element.Keybind.Added then
		add("Remove Key", "trash-2", function()
			element:RemoveKey()
		end)
	end
	if element.Set and element.Default ~= nil and not same(element.Default, element.Value) then
		add("Reset", "rotate-ccw", function()
			self:Remember(element)
			element:Reset()
		end)
	end
	if element.Flag and PINNABLE[element.Kind] and self.Pinning then
		local index = table.find(self.Prefs.Pins, element.Flag)
		add(index and "Unpin" or "Pin", index and "pin-off" or "pin", function()
			self:SetPinned(element.Flag, not index)
		end)
	end
	if element.Flag and self.ShowFlags then
		add("Copy Flag", "copy", function()
			copy(element.Flag)
		end)
	end
	if #entries > 0 then
		openMenu(Vector2.new(at.X, at.Y), entries)
	end
end

function Window:SetPinned(flag, pinned)
	local pins = self.Prefs.Pins
	local index = table.find(pins, flag)
	if pinned and not index then
		table.insert(pins, flag)
	elseif not pinned and index then
		table.remove(pins, index)
	end
	self:DrawPins()
	self:SavePrefs()
	return self
end

function Window:MakeMirror(source)
	local options = table.clone(source.Options)
	for _, name in { "Flag", "Keybind", "ShowWhen", "OnEnter", "Players", "Disabled", "Visible", "Tooltip" } do
		options[name] = nil
	end
	local tab = source.Tab
	options.Title = source.Title
	options.Description = tab.Parent and `{tab.Parent.Title} / {tab.Title}` or tab.Title
	options.Values = source.Values
	options.Min, options.Max, options.Step = source.Min, source.Max, source.Step
	options.Default = source.Value
	options.Alpha = source.HasAlpha and source.Alpha or nil
	local mirror
	options.Callback = function()
		source:Load(mirror:Save())
	end
	mirror = self.PinSection[`Add{source.Kind}`](self.PinSection, options)
	mirror.Source = source
	source.Mirror = mirror
	mirror:SetDisabled(source.Disabled)
end

function Window:DrawPins()
	local pins = self.Prefs.Pins
	if not self.Pinning then
		return
	end
	if not self.PinTab then
		if #pins == 0 then
			return
		end
		self.PinTab = self:MakeTab({ Title = "Pinned", Icon = "pin", First = true })
		self.PinSection = self.PinTab:AddSection("Pinned")
	end
	for _, element in table.clone(self.Elements) do
		if element.Source and not table.find(pins, element.Source.Flag) then
			element:Destroy()
		end
	end
	local count = 0
	for _, flag in pins do
		local source = Library.Flags[flag]
		if source and source.Window == self and PINNABLE[source.Kind] then
			count += 1
			if not source.Mirror then
				self:MakeMirror(source)
			end
		end
	end
	self.PinTab:SetVisible(count > 0)
end

function Window:BuildLooks(tab)
	local prefs = self.Prefs
	local look = tab:AddSection("Look")
	self.ShapeDropdown = look:AddDropdown({
		Title = "Window Shape",
		Description = "Classic has one column, Wide has two, Tabs moves the pages to the top, Slim is small.",
		Values = { "Classic", "Wide", "Tabs", "Slim" },
		Default = prefs.Shape,
		Callback = function(name)
			if name and name ~= self.Shape then
				self:SetShape(name)
			end
		end,
	})
	look:AddToggle({
		Title = "Glow and Shadows",
		Description = "Soft light on cards, accents and around the window. Some themes stay flat on purpose.",
		Default = prefs.Effects,
		Callback = function(on)
			prefs.Effects = on
			Library.Effects = on
			self:Light(nil)
			Library:Repaint()
			self:PlaceMarker()
			self:SavePrefs()
		end,
	})
	look:AddToggle({
		Title = "Glass",
		Description = "Lets the game show through the window, blurred.",
		Default = prefs.Glass,
		Callback = function(on)
			prefs.Glass = on
			self:SetGlass(on)
			self:SavePrefs()
		end,
	})
	self.CompactToggle = look:AddToggle({
		Title = "Compact Sidebar",
		Description = "Shows only the icons. Turns itself on when the window gets narrow.",
		Default = prefs.Compact,
		Callback = function(on)
			if prefs.Compact ~= on then
				self:SetCompact(on)
			end
		end,
	})
	self.SnowToggle = look:AddToggle({
		Title = "Snow",
		Description = "Lets it snow inside the window. The snowflake at the top does the same.",
		Default = prefs.Snow,
		Callback = function(on)
			prefs.Snow = on
			self:SetSnow(on)
			self:SavePrefs()
		end,
	})
	local screen = tab:AddSection("On Screen")
	self.ScreenSection = screen
	screen:AddToggle({
		Title = "Info Bar",
		Description = "Frame rate, ping and time. Drag it wherever you like.",
		Default = prefs.Watermark,
		Callback = function(on)
			prefs.Watermark = on
			self:DrawHud()
			self:SavePrefs()
		end,
	})
	screen:AddToggle({
		Title = "Key List",
		Description = "Shows your keys and lights up the ones that are on.",
		Default = prefs.KeyList,
		Callback = function(on)
			prefs.KeyList = on
			self:DrawHud()
			self:SavePrefs()
		end,
	})
end

function Window:HudPanel(name, size, place)
	local prefs = self.Prefs
	local saved = type(prefs[name]) == "table" and tonumber(prefs[name][1]) and tonumber(prefs[name][2]) and prefs[name]
		or place
	local screen = viewport()
	local x = math.clamp(saved[1], 0, math.max(0, screen.X - 190 * Library.Scale))
	local y = math.clamp(saved[2], 0, math.max(0, screen.Y - 34 * Library.Scale))
	local frame = make("Frame", {
		Name = name,
		Position = UDim2.fromOffset(x, y),
		Size = size,
		Active = true,
		Visible = false,
		ZIndex = 5,
		Paint = { BackgroundColor3 = "Panel" },
		Parent = gui,
	}, { corner(6), stroke("Button"), shadow(24, 0.45, 6) })
	scaler(frame)
	local grab
	drag(frame, function(input)
		grab = Vector2.new(input.Position.X, input.Position.Y) - frame.AbsolutePosition
		return true
	end, function(input)
		local screen = layer.AbsoluteSize
		local goal = Vector2.new(input.Position.X, input.Position.Y) - grab - layer.AbsolutePosition
		local x = math.clamp(goal.X, 0, math.max(0, screen.X - frame.AbsoluteSize.X))
		local y = math.clamp(goal.Y, 0, math.max(0, screen.Y - frame.AbsoluteSize.Y))
		frame.Position = UDim2.fromOffset(x, y)
		prefs[name] = { x, y }
	end, function()
		self:SavePrefs()
	end)
	return frame
end

function Window:DrawHud()
	local prefs = self.Prefs
	if prefs.Watermark and not self.InfoBar then
		local frame = self:HudPanel("InfoPlace", UDim2.fromOffset(0, 28), { 16, 70 })
		frame.AutomaticSize = Enum.AutomaticSize.X
		self.InfoLabel = make("TextLabel", {
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			FontFace = SEMIBOLD,
			RichText = true,
			TextSize = 16,
			Paint = { TextColor3 = "Text" },
			Parent = frame,
		}, { padding(0, 12, 0, 12) })
		self.InfoBar = frame
	end
	if prefs.KeyList and not self.KeyPanel then
		local frame = self:HudPanel("KeyPlace", UDim2.fromOffset(190, 34), { 16, 108 })
		make("TextLabel", {
			Position = UDim2.fromOffset(11, 0),
			Size = UDim2.new(1, -22, 0, 30),
			FontFace = BOLD,
			Text = "Keys",
			TextXAlignment = Enum.TextXAlignment.Left,
			Paint = { TextColor3 = "Heading" },
			Parent = frame,
		})
		self.KeyRows = {}
		self.KeyPanel = frame
	end
	if self.InfoBar then
		self.InfoBar.Visible = prefs.Watermark
	end
	if self.KeyPanel then
		self.KeyPanel.Visible = prefs.KeyList
	end
	self.HudTime = 1
end

local function ping()
	local ok, value = pcall(function()
		return service("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
	end)
	return ok and math.round(value) or 0
end

function Window:StepHud(delta)
	local prefs = self.Prefs
	if not (prefs.Watermark and self.InfoBar) and not (prefs.KeyList and self.KeyPanel) then
		return
	end
	self.HudTime = (self.HudTime or 0) + delta
	self.HudFrames = (self.HudFrames or 0) + 1
	if self.HudTime < 0.3 then
		return
	end
	local rate = math.round(self.HudFrames / self.HudTime)
	self.HudTime, self.HudFrames = 0, 0
	if prefs.Watermark then
		local line = `<font transparency="0.7">  |  </font>`
		local parts = { colored(escape(self.Title), "Accent"), `{rate} fps`, `{ping()} ms`, os.date("%H:%M:%S") }
		self.InfoLabel.Text = table.concat(parts, line)
	end
	if prefs.KeyList then
		local count = 0
		for _, key in self.Keys do
			if key.Value and not key.FixedMode and not (key.Disabled or key.Owner and key.Owner.Disabled) then
				count += 1
				local row = self.KeyRows[count]
				if not row then
					row = {}
					row.Frame = make("Frame", {
						Position = UDim2.fromOffset(11, 30 + (count - 1) * 22),
						Size = UDim2.new(1, -22, 0, 20),
						BackgroundTransparency = 1,
						Parent = self.KeyPanel,
					})
					row.Name = make("TextLabel", {
						Size = UDim2.new(1, -62, 1, 0),
						TextSize = 16,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						Paint = { TextColor3 = "SubText" },
						Parent = row.Frame,
					})
					row.Key = make("TextLabel", {
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.fromScale(1, 0),
						Size = UDim2.new(0, 60, 1, 0),
						TextSize = 15,
						TextXAlignment = Enum.TextXAlignment.Right,
						Paint = { TextColor3 = "SubText" },
						Parent = row.Frame,
					})
					self.KeyRows[count] = row
				end
				local on = key.Active or key.Owner ~= nil and key.Owner.Value == true
				row.Frame.Visible = true
				row.Name.Text = key.Owner and key.Owner.Title or key.Title
				row.Key.Text = keyText(key.Value)
				if row.On ~= on then
					row.On = on
					role(row.Name, "TextColor3", on and "Text" or "SubText", 0.2)
					role(row.Key, "TextColor3", on and "Accent" or "SubText", 0.2)
				end
			end
		end
		for index = count + 1, #self.KeyRows do
			self.KeyRows[index].Frame.Visible = false
		end
		self.KeyPanel.Size = UDim2.fromOffset(190, 34 + count * 22)
	end
end

local Panel = {}
Panel.__index = Panel

local PanelCard = {}
PanelCard.__index = PanelCard

local PanelItem = {}
PanelItem.__index = PanelItem

local HEAD = 50

local function panelText(parent, properties)
	properties.TextXAlignment = properties.TextXAlignment or Enum.TextXAlignment.Left
	properties.TextTruncate = Enum.TextTruncate.AtEnd
	properties.Paint = properties.Paint or { TextColor3 = "Text" }
	properties.Parent = parent
	return make("TextLabel", properties)
end

local function panelTile(parent, picture, size, position, color)
	local tile = make("Frame", {
		Name = "Icon",
		Position = position,
		Size = UDim2.fromOffset(size, size),
		Paint = { BackgroundColor3 = "Button" },
		Parent = parent,
	}, { corner(6) })
	icon(picture, math.floor(size * 0.62), {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Role = color or "Text",
		Parent = tile,
	})
	return tile
end

local function panelTag(parent, properties)
	properties.AutomaticSize = Enum.AutomaticSize.X
	properties.Size = UDim2.fromOffset(0, 19)
	properties.FontFace = BOLD
	properties.TextSize = 13
	properties.Paint = { BackgroundColor3 = "Accent", TextColor3 = "Background" }
	properties.Parent = parent
	local tag = make("TextLabel", properties, { corner(5), padding(0, 8, 0, 8) })
	tag.BackgroundTransparency = 0
	return tag
end

local function drawTag(tag, text, color)
	tag.Visible = text ~= nil and text ~= ""
	tag.Text = tostring(text or "")
	if color then
		role(tag, "BackgroundColor3", color)
	end
end

function Window:AddPanel(title, options)
	options = titled(title, options)
	local prefs = self.Prefs
	local key = `Panel {options.Title or "Panel"}`
	local saved = type(prefs[key]) == "table" and prefs[key] or {}
	local width = options.Width or 300
	local panel = setmetatable({
		Window = self,
		Options = options,
		Key = key,
		Width = width,
		Height = HEAD,
		Cards = {},
		Shown = options.Visible ~= false,
		Open = saved.Open == nil and options.Open ~= false or saved.Open == true,
		X = tonumber(saved.X),
		Y = tonumber(saved.Y),
	}, Panel)

	local frame = make("Frame", {
		Name = key,
		Size = UDim2.fromOffset(width, HEAD),
		Active = true,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 4,
		Paint = { BackgroundColor3 = "Background" },
		Parent = gui,
	}, { corner(9), stroke("Button", 0.3), shadow(30, 0.4, 8) })
	frame.BackgroundTransparency = 0.04
	scaler(frame)
	panel.Frame = frame

	local head = make("TextButton", {
		Name = "Head",
		Size = UDim2.new(1, 0, 0, HEAD),
		Parent = frame,
	})
	panelTile(head, options.Icon or "snowflake", 30, UDim2.fromOffset(11, 10), "Accent")
	panel.TitleLabel = panelText(head, {
		Position = UDim2.fromOffset(51, 7),
		Size = UDim2.new(1, -88, 0, 19),
		FontFace = BOLD,
		TextSize = 18,
		Text = options.Title or "Panel",
	})
	panel.Dot = make("Frame", {
		Position = UDim2.fromOffset(52, 32),
		Size = UDim2.fromOffset(6, 6),
		Paint = { BackgroundColor3 = "SubText" },
		Parent = head,
	}, { pill() })
	panel.StatusLabel = panelText(head, {
		Position = UDim2.fromOffset(64, 26),
		Size = UDim2.new(1, -101, 0, 17),
		TextSize = 15,
		Paint = { TextColor3 = "SubText" },
	})
	panel.Arrow = icon("chevron-up", 17, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -20, 0, 25),
		Transparency = 0.35,
		Parent = head,
	})
	panel.Arrow.Rotation = panel.Open and 0 or 180

	panel.Scroll = make("ScrollingFrame", {
		Name = "Cards",
		Position = UDim2.fromOffset(0, HEAD),
		Size = UDim2.new(1, 0, 1, -HEAD),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		ScrollBarThickness = 2,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		Paint = { ScrollBarImageColor3 = "Scroll" },
		Parent = frame,
	})
	quiet(panel.Scroll)

	hover(head, function()
		tween(panel.Arrow, 0.15, { ImageTransparency = 0 })
	end, function()
		tween(panel.Arrow, 0.25, { ImageTransparency = 0.35 })
	end)
	local grab, pressed, moved
	drag(head, function(input)
		pressed, moved = input.Position, false
		grab = Vector2.new(input.Position.X, input.Position.Y) - frame.AbsolutePosition
		return true
	end, function(input)
		if not moved and (input.Position - pressed).Magnitude < 6 then
			return
		end
		moved = true
		local goal = Vector2.new(input.Position.X, input.Position.Y) - grab - layer.AbsolutePosition
		panel.X, panel.Y = goal.X, goal.Y
		panel:Place()
	end, function()
		if moved then
			panel:Layout()
			panel:Remember()
		end
	end)
	head.Activated:Connect(function()
		if not moved then
			panel:SetOpen(not panel.Open)
		end
	end)

	table.insert(self.Panels, panel)
	if #self.Panels == 1 and self.ScreenSection then
		self.ScreenSection:AddToggle({
			Title = "Live Panels",
			Description = "The panels at the sides of the screen. They stay up while this window is hidden.",
			Default = prefs.LivePanels ~= false,
			Callback = function(on)
				prefs.LivePanels = on
				for _, other in self.Panels do
					other:Draw()
				end
				self:SavePrefs()
			end,
		})
	end
	panel:SetStatus(options.Status or "")
	panel:Layout()
	panel:Draw()
	return panel
end

function Panel:Remember()
	self.Window.Prefs[self.Key] = { X = self.X, Y = self.Y, Open = self.Open }
	self.Window:SavePrefs()
end

function Panel:Place()
	local screen = viewport()
	local scale = Library.Scale
	local width = self.Width * scale
	local x = self.X or (self.Options.Side == "Right" and screen.X - width - 14 or 14)
	local y = self.Y or self.Options.Y or 104
	x = math.clamp(x, 0, math.max(0, screen.X - width))
	y = math.clamp(y, 0, math.max(0, screen.Y - HEAD * scale))
	self.Frame.Position = UDim2.fromOffset(math.round(x), math.round(y))
	return math.max(HEAD, (screen.Y - y - 14) / scale)
end

function Panel:Layout(smooth)
	local y = 0
	for _, card in self.Cards do
		if card.Shown then
			card:Place(y)
			y += card.Height + 6
		end
	end
	self.Scroll.CanvasSize = UDim2.fromOffset(0, y + 2)
	local room = self:Place()
	local height = self.Open and y > 0 and math.min(HEAD + y + 2, room) or HEAD
	local goal = { Size = UDim2.fromOffset(self.Width, height) }
	if smooth or height ~= self.Height then
		glide(self.Frame, smooth and 0.32 or 0.2, goal)
	end
	self.Height = height
end

function Panel:Refit()
	if self.Queued then
		return
	end
	self.Queued = true
	task.defer(function()
		self.Queued = false
		if not Library.Unloaded and not self.Gone then
			self:Layout()
		end
	end)
end

function Panel:Draw()
	self.Frame.Visible = self.Shown and self.Window.Prefs.LivePanels ~= false
end

function Panel:SetVisible(visible)
	self.Shown = visible and true or false
	self:Draw()
	return self
end

function Panel:SetOpen(open)
	self.Open = open and true or false
	tween(self.Arrow, 0.3, { Rotation = self.Open and 0 or 180 })
	self:Layout(true)
	self:Remember()
	return self
end

function Panel:SetTitle(text)
	self.TitleLabel.Text = tostring(text)
	return self
end

function Panel:SetStatus(text, color)
	text = tostring(text or "")
	self.StatusLabel.Text = text
	self.Dot.Visible = text ~= ""
	self.TitleLabel.Position = UDim2.fromOffset(51, text == "" and 16 or 7)
	if color then
		role(self.Dot, "BackgroundColor3", color, 0.2)
	end
	return self
end

function Panel:Destroy()
	self.Gone = true
	local index = table.find(self.Window.Panels, self)
	if index then
		table.remove(self.Window.Panels, index)
	end
	self.Frame:Destroy()
end

function Panel:AddCard(title, picture)
	local options = type(title) == "table" and title or { Title = title, Icon = picture }
	local card = setmetatable({ Panel = self, Items = {}, Shown = true, Height = 0 }, PanelCard)
	card.Frame = make("Frame", {
		Name = options.Title or "Card",
		Paint = { BackgroundColor3 = "Section" },
		Parent = self.Scroll,
	}, { corner(7), edge(0.95) })
	card.Head = options.Title and 38 or 9
	if options.Title then
		if options.Icon then
			panelTile(card.Frame, options.Icon, 23, UDim2.fromOffset(10, 8), options.Role)
		end
		card.TitleLabel = panelText(card.Frame, {
			Position = UDim2.fromOffset(options.Icon and 42 or 11, 8),
			Size = UDim2.new(1, options.Icon and -110 or -80, 0, 23),
			FontFace = BOLD,
			TextSize = 16,
			Text = options.Title,
		})
		card.Badge = panelTag(card.Frame, {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -10, 0, 10),
		})
		drawTag(card.Badge, options.Badge, options.BadgeRole)
	end
	table.insert(self.Cards, card)
	self:Refit()
	return card
end

function PanelCard:Place(y)
	local height = self.Head
	for _, item in self.Items do
		if item.Shown then
			item.Frame.Position = UDim2.fromOffset(11, height)
			height += item.Height
		end
	end
	self.Height = height + 7
	self.Frame.Position = UDim2.fromOffset(7, y)
	self.Frame.Size = UDim2.new(1, -14, 0, self.Height)
end

function PanelCard:SetTitle(text)
	if self.TitleLabel then
		self.TitleLabel.Text = tostring(text)
	end
	return self
end

function PanelCard:SetBadge(text, color)
	if self.Badge then
		drawTag(self.Badge, text, color)
	end
	return self
end

function PanelCard:SetVisible(visible)
	self.Shown = visible and true or false
	self.Frame.Visible = self.Shown
	self.Panel:Refit()
	return self
end

function PanelCard:Destroy()
	local index = table.find(self.Panel.Cards, self)
	if index then
		table.remove(self.Panel.Cards, index)
	end
	self.Frame:Destroy()
	self.Panel:Refit()
end

function PanelItem:SetVisible(visible)
	visible = visible and true or false
	if self.Shown ~= visible then
		self.Shown = visible
		self.Frame.Visible = visible
		self.Card.Panel:Refit()
	end
	return self
end

function PanelItem:Destroy()
	local index = table.find(self.Card.Items, self)
	if index then
		table.remove(self.Card.Items, index)
	end
	self.Frame:Destroy()
	self.Card.Panel:Refit()
end

local function panelItem(card, name, height)
	local item = setmetatable({ Card = card, Height = height, Shown = true }, PanelItem)
	item.Frame = make("Frame", {
		Name = name,
		Size = UDim2.new(1, -22, 0, height),
		BackgroundTransparency = 1,
		Parent = card.Frame,
	})
	table.insert(card.Items, item)
	card.Panel:Refit()
	return item
end

local function panelPair(parent, title, size, height)
	local label = panelText(parent, {
		Size = UDim2.new(0.5, 0, 0, height),
		TextSize = size,
		Text = title or "",
	})
	local right = make("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0.75, 0, 0, height),
		BackgroundTransparency = 1,
		Parent = parent,
	}, {
		list(6, Enum.FillDirection.Horizontal, Enum.VerticalAlignment.Center, Enum.HorizontalAlignment.Right),
	})
	local function value(order, face, color)
		return make("TextLabel", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			FontFace = face,
			TextSize = size,
			LayoutOrder = order,
			Paint = { TextColor3 = color },
			Parent = right,
		})
	end
	return label, value
end

function PanelCard:AddRow(title, value, color)
	local item = panelItem(self, "Row", 22)
	local label, addValue = panelPair(item.Frame, title, 15, 20)
	local text = addValue(1, SEMIBOLD, color or "Text")
	function item:Set(new, tint)
		item.Value = new
		text.Text = tostring(new)
		if tint then
			role(text, "TextColor3", tint, 0.2)
		end
		return item
	end
	function item:SetTitle(new)
		label.Text = tostring(new)
		return item
	end
	return item:Set(value or "")
end

function PanelCard:AddBar(options)
	local small = options.Small
	local color = options.Role or "Accent"
	local item = panelItem(self, "Bar", small and 30 or 36)
	local label, addValue = panelPair(item.Frame, options.Title, small and 14 or 15, 19)
	local amount = addValue(1, small and SEMIBOLD or REGULAR, small and "Text" or "SubText")
	local percent = not small and options.Percent ~= false and addValue(2, BOLD, color) or nil
	local rail = make("Frame", {
		Position = UDim2.fromOffset(0, small and 20 or 22),
		Size = UDim2.new(1, 0, 0, small and 3 or 5),
		Paint = { BackgroundColor3 = "Button" },
		Parent = item.Frame,
	}, { pill() })
	local fill = make("Frame", {
		Size = UDim2.fromScale(0, 1),
		Paint = { BackgroundColor3 = color },
		Parent = rail,
	}, { pill(), shadow(small and 5 or 9, 0.45, 0, color) })
	local mark = options.Mark
		and make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(2, 12),
			ZIndex = 3,
			Paint = { BackgroundColor3 = "Text" },
			Parent = rail,
		})
	item.Max = options.Max or 100
	function item:Set(value, max)
		item.Value, item.Max = tonumber(value) or 0, max or item.Max
		local ratio = item.Max > 0 and math.clamp(item.Value / item.Max, 0, 1) or 0
		fill.Visible = ratio > 0
		tween(fill, 0.35, { Size = UDim2.fromScale(ratio, 1) })
		if mark then
			mark.Position = UDim2.fromScale(math.clamp(options.Mark / item.Max, 0, 1), 0.5)
		end
		if options.Format then
			local ok, text = pcall(options.Format, item.Value, item.Max)
			amount.Text = ok and tostring(text) or ""
		else
			amount.Text = `{commas(item.Value)} / {commas(item.Max)}`
		end
		amount.Visible = amount.Text ~= ""
		if percent then
			percent.Text = `{math.round(ratio * 100)}%`
		end
		return item
	end
	function item:SetTitle(new)
		label.Text = tostring(new)
		return item
	end
	function item:SetRole(new)
		role(fill, "BackgroundColor3", new, 0.2)
		for _, child in fill:GetChildren() do
			if child:GetAttribute("Color") then
				role(child, "Color", new)
			end
		end
		if percent then
			role(percent, "TextColor3", new, 0.2)
		end
		return item
	end
	return item:Set(options.Value or 0)
end

function PanelCard:AddTarget(options)
	local item = panelItem(self, "Target", 70)
	local border = stroke(options.Role or "Accent", 0.35)
	local tile = make("Frame", {
		Size = UDim2.fromOffset(62, 62),
		Paint = { BackgroundColor3 = "Field" },
		Parent = item.Frame,
	}, { corner(8), border })
	local title = panelText(item.Frame, {
		Position = UDim2.fromOffset(73, 1),
		Size = UDim2.new(1, -73, 0, 20),
		FontFace = BOLD,
		TextSize = 17,
	})
	local text = panelText(item.Frame, {
		Position = UDim2.fromOffset(73, 21),
		Size = UDim2.new(1, -73, 0, 17),
		TextSize = 14,
		Paint = { TextColor3 = "SubText" },
	})
	local tag = panelTag(item.Frame, { Position = UDim2.fromOffset(73, 42) })
	local picture
	function item:Set(new)
		if new.Image or not picture then
			if picture then
				picture:Destroy()
			end
			local value = new.Image or "crosshair"
			local drawn = type(value) == "string" and findIcon(value)
			picture = icon(value, drawn and 34 or 62, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Role = "Accent",
				Parent = tile,
			})
			corner(8).Parent = picture
		end
		if new.Title then
			title.Text = tostring(new.Title)
		end
		if new.Text then
			text.Text = tostring(new.Text)
		end
		if new.Role then
			role(border, "Color", new.Role)
		end
		if new.Tag then
			drawTag(tag, new.Tag, new.Role)
		end
		return item
	end
	drawTag(tag, nil)
	return item:Set(options)
end

function PanelCard:AddTiles(tiles)
	local perRow = tiles.Columns or math.min(#tiles, 6)
	local rows = math.ceil(#tiles / perRow)
	local item = panelItem(self, "Tiles", rows * 45 + 1)
	item.Cells = {}
	for index, options in tiles do
		if type(index) ~= "number" then
			continue
		end
		local column, row = (index - 1) % perRow, (index - 1) // perRow
		local cell = make("Frame", {
			Position = UDim2.new(column / perRow, column * 5 / perRow, 0, row * 45 + 2),
			Size = UDim2.new(1 / perRow, -5 * (perRow - 1) / perRow, 0, 40),
			Paint = { BackgroundColor3 = "Row" },
			Parent = item.Frame,
		}, { corner(6), edge(0.92) })
		local named = options.Title and options.Title ~= ""
		local value
		if options.Icon then
			value = icon(options.Icon, named and 18 or 24, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0, named and 14 or 20),
				Role = options.Role or "Text",
				Parent = cell,
			})
		else
			value = panelText(cell, {
				Position = UDim2.fromOffset(2, named and 4 or 10),
				Size = UDim2.new(1, -4, 0, 19),
				FontFace = BOLD,
				TextSize = 17,
				Text = tostring(options.Value or "-"),
				TextXAlignment = Enum.TextXAlignment.Center,
				Paint = { TextColor3 = options.Role or "Text" },
			})
		end
		if named then
			panelText(cell, {
				Position = UDim2.fromOffset(1, 23),
				Size = UDim2.new(1, -2, 0, 13),
				TextSize = 12,
				Text = options.Title,
				TextXAlignment = Enum.TextXAlignment.Center,
				Paint = { TextColor3 = "SubText" },
			})
		end
		item.Cells[options.Key or options.Title or index] = value
	end
	function item:Set(key, value, color)
		local label = item.Cells[key]
		if label then
			if label:IsA("TextLabel") then
				label.Text = tostring(value)
			end
			if color then
				role(label, label:IsA("TextLabel") and "TextColor3" or "ImageColor3", color, 0.2)
			end
		end
		return item
	end
	return item
end

return Library
