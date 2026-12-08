-- EXA HUB - Recovery Weapon requires Leech as secondary.
local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/5a4eeaa53a58d9aa448fc7948752b9cec407c883/dist/EXA-HUB.lua")
local run, problem = loadstring(source, "@EXA HUB distribution")
assert(run, problem)
return run()
