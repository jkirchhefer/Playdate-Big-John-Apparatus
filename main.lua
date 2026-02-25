import "CoreLibs/graphics"
import "CoreLibs/crank"

local gfx = playdate.graphics

playdate.display.setRefreshRate(0)

-- Load video
-- replace videoname
local video = gfx.video.new('videoname')
video:useScreenContext()

local frameRate = video:getFrameRate()
local frameCount = video:getFrameCount()

-- Load audio
-- replace audioname
local audio, err = playdate.sound.fileplayer.new('audioname')
assert(audio, err)

audio:play()

-- State
local lastFrame = -1
local currentFrame = 0
local scrubbing = false

-- Tuning
local FRAMES_PER_CRANK_DEGREE = 0.5
local SCRUB_DEADZONE = 0.1

function playdate.update()
	-- How much the crank moved this frame
	local crankDelta = playdate.getCrankChange()

	-- Are we scrubbing?
	if math.abs(crankDelta) > SCRUB_DEADZONE then
		if not scrubbing then
			audio:pause()
			scrubbing = true
		end

		currentFrame += crankDelta * FRAMES_PER_CRANK_DEGREE
		currentFrame = math.floor(
			math.max(0, math.min(frameCount - 1, currentFrame))
		)

	else
		-- Crank stopped → resume audio-driven playback
		if scrubbing then
			audio:setOffset(currentFrame / frameRate)
			audio:play()
			scrubbing = false
		end

		currentFrame = math.floor(audio:getOffset() * frameRate)
	end

	-- Render only if the frame changed
	if currentFrame ~= lastFrame then
		video:renderFrame(currentFrame)
		lastFrame = currentFrame
	end
end
