-- EXA HUB - pinned to the verified build 605d1e7 (recovered-42-openkite).
local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/605d1e746003f59487a3d381b69aa00c01b5ec8c/dist/EXA-HUB.lua")
local run, problem = loadstring(source, "@EXA HUB distribution")
assert(run, problem)
return run()
