--!strict
-- PrismVFX: Client-side particle emission, hitstop, and cleanup utility for Roblox

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CameraShake = require(script.CameraShake)
local Hitstop = require(script.Hitstop)

local PrismVFX = {}
PrismVFX.CameraShake = CameraShake
PrismVFX.Hitstop = Hitstop

export type EmitOptions = {
	CFrame: CFrame?,
	Parent: Instance?,
	Scale: number?,
	CleanupTime: number?,
	ShakeIntensity: number?,
	ShakeDuration: number?,
}

-- Emits all ParticleEmitters inside a cloned template Attachment or BasePart
function PrismVFX.Emit(template: Instance, options: EmitOptions?): Instance
	local opts = options or {}
	local clone = template:Clone()
	local cleanupTime = opts.CleanupTime or 3

	if clone:IsA("BasePart") then
		clone.Anchored = true
		clone.CanCollide = false
		clone.CanQuery = false
		clone.CanTouch = false
		if opts.CFrame then
			clone.CFrame = opts.CFrame
		end
	elseif clone:IsA("Attachment") and opts.CFrame then
		clone.WorldCFrame = opts.CFrame
	end

	clone.Parent = opts.Parent or workspace.Terrain

	for _, descendant in clone:GetDescendants() do
		if descendant:IsA("ParticleEmitter") then
			if opts.Scale and opts.Scale ~= 1 then
				local keypoints = {}
				for _, kp in descendant.Size.Keypoints do
					table.insert(keypoints, NumberSequenceKeypoint.new(kp.Time, kp.Value * opts.Scale, kp.Envelope * opts.Scale))
				end
				descendant.Size = NumberSequence.new(keypoints)
			end

			local emitCount = descendant:GetAttribute("EmitCount") or 15
			local emitDelay = descendant:GetAttribute("EmitDelay") or 0

			if emitDelay > 0 then
				task.delay(emitDelay, function()
					if descendant.Parent then
						descendant:Emit(emitCount)
					end
				end)
			else
				descendant:Emit(emitCount)
			end
		elseif descendant:IsA("Sound") then
			descendant:Play()
		end
	end

	if opts.ShakeIntensity and opts.ShakeIntensity > 0 then
		CameraShake.Impulse(opts.ShakeIntensity, opts.ShakeDuration or 0.25)
	end

	Debris:AddItem(clone, cleanupTime)
	return clone
end

return PrismVFX
