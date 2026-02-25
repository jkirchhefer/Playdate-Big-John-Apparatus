# Playdate-Big-John-Apparatus
Video player for the Panic Playdate using the crank for scrubbing

Based on these tools from Dave here https://devforum.play.date/t/video-encoder-work-in-progress-mac-only/1390

This flow only works for Mac. You will need the playdate SDK.


How to make the video player
1) create a working directory
2) use Dave's 1 bit video app, this will create the .pdv and .wav files that you need
3) move these files into your working directory
4) place main.lua in your working directory
5) insert your file names in the main.lua file
6) move your main.lua file into the working directory
7) adjust SCRUB_DEADZONE and FRAMES_PER_CRANK_DEGREE as desired
8) you will also need a "pdxinfo" file in your directory
9) open a terminal window in your working directory's parent directory
10) using the name of your working directory, run "pdc workingdirectory"
11) This will create your pdx package to move onto your playdate
