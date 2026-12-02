--!strict
-- MacHubUI Standalone Single-File Bundle
export type ThemePalette = {
	Name: string,
	ShellBg: Color3,
	ShellTransparency: number,
	SidebarBg: Color3,
	SidebarTransparency: number,
	CardBg: Color3,
	CardHoverBg: Color3,
	CardActiveBg: Color3,
	CardTransparency: number,
	InputBg: Color3,
	Accent: Color3,
	AccentSoft: Color3,
	TextPrimary: Color3,
	TextSecondary: Color3,
	TextMuted: Color3,
	Border: Color3,
	BorderTransparency: number,
	BorderStrongTransparency: number,
	Success: Color3,
	Warning: Color3,
	Danger: Color3,
	Info: Color3,
	TrafficRed: Color3,
	TrafficYellow: Color3,
	TrafficGreen: Color3,
	ShadowColor: Color3,
}
export type ThemeInput = string | { [string]: any }
export type WindowConfig = {
	Title: string?, Subtitle: string?, Theme: ThemeInput?, HideKey: Enum.KeyCode?, PauseKey: Enum.KeyCode?,
	ShowProfile: boolean?, ProfileUserId: number?, ProfileDisplayName: string?, ProfileUsername: string?,
	Searchable: boolean?, ShowRestoreButton: boolean?, DisplayOrder: number?, Size: Vector2?, ExpandedSize: Vector2?,
	Parent: Instance?, OnPauseChanged: ((paused: boolean) -> ())?, OnClose: (() -> ())?,
}
export type TabConfig = { Title: string, Icon: string?, Badge: string? }
export type SectionConfig = { Title: string, Collapsible: boolean?, Collapsed: boolean? }
export type StatusCardConfig = { Title: string, Subtitle: string?, Badge: string?, Accent: Color3?, ShowDot: boolean?, Flag: string? }
export type ButtonStyle = "Pill" | "Card" | "Row" | "Accent" | "Danger"
export type ButtonConfig = { Title: string, Subtitle: string?, Style: ButtonStyle?, ActionText: string?, Disabled: boolean?, Callback: (() -> ())? }
export type ToggleConfig = { Title: string, Description: string?, Default: boolean?, Flag: string?, Disabled: boolean?, Callback: ((value: boolean) -> ())? }
export type SliderConfig = { Title: string, Description: string?, Min: number, Max: number, Default: number?, Step: number?, Precision: number?, Suffix: string?, Editable: boolean?, Flag: string?, Disabled: boolean?, Callback: ((value: number) -> ())? }
export type DropdownConfig = { Title: string, Description: string?, Options: { string }, Default: (string | { string })?, Multi: boolean?, Searchable: boolean?, AllowEmpty: boolean?, Flag: string?, Disabled: boolean?, Callback: ((value: any) -> ())? }
export type InputConfig = { Title: string, Description: string?, Placeholder: string?, Default: string?, NumericOnly: boolean?, MaxLength: number?, ClearTextOnFocus: boolean?, LiveUpdate: boolean?, Flag: string?, Disabled: boolean?, Callback: ((text: string, enterPressed: boolean) -> ())? }
export type KeybindMode = "Toggle" | "Hold" | "Always"
export type KeybindConfig = { Title: string, Description: string?, Default: Enum.KeyCode?, Mode: KeybindMode?, Flag: string?, Disabled: boolean?, Callback: ((activeOrKey: any) -> ())? }
export type ParagraphConfig = { Title: string?, Content: string }
export type ColorPickerConfig = { Title: string, Description: string?, Default: Color3?, Presets: { Color3 }?, Flag: string?, Disabled: boolean?, Callback: ((color: Color3) -> ())? }
export type LabelConfig = { Text: string, Accent: Color3? }
export type NotifyType = "Info" | "Success" | "Warning" | "Error"
export type NotifyConfig = { Title: string, Content: string?, Type: NotifyType?, Duration: number? }
export type ConfirmConfig = { Title: string, Content: string?, ConfirmText: string?, CancelText: string?, Danger: boolean?, OnConfirm: (() -> ())?, OnCancel: (() -> ())? }
export type StatusCardHandle = { SetTitle: (self: StatusCardHandle, title: string) -> (), SetSubtitle: (self: StatusCardHandle, subtitle: string) -> (), SetStatus: (self: StatusCardHandle, title: string, subtitle: string?) -> (), SetAccent: (self: StatusCardHandle, color: Color3) -> (), SetBadge: (self: StatusCardHandle, badge: string?) -> (), Destroy: (self: StatusCardHandle) -> () }
export type ButtonHandle = { SetText: (self: ButtonHandle, title: string, subtitle: string?) -> (), SetEnabled: (self: ButtonHandle, enabled: boolean) -> (), Fire: (self: ButtonHandle) -> (), Destroy: (self: ButtonHandle) -> () }
export type ToggleHandle = { Set: (self: ToggleHandle, value: boolean, silent: boolean?) -> (), Get: (self: ToggleHandle) -> boolean, SetEnabled: (self: ToggleHandle, enabled: boolean) -> (), OnChanged: (self: ToggleHandle, callback: (value: boolean) -> ()) -> (), Destroy: (self: ToggleHandle) -> () }
export type SliderHandle = { Set: (self: SliderHandle, value: number, silent: boolean?) -> (), Get: (self: SliderHandle) -> number, SetRange: (self: SliderHandle, minValue: number, maxValue: number) -> (), SetEnabled: (self: SliderHandle, enabled: boolean) -> (), OnChanged: (self: SliderHandle, callback: (value: number) -> ()) -> (), Destroy: (self: SliderHandle) -> () }
export type DropdownHandle = { Set: (self: DropdownHandle, value: any, silent: boolean?) -> (), Get: (self: DropdownHandle) -> any, Refresh: (self: DropdownHandle, options: { string }, keepSelection: boolean?) -> (), Open: (self: DropdownHandle) -> (), Close: (self: DropdownHandle) -> (), SetEnabled: (self: DropdownHandle, enabled: boolean) -> (), OnChanged: (self: DropdownHandle, callback: (value: any) -> ()) -> (), Destroy: (self: DropdownHandle) -> () }
export type InputHandle = { Set: (self: InputHandle, text: string, silent: boolean?) -> (), Get: (self: InputHandle) -> string, Focus: (self: InputHandle) -> (), SetEnabled: (self: InputHandle, enabled: boolean) -> (), OnChanged: (self: InputHandle, callback: (text: string) -> ()) -> (), Destroy: (self: InputHandle) -> () }
export type KeybindHandle = { Set: (self: KeybindHandle, keyCode: Enum.KeyCode?, silent: boolean?) -> (), Get: (self: KeybindHandle) -> Enum.KeyCode?, SetEnabled: (self: KeybindHandle, enabled: boolean) -> (), Destroy: (self: KeybindHandle) -> () }
export type ParagraphHandle = { Set: (self: ParagraphHandle, title: string?, content: string) -> (), SetText: (self: ParagraphHandle, content: string) -> (), Destroy: (self: ParagraphHandle) -> () }
export type ColorPickerHandle = { Set: (self: ColorPickerHandle, color: Color3, silent: boolean?) -> (), Get: (self: ColorPickerHandle) -> Color3, SetEnabled: (self: ColorPickerHandle, enabled: boolean) -> (), OnChanged: (self: ColorPickerHandle, callback: (color: Color3) -> ()) -> (), Destroy: (self: ColorPickerHandle) -> () }
export type LabelHandle = { SetText: (self: LabelHandle, text: string) -> (), SetColor: (self: LabelHandle, color: Color3?) -> (), Destroy: (self: LabelHandle) -> () }
export type ControlContainer = {
	AddStatusCard: (self: ControlContainer, config: StatusCardConfig) -> StatusCardHandle,
	AddButton: (self: ControlContainer, config: ButtonConfig) -> ButtonHandle,
	AddToggle: (self: ControlContainer, config: ToggleConfig) -> ToggleHandle,
	AddSlider: (self: ControlContainer, config: SliderConfig) -> SliderHandle,
	AddDropdown: (self: ControlContainer, config: DropdownConfig) -> DropdownHandle,
	AddInput: (self: ControlContainer, config: InputConfig) -> InputHandle,
	AddKeybind: (self: ControlContainer, config: KeybindConfig) -> KeybindHandle,
	AddParagraph: (self: ControlContainer, config: ParagraphConfig) -> ParagraphHandle,
	AddColorPicker: (self: ControlContainer, config: ColorPickerConfig) -> ColorPickerHandle,
	AddDivider: (self: ControlContainer, label: string?) -> { Destroy: (self: any) -> () },
	AddLabel: (self: ControlContainer, textOrConfig: string | LabelConfig) -> LabelHandle,
}
export type SectionHandle = ControlContainer & { SetCollapsed: (self: SectionHandle, collapsed: boolean) -> (), SetTitle: (self: SectionHandle, title: string) -> (), Destroy: (self: SectionHandle) -> () }
export type TabHandle = ControlContainer & { Name: string, AddSection: (self: TabHandle, titleOrConfig: string | SectionConfig) -> SectionHandle, SetBadge: (self: TabHandle, badge: string?) -> (), Select: (self: TabHandle) -> (), Destroy: (self: TabHandle) -> () }
export type WindowHandle = {
	Flags: { [string]: any },
	AddTab: (self: WindowHandle, config: TabConfig | string) -> TabHandle,
	SelectTab: (self: WindowHandle, nameOrTab: string | TabHandle) -> (),
	Notify: (self: WindowHandle, config: NotifyConfig) -> (),
	Confirm: (self: WindowHandle, config: ConfirmConfig) -> (),
	SetTheme: (self: WindowHandle, theme: ThemeInput) -> (),
	SetVisible: (self: WindowHandle, visible: boolean) -> (),
	Toggle: (self: WindowHandle) -> (),
	SetFolded: (self: WindowHandle, folded: boolean) -> (),
	SetExpanded: (self: WindowHandle, expanded: boolean) -> (),
	SetPaused: (self: WindowHandle, paused: boolean) -> (),
	IsPaused: (self: WindowHandle) -> boolean,
	SetTitle: (self: WindowHandle, title: string) -> (),
	SetKeybinds: (self: WindowHandle, hideKey: Enum.KeyCode?, pauseKey: Enum.KeyCode?) -> (),
	ExportConfig: (self: WindowHandle) -> { [string]: any },
	ImportConfig: (self: WindowHandle, data: { [string]: any }) -> (),
	Destroy: (self: WindowHandle) -> (),
}
local __modules: { [string]: () -> any } = {}
local __cache: { [string]: any } = {}
local function __require(name: string): any
	if __cache[name] ~= nil then return __cache[name] end
	local loader = __modules[name]
	if not loader then error("[MacHubUI] Missing bundled module: " .. tostring(name)) end
	local res = loader()
	__cache[name] = res
	return res
