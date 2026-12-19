\# PrismVFX



A lightweight, strictly-typed Luau utility for client-side Roblox VFX emission, anime-style hitstop frames, and damped camera shake.



\## Features

\- \*\*Attribute-driven emission:\*\* Reads `EmitCount` and `EmitDelay` attributes on any `ParticleEmitter` inside a template.

\- \*\*Dynamic scaling:\*\* Scales `NumberSequence` particle sizes on the fly without modifying your template asset.

\- \*\*Hitstop \& Camera Shake:\*\* Built-in animation freeze frames (`Hitstop.FreezeCharacter`) and frame-rate-independent camera impulses.

\- \*\*Zero memory leaks:\*\* Automatic cleanup via `Debris`.



\## Quick Example

```lua

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PrismVFX = require(ReplicatedStorage.PrismVFX)



local slashTemplate = ReplicatedStorage.VFX.SwordSlash

PrismVFX.Emit(slashTemplate, {

&#x09;CFrame = character.HumanoidRootPart.CFrame,

&#x09;Scale = 1.25,

&#x09;ShakeIntensity = 0.6,

&#x09;ShakeDuration = 0.2,

})

```



