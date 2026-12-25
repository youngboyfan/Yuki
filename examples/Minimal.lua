local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/youngboyfan/Yuki/main/Library.lua"))()

local Window = Library:CreateWindow({ Title = "My Script", Icon = "sparkles" })
local Main = Window:AddTab("Main", "house")
local Movement = Main:AddSection("Movement")

local function humanoid()
	local character = game:GetService("Players").LocalPlayer.Character
	return character and character:FindFirstChildOfClass("Humanoid")
end

Movement:AddSlider("WalkSpeed", {
	Title = "Walk Speed",
	Min = 16,
	Max = 150,
	Default = 16,
	Callback = function(value)
		local target = humanoid()
		if target then
			target.WalkSpeed = value
		end
	end,
})

Movement:AddToggle("InfiniteJump", {
	Title = "Infinite Jump",
	Description = "Jump again in mid air.",
	Keybind = "J",
})

local jump = game:GetService("UserInputService").JumpRequest:Connect(function()
	local target = humanoid()
	if target and Library:Get("InfiniteJump") then
		target:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

Library:OnUnload(function()
	jump:Disconnect()
end)

Window:Load()
