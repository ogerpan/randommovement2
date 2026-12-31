local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local MAIN_PLACE_ID = 128828638194450 -- main game PlaceId, given by you
local WAIT_MIN, WAIT_MAX = 60, 180 -- seconds between wanders
local WALK_MIN, WALK_MAX = 0.5, 2 -- seconds each wander lasts

if game.PlaceId ~= MAIN_PLACE_ID then
	print("Wander: off, this is not the main place (" .. game.PlaceId .. ")")
	return
end

local player = Players.LocalPlayer
local random = Random.new()
local direction = nil

RunService:BindToRenderStep("RandomWander", Enum.RenderPriority.Character.Value + 1, function()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if direction and humanoid then
		humanoid:Move(direction, false)
	end
end)

print("Wander: running")

task.spawn(function()
	while true do
		task.wait(random:NextNumber(WAIT_MIN, WAIT_MAX))
		local angle = random:NextNumber(0, 2 * math.pi)
		direction = Vector3.new(math.cos(angle), 0, math.sin(angle))
		print("Wander: moving")
		task.wait(random:NextNumber(WALK_MIN, WALK_MAX))
		direction = nil
	end
end)
