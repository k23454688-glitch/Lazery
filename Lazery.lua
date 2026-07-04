local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local head = char:WaitForChild("Head")

local function makeLaser(eyePos)
	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromRGB(255,0,0)
	part.Size = Vector3.new(0.2,0.2,500)
	part.Parent = workspace

	RunService.RenderStepped:Connect(function()
		if head.Parent then
			part.CFrame = CFrame.new(head.Position + eyePos, head.Position + eyePos + head.CFrame.LookVector) * CFrame.new(0,0,-250)
		end
	end)
end

makeLaser(Vector3.new(-0.15,0.1,-0.5))
makeLaser(Vector3.new(0.15,0.1,-0.5))
