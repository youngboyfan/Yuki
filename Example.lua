local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/youngboyfan/Yuki/main/Library.lua"))()

Library:KeySystem({
	Title = "Yuki Hub",
	Subtitle = "Get a key from our Discord to continue.",
	Key = { "YUKI-FREE-2026", "YUKI-PREMIUM" },
	Placeholder = "YUKI-XXXX-XXXX",
	CorrectText = "Welcome back!",
	Link = "https://discord.gg/example",
	LinkText = "Get a key from Discord",
})

local Window = Library:CreateWindow({
	Title = "Yuki",
	Tag = "[IN-DEV]",
	Icon = "snowflake",
	Game = "Blox Fruits",
	Folder = "Yuki/BloxFruits",
	Shape = "Wide",
	ToggleKey = Enum.KeyCode.RightControl,
	Player = {
		Plan = "Free",
		Details = { { "Discord", "Not linked" } },
	},
})

local Status = Window:AddTab("Status", "info")

Window:AddCategory("Farming")
local Farm = Window:AddTab("Farm", "swords")
local FarmSettings = Farm:AddTab("Farm Settings")
local Fishing = Window:AddTab("Fishing", "fish")

Window:AddCategory("Progress")
local Quests = Window:AddTab("Quests", "scroll")
local SecretQuests = Quests:AddTab("Secret Quests")
local Race = Window:AddTab("Race", "moon-star")

Window:AddCategory("Fruits and Raids")
local Fruits = Window:AddTab("Fruits", "gift")
local Raids = Window:AddTab("Raids", "zap")
local Dungeon = Window:AddTab("Dungeon", "castle")

Window:AddCategory("Sea and Dragons")
local SeaEvents = Window:AddTab("Sea Events", "ship")
local Volcano = Window:AddTab("Volcano", "flame")

Window:AddCategory("Player")
local Character = Window:AddTab("Character", "user")
local Teleport = Window:AddTab("Teleport", "map-pin")
local Shop = Window:AddTab("Shop", "shopping-cart")
local Esp = Window:AddTab("ESP", "eye")

Window:AddCategory("Script")
local Webhook = Window:AddTab("Webhook", "link")
local Misc = Window:AddTab("Misc", "settings")

local Session = Status:AddSection("Session")
local Time = Session:AddStat("Time Running", "0s")
local Kills = Session:AddStat("Enemies Defeated", 0)
Session:AddStat("Player", game:GetService("Players").LocalPlayer.DisplayName)
local Mastery = Session:AddProgress({
	Title = "Mastery",
	Description = "Progress towards the next mastery level.",
	Value = 340,
	Max = 600,
})

