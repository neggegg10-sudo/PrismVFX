--!strict
local RunService = game:GetService("RunService")

local CameraShake = {}

function CameraShake.Impulse(intensity: number, duration: number)
	local camera = workspace.CurrentCamera
	if not camera then
		return
	end

	local elapsed = 0
	local connection: RBXScriptConnection?

	connection = RunService.RenderStepped:Connect(function(dt)
		elapsed += dt
		if elapsed >= duration then
			if connection then
				connection:Disconnect()
			end
			return
		end

		local alpha = 1 - (elapsed / duration)
		local mag = intensity * alpha
		local offset = Vector3.new(
			(math.random() - 0.5) * 2 * mag,
			(math.random() - 0.5) * 2 * mag,
			0
		)
		camera.CFrame *= CFrame.new(offset)
	end)
end

return CameraShake