end
__modules["Types"] = function() return {} end
__modules["Theme"] = function()
	local GuiService = game:GetService("GuiService")
	local Types = __require("Types")
	type ThemePalette = Types.ThemePalette
	type ThemeInput = Types.ThemeInput
	local Theme = {}
	local BUILDER_SANS_ASSET = "rbxasset://fonts/families/BuilderSans.json"
	Theme.Fonts = {
		Regular = Font.new(BUILDER_SANS_ASSET, Enum.FontWeight.Regular, Enum.FontStyle.Normal),
		Medium = Font.new(BUILDER_SANS_ASSET, Enum.FontWeight.Medium, Enum.FontStyle.Normal),
		SemiBold = Font.new(BUILDER_SANS_ASSET, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
		Bold = Font.new(BUILDER_SANS_ASSET, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
		ExtraBold = Font.new(BUILDER_SANS_ASSET, Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal),
	}
	local function makePalette(overrides: { [string]: any }): ThemePalette
		local base: { [string]: any } = {
			Name = "ObsidianWarm", ShellBg = Color3.fromRGB(22, 19, 18), ShellTransparency = 0.14,
			SidebarBg = Color3.fromRGB(18, 15, 14), SidebarTransparency = 0.22,
			CardBg = Color3.fromRGB(30, 26, 24), CardHoverBg = Color3.fromRGB(40, 35, 32), CardActiveBg = Color3.fromRGB(48, 41, 37),
			CardTransparency = 0.22, InputBg = Color3.fromRGB(18, 16, 15),
			Accent = Color3.fromRGB(242, 166, 118), AccentSoft = Color3.fromRGB(92, 60, 44),
			TextPrimary = Color3.fromRGB(245, 242, 238), TextSecondary = Color3.fromRGB(168, 162, 156), TextMuted = Color3.fromRGB(130, 124, 118),
			Border = Color3.fromRGB(255, 255, 255), BorderTransparency = 0.84, BorderStrongTransparency = 0.48,
			Success = Color3.fromRGB(39, 201, 63), Warning = Color3.fromRGB(255, 189, 46), Danger = Color3.fromRGB(255, 95, 86), Info = Color3.fromRGB(96, 165, 250),
			TrafficRed = Color3.fromRGB(255, 95, 86), TrafficYellow = Color3.fromRGB(255, 189, 46), TrafficGreen = Color3.fromRGB(39, 201, 63),
			ShadowColor = Color3.fromRGB(0, 0, 0),
		}
		for k, v in pairs(overrides) do base[k] = v end
		return (base :: any) :: ThemePalette
	end
	Theme.Presets = {
		ObsidianWarm = makePalette({ Name = "ObsidianWarm" }),
		MidnightSlate = makePalette({ Name = "MidnightSlate", ShellBg = Color3.fromRGB(17, 20, 27), SidebarBg = Color3.fromRGB(14, 17, 23), CardBg = Color3.fromRGB(26, 31, 41), CardHoverBg = Color3.fromRGB(34, 40, 53), CardActiveBg = Color3.fromRGB(41, 49, 64), InputBg = Color3.fromRGB(15, 18, 25), Accent = Color3.fromRGB(96, 165, 250), AccentSoft = Color3.fromRGB(35, 62, 98), TextPrimary = Color3.fromRGB(241, 245, 249), TextSecondary = Color3.fromRGB(160, 174, 192), TextMuted = Color3.fromRGB(118, 130, 148) }),
		EmeraldGlass = makePalette({ Name = "EmeraldGlass", ShellBg = Color3.fromRGB(16, 22, 19), SidebarBg = Color3.fromRGB(13, 18, 16), CardBg = Color3.fromRGB(24, 33, 29), CardHoverBg = Color3.fromRGB(32, 43, 38), CardActiveBg = Color3.fromRGB(39, 52, 46), InputBg = Color3.fromRGB(14, 20, 17), Accent = Color3.fromRGB(52, 211, 153), AccentSoft = Color3.fromRGB(26, 78, 58), TextPrimary = Color3.fromRGB(238, 246, 242), TextSecondary = Color3.fromRGB(157, 178, 168), TextMuted = Color3.fromRGB(116, 135, 126) }),
		RoseNoir = makePalette({ Name = "RoseNoir", ShellBg = Color3.fromRGB(24, 18, 22), SidebarBg = Color3.fromRGB(19, 14, 18), CardBg = Color3.fromRGB(35, 26, 32), CardHoverBg = Color3.fromRGB(45, 34, 41), CardActiveBg = Color3.fromRGB(55, 41, 50), InputBg = Color3.fromRGB(20, 15, 19), Accent = Color3.fromRGB(244, 114, 182), AccentSoft = Color3.fromRGB(92, 40, 68), TextPrimary = Color3.fromRGB(248, 241, 245), TextSecondary = Color3.fromRGB(182, 160, 173), TextMuted = Color3.fromRGB(138, 118, 130) }),
		OceanAbyss = makePalette({ Name = "OceanAbyss", ShellBg = Color3.fromRGB(13, 21, 28), SidebarBg = Color3.fromRGB(10, 17, 23), CardBg = Color3.fromRGB(20, 32, 42), CardHoverBg = Color3.fromRGB(27, 42, 55), CardActiveBg = Color3.fromRGB(34, 52, 68), InputBg = Color3.fromRGB(12, 20, 27), Accent = Color3.fromRGB(56, 189, 248), AccentSoft = Color3.fromRGB(24, 72, 98), TextPrimary = Color3.fromRGB(240, 248, 255), TextSecondary = Color3.fromRGB(154, 180, 200), TextMuted = Color3.fromRGB(110, 136, 156) }),
		CrimsonDark = makePalette({ Name = "CrimsonDark", ShellBg = Color3.fromRGB(25, 16, 17), SidebarBg = Color3.fromRGB(20, 13, 14), CardBg = Color3.fromRGB(36, 23, 25), CardHoverBg = Color3.fromRGB(48, 30, 33), CardActiveBg = Color3.fromRGB(58, 37, 40), InputBg = Color3.fromRGB(21, 14, 15), Accent = Color3.fromRGB(248, 113, 113), AccentSoft = Color3.fromRGB(96, 36, 36), TextPrimary = Color3.fromRGB(250, 242, 242), TextSecondary = Color3.fromRGB(188, 158, 160), TextMuted = Color3.fromRGB(142, 114, 116) }),
		SunsetAmber = makePalette({ Name = "SunsetAmber", ShellBg = Color3.fromRGB(24, 19, 15), SidebarBg = Color3.fromRGB(19, 15, 12), CardBg = Color3.fromRGB(35, 28, 22), CardHoverBg = Color3.fromRGB(46, 36, 28), CardActiveBg = Color3.fromRGB(56, 44, 34), InputBg = Color3.fromRGB(20, 16, 12), Accent = Color3.fromRGB(251, 191, 36), AccentSoft = Color3.fromRGB(92, 68, 22), TextPrimary = Color3.fromRGB(252, 247, 238), TextSecondary = Color3.fromRGB(186, 172, 150), TextMuted = Color3.fromRGB(142, 128, 108) }),
		MonochromeFrost = makePalette({ Name = "MonochromeFrost", ShellBg = Color3.fromRGB(20, 20, 22), SidebarBg = Color3.fromRGB(16, 16, 18), CardBg = Color3.fromRGB(30, 30, 33), CardHoverBg = Color3.fromRGB(40, 40, 44), CardActiveBg = Color3.fromRGB(50, 50, 55), InputBg = Color3.fromRGB(17, 17, 19), Accent = Color3.fromRGB(228, 228, 231), AccentSoft = Color3.fromRGB(72, 72, 78), TextPrimary = Color3.fromRGB(250, 250, 250), TextSecondary = Color3.fromRGB(161, 161, 170), TextMuted = Color3.fromRGB(113, 113, 122) }),
	}
	function Theme.Resolve(input: ThemeInput?): ThemePalette
		if typeof(input) == "string" then return Theme.Presets[input] or Theme.Presets.ObsidianWarm
		elseif typeof(input) == "table" then
			local baseName = input.Name
			local baseTable = if typeof(baseName) == "string" and Theme.Presets[baseName] then Theme.Presets[baseName] else Theme.Presets.ObsidianWarm
			local merged: { [string]: any } = {}
			for k, v in pairs(baseTable :: any) do merged[k] = v end
			for k, v in pairs(input) do merged[k] = v end
			return (merged :: any) :: ThemePalette
		end
		return Theme.Presets.ObsidianWarm
	end
	function Theme.ComputeGlassTransparency(baseTransparency: number): number
		local ok, preferred = pcall(function() return GuiService.PreferredTransparency end)
		local pref = if ok and typeof(preferred) == "number" then math.clamp(preferred, 0, 1) else 0
		return math.clamp(baseTransparency * (1 - pref * 0.75), 0, 0.95)
	end
	type ThemeManager = { Get: (self: ThemeManager) -> ThemePalette, SetTheme: (self: ThemeManager, input: ThemeInput) -> (), OnChanged: (self: ThemeManager, listener: (palette: ThemePalette) -> ()) -> () -> (), Destroy: (self: ThemeManager) -> () }
	function Theme.CreateManager(initial: ThemeInput?): ThemeManager
		local current: ThemePalette = Theme.Resolve(initial)
		local listeners: { (palette: ThemePalette) -> () } = {}
		local function notifyAll() for _, fn in ipairs(table.clone(listeners)) do task.spawn(fn, current) end end
		local prefConn: RBXScriptConnection? = nil
		pcall(function() prefConn = GuiService:GetPropertyChangedSignal("PreferredTransparency"):Connect(notifyAll) end)
		local manager = {} :: ThemeManager
		function manager:Get(): ThemePalette return current end
		function manager:SetTheme(input: ThemeInput) current = Theme.Resolve(input) notifyAll() end
		function manager:OnChanged(listener: (palette: ThemePalette) -> ()): () -> ()
			table.insert(listeners, listener)
			return function() local idx = table.find(listeners, listener) if idx then table.remove(listeners, idx) end end
		end
		function manager:Destroy() if prefConn then prefConn:Disconnect() prefConn = nil end table.clear(listeners) end
		return manager
	end
	return Theme
end
__modules["Motion"] = function()
	local GuiService = game:GetService("GuiService")
	local TweenService = game:GetService("TweenService")
	local Motion = {}
	Motion.Tokens = {
		Instant = TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
		Fast = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		Standard = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		Reveal = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		Pop = TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		Exit = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		Fade = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	}
	local activeTweens: { [Instance]: { [string]: Tween } } = setmetatable({}, { __mode = "k" }) :: any
	function Motion.IsReducedMotion(): boolean
		local ok, val = pcall(function() return GuiService.ReducedMotionEnabled end)
		return ok and val == true
	end
	function Motion.Cancel(instance: Instance, key: string?)
		local bucket = activeTweens[instance]
		if not bucket then return end
		if key then
			local existing = bucket[key]
			if existing then existing:Cancel() bucket[key] = nil end
		else
			for k, tw in pairs(bucket) do tw:Cancel() bucket[k] = nil end
		end
	end
	function Motion.Tween(instance: Instance, tokenOrInfo: string | TweenInfo, properties: { [string]: any }, key: string?, onCompleted: ((state: Enum.PlaybackState) -> ())?): Tween?
		if not instance.Parent then
			for prop, val in pairs(properties) do pcall(function() (instance :: any)[prop] = val end) end
			if onCompleted then onCompleted(Enum.PlaybackState.Completed) end
			return nil
		end
		local tweenKey = key or "_default"
		Motion.Cancel(instance, tweenKey)
		local info = if typeof(tokenOrInfo) == "string" then (Motion.Tokens[tokenOrInfo] or Motion.Tokens.Standard) else tokenOrInfo
		if Motion.IsReducedMotion() then info = TweenInfo.new(math.min(info.Time, 0.14), Enum.EasingStyle.Linear, Enum.EasingDirection.Out) end
		local tw = TweenService:Create(instance, info, properties)
		local bucket = activeTweens[instance]
		if not bucket then bucket = {} activeTweens[instance] = bucket end
		bucket[tweenKey] = tw
		tw.Completed:Connect(function(playbackState: Enum.PlaybackState)
			local cb = activeTweens[instance]
			if cb and cb[tweenKey] == tw then cb[tweenKey] = nil end
			if onCompleted then onCompleted(playbackState) end
		end)
		tw:Play()
		return tw
	end
	function Motion.AttachPressPop(button: GuiButton, visualTarget: GuiObject, pressScale: number?)
		local existingScale = visualTarget:FindFirstChild("PressUIScale") :: UIScale?
		local uiScale = existingScale or Instance.new("UIScale")
		uiScale.Name = "PressUIScale" uiScale.Scale = 1 uiScale.Parent = visualTarget
		local targetScale = pressScale or 0.97
		button.InputBegan:Connect(function(input: InputObject)
			if not button.Active then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch or input.KeyCode == Enum.KeyCode.ButtonA or input.KeyCode == Enum.KeyCode.Return then
				if not Motion.IsReducedMotion() then Motion.Tween(uiScale, "Fast", { Scale = targetScale }, "PressPop") end
			end
		end)
		local function reset() if uiScale.Scale ~= 1 then Motion.Tween(uiScale, "Fast", { Scale = 1 }, "PressPop") end end
		button.InputEnded:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch or input.KeyCode == Enum.KeyCode.ButtonA or input.KeyCode == Enum.KeyCode.Return then reset() end
		end)
		button.MouseLeave:Connect(reset)
	end
	return Motion
end
__modules["Utils"] = function()
	local Players = game:GetService("Players")
	local Workspace = game:GetService("Workspace")
	local Utils = {}
	type CleanupList = { Add: <T>(self: CleanupList, item: T) -> T, Clean: (self: CleanupList) -> () }
	function Utils.CreateCleanup(): CleanupList
		local items: { any } = {}
		local list = {} :: CleanupList
		function list:Add<T>(item: T): T table.insert(items, item) return item end
		function list:Clean()
			for i = #items, 1, -1 do
				local item = items[i] items[i] = nil
				local t = typeof(item)
				if t == "RBXScriptConnection" then (item :: RBXScriptConnection):Disconnect()
				elseif t == "Instance" then (item :: Instance):Destroy()
				elseif t == "function" then pcall(item :: () -> ())
				elseif t == "table" and typeof((item :: any).Destroy) == "function" then pcall((item :: any).Destroy, item) end
			end
		end
		return list
	end
	function Utils.Create(className: string, props: { [string]: any }?, children: { Instance }?): any
		local inst = Instance.new(className)
		if props then for k, v in pairs(props) do if k ~= "Parent" then (inst :: any)[k] = v end end end
		if children then for _, child in ipairs(children) do child.Parent = inst end end
		if props and props.Parent then inst.Parent = props.Parent end
		return inst
	end
	function Utils.Corner(parent: Instance, radiusPx: number): UICorner
		local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, radiusPx) corner.Parent = parent return corner
	end
	function Utils.Stroke(parent: Instance, color: Color3, transparency: number, thickness: number?): UIStroke
		local stroke = Instance.new("UIStroke") stroke.Color = color stroke.Transparency = transparency stroke.Thickness = thickness or 1 stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border stroke.Parent = parent return stroke
	end
	function Utils.Padding(parent: Instance, top: number, right: number?, bottom: number?, left: number?): UIPadding
		local pad = Instance.new("UIPadding") pad.PaddingTop = UDim.new(0, top) pad.PaddingRight = UDim.new(0, right or top) pad.PaddingBottom = UDim.new(0, bottom or top) pad.PaddingLeft = UDim.new(0, left or right or top) pad.Parent = parent return pad
	end
	function Utils.ListLayout(parent: Instance, paddingPx: number, direction: Enum.FillDirection?, hAlign: Enum.HorizontalAlignment?, vAlign: Enum.VerticalAlignment?): UIListLayout
		local layout = Instance.new("UIListLayout") layout.Padding = UDim.new(0, paddingPx) layout.FillDirection = direction or Enum.FillDirection.Vertical layout.HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left layout.VerticalAlignment = vAlign or Enum.VerticalAlignment.Top layout.SortOrder = Enum.SortOrder.LayoutOrder layout.Parent = parent return layout
	end
	function Utils.RoundStep(value: number, minVal: number, maxVal: number, step: number?): number
		local clamped = math.clamp(value, minVal, maxVal)
		if not step or step <= 0 then return clamped end
		local steps = math.floor(((clamped - minVal) / step) + 0.5)
		return math.clamp(minVal + steps * step, minVal, maxVal)
	end
	function Utils.FormatNumber(value: number, precision: number?, suffix: string?): string
		local prec = precision or 0
		local formatted = if prec <= 0 then tostring(math.round(value)) else string.gsub(string.format("%." .. tostring(prec) .. "f", value), "%.?0+$", "")
		return if suffix and suffix ~= "" then formatted .. suffix else formatted
	end
	function Utils.ColorToHex(color: Color3): string
		return string.format("#%02X%02X%02X", math.clamp(math.round(color.R * 255), 0, 255), math.clamp(math.round(color.G * 255), 0, 255), math.clamp(math.round(color.B * 255), 0, 255))
	end
	function Utils.HexToColor(hex: string): Color3?
		local cleaned = string.gsub(hex, "^#", "")
		if #cleaned ~= 6 then return nil end
		local r, g, b = tonumber(string.sub(cleaned, 1, 2), 16), tonumber(string.sub(cleaned, 3, 4), 16), tonumber(string.sub(cleaned, 5, 6), 16)
		if not r or not g or not b then return nil end
		return Color3.fromRGB(r, g, b)
	end
	function Utils.AttachResponsiveScale(root: GuiObject, designWidth: number, designHeight: number, minScale: number, maxScale: number, cleanup: CleanupList): () -> number
		local uiScale = Instance.new("UIScale") uiScale.Name = "DeviceUIScale" uiScale.Parent = root
		local camConn: RBXScriptConnection? = nil
		local function recompute()
			local cam = Workspace.CurrentCamera
			if not cam or cam.ViewportSize.X <= 0 or cam.ViewportSize.Y <= 0 then uiScale.Scale = 1 return end
			local vp = cam.ViewportSize
			uiScale.Scale = math.clamp(math.min((vp.X * 0.92) / designWidth, (vp.Y * 0.88) / designHeight), minScale, maxScale)
		end
		local function bindCamera()
			if camConn then camConn:Disconnect() camConn = nil end
			local cam = Workspace.CurrentCamera
			if cam then camConn = cam:GetPropertyChangedSignal("ViewportSize"):Connect(recompute) end
			recompute()
		end
		cleanup:Add(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindCamera))
		cleanup:Add(function() if camConn then camConn:Disconnect() camConn = nil end end)
		bindCamera()
		return function(): number return uiScale.Scale end
	end
	function Utils.LoadAvatarHeadshot(imageLabel: ImageLabel, fallbackLabel: TextLabel, userId: number, displayName: string)
		local initials = string.upper(string.sub(displayName, 1, 2))
		fallbackLabel.Text = if initials ~= "" then initials else "?"
		fallbackLabel.Visible = true imageLabel.Image = ""
		if userId <= 0 then return end
		task.spawn(function()
			local ok, content, isReady = pcall(Players.GetUserThumbnailAsync, Players, userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			if ok and isReady and typeof(content) == "string" and content ~= "" and imageLabel.Parent ~= nil then
				imageLabel.Image = content fallbackLabel.Visible = false
			end
		end)
	end
	return Utils
end
__modules["Notifications"] = function()
	local GuiService = game:GetService("GuiService")
	local UserInputService = game:GetService("UserInputService")
	local Types = __require("Types")
	local Theme = __require("Theme")
	local Motion = __require("Motion")
	local Utils = __require("Utils")
	type ThemeManager = Theme.ThemeManager
	type ThemePalette = Types.ThemePalette
	type NotifyConfig = Types.NotifyConfig
	type ConfirmConfig = Types.ConfirmConfig
	local Notifications = {}
	type NotificationController = { Notify: (self: NotificationController, config: NotifyConfig) -> (), Confirm: (self: NotificationController, config: ConfirmConfig) -> (), Destroy: (self: NotificationController) -> () }
	local TYPE_BADGES: { [string]: string } = { Info = "INFO", Success = "SUCCESS", Warning = "WARN", Error = "ERROR" }
	local function getTypeColor(palette: ThemePalette, kind: string): Color3
		if kind == "Success" then return palette.Success elseif kind == "Warning" then return palette.Warning elseif kind == "Error" then return palette.Danger end
		return palette.Info
	end
	function Notifications.Create(parent: Instance, themeManager: ThemeManager, displayOrder: number?): NotificationController
		local cleanup = Utils.CreateCleanup()
		local screenGui = Utils.Create("ScreenGui", {
			Name = "MacHubUI_Notifications", ResetOnSpawn = false, ScreenInsets = Enum.ScreenInsets.None,
			SafeAreaCompatibility = Enum.SafeAreaCompatibility.None, DisplayOrder = displayOrder or 60, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = parent,
		}) :: ScreenGui
		cleanup:Add(screenGui)
		local toastScaleHost = Utils.Create("Frame", {
			Name = "ToastHost", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -18),
			Size = UDim2.fromOffset(332, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = screenGui,
		}) :: Frame
		Utils.AttachResponsiveScale(toastScaleHost, 1280, 720, 0.78, 1.05, cleanup)
		Utils.ListLayout(toastScaleHost, 10, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)
		local activeToasts: { Frame } = {}
		local MAX_TOASTS = 5
		local themeListeners: { (palette: ThemePalette) -> () } = {}
		cleanup:Add(themeManager:OnChanged(function(palette: ThemePalette) for _, fn in ipairs(table.clone(themeListeners)) do fn(palette) end end))
		local controller = {} :: NotificationController
		local function dismissToast(card: Frame, inner: Frame)
			if card:GetAttribute("Closing") then return end
			card:SetAttribute("Closing", true)
			local idx = table.find(activeToasts, card)
			if idx then table.remove(activeToasts, idx) end
			local targetPos = if Motion.IsReducedMotion() then inner.Position else UDim2.new(0, 32, 0, 0)
			Motion.Tween(inner, "Exit", { Position = targetPos, BackgroundTransparency = 1 }, "ToastOut", function(state: Enum.PlaybackState)
				if state == Enum.PlaybackState.Completed and card.Parent then card:Destroy() end
			end)
			for _, desc in ipairs(inner:GetDescendants()) do
				if desc:IsA("TextLabel") or desc:IsA("TextButton") then Motion.Tween(desc, "Exit", { TextTransparency = 1 }, "ToastFade")
				elseif desc:IsA("Frame") then Motion.Tween(desc, "Exit", { BackgroundTransparency = 1 }, "ToastFade")
				elseif desc:IsA("UIStroke") then Motion.Tween(desc, "Exit", { Transparency = 1 }, "ToastFade") end
			end
		end
		function controller:Notify(config: NotifyConfig)
			if not screenGui.Parent then return end
			while #activeToasts >= MAX_TOASTS do
				local oldest = activeToasts[1]
				if oldest then
					local oldInner = oldest:FindFirstChild("Inner") :: Frame?
					if oldInner then dismissToast(oldest, oldInner) else table.remove(activeToasts, 1) oldest:Destroy() end
				else break end
			end
			local palette = themeManager:Get()
			local kind = config.Type or "Info"
			local badgeText = TYPE_BADGES[kind] or "INFO"
			local duration = math.max(config.Duration or 4, 1)
			local accentColor = getTypeColor(palette, kind)
			local wrapper = Utils.Create("Frame", { Name = "ToastWrapper", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = os.clock() * 1000, Parent = toastScaleHost }) :: Frame
			table.insert(activeToasts, wrapper)
			local startOffsetX = if Motion.IsReducedMotion() then 0 else 28
			local inner = Utils.Create("Frame", { Name = "Inner", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.fromOffset(startOffsetX, 0), BackgroundColor3 = palette.ShellBg, BackgroundTransparency = 1, ClipsDescendants = true, Parent = wrapper }) :: Frame
			Utils.Corner(inner, 14)
			local stroke = Utils.Stroke(inner, palette.Border, 1, 1)
			local accentStrip = Utils.Create("Frame", { Name = "AccentStrip", BackgroundColor3 = accentColor, BackgroundTransparency = 0, BorderSizePixel = 0, Size = UDim2.new(0, 4, 1, 0), Parent = inner }) :: Frame
			local body = Utils.Create("Frame", { Name = "Body", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = inner }) :: Frame
			Utils.Padding(body, 11, 12, 13, 16) Utils.ListLayout(body, 4)
			local topRow = Utils.Create("Frame", { Name = "TopRow", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = 1, Parent = body }) :: Frame
			local topLeft = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -30, 1, 0), Parent = topRow }) :: Frame
			Utils.ListLayout(topLeft, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
			local badge = Utils.Create("TextLabel", { Name = "Badge", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 0, 20), BackgroundColor3 = accentColor, BackgroundTransparency = 0.82, FontFace = Theme.Fonts.Bold, Text = " " .. badgeText .. " ", TextColor3 = accentColor, TextSize = 12, LayoutOrder = 1, Parent = topLeft }) :: TextLabel
			Utils.Corner(badge, 6) Utils.Padding(badge, 0, 6, 0, 6)
			local titleLabel = Utils.Create("TextLabel", { Name = "Title", BackgroundTransparency = 1, Size = UDim2.new(1, -72, 0, 20), FontFace = Theme.Fonts.Bold, Text = config.Title, TextColor3 = palette.TextPrimary, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2, Parent = topLeft }) :: TextLabel
			local closeBtn = Utils.Create("TextButton", { Name = "CloseBtn", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = palette.CardBg, BackgroundTransparency = 0.4, AutoButtonColor = false, FontFace = Theme.Fonts.Bold, Text = "✕", TextColor3 = palette.TextSecondary, TextSize = 13, Parent = topRow }) :: TextButton
			Utils.Corner(closeBtn, 8)
			closeBtn.Activated:Connect(function() dismissToast(wrapper, inner) end)
			local contentLabel: TextLabel? = nil
			if config.Content and config.Content ~= "" then
				contentLabel = Utils.Create("TextLabel", { Name = "Content", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Content, TextColor3 = palette.TextSecondary, TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LineHeight = 1.2, LayoutOrder = 2, Parent = body }) :: TextLabel
			end
			local progressBg = Utils.Create("Frame", { Name = "ProgressTrack", BackgroundColor3 = palette.Border, BackgroundTransparency = 0.9, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 4, 1, 0), Size = UDim2.new(1, -4, 0, 3), Parent = inner }) :: Frame
			local progressFill = Utils.Create("Frame", { Name = "ProgressFill", BackgroundColor3 = accentColor, BackgroundTransparency = 0.15, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), Parent = progressBg }) :: Frame
			table.insert(themeListeners, function(p: ThemePalette)
				if wrapper:GetAttribute("Closing") then return end
				local c = getTypeColor(p, kind)
				inner.BackgroundColor3 = p.ShellBg inner.BackgroundTransparency = Theme.ComputeGlassTransparency(p.ShellTransparency)
				stroke.Color = p.Border stroke.Transparency = p.BorderTransparency accentStrip.BackgroundColor3 = c
				badge.BackgroundColor3 = c badge.TextColor3 = c titleLabel.TextColor3 = p.TextPrimary
				closeBtn.BackgroundColor3 = p.CardBg closeBtn.TextColor3 = p.TextSecondary progressFill.BackgroundColor3 = c
				if contentLabel then contentLabel.TextColor3 = p.TextSecondary end
			end)
			stroke.Transparency = palette.BorderTransparency
			Motion.Tween(inner, "Reveal", { Position = UDim2.fromOffset(0, 0), BackgroundTransparency = Theme.ComputeGlassTransparency(palette.ShellTransparency) }, "ToastIn")
			Motion.Tween(progressFill, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 1, 0) }, "ToastTimer")
			task.delay(duration, function() if wrapper.Parent then dismissToast(wrapper, inner) end end)
		end
		function controller:Confirm(config: ConfirmConfig)
			if not screenGui.Parent then return end
			local palette = themeManager:Get()
			local prevSelected = GuiService.SelectedObject
			local backdrop = Utils.Create("TextButton", { Name = "ConfirmBackdrop", Size = UDim2.fromScale(1, 1), BackgroundColor3 = palette.ShadowColor, BackgroundTransparency = 1, AutoButtonColor = false, Active = true, Text = "", ZIndex = 20, Parent = screenGui }) :: TextButton
			local dialog = Utils.Create("Frame", { Name = "ConfirmDialog", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(400, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = palette.ShellBg, BackgroundTransparency = 1, SelectionGroup = true, ZIndex = 21, Parent = backdrop }) :: Frame
			Utils.Corner(dialog, 18)
			local dialogStroke = Utils.Stroke(dialog, palette.Border, 1, 1)
			local dialogScale = Utils.Create("UIScale", { Scale = if Motion.IsReducedMotion() then 1 else 0.94, Parent = dialog }) :: UIScale
			local innerPad = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = dialog }) :: Frame
			Utils.Padding(innerPad, 20, 22, 20, 22) Utils.ListLayout(innerPad, 12)
			Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Bold, Text = config.Title, TextColor3 = palette.TextPrimary, TextSize = 19, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = innerPad })
			if config.Content and config.Content ~= "" then
				Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Content, TextColor3 = palette.TextSecondary, TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LineHeight = 1.25, LayoutOrder = 2, Parent = innerPad })
			end
			local btnRow = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 44), LayoutOrder = 3, Parent = innerPad }) :: Frame
			Utils.ListLayout(btnRow, 10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
			local closed = false
			local escConn: RBXScriptConnection? = nil
			local function closeModal(accepted: boolean)
				if closed then return end
				closed = true
				if escConn then escConn:Disconnect() escConn = nil end
				if prevSelected and prevSelected.Parent then pcall(function() GuiService.SelectedObject = prevSelected end) end
				Motion.Tween(backdrop, "Exit", { BackgroundTransparency = 1 }, "ModalBgOut")
				Motion.Tween(dialogScale, "Exit", { Scale = if Motion.IsReducedMotion() then 1 else 0.96 }, "ModalScaleOut")
				Motion.Tween(dialogStroke, "Exit", { Transparency = 1 }, "ModalStrokeOut")
				Motion.Tween(dialog, "Exit", { BackgroundTransparency = 1 }, "ModalOut", function(state: Enum.PlaybackState)
					if state == Enum.PlaybackState.Completed and backdrop.Parent then backdrop:Destroy() end
				end)
				if accepted then if config.OnConfirm then task.spawn(config.OnConfirm) end
				else if config.OnCancel then task.spawn(config.OnCancel) end end
			end
			local cancelBtn = Utils.Create("TextButton", { Name = "CancelBtn", Size = UDim2.fromOffset(108, 40), BackgroundColor3 = palette.CardBg, BackgroundTransparency = 0.25, AutoButtonColor = false, FontFace = Theme.Fonts.SemiBold, Text = config.CancelText or "Cancel", TextColor3 = palette.TextPrimary, TextSize = 14, LayoutOrder = 1, Parent = btnRow }) :: TextButton
			Utils.Corner(cancelBtn, 20) Utils.Stroke(cancelBtn, palette.Border, palette.BorderTransparency, 1) Motion.AttachPressPop(cancelBtn, cancelBtn)
			cancelBtn.Activated:Connect(function() closeModal(false) end)
			local confirmAccent = if config.Danger then palette.Danger else palette.Accent
			local confirmBtn = Utils.Create("TextButton", { Name = "ConfirmBtn", Size = UDim2.fromOffset(124, 40), BackgroundColor3 = confirmAccent, BackgroundTransparency = 0.12, AutoButtonColor = false, FontFace = Theme.Fonts.Bold, Text = config.ConfirmText or "Confirm", TextColor3 = Color3.fromRGB(20, 16, 14), TextSize = 14, LayoutOrder = 2, Parent = btnRow }) :: TextButton
			Utils.Corner(confirmBtn, 20) Motion.AttachPressPop(confirmBtn, confirmBtn)
			confirmBtn.Activated:Connect(function() closeModal(true) end)
			backdrop.Activated:Connect(function() closeModal(false) end)
			escConn = UserInputService.InputBegan:Connect(function(input: InputObject, gameProcessedEvent: boolean)
				if not gameProcessedEvent and (input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB) then closeModal(false) end
			end)
			if UserInputService.GamepadEnabled then pcall(function() GuiService.SelectedObject = cancelBtn end) end
			Motion.Tween(backdrop, "Standard", { BackgroundTransparency = 0.45 }, "ModalBgIn")
			Motion.Tween(dialog, "Reveal", { BackgroundTransparency = Theme.ComputeGlassTransparency(palette.ShellTransparency) }, "ModalIn")
			Motion.Tween(dialogStroke, "Reveal", { Transparency = palette.BorderTransparency }, "ModalStrokeIn")
			Motion.Tween(dialogScale, "Reveal", { Scale = 1 }, "ModalScaleIn")
		end
		function controller:Destroy() table.clear(activeToasts) table.clear(themeListeners) cleanup:Clean() end
		return controller
	end
	return Notifications
end
__modules["Controls"] = function()
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	local Types = __require("Types")
	local Theme = __require("Theme")
	local Motion = __require("Motion")
	local Utils = __require("Utils")
	type ThemeManager = Theme.ThemeManager
	type ThemePalette = Types.ThemePalette
	type CleanupList = Utils.CleanupList
	local Controls = {}
	type FlagEntry = { Get: () -> any, Set: (value: any, silent: boolean?) -> (), Serialize: (() -> any)?, Deserialize: ((raw: any) -> any)? }
	type SearchItem = { Element: GuiObject, SearchText: string, SectionRef: any? }
	type BuilderContext = { Parent: Instance, ThemeManager: ThemeManager, Cleanup: CleanupList, Flags: { [string]: any }, FlagRegistry: { [string]: FlagEntry }, SearchRegistry: { SearchItem }, Notify: (config: Types.NotifyConfig) -> (), SectionRef: any? }
	local function registerSearch(ctx: BuilderContext, element: GuiObject, text: string)
		table.insert(ctx.SearchRegistry, { Element = element, SearchText = string.lower(text), SectionRef = ctx.SectionRef })
	end
	local function nextLayoutOrder(container: Instance): number
		local count = 0
		for _, child in ipairs(container:GetChildren()) do if child:IsA("GuiObject") then count += 1 end end
		return count + 1
	end
	local function makeCardBase(parent: Instance, palette: ThemePalette, minHeight: number?, cornerRadius: number?): (Frame, UIStroke)
		local card = Utils.Create("Frame", { Name = "ControlCard", Size = UDim2.new(1, 0, 0, minHeight or 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = palette.CardBg, BackgroundTransparency = Theme.ComputeGlassTransparency(palette.CardTransparency), LayoutOrder = nextLayoutOrder(parent), Parent = parent }) :: Frame
		Utils.Corner(card, cornerRadius or 14)
		local stroke = Utils.Stroke(card, palette.Border, palette.BorderTransparency, 1)
		return card, stroke
	end
	function Controls.AttachBuilder(target: any, ctx: BuilderContext)
		local themeManager = ctx.ThemeManager
		local function bindTheme(fn: (palette: ThemePalette) -> ()) fn(themeManager:Get()) ctx.Cleanup:Add(themeManager:OnChanged(fn)) end
		function target:AddStatusCard(config: Types.StatusCardConfig): Types.StatusCardHandle
			local p0 = themeManager:Get()
			local card, stroke = makeCardBase(ctx.Parent, p0, 56, 14)
			Utils.Padding(card, 12, 16, 12, 16)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Subtitle or ""))
			local row = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = card }) :: Frame
			Utils.ListLayout(row, 10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
			local customAccent: Color3? = config.Accent
			local dot: Frame? = nil
			if config.ShowDot ~= false then
				dot = Utils.Create("Frame", { Name = "StatusDot", Size = UDim2.fromOffset(9, 9), BackgroundColor3 = customAccent or p0.Accent, BorderSizePixel = 0, LayoutOrder = 1, Parent = row }) :: Frame
				Utils.Corner(dot, 5)
			end
			local textCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, if config.ShowDot ~= false then -90 else -70, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, Parent = row }) :: Frame
			Utils.ListLayout(textCol, 3)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Bold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = textCol }) :: TextLabel
			local subLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Subtitle or "", Visible = (config.Subtitle ~= nil and config.Subtitle ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = textCol }) :: TextLabel
			local badgeLbl = Utils.Create("TextLabel", { Name = "Badge", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 0, 22), BackgroundColor3 = customAccent or p0.Accent, BackgroundTransparency = 0.84, FontFace = Theme.Fonts.SemiBold, Text = config.Badge or "", TextColor3 = customAccent or p0.Accent, TextSize = 12, Visible = (config.Badge ~= nil and config.Badge ~= ""), LayoutOrder = 3, Parent = row }) :: TextLabel
			Utils.Corner(badgeLbl, 8) Utils.Padding(badgeLbl, 0, 8, 0, 8)
			bindTheme(function(p: ThemePalette)
				local c = customAccent or p.Accent
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = p.BorderTransparency
				titleLbl.TextColor3 = p.TextPrimary subLbl.TextColor3 = p.TextSecondary
				if dot then dot.BackgroundColor3 = c end
				badgeLbl.BackgroundColor3 = c badgeLbl.TextColor3 = c
			end)
			local handle = {} :: Types.StatusCardHandle
			function handle:SetTitle(t: string) titleLbl.Text = t end
			function handle:SetSubtitle(s: string) subLbl.Text = s subLbl.Visible = (s ~= "") end
			function handle:SetStatus(t: string, s: string?) titleLbl.Text = t if s ~= nil then subLbl.Text = s subLbl.Visible = (s ~= "") end end
			function handle:SetAccent(c: Color3) customAccent = c if dot then dot.BackgroundColor3 = c end badgeLbl.BackgroundColor3 = c badgeLbl.TextColor3 = c end
			function handle:SetBadge(b: string?) badgeLbl.Text = b or "" badgeLbl.Visible = (b ~= nil and b ~= "") end
			function handle:Destroy() card:Destroy() end
			return handle
		end
		function target:AddButton(config: Types.ButtonConfig): Types.ButtonHandle
			local p0 = themeManager:Get()
			local style: Types.ButtonStyle = config.Style or "Pill"
			local isPill = style == "Pill" or style == "Accent" or style == "Danger"
			local enabled = not (config.Disabled == true)
			local wrapper = Utils.Create("Frame", { Name = "ButtonControl", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = nextLayoutOrder(ctx.Parent), Parent = ctx.Parent }) :: Frame
			registerSearch(ctx, wrapper, (config.Title or "") .. " " .. (config.Subtitle or ""))
			local btn = Utils.Create("TextButton", { Name = "ActionButton", Size = UDim2.new(1, 0, 0, if isPill then 48 else 46), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = p0.CardBg, BackgroundTransparency = Theme.ComputeGlassTransparency(p0.CardTransparency), AutoButtonColor = false, Active = enabled, Text = "", Parent = wrapper }) :: TextButton
			Utils.Corner(btn, if isPill then 22 else 14)
			local stroke = Utils.Stroke(btn, p0.Border, if isPill then p0.BorderStrongTransparency else p0.BorderTransparency, 1)
			Utils.Padding(btn, 11, 18, 11, 18) Motion.AttachPressPop(btn, btn, 0.98)
			local titleLbl: TextLabel
			local subLbl: TextLabel
			local actionLbl: TextLabel? = nil
			if isPill then
				local col = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = btn }) :: Frame
				Utils.ListLayout(col, 2, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
				titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Bold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 1, Parent = col }) :: TextLabel
				subLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Subtitle or "", Visible = (config.Subtitle ~= nil and config.Subtitle ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 2, Parent = col }) :: TextLabel
			else
				local row = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = btn }) :: Frame
				local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -64, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = row }) :: Frame
				Utils.ListLayout(leftCol, 2)
				titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
				subLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Subtitle or "", Visible = (config.Subtitle ~= nil and config.Subtitle ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
				actionLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(56, 24), FontFace = Theme.Fonts.Bold, Text = config.ActionText or "›", TextColor3 = p0.TextSecondary, TextSize = if config.ActionText then 13 else 18, TextXAlignment = Enum.TextXAlignment.Right, Parent = row }) :: TextLabel
			end
			local hovering = false
			local function refreshVisual(p: ThemePalette)
				local baseBg, baseBorder, restStrokeTrans = p.CardBg, p.Border, if isPill then p.BorderStrongTransparency else p.BorderTransparency
				if style == "Accent" then baseBg = p.AccentSoft baseBorder = p.Accent restStrokeTrans = 0.35
				elseif style == "Danger" then baseBg = Color3.fromRGB(58, 24, 24) baseBorder = p.Danger restStrokeTrans = 0.35
				elseif hovering and enabled then baseBg = p.CardHoverBg restStrokeTrans = math.max(0.18, restStrokeTrans - 0.24) end
				local bgTrans = Theme.ComputeGlassTransparency(p.CardTransparency)
				if not enabled then bgTrans = math.min(0.7, bgTrans + 0.3) end
				Motion.Tween(btn, "Fast", { BackgroundColor3 = baseBg, BackgroundTransparency = bgTrans }, "BtnBg")
				Motion.Tween(stroke, "Fast", { Color = baseBorder, Transparency = if enabled then restStrokeTrans else 0.85 }, "BtnStroke")
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted
				subLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				if actionLbl then actionLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted end
			end
			bindTheme(refreshVisual)
			btn.MouseEnter:Connect(function() hovering = true refreshVisual(themeManager:Get()) end)
			btn.MouseLeave:Connect(function() hovering = false refreshVisual(themeManager:Get()) end)
			btn.Activated:Connect(function() if enabled and config.Callback then task.spawn(config.Callback) end end)
			local handle = {} :: Types.ButtonHandle
			function handle:SetText(t: string, s: string?) titleLbl.Text = t if s ~= nil then subLbl.Text = s subLbl.Visible = (s ~= "") end end
			function handle:SetEnabled(val: boolean) enabled = val btn.Active = val refreshVisual(themeManager:Get()) end
			function handle:Fire() if enabled and config.Callback then task.spawn(config.Callback) end end
			function handle:Destroy() wrapper:Destroy() end
			return handle
		end
		function target:AddToggle(config: Types.ToggleConfig): Types.ToggleHandle
			local p0 = themeManager:Get()
			local value = config.Default == true
			local enabled = not (config.Disabled == true)
			local listeners: { (v: boolean) -> () } = {}
			local card, stroke = makeCardBase(ctx.Parent, p0, 48, 14)
			Utils.Padding(card, 10, 14, 10, 14)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Description or ""))
			local hitBtn = Utils.Create("TextButton", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, AutoButtonColor = false, Active = enabled, Text = "", Parent = card }) :: TextButton
			local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -104, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = hitBtn }) :: Frame
			Utils.ListLayout(leftCol, 2)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
			local descLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Description or "", Visible = (config.Description ~= nil and config.Description ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
			local rightGroup = Utils.Create("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(92, 26), Parent = hitBtn }) :: Frame
			Utils.ListLayout(rightGroup, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
			local stateLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(30, 20), FontFace = Theme.Fonts.Bold, Text = if value then "ON" else "OFF", TextColor3 = if value then p0.Accent else p0.TextMuted, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, LayoutOrder = 1, Parent = rightGroup }) :: TextLabel
			local switchTrack = Utils.Create("Frame", { Name = "SwitchTrack", Size = UDim2.fromOffset(44, 24), BackgroundColor3 = if value then p0.Accent else p0.InputBg, LayoutOrder = 2, Parent = rightGroup }) :: Frame
			Utils.Corner(switchTrack, 12)
			local trackStroke = Utils.Stroke(switchTrack, p0.Border, 0.78, 1)
			local knob = Utils.Create("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = if value then UDim2.new(1, -21, 0.5, 0) else UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.fromRGB(250, 248, 246), BorderSizePixel = 0, Parent = switchTrack }) :: Frame
			Utils.Corner(knob, 9)
			local function updateVisual(p: ThemePalette, instant: boolean?)
				local tok = if instant then "Instant" else "Fast"
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = if enabled then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				stateLbl.Text = if value then "ON" else "OFF"
				stateLbl.TextColor3 = if not enabled then p.TextMuted elseif value then p.Accent else p.TextMuted
				Motion.Tween(switchTrack, tok, { BackgroundColor3 = if value then p.Accent else p.InputBg, BackgroundTransparency = if enabled then 0 else 0.45 }, "ToggleTrack")
				trackStroke.Color = if value then p.Accent else p.Border trackStroke.Transparency = if value then 0.35 else 0.78
				Motion.Tween(knob, tok, { Position = if value then UDim2.new(1, -21, 0.5, 0) else UDim2.new(0, 3, 0.5, 0) }, "ToggleKnob")
			end
			bindTheme(function(p: ThemePalette) updateVisual(p, true) end)
			local function setValue(newVal: boolean, silent: boolean?)
				value = newVal == true
				if config.Flag then ctx.Flags[config.Flag] = value end
				updateVisual(themeManager:Get(), false)
				if not silent then
					if config.Callback then task.spawn(config.Callback, value) end
					for _, fn in ipairs(table.clone(listeners)) do task.spawn(fn, value) end
				end
			end
			if config.Flag then ctx.Flags[config.Flag] = value end
			hitBtn.Activated:Connect(function() if enabled then setValue(not value, false) end end)
			local handle = {} :: Types.ToggleHandle
			function handle:Set(v: boolean, silent: boolean?) setValue(v, silent) end
			function handle:Get(): boolean return value end
			function handle:SetEnabled(val: boolean) enabled = val hitBtn.Active = val updateVisual(themeManager:Get(), false) end
			function handle:OnChanged(fn: (v: boolean) -> ()) table.insert(listeners, fn) end
			function handle:Destroy() card:Destroy() end
			if config.Flag then ctx.FlagRegistry[config.Flag] = { Get = function() return value end, Set = function(v: any, s: boolean?) if typeof(v) == "boolean" then setValue(v, s) end end } end
			return handle
		end
		function target:AddSlider(config: Types.SliderConfig): Types.SliderHandle
			local p0 = themeManager:Get()
			local minVal, maxVal = config.Min, math.max(config.Max, config.Min + 0.0001)
			local step = config.Step or 1
			local precision = config.Precision or (if step < 1 then 2 else 0)
			local suffix = config.Suffix or ""
			local enabled, editable = not (config.Disabled == true), config.Editable ~= false
			local listeners: { (v: number) -> () } = {}
			local currentValue = Utils.RoundStep(config.Default or minVal, minVal, maxVal, step)
			local card, stroke = makeCardBase(ctx.Parent, p0, 68, 14)
			Utils.Padding(card, 11, 14, 12, 14) Utils.ListLayout(card, 8)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Description or ""))
			local topRow = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1, Parent = card }) :: Frame
			local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -88, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = topRow }) :: Frame
			Utils.ListLayout(leftCol, 2)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
			local descLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Description or "", Visible = (config.Description ~= nil and config.Description ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
			local valueBox = Utils.Create("TextBox", { Name = "ValueBox", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(78, 26), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.15, ClearTextOnFocus = false, TextEditable = editable and enabled, FontFace = Theme.Fonts.Bold, Text = Utils.FormatNumber(currentValue, precision, suffix), TextColor3 = p0.Accent, TextSize = 13, Parent = topRow }) :: TextBox
			Utils.Corner(valueBox, 8)
			local valueStroke = Utils.Stroke(valueBox, p0.Border, p0.BorderTransparency, 1)
			local trackHit = Utils.Create("TextButton", { Name = "TrackHit", Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, AutoButtonColor = false, Active = enabled, Selectable = true, Text = "", LayoutOrder = 2, Parent = card }) :: TextButton
			local trackBar = Utils.Create("Frame", { Name = "TrackBar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 0, 6), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.05, Parent = trackHit }) :: Frame
			Utils.Corner(trackBar, 3)
			local fillBar = Utils.Create("Frame", { Name = "FillBar", Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = p0.Accent, BorderSizePixel = 0, Parent = trackBar }) :: Frame
			Utils.Corner(fillBar, 3)
			local knob = Utils.Create("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = Color3.fromRGB(252, 250, 248), Active = false, ZIndex = 3, Parent = trackBar }) :: Frame
			Utils.Corner(knob, 8)
			local knobStroke = Utils.Stroke(knob, p0.Accent, 0.25, 2)

			local isDragging = false
			local function valueToAlpha(val: number): number
				local span = maxVal - minVal
				return if span <= 0 then 0 else math.clamp((val - minVal) / span, 0, 1)
			end
			local function syncKnobAndFill(alpha: number, animateFill: boolean)
				local clamped = math.clamp(alpha, 0, 1)
				if animateFill and not isDragging then
					Motion.Tween(knob, "Fast", { Position = UDim2.new(clamped, 0, 0.5, 0) }, "SliderKnob")
					Motion.Tween(fillBar, "Fast", { Size = UDim2.new(clamped, 0, 1, 0) }, "SliderFill")
				else
					Motion.Cancel(knob, "SliderKnob") Motion.Cancel(fillBar, "SliderFill")
					knob.Position = UDim2.new(clamped, 0, 0.5, 0) fillBar.Size = UDim2.new(clamped, 0, 1, 0)
				end
			end
			local function applyValue(newVal: number, silent: boolean?, animateFill: boolean?)
				local snapped = Utils.RoundStep(newVal, minVal, maxVal, step)
				local changed = math.abs(snapped - currentValue) > 1e-6
				currentValue = snapped valueBox.Text = Utils.FormatNumber(currentValue, precision, suffix)
				syncKnobAndFill(valueToAlpha(currentValue), animateFill == true)
				if config.Flag then ctx.Flags[config.Flag] = currentValue end
				if changed and not silent then
					if config.Callback then task.spawn(config.Callback, currentValue) end
					for _, fn in ipairs(table.clone(listeners)) do task.spawn(fn, currentValue) end
				end
			end
			local function updateFromPointerX(screenX: number, animate: boolean)
				local w = trackBar.AbsoluteSize.X
				if w <= 0 then return end
				local alpha = math.clamp((screenX - trackBar.AbsolutePosition.X) / w, 0, 1)
				applyValue(minVal + alpha * (maxVal - minVal), false, animate)
			end
			trackHit.InputBegan:Connect(function(input: InputObject)
				if enabled and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					isDragging = true updateFromPointerX(input.Position.X, false)
				end
			end)
			ctx.Cleanup:Add(UserInputService.InputChanged:Connect(function(input: InputObject)
				if isDragging and enabled and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					updateFromPointerX(input.Position.X, false)
				end
			end))
			ctx.Cleanup:Add(UserInputService.InputEnded:Connect(function(input: InputObject)
				if isDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					isDragging = false
				end
			end))
			ctx.Cleanup:Add(UserInputService.InputBegan:Connect(function(input: InputObject, gameProcessedEvent: boolean)
				if not enabled or gameProcessedEvent or GuiService.SelectedObject ~= trackHit then return end
				if input.KeyCode == Enum.KeyCode.Left or input.KeyCode == Enum.KeyCode.DPadLeft then applyValue(currentValue - step, false, true)
				elseif input.KeyCode == Enum.KeyCode.Right or input.KeyCode == Enum.KeyCode.DPadRight then applyValue(currentValue + step, false, true) end
			end))
			valueBox.FocusLost:Connect(function()
				if not enabled then valueBox.Text = Utils.FormatNumber(currentValue, precision, suffix) return end
				local parsed = tonumber(string.gsub(valueBox.Text, "[^%d%.%-]", ""))
				if parsed then applyValue(parsed, false, true) else valueBox.Text = Utils.FormatNumber(currentValue, precision, suffix) end
			end)
			trackBar:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() if not isDragging then syncKnobAndFill(valueToAlpha(currentValue), false) end end)
			bindTheme(function(p: ThemePalette)
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = if enabled then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				valueBox.BackgroundColor3 = p.InputBg valueBox.TextColor3 = if enabled then p.Accent else p.TextMuted
				valueStroke.Color = p.Border valueStroke.Transparency = p.BorderTransparency
				trackBar.BackgroundColor3 = p.InputBg fillBar.BackgroundColor3 = if enabled then p.Accent else p.TextMuted knobStroke.Color = if enabled then p.Accent else p.TextMuted
			end)
			if config.Flag then ctx.Flags[config.Flag] = currentValue end
			task.defer(function() if trackBar.Parent then syncKnobAndFill(valueToAlpha(currentValue), false) end end)
			local handle = {} :: Types.SliderHandle
			function handle:Set(v: number, silent: boolean?) applyValue(v, silent, true) end
			function handle:Get(): number return currentValue end
			function handle:SetRange(newMin: number, newMax: number) minVal = newMin maxVal = math.max(newMax, newMin + 0.0001) applyValue(currentValue, true, false) end
			function handle:SetEnabled(val: boolean)
				enabled = val trackHit.Active = val valueBox.TextEditable = editable and val
				local p = themeManager:Get()
				stroke.Transparency = if val then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if val then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if val then p.TextSecondary else p.TextMuted
				fillBar.BackgroundColor3 = if val then p.Accent else p.TextMuted knobStroke.Color = if val then p.Accent else p.TextMuted valueBox.TextColor3 = if val then p.Accent else p.TextMuted
			end
			function handle:OnChanged(fn: (v: number) -> ()) table.insert(listeners, fn) end
			function handle:Destroy() card:Destroy() end
			if config.Flag then ctx.FlagRegistry[config.Flag] = { Get = function() return currentValue end, Set = function(v: any, s: boolean?) if typeof(v) == "number" then applyValue(v, s, false) end end } end
			return handle
		end
		function target:AddDropdown(config: Types.DropdownConfig): Types.DropdownHandle
			local p0 = themeManager:Get()
			local isMulti = config.Multi == true
			local options: { string } = table.clone(config.Options or {})
			local enabled, isOpen = not (config.Disabled == true), false
			local listeners: { (v: any) -> () } = {}
			local selectedSingle: string? = nil
			local selectedMulti: { [string]: boolean } = {}
			if isMulti then
				if typeof(config.Default) == "table" then for _, opt in ipairs(config.Default :: { string }) do selectedMulti[opt] = true end
				elseif typeof(config.Default) == "string" then selectedMulti[config.Default :: string] = true end
			else
				if typeof(config.Default) == "string" then selectedSingle = config.Default :: string
				elseif not config.AllowEmpty and #options > 0 then selectedSingle = options[1] end
			end
			local card, stroke = makeCardBase(ctx.Parent, p0, 48, 14)
			card.ClipsDescendants = true Utils.Padding(card, 10, 14, 10, 14) Utils.ListLayout(card, 8)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Description or "") .. " " .. table.concat(options, " "))
			local headerBtn = Utils.Create("TextButton", { Name = "HeaderBtn", Size = UDim2.new(1, 0, 0, 28), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, AutoButtonColor = false, Active = enabled, Text = "", LayoutOrder = 1, Parent = card }) :: TextButton
			local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -150, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = headerBtn }) :: Frame
			Utils.ListLayout(leftCol, 2)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
			local descLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Description or "", Visible = (config.Description ~= nil and config.Description ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
			local summaryPill = Utils.Create("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(142, 28), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.15, Parent = headerBtn }) :: Frame
			Utils.Corner(summaryPill, 8)
			local summaryStroke = Utils.Stroke(summaryPill, p0.Border, p0.BorderTransparency, 1)
			Utils.Padding(summaryPill, 0, 8, 0, 10)
			local summaryLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, -16, 1, 0), FontFace = Theme.Fonts.Medium, Text = "Select...", TextColor3 = p0.TextPrimary, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, Parent = summaryPill }) :: TextLabel
			local chevronLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(14, 20), FontFace = Theme.Fonts.Bold, Text = "▾", TextColor3 = p0.TextSecondary, TextSize = 14, Parent = summaryPill }) :: TextLabel
			local drawer = Utils.Create("Frame", { Name = "Drawer", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Visible = false, LayoutOrder = 2, Parent = card }) :: Frame
			Utils.ListLayout(drawer, 6)
			local useSearch = config.Searchable == true or (#options >= 8)
			local searchBox: TextBox? = nil
			local searchQuery = ""
			if useSearch then
				local sb = Utils.Create("TextBox", { Name = "SearchOptions", Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.1, ClearTextOnFocus = false, PlaceholderText = "Filter options...", PlaceholderColor3 = p0.TextMuted, FontFace = Theme.Fonts.Regular, Text = "", TextColor3 = p0.TextPrimary, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = drawer }) :: TextBox
				Utils.Corner(sb, 8) Utils.Padding(sb, 0, 10, 0, 10) Utils.Stroke(sb, p0.Border, p0.BorderTransparency, 1)
				searchBox = sb
			end
			local optionScroll = Utils.Create("ScrollingFrame", { Name = "OptionScroll", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 3, ScrollBarImageColor3 = p0.Accent, LayoutOrder = 2, Parent = drawer }) :: ScrollingFrame
			Utils.ListLayout(optionScroll, 4)
			local function getValue(): any
				if isMulti then
					local arr: { string } = {}
					for _, opt in ipairs(options) do if selectedMulti[opt] then table.insert(arr, opt) end end
					return arr
				end
				return selectedSingle
			end
			local function updateSummary()
				if isMulti then
					local arr = getValue() :: { string }
					summaryLbl.Text = if #arr == 0 then "None" elseif #arr <= 2 then table.concat(arr, ", ") else tostring(#arr) .. " selected"
				else summaryLbl.Text = selectedSingle or "None" end
			end
			local optionButtons: { { Btn: TextButton, Opt: string, Check: TextLabel, Label: TextLabel, Bar: Frame } } = {}
			local function refreshOptionVisuals()
				local p = themeManager:Get()
				for _, item in ipairs(optionButtons) do
					local active = if isMulti then (selectedMulti[item.Opt] == true) else (selectedSingle == item.Opt)
					item.Btn.BackgroundColor3 = if active then p.CardActiveBg else p.InputBg
					item.Btn.BackgroundTransparency = if active then 0.1 else 0.35
					item.Label.TextColor3 = if active then p.TextPrimary else p.TextSecondary
					item.Label.FontFace = if active then Theme.Fonts.Bold else Theme.Fonts.Medium
					item.Check.Text = if active then "✓" else "" item.Check.TextColor3 = p.Accent
					item.Bar.Visible = active item.Bar.BackgroundColor3 = p.Accent
				end
			end
			local function fireChanged(silent: boolean?)
				local val = getValue()
				if config.Flag then ctx.Flags[config.Flag] = val end
				if not silent then
					if config.Callback then task.spawn(config.Callback, val) end
					for _, fn in ipairs(table.clone(listeners)) do task.spawn(fn, val) end
				end
			end
			local function rebuildOptions()
				for _, item in ipairs(optionButtons) do item.Btn:Destroy() end
				table.clear(optionButtons)
				local p, q, visibleCount = themeManager:Get(), string.lower(searchQuery), 0
				for idx, opt in ipairs(options) do
					if q == "" or string.find(string.lower(opt), q, 1, true) ~= nil then
						visibleCount += 1
						local optBtn = Utils.Create("TextButton", { Name = "Opt_" .. opt, Size = UDim2.new(1, -6, 0, 34), BackgroundColor3 = p.InputBg, BackgroundTransparency = 0.35, AutoButtonColor = false, Text = "", LayoutOrder = idx, Parent = optionScroll }) :: TextButton
						Utils.Corner(optBtn, 8)
						local bar = Utils.Create("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.fromOffset(3, 18), BackgroundColor3 = p.Accent, BorderSizePixel = 0, Visible = false, Parent = optBtn }) :: Frame
						Utils.Corner(bar, 2)
						local lbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -42, 1, 0), FontFace = Theme.Fonts.Medium, Text = opt, TextColor3 = p.TextSecondary, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, Parent = optBtn }) :: TextLabel
						local chk = Utils.Create("TextLabel", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(18, 18), FontFace = Theme.Fonts.Bold, Text = "", TextColor3 = p.Accent, TextSize = 14, Parent = optBtn }) :: TextLabel
						table.insert(optionButtons, { Btn = optBtn, Opt = opt, Check = chk, Label = lbl, Bar = bar })
						optBtn.Activated:Connect(function()
							if not enabled then return end
							if isMulti then selectedMulti[opt] = not selectedMulti[opt]
							else
								selectedSingle = if selectedSingle == opt and config.AllowEmpty then nil else opt
								isOpen = false drawer.Visible = false chevronLbl.Text = "▾"
							end
							updateSummary() refreshOptionVisuals() fireChanged(false)
						end)
					end
				end
				optionScroll.Size = UDim2.new(1, 0, 0, math.clamp(visibleCount * 38, 0, 168))
				refreshOptionVisuals()
			end
			if searchBox then searchBox:GetPropertyChangedSignal("Text"):Connect(function() searchQuery = searchBox.Text rebuildOptions() end) end
			local function setOpenState(open: boolean) isOpen = open drawer.Visible = open chevronLbl.Text = if open then "▴" else "▾" end
			headerBtn.Activated:Connect(function() if enabled then setOpenState(not isOpen) end end)
			bindTheme(function(p: ThemePalette)
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = if enabled then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				summaryPill.BackgroundColor3 = p.InputBg summaryStroke.Color = p.Border summaryStroke.Transparency = p.BorderTransparency
				summaryLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted chevronLbl.TextColor3 = p.TextSecondary
				optionScroll.ScrollBarImageColor3 = p.Accent
				if searchBox then searchBox.BackgroundColor3 = p.InputBg searchBox.TextColor3 = p.TextPrimary searchBox.PlaceholderColor3 = p.TextMuted end
				refreshOptionVisuals()
			end)
			rebuildOptions() updateSummary()
			if config.Flag then ctx.Flags[config.Flag] = getValue() end
			local handle = {} :: Types.DropdownHandle
			function handle:Set(val: any, silent: boolean?)
				if isMulti then table.clear(selectedMulti) if typeof(val) == "table" then for _, opt in ipairs(val) do selectedMulti[opt] = true end end
				else selectedSingle = if typeof(val) == "string" then val else nil end
				updateSummary() refreshOptionVisuals() fireChanged(silent)
			end
			function handle:Get(): any return getValue() end
			function handle:Refresh(newOptions: { string }, keepSelection: boolean?)
				options = table.clone(newOptions)
				if not keepSelection then table.clear(selectedMulti) selectedSingle = if not isMulti and not config.AllowEmpty and #options > 0 then options[1] else nil end
				rebuildOptions() updateSummary()
			end
			function handle:Open() setOpenState(true) end
			function handle:Close() setOpenState(false) end
			function handle:SetEnabled(val: boolean) enabled = val headerBtn.Active = val if not val then setOpenState(false) end end
			function handle:OnChanged(fn: (val: any) -> ()) table.insert(listeners, fn) end
			function handle:Destroy() card:Destroy() end
			if config.Flag then ctx.FlagRegistry[config.Flag] = { Get = getValue, Set = function(v: any, s: boolean?) handle:Set(v, s) end } end
			return handle
		end
		function target:AddInput(config: Types.InputConfig): Types.InputHandle
			local p0 = themeManager:Get()
			local currentText = config.Default or ""
			local enabled = not (config.Disabled == true)
			local listeners: { (t: string) -> () } = {}
			local card, stroke = makeCardBase(ctx.Parent, p0, 50, 14)
			Utils.Padding(card, 10, 14, 10, 14)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Description or ""))
			local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -168, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = card }) :: Frame
			Utils.ListLayout(leftCol, 2)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
			local descLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Description or "", Visible = (config.Description ~= nil and config.Description ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
			local inputBox = Utils.Create("TextBox", { Name = "TextInput", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(156, 32), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.12, ClearTextOnFocus = config.ClearTextOnFocus == true, TextEditable = enabled, PlaceholderText = config.Placeholder or "Type here...", PlaceholderColor3 = p0.TextMuted, FontFace = Theme.Fonts.Medium, Text = currentText, TextColor3 = p0.TextPrimary, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Parent = card }) :: TextBox
			Utils.Corner(inputBox, 9) Utils.Padding(inputBox, 0, 10, 0, 10)
			local boxStroke = Utils.Stroke(inputBox, p0.Border, p0.BorderTransparency, 1)
			local focused = false
			local function sanitizeText(raw: string): string
				local s = if config.NumericOnly then string.gsub(raw, "[^%d%.%-]", "") else raw
				if config.MaxLength and #s > config.MaxLength then s = string.sub(s, 1, config.MaxLength) end
				return s
			end
			local function commit(enterPressed: boolean, silent: boolean?)
				local cleaned = sanitizeText(inputBox.Text)
				if inputBox.Text ~= cleaned then inputBox.Text = cleaned end
				currentText = cleaned
				if config.Flag then ctx.Flags[config.Flag] = currentText end
				if not silent then
					if config.Callback then task.spawn(config.Callback, currentText, enterPressed) end
					for _, fn in ipairs(table.clone(listeners)) do task.spawn(fn, currentText) end
				end
			end
			inputBox.Focused:Connect(function() focused = true local p = themeManager:Get() Motion.Tween(boxStroke, "Fast", { Color = p.Accent, Transparency = 0.25 }, "InputFocus") end)
			inputBox.FocusLost:Connect(function(enterPressed: boolean) focused = false local p = themeManager:Get() Motion.Tween(boxStroke, "Fast", { Color = p.Border, Transparency = p.BorderTransparency }, "InputFocus") commit(enterPressed, false) end)
			if config.LiveUpdate then inputBox:GetPropertyChangedSignal("Text"):Connect(function() commit(false, false) end) end
			bindTheme(function(p: ThemePalette)
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = if enabled then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				inputBox.BackgroundColor3 = p.InputBg inputBox.TextColor3 = if enabled then p.TextPrimary else p.TextMuted inputBox.PlaceholderColor3 = p.TextMuted
				if not focused then boxStroke.Color = p.Border boxStroke.Transparency = p.BorderTransparency end
			end)
			if config.Flag then ctx.Flags[config.Flag] = currentText end
			local handle = {} :: Types.InputHandle
			function handle:Set(t: string, silent: boolean?) inputBox.Text = sanitizeText(t) commit(false, silent) end
			function handle:Get(): string return currentText end
			function handle:Focus() inputBox:CaptureFocus() end
			function handle:SetEnabled(val: boolean) enabled = val inputBox.TextEditable = val end
			function handle:OnChanged(fn: (t: string) -> ()) table.insert(listeners, fn) end
			function handle:Destroy() card:Destroy() end
			if config.Flag then ctx.FlagRegistry[config.Flag] = { Get = function() return currentText end, Set = function(v: any, s: boolean?) if typeof(v) == "string" then handle:Set(v, s) end end } end
			return handle
		end
		function target:AddKeybind(config: Types.KeybindConfig): Types.KeybindHandle
			local p0 = themeManager:Get()
			local boundKey: Enum.KeyCode? = config.Default
			local mode: Types.KeybindMode = config.Mode or "Always"
			local enabled, listening, toggleState = not (config.Disabled == true), false, false
			local card, stroke = makeCardBase(ctx.Parent, p0, 48, 14)
			Utils.Padding(card, 10, 14, 10, 14)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Description or ""))
			local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -124, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = card }) :: Frame
			Utils.ListLayout(leftCol, 2)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
			local descLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Description or "", Visible = (config.Description ~= nil and config.Description ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
			local keyBtn = Utils.Create("TextButton", { Name = "KeyButton", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(112, 30), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.12, AutoButtonColor = false, Active = enabled, FontFace = Theme.Fonts.Bold, Text = if boundKey then boundKey.Name else "None", TextColor3 = p0.TextPrimary, TextSize = 13, Parent = card }) :: TextButton
			Utils.Corner(keyBtn, 8)
			local keyStroke = Utils.Stroke(keyBtn, p0.Border, p0.BorderTransparency, 1)
			local function updateKeyLabel()
				local p = themeManager:Get()
				if listening then keyBtn.Text = "Press key..." keyBtn.TextColor3 = p.Accent keyStroke.Color = p.Accent keyStroke.Transparency = 0.2
				else keyBtn.Text = if boundKey then boundKey.Name else "None" keyBtn.TextColor3 = if enabled then p.TextPrimary else p.TextMuted keyStroke.Color = p.Border keyStroke.Transparency = p.BorderTransparency end
			end
			keyBtn.Activated:Connect(function() if enabled then listening = true updateKeyLabel() end end)
			ctx.Cleanup:Add(UserInputService.InputBegan:Connect(function(input: InputObject, gameProcessedEvent: boolean)
				if listening then
					if input.UserInputType == Enum.UserInputType.Keyboard then
						if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then boundKey = nil
						elseif input.KeyCode ~= Enum.KeyCode.Unknown then boundKey = input.KeyCode end
						listening = false
						if config.Flag then ctx.Flags[config.Flag] = boundKey end
						updateKeyLabel()
					end
					return
				end
				if not enabled or gameProcessedEvent or not boundKey or input.KeyCode ~= boundKey then return end
				if mode == "Toggle" then toggleState = not toggleState if config.Callback then task.spawn(config.Callback, toggleState) end
				elseif mode == "Hold" then if config.Callback then task.spawn(config.Callback, true) end
				else if config.Callback then task.spawn(config.Callback, boundKey) end end
			end))
			ctx.Cleanup:Add(UserInputService.InputEnded:Connect(function(input: InputObject)
				if enabled and mode == "Hold" and boundKey and input.KeyCode == boundKey and config.Callback then task.spawn(config.Callback, false) end
			end))
			bindTheme(function(p: ThemePalette)
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = if enabled then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				keyBtn.BackgroundColor3 = p.InputBg updateKeyLabel()
			end)
			if config.Flag then ctx.Flags[config.Flag] = boundKey end
			local handle = {} :: Types.KeybindHandle
			function handle:Set(k: Enum.KeyCode?, _s: boolean?) boundKey = k listening = false if config.Flag then ctx.Flags[config.Flag] = boundKey end updateKeyLabel() end
			function handle:Get(): Enum.KeyCode? return boundKey end
			function handle:SetEnabled(val: boolean) enabled = val keyBtn.Active = val if not val then listening = false end updateKeyLabel() end
			function handle:Destroy() card:Destroy() end
			if config.Flag then ctx.FlagRegistry[config.Flag] = { Get = function() return boundKey end, Set = function(v: any, s: boolean?) if v == nil or typeof(v) == "EnumItem" then handle:Set(v, s) end end, Serialize = function() return if boundKey then boundKey.Name else nil end, Deserialize = function(raw: any) return if typeof(raw) == "string" and (Enum.KeyCode :: any)[raw] then (Enum.KeyCode :: any)[raw] else nil end } end
			return handle
		end
		function target:AddParagraph(config: Types.ParagraphConfig): Types.ParagraphHandle
			local p0 = themeManager:Get()
			local card, stroke = makeCardBase(ctx.Parent, p0, nil, 14)
			Utils.Padding(card, 13, 16, 13, 16) Utils.ListLayout(card, 4)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Content or ""))
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Bold, Text = config.Title or "", Visible = (config.Title ~= nil and config.Title ~= ""), TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = card }) :: TextLabel
			local bodyLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Content, TextColor3 = p0.TextSecondary, TextSize = 14, TextWrapped = true, LineHeight = 1.25, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = card }) :: TextLabel
			bindTheme(function(p: ThemePalette)
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = p.BorderTransparency titleLbl.TextColor3 = p.TextPrimary bodyLbl.TextColor3 = p.TextSecondary
			end)
			local handle = {} :: Types.ParagraphHandle
			function handle:Set(title: string?, content: string) titleLbl.Text = title or "" titleLbl.Visible = (title ~= nil and title ~= "") bodyLbl.Text = content end
			function handle:SetText(content: string) bodyLbl.Text = content end
			function handle:Destroy() card:Destroy() end
			return handle
		end
		function target:AddColorPicker(config: Types.ColorPickerConfig): Types.ColorPickerHandle
			local p0 = themeManager:Get()
			local currentColor = config.Default or p0.Accent
			local hue, sat, val = currentColor:ToHSV()
			local enabled, isOpen = not (config.Disabled == true), false
			local listeners: { (c: Color3) -> () } = {}
			local card, stroke = makeCardBase(ctx.Parent, p0, 48, 14)
			card.ClipsDescendants = true Utils.Padding(card, 10, 14, 10, 14) Utils.ListLayout(card, 10)
			registerSearch(ctx, card, (config.Title or "") .. " " .. (config.Description or ""))
			local headerBtn = Utils.Create("TextButton", { Size = UDim2.new(1, 0, 0, 28), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, AutoButtonColor = false, Active = enabled, Text = "", LayoutOrder = 1, Parent = card }) :: TextButton
			local leftCol = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -130, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = headerBtn }) :: Frame
			Utils.ListLayout(leftCol, 2)
			local titleLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.SemiBold, Text = config.Title, TextColor3 = p0.TextPrimary, TextSize = 15, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = leftCol }) :: TextLabel
			local descLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Regular, Text = config.Description or "", Visible = (config.Description ~= nil and config.Description ~= ""), TextColor3 = p0.TextSecondary, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = leftCol }) :: TextLabel
			local rightPreview = Utils.Create("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(118, 26), Parent = headerBtn }) :: Frame
			Utils.ListLayout(rightPreview, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
			local hexPreviewLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(66, 22), FontFace = Theme.Fonts.Medium, Text = Utils.ColorToHex(currentColor), TextColor3 = p0.TextSecondary, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right, LayoutOrder = 1, Parent = rightPreview }) :: TextLabel
			local swatchBtn = Utils.Create("Frame", { Size = UDim2.fromOffset(38, 22), BackgroundColor3 = currentColor, LayoutOrder = 2, Parent = rightPreview }) :: Frame
			Utils.Corner(swatchBtn, 7) Utils.Stroke(swatchBtn, p0.Border, 0.55, 1)
			local drawer = Utils.Create("Frame", { Name = "PickerDrawer", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Visible = false, LayoutOrder = 2, Parent = card }) :: Frame
			Utils.ListLayout(drawer, 8)
			local svBox = Utils.Create("TextButton", { Name = "SVBox", Size = UDim2.new(1, 0, 0, 118), BackgroundColor3 = Color3.fromHSV(hue, 1, 1), AutoButtonColor = false, Text = "", ClipsDescendants = true, LayoutOrder = 1, Parent = drawer }) :: TextButton
			Utils.Corner(svBox, 10)
			local satOverlay = Utils.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = false, Parent = svBox }) :: Frame
			Utils.Create("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }), Parent = satOverlay })
			local valOverlay = Utils.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Active = false, ZIndex = 2, Parent = svBox }) :: Frame
			Utils.Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }), Parent = valOverlay })
			local svCursor = Utils.Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(sat, 1 - val), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, ZIndex = 4, Parent = svBox }) :: Frame
			Utils.Corner(svCursor, 7) Utils.Stroke(svCursor, Color3.new(1, 1, 1), 0, 2)
			local hueBar = Utils.Create("TextButton", { Name = "HueBar", Size = UDim2.new(1, 0, 0, 16), BackgroundColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, Text = "", LayoutOrder = 2, Parent = drawer }) :: TextButton
			Utils.Corner(hueBar, 8)
			Utils.Create("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)), ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)), ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)), ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)), ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)) }), Parent = hueBar })
			local hueCursor = Utils.Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(hue, 0.5), Size = UDim2.fromOffset(10, 18), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, Parent = hueBar }) :: Frame
			Utils.Corner(hueCursor, 4) Utils.Stroke(hueCursor, Color3.new(0, 0, 0), 0.35, 1)
			local bottomRow = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28), LayoutOrder = 3, Parent = drawer }) :: Frame
			local presetsHost = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -102, 1, 0), Parent = bottomRow }) :: Frame
			Utils.ListLayout(presetsHost, 6, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
			local presets = config.Presets or { Color3.fromRGB(242, 166, 118), Color3.fromRGB(96, 165, 250), Color3.fromRGB(52, 211, 153), Color3.fromRGB(244, 114, 182), Color3.fromRGB(255, 189, 46), Color3.fromRGB(255, 95, 86) }
			local hexBox = Utils.Create("TextBox", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(92, 28), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.1, ClearTextOnFocus = false, FontFace = Theme.Fonts.Medium, Text = Utils.ColorToHex(currentColor), TextColor3 = p0.TextPrimary, TextSize = 13, Parent = bottomRow }) :: TextBox
			Utils.Corner(hexBox, 8) Utils.Stroke(hexBox, p0.Border, p0.BorderTransparency, 1)
			local function syncColorVisuals(silent: boolean?)
				currentColor = Color3.fromHSV(hue, sat, val)
				local hex = Utils.ColorToHex(currentColor)
				swatchBtn.BackgroundColor3 = currentColor svBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
				svCursor.Position = UDim2.fromScale(sat, 1 - val) hueCursor.Position = UDim2.fromScale(hue, 0.5) hexPreviewLbl.Text = hex
				if not hexBox:IsFocused() then hexBox.Text = hex end
				if config.Flag then ctx.Flags[config.Flag] = currentColor end
				if not silent then
					if config.Callback then task.spawn(config.Callback, currentColor) end
					for _, fn in ipairs(table.clone(listeners)) do task.spawn(fn, currentColor) end
				end
			end
			for i, preset in ipairs(presets) do
				local pBtn = Utils.Create("TextButton", { Size = UDim2.fromOffset(22, 22), BackgroundColor3 = preset, AutoButtonColor = false, Text = "", LayoutOrder = i, Parent = presetsHost }) :: TextButton
				Utils.Corner(pBtn, 6) Utils.Stroke(pBtn, Color3.new(1, 1, 1), 0.6, 1)
				pBtn.Activated:Connect(function() if enabled then hue, sat, val = preset:ToHSV() syncColorVisuals(false) end end)
			end
			local function updateSVFromPos(pos: Vector2)
				local absSize = svBox.AbsoluteSize
				if absSize.X <= 0 or absSize.Y <= 0 then return end
				sat = math.clamp((pos.X - svBox.AbsolutePosition.X) / absSize.X, 0, 1)
				val = 1 - math.clamp((pos.Y - svBox.AbsolutePosition.Y) / absSize.Y, 0, 1)
				syncColorVisuals(false)
			end
			local svDragging, hueDragging = false, false
			svBox.InputBegan:Connect(function(input: InputObject)
				if enabled and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					svDragging = true updateSVFromPos(Vector2.new(input.Position.X, input.Position.Y))
				end
			end)
			local function updateHueFromPos(pos: Vector2)
				local absSize = hueBar.AbsoluteSize
				if absSize.X <= 0 then return end
				hue = math.clamp((pos.X - hueBar.AbsolutePosition.X) / absSize.X, 0, 0.999)
				syncColorVisuals(false)
			end
			hueBar.InputBegan:Connect(function(input: InputObject)
				if enabled and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					hueDragging = true updateHueFromPos(Vector2.new(input.Position.X, input.Position.Y))
				end
			end)
			ctx.Cleanup:Add(UserInputService.InputChanged:Connect(function(input: InputObject)
				if enabled and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					if svDragging then updateSVFromPos(Vector2.new(input.Position.X, input.Position.Y))
					elseif hueDragging then updateHueFromPos(Vector2.new(input.Position.X, input.Position.Y)) end
				end
			end))
			ctx.Cleanup:Add(UserInputService.InputEnded:Connect(function(input: InputObject)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					svDragging = false hueDragging = false
				end
			end))
			hexBox.FocusLost:Connect(function()
				local parsed = Utils.HexToColor(hexBox.Text)
				if parsed then hue, sat, val = parsed:ToHSV() syncColorVisuals(false) else hexBox.Text = Utils.ColorToHex(currentColor) end
			end)
			headerBtn.Activated:Connect(function() if enabled then isOpen = not isOpen drawer.Visible = isOpen end end)
			bindTheme(function(p: ThemePalette)
				card.BackgroundColor3 = p.CardBg card.BackgroundTransparency = Theme.ComputeGlassTransparency(p.CardTransparency)
				stroke.Color = p.Border stroke.Transparency = if enabled then p.BorderTransparency else 0.9
				titleLbl.TextColor3 = if enabled then p.TextPrimary else p.TextMuted descLbl.TextColor3 = if enabled then p.TextSecondary else p.TextMuted
				hexPreviewLbl.TextColor3 = p.TextSecondary hexBox.BackgroundColor3 = p.InputBg hexBox.TextColor3 = p.TextPrimary
			end)
			if config.Flag then ctx.Flags[config.Flag] = currentColor end
			local handle = {} :: Types.ColorPickerHandle
			function handle:Set(c: Color3, silent: boolean?) hue, sat, val = c:ToHSV() syncColorVisuals(silent) end
			function handle:Get(): Color3 return currentColor end
			function handle:SetEnabled(v: boolean) enabled = v headerBtn.Active = v if not v then isOpen = false drawer.Visible = false end end
			function handle:OnChanged(fn: (c: Color3) -> ()) table.insert(listeners, fn) end
			function handle:Destroy() card:Destroy() end
			if config.Flag then ctx.FlagRegistry[config.Flag] = { Get = function() return currentColor end, Set = function(v: any, s: boolean?) if typeof(v) == "Color3" then handle:Set(v, s) end end, Serialize = function() return { R = math.round(currentColor.R * 255), G = math.round(currentColor.G * 255), B = math.round(currentColor.B * 255) } end, Deserialize = function(raw: any) return if typeof(raw) == "table" and raw.R and raw.G and raw.B then Color3.fromRGB(raw.R, raw.G, raw.B) else nil end } end
			return handle
		end
		function target:AddDivider(labelText: string?)
			local p0 = themeManager:Get()
			local row = Utils.Create("Frame", { Name = "Divider", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, if labelText and labelText ~= "" then 22 else 10), LayoutOrder = nextLayoutOrder(ctx.Parent), Parent = ctx.Parent }) :: Frame
			local lineLeft = Utils.Create("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = if labelText and labelText ~= "" then UDim2.new(0.5, -56, 0, 1) else UDim2.new(1, 0, 0, 1), BackgroundColor3 = p0.Border, BackgroundTransparency = 0.88, BorderSizePixel = 0, Parent = row }) :: Frame
			local lineRight: Frame? = nil
			local lbl: TextLabel? = nil
			if labelText and labelText ~= "" then
				lbl = Utils.Create("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(104, 18), BackgroundTransparency = 1, FontFace = Theme.Fonts.SemiBold, Text = string.upper(labelText), TextColor3 = p0.TextMuted, TextSize = 12, Parent = row }) :: TextLabel
				lineRight = Utils.Create("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0.5, -56, 0, 1), BackgroundColor3 = p0.Border, BackgroundTransparency = 0.88, BorderSizePixel = 0, Parent = row }) :: Frame
			end
			bindTheme(function(p: ThemePalette) lineLeft.BackgroundColor3 = p.Border if lineRight then lineRight.BackgroundColor3 = p.Border end if lbl then lbl.TextColor3 = p.TextMuted end end)
			return { Destroy = function() row:Destroy() end }
		end
		function target:AddLabel(textOrConfig: string | Types.LabelConfig): Types.LabelHandle
			local cfg: Types.LabelConfig = if typeof(textOrConfig) == "string" then { Text = textOrConfig } else textOrConfig
			local p0 = themeManager:Get()
			local customColor = cfg.Accent
			local lbl = Utils.Create("TextLabel", { Name = "LabelControl", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Theme.Fonts.Medium, Text = cfg.Text, TextColor3 = customColor or p0.TextSecondary, TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = nextLayoutOrder(ctx.Parent), Parent = ctx.Parent }) :: TextLabel
			Utils.Padding(lbl, 2, 4, 2, 4) registerSearch(ctx, lbl, cfg.Text)
			bindTheme(function(p: ThemePalette) lbl.TextColor3 = customColor or p.TextSecondary end)
			local handle = {} :: Types.LabelHandle
			function handle:SetText(t: string) lbl.Text = t end
			function handle:SetColor(c: Color3?) customColor = c lbl.TextColor3 = c or themeManager:Get().TextSecondary end
			function handle:Destroy() lbl:Destroy() end
			return handle
		end
	end
	function Controls.CreateSection(parent: Instance, configOrTitle: string | Types.SectionConfig, baseCtx: BuilderContext): Types.SectionHandle
		local cfg: Types.SectionConfig = if typeof(configOrTitle) == "string" then { Title = configOrTitle } else configOrTitle
		local p0 = baseCtx.ThemeManager:Get()
		local collapsible, collapsed = cfg.Collapsible == true, cfg.Collapsed == true
		local sectionFrame = Utils.Create("Frame", { Name = "Section_" .. cfg.Title, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = nextLayoutOrder(parent), Parent = parent }) :: Frame
		Utils.ListLayout(sectionFrame, 8)
		local headerBtn = Utils.Create("TextButton", { Name = "SectionHeader", Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, AutoButtonColor = false, Active = collapsible, Selectable = collapsible, Text = "", LayoutOrder = 1, Parent = sectionFrame }) :: TextButton
		local headerLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Position = UDim2.fromOffset(2, 0), Size = UDim2.new(1, -24, 1, 0), FontFace = Theme.Fonts.SemiBold, Text = string.upper(cfg.Title), TextColor3 = p0.TextMuted, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Parent = headerBtn }) :: TextLabel
		local arrowLbl: TextLabel? = nil
		if collapsible then arrowLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -4, 0.5, 0), Size = UDim2.fromOffset(18, 18), FontFace = Theme.Fonts.Bold, Text = if collapsed then "▸" else "▾", TextColor3 = p0.TextMuted, TextSize = 13, Parent = headerBtn }) :: TextLabel end
		local body = Utils.Create("Frame", { Name = "SectionBody", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Visible = not collapsed, LayoutOrder = 2, Parent = sectionFrame }) :: Frame
		Utils.ListLayout(body, 9)
		baseCtx.Cleanup:Add(baseCtx.ThemeManager:OnChanged(function(p: ThemePalette) headerLbl.TextColor3 = p.TextMuted if arrowLbl then arrowLbl.TextColor3 = p.TextMuted end end))
		local handle = {} :: Types.SectionHandle
		local sectionCtx: BuilderContext = { Parent = body, ThemeManager = baseCtx.ThemeManager, Cleanup = baseCtx.Cleanup, Flags = baseCtx.Flags, FlagRegistry = baseCtx.FlagRegistry, SearchRegistry = baseCtx.SearchRegistry, Notify = baseCtx.Notify, SectionRef = { Frame = sectionFrame, Body = body } }
		Controls.AttachBuilder(handle, sectionCtx)
		function handle:SetCollapsed(val: boolean) collapsed = val body.Visible = not val if arrowLbl then arrowLbl.Text = if val then "▸" else "▾" end end
		if collapsible then headerBtn.Activated:Connect(function() handle:SetCollapsed(not collapsed) end) end
		function handle:SetTitle(t: string) headerLbl.Text = string.upper(t) end
		function handle:Destroy() sectionFrame:Destroy() end
		return handle
	end
	return Controls
