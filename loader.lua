-- EXA HUB
local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/814dc477c4ddac4602a868a9fa8c7d951e0599b7/dist/EXA-HUB.lua")
local run, problem = loadstring(source, "@EXA HUB distribution")
assert(run, problem)
return run()