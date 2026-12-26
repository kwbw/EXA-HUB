-- EXA Kaitun / Bee Swarm Simulator route
if not game:IsLoaded() then game.Loaded:Wait() end
if game.PlaceId == 1537690962 then
    local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/228ac5d94c7dc0038ff671051d8ff2d3eb75d675/dist/EXA-Kaitun.lua")
    local run, problem = loadstring(source, "EXA Kaitun | Bee Swarm")
    assert(run, problem)
    return run()
end

-- EXA HUB v64 / pinned distribution.
local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/569fc0c3e2123da97c7042ca79d8441b33907a1e/dist/EXA-HUB.lua")
local run, problem = loadstring(source, "@EXA HUB distribution")
assert(run, problem)
return run()