local StatusPanel = Status:AddSection("Status"):AddStatusGrid({
	Title = "Live Status",
	Columns = 2,
	Items = {
		{ Key = "session", Title = "session", Value = "0:00" },
		{ Key = "features", Title = "features on", Value = "0" },
		{ Key = "fps", Title = "fps", Value = "60" },
		{ Key = "players", Title = "players", Value = #game:GetService("Players"):GetPlayers() },
	},
})

local RunTable = Status:AddSection("This Run"):AddTable({
	Title = "Run Stats",
	Headers = { "What", "So Far", "An Hour" },
	Rows = {
		{ "Levels", "0", "0" },
		{ "Bosses", "0", "0" },
		{ "Yen", "0", "0" },
	},
})
Status:AddSection("Rank"):AddBadge({
	Title = "Current Rank",
	Tags = {
		{ Text = "Special Grade", Role = "Accent" },
		{ Text = "Max Level", Role = "Good" },
		{ Text = "Boss", Role = "Danger" },
	},
})

local Rate = Status:AddSection("Performance"):AddGraph({
	Title = "Frame Rate",
	Description = "Frames per second over the last minute.",
	Min = 0,
	Format = function(value)
		return `{math.round(value)} fps`
	end,
})
local Activity = Status:AddSection("Activity"):AddLog({ Height = 180 })
Activity:Push("Script loaded.", "good")

local Live = Window:AddPanel("Auto Farm", { Icon = "swords", Status = "Waiting" })
local Boss = Live:AddCard({ Title = "Target", Icon = "crosshair" })
Boss:AddTarget({ Title = "Gorilla King", Text = "Level 25 - 6 studs", Tag = "Boss", Role = "Danger", Image = "crown" })
local BossHealth = Boss:AddBar({ Title = "Health", Value = 1585, Max = 1585, Role = "Danger" })

local You = Live:AddCard({ Title = "You", Icon = "user", Badge = "Lv 60" })
local Health = You:AddBar({ Title = "Health", Value = 100, Max = 100, Role = "Good" })
You:AddBar({ Title = "Stamina", Value = 72, Max = 100, Mark = 30 })
You:AddBar({
	Title = "Experience",
	Value = 1,
	Max = 1,
	Role = "Warn",
	Format = function()
		return "Max level"
	end,
})
You:AddTiles({
	{ Icon = "swords", Role = "Accent" },
	{ Icon = "zap" },
	{ Icon = "flame" },
	{ Icon = "shield" },
	{ Icon = "heart" },
})

local Goals = Live:AddCard("Goals", "target")
Goals:AddBar({ Title = "Mastery", Value = 340, Max = 600, Small = true })
Goals:AddBar({ Title = "Fragments", Value = 1200, Max = 5000, Role = "Warn", Small = true })

local Run = Live:AddCard("This Run", "trophy")
local RunTime = Run:AddRow("Time", "0:00", "SubText")
local RunKills = Run:AddRow("Enemies", 0)

local Enemy = Window:AddPanel("Gorilla King", { Icon = "crown", Side = "Right", Width = 270, Status = "Boss" })
local Grades = Enemy:AddCard({ Title = "Stats", Icon = "star", Badge = "B" })
Grades:AddTiles({
	{ Title = "HP", Value = "A", Role = "Good" },
	{ Title = "ATK", Value = "B" },
	{ Title = "DEF", Value = "C", Role = "Warn" },
	{ Title = "SPD", Value = "D", Role = "Danger" },
})
local Fight = Enemy:AddCard("Fight", "activity")
Fight:AddBar({ Title = "You hit", Value = 100, Role = "Good", Format = function() return "Slash" end })
Fight:AddBar({ Title = "It hits", Value = 5, Role = "Danger", Format = function() return "Stomp" end })

local Farming = Farm:AddSection("Auto Farm")
Farming:AddToggle("AutoFarm", {
	Title = "Auto Farm",
	Description = "Defeats enemies for your level and takes their quests. Tune it in [[GatherEnemies|Farm Settings]].",
	Keybind = "F",
	Callback = function(on)
		Activity:Push(on and "Auto Farm started." or "Auto Farm stopped.", on and "info" or "warn")
		Live:SetStatus(on and "Fighting Gorilla King" or "Waiting", on and "Good" or "SubText")
	end,
})
Farming:AddDropdown("FarmMode", {
	Title = "Farm Mode",
	Values = { "Level", "Nearest", "Boss", "Material" },
	Default = "Level",
})
Farming:AddDropdown("FarmBoss", {
	Title = "Boss",
	Description = "Only used while Farm Mode is set to Boss.",
	Values = {
		"Gorilla King",
		"Bobby",
		"Yeti",
		"Vice Admiral",
		"Warden",
		"Swan",
		"Magma Admiral",
		"Fishman Lord",
		"Wysper",
		"Thunder God",
		"Cyborg",
	},
	Placeholder = "Pick a boss",
	ShowWhen = { "FarmMode", "Boss" },
})
Farming:AddDropdown("Weapons", {
	Title = "Weapons",
	Description = "Swaps between everything you pick.",
	Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
	Default = { "Melee", "Sword" },
	Multi = true,
})
Farm:AddSection("Skills"):AddPriority("SkillOrder", {
	Title = "Skill Order",
	Description = "Drag to change which skill goes first.",
	Values = { "Z", "X", "C", "V", "F" },
})

local Fighting = FarmSettings:AddSection("Fighting")
Fighting:AddToggle("GatherEnemies", {
	Title = "Gather Enemies",
	Description = "Pulls enemies of the same kind together and hits them all at once.",
	Default = true,
}):AddSlider("GatherRange", {
	Title = "Gather Range",
	Description = "How far enemies are pulled from, in studs.",
	Min = 50,
	Max = 350,
	Step = 5,
	Default = 250,
})
Fighting:AddSlider("Height", {
	Title = "Height Above Enemies",
	Description = "Higher is safer, but attacks stop reaching if it is too high. Bosses are circled from at least 20 studs away, so that their shots miss.",
	Min = 5,
	Max = 22,
	Default = 14,
})
Fighting:AddSlider("FlySpeed", {
	Title = "Flying Speed",
	Description = "Slower looks more normal, faster saves time.",
	Min = 60,
	Max = 180,
	Step = 5,
	Default = 180,
})

local Abilities = FarmSettings:AddSection("Abilities While Fighting")
Abilities:AddToggle("AutoAura", {
	Title = "Auto Aura",
	Description = "Turns on Aura once you have learned it.",
	Default = true,
})
Abilities:AddToggle("AutoInstinct", {
	Title = "Auto Instinct",
	Description = "Turns on Instinct once you have learned it.",
	Default = true,
})
Abilities:AddToggle("AutoRaceAbility", {
	Title = "Auto Race Ability",
	Description = "Uses the ability your race gets from [[AutoRaceV3]].",
})
Abilities:AddToggle("AutoRaceAwakening", {
	Title = "Auto Race Awakening",
	Description = "Awakens your race whenever its meter is full. Needs Race V4, which starts with [[AutoTempleOfTime]].",
})

local Safety = FarmSettings:AddSection("Safety")
Safety:AddToggle("Retreat", {
	Title = "Retreat on Low Health",
	Description = "Flies up out of reach to heal, then goes on.",
	Default = true,
}):AddSlider("RetreatBelow", {
	Title = "Retreat Below",
	Description = "Health at which it leaves the fight.",
	Min = 5,
	Max = 90,
	Default = 30,
	Suffix = "%",
})

local Fish = Fishing:AddSection("Fishing")
Fish:AddToggle("AutoFish", { Title = "Auto Fish", Description = "Casts, waits for a bite and reels it in." })
Fish:AddDropdown("Bait", { Title = "Bait", Values = { "Worm", "Shrimp", "Squid" }, Default = "Worm" })

Quests:AddSection("Quests"):AddToggle("AutoQuests", {
	Title = "Auto Quests",
	Description = "Picks up story quests as soon as your level allows them.",
})
SecretQuests:AddSection("Secret Quests"):AddToggle("AutoSecret", {
	Title = "Auto Secret Quests",
	Description = "Finishes the hidden quest lines one after another.",
})

local RaceSection = Race:AddSection("Race")
RaceSection:AddToggle("AutoRaceV3", {
	Title = "Auto Race V3",
	Description = "Finishes the trials that unlock your race ability.",
})
RaceSection:AddToggle("AutoTempleOfTime", {
	Title = "Auto Temple of Time",
	Description = "Opens the way to Race V4.",
})

local FruitSection = Fruits:AddSection("Fruits")
FruitSection:AddToggle(
	"CollectFruits",
	{ Title = "Collect Fruits", Description = "Flies to fruits that spawn on the map." }
)
FruitSection:AddToggle(
	"StoreFruits",
	{ Title = "Store Fruits", Description = "Puts every fruit you hold into storage." }
)
FruitSection:AddDropdown("SnipeFruits", {
	Title = "Buy From Dealer",
	Description = "Buys these when the dealer has them in stock.",
	Values = {
		"Flame",
		"Ice",
		"Dark",
		"Light",
		"Magma",
		"Quake",
		"Buddha",
		"Spider",
		"Phoenix",
		"Rumble",
		"Dough",
		"Leopard",
	},
	Multi = true,
})

local RaidSection = Raids:AddSection("Raids")
RaidSection:AddToggle(
	"AutoRaid",
	{ Title = "Auto Raid", Description = "Buys a chip, starts the raid and clears every island." }
)
RaidSection:AddDropdown(
	"RaidChip",
	{ Title = "Chip", Values = { "Flame", "Ice", "Quake", "Light", "Dark", "Magma" }, Default = "Flame" }
)

Dungeon:AddSection("Dungeon")
	:AddToggle("AutoDungeon", { Title = "Auto Dungeon", Description = "Clears each floor and picks up the rewards." })

local Sea = SeaEvents:AddSection("Sea Events")
Sea:AddToggle("AutoSea", { Title = "Auto Sea Events", Description = "Sails out and fights whatever shows up." })
Sea:AddSlider(
	"Danger",
	{ Title = "Danger Level", Description = "Higher levels are further out at sea.", Min = 1, Max = 6, Default = 3 }
)

Volcano:AddSection("Volcano")
	:AddToggle("AutoVolcano", { Title = "Auto Volcano", Description = "Finds the island and defends the relic." })

local Movement = Character:AddSection("Movement")
Movement:AddSlider("WalkSpeed", { Title = "Walk Speed", Min = 16, Max = 200, Default = 16 })
Movement:AddToggle("InfiniteJump", { Title = "Infinite Jump", Keybind = "J" })
Movement:AddKeybind("DashKey", {
	Title = "Dash",
	Description = "Right click the key to switch between Toggle, Hold and Press.",
	Default = Enum.KeyCode.Q,
	Mode = "Press",
	Callback = function()
		Activity:Push("Dash!", "info")
	end,
})

local Travel = Teleport:AddSection("Travel")
Travel:AddDropdown("Island", {
	Title = "Island",
	Values = {
		"Starter Island",
		"Jungle",
		"Pirate Village",
		"Desert",
		"Frozen Village",
		"Marine Fortress",
		"Skylands",
		"Prison",
		"Colosseum",
		"Magma Village",
		"Underwater City",
		"Fountain City",
	},
	Placeholder = "Pick an island",
})
Travel:AddChoice("TravelStyle", {
	Title = "Travel Style",
	Values = { "Fly", "Boat", "Instant" },
	Default = "Fly",
})
Travel:AddButton({
	Title = "Travel",
	Text = "Go",
	Primary = true,
	Callback = function()
		local island = Library:Get("Island")
		Library:Notify({
			Title = island and "On the way" or "Pick an island first",
			Text = island and `Flying to {island}.` or nil,
			Kind = island and "good" or "warn",
		})
	end,
})
Travel:AddDropdown("Follow", { Title = "Player", Players = true, Placeholder = "Pick a player" })

Shop:AddSection("Shop"):AddButton({
	Title = "Reset Stats",
	Description = "Costs 2,500 fragments.",
	Text = "Buy",
	Callback = function()
		Window:Dialog({
			Title = "Reset stats?",
			Text = "This spends 2,500 fragments and cannot be undone.",
			Buttons = {
				{ Text = "Cancel" },
				{
					Text = "Reset",
					Kind = "main",
					Callback = function()
						Library:Notify({ Title = "Stats reset", Kind = "good" })
					end,
				},
			},
		})
	end,
})

local Highlights = Esp:AddSection("ESP")
Highlights:AddToggle("PlayerEsp", { Title = "Players", Description = "Shows players through walls." })
	:AddColorPicker("PlayerColor", { Title = "Color", Default = Color3.fromRGB(99, 194, 255), Alpha = 0.3 })
Highlights:AddToggle("FruitEsp", { Title = "Fruits" })
	:AddColorPicker("FruitColor", { Title = "Color", Default = Color3.fromRGB(253, 186, 116) })

local Hook = Webhook:AddSection("Webhook")
Hook:AddInput("WebhookUrl", {
	Title = "URL",
	Description = "Not written to the config file.",
	Placeholder = "https://discord.com/api/webhooks/...",
	Wide = true,
	Save = false,
})
Hook:AddToggle("WebhookFruits", { Title = "Report Fruits", Description = "Sends a message when a fruit is found." })

local Server = Misc:AddSection("Server")
Server:AddButton({
	Title = "Rejoin",
	Text = "Rejoin",
	Confirm = true,
	Callback = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId)
	end,
})
Server:AddToggle(
	"AntiIdle",
	{ Title = "Stay Connected", Description = "Keeps you in the server while you are away.", Default = true }
)

