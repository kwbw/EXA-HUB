-- EXA HUB - pinned to build 3d0bc85 (recovered-42-openkite).
local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/3d0bc851b973a8c49389a4e5a43b156caa82f776/dist/EXA-HUB.lua")
local run, problem = loadstring(source, "@EXA HUB distribution")
assert(run, problem)
return run()
