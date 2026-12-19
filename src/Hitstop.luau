--!strict
local Hitstop = {}

-- Briefly pauses Animator tracks on a rig to create tactile combat impact
function Hitstop.FreezeCharacter(character: Model, duration: number)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
	if not animator then
		return
	end

	local pausedTracks: { [AnimationTrack]: number } = {}
	for _, track in animator:GetPlayingAnimationTracks() do
		if track.Speed > 0 then
			pausedTracks[track] = track.Speed
			track:AdjustSpeed(0)
		end
	end

	task.delay(duration, function()
		for track, originalSpeed in pausedTracks do
			if track.IsPlaying then
				track:AdjustSpeed(originalSpeed)
			end
		end
	end)
end

return Hitstop