end
__modules["MacHubUI"] = function()
	local Players = game:GetService("Players")
	local GuiService = game:GetService("GuiService")
	local UserInputService = game:GetService("UserInputService")
	local Workspace = game:GetService("Workspace")
	local Types = __require("Types")
	local Theme = __require("Theme")
	local Motion = __require("Motion")
	local Utils = __require("Utils")
	local Notifications = __require("Notifications")
	local Controls = __require("Controls")
	type WindowConfig = Types.WindowConfig
	type WindowHandle = Types.WindowHandle
	type TabConfig = Types.TabConfig
	type TabHandle = Types.TabHandle
	local MacHubUI = {}
	MacHubUI.Version = "1.0.0"
	MacHubUI.Themes = Theme.Presets
	function MacHubUI:CreateWindow(config: WindowConfig): WindowHandle
		local cfg: WindowConfig = config or {}
		local cleanup = Utils.CreateCleanup()
		local themeManager = Theme.CreateManager(cfg.Theme)
		cleanup:Add(themeManager)
		local localPlayer = Players.LocalPlayer
		local targetParent: Instance = cfg.Parent or (if localPlayer then localPlayer:WaitForChild("PlayerGui") else game:GetService("StarterGui"))
		local hideKey: Enum.KeyCode? = if cfg.HideKey ~= nil then cfg.HideKey else Enum.KeyCode.RightShift
		local pauseKey: Enum.KeyCode? = if cfg.PauseKey ~= nil then cfg.PauseKey else Enum.KeyCode.F6
		local baseSize = cfg.Size or Vector2.new(680, 450)
		local expandedSize = cfg.ExpandedSize or Vector2.new(840, 550)
		local currentSize = baseSize
		local minResizeSize, maxResizeSize = Vector2.new(520, 340), Vector2.new(1080, 720)
		local foldedHeight, sidebarWidth = 76, 178
		local customBg: any = cfg.Background
		local isVisible, isFolded, isExpanded, isPaused, visibilityIntent = true, false, false, false, 0
		local p0 = themeManager:Get()
		local rootFolder = Utils.Create("Folder", { Name = cfg.Title or "MacHubUI", Parent = targetParent }) :: Folder
		cleanup:Add(rootFolder)
		local mainFolder = Utils.Create("Folder", { Name = "Main", Parent = rootFolder }) :: Folder
		local notifFolder = Utils.Create("Folder", { Name = "Notifications", Parent = rootFolder }) :: Folder
		local screenGui = Utils.Create("ScreenGui", { Name = "MacHubUI_" .. (cfg.Title or "Hub"), ResetOnSpawn = false, ScreenInsets = Enum.ScreenInsets.None, SafeAreaCompatibility = Enum.SafeAreaCompatibility.None, DisplayOrder = cfg.DisplayOrder or 50, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = mainFolder }) :: ScreenGui
		cleanup:Add(screenGui)
		local notifController = Notifications.Create(notifFolder, themeManager, (cfg.DisplayOrder or 50) + 10)
		cleanup:Add(notifController)
		local showRestore = cfg.ShowRestoreButton ~= false
		local restoreBtn = Utils.Create("TextButton", { Name = "RestoreHubButton", AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 18, 0, 18), Size = UDim2.fromOffset(124, 44), BackgroundColor3 = p0.ShellBg, BackgroundTransparency = Theme.ComputeGlassTransparency(p0.ShellTransparency), AutoButtonColor = false, Visible = false, Text = "", ZIndex = 40, Parent = screenGui }) :: TextButton
		Utils.Corner(restoreBtn, 22)
		local restoreStroke = Utils.Stroke(restoreBtn, p0.Border, p0.BorderStrongTransparency, 1)
		Motion.AttachPressPop(restoreBtn, restoreBtn, 0.96)
		local restoreDragStart: Vector2? = nil
		local restoreStartPos: Vector2? = nil
		local restoreDragged = false
		restoreBtn.InputBegan:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				restoreDragStart = Vector2.new(input.Position.X, input.Position.Y)
				restoreStartPos = restoreBtn.AbsolutePosition - screenGui.AbsolutePosition
				restoreDragged = false
			end
		end)
		cleanup:Add(UserInputService.InputChanged:Connect(function(input: InputObject)
			if not restoreDragStart or not restoreStartPos then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local pos = Vector2.new(input.Position.X, input.Position.Y)
				local delta = pos - restoreDragStart
				if not restoreDragged and delta.Magnitude >= 6 then restoreDragged = true end
				if restoreDragged then
					local pSize, rSize = screenGui.AbsoluteSize, restoreBtn.AbsoluteSize
					restoreBtn.Position = UDim2.fromOffset(math.clamp(restoreStartPos.X + delta.X, 8, math.max(8, pSize.X - rSize.X - 8)), math.clamp(restoreStartPos.Y + delta.Y, 8, math.max(8, pSize.Y - rSize.Y - 8)))
				end
			end
		end))
		cleanup:Add(UserInputService.InputEnded:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				restoreDragStart = nil restoreStartPos = nil
			end
		end))
		local restoreRow = Utils.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = restoreBtn }) :: Frame
		Utils.ListLayout(restoreRow, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
		local restoreDot = Utils.Create("Frame", { Size = UDim2.fromOffset(9, 9), BackgroundColor3 = p0.Accent, BorderSizePixel = 0, LayoutOrder = 1, Parent = restoreRow }) :: Frame
		Utils.Corner(restoreDot, 5)
		local restoreLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), FontFace = Theme.Fonts.Bold, Text = "Open Hub", TextColor3 = p0.TextPrimary, TextSize = 14, LayoutOrder = 2, Parent = restoreRow }) :: TextLabel
		local mainWindow = Utils.Create("Frame", { Name = "MainWindow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(baseSize.X, baseSize.Y), BackgroundTransparency = 1, SelectionGroup = true, Parent = screenGui }) :: Frame
		local _ = Workspace
		local _getScale = Utils.AttachResponsiveScale(mainWindow, baseSize.X + 40, baseSize.Y + 40, 0.68, 1.15, cleanup)
		local shadowOuter = Utils.Create("Frame", { Name = "ShadowOuter", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 6), Size = UDim2.new(1, 18, 1, 18), BackgroundColor3 = p0.ShadowColor, BackgroundTransparency = 0.72, BorderSizePixel = 0, Active = false, ZIndex = 0, Parent = mainWindow }) :: Frame
		Utils.Corner(shadowOuter, 24)
		local shadowInner = Utils.Create("Frame", { Name = "ShadowInner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 3), Size = UDim2.new(1, 8, 1, 8), BackgroundColor3 = p0.ShadowColor, BackgroundTransparency = 0.62, BorderSizePixel = 0, Active = false, ZIndex = 0, Parent = mainWindow }) :: Frame
		Utils.Corner(shadowInner, 21)
		local shell = Utils.Create("Frame", { Name = "GlassShell", Size = UDim2.fromScale(1, 1), BackgroundColor3 = p0.ShellBg, BackgroundTransparency = Theme.ComputeGlassTransparency(p0.ShellTransparency), ClipsDescendants = true, ZIndex = 1, Parent = mainWindow }) :: Frame
		Utils.Corner(shell, 18)
		local shellStroke = Utils.Stroke(shell, p0.Border, p0.BorderTransparency, 1)
		local shellGrad = Utils.Create("UIGradient", { Rotation = 115, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 206, 202)) }), Parent = shell }) :: UIGradient
		local bgImage = Utils.Create("ImageLabel", { Name = "CustomBgImage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ImageTransparency = 0.72, ScaleType = Enum.ScaleType.Crop, Visible = false, Active = false, ZIndex = 1, Parent = shell }) :: ImageLabel
		Utils.Corner(bgImage, 18)
		local accentGlow = Utils.Create("Frame", { Name = "AccentGlow", Size = UDim2.fromScale(1, 1), BackgroundColor3 = p0.Accent, BackgroundTransparency = 0.92, BorderSizePixel = 0, Active = false, ZIndex = 1, Parent = shell }) :: Frame
		Utils.Corner(accentGlow, 18)
		Utils.Create("UIGradient", { Rotation = 135, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(0.55, 0.85), NumberSequenceKeypoint.new(1, 1) }), Parent = accentGlow })
		local function applyBackground(p: Types.ThemePalette)
			local bgColor = if customBg and customBg.Color then customBg.Color else p.ShellBg
			local baseTrans = if customBg and customBg.Transparency ~= nil then customBg.Transparency else p.ShellTransparency
			shell.BackgroundColor3 = bgColor
			if isVisible then shell.BackgroundTransparency = Theme.ComputeGlassTransparency(baseTrans) end
			if customBg and customBg.Gradient then
				shellGrad.Rotation = customBg.Gradient.Rotation or 115
				shellGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, customBg.Gradient.Color1), ColorSequenceKeypoint.new(1, customBg.Gradient.Color2) })
				shell.BackgroundColor3 = Color3.new(1, 1, 1)
			else
				shellGrad.Rotation = 115
				shellGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 206, 202)) })
			end
			if customBg and customBg.Image and customBg.Image ~= "" then
				bgImage.Image = customBg.Image bgImage.ImageTransparency = customBg.ImageTransparency or 0.72 bgImage.Visible = true
			else
				bgImage.Image = "" bgImage.Visible = false
			end
			accentGlow.BackgroundColor3 = p.Accent
			accentGlow.Visible = if customBg and customBg.AccentGlow == false then false else true
		end
		applyBackground(p0)
		local header = Utils.Create("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, foldedHeight), BackgroundTransparency = 1, ZIndex = 5, Parent = shell }) :: Frame
		local headerDivider = Utils.Create("Frame", { Name = "HeaderDivider", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = p0.Border, BackgroundTransparency = 0.91, BorderSizePixel = 0, Parent = header }) :: Frame
		local dragArea = Utils.Create("Frame", { Name = "DragArea", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Active = true, ZIndex = 5, Parent = header }) :: Frame
		local dragStartPos: Vector2? = nil
		local winStartCenter: Vector2? = nil
		local dragTweenInfo = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		dragArea.InputBegan:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
				winStartCenter = (mainWindow.AbsolutePosition - screenGui.AbsolutePosition) + (mainWindow.AbsoluteSize * 0.5)
			end
		end)
		cleanup:Add(UserInputService.InputChanged:Connect(function(input: InputObject)
			if not dragStartPos or not winStartCenter then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local inputPos = Vector2.new(input.Position.X, input.Position.Y)
				local parentSize = screenGui.AbsoluteSize
				local halfW, halfH = mainWindow.AbsoluteSize.X * 0.5, mainWindow.AbsoluteSize.Y * 0.5
				local target = winStartCenter + (inputPos - dragStartPos)
				local cx = math.clamp(target.X, math.min(halfW, parentSize.X * 0.5), math.max(parentSize.X - halfW, parentSize.X * 0.5))
				local cy = math.clamp(target.Y, math.min(halfH, parentSize.Y * 0.5), math.max(parentSize.Y - halfH, parentSize.Y * 0.5))
				Motion.Tween(mainWindow, dragTweenInfo, { Position = UDim2.fromOffset(cx, cy) }, "WinDrag")
			end
		end))
		cleanup:Add(UserInputService.InputEnded:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragStartPos = nil winStartCenter = nil
			end
		end))
		local headerLeft = Utils.Create("Frame", { Name = "HeaderLeft", BackgroundTransparency = 1, Position = UDim2.fromOffset(20, 14), Size = UDim2.new(0.62, -20, 1, -22), ZIndex = 7, Parent = header }) :: Frame
		local trafficRow = Utils.Create("Frame", { Name = "TrafficLights", BackgroundTransparency = 1, Size = UDim2.fromOffset(66, 16), ZIndex = 8, Parent = headerLeft }) :: Frame
		Utils.ListLayout(trafficRow, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
		local function makeTrafficDot(name: string, color: Color3, order: number, onClick: () -> ()): TextButton
			local dotBtn = Utils.Create("TextButton", { Name = name, Size = UDim2.fromOffset(13, 13), BackgroundColor3 = color, AutoButtonColor = false, Text = "", LayoutOrder = order, ZIndex = 9, Parent = trafficRow }) :: TextButton
			Utils.Corner(dotBtn, 7) Motion.AttachPressPop(dotBtn, dotBtn, 0.88) dotBtn.Activated:Connect(onClick) return dotBtn
		end
		local titleRow = Utils.Create("Frame", { Name = "TitleRow", BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 21), Size = UDim2.new(1, 0, 0, 26), ZIndex = 8, Parent = headerLeft }) :: Frame
		Utils.ListLayout(titleRow, 10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
		local titleLabel = Utils.Create("TextLabel", { Name = "HubTitle", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 26), FontFace = Theme.Fonts.Bold, Text = cfg.Title or "MacHubUI", TextColor3 = p0.TextPrimary, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, ZIndex = 8, Parent = titleRow }) :: TextLabel
		local pausedBadge = Utils.Create("TextLabel", { Name = "PausedBadge", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundColor3 = p0.Warning, BackgroundTransparency = 0.82, FontFace = Theme.Fonts.Bold, Text = "PAUSED", TextColor3 = p0.Warning, TextSize = 12, Visible = false, LayoutOrder = 2, ZIndex = 8, Parent = titleRow }) :: TextLabel
		Utils.Corner(pausedBadge, 6) Utils.Padding(pausedBadge, 0, 7, 0, 7)
		local headerRight = Utils.Create("Frame", { Name = "HeaderRight", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -20, 0, 14), Size = UDim2.new(0.45, 0, 1, -22), ZIndex = 7, Parent = header }) :: Frame
		local legendRow = Utils.Create("Frame", { Name = "LegendRow", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(1, 0, 0, 18), ZIndex = 8, Parent = headerRight }) :: Frame
		Utils.ListLayout(legendRow, 12, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
		local function makeLegendItem(text: string, color: Color3, order: number, onClick: () -> ()): (TextButton, Frame, TextLabel)
			local btn = Utils.Create("TextButton", { Name = "Legend_" .. text, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, AutoButtonColor = false, Text = "", LayoutOrder = order, ZIndex = 9, Parent = legendRow }) :: TextButton
			Utils.ListLayout(btn, 5, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
			local d = Utils.Create("Frame", { Size = UDim2.fromOffset(7, 7), BackgroundColor3 = color, BorderSizePixel = 0, LayoutOrder = 1, Parent = btn }) :: Frame
			Utils.Corner(d, 4)
			local l = Utils.Create("TextLabel", { BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18), FontFace = Theme.Fonts.Medium, Text = text, TextColor3 = p0.TextMuted, TextSize = 12, LayoutOrder = 2, Parent = btn }) :: TextLabel
			btn.Activated:Connect(onClick) return btn, d, l
		end
		local hintLabel = Utils.Create("TextLabel", { Name = "KeybindHint", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 24), Size = UDim2.new(1, 0, 0, 20), FontFace = Theme.Fonts.Regular, Text = "", TextColor3 = p0.TextMuted, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 8, Parent = headerRight }) :: TextLabel
		local function refreshKeybindHint()
			local parts: { string } = {}
			if hideKey then table.insert(parts, hideKey.Name .. " to hide") end
			if pauseKey then table.insert(parts, pauseKey.Name .. " pauses") end
			if cfg.Subtitle and cfg.Subtitle ~= "" then table.insert(parts, cfg.Subtitle) end
			hintLabel.Text = table.concat(parts, " · ")
		end
		refreshKeybindHint()
		local bodyContainer = Utils.Create("Frame", { Name = "BodyContainer", Position = UDim2.fromOffset(0, foldedHeight), Size = UDim2.new(1, 0, 1, -foldedHeight), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 2, Parent = shell }) :: Frame
		local sidebar = Utils.Create("Frame", { Name = "Sidebar", Size = UDim2.new(0, sidebarWidth, 1, 0), BackgroundColor3 = p0.SidebarBg, BackgroundTransparency = Theme.ComputeGlassTransparency(p0.SidebarTransparency), BorderSizePixel = 0, ZIndex = 3, Parent = bodyContainer }) :: Frame
		local sidebarBorder = Utils.Create("Frame", { Name = "SidebarBorder", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = p0.Border, BackgroundTransparency = 0.90, BorderSizePixel = 0, Parent = sidebar }) :: Frame
		local menuHeader = Utils.Create("TextLabel", { Name = "MenuLabel", BackgroundTransparency = 1, Position = UDim2.fromOffset(20, 14), Size = UDim2.new(1, -28, 0, 16), FontFace = Theme.Fonts.SemiBold, Text = "MENU", TextColor3 = p0.TextMuted, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Parent = sidebar }) :: TextLabel
		local showProfile = cfg.ShowProfile ~= false
		local profileHeight = if showProfile then 68 else 12
		local tabListScroll = Utils.Create("ScrollingFrame", { Name = "TabList", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 1, -(38 + profileHeight)), AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 2, ScrollBarImageColor3 = p0.Accent, Parent = sidebar }) :: ScrollingFrame
		Utils.ListLayout(tabListScroll, 4)
		local profileFrame: Frame? = nil
		local profileNameLbl: TextLabel? = nil
		local profileUserLbl: TextLabel? = nil
		local avatarCircle: Frame? = nil
		local avatarStroke: UIStroke? = nil
		if showProfile then
			local displayName = cfg.ProfileDisplayName or (if localPlayer then localPlayer.DisplayName else "Player")
			local username = cfg.ProfileUsername or (if localPlayer then localPlayer.Name else "Player")
			local userId = cfg.ProfileUserId or (if localPlayer then localPlayer.UserId else 0)
			local pf = Utils.Create("Frame", { Name = "ProfileCard", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -14), Size = UDim2.new(1, -26, 0, 44), BackgroundTransparency = 1, Parent = sidebar }) :: Frame
			profileFrame = pf
			local avCircle = Utils.Create("Frame", { Name = "AvatarCircle", Size = UDim2.fromOffset(38, 38), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = p0.CardBg, ClipsDescendants = true, Parent = pf }) :: Frame
			Utils.Corner(avCircle, 19) avatarStroke = Utils.Stroke(avCircle, p0.Border, 0.55, 1.5) avatarCircle = avCircle
			local avFallback = Utils.Create("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, FontFace = Theme.Fonts.Bold, Text = "?", TextColor3 = p0.TextPrimary, TextSize = 14, Parent = avCircle }) :: TextLabel
			local avImg = Utils.Create("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = "", Parent = avCircle }) :: ImageLabel
			Utils.Corner(avImg, 19) Utils.LoadAvatarHeadshot(avImg, avFallback, userId, displayName)
			local pTextCol = Utils.Create("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(48, 2), Size = UDim2.new(1, -48, 1, -4), Parent = pf }) :: Frame
			Utils.ListLayout(pTextCol, 1, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
			profileNameLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18), FontFace = Theme.Fonts.Bold, Text = displayName, TextColor3 = p0.TextPrimary, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = pTextCol }) :: TextLabel
			profileUserLbl = Utils.Create("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 15), FontFace = Theme.Fonts.Regular, Text = "@" .. username, TextColor3 = p0.TextMuted, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = pTextCol }) :: TextLabel
		end
		local resizeGrip = Utils.Create("TextButton", { Name = "ResizeGrip", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -2, 1, -2), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, AutoButtonColor = false, Text = "◢", FontFace = Theme.Fonts.Bold, TextSize = 12, TextColor3 = p0.TextMuted, TextTransparency = 0.45, ZIndex = 12, Parent = shell }) :: TextButton
		local resizeStartPos: Vector2? = nil
		local resizeStartSize: Vector2? = nil
		local resizeTweenInfo = TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		resizeGrip.InputBegan:Connect(function(input: InputObject)
			if not isFolded and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				resizeStartPos = Vector2.new(input.Position.X, input.Position.Y) resizeStartSize = currentSize
			end
		end)
		cleanup:Add(UserInputService.InputChanged:Connect(function(input: InputObject)
			if not resizeStartPos or not resizeStartSize or isFolded then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local delta = Vector2.new(input.Position.X, input.Position.Y) - resizeStartPos
				local nw = math.clamp(math.round(resizeStartSize.X + delta.X), minResizeSize.X, maxResizeSize.X)
				local nh = math.clamp(math.round(resizeStartSize.Y + delta.Y), minResizeSize.Y, maxResizeSize.Y)
				currentSize = Vector2.new(nw, nh)
				Motion.Tween(mainWindow, resizeTweenInfo, { Size = UDim2.fromOffset(nw, nh) }, "WinSize")
			end
		end))
		cleanup:Add(UserInputService.InputEnded:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then resizeStartPos = nil resizeStartSize = nil end
		end))
		local contentArea = Utils.Create("Frame", { Name = "ContentArea", Position = UDim2.fromOffset(sidebarWidth, 0), Size = UDim2.new(1, -sidebarWidth, 1, 0), BackgroundTransparency = 1, ZIndex = 2, Parent = bodyContainer }) :: Frame
		local searchOffset = if cfg.Searchable then 50 else 0
		local searchInput: TextBox? = nil
		local searchStroke: UIStroke? = nil
		if cfg.Searchable then
			local searchHost = Utils.Create("Frame", { Name = "SearchHost", BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -32, 0, 34), Parent = contentArea }) :: Frame
			local sb = Utils.Create("TextBox", { Name = "GlobalSearch", Size = UDim2.fromScale(1, 1), BackgroundColor3 = p0.InputBg, BackgroundTransparency = 0.15, ClearTextOnFocus = false, PlaceholderText = "Search controls...", PlaceholderColor3 = p0.TextMuted, FontFace = Theme.Fonts.Regular, Text = "", TextColor3 = p0.TextPrimary, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Parent = searchHost }) :: TextBox
			Utils.Corner(sb, 10) Utils.Padding(sb, 0, 12, 0, 12) searchStroke = Utils.Stroke(sb, p0.Border, p0.BorderTransparency, 1) searchInput = sb
		end
		local pagesHost = Utils.Create("Frame", { Name = "PagesHost", Position = UDim2.fromOffset(0, searchOffset), Size = UDim2.new(1, 0, 1, -searchOffset), BackgroundTransparency = 1, ClipsDescendants = true, Parent = contentArea }) :: Frame
		local flags: { [string]: any }, flagRegistry: { [string]: any }, searchRegistry: { any } = {}, {}, {}
		type InternalTab = { Name: string, Handle: TabHandle, Button: TextButton, Indicator: Frame, TitleLabel: TextLabel, Chevron: TextLabel, BadgeLabel: TextLabel, Page: ScrollingFrame }
		local tabs: { InternalTab } = {}
		local activeTab: InternalTab? = nil
		local function refreshTabVisuals()
			local p = themeManager:Get()
			for _, t in ipairs(tabs) do
				local selected = (t == activeTab)
				Motion.Tween(t.Button, "Fast", { BackgroundColor3 = if selected then p.CardBg else p.SidebarBg, BackgroundTransparency = if selected then 0.55 else 1 }, "TabBg")
				t.Indicator.Visible = selected t.Indicator.BackgroundColor3 = p.Accent
				t.TitleLabel.FontFace = if selected then Theme.Fonts.Bold else Theme.Fonts.Medium
				t.TitleLabel.TextColor3 = if selected then p.TextPrimary else p.TextSecondary
				t.Chevron.Visible = selected t.Chevron.TextColor3 = p.TextPrimary
				t.BadgeLabel.BackgroundColor3 = p.Accent t.BadgeLabel.TextColor3 = p.Accent
			end
		end
		local function selectInternalTab(target: InternalTab)
			if activeTab == target then return end
			activeTab = target
			for _, t in ipairs(tabs) do
				local isTarget = (t == target)
				t.Page.Visible = isTarget
				if isTarget then
					if Motion.IsReducedMotion() then t.Page.Position = UDim2.fromOffset(0, 0)
					else t.Page.Position = UDim2.fromOffset(0, 8) Motion.Tween(t.Page, "Fast", { Position = UDim2.fromOffset(0, 0) }, "TabSlide") end
				end
			end
			refreshTabVisuals()
		end
		if searchInput then
			searchInput:GetPropertyChangedSignal("Text"):Connect(function()
				local q = string.lower(searchInput.Text)
				local sectionVisibility: { [any]: boolean } = {}
				for _, item in ipairs(searchRegistry) do
					if item.Element.Parent then
						local match = (q == "") or (string.find(item.SearchText, q, 1, true) ~= nil)
						item.Element.Visible = match
						if item.SectionRef then
							if match then sectionVisibility[item.SectionRef] = true elseif sectionVisibility[item.SectionRef] == nil then sectionVisibility[item.SectionRef] = false end
						end
					end
				end
				for secRef, hasMatch in pairs(sectionVisibility) do if secRef.Frame and secRef.Frame.Parent then secRef.Frame.Visible = (q == "") or hasMatch end end
			end)
		end
		local window = {} :: WindowHandle
		window.Flags = flags
		function window:SetVisible(visible: boolean)
			visibilityIntent += 1 local intent = visibilityIntent isVisible = visible
			if visible then
				restoreBtn.Visible = false mainWindow.Visible = true
				local targetSize = if isFolded then UDim2.fromOffset(if isExpanded then expandedSize.X else baseSize.X, foldedHeight) else UDim2.fromOffset(if isExpanded then expandedSize.X else baseSize.X, if isExpanded then expandedSize.Y else baseSize.Y)
				local p = themeManager:Get()
				Motion.Tween(shell, "Reveal", { BackgroundTransparency = Theme.ComputeGlassTransparency(p.ShellTransparency) }, "WinVis")
				Motion.Tween(shellStroke, "Reveal", { Transparency = p.BorderTransparency }, "WinStrokeVis")
				Motion.Tween(mainWindow, "Reveal", { Size = targetSize }, "WinSize")
				if UserInputService.GamepadEnabled and #tabs > 0 then pcall(function() GuiService.SelectedObject = tabs[1].Button end) end
			else
				Motion.Tween(shellStroke, "Exit", { Transparency = 1 }, "WinStrokeVis")
				Motion.Tween(shell, "Exit", { BackgroundTransparency = 1 }, "WinVis", function(state: Enum.PlaybackState)
					if state == Enum.PlaybackState.Completed and visibilityIntent == intent then mainWindow.Visible = false if showRestore then restoreBtn.Visible = true end end
				end)
			end
		end
		function window:Toggle() window:SetVisible(not isVisible) end
		function window:SetFolded(folded: boolean)
			isFolded = folded
			bodyContainer.Visible = not folded resizeGrip.Visible = not folded
			Motion.Tween(mainWindow, "Standard", { Size = UDim2.fromOffset(currentSize.X, if folded then foldedHeight else currentSize.Y) }, "WinSize")
		end
		function window:SetExpanded(expanded: boolean)
			isExpanded = expanded
			if isFolded then isFolded = false bodyContainer.Visible = true resizeGrip.Visible = true end
			currentSize = if expanded then expandedSize else baseSize
			Motion.Tween(mainWindow, "Standard", { Size = UDim2.fromOffset(currentSize.X, currentSize.Y) }, "WinSize")
		end
		function window:SetPaused(paused: boolean) isPaused = paused pausedBadge.Visible = paused if cfg.OnPauseChanged then task.spawn(cfg.OnPauseChanged, isPaused) end end
		function window:IsPaused(): boolean return isPaused end
		function window:SetTitle(title: string) titleLabel.Text = title end
		function window:SetKeybinds(newHideKey: Enum.KeyCode?, newPauseKey: Enum.KeyCode?) hideKey = newHideKey pauseKey = newPauseKey refreshKeybindHint() end
		function window:Notify(nCfg: Types.NotifyConfig) notifController:Notify(nCfg) end
		function window:Confirm(cCfg: Types.ConfirmConfig) notifController:Confirm(cCfg) end
		function window:SetTheme(themeInput: Types.ThemeInput) themeManager:SetTheme(themeInput) end
		function window:SetBackground(bg: any) customBg = bg applyBackground(themeManager:Get()) end
		local redDot = makeTrafficDot("RedDot", p0.TrafficRed, 1, function() window:SetVisible(false) if cfg.OnClose then task.spawn(cfg.OnClose) end end)
		local yellowDot = makeTrafficDot("YellowDot", p0.TrafficYellow, 2, function() window:SetFolded(not isFolded) end)
		local greenDot = makeTrafficDot("GreenDot", p0.TrafficGreen, 3, function() window:SetExpanded(not isExpanded) end)
		local _, legRedDot, legRedLbl = makeLegendItem("hide", p0.TrafficRed, 1, function() window:SetVisible(false) end)
		local _, legYellowDot, legYellowLbl = makeLegendItem("fold", p0.TrafficYellow, 2, function() window:SetFolded(not isFolded) end)
		local _, legGreenDot, legGreenLbl = makeLegendItem("bigger", p0.TrafficGreen, 3, function() window:SetExpanded(not isExpanded) end)
		restoreBtn.Activated:Connect(function()
			if restoreDragged then restoreDragged = false return end
			window:SetVisible(true)
		end)
		cleanup:Add(UserInputService.InputBegan:Connect(function(input: InputObject, gameProcessedEvent: boolean)
			if gameProcessedEvent then return end
			if hideKey and input.KeyCode == hideKey then window:Toggle()
			elseif pauseKey and input.KeyCode == pauseKey then window:SetPaused(not isPaused) end
		end))
		cleanup:Add(themeManager:OnChanged(function(p: Types.ThemePalette)
			applyBackground(p) resizeGrip.TextColor3 = p.TextMuted
			if isVisible then shellStroke.Transparency = p.BorderTransparency end
			shellStroke.Color = p.Border headerDivider.BackgroundColor3 = p.Border titleLabel.TextColor3 = p.TextPrimary
			pausedBadge.BackgroundColor3 = p.Warning pausedBadge.TextColor3 = p.Warning hintLabel.TextColor3 = p.TextMuted
			redDot.BackgroundColor3 = p.TrafficRed yellowDot.BackgroundColor3 = p.TrafficYellow greenDot.BackgroundColor3 = p.TrafficGreen
			legRedDot.BackgroundColor3 = p.TrafficRed legYellowDot.BackgroundColor3 = p.TrafficYellow legGreenDot.BackgroundColor3 = p.TrafficGreen
			legRedLbl.TextColor3 = p.TextMuted legYellowLbl.TextColor3 = p.TextMuted legGreenLbl.TextColor3 = p.TextMuted
			sidebar.BackgroundColor3 = p.SidebarBg sidebar.BackgroundTransparency = Theme.ComputeGlassTransparency(p.SidebarTransparency)
			sidebarBorder.BackgroundColor3 = p.Border menuHeader.TextColor3 = p.TextMuted tabListScroll.ScrollBarImageColor3 = p.Accent
			restoreBtn.BackgroundColor3 = p.ShellBg restoreBtn.BackgroundTransparency = Theme.ComputeGlassTransparency(p.ShellTransparency)
			restoreStroke.Color = p.Border restoreDot.BackgroundColor3 = p.Accent restoreLbl.TextColor3 = p.TextPrimary
			if profileFrame and profileNameLbl and profileUserLbl and avatarCircle and avatarStroke then
				profileNameLbl.TextColor3 = p.TextPrimary profileUserLbl.TextColor3 = p.TextMuted avatarCircle.BackgroundColor3 = p.CardBg avatarStroke.Color = p.Border
			end
			if searchInput and searchStroke then searchInput.BackgroundColor3 = p.InputBg searchInput.TextColor3 = p.TextPrimary searchInput.PlaceholderColor3 = p.TextMuted searchStroke.Color = p.Border end
			for _, t in ipairs(tabs) do t.Page.ScrollBarImageColor3 = p.Accent end
			refreshTabVisuals()
		end))
		function window:AddTab(tabConfig: TabConfig | string): TabHandle
			local tCfg: TabConfig = if typeof(tabConfig) == "string" then { Title = tabConfig } else tabConfig
			local p, order = themeManager:Get(), #tabs + 1
			local tabBtn = Utils.Create("TextButton", { Name = "Tab_" .. tCfg.Title, Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = p.SidebarBg, BackgroundTransparency = 1, AutoButtonColor = false, Text = "", LayoutOrder = order, Parent = tabListScroll }) :: TextButton
			Utils.Corner(tabBtn, 10)
			local indicator = Utils.Create("Frame", { Name = "ActiveBar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(3, 22), BackgroundColor3 = p.Accent, BorderSizePixel = 0, Visible = false, Parent = tabBtn }) :: Frame
			Utils.Corner(indicator, 2)
			local textPrefix = if tCfg.Icon and tCfg.Icon ~= "" then (tCfg.Icon .. "  ") else ""
			local tLabel = Utils.Create("TextLabel", { Name = "Title", BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -52, 1, 0), FontFace = Theme.Fonts.Medium, Text = textPrefix .. tCfg.Title, TextColor3 = p.TextSecondary, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, Parent = tabBtn }) :: TextLabel
			local badgeLbl = Utils.Create("TextLabel", { Name = "Badge", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -22, 0.5, 0), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18), BackgroundColor3 = p.Accent, BackgroundTransparency = 0.84, FontFace = Theme.Fonts.Bold, Text = tCfg.Badge or "", TextColor3 = p.Accent, TextSize = 12, Visible = (tCfg.Badge ~= nil and tCfg.Badge ~= ""), Parent = tabBtn }) :: TextLabel
			Utils.Corner(badgeLbl, 6) Utils.Padding(badgeLbl, 0, 6, 0, 6)
			local chevron = Utils.Create("TextLabel", { Name = "Chevron", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(12, 20), FontFace = Theme.Fonts.Bold, Text = "›", TextColor3 = p.TextPrimary, TextSize = 18, Visible = false, Parent = tabBtn }) :: TextLabel
			local page = Utils.Create("ScrollingFrame", { Name = "Page_" .. tCfg.Title, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 3, ScrollBarImageColor3 = p.Accent, Visible = false, Parent = pagesHost }) :: ScrollingFrame
			Utils.Padding(page, 14, 18, 18, 18) Utils.ListLayout(page, 12)
			local tabHandle = { Name = tCfg.Title } :: TabHandle
			local internal: InternalTab = { Name = tCfg.Title, Handle = tabHandle, Button = tabBtn, Indicator = indicator, TitleLabel = tLabel, Chevron = chevron, BadgeLabel = badgeLbl, Page = page }
			table.insert(tabs, internal)
			local baseCtx: any = { Parent = page, ThemeManager = themeManager, Cleanup = cleanup, Flags = flags, FlagRegistry = flagRegistry, SearchRegistry = searchRegistry, Notify = function(nCfg: Types.NotifyConfig) window:Notify(nCfg) end, SectionRef = nil }
			Controls.AttachBuilder(tabHandle, baseCtx)
			function tabHandle:AddSection(titleOrConfig: string | Types.SectionConfig): Types.SectionHandle return Controls.CreateSection(page, titleOrConfig, baseCtx) end
			function tabHandle:SetBadge(badge: string?) badgeLbl.Text = badge or "" badgeLbl.Visible = (badge ~= nil and badge ~= "") end
			function tabHandle:Select() selectInternalTab(internal) end
			function tabHandle:Destroy() local idx = table.find(tabs, internal) if idx then table.remove(tabs, idx) end tabBtn:Destroy() page:Destroy() if activeTab == internal then activeTab = nil if #tabs > 0 then selectInternalTab(tabs[1]) end end end
			tabBtn.Activated:Connect(function() selectInternalTab(internal) end)
			tabBtn.MouseEnter:Connect(function() if activeTab ~= internal then Motion.Tween(tabBtn, "Fast", { BackgroundColor3 = themeManager:Get().CardBg, BackgroundTransparency = 0.72 }, "TabBg") end end)
			tabBtn.MouseLeave:Connect(function() if activeTab ~= internal then Motion.Tween(tabBtn, "Fast", { BackgroundColor3 = themeManager:Get().SidebarBg, BackgroundTransparency = 1 }, "TabBg") end end)
			if #tabs == 1 then selectInternalTab(internal) end
			return tabHandle
		end
		function window:SelectTab(nameOrTab: string | TabHandle)
			for _, t in ipairs(tabs) do
				if (typeof(nameOrTab) == "string" and t.Name == nameOrTab) or t.Handle == nameOrTab then selectInternalTab(t) return end
			end
		end
		function window:ExportConfig(): { [string]: any }
			local result: { [string]: any } = {}
			for flag, entry in pairs(flagRegistry) do result[flag] = if entry.Serialize then entry.Serialize() else entry.Get() end
			return result
		end
		function window:ImportConfig(data: { [string]: any })
			if typeof(data) ~= "table" then return end
			for flag, raw in pairs(data) do
				local entry = flagRegistry[flag]
				if entry then entry.Set(if entry.Deserialize then entry.Deserialize(raw) else raw, false) end
			end
		end
		function window:Destroy() table.clear(tabs) table.clear(flagRegistry) table.clear(searchRegistry) cleanup:Clean() end
		return window
	end
	return MacHubUI
end

return __require("MacHubUI")
