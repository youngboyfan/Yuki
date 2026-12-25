# Yuki

A Roblox UI library in one file. Black and light purple by default, with seven more themes built in.

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/youngboyfan/Yuki/main/Library.lua"))()

local Window = Library:CreateWindow({ Title = "My Script", Icon = "sparkles" })
local Farm = Window:AddTab("Farm", "swords")
local Main = Farm:AddSection("Main")

Main:AddToggle("AutoFarm", {
	Title = "Auto Farm",
	Description = "Defeats enemies for your level.",
	Keybind = "F",
	Callback = function(on)
		print("Auto Farm", on)
	end,
})

Main:AddSlider("Range", { Title = "Range", Min = 10, Max = 300, Default = 120, Suffix = " studs" })

Window:Load()
```

Call `Window:Load()` once, after everything is added. It restores the saved settings and runs the callbacks.

## What it does

**Layout**
- Sidebar with categories, tabs and sub tabs
- Collapsing sections, and cards that hold several controls
- Search across every feature with `Ctrl K`
- Compact sidebar that turns itself on when the window gets narrow
- Resizing, dragging, minimising, scaling and phone support
- Player card with picture, plan, time left and a profile

**Controls**
- Toggle, slider, dropdown, multi dropdown, player list, input, keybind, color picker
- Button, segmented choice, drag to reorder list
- Text, stat, progress bar, graph, log, image

**For the person using your script**
- Right click a feature to give it a key, reset it or pin it to a Pinned tab
- Undo with `Ctrl Z`, redo with `Ctrl Y`
- Profiles, auto save, import and export
- Themes, custom colors, glass, snow, animation speed
- Info bar and key list that can be dragged anywhere
- One click hides the name and picture for recordings

**For you**
- Links in descriptions: `See [[Range]]` jumps to the feature with that flag
- Controls that show only when another one has a certain value
- Every Lucide icon by name
- Running the script again replaces the old window

## Files

| File | Use |
| --- | --- |
| `Library.lua` | The library |
| `Example.lua` | A full hub that shows every control |
| `examples/Minimal.lua` | The smallest useful script |
| `docs/API.md` | Every option and method |

## Themes

`Amethyst` (default), `Frost`, `Midnight`, `Sakura`, `Emerald`, `Ember`, `Crimson`, `Graphite`

```lua
Library:CreateWindow({ Title = "My Script", Theme = "Frost" })
```

You can also [add your own](docs/API.md#themes).

## License

MIT, see [LICENSE](LICENSE). Icons are from Lucide, packed by Latte Softworks. See [THIRD_PARTY.md](THIRD_PARTY.md).
