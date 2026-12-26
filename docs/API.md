# API

- [Key system](#key-system)
- [Window](#window)
- [Player card](#player-card)
- [Tabs, categories and sections](#tabs-categories-and-sections)
- [Shared options](#shared-options)
- [Shared methods](#shared-methods)
- [Controls](#controls)
- [Window shapes](#window-shapes)
- [Floating panels](#floating-panels)
- [Live sections](#live-sections)
- [Links](#links)
- [Notifications and dialogs](#notifications-and-dialogs)
- [Saving](#saving)
- [Themes](#themes)
- [Library](#library)
- [Shortcuts](#shortcuts)

## Key system

Shows a gate screen before the window. Blocks until a valid key is entered.

```lua
Library:KeySystem({
	Title = "My Hub",
	Subtitle = "Enter your key to continue.",
	Key = "SECRET-KEY-123",          -- string or list of strings
	Placeholder = "Paste your key",
	Image = "rbxassetid://12345",    -- optional banner image
	Link = "https://discord.gg/...", -- optional link to get a key
	LinkText = "Get a key",
	ButtonText = "Redeem",
	CorrectText = "Welcome!",
	WrongText = "Invalid key.",
	Callback = function(key)         -- optional, return false to reject
		return key == fetchFromServer()
	end,
})
```

| Option | Default | Meaning |
| --- | --- | --- |
| `Title` | `"Key System"` | Heading of the gate screen |
| `Subtitle` | `"Enter your key to continue."` | Description below the heading |
| `Key` | none | A string or a list of accepted keys. Skipped when `Callback` is set |
| `Callback` | none | Called with the entered key. Return `false` to reject |
| `Placeholder` | `"Paste your key here"` | Input placeholder text |
| `Image` | none | Banner image at the top |
| `Link` | none | Copies this to clipboard when the link button is pressed |
| `LinkText` | `"Get a key"` | Text of the link button |
| `LinkCallback` | none | Called when the link is pressed |
| `ButtonText` | `"Redeem"` | Submit button text |
| `CorrectText` | `"Key accepted!"` | Shown on success |
| `WrongText` | `"Invalid key."` | Shown on failure |

## Window

```lua
local Window = Library:CreateWindow({
	Title = "My Script",
	Tag = "[BETA]",
	Icon = "sparkles",
	Game = "Blox Fruits",
	Folder = "MyScript/BloxFruits",
	Player = { Plan = "Free" },
})
```

| Option | Default | Meaning |
| --- | --- | --- |
| `Title` | `"Yuki"` | Name in the top bar. A second window with the same title replaces the first |
| `Tag` | none | Smaller text after the title |
| `Icon` | `"snowflake"` | [Icon](#icons) in the top bar |
| `Game` | none | Heading of the sidebar |
| `Folder` | `Yuki/<Title>` | Where settings are saved |
| `ToggleKey` | `"RightControl"` | Key that shows and hides the window |
| `Player` | none | Shows the [player card](#player-card). `true` or a table |
| `Theme` | `"Amethyst"`, or the last `Library:SetTheme` | Starting theme |
| `Scale` | `1`, less on short or narrow screens | Size of the whole interface |
| `Size` | `Vector2.new(770, 808)` | Starting size, shrunk to fit the screen. A `UDim2` with offsets works too |
| `Effects` | `true` | Glow and shadows |
| `Glass` | `false` | Blurs the game through the window |
| `Snow` | `false` | Snow inside the window |
| `AutoSave` | `true` | Saves every change |
| `Settings` | `true` | Adds the UI Setting tab |
| `Pins` | `true` | Lets people pin features |
| `ShowFlags` | `false` | Adds Copy Flag to the right click menu |
| `Open` | `true` | Shows the window straight away |

What a person picks in UI Setting wins over the starting values above.

| Method | Meaning |
| --- | --- |
| `Window:Load()` | Restores settings and runs callbacks. Call it once, last. Controls added later restore their own value |
| `Window:SetOpen(open)`, `Window:Toggle()` | Show or hide |
| `Window:SetMinimized(minimized)` | Fold down to the top bar |
| `Window:Resize(width, height)` | Change the size |
| `Window:SetCompact(compact)` | Icons only in the sidebar |
| `Window:SetTitle(title, tag)`, `Window:SetGame(text)` | Change the texts |
| `Window:SetSnow(on)`, `Window:SetGlass(on)` | Visual extras |
| `Window:SelectTab(tab)` | Open a tab, by object or title |
| `Window:Back()` | Go to the tab before |
| `Window:Reveal(target)` | Jump to a flag, control, section or tab and light it up |
| `Window:Find(query)` | The search results as a list of controls |
| `Window:Undo()`, `Window:Redo()` | Step through changes made by hand |
| `Window:SetPinned(flag, pinned)` | Pin or unpin a feature |
| `Window:SetPlayer(options)` | Show, change or hide the player card |
| `Window:OpenProfile()` | Open the profile |
| `Window:SetNameHidden(hidden)` | Hide the name, picture and ID, for recordings |

## Player card

A card above UI Setting with the picture, name and plan. Clicking it opens the profile.

```lua
Window:SetPlayer({
	Plan = "Premium",
	Expires = os.time() + 30 * 86400,
	Details = { { "Discord", "Not linked" } },
	Actions = { { Text = "Link Discord", Icon = "link", Callback = linkDiscord } },
})
```

| Option | Meaning |
| --- | --- |
| `Plan` | `"Free"` by default |
| `Expires` | A time from `os.time()`, counted down as `12d left`, or any text. `false` removes it |
| `Name`, `Image` | Replace the display name and picture |
| `Details` | Extra lines, each `{ title, value }`. The value can be a function |
| `Actions` | Extra buttons in the profile |

`SetPlayer` changes only what you pass, so `Window:SetPlayer({ Plan = "Premium" })` keeps the rest. `Window:SetPlayer(false)` removes the card. The card only displays what you give it. It does not check a plan or a Discord account.

## Tabs, categories and sections

```lua
Window:AddCategory("Farming")
local Farm = Window:AddTab("Farm", "swords")
local Tuning = Farm:AddTab("Farm Settings")

local Main = Farm:AddSection("Main")
local More = Farm:AddSection({ Title = "More", Open = false })
```

| Method | Meaning |
| --- | --- |
| `Window:AddCategory(title)` | A heading in the sidebar |
| `Window:AddTab(title, icon)` | A tab |
| `Tab:AddTab(title)` | A sub tab |
| `Tab:AddSection(titleOrOptions)` | A section |
| `Tab:Select()`, `Tab:SetVisible(visible)` | Open or hide the tab |
| `Section:SetOpen(open)`, `Section:SetTitle(text)` | Fold or rename |
| `Section:SetVisible(visible)`, `Section:Destroy()` | Hide or remove |

Each control gets its own card. Add a control to another control to put both in one card:

```lua
local Gather = Main:AddToggle("Gather", { Title = "Gather Enemies" })
Gather:AddSlider("GatherRange", { Title = "Gather Range", Max = 400 })
```

### Icons

An icon is a [Lucide](https://lucide.dev/icons) name such as `"swords"`, an asset id, an `rbxassetid://` link or an emoji.

## Shared options

Controls that hold a value take a flag and a table of options. The flag is the name used for saving and for `Library:Get`.

| Option | Meaning |
| --- | --- |
| `Title`, `Description` | Texts. Descriptions can hold [links](#links) |
| `Default` | Starting value |
| `Callback` | Runs with the new value, and once on `Load` |
| `Silent` | `true` skips the call on `Load` |
| `ShowWhen` | Shows the control only when a rule is met |
| `Visible`, `Disabled` | Starting state |
| `Tooltip` | Text shown while hovering |
| `Keywords` | Extra words for the search |
| `Risky` | `true` colors the title red |
| `Save` | `false` keeps it out of the config |

`ShowWhen` can be written three ways:

```lua
ShowWhen = "AutoFarm"
ShowWhen = { "FarmMode", "Boss" }
ShowWhen = function() return Library:Get("Range") > 100 end
```

With a multi dropdown the second form checks whether the value is picked.

## Shared methods

| Method | Meaning |
| --- | --- |
| `:Get()` or `.Value` | The current value |
| `:Set(value, silent)` | Change it. `silent` skips the callbacks |
| `:Reset()` | Back to the default |
| `:OnChanged(callback)` | Add another callback |
| `:SetTitle(text)`, `:SetDescription(text)` | Change the texts |
| `:SetVisible(visible)`, `:SetDisabled(disabled)` | Hide or lock |
| `:Reveal()` | Jump to it |
| `:Destroy()` | Remove it |

## Controls

### Toggle

```lua
Main:AddToggle("AutoFarm", { Title = "Auto Farm", Default = false, Keybind = "F" })
```

| | |
| --- | --- |
| `Keybind` | A key name, or `true` for an empty key box |
| `:Toggle()` | Flip it |
| `:AddKey(key)`, `:RemoveKey()` | Add or remove the key box |

The key is a control of its own with the flag `<flag>Key`, or `<flag>@Key` when that name is taken.

### Slider

```lua
Main:AddSlider("Speed", { Title = "Speed", Min = 0, Max = 10, Step = 0.5, Suffix = "x" })
```

| | |
| --- | --- |
| `Min`, `Max`, `Step` | `0`, `100` and `1` by default. `Step` is `0.01` when the range is 1 or less |
| `Prefix`, `Suffix` | Text around the number |
| `Format` | `function(value)` that returns the text to show |
| `:SetRange(min, max, step)` | Change the limits |

### Dropdown

```lua
Main:AddDropdown("Mode", { Title = "Mode", Values = { "Level", "Boss" }, Default = "Level" })
Main:AddDropdown("Weapons", { Title = "Weapons", Values = { "Melee", "Sword" }, Multi = true, Default = { "Melee" } })
Main:AddDropdown("Target", { Title = "Target", Players = true })
```

| | |
| --- | --- |
| `Values` | The choices |
| `Names` | Table of value to shown text |
| `Multi` | Pick several. The value is a list in the order of `Values` |
| `Limit` | Most that can be picked with `Multi` |
| `AllowNone` | Picking the chosen one again clears it |
| `Search` | Forces the search box on or off. On by itself above 8 values |
| `Players` | Fills the list with players. `IncludeSelf` adds the local player |
| `Placeholder`, `Width` | Empty text and width |
| `:SetValues(values)` | Replace the choices |
| `:Has(value)` | Whether it is picked |

A saved value that is not in the list yet is kept and picked as soon as `SetValues` brings it in.

### Choice

```lua
Main:AddChoice("Travel", { Title = "Travel", Values = { "Slow", "Normal", "Fast" }, Default = "Normal" })
```

Takes `Values` and `Names`. Good for two to five short options.

### Input

```lua
Main:AddInput("Webhook", { Title = "Webhook", Placeholder = "https://", Wide = true })
```

| | |
| --- | --- |
| `Placeholder` | Text shown while empty |
| `Numeric` | Numbers only. The value is still a string |
| `MaxLength` | Longest text |
| `Live` | Calls back on every letter instead of when done |
| `Clear` | Empties the box on focus |
| `Wide`, `Width` | Full width below the title, or a width |
| `OnEnter` | Runs when Enter is pressed |

### Keybind

```lua
Main:AddKeybind("Dash", {
	Title = "Dash",
	Default = "Q",
	Mode = "Press",
	Callback = function(active) end,
})
```

| | |
| --- | --- |
| `Mode` | `"Toggle"`, `"Hold"` or `"Press"` |
| `FixedMode` | `true` stops people from changing the mode |
| `OnRebind` | Runs with the new key name |
| `:SetMode(mode)`, `:IsActive()` | Change the mode, read the state |

Click the box and press a key. Escape cancels and Backspace clears it. Mouse and gamepad buttons work too. In code, keys can be an `Enum.KeyCode`, its name, or short forms like `"1"` and `"MB2"`.

### Color picker

```lua
Main:AddColorPicker("PlayerColor", {
	Title = "Player Color",
	Default = Color3.fromRGB(99, 194, 255),
	Alpha = 0.3,
	Callback = function(color, alpha) end,
})
```

Giving `Alpha` adds a transparency bar. `:Set(color, alpha, silent)` also takes hex text.

### Button

```lua
Main:AddButton({ Title = "Rejoin", Text = "Join", Callback = rejoin })
Main:AddButton("Rejoin", rejoin)
```

| | |
| --- | --- |
| `Text` | Text on the button |
| `Primary` | Fills it with the accent color |
| `Confirm` | Asks for a second click. Give a string to change the question |
| `:Press()`, `:SetText(text)` | Press or rename |

### Priority

```lua
Main:AddPriority("SkillOrder", { Title = "Skill Order", Values = { "Z", "X", "C" } })
```

A list people drag into order. The value is the list, first one first. `:SetValues(values)` replaces it.

### Text

```lua
Main:AddText("Heads up", "Buy the sword first.")
```

### Stat

```lua
local Kills = Main:AddStat("Kills", 0)
Kills:Set(1250)
```

Options: `Value`, `Format`, `Role`, `Width`. Whole numbers roll to the new value. `:Set(value, role)` also changes the color, for example `"Good"` or `"Danger"`.

### Progress

```lua
local Mastery = Main:AddProgress({ Title = "Mastery", Max = 600, Value = 120 })
Mastery:Set(300)
```

Options: `Value`, `Max`, `Format(value, max)`, `Role`. `:Set(value, max)`.

`AddButton`, `AddProgress`, `AddGraph` and `AddLog` also take the title first: `Main:AddProgress("Mastery", { Max = 600 })`.

### Graph

```lua
local Rate = Main:AddGraph({ Title = "Frame Rate", Min = 0, Format = function(value) return value .. " fps" end })
Rate:Push(60)
```

Options: `Points` (48), `Height` (96), `Min`, `Max`, `Values`, `Format`. `:Push(value)`, `:Clear()`.

### Log

```lua
local Activity = Main:AddLog({ Title = "Activity", Height = 160 })
Activity:Push("Quest taken", "good")
```

Kinds are `"good"`, `"warn"`, `"bad"` and `"info"`. Options: `Height` (140), `Limit` (100). `:Clear()`.

### Image

```lua
Main:AddImage({ Title = "Map", Image = 123456789, Height = 160, Crop = true })
```

`:Set(image)` swaps it.

## Window shapes

```lua
local Window = Library:CreateWindow({ Title = "My Script", Shape = "Wide" })
Window:SetShape("Tabs")
```

| Shape | Layout |
| --- | --- |
| `Classic` | Sidebar and one column of sections. The default |
| `Wide` | Sidebar and two columns |
| `Tabs` | Pages in a bar across the top, two columns, no sidebar |
| `Slim` | Small window with an icon sidebar |

People can change it under UI Setting, and their choice is remembered. Two columns fall back to one when the window is too narrow. Sections go left and right in turn; pass `Side = "Left"` or `Side = "Right"` to `AddSection` to choose.

## Floating panels

Panels sit at the side of the screen and stay up while the window is hidden. Drag the header to move one, click it to fold it. Both are remembered.

```lua
local Panel = Window:AddPanel("Auto Farm", { Icon = "swords", Side = "Left", Status = "Waiting" })
Panel:SetStatus("Fighting", "Good")

local Card = Panel:AddCard({ Title = "You", Icon = "user", Badge = "Lv 60" })
local Health = Card:AddBar({ Title = "Health", Value = 80, Max = 100, Role = "Good" })
Health:Set(60)
```

`AddPanel` takes `Title`, `Icon`, `Status`, `Side`, `Width` (300), `Y`, `Open` and `Visible`. A panel has `SetTitle`, `SetStatus(text, role)`, `SetOpen`, `SetVisible` and `Destroy`. A card has `SetTitle`, `SetBadge(text, role)`, `SetVisible` and `Destroy`.

| Card method | Options | Update with |
| --- | --- | --- |
| `AddTarget(options)` | `Title`, `Text`, `Tag`, `Image`, `Role` | `:Set({ Title = "..." })`, only what changed |
| `AddBar(options)` | `Title`, `Value`, `Max`, `Role`, `Mark`, `Small`, `Percent`, `Format(value, max)` | `:Set(value, max)`, `:SetRole(role)` |
| `AddRow(title, value, role)` | | `:Set(value, role)` |
| `AddTiles(list)` | each `Title`, `Value`, `Icon`, `Role`, `Key`; `Columns` on the list | `:Set(key, value, role)` |

Every item also has `SetVisible` and `Destroy`.

## Live sections

### StatBar

An animated health/stamina/energy bar with a fill and percentage.

```lua
local Bar = Section:AddStatBar("HealthBar", {
	Title = "Health",
	Value = 850,
	Max = 1000,
	Role = "Good",          -- color role for the fill
	Format = function(value, max, ratio)
		return `{value} / {max}`
	end,
})
Bar:Set(900, 1000)          -- value, optional new max
```

### StatusGrid

A grid of small stat cells.

```lua
local Grid = Section:AddStatusGrid({
	Title = "Live Status",
	Columns = 3,
	Items = {
		{ Key = "session", Title = "session", Value = "0:00" },
		{ Key = "fps", Title = "fps", Value = "60" },
		{ Key = "ping", Title = "ping", Value = "0 ms" },
	},
})
Grid:SetValue("fps", "144")
```

### LivePanel

A card with key-value cells in a grid. Each cell has a large value and a smaller label.

```lua
local Panel = Section:AddLivePanel({
	Title = "Progress",
	Columns = 2,
	RowHeight = 48,
	Rows = {
		{ Key = "power", Title = "Total Power", Value = "10.5" },
		{ Key = "money", Title = "Money", Value = "$0", Role = "Warn" },
	},
})
Panel:SetValue("power", "25.3")
Panel:SetValue("money", "$50,000", "Good")
```

### Table

A data table with headers. It grows with its rows, or scrolls when `Height` is set.

```lua
local Tbl = Section:AddTable({
	Title = "Run Stats",
	Headers = { "What", "So Far", "An Hour" },
	Height = 110,
	Rows = {
		{ "Bosses", "5", "84" },
		{ "Yen", "25,000", "422,535" },
	},
})
Tbl:AddRow({ "Remnants", "4", "67" })
Tbl:SetRow(1, { "Bosses", "6", "90" })
Tbl:Clear()
```

### Badge

Colored pill tags for ranks, grades and labels.

```lua
Section:AddBadge({
	Title = "Current Rank",
	Tags = {
		{ Text = "Special Grade", Role = "Accent" },
		{ Text = "Max Level", Role = "Good" },
		{ Text = "Boss", Role = "Danger" },
	},
})
```

## Links

Put a flag in double brackets and the description links to it:

```lua
Description = "Only used with [[AutoFarm]]. Set it up in [[Range|the range slider]]."
```

The first form shows the title of the feature, the second your own words.

## Notifications and dialogs

```lua
Library:Notify("Done")
Library:Notify("Saved", 3)

local notice = Library:Notify({
	Title = "Boss spawned",
	Text = "Click to go there.",
	Kind = "good",
	Time = 8,
	Callback = teleport,
})
notice.Close()
```

`Kind` is `"info"`, `"good"`, `"warn"` or `"bad"`. `Time = 0` keeps it until it is clicked. `Icon` replaces the icon.

```lua
Library:Dialog({
	Title = "Reset everything?",
	Text = "This cannot be undone.",
	Buttons = {
		{ Text = "Cancel" },
		{ Text = "Reset", Kind = "bad", Callback = reset },
	},
})
```

A button `Kind` is `"main"` or `"bad"`.

## Saving

Flags are saved in `<Folder>/profiles/<profile>.json`, the look in `<Folder>/ui.json`. Without file functions in the executor everything still works, but nothing is kept.

| Method | Meaning |
| --- | --- |
| `Window:Save(name)` | Write the current values |
| `Window:Export()` | The values as a table |
| `Window:Import(data, silent)` | Load such a table |
| `Window:Profiles()` | Names of all profiles |
| `Window:UseProfile(name)` | Switch, or create it from the current values |
| `Window:DeleteProfile(name)` | Delete one |
| `Window:ResetFlags()` | Everything back to its default |

## Themes

```lua
Library:AddTheme("Ocean", {
	Background = "04080C",
	Panel = "081018",
	Accent = "6FD3FF",
	Heading = "A8E4FF",
})
Library:SetTheme("Ocean")
Library:SetColor("Accent", Color3.fromRGB(255, 120, 180))
```

Colors are hex text or `Color3`. Anything left out is taken from the default theme, except `Scroll`, which follows `SubText`, and `Shade`, which is grey.

| Name | Used for |
| --- | --- |
| `Background`, `Panel`, `Section`, `Row` | The layers, back to front |
| `Field`, `Button` | Inputs and buttons |
| `Accent` | Switched on toggles, sliders, links |
| `Heading`, `Tag` | Section titles and the title tag |
| `Text`, `SubText`, `Scroll` | Texts and scroll bars |
| `Good`, `Warn`, `Danger` | States |
| `Shade` | Second color of the accent gradient |
| `Flat` | `true` turns off glow, shadows and gradients |

`Library.Themes` holds all of them, `Library.Theme` the colors in use.

## Library

| Member | Meaning |
| --- | --- |
| `Library:Get(flag)`, `Library:Set(flag, value)` | Read or change a value |
| `Library.Flags[flag]` | The control itself |
| `Library:SetScale(scale)` | `0.4` to `2` |
| `Library:OnUnload(callback)` | Runs when the interface closes for good |
| `Library:Unload()` | Saves, removes the interface and disconnects everything |
| `Library.Unloaded` | `true` afterwards. Use it to end loops |
| `Library.Animations`, `Library.Speed` | Motion on or off, and its speed |

```lua
task.spawn(function()
	while not Library.Unloaded do
		if Library:Get("AutoFarm") then
			farm()
		end
		task.wait(0.1)
	end
end)
```

## Shortcuts

| Keys | Action |
| --- | --- |
| Right Ctrl | Show or hide the window |
| Ctrl K | Search. Enter opens the result, Shift Enter flips it |
| Ctrl Z, Ctrl Y | Undo, redo while the mouse is over the window |
| Ctrl B | Compact sidebar while the mouse is over the window |
| Right click, or hold on a phone | Menu of a feature |