Window:SelectTab(Status)
Window:Load()

local started, frames = os.clock(), 0
local counter = game:GetService("RunService").RenderStepped:Connect(function()
	frames += 1
end)
Library:OnUnload(function()
	counter:Disconnect()
end)

task.spawn(function()
	while not Library.Unloaded do
		local fps = frames
		frames = 0
		Rate:Push(fps)
		local seconds = math.floor(os.clock() - started)
		Time:Set(string.format("%02d:%02d:%02d", seconds // 3600, seconds // 60 % 60, seconds % 60))
		StatusPanel:SetValue("session", string.format("%d:%02d", seconds // 60, seconds % 60))
		StatusPanel:SetValue("fps", fps)
		if Library:Get("AutoFarm") then
			Kills:Set(Kills.Value + 1)
			Mastery:Set((Mastery.Value + 3) % 600)
			BossHealth:Set(BossHealth.Value > 95 and BossHealth.Value - 95 or 1585)
			RunKills:Set(Kills.Value)
			RunTable:SetRow(2, { "Bosses", Kills.Value, math.round(Kills.Value / math.max(seconds, 1) * 3600) })
		end
		local on = 0
		for _, element in Library.Flags do
			if element.Kind == "Toggle" and element.Value then
				on += 1
			end
		end
		StatusPanel:SetValue("features", on)
		RunTime:Set(string.format("%d:%02d", seconds // 60, seconds % 60))
		local character = game:GetService("Players").LocalPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			Health:Set(math.round(humanoid.Health), math.round(humanoid.MaxHealth))
		end
		task.wait(1)
	end
end)
