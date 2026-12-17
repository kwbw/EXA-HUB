-- Operation Z / Bee Swarm route
if not game:IsLoaded() then game.Loaded:Wait() end
if game.PlaceId == 1537690962 then
    local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/0787371173fff077374f6cecebbe9f32ff707553/dist/Operation-Z-BeeSwarm.lua")
    local run, problem = loadstring(source, "Operation Z | Bee Swarm")
    assert(run, problem)
    return run()
end

-- EXA HUB v64 / pinned distribution.
local source = game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/569fc0c3e2123da97c7042ca79d8441b33907a1e/dist/EXA-HUB.lua")
local run, problem = loadstring(source, "@EXA HUB distribution")
assert(run, problem)
return run()
