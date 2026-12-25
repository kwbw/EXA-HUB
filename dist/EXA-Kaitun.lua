-- Built by Olivia — https://discord.gg/ojailbreaks
-- EXA Kaitun 0.39.0 / Real / self-contained manual launcher.
assert(game.PlaceId==1537690962,"Open Bee Swarm Simulator first")
assert(type(getreg)=="function" and type(setfenv)=="function","Real environment functions unavailable")
local lifecycle=...
local registry=getreg()
local key="EXA.Kaitun.Real"
local record=registry[key]
if type(record)~="table" then
    record={}
    registry[key]=record
end
local nativeLoad=loadstring
local base=getfenv()
local environment=record.environment
if type(environment)~="table" then
    environment=setmetatable({}, {__index=base})
    record.environment=environment
end
environment.getgenv=function() return environment end
environment._G=environment
environment.loadstring=function(source,name)
    local fn,problem=nativeLoad(source,name)
    if fn then setfenv(fn,environment) end
    return fn,problem
end
local source=[=====[-- Built by Olivia — https://discord.gg/ojailbreaks
-- EXA HUB / Bee Swarm Kaitun 0.35.0 / self-contained local build
local function compile(source, name)
 local fn, err = loadstring(source, name)
 assert(fn, err)
 return fn
end
local readyDeadline=os.clock()+180
while true do
 local p=game.Players.LocalPlayer
 local rs=game:GetService('ReplicatedStorage')
 local gui=p and p:FindFirstChild('PlayerGui')
 local loading=gui and gui:FindFirstChild('LoadingScreenGui')
 if game:IsLoaded() and p and p:FindFirstChild('CoreStats') and rs:FindFirstChild('Utils') and rs:FindFirstChild('ClientStatCache') and gui and loading and (not loading.Enabled or (loading:FindFirstChild('LoadingMessage') and not loading.LoadingMessage.Visible)) then break end
 assert(os.clock()<readyDeadline,'Bee Swarm initialization timed out; Kaitun was not started')
 task.wait(.25)
end
local env = getgenv()
local previous = env.BSS_KAITUN_CONFIG
local config = {}
for k,v in pairs(previous or {}) do config[k]=v end
config.AutoStart=false
env.BSS_KAITUN_CONFIG=config
local coreChunk=compile([==[-- Built by Olivia — https://discord.gg/ojailbreaks
-- Luau / Madium 2.0.0 / Bee Swarm Simulator
-- Guide profile: Goose_mannn, as republished by @_odr1x.
-- Settings: getgenv().BSS_KAITUN_CONFIG; controls: getgenv().BSS_KAITUN.
assert(game.PlaceId == 1537690962, "Bee Swarm Simulator required")
local env = getgenv()
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
assert(player, "LocalPlayer unavailable")
local Cache = require(RS.ClientStatCache)
local Quests = require(RS.Quests)
local NPCs = require(RS.NPCs)
local Reqs = require(RS.StatReqs)
local Events = require(RS.Events)
local Collector = require(RS.Collectors.LocalCollect)
local ClickManager = require(RS.ClickManager)
local NPCActivator = require(RS.Activatables.NPCs)
local HiveActivator = require(RS.Activatables.Hives)
local ItemPackages = require(RS.ItemPackages)
local EggTypes = require(RS.EggTypes)
local BlenderRecipes = require(RS.BlenderRecipes)
local MonsterTypes = require(RS.MonsterTypes)
local MemoryMatchGameTypes = require(RS.MemoryMatchGameTypes)
local MemoryMatchManager = require(RS.MemoryMatchManager)
local ToyActivator = require(RS.Activatables.Toys)
local PetalTypes = require(RS.PetalTypes)

local Config = {
    AutoStart = true,
    AutoErrorRejoin = false,
    PrivateServerLink = "https://www.roblox.com/share?code=8d90e21c8ad3bf40b9eae51ff519a9f7&type=Server",
    FPSLimit = 60,
    AutoQuest = true,
    BoostSupportQuests = true,
    AutoSprinklerBadges = true,
    AutoFarm = true,
    AutoBoostFarm = true,
    PreferredBoostField = "Coconut Field",
    AutoSprinkler = true,
    AutoClick = true,
    CollectionMode = "Click",
    ClickMode = "Swing",
    AutoConvert = true,
    AutoTokens = true,
    TokenMode = "Teleport",
    AutoFeedBasicTreats = true,
    AutoFeedQuestFoods = true,
    AutoQuestGoo = false,
    QuestGumdropsBudget = 0,
    AutoQuestPlanters = true,
    AutoHarvestPlanters = true,
    AutoQuestCraft = true,
    QuestCraftBudget = 4,
    TreatBudget = 100,
    TickSeconds = 0.5,
    RefreshSeconds = 3,
    ConvertAt = 0.9,
    TokenRadius = 30,
    TokenDwell = 0.22,
    TokenScanInterval = 0.25,
    TokenPriority = true,
    TokenChaseRadius = 80,
    FarmSlice = 10,
    FlowerRoutes = true,
    FarmStallSeconds = 90,
    Sprint = true,
    SprintHop = 24,
    SprintInterval = 0.45,
    DodgeMobs = true,
    DodgeSpeedMultiplier = 1.35,
    DodgeRadius = 20,
    DodgeHop = 22,
    DodgeCooldown = 0.15,
    DodgePerSlice = 8,
    FleeHealth = 0.75,
    AutoSprouts = true,
    AutoEvents = true,
    AutoMemoryMatch = true,
    MemoryMatchHoneyReserve = 7750000,
    EventSprouts = true,
    EventPuffshrooms = true,
    EventFireflies = true,
    EventBeanBugs = true,
    EventMeteors = true,
    EventMaxSeconds = 120,
    EventWorkBudget = 180,
    EventResumeSeconds = 30,
    SproutMaxGapSeconds = 180,
    SproutMaxFarmSeconds = 600,
    SproutRadius = 16,
    AutoGear = true,
    AutoCraft = true,
    CraftUseRoyalJelly = true,
    AutoMaterials = true,
    AutoMaterialMobs = true,
    AutoGuidePlanters = true,
    BlueTilt = true,
    MacroMode = true,
    AutoCodes = true,
    AutoAntiAFK = true,
    AntiAFKSeconds = 240,
    AutoBuyTreats = false,
    TreatBuyMinimum = 50,
    TreatBuyAmount = 10,
    TreatBuyMax = 2,
    TreatHoneyReserve = 250000,
    AutoEggs = true,
    AutoDispensers = true,
    EggBuyType = "Auto",
    EggTicketReserve = 0,
    AutoCombat = true,
    CombatTimeout = 90,
    AutoBosses = true,
    SnailFightSeconds = 300,
    SnailBreakSeconds = 300,
    BossStallSeconds = 120,
    CombatSpawnWait = 25,
    MaxRuntimeSeconds = 0,
    DryRun = false,
    FocusNPC = "",
    -- Key that shows/hides the menu. Any Enum.KeyCode name except F6/F7.
    MenuKey = "F8",
}
-- Profiles are isolated by Roblox account, even in a shared executor workspace.
local optionsPath = "EXA_BSS_Options_" .. tostring(player.UserId) .. ".json"
local suppressSave = false
local function saveOptions()
    if suppressSave then return true end
    local ok, err = pcall(function()
        writefile(optionsPath, HttpService:JSONEncode({ version = 1, options = Config }))
    end)
    if not ok then warn("Kaitun configuration save failed: " .. tostring(err)) end
    return ok, err
end
if type(isfile) == "function" and isfile(optionsPath) then
    local ok, saved = pcall(function() return HttpService:JSONDecode(readfile(optionsPath)) end)
    if ok and type(saved) == "table" and type(saved.options) == "table" then
        for key, value in pairs(saved.options) do
            if Config[key] ~= nil and type(value) == type(Config[key]) then Config[key] = value end
        end
    else
        warn("Kaitun saved configuration unreadable; using defaults")
    end
end
for k, v in pairs(env.BSS_KAITUN_CONFIG or {}) do
    if Config[k] ~= nil and type(v) == type(Config[k]) then Config[k] = v end
end
Config.QuestGumdropsBudget = math.clamp(math.floor(Config.QuestGumdropsBudget),0,100)
Config.QuestCraftBudget = math.clamp(math.floor(Config.QuestCraftBudget),0,20)
Config.EventWorkBudget = math.clamp(Config.EventWorkBudget,30,1800)
Config.SproutMaxGapSeconds = math.clamp(Config.SproutMaxGapSeconds or 180,30,1800)
Config.SproutMaxFarmSeconds = math.clamp(Config.SproutMaxFarmSeconds or 600,30,1800)
Config.ConvertAt = math.clamp(Config.ConvertAt, 0.5, 0.99)
Config.TokenRadius = math.clamp(Config.TokenRadius, 5, 35)
Config.TokenDwell = math.clamp(Config.TokenDwell, 0.08, 3)
Config.TokenScanInterval = math.clamp(Config.TokenScanInterval, 0.1, 2)
Config.FarmSlice = math.clamp(Config.FarmSlice, 1, 20)
Config.TickSeconds = math.clamp(Config.TickSeconds, 0.25, 5)
Config.RefreshSeconds = math.clamp(Config.RefreshSeconds, 1, 30)
Config.TreatBudget = math.clamp(math.floor(Config.TreatBudget), 0, 1000)
Config.SprintHop = math.clamp(Config.SprintHop, 8, 40)
Config.SprintInterval = math.clamp(Config.SprintInterval, 0.2, 1.5)
Config.DodgeRadius = math.clamp(Config.DodgeRadius, 8, 30)
Config.DodgeHop = math.clamp(Config.DodgeHop, 8, 40)
Config.DodgeCooldown = math.clamp(Config.DodgeCooldown, 0.08, 3)
Config.DodgePerSlice = math.clamp(math.floor(Config.DodgePerSlice), 1, 10)
Config.FleeHealth = math.clamp(Config.FleeHealth, 0.4, 0.95)
Config.TokenChaseRadius = math.clamp(Config.TokenChaseRadius, 30, 120)
Config.SproutRadius = math.clamp(Config.SproutRadius, 6, 30)
Config.TreatBuyMinimum = math.clamp(math.floor(Config.TreatBuyMinimum), 0, 10000)
Config.TreatBuyAmount = math.clamp(math.floor(Config.TreatBuyAmount), 1, 1000)
Config.TreatBuyMax = math.clamp(math.floor(Config.TreatBuyMax), 0, 50)
Config.TreatHoneyReserve = math.clamp(Config.TreatHoneyReserve, 0, 1e12)
Config.MemoryMatchHoneyReserve = math.clamp(math.floor(Config.MemoryMatchHoneyReserve or 0), 0, 1e9)
Config.EggTicketReserve = math.clamp(math.floor(Config.EggTicketReserve), 0, 10000)
Config.CombatTimeout = math.clamp(math.floor(Config.CombatTimeout), 15, 180)
Config.CombatSpawnWait = math.clamp(math.floor(Config.CombatSpawnWait), 5, 90)
Config.AntiAFKSeconds = math.clamp(math.floor(Config.AntiAFKSeconds), 60, 900)
-- Keep the menu key a real key and leave F6 (stop) and F7 (earnings) alone.
Config.MenuKey = tostring(Config.MenuKey or "F8")
local menuKeyOk = pcall(function() return Enum.KeyCode[Config.MenuKey] end)
if not menuKeyOk or Config.MenuKey == "F6" or Config.MenuKey == "F7" then
    Config.MenuKey = "F8"
end

local FIELD_BEES = {
    ["Sunflower Field"] = 0, ["Dandelion Field"] = 0,
    ["Mushroom Field"] = 0, ["Blue Flower Field"] = 0, ["Clover Field"] = 0,
    ["Bamboo Field"] = 5, ["Strawberry Field"] = 5, ["Spider Field"] = 5,
    ["Pineapple Patch"] = 10,
    ["Cactus Field"] = 15, ["Pumpkin Patch"] = 15,
    ["Pine Tree Forest"] = 15, ["Rose Field"] = 15,
    ["Mountain Top Field"] = 25,
    ["Pepper Patch"] = 35, ["Coconut Field"] = 35,
}
-- Stump/Coconut need their own boss controller before joining the farm route.
local NPC_BEES = {
    ["Black Bear"] = 0, ["Mother Bear"] = 0, ["Panda Bear"] = 5,
    ["Science Bear"] = 10, ["Polar Bear"] = 15, ["Brown Bear"] = 0,
    ["Onett"] = 30, ["Spirit Bear"] = 35, ["Dapper Bear"] = 0,
}
local FIELD_RISK = {
    ["Mushroom Field"] = 1, ["Blue Flower Field"] = 1, ["Clover Field"] = 1,
    ["Strawberry Field"] = 1, ["Bamboo Field"] = 1, ["Spider Field"] = 3,
    ["Pineapple Patch"] = 4, ["Pine Tree Forest"] = 5, ["Rose Field"] = 4,
    ["Cactus Field"] = 2, ["Pumpkin Patch"] = 1, ["Pepper Patch"] = 8,
}
local NPC_NAMES = {
    "Black Bear", "Mother Bear", "Science Bear", "Onett", "Spirit Bear",
    "Panda Bear", "Dapper Bear", "Polar Bear", "Brown Bear",
}
local GUIDE = {
    source = "https://www.tiktok.com/@_odr1x/photo/7519950917437869319",
    author = "Goose_mannn",
    gear = { "Bubble Mask", "Cobalt Guard", "Diamond Mask", "Petal Belt",
        "Coconut Canister", "Coconut Clogs", "Supreme Star Amulet" },
    preserve = { Diamond = 5, StarJelly = 25 },
    hivePolicy = "Mixed with blue tilt; maintain boost/focus/haste; preserve gifted types",
    firstPetal = "Petal Belt",
    firstSpecialization = "Blue; evaluate eligibility before replacing bees",
    ssaPolicy = "Pursue gifted discoveries and SSA alongside gear, not only after buying every item",
    cobaltPolicy = "Before Vicious only for macro; skip ahead to Diamond Mask when already close",
    -- Codes printed on the guide's first slide. Already-claimed codes are simply
    -- rejected by the server, so redeeming the whole list once is safe.
    codes = { "BeesBuzz123", "38217", "BopMaster", "Connoisseur", "Crawlers", "Nectar", "Roof", "Wax" },
    -- Quest priority straight off the guide's quest slide.
    questPriority = { "Mother Bear", "Onett", "Science Bear", "Spirit Bear", "Panda Bear",
        "Polar Bear", "Dapper Bear", "Black Bear", "Brown Bear" },
    -- Guide's hive advice, kept as data so the advisor can quote it.
    hiveRules = {
        "Maintain 10x Blue Boost, Red Boost, Focus and Haste (4–5 producers per token).",
        "Rule of four (35+ bees): about 4 Carpenter, 4 Music and 4 Baby Bees.",
        "Keep every unique gifted type; only keep duplicates when needed.",
        "New gifted types take priority over mythics, except Fuzzy.",
        "Slight blue preference in a mixed hive (Bubble Wand, Port-O-Hive, Bubble Mask).",
        "Shy and Frosty are preferred red and blue boost producers.",
        "Avoid non-gifted Demon, Lion, Rage and Brave: prioritize pollen over damage.",
    },
    planters = { "PlasticPlanter", "CandyPlanter", "Red ClayPlanter", "Blue ClayPlanter", "TackyPlanter", "PesticidePlanter" },
    -- Eggs are the only bee source that does not compete with the gear ladder:
    -- hive slots cost billions at this size, tickets do not.
    eggPolicy = "Fill empty cells using ticket eggs (Silver: 50); save honey for gear",
    combatPolicy = "Bees attack automatically: stay near the monster. Wait for the spawner when needed",
    -- Purchasable guide gear, in the video's order. The Supreme Star Amulet in
    -- GUIDE.gear is a badge reward, not a shop item, so it never sits here.
    gearPurchases = {
        { name = "Glider", category = "Parachute", type = "Glider", slot = "glider", minBees = 25 },
        { name = "Blue Port-O-Hive", category = "Accessory", type = "Blue Port-O-Hive", slot = "bag", minBees = 25 },
        { name = "Beekeeper's Mask", category = "Accessory", type = "Beekeeper's Mask", slot = "mask", minBees = 25 },
        { name = "Beekeeper's Boots", category = "Accessory", type = "Beekeeper's Boots", slot = "boots", minBees = 25 },
        { name = "Mondo Belt Bag", category = "Accessory", type = "Mondo Belt Bag", slot = "belt", minBees = 25 },
        { name = "Golden Rake", category = "Collector", type = "Golden Rake", slot = "tool", minBees = 25, manualOnly = true },
        { name = "Elite Blue Guard", category = "Accessory", type = "Elite Blue Guard", slot = "blueguard", minBees = 25 },
        { name = "Hive Slot 30", category = "HiveSlot", type = "Hive Slot 30", target = 30 },
        { name = "Elite Red Guard", category = "Accessory", type = "Elite Red Guard", slot = "redguard", minBees = 30 },
        { name = "Hive Slot 33", category = "HiveSlot", type = "Hive Slot 33", target = 33 },
        { name = "Porcelain Dipper", category = "Collector", type = "Porcelain Dipper", slot = "tool", minBees = 33 },
        { name = "Hive Slot 34", category = "HiveSlot", type = "Hive Slot 34", target = 34 },
        { name = "Porcelain Port-O-Hive", category = "Accessory", type = "Porcelain Port-O-Hive", slot = "bag", minBees = 34 },
        { name = "Hive Slot 35", category = "HiveSlot", type = "Hive Slot 35", target = 35 },
        { name = "Bubble Mask", category = "Accessory", type = "Bubble Mask", slot = "mask", minBees = 35 },
        { name = "Cobalt Guard", category = "Accessory", type = "Cobalt Guard", slot = "blueguard", minBees = 35, macroOnly = true },
        { name = "Hive Slot 40", category = "HiveSlot", type = "Hive Slot 40", target = 40 },
        { name = "Diamond Mask", category = "Accessory", type = "Diamond Mask", slot = "mask", minBees = 40 },
        { name = "Petal Belt", category = "Accessory", type = "Petal Belt", slot = "belt", minBees = 40 },
        { name = "Hive Slot 45", category = "HiveSlot", type = "Hive Slot 45", target = 45 },
        { name = "Coconut Canister", category = "Accessory", type = "Coconut Canister", slot = "bag", minBees = 45 },
        { name = "Coconut Clogs", category = "Accessory", type = "Coconut Clogs", slot = "boots", minBees = 45 },
    },
    purchasesImplemented = true,
}

local runtime = {
    Running = false, Generation = 0, State = "READY", Steps = 0,
    TreatsSpent = 0, Errors = {}, History = {}, Blocked = {}, NPCBackoff = {},
    LastAction = nil, LastSnapshot = nil, Busy = false, ActiveNPC = nil, FieldBackoff = {},
    SnapshotAt = 0, FarmObservation = nil,
    PollenClicks = 0, ClickState = "Idle", LastClickAt = 0,
    ClickBusy = false,
    TokenVisits = 0, TokenCredits = 0,
    TokenDefinitions = {},
    TokenLedger = {}, TokenName = nil, TokenPriorityHits = 0,
    Route = nil, RouteLaps = 0, FarmSliceId = 0,
    SproutName = nil, SproutsPopped = 0, SproutsAbandoned = 0, LastSproutField = nil, LastSproutFarmAt = nil,
    LastSproutFarmStartedAt = nil, LastSproutPos = nil, LastSproutName = nil, IgnoredSprouts = setmetatable({}, {__mode="k"}),
    Dodges = 0, LastDodgeAt = 0, ThreatName = nil, ThreatDistance = nil, OrbitSign = 1,
    SoftErrors = 0, ErrorBackoff = nil,
    GearAttempts = {}, GearBought = 0, GearLast = nil, TreatsBought = 0, TreatBuys = 0,
    CodesDone = false, CodesAccepted = 0, CodesTried = 0,
    AntiAFKTicks = 0, AntiAFKLast = 0,
    EventTarget = nil, EventKind = nil, EventSince = 0, EventResumeAt = 0, EventVisits = 0,
    EventIgnored = setmetatable({}, {__mode="k"}),
    CraftMessage = "Idle", CraftRetryAt = 0, CraftsStarted = 0, CraftsCollected = 0,
    ConversionId = 0, Session = nil,
    EggsHatched = 0, EggBuys = 0, EggLast = nil, EggBackoff = 0,
    MonstersKilled = 0, MonsterLast = nil, CombatBackoff = 0,
    Conversion = { phase = "Idle", pollenBefore = 0, honeyBefore = 0, converted = 0, honeyGained = 0 },
    MemoryMatch = nil, MemoryMatchPlays = 0, MemoryMatchLast = nil, MemoryMatchBackoff = {},
    ToyBackoff = {}, ToyState = { claimed = 0, message = "Ready", last = nil },
    BloomState = nil, BloomFailures = setmetatable({}, { __mode = "k" }),
}
if env.BSS_KAITUN then
    local old=env.BSS_KAITUN
    local previousStatus=old.GetStatus and old.GetStatus() or {}
    runtime.TreatsSpent=previousStatus.treatsSpent or 0
    for _,pause in ipairs(previousStatus.fieldPauses or {}) do
        runtime.FieldBackoff[pause.field]=os.clock()+pause.seconds
        runtime.FieldReasons=runtime.FieldReasons or {}
        runtime.FieldReasons[pause.field]=pause.reason
    end
    runtime.PreviousBossPolicy=old.BossPolicy
    runtime.PreviousMemoryLedger=old.MemoryLedger or {completed=previousStatus.memoryMatchPlays or 0,rewards={}}
    runtime.PreviousProgress=old.Progress and old.Progress.state
    runtime.PreviousSprinklers=old.SprinklerController and old.SprinklerController.state
    runtime.PreviousLoot=old.Loot
    runtime.PreviousQuestBudget=old.QuestSupport and {gumdrops=old.QuestSupport.gumdrops,crafts=old.QuestSupport.crafts}
end
local API = { Config = Config, Guide = GUIDE, Version = "0.39.0" }
API.SaveConfig = saveOptions
API.ConfigPath = optionsPath
-- ITEM_POLICY_BEGIN
API.ItemPolicy=assert(loadstring([=[local P={}
function P.IsSavedEgg(name)
    local n=tostring(name or ""):lower():gsub("[^%a]",""):gsub("^gifted",""):gsub("egg$","")
    return n=="gold" or n=="golden" or n=="diamond" or n=="mythic"
end
return P
]=], 'Item-Policy'))()
if API.ItemPolicy.IsSavedEgg(Config.EggBuyType) then Config.EggBuyType='Auto' end
-- ITEM_POLICY_END
API.Performance={started=os.clock(),actions={},tokenScans=0,tokenCandidates=0,clickPolls=0,plans=0,planSeconds=0}
function API.EfficiencyReport()
    local p=API.Performance
    return {elapsed=os.clock()-p.started,actions=p.actions,tokenScans=p.tokenScans,tokenCandidates=p.tokenCandidates,clickPolls=p.clickPolls,plans=p.plans,averagePlanMs=p.plans>0 and p.planSeconds/p.plans*1000 or 0}
end
-- PLANNER_POLICY_BEGIN
API.Policy=assert(loadstring([=[local Policy = {}

function Policy.ShouldConvert(pollen, capacity, threshold, quest)
    if capacity <= 0 or pollen <= 0 then return false end
    return pollen / capacity >= (quest and math.min(threshold,0.25) or threshold)
end

function Policy.QuestScore(snapshot, field)
    local score = 0
    for _,quest in ipairs(snapshot.quests or {}) do
        for _,task in ipairs(quest.tasks or {}) do
            if not task.done and (task.kind=="Collect Pollen" or task.kind=="Collect Tokens" or task.kind=="Collect Goo")
                and (not task.zone or task.zone==field.name)
                and (not task.tag or task.tag==snapshot.collector) then
                local match = task.color and ((field.colors or {})[task.color] or 0) or 1
                if match > 0 then score += math.min(1,match)*0.15 end
            end
        end
    end
    return math.min(score,0.75)
end

function Policy.FieldPause(previous)
    return math.min(1800,300*2^math.min(3,previous or 0))
end

function Policy.RetryPickup(confirmed, present, priority, attempts)
    return not confirmed and present and attempts<(priority>=90 and 3 or 2)
end

function Policy.MaterialCredited(name, before, after)
    local wanted=tostring(name):lower():gsub("[^%w]","")
    for key,value in pairs(after or {}) do
        if tostring(key):lower():gsub("[^%w]","")==wanted and type(value)=="number" then
            return value>(tonumber((before or {})[key]) or 0)
        end
    end
    return false
end

return Policy
]=], 'Planner-Policy'))()
-- PLANNER_POLICY_END
-- LOOT_QUEUE_BEGIN
API.LootFactory=assert(loadstring([=[-- Capture a finite reward cohort, then resume it across planner steps.
-- New bee abilities cannot keep a completed event job alive forever.
return function(d, previous)
    local L=previous or {jobs={},confirmed=setmetatable({},{__mode="k"}),expired=0}
    function L:Add(field,anchor,radius,source)
        local now=d.clock()
        local arrival=d.captureSeconds and d.captureSeconds(source) or 3
        local key=field or (anchor and (math.floor(anchor.X/20)..":"..math.floor(anchor.Z/20))) or "nearby"
        for _,job in ipairs(self.jobs) do
            if job.key==key then
                job.captureUntil=math.max(job.captureUntil,now+arrival)
                job.sources[source or "Drops"]=true
                self:Capture(job)
                return job
            end
        end
        local job={key=key,field=field,anchor=anchor,radius=radius or 70,
            created=now,captureUntil=now+arrival,targets=setmetatable({},{__mode="k"}),
            sources={[source or "Drops"]=true},retryAt=0}
        self.jobs[#self.jobs+1]=job
        self:Capture(job)
        return job
    end
    function L:Capture(job)
        if d.clock()>job.captureUntil then return end
        for _,token in ipairs(d.scan()) do
            if not self.confirmed[token] and d.available(token) and d.matches(job,token) then
                job.targets[token]=true
            end
        end
    end
    function L:Remaining(job)
        self:Capture(job)
        local count=0
        for token in pairs(job.targets) do
            if self.confirmed[token] then job.targets[token]=nil
            elseif not d.available(token) then
                job.targets[token]=nil
                self.expired+=1 -- Disappeared/unavailable, not claimed as a pickup.
            else count+=1 end
        end
        return count
    end
    function L:Complete(job)
        if self:Remaining(job)>0 or d.clock()<job.captureUntil then return false end
        for i,v in ipairs(self.jobs) do if v==job then table.remove(self.jobs,i) break end end
        return true
    end
    function L:Next()
        for i=#self.jobs,1,-1 do self:Complete(self.jobs[i]) end
        for _,job in ipairs(self.jobs) do
            if d.clock()>=(job.retryAt or 0) then return job end
        end
    end
    function L:Credit(token)
        self.confirmed[token]=true
        for _,job in ipairs(self.jobs) do job.targets[token]=nil end
    end
    function L:Status()
        local out={}
        for _,job in ipairs(self.jobs) do
            local names={}
            for source in pairs(job.sources) do names[#names+1]=source end
            table.sort(names)
            out[#out+1]={field=job.field,source=table.concat(names,", "),remaining=self:Remaining(job),
                age=math.floor(d.clock()-job.created),paused=(job.retryAt or 0)>d.clock()}
        end
        return out
    end
    return L
end
]=], 'Loot-Queue'))()
-- LOOT_QUEUE_END
-- QUEST_SUPPORT_BEGIN
API.QuestSupportFactory=assert(loadstring([=[-- Use the normal client activations and verify their resulting state.
return function(d)
    local Q={gumdrops=0,crafts=0,planterRetry=0,nextGoo=0,message="Ready"}
    local function actives() return require(d.rs.PlayerActives) end
    local function localPlanters() return require(d.rs.LocalPlanters) end
    function Q:OwnedPlanter()
        local c=d.player.Character
        local r=c and c:FindFirstChild("HumanoidRootPart")
        return r and localPlanters().CheckForNearbyHarvestablePlanters(r.Position,10000)
    end
    function Q:PlanterAction(snapshot)
        if (not d.config.AutoQuestPlanters and not d.config.AutoHarvestPlanters) or os.clock()<self.planterRetry then return nil end
        local needed=false
        for _,q in ipairs(snapshot.quests or {}) do
            for _,t in ipairs(q.tasks or {}) do
                if not t.done and (t.kind=="Collect Nectar" or (t.kind=="Collect Tokens" and t.tag=="Planter")) then needed=true break end
            end
        end
        local planter=self:OwnedPlanter()
        if planter then
            self.planterMessage="Planter growing: "..math.floor(planter.GrowthPercent*100).."%"
            local requested=self.harvestRequested~=nil and self.harvestRequested==planter.ActorID
            if planter.GrowthPercent<1 and not requested then return nil end
            if d.config.AutoHarvestPlanters==false and not requested then return nil end
            for _,f in ipairs(snapshot.fields or {}) do
                local part=workspace.FlowerZones:FindFirstChild(f.name)
                if part then
                    local p=part.CFrame:PointToObjectSpace(planter.Pos)
                    if math.abs(p.X)<part.Size.X/2 and math.abs(p.Z)<part.Size.Z/2 and math.abs(p.Y)<25 then
                        return {kind="QuestPlanter",harvest=true,early=requested and planter.GrowthPercent<1,field=f.name,actor=planter.ActorID,
                            reason="Harvest fully grown planter for nectar quest"}
                    end
                end
            end
            self.planterMessage="Mature planter is in an unavailable field"
            return nil
        end
        if not needed or not d.config.AutoQuest or not d.config.AutoQuestPlanters then return nil end
        local field=d.selectField(snapshot,{zone="Dandelion Field"})
        if not field then self.planterMessage="Waiting for a safe planter field" return nil end
        for _,name in ipairs({"Plastic Planter","Candy Planter","Blue Clay Planter","Red Clay Planter"}) do
            local active=actives().Get(name)
            if active and active:CanActivate() then
                return {kind="QuestPlanter",field=field,active=name,reason="Place owned planter for nectar quest"}
            end
        end
        self.planterMessage="Nectar quest: no available owned planter"
    end
    function Q:RunPlanter(action,generation)
        self.planterRetry=os.clock()+60
        local field=workspace.FlowerZones:FindFirstChild(action.field)
        assert(field,"Planter field unavailable")
        if action.harvest then
            local owned=self:OwnedPlanter()
            if not owned or owned.ActorID~=action.actor or (owned.GrowthPercent<1 and not (action.early and self.harvestRequested==owned.ActorID)) then return end
            d.teleport(CFrame.new(owned.Pos+Vector3.new(0,3,0)),generation)
            local bulb=owned.BulbPart
            if action.early then
                d.events.ClientCall("PlanterModelCollect",owned.ActorID)
            else localPlanters().PromptCollect(owned.ActorID) end
            local deadline=os.clock()+8
            while d.alive(generation) and bulb.Parent and os.clock()<deadline do task.wait(0.25) end
            assert(not bulb.Parent,"Planter harvest not verified")
            self.harvestRequested=nil
            d.runtime.PendingLoot=d.queueLoot(action.field,owned.Pos,75,"Planter")
            self.planterMessage="Planter harvested; collecting drops"
        else
            if self:OwnedPlanter() then return end
            d.teleport(field.CFrame+Vector3.new(0,field.Size.Y/2+3,0),generation)
            local active=actives().Get(action.active)
            if not active or not active:CanActivate() then return end
            active:ClientActivate()
            local deadline=os.clock()+12
            while d.alive(generation) and not self:OwnedPlanter() and os.clock()<deadline do task.wait(0.5) end
            if not d.alive(generation) then return end
            if not self:OwnedPlanter() then
                self.planterRetry=os.clock()+120
                self.planterMessage="Placement not confirmed yet; recheck ownership before retry"
                return false
            end
            self.planterMessage="Planter placed; advancing other quests while it grows"
        end
    end
    function Q:GooAvailable(stats)
        return d.config.AutoQuestGoo and self.gumdrops<d.config.QuestGumdropsBudget
            and ((stats.Eggs or {}).Gumdrops or 0)>0
    end
    function Q:UseGoo(generation)
        if os.clock()<self.nextGoo or not d.alive(generation) then return end
        local before=d.cache:Update()
        if not self:GooAvailable(before) then return end
        local active=actives().Get("Gumdrops")
        if not active or not active:CanActivate() then return end
        self.nextGoo=os.clock()+3
        local count=(before.Eggs or {}).Gumdrops or 0
        self.gumdrops+=1 -- Account for the attempt even if acknowledgement is delayed.
        active:ClientActivate()
        d.runtime.QuestGooBefore=count
        self.gooMessage="Quest gumdrops: "..self.gumdrops.."/"..d.config.QuestGumdropsBudget
    end
    function Q:CraftAction(stats,snapshot)
        if not d.config.AutoCraft or not d.config.AutoQuestCraft or stats.BlenderState
            or self.crafts>=d.config.QuestCraftBudget or os.clock()<(d.runtime.CraftRetryAt or 0) then return nil end
        local reserved={}
        local gear=snapshot.gear
        if gear and gear.category then
            for _,v in ipairs(d.cost({Category=gear.category,Type=gear.type,Amount=1},stats) or {}) do
                if v.Category=="Eggs" then reserved[v.Type]=v.Amount end
            end
        end
        for _,name in ipairs({"Oil","Enzymes","BlueExtract","RedExtract"}) do
            local recipe=d.recipes.Get(name)
            local allowed=d.policy(recipe)
            if allowed and d.requirements(stats,recipe.Requirements) and not d.budget(recipe.Ingredients,stats) then
                local ready=true
                for _,v in ipairs(recipe.Ingredients) do
                    if v.Category=="Eggs" and ((stats.Eggs or {})[v.Type] or 0)-(v.Amount or 0)<(reserved[v.Type] or 0) then ready=false end
                end
                if ready then return {kind="CraftStart",recipe=name,count=1,questCraft=true,reason="Useful ingredient for crafting quest"} end
            end
        end
        self.craftMessage="Crafting quest: ingredients reserved, missing or budget exhausted"
    end
    function Q:StatusMessage()
        local parts={}
        for _,message in ipairs({self.planterMessage or "",self.gooMessage or "",self.craftMessage or ""}) do
            if message~="" then parts[#parts+1]=message end
        end
        return #parts>0 and table.concat(parts," | ") or "Ready"
    end
    return Q
end
]=], 'Quest-Support'))()
-- QUEST_SUPPORT_END
function API.GetFieldPauses()
    local out={}
    for name,deadline in pairs(runtime.FieldBackoff) do
        if deadline>os.clock() then table.insert(out,{field=name,seconds=math.ceil(deadline-os.clock()),reason=(runtime.FieldReasons or {})[name]}) end
    end
    table.sort(out,function(a,b) return a.field<b.field end)
    return out
end
function API.MarkFieldUnsafe(name, reason)
    if not name then return end
    runtime.FieldFailures = runtime.FieldFailures or {}
    runtime.FieldReasons = runtime.FieldReasons or {}
    local count = runtime.FieldFailures[name] or 0
    runtime.FieldBackoff[name] = os.clock() + API.Policy.FieldPause(count)
    runtime.FieldFailures[name] = count + 1
    runtime.FieldReasons[name] = reason
    runtime.SnapshotAt = -math.huge
end

local Materials

local function log(state, message)
    runtime.State = state
    table.insert(runtime.History, { at = os.time(), state = state, message = message })
    if #runtime.History > 60 then table.remove(runtime.History, 1) end
end

local function countBees(stats)
    local cells = {}
    for x, column in pairs(stats.Honeycomb or {}) do
        if type(column) == "table" then
            for y, bee in pairs(column) do
                if type(bee) == "table" and bee.Type then
                    local cx = tonumber(tostring(x):match("%d+"))
                    local cy = tonumber(tostring(y):match("%d+"))
                    if cx and cy then
                        table.insert(cells, { x = cx, y = cy, level = bee.Lvl or 1, beeType = bee.Type })
                    end
                end
            end
        end
    end
    table.sort(cells, function(a, b)
        if a.level ~= b.level then return a.level < b.level end
        if a.x ~= b.x then return a.x < b.x end
        return a.y < b.y
    end)
    return cells
end

local function questOrder(bees)
    -- Guide priority, with the "no macro" rule from the same slide: Polar Bear
    -- jumps to the front when the account is not macroing.
    local order = {}
    for _, name in ipairs(GUIDE.questPriority) do table.insert(order, name) end
    if not Config.MacroMode then
        table.remove(order, table.find(order, "Polar Bear"))
        table.insert(order, 1, "Polar Bear")
    end
    return order
end

local function rankMap(bees)
    local ranks = {}
    for i, name in ipairs(questOrder(bees)) do ranks[name] = i end
    return ranks
end

-- PROGRESSION_SUPPORT_BEGIN
API.Progress=assert(loadstring([=[-- Bounded support turns preserve guide progress while advancing useful quests/badges.
return function(d,previous)
    local P={state=previous or {questTurns=0,supportCursor=1,badgeTurns=3},report={},claimRetry={}}
    function P:Order(quests)
        local result={} for _,q in ipairs(quests or {}) do result[#result+1]=q end
        if not d.config.BoostSupportQuests or self.state.questTurns<3 then return result end
        local names={"Science Bear","Polar Bear"}
        local preferred=names[self.state.supportCursor or 1]
        local found=false for _,q in ipairs(result) do if q.npc==preferred then found=true break end end
        if not found then preferred=names[preferred==names[1] and 2 or 1] end
        local first,rest={},{}
        for _,q in ipairs(result) do if q.npc==preferred then first[#first+1]=q else rest[#rest+1]=q end end
        for _,q in ipairs(rest) do first[#first+1]=q end
        return first
    end
    function P:Preferred(quests)
        if not d.config.BoostSupportQuests or self.state.questTurns<3 then return nil end
        local names={"Science Bear","Polar Bear"}
        local preferred=names[self.state.supportCursor or 1]
        local hasPreferred, hasOther=false,false
        local other=names[preferred==names[1] and 2 or 1]
        for _,q in ipairs(quests or {}) do
            if q.npc==preferred then hasPreferred=true end
            if q.npc==other then hasOther=true end
        end
        if hasPreferred then return preferred end
        if hasOther then return other end
        return nil
    end
    function P:Record(action)
        if not action then return end
        if action.npc and (action.kind=="Farm" or action.kind=="Combat" or action.kind=="Dialogue" or action.kind=="FeedTreats" or action.kind=="FeedQuestFood") then
            if action.npc=="Science Bear" or action.npc=="Polar Bear" then
                self.state.questTurns=0 self.state.supportCursor=action.npc=="Science Bear" and 2 or 1
            else self.state.questTurns=math.min(3,self.state.questTurns+1) end
        end
        if action.kind=="Farm" then
            if action.badge then self.state.badgeTurns=0
            else self.state.badgeTurns=math.min(3,self.state.badgeTurns+1) end
        end
    end
    function P:Inspect(stats,snapshot)
        local report={enabled=d.config.AutoSprinklerBadges,candidates={}}
        if not report.enabled then self.report=report return report end
        local ladder={"Basic Sprinkler","Silver Soakers","Golden Gushers","Diamond Drenchers","The Supreme Saturator"}
        local index=0
        for i,n in ipairs(ladder) do if n==stats.EquippedSprinkler then index=i end end
        local target=ladder[index+1]
        if not target then report.message="Final sprinkler already equipped" self.report=report return report end
        local definition=d.sprinklers.Get(target)
        if not definition then report.message="Sprinkler definition unavailable" self.report=report return report end
        report.target=target report.cost=definition.Cost
        for _,r in ipairs(definition.Requirements or {}) do
            if r.Type=="Earn Badges" then report.tier=r.Tier report.required=r.Amount break end
        end
        if not report.tier or not report.required then report.message="No badge gate" self.report=report return report end
        report.have=0
        for _,tier in pairs(stats.Badges or {}) do if type(tier)=="number" and tier>=report.tier then report.have+=1 end end
        report.missing=math.max(0,report.required-report.have)
        local fields={} for _,f in ipairs(snapshot.fields or {}) do fields[f.name]=f end
        for _,set in ipairs(d.badges.GetOrderedSets()) do
            local ok,data=pcall(d.badges.GetSetData,set.Name,stats)
            if ok and data then
                if data.Collectible and d.clock()>=(self.claimRetry[set.Name] or 0) then
                    report.claim=report.claim or set.Name
                end
                local task=data.Task or {}
                local field=task.Zone and fields[task.Zone]
                if report.missing>0 and (data.LastTier or 0)<report.tier and field and not data.Collectible
                    and task.Type=="Collect Pollen" and type(data.GoalAmount)=="number" and type(data.CurrentAmount)=="number" then
                    local remaining=math.max(0,data.GoalAmount-data.CurrentAmount)
                    if remaining>0 then
                        local overlap=0
                        for _,quest in ipairs(snapshot.quests or {}) do
                            for _,objective in ipairs(quest.tasks or {}) do
                                if not objective.done and objective.kind=="Collect Pollen" and objective.zone==task.Zone then overlap+=.15 end
                            end
                        end
                        local score=remaining/math.max(.1,field.multiplier or 1)/(1+overlap)
                            +math.max(0,report.tier-(data.NextTier or 1))*1e12
                        report.candidates[#report.candidates+1]={name=set.Name,field=task.Zone,remaining=remaining,
                            current=data.CurrentAmount,goal=data.GoalAmount,tier=data.NextTier,score=score}
                    end
                end
            end
        end
        table.sort(report.candidates,function(a,b) if a.score==b.score then return a.name<b.name end return a.score<b.score end)
        report.next=report.candidates[1]
        report.message=target..": "..report.have.."/"..report.required.." tier "..report.tier.." badges"
        if report.missing==0 then report.message=report.message.." | Badge requirement met"
        elseif report.next then report.message=report.message.." | Next: "..report.next.name end
        self.report=report return report
    end
    function P:ClaimAction(snapshot)
        local r=snapshot.sprinklerBadges
        if d.config.AutoSprinklerBadges and r and r.claim then
            return {kind="ClaimBadge",badge=r.claim,reason="Claim earned badge: "..r.claim}
        end
    end
    function P:FarmAction(snapshot)
        local r=snapshot.sprinklerBadges
        if not d.config.AutoSprinklerBadges or not d.config.AutoFarm or self.state.badgeTurns<3 or not r or not r.next then return end
        local v=r.next
        return {kind="Farm",field=v.field,badge=v.name,reason="Sprinkler badge: "..v.name.." ("..math.ceil(v.remaining).." pollen remaining)"}
    end
    return P
end
]=], 'Progression-Support'))()({config=Config,clock=os.clock,badges=require(RS.Badges),sprinklers=require(RS.Sprinklers)},runtime.PreviousProgress)
-- PROGRESSION_SUPPORT_END

local function reqsPass(stats, reqs)
    if not reqs then return true end
    local ok, result = pcall(Reqs.Check, stats, reqs)
    return ok and result == true
end

local function npcModel(name)
    local folder = workspace:FindFirstChild("NPCs")
    if not folder then return nil end
    for _, model in ipairs(folder:GetChildren()) do
        local tag = model:FindFirstChild("NPC")
        local available = model:FindFirstChild("Available")
        if tag and tag.Value == name and (not available or available.Value) then return model end
    end
    return nil
end

local function resolveTask(stats, active, definition, index)
    local taskType = Quests.GetTaskTypes()[definition.Type]
    assert(taskType and taskType.GetStat, "Unknown objective: " .. tostring(definition.Type))
    local goal = definition.Amount
    if type(goal) == "function" then goal = goal(stats) end
    if goal == nil then goal = taskType.GetGoal and taskType.GetGoal(definition, stats) or 1 end
    assert(type(goal) == "number" and goal > 0, "Invalid objective goal")
    local baseline = active.StartValues and active.StartValues[index]
    if baseline == nil then baseline = definition.StartValue end
    if baseline == nil then baseline = taskType.GetStat(definition, stats, true) end
    local value = taskType.GetStat(definition, stats)
    assert(type(value) == "number" and type(baseline) == "number", "Objective counter unavailable")
    local description = definition.Description
    if type(description) == "function" then description = description(stats) end
    return {
        kind = definition.Type, zone = definition.Zone, color = definition.Color,
        tag = definition.Tag, item = definition.Item, level = definition.Level,
        toy = definition.Toy, monsterType = definition.MonsterType, goal = goal,
        current = math.max(0, value - baseline),
        done = value - baseline >= goal,
        description = type(description) == "string" and description or definition.Type,
    }
end

---------------------------------------------------------------- guide economy

-- The shop window is a view over one RPC: ItemPackageEvent with "Purchase" and
-- a {Category, Type, Amount} pack. Prices and ownership come from the same
-- module the window uses, so no cost is ever hardcoded here.
local function statAccessory(stats, name)
    for _, owned in pairs((stats and stats.Accessories) or {}) do
        if owned == name then return true end
    end
    return false
end

local function guideOwned(stats, item)
    if item.category == "HiveSlot" then return (stats.UnlockedCells or 0) >= item.target end
    if item.category == "Eggs" and item.type:find("Planter", 1, true) then
        local purchased = (((stats.Totals or {}).Purchases or {}).Eggs or {})[item.type] or 0
        return ((stats.Eggs or {})[item.type] or 0) > 0 or purchased > 0
    end
    local ok, has = pcall(ItemPackages.PlayerHas, { Category = item.category, Type = item.type, Amount = 1 }, stats)
    return ok and has == true
end

local function guideSatisfied(stats, item)
    if guideOwned(stats, item) then return true end
    -- Never buy an obsolete item when a later upgrade in the same slot is owned.
    if item.slot then
        local reached = false
        for _, later in ipairs(GUIDE.gearPurchases) do
            if later == item then reached = true
            elseif reached and later.slot == item.slot and guideOwned(stats, later) then return true end
        end
    end
    return false
end

local function costEntries(pack, stats)
    local ok, cost = pcall(ItemPackages.GetCost, pack, stats)
    if not ok or type(cost) ~= "table" then return nil end
    if cost.Category ~= nil then return { cost } end
    return cost
end

local function costHave(stats, entry)
    if entry.Category == "Honey" then return stats.Honey or 0 end
    if entry.Category == "Eggs" then return ((stats.Eggs or {})[entry.Type]) or 0 end
    return nil
end

local function missingMaterials(cost, stats)
    local missing = {}
    for _, entry in ipairs(cost or {}) do
        local have = costHave(stats, entry)
        local amount = entry.Amount or 0
        if have == nil or have < amount then
            table.insert(missing, { name = entry.Type or entry.Category, have = have or 0,
                need = amount, missing = math.max(0, amount - (have or 0)) })
        end
    end
    return missing
end

local function costText(cost)
    local parts = {}
    for _, entry in ipairs(cost or {}) do
        local name = entry.Category == "Honey" and "honey" or tostring(entry.Type or entry.Category)
        table.insert(parts, name .. " " .. tostring(entry.Amount))
    end
    return table.concat(parts, " + ")
end

-- The guide's "do not spend these" list. Star Jelly covers the petal belt and
-- the amulet, Diamonds cover the mask.
local RESERVE_KEYS = { ["Eggs.Diamond"] = "Diamond", ["Eggs.StarJelly"] = "StarJelly" }

local function budgetShort(cost, stats, pack)
    for _, entry in ipairs(cost or {}) do
        local reserveName = RESERVE_KEYS[tostring(entry.Category) .. "." .. tostring(entry.Type)]
        local usesReserve = pack and ((pack.Type == "Diamond Mask" and reserveName == "Diamond")
            or (pack.Type == "Petal Belt" and reserveName == "StarJelly"))
        if entry.Category=="Eggs" and (entry.Amount or 0)>0 and API.ItemPolicy.IsSavedEgg(entry.Type)
            and not reserveName then
            return "Protected egg: "..tostring(entry.Type)
        end
        if reserveName and not usesReserve then
            local have = costHave(stats, entry) or 0
            if have - (entry.Amount or 0) < (GUIDE.preserve[reserveName] or 0) then
                return "Reserve: " .. reserveName
            end
        end
    end
    for _, entry in ipairs(cost or {}) do
        local have = costHave(stats, entry)
        if have == nil then return "Unverifiable resource: " .. tostring(entry.Type or entry.Category) end
        if have < (entry.Amount or 0) then
            return "Missing " .. tostring(entry.Type or entry.Category) .. " (" .. tostring(math.max(0, (entry.Amount or 0) - have)) .. ")"
        end
    end
    return nil
end

local function canAfford(pack, stats)
    local cost = costEntries(pack, stats)
    if not cost or #cost == 0 then return false, "Price unavailable" end
    local short = budgetShort(cost, stats, pack)
    if short then return false, short end
    local ok, can = pcall(ItemPackages.CanPurchase, pack, stats)
    if not ok or not can then return false, "Blocked by game requirements" end
    return true, costText(cost)
end

local function gearSummary(stats)
    if type(stats) ~= "table" then return nil end
    local owned = 0
    for _, item in ipairs(GUIDE.gearPurchases) do
        if guideSatisfied(stats, item) then owned += 1 end
    end
    for _, item in ipairs(GUIDE.gearPurchases) do
        if not guideSatisfied(stats, item) and not (item.macroOnly and not Config.MacroMode)
            and not (item.manualOnly and Config.MacroMode)
            and not (item.name == "Cobalt Guard" and canAfford({Category="Accessory",Type="Diamond Mask",Amount=1}, stats)) then
            -- Two rejected attempts and the item is parked: a purchase that the
            -- server accepts but never credits would otherwise burn honey forever.
            local attempts = runtime.GearAttempts[item.name] or 0
            if attempts >= 2 then
                return { name = item.name, owned = owned, affordable = false, parked = true,
                    reason = "Purchase not credited twice" }
            end
            local pack = { Category = item.category, Type = item.type, Amount = 1 }
            local bees = #countBees(stats)
            if item.minBees and bees < item.minBees then
                return { name = item.name, owned = owned, total = #GUIDE.gearPurchases, affordable = false,
                    reason = "Requiere " .. item.minBees .. " bees" }
            end
            if item.target and (stats.UnlockedCells or 0) > bees then
                return { name = item.name, owned = owned, total = #GUIDE.gearPurchases, affordable = false,
                    reason = "Hatch eggs in empty cells before buying another slot" }
            end
            local affordable, detail = canAfford(pack, stats)
            return { name = item.name, category = item.category, type = item.type, owned = owned,
                affordable = affordable, reason = detail, attempts = attempts, total = #GUIDE.gearPurchases, target = item.target, missing = missingMaterials(costEntries(pack, stats), stats) }
        end
    end
    return { name = nil, owned = owned, affordable = false, reason = "Route through Coconut Clogs complete; SSA, blue hive and endgame route still pending" }
end

-- Green-arrow purchases may run alongside the white route, but cannot consume
-- resources still reserved for its current objective.
local function guidePlanterSummary(stats, primary)
    if not Config.AutoGuidePlanters or #countBees(stats) < 25 then return nil end
    local reserved = {}
    if primary and primary.name and primary.category then
        for _, entry in ipairs(costEntries({Category=primary.category,Type=primary.type,Amount=1}, stats) or {}) do
            local key = tostring(entry.Category) .. ":" .. tostring(entry.Type)
            reserved[key] = (reserved[key] or 0) + (entry.Amount or 0)
        end
    end
    for _, name in ipairs(GUIDE.planters) do
        local item = {category="Eggs",type=name}
        if not guideOwned(stats, item) and (runtime.GearAttempts[name] or 0) < 2 then
            local pack = {Category="Eggs",Type=name,Amount=1}
            local affordable = canAfford(pack, stats)
            if affordable then
                local spare = true
                for _, entry in ipairs(costEntries(pack, stats) or {}) do
                    local key = tostring(entry.Category) .. ":" .. tostring(entry.Type)
                    if (costHave(stats, entry) or 0) - (entry.Amount or 0) < (reserved[key] or 0) then spare = false break end
                end
                if spare then return {name=name,category="Eggs",type=name,affordable=true} end
            end
        end
    end
    return nil
end

-- The account now permits Royal Jelly in target and intermediate recipes.
local function recipePolicy(recipe)
    if not recipe or type(recipe.Ingredients) ~= "table" then return false, "Recipe unavailable" end
    for _, item in ipairs(recipe.Ingredients) do
        if item.Category=="Eggs" and (item.Amount or 0)>0 and API.ItemPolicy.IsSavedEgg(item.Type) then return false,"Protected egg: "..tostring(item.Type) end
        if not Config.CraftUseRoyalJelly and item.Category == "Eggs" and item.Type == "RoyalJelly" and (item.Amount or 0)>0 then
            return false, "Royal Jelly protected: recipe disabled"
        end
    end
    return true
end

local function craftSummary(stats, primary, ignoreRetry)
    if not Config.AutoCraft then return nil, "Auto Craft disabled" end
    local order = stats.BlenderState
    if order then
        local recipe = BlenderRecipes.Get(order.Recipe)
        if not recipe or not order.Count or not order.StartTime or not stats.LoadTime or not stats.PlaytimeAtLoad then
            return nil, "Waiting for Blender state"
        end
        local elapsed = stats.PlaytimeAtLoad + (stats.OfflineProgressTime or 0)
            + (require(RS.OsTime)() - stats.LoadTime) - order.StartTime
        local remaining = recipe.Time * order.Count - elapsed
        if remaining <= 0 then return {kind="CraftCollect",recipe=order.Recipe}, "Ready: " .. order.Recipe end
        return nil, "Blending " .. order.Recipe .. ": " .. tostring(math.ceil(remaining)) .. " s left"
    end
    if not ignoreRetry and os.clock() < runtime.CraftRetryAt then return nil, runtime.CraftMessage end
    if not primary or not primary.category then return nil, "No pending guide recipe" end
    local cost = costEntries({Category=primary.category,Type=primary.type,Amount=1},stats) or {}
    local reserved = {}
    for _, entry in ipairs(cost) do
        if entry.Category=="Eggs" then reserved[entry.Type]=entry.Amount end
    end
    local reason = "No craftable materials missing"
    local visiting = {}
    local function visit(name, needed, depth)
        if depth>10 or visiting[name] then return nil end
        local have = (stats.Eggs or {})[name] or 0
        if have>=needed then return nil end
        local recipe=BlenderRecipes.Get(name)
        if not recipe then reason="Missing raw material: " .. name return nil end
        local allowed,why=recipePolicy(recipe)
        if not allowed then reason=name .. ": " .. why return nil end
        if not reqsPass(stats,recipe.Requirements) then reason="Recipe requirements not met: " .. name return nil end
        visiting[name]=true
        local ready=true
        for _, ingredient in ipairs(recipe.Ingredients) do
            local amount=ingredient.Amount or 0
            local owned=costHave(stats,ingredient) or 0
            local reserve=ingredient.Category=="Eggs" and (reserved[ingredient.Type] or 0) or 0
            if owned-amount<reserve then
                ready=false
                if ingredient.Category=="Eggs" then
                    local child=visit(ingredient.Type,amount+reserve,depth+1)
                    if child then visiting[name]=nil return child end
                end
            end
        end
        visiting[name]=nil
        if ready and not budgetShort(recipe.Ingredients,stats) then
            return {kind="CraftStart",recipe=name,count=1}
        end
        return nil
    end
    for _, entry in ipairs(cost) do
        if entry.Category=="Eggs" then
            local action=visit(entry.Type,entry.Amount or 0,0)
            if action then return action,"Prepare " .. action.recipe end
        end
    end
    return nil,reason
end

local function treatBuySummary(stats)
    if not Config.AutoBuyTreats or type(stats) ~= "table" then return nil end
    if runtime.TreatBuys >= Config.TreatBuyMax then return nil end
    local treats = (stats.Eggs or {}).Treat or 0
    if treats >= Config.TreatBuyMinimum then return nil end
    -- Never compete with the guide's next gear purchase: when that item is
    -- within reach of the current wallet, the honey stays saved for it.
    for _, item in ipairs(GUIDE.gearPurchases) do
        if not guideSatisfied(stats, item) then
            local cost = costEntries({ Category = item.category, Type = item.type, Amount = 1 }, stats)
            local gearHoney = 0
            for _, entry in ipairs(cost or {}) do
                if entry.Category == "Honey" then gearHoney = entry.Amount or 0 end
            end
            if gearHoney > 0 and gearHoney <= (stats.Honey or 0) * 5 then return nil end
            break
        end
    end
    local pack = { Category = "Eggs", Type = "Treat", Amount = Config.TreatBuyAmount }
    local cost = costEntries(pack, stats)
    if not cost then return nil end
    local honeyCost = 0
    for _, entry in ipairs(cost) do
        if entry.Category ~= "Honey" then return nil end
        honeyCost += entry.Amount or 0
    end
    if (stats.Honey or 0) - honeyCost < Config.TreatHoneyReserve then return nil end
    local ok, can = pcall(ItemPackages.CanPurchase, pack, stats)
    if not ok or not can then return nil end
    return { amount = Config.TreatBuyAmount, cost = honeyCost, treats = treats }
end

-- Hive cells are a 5x5 grid keyed x1..x5 / y1..y5 in the stat cache. Unlocked
-- cells above the bee count are the free slots waiting for an egg.
local function hiveFreeCells(stats)
    local occupied, used = {}, 0
    for _, cell in ipairs(countBees(stats)) do
        occupied[cell.x .. "," .. cell.y] = true
        used += 1
    end
    local unlocked = tonumber((stats or {}).UnlockedCells) or 0
    local free = {}
    for y = 1, 10 do
        for x = 1, 5 do
            if #free + used < unlocked and not occupied[x .. "," .. y] then
                table.insert(free, { x = x, y = y })
            end
        end
    end
    return free, used
end

local EGG_TYPES = { "Silver", "Basic" }

local function eggTicketCost(eggType)
    local ok, def = pcall(function() return EggTypes.Get(eggType) end)
    if not ok or type(def) ~= "table" then return 0 end
    return tonumber(def.TicketCost) or 0
end

-- Which egg to hatch next. Owned eggs first (best first), then a ticket purchase.
-- "Auto" never buys with honey: Basic eggs scale past a million and that money
-- belongs to the guide's gear ladder.
local function eggPick(state)
    local free = state.free or 0
    if free <= 0 then return nil, "no empty hive cells" end
    local eggs = state.eggs or {}
    local tickets = state.tickets or 0
    local reserve = state.reserve or 0
    local mode = state.mode or "Auto"
    if API.ItemPolicy.IsSavedEgg(mode) then return nil,"Protected egg: "..mode end
    if mode ~= "Auto" then
        if (eggs[mode] or 0) > 0 then return { type = mode, action = "use" } end
        local cost = eggTicketCost(mode)
        if cost > 0 and tickets - reserve >= cost then return { type = mode, action = "buy", tickets = cost } end
        return nil, "no " .. mode .. " ni Tickets"
    end
    for _, eggType in ipairs(EGG_TYPES) do
        if (eggs[eggType] or 0) > 0 then return { type = eggType, action = "use" } end
    end
    local cost = eggTicketCost("Silver")
    if cost > 0 and tickets - reserve >= cost then return { type = "Silver", action = "buy", tickets = cost } end
    return nil, "no eggs or tickets"
end

API.PickEgg=eggPick

local function hiveGuide(stats)
    local cells = countBees(stats)
    local gifted, giftedTypes = 0, {}
    local useless, levelMax = 0, 0
    local uselessSet = { Demon = true, Lion = true, Rage = true, Brave = true }
    for _, cell in ipairs(cells) do
        if cell.level > levelMax then levelMax = cell.level end
    end
    for x, column in pairs((stats or {}).Honeycomb or {}) do
        if type(column) == "table" then
            for y, bee in pairs(column) do
                if type(bee) == "table" and bee.Type then
                    local isGifted = false
                    for _, trait in ipairs(bee.Traits or {}) do
                        if tostring(trait) == "Gifted" then isGifted = true break end
                    end
                    if isGifted then
                        gifted += 1
                        giftedTypes[bee.Type] = (giftedTypes[bee.Type] or 0) + 1
                    elseif uselessSet[bee.Type] then
                        useless += 1
                    end
                end
            end
        end
    end
    local owned, missing = {}, {}
    local eggs = (stats or {}).Eggs or {}
    for _, planter in ipairs(GUIDE.planters) do
        if guideOwned(stats, {category="Eggs",type=planter}) then table.insert(owned, planter) else table.insert(missing, planter) end
    end
    local duplicates = {}
    for name, count in pairs(giftedTypes) do
        if count > 1 then table.insert(duplicates, name .. " x" .. count) end
    end
    table.sort(duplicates)
    return { bees = #cells, levelMax = levelMax, gifted = gifted, giftedTypes = giftedTypes,
        duplicates = duplicates, uselessUngifted = useless,
        plantersOwned = owned, plantersMissing = missing,
        levelTarget = (#cells >= 50 and 12 or (#cells >= 25 and 8 or 0)) }
end

-- Memory Match boards are server-rolled; the client only receives a tile's
-- type when it is revealed. The solver keeps every revealed tile and spends
-- each chance on known pairs first, then on the most informative unknown tile.
local function activeMemoryMatchGame()
    local manager = MemoryMatchManager
    if not manager then return nil end
    for _, method in ipairs({ "SetActiveGame", "InitListeners" }) do
        local fn = manager[method]
        if type(fn) == "function" then
            for index = 1, 4 do
                local ok, value = pcall(debug.getupvalue, fn, index)
                if ok and type(value) == "table" and value.GameType and value.RevealedTiles and value.Grid then
                    if not value.Finished and value.Alive ~= false then return value end
                end
            end
        end
    end
    return nil
end

function API.MemoryMatchAccess(gameType, bees)
    local required=tonumber(tostring(gameType):match("^(%d+)Zone$")) or 0
    if bees<required then return false,"Requires "..required.." bees (have "..bees..")",required end
    return true,nil,required
end

local function memoryMatchSummary(stats, honey)
    local result = { enabled = Config.AutoMemoryMatch == true, tables = {}, nextTable = nil }
    if not result.enabled then return result end
    local toys = workspace:FindFirstChild("Toys")
    if not toys then return result end
    local now = math.floor(require(RS.OsTime)())
    local placeType
    local okPlace, placeInfo = pcall(function() return require(game:GetService("ReplicatedFirst").PlaceInfo) end)
    if okPlace and type(placeInfo) == "table" then placeType = placeInfo.PlaceType end
    local toyTimes = (stats and stats.ToyTimes) or {}
    local reserve = tonumber(Config.MemoryMatchHoneyReserve) or 0
    local bees=#countBees(stats)
    for _, model in ipairs(toys:GetChildren()) do
        local gameTypeValue = model:FindFirstChild("GameType")
        local gameType = gameTypeValue and gameTypeValue.Value
        local definition = gameType and MemoryMatchGameTypes[gameType]
        if model:IsA("Model") and type(gameType) == "string" and type(definition) == "table" then
            local placeValue = model:FindFirstChild("PlaceType")
            local placeOK = placeValue == nil or placeType == nil or placeValue.Value == placeType
            local costValue = model:FindFirstChild("CostAmount")
            local cost = tonumber(costValue and costValue.Value) or tonumber(definition.PlayCost) or 0
            local cooldownValue = model:FindFirstChild("Cooldown")
            local cooldown = tonumber(cooldownValue and cooldownValue.Value) or tonumber(definition.Cooldown) or 0
            local last = tonumber(toyTimes[model.Name]) or 0
            local remaining = math.max(0, cooldown - (now - last))
            local backedOff = (runtime.MemoryMatchBackoff[model.Name] or 0) > os.clock()
            local ready = placeOK and remaining <= 0 and not backedOff
            local reqOK = true
            local requirementScript = model:FindFirstChild("Requirements")
            if requirementScript then
                local okReq, passed = pcall(function() return reqsPass(stats, require(requirementScript)) end)
                reqOK = okReq and passed == true
            end
            local gateOK,accessReason,beesRequired=API.MemoryMatchAccess(gameType,bees)
            reqOK=reqOK and gateOK
            local affordable = (tonumber(honey) or 0) - cost >= reserve
            table.insert(result.tables, {
                name = model.Name, gameType = gameType, cost = cost, cooldown = cooldown,
                remaining = remaining, ready = ready and gateOK, reqOK = reqOK, affordable = affordable,
                accessReason=accessReason,beesRequired=beesRequired,
                rows = definition.NumRows, cols = definition.NumCols, baseChances = definition.BaseChances,
            })
        end
    end
    table.sort(result.tables, function(a, b)
        if a.cost ~= b.cost then return a.cost < b.cost end
        return a.name < b.name
    end)
    for _, entry in ipairs(result.tables) do
        if entry.ready and entry.reqOK and entry.affordable then
            result.nextTable = entry
            break
        end
    end
    return result
end

local function readSnapshot(force)
    local stats
    if force or os.clock() - runtime.SnapshotAt >= Config.RefreshSeconds then
        stats = Cache:Update()
        runtime.SnapshotAt = os.clock()
    else stats = Cache:Get() end
    assert(type(stats) == "table", "Statistics unavailable")
    local core = player:FindFirstChild("CoreStats")
    assert(core, "CoreStats unavailable")
    local function live(name)
        local v = core:FindFirstChild(name)
        assert(v and v:IsA("ValueBase") and type(v.Value) == "number", name .. " unavailable")
        return v.Value
    end
    local cells = countBees(stats)
    local snap = {
        player = player.Name, bees = #cells, cells = cells,
        currentZone = player:GetAttribute("CurrentZone"),
        pollen = live("Pollen"), capacity = live("Capacity"), honey = live("Honey"),
        quests = {}, offers = {}, fields = {}, warnings = {},
        collector = stats.EquippedCollector, treats = (stats.Eggs or {}).Treat or 0,
    }
    snap.foods = table.clone(stats.Eggs or {})
    snap.gear = gearSummary(stats)
    snap.craft, runtime.CraftMessage = craftSummary(stats,snap.gear)
    snap.guidePlanter = guidePlanterSummary(stats, snap.gear)
    snap.treatBuy = treatBuySummary(stats)
    snap.hive = hiveGuide(stats)
    snap.memoryMatch = memoryMatchSummary(stats, snap.honey)
    local freeCells = hiveFreeCells(stats)
    snap.hiveFreeCells = #freeCells
    snap.egg, snap.eggReason = eggPick({ mode = Config.EggBuyType, free = #freeCells,
        eggs = (stats.Eggs or {}), tickets = ((stats.Eggs or {}).Ticket or 0),
        reserve = Config.EggTicketReserve })
    local currentCharacter = player.Character
    local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
    if currentHumanoid then snap.health, snap.maxHealth = currentHumanoid.Health, currentHumanoid.MaxHealth end
    local hiveRef = player:FindFirstChild("Honeycomb")
    local hive = hiveRef and hiveRef.Value
    local platform = hive and hive:FindFirstChild("Platform")
    snap.atOwnHive = platform and platform.Value and HiveActivator.Search(player) == platform.Value or false
    snap.hivePhase = hive and hive:FindFirstChild("Phase") and hive.Phase.Value
    local ranks = rankMap(snap.bees)
    local completed = {}
    for _, name in ipairs((stats.Quests or {}).Completed or {}) do completed[name] = true end
    snap.completed = completed
    for _, active in ipairs((stats.Quests or {}).Active or {}) do
        local d = Quests:Get(active.Name)
        -- Old seasonal records can survive removal of the quest definition.
        if d and ranks[d.NPC] then
            local ok, result = pcall(function()
                local tasks, done = {}, true
                for i, definition in ipairs(Quests.ResolveTasks(d, stats)) do
                    local objective = resolveTask(stats, active, definition, i)
                    table.insert(tasks, objective)
                    if not objective.done then done = false end
                end
                return { name = active.Name, npc = d.NPC, tasks = tasks, done = done, rewards = d.Rewards }
            end)
            if ok then table.insert(snap.quests, result)
            else table.insert(snap.warnings, active.Name .. ": " .. tostring(result)) end
        elseif not d then table.insert(snap.warnings, "Definition unavailable: " .. active.Name) end
    end
    table.sort(snap.quests, function(a, b)
        if ranks[a.npc] ~= ranks[b.npc] then return ranks[a.npc] < ranks[b.npc] end
        return a.name < b.name
    end)
    for _, name in ipairs(NPC_NAMES) do
        local definition = NPCs.Get(name)
        local allowed = snap.bees >= (NPC_BEES[name] or math.huge)
        if name == "Dapper Bear" then
            allowed = false
            for _, gate in ipairs(workspace.Gates:GetChildren()) do
                local m = gate:FindFirstChild("Requirements")
                if gate.Name == "Dapper Shop" and m and reqsPass(stats, require(m)) then allowed = true end
            end
        end
        if allowed and ranks[name] and definition and npcModel(name) and reqsPass(stats, definition.TalkReqs) then
            local ok, index, phase = pcall(NPCs.GetNextEventPhase, name, stats)
            local event = ok and definition.Events[index]
            if event and (phase == "Start" or phase == "Finish" or event.Type == "Dialogue") then
                -- Options may spend translators or summon challenges; never choose them blindly.
                if event.Type ~= "Options" and event.Type ~= "Repeat Dialogue" then
                    table.insert(snap.offers, { npc = name, phase = phase, eventType = event.Type,
                        quest = event.Quest, rank = ranks[name] })
                end
            end
        end
    end
    table.sort(snap.offers, function(a, b)
        if (a.phase == "Finish") ~= (b.phase == "Finish") then return a.phase == "Finish" end
        return a.rank < b.rank
    end)
    local zones = workspace:FindFirstChild("FlowerZones")
    if zones then
        for name, bees in pairs(FIELD_BEES) do
            local part = zones:FindFirstChild(name)
            if part and part:IsA("BasePart") and snap.bees >= bees
                and (not runtime.FieldBackoff[name] or os.clock() >= runtime.FieldBackoff[name])
                and (name~="Coconut Field" or API.CoconutFarmSafe(stats)) then
                local field = { name = name, multiplier = 1, colors = {}, position = part.Position, risk = FIELD_RISK[name] or 0 }
                local m = part:FindFirstChild("GeneralMultiplier")
                if m then field.multiplier = m.Value end
                for _, color in ipairs({ "Red", "Blue", "White" }) do
                    local v = part:FindFirstChild(color)
                    field.colors[color] = v and v.Value or 0
                end
                table.insert(snap.fields, field)
            end
        end
    end
    snap.npcBackoff = {}
    for name, deadline in pairs(runtime.NPCBackoff) do if deadline>os.clock() then snap.npcBackoff[name]=true end end
    snap.sprinklerBadges=API.Progress:Inspect(stats,snap)
    snap.materials = Materials:Inspect(stats,snap)
    runtime.LastSnapshot = snap
    return snap
end

local function selectField(snapshot, task)
    local best, bestScore
    local averageLevel = 0
    for _, cell in ipairs(snapshot.cells or {}) do averageLevel += cell.level end
    averageLevel /= math.max(1, #(snapshot.cells or {}))
    for _, f in ipairs(snapshot.fields) do
        if (not task.zone or task.zone == f.name) and (runtime.FieldBackoff[f.name] or 0) <= os.clock() then
            local color = task.color and f.colors[task.color] or 1
            -- Blue tilt from the guide: any free-choice farm leans blue, because
            -- the hive and the first masks are blue. Tagged tasks keep their colour.
            local tilt = 1
            if Config.BlueTilt and not task.color and not task.zone then
                tilt = 1 + 0.8 * ((f.colors and f.colors.Blue) or 0)
            end
            local score = color * tilt * f.multiplier * (1 + API.Policy.QuestScore(snapshot,f)) / (1 + (f.risk or 0) * (averageLevel < 8 and 2 or 0.1))
            if score > 0 and (not bestScore or score > bestScore or score == bestScore and f.name < best.name) then
                best, bestScore = f, score
            end
        end
    end
    return best and best.name
end

-- Defined with the field helpers further down; Plan calls it at runtime after
-- the whole chunk is loaded. AutoSprouts is not limited to the field being
-- farmed: a sprout rewards the whole hive, so the planner travels to it.
local activeSprout
local eventAction
local bossAction
local function sproutEnabled()
    -- EventSprouts only gates the in-field event scanner. The direct sprout
    -- priority and gap cap follow AutoSprouts so a 3-minute cap cannot be
    -- disabled accidentally by an event toggle.
    return Config.AutoSprouts and Config.AutoFarm
end
local function sproutOverdue(now)
    if not sproutEnabled() or runtime.LastSproutFarmAt == nil then return false end
    return (now or os.clock()) - runtime.LastSproutFarmAt >= Config.SproutMaxGapSeconds
end
local function sproutFarmExpired(now)
    if not runtime.LastSprout or not runtime.LastSproutFarmStartedAt then return false end
    return (now or os.clock()) - runtime.LastSproutFarmStartedAt >= Config.SproutMaxFarmSeconds
end
-- A sprout that vanished leaves its reward pile where it stood. Queue that
-- pile the moment the sprout is gone, even if the slice that farmed it already
-- ended, so quest travel or another sprout cannot strand the drops.
local function settleSproutEnd()
    local sprout = runtime.LastSprout
    if not sprout or sprout.Parent then return false end
    local fieldName = runtime.LastSproutField
    local position = runtime.LastSproutPos
    local name = runtime.LastSproutName or sprout.Name
    runtime.LastSprout, runtime.LastSproutField, runtime.LastSproutPos = nil, nil, nil
    runtime.LastSproutName, runtime.LastSproutFarmStartedAt = nil, nil
    runtime.SproutName = nil
    if fieldName then
        runtime.SproutsPopped += 1
        if Config.AutoTokens and API.QueueLoot then
            local job = API.QueueLoot(fieldName, position, 75, "Sprout: " .. tostring(name))
            if job then job.sproutLoot = true end
            runtime.PendingLoot = job
        end
    end
    return true
end
local function sproutInterruptProtected(action)
    return action ~= nil and (action.kind == "Recover" or action.kind == "SproutWait"
        or action.sprout or action.eventKind == "Sprout")
end
local function sproutAction(snapshot)
    if not sproutEnabled() then return nil end
    local accessible = {}
    for _, f in ipairs(snapshot.fields or {}) do accessible[f.name] = true end
    local _, _, fieldName = activeSprout(accessible)
    if not fieldName then return nil end
    return { kind = "Farm", field = fieldName, reason = "Active sprout in " .. fieldName, sprout = true }
end

------------------------------------------------------------------ combat
-- Monsters live in workspace.Monsters as a model with a MonsterType tag and a
-- Humanoid; bees damage them on their own once the player is close. Kills land
-- in Totals.Kills, which is exactly the counter the quest reads.
local function killCount(stats, monsterType)
    local kills = (stats and stats.Totals and stats.Totals.Kills) or {}
    return kills[monsterType] or 0
end

local function respawnLeft(lastKill, respawn, now)
    if not lastKill or lastKill <= 0 then return 0 end
    local left = (lastKill + respawn) - now
    if left < 0 then return 0 end
    return left
end

local function monsterRespawn(monsterType)
    local ok, def = pcall(function() return MonsterTypes.Get(monsterType) end)
    if ok and type(def) == "table" and def.Stats and def.Stats.RespawnCooldown then
        return def.Stats.RespawnCooldown
    end
    return 300
end

-- A level-4 Mantis has 115 HP, hits for 13-20 and lands a lunge every couple of
-- seconds. Trading blows at its own AttackRadius (14) kills a 100 HP character.
-- Measured: holding AttackRadius + 10 (24 for the Mantis) with the collector
-- swinging killed a Lvl 4 Mantis in 19 s and lost 15-40 HP to two lunges.
local COMBAT_RANGE_MARGIN = 10

local function monsterReach(monsterType)
    local ok, def = pcall(function() return MonsterTypes.Get(monsterType) end)
    if ok and type(def) == "table" and def.Stats and def.Stats.AttackRadius then
        return def.Stats.AttackRadius
    end
    return 12
end

-- Bees swarm a monster the player is near; the swing keeps them on it. The
-- distance is outside AttackRadius but inside the range the swarm works from.
local function combatRange(monsterType)
    return monsterReach(monsterType) + COMBAT_RANGE_MARGIN
end

-- Higher-level monsters hit harder and take longer to drop: pick the lowest
-- level live one, and the lowest level ready spawner when none is alive.
local function monsterLevel(m)
    local lv = m and m:FindFirstChild("MonsterLevel")
    if lv and lv:IsA("ValueBase") and type(lv.Value) == "number" then return lv.Value end
    local lv2 = m and m:FindFirstChild("Level")
    if lv2 and lv2:IsA("ValueBase") and type(lv2.Value) == "number" then return lv2.Value end
    return math.huge
end

local function liveMonster(monsterType)
    local best, bestLevel
    local function check(m)
        local tag = m:FindFirstChild("MonsterType")
        local h = m:FindFirstChildOfClass("Humanoid")
        if tag and tag.Value == monsterType and h and h.Health > 0 then
            local level = monsterLevel(m)
            if not best or level < bestLevel then best, bestLevel = m, level end
        end
    end
    for _, name in ipairs({"Monsters", "FEMonsters"}) do
        local folder=workspace:FindFirstChild(name)
        for _, m in ipairs(folder and folder:GetChildren() or {}) do check(m) end
    end
    for _, m in ipairs(workspace:GetChildren()) do
        if m:IsA("Model") and m:FindFirstChild("MonsterType") then check(m) end
    end
    return best
end

local function readySpawner(monsterType, stats)
    local bossScheduleReady=false
    if API.BossPolicy and API.BossPolicy:IsBoss(monsterType) and API.BossRespawnRemaining then
        local remaining=API.BossRespawnRemaining(monsterType,stats)
        if remaining and remaining>0 then return nil end
        bossScheduleReady=remaining==0
    end
    local folder = workspace:FindFirstChild("MonsterSpawners")
    if not folder then return nil end
    local times = (stats or {}).MonsterTimes or {}
    local now, respawn = os.time(), monsterRespawn(monsterType)
    local best, bestLevel
    for _, s in ipairs(folder:GetChildren()) do
        local tag = s:FindFirstChild("MonsterType")
        if tag and tag.Value == monsterType and s:IsA("BasePart") then
            if bossScheduleReady or respawnLeft(times[s.Name] or 0, respawn, now) <= 0 then
                local level = monsterLevel(s)
                if not best or level < bestLevel then best, bestLevel = s, level end
            end
        end
    end
    return best
end

function API.CoconutFarmSafe(stats)
    return not liveMonster("Coconut Crab") and not readySpawner("Coconut Crab",stats)
end
-- FIELD_BOOSTS_BEGIN
API.FieldBoostPolicy=assert(loadstring([=[-- Pure parsing and selection of temporary field-specific boosts.
local B={}
local function norm(v) return tostring(v or ""):lower():gsub("[^%a]","") end
function B.Extract(raw,fields,now,trustedActive)
    local found,seen={},{}
    local function visit(value,key,depth)
        if depth>4 or type(value)~="table" or seen[value] then return end
        seen[value]=true
        local params=value.Params or value.Parameters or {}
        if type(params)~="table" then params={} end
        local label=value.Zone or value.Field or params.Zone or params.Field or value.Name or value.Buff or key
        local text=norm(label)
        local finish=tonumber(value.ExpiresAt or value.EndTime or value.ExpireTime or value.Expiration)
        local start=tonumber(value.StartTime or value.T0)
        local duration=tonumber(value.Duration or value.Dur)
        if not finish and start and duration then finish=start+duration end
        local active=(finish and finish>now) or (not finish and (trustedActive or value.Active==true))
        if active then
            for _,field in ipairs(fields) do
                local full=norm(field)
                local short=full:gsub("field$",""):gsub("patch$","")
                if text==full or text:find(full,1,true) or (#short>=4 and text:find(short,1,true)) then
                    local factor=tonumber(value.Multiplier or value.Factor or value.Combo or value.Stacks or value.Value) or 1
                    local entry={field=field,multiplier=math.max(1,factor),expiresAt=finish or now+2}
                    local old=found[field]
                    if not old or entry.multiplier>old.multiplier or entry.expiresAt>old.expiresAt then found[field]=entry end
                end
            end
        end
        for k,v in pairs(value) do if type(v)=="table" then visit(v,k,depth+1) end end
    end
    visit(raw,"",0)
    return found
end
function B.Choose(boosts,now,allowed,current,preferred)
    local best,score
    for name,boost in pairs(boosts or {}) do
        if boost.expiresAt>now and allowed(name) then
            local value=boost.multiplier+(name==current and .05 or 0)+(name==preferred and .02 or 0)
            if not best or value>score or value==score and (boost.expiresAt<best.expiresAt or boost.expiresAt==best.expiresAt and name<best.field) then best,score=boost,value end
        end
    end
    return best
end
return B
]=], 'Field-Boost-Policy'))()
do
    local cachedAt,cached=-math.huge,{}
    function API.BoostFieldAllowed(name,snapshot)
        if (runtime.FieldBackoff[name] or 0)>os.clock() then return false end
        if (snapshot.bees or 0)<(FIELD_BEES[name] or math.huge) then return false end
        if name=="Coconut Field" then
            if liveMonster("Coconut Crab") or readySpawner("Coconut Crab",Cache:Get()) then return false end
        end
        for _,field in ipairs(snapshot.fields or {}) do if field.name==name then return true end end
        return false
    end
    function API.ActiveFieldBoosts()
        if os.clock()-cachedAt<1 then return cached end
        cachedAt=os.clock()
        cached={}
        local stats=Cache:Get() or {}
        local now=math.floor(require(RS.OsTime)())
        local fields={}
        for name in pairs(FIELD_BEES) do fields[#fields+1]=name end
        local function merge(raw,trusted)
            local entries=API.FieldBoostPolicy.Extract(raw,fields,now,trusted)
            for name,entry in pairs(entries) do
                local old=cached[name]
                if not old or entry.multiplier>old.multiplier or entry.expiresAt>old.expiresAt then cached[name]=entry end
            end
        end
        merge(stats.Buffs,false) merge(stats.ActiveBuffs,false) merge(stats.Modifiers,false)
        local modifiers=RS:FindFirstChild("StatModifiers")
        if modifiers then
            local ok,entries=pcall(function() return require(modifiers).GetBuffs(stats) end)
            if ok then merge(entries,true) end
        end
        local buffs=RS:FindFirstChild("Buffs")
        if buffs and buffs:IsA("ModuleScript") then
            local ok,client=pcall(require,buffs)
            if ok and type(client)=="table" and type(client.GetBuffCombo)=="function" then
                for _,field in ipairs(fields) do
                    local short=field:gsub(" Field$",""):gsub(" Patch$","")
                    for _,name in ipairs({field.." Boost",short.." Boost",field.." Winds",short.." Winds"}) do
                        local success,combo=pcall(client.GetBuffCombo,name)
                        if success and type(combo)=="number" and combo>0 then
                            merge({{Zone=field,Combo=combo,Active=true}},true)
                        end
                    end
                end
            end
        end
        return cached
    end
    function API.BoostFarmAction(snapshot)
        if not Config.AutoBoostFarm or not Config.AutoFarm then return end
        local now=math.floor(require(RS.OsTime)())
        local boosts=API.ActiveFieldBoosts()
        local current=runtime.LastAction and runtime.LastAction.boost and runtime.LastAction.field
        local best=API.FieldBoostPolicy.Choose(boosts,now,function(name) return API.BoostFieldAllowed(name,snapshot) end,current,Config.PreferredBoostField)
        if best then
            API.FieldBoostState={field=best.field,expiresAt=best.expiresAt,message="Boost farming: "..best.field}
            return {kind="Farm",field=best.field,boost=true,boostExpiresAt=best.expiresAt,reason="Use active field boost: "..best.field}
        end
        local preferred=boosts[Config.PreferredBoostField]
        API.FieldBoostState={message=preferred and ("Boost blocked: "..Config.PreferredBoostField.."; access, boss or recovery restriction") or "No usable field boost detected"}
    end
end

-- FIELD_BOOSTS_END

local function monsterReady(monsterType, stats)
    if not monsterType then return false end
    if API.BossPolicy and API.BossPolicy:IsBoss(monsterType) and not API.CheckBossLevel(monsterType, stats) then return false end
    if Config.AutoBosses and API.BossPolicy and API.BossPolicy:IsBoss(monsterType) and not API.BossPolicy:Ready(monsterType) then return false end
    if liveMonster(monsterType) then return true end
    return readySpawner(monsterType, stats) ~= nil
end

-- BOSS_POLICY_BEGIN
API.BossPolicy=assert(loadstring([=[-- Built by Olivia — https://discord.gg/ojailbreaks
-- Boss commitment and fair scheduling, independent of game instances.
return function(clock, config, previous)
    local B = { lock=nil, retry={}, status="Ready", blocked={}, respawnUntil={}, failures={} }
    if previous then B.retry=previous.retry or {} B.fightFailures=previous.fightFailures or {} else B.fightFailures={} end
    B.order = {"Mondo Chick", "King Beetle", "Tunnel Bear", "Commando Chick", "Coconut Crab", "Stump Snail"}
    B.gates = {["Mondo Chick"]=25,["King Beetle"]=7,["Tunnel Bear"]=10,["Commando Chick"]=15,["Coconut Crab"]=35,["Stump Snail"]=20}
    B.baseRespawns = {["King Beetle"]=86400,["Tunnel Bear"]=172800,["Stump Snail"]=345600,["Coconut Crab"]=129600,["Commando Chick"]=1800}
    function B:RespawnRemaining(name, lastKill, base, reduction, now)
        base = base or self.baseRespawns[name]
        if not base then return nil end
        local serverDue = (lastKill or 0)>0 and (lastKill + base * (1-math.clamp(reduction or 0,0,0.95))) or 0
        return math.max(0, math.max(serverDue,self.respawnUntil[name] or 0)-now)
    end
    function B:CanFight(name, cells, level)
        local eligible, total = 0, #cells
        for _, bee in ipairs(cells) do
            if type(level)=="number" and level<math.huge and (bee.level or 0)>=level then eligible+=1 end
        end
        local required = math.max(1, math.ceil(total * 0.6))
        local allowed = type(level)=="number" and level>0 and level<math.huge and total>0 and eligible>=required
        local reason = allowed and nil or ((not level or level==math.huge) and "Boss level unknown"
            or (tostring(eligible).."/"..tostring(required).." bees at level "..tostring(level).." or higher"))
        if allowed then reason=nil end
        self.blocked[name] = reason
        return allowed, reason, {level=level,eligible=eligible,required=required,total=total}
    end
    function B:IsBoss(name) return self.gates[name] ~= nil end
    function B:Ready(name) return clock() >= (self.retry[name] or 0) end
    function B:Begin(name)
        self.lock = name
        self.failures[name] = 0
        self.status = "Fighting " .. name
        return name == "Stump Snail" and config.SnailFightSeconds or math.huge
    end
    function B:StageFailed(name, reason)
        local failures=math.min(5,(self.failures[name] or 0)+1)
        self.failures[name]=failures
        local delay=math.min(900,60*2^(failures-1))
        self.retry[name]=clock()+delay
        if self.lock==name then self.lock=nil end
        self.status=name..": "..reason.."; retry in "..delay.."s"
        return delay
    end
    function B:FightFailed(name,outcome)
        local failures=math.min(5,(self.fightFailures[name] or 0)+1)
        self.fightFailures[name]=failures
        local delay=outcome=="recover" and failures==1 and 15 or math.min(1800,120*2^(failures-1))
        self.retry[name]=clock()+delay
        if outcome~="recover" or failures>=2 then self.lock=nil end
        self.status=name..": "..outcome.."; retry in "..delay.."s"
        return delay
    end
    function B:Finish(name, outcome)
        if outcome=="recover" or outcome=="death" or outcome=="unreachable" then
            self:FightFailed(name,outcome)
            return
        end
        if self.lock == name then self.lock = nil end
        local delay = outcome == "slice" and config.SnailBreakSeconds or (outcome == "stalled" and 180 or 30)
        self.retry[name] = clock() + delay
        self.status = name .. ": " .. outcome
    end
    function B:Select(bees, available, committedOnly)
        if not config.AutoBosses or not config.AutoCombat then self.lock=nil return end
        if self.lock then
            if available(self.lock) then
                if self:Ready(self.lock) then return self.lock end
                return
            end
            self:Finish(self.lock, "unavailable")
        end
        if committedOnly then
            if bees>=self.gates["Mondo Chick"] and self:Ready("Mondo Chick") and available("Mondo Chick") then return "Mondo Chick" end
            return
        end
        for _, name in ipairs(self.order) do
            if bees >= self.gates[name] and self:Ready(name) and available(name) then return name end
        end
    end
    return B
end
]=], 'Boss-Policy'))()(os.clock,Config,runtime.PreviousBossPolicy)
do
    local path="EXA_BSS_BossTimers_"..tostring(player.UserId)..".json"
    if type(readfile)=="function" then
        local ok,data=pcall(function() return HttpService:JSONDecode(readfile(path)) end)
        if ok and type(data)=="table" then
            for name,value in pairs(data) do
                if API.BossPolicy:IsBoss(name) and type(value)=="number" and value>os.time() then API.BossPolicy.respawnUntil[name]=value end
            end
        end
    end
    function API.RecordBossKill(name)
        API.BossPolicy.fightFailures[name]=0
        API.BossPolicy.retry[name]=0
        local base=API.BossPolicy.baseRespawns[name]
        if not base then return end
        local _,reduction=pcall(function() return require(RS.ClientStatTools).ResolveStatMod("MonsterCooldownReduction") end)
        reduction=type(reduction)=="number" and math.clamp(reduction,0,0.95) or 0
        API.BossPolicy.respawnUntil[name]=os.time()+base*(1-reduction)
        if type(writefile)=="function" then pcall(writefile,path,HttpService:JSONEncode(API.BossPolicy.respawnUntil)) end
    end
end
function API.BossRespawnRemaining(name, stats)
    if name=="Mondo Chick" then return liveMonster(name) and 0 or (3600-os.time()%3600) end
    stats=stats or Cache:Update()
    local times=stats.MonsterTimes or {}
    local last=times[name] or 0
    local folder=workspace:FindFirstChild("MonsterSpawners")
    for _,spawner in ipairs(folder and folder:GetChildren() or {}) do
        local tag=spawner:FindFirstChild("MonsterType")
        if tag and tag.Value==name and type(times[spawner.Name])=="number" then last=math.max(last,times[spawner.Name]) end
    end
    local _,reduction=pcall(function() return require(RS.ClientStatTools).ResolveStatMod("MonsterCooldownReduction") end)
    reduction=type(reduction)=="number" and reduction or 0
    return API.BossPolicy:RespawnRemaining(name,last,API.BossPolicy.baseRespawns[name],reduction,os.time())
end
function API.GetBossTimers()
    local stats=Cache:Update()
    local timers={}
    for _,name in ipairs(API.BossPolicy.order) do timers[name]=math.ceil(API.BossRespawnRemaining(name,stats) or 0) end
    return timers
end
function API.CheckBossLevel(name, stats, target)
    stats=stats or Cache:Update()
    target=target or liveMonster(name)
    if not target then
        local folder=workspace:FindFirstChild("MonsterSpawners")
        for _,spawner in ipairs(folder and folder:GetChildren() or {}) do
            local tag=spawner:FindFirstChild("MonsterType")
            if tag and tag.Value==name then target=spawner break end
        end
    end
    local level=monsterLevel(target)
    if level==math.huge then
        if name=="Commando Chick" then
            -- The spawner's level module is server-only; it scales with captures.
            local kills=stats and killCount(stats,name) or 0
            if kills<2 then level=3
            else level=math.clamp(3+math.floor((-1.375+math.sqrt(0.390625+1.5*kills))/0.75+1),1,25) end
        else
            local known={["Mondo Chick"]=8,["King Beetle"]=7,["Tunnel Bear"]=9,["Stump Snail"]=6,["Coconut Crab"]=12}
            level=known[name] or math.huge
        end
    end
    return API.BossPolicy:CanFight(name,countBees(stats),level)
end
bossAction = function(snapshot, committedOnly)
    if not Config.AutoBosses or not Config.AutoCombat then API.BossPolicy.lock=nil return end
    if committedOnly and not API.BossPolicy.lock and not liveMonster("Mondo Chick") then return end
    if os.clock()<(runtime.CombatBackoff or 0) and not liveMonster("Mondo Chick") then return end
    -- readSnapshot already refreshed these stats; boss selection must not
    -- request the same server cache a second time for every decision.
    local stats=Cache:Get() or Cache:Update()
    local name=API.BossPolicy:Select(snapshot.bees or 0,function(n)
        local remaining=API.BossRespawnRemaining(n,stats)
        if remaining and remaining>0 then return false end
        local target=liveMonster(n)
        if not API.CheckBossLevel(n,stats,target) then return false end
        local immune=target and target:FindFirstChild("Immune")
        if immune and immune.Value then return false end
        return target~=nil or (n~="Mondo Chick" and readySpawner(n,stats)~=nil)
    end,committedOnly)
    if name then return {kind="Combat",monster=name,monsterTarget=liveMonster(name),reason="Boss: "..name} end
end
-- BOSS_POLICY_END
-- MATERIAL_MODULE_BEGIN
Materials=assert(loadstring([=[-- Built by Olivia — https://discord.gg/ojailbreaks
-- Pure inspection; work budgets advance only after an executed action.
return function(d)
    local M = { catalog=d.catalog, state={goal=false,dry={},retry={},work=0,pause=0,gains={}} }
    local function contains(list, value)
        for _, v in ipairs(list or {}) do if v==value then return true end end
        return false
    end
    function M:Needs(stats, primary)
        if not primary or not primary.category then return {} end
        local inventory=stats.Eggs or {}
        local cost=d.cost({Category=primary.category,Type=primary.type,Amount=1},stats) or {}
        local wanted, expanded, roots, order = {}, {}, {}, {}
        local function add(name, amount, depth, path)
            if depth>10 or path[name] or amount<0 then return end
            if not contains(order,name) then order[#order+1]=name end
            wanted[name]=(wanted[name] or 0)+amount
            local shortage=math.max(0,wanted[name]-(inventory[name] or 0))
            local extra=shortage-(expanded[name] or 0)
            if extra<=0 then return end
            expanded[name]=shortage
            local recipe=d.recipes.Get(name)
            if not recipe or not d.policy(recipe) or not d.requirements(stats,recipe.Requirements) then return end
            path[name]=true
            for _, v in ipairs(recipe.Ingredients or {}) do
                if v.Category=="Eggs" then add(v.Type,(v.Amount or 0)*extra,depth+1,path) end
            end
            path[name]=nil
        end
        -- Add roots before expanding, so an intermediate cannot consume a root's stock.
        for _, v in ipairs(cost) do
            if v.Category=="Eggs" then
                roots[v.Type]=true
                wanted[v.Type]=(wanted[v.Type] or 0)+(v.Amount or 0)
                if not contains(order,v.Type) then order[#order+1]=v.Type end
            end
        end
        -- Reserves apply to intermediate crafts, even when the current gear does not use them.
        for name, count in pairs(d.reserves or {}) do
            if not roots[name] then wanted[name]=count end
        end
        local initial={}
        for _, name in ipairs(order) do initial[#initial+1]=name end
        for _, name in ipairs(initial) do add(name,0,0,{}) end
        local out={}
        for _, name in ipairs(order) do
            local need=math.ceil((wanted[name] or 0)-0.00001)
            local have=inventory[name] or 0
            if have<need then
                local recipe=d.recipes.Get(name)
                local allowed,why=d.policy(recipe)
                local requirements=recipe and d.requirements(stats,recipe.Requirements)
                out[#out+1]={item=name,have=have,need=need,missing=need-have,root=roots[name] or false,
                    craftAllowed=allowed and requirements or false,
                    craftReason=not allowed and why or (not requirements and "Recipe requirements not met" or nil),
                    knownSources=self.catalog[name] and self.catalog[name].other or {"No verified source in catalog"}}
            end
        end
        table.sort(out,function(a,b)
            if a.root~=b.root then return a.root end
            return a.item<b.item
        end)
        return out
    end
    function M:EventMatches(item, event)
        local s=self.catalog[item]
        if not s then return false end
        for _, entry in ipairs(s.events or {}) do
            if entry.kind==event.eventKind and (not entry.fields or contains(entry.fields,event.field)) then
                local name=event.eventTarget and event.eventTarget.Name or ""
                if entry.minRarity then
                    local ranks={Common=1,Rare=2,Epic=3,Legendary=4,Mythic=5}
                    local rarity=name:match("PuffballMushroomModel(%a+)")
                    if (ranks[rarity] or 0)<entry.minRarity then continue end
                end
                if entry.variant and not name:lower():find(entry.variant:lower(),1,true) then continue end
                return true
            end
        end
        return false
    end
    function M:Inspect(stats,snapshot)
        local goal=snapshot.gear and snapshot.gear.name or ""
        if self.state.goal~=goal then
            self.state={goal=goal,dry={},retry={},work=0,pause=0,gains={}}
        end
        local now=d.clock()
        local report={goal=goal,entries=self:Needs(stats,snapshot.gear),candidates={},
            gained=self.state.gains,royalJellyProtected=not d.config.CraftUseRoyalJelly,paused=now<self.state.pause,
            message="No missing crafting materials for the next guide purchase"}
        local fields={}
        for _,f in ipairs(snapshot.fields or {}) do fields[f.name]=true end
        for _, need in ipairs(report.entries) do
            local s=self.catalog[need.item] or {}
            need.retryIn=math.max(0,math.ceil((self.state.retry[need.item] or 0)-now))
            local function add(action,score,source)
                action.material=need.item
                action.materialSource=source
                action.reason="Materials: "..need.item.." ("..need.have.."/"..need.need..") via "..source
                report.candidates[#report.candidates+1]={action=action,score=score+(need.root and 20 or 0)}
            end
            if need.retryIn==0 then
                if d.config.AutoQuest then
                    for _,q in ipairs(snapshot.quests or {}) do
                        if d.config.FocusNPC~="" and d.config.FocusNPC~=q.npc then continue end
                        local rewards=type(q.rewards)=="table" and q.rewards or {}
                        for _,reward in ipairs(rewards) do
                            if reward.Category~="Eggs" or reward.Type~=need.item or (reward.Amount or 0)<=0 then continue end
                            local score=(reward.Chance==nil or reward.Chance>=1) and 800 or 350
                            if q.done then
                                if (snapshot.npcBackoff or {})[q.npc] then continue end
                                add({kind="Dialogue",npc=q.npc,quest=q.name,phase="Finish"},score,"quest reward")
                            else
                                for _,obj in ipairs(q.tasks or {}) do
                                    if obj.done then continue end
                                    local action={quest=q.name,npc=q.npc,objective=obj.description}
                                    if d.config.AutoFarm and (obj.kind=="Collect Pollen" or obj.kind=="Collect Tokens"
                                        or obj.kind=="Make Honey" or obj.kind=="Convert Pollen")
                                        and (not obj.tag or obj.tag==snapshot.collector) then
                                        if d.config.AutoConvert and (snapshot.capacity or 0)>0 and snapshot.pollen/snapshot.capacity>=math.min(d.config.ConvertAt or 0.9,0.25) and (obj.kind=="Make Honey" or obj.kind=="Convert Pollen") then action.kind="Convert"
                                        elseif obj.kind~="Collect Tokens" or d.config.AutoTokens then
                                            action.kind="Farm" action.field=d.selectField(snapshot,obj)
                                            if not action.field then action.kind=nil end
                                        end
                                    elseif obj.kind=="Defeat Monsters" and d.config.AutoCombat and d.mob(obj.monsterType,stats,snapshot) then
                                        action.kind="Combat" action.monster=obj.monsterType action.remaining=1
                                    end
                                    if action.kind then add(action,score,"quest reward") break end
                                end
                            end
                            break
                        end
                    end
                end
                if d.config.AutoCombat and d.config.AutoMaterialMobs~=false then
                    for _,name in ipairs(s.mobs or {}) do
                        if d.mob(name,stats,snapshot) then add({kind="Combat",monster=name,remaining=1},500,"mob: "..name) end
                    end
                end
                if d.config.AutoFarm and d.config.AutoTokens then
                    for i,name in ipairs(s.fields or {}) do
                        if fields[name] then add({kind="Farm",field=name},200-i,"field drops: "..name) end
                    end
                end
            end
        end
        table.sort(report.candidates,function(a,b)
            if a.score~=b.score then return a.score>b.score end
            return a.action.material..a.action.materialSource<b.action.material..b.action.materialSource
        end)
        if #report.entries>0 then
            local top=report.candidates[1]
            if not d.config.AutoMaterials then report.message="Auto Materials disabled"
            elseif report.paused then report.message="Material work paused; progressing guide quests"
            elseif top then report.message=top.action.reason
            else
                local n=report.entries[1]
                report.message=n.item..": no currently executable farm source; "..tostring(n.craftReason or "checking Blender")
            end
        end
        self.report=report
        return report
    end
    function M:Select(snapshot)
        if not d.config.AutoMaterials then return nil,false end
        local report=snapshot.materials
        if not report then return nil,false end
        local top=report.candidates[1]
        -- Craft fallback is per material: unrelated farmable deficits must not starve a ready order.
        if d.config.AutoCraft and snapshot.craft and snapshot.craft.kind=="CraftStart" then
            local sameMaterial
            for _,candidate in ipairs(report.candidates) do
                if candidate.action.material==snapshot.craft.recipe then sameMaterial=candidate break end
            end
            if not sameMaterial then return nil,false end
            top=sameMaterial
        end
        if d.clock()<self.state.pause then return nil,top~=nil end
        if top then return top.action,true end
        return nil,false
    end
    function M:AnnotateEvent(action,snapshot)
        if not d.config.AutoMaterials then return action end
        for _,need in ipairs((snapshot.materials or {}).entries or {}) do
            if self:EventMatches(need.item,action) then
                action.material,action.materialSource=need.item,"event: "..action.eventKind
                self.report.message=action.reason.."; possible "..need.item.." drops"
                break
            end
        end
        return action
    end
    function M:Record(action,before,after,elapsed)
        if not action.material then return end
        local item=action.material
        local gained=math.max(0,((after.Eggs or {})[item] or 0)-((before.Eggs or {})[item] or 0))
        self.state.gains[item]=(self.state.gains[item] or 0)+gained
        self.state.dry[item]=gained>0 and 0 or (self.state.dry[item] or 0)+elapsed
        if not action.eventKind then
            self.state.work+=elapsed
            if self.state.work>=60 then self.state.work=0 self.state.pause=d.clock()+30 end
            if self.state.dry[item]>=90 then
                self.state.retry[item]=d.clock()+300 self.state.dry[item]=0
            end
        end
    end
    function M:LeafTarget(field,position)
        local now=d.clock()
        self.leaves=self.leaves or {scanAt=0,items={},ignored=setmetatable({},{__mode="k"})}
        local state=self.leaves
        if now>=state.scanAt then
            state.scanAt=now+2
            state.items={}
            local folder=workspace:FindFirstChild("Flowers")
            for _,v in ipairs(folder and folder:GetDescendants() or {}) do
                if v.Name=="LeafBurst" and v:IsA("ParticleEmitter") and v.Enabled then
                    local part=v.Parent
                    if part and part:IsA("BasePart") then state.items[#state.items+1]=v end
                end
            end
        end
        if state.target and now>=(state.deadline or 0) then
            state.ignored[state.target]=now+20 state.target=nil
        end
        local best,dist
        for _,v in ipairs(state.items) do
            local part=v.Parent
            if part and part:IsA("BasePart") and v.Enabled and (state.ignored[v] or 0)<=now then
                local p=field.CFrame:PointToObjectSpace(part.Position)
                if math.abs(p.X)<field.Size.X/2 and math.abs(p.Z)<field.Size.Z/2 and math.abs(p.Y)<20 then
                    local distance=(Vector3.new(part.Position.X,0,part.Position.Z)-Vector3.new(position.X,0,position.Z)).Magnitude
                    if not dist or distance<dist then best,dist=v,distance end
                end
            end
        end
        if best~=state.target then state.target=best state.deadline=now+10 end
        return best and best.Parent or nil
    end
    return M
end
]=], 'Material-Planner'))()({
    catalog=HttpService:JSONDecode([=[{
  "Enzymes": {
    "url": "https://bssmeta.org/database/items/enzymes",
    "fields": [
      "Pineapple Patch",
      "Spider Field"
    ],
    "mobs": [
      "Spider",
      "Scorpion",
      "Armored Aphid"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Rare field/leaf and sprout drops; Pineapple Patch favors sprout yields.",
      "King Beetle, Tunnel Bear, Coconut Crab, Armored Aphids; Memory Match, quests, planters."
    ],
    "pendingBosses": [
      "King Beetle",
      "Tunnel Bear",
      "Coconut Crab",
      "Stick Bug"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Oil": {
    "url": "https://bssmeta.org/database/items/oil",
    "fields": [
      "Sunflower Field"
    ],
    "mobs": [
      "Mantis",
      "Werewolf",
      "Armored Aphid"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Rare Sunflower field/leaf and sprout drops.",
      "Planters in Sunflower, challenges, Memory Match and quest rewards."
    ],
    "pendingBosses": [
      "King Beetle",
      "Tunnel Bear",
      "Coconut Crab",
      "Stump Snail",
      "Wild Windy Bee",
      "Stick Bug"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf",
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Glue": {
    "url": "https://bssmeta.org/database/items/glue",
    "fields": [
      "Pineapple Patch",
      "Dandelion Field",
      "Pumpkin Patch",
      "Spider Field"
    ],
    "mobs": [
      "Spider",
      "Werewolf",
      "Armored Aphid"
    ],
    "events": [
      {
        "kind": "Puffshroom"
      },
      {
        "kind": "Sprout",
        "variant": "Gummy"
      }
    ],
    "other": [
      "Rare fields/leaves and Spider/Werewolf drops; Puffshrooms and Gummy Sprouts.",
      "Glue Dispenser requires Gummy Bear's Lair access; planters, bosses, Memory Match and quests."
    ],
    "pendingBosses": [
      "King Beetle",
      "Coconut Crab",
      "Stump Snail"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf",
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Glitter": {
    "url": "https://bssmeta.org/database/items/glitter",
    "fields": [
      "Pineapple Patch",
      "Dandelion Field",
      "Spider Field"
    ],
    "mobs": [
      "Mantis",
      "Scorpion",
      "Diamond Aphid"
    ],
    "events": [
      {
        "kind": "Firefly"
      },
      {
        "kind": "Meteor"
      }
    ],
    "other": [
      "Rare fields/leaves, Mantis and Scorpion drops; night Fireflies and meteors.",
      "Bosses, Memory Match, planters and quest rewards. Blender needs Pineapple badge tier 3."
    ],
    "pendingBosses": [
      "King Beetle",
      "Tunnel Bear",
      "Coconut Crab",
      "Stump Snail",
      "Wild Windy Bee"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "RedExtract": {
    "url": "https://bssmeta.org/database/items/red-extract",
    "fields": [
      "Strawberry Field",
      "Mushroom Field",
      "Rose Field",
      "Pepper Patch"
    ],
    "mobs": [
      "Ladybug",
      "Scorpion",
      "Rage Aphid"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Rare red-field/leaf, Ladybug and sprout drops.",
      "Riley Bee quests, Memory Match and red planters."
    ],
    "pendingBosses": [
      "King Beetle"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Rage_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "BlueExtract": {
    "url": "https://bssmeta.org/database/items/blue-extract",
    "fields": [
      "Blue Flower Field",
      "Bamboo Field",
      "Pine Tree Forest"
    ],
    "mobs": [
      "Rhino Beetle",
      "Mantis",
      "Diamond Aphid"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Rare blue-field/leaf, beetle/Mantis and sprout drops.",
      "Bucko Bee quests, Memory Match and blue planters."
    ],
    "pendingBosses": [
      "King Beetle"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis",
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "TropicalDrink": {
    "url": "https://bssmeta.org/database/items/tropical-drink",
    "fields": [],
    "mobs": [
      "Armored Aphid"
    ],
    "events": [
      {
        "kind": "Sprout",
        "fields": [
          "Coconut Field"
        ]
      }
    ],
    "other": [
      "Coconut Crab, Coconut-field sprouts/leaves/planters; Wild Windy Bee and Armored Aphids.",
      "Some quests and Memory Match. Coconut boss field requires its own controller."
    ],
    "pendingBosses": [
      "Coconut Crab",
      "Wild Windy Bee"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "MoonCharm": {
    "url": "https://bssmeta.org/database/items/moon-charm",
    "fields": [],
    "mobs": [
      "Mantis"
    ],
    "events": [
      {
        "kind": "Firefly"
      },
      {
        "kind": "Meteor"
      },
      {
        "kind": "Sprout",
        "variant": "Moon"
      }
    ],
    "other": [
      "Fireflies, Moon Sprouts, meteors, Mantis and bosses.",
      "Pineapple Patch planters, Memory Match and sparkles; ordinary Pineapple farming is not a direct source."
    ],
    "pendingBosses": [
      "King Beetle",
      "Tunnel Bear",
      "Stump Snail"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis"
    ],
    "mobReview": "verified common-mob routes"
  },
  "SoftWax": {
    "url": "https://bssmeta.org/database/items/soft-wax",
    "fields": [],
    "mobs": [
      "Aphid"
    ],
    "events": [
      {
        "kind": "Puffshroom"
      }
    ],
    "other": [
      "Puffshrooms, planters and challenge rewards."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "HardWax": {
    "url": "https://bssmeta.org/database/items/hard-wax",
    "fields": [],
    "mobs": [],
    "events": [
      {
        "kind": "Puffshroom",
        "minRarity": 2
      }
    ],
    "other": [
      "Rare or better Puffshrooms; planters and challenge rewards."
    ],
    "mobSourceUrls": [],
    "mobReview": "No verified supported common-mob route; use other sources"
  },
  "SwirledWax": {
    "url": "https://bssmeta.org/database/items/swirled-wax",
    "fields": [],
    "mobs": [
      "Diamond Aphid"
    ],
    "events": [
      {
        "kind": "Puffshroom",
        "minRarity": 3
      }
    ],
    "other": [
      "Epic or better Puffshrooms and specific planter/field pairs with long cooldowns."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "CausticWax": {
    "url": "https://bssmeta.org/database/items/caustic-wax",
    "fields": [],
    "mobs": [],
    "events": [
      {
        "kind": "Puffshroom",
        "minRarity": 4
      }
    ],
    "other": [
      "Legendary/Mythic Puffshrooms, specific planter/field pairs; limited seasonal rewards."
    ],
    "mobSourceUrls": [],
    "mobReview": "No verified supported common-mob route; use other sources"
  },
  "Turpentine": {
    "url": "https://bssmeta.org/database/items/turpentine",
    "fields": [],
    "mobs": [],
    "events": [
      {
        "kind": "Puffshroom",
        "minRarity": 3
      }
    ],
    "other": [
      "Very rare Epic+ Puffshrooms or planters; advanced challenge rewards."
    ],
    "mobSourceUrls": [],
    "mobReview": "No verified supported common-mob route; use other sources"
  },
  "PurplePotion": {
    "url": "https://bssmeta.org/database/items/purple-potion",
    "fields": [],
    "mobs": [
      "Rage Aphid"
    ],
    "events": [
      {
        "kind": "Meteor"
      }
    ],
    "other": [
      "Meteors, bosses, some quests and planters. Blender can use owned extracts/glue without Royal Jelly."
    ],
    "pendingBosses": [
      "King Beetle",
      "Tunnel Bear"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Rage_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "SuperSmoothie": {
    "url": "https://bssmeta.org/database/items/super-smoothie",
    "fields": [],
    "mobs": [
      "Diamond Aphid"
    ],
    "events": [
      {
        "kind": "Meteor"
      }
    ],
    "other": [
      "Very rare meteor/boss drops, specific planter rewards and advanced quests/challenges."
    ],
    "pendingBosses": [
      "Tunnel Bear",
      "Coconut Crab"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "StarJelly": {
    "url": "https://bssmeta.org/database/items/star-jelly",
    "fields": [],
    "mobs": [
      "Spider",
      "Werewolf"
    ],
    "events": [
      {
        "kind": "Meteor"
      },
      {
        "kind": "Sprout",
        "variant": "Moon"
      },
      {
        "kind": "Sprout",
        "variant": "Rare"
      },
      {
        "kind": "Sprout",
        "variant": "Epic"
      },
      {
        "kind": "Sprout",
        "variant": "Legendary"
      },
      {
        "kind": "Sprout",
        "variant": "Supreme"
      }
    ],
    "other": [
      "Rarer sprouts, meteors, bosses, planters, Honey Bee milestones, Memory Match and one-time map tokens.",
      "At least 25 reserved for Petal Belt. Blender may spend Royal Jelly when the account toggle permits it."
    ],
    "pendingBosses": [
      "Coconut Crab",
      "Stump Snail"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf"
    ],
    "mobReview": "verified common-mob routes"
  },
  "FieldDice": {
    "url": "https://bssmeta.org/database/items/field-dice",
    "fields": [],
    "mobs": [
      "Ladybug",
      "Scorpion",
      "Spider",
      "Werewolf",
      "Aphid",
      "Diamond Aphid"
    ],
    "events": [
      {
        "kind": "Meteor"
      }
    ],
    "other": [
      "Mobs, meteors, quests, planters and Memory Match."
    ],
    "pendingBosses": [
      "Wild Windy Bee"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf",
      "https://bee-swarm-simulator.fandom.com/wiki/Aphid",
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "SmoothDice": {
    "url": "https://bssmeta.org/database/items/smooth-dice",
    "fields": [],
    "mobs": [
      "Mantis"
    ],
    "events": [],
    "other": [
      "Mantis, King Beetle or Blender."
    ],
    "pendingBosses": [
      "King Beetle"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis"
    ],
    "mobReview": "verified common-mob routes"
  },
  "LoadedDice": {
    "url": "https://bssmeta.org/database/items/loaded-dice",
    "fields": [],
    "mobs": [
      "Werewolf"
    ],
    "events": [
      {
        "kind": "Puffshroom"
      }
    ],
    "other": [
      "Werewolf, Tunnel Bear, Puffshrooms or Blender."
    ],
    "pendingBosses": [
      "Tunnel Bear"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Gumdrops": {
    "url": "https://bssmeta.org/database/items/gumdrops",
    "fields": [],
    "mobs": [
      "Ladybug",
      "Rhino Beetle",
      "Spider",
      "Mantis",
      "Werewolf",
      "Aphid",
      "Diamond Aphid"
    ],
    "events": [
      {
        "kind": "Puffshroom"
      },
      {
        "kind": "Meteor"
      },
      {
        "kind": "Sprout",
        "variant": "Gummy"
      },
      {
        "kind": "Sprout",
        "variant": "Festive"
      }
    ],
    "other": [
      "Puffshrooms, meteors, mobs, planters, quests; Gummy/Festive Sprouts.",
      "Can be blended from three fruits without Royal Jelly. Ticket shop purchases are not automatic."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug",
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf",
      "https://bee-swarm-simulator.fandom.com/wiki/Aphid",
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "SunflowerSeed": {
    "url": "https://bssmeta.org/database/items/sunflower-seed",
    "fields": [
      "Sunflower Field",
      "Pumpkin Patch"
    ],
    "mobs": [
      "Werewolf"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Field drops/leaves, sprouts, mobs, Memory Match and planters; sprouts in Sunflower favor seeds."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Pineapple": {
    "url": "https://bssmeta.org/database/items/pineapple",
    "fields": [
      "Pineapple Patch"
    ],
    "mobs": [
      "Mantis",
      "Scorpion",
      "Spider",
      "Werewolf"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Pineapple field/leaves and sprouts, mobs, Treat Dispenser, planters and Memory Match."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Strawberry": {
    "url": "https://bssmeta.org/database/items/strawberry",
    "fields": [
      "Strawberry Field",
      "Mushroom Field",
      "Rose Field",
      "Cactus Field",
      "Pepper Patch"
    ],
    "mobs": [
      "Ladybug",
      "Scorpion"
    ],
    "events": [
      {
        "kind": "Sprout"
      }
    ],
    "other": [
      "Red-field drops/leaves, sprouts, mobs, Strawberry Dispenser and planters."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Blueberry": {
    "url": "https://bssmeta.org/database/items/blueberry",
    "fields": [
      "Blue Flower Field",
      "Bamboo Field",
      "Pine Tree Forest",
      "Cactus Field"
    ],
    "mobs": [
      "Rhino Beetle",
      "Mantis"
    ],
    "events": [
      {
        "kind": "Sprout"
      },
      {
        "kind": "Puffshroom"
      }
    ],
    "other": [
      "Blue-field drops/leaves, sprouts, mobs, Blueberry Dispenser and planters."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Bitterberry": {
    "url": "https://bssmeta.org/database/items/bitterberry",
    "fields": [
      "Pineapple Patch",
      "Mushroom Field",
      "Spider Field",
      "Cactus Field",
      "Rose Field",
      "Mountain Top Field",
      "Pepper Patch"
    ],
    "mobs": [
      "Ladybug",
      "Spider",
      "Scorpion",
      "Rage Aphid"
    ],
    "events": [
      {
        "kind": "Meteor"
      },
      {
        "kind": "Puffshroom"
      }
    ],
    "other": [
      "Fields/leaves, mobs, meteors, Puffshrooms and Pesticide Planters."
    ],
    "pendingBosses": [
      "Coconut Crab"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug",
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Rage_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Neonberry": {
    "url": "https://bssmeta.org/database/items/neonberry",
    "fields": [
      "Blue Flower Field",
      "Pineapple Patch",
      "Mountain Top Field",
      "Pine Tree Forest"
    ],
    "mobs": [
      "Ladybug",
      "Rhino Beetle",
      "Mantis"
    ],
    "events": [],
    "other": [
      "Rare fields/leaves, mobs, quests, challenges, Pesticide Planters and sparkles."
    ],
    "pendingBosses": [
      "Coconut Crab"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug",
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Honeysuckle": {
    "url": "https://bssmeta.org/database/items/honeysuckle",
    "fields": [],
    "mobs": [
      "Ladybug"
    ],
    "events": [],
    "other": [
      "Ladybug drops, planters (Sunflower/Blue Flower/Rose), Memory Match, challenges and seasonal Samovar."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Ladybug"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Whirligig": {
    "url": "https://bssmeta.org/database/items/whirligig",
    "fields": [],
    "mobs": [
      "Rhino Beetle",
      "Mantis"
    ],
    "events": [],
    "other": [
      "Rhino Beetle/Mantis, planters (especially Pine Tree) and challenges."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Mantis"
    ],
    "mobReview": "verified common-mob routes"
  },
  "MagicBean": {
    "url": "https://bssmeta.org/database/items/magic-bean",
    "fields": [
      "Sunflower Field",
      "Pineapple Patch",
      "Blue Flower Field"
    ],
    "mobs": [
      "Spider",
      "Rhino Beetle",
      "Aphid",
      "Armored Aphid",
      "Diamond Aphid"
    ],
    "events": [],
    "other": [
      "Very rare field/leaf drops, Memory Match, challenges and shrine donations.",
      "Bean Shop costs 20 tickets. No automatic bean purchases or event summoning."
    ],
    "pendingBosses": [
      "Coconut Crab"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Aphid",
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid",
      "https://bee-swarm-simulator.fandom.com/wiki/Diamond_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Coconut": {
    "url": "https://bssmeta.org/database/items/coconut",
    "fields": [],
    "mobs": [
      "Armored Aphid"
    ],
    "events": [
      {
        "kind": "Sprout",
        "fields": [
          "Coconut Field"
        ]
      }
    ],
    "other": [
      "Coconut Crab, Coconut-field drops/leaves/sprouts, Coconut Dispenser, planters and Memory Match.",
      "Coconut field is excluded until its boss controller is available."
    ],
    "pendingBosses": [
      "Coconut Crab"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Stinger": {
    "url": "https://bssmeta.org/database/items/stinger",
    "fields": [],
    "mobs": [
      "Spider",
      "Scorpion",
      "Armored Aphid",
      "Rage Aphid"
    ],
    "events": [],
    "other": [
      "Rogue Vicious Bee, rare Spider/Scorpion/Aphid drops, Memory Match and certain planters.",
      "Stinger Shop costs tickets. Vicious Bee controller and shop purchases are not added here."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Armored_Aphid",
      "https://bee-swarm-simulator.fandom.com/wiki/Rage_Aphid"
    ],
    "mobReview": "verified common-mob routes"
  },
  "RoyalJelly": {
    "url": "https://bssmeta.org/database/items/royal-jelly",
    "fields": [],
    "mobs": [
      "Spider",
      "Rhino Beetle",
      "Scorpion",
      "Werewolf"
    ],
    "events": [],
    "other": [
      "Quests, map tokens, mobs, sprouts, dispensers and shops. Crafting may spend owned Royal Jelly when CraftUseRoyalJelly is enabled (default on)."
    ],
    "pendingBosses": [
      "King Beetle",
      "Tunnel Bear"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Rhino_Beetle",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Diamond": {
    "url": "https://bssmeta.org/database/items/diamond-egg",
    "fields": [],
    "mobs": [
      "Spider",
      "Werewolf"
    ],
    "events": [],
    "other": [
      "Specific quests, rare bosses/sprouts, Memory Match and one-time map rewards. Keep five for Diamond Mask."
    ],
    "pendingBosses": [
      "Coconut Crab"
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Werewolf"
    ],
    "mobReview": "verified common-mob routes"
  },
  "Gold": {
    "url": "https://bssmeta.org/database/items/gold-egg",
    "fields": [],
    "mobs": [
      "Spider",
      "Scorpion"
    ],
    "events": [],
    "other": [
      "Specific quests, rare drops, map rewards, Memory Match and ticket shop."
    ],
    "mobSourceUrls": [
      "https://bee-swarm-simulator.fandom.com/wiki/Spider",
      "https://bee-swarm-simulator.fandom.com/wiki/Scorpion"
    ],
    "mobReview": "verified common-mob routes"
  },
  "SpiritPetal": {
    "url": "https://bssmeta.org/database/items/spirit-petal",
    "fields": [],
    "mobs": [],
    "events": [],
    "other": [
      "Spirit Bear's 10th, 20th and 30th quest rewards; not a Blender recipe."
    ],
    "mobSourceUrls": [],
    "mobReview": "No verified supported common-mob route; use other sources"
  }
}
]=]),
    config=Config, recipes=BlenderRecipes, policy=recipePolicy, requirements=reqsPass,
    cost=costEntries, reserves=GUIDE.preserve, clock=os.clock, selectField=selectField,
    mob=function(name,stats,snapshot)
        if not Config.AutoTokens or not name or os.clock()<(runtime.CombatBackoff or 0) then return false end
        local common={Ladybug=true,["Rhino Beetle"]=true,Spider=true,Mantis=true,Scorpion=true,Werewolf=true,
            Aphid=true,["Rage Aphid"]=true,["Armored Aphid"]=true,["Diamond Aphid"]=true}
        if not common[name] then return false end
        if name:find("Aphid") and not liveMonster(name) then return false end
        local target=liveMonster(name) or readySpawner(name,stats)
        local body=target and (target:IsA("BasePart") and target or target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart)
        if not body then return false end
        local maxLevel=1
        for _,cell in ipairs(snapshot.cells or {}) do maxLevel=math.max(maxLevel,cell.level or 1) end
        if monsterLevel(target)>maxLevel+1 then return false end
        for _,field in ipairs(snapshot.fields or {}) do
            local zone=workspace.FlowerZones:FindFirstChild(field.name)
            if zone and zone:IsA("BasePart") then
                local p=zone.CFrame:PointToObjectSpace(body.Position)
                if math.abs(p.X)<=zone.Size.X/2+10 and math.abs(p.Z)<=zone.Size.Z/2+10 and math.abs(p.Y)<25 then return true end
            end
        end
        return false
    end,
})
-- MATERIAL_MODULE_END

function API.Plan(snapshot)
    local blocked = {}
    settleSproutEnd()
    if snapshot.health and snapshot.maxHealth and snapshot.health < snapshot.maxHealth * 0.55 then
        return { kind = "Recover", reason = "Recover health at the hive" }, blocked
    end
    -- A sprout's own reward pile outranks a new sprout, conversion and every
    -- quest action: drops expire quickly once the sprout pops.
    if Config.AutoTokens and API.Loot and API.Loot.jobs then
        for _, job in ipairs(API.Loot.jobs) do
            if job.sproutLoot then
                runtime.PendingLoot = job
                return { kind = "EventLoot", field = job.field, reason = "Collect sprout reward drops" }, blocked
            end
        end
    end
    -- A sprout is a live server event and outranks loot, conversions, bosses,
    -- quests and other events whenever one is accessible. Once the configured
    -- gap elapses with no sprout to work, wait for one instead of farming
    -- something else.
    if sproutEnabled() then
        local sprout = sproutAction(snapshot)
        -- A farm slice stops at the convert threshold, so a full backpack has
        -- to convert first or the plan and the slice would livelock on the
        -- sprout until it disappears.
        local backpackFull = (snapshot.capacity or 0) <= 0
            or (snapshot.pollen or 0) >= snapshot.capacity * Config.ConvertAt
        if sprout and not backpackFull then return sprout, blocked end
        if not sprout and sproutOverdue() then
            local elapsed = math.floor(os.clock() - runtime.LastSproutFarmAt)
            return { kind = "SproutWait", reason = "Waiting for a sprout: " .. elapsed
                .. " s without farming one (limit " .. Config.SproutMaxGapSeconds .. " s)" }, blocked
        end
    end
    if Config.AutoTokens then
        if API.EventFinished() and runtime.EventField then
            runtime.PendingLoot=runtime.PendingLoot or {field=runtime.EventField,started=os.clock()}
        end
        if runtime.PendingLoot and not runtime.PendingLoot.targets then
            local old=runtime.PendingLoot
            API.QueueLoot(old.field,old.anchor,old.radius,old.source or "Event rewards")
            runtime.PendingLoot=nil
        end
        local job=API.Loot:Next()
        if not job and #API.Loot.jobs>0 then job=API.Loot.jobs[1] end
        if job then
            runtime.PendingLoot=job
            return {kind="EventLoot",field=job.field,reason="Finish remaining reward drops"},blocked
        end
        if runtime.PendingLoot and runtime.PendingLoot.targets and API.EventFinished() then
            API.ReleaseEvent("Reward cohort completed; resuming guide")
        end
        runtime.PendingLoot=nil
    end
    local committedBoss = bossAction and bossAction(snapshot, true)
    if committedBoss then return committedBoss, blocked end
    if Config.AutoConvert and snapshot.atOwnHive and snapshot.hivePhase == "ProducingHoney" and snapshot.pollen > 0 then
        return { kind = "Convert", reason = "Finish current conversion" }, blocked
    end
    if Config.AutoConvert and snapshot.capacity > 0 and snapshot.pollen / snapshot.capacity >= Config.ConvertAt then
        return { kind = "Convert", reason = "Backpack threshold" }, blocked
    end
    local claim=API.Progress:ClaimAction(snapshot)
    if claim then return claim,blocked end
    local boosted=API.BoostFarmAction and API.BoostFarmAction(snapshot)
    if boosted then return boosted,blocked end
    local dispenser=API.DispenserPlan and API.DispenserPlan(snapshot)
    if dispenser then return dispenser,blocked end
    if Config.AutoMemoryMatch then
        local activeGame = activeMemoryMatchGame()
        if activeGame then
            return { kind = "MemoryMatch", resume = true,
                name = activeGame.GameType and activeGame.GameType.Name or "MemoryMatch",
                reason = "Finish active Memory Match" }, blocked
        end
        local memory = snapshot.memoryMatch
        if memory and memory.nextTable then
            local t = memory.nextTable
            return { kind = "MemoryMatch", table = t.name, name = t.gameType, cost = t.cost,
                reason = "Memory Match: " .. t.gameType .. " (" .. tostring(t.cost) .. " Honey)" }, blocked
        end
    end
    if Config.AutoCodes and not runtime.CodesDone then
        return { kind = "RedeemCodes", reason = "Guide codes" }, blocked
    end
    -- Free hive cells are wasted income, and tickets do not touch the honey the
    -- gear ladder needs, so eggs go before gear in the queue.
    if Config.AutoEggs and snapshot.egg and os.clock() >= (runtime.EggBackoff or 0) then
        return { kind = "HatchEgg", eggType = snapshot.egg.type, buy = snapshot.egg.action == "buy",
            reason = "New bee (" .. snapshot.egg.type .. ", " .. tostring(snapshot.hiveFreeCells) .. " celdas libres)" }, blocked
    end
    -- Gear from the guide's list is bought the moment it can be afforded: the
    -- upgrade compounds every later farm trip, so it leads the quest queue.
    if Config.AutoGear and snapshot.gear and snapshot.gear.name and snapshot.gear.affordable then
        local g = snapshot.gear
        return { kind = "BuyGear", name = g.name, category = g.category, type = g.type, target = g.target,
            reason = "Guide: " .. g.name }, blocked
    end
    if Config.AutoCraft and snapshot.craft and snapshot.craft.kind=="CraftCollect" then return snapshot.craft, blocked end
    if (Config.AutoQuest or Config.AutoHarvestPlanters) and API.QuestSupport then
        local planter=API.QuestSupport:PlanterAction(snapshot)
        if planter then return planter,blocked end
    end
    local boss = bossAction and bossAction(snapshot, false)
    if boss then return boss, blocked end
    -- Preserve the event controller's sprout ordering and finish the active sprout.
    local event = eventAction and eventAction(snapshot)
    if event then return Materials:AnnotateEvent(event,snapshot), blocked end
    -- Time-limited Bloom events outrank material grinding: check matching
    -- accessible blooms before materials so a target bloom is not missed.
    if Config.AutoQuest and API.BloomPlan then
        for _, quest in ipairs(API.Progress:Order(snapshot.quests)) do
            if Config.FocusNPC == "" or Config.FocusNPC == quest.npc then
                for _, objective in ipairs(quest.tasks or {}) do
                    local tag = type(objective.tag) == "table" and objective.tag or {}
                    if not objective.done and objective.kind == "Have Total"
                        and tag[1] == "Petals" and tag[2] == "Caught" and tag[3] then
                        local bloomAction = API.BloomPlan(snapshot, tag[3])
                        if bloomAction and bloomAction.kind == "Bloom" then
                            bloomAction.quest, bloomAction.npc, bloomAction.objective = quest.name, quest.npc, objective.description
                            return bloomAction, blocked
                        end
                    end
                end
            end
        end
    end
    -- Support quest toys are ready on a cooldown; materials must not starve them
    -- for a whole cycle while they wait for the next step.
    if Config.AutoQuest and API.ToyPlan then
        for _, quest in ipairs(API.Progress:Order(snapshot.quests)) do
            if Config.FocusNPC == "" or Config.FocusNPC == quest.npc then
                for _, objective in ipairs(quest.tasks or {}) do
                    if not objective.done and objective.kind == "Use Toy" then
                        local toyAction = API.ToyPlan(objective.toy)
                        if toyAction then
                            toyAction.quest, toyAction.npc, toyAction.objective = quest.name, quest.npc, objective.description
                            return toyAction, blocked
                        end
                    end
                end
            end
        end
    end
    -- Finished quests must turn in before material grinding claims the step:
    -- Materials can keep selecting the same field indefinitely and starve Dialogue.
    for _, offer in ipairs(snapshot.offers or {}) do
        if offer.phase == "Finish"
            and (Config.FocusNPC == "" or Config.FocusNPC == offer.npc)
            and (not runtime.NPCBackoff[offer.npc] or runtime.NPCBackoff[offer.npc] < os.clock()) then
            return { kind = "Dialogue", npc = offer.npc, phase = offer.phase, quest = offer.quest }, blocked
        end
    end
    local materialAction,deferCraft=Materials:Select(snapshot)
    if materialAction then return materialAction,blocked end
    if Config.AutoCraft and snapshot.craft and not deferCraft then return snapshot.craft, blocked end
    if Config.AutoGear and snapshot.guidePlanter then
        local p = snapshot.guidePlanter
        return {kind="BuyGear",name=p.name,category=p.category,type=p.type,
            reason="Side planter purchase; white-arrow goal reserves covered"}, blocked
    end
    if snapshot.treatBuy then
        return { kind = "BuyTreats", amount = snapshot.treatBuy.amount, reason = "Buy Treats" }, blocked
    end
    local badgeFarm=API.Progress:FarmAction(snapshot)
    if badgeFarm then return badgeFarm,blocked end
    if not Config.AutoQuest then
        if Config.AutoFarm then
            local sprout = sproutAction(snapshot)
            if sprout then return sprout, blocked end
            local field
            for _, f in ipairs(snapshot.fields) do if f.name == snapshot.currentZone then field = f.name break end end
            field = field or selectField(snapshot, { color = "Blue" })
            if field then return { kind = "Farm", field = field, reason = "Recoleccion libre" }, blocked end
        end
        return { kind = "Idle", reason = "AutoQuest disabled" }, blocked
    end
    for _, offer in ipairs(snapshot.offers) do
        if (Config.FocusNPC == "" or Config.FocusNPC == offer.npc)
            and (not runtime.NPCBackoff[offer.npc] or runtime.NPCBackoff[offer.npc] < os.clock()) then
            return { kind = "Dialogue", npc = offer.npc, phase = offer.phase }, blocked
        end
    end
    local orderedQuests = API.Progress:Order(snapshot.quests)
    local preferredNPC = API.Progress.Preferred and API.Progress:Preferred(snapshot.quests)
    local questGroups = {}
    if preferredNPC then
        local first, rest = {}, {}
        for _, quest in ipairs(orderedQuests) do
            if quest.npc == preferredNPC then first[#first + 1] = quest else rest[#rest + 1] = quest end
        end
        if #first > 0 then questGroups[#questGroups + 1] = first end
        if #rest > 0 then questGroups[#questGroups + 1] = rest end
    else
        questGroups[1] = orderedQuests
    end
    -- Cheap one-shot tasks and finished-quest turn-ins across a group go before
    -- long "Have Total" grinds, while a preferred support quest still takes
    -- precedence over every other quest.
    for _, group in ipairs(questGroups) do
        for pass = 1, 2 do
            for _, quest in ipairs(group) do
                if Config.FocusNPC ~= "" and Config.FocusNPC ~= quest.npc then continue end
                if quest.done then
                    if pass == 1 then
                        return { kind = "Dialogue", npc = quest.npc, quest = quest.name, phase = "Finish" }, blocked
                    end
                else
                    for _, objective in ipairs(quest.tasks) do
                        if not objective.done and ((objective.kind == "Have Total") == (pass == 2)) then
                local base = { quest = quest.name, npc = quest.npc, objective = objective.description }
                local reason
                if objective.kind == "Collect Pollen" then
                    if objective.tag and objective.tag ~= snapshot.collector then reason = "Requires collector: " .. tostring(objective.tag)
                    elseif not Config.AutoFarm then reason = "AutoFarm disabled"
                    else
                        local sprout = sproutAction(snapshot)
                        if sprout then return sprout, blocked end
                        local field = selectField(snapshot, objective)
                        if field then base.kind = "Farm" base.field = field return base, blocked end
                        reason = "Required field unavailable or excluded by boss policy"
                    end
                elseif objective.kind == "Have Total" then
                    local tag = type(objective.tag) == "table" and objective.tag or {}
                    local tag1, tag2, tag3 = tag[1], tag[2], tag[3]
                    if tag1 == "Pollen" and tag2 == "Colors" and tag3 then
                        if Config.AutoFarm then
                            local sprout = sproutAction(snapshot)
                            if sprout then return sprout, blocked end
                            base.kind = "Farm"
                            base.field = selectField(snapshot, { color = tag3 })
                            if base.field then return base, blocked end
                            reason = "No accessible field for " .. tag3 .. " pollen"
                        else reason = "AutoFarm disabled" end
                    elseif tag1 == "Pollen" and tag2 == "ByTag" and tag3 then
                        if tag3 ~= "Spark Staff" then
                            reason = "Have Total pollen source not implemented: " .. tostring(tag3)
                        else
                            local stats = Cache:Get()
                            local owned = false
                            for _, name in pairs((stats and stats.Collectors) or {}) do
                                if name == "Spark Staff" then owned = true break end
                            end
                            if not owned then
                                reason = "Spark Staff not owned; purchase gated to preserve honey for Hive Slot 33"
                            elseif snapshot.collector ~= "Spark Staff" then
                                reason = "Spark Staff owned but not equipped (" .. tostring(snapshot.collector) .. " active)"
                            elseif Config.AutoFarm then
                                local sprout = sproutAction(snapshot)
                                if sprout then return sprout, blocked end
                                base.kind = "Farm"
                                base.field = selectField(snapshot, {})
                                if base.field then return base, blocked end
                                reason = "No accessible field for Spark Staff pollen"
                            else reason = "AutoFarm disabled" end
                        end
                    elseif tag1 == "Petals" and tag2 == "Caught" and tag3 then
                        local bloomAction, bloomReason = API.BloomPlan and API.BloomPlan(snapshot, tag3)
                        if bloomAction then
                            bloomAction.quest, bloomAction.npc, bloomAction.objective = quest.name, quest.npc, objective.description
                            return bloomAction, blocked
                        end
                        reason = bloomReason or ("No accessible Bloom for " .. tostring(tag3) .. " petals")
                    else
                        reason = "Have Total objective not implemented: "
                            .. tostring(tag1) .. "/" .. tostring(tag2) .. "/" .. tostring(tag3)
                    end
                elseif objective.kind == "Use Toy" then
                    local toyPlan, toyReason = API.ToyPlan and API.ToyPlan(objective.toy)
                    if toyPlan then
                        toyPlan.quest, toyPlan.npc, toyPlan.objective = quest.name, quest.npc, objective.description
                        return toyPlan, blocked
                    end
                    reason = toyReason or ("Toy unavailable: " .. tostring(objective.toy))
                elseif objective.kind == "Convert Pollen" or objective.kind == "Make Honey" then
                    if Config.AutoConvert and API.Policy.ShouldConvert(snapshot.pollen,snapshot.capacity,Config.ConvertAt,true) then base.kind = "Convert" base.reason="Quest conversion threshold" return base, blocked end
                    if Config.AutoFarm then
                        local sprout = sproutAction(snapshot)
                        if sprout then return sprout, blocked end
                        base.kind = "Farm" base.field = selectField(snapshot, { color = "Blue" })
                        if base.field then return base, blocked end
                    end
                    reason = "No supported collection/conversion action"
                elseif objective.kind == "Collect Goo" then
                    if Config.AutoFarm and API.QuestSupport:GooAvailable(Cache:Get()) then
                        base.field=selectField(snapshot,objective)
                        if base.field then base.kind="Farm" base.goo=true return base,blocked end
                        reason="Goo quest: required field temporarily unavailable"
                    else reason="Goo quest: gumdrops missing, disabled or budget exhausted" end
                elseif objective.kind == "Craft Ingredients" then
                    local action=API.QuestSupport:CraftAction(Cache:Get(),snapshot)
                    if action then action.quest=quest.name action.objective=objective.description return action,blocked end
                    reason=API.QuestSupport.craftMessage or "Crafting quest: waiting for usable ingredients"
                elseif objective.kind == "Collect Nectar" then
                    reason=API.QuestSupport.planterMessage or "Waiting for planter nectar"
                elseif objective.kind == "Collect Tokens" then
                    if objective.tag=="Planter" then
                        reason=API.QuestSupport.planterMessage or "Waiting for mature planter drops"
                    elseif Config.AutoTokens and Config.AutoFarm then
                        local sprout = sproutAction(snapshot)
                        if sprout then return sprout, blocked end
                        base.kind = "Farm" base.field = selectField(snapshot, { zone = objective.zone })
                        if base.field then return base, blocked end
                    end
                    reason = reason or "Token collection disabled or field unavailable"
                elseif objective.kind == "Defeat Monsters" then
                    local monsterType = objective.monsterType
                    local ready = Config.AutoCombat and os.clock() >= (runtime.CombatBackoff or 0)
                        and monsterReady(monsterType, Cache:Get())
                    if ready then
                        base.kind = "Combat"
                        base.monster = monsterType
                        base.remaining = math.max(1, math.ceil(objective.goal - objective.current))
                        return base, blocked
                    end
                    if not Config.AutoCombat then reason = "AutoCombat disabled"
                    elseif monsterType and monsterType:find("Ant") then reason = "Ant Challenge requires its own controller; not a normal respawn"
                    elseif not monsterType then reason = "Objective without a monster type"
                    else reason = tostring(monsterType) .. " respawning" end
                elseif objective.kind == "Use Items" and objective.item == "Treat" then
                    local remaining = math.ceil(objective.goal - objective.current)
                    if snapshot.atOwnHive and Config.AutoFeedBasicTreats and snapshot.treats > 0 and runtime.TreatsSpent < Config.TreatBudget then
                        base.kind = "FeedTreats" base.amount = math.min(remaining, snapshot.treats, 10, Config.TreatBudget - runtime.TreatsSpent)
                        return base, blocked
                    end
                    reason = (not snapshot.atOwnHive and "Treat feeding waits until back at the hive")
                        or "Basic Treat inventory/budget unavailable or feeding disabled"
                elseif objective.kind == "Use Items" and ({SunflowerSeed=true,Blueberry=true,Strawberry=true,Pineapple=true})[objective.item] then
                    local remaining=math.max(0,math.ceil(objective.goal-objective.current))
                    local have=(snapshot.foods or {})[objective.item] or 0
                    if snapshot.atOwnHive and Config.AutoFeedQuestFoods and have>0 and remaining>0 then
                        base.kind="FeedTreats" base.item=objective.item base.amount=math.min(remaining,have,40)
                        return base,blocked
                    end
                    reason=(not snapshot.atOwnHive and "Quest food feeding waits until back at the hive")
                        or "Quest food missing or feeding disabled"
                elseif objective.kind == "Have Bees" and objective.level then
                    local target
                    for _, cell in ipairs(snapshot.cells) do if cell.level < objective.level then target = cell break end end
                    if snapshot.atOwnHive and target and Config.AutoFeedBasicTreats and snapshot.treats > 0 and runtime.TreatsSpent < Config.TreatBudget then
                        base.kind = "FeedTreats" base.cell = target base.amount = math.min(10, snapshot.treats, Config.TreatBudget - runtime.TreatsSpent)
                        return base, blocked
                    end
                    reason = (not snapshot.atOwnHive and "Treat feeding waits until back at the hive")
                        or (not target and "Bee level objective already met")
                        or "Bee level objective requires more treats or economy controller"
                else reason = "Controller not implemented: " .. objective.kind end
                table.insert(blocked, { quest = quest.name, objective = objective.description, reason = reason })
                end
            end
        end
    end
    end
    end
    return { kind = "Blocked", reason = "No executable objective" }, blocked
end

local function alive(generation)
    return runtime.Running and runtime.Generation == generation
        and (not runtime.Deadline or os.clock() < runtime.Deadline)
end

local function waitFor(seconds, generation)
    local deadline = os.clock() + seconds
    repeat
        if not alive(generation) then return false end
        task.wait(math.min(0.1, math.max(0, deadline - os.clock())))
    until os.clock() >= deadline
    return alive(generation)
end

function API.CollectEarnedBadge(action,generation)
    local badges=require(RS.Badges)
    local before=Cache:Update()
    local data=badges.GetSetData(action.badge,before)
    if not data or not data.Collectible then return end
    API.Progress.claimRetry[action.badge]=os.clock()+30
    local tier=(before.Badges or {})[action.badge] or 0
    badges.ClientCollect(action.badge)
    local deadline=os.clock()+4
    while alive(generation) and os.clock()<deadline do
        if ((Cache:Update().Badges or {})[action.badge] or 0)>tier then
            log("Badge","Claimed "..action.badge)
            return
        end
        waitFor(.2,generation)
    end
    log("Badge","Claim not confirmed yet: "..action.badge)
end

local function character()
    local c = player.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local r = c and c:FindFirstChild("HumanoidRootPart")
    assert(h and r and h.Health > 0, "Waiting for living character")
    return c, h, r
end

local function teleport(cf, generation, settleSeconds)
    assert(alive(generation), "Stopped")
    local _, hum, root = character()
    runtime.GroundMotion=nil
    hum:MoveTo(cf.Position)
    root.CFrame = cf
    root.AssemblyLinearVelocity = Vector3.zero
    assert(waitFor(settleSeconds or 0.4, generation), "Stopped")
    assert((root.Position - cf.Position).Magnitude < 12, "Position correction detected")
    return root
end

local function flat(v)
    return Vector3.new(v.X, 0, v.Z)
end

local function flatDistance(a, b)
    return (flat(a) - flat(b)).Magnitude
end

-- The hive reference drops out for a moment while a character respawns. Wait it
-- out instead of throwing: a missing hive is a pause, not a failure.
local function hiveRef(timeout)
    local deadline = os.clock() + (timeout or 0)
    while true do
        local ref = player:FindFirstChild("Honeycomb")
        local hive = ref and ref.Value
        local owner = hive and hive:FindFirstChild("Owner")
        if hive and owner and owner.Value == player then return hive end
        if os.clock() >= deadline then return nil end
        task.wait(0.2)
    end
end

local function ownHive()
    return hiveRef(3) or error("Owned hive unavailable")
end

local function signature(stats, name)
    local n = stats.NPCs and stats.NPCs[name] or {}
    local parts = { tostring(n.Event), tostring(n.Phase) }
    for _, v in ipairs((stats.Quests or {}).Active or {}) do table.insert(parts, "A:" .. v.Name) end
    for _, v in ipairs((stats.Quests or {}).Completed or {}) do table.insert(parts, "C:" .. v) end
    return table.concat(parts, "|")
end

local function dialogue(action, generation)
    local model = npcModel(action.npc)
    local platform = model and model:FindFirstChild("Platform")
    assert(platform and platform:IsA("BasePart"), "NPC platform unavailable")
    local before = signature(Cache:Update(), action.npc)
    teleport(platform.CFrame + Vector3.new(0, platform.Size.Y / 2 + 3, 0), generation)
    assert(NPCActivator.Search(player) == model, "NPC interaction requirements not satisfied")
    local camera = player.PlayerGui:FindFirstChild("Camera")
    local ctrl = camera and camera:FindFirstChild("Controllers") and camera.Controllers:FindFirstChild("NPC")
    local state = camera and camera:FindFirstChild("CamState")
    assert(ctrl and state and ctrl:FindFirstChild("IncrementDialogue"), "NPC controller unavailable")
    if ctrl.ActiveNPC.Value and ctrl.ActiveNPC.Value ~= model then error("Another NPC dialogue is active") end
    NPCActivator.ButtonEffect(player, model)
    runtime.ActiveNPC = model
    assert(waitFor(0.5, generation), "Stopped")
    local gui = player.PlayerGui.ScreenGui:FindFirstChild("NPC")
    for _ = 1, 180 do
        if not alive(generation) then break end
        if state.Value ~= "NPC" or ctrl.ActiveNPC.Value ~= model then break end
        if gui and gui.OptionFrame.Visible then error("NPC requires at manual option selection") end
        ctrl.IncrementDialogue:Invoke()
        if not waitFor(0.12, generation) then break end
    end
    if state.Value == "NPC" and ctrl.ActiveNPC.Value == model then
        ctrl.ActiveNPC.Value = nil
        state.Value = "Default"
    end
    runtime.ActiveNPC = nil
    waitFor(0.4, generation)
    local after = Cache:Update()
    runtime.SnapshotAt = os.clock()
    assert(signature(after, action.npc) ~= before, "NPC interaction produced no verified quest/state change")
    runtime.NPCBackoff[action.npc] = os.clock() + 2
end

local function convert(generation)
    local core = player.CoreStats
    runtime.ConversionId += 1
    runtime.Conversion = { phase = "Returning to the hive", pollenBefore = core.Pollen.Value,
        honeyBefore = core.Honey.Value, converted = 0, honeyGained = 0 }
    local hive = hiveRef(6)
    if not hive then
        runtime.Conversion.phase = "Hive unavailable"
        log("Convert", "Hive unavailable; retry next cycle")
        return false
    end
    log("Convert", "Return to own hive")
    teleport(hive.SpawnPos.Value, generation)
    local platformRef = hive:FindFirstChild("Platform")
    local platform = platformRef and platformRef.Value
    if not platform or HiveActivator.Search(player) ~= platform then
        -- The activation box is ten studs wide and a hop can overshoot it.
        teleport(hive.SpawnPos.Value, generation)
        if not platform or HiveActivator.Search(player) ~= platform then
            runtime.Conversion.phase = "No activation point"
            log("Convert", "Could not reach the hive activation point")
            return false
        end
    end
    Cache:Update()
    local lastPollen, progressAt = core.Pollen.Value, os.clock()
    if lastPollen <= 0 then runtime.Conversion.phase = "Completada" return true end
    local started, commandAt, commands = false, -math.huge, 0
    local movedAt, corrections = os.clock(), 0
    for _ = 1, 4500 do
        if not alive(generation) then runtime.Conversion.phase = "Interrumpida" return false end
        character()
        local current = hiveRef(1)
        if not current then
            runtime.Conversion.phase = "Hive unavailable"
            log("Convert", "Hive disappeared during conversion")
            return false
        end
        if current ~= hive then
            hive = current
            platformRef = hive:FindFirstChild("Platform")
            platform = platformRef and platformRef.Value
            runtime.Conversion.phase = "Hive reloaded"
        end
        local pollen = core.Pollen.Value
        runtime.Conversion.converted = math.max(0, runtime.Conversion.pollenBefore - pollen)
        runtime.Conversion.honeyGained = math.max(0, core.Honey.Value - runtime.Conversion.honeyBefore)
        if pollen <= 0 then
            runtime.Conversion.phase = "Waiting for honey delivery"
            -- Bees can empty the backpack before they finish depositing the honey.
            local settleStart, lastHoney, changedAt = os.clock(), core.Honey.Value, os.clock()
            while alive(generation) and os.clock() - settleStart < 20 do
                if core.Honey.Value ~= lastHoney then lastHoney, changedAt = core.Honey.Value, os.clock() end
                runtime.Conversion.honeyGained = math.max(0, core.Honey.Value - runtime.Conversion.honeyBefore)
                if os.clock() - settleStart >= 8 and os.clock() - changedAt >= 2 then break end
                if not waitFor(0.2, generation) then runtime.Conversion.phase = "Interrumpida" return false end
            end
            if not alive(generation) then runtime.Conversion.phase = "Interrumpida" return false end
            runtime.Conversion.phase = "Completada"
            log("Convert", "Pollen converted: backpack empty")
            return true
        end
        if not platform or HiveActivator.Search(player) ~= platform then
            corrections += 1
            if corrections > 4 then
                runtime.Conversion.phase = "Moved away from the hive"
                log("Convert", "Hive rejected conversion position")
                return false
            end
            teleport(hive.SpawnPos.Value, generation)
            movedAt = os.clock()
        end
        if hive.Phase.Value == "Idle" and os.clock() - commandAt >= 5 then
            if commands >= 4 then
                runtime.Conversion.phase = "Hive does not keep the conversion command active"
                log("Convert", "Make Honey failed to stay active after four attempts")
                return false
            end
            runtime.Conversion.phase = "Activating Make Honey"
            Cache:Update()
            HiveActivator.ButtonEffect(player, platform)
            commands += 1
            commandAt = os.clock()
        elseif hive.Phase.Value == "ProducingHoney" then
            runtime.Conversion.phase = started and "Converting pollen" or "Waiting for bees"
        end
        if pollen < lastPollen then
            lastPollen, progressAt, started = pollen, os.clock(), true
            runtime.Conversion.phase = "Converting pollen"
        end
        local grace = started and 25 or 45
        assert(os.clock() - math.max(progressAt, movedAt) < grace, "Honey conversion made no verified pollen progress")
        if not waitFor(0.2, generation) then runtime.Conversion.phase = "Interrumpida" return false end
    end
    error("Conversion deadline exceeded")
end

local function fieldPart(name)
    local f = workspace.FlowerZones:FindFirstChild(name)
    assert(f and f:IsA("BasePart"), "Field unavailable: " .. tostring(name))
    return f
end

local function inside(field, position)
    local localPos = field.CFrame:PointToObjectSpace(position)
    return math.abs(localPos.X) <= field.Size.X / 2 and math.abs(localPos.Z) <= field.Size.Z / 2 and math.abs(localPos.Y) < 12
end

------------------------------------------------------------------ mobs, speed

local MOB_FOLDERS = { "Monsters", "FEMonsters" }

-- Point on the far side of the character, away from the threat, capped at hop.
local function awayFrom(position, threatPosition, hop)
    local away = flat(position) - flat(threatPosition)
    if away.Magnitude < 0.1 then away = Vector3.new(1, 0, 0) end
    return position + away.Unit * hop
end

-- Every monster carries its own numbers in Config; dodge profiles are derived
-- from them plus the per-family override below.
local function mobName(mob)
    local tag = mob:FindFirstChild("MonsterType")
    return tag and tag.Value or mob.Name
end

-- Per-monster dodge profiles. Every monster already carries its own numbers in
-- Config: AttackRadius is where it hits, LungePower how far its jump travels,
-- AimingPeriod the wind-up, LungeAttackDuration the jump, WalkSpeed how fast it
-- closes. The overrides below pick the movement pattern per family instead of
-- one generic back-hop:
--   sidestep - cross the lunge line (Mantis, Spider, Werewolf, King Beetle...)
--   backstep - half sideways, half away (Scorpion, fast stingers)
--   retreat  - straight away (Cave Monster and bosses with huge reach)
local DODGE_SPECIAL = {
    Ladybug = { style = "sidestep", trigger = 28, ring = 26 },
    ["Rhino Beetle"] = { style = "sidestep", trigger = 28, ring = 26 },
    Mantis = { style = "sidestep", trigger = 32, hop = 20, ring = 26 },
    Spider = { style = "sidestep", trigger = 30, hop = 22, ring = 26 },
    Werewolf = { style = "sidestep", trigger = 34, hop = 24, ring = 26 },
    Snowbear = { style = "sidestep", trigger = 34, hop = 24, ring = 26 },
    Scorpion = { style = "backstep", trigger = 28, hop = 22, ring = 24 },
    ["Cave Monster"] = { style = "retreat", trigger = 34, hop = 30, ring = 28 },
    ["King Beetle"] = { style = "sidestep", trigger = 36, hop = 28, ring = 28 },
    ["Coconut Crab"] = { style = "retreat", trigger = 40, hop = 30, ring = 30 },
    ["Stump Snail"] = { style = "retreat", trigger = 32, hop = 26, ring = 26 },
    ["Commando Chick"] = { style = "sidestep", trigger = 32, hop = 26, ring = 24 },
    ["Mondo Chick"] = { style = "retreat", trigger = 38, hop = 28, ring = 30 },
    ["Tunnel Bear"] = { style = "retreat", trigger = 32, hop = 28, ring = 26 },
    ["Vicious Bee"] = { style = "sidestep", trigger = 30, hop = 24, ring = 24 },
    ["Gifted Vicious Bee"] = { style = "sidestep", trigger = 30, hop = 24, ring = 24 },
    ["Windy Bee"] = { style = "sidestep", trigger = 30, hop = 24, ring = 24 },
    ["Stick Bug"] = { style = "sidestep", trigger = 34, hop = 26, ring = 28 },
    Weevil = { style = "sidestep", trigger = 30, hop = 24, ring = 24 },
    ["Robo-Hopper"] = { style = "sidestep", trigger = 32, hop = 26, ring = 26 },
    Mechsquito = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Mega Mechsquito"] = { style = "sidestep", trigger = 30, hop = 24, ring = 26 },
    ["Party Mechsquito"] = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Party Mega Mechsquito"] = { style = "sidestep", trigger = 30, hop = 24, ring = 26 },
    Cogmower = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Golden Cogmower"] = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Party Cogmower"] = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    Cogturret = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Party Cogturret"] = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Golden Slime"] = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    Slime = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Goo Ghost"] = { style = "sidestep", trigger = 28, hop = 22, ring = 24 },
    ["Giant Ant"] = { style = "sidestep", trigger = 28, hop = 24, ring = 24 },
    ["Fire Ant"] = { style = "sidestep", trigger = 26, hop = 22, ring = 22 },
    ["Flying Ant"] = { style = "sidestep", trigger = 26, hop = 22, ring = 22 },
    ["Army Ant"] = { style = "sidestep", trigger = 24, hop = 20, ring = 20 },
    Ant = { style = "sidestep", trigger = 24, hop = 20, ring = 20 },
    ["Rage Aphid"] = { style = "backstep", trigger = 28, hop = 22, ring = 24 },
    ["Armored Aphid"] = { style = "backstep", trigger = 28, hop = 22, ring = 24 },
    Aphid = { style = "backstep", trigger = 26, hop = 22, ring = 22 },
    ["Diamond Aphid"] = { style = "backstep", trigger = 26, hop = 22, ring = 22 },
    ["Festive Nymph"] = { style = "backstep", trigger = 26, hop = 20, ring = 22 },
    ["Stick Nymph"] = { style = "backstep", trigger = 26, hop = 20, ring = 22 },
    Cricket = { style = "sidestep", trigger = 26, hop = 20, ring = 22 },
    Chick = { passive = true },
    ["Hostage Chick"] = { passive = true },
    ["Spotted Chick"] = { passive = true },
}

local function configNumber(mob, key, fallback)
    local cfg = mob:FindFirstChild("Config")
    local v = cfg and cfg:FindFirstChild(key)
    if v and v:IsA("ValueBase") and type(v.Value) == "number" then return v.Value end
    local ok,definition=pcall(MonsterTypes.Get,tostring(mobName(mob)))
    local base=ok and type(definition)=="table" and definition.Stats
    if base and type(base[key])=="number" then return base[key] end
    return fallback
end

local function monsterProfile(mob)
    local name = tostring(mobName(mob))
    local spec = DODGE_SPECIAL[name] or {}
    local attackRadius = configNumber(mob, "AttackRadius", 10)
    local attackPower = configNumber(mob, "AttackPower", 10)
    local lungePower = configNumber(mob, "LungePower", 40)
    local walkSpeed = configNumber(mob, "WalkSpeed", 16)
    local aiming = configNumber(mob, "AimingPeriod", 3)
    local lungeDuration = configNumber(mob, "LungeAttackDuration", 1.1)
    local backDelay = configNumber(mob, "LungeBackDelay", 0.55)
    local attackDelay = configNumber(mob, "AttackDelay", 4)
    local targeting = configNumber(mob, "TargetingDistance", 20)
    local humanoid=mob:FindFirstChildOfClass("Humanoid")
    if humanoid then walkSpeed=math.max(walkSpeed,humanoid.WalkSpeed) end
    local buffer=API.DodgeGeometry.Buffer(walkSpeed,lungePower)
    -- King Beetle uses a measured 17-stud hit radius. Keep a body/frame
    -- margin without treating half its lunge as a permanent solid hitbox.
    if name=="King Beetle" then buffer=6 end
    local trigger = math.max(attackRadius + 6,
        math.max(spec.trigger or 0, attackRadius + walkSpeed * 0.65 + lungePower * 0.2 + 4)
        + ((Config.DodgeRadius or 20) - 20))
    local hop = spec.hop or math.clamp(trigger * 0.65, 12, 32)
    return {
        name = name,
        style = spec.style or "sidestep",
        passive = spec.passive or attackPower <= 0,
        attackRadius = attackRadius, safetyRadius=attackRadius+buffer, lungePower = lungePower, walkSpeed = walkSpeed,
        targeting = targeting, aiming = aiming, lungeDuration = lungeDuration,
        backDelay = backDelay, attackDelay = attackDelay,
        trigger = trigger, hop = hop,
        ring = math.max(name=="King Beetle" and 56 or (spec.ring or 0), attackRadius + buffer + 8),
    }
end

local function serverNow()
    local ok, t = pcall(function() return workspace:GetServerTimeNow() end)
    return ok and type(t) == "number" and t or os.time()
end

-- Age of the current monster attack cycle, from the model's own StartTime.
local function attackAge(mob)
    local st = mob:FindFirstChild("StartTime")
    if not st or type(st.Value) ~= "number" or st.Value <= 0 then return nil end
    local age = serverNow() - st.Value
    if age >= 0 and age <= 120 then return age end
    return nil
end

-- Any live monster inside its own dodge radius is a threat; one that already
-- targets the character is dodged at any distance. Passive chicks never are.
local function dodgeArm(mob, distance, healthFraction, profile)
    profile = profile or monsterProfile(mob)
    if profile.passive then return false end
    local target = mob:FindFirstChild("Target")
    if target and target.Value and target.Value == player.Character then return true end
    return distance <= profile.trigger
end

-- Every place a monster can live: normal, event, and boss models parented
-- straight to Workspace.
local function eachMob(callback)
    for _, folderName in ipairs(MOB_FOLDERS) do
        local folder = workspace:FindFirstChild(folderName)
        if folder then
            for _, mob in ipairs(folder:GetChildren()) do
                if mob:IsA("Model") and mob.Parent then callback(mob) end
            end
        end
    end
    for _, mob in ipairs(workspace:GetChildren()) do
        if mob:IsA("Model") and mob ~= player.Character and mob:FindFirstChild("MonsterType") then
            callback(mob)
        end
    end
end

local function mobVelocity(mob,body)
    runtime.ThreatMotion=runtime.ThreatMotion or setmetatable({}, {__mode="k"})
    local now=os.clock()
    local previous=runtime.ThreatMotion[mob]
    local velocity=flat(body.AssemblyLinearVelocity)
    if previous then
        local dt=now-previous.at
        if dt>=0.02 and dt<=0.5 then
            local measured=flat(body.Position-previous.position)/dt
            if measured.Magnitude>velocity.Magnitude then velocity=measured end
        elseif dt<0.02 and previous.velocity.Magnitude>velocity.Magnitude then velocity=previous.velocity end
    end
    if velocity.Magnitude>120 then velocity=velocity.Unit*120 end
    if not previous or now-previous.at>=0.02 then
        runtime.ThreatMotion[mob]={position=body.Position,at=now,velocity=velocity}
    end
    return velocity
end
local function nearestThreat(position, healthFraction, ignore)
    local best, bestDistance, bestRisk
    local window = math.max(Config.DodgeRadius, 110)
    eachMob(function(mob)
        local body = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")
        local hum = mob:FindFirstChildOfClass("Humanoid")
        if mob ~= ignore and body and (not hum or hum.Health > 0) then
            local velocity=mobVelocity(mob,body)
            local distance = flatDistance(position, body.Position)
            local predictedDistance,timeToClosest=API.DodgeGeometry.Closest(flat(position),flat(body.Position),velocity,.65)
            local profile=monsterProfile(mob)
            if math.abs(position.Y-body.Position.Y) <= 16 and math.min(distance,predictedDistance) <= window and dodgeArm(mob, math.min(distance,predictedDistance), healthFraction, profile) then
                local risk=predictedDistance-profile.safetyRadius+timeToClosest*2
                -- Prefer a monster inside its attack wind-up over one merely walking closer.
                local age=attackAge(mob)
                if age and age>=math.max(0,profile.aiming-.35) and age<=profile.aiming+profile.lungeDuration then risk-=6 end
                if not bestRisk or risk<bestRisk then
                    best, bestDistance, bestRisk = mob, distance, risk
                end
            end
        end
    end)
    return best, bestDistance
end

-- Keep every hop inside the field box: the farm asserts on leaving the zone.
local function clampInside(field, position, requestedMargin)
    local localPos = field.CFrame:PointToObjectSpace(position)
    local margin = math.min(requestedMargin or 10, field.Size.X * 0.15, field.Size.Z * 0.15)
    local x = math.clamp(localPos.X, -field.Size.X / 2 + margin, field.Size.X / 2 - margin)
    local z = math.clamp(localPos.Z, -field.Size.Z / 2 + margin, field.Size.Z / 2 - margin)
    return field.CFrame:PointToWorldSpace(Vector3.new(x, localPos.Y, z))
end

-- WalkSpeed is stuck at 180 by the client script, so short CFrame hops are the
-- only real travel lever. Velocity is cleared so the hop does not slide.
local function hopTo(root, position)
    if Config.DodgeMobs then
        local threat=nearestThreat(position,1)
        if threat then runtime.ThreatMob=threat return false end
    end
    root.CFrame = CFrame.new(position) * (root.CFrame - root.CFrame.Position).Rotation
    root.AssemblyLinearVelocity = Vector3.zero
end

local function zonePartAt(position, fallback)
    local zones = workspace:FindFirstChild("FlowerZones")
    if not zones then return nil end
    local name = player:GetAttribute("CurrentZone")
    local named = name and zones:FindFirstChild(name)
    if named and named:IsA("BasePart") and inside(named, position) then return named end
    local function pick(point)
        local best, bestArea
        for _, part in ipairs(zones:GetChildren()) do
            if part:IsA("BasePart") and inside(part, point) then
                local area = part.Size.X * part.Size.Z
                if not bestArea or area < bestArea then best, bestArea = part, area end
            end
        end
        return best
    end
    return pick(position) or (fallback and pick(fallback)) or nil
end

-- Ring spot around the target, scanned over 16 directions so a wall or field
-- edge never leaves the character parked inside the monster's reach.
local function safeRingSpot(root, bodyPosition, profile, zone)
    local base = flat(bodyPosition)
    local current = flat(root.Position) - base
    local prefer = current.Magnitude > 0.5 and current.Unit or Vector3.new(1, 0, 0)
    local best, bestFallback, bestFull = nil, -math.huge, -math.huge
    for i = 0, 15 do
        local angle = (i / 16) * math.pi * 2
        local dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
        local raw = base + dir * profile.ring
        local point = Vector3.new(raw.X, root.Position.Y, raw.Z)
        if zone then
            local clamped = clampInside(zone, point)
            point = Vector3.new(clamped.X, root.Position.Y, clamped.Z)
        end
        local offset = flat(point) - base
        local dist = offset.Magnitude
        local aligned = dist > 0.1 and offset.Unit:Dot(prefer) or -1
        if dist >= profile.ring - 0.75 then
            if aligned > bestFull then bestFull, best = aligned, point end
        else
            local score = dist + aligned * 4
            if score > bestFallback then bestFallback, best = score, point end
        end
    end
    return best
end

-- Sidestep families are out-danced instead of out-timed: the monster's
-- AimingDir locks where the character stood, so circling the target at ring
-- distance every tick keeps moving the landing point off the line. Both
-- rotation signs are scored against the field box and the direction that
-- stays inside at full ring distance wins.
local function orbitStep(root, bodyPosition, profile, zone, dt)
    local base = flat(bodyPosition)
    local offset = flat(root.Position) - base
    local ring = profile.ring
    if offset.Magnitude < 0.5 or math.abs(offset.Magnitude - ring) > 3 then
        local spot = safeRingSpot(root, bodyPosition, profile, zone)
        return spot
    end
    local radial = offset.Unit
    local speed = math.clamp(profile.walkSpeed + 10, 20, 44)
    local angle = math.min(0.6, speed * dt / ring)
    local preferred = runtime.OrbitSign or 1
    local function clearance(point)
        if not zone then return 0 end
        local lp = zone.CFrame:PointToObjectSpace(point)
        return math.min(lp.X + zone.Size.X / 2, zone.Size.X / 2 - lp.X,
            lp.Z + zone.Size.Z / 2, zone.Size.Z / 2 - lp.Z)
    end
    local candidates = {}
    for pass = 0, 1 do
        local sign = pass == 0 and preferred or -preferred
        local a = angle * sign
        local ca, sa = math.cos(a), math.sin(a)
        local nx = radial.X * ca + radial.Z * sa
        local nz = -radial.X * sa + radial.Z * ca
        local raw = base + Vector3.new(nx, 0, nz) * ring
        local point = Vector3.new(raw.X, root.Position.Y, raw.Z)
        if zone then
            local clamped = clampInside(zone, point)
            point = Vector3.new(clamped.X, root.Position.Y, clamped.Z)
        end
        local dist = flatDistance(point, base)
        table.insert(candidates, { sign = sign, point = point, dist = dist,
            full = dist >= ring - 0.75, room = clearance(point) })
    end
    local a, b = candidates[1], candidates[2]
    local chosen
    if a.full and b.full then
        chosen = (b.room > a.room + 1.5) and b or a
    elseif a.full then
        chosen = a
    elseif b.full then
        chosen = b
    else
        chosen = (b.dist > a.dist + 0.75) and b or a
    end
    runtime.OrbitSign = chosen.sign
    return chosen.point
end

-- Two candidate dirs for every profile: sidestep returns +-perpendicular to
-- the monster's AimingDir (or the line between it and the character); retreat
-- returns straight away; backstep blends both.
local function evadeDirections(position, mob, profile)
    local body = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head") or (mob:IsA("BasePart") and mob)
    local away = body and (flat(position) - flat(body.Position)) or Vector3.new(1, 0, 0)
    if away.Magnitude < 0.1 then away = Vector3.new(1, 0, 0) end
    away = away.Unit
    if profile.style == "retreat" then return away, away end
    local aim = mob:FindFirstChild("AimingDir")
    local line = away
    if aim and typeof(aim.Value) == "Vector3" then
        local a = flat(aim.Value)
        if a.Magnitude > 0.1 then line = a.Unit end
    end
    local side = Vector3.new(-line.Z, 0, line.X)
    if side.Magnitude < 0.1 then side = Vector3.new(1, 0, 0) end
    side = side.Unit
    local blend = profile.style == "backstep" and 0.5 or 0.12
    return (side + away * blend).Unit, (-side + away * blend).Unit
end

-- Pick the side that stays farthest from the field edge after the hop.
local function pickEvadeDir(position, mob, profile, field, hop)
    local a, b = evadeDirections(position, mob, profile)
    if not field then return a end
    local wantA = position + a * hop
    local wantB = position + b * hop
    local gotA = clampInside(field, wantA)
    local gotB = clampInside(field, wantB)
    return (wantA - gotA).Magnitude <= (wantB - gotB).Magnitude and a or b
end

function API.GetAttackHazards(position)
    if not API.AttackHazards then return {} end
    local now=os.clock()
    if not runtime.AttackContext or now-(runtime.AttackContextAt or 0)>.15 then
        local context={}
        eachMob(function(mob)
            local body=mob:FindFirstChild("HumanoidRootPart") or mob.PrimaryPart
            local health=mob:FindFirstChildOfClass("Humanoid")
            if body and (not health or health.Health>0) and (body.Position-position).Magnitude<180 then
                local name=tostring(mobName(mob))
                if name=="Vicious Bee" or name=="Gifted Vicious Bee" then context.vicious=true end
                if name=="Windy Bee" then context.windy=true end
            end
        end)
        runtime.AttackContext=context runtime.AttackContextAt=now
    end
    return API.AttackHazards:Get(position,runtime.AttackContext)
end
function API.AttackHazardAt(position)
    for _,hazard in ipairs(API.GetAttackHazards(position)) do
        local distance=API.DodgeGeometry.Closest(flat(position),hazard.position,hazard.velocity,.65)
        if distance<hazard.radius+4 then return hazard end
    end
end

-- A monster's own attack clock and AimingDir predict where its straight lunge
-- passes before the dash shows up in velocity. Models without those markers
-- fall back to the current-motion clearance check.
local LUNGE_LOOKAHEAD = 0.5
local function lungePrediction(mob, body, profile, position, velocity)
    if profile.passive or profile.attackRadius <= 0 or profile.lungePower <= 0 then return nil end
    local aim = mob:FindFirstChild("AimingDir")
    local direction
    if aim and typeof(aim.Value) == "Vector3" then
        local flatAim = flat(aim.Value)
        if flatAim.Magnitude > 0.05 then direction = flatAim.Unit end
    end
    local age = attackAge(mob)
    local delay, power = nil, profile.lungePower
    if age then
        if age >= math.max(0, profile.aiming - LUNGE_LOOKAHEAD)
            and age <= profile.aiming + profile.lungeDuration then
            if age <= profile.aiming then
                delay = profile.aiming - age
            else
                -- A dash already underway only has its remaining reach left
                -- ahead of the monster's current position.
                power = profile.lungePower * math.clamp(1 - (age - profile.aiming) / profile.lungeDuration, 0, 1)
                delay = 0
            end
        end
    elseif velocity and velocity.Magnitude > profile.walkSpeed + 8 then
        delay = 0
        if not direction then direction = velocity.Unit end
    end
    if not delay then return nil end
    if not direction then
        local delta = flat(position) - flat(body.Position)
        if delta.Magnitude < 0.05 then return nil end
        direction = delta.Unit
    end
    return {direction = direction, power = power, duration = profile.lungeDuration,
        delay = delay, radius = profile.attackRadius + 2}
end

-- Predict clearance against every nearby live enemy, not just the closest.
-- Reject walls and missing ground; walking never rewrites the root CFrame.
local function groundEvadePoint(root, mob, profile, field)
    local position = root.Position
    local first, second = evadeDirections(position, mob, profile)
    local threats = {}
    eachMob(function(other)
        local body = other:FindFirstChild("HumanoidRootPart") or other:FindFirstChild("Head")
        local health = other:FindFirstChildOfClass("Humanoid")
        if body and (not health or health.Health > 0) and math.abs(body.Position.Y-position.Y)<16
            and flatDistance(body.Position,position)<100 then
            local otherProfile = monsterProfile(other)
            if not otherProfile.passive then
                local velocity=mobVelocity(other,body)
                table.insert(threats,{position=flat(body.Position),velocity=velocity,radius=otherProfile.safetyRadius,
                    lunge=lungePrediction(other,body,otherProfile,position,velocity)})
            end
        end
    end)
    for _,hazard in ipairs(API.GetAttackHazards(position)) do
        table.insert(threats,{position=hazard.position,velocity=hazard.velocity,radius=hazard.radius})
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local excluded = {root.Parent, mob}
    for _,name in ipairs(MOB_FOLDERS) do
        local folder = workspace:FindFirstChild(name)
        if folder then table.insert(excluded,folder) end
    end
    params.FilterDescendantsInstances = excluded
    params.RespectCanCollide = true
    local best, bestScore
    local heading = runtime.EvadeThreat == mob and runtime.EvadeHeading or nil
    local checks={walls=0,floor=0,motion=0,lunge=0,candidates=0}
    local fullDistance = math.clamp(math.max(Config.DodgeHop or 0, profile.hop or 0,
        profile.walkSpeed * 0.7 + 8), 10, 40)
    for pass=1,4 do
    local distance=pass==1 and fullDistance or pass==2 and fullDistance*.66 or pass==3 and fullDistance*.4 or 6
    for i=0,13 do
        checks.candidates+=1
        local angle = i*math.pi*2/12
        local dir = i==12 and first or (i==13 and second or Vector3.new(math.cos(angle),0,math.sin(angle)))
        local point = position+dir*distance
        if field then point=clampInside(field,point) end
        point=Vector3.new(point.X,position.Y,point.Z)
        local travel=flat(point-position)
        -- Check body width and the floor along the route, not only its end.
        local corridor=travel.Magnitude>2
        local side=corridor and Vector3.new(-travel.Z,0,travel.X).Unit*2.25 or Vector3.zero
        if corridor then
            for _,offset in ipairs({Vector3.zero,side,-side}) do
                if workspace:Raycast(position+offset,travel,params) then checks.walls+=1 corridor=false break end
            end
        end
        if corridor then
            local steps=math.max(1,math.ceil(travel.Magnitude/5))
            for step=1,steps do
                local sample=position+travel*(step/steps)
                local ground=workspace:Raycast(sample+Vector3.new(0,2,0),Vector3.new(0,-11,0),params)
                if not ground or ground.Normal.Y<=.7 or math.abs(ground.Position.Y-position.Y)>7 then
                    checks.floor+=1 corridor=false break
                end
            end
            if corridor then
                local clearance=math.huge
                local safe=true
                local hum=root.Parent:FindFirstChildOfClass("Humanoid")
                local speed=hum and hum.WalkSpeed or 16
                for _,threat in ipairs(threats) do
                    local valid,gap,endGap=API.DodgeGeometry.Clearance(flat(position),flat(point),speed,
                        threat.position,threat.velocity,threat.radius,profile.name=="King Beetle" and .1 or .25)
                    if not valid then checks.motion+=1 safe=false break end
                    clearance=math.min(clearance,endGap+gap*0.25)
                    if threat.lunge then
                        local lungeGap=API.DodgeGeometry.LungeGap(flat(position),flat(point),speed,
                            threat.position,threat.lunge.direction,threat.lunge.power,
                            threat.lunge.duration,threat.lunge.delay)
                        local lungeClear=lungeGap-threat.lunge.radius
                        if lungeClear<0 then checks.lunge+=1 safe=false break end
                        clearance=math.min(clearance,lungeClear)
                    end
                end
                -- Prefer continuing a safe turn over reversing every frame,
                -- but never let a previous monster's heading steer this one.
                local continuity=heading and dir:Dot(heading)*3 or 0
                -- Enough clearance is sufficient: maximizing it without a
                -- boundary cost repeatedly ran straight into field corners.
                local score=math.min(clearance,12)+dir:Dot(first)*4+continuity
                local body=mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")
                if body and profile.ring then
                    local range=flatDistance(point,body.Position)
                    score-=math.max(0,range-profile.ring-8)*.8
                end
                if field then
                    local lp=field.CFrame:PointToObjectSpace(point)
                    local room=math.min(field.Size.X/2-math.abs(lp.X),field.Size.Z/2-math.abs(lp.Z))
                    score+=math.min(room,22)*.8
                end
                if safe and (not bestScore or score>bestScore) then best,bestScore=point,score end
            end
        end
    end
    if best then break end
    end
    if best then
        runtime.EvadeThreat=mob
        runtime.EvadeHeading=flat(best-position).Unit
    end
    runtime.DodgeDiagnostic={at=os.clock(),position=position,field=field and field.Name,checks=checks,threats=threats,goal=best}
    return best
end

local function groundMove(hum, point)
    if not point then return false end
    if runtime.DodgeHumanoid ~= hum then
        runtime.DodgeHumanoid, runtime.PreviousAutoJump = hum, hum.AutoJumpEnabled
    end
    if typeof(hum)=="Instance" then
        if runtime.SpeedHumanoid~=hum then
            if runtime.SpeedHumanoid and runtime.SpeedHumanoid.Parent then
                runtime.SpeedHumanoid.WalkSpeed=runtime.SpeedBeforeDodge
            end
            runtime.SpeedHumanoid=hum
            runtime.SpeedBeforeDodge=hum.WalkSpeed
            runtime.SpeedUntil=os.clock()+.5
            task.spawn(function()
                while runtime.SpeedHumanoid==hum and hum.Parent and os.clock()<runtime.SpeedUntil do task.wait(.1) end
                if runtime.SpeedHumanoid==hum then
                    if hum.Parent then hum.WalkSpeed=runtime.SpeedBeforeDodge end
                    runtime.SpeedHumanoid=nil
                end
            end)
        end
        runtime.SpeedUntil=os.clock()+.5
        hum.WalkSpeed=math.max(runtime.SpeedBeforeDodge, runtime.SpeedBeforeDodge*math.clamp(Config.DodgeSpeedMultiplier,1,2))
    end
    hum.Jump = false
    hum.AutoJumpEnabled = false
    hum:MoveTo(point)
    if typeof(hum)=="Instance" then
        runtime.GroundMotion={humanoid=hum,point=point,expires=os.clock()+1.5}
        if not runtime.GroundMotionBound then
            runtime.GroundMotionBound=true
            game:GetService("RunService"):BindToRenderStep("EXA.Kaitun.Ground",Enum.RenderPriority.Character.Value+1,function()
                local command=runtime.GroundMotion
                if not command then return end
                local h=command.humanoid
                local root=h.Parent and h.Parent:FindFirstChild("HumanoidRootPart")
                if not runtime.Running or not root or h.Health<=0 or os.clock()>command.expires then
                    runtime.GroundMotion=nil
                    return
                end
                local delta=flat(command.point-root.Position)
                h.Jump=false
                if delta.Magnitude<1.5 then runtime.GroundMotion=nil h:Move(Vector3.zero,false) return end
                -- Apply after Roblox controls so idle input cannot cancel MoveTo.
                h:Move(delta.Unit,false)
            end)
        end
    end
    return true
end
API.GroundEvade=groundMove

local function dodge(mob, field, generation)
    local _, hum, root = character()
    local profile = monsterProfile(mob)
    local destination = groundEvadePoint(root,mob,profile,field)
    runtime.LastDodgeAt = os.clock()
    if not destination then
        -- Do not force an unsafe move; give the recovery planner the next turn.
        if field then API.MarkFieldUnsafe(field.Name,"No safe ground route") end
        runtime.DodgeBlocked=true
        log("Dodge", "No safe ground route; leaving this field")
        return false
    end
    runtime.DodgeBlocked=false
    groundMove(hum,destination)
    runtime.Dodges += 1
    runtime.ThreatName=profile.name
    if os.clock()-(runtime.LastDodgeLog or 0)>3 then
        runtime.LastDodgeLog=os.clock()
        log("Dodge", "Ground evade: " .. profile.name)
    end
    return waitFor(0.04,generation)
end

-- Sprouts grow from the pollen collected around them and pop when full, which
-- is where their reward tokens come from. The farm parks on one until it is
-- gone instead of wandering the whole field.
local function sproutBody(sprout)
    if sprout:IsA("BasePart") then
        -- Workspace.Sprouts also holds the sprout's Spotlight beam; only the
        -- sprout itself carries GrowthStep or the Sprout name.
        if sprout.Name ~= "Sprout" and not sprout:FindFirstChild("GrowthStep") then return nil end
        return sprout
    end
    if sprout:IsA("Model") then
        return sprout.PrimaryPart
            or sprout:FindFirstChild("HumanoidRootPart")
            or sprout:FindFirstChildWhichIsA("BasePart")
    end
    return nil
end

local function sproutFieldOf(body)
    local zones = workspace:FindFirstChild("FlowerZones")
    if not zones then return nil end
    local best, bestArea
    for _, field in ipairs(zones:GetChildren()) do
        if field:IsA("BasePart") and inside(field, body.Position) then
            local area = field.Size.X * field.Size.Z
            if not bestArea or area < bestArea then best, bestArea = field, area end
        end
    end
    return best
end

-- Any live sprout in an accessible field, not just the field being farmed.
-- A sprout can spawn anywhere, so the planner needs to know where to travel.
activeSprout = function(accessible)
    local folder = workspace:FindFirstChild("Sprouts")
    if not folder then return nil end
    for _, sprout in ipairs(folder:GetChildren()) do
        if not runtime.IgnoredSprouts[sprout] then
            local body = sproutBody(sprout)
            if body and body.Parent and body.Transparency < 1 then
                local field = sproutFieldOf(body)
                if field and (not accessible or accessible[field.Name]) then
                    return sprout, body, field.Name
                end
            end
        end
    end
    return nil
end

local function eventBody(target, kind)
    if not target or not target.Parent then return nil end
    if kind == "Sprout" then return sproutBody(target) end
    if kind == "Firefly" or kind == "BeanBug" or kind == "Meteor" then
        if target:IsA("BasePart") then return target end
        if target:IsA("Model") then return target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart") end
        return nil
    end
    local stem = target:FindFirstChild("Puffball Stem")
    return stem and stem:IsA("BasePart") and stem or nil
end

local function eventApproachPoint(kind,body,field)
    if not body or (kind~="Puffshroom" and kind~="Firefly" and kind~="BeanBug" and kind~="Meteor") then return nil end
    local dest=clampInside(field,body.Position,kind=="Puffshroom" and 0.5 or nil)
    return Vector3.new(dest.X,field.Position.Y+field.Size.Y/2+3,dest.Z)
end

local function eventTimedOut(kind,elapsed)
    return kind~="Sprout" and kind~="Puffshroom" and elapsed>=Config.EventMaxSeconds
end

local function puffBlocker(selected,snapshot,monsters)
    if selected.kind~="Puffshroom" or not Config.AutoCombat then return nil end
    local common={Ladybug=true,["Rhino Beetle"]=true,Spider=true,Mantis=true,Scorpion=true,Werewolf=true}
    local field=workspace.FlowerZones:FindFirstChild(selected.field)
    local level=1
    for _,cell in ipairs(snapshot.cells or {}) do level=math.max(level,cell.level or 1) end
    local folder=monsters or workspace:FindFirstChild("Monsters")
    for _,mob in ipairs(folder and folder:GetChildren() or {}) do
        local tag=mob:FindFirstChild("MonsterType")
        local hum=mob:FindFirstChildOfClass("Humanoid")
        local body=mob:FindFirstChild("HumanoidRootPart") or (mob:IsA("Model") and mob.PrimaryPart)
        if tag and common[tag.Value] and hum and hum.Health>0 and body and field
            and inside(field,body.Position) and flatDistance(body.Position,selected.body.Position)<35
            and monsterLevel(mob)<=level+1 then return mob,tag.Value end
    end
    return nil
end

local function parseSproutPollen(text)
    if type(text) ~= "string" then return nil end
    local digits,suffix=text:gsub("<[^>]*>",""):match("([%d,%.]+)%s*([KMBTkmbt]?)")
    if not digits then return nil end
    local value=tonumber((digits:gsub(",","")))
    local multipliers={K=1e3,M=1e6,B=1e9,T=1e12}
    return value and value*(multipliers[(suffix or ""):upper()] or 1) or nil
end

local function sproutPollen(target)
    local label=target and target:FindFirstChildWhichIsA("TextLabel",true)
    return label and parseSproutPollen(label.Text) or nil
end

local function eventRanksBefore(a,b)
    if a.score~=b.score then return a.score>b.score end
    if a.kind=="Sprout" and b.kind=="Sprout" then
        local av,bv=a.remainingPollen,b.remainingPollen
        if av~=bv then
            if av==nil then return false end
            if bv==nil then return true end
            return av>bv
        end
    end
    return a.field<b.field
end

local function eventPreempts(current, candidate)
    return candidate ~= nil and (current == nil or candidate.score > current.score)
end

local function scanEvents(snapshot)
    local accessible, found = {}, {}
    for _, f in ipairs(snapshot.fields or {}) do accessible[f.name] = true end
    local function add(target, kind, score)
        local body = eventBody(target, kind)
        if not body or (kind ~= "Meteor" and body.Transparency >= 1) then return end
        -- A sprout left at its farm limit stays in the world but is no longer
        -- a candidate for the event scanner either.
        if kind == "Sprout" and runtime.IgnoredSprouts[target] then return end
        local field = sproutFieldOf(body)
        if not field or not accessible[field.Name] or (runtime.FieldBackoff[field.Name] or 0) > os.clock() then return end
        if (runtime.EventIgnored[target] or 0) > os.clock() then return end
        table.insert(found, {target=target,kind=kind,field=field.Name,body=body,score=score,remainingPollen=kind=="Sprout" and sproutPollen(target) or nil})
    end
    local npcs = workspace:FindFirstChild("NPCBees")
    for _, obj in ipairs(npcs and npcs:GetChildren() or {}) do
        if Config.EventFireflies and obj.Name == "Firefly" then add(obj,"Firefly",60) end
        if Config.EventBeanBugs and (obj.Name == "Bean Bug" or obj.Name == "BeanBug") then add(obj,"BeanBug",55) end
    end
    if Config.EventMeteors then
        local folder = workspace:FindFirstChild("Particles")
        local meteorColor = Color3.fromRGB(95,57,239)
        for _, obj in ipairs(folder and folder:GetChildren() or {}) do
            -- LocalFX.MythicMeteor calls MakeWarningDisk with this exact color.
            if obj:IsA("BasePart") and obj.Name == "WarningDisk"
                and (Vector3.new(obj.Color.R,obj.Color.G,obj.Color.B)-Vector3.new(meteorColor.R,meteorColor.G,meteorColor.B)).Magnitude < 0.01 then
                add(obj,"Meteor",100)
            end
        end
    end
    if Config.EventPuffshrooms then
        local happenings = workspace:FindFirstChild("Happenings")
        local folder = happenings and happenings:FindFirstChild("Puffshrooms")
        local ranks = {Common=10,Rare=20,Epic=30,Legendary=40,Mythic=50}
        for _, obj in ipairs(folder and folder:GetChildren() or {}) do
            local rarity = obj.Name:match("PuffballMushroomModel(%a+)")
            if rarity and ranks[rarity] then add(obj, "Puffshroom", ranks[rarity]) end
        end
    end
    if Config.EventSprouts and Config.AutoSprouts then
        local folder = workspace:FindFirstChild("Sprouts")
        for _, obj in ipairs(folder and folder:GetChildren() or {}) do add(obj,"Sprout",80) end
    end
    table.sort(found,eventRanksBefore)
    return found
end

local function releaseEvent(reason)
    local quick = runtime.EventKind == "Meteor" or runtime.EventKind == "Firefly" or runtime.EventKind == "BeanBug" or runtime.EventKind == "Puffshroom"
    if runtime.EventTarget then
        runtime.EventIgnored[runtime.EventTarget] = os.clock() + Config.EventResumeSeconds
        log("Event", reason)
    end
    runtime.EventTarget, runtime.EventKind = nil, nil
    runtime.EventResumeAt = os.clock() + (quick and 0 or Config.EventResumeSeconds)
end

API.ReleaseEvent=releaseEvent
function API.EventFinished()
    if not runtime.EventTarget then return false end
    local body=eventBody(runtime.EventTarget,runtime.EventKind)
    return not body or body.Transparency>=0.99
end

eventAction = function(snapshot)
    if not Config.AutoEvents or not Config.AutoFarm then return nil end
    if os.clock() < runtime.EventResumeAt then return nil end
    if runtime.EventWorkSince and os.clock()-runtime.EventWorkSince>=Config.EventWorkBudget then
        releaseEvent("Event budget reached; progressing guide quests")
        runtime.EventWorkSince=nil
        runtime.EventResumeAt=os.clock()+math.max(30,Config.EventResumeSeconds)
        return nil
    end
    if runtime.EventTarget and eventTimedOut(runtime.EventKind,os.clock()-runtime.EventSince) then
        releaseEvent("Event time expired; resuming guide")
        return nil
    end
    if runtime.EventTarget and not eventBody(runtime.EventTarget,runtime.EventKind) then
        return {kind="EventLoot",field=runtime.EventField,reason="Collect Puffshroom rewards before leaving"}
    end
    local candidates = scanEvents(snapshot)
    local selected
    for _, item in ipairs(candidates) do
        if item.target == runtime.EventTarget then selected = item break end
    end
    -- Meteor > Sprout > Firefly > BeanBug > Puffshrooms; keep ties stable.
    if eventPreempts(selected,candidates[1]) then selected=candidates[1] end
    selected = selected or candidates[1]
    if not selected then
        if runtime.EventTarget then releaseEvent("Event disappeared; resuming guide") end
        return nil
    end
    if selected.target ~= runtime.EventTarget then
        runtime.EventTarget, runtime.EventKind, runtime.EventSince = selected.target, selected.kind, os.clock()
        runtime.EventVisits += 1
    end
    runtime.EventWorkSince=runtime.EventWorkSince or os.clock()
    runtime.EventField=selected.field
    local blocker,monsterType=puffBlocker(selected,snapshot)
    if blocker and os.clock()>=(runtime.CombatBackoff or 0) then
        return {kind="Combat",monster=monsterType,monsterTarget=blocker,remaining=1,
            reason="Clear "..monsterType.." beside Puffshroom in "..selected.field}
    end
    return {kind="Farm",field=selected.field,eventKind=selected.kind,eventTarget=selected.target,
        reason="Auto Events: " .. selected.kind .. " in " .. selected.field}
end

function API.GetEvents()
    local snap = runtime.LastSnapshot
    if not snap then return {} end
    local out = {}
    for _, item in ipairs(scanEvents(snap)) do
        table.insert(out,{kind=item.kind,field=item.field,name=item.target.Name,remainingPollen=item.remainingPollen})
    end
    return out
end

local function fieldSprout(field, position)
    local folder = workspace:FindFirstChild("Sprouts")
    if not folder then return nil end
    local best, bestBody, bestDistance
    for _, sprout in ipairs(folder:GetChildren()) do
        if not runtime.IgnoredSprouts[sprout] then
            local body = sproutBody(sprout)
            if body and body.Parent and body.Transparency < 1 and inside(field, body.Position) then
                local distance = flatDistance(position, body.Position)
                if not bestDistance or distance < bestDistance then
                    best, bestBody, bestDistance = sprout, body, distance
                end
            end
        end
    end
    return best, bestBody, bestDistance
end

function API.ClickOnce()
    if runtime.ClickBusy then return false, "Click in progress" end
    if not Config.AutoClick then runtime.ClickState = "Disabled" return false, runtime.ClickState end
    local _, _, root = character()
    local zoneName = player:GetAttribute("CurrentZone")
    local zone = zoneName and workspace.FlowerZones:FindFirstChild(zoneName)
    if not zone or not inside(zone, root.Position) or not Collector.HasCapacity() then
        runtime.ClickState = "Waiting for a field or backpack space" return false, runtime.ClickState
    end
    local camera = player.PlayerGui:FindFirstChild("Camera")
    if camera and camera.CamState.Value ~= "Default" then
        runtime.ClickState = "Paused for dialogue" return false, runtime.ClickState
    end
    if type(API.ShouldPauseInput) == "function" and API.ShouldPauseInput() then
        runtime.ClickState = "Paused for interface" return false, runtime.ClickState
    end
    if Collector.GetCooldownNow() > 0 or os.clock() - runtime.LastClickAt < math.max(0.1, Collector.GetCollectorCooldown() or 0.8) then
        runtime.ClickState = "Collector cooldown" return false, runtime.ClickState
    end
    if Config.CollectionMode == "Click" then
        if Config.ClickMode == "Swing" then
            -- Direct swing: one module call, no camera/action layer between the
            -- controller and the collector clock.
            Collector.Run()
            runtime.PollenClicks += 1
            runtime.ClickState = "Direct swing"
            runtime.LastClickAt = os.clock()
            return true, runtime.ClickState
        end
        local action = ClickManager.GetActionByTag("ToolCollect")
        if not action or type(action.OnStart) ~= "function" then
            runtime.ClickState = "Click handler unavailable" return false, runtime.ClickState
        end
        local ends = {}
        local click = { OnEnd = function(_, callback) table.insert(ends, callback) end }
        runtime.ClickBusy = true
        local ok, problem = pcall(function()
            action.OnStart(click)
            task.wait(0.05)
        end)
        -- Release the same click even if the controller stopped during the short press.
        for _, callback in ipairs(ends) do pcall(callback, click) end
        runtime.ClickBusy = false
        if not ok then error(problem) end
        runtime.PollenClicks += 1
        runtime.ClickState = "Collector click"
    else
        Collector.Run()
        runtime.ClickState = "Collector activated"
    end
    runtime.LastClickAt = os.clock()
    return true, runtime.ClickState
end

---------------------------------------------------------------- token rarity

-- TABBY_TOKENS_BEGIN
API.TabbyTokens=assert(loadstring([=[-- Names and icons come from game definitions; never guess asset IDs.
return function()
    local T={icons={}}
    local function normalize(value) return tostring(value or ""):lower():gsub("[^%a]","") end
    function T.Canonical(value)
        local n=normalize(value)
        if n=="tabbylove" or n=="tabbylovetoken" then return "Tabby Love" end
        if n=="scratch" or n=="scratchtoken" then return "Scratch" end
    end
    function T:Register(name,icon)
        name=self.Canonical(name)
        if type(icon)=="number" then icon=tostring(icon) end
        if not name or type(icon)~="string" or icon=="" then return false end
        local id=icon:match("(%d+)")
        if not id then return false end
        self.icons[id]=name
        return true
    end
    function T:Name(icon) return self.icons[tostring(icon or ""):match("(%d+)")] end
    function T:Rank(name)
        name=self.Canonical(name)
        return name=="Tabby Love" and 300 or name=="Scratch" and 220 or 0
    end
    function T.SafeNearSnail(distance,predictedDistance,attackRadius)
        return math.min(distance,predictedDistance)>=attackRadius+8
    end
    function T:Observe(data)
        if type(data)~="table" then return end
        local name=data.Name or data.Type or data.Ability or data.Buff
        self:Register(name,data.Icon or data.Texture)
    end
    function T:Definition(name,definition)
        if type(definition)~="table" then return end
        name=self.Canonical(name) or self.Canonical(definition.Name) or self.Canonical(definition.DisplayName)
        if not name then return end
        for _,key in ipairs({"Icon","Image","Texture","TokenIcon","IconID","IconId"}) do
            self:Register(name,definition[key])
        end
        for _,key in ipairs({"Token","Buff","BuffInfo"}) do
            local child=definition[key]
            if type(child)=="table" then
                for _,field in ipairs({"Icon","Image","Texture"}) do self:Register(name,child[field]) end
            end
        end
    end
    return T
end
]=], 'Tabby-Tokens'))()()
-- TABBY_TOKENS_END
function API.ResolveTabbyTokens()
    local names={"Tabby Love","TabbyLove","Scratch"}
    for _,moduleName in ipairs({"Buffs","BuffTypes","BeeAbilityTokens","BeeAbilities","AbilityTokens"}) do
        local object=RS:FindFirstChild(moduleName)
        if object and object:IsA("ModuleScript") then
            local ok,definitions=pcall(require,object)
            if ok and type(definitions)=="table" then
                for _,name in ipairs(names) do
                    API.TabbyTokens:Definition(name,definitions[name])
                    for _,method in ipairs({"Get","GetBuffInfo","GetType"}) do
                        if type(definitions[method])=="function" then
                            local success,definition=pcall(definitions[method],name)
                            if success then API.TabbyTokens:Definition(name,definition) end
                        end
                    end
                end
            end
        end
    end
    for _,object in ipairs(RS:GetDescendants()) do
        local name=API.TabbyTokens.Canonical(object.Name)
        if name then
            if object:IsA("ModuleScript") then
                local ok,definition=pcall(require,object)
                if ok then API.TabbyTokens:Definition(name,definition) end
            else
                for _,child in ipairs(object:GetDescendants()) do
                    if child:IsA("Decal") then API.TabbyTokens:Register(name,child.Texture)
                    elseif child:IsA("ImageLabel") or child:IsA("ImageButton") then API.TabbyTokens:Register(name,child.Image)
                    elseif child:IsA("StringValue") and child.Name=="Icon" then API.TabbyTokens:Register(name,child.Value) end
                end
            end
        end
    end
end

local LEDGER_PATH = "EXA_BSS_TokenRarity.json"

-- Rarity is a property of the reward, and the client only shows the icon. The
-- icon -> reward map is learned: every collection diffs the server counters and
-- stores what that icon paid out, so nothing is guessed twice.
local TOKEN_RARITY = {
    ["Star Jelly"] = 100, ["Star Egg"] = 100, ["Robo Pass"] = 95, ["Ticket"] = 92,
    ["Royal Jelly"] = 90, ["Field Dice"] = 86, ["Smooth Dice"] = 86, ["Neonberry"] = 85,
    ["Oil"] = 78, ["Enzymes"] = 78, ["Glue"] = 74, ["Micro-Converter"] = 70,
    ["Sticker"] = 68, ["Moon Charm"] = 62, ["Honeysuckle"] = 60, ["Gumdrops"] = 58,
    ["Bitterberry"] = 55, ["Snowflake"] = 50, ["Festive Gift"] = 50, ["Treat"] = 40,
}

local function rarityOf(name)
    if type(name) ~= "string" or name == "" then return 25 end
    local tabbyRank=API.TabbyTokens:Rank(name)
    if tabbyRank>0 then return tabbyRank end
    local compact=name:gsub("[%s%-']",""):lower()
    if compact=="royaljelly" then return 150 end
    if compact=="starjelly" then return 160 end
    if compact:find("wax",1,true) then return 145 end
    for _,need in ipairs(((runtime.LastSnapshot or {}).materials or {}).entries or {}) do
        if compact==need.item:gsub("[%s%-']",""):lower() then return 155 end
    end
    local exact = TOKEN_RARITY[name]
    if exact then return exact end
    if name:match("^Honey In ") then return 20 end
    if name:match("^Leaves In ") then return 22 end
    if name:match("Egg$") then return 88 end
    if name:match("Jelly") then return 80 end
    if name:match("Dice") then return 80 end
    if name:match("Sprout") then return 60 end
    if name:match("Puffshroom") then return 55 end
    if name:match("Boost$") then return 42 end
    if name:match("Jelly Bean") then return 40 end
    return 30
end

local function tokenIcon(part)
    local decal = part and part:FindFirstChild("FrontDecal")
    return decal and decal.Texture or nil
end

local function tokenName(part)
    local icon=tokenIcon(part) or ""
    return API.TabbyTokens:Name(icon) or runtime.TokenDefinitions[icon] or runtime.TokenLedger[icon]
end

local function loadLedger()
    for name in pairs(Materials.catalog) do
        local ok,def=pcall(EggTypes.Get,name)
        if ok and type(def)=="table" and def.Icon then runtime.TokenDefinitions[def.Icon]=def.DisplayName or name end
    end
    if not (isfile and readfile) then return end
    local ok, data = pcall(readfile, LEDGER_PATH)
    if not ok or type(data) ~= "string" or data == "" then return end
    local ok2, decoded = pcall(function() return HttpService:JSONDecode(data) end)
    if ok2 and type(decoded) == "table" then
        for icon, name in pairs(decoded) do
            if type(icon) == "string" and type(name) == "string" then runtime.TokenLedger[icon] = name end
        end
    end
end

local function saveLedger()
    if not writefile then return end
    pcall(function() writefile(LEDGER_PATH, HttpService:JSONEncode(runtime.TokenLedger)) end)
end

local function ledgerSize()
    local n = 0
    for _ in pairs(runtime.TokenLedger) do n += 1 end
    return n
end

-- The counter that moved the most during a collection names the token that was
-- just picked up; ties resolve to the alphabetical first only on identical gains.
local function learnToken(icon, before, stats)
    if not icon or runtime.TokenDefinitions[icon] then return end
    local totals = (stats and stats.Totals or {}).Collectibles or {}
    local best, delta
    for name, value in pairs(totals) do
        if type(value) == "number" and name ~= "All" then
            local gained = value - (before[name] or 0)
            if gained > 0 and (not delta or gained > delta) then best, delta = name, gained end
        end
    end
    if best and runtime.TokenLedger[icon] ~= best then
        runtime.TokenLedger[icon] = best
        saveLedger()
        log("Token", "Learned: " .. best)
    end
end

-- Stump Snail targets the player across its field. A target flag is not
-- evidence that a distant token is inside the head's contact hitbox.
function API.TokenPickupThreat(position,healthFraction)
    local hazard=Config.DodgeMobs and API.AttackHazardAt(position)
    if hazard then return hazard.part end
    local action=runtime.LastAction
    local snail=action and action.kind=="Combat" and action.monster=="Stump Snail" and liveMonster("Stump Snail") or nil
    local threat=nearestThreat(position,healthFraction,snail)
    if threat then return threat end
    if snail then
        local body=snail:FindFirstChild("HumanoidRootPart") or snail.PrimaryPart
        if body then
            local predicted=body.Position+mobVelocity(snail,body)*0.35
            if not API.TabbyTokens.SafeNearSnail(flatDistance(position,body.Position),flatDistance(position,predicted),monsterProfile(snail).attackRadius) then return snail end
        end
    end
    return nil
end

function API.IsLootAvailable(token)
    if not token or not token.Parent or not token:IsA("BasePart") or token.Transparency>=0.99 then return false end
    local decal=token:FindFirstChild("FrontDecal")
    -- Claimed world treasures use 0.7 on both decals. Expiring drops fade only to 0.4.
    return decal and decal:IsA("Decal") and decal.Transparency<0.65 and token.Size.Magnitude>0.15 and token.CFrame.UpVector.Y>0.7
end
function API.LootMatches(job,token)
    if job.field then
        local zones=workspace:FindFirstChild("FlowerZones")
        local field=zones and zones:FindFirstChild(job.field)
        if not field then return false end
        local p=field.CFrame:PointToObjectSpace(token.Position)
        return math.abs(p.X)<=field.Size.X/2+6 and math.abs(p.Z)<=field.Size.Z/2+6 and math.abs(p.Y)<15
    end
    return job.anchor and flatDistance(token.Position,job.anchor)<=job.radius and math.abs(token.Position.Y-job.anchor.Y)<15
end
function API.QueueLoot(field,anchor,radius,source)
    return API.Loot:Add(field,anchor,radius,source)
end
local TOKEN_BATCH_MAX = 64
local TOKEN_BATCH_SECONDS = 14

-- A token must be reachable: inside the farm field when there is one, and
-- always within the chase radius of the character. Tokens already visited in
-- this sweep are skipped so a linger frame of the collected part is not grabbed
-- twice.
local function pickToken(field, position, ignore, anchor, anchorRadius, candidates)
    if not candidates then
        local folder=workspace:FindFirstChild("Collectibles")
        if not folder then return nil end
        candidates=folder:GetChildren()
    end
    local radius = Config.TokenPriority and Config.TokenChaseRadius or Config.TokenRadius
    if field then radius=math.max(radius,field.Size.Magnitude+20) end
    local radius2=radius*radius
    local token, bestScore
    API.Performance.tokenScans+=1
    API.Performance.tokenCandidates+=#candidates
    for _, v in ipairs(candidates) do
        if (not runtime.TabbyOnlyToken or runtime.TabbyOnlyToken==v) and not (ignore and ignore[v]) and not (API.Loot and API.Loot.confirmed[v])
            and (not runtime.ActiveLootJob or runtime.ActiveLootJob.targets[v] or API.TabbyTokens:Rank(tokenName(v))>0) and API.IsLootAvailable(v) then
            local pos=v.Position
            local delta=position-pos
            local d2=delta:Dot(delta)
            if d2<=radius2 and math.abs(delta.Y)<12 then
                if field then
                    local p=field.CFrame:PointToObjectSpace(pos)
                    if math.abs(p.X)>field.Size.X/2+6 or math.abs(p.Z)>field.Size.Z/2+6 or math.abs(p.Y)>=15 then continue end
                end
                local rarity=rarityOf(tokenName(v))
                if anchor and rarity<90 and flatDistance(pos,anchor)>(anchorRadius or 4) then continue end
                local urgency=v.Transparency>0.05 and 200 or 0
                local score=((Config.TokenPriority or API.TabbyTokens:Rank(tokenName(v))>0) and rarity*10 or 0)+urgency-math.sqrt(d2)
                if not bestScore or score>bestScore then token,bestScore=v,score end
            end
        end
    end
    return token, bestScore
end
API.SelectToken=pickToken

-- Monster kills, popped sprouts and event rewards drop their tokens in one
-- cluster. Visiting one token per call meant teleport, dwell, restore, wait 2 s,
-- next: a burst took half a minute of back and forth. One sweep visits the
-- whole cluster token after token and returns to the farm spot once at the end.
-- `field` limits the sweep to a farm zone; nil accepts any token near the
-- character (combat loot). Returns how many tokens were visited.
local function sweepTokens(field, generation, restore, timeBudget, anchor, anchorRadius, pickupSpeed, maxPickups)
    if not Config.AutoTokens then return 0 end
    local char, hum, root = character()
    local origin = root.CFrame
    local visited, visitedCount, attempts = {}, 0, {}
    local startedAt = os.clock()
    local tokenCandidates, candidatesAt = {}, -math.huge
    pickupSpeed=math.clamp(pickupSpeed or 1,1,1.7)
    local pickupDwell=math.max(0.08,math.min(Config.TokenDwell,0.22)/pickupSpeed)
    local walkMode = Config.TokenMode == "Walk"
    while visitedCount < (maxPickups or TOKEN_BATCH_MAX) and os.clock() - startedAt < (timeBudget or TOKEN_BATCH_SECONDS) do
        if not alive(generation) or hum.Health <= 0 then break end
        -- Return movement to the farm controller before the next pickup when
        -- healing or an enemy needs attention. Combat loot keeps its own policy.
        if field and (hum.Health < hum.MaxHealth * 0.55
            or (Config.DodgeMobs and API.TokenPickupThreat(root.Position, hum.Health / math.max(1, hum.MaxHealth)))) then break end
        if os.clock()-candidatesAt>=0.3 then
            local folder=workspace:FindFirstChild("Collectibles")
            tokenCandidates=folder and folder:GetChildren() or {}
            candidatesAt=os.clock()
        end
        local token = pickToken(field, root.Position, visited, anchor, anchorRadius, tokenCandidates)
        if not token then break end
        if Config.DodgeMobs and API.TokenPickupThreat(token.Position,hum.Health/math.max(1,hum.MaxHealth)) then
            visited[token]=true
            continue
        end
        attempts[token]=(attempts[token] or 0)+1
        local icon = tokenIcon(token)
        local beforeStats = Cache:Get()
        local beforeTotals = {}
        for name, value in pairs((beforeStats.Totals or {}).Collectibles or {}) do beforeTotals[name] = value end
        local beforeInventory={}
        for name,value in pairs(beforeStats.Eggs or {}) do beforeInventory[name]=value end
        local beforeCredits = ((beforeStats.Totals or {}).Collectibles or {}).All
        runtime.TokenVisits += 1
        runtime.TokenName = tokenName(token)
        if walkMode then
            hum:MoveTo(token.Position)
            local deadline = os.clock() + 3
            while alive(generation) and token.Parent and hum.Health > 0 and os.clock() < deadline do task.wait(0.1) end
        else
            -- Tokens bob in place, so one picked just inside the rim can be a stud
            -- outside by the time the body lands there. Clamp the hop into the
            -- field: the zone check that follows a token step fails otherwise.
            local stop = token.Position
            local ok, err = pcall(function()
                teleport(CFrame.new(stop + Vector3.new(0, 1.5, 0)) * origin.Rotation, generation,0.06)
                local untilTime = os.clock() + pickupDwell
                while alive(generation) and token.Parent and os.clock()<untilTime do
                    local total=(((Cache:Get() or {}).Totals or {}).Collectibles or {}).All
                    if type(total)=="number" and type(beforeCredits)=="number" and total>beforeCredits then break end
                    task.wait(0.02)
                end
            end)
            if not ok then
                if alive(generation) and player.Character == char and root.Parent and hum.Health > 0 then
                    root.CFrame = origin
                    root.AssemblyLinearVelocity = Vector3.zero
                    hum:MoveTo(origin.Position)
                end
                error(err)
            end
        end
        visitedCount += 1
        local confirmed=false
        if alive(generation) and type(beforeCredits) == "number" then
            local afterStats = Cache:Update()
            local afterCredits = ((afterStats.Totals or {}).Collectibles or {}).All
            if type(afterCredits) == "number" then
                local gained=math.max(0, afterCredits-beforeCredits)
                runtime.TokenCredits+=gained
                if API.TabbyTokens:Rank(tokenName(token))>0 then
                    confirmed=API.Loot and API.Loot.confirmed[token]==true
                elseif rarityOf(tokenName(token))>=90 then
                    confirmed=API.Policy.MaterialCredited(tokenName(token),beforeInventory,afterStats.Eggs)
                        or API.Policy.MaterialCredited(tokenName(token),beforeTotals,(afterStats.Totals or {}).Collectibles)
                else confirmed=gained>0 end
            end
            if Config.TokenPriority then learnToken(icon, beforeTotals, afterStats) end
        end
        if confirmed and API.Loot then API.Loot:Credit(token) end
        if API.Policy.RetryPickup(confirmed,API.IsLootAvailable(token),rarityOf(tokenName(token)),attempts[token]) then
            runtime.TokenRetries=(runtime.TokenRetries or 0)+1
            runtime.TokenPickupState="Retrying unconfirmed material"
            if not waitFor(0.08,generation) then break end
        else
            visited[token]=true
            if not confirmed and token.Parent then
                runtime.TokenUnverified=(runtime.TokenUnverified or 0)+1
                runtime.TokenPickupState="Pickup not confirmed"
            else runtime.TokenPickupState=confirmed and "Server counter increased" or "Token disappeared; credit unverified" end
        end
    end
    -- Only restore while this generation still owns movement, and only once
    -- after the whole sweep instead of after every token.
    if restore and not walkMode and visitedCount > 0 and alive(generation)
        and player.Character == char and root.Parent and hum.Health > 0
        and (not Config.DodgeMobs or not API.TokenPickupThreat(origin.Position,hum.Health/math.max(1,hum.MaxHealth))) then
        root.CFrame = origin
        root.AssemblyLinearVelocity = Vector3.zero
        hum:MoveTo(origin.Position)
    end
    return visitedCount
end

local function drainEventLoot(field,generation)
    if not Config.AutoTokens then return end
    local pending=runtime.PendingLoot
    if not pending or not pending.targets then
        pending=API.QueueLoot(field and field.Name,nil,nil,"Event rewards")
    end
    runtime.PendingLoot=pending
    runtime.ActiveLootJob=pending
    runtime.LootDrain=true
    local ok,problem=pcall(function()
        if (pending.retryAt or 0)>os.clock() then waitFor(0.2,generation) return end
        local started=os.clock()
        while alive(generation) and os.clock()-started<8 do
            local _,hum,root=character()
            if hum.Health<hum.MaxHealth*.55 then pending.retryAt=os.clock()+1 return end
            -- A threat in the previous field must not prevent travel to a safe reward pile.
            for token in pairs(pending.targets) do
                if API.IsLootAvailable(token) and (flatDistance(root.Position,token.Position)>120 or math.abs(root.Position.Y-token.Position.Y)>=12)
                    and (not Config.DodgeMobs or not nearestThreat(token.Position,hum.Health/math.max(1,hum.MaxHealth))) then
                    teleport(CFrame.new(token.Position+Vector3.new(0,1.5,0)),generation,0.08)
                    break
                end
            end
            local threat=Config.DodgeMobs and nearestThreat(root.Position,hum.Health/math.max(1,hum.MaxHealth))
            if threat then dodge(threat,zonePartAt(root.Position) or field,generation) pending.retryAt=os.clock()+0.3 return end
            if API.Loot:Complete(pending) then
                runtime.PendingLoot=nil
                log("Loot","Reward queue finished; no eligible captured drops remain")
                return
            end
            log("Loot","Collecting "..API.Loot:Remaining(pending).." remaining drops")
            local count=sweepTokens(field,generation,false,4,pending.field and nil or pending.anchor,pending.radius,1.7,128)
            if count==0 then
                API.Loot:Capture(pending)
                if API.Loot:Complete(pending) then runtime.PendingLoot=nil return end
                pending.retryAt=os.clock()+0.3
                return
            end
            if not waitFor(0.05,generation) then return end
        end
        -- Yield without dropping the job. The planner resumes the same captured drops.
        pending.retryAt=os.clock()+0.1
    end)
    runtime.LootDrain=false
    runtime.ActiveLootJob=nil
    if not ok then error(problem) end
end

local function collectToken(field, generation, anchor, anchorRadius)
    return sweepTokens(field, generation, false, 2, anchor, anchorRadius)
end

function API.CollectTabbyToken(field,generation)
    if not Config.AutoTokens or os.clock()<(runtime.TabbyScanAt or 0) then return false end
    runtime.TabbyScanAt=os.clock()+0.15
    local _,hum,root=character()
    if hum.Health<hum.MaxHealth*Config.FleeHealth then return false end
    local folder=workspace:FindFirstChild("Collectibles")
    if not folder then return false end
    local candidates={}
    for _,token in ipairs(folder:GetChildren()) do
        if API.IsLootAvailable(token) and API.TabbyTokens:Rank(tokenName(token))>0 then candidates[#candidates+1]=token end
    end
    local chosen=pickToken(field,root.Position,nil,nil,nil,candidates)
    if not chosen then runtime.TabbyPickupState="No identified Tabby token in range" return false end
    if Config.DodgeMobs and API.TokenPickupThreat(chosen.Position,hum.Health/math.max(1,hum.MaxHealth)) then
        runtime.TabbyPickupState="Waiting: Tabby token inside enemy reach"
        return false
    end
    runtime.TabbyPickupState="Collecting "..tostring(tokenName(chosen))
    -- Limit this pass to the Tabby token; keep reward-queue membership intact.
    local previous=runtime.TabbyOnlyToken
    runtime.TabbyOnlyToken=chosen
    local ok,result=pcall(sweepTokens,field,generation,true,0.6,nil,nil,1.7,1)
    runtime.TabbyOnlyToken=previous
    if not ok then runtime.TabbyPickupState="Pickup failed: "..tostring(result)
    elseif result==0 then runtime.TabbyPickupState="Pickup deferred; will retry" end
    return ok and result>0
end

local function recover(generation)
    if Config.AutoConvert and API.Policy.ShouldConvert(player.CoreStats.Pollen.Value,player.CoreStats.Capacity.Value,Config.ConvertAt,false) then
        if not convert(generation) then
            local hive = hiveRef(2)
            if not hive then
                log("Recover", "Hive unavailable; waiting for respawn")
                return false
            end
            teleport(hive.SpawnPos.Value, generation)
        end
    else
        local hive = hiveRef(3)
        if not hive then
            log("Recover", "Hive unavailable; waiting for respawn")
            return false
        end
        teleport(hive.SpawnPos.Value, generation)
    end
    log("Recover", "Waiting for health recovery before leaving")
    -- Hive regen runs about 1 HP per second (41 -> 99 took 57 s measured), so
    -- the 45 s deadline timed out on a normal heal and threw. Wait the full bar.
    local deadline = os.clock() + 130
    while alive(generation) and os.clock() < deadline do
        local _, hum = character()
        if hum.Health >= hum.MaxHealth * 0.85 then return true end
        if not waitFor(0.5, generation) then return false end
    end
    if not alive(generation) then return false end
    log("Recover", "Health is not recovering at the hive; retrying")
    return false
end

-- A sprint lap must cover the whole parcel, not orbit one patch: the flowers
-- under the collector deplete and the spot stops paying. The route is a
-- serpentine grid in field space, one waypoint per hop, rotated after each lap.
-- FIELD_ROUTES_BEGIN
API.FieldRoutes=assert(loadstring([=[-- Flower-aware serpentine routing, adapted from deepseek project jb/kaitun.
-- Coordinates and row ordering use field space, including rotated fields.
local Routes = {}

function Routes.Build(field, spacing, positions)
    local step = math.clamp(spacing or 24, 8, 64)
    local half = field.Size / 2
    local buckets = {}
    for _, world in ipairs(positions) do
        local p = field.CFrame:PointToObjectSpace(world)
        if math.abs(p.X) <= half.X - 1 and math.abs(p.Z) <= half.Z - 1
            and math.abs(p.Y) <= math.max(20, half.Y + 10) then
            local row = math.floor((p.Z + half.Z) / step)
            local col = math.floor((p.X + half.X) / step)
            local key = row .. ":" .. col
            local x = math.min(half.X - 1, -half.X + (col + 0.5) * step)
            local z = math.min(half.Z - 1, -half.Z + (row + 0.5) * step)
            local score = (p.X - x)^2 + (p.Z - z)^2
            local old = buckets[key]
            if not old or score < old.score or (score == old.score
                and (p.X < old.p.X or (p.X == old.p.X and p.Z < old.p.Z))) then
                buckets[key] = {row=row, col=col, p=p, score=score}
            end
        end
    end
    local sorted = {}
    for _, entry in pairs(buckets) do table.insert(sorted, entry) end
    table.sort(sorted, function(a,b)
        if a.row ~= b.row then return a.row < b.row end
        return a.col < b.col
    end)
    local points = {}
    local first, reverse = 1, false
    while first <= #sorted do
        local last = first
        while last < #sorted and sorted[last+1].row == sorted[first].row do last += 1 end
        for i = first,last do
            local entry = sorted[reverse and (last - (i-first)) or i]
            table.insert(points, Vector3.new(entry.p.X,0,entry.p.Z))
        end
        reverse = not reverse
        first = last + 1
    end
    return points
end

function Routes.Read(field, spacing)
    local folder = workspace:FindFirstChild("Flowers")
    if not folder then return {} end
    local positions = {}
    for _, flower in ipairs(folder:GetChildren()) do
        if flower:IsA("BasePart") then table.insert(positions, flower.Position) end
    end
    return Routes.Build(field, spacing, positions)
end

return Routes
]=], 'Field-Routes'))()
-- FIELD_ROUTES_END
function API.RefreshFieldRoutes()
    runtime.Route = nil
end
local function routePoints(field, spacing)
    if Config.FlowerRoutes then
        local points = API.FieldRoutes.Read(field, spacing)
        if #points >= 4 then
            runtime.RouteSource = "Flowers"
            return points
        end
    end
    runtime.RouteSource = "Grid fallback"
    local halfX = math.max(4, field.Size.X / 2 - 4)
    local halfZ = math.max(4, field.Size.Z / 2 - 4)
    local step = math.clamp(spacing or 24, 8, 64)
    local cols = math.max(1, math.floor((halfX * 2) / step))
    local rows = math.max(1, math.floor((halfZ * 2) / step))
    local points = {}
    for row = 0, rows do
        local z = -halfZ + (row / rows) * halfZ * 2
        for col = 0, cols do
            local along = row % 2 == 0 and col or (cols - col)
            local x = -halfX + (along / cols) * halfX * 2
            table.insert(points, Vector3.new(x, 0, z))
        end
    end
    return points
end

-- The collector only pays on its own cooldown, so nothing else may sit between
-- two swings: this loop owns the click for the whole farm slice while the main
-- loop moves and chases tokens. Tokens are inside the field, so clicking from a
-- token spot still counts.
local function clickLoop(generation, sliceId)
    while alive(generation) and runtime.FarmSliceId == sliceId do
        API.Performance.clickPolls+=1
        if Config.AutoClick then pcall(API.ClickOnce) end
        local ok,cooldown=pcall(Collector.GetCooldownNow)
        task.wait(ok and type(cooldown)=="number" and math.clamp(cooldown,0.05,0.25) or 0.1)
    end
end

-- Session ledger: sample pollen and honey on every step so gains made while
-- chasing tokens or walking back to the hive still count. A drop means the
-- backpack was converted or the honey was spent, so the baseline just resets.
local function sampleSession()
    local session = runtime.Session
    if not session then return end
    local core = player.CoreStats
    if not core then return end
    local pollen = core.Pollen.Value
    local lastPollen = session.lastPollen or pollen
    if pollen > lastPollen then session.earnedPollen += pollen - lastPollen end
    session.lastPollen = pollen
    local honey = core.Honey.Value
    local lastHoney = session.lastHoney or honey
    if honey > lastHoney then session.earnedHoney += honey - lastHoney end
    session.lastHoney = honey
end

local function farmSlice(action, generation)
    local field = fieldPart(action.field)
    local _, _, root = character()
    if not inside(field, root.Position) then
        teleport(field.CFrame + Vector3.new(0, field.Size.Y / 2 + 3, 0), generation)
    end
    local sprinklerAnchor=action.eventKind=="Puffshroom" and eventBody(action.eventTarget,action.eventKind) or nil
    if action.eventKind~="Puffshroom" or sprinklerAnchor then
        API.SprinklerController:Ensure(field,generation,sprinklerAnchor)
    end
    if not alive(generation) then return end
    local core = player.CoreStats
    local observation = runtime.FarmObservation
    if not observation or observation.field ~= action.field then
        observation = { field = action.field, pollen = core.Pollen.Value, honey = core.Honey.Value, at = os.clock() }
        runtime.FarmObservation = observation
    end
    local endAt = os.clock() + Config.FarmSlice
    local nextToken, nextScan, nextMove, nextEventScan, nextBossScan, nextBoostScan = 0, 0, 0, 0, 0, 0
    runtime.FarmSliceId += 1
    local sliceId = runtime.FarmSliceId
    task.spawn(function() clickLoop(generation, sliceId) end)
    while alive(generation) and os.clock() < endAt do
        local _, currentHumanoid, currentRoot = character()
        local now = os.clock()
        -- A sprout farm must not bail for Mondo Chick: the planner ranks the
        -- sprout ahead of bosses, so bailing here would livelock the session.
        if Config.AutoBosses and Config.AutoCombat and now>=nextBossScan then
            nextBossScan=now+0.5
            local mondo=liveMonster("Mondo Chick")
            if not action.sprout and mondo and (not API.BossPolicy.lock or API.BossPolicy.lock=="Mondo Chick") and API.BossPolicy:Ready("Mondo Chick") and API.CheckBossLevel("Mondo Chick",Cache:Get(),mondo) then return end
        end
        if now>=nextBoostScan then
            nextBoostScan=now+1
            local boosted=API.BoostFarmAction(runtime.LastSnapshot or {})
            if action.boost and (not boosted or boosted.field~=action.field) then return end
            if not action.boost and boosted and boosted.field~=action.field then return end
        end
        if not action.boost and not action.sprout and Config.AutoEvents and now >= nextEventScan and now >= runtime.EventResumeAt then
            nextEventScan = now + 0.5
            local candidates = scanEvents(runtime.LastSnapshot or {})
            local urgent = candidates[1]
            local current
            for _, candidate in ipairs(candidates) do
                if candidate.target==action.eventTarget then current=candidate break end
            end
            if urgent and urgent.target~=action.eventTarget and eventPreempts(current,urgent) then return end
        end
        if action.eventTarget then
            if runtime.EventWorkSince and now-runtime.EventWorkSince>=Config.EventWorkBudget then return end
            if not Config.AutoEvents or not eventBody(action.eventTarget, action.eventKind) then
                if Config.AutoTokens then drainEventLoot(field,generation) end
                releaseEvent("Event disappeared; collecting nearby loot and resuming guide")
                return
            end
            if eventTimedOut(action.eventKind,now-runtime.EventSince) then
                releaseEvent("Event time limit reached; resuming guide")
                return
            end
        end
        if currentHumanoid.Health < currentHumanoid.MaxHealth * Config.FleeHealth then
            API.MarkFieldUnsafe(action.field,"Health dropped below safe level")
            recover(generation)
            return
        end
        if core.Capacity.Value <= 0 or core.Pollen.Value >= core.Capacity.Value * Config.ConvertAt then return end

        -- Only real threats move us: a bug that is close, chasing, or already
        -- landing hits. Everything else keeps the collector on the flowers.
        if Config.DodgeMobs then
            if now >= nextScan then
                nextScan = now + 0.08
                local fraction = currentHumanoid.Health / math.max(1, currentHumanoid.MaxHealth)
                local mob, distance = nearestThreat(currentRoot.Position, fraction)
                runtime.ThreatMob, runtime.ThreatDistance = mob, distance
                runtime.ThreatName = mob and mobName(mob) or nil
            end
            local mob, distance = runtime.ThreatMob, runtime.ThreatDistance
            if mob and mob.Parent and distance and now - (runtime.LastDodgeAt or 0) >= Config.DodgeCooldown then
                runtime.Evasion = runtime.Evasion or {field=action.field,count=0,at=now,since=now}
                if runtime.Evasion.field~=action.field or now-runtime.Evasion.at>10 then
                    runtime.Evasion={field=action.field,count=0,at=now,since=now}
                end
                runtime.Evasion.count+=1 runtime.Evasion.at=now
                if runtime.Evasion.count>=Config.DodgePerSlice and now-(runtime.Evasion.since or now)>=8 then
                    API.MarkFieldUnsafe(action.field,"Repeated evasion: "..tostring(runtime.ThreatName))
                    recover(generation)
                    return
                end
                if not dodge(mob, field, generation) then
                    if alive(generation) then recover(generation) end
                    return
                end
                if not waitFor(0.04, generation) then return end
                continue
            end
            if mob and mob.Parent and distance then
                if not waitFor(0.04,generation) then return end
                continue
            end
        end

        if action.goo then API.QuestSupport:UseGoo(generation) end
        if now >= nextToken and action.eventKind ~= "Meteor" then
            local puffBody=action.eventKind=="Puffshroom" and eventBody(action.eventTarget,action.eventKind)
            -- Loot gets a full-field pass even while the puff orbit stays 10 studs out.
            collectToken(field,generation)
            nextToken = os.clock() + Config.TokenScanInterval
        end
        observation = runtime.FarmObservation
        if core.Pollen.Value>observation.pollen or core.Honey.Value>(observation.honey or core.Honey.Value) then
            sampleSession()
            observation.at=os.clock()
            runtime.LastVerifiedGain=os.clock()
        end
        observation.pollen,observation.honey=core.Pollen.Value,core.Honey.Value
        assert(os.clock() - observation.at < Config.FarmStallSeconds, "No verified pollen progress")
        local _, hum, r = character()
        if not inside(field, r.Position) then
            -- A token grabbed at the rim or a knockback can carry the body a
            -- stud past the zone line. Step back in; do not fail the slice.
            local back = clampInside(field, r.Position)
            hopTo(r, Vector3.new(back.X, r.Position.Y, back.Z))
            if not waitFor(0.12, generation) then return end
        end

        -- A sprout in this field wins the route: keep collecting around it until
        -- the pollen grows it and it pops. Its drops are picked up as tokens.
        -- A sprout that popped since the last slice leaves its reward pile where
        -- it stood; settle queues that pile even when this slice ended early.
        if runtime.LastSprout and not runtime.LastSprout.Parent then
            local poppedField = runtime.LastSproutField
            settleSproutEnd()
            if poppedField == action.field and Config.AutoTokens then
                drainEventLoot(field,generation)
            end
        end
        local sprout, sproutBodyPart
        if Config.AutoSprouts then
            sprout, sproutBodyPart = fieldSprout(field, r.Position)
            runtime.SproutName = sprout and sprout.Name or nil
            if sprout then
                if runtime.LastSprout ~= sprout then
                    runtime.LastSprout = sprout
                    runtime.LastSproutField = action.field
                    runtime.LastSproutPos = sproutBodyPart and sproutBodyPart.Position or sprout.Position
                    runtime.LastSproutName = sprout.Name
                    runtime.LastSproutFarmStartedAt = os.clock()
                    log("Sprout", "Working on " .. sprout.Name)
                end
                if sproutFarmExpired() then
                    -- One sprout gets a fixed work window. At the limit it is
                    -- left in place so a sprout that will not pop cannot hold
                    -- the session forever; other work resumes on the next plan.
                    runtime.IgnoredSprouts[sprout] = true
                    runtime.SproutsAbandoned += 1
                    runtime.LastSproutFarmAt = os.clock()
                    runtime.LastSprout = nil
                    runtime.LastSproutField = nil
                    runtime.LastSproutPos = nil
                    runtime.LastSproutName = nil
                    runtime.LastSproutFarmStartedAt = nil
                    runtime.SproutName = nil
                    log("Sprout", "Farm limit of " .. Config.SproutMaxFarmSeconds .. " s reached; leaving " .. sprout.Name)
                    sprout, sproutBodyPart = nil, nil
                else
                    runtime.LastSproutFarmAt = os.clock()
                end
            end
        end
        local activeBody = action.eventTarget and eventBody(action.eventTarget, action.eventKind)
        local center = activeBody and activeBody.Position or (sproutBodyPart and sproutBodyPart.Position or field.Position)
        local reachX = math.min(Config.SproutRadius, field.Size.X / 3)
        local reachZ = math.min(Config.SproutRadius, field.Size.Z / 3)

        -- Sprouts use a dense full-field sweep to avoid exhausting one patch.
        -- Other event targets keep their event-specific approach or orbit.
        local approach = eventApproachPoint(action.eventKind,activeBody,field)
        local materialLeaf = action.material and not activeBody and not sproutBodyPart and Materials:LeafTarget(field,r.Position)
        if materialLeaf then
            -- Collect on the leaf's actual flower; walking through it alone does not harvest it.
            local dest=clampInside(field,materialLeaf.Position)
            local floorY=field.Position.Y+field.Size.Y/2+3
            if os.clock()>=nextMove then
                nextMove=os.clock()+0.25
                hum:MoveTo(Vector3.new(dest.X,floorY,dest.Z))
                if Config.Sprint and flatDistance(r.Position,dest)>3 then hopTo(r,Vector3.new(dest.X,floorY,dest.Z)) end
            end
        elseif approach then
            -- Puffshroom pollen must be collected beside its stem, in either movement mode.
            local stopDistance=action.eventKind=="Puffshroom" and 0.5 or 2
            if action.eventKind=="Puffshroom" then
                local angle=os.clock()*1.2
                local offset=Vector3.new(math.cos(angle)*10,0,math.sin(angle)*10)
                approach=clampInside(field,approach+offset,0.5)
            end
            if os.clock() >= nextMove then
                nextMove = os.clock() + 0.15
                if flatDistance(r.Position,approach) > stopDistance then
                    hum:MoveTo(approach)
                    if Config.Sprint then hopTo(r,approach) end
                end
            end
        elseif Config.Sprint then
            if os.clock() >= nextMove then
                nextMove = os.clock() + Config.SprintInterval
                if activeBody and action.eventKind ~= "Sprout" then
                    local angle = os.clock() * 1.6
                    local orbit = Vector3.new(math.sin(angle) * reachX, 0, math.cos(angle) * reachZ)
                    local destination = clampInside(field, center + orbit)
                    hopTo(r, Vector3.new(destination.X, r.Position.Y, destination.Z))
                else
                    local route = runtime.Route
                    local spacing = sprout and 12 or Config.SprintHop
                    if not route or route.field ~= action.field or route.spacing ~= spacing or route.size ~= field.Size then
                        route = { field = action.field, spacing = spacing, size = field.Size, points = routePoints(field, spacing), index = 0 }
                        runtime.Route = route
                    end
                    route.index += 1
                    if route.index > #route.points then
                        route.index = 1
                        runtime.RouteLaps += 1
                        local first = table.remove(route.points, 1)
                        table.insert(route.points, first)
                    end
                    local world = field.CFrame * CFrame.new(route.points[route.index])
                    hopTo(r, Vector3.new(world.X, r.Position.Y, world.Z))
                end
            end
        else
            -- Walk mode takes the same parcel route at walking speed.
            local route = runtime.Route
            local spacing = sprout and 12 or 16
            if not route or route.field ~= action.field or route.spacing ~= spacing or route.size ~= field.Size then
                route = { field = action.field, spacing = spacing, size = field.Size, points = routePoints(field, spacing), index = 0 }
                runtime.Route = route
            end
            if os.clock() >= nextMove then
                nextMove = os.clock() + 1.2
                route.index += 1
                if route.index > #route.points then route.index = 1 end
                local world = field.CFrame * CFrame.new(route.points[route.index])
                hum:MoveTo(Vector3.new(world.X, world.Y + 3, world.Z))
            end
        end
        if not waitFor(0.08, generation) then return end
    end
end

-- Retire the slice's click worker on every exit, including conversion,
-- recovery, stop and errors. Generation checks protect replacement sessions.
local function farm(action, generation)
    local ok, problem = xpcall(function() farmSlice(action, generation) end, function(e) return tostring(e) end)
    if runtime.Generation == generation then runtime.FarmSliceId += 1 end
    if not ok then error(problem, 0) end
end

local function feed(action, generation)
    -- Never feed treats over an uncollected sprout pile: settle it first so the
    -- next plan drains the loot before any hive trip.
    if settleSproutEnd() then return end
    local snap = readSnapshot(true)
    local cell = action.cell or snap.cells[1]
    assert(cell and action.amount and action.amount > 0, "No eligible bee/treat amount")
    local item=action.item or "Treat"
    local foods={Treat=true,SunflowerSeed=true,Blueberry=true,Strawberry=true,Pineapple=true}
    assert(foods[item],"Unsupported quest food")
    local beforeStats=Cache:Update()
    local amount=math.min(action.amount,(beforeStats.Eggs or {})[item] or 0)
    if item=="Treat" then amount=math.min(amount,Config.TreatBudget-runtime.TreatsSpent) end
    if action.quest then
        local remaining=0
        for _,q in ipairs(snap.quests) do
            if q.name==action.quest then for _,o in ipairs(q.tasks) do
                if o.kind=="Use Items" and o.item==item and not o.done then remaining=math.max(remaining,math.ceil(o.goal-o.current)) end
            end end
        end
        amount=math.min(amount,remaining)
    end
    if amount<=0 then return end
    local hive=ownHive()
    teleport(hive.SpawnPos.Value,generation)
    local before=(Cache:Update().Eggs or {})[item] or 0
    Events.ClientCall("ConstructHiveCellFromEgg",cell.x,cell.y,item,amount,false)
    waitFor(.5,generation)
    local after=Cache:Update()
    local spent=before-((after.Eggs or {})[item] or 0)
    assert(spent>0 and spent<=amount,"Feeding inventory change not verified")
    if item=="Treat" then runtime.TreatsSpent+=spent end
    if action.quest then
        local fresh=readSnapshot(true)
        log("FeedTreats","Fed "..tostring(spent).." "..item.." for "..action.quest)
    end
end

-- Purchases go straight through the same RPC the shop window fires. Ownership
-- is re-read from the stat cache afterwards: a server that says yes but never
-- credits the item is a bug we catch here, not a silent honey leak.
local function buyGear(action, generation)
    assert(action.name and action.category and action.type, "Gear purchase without at pack")
    local before = Cache:Update()
    if action.category == "Eggs" and action.type:find("Planter", 1, true) then
        local allowed = guidePlanterSummary(before, gearSummary(before))
        if not allowed or allowed.type ~= action.type then return end
    end
    if action.category == "HiveSlot" and (before.UnlockedCells or 0) >= action.target then return end
    local beforeSlots = before.UnlockedCells or 0
    local pack = { Category = action.category, Type = action.type, Amount = 1 }
    local affordable, detail = canAfford(pack, Cache:Update())
    assert(affordable, "Gear purchase blocked: " .. tostring(detail))
    local ok, result = pcall(function() return Events.ClientCall("ItemPackageEvent", "Purchase", pack) end)
    assert(ok, "Purchase call failed: " .. tostring(result))
    assert(result == true, "Purchase rejected: " .. tostring(result))
    local credited = false
    for _ = 1, 3 do
        waitFor(0.4, generation)
        local after = Cache:Update()
        local has = action.category == "HiveSlot" and (after.UnlockedCells or 0) > beforeSlots
            or (action.category ~= "HiveSlot" and guideOwned(after, {category=action.category, type=action.type}))
        if has then credited = true break end
    end
    if not credited then
        runtime.GearAttempts[action.name] = (runtime.GearAttempts[action.name] or 0) + 1
        error("Purchase not credited: " .. action.name)
    end
    runtime.GearAttempts[action.name] = nil
    runtime.GearBought += 1
    runtime.GearLast = action.name
end

local function craft(action,generation)
    runtime.CraftRetryAt=os.clock()+15
    local stats=Cache:Update()
    if action.kind=="CraftCollect" then
        local expected=craftSummary(stats,gearSummary(stats))
        if not expected or expected.kind~="CraftCollect" or expected.recipe~=action.recipe then return end
        local before=((stats.Eggs or {})[action.recipe] or 0)
        Events.ClientCall("BlenderCommand","StopOrder")
        for _=1,8 do
            if not waitFor(0.25,generation) then return end
            local after=Cache:Update()
            if ((after.Eggs or {})[action.recipe] or 0)>before then
                Cache:Set("BlenderState",nil)
                runtime.CraftsCollected+=1
                runtime.CraftMessage="Collected: " .. action.recipe
                return
            end
        end
        runtime.CraftMessage="Blender collection not verified; retry later"
        return
    end
    if stats.BlenderState then return end
    local nextAction
    if action.questCraft then
        local retry=runtime.CraftRetryAt runtime.CraftRetryAt=0
        nextAction=API.QuestSupport:CraftAction(stats,runtime.LastSnapshot)
        runtime.CraftRetryAt=retry
    else nextAction=craftSummary(stats,gearSummary(stats),true) end
    if not nextAction or nextAction.kind~="CraftStart" or nextAction.recipe~=action.recipe then return end
    local recipe=BlenderRecipes.Get(action.recipe)
    local allowed,policyReason=recipePolicy(recipe)
    assert(allowed,policyReason)
    assert(not budgetShort(recipe.Ingredients,stats),"Craft ingredients reserved or missing")
    local state=Events.ClientCall("BlenderCommand","PlaceOrder",{Recipe=action.recipe,Count=1})
    if type(state)=="table" and state.Recipe==action.recipe then
        Cache:Set("BlenderState",state)
        runtime.CraftsStarted+=1
        if action.questCraft then API.QuestSupport.crafts+=1 end
        runtime.CraftMessage="Blending: " .. action.recipe
    else
        runtime.CraftMessage="Blender rejected order; check access and recipe requirements"
    end
end

-- The guide's first slide is a code list. The server rejects duplicates, so the
-- whole list goes in once and the run continues; already-claimed codes cost nothing.
local function redeemCodes(generation)
    runtime.CodesDone = true
    if not Config.AutoCodes then return end
    local claimed = {}
    for _, code in pairs((Cache:Update().Codes or {})) do claimed[tostring(code):lower()] = true end
    for _, code in ipairs(GUIDE.codes) do
        if not claimed[code:lower()] then
            runtime.CodesTried += 1
            pcall(function() Events.ClientCall("PromoCodeEvent", code) end)
            if not waitFor(0.5, generation) then return end
        end
    end
    local after = Cache:Update().Codes or {}
    local accepted = 0
    for _ in pairs(after) do accepted += 1 end
    runtime.CodesAccepted = accepted
end

local function buyTreats(action, generation)
    local amount = math.clamp(math.floor(action.amount or Config.TreatBuyAmount), 1, 1000)
    local before = ((Cache:Update().Eggs or {}).Treat) or 0
    local ok, result = pcall(function()
        return Events.ClientCall("ItemPackageEvent", "Purchase", { Category = "Eggs", Type = "Treat", Amount = amount })
    end)
    assert(ok, "Treat purchase failed: " .. tostring(result))
    assert(result == true, "Treat purchase rejected: " .. tostring(result))
    waitFor(0.6, generation)
    local after = ((Cache:Update().Eggs or {}).Treat) or 0
    assert(after > before, "Purchased treats did not arrive")
    runtime.TreatsBought += after - before
    runtime.TreatBuys += 1
end

-- Eggs hatch straight from the stat cache call the hive GUI uses; no menu and no
-- walk required, the server only checks the cell is unlocked and empty. Every
-- purchase and every hatch is re-read from the cache before it counts.
local function hatchEgg(action, generation)
    local eggType = action.eggType
    assert(eggType, "Hatch without egg type")
    if API.ItemPolicy.IsSavedEgg(eggType) then log("Protected","Saved egg: "..eggType) return false end
    local stats = Cache:Update()
    local free = hiveFreeCells(stats)
    assert(#free > 0, "No free hive cell")
    if action.buy then
        local cost = eggTicketCost(eggType)
        local owned = ((stats.Eggs or {})[eggType]) or 0
        local tickets = ((stats.Eggs or {}).Ticket) or 0
        assert(cost > 0 and tickets - Config.EggTicketReserve >= cost, "Tickets not covered")
        local ok, result = pcall(function()
            return Events.ClientCall("ItemPackageEvent", "Purchase", { Category = "Eggs", Type = eggType, Amount = 1 })
        end)
        assert(ok, "Egg purchase failed: " .. tostring(result))
        assert(result == true, "Egg purchase rejected: " .. tostring(result))
        local credited = false
        for _ = 1, 4 do
            waitFor(0.35, generation)
            if (((Cache:Update().Eggs or {})[eggType]) or 0) > owned then credited = true break end
        end
        assert(credited, "Purchased egg did not arrive")
        runtime.EggBuys += 1
        stats = Cache:Update()
    end
    local eggsOwned = ((stats.Eggs or {})[eggType]) or 0
    assert(eggsOwned > 0, "No " .. eggType .. " egg in inventory")
    local beesBefore = #countBees(stats)
    local placed = false
    for i = 1, math.min(#free, 6) do
        local cell = free[i]
        pcall(function() Events.ClientCall("ConstructHiveCellFromEgg", cell.x, cell.y, eggType, 1, false) end)
        waitFor(0.35, generation)
        local after = Cache:Update()
        if #countBees(after) > beesBefore then placed = true break end
        if (((after.Eggs or {})[eggType]) or 0) < eggsOwned then break end
    end
    if not placed then
        runtime.EggBackoff = os.clock() + 120
        error("Hatch not acknowledged (" .. eggType .. ")")
    end
    runtime.EggsHatched += 1
    runtime.EggLast = eggType
    runtime.EggBackoff = 0
    log("EGG", eggType .. " hatched; bees " .. tostring(beesBefore + 1))
end

------------------------------------------------------------------ memory match

-- The MinigameGui object owns the live board: RevealedTiles, MatchedTiles,
-- Chances and LastSelectedIndex are the same fields the normal tile callbacks
-- update. Read them directly instead of scraping the rendered grid.
local function countKeys(map)
    local count = 0
    for _ in pairs(map or {}) do count += 1 end
    return count
end

-- AUTO_SPRINKLER_BEGIN
API.SprinklerFactory=assert(loadstring([=[-- Place the equipped, owned sprinklers through the normal client activation.
return function(d,previous)
    local S={state=previous or {slots={},status="Ready",retryAt=0}}
    function S:Positions(field,count,anchorPosition)
        if anchorPosition then
            local anchor=field.CFrame:PointToObjectSpace(anchorPosition)
            local halfX=math.max(0,field.Size.X/2-3)
            local halfZ=math.max(0,field.Size.Z/2-3)
            local radius=math.min(count==4 and 7 or 6,halfX*0.8,halfZ*0.8)
            local offsets={}
            if count==1 then offsets={{0,-math.min(3,radius)}}
            elseif count==2 then
                offsets=field.Size.X>=field.Size.Z and {{-radius,0},{radius,0}} or {{0,-radius},{0,radius}}
            else
                for i=1,count do
                    local angle=-math.pi/2+(i-1)*2*math.pi/count
                    if count==4 then angle+=math.pi/4 end
                    offsets[#offsets+1]={math.cos(angle)*radius,math.sin(angle)*radius}
                end
            end
            local extentX,extentZ=0,0
            for _,offset in ipairs(offsets) do
                extentX=math.max(extentX,math.abs(offset[1]))
                extentZ=math.max(extentZ,math.abs(offset[2]))
            end
            -- Translate the entire cluster inward at field edges; do not collapse sites together.
            local centerX=math.clamp(anchor.X,-halfX+extentX,halfX-extentX)
            local centerZ=math.clamp(anchor.Z,-halfZ+extentZ,halfZ-extentZ)
            local result={}
            for _,offset in ipairs(offsets) do
                result[#result+1]=field.CFrame:PointToWorldSpace(Vector3.new(centerX+offset[1],field.Size.Y/2+3,centerZ+offset[2]))
            end
            return result
        end
        local patterns={
            [1]={{0,0}},
            [2]=field.Size.X>=field.Size.Z and {{-0.45,0},{0.45,0}} or {{0,-0.45},{0,0.45}},
            [3]={{-0.45,-0.4},{0.45,-0.4},{0,0.45}},
            [4]={{-0.45,-0.45},{0.45,-0.45},{0.45,0.45},{-0.45,0.45}},
        }
        local result={}
        local halfX=math.max(0,field.Size.X/2-5)
        local halfZ=math.max(0,field.Size.Z/2-5)
        for _,offset in ipairs(patterns[count] or patterns[1]) do
            result[#result+1]=field.CFrame:PointToWorldSpace(Vector3.new(offset[1]*halfX,field.Size.Y/2+3,offset[2]*halfZ))
        end
        return result
    end
    function S:Placed()
        local count=0
        for _,model in pairs(self.state.slots) do if model.Parent then count+=1 end end
        return count
    end
    function S:Status()
        return {field=self.state.field,name=self.state.name,placed=self:Placed(),
            total=self.state.total or 0,status=self.state.status,mode=self.state.anchor and "Puffshroom" or "Field"}
    end
    function S:Ensure(field,generation,anchor)
        if not d.config.AutoSprinkler or not d.alive(generation) then return end
        if anchor and (not anchor.Parent or anchor.Transparency>=0.99) then return end
        local stats=d.cache:Get()
        local name=stats.EquippedSprinkler
        local definition=name and (d.definitions or require(d.rs.Sprinklers)).Get(name)
        if not definition then self.state.status="No sprinkler equipped" return end
        local moved=anchor and self.state.anchorPosition and Vector3.new(anchor.Position.X-self.state.anchorPosition.X,0,anchor.Position.Z-self.state.anchorPosition.Z).Magnitude>8
        if self.state.field~=field.Name or self.state.name~=name or self.state.zone~=field or self.state.anchor~=anchor or moved then
            self.state={field=field.Name,name=name,zone=field,anchor=anchor,anchorPosition=anchor and anchor.Position,
                total=definition.Count,slots={},status="Preparing",retryAt=0}
        end
        local state=self.state
        if os.clock()<state.retryAt then return end
        if self:Placed()>=definition.Count then state.status="Placed" return end
        local _,hum,root=d.character()
        if hum.Health<hum.MaxHealth*d.config.FleeHealth or not d.safe(root.Position) then
            state.status="Waiting for safe ground" state.retryAt=os.clock()+3 return
        end
        local folder=d.gadgets or workspace:FindFirstChild("Gadgets")
        if not folder then state.status="Waiting for Gadgets" state.retryAt=os.clock()+5 return end
        local active=d.builder or require(d.rs.PlayerActives).Get("Sprinkler Builder")
        if not active then state.status="Sprinkler Builder unavailable" state.retryAt=os.clock()+30 return end
        local origin=root.CFrame
        local previousAutoJump=hum.AutoJumpEnabled
        hum.AutoJumpEnabled=false
        hum.Jump=false
        local ok,problem=pcall(function()
            for index,position in ipairs(self:Positions(field,definition.Count,anchor and anchor.Position)) do
                if not d.alive(generation) then return end
                if anchor and (not anchor.Parent or anchor.Transparency>=0.99) then state.status="Puffshroom ended; returning to loot" return end
                if not state.slots[index] or not state.slots[index].Parent then
                    if not d.safe(position) then state.status="Placement spot is unsafe" state.retryAt=os.clock()+3 return end
                    local cooldownDeadline=os.clock()+3
                    while not active:CanActivate() do
                        if not d.alive(generation) or os.clock()>=cooldownDeadline then state.status="Waiting for builder cooldown" return end
                        d.wait(0.1,generation)
                    end
                    d.teleport(CFrame.new(position)*origin.Rotation,generation,0.25)
                    if not d.wait(0.25,generation) then return end
                    local before={}
                    for _,model in ipairs(folder:GetChildren()) do before[model]=true end
                    state.status="Placing "..index.."/"..definition.Count
                    active:ClientActivate()
                    local deadline=os.clock()+3
                    local found
                    repeat
                        for _,model in ipairs(folder:GetChildren()) do
                            local base=model:FindFirstChild("Base") or (model:IsA("Model") and model.PrimaryPart)
                            if not before[model] and model.Name==name and base and (base.Position-position).Magnitude<9 then found=model break end
                        end
                        if found or not d.alive(generation) then break end
                        d.wait(0.1,generation)
                    until os.clock()>=deadline
                    if not found then state.status="Placement not confirmed; retry later" state.retryAt=os.clock()+15 return end
                    state.slots[index]=found
                end
            end
            state.status="Placed"
        end)
        if hum.Parent then hum.AutoJumpEnabled=previousAutoJump hum.Jump=false end
        if d.alive(generation) and root.Parent and self:Placed()>0 then
            -- Return control to the farm near the field's original entry point.
            pcall(d.teleport,origin,generation,0.12)
        end
        if not ok then state.status="Sprinkler retry: "..tostring(problem) state.retryAt=os.clock()+15 end
    end
    return S
end
]=], 'Auto-Sprinkler'))()
-- AUTO_SPRINKLER_END
-- SNAIL_ARENA_BEGIN
API.SnailArena=assert(loadstring([=[-- Interior positions only: never stage on Stump Snail's cave/trigger.
local S={}
function S.Points(cf,size,door,head)
    local origin=cf.Position
    local away=Vector3.new(origin.X-door.X,0,origin.Z-door.Z)
    away=away.Magnitude>0.1 and away.Unit or Vector3.new(-1,0,0)
    local preferred=origin+away*12
    local dx,dz=math.max(0,math.min(20,size.X/2-22)),math.max(0,math.min(20,size.Z/2-22))
    local result={}
    for _,x in ipairs({-dx,0,dx}) do for _,z in ipairs({-dz,0,dz}) do
        local world=cf:PointToWorldSpace(Vector3.new(x,size.Y/2+3.2,z))
        local headGap=head and Vector3.new(world.X-head.X,0,world.Z-head.Z).Magnitude or 100
        local preference=Vector3.new(world.X-preferred.X,0,world.Z-preferred.Z).Magnitude
        result[#result+1]={point=world,score=(headGap>=28 and 1000 or headGap*10)-preference}
    end end
    table.sort(result,function(a,b) return a.score>b.score end)
    local points={}
    for _,entry in ipairs(result) do points[#points+1]=entry.point end
    return points
end
function S.Wander(cf,size,anchor,head,phase)
    local margin=22
    for offset=0,7 do
        local angle=((phase or 0)+offset)*math.pi/4
        local desired=anchor+Vector3.new(math.cos(angle)*7,0,math.sin(angle)*7)
        local localPoint=cf:PointToObjectSpace(desired)
        local x=math.clamp(localPoint.X,-math.max(0,size.X/2-margin),math.max(0,size.X/2-margin))
        local z=math.clamp(localPoint.Z,-math.max(0,size.Z/2-margin),math.max(0,size.Z/2-margin))
        local point=cf:PointToWorldSpace(Vector3.new(x,size.Y/2+3.2,z))
        if not head or Vector3.new(point.X-head.X,0,point.Z-head.Z).Magnitude>=30 then return point end
    end
end
return S
]=], 'Snail-Arena'))()
-- SNAIL_ARENA_END
-- DODGE_GEOMETRY_BEGIN
API.DodgeGeometry=assert(loadstring([=[-- Relative-motion collision prediction for walking routes.
local G={}
-- Closest separation during the entire look-ahead, including a fast enemy
-- that passes through the player and finishes beyond them.
function G.Closest(position,enemy,velocity,horizon)
    local relative=enemy-position
    local square=velocity:Dot(velocity)
    local t=square>0.001 and math.clamp(-relative:Dot(velocity)/square,0,horizon or .6) or 0
    return (relative+velocity*t).Magnitude,t
end
function G.Buffer(walkSpeed,lungePower,healthFraction)
    local reaction=.3
    return math.clamp(4+math.max(0,walkSpeed or 0)*reaction
        +math.max(0,lungePower or 0)*.04+(healthFraction and healthFraction<.65 and 3 or 0),6,18)
end
function G.NeedsApproach(position,target,ring)
    local delta=position-target
    return math.abs(delta.Y)>14 or Vector3.new(delta.X,0,delta.Z).Magnitude>math.max(65,(ring or 30)*2)
end
function G.Clearance(start,finish,speed,enemy,velocity,radius,reaction)
    local delta=finish-start
    local duration=delta.Magnitude/math.max(1,speed)
    local predicted=enemy+velocity*(reaction or 0)
    local startGap=(start-predicted).Magnitude-radius
    local playerVelocity=duration>0.001 and delta/duration or Vector3.zero
    local relative=start-predicted
    local relativeVelocity=playerVelocity-velocity
    local square=relativeVelocity:Dot(relativeVelocity)
    local t=square>0.001 and math.clamp(-relative:Dot(relativeVelocity)/square,0,duration) or 0
    local gap=(relative+relativeVelocity*t).Magnitude-radius
    local endGap=(finish-(predicted+velocity*duration)).Magnitude-radius
    -- If already threatened, allow only routes that improve clearance and do
    -- not first move deeper into the hitbox. Otherwise reject any crossing.
    local safe=startGap<0 and gap>=startGap-0.5 and endGap>startGap+4 or startGap>=0 and gap>=0 and endGap>=2
    return safe,gap,endGap
end
-- Closest separation between the player's walking route and a monster's
-- straight lunge. delay is the wind-up left before the dash starts (negative
-- once it is moving); both paths are piecewise linear, so the minimum is exact.
function G.LungeGap(start,finish,speed,origin,direction,power,duration,delay)
    local aim=Vector3.new(direction.X,0,direction.Z)
    local reach=math.max(0,power or 0)
    if aim.Magnitude<0.05 or reach<0.1 then return math.huge end
    aim=aim.Unit
    local travel=finish-start
    local walkTime=travel.Magnitude/math.max(1,speed or 16)
    local lungeTime=math.max(.05,duration or 1)
    local began=delay or 0
    local finishAt=math.max(walkTime,began+lungeTime)
    -- Wind-up closeness is not a dash hit; only score from the dash start.
    local from=math.max(0,began)
    if from>=finishAt-.0001 then return math.huge end
    local breaks={from,finishAt}
    if walkTime>from and walkTime<finishAt then table.insert(breaks,walkTime) end
    if began+lungeTime>from and began+lungeTime<finishAt then table.insert(breaks,began+lungeTime) end
    table.sort(breaks)
    local function at(k,ends)
        if ends<=.0001 then return k<=0 and start or finish end
        return start+travel*math.clamp(k/ends,0,1)
    end
    local function enemy(t)
        local k=math.clamp((t-began)/lungeTime,0,1)
        return origin+aim*(reach*k)
    end
    local best=math.huge
    for i=1,#breaks-1 do
        local t0,t1=breaks[i],breaks[i+1]
        if t1-t0>.0001 then
            local d0=at(t0,walkTime)-enemy(t0)
            local d1=at(t1,walkTime)-enemy(t1)
            local delta=d1-d0
            local square=delta:Dot(delta)
            local k=square>.000001 and math.clamp(-d0:Dot(delta)/square,0,1) or 0
            best=math.min(best,(d0+delta*k).Magnitude)
        end
    end
    return best
end
return G
]=], 'Dodge-Geometry'))()
-- DODGE_GEOMETRY_END
-- ATTACK_HAZARDS_BEGIN
API.AttackHazards=assert(loadstring([=[-- Visible attack hazards only; observes particles without modifying game effects.
return function(world,player,clock)
    local H={parts={},connections={},motion=setmetatable({},{__mode="k"}),lastScan=-math.huge,cached={}}
    function H:Stop()
        for _,c in ipairs(self.connections) do c:Disconnect() end
        self.connections={} self.parts={} self.folder=nil self.cached={} self.lastScan=-math.huge
    end
    function H:Start()
        local folder=world:FindFirstChild("Particles")
        if self.folder==folder and folder then return end
        self:Stop()
        if not folder then return end
        self.folder=folder
        local function add(v) if v:IsA("BasePart") then self.parts[v]=true end end
        for _,v in ipairs(folder:GetDescendants()) do add(v) end
        self.connections[1]=folder.DescendantAdded:Connect(add)
        self.connections[2]=folder.DescendantRemoving:Connect(function(v) self.parts[v]=nil self.motion[v]=nil end)
    end
    function H:Classify(part,context)
        local name=part.Name:lower()
        local node=part
        local windyContainer=false
        while node and node~=self.folder do
            if node.Name=="WTs" then windyContainer=true end
            local owner=node:FindFirstChild("Owner") or node:FindFirstChild("Player")
            if owner and owner:IsA("ValueBase") then
                local value=owner.Value
                if value==player or value==player.UserId or value==tostring(player.UserId) or value==player.Name then return end
            end
            node=node.Parent
        end
        local hostile=part:GetAttribute("Hostile")==true
        local tornado=windyContainer or name:find("tornado",1,true)~=nil
        if tornado and (context.windy or hostile) then
            return "Windy tornado",math.clamp(math.max(part.Size.X,part.Size.Z)/2+7,12,36)
        end
        if name=="warningdisk" then
            local color=part.Color
            -- Green friendly ability markers do not block the player.
            if color.G>color.R*1.2 and color.G>.6 then return end
            return "Attack warning",math.clamp(math.max(part.Size.X,part.Size.Z)/2+5,6,65)
        end
        if context.vicious or hostile then
            if name:find("thorn",1,true) or name:find("spike",1,true) then
                return "Vicious spike",math.clamp(math.max(part.Size.X,part.Size.Z)/2+6,8,26)
            end
            local color=part.Color
            if part.Size.Y<=1 and part.Size.X>=3 and part.Size.Z>=3 and color.R>.65 and color.G<.45 then
                return "Vicious warning",math.clamp(math.max(part.Size.X,part.Size.Z)/2+5,7,45)
            end
        end
    end
    function H:Get(position,context)
        self:Start()
        local now=clock()
        if now-self.lastScan<.08 and self.lastPosition and (position-self.lastPosition).Magnitude<4 then return self.cached end
        local result={}
        for part in pairs(self.parts) do
            if part.Parent and (part.Position-position).Magnitude<180 then
                local kind,radius=self:Classify(part,context or {})
                if kind and math.abs(part.Position.Y-position.Y)<math.max(16,part.Size.Y/2+8) then
                    local current=part.Position
                    local velocity=Vector3.new(part.AssemblyLinearVelocity.X,0,part.AssemblyLinearVelocity.Z)
                    local previous=self.motion[part]
                    if previous and now-previous.at>=.02 and now-previous.at<.5 then
                        local delta=(current-previous.position)/(now-previous.at)
                        delta=Vector3.new(delta.X,0,delta.Z)
                        if delta.Magnitude>velocity.Magnitude then velocity=delta end
                    end
                    if velocity.Magnitude>100 then velocity=velocity.Unit*100 end
                    self.motion[part]={position=current,at=now}
                    result[#result+1]={part=part,kind=kind,position=Vector3.new(current.X,0,current.Z),velocity=velocity,radius=radius}
                end
            end
        end
        self.cached=result self.lastScan=now self.lastPosition=position
        return result
    end
    return H
end
]=], 'Attack-Hazards'))()(workspace,player,os.clock)
-- ATTACK_HAZARDS_END
function API.StartAttackWatch()
    if runtime.AttackWatch then return end
    runtime.AttackWatch=game:GetService("RunService").Heartbeat:Connect(function()
        local now=os.clock()
        if not runtime.Running or Config.DryRun or not Config.DodgeMobs or now<(runtime.AttackWatchAt or 0) then return end
        runtime.AttackWatchAt=now+.08
        local char=player.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not root or not hum or hum.Health<=0 then return end
        local ok,err=pcall(function()
            local hazard=API.AttackHazardAt(root.Position)
            if not hazard then runtime.HazardBlocked=false return end
            local profile={name=hazard.kind,style="sidestep",walkSpeed=24,attackRadius=hazard.radius}
            local field=zonePartAt(root.Position)
            local spot=groundEvadePoint(root,hazard.part,profile,field)
            if spot then
                groundMove(hum,spot)
                runtime.Dodges+=1
                runtime.HazardBlocked=false
                runtime.AttackDodge={kind=hazard.kind,status="Evading",at=now}
            else
                runtime.HazardBlocked=true
                runtime.AttackDodge={kind=hazard.kind,status="No safe route",at=now}
                if field then API.MarkFieldUnsafe(field.Name,"Attack hazard blocks safe routes") end
            end
        end)
        if not ok then runtime.AttackDodge={status="Controller error",message=tostring(err),at=now} end
    end)
end

-- MEMORY_LEDGER_BEGIN
API.MemoryLedger=assert(loadstring([=[-- Built by Olivia — https://discord.gg/ojailbreaks
-- Count server-confirmed matched pairs once, including boards resumed midway.
return function(previous)
    local M={completed=previous and previous.completed or 0,rewards=previous and previous.rewards or {},boards=previous and previous.boards or setmetatable({}, {__mode="k"})}
    function M:Sync(board)
        if not board then return end
        local state=self.boards[board]
        if not state then state={pairs={},finished=false} self.boards[board]=state end
        local counts={}
        for index,matched in pairs(board.MatchedTiles or {}) do
            local kind=(board.RevealedTiles or {})[index]
            if matched and kind then counts[kind]=(counts[kind] or 0)+1 end
        end
        for kind,count in pairs(counts) do
            local pairsNow=math.floor(count/2)
            local added=math.max(0,pairsNow-(state.pairs[kind] or 0))
            local entry=((board.GameType or {}).PoolByName or {})[kind]
            local prize=entry and entry.Prize
            if added>0 and prize then
                local name=prize.Type or (prize.Category=="Honey" and "Honey")
                local amount=tonumber(prize.Amount) or 1
                if name and amount>0 then self.rewards[name]=(self.rewards[name] or 0)+added*amount end
            end
            state.pairs[kind]=math.max(state.pairs[kind] or 0,pairsNow)
        end
    end
    function M:Finish(board)
        self:Sync(board)
        local state=board and self.boards[board]
        if state and board.Finished and not state.finished then
            state.finished=true
            self.completed+=1
            return true
        end
        return false
    end
    return M
end
]=], 'Memory-Ledger'))()(runtime.PreviousMemoryLedger)
-- MEMORY_LEDGER_END
-- MEMORY_PRIORITY_BEGIN
API.MemoryPriority=assert(loadstring([=[-- Rank only rewards already revealed by the normal Memory Match client.
local P={}
local priorities={
    SuperSmoothie=1000,Turpentine=990,StarEgg=980,Mythic=970,Diamond=950,
    SwirledWax=940,CausticWax=930,PurplePotion=920,StarJelly=900,
    HardWax=890,SoftWax=880,Glitter=850,Glue=840,MagicBean=830,
    BlueExtract=820,RedExtract=820,Oil=800,Enzymes=800,RoyalJelly=700,
    Ticket=500,MicroConverter=400,FieldDice=350,JellyBeans=300,
    Gumdrops=250,MoonCharm=200,SunflowerSeed=100,Blueberry=100,
    Strawberry=100,Pineapple=100,Treat=30,Honey=10,
}
local function normalized(value)
    return tostring(value):lower():gsub("[^%w]","")
end
local function lookup(map,name)
    if map[name]~=nil then return map[name] end
    for key,value in pairs(map) do if normalized(key)==normalized(name) then return value end end
    return nil
end

function P.Score(board,kind,needs)
    local pool=(board.GameType or {}).PoolByName or {}
    local definition=pool[kind]
    local prize=definition and definition.Prize or {}
    local name=prize.Type or (prize.Category=="Honey" and "Honey") or tostring(kind)
    local amount=math.max(0,tonumber(prize.Amount) or 1)
    local missing=tonumber(lookup(needs or {},name)) or 0
    local priority=lookup(priorities,name) or 150
    local quantity=missing>0 and math.min(amount,missing) or amount
    local score=(missing>0 and 1000000000 or 0)+priority*1000+math.min(quantity,999)
    return score,{item=name,amount=amount,needed=missing>0,missing=missing,priority=priority}
end

function P.Choose(board,needs)
    local count=board.NumTiles or ((board.NumRows or 0)*(board.NumCols or 0))
    local revealed,matched=board.RevealedTiles or {},board.MatchedTiles or {}
    local first=board.LastSelectedIndex
    if first then
        local kind=revealed[first]
        if kind~=nil then
            for index=1,count do
                if index~=first and not matched[index] and revealed[index]==kind then
                    local _,detail=P.Score(board,kind,needs)
                    detail.reason="Complete the selected pair"
                    return index,detail
                end
            end
        end
        for index=1,count do if index~=first and not matched[index] and revealed[index]==nil then return index,{reason="Reveal an unknown tile"} end end
        for index=1,count do if index~=first and not matched[index] then return index,{reason="No known mate"} end end
        return nil
    end
    local seen,best,bestScore,bestDetail={}
    for index=1,count do
        local kind=revealed[index]
        if not matched[index] and kind~=nil then
            if seen[kind] then
                local score,detail=P.Score(board,kind,needs)
                if not bestScore or score>bestScore then
                    best,bestScore,bestDetail=seen[kind],score,detail
                end
            else seen[kind]=index end
        end
    end
    if best then
        bestDetail.reason=bestDetail.needed and "Material missing for the guide" or "Highest-priority known reward"
        return best,bestDetail
    end
    for index=1,count do if not matched[index] and revealed[index]==nil then return index,{reason="Reveal an unknown tile"} end end
    for index=1,count do if not matched[index] then return index,{reason="No known pair remains"} end end
    return nil
end
return P
]=], 'Memory-Priority'))()
-- MEMORY_PRIORITY_END
function API.MemoryMatchNeeds()
    local needs={}
    local inventory=(Cache:Get() or {}).Eggs or {}
    for _,entry in ipairs((((runtime.LastSnapshot or {}).materials or {}).entries) or {}) do
        local missing=entry.need and math.max(0,entry.need-(inventory[entry.item] or 0)) or (entry.missing or 0)
        if missing>0 then needs[entry.item]=missing end
    end
    for name,reserve in pairs(GUIDE.preserve or {}) do
        local missing=math.max(0,reserve-(inventory[name] or 0))
        if missing>0 then needs[name]=math.max(needs[name] or 0,missing) end
    end
    return needs
end
local function memoryMatchChoose(board)
    return API.MemoryPriority.Choose(board,API.MemoryMatchNeeds())
end

-- DISPENSERS_BEGIN
API.DispenserPolicy=assert(loadstring([=[local P={}
function P.Ready(info,now)
    if not info.allowed then return false,"Not a free dispenser" end
    if (info.cost or 0)>0 then return false,"Paid dispenser" end
    if not info.access then return false,"Requirements or access missing" end
    if not info.cooldown or info.cooldown<=0 then return false,"Unknown cooldown" end
    local left=math.max(0,(info.last or 0)+info.cooldown-now)
    if left>0 then return false,"Cooldown",left end
    if (info.retryAt or 0)>now then return false,"Retry delay",info.retryAt-now end
    return true,"Ready",0
end
return P
]=], 'Dispenser-Policy'))()
do
    local allowed={
        ["Honey Dispenser"]=true,["Treat Dispenser"]=true,["Blueberry Dispenser"]=true,
        ["Strawberry Dispenser"]=true,["Free Royal Jelly Dispenser"]=true,["Free Ant Pass Dispenser"]=true,
        ["Free Robo Pass Dispenser"]=true,["Glue Dispenser"]=true,["Coconut Dispenser"]=true,["Wealth Clock"]=true,
    }
    local retries={}
    API.DispenserState={claimed=0,message="Ready",last=nil}
    function API.DispenserInfo(model,stats,bees)
        local cooldown=model:FindFirstChild("Cooldown")
        local cost=model:FindFirstChild("CostAmount")
        local access=true
        local requirement=model:FindFirstChild("Requirements")
        if requirement then
            local ok,passed=pcall(function() return reqsPass(stats,require(requirement)) end)
            access=ok and passed==true
        end
        if model.Name=="Coconut Dispenser" and bees<35 then access=false end
        if model.Name=="Free Ant Pass Dispenser" and ((stats.Eggs or {}).AntPass or 0)>=10 then access=false end
        if model.Name=="Free Robo Pass Dispenser" and ((stats.Eggs or {}).RoboPass or 0)>=10 then access=false end
        return {allowed=allowed[model.Name]==true,cost=cost and tonumber(cost.Value) or 0,access=access,
            cooldown=cooldown and tonumber(cooldown.Value),last=tonumber((stats.ToyTimes or {})[model.Name]) or 0,retryAt=retries[model.Name] or 0}
    end
    function API.DispenserPlan(snapshot)
        if not Config.AutoDispensers then return end
        local stats=Cache:Get()
        local folder=workspace:FindFirstChild("Toys")
        local char=player.Character
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not stats or not folder or not root then return end
        local best,distance
        local now=math.floor(require(RS.OsTime)())
        for name in pairs(allowed) do
            local model=folder:FindFirstChild(name)
            local platform=model and model:FindFirstChild("Platform")
            if platform and platform:IsA("BasePart") then
                local ready=API.DispenserPolicy.Ready(API.DispenserInfo(model,stats,snapshot.bees or 0),now)
                if ready and not (Config.DodgeMobs and nearestThreat(platform.Position,1)) then
                    local d=(platform.Position-root.Position).Magnitude
                    if not distance or d<distance then best,distance=model,d end
                end
            end
        end
        if best then return {kind="Dispenser",name=best.Name,reason="Free ready dispenser: "..best.Name} end
    end
    function API.ClaimDispenser(action,generation)
        local folder=workspace:FindFirstChild("Toys")
        local model=folder and folder:FindFirstChild(action.name)
        local platform=model and model:FindFirstChild("Platform")
        if not platform then return false end
        local stats=Cache:Update()
        local now=math.floor(require(RS.OsTime)())
        local ready=API.DispenserPolicy.Ready(API.DispenserInfo(model,stats,#countBees(stats)),now)
        if not ready then return false end
        -- Back off before travel so a rejected activation cannot create a loop.
        retries[model.Name]=now+300
        local before=tonumber((stats.ToyTimes or {})[model.Name]) or 0
        local ok,problem=pcall(function()
            teleport(platform.CFrame+Vector3.new(0,platform.Size.Y/2+3,0),generation)
            if not alive(generation) then return end
            local _,_,root=character()
            if (root.Position-platform.Position).Magnitude>12 then error("Dispenser arrival not verified") end
            ToyActivator.ButtonEffect(player,model)
        end)
        if not ok then API.DispenserState.message="Retry later: "..model.Name log("Dispenser",tostring(problem)) return false end
        local untilTime=os.clock()+4
        while alive(generation) and os.clock()<untilTime do
            local after=Cache:Update()
            if (tonumber((after.ToyTimes or {})[model.Name]) or 0)>before then
                API.DispenserState.claimed+=1
                API.DispenserState.last=model.Name
                API.DispenserState.message="Claimed "..model.Name
                retries[model.Name]=0
                API.QueueLoot(nil,platform.Position,40,"Dispenser: "..model.Name)
                runtime.SnapshotAt=0
                log("Dispenser",API.DispenserState.message)
                return true
            end
            waitFor(.15,generation)
        end
        API.DispenserState.message="Activation unconfirmed: "..model.Name
        log("Dispenser",API.DispenserState.message)
        return false
    end
end

-- DISPENSERS_END

-- TOYS_AND_BLOOMS_BEGIN
do
    API.ToyState = runtime.ToyState
    local function toyReady(name)
        if not name or name == "" then return nil, nil, "Toy objective without toy name" end
        local folder = workspace:FindFirstChild("Toys")
        local model = folder and folder:FindFirstChild(name)
        if not (model and model:IsA("Model")) then return nil, nil, "Toy unavailable: " .. tostring(name) end
        local platform = model:FindFirstChild("Platform")
        if not (platform and platform:IsA("BasePart")) then return nil, nil, "Toy platform unavailable: " .. tostring(name) end
        local stats = Cache:Update()
        local requirement = model:FindFirstChild("Requirements")
        if requirement then
            local ok, passed = pcall(function() return reqsPass(stats, require(requirement)) end)
            if not ok or passed ~= true then return nil, nil, "Toy requirements not met: " .. name end
        end
        local cooldownValue = model:FindFirstChild("Cooldown")
        local cooldown = cooldownValue and tonumber(cooldownValue.Value) or 0
        local now = math.floor(require(RS.OsTime)())
        local last = tonumber((stats.ToyTimes or {})[name]) or 0
        local left = last > 0 and (last + cooldown - now) or 0
        if left > 0 then return nil, nil, string.format("%s cooldown: %ds left", name, math.ceil(left)) end
        local backoff = (runtime.ToyBackoff[name] or 0) - os.clock()
        if backoff > 0 then return nil, nil, string.format("%s retry in %ds", name, math.ceil(backoff)) end
        return model, platform
    end

    function API.ToyPlan(name)
        local _, platform, reason = toyReady(name)
        if reason then return nil, reason end
        if not platform then return nil, "Toy unavailable: " .. tostring(name) end
        if Config.DodgeMobs and nearestThreat(platform.Position, 1) then
            return nil, "Threat near toy: " .. tostring(name)
        end
        return { kind = "UseToy", name = name, reason = "Use toy: " .. name }
    end

    function API.UseToy(action, generation)
        local name = action.name
        local model, platform, reason = toyReady(name)
        if reason or not platform then
            API.ToyState.message = tostring(reason or ("Toy unavailable: " .. tostring(name)))
            return false
        end
        local stats = Cache:Update()
        local before = tonumber((stats.ToyTimes or {})[name]) or 0
        -- Back off before travel so a rejected activation cannot create a loop.
        runtime.ToyBackoff[name] = os.clock() + 60
        local ok, problem = pcall(function()
            teleport(platform.CFrame + Vector3.new(0, platform.Size.Y / 2 + 3, 0), generation)
            if not alive(generation) then return end
            local _, _, root = character()
            if (root.Position - platform.Position).Magnitude > 12 then error("Toy arrival not verified") end
            ToyActivator.ButtonEffect(player, model)
        end)
        if not ok then
            API.ToyState.message = "Retry later: " .. name
            log("Toy", tostring(problem))
            return false
        end
        local deadline = os.clock() + 4
        while alive(generation) and os.clock() < deadline do
            local after = Cache:Update()
            if (tonumber((after.ToyTimes or {})[name]) or 0) > before then
                runtime.ToyBackoff[name] = 0
                API.ToyState.claimed += 1
                API.ToyState.last = name
                API.ToyState.message = "Used " .. name
                runtime.SnapshotAt = 0
                log("Toy", API.ToyState.message)
                return true
            end
            waitFor(0.15, generation)
        end
        runtime.ToyBackoff[name] = os.clock() + 120
        API.ToyState.message = "Activation unconfirmed: " .. name
        log("Toy", API.ToyState.message)
        return false
    end

    local PREFERRED_BLOOM_FIELDS = {
        Pink = { ["Strawberry Field"] = true, ["Sunflower Field"] = true, ["Coconut Field"] = true },
    }

    local function petalColorName(color)
        local best, bestDelta
        for name, entry in pairs(PetalTypes) do
            local value = type(entry) == "table" and entry.Color
            if typeof(value) == "Color3" then
                local delta = math.abs(value.R - color.R) + math.abs(value.G - color.G) + math.abs(value.B - color.B)
                if not bestDelta or delta < bestDelta then best, bestDelta = name, delta end
            end
        end
        if best and (bestDelta or 1) <= 0.12 then return best end
        return nil
    end

    local function petalMatches(part, color)
        local entry = PetalTypes[color]
        local target = type(entry) == "table" and entry.Color
        if typeof(target) ~= "Color3" then return false end
        local c = part.Color
        return math.abs(c.R - target.R) + math.abs(c.G - target.G) + math.abs(c.B - target.B) <= 0.12
    end

    local function bloomInfo(model)
        if not model or model.Name ~= "Bloom" then return nil end
        local core = model:FindFirstChild("CorePart") or model.PrimaryPart
        if not (core and core:IsA("BasePart")) then return nil end
        local gui = model:FindFirstChild("PlantHealthGui", true)
        local header = gui and gui:FindFirstChild("NameLabel")
        local statsLabel = gui and gui.BarBackground and gui.BarBackground:FindFirstChild("StatsLabel")
        local hp, maxHp = 0, 0
        if statsLabel then
            local text = string.gsub(tostring(statsLabel.Text or ""), ",", "")
            local current, maximum = string.match(text, "(%d+)%s*/%s*(%d+)")
            hp = tonumber(current) or 0
            maxHp = tonumber(maximum) or hp
        end
        local petals = {}
        for _, child in ipairs(model:GetChildren()) do
            if child.Name == "Petal" and child:IsA("BasePart") then
                petals[#petals + 1] = { part = child, color = petalColorName(child.Color) }
            end
        end
        return { model = model, core = core, position = core.Position, hp = hp, maxHp = maxHp,
            petals = petals, level = tostring(header and header.Text or "Bloom") }
    end

    function API.BloomPlan(snapshot, colorName)
        local color = tostring(colorName or "")
        if color == "" then return nil, "Bloom objective without petal color" end
        if not Config.AutoFarm then return nil, "AutoFarm disabled" end
        local preferred = PREFERRED_BLOOM_FIELDS[color] or {}
        local accessible = {}
        for _, field in ipairs(snapshot.fields or {}) do accessible[field.name] = field end
        local zones = workspace:FindFirstChild("FlowerZones")
        local function zoneAt(position)
            if not zones then return nil end
            for _, zone in ipairs(zones:GetChildren()) do
                if zone:IsA("BasePart") then
                    local localPos = zone.CFrame:PointToObjectSpace(position)
                    if math.abs(localPos.X) <= zone.Size.X / 2 + 4 and math.abs(localPos.Z) <= zone.Size.Z / 2 + 4 then
                        return zone.Name
                    end
                end
            end
            return nil
        end
        local best, bestScore, bestZone
        local happenings = workspace:FindFirstChild("Happenings")
        local folder = happenings and happenings:FindFirstChild("PoppablePlants")
        local failures = runtime.BloomFailures
        for _, model in ipairs(folder and folder:GetChildren() or {}) do
            if not (failures and (failures[model] or 0) > os.clock()) then
                local info = bloomInfo(model)
                if info then
                    local zone = zoneAt(info.position)
                    local allowed = zone and accessible[zone]
                    -- A short-lived Bloom is worth a field whose farm backoff is
                    -- still running (Strawberry gets paused after dodge failures).
                    if not allowed and zone and preferred[zone] and zone ~= "Coconut Field"
                        and (snapshot.bees or 0) >= (FIELD_BEES[zone] or 0) then
                        allowed = true
                    end
                    if zone and allowed then
                        local hasColor = false
                        for _, petal in ipairs(info.petals) do
                            if petal.color == color then hasColor = true break end
                        end
                        local maxHp = info.maxHp > 0 and info.maxHp or 1
                        if hasColor and maxHp <= 250000 then
                            local score = maxHp
                            if not bestScore or score < bestScore then
                                best, bestScore, bestZone = info, score, zone
                            end
                        end
                    end
                end
            end
        end
        if best then
            runtime.BloomState = { color = color, zone = bestZone,
                status = "Targeting " .. best.level .. " (" .. tostring(best.maxHp) .. " HP)", at = os.time() }
            return { kind = "Bloom", bloom = best.model, zone = bestZone, color = color, maxHp = best.maxHp,
                reason = best.level .. ": " .. color .. " petals (" .. tostring(best.maxHp) .. " HP)" }
        end
        -- Nothing suitable spawned yet: work fields where the color is known to appear.
        local names = {}
        for name in pairs(preferred) do names[#names + 1] = name end
        table.sort(names)
        local field, fieldMultiplier
        for _, name in ipairs(names) do
            local candidate = selectField(snapshot, { zone = name })
            if candidate then
                local multiplier = 1
                for _, entry in ipairs(snapshot.fields or {}) do
                    if entry.name == candidate then multiplier = entry.multiplier or 1 break end
                end
                if not field or multiplier > fieldMultiplier then field, fieldMultiplier = candidate, multiplier end
            end
        end
        if not field then field = selectField(snapshot, {}) end
        if field then
            runtime.BloomState = { color = color, zone = field,
                status = "Waiting for " .. color .. " Bloom in " .. field, at = os.time() }
            return { kind = "Farm", field = field, color = color,
                reason = "Waiting for " .. color .. " Bloom in " .. field }
        end
        return nil, "No accessible Bloom or field for " .. color .. " petals"
    end

    function API.PlayBloom(action, generation)
        local model = action.bloom
        if not (model and model.Parent) then
            runtime.BloomState = { color = action.color, zone = action.zone, status = "Bloom expired before arrival", at = os.time() }
            return false
        end
        local core = model:FindFirstChild("CorePart") or model.PrimaryPart
        if not (core and core:IsA("BasePart")) then
            runtime.BloomState = { color = action.color, zone = action.zone, status = "Bloom missing CorePart", at = os.time() }
            return false
        end
        local center = core.Position
        local color = action.color
        local zonePart = action.zone and workspace.FlowerZones:FindFirstChild(action.zone)
        if not (zonePart and zonePart:IsA("BasePart")) then zonePart = nil end
        local gui = model:FindFirstChild("PlantHealthGui", true)
        local particles = workspace:FindFirstChild("Particles")
        local baseline = {}
        if particles then
            for _, part in ipairs(particles:GetChildren()) do
                if part.Name == "PetalPart" then baseline[part] = true end
            end
        end
        local maxHp = tonumber(action.maxHp) or 600
        local popDeadline = os.clock() + math.clamp(18 + maxHp / 350, 18, 100)
        local popped = false
        local nextMove = os.clock()
        while alive(generation) and os.clock() < popDeadline do
            if not model.Parent or (gui and gui.Enabled == false) then popped = true break end
            local _, hum, currentRoot = character()
            if hum.Health <= 0 then break end
            if os.clock() >= nextMove then
                nextMove = os.clock() + 0.5
                local dest = center + Vector3.new(0, 4, 0)
                if zonePart then dest = clampInside(zonePart, dest, 2) end
                currentRoot.CFrame = CFrame.new(dest) * (currentRoot.CFrame - currentRoot.CFrame.Position).Rotation
                currentRoot.AssemblyLinearVelocity = Vector3.zero
            end
            if not Collector.HasCapacity() then
                runtime.BloomFailures[model] = os.clock() + 15
                runtime.BloomState = { color = color, zone = action.zone, status = "Backpack full while charging Bloom", at = os.time() }
                return false
            end
            if Collector.GetCooldownNow() <= 0 then
                pcall(Collector.Run)
                runtime.PollenClicks += 1
                runtime.LastClickAt = os.clock()
                runtime.ClickState = "Bloom swing"
            end
            waitFor(0.06, generation)
        end
        if not popped then
            runtime.BloomFailures[model] = os.clock() + 90
            runtime.BloomState = { color = color, zone = action.zone, status = "Bloom did not pop in time", at = os.time() }
            log("Bloom", "Bloom did not pop in time")
            return false
        end
        log("Bloom", "Popped " .. tostring(action.zone or "bloom") .. "; catching petals")
        local attempted = {}
        local tracked, trackStarted
        local catchDeadline = os.clock() + 5
        while alive(generation) and os.clock() < catchDeadline do
            local _, _, currentRoot = character()
            local fresh = {}
            particles = workspace:FindFirstChild("Particles")
            if particles then
                for _, part in ipairs(particles:GetChildren()) do
                    if part.Name == "PetalPart" and part:IsA("BasePart") and not baseline[part] then
                        fresh[#fresh + 1] = part
                    end
                end
            end
            if tracked and (not tracked.Parent or os.clock() - trackStarted >= 0.4) then
                attempted[tracked] = true
                tracked = nil
            end
            if not tracked then
                local bestPriority, bestDistance
                for _, part in ipairs(fresh) do
                    if part.Parent and not attempted[part] then
                        local priority = petalMatches(part, color) and 0 or 1
                        local distance = (part.Position - currentRoot.Position).Magnitude
                        if not bestPriority or priority < bestPriority
                            or (priority == bestPriority and distance < bestDistance) then
                            tracked, bestPriority, bestDistance = part, priority, distance
                        end
                    end
                end
                if tracked then trackStarted = os.clock() end
            end
            if tracked and tracked.Parent then
                currentRoot.CFrame = CFrame.new(tracked.Position + Vector3.new(0, 2, 0))
                    * (currentRoot.CFrame - currentRoot.CFrame.Position).Rotation
                currentRoot.AssemblyLinearVelocity = Vector3.zero
            elseif os.clock() - (trackStarted or 0) > 0.2 then
                local remaining = false
                for _, part in ipairs(fresh) do
                    if part.Parent and not attempted[part] then remaining = true break end
                end
                if not remaining then break end
            end
            waitFor(0.03, generation)
        end
        runtime.SnapshotAt = 0
        runtime.BloomState = { color = color, zone = action.zone, status = "Popped Bloom; petals collected", at = os.time() }
        return true
    end
end
-- TOYS_AND_BLOOMS_END

function API.MemoryMatchArrival(platform)
    local cf,size=platform.CFrame,platform.Size
    local halfHeight=math.abs(cf.RightVector.Y)*size.X/2
        +math.abs(cf.UpVector.Y)*size.Y/2+math.abs(cf.LookVector.Y)*size.Z/2
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances=player.Character and {platform,player.Character} or {platform}
    params.RespectCanCollide=true
    local ground=workspace:Raycast(platform.Position+Vector3.new(0,halfHeight+4,0),Vector3.new(0,-50,0),params)
    assert(ground and ground.Normal.Y>.7,"Memory Match floor unavailable")
    -- Platform cylinders may be rotated 90 degrees. Stand upright on the
    -- actual floor, not Size.Y/2 above a sideways interaction volume.
    return CFrame.new(platform.Position.X,ground.Position.Y+3.2,platform.Position.Z)
end

local function memoryMatchPlay(action, generation)
    local game = activeMemoryMatchGame()
    if not game then
        assert(Config.AutoMemoryMatch, "Auto Memory Match disabled")
        local stats = Cache:Update()
        local core = player:FindFirstChild("CoreStats")
        local honeyStat = core and core:FindFirstChild("Honey")
        local honey = honeyStat and honeyStat.Value or 0
        local summary = memoryMatchSummary(stats, honey)
        local target
        for _, entry in ipairs(summary.tables) do
            if entry.ready and entry.reqOK and entry.affordable
                and (entry.name == action.table or entry.gameType == action.name) then
                target = entry
                break
            end
        end
        if not target then
            runtime.MemoryMatch = { active = false, table = action.table, gameType = action.name,
                status = "Not ready or honey reserve protected" }
            log("MemoryMatch", "Skipped " .. tostring(action.name) .. ": not ready or reserve protected")
            return
        end
        local toys = workspace:FindFirstChild("Toys")
        local model
        for _, candidate in ipairs(toys and toys:GetChildren() or {}) do
            if candidate.Name == target.name then model = candidate break end
        end
        assert(model, "Memory Match table missing: " .. tostring(target.name))
        local platform = model:FindFirstChild("Platform")
        assert(platform and platform:IsA("BasePart"), "Memory Match platform missing: " .. target.name)
        local reached,travelError=pcall(function()
            teleport(API.MemoryMatchArrival(platform), generation)
        end)
        if not reached then
            if alive(generation) then
                runtime.MemoryMatchBackoff[target.name]=os.clock()+300
                runtime.MemoryMatch={active=false,table=target.name,gameType=target.gameType,
                    status="Travel rejected; table paused for 5 minutes"}
                runtime.SnapshotAt=-math.huge
                log("MemoryMatch","Travel to "..target.name.." rejected; continuing other tasks: "..tostring(travelError))
            end
            return
        end
        waitFor(0.25, generation)
        ToyActivator.ButtonEffect(player, model)
        local startDeadline = os.clock() + 5
        while alive(generation) and not game do
            game = activeMemoryMatchGame()
            if game then break end
            if os.clock() >= startDeadline then break end
            waitFor(0.1, generation)
        end
        if not alive(generation) then return end
        if not game then
            runtime.MemoryMatchBackoff[target.name] = os.clock() + 120
            runtime.MemoryMatch = { active = false, table = target.name, gameType = target.gameType,
                status = "Table did not start; retrying later" }
            log("MemoryMatch", "Table did not start; retrying later: " .. target.name)
            return
        end
    end
    -- InitSequence applies bonus-chance badges before Grid.InputActive flips true.
    local initDeadline = os.clock() + 12
    while alive(generation) and game and not game.Finished do
        if game.Grid and game.Grid.InputActive and not game.WaitingForResponse then break end
        assert(os.clock() < initDeadline, "Memory Match initialization timed out")
        waitFor(0.1, generation)
    end
    if not alive(generation) or not game then return end
    if game.Finished then API.MemoryLedger:Finish(game) return end
    -- A fresh MemoryMatch never sets Alive; Destroy() checks it, so arm the flag
    -- ourselves or OnComplete can never remove the finished board frame.
    if game.Alive == nil then game.Alive = true end
    local typeName = game.GameType and game.GameType.Name or action.name or "MemoryMatch"
    runtime.MemoryMatch = { active = true, gameType = typeName, table = action.table,
        startedAt = os.clock(), choices = 0, matched = math.floor(countKeys(game.MatchedTiles) / 2),
        chances = game.Chances, status = "Playing" }
    log("MemoryMatch", "Playing " .. typeName .. " (" .. tostring(game.NumTiles) .. " tiles, "
        .. tostring(game.Chances) .. " chances)")
    API.MemoryLedger:Sync(game)
    local safetyDeadline = os.clock() + 120
    while alive(generation) and game.Alive ~= false and not game.Finished do
        API.MemoryLedger:Sync(game)
        assert(os.clock() < safetyDeadline, "Memory Match exceeded time limit")
        if game.WaitingForResponse or not game.Grid or not game.Grid.InputActive then
            waitFor(0.05, generation)
        else
            local index,priority = memoryMatchChoose(game)
            if not index then break end
            if runtime.MemoryMatch and priority then
                runtime.MemoryMatch.priorityPrize=priority.item
                runtime.MemoryMatch.priorityReason=priority.reason
                runtime.MemoryMatch.priorityNeeded=priority.needed
            end
            if not game.LastSelectedIndex and priority and priority.item then
                log("MemoryMatch",priority.reason..": "..priority.item.." x"..tostring(priority.amount))
            end
            local tile = game.Grid:GetTileAtIndex(index)
            assert(tile, "Memory Match tile unavailable: " .. tostring(index))
            local wasRevealed = game.RevealedTiles[index] ~= nil
            local beforeFirst = game.LastSelectedIndex
            local beforeChances = game.Chances
            local ok, problem = pcall(function() game:RegisterTileSelected(tile) end)
            assert(ok, "Memory Match select failed: " .. tostring(problem))
            if not wasRevealed then
                local revealDeadline = os.clock() + 8
                while alive(generation) and game.RevealedTiles[index] == nil and not game.Finished do
                    assert(os.clock() < revealDeadline, "Memory Match reveal timeout: tile " .. tostring(index))
                    waitFor(0.04, generation)
                end
                assert(alive(generation), "Stopped")
            end
            if beforeFirst == nil then
                local firstDeadline = os.clock() + 5
                while alive(generation) and not game.Finished and game.LastSelectedIndex ~= index do
                    assert(os.clock() < firstDeadline, "Memory Match first tile not registered: " .. tostring(index))
                    waitFor(0.04, generation)
                end
            else
                local pairDeadline = os.clock() + 10
                while alive(generation) and not game.Finished and game.Chances >= beforeChances do
                    assert(os.clock() < pairDeadline, "Memory Match pair resolution timeout")
                    waitFor(0.06, generation)
                end
                runtime.MemoryMatch.choices += 1
            end
            API.MemoryLedger:Sync(game)
            runtime.MemoryMatch.chances = game.Chances
            runtime.MemoryMatch.matched = math.floor(countKeys(game.MatchedTiles) / 2)
            if game.Finished or game.Chances <= 0 then break end
        end
    end
    API.MemoryLedger:Sync(game)
    if game and game.Finished then API.MemoryLedger:Finish(game) end
    if not alive(generation) then return end
    if game and not game.Finished and game.Alive ~= false then
        pcall(function() game:Finish() end)
    end
    if game then
        local finishDeadline = os.clock() + 30
        while alive(generation) and game.Alive ~= false and os.clock() < finishDeadline do
            waitFor(0.1, generation)
        end
        if not alive(generation) then return end
        if game.Alive ~= false then
            pcall(function()
                local minigame = require(RS.Gui.MinigameGui)
                if minigame and minigame.EndGame then minigame.EndGame() end
            end)
            if game.Alive ~= false then
                pcall(function()
                    if game.Alive == nil then game.Alive = true end
                    if game.Frame then game.Frame:Destroy() end
                    game.Alive = false
                end)
            end
        end
    end
    runtime.MemoryMatch = { active = false, gameType = typeName, table = action.table,
        status = "Finished", chances = game and game.Chances or 0,
        matched = math.floor(countKeys(game and game.MatchedTiles) / 2) }
    API.MemoryLedger:Finish(game)
    runtime.MemoryMatchPlays = API.MemoryLedger.completed
    runtime.MemoryMatchLast = { gameType = typeName, matchedPairs = runtime.MemoryMatch.matched, at = os.time() }
    runtime.SnapshotAt = 0
    log("MemoryMatch", "Finished " .. typeName .. "; matched pairs " .. tostring(runtime.MemoryMatch.matched))
end

-- Spawners are invisible trigger boxes, often floating above the soil or sunk
-- under a decoration: "Spider Cave" is centred at Y 27 under the rock roof while
-- the field floor is at 19.6. Teleporting to spawner.Position + 6 dropped the
-- character off the terrain, the server snapped the body back, and the teleport
-- assert raised "Position correction detected" until the soft-error cap stopped
-- the shift. Cast down from the trigger centre to the real floor and stand there.
local function groundAt(spawner, position)
    local exempt = { spawner }
    local territory = spawner:FindFirstChild("Territory")
    if territory and territory.Value then table.insert(exempt, territory.Value) end
    if player.Character then table.insert(exempt, player.Character) end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = exempt
    -- Fireflies and other decoration NPCs float above the soil and are not
    -- collidable; only the parts a character can stand on count as floor.
    params.RespectCanCollide = true
    local hit = workspace:Raycast(position, Vector3.new(0, -300, 0), params)
    if not hit or hit.Normal.Y<.7 then return nil end
    local part=hit.Instance
    while part and part~=workspace do
        local name=part.Name:lower()
        if name:find("lava",1,true) or name:find("kill",1,true) then return nil end
        part=part.Parent
    end
    return Vector3.new(position.X, hit.Position.Y + 3.2, position.Z)
end

local function spawnerGround(spawner)
    return groundAt(spawner, spawner.Position)
end

-- Bees live in Workspace.Bees and fly to the character; after a cross-map
-- teleport they trail 15-20 s behind. A Mantis spawns in half a second, so a
-- fight started on arrival is over before any bee lands. Wait outside the
-- spawner trigger with the swarm first, then step into the trigger box.
local SWARM_RADIUS = 34
local SWARM_WAIT_SECONDS = 30

local function swarmTarget(ownBees)
    ownBees = math.max(1, math.floor(ownBees or 1))
    return math.min(ownBees, math.max(8, math.floor(ownBees * 0.7)))
end

local function beesNear(position, radius)
    local folder = workspace:FindFirstChild("Bees")
    if not folder then return nil end
    local origin = flat(position)
    local count = 0
    for _, bee in ipairs(folder:GetChildren()) do
        if bee:IsA("BasePart") and (flat(bee.Position) - origin).Magnitude <= radius then
            count += 1
        end
    end
    return count
end

-- Monsters wake by territory Part, not by distance: inside Pine Tree Forest a
-- leftover Lv6 Mantis walked from its spawner to 45 studs and lunged to 4,
-- landing 15 dmg even from a stage 56 studs out. Just outside the territory
-- edge at 21 studs from the spawner it never moved in 6.6 s. Stage outside
-- the zone so the swarm can catch up before anything wakes. The map floor
-- does not surround every field (the west edge of Pine Tree Forest climbs a
-- cliff and the server snaps the body back), so candidates come sorted by
-- distance and the caller teleport-tests each side until one holds.
local STAGE_OUTSIDE = 6

local function stagingCandidates(spawner, zone)
    local base = spawner.Position
    local points = {}
    if zone and zone:IsA("BasePart") then
        local lp = zone.CFrame:PointToObjectSpace(base)
        local hx, hz = zone.Size.X / 2, zone.Size.Z / 2
        local raw = {
            Vector3.new(-(hx + STAGE_OUTSIDE), lp.Y, lp.Z),
            Vector3.new(hx + STAGE_OUTSIDE, lp.Y, lp.Z),
            Vector3.new(lp.X, lp.Y, -(hz + STAGE_OUTSIDE)),
            Vector3.new(lp.X, lp.Y, hz + STAGE_OUTSIDE),
        }
        for _, r in ipairs(raw) do
            local w = zone.CFrame:PointToWorldSpace(r)
            table.insert(points, Vector3.new(w.X, base.Y, w.Z))
        end
    else
        for _, dir in ipairs({ Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0),
            Vector3.new(0, 0, 1), Vector3.new(0, 0, -1) }) do
            table.insert(points, base + dir * 56)
        end
    end
    table.sort(points, function(a, b)
        return flatDistance(a, base) < flatDistance(b, base)
    end)
    return points
end

function API.SnailInteriorPoints(head)
    local zone=workspace.FlowerZones:FindFirstChild("Stump Field")
    local door=workspace.MonsterSpawners:FindFirstChild("StumpSnail")
    if not zone or not door then return {},zone end
    return API.SnailArena.Points(zone.CFrame,zone.Size,door.Position,head),zone
end

function API.WanderSnail(hum,root,body)
    local now=os.clock()
    if now<(runtime.SnailWanderAt or 0) then return end
    local zone=workspace.FlowerZones:FindFirstChild("Stump Field")
    local anchor=runtime.SnailHoldPoint
    if not zone or not anchor then return end
    runtime.SnailWanderIndex=(runtime.SnailWanderIndex or 0)+1
    runtime.SnailWanderAt=now+2.2
    local head=body and body.Position
    local point=API.SnailArena.Wander(zone.CFrame,zone.Size,anchor,head,runtime.SnailWanderIndex)
    if not point then return end
    if body then
        local velocity=mobVelocity(body.Parent,body)
        local safe=API.DodgeGeometry.Clearance(flat(root.Position),flat(point),hum.WalkSpeed,
            flat(head),velocity,22,.25)
        if not safe then return end
    end
    groundMove(hum,point)
end

-- King Beetle is below Clover. Its generic outside staging points can
-- land on Campsite lava; use only the actual cave floor, never a flower zone.
function API.KingBeetlePoints(enemyPosition,minimumDistance)
    local ground=workspace:FindFirstChild("Map")
    ground=ground and ground:FindFirstChild("Ground")
    local floor=ground and ground:FindFirstChild("BeetleCaveFloor")
    local spawner=workspace.MonsterSpawners:FindFirstChild("King Beetle Cave")
    if not floor or not spawner or not floor:IsA("BasePart") then return {},nil end
    local points={}
    for _,x in ipairs({0,-.25,.25,-.38,.38}) do
        for _,z in ipairs({0,-.25,.25,-.38,.38}) do
            local point=floor.CFrame:PointToWorldSpace(Vector3.new(floor.Size.X*x,floor.Size.Y/2+3.2,floor.Size.Z*z))
            local localSpawn=spawner.CFrame:PointToObjectSpace(point)
            local outsideTrigger=math.abs(localSpawn.X)>spawner.Size.X/2+10 or math.abs(localSpawn.Z)>spawner.Size.Z/2+10
            if outsideTrigger and (not enemyPosition or flatDistance(point,enemyPosition)>=(minimumDistance or 38)) then
                local hit=groundAt(spawner,point+Vector3.new(0,2,0))
                if hit and math.abs(hit.Y-point.Y)<1 then table.insert(points,point) end
            end
        end
    end
    local origin=enemyPosition or spawner.Position
    table.sort(points,function(a,b)
        -- Stay close enough for bees, with the full safety margin.
        return flatDistance(a,origin)<flatDistance(b,origin)
    end)
    return points,floor
end

local function stageForSwarm(spawner, zone, ownBees, generation, monsterType)
    local threshold = swarmTarget(ownBees)
    if not workspace:FindFirstChild("Bees") then return true, threshold, threshold, false end
    local standing = false
    local points=stagingCandidates(spawner,zone)
    if monsterType=="King Beetle" then
        -- Gather bees on the Clover plateau before entering the territory.
        -- Waiting underground provokes the boss before the swarm catches up.
        zone=workspace.FlowerZones:FindFirstChild("Clover Field")
        points={}
        if zone then
            local spot=groundAt(spawner,zone.Position+Vector3.new(0,8,0))
            if spot and spot.Y>spawner.Position.Y+14 then points={spot} end
        end
        API.BossPolicy.status="Gathering swarm above King Beetle cave"
    end
    if monsterType=="Stump Snail" then
        points,zone=API.SnailInteriorPoints()
        API.BossPolicy.status="Waiting for bees inside Stump Field"
    end
    for _, point in ipairs(points) do
        if not alive(generation) then return false, 0, threshold, false end
        local spot = (monsterType=="Stump Snail" or monsterType=="King Beetle") and point or groundAt(spawner,point)
        local ok = spot and pcall(function() teleport(CFrame.new(spot), generation) end)
        if ok then
            standing=true
            if monsterType=="Stump Snail" then runtime.SnailHoldPoint=spot end
            break
        end
    end
    if not standing then
        return false, 0, threshold, false, "no location"
    end
    local deadline = os.clock() + SWARM_WAIT_SECONDS
    local _, hum, root = character()
    local startHp = hum.Health
    local near = beesNear(root.Position, SWARM_RADIUS) or 0
    while alive(generation) and near < threshold and os.clock() < deadline do
        -- The stage sits outside the territory, so a monster already in
        -- Workspace.Monsters is a leftover idle over its spawner. Only
        -- retreat if it leaves the spawner, gets in reach or lands a hit.
        local live = liveMonster(monsterType)
        if live then
            local body = live:FindFirstChild("HumanoidRootPart") or live.PrimaryPart
            if body and monsterType=="Stump Snail" and flatDistance(root.Position,body.Position)<28 then
                local choices=API.SnailInteriorPoints(body.Position)
                if choices[1] then runtime.SnailHoldPoint=choices[1] groundMove(hum,choices[1]) end
            end
            if body and monsterType=="King Beetle" and math.abs(body.Position.Y-root.Position.Y)<16 and Config.DodgeMobs then
                local spot=groundEvadePoint(root,live,monsterProfile(live),zone)
                if not spot then return false,near,threshold,true,"no safe cave route" end
                groundMove(hum,spot)
                runtime.Dodges+=1
                runtime.ThreatName="King Beetle"
                API.BossPolicy.status="Dodging King Beetle while bees arrive"
            end
            if body and monsterType~="Stump Snail" and monsterType~="King Beetle" and (flatDistance(body.Position, spawner.Position)>8
                or flatDistance(root.Position, body.Position)<10) then
                return false, near, threshold, true
            end
        end
        if hum.Health < hum.MaxHealth * 0.55 or (monsterType~="King Beetle" and hum.Health < startHp - 2) then
            return false, near, threshold, true
        end
        if monsterType=="King Beetle" then
            local threat=nearestThreat(root.Position,hum.Health/math.max(1,hum.MaxHealth))
            if threat and Config.DodgeMobs and not dodge(threat,zone,generation) then
                return false,near,threshold,true,"plateau route blocked"
            end
        end
        if monsterType=="Stump Snail" then
            local snail=liveMonster(monsterType)
            local body=snail and (snail:FindFirstChild("HumanoidRootPart") or snail.PrimaryPart)
            API.CollectTabbyToken(zone,generation)
            API.WanderSnail(hum,root,body)
        end
        pcall(Collector.Run)
        waitFor(monsterType=="King Beetle" and .06 or .2, generation)
        near = beesNear(root.Position, SWARM_RADIUS) or 0
    end
    return near >= threshold, near, threshold, false
end

-- A live global boss can already exist on another floor of the map.
-- Walking toward its X/Z from the hive never reaches its arena.
function API.ApproachCombatTarget(target,generation)
    local body=target and target.Parent and (target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart)
    if not body then return false end
    local _,hum,root=character()
    local profile=monsterProfile(target)
    if profile.name=="Stump Snail" then
        local choices,field=API.SnailInteriorPoints(body.Position)
        if not field or not choices[1] then return false end
        local lp=field.CFrame:PointToObjectSpace(root.Position)
        if math.abs(lp.X)<=field.Size.X/2-18 and math.abs(lp.Z)<=field.Size.Z/2-18 and math.abs(lp.Y)<12 then return true end
        runtime.SnailHoldPoint=choices[1]
        teleport(CFrame.new(choices[1]),generation)
        local _,_,arrived=character()
        return inside(field,arrived.Position)
    end
    if profile.name=="King Beetle" then
        local points,floor=API.KingBeetlePoints(body.Position,profile.ring+4)
        runtime.KingEntry=runtime.KingEntry or {}
        runtime.KingEntry.approach={points=#points,player=root.Position,boss=body.Position,safety=profile.safetyRadius,hp=hum.Health}
        if not floor then return false end
        local lp=floor.CFrame:PointToObjectSpace(root.Position)
        local onFloor=math.abs(lp.X)<floor.Size.X/2-8 and math.abs(lp.Z)<floor.Size.Z/2-8
            and math.abs(lp.Y-floor.Size.Y/2-3.2)<5
        if onFloor and flatDistance(root.Position,body.Position)>=profile.safetyRadius then return true end
        if not points[1] then return false end
        API.BossPolicy.status="Entering King Beetle cave at verified safe distance"
        teleport(CFrame.new(points[1]),generation,.08)
        local _,h,arrived=character()
        runtime.KingEntry.arrived={position=arrived.Position,hp=h.Health,distance=flatDistance(arrived.Position,body.Position),expected=points[1]}
        return h.Health>=h.MaxHealth*.55 and flatDistance(arrived.Position,body.Position)>=profile.safetyRadius
    end
    if not API.DodgeGeometry.NeedsApproach(root.Position,body.Position,profile.ring) then return true end
    API.BossPolicy.status="Approaching "..profile.name
    log("CombatTravel","Travelling to "..profile.name.." arena")
    local zones=workspace:FindFirstChild("FlowerZones")
    local zone=profile.name=="Mondo Chick" and zones and zones:FindFirstChild("Mountain Top Field") or zonePartAt(body.Position)
    local floorY=zone and (zone.Position.Y+zone.Size.Y/2+3.2) or body.Position.Y
    local seed={Position=Vector3.new(root.Position.X,floorY,root.Position.Z)}
    local point=safeRingSpot(seed,body.Position,profile,zone)
    if not zone then
        local params=RaycastParams.new()
        params.FilterType=Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances={root.Parent,target}
        params.RespectCanCollide=true
        local hit=workspace:Raycast(Vector3.new(point.X,body.Position.Y+12,point.Z),Vector3.new(0,-60,0),params)
        if not hit then return false end
        point=Vector3.new(point.X,hit.Position.Y+3.2,point.Z)
    end
    teleport(CFrame.new(point),generation)
    if not alive(generation) then return false end
    local _,_,arrived=character()
    local verified=not API.DodgeGeometry.NeedsApproach(arrived.Position,body.Position,profile.ring)
    if verified then runtime.ThreatMob,runtime.ThreatDistance=nil,nil end
    return verified
end

-- Combat: stand close enough for the bees to reach, face the monster and swing.
-- One kill per pass is enough; the plan re-evaluates after every action.
local function combat(action, generation)
    local monsterType = action.monster
    assert(monsterType, "Combat without monster type")
    local stats = Cache:Update()
    if API.BossPolicy:IsBoss(monsterType) then
        local allowed, reason=API.CheckBossLevel(monsterType,stats,action.monsterTarget)
        if not allowed then
            API.BossPolicy:Finish(monsterType,"level blocked")
            log("Combat",monsterType..": "..tostring(reason))
            return false
        end
    end
    local target = action.monsterTarget
    if target then
        local tag=target:FindFirstChild("MonsterType")
        local hum=target:FindFirstChildOfClass("Humanoid")
        if not target.Parent or not tag or tag.Value~=monsterType or not hum or hum.Health<=0 then target=nil end
    end
    target=target or liveMonster(monsterType)
    local spawnPos = nil
    local lootPosition
    local _, startHum = character()
    if monsterType=="King Beetle" and startHum.Health<startHum.MaxHealth*.9 then
        API.BossPolicy:Finish(monsterType,"recover")
        runtime.CombatBackoff=os.clock()+15
        log("Combat","King Beetle: recover to 90% health before entering cave")
        return false
    end
    if not target and startHum.Health < startHum.MaxHealth * 0.55 then
        runtime.CombatBackoff = os.clock() + 10
        log("Combat", monsterType .. ": low health; recover before fighting")
        return false
    end
    if not target then
        local spawner = readySpawner(monsterType, stats)
        if not spawner then
            runtime.CombatBackoff = os.clock() + 30
            log("Combat", monsterType .. " respawning; retry later")
            return false
        end
        local territory = spawner:FindFirstChild("Territory")
        local fallback = territory and territory.Value
        if fallback and not fallback:IsA("BasePart") then fallback = nil end
        local zone = zonePartAt(spawner.Position, fallback and fallback.Position or nil)
        local ownBees = #countBees(stats)
        if ownBees > 0 then
            local ready, near, need, danger, reason = stageForSwarm(spawner, zone, ownBees, generation, monsterType)
            if not alive(generation) then return false end
            if not ready then
                if API.BossPolicy:IsBoss(monsterType) then
                    API.BossPolicy:StageFailed(monsterType,reason or (danger and "unsafe staging" or "swarm not ready"))
                end
                if danger then
                    -- A live monster closed in or hit during staging; leave
                    -- before it reaches the character instead of waiting on
                    -- bees beside it.
                    local hive = hiveRef(2)
                    local spawn = hive and hive:FindFirstChild("SpawnPos")
                    local raw = spawn and spawn.Value
                    local pos = typeof(raw) == "CFrame" and raw.Position or raw
                    if typeof(pos) == "Vector3" then
                        pcall(function() teleport(CFrame.new(pos + Vector3.new(0, 3, 0)), generation) end)
                    end
                    runtime.CombatBackoff = os.clock() + 15
                    log("Combat", monsterType .. " active while waiting; retreating")
                elseif reason then
                    runtime.CombatBackoff = os.clock() + 30
                    log("Combat", "No staging point for " .. monsterType .. "; will not provoke")
                else
                    runtime.CombatBackoff = os.clock() + 15
                    log("Combat", "Bees did not arrive (" .. tostring(near) .. "/" .. tostring(need)
                        .. "); will not provoke " .. monsterType)
                end
                return false
            end
            -- A leftover living monster streams in near the stage; fight that
            -- one directly after the wait instead of stepping into the spawner.
            target = liveMonster(monsterType)
        end
        if not target then
            -- Spawns land when the character is teleported into the trigger; the
            -- trigger is the spawner's own box, so stand dead centre and poll fast.
            spawnPos = monsterType=="Stump Snail" and runtime.SnailHoldPoint or spawnerGround(spawner)
            if not spawnPos then return false end
            if monsterType=="King Beetle" then runtime.KingEntry={beforeSpawnHP=character():FindFirstChildOfClass("Humanoid").Health,spawn=spawnPos} end
            teleport(CFrame.new(spawnPos), generation,monsterType=="King Beetle" and .05 or nil)
            if monsterType=="King Beetle" then
                -- Do not wait for replication at the monster's exact spawn.
                -- Walk out immediately while the server creates the model.
                local escapes=API.KingBeetlePoints(spawner.Position,45)
                local _,hum=character()
                if not escapes[1] then return false end
                groundMove(hum,escapes[1])
                runtime.KingEntry.exit=escapes[1]
            end
            local deadline = os.clock() + Config.CombatSpawnWait
            while alive(generation) and os.clock() < deadline and not target do
                waitFor(0.08, generation)
                target = liveMonster(monsterType)
            end
            if not target then
                if API.BossPolicy:IsBoss(monsterType) then API.BossPolicy:StageFailed(monsterType,"spawn not confirmed") end
                runtime.CombatBackoff = os.clock() + 45
                log("Combat", "No " .. monsterType .. " after waiting; resuming quests")
                return false
            end
        end
    end
    if API.BossPolicy:IsBoss(monsterType) and not API.CheckBossLevel(monsterType,Cache:Update(),target) then
        API.BossPolicy:Finish(monsterType,"level blocked")
        return false
    end
    action.monsterTarget=target
    local immune = target:FindFirstChild("Immune")
    if immune and immune.Value then
        runtime.CombatBackoff = os.clock() + 120
        log("Combat", monsterType .. " is immune; cannot deal damage yet")
        return false
    end
    if not API.ApproachCombatTarget(target,generation) then
        if alive(generation) and API.BossPolicy:IsBoss(monsterType) then API.BossPolicy:StageFailed(monsterType,"arena arrival not verified") end
        return false
    end
    local before = killCount(Cache:Update(), monsterType)
    local isBoss = Config.AutoBosses and API.BossPolicy:IsBoss(monsterType)
    local duration = isBoss and API.BossPolicy:Begin(monsterType) or Config.CombatTimeout
    local deadline = os.clock() + duration
    local initialHum = target:FindFirstChildOfClass("Humanoid")
    local bestHealth = initialHum and initialHum.Health or math.huge
    local lastDamageAt, stalled, vanishedAt = os.clock(), false, nil
    local nextThreatScan = 0
    local lastBodyPos, lastBodyAt, lungeUntil, lastOrbitAt = nil, 0, 0, nil
    local lowHealth, noRoute = false, false
    local routeBlockedSince=nil
    local profile = monsterProfile(target)
    -- Step out to the ring the moment a spawn lands instead of eating the
    -- first hit while the spawn-walk loop finishes its tick.
    do
        local spawnBody = target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart
        local _, _, spawnRoot = character()
        if spawnBody and monsterType~="Stump Snail" and monsterType~="King Beetle" then
            local zone = zonePartAt(spawnBody.Position) or (spawnPos and zonePartAt(spawnPos))
            local spot = safeRingSpot(spawnRoot, spawnBody.Position, profile, zone)
            groundMove(startHum, spot)
            lastBodyPos, lastBodyAt = spawnBody.Position, os.clock()
        end
    end
    while alive(generation) and os.clock() < deadline do
        -- Keep the same instance while it lives; briefly tolerate streaming gaps.
        if not target or not target.Parent then
            target = liveMonster(monsterType)
            if not target then
                vanishedAt = vanishedAt or os.clock()
                if os.clock() - vanishedAt < 3 then waitFor(0.15, generation) continue end
                break
            end
        end
        vanishedAt = nil
        local mh = target:FindFirstChildOfClass("Humanoid")
        if not mh or mh.Health <= 0 then break end
        if isBoss then
            if mh.Health < bestHealth then bestHealth, lastDamageAt = mh.Health, os.clock() end
            runtime.BossHealth = {name=monsterType,health=mh.Health,maxHealth=mh.MaxHealth,secondsLeft=duration<math.huge and math.max(0,math.ceil(deadline-os.clock())) or nil}
            if os.clock() - lastDamageAt >= Config.BossStallSeconds then stalled=true break end
        end
        local _, hum, root = character()
        local bodyNow=target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart
        local needsArrival=bodyNow and API.DodgeGeometry.NeedsApproach(root.Position,bodyNow.Position,monsterProfile(target).ring)
        if bodyNow and monsterType=="Stump Snail" then
            local field=workspace.FlowerZones:FindFirstChild("Stump Field")
            needsArrival=not field or not inside(field,root.Position)
        end
        if needsArrival then
            runtime.BossHealth=nil
            if not API.ApproachCombatTarget(target,generation) then stalled=true break end
            if isBoss then API.BossPolicy.status="Fighting "..monsterType end
            lastDamageAt=os.clock()
            continue
        end
        if runtime.HazardBlocked then noRoute=true break end
        if hum.Health < hum.MaxHealth * 0.55 then
            lowHealth = true
            break
        end
        profile = monsterProfile(target)
        -- Adds and bystander monsters are dodged with their own profile. The
        -- current target is handled below with its wind-up/lunge timing so the
        -- evade never cancels the swing for the whole fight.
        if Config.DodgeMobs then
            local now = os.clock()
            if now >= nextThreatScan then
                nextThreatScan = now + 0.08
                local fraction = hum.Health / math.max(1, hum.MaxHealth)
                local mob, distance = nearestThreat(root.Position, fraction, target)
                runtime.ThreatMob, runtime.ThreatDistance = mob, distance
            end
            local mob, distance = runtime.ThreatMob, runtime.ThreatDistance
            if mob and mob.Parent and distance and now - (runtime.LastDodgeAt or 0) >= Config.DodgeCooldown then
                dodge(mob, nil, generation)
                if not alive(generation) then break end
            end
        end
        local body = target:FindFirstChild("HumanoidRootPart") or target.PrimaryPart
        if body and monsterType=="Stump Snail" then
            lootPosition=body.Position
            local choices,field=API.SnailInteriorPoints(body.Position)
            local held=runtime.SnailHoldPoint
            local lp=field and field.CFrame:PointToObjectSpace(root.Position)
            if not held or flatDistance(root.Position,body.Position)<28 or not lp
                or math.abs(lp.X)>field.Size.X/2-18 or math.abs(lp.Z)>field.Size.Z/2-18 then
                held=choices[1] runtime.SnailHoldPoint=held runtime.SnailWanderAt=0
            end
            if not held then stalled=true break end
            local closing=API.DodgeGeometry.Closest(flat(root.Position),flat(body.Position),mobVelocity(target,body),.65)
            if Config.DodgeMobs and closing<profile.ring then
                local escape=groundEvadePoint(root,target,profile,field)
                if not escape then noRoute=true break end
                groundMove(hum,escape)
                runtime.SnailWanderAt=os.clock()+.4
                runtime.Dodges+=1
            else
                API.CollectTabbyToken(field,generation)
                API.WanderSnail(hum,root,body)
            end
            pcall(API.ClickOnce)
            waitFor(.12,generation)
            continue
        end
        if body then
            lootPosition=body.Position
            if monsterType~="King Beetle" then API.CollectTabbyToken(zonePartAt(body.Position),generation) end
            local now = os.clock()
            local zone = zonePartAt(body.Position)
            if monsterType=="King Beetle" then
                local map=workspace:FindFirstChild("Map")
                local ground=map and map:FindFirstChild("Ground")
                zone=ground and ground:FindFirstChild("BeetleCaveFloor")
            end
            -- Mantis/Spider/Werewolf and the other sidestep families cannot be
            -- out-waited: StartTime only marks the first command and the lunge
            -- lands every cycle. Circle the target the whole fight instead.
            if Config.DodgeMobs and not profile.passive and profile.style ~= "retreat" then
                local dt = lastOrbitAt and math.clamp(now - lastOrbitAt, 0.04, 0.2) or 0.08
                lastOrbitAt = now
                local spot = groundEvadePoint(root,target,profile,zone)
                if not spot then
                    if monsterType=="King Beetle" then
                        routeBlockedSince=routeBlockedSince or now
                        -- Keep the last validated walking command through a
                        -- brief lunge/replication spike, then scan again.
                        if now-routeBlockedSince<.6 then waitFor(.05,generation) continue end
                    end
                    noRoute=true break
                end
                routeBlockedSince=nil
                groundMove(hum,spot)
                runtime.Dodges += 1
                runtime.ThreatName = profile.name
                if now - (runtime.LastDodgeLog or 0) > 5 then
                    runtime.LastDodgeLog = now
                    log("Dodge", "Dodging " .. profile.name .. " (" .. profile.style .. ")")
                end
                pcall(Collector.Run)
                waitFor(0.08, generation)
                continue
            end
            -- Lunge detection: server StartTime gives the attack phase; a burst
            -- of movement faster than WalkSpeed also marks an active jump.
            if lastBodyPos and now - lastBodyAt > 0.015 then
                local speed = (body.Position - lastBodyPos).Magnitude / (now - lastBodyAt)
                if speed > profile.walkSpeed + 8 then lungeUntil = now + 0.4 end
            end
            lastBodyPos, lastBodyAt = body.Position, now
            local age = attackAge(target)
            local closest=API.DodgeGeometry.Closest(flat(root.Position),flat(body.Position),mobVelocity(target,body),.65)
            local danger = not profile.passive and (closest<profile.ring or now <= lungeUntil or
                (age ~= nil and age >= math.max(0, profile.aiming - 0.25)
                    and age <= profile.aiming + profile.lungeDuration + profile.backDelay))
            if danger and Config.DodgeMobs then
                local dist = flatDistance(root.Position, body.Position)
                if dist < profile.trigger then
                    local dir = pickEvadeDir(root.Position, target, profile, zone, profile.hop)
                    local step = math.min(8, profile.hop / 2)
                    local nextPos = root.Position + dir * step
                    if zone then nextPos = clampInside(zone, nextPos) end
                    local escape=groundEvadePoint(root,target,profile,zone)
                    if not escape then noRoute=true break end
                    groundMove(hum,escape)
                    runtime.Dodges += 1
                else
                    root.CFrame = CFrame.lookAt(root.Position,
                        Vector3.new(body.Position.X, root.Position.Y, body.Position.Z))
                end

                runtime.LastDodgeAt = now
                runtime.ThreatName = profile.name
                if now - (runtime.LastDodgeLog or 0) > 5 then
                    runtime.LastDodgeLog = now
                    log("Dodge", "Dodging " .. profile.name .. " (" .. profile.style .. ")")
                end
                pcall(Collector.Run)
                waitFor(0.08, generation)
                continue
            end
            -- Only move when the ring is broken: a hop every step would cancel the
            -- swing animation and drag the character through the monster.
            local spot = safeRingSpot(root, body.Position, profile, zone)
            if flatDistance(root.Position, spot) > 2 then
                local escape=groundEvadePoint(root,target,profile,zone)
                if not escape then noRoute=true break end
                groundMove(hum,escape)
            else
                root.CFrame = CFrame.lookAt(root.Position,
                    Vector3.new(body.Position.X, root.Position.Y, body.Position.Z))
            end
            pcall(Collector.Run)
        end
        waitFor(0.12, generation)
    end
    if monsterType=="King Beetle" and noRoute then
        runtime.KingEntry=runtime.KingEntry or {}
        runtime.KingEntry.routeFailure=runtime.DodgeDiagnostic
    end
    if isBoss then
        local h = target and target:FindFirstChildOfClass("Humanoid")
        local outcome = lowHealth and "recover" or (noRoute and "unreachable" or (stalled and "stalled"
            or (monsterType == "Stump Snail" and os.clock() >= deadline and h and h.Health>0 and "slice" or "finished")))
        API.BossPolicy:Finish(monsterType, outcome)
        runtime.BossHealth = nil
        log("Boss", API.BossPolicy.status)
        if outcome == "slice" or outcome == "stalled" then
            -- Return to the hive before the planner resumes; never idle in the arena.
            local hive = hiveRef(2)
            local spawn = hive and hive:FindFirstChild("SpawnPos")
            local raw = spawn and spawn.Value
            local pos = typeof(raw)=="CFrame" and raw.Position or raw
            if typeof(pos)=="Vector3" and alive(generation) then teleport(CFrame.new(pos+Vector3.new(0,3,0)),generation) end
        end
    end
    -- The Kill frame arrives from the server right after the model disappears.
    local after = killCount(Cache:Update(), monsterType)
    if (lowHealth or noRoute) and alive(generation) then
        -- Retreat before the kill-frame wait: standing beside a live Mantis
        -- for two seconds at 55% HP is how the character died before.
        local hive = hiveRef(2)
        local spawn = hive and hive:FindFirstChild("SpawnPos")
        local raw = spawn and spawn.Value
        local pos = typeof(raw) == "CFrame" and raw.Position or raw
        if typeof(pos) == "Vector3" then
            pcall(function() teleport(CFrame.new(pos + Vector3.new(0, 3, 0)), generation) end)
        end
    end
    if not lowHealth and not noRoute then
        for _ = 1, 10 do
            if after > before then break end
            waitFor(0.2, generation)
            after = killCount(Cache:Update(), monsterType)
        end
    end
    if after > before then
        if API.BossPolicy:IsBoss(monsterType) then API.RecordBossKill(monsterType) end
        runtime.MonstersKilled += after - before
        runtime.MonsterLast = monsterType
        runtime.CombatBackoff = 0
        log("Combat", monsterType .. " derrotado (" .. tostring(after - before) .. ")")
        -- Kill drops (honey, treats, eggs, event tokens) land as a pile at the
        -- corpse and linger only briefly. Sweep the pile now instead of walking
        -- back to the farm and waiting for the next 2 s token tick.

    else
        runtime.CombatBackoff = os.clock() + 20
        log("Combat", "No verified kill for " .. monsterType)
    end
    -- Also sweep when the model vanished but the kill counter arrived late or another bee got credit.
    local targetHum=target and target:FindFirstChildOfClass("Humanoid")
    local disappeared=vanishedAt~=nil or (target and (not target.Parent or (targetHum and targetHum.Health<=0)))
    if Config.AutoTokens and alive(generation) and (after>before or disappeared) then
        local center=lootPosition or lastBodyPos or spawnPos
        if center then
            local zone=zonePartAt(center)
            local job=API.QueueLoot(zone and zone.Name,center,75,"Monster: "..monsterType)
            if not lowHealth then
                runtime.PendingLoot=job
                local ok,err=pcall(function() drainEventLoot(zone,generation) end)
                if not ok then table.insert(runtime.Errors,{at=os.time(),message="Monster loot: "..tostring(err)}) end
            end
        end
    end
    return after > before
end

function API.Inspect()
    local snap = readSnapshot(true)
    local action, blocked = API.Plan(snap)
    return { snapshot = snap, nextAction = action, blocked = blocked, order = questOrder(snap.bees), guide = GUIDE }
end

------------------------------------------------------------------ anti afk

-- Roblox counts real input, not movement: CFrame hops and the collector click
-- never touch the idle timer. VirtualUser does, which is why the pulse exists.
local function antiAFKPulse(reason)
    local injected = pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
    if not injected then
        pcall(function()
            mousemoverel(1, 0)
            mousemoverel(-1, 0)
        end)
    end
    runtime.AntiAFKTicks += 1
    runtime.AntiAFKLast = os.clock()
    return true, tostring(reason or "pulse")
end
API.AntiAFKPulse = antiAFKPulse

local function snapshotGearStatus()
    local g = runtime.LastSnapshot and runtime.LastSnapshot.gear
    if not g then return nil end
    return { name = g.name, owned = g.owned, affordable = g.affordable, reason = g.reason, parked = g.parked, missing = g.missing, total = g.total or #GUIDE.gearPurchases }
end

local function snapshotHiveStatus()
    local h = runtime.LastSnapshot and runtime.LastSnapshot.hive
    if not h then return nil end
    return { bees = h.bees, levelMax = h.levelMax, gifted = h.gifted, duplicates = h.duplicates,
        uselessUngifted = h.uselessUngifted, plantersMissing = h.plantersMissing,
        plantersOwned = h.plantersOwned, levelTarget = h.levelTarget }
end

local function guideStage(snapshot, status)
    local bees = (snapshot and snapshot.bees) or 0
    local owned = (status and status.gear and status.gear.owned) or 0
    local total = #GUIDE.gearPurchases
    if owned >= total then return "Guide gear completed (" .. owned .. "/" .. total .. ")" end
    if owned >= 4 then return "Advanced gear (" .. owned .. "/" .. total .. ")" end
    if bees >= 50 then return "Mixed hive: 50+ bees" end
    if bees >= 40 then return "40–50 bees: planters and Petal Belt" end
    if bees >= 30 then return "30–40 bees: Bubble Mask first" end
    if bees >= 20 then return "20–30 bees: early gear" end
    return "Starting out: fewer than 20 bees"
end

-- Everything the earnings window shows: session uptime, what the run actually
-- produced, and where the account sits against the guide.
function API.GetStats()
    local status = API.GetStatus()
    local snapshot = runtime.LastSnapshot or {}
    local session = runtime.Session
    local core = player.CoreStats
    local uptime = session and math.max(0, os.clock() - session.startedAt) or 0
    local clicks = runtime.PollenClicks - (session and session.clicksStart or 0)
    local completed = #(((Cache:Get() or {}).Quests or {}).Completed or {})
    local action = status.nextAction or {}
    local minutes = math.max(0.01, uptime / 60)
    local memoryInventory={}
    local ownedEggs=(Cache:Get() or {}).Eggs or {}
    for name in pairs(API.MemoryLedger.rewards) do
        if name=="Honey" then memoryInventory[name]=core and core.Honey.Value or 0
        else
            local ok,definition=pcall(EggTypes.Get,name)
            if ok and type(definition)=="table" then memoryInventory[name]=ownedEggs[name] or 0 end
        end
    end
    return {
        running = runtime.Running, state = runtime.State, uptime = uptime,
        honeyNow = core and core.Honey.Value or 0,
        honeyEarned = session and session.earnedHoney or 0,
        pollenEarned = session and session.earnedPollen or 0,
        pollenNow = core and core.Pollen.Value or 0,
        capacity = core and core.Capacity.Value or 0,
        clicks = clicks, clicksPerMinute = clicks / minutes,
        tokens = runtime.TokenCredits - (session and session.tokenStart or 0),
        tokenVisits = runtime.TokenVisits,
        questsDone = completed - (session and session.questsStart or completed),
        questsTotal = completed,
        memoryMatchPlays = API.MemoryLedger.completed,
        memoryMatchRewards = API.MemoryLedger.rewards,
        memoryMatchInventory = memoryInventory,
        quest = action.quest or action.reason,
        field = action.field or snapshot.currentZone or player:GetAttribute("CurrentZone"),
        bees = snapshot.bees, levelMax = snapshot.hive and snapshot.hive.levelMax,
        gifted = snapshot.hive and snapshot.hive.gifted,
        plantersMissing = snapshot.hive and snapshot.hive.plantersMissing,
        gearNext = status.gear and status.gear.name, gearOwned = status.gear and status.gear.owned,
        gearReason = status.gear and status.gear.reason, gearAffordable = status.gear and status.gear.affordable,
        stage = guideStage(snapshot, status),
        dodges = runtime.Dodges, routeLaps = runtime.RouteLaps,
        antiAFK = Config.AutoAntiAFK, antiAFKTicks = runtime.AntiAFKTicks,
        eggsHatched = runtime.EggsHatched, eggLast = runtime.EggLast,
        boss = API.BossPolicy and {message=API.BossPolicy.status,locked=API.BossPolicy.lock,health=runtime.BossHealth,blocked=API.BossPolicy.blocked},
        monstersKilled = runtime.MonstersKilled, monsterLast = runtime.MonsterLast,
        hiveFreeCells = snapshot.hiveFreeCells,
        tickets = ((Cache:Get() or {}).Eggs or {}).Ticket or 0,
        sproutGap = status.sproutGap, sproutMaxGap = status.sproutMaxGap,
        sproutFarmElapsed = status.sproutFarmElapsed, sproutFarmMax = status.sproutFarmMax,
        sproutsAbandoned = status.sproutsAbandoned,
        errors = #runtime.Errors,
    }
end

function API.GetStatus()
    return { running = runtime.Running, busy = runtime.Busy, state = runtime.State, steps = runtime.Steps,
        nextAction = runtime.LastAction, blocked = runtime.Blocked, history = runtime.History,
        errors = runtime.Errors, treatsSpent = runtime.TreatsSpent, guide = GUIDE.source,
        pollenClicks = runtime.PollenClicks, clickState = runtime.ClickState,
        decision = runtime.LastAction and (runtime.LastAction.reason or runtime.LastAction.objective or runtime.LastAction.quest),
        gainAge = runtime.LastVerifiedGain and math.floor(os.clock()-runtime.LastVerifiedGain) or nil,
        fieldPauses = API.GetFieldPauses(),
        questSupport = API.QuestSupport and {message=API.QuestSupport:StatusMessage(),gumdrops=API.QuestSupport.gumdrops,crafts=API.QuestSupport.crafts},
        lootQueue = API.Loot and API.Loot:Status() or {},
        lootUnavailable = API.Loot and API.Loot.expired or 0,
        tabbyPickup = runtime.TabbyPickupState,
        tokenRetries = runtime.TokenRetries or 0, tokenUnverified = runtime.TokenUnverified or 0, pickupState = runtime.TokenPickupState,
        tokenVisits = runtime.TokenVisits, tokenCredits = runtime.TokenCredits, conversion = runtime.Conversion,
        dodges = runtime.Dodges, kingEntry=runtime.KingEntry, dodgeDiagnostic=runtime.DodgeDiagnostic, attackDodge=runtime.AttackDodge, threat = runtime.ThreatName, threatDistance = runtime.ThreatDistance,
        tokenName = runtime.TokenName, tokenKnown = ledgerSize(),
        craftMessage = runtime.CraftMessage, craftsStarted = runtime.CraftsStarted, craftsCollected = runtime.CraftsCollected,
        materials = Materials.report,
        eventKind = runtime.EventKind, eventVisits = runtime.EventVisits,
        eventSeconds = runtime.EventTarget and math.floor(os.clock()-runtime.EventSince) or 0,
        sprout = runtime.SproutName, sproutsPopped = runtime.SproutsPopped,
        sproutsAbandoned = runtime.SproutsAbandoned,
        sproutGap = runtime.LastSproutFarmAt and math.max(0, math.floor(os.clock() - runtime.LastSproutFarmAt)) or 0,
        sproutMaxGap = Config.SproutMaxGapSeconds,
        sproutFarmElapsed = runtime.LastSprout and runtime.LastSproutFarmStartedAt and math.max(0, math.floor(os.clock() - runtime.LastSproutFarmStartedAt)) or 0,
        sproutFarmMax = Config.SproutMaxFarmSeconds,
        sproutOverdue = sproutOverdue(),
        sproutWaiting = runtime.LastAction and runtime.LastAction.kind == "SproutWait" or false,
        routeSource = runtime.RouteSource, routeField = runtime.Route and runtime.Route.field, routePoints = runtime.Route and #runtime.Route.points,
        routeIndex = runtime.Route and runtime.Route.index, routeLaps = runtime.RouteLaps,
        antiAFK = Config.AutoAntiAFK, antiAFKTicks = runtime.AntiAFKTicks,
        antiAFKLast = runtime.AntiAFKLast > 0 and math.floor(os.clock() - runtime.AntiAFKLast) or nil,
        eggsHatched = runtime.EggsHatched, eggBuys = runtime.EggBuys, eggLast = runtime.EggLast,
        hiveFreeCells = runtime.LastSnapshot and runtime.LastSnapshot.hiveFreeCells,
        eggReason = runtime.LastSnapshot and runtime.LastSnapshot.eggReason,
        boss = API.BossPolicy and {message=API.BossPolicy.status,locked=API.BossPolicy.lock,health=runtime.BossHealth,blocked=API.BossPolicy.blocked},
        monstersKilled = runtime.MonstersKilled, monsterLast = runtime.MonsterLast,
        gear = snapshotGearStatus(), gearBought = runtime.GearBought, gearLast = runtime.GearLast,
        treatsBought = runtime.TreatsBought, blueTilt = Config.BlueTilt, macroMode = Config.MacroMode,
        hive = snapshotHiveStatus(), codesDone = runtime.CodesDone, codesTried = runtime.CodesTried,
        codesAccepted = runtime.CodesAccepted,
        sprint = Config.Sprint, version = API.Version,
        sprinklerBadges=API.Progress and API.Progress.report,
        sprinklers = API.SprinklerController and API.SprinklerController:Status(),
        fieldBoost=API.FieldBoostState,
        dispensers=API.DispenserState,
        toys=API.ToyState, bloom=runtime.BloomState, generation=runtime.Generation,
        memoryMatch = runtime.MemoryMatch, memoryMatchPlays = API.MemoryLedger.completed, memoryMatchRewards=API.MemoryLedger.rewards,
        memoryMatchLast = runtime.MemoryMatchLast,
        memoryMatchPlan = runtime.LastSnapshot and runtime.LastSnapshot.memoryMatch or nil }
end

function API.GetLastSnapshot()
    return runtime.LastSnapshot
end

function API.Stop()
    if runtime.AttackWatch then runtime.AttackWatch:Disconnect() runtime.AttackWatch=nil end
    if API.AttackHazards then API.AttackHazards:Stop() end
    if runtime.SpeedHumanoid and runtime.SpeedHumanoid.Parent then runtime.SpeedHumanoid.WalkSpeed=runtime.SpeedBeforeDodge end
    runtime.SpeedHumanoid=nil
    runtime.GroundMotion=nil
    if runtime.GroundMotionBound then
        game:GetService("RunService"):UnbindFromRenderStep("EXA.Kaitun.Ground")
        runtime.GroundMotionBound=false
    end
    if runtime.DodgeHumanoid and runtime.DodgeHumanoid.Parent then
        runtime.DodgeHumanoid.AutoJumpEnabled = runtime.PreviousAutoJump
    end
    runtime.DodgeHumanoid, runtime.PreviousAutoJump = nil, nil
    runtime.Running = false
    runtime.Generation += 1
    local char = player.Character
    local h = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if h and root then h:MoveTo(root.Position) end
    if runtime.ActiveNPC then
        local cam = player.PlayerGui:FindFirstChild("Camera")
        local ctrl = cam and cam:FindFirstChild("Controllers") and cam.Controllers:FindFirstChild("NPC")
        if ctrl and ctrl.ActiveNPC.Value == runtime.ActiveNPC then
            ctrl.ActiveNPC.Value = nil
            cam.CamState.Value = "Default"
        end
        runtime.ActiveNPC = nil
    end
    log("STOPPED", "Stopped; no new actions will be scheduled")
end

function API.Step()
    assert(not runtime.Busy, "An action is already running")
    assert(runtime.Running, "Start the controller before Step")
    local generation = runtime.Generation
    local stepStarted=os.clock()
    runtime.Busy = true
    local ok, result = xpcall(function()
        local respawnDeadline = os.clock() + 25
        while alive(generation) do
            local c = player.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if h and h.Health > 0 and c:FindFirstChild("HumanoidRootPart") then break end
            log("RECOVER", "Waiting for respawn")
            assert(os.clock() < respawnDeadline, "Respawn deadline exceeded")
            assert(waitFor(0.5, generation), "Stopped")
        end
        assert(alive(generation), "Stopped")
        local hivePointer=player:FindFirstChild("Honeycomb")
        if not hivePointer or not hivePointer.Value then
            log("ClaimHive","Claiming an available hive")
            local hives=workspace:FindFirstChild("Honeycombs")
            for _,hive in ipairs(hives and hives:GetChildren() or {}) do
                local owner=hive:FindFirstChild("Owner")
                if owner and not owner.Value then
                    local spawn=hive:FindFirstChild("SpawnPos")
                    if spawn then teleport(spawn.Value,generation) end
                    local claim=RS:FindFirstChild("ClaimHive",true)
                    local id=hive:FindFirstChild("HiveID")
                    if claim and claim:IsA("RemoteEvent") and id then claim:FireServer(id.Value) end
                    waitFor(1,generation)
                    hivePointer=player:FindFirstChild("Honeycomb")
                    if hivePointer and hivePointer.Value then break end
                end
            end
            hivePointer=player:FindFirstChild("Honeycomb")
            if not hivePointer or not hivePointer.Value then
                waitFor(3,generation)
                return {kind="Idle",reason="Waiting for a free hive or verified claim"}
            end
        end
        local snapshot = readSnapshot(false)
        local planStarted=os.clock()
        local action, blocked = API.Plan(snapshot)
        API.Performance.plans+=1
        API.Performance.planSeconds+=os.clock()-planStarted
        -- A quest waiting on a spawner timer is not downtime: between combat
        -- retries the field keeps paying. The blocked list stays on status so
        -- the reason the quest pauses is still visible.
        if action.kind == "Blocked" and Config.AutoFarm then
            local sprout = sproutAction(snapshot)
            if sprout then
                action = sprout
            else
                local field = selectField(snapshot, {})
                if field then
                    action = { kind = "Farm", field = field, reason = "Quest waiting: free farming" }
                end
            end
        end
        runtime.LastAction, runtime.Blocked = action, blocked
        runtime.Steps += 1
        sampleSession()
        log(action.kind, action.quest or action.npc or action.reason or action.field)
        if Config.DryRun then return action end
        -- Cache tables may be updated in place: preserve a numeric baseline.
        local materialBefore
        if action.material then materialBefore={Eggs={[action.material]=(Cache:Update().Eggs or {})[action.material] or 0}} end
        local materialStarted = os.clock()
        if action.kind == "Dialogue" then dialogue(action, generation)
        elseif action.kind == "Farm" then farm(action, generation)
        elseif action.kind == "Convert" then convert(generation)
        elseif action.kind == "Recover" then recover(generation)
        elseif action.kind == "ClaimBadge" then API.CollectEarnedBadge(action,generation)
        elseif action.kind == "QuestPlanter" then API.QuestSupport:RunPlanter(action,generation)
        elseif action.kind == "FeedTreats" then feed(action, generation)
        elseif action.kind == "BuyGear" then buyGear(action, generation)
        elseif action.kind == "CraftStart" or action.kind == "CraftCollect" then craft(action,generation)
        elseif action.kind == "BuyTreats" then buyTreats(action, generation)
        elseif action.kind == "RedeemCodes" then redeemCodes(generation)
        elseif action.kind == "HatchEgg" then hatchEgg(action, generation)
        elseif action.kind == "Dispenser" then API.ClaimDispenser(action,generation)
        elseif action.kind == "UseToy" then API.UseToy(action,generation)
        elseif action.kind == "Bloom" then API.PlayBloom(action,generation)
        elseif action.kind == "MemoryMatch" then memoryMatchPlay(action, generation)
        elseif action.kind == "EventLoot" then
            local zone=action.field and fieldPart(action.field)
            drainEventLoot(zone,generation)
            if not runtime.PendingLoot and API.EventFinished() then releaseEvent("Reward loot sweep finished") end
        elseif action.kind == "Combat" then combat(action, generation)
        end
        if materialBefore then Materials:Record(action,materialBefore,Cache:Update(),os.clock()-materialStarted) end
        API.Progress:Record(action)
        return action
    end, function(e) return tostring(e) end)
    runtime.Busy = false
    local kind=runtime.LastAction and runtime.LastAction.kind or "Startup"
    local metric=API.Performance.actions[kind] or {count=0,seconds=0,errors=0}
    metric.count+=1 metric.seconds+=os.clock()-stepStarted
    if not ok then metric.errors+=1 end
    API.Performance.actions[kind]=metric
    if not ok then
        if not alive(generation) then
            if runtime.Generation == generation and runtime.Running then API.Stop() end
            return false, "Stopped"
        end
        local currentCharacter = player.Character
        local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
        if not currentHumanoid or currentHumanoid.Health <= 0 then
            runtime.FarmObservation = nil
            runtime.ConsecutiveErrors, runtime.SoftErrors, runtime.ErrorBackoff = 0, 0, nil
            if runtime.LastAction and runtime.LastAction.field then
                runtime.FieldBackoff[runtime.LastAction.field] = os.clock() + 180
            end
            local failed=runtime.LastAction
            if failed and failed.kind=="Combat" and API.BossPolicy:IsBoss(failed.monster) then API.BossPolicy:Finish(failed.monster,"death") end
            log("RECOVER", "Character died; waiting for respawn")
            return false, "Waiting for respawn"
        end
        if runtime.LastAction and runtime.LastAction.npc then
            runtime.NPCBackoff[runtime.LastAction.npc] = os.clock() + 60
        end
        table.insert(runtime.Errors, { at = os.time(), message = result })
        if #runtime.Errors > 20 then table.remove(runtime.Errors, 1) end
        log("RECOVER", result)
        -- A missing hive or a rejected hop is a pause, not a broken run: the hive
        -- drops out for a moment on respawn and a hop can land off the platform.
        local soft = false
        for _, pattern in ipairs({ "Owned hive", "activation", "Position correction", "Left selected field", "Hive" }) do
            if string.find(result, pattern, 1, true) then soft = true break end
        end
        runtime.ConsecutiveErrors = (runtime.ConsecutiveErrors or 0) + 1
        if soft then
            runtime.SoftErrors = (runtime.SoftErrors or 0) + 1
            runtime.ErrorBackoff = os.clock() + 2
            -- Eight soft errors in a row used to stop the whole shift. A stuck
            -- teleport is not a reason to clock out: pause, park the action that
            -- failed, and let the next pass take a different route.
            if runtime.SoftErrors >= 8 then
                runtime.SoftErrors = 0
                runtime.ErrorBackoff = os.clock() + 60
                local last = runtime.LastAction
                if last and last.kind == "Combat" then
                    runtime.CombatBackoff = os.clock() + 180
                elseif last and last.field then
                    runtime.FieldBackoff[last.field] = os.clock() + 180
                elseif last and last.npc then
                    runtime.NPCBackoff[last.npc] = os.clock() + 120
                end
                log("RECOVER", "Repeated temporary errors; pausing for 60 s before retrying")
            end
        else
            runtime.SoftErrors = 0
            runtime.ErrorBackoff = os.clock() + 1
            if runtime.ConsecutiveErrors >= 5 then API.Stop() end
        end
    else
        runtime.ConsecutiveErrors, runtime.SoftErrors, runtime.ErrorBackoff = 0, 0, nil
    end
    return ok, result
end

function API.Start(preserveSproutTimer)
    if runtime.Running then return false, "Already running" end
    if runtime.Busy then return false, "Previous action is still finishing" end
    runtime.Running = true
    API.StartAttackWatch()
    runtime.Generation += 1
    local generation = runtime.Generation
    local start = os.clock()
    if not preserveSproutTimer or runtime.LastSproutFarmAt == nil then runtime.LastSproutFarmAt = start end
    local sessionCore = player.CoreStats
    local sessionCompleted = #(((Cache:Get() or {}).Quests or {}).Completed or {})
    runtime.Session = { startedAt = start, honeyStart = sessionCore.Honey.Value, pollenStart = sessionCore.Pollen.Value,
        clicksStart = runtime.PollenClicks, tokenStart = runtime.TokenCredits, questsStart = sessionCompleted,
        earnedHoney = 0, earnedPollen = 0, countedConversion = runtime.ConversionId,
        lastPollen = sessionCore.Pollen.Value, lastHoney = sessionCore.Honey.Value }
    runtime.Deadline = Config.MaxRuntimeSeconds > 0 and (start + Config.MaxRuntimeSeconds) or nil
    log("RUNNING", "Guide-ordered permanent quests")
    task.spawn(function()
        while alive(generation) do
            if Config.MaxRuntimeSeconds > 0 and os.clock() - start >= Config.MaxRuntimeSeconds then API.Stop() break end
            API.Step()
            local pause = Config.TickSeconds
            if runtime.ErrorBackoff then
                local remaining = runtime.ErrorBackoff - os.clock()
                if remaining > pause then pause = remaining end
            end
            if not waitFor(pause, generation) then break end
        end
        if runtime.Generation == generation and runtime.Running then API.Stop() end
    end)
    return true
end

-- Bloom events last about twenty seconds; a combat or loot action can outlive
-- one. Watch for a matching Bloom while busy and restart the live session so
-- the next step picks it before it expires.
task.spawn(function()
    while true do
        task.wait(0.5)
        if runtime.Running and not runtime.BloomPreempting and not runtime.SproutPreempting and Config.AutoQuest and Config.AutoFarm
            and os.clock() >= (runtime.BloomPreemptAt or 0) then
            local snapshot = runtime.LastSnapshot
            local last = runtime.LastAction
            if snapshot and not (last and last.kind == "Bloom") and API.Progress and API.Progress.Order then
                local urgent
                for _, quest in ipairs(API.Progress:Order(snapshot.quests or {})) do
                    if Config.FocusNPC == "" or Config.FocusNPC == quest.npc then
                        for _, objective in ipairs(quest.tasks or {}) do
                            local tag = type(objective.tag) == "table" and objective.tag or {}
                            if not objective.done and objective.kind == "Have Total"
                                and tag[1] == "Petals" and tag[2] == "Caught" and tag[3] then
                                local action = API.BloomPlan(snapshot, tag[3])
                                if action and action.kind == "Bloom" then
                                    urgent = { action = action, color = tag[3], quest = quest }
                                    break
                                end
                            end
                        end
                    end
                    if urgent then break end
                end
                if urgent then
                    runtime.BloomPreempting = true
                    runtime.BloomPreemptAt = os.clock() + 4
                    log("Bloom", "Interrupting for time-limited " .. tostring(urgent.color) .. " Bloom")
                    API.Stop()
                    local deadline = os.clock() + 6
                    while runtime.Busy and os.clock() < deadline do task.wait(0.05) end
                    if not runtime.Busy and not runtime.Running then API.Start(true) end
                    runtime.BloomPreempting = false
                end
            end
        end
    end
end)

-- The sprout gap is a hard limit, not just a planner hint. If a boss,
-- Memory Match or other long action crosses the limit, interrupt it and let
-- the next plan farm an active sprout or wait for one.
task.spawn(function()
    while true do
        task.wait(0.25)
        if runtime.Running and runtime.Busy and not runtime.SproutPreempting and not runtime.BloomPreempting
            and sproutOverdue() then
            local last = runtime.LastAction
            if not sproutInterruptProtected(last) then
                runtime.SproutPreempting = true
                log("Sprout", "Max gap reached; interrupting " .. tostring(last and last.kind or "action"))
                API.Stop()
                local deadline = os.clock() + 6
                while runtime.Busy and os.clock() < deadline do task.wait(0.05) end
                if not runtime.Busy and not runtime.Running then API.Start(true) end
                runtime.SproutPreempting = false
            end
        end
    end
end)

function API.ConvertNow()
    assert(not runtime.Running and not runtime.Busy, "Stop before manual conversion")
    assert(not Config.DryRun, "Disable DryRun before manual conversion")
    runtime.Running, runtime.Busy = true, true
    runtime.Generation += 1
    runtime.Deadline = os.clock() + 900
    local generation = runtime.Generation
    log("Convert", "Manual conversion")
    local ok, result = pcall(convert, generation)
    runtime.Busy = false
    API.Stop()
    if not ok then
        table.insert(runtime.Errors, { at = os.time(), message = tostring(result) })
    end
    if not ok then return false, tostring(result) end
    if not result then return false, "Conversion interrupted; pollen remains" end
    return true, "Conversion finished; backpack empty"
end

function API.FightMonster(monsterType)
    assert(not runtime.Running and not runtime.Busy, "Stop before fighting")
    assert(type(monsterType) == "string" and MonsterTypes.Get(monsterType), "Unknown monster")
    runtime.Running, runtime.Busy = true, true
    runtime.Generation += 1
    local generation = runtime.Generation
    if API.BossPolicy:IsBoss(monsterType) then runtime.Deadline=nil else runtime.Deadline=os.clock()+Config.CombatTimeout+Config.CombatSpawnWait+SWARM_WAIT_SECONDS+10 end
    log("Combat", "Combate manual: " .. monsterType)
    local ok, result = xpcall(function() return combat({ monster = monsterType }, generation) end,
        function(e) return tostring(e) end)
    runtime.Busy = false
    runtime.Deadline = nil
    API.Stop()
    if not ok then table.insert(runtime.Errors, { at = os.time(), message = tostring(result) }) end
    return ok and result == true, tostring(result)
end

function API.SetFPSLimit(value)
    local fps=tonumber(value)
    assert(fps and fps==fps and fps%1==0 and (fps==0 or (fps>=15 and fps<=1000)),"Enter 15-1000 FPS, or 0 for uncapped")
    assert(type(setfpscap)=="function","FPS limiter unavailable in this executor")
    setfpscap(fps)
    Config.FPSLimit=fps
    saveOptions()
    return fps
end

function API.SetOption(name, value)
    if name=="FPSLimit" then if value==-1 then Config.FPSLimit=-1 saveOptions() return end; API.SetFPSLimit(value) return end
    assert(not runtime.Running and not runtime.Busy, "Stop before changing options")
    assert(Config[name] ~= nil and type(value) == type(Config[name]), "Invalid option")
    if name == "QuestGumdropsBudget" then assert(value>=0 and value<=100 and value%1==0,"Gumdrops budget out of range") end
    if name == "QuestCraftBudget" then assert(value>=0 and value<=20 and value%1==0,"Quest craft budget out of range") end
    if name == "EventWorkBudget" then assert(value>=30 and value<=1800,"Event work budget out of range") end
    if name == "TokenMode" then assert(value == "Teleport" or value == "Walk", "TokenMode must be Walk or Teleport") end
    if name == "CollectionMode" then assert(value == "Click" or value == "Collector", "CollectionMode must be Click or Collector") end
    if name == "ClickMode" then assert(value == "Tool" or value == "Swing", "ClickMode must be Tool or Swing") end
    if name == "FocusNPC" then assert(value == "" or NPC_BEES[value] ~= nil, "Unknown permanent quest NPC") end
    if name == "ConvertAt" then assert(value >= 0.5 and value <= 0.99, "ConvertAt out of range") end
    if name == "TokenRadius" then assert(value >= 5 and value <= 35, "TokenRadius out of range") end
    if name == "TokenScanInterval" then assert(value >= 0.1 and value <= 2, "TokenScanInterval out of range") end
    if name == "TokenDwell" then assert(value >= 0.08 and value <= 3, "TokenDwell out of range") end
    if name == "TreatBudget" then assert(value >= runtime.TreatsSpent and value <= 1000 and value % 1 == 0, "TreatBudget out of range") end
    if name == "MemoryMatchHoneyReserve" then
        assert(value >= 0 and value <= 1000000000, "MemoryMatchHoneyReserve out of range")
        value = math.floor(value + 0.5)
    end
    if name == "TickSeconds" then assert(value >= 0.25 and value <= 5, "TickSeconds out of range") end
    if name == "RefreshSeconds" then assert(value >= 1 and value <= 30, "RefreshSeconds out of range") end
    if name == "FarmSlice" then assert(value >= 1 and value <= 20, "FarmSlice out of range") end
    if name == "FarmStallSeconds" then assert(value >= 10 and value <= 600, "FarmStallSeconds out of range") end
    if name == "SprintHop" then assert(value >= 8 and value <= 40, "SprintHop out of range") end
    if name == "SprintInterval" then assert(value >= 0.2 and value <= 1.5, "SprintInterval out of range") end
    if name == "DodgeRadius" then assert(value >= 8 and value <= 30, "DodgeRadius out of range") end
    if name == "DodgeHop" then assert(value >= 8 and value <= 40, "DodgeHop out of range") end
    if name == "DodgeCooldown" then assert(value >= 0.08 and value <= 3, "DodgeCooldown out of range") end
    if name == "DodgePerSlice" then assert(value >= 1 and value <= 10 and value % 1 == 0, "DodgePerSlice out of range") end
    if name == "FleeHealth" then assert(value >= 0.4 and value <= 0.95, "FleeHealth out of range") end
    if name == "TokenChaseRadius" then assert(value >= 30 and value <= 120, "TokenChaseRadius out of range") end
    if name == "SproutRadius" then assert(value >= 6 and value <= 30, "SproutRadius out of range") end
    if name == "SproutMaxGapSeconds" then assert(value >= 30 and value <= 1800, "SproutMaxGapSeconds out of range") end
    if name == "SproutMaxFarmSeconds" then assert(value >= 30 and value <= 1800, "SproutMaxFarmSeconds out of range") end
    if name == "TreatBuyMinimum" then assert(value >= 0 and value <= 10000 and value % 1 == 0, "TreatBuyMinimum out of range") end
    if name == "TreatBuyAmount" then assert(value >= 1 and value <= 1000 and value % 1 == 0, "TreatBuyAmount out of range") end
    if name == "TreatBuyMax" then assert(value >= 0 and value <= 50 and value % 1 == 0, "TreatBuyMax out of range") end
    if name == "TreatHoneyReserve" then assert(value >= 0, "TreatHoneyReserve out of range") end
    if name == "AntiAFKSeconds" then assert(value >= 60 and value <= 900 and value % 1 == 0, "AntiAFKSeconds out of range") end
    if name == "EggBuyType" then assert(value == "Auto" or value == "Silver", "EggBuyType out of range") end
    if name == "EggTicketReserve" then assert(value >= 0 and value <= 10000 and value % 1 == 0, "EggTicketReserve out of range") end
    if name == "SnailFightSeconds" or name == "SnailBreakSeconds" then assert(value>=60 and value<=1800 and value%1==0, "Boss time out of range") end
    if name == "BossStallSeconds" then assert(value>=30 and value<=300 and value%1==0, "Boss stall time out of range") end
    if name == "CombatTimeout" then assert(value >= 15 and value <= 180 and value % 1 == 0, "CombatTimeout out of range") end
    if name == "CombatSpawnWait" then assert(value >= 5 and value <= 90 and value % 1 == 0, "CombatSpawnWait out of range") end
    if name == "EventMaxSeconds" then assert(value >= 10 and value <= 600, "EventMaxSeconds out of range") end
    if name == "EventResumeSeconds" then assert(value >= 5 and value <= 300, "EventResumeSeconds out of range") end
    if name == "MaxRuntimeSeconds" then assert(value >= 0, "Invalid runtime limit") end
    if name == "MenuKey" then
        local keyOk = pcall(function() return Enum.KeyCode[value] end)
        assert(keyOk and value ~= "F6" and value ~= "F7",
            "MenuKey must be at valid key other than F6/F7")
    end
    Config[name] = value
    saveOptions()
end

function API.RunSelfTests()
    local saved, keys = {}, { "AutoConvert", "AutoQuest", "AutoFarm", "AutoTokens", "AutoFeedBasicTreats", "FocusNPC", "TreatBudget", "AutoCodes", "AutoEggs", "AutoCombat", "AutoBosses", "AutoSprouts", "AutoEvents", "EventSprouts", "SproutMaxGapSeconds", "SproutMaxFarmSeconds", "CraftUseRoyalJelly", "AutoDispensers", "AutoMemoryMatch" }
    for _, key in ipairs(keys) do saved[key] = Config[key] end
    local spent = runtime.TreatsSpent
    local codesDoneSaved = runtime.CodesDone
    local fieldBackoffSaved = runtime.FieldBackoff
    local lastSproutFarmSaved = runtime.LastSproutFarmAt
    local planterRetrySaved = API.QuestSupport and API.QuestSupport.planterRetry
    if API.QuestSupport then API.QuestSupport.planterRetry = os.clock() + 3600 end
    runtime.FieldBackoff = {}
    runtime.LastSproutFarmAt = nil
    runtime.CodesDone = true
    Config.AutoConvert, Config.AutoQuest, Config.AutoFarm, Config.AutoTokens, Config.AutoFeedBasicTreats = true, true, true, false, true
    Config.AutoBosses = false
    Config.AutoSprouts = false
    Config.AutoEvents = false
    -- Live dispenser/Memory Match state must not change pure planner assertions.
    Config.AutoDispensers = false
    Config.AutoMemoryMatch = false
    Config.FocusNPC, Config.TreatBudget, runtime.TreatsSpent = "", 100, 0
    local function run()
    local function snapshot()
        return { bees = 16, pollen = 0, capacity = 100, collector = "Magnet", treats = 5,
            cells = { { x = 1, y = 1, level = 3 } }, offers = {}, quests = {},
            fields = { { name = "Blue Flower Field", multiplier = 1, colors = { Blue = 0.7, Red = 0, White = 0.3 } },
                { name = "Dandelion Field", multiplier = 1, colors = { White = 0.85, Red = 0.05, Blue = 0.1 } } } }
    end
    local function taskObjective(kind, extra)
        local o = { kind = kind, goal = 10, current = 0, done = false, description = kind }
        for k, v in pairs(extra or {}) do o[k] = v end
        return o
    end
    local tests = {}
    local s = snapshot()
    s.pollen = 95
    assert(API.Plan(s).kind == "Convert") table.insert(tests, "Full backpack precedes quest travel")
    s = snapshot()
    s.quests = { { name = "Test", npc = "Black Bear", tasks = { taskObjective("Collect Pollen", { color = "Blue" }) } } }
    local colorAction = API.Plan(s)
    assert(colorAction.field == "Blue Flower Field", "Color task got " .. tostring(colorAction.kind) .. "/" .. tostring(colorAction.field) .. ": " .. tostring(colorAction.reason)) table.insert(tests, "Color task chooses matching accessible field")
    s.quests[1].tasks[1].zone = "Pepper Patch"
    local action, blocked = API.Plan(s)
    assert(action.kind == "Blocked" and #blocked == 1) table.insert(tests, "Unavailable field is blocked")
    s.quests[1].tasks = { taskObjective("Collect Pollen", { tag = "Rake" }) }
    assert(API.Plan(s).kind == "Blocked") table.insert(tests, "Wrong collector cannot silently satisfy at tagged task")
    s.quests[1].tasks = { taskObjective("Donate To Wind Shrine") }
    assert(API.Plan(s).kind == "Blocked") table.insert(tests, "Unimplemented objective is explicit; no arbitrary spending")
    s = snapshot()
    s.atOwnHive = true
    s.quests = { { name = "Done", npc = "Black Bear", done = true, tasks = {} } }
    assert(API.Plan(s).kind == "Dialogue") table.insert(tests, "Completed quest selects hand-in")
    s.quests = { { name = "Tutorial", npc = "Mother Bear", tasks = { taskObjective("Use Items", { item = "Treat", goal = 1 }) } } }
    assert(API.Plan(s).kind == "FeedTreats" and API.Plan(s).amount == 1) table.insert(tests, "Treat objective uses only the required amount")
    s.atOwnHive = false
    local awayFeed = API.Plan(s)
    assert(awayFeed.kind ~= "FeedTreats", "Treat feeding must not start away from the hive, got " .. tostring(awayFeed.kind))
    table.insert(tests, "Treat feeding waits until back at own hive")
    assert(rankMap(16)["Mother Bear"] == 1 and rankMap(16)["Onett"] == 2 and rankMap(16)["Science Bear"] == 3)
    assert(rankMap(16)["Polar Bear"] < rankMap(16)["Black Bear"])
    local savedMacro = Config.MacroMode
    Config.MacroMode = false
    assert(rankMap(16)["Polar Bear"] == 1)
    Config.MacroMode = savedMacro
    assert(#GUIDE.codes == 8 and GUIDE.codes[1] == "BeesBuzz123")
    table.insert(tests, "Quest priority follows the guide order and the no-macro Polar rule")
    s = snapshot()
    s.fields[1].risk, s.fields[2].risk = 0, 0
    table.insert(s.fields, { name = "Pineapple Patch", multiplier = 3, risk = 4, colors = { White = 0.9 } })
    assert(selectField(s, { color = "White" }) == "Dandelion Field")
    table.insert(tests, "Weak hive prefers safe white-pollen field over Pineapple")
    table.insert(s.fields, { name = "Pumpkin Patch", multiplier = 3, risk = 1, colors = { White = 0.6 } })
    assert(selectField(s, { color = "White" }) == "Dandelion Field")
    table.insert(tests, "Weak hive does not trade safety for at small Pumpkin yield gain")
    s = snapshot()
    s.health, s.maxHealth = 40, 100
    assert(API.Plan(s).kind == "Recover")
    table.insert(tests, "Low health returns through recovery rather than another farm trip")
    s.health, s.pollen, s.atOwnHive, s.hivePhase = 100, 20, true, "ProducingHoney"
    assert(API.Plan(s).kind == "Convert")
    table.insert(tests, "Partially full backpack finishes active hive conversion")
    local escape = awayFrom(Vector3.zero, Vector3.new(10, 0, 0), 20)
    assert(math.abs(escape.X + 20) < 0.001 and math.abs(escape.Z) < 0.001)
    table.insert(tests, "Dodge lands behind the character, opposite the mob")
    local mob = Instance.new("Model")
    local cfg = Instance.new("Configuration")
    cfg.Name = "Config"
    cfg.Parent = mob
    local attack = Instance.new("NumberValue")
    attack.Name, attack.Value, attack.Parent = "AttackRadius", 8, cfg
    local keptRadius = Config.DodgeRadius
    Config.DodgeRadius = 18
    assert(dodgeArm(mob, monsterProfile(mob).trigger + 1, 1) == false)
    table.insert(tests, "Full-health mob out of dodge radius does not interrupt farming")
    assert(dodgeArm(mob, 10, 1) == true)
    table.insert(tests, "Any live mob inside its reach is dodged")
    assert(dodgeArm(mob, 16, 1) == true and dodgeArm(mob, 16, 0.9) == true)
    assert(dodgeArm(mob, monsterProfile(mob).trigger + 1, 0.4) == false)
    table.insert(tests, "Any enemy inside dodge radius arms the dodge at any health and type")
    Config.DodgeRadius = keptRadius
    mob:Destroy()
    assert(rarityOf("Royal Jelly") > rarityOf("Honey"))
    assert(rarityOf("Ticket") > rarityOf("Blueberry"))
    assert(rarityOf("Honey In Dandelion Field") == 20 and rarityOf(nil) == 25)
    table.insert(tests, "Token rarity ranks jellies and tickets above common drops")
    local field = Instance.new("Part")
    field.Size = Vector3.new(100, 10, 100)
    field.CFrame = CFrame.new(0, 5, 0)
    local clamped = clampInside(field, Vector3.new(400, 8, 0))
    assert(clamped.X < 50 and clamped.X >= 39)
    field:Destroy()
    table.insert(tests, "Sprint and dodge hops stay inside the field bounds")

    local routeField = Instance.new("Part")
    routeField.Size = Vector3.new(120, 10, 80)
    routeField.CFrame = CFrame.new(0, 5, 0)
    local points = routePoints(routeField, 24)
    assert(#points >= 9 and #points % 1 == 0)
    for _, point in ipairs(points) do
        assert(math.abs(point.X) <= 60 and math.abs(point.Z) <= 40)
    end
    assert(points[1].X < points[2].X)
    local rowEnd = 1
    while points[rowEnd] and points[rowEnd].Z == points[1].Z do rowEnd += 1 end
    assert(points[rowEnd + 1].X < points[rowEnd].X)
    routeField:Destroy()
    table.insert(tests, "Parcel route covers the field in at serpentine sweep")

    assert(guideOwned({Eggs={},Totals={Purchases={Eggs={PlasticPlanter=1}}}}, {category="Eggs",type="PlasticPlanter"}))
    local deficits = missingMaterials({{Category="Honey",Amount=100},{Category="Eggs",Type="Oil",Amount=5}}, {Honey=75,Eggs={Oil=2}})
    assert(#deficits==2 and deficits[1].missing==25 and deficits[2].missing==3)
    table.insert(tests, "Guide materials report every deficit and deployed planters remain owned")

    Config.CraftUseRoyalJelly=false
    for _, name in ipairs({"SoftWax","Oil","Enzymes"}) do
        assert(recipePolicy(BlenderRecipes.Get(name))==false)
    end
    assert(recipePolicy(BlenderRecipes.Get("TropicalDrink"))==true)
    table.insert(tests,"Disabling Royal Jelly use blocks target and intermediate recipes")
    Config.CraftUseRoyalJelly=true
    for _,name in ipairs({"SoftWax","HardWax","Oil","Enzymes","Glue","StarJelly"}) do
        assert(recipePolicy(BlenderRecipes.Get(name))==true)
    end
    table.insert(tests,"Enabling Royal Jelly use permits all valid Royal Jelly recipe ingredients")
    local puffZone=Instance.new("Part")
    puffZone.Name,puffZone.Size,puffZone.Anchored="EXAPuffTestField",Vector3.new(100,1,100),true
    puffZone.CFrame,puffZone.Parent=CFrame.new(5000,50,5000),workspace.FlowerZones
    local puffStem=Instance.new("Part")
    puffStem.CFrame=puffZone.CFrame+Vector3.new(10,20,10)
    local approachPoint=eventApproachPoint("Puffshroom",puffStem,puffZone)
    assert(flatDistance(approachPoint,puffStem.Position)<0.01)
    assert(approachPoint.Y==puffZone.Position.Y+puffZone.Size.Y/2+3)
    puffStem.Position=puffZone.Position+Vector3.new(48,20,48)
    assert(flatDistance(eventApproachPoint("Puffshroom",puffStem,puffZone),puffStem.Position)<0.01)
    puffStem.Position=puffZone.Position+Vector3.new(10,20,10)
    assert(eventApproachPoint("Sprout",puffStem,puffZone)==nil)
    table.insert(tests,"Puffshrooms approach the stem on the ground instead of orbiting; sprouts retain their full-field route")
    local nearToken,farToken=Instance.new("Part"),Instance.new("Part")
    nearToken.Anchored,farToken.Anchored=true,true
    nearToken.Position=puffZone.Position+Vector3.new(13,0,10)
    farToken.Position=puffZone.Position+Vector3.new(30,0,10)
    for _, token in ipairs({nearToken,farToken}) do
        local decal=Instance.new("Decal")
        decal.Name,decal.Transparency,decal.Texture,decal.Parent="FrontDecal",0,"rbxassetid://0",token
    end
    nearToken.Parent,farToken.Parent=workspace.Collectibles,workspace.Collectibles
    assert(pickToken(puffZone,farToken.Position,nil,approachPoint,4)==nearToken)
    assert(pickToken(puffZone,farToken.Position,nil)==farToken)
    nearToken:Destroy() farToken:Destroy()
    table.insert(tests,"Active Puffshrooms restrict token pickups to four studs; ordinary loot retains its wider search")
    local testMonsters=Instance.new("Folder")
    local blocker=Instance.new("Model") blocker.Parent=testMonsters
    local tag=Instance.new("StringValue") tag.Name,tag.Value,tag.Parent="MonsterType","Mantis",blocker
    local levelTag=Instance.new("IntValue") levelTag.Name,levelTag.Value,levelTag.Parent="MonsterLevel",4,blocker
    local body=Instance.new("Part") body.Name,body.CFrame,body.Parent="HumanoidRootPart",puffZone.CFrame,blocker
    local hum=Instance.new("Humanoid") hum.Parent=blocker
    local oldCombat=Config.AutoCombat Config.AutoCombat=true
    local selected={kind="Puffshroom",body=puffStem,field=puffZone.Name}
    local mob,mobType=puffBlocker(selected,{cells={{level=7}}},testMonsters)
    assert(mob==blocker and mobType=="Mantis")
    assert(puffBlocker(selected,{cells={{level=1}}},testMonsters)==nil)
    hum.Health=0
    assert(puffBlocker(selected,{cells={{level=7}}},testMonsters)==nil)
    Config.AutoCombat=oldCombat
    testMonsters:Destroy() puffStem:Destroy() puffZone:Destroy()
    table.insert(tests,"Only a live accessible common mob of manageable level is cleared beside a Puffshroom")
    assert(not eventTimedOut("Puffshroom",Config.EventMaxSeconds+1))
    assert(not eventTimedOut("Sprout",Config.EventMaxSeconds+1))
    assert(eventTimedOut("Firefly",Config.EventMaxSeconds+1))
    table.insert(tests,"Puffshrooms continue until disappearance; brief events keep their time budget")
    assert(eventPreempts({score=60},{score=80}))
    assert(not eventPreempts({score=80},{score=60}))
    assert(not eventPreempts({score=80},{score=80}))
    assert(eventPreempts(nil,{score=80}))
    table.insert(tests,"Sprouts preempt fireflies; lower priorities and ties cannot interrupt")
    assert(parseSproutPollen("1,497,638")==1497638)
    assert(parseSproutPollen("27,472")==27472)
    assert(parseSproutPollen("1.5M")==1500000)
    assert(parseSproutPollen("unknown")==nil)
    local ranked={{kind="Sprout",field="B",score=80,remainingPollen=27472},
        {kind="Sprout",field="A",score=80,remainingPollen=1497638}}
    table.sort(ranked,eventRanksBefore)
    assert(ranked[1].remainingPollen==1497638)
    assert(not eventPreempts(ranked[2],ranked[1])) -- Finish the active sprout; avoid equal-priority switching.
    table.insert(tests,"Sprouts rank by highest remaining pollen and keep the active target stable")
    local plan = {}
    for _, item in ipairs(GUIDE.gearPurchases) do table.insert(plan, item.name) end
    assert(plan[1] == "Glider")
    assert(guideOwned({Parachutes={"Glider"}}, GUIDE.gearPurchases[1]))
    assert(not guideOwned({Parachutes={"Parachute"}}, GUIDE.gearPurchases[1]))
    assert(table.find(plan, "Hive Slot 35") < table.find(plan, "Bubble Mask"))
    assert(table.find(plan, "Diamond Mask") < table.find(plan, "Petal Belt"))
    assert(guideSatisfied({UnlockedCells=40}, {category="HiveSlot",target=35}))
    assert(budgetShort({{Category="Eggs",Type="Diamond",Amount=5}}, {Eggs={Diamond=5}}, {Type="Diamond Mask"}) == nil)
    assert(GUIDE.purchasesImplemented == true)
    table.insert(tests, "Photo route interleaves hive milestones and lets Diamond Mask consume its reserved eggs")

    local wallet = { Honey = 100000000, Eggs = { Blueberry = 500, BlueExtract = 50, Oil = 25, Glitter = 15, Diamond = 5, StarJelly = 25 } }
    assert(budgetShort({ { Category = "Honey", Amount = 100000000 } }, wallet) == nil)
    assert(budgetShort({ { Category = "Honey", Amount = 100000001 } }, wallet):find("Missing") ~= nil)
    assert(budgetShort({ { Category = "Eggs", Type = "Diamond", Amount = 1 } }, wallet):find("Reserve") ~= nil)
    wallet.Eggs.Diamond = 6
    assert(budgetShort({ { Category = "Eggs", Type = "Diamond", Amount = 1 } }, wallet) == nil)
    table.insert(tests, "Guide reserves stop purchases from eating the Diamond and Star Jelly budget")

    local savedTilt = Config.BlueTilt
    Config.BlueTilt = true
    local tiltSnap = {
        fields = {
            { name = "White Field", multiplier = 1, colors = { Red = 0, Blue = 0, White = 1 }, risk = 0 },
            { name = "Blue Field", multiplier = 1, colors = { Red = 0, Blue = 1, White = 0 }, risk = 0 },
        },
        cells = { { level = 20 } },
    }
    assert(selectField(tiltSnap, {}) == "Blue Field")
    assert(selectField(tiltSnap, { color = "White" }) == "White Field")
    Config.BlueTilt = savedTilt
    table.insert(tests, "Blue tilt steers free-choice farming but never overrides at tagged colour")

    local codesSnap = snapshot()
    runtime.CodesDone = false
    Config.AutoCodes = true
    assert(API.Plan(codesSnap).kind == "RedeemCodes")
    Config.AutoCodes = false
    assert(API.Plan(codesSnap).kind ~= "RedeemCodes")
    Config.AutoCodes = true
    runtime.CodesDone = true
    table.insert(tests, "Guide codes are redeemed once before quest work")

    local free = hiveFreeCells({ UnlockedCells = 4, Honeycomb = {
        x1 = { y1 = { Type = "Basic" } }, x2 = { y2 = { Type = "Rascal" } } } })
    assert(#free == 2)
    local high = {}
    for x=1,5 do high["x"..x]={} for y=1,5 do high["x"..x]["y"..y]={Type="Basic"} end end
    local beyond = hiveFreeCells({UnlockedCells=26,Honeycomb=high})
    assert(#beyond == 1 and beyond[1].y == 6)
    for _, cell in ipairs(free) do
        assert(not (cell.x == 1 and cell.y == 1) and not (cell.x == 2 and cell.y == 2))
    end
    table.insert(tests, "Free hive cells are unlocked slots minus occupied cells")

    local pick = eggPick({ mode = "Auto", free = 2, eggs = {}, tickets = 120, reserve = 0 })
    assert(pick and pick.type == "Silver" and pick.action == "buy")
    assert(eggPick({ mode = "Auto", free = 2, eggs = {}, tickets = 40 }) == nil)
    assert(eggPick({ mode = "Auto", free = 2, eggs = {}, tickets = 60, reserve = 50 }) == nil)
    local gold = eggPick({ mode = "Gold", free = 1, eggs = {}, tickets = 120 })
    assert(gold == nil)
    assert(eggPick({ mode = "Auto", free = 2, eggs = { Silver = 1 }, tickets = 0 }).action == "use")
    assert(eggPick({ mode = "Auto", free = 0, eggs = { Silver = 1 }, tickets = 500 }) == nil)
    table.insert(tests, "Egg chooser buys Silver with tickets and never hatches without at free cell")

    local eggSnap = snapshot()
    eggSnap.egg = { type = "Silver", action = "buy" }
    eggSnap.hiveFreeCells = 3
    runtime.EggBackoff = 0
    Config.AutoEggs = true
    assert(API.Plan(eggSnap).kind == "HatchEgg")
    Config.AutoEggs = false
    assert(API.Plan(eggSnap).kind ~= "HatchEgg")
    Config.AutoEggs = true
    table.insert(tests, "Plan hatches eggs before gear while at free cell is open")

    assert(respawnLeft(1000, 300, 1100) == 200)
    assert(respawnLeft(1000, 300, 1400) == 0)
    assert(respawnLeft(0, 300, 1400) == 0)
    table.insert(tests, "Respawn clock only blocks at spawner while its timer is running")

    local combatSnap = snapshot()
    combatSnap.quests = { { name = "Combat test", npc = "Commander", done = false, tasks = {
        { kind = "Defeat Monsters", monsterType = "Commando Chick", goal = 1, current = 0,
          done = false, description = "Defeat 1 Commando Chick." } } } }
    Config.AutoCombat = true
    runtime.CombatBackoff = 0
    local combatAction = API.Plan(combatSnap)
    assert(combatAction.kind == "Combat" and combatAction.monster == "Commando Chick")
    assert(combatRange("Mantis") > monsterReach("Mantis") and combatRange("Mantis") == 24)
    assert(combatRange("NoSuchMonster") == 22)
    table.insert(tests, "Combat ring sits 10 studs outside the monster's own attack radius")
    local caveSpawner = workspace:FindFirstChild("MonsterSpawners") and workspace.MonsterSpawners:FindFirstChild("Spider Cave")
    if caveSpawner and caveSpawner:IsA("BasePart") then
        local stand = spawnerGround(caveSpawner)
        assert(math.abs(stand.X - caveSpawner.Position.X) < 0.01)
        assert(stand.Y < caveSpawner.Position.Y and stand.Y > 15, "Spawn spot sits on the floor under the cave trigger")
        table.insert(tests, "Spawn point is cast down to the field floor beneath the trigger")
    end
    Config.AutoCombat = false
    assert(API.Plan(combatSnap).kind ~= "Combat")
    Config.AutoCombat = true
    combatSnap.quests[1].tasks[1].monsterType = "NoSuchMonster"
    local blockedAction, blockedList = API.Plan(combatSnap)
    assert(blockedAction.kind ~= "Combat" and #blockedList >= 1)
    table.insert(tests, "Combat plan fights the monster at quest names and reports the rest as blocked")
    local savedMenuKey = Config.MenuKey
    assert(not pcall(API.SetOption, "MenuKey", "NotAKey"))
    assert(not pcall(API.SetOption, "MenuKey", "F6"))
    assert(not pcall(API.SetOption, "MenuKey", "F7"))
    API.SetOption("MenuKey", "F9")
    assert(Config.MenuKey == "F9")
    API.SetOption("MenuKey", savedMenuKey)
    table.insert(tests, "Menu key option accepts valid keys and rejects F6/F7")
    local function monsterModel(kind, values)
        local model = Instance.new("Model")
        local tag = Instance.new("StringValue")
        tag.Name, tag.Value, tag.Parent = "MonsterType", kind, model
        local cfg = Instance.new("Configuration")
        cfg.Name, cfg.Parent = "Config", model
        for key, value in pairs(values) do
            local v = Instance.new("NumberValue")
            v.Name, v.Value, v.Parent = key, value, cfg
        end
        return model
    end
    local mantis = monsterModel("Mantis", { AttackRadius = 14, LungePower = 50, AimingPeriod = 1.7,
        LungeAttackDuration = 1.8, LungeBackDelay = 0.8, WalkSpeed = 17, AttackPower = 20 })
    local mProfile = monsterProfile(mantis)
    assert(mProfile.style == "sidestep" and mProfile.trigger >= 32 and mProfile.ring >= 26 and mProfile.hop == 20)
    assert(mProfile.aiming == 1.7 and mProfile.lungeDuration == 1.8 and mProfile.walkSpeed == 17)
    assert(dodgeArm(mantis, 20) == true and dodgeArm(mantis, 100) == false)
    local keptDodgeRadius=Config.DodgeRadius
    Config.DodgeRadius=30
    assert(monsterProfile(mantis).trigger>mProfile.trigger,"Raising DodgeRadius extends the monster trigger")
    Config.DodgeRadius=keptDodgeRadius
    mantis:Destroy()
    table.insert(tests, "Mantis dodge profile uses its sidestep ring, reach and wind-up")
    local grassGap=API.DodgeGeometry.LungeGap(Vector3.new(0,0,30),Vector3.new(10,0,30),20,
        Vector3.new(0,0,0),Vector3.new(0,0,1),50,1,.5)
    assert(grassGap>9 and grassGap<11,"Perpendicular step clears the lunge line")
    local lineGap=API.DodgeGeometry.LungeGap(Vector3.new(0,0,25),Vector3.new(0,0,15),20,
        Vector3.new(0,0,0),Vector3.new(0,0,1),50,1,0)
    assert(lineGap<.5,"Walking along the lunge line is rejected")
    local windGap=API.DodgeGeometry.LungeGap(Vector3.new(0,0,10),Vector3.new(20,0,10),20,
        Vector3.new(0,0,0),Vector3.new(0,0,1),50,1,1.5)
    assert(windGap>15,"Wind-up gives time to leave the lunge corridor")
    assert(API.DodgeGeometry.LungeGap(Vector3.new(0,0,10),Vector3.new(0,0,20),20,
        Vector3.new(0,0,0),Vector3.zero,50,1,0)==math.huge,"Missing aim direction never blocks a route")
    table.insert(tests, "Lunge corridor prediction uses direction, reach, timing and wind-up")
    local chick = monsterModel("Chick", { AttackPower = 0, AttackRadius = 4.5 })
    local cProfile = monsterProfile(chick)
    assert(cProfile.passive == true and dodgeArm(chick, 1) == false)
    chick:Destroy()
    table.insert(tests, "Passive chicks are never dodged even inside the trigger")
    local testZone = Instance.new("Part")
    testZone.Name, testZone.Size, testZone.Anchored = "EXATestZone", Vector3.new(100, 1, 100), true
    testZone.CFrame, testZone.Parent = CFrame.new(0, 0, 0), workspace.FlowerZones
    assert(zonePartAt(Vector3.new(0, 2, 0)) == testZone)
    assert(zonePartAt(Vector3.new(200, 2, 0), Vector3.new(10, 2, 10)) == testZone)
    testZone:Destroy()
    table.insert(tests, "Zone lookup finds the field by position even without CurrentZone attribute")
    local orbitRoot = { Position = Vector3.new(26, 10, 0), AssemblyLinearVelocity = Vector3.zero }
    orbitStep(orbitRoot, Vector3.new(0, 10, 0), { ring = 26, walkSpeed = 17 }, nil, 0.08)
    local orbitPos = orbitStep(orbitRoot, Vector3.new(0, 10, 0), { ring = 26, walkSpeed = 17 }, nil, 0.08)
    assert(math.abs(Vector3.new(orbitPos.X, 0, orbitPos.Z).Magnitude - 26) < 0.6)
    assert(math.abs(orbitPos.Z) > 0.5)
    table.insert(tests, "Sidestep orbit circles the target at ring radius")
    local destination = Vector3.new(10,4,20)
    local commanded
    local previousHumanoid, previousAuto = runtime.DodgeHumanoid, runtime.PreviousAutoJump
    local fakeHumanoid = {Jump=true,AutoJumpEnabled=true,MoveTo=function(_,point) commanded=point end}
    assert(groundMove(fakeHumanoid,destination))
    assert(commanded==destination and fakeHumanoid.Jump==false and fakeHumanoid.AutoJumpEnabled==false)
    runtime.DodgeHumanoid, runtime.PreviousAutoJump = previousHumanoid, previousAuto
    table.insert(tests, "Ground dodge uses MoveTo with jumping disabled")
    assert(swarmTarget(26) == 18 and swarmTarget(10) == 8 and swarmTarget(3) == 3)
    table.insert(tests, "Swarm wait asks for most of the hive's bees before at spawn")
    local testSpawner = Instance.new("Part")
    testSpawner.Name, testSpawner.Size, testSpawner.Anchored = "EXATestSpawner", Vector3.new(24, 20, 22), true
    testSpawner.CFrame, testSpawner.Parent = CFrame.new(-20, 30, 0), workspace
    local testStageZone = Instance.new("Part")
    testStageZone.Name, testStageZone.Size, testStageZone.Anchored = "EXAStageZone", Vector3.new(120, 1, 120), true
    testStageZone.CFrame, testStageZone.Parent = CFrame.new(0, 0, 0), workspace
    local stageCandidates = stagingCandidates(testSpawner, testStageZone)
    assert(#stageCandidates == 4)
    assert(math.abs(stageCandidates[1].X + 66) < 0.01 and math.abs(stageCandidates[1].Z) < 0.01)
    assert(math.abs(stageCandidates[1].X) > 60)
    testSpawner:Destroy()
    testStageZone:Destroy()
    table.insert(tests, "Combat stages outside the spawner trigger before provoking at monster")
    local sproutZone = Instance.new("Part")
    sproutZone.Name, sproutZone.Size, sproutZone.Anchored = "EXASproutTestField", Vector3.new(100, 1, 100), true
    sproutZone.CFrame, sproutZone.Parent = CFrame.new(5000, 50, 5000), workspace.FlowerZones
    local fakeSprout = Instance.new("Part")
    fakeSprout.Name, fakeSprout.Anchored, fakeSprout.Transparency = "Sprout", true, 0
    fakeSprout.Size = Vector3.new(4, 4, 4)
    fakeSprout.CFrame = sproutZone.CFrame + Vector3.new(0, 4, 0)
    local growth = Instance.new("IntValue")
    growth.Name, growth.Value, growth.Parent = "GrowthStep", 1, fakeSprout
    fakeSprout.Parent = workspace.Sprouts
    local fakeSpot = Instance.new("Part")
    fakeSpot.Name, fakeSpot.Anchored, fakeSpot.Transparency = "Spotlight", true, 0.85
    fakeSpot.Size, fakeSpot.CFrame, fakeSpot.Parent = Vector3.new(500, 24, 24), sproutZone.CFrame + Vector3.new(0, 26, 0), workspace.Sprouts
    assert(sproutBody(fakeSpot) == nil and sproutBody(fakeSprout) == fakeSprout)
    assert(Config.SproutMaxFarmSeconds == 600, "Default sprout farm limit must be 10 minutes")
    local lastSproutSaved, sproutStartSaved = runtime.LastSprout, runtime.LastSproutFarmStartedAt
    assert(not sproutFarmExpired())
    runtime.LastSprout, runtime.LastSproutFarmStartedAt = fakeSprout, os.clock() - Config.SproutMaxFarmSeconds - 1
    assert(sproutFarmExpired())
    runtime.LastSprout, runtime.LastSproutFarmStartedAt = lastSproutSaved, sproutStartSaved
    table.insert(tests, "Sprout farm limit defaults to ten minutes and expires the worked sprout")
    assert(sproutInterruptProtected({kind="SproutWait"}) and sproutInterruptProtected({kind="Recover"})
        and sproutInterruptProtected({sprout=true}) and not sproutInterruptProtected({kind="Combat"}))
    Config.AutoSprouts = true
    local eventSproutsSaved = Config.EventSprouts
    Config.EventSprouts = true
    runtime.LastSproutFarmAt = nil
    local sproutSnap = snapshot()
    sproutSnap.fields = {
        { name = "EXASproutTestField", multiplier = 1, colors = { Red = 0.2, Blue = 0.2, White = 0.2 }, risk = 0 },
        { name = "EXASproutFallbackField", multiplier = 1, colors = { Red = 0, Blue = 0, White = 1 }, risk = 0 },
    }
    sproutSnap.quests = { { name = "Sprout test", npc = "Black Bear", tasks = { taskObjective("Collect Pollen", { color = "White" }) } } }
    local plannedSprout = API.Plan(sproutSnap)
    assert(plannedSprout.kind == "Farm" and plannedSprout.field == "EXASproutTestField" and plannedSprout.sprout == true)
    Config.AutoEvents = true
    local eventSproutPlan = API.Plan(sproutSnap)
    assert(eventSproutPlan.kind == "Farm" and eventSproutPlan.field == "EXASproutTestField" and eventSproutPlan.sprout == true)
    Config.EventSprouts = false
    local directSproutPlan = API.Plan(sproutSnap)
    assert(directSproutPlan.kind == "Farm" and directSproutPlan.field == "EXASproutTestField" and directSproutPlan.sprout == true)
    runtime.IgnoredSprouts[fakeSprout] = true
    local ignoredPlan = API.Plan(sproutSnap)
    assert(ignoredPlan.kind == "Farm" and ignoredPlan.field == "EXASproutFallbackField",
        "An ignored sprout must not be planned, got " .. tostring(ignoredPlan.field))
    Config.EventSprouts = true
    local ignoredEventPlan = API.Plan(sproutSnap)
    assert(ignoredEventPlan.kind == "Farm" and ignoredEventPlan.field == "EXASproutFallbackField",
        "An ignored sprout must not be scanned as an event, got " .. tostring(ignoredEventPlan.field))
    runtime.IgnoredSprouts[fakeSprout] = nil
    table.insert(tests, "A sprout left at its farm limit is skipped by the planner and event scanner")
    Config.EventSprouts = true
    runtime.LastSproutFarmAt = os.clock() - Config.SproutMaxGapSeconds - 1
    local overdueSproutPlan = API.Plan(sproutSnap)
    assert(overdueSproutPlan.kind == "Farm" and overdueSproutPlan.field == "EXASproutTestField" and overdueSproutPlan.sprout == true)
    local fullSproutSnap = snapshot()
    fullSproutSnap.fields = sproutSnap.fields
    fullSproutSnap.pollen = fullSproutSnap.capacity * 0.95
    local fullSproutPlan = API.Plan(fullSproutSnap)
    assert(fullSproutPlan.kind == "Convert", "Full backpack must convert before an active sprout, got " .. tostring(fullSproutPlan.kind))
    table.insert(tests, "A full backpack converts first instead of livelocking on an active sprout")
    fakeSprout:Destroy()
    fakeSpot:Destroy()
    -- A sprout destroyed between slices must still queue and prioritize its
    -- reward pile over conversion and treat feeding, even outside farmSlice.
    local poppedSprout = Instance.new("Part")
    poppedSprout.Name, poppedSprout.Anchored = "Sprout", true
    poppedSprout.CFrame, poppedSprout.Parent = sproutZone.CFrame, workspace.Sprouts
    runtime.LastSprout = poppedSprout
    runtime.LastSproutField = "EXASproutTestField"
    runtime.LastSproutPos = sproutZone.CFrame.Position + Vector3.new(0, 5, 0)
    runtime.LastSproutName = "Sprout"
    poppedSprout:Destroy()
    local lootSnap = snapshot()
    lootSnap.atOwnHive = true
    lootSnap.pollen = lootSnap.capacity * 0.95
    lootSnap.treats = 5
    lootSnap.quests = { { name = "Treat test", npc = "Mother Bear", tasks = {
        taskObjective("Use Items", { item = "Treat", goal = 1 }) } } }
    local tokensSaved = Config.AutoTokens
    Config.AutoTokens = true
    local poppedPlan = API.Plan(lootSnap)
    local sproutJob = runtime.PendingLoot
    assert(poppedPlan.kind == "EventLoot" and sproutJob and sproutJob.sproutLoot
        and sproutJob.field == "EXASproutTestField",
        "Popped sprout loot must preempt convert and treat feeding, got " .. tostring(poppedPlan.kind))
    assert(runtime.SproutsPopped >= 1 and runtime.LastSprout == nil and runtime.LastSproutField == nil)
    if sproutJob and API.Loot and API.Loot.jobs then
        for i = #API.Loot.jobs, 1, -1 do if API.Loot.jobs[i] == sproutJob then table.remove(API.Loot.jobs, i) end end
    end
    runtime.PendingLoot = nil
    Config.AutoTokens = tokensSaved
    table.insert(tests, "Sprout pop outside the slice queues loot ahead of convert and treats")
    sproutZone:Destroy()
    local fullSnap = snapshot()
    fullSnap.pollen = fullSnap.capacity * 0.95
    local fullWait = API.Plan(fullSnap)
    assert(fullWait.kind == "SproutWait", "Overdue sprout cap must outrank conversion, got " .. tostring(fullWait.kind))
    local waitPlan = API.Plan(sproutSnap)
    assert(waitPlan.kind == "SproutWait" and tostring(waitPlan.reason):find("Waiting for a sprout", 1, true) ~= nil)
    runtime.LastSproutFarmAt = nil
    Config.AutoEvents = false
    Config.EventSprouts = eventSproutsSaved
    local plannedPlain = API.Plan(sproutSnap)
    assert(plannedPlain.kind == "Farm" and plannedPlain.field == "EXASproutFallbackField")
    assert(not pcall(API.SetOption, "SproutMaxGapSeconds", 29))
    assert(not pcall(API.SetOption, "SproutMaxGapSeconds", 1801))
    assert(pcall(API.SetOption, "SproutMaxGapSeconds", 180))
    assert(not pcall(API.SetOption, "SproutMaxFarmSeconds", 29))
    assert(not pcall(API.SetOption, "SproutMaxFarmSeconds", 1801))
    assert(pcall(API.SetOption, "SproutMaxFarmSeconds", 600))
    table.insert(tests, "Sprout farm limit rejects out-of-range values and accepts 600 s")
    table.insert(tests, "Plan prioritizes sprouts over Auto Events and conversion, keeps the cap independent of EventSprouts, and waits after the max sprout gap")
    local totalSnap = snapshot()
    totalSnap.atOwnHive = true
    totalSnap.treats = 5
    totalSnap.quests = { { name = "Total test", npc = "Science Bear", tasks = {
        taskObjective("Have Total", { tag = { "Pollen", "Colors", "White" } }),
        taskObjective("Use Items", { item = "Treat", goal = 1 }),
    } } }
    local totalFirst = API.Plan(totalSnap)
    assert(totalFirst.kind == "FeedTreats", "Expected one-shot task before Have Total grind")
    totalSnap.quests[1].tasks = { taskObjective("Have Total", { tag = { "Pollen", "Colors", "White" } }) }
    local totalOnly = API.Plan(totalSnap)
    assert(totalOnly.kind == "Farm" and totalOnly.field == "Dandelion Field")
    table.insert(tests, "Have Total white pollen farms white flowers only after cheap tasks")
    local boostSaved = Config.BoostSupportQuests
    Config.BoostSupportQuests = false
    totalSnap.quests = {
        { name = "Total first", npc = "Science Bear", tasks = { taskObjective("Have Total", { tag = { "Pollen", "Colors", "White" } }) } },
        { name = "Treat second", npc = "Black Bear", tasks = { taskObjective("Use Items", { item = "Treat", goal = 1 }) } },
    }
    local crossQuest = API.Plan(totalSnap)
    Config.BoostSupportQuests = boostSaved
    assert(crossQuest.kind == "FeedTreats", "Expected short task in a later quest before earlier Have Total grind")
    table.insert(tests, "Short tasks across quests run before any Have Total grind")
    local petalSnap = snapshot()
    petalSnap.quests = { { name = "Petal test", npc = "Polar Bear", tasks = {
        taskObjective("Have Total", { tag = { "Petals", "Caught", "Pink" } }),
    } } }
    local petalPlan = API.Plan(petalSnap)
    assert(petalPlan.kind == "Bloom" or petalPlan.kind == "Farm")
    petalSnap.quests[1].tasks = { taskObjective("Have Total", { tag = { "Unknown", "Thing" } }) }
    local unknownTotal, unknownBlocked = API.Plan(petalSnap)
    assert(unknownTotal.kind == "Blocked" and #unknownBlocked == 1
        and tostring(unknownBlocked[1].reason):find("Have Total objective not implemented", 1, true) ~= nil)
    table.insert(tests, "Have Total petals plan a Bloom and unknown totals stay explicitly blocked")
    return tests
    end
    suppressSave = true
    local ok, result = pcall(run)
    suppressSave = false
    for _, key in ipairs(keys) do Config[key] = saved[key] end
    runtime.TreatsSpent = spent
    runtime.CodesDone = codesDoneSaved
    runtime.FieldBackoff = fieldBackoffSaved
    runtime.LastSproutFarmAt = lastSproutFarmSaved
    if API.QuestSupport then API.QuestSupport.planterRetry = planterRetrySaved end
    assert(ok, result)
    return result
end

if env.BSS_KAITUN and type(env.BSS_KAITUN.Stop) == "function" then
    env.BSS_KAITUN.Stop()
    local deadline = os.clock() + 3
    while env.BSS_KAITUN.GetStatus().busy and os.clock() < deadline do task.wait(0.05) end
    assert(not env.BSS_KAITUN.GetStatus().running and not env.BSS_KAITUN.GetStatus().busy, "Previous runtime did not stop")
end
if env.BSS_KAITUN_UI and type(env.BSS_KAITUN_UI.Destroy) == "function" then
    env.BSS_KAITUN_UI.Destroy()
end
loadLedger()
API.ResolveTabbyTokens()
API.Loot=API.LootFactory({clock=os.clock,available=API.IsLootAvailable,matches=API.LootMatches,
    captureSeconds=function(source) return source and source:find("Monster:",1,true) and 4 or 8 end,
    scan=function() local f=workspace:FindFirstChild("Collectibles") return f and f:GetChildren() or {} end},runtime.PreviousLoot)
runtime.PreviousLoot=nil
API.SprinklerController=API.SprinklerFactory({rs=RS,cache=Cache,config=Config,alive=alive,
    wait=waitFor,character=character,teleport=teleport,
    safe=function(point)
        local char=player.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        return hum and hum.Health>0 and (not Config.DodgeMobs or not nearestThreat(point,hum.Health/math.max(1,hum.MaxHealth)))
    end},runtime.PreviousSprinklers)
runtime.PreviousSprinklers=nil
API.QuestSupport=API.QuestSupportFactory({rs=RS,player=player,config=Config,runtime=runtime,
    cache=Cache,events=Events,queueLoot=API.QueueLoot,selectField=selectField,teleport=teleport,alive=alive,
    cost=costEntries,recipes=BlenderRecipes,policy=recipePolicy,requirements=reqsPass,budget=budgetShort})
function API.RequestPlanterHarvest()
    local planter=API.QuestSupport:OwnedPlanter()
    assert(planter,"No owned planter found")
    API.QuestSupport.harvestRequested=planter.ActorID
    API.QuestSupport.planterRetry=0
    return planter.GrowthPercent
end
if runtime.PreviousQuestBudget then
    API.QuestSupport.gumdrops=runtime.PreviousQuestBudget.gumdrops or 0
    API.QuestSupport.crafts=runtime.PreviousQuestBudget.crafts or 0
    runtime.PreviousQuestBudget=nil
end
if Config.FPSLimit>=0 then pcall(API.SetFPSLimit,Config.FPSLimit) end
env.BSS_KAITUN = API
-- Rejoin only Roblox's disconnect/error dialog, never ordinary game notifications.
function API.GetPrivateRejoinUri()
    local code=Config.PrivateServerLink:match("[?&]code=([%w]+)")
    assert(code and Config.PrivateServerLink:find("https://www.roblox.com/share?",1,true)==1,"Invalid Roblox private-server share link")
    return "roblox://navigation/share_links?code="..code.."&type=Server"
end
function API.OpenPrivateRejoin()
    error("Private-server automatic rejoin unavailable: URL launch blocked; instance joins rejected by Roblox. Open the configured private-server link manually.")
end
function API.ShouldRejoinError(message)
    if type(message)~="string" or message:match("^%s*$") then return false end
    local text=message:lower()
    for _,word in ipairs({"banned","banido","suspendid","moderation","restricted","permission","not authorized"}) do
        if text:find(word,1,true) then return false end
    end
    return true
end
if env.BSS_ERROR_REJOIN_CONNECTION then env.BSS_ERROR_REJOIN_CONNECTION:Disconnect() end
env.BSS_ERROR_REJOIN_GEN=(env.BSS_ERROR_REJOIN_GEN or 0)+1
local rejoinEpoch=env.BSS_ERROR_REJOIN_GEN
local rejoinService=game:GetService("GuiService")
local rejoining=false
local function handleDisconnect()
    if not Config.AutoErrorRejoin or rejoining or not API.ShouldRejoinError(rejoinService:GetErrorMessage()) then return end
    rejoining=true
    task.spawn(function()
        local queued=false
        for attempt=1,6 do
            local delay=attempt==1 and 10 or 45
            for _=1,delay do
                task.wait(1)
                if env.BSS_ERROR_REJOIN_GEN~=rejoinEpoch or not Config.AutoErrorRejoin then rejoining=false return end
            end
            if not API.ShouldRejoinError(rejoinService:GetErrorMessage()) then rejoining=false return end
            log("Rejoin","Disconnect detected; retry "..attempt.."/6")
            local queue=queueonteleport or queue_on_teleport
            if not queued and type(queue)=="function" then
                local cfg=HttpService:JSONEncode(Config)
                local source='local e=getgenv();e.BSS_KAITUN_CONFIG=game:GetService("HttpService"):JSONDecode('..string.format("%q",cfg)..');if not e.BSS_KAITUN then assert(loadstring(readfile("EXA_BeeSwarm_Kaitun.luau")))() end;if not e.BSS_KAITUN.GetStatus().running then e.BSS_KAITUN.Start() end'
                queued=pcall(queue,source)
            end
            local ok,err=pcall(API.OpenPrivateRejoin)
            if not ok then
                log("Rejoin","Private-server launch failed: "..tostring(err))
                rejoining=false
                return
            end
        end
        log("Rejoin","Retry limit reached; reconnect manually")
        rejoining=false
    end)
end
env.BSS_ERROR_REJOIN_CONNECTION=rejoinService.ErrorMessageChanged:Connect(handleDisconnect)
handleDisconnect()

env.BSS_LOOT_OBSERVER_GEN=(env.BSS_LOOT_OBSERVER_GEN or 0)+1
API.LootObserverEpoch=env.BSS_LOOT_OBSERVER_GEN
env.BSS_LOOT_IDS=env.BSS_LOOT_IDS or setmetatable({},{__mode="v"})
env.BSS_LOOT_BODY_IDS=env.BSS_LOOT_BODY_IDS or setmetatable({},{__mode="k"})
function API.TrackCollectible(action,data)
    if type(data)~="table" or data.ID==nil then return end
    API.TabbyTokens:Observe(data)
    if action=="Collect" then
        local body=env.BSS_LOOT_IDS[data.ID]
        if body then API.Loot:Credit(body) env.BSS_LOOT_BODY_IDS[body]=nil end
        env.BSS_LOOT_IDS[data.ID]=nil
    elseif action=="Spawn" and typeof(data.Pos)=="Vector3" then
        local folder=workspace:FindFirstChild("Collectibles")
        local parts=folder and folder:GetChildren() or {}
        for i=#parts,1,-1 do
            local body=parts[i]
            local decal=body:FindFirstChild("FrontDecal")
            if body:IsA("BasePart") and not env.BSS_LOOT_BODY_IDS[body] and decal
                and tostring(decal.Texture)==tostring(data.Icon) and (body.Position-data.Pos).Magnitude<0.5 then
                env.BSS_LOOT_IDS[data.ID]=body env.BSS_LOOT_BODY_IDS[body]=data.ID break
            end
        end
    end
end
if not env.BSS_LOOT_COLLECTIBLE_LISTENER then
    Events.ClientListen("CollectibleEvent",function(action,data)
        local current=env.BSS_KAITUN
        if current and current.TrackCollectible then current.TrackCollectible(action,data) end
    end)
    env.BSS_LOOT_COLLECTIBLE_LISTENER=true
end
task.spawn(function()
    local seen={}
    while env.BSS_LOOT_OBSERVER_GEN==API.LootObserverEpoch do
        if runtime.Running and Config.AutoTokens then
            local char=player.Character
            local root=char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local current={}
                for _,folderName in ipairs(MOB_FOLDERS) do
                    local folder=workspace:FindFirstChild(folderName)
                    for _,mob in ipairs(folder and folder:GetChildren() or {}) do
                        local body=mob:IsA("BasePart") and mob or mob:FindFirstChild("HumanoidRootPart") or (mob:IsA("Model") and mob.PrimaryPart)
                        local hum=mob:FindFirstChildOfClass("Humanoid")
                        if body and flatDistance(body.Position,root.Position)<160 and (not hum or hum.Health>0) then
                            current[mob]={pos=body.Position,source="Monster: "..mobName(mob)}
                        end
                    end
                end
                for _,event in ipairs(scanEvents(runtime.LastSnapshot or {})) do
                    if event.kind=="Sprout" or event.kind=="Puffshroom" then
                        local body=eventBody(event.target,event.kind)
                        if body and flatDistance(body.Position,root.Position)<160 then
                            current[event.target]={pos=body.Position,field=event.field,source=event.kind,kind=event.kind}
                        end
                    end
                end
                for target,data in pairs(seen) do
                    local hum=target:FindFirstChildOfClass("Humanoid")
                    local eventPart=data.kind and eventBody(target,data.kind)
                    local gone=not target.Parent or (hum and hum.Health<=0)
                        or (data.kind and (not eventPart or eventPart.Transparency>=0.99))
                    if not current[target] and gone and flatDistance(data.pos,root.Position)<180 then
                        local zone=data.field or zonePartAt(data.pos)
                        API.QueueLoot(type(zone)=="string" and zone or (zone and zone.Name),data.pos,75,data.source)
                    end
                end
                seen=current
            end
        else seen={} end
        task.wait(0.3)
    end
end)
if Config.AutoStart then API.Start() end
-- One live anti-AFK hook per reload: the old connection and the old timer are
-- retired before the new ones start, otherwise every reload stacks another.
if env.BSS_KAITUN_ANTIAFK then
    pcall(function() env.BSS_KAITUN_ANTIAFK:Disconnect() end)
    env.BSS_KAITUN_ANTIAFK = nil
end
env.BSS_KAITUN_ANTIAFK_GEN = (env.BSS_KAITUN_ANTIAFK_GEN or 0) + 1
local antiAFKGen = env.BSS_KAITUN_ANTIAFK_GEN
if Config.AutoAntiAFK then
    pcall(function()
        env.BSS_KAITUN_ANTIAFK = player.Idled:Connect(function() antiAFKPulse("idled") end)
    end)
    task.spawn(function()
        while env.BSS_KAITUN_ANTIAFK_GEN == antiAFKGen do
            task.wait(math.max(30, Config.AntiAFKSeconds))
            if Config.AutoAntiAFK then antiAFKPulse("timer") end
        end
    end)
end
return API
]==], 'BSS-Kaitun-Core')
local api=coreChunk()
env.BSS_KAITUN_CONFIG=previous
local libraryChunk=compile([==[-- Built by Olivia — https://discord.gg/ojailbreaks
--[=[
MIT License

Copyright (c) 2025 deividcomsono

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


MIT License

Copyright (c) 2025 deividcomsono

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


ISC License

Copyright (c) 2026 Lucide Icons and Contributors

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

---

The following Lucide icons are derived from the Feather project:

airplay, alert-circle, alert-octagon, alert-triangle, aperture, arrow-down-circle, arrow-down-left, arrow-down-right, arrow-down, arrow-left-circle, arrow-left, arrow-right-circle, arrow-right, arrow-up-circle, arrow-up-left, arrow-up-right, arrow-up, at-sign, calendar, cast, check, chevron-down, chevron-left, chevron-right, chevron-up, chevrons-down, chevrons-left, chevrons-right, chevrons-up, circle, clipboard, clock, code, columns, command, compass, corner-down-left, corner-down-right, corner-left-down, corner-left-up, corner-right-down, corner-right-up, corner-up-left, corner-up-right, crosshair, database, divide-circle, divide-square, dollar-sign, download, external-link, feather, frown, hash, headphones, help-circle, info, italic, key, layout, life-buoy, link-2, link, loader, lock, log-in, log-out, maximize, meh, minimize, minimize-2, minus-circle, minus-square, minus, monitor, moon, more-horizontal, more-vertical, move, music, navigation-2, navigation, octagon, pause-circle, percent, plus-circle, plus-square, plus, power, radio, rss, search, server, share, shopping-bag, sidebar, smartphone, smile, square, table-2, tablet, target, terminal, trash-2, trash, triangle, tv, type, upload, x-circle, x-octagon, x-square, x, zoom-in, zoom-out

The MIT License (MIT) (for the icons listed above)

Copyright (c) 2013-present Cole Bemis

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
]=]
local a = (function()
	local a = cloneref or clonereference
	local function cloneref(b: any)
		if typeof(b) ~= "Instance" then
			return b
		end
		if type(a) == "function" then
			local c, d = pcall(a, b)
			if c and typeof(d) == "Instance" then
				return d
			end
		end
		return b
	end
	local b, c = pcall(function()
		return game:GetService("CoreGui")
	end)
	local d = if b and typeof(c) == "Instance" then cloneref(c) else nil
	local e: GuiService = cloneref(game:GetService("GuiService"))
	local f: Players = cloneref(game:GetService("Players"))
	local g: RunService = cloneref(game:GetService("RunService"))
	local h: SoundService = cloneref(game:GetService("SoundService"))
	local i: UserInputService = cloneref(game:GetService("UserInputService"))
	local j: TextService = cloneref(game:GetService("TextService"))
	local k: Teams = cloneref(game:GetService("Teams"))
	local l: TweenService = cloneref(game:GetService("TweenService"))
	local m = getgenv or function()
		return shared
	end
	local n = setclipboard or nil
	local o = protectgui or (syn and syn.protect_gui) or function() end
	local p = gethui or function()
		return d
	end
	local q = f.LocalPlayer or f.PlayerAdded:Wait()
	local r = cloneref(q:GetMouse())
	local s = {}
	local t = {}
	local u = {}
	local v = {}
	local w = {}
	local x = [[https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/]]
	local y = {}
	local z = {
		TransparencyTexture = {
			RobloxId = 139785960036434,
			Path = "Obsidian/assets/TransparencyTexture.png",
			URL = x .. "assets/TransparencyTexture.png",
			Id = nil,
		},
		SaturationMap = {
			RobloxId = 4155801252,
			Path = "Obsidian/assets/SaturationMap.png",
			URL = x .. "assets/SaturationMap.png",
			Id = nil,
		},
		LoadingIcon = {
			RobloxId = 97544096941083,
			Path = "Obsidian/assets/LoadingIcon.png",
			URL = x .. "assets/LoadingIcon.png",
			Id = nil,
		},
		CheckIcon = {
			RobloxId = 97682394690683,
			Path = "Obsidian/assets/CheckIcon.png",
			URL = x .. "assets/CheckIcon.png",
			Id = nil,
		},
	}
	do
		local function RecursiveCreatePath(A: string, B: boolean?)
			if not isfolder or not makefolder then
				return
			end
			local C = A:split("/")
			local D = ""
			if B then
				table.remove(C, #C)
			end
			for E, F in ipairs(C) do
				if not isfolder(D .. F) then
					makefolder(D .. F)
				end
				D = D .. F .. "/"
			end
			return D
		end
		function y.AddAsset(A: string, B: number, C: string, D: boolean?)
			if z[A] ~= nil then
				error(string.format("Asset %q already exists", A))
			end
			assert(typeof(B) == "number", "RobloxAssetId must be a number")
			z[A] = { RobloxId = B, Path = string.format("Obsidian/custom_assets/%s", A), URL = C, Id = nil }
			y.DownloadAsset(A, D)
		end
		function y.GetAsset(A: string)
			if not z[A] then
				return nil
			end
			local B = z[A]
			if B.Id then
				return B.Id
			end
			local C = string.format("rbxassetid://%s", B.RobloxId)
			if getcustomasset then
				local D, E = pcall(getcustomasset, B.Path)
				if D and E then
					C = E
				end
			end
			B.Id = C
			return C
		end
		function y.DownloadAsset(A: string, B: boolean?)
			return false, "offline assets disabled"
		end
		for A, B in z do
			y.DownloadAsset(A)
		end
	end
	local A = {
		LocalPlayer = q,
		IsRobloxFocused = true,
		DevicePlatform = nil,
		IsMobile = false,
		ScreenGui = nil,
		Floats = nil,
		Overlay = nil,
		Window = nil,
		WindowContainer = nil,
		SearchText = "",
		Searching = false,
		GlobalSearch = false,
		LastSearchTab = nil,
		ActiveTab = nil,
		PreviousTab = nil,
		Tabs = {},
		TabButtons = {},
		DependencyBoxes = {},
		KeybindFrame = nil,
		KeybindContainer = nil,
		KeybindToggles = {},
		KeybindMenu = nil,
		Notifications = {},
		NotifySide = "Right",
		NotifyTweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		Dialogues = {},
		ActiveDialog = nil,
		ActiveLoading = nil,
		ContextMenus = {},
		Corners = {},
		SpecificCorners = {},
		TweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		TabTransitionInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		TabSwipeOffset = 26,
		TabSwipeFrom = "bottom",
		WindowAnimationInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		DropdownTransitionInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		KeyPickerTransitionInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		GroupboxTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		RotatingChevronTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		Animations = {
			ToggleWindow = false,
			TabSwitch = false,
			Groupbox = false,
			Dropdown = false,
			KeyPicker = false,
		},
		Toggled = false,
		Unloaded = false,
		Labels = s,
		Buttons = t,
		Toggles = u,
		Options = v,
		ToggleKeybind = Enum.KeyCode.RightControl,
		ShowToggleFrameInKeybinds = true,
		NotifyOnError = false,
		ShowCustomCursor = true,
		ForceCheckbox = false,
		CantDragForced = false,
		DraggableElements = {},
		PopOutSnapDistance = 80,
		PopOutDragThreshold = 8,
		PopOutHoldTime = 0.15,
		Signals = {},
		UnloadSignals = {},
		OriginalMinSize = Vector2.new(480, 360),
		MinSize = Vector2.new(480, 360),
		DPIScale = 1,
		CornerRadius = 8,
		IsLightTheme = false,
		Scheme = {
			BackgroundColor = Color3.fromRGB(11, 12, 16),
			MainColor = Color3.fromRGB(20, 21, 27),
			AccentColor = Color3.fromRGB(140, 105, 255),
			OutlineColor = Color3.fromRGB(38, 40, 51),
			FontColor = Color3.fromRGB(236, 238, 245),
			Font = Font.fromEnum(Enum.Font.GothamMedium),
			RedColor = Color3.fromRGB(255, 72, 84),
			DestructiveColor = Color3.fromRGB(220, 38, 38),
			DarkColor = Color3.new(0, 0, 0),
			WhiteColor = Color3.new(1, 1, 1),
			BackgroundImage = "",
		},
		Registry = {},
		Scales = {},
		ScalesOffset = {},
		OriginalMouseIconEnabled = i.MouseIconEnabled,
		ShowCursorBinding = string.sub(tostring({}), 10),
		ImageManager = y,
		Notify = nil,
		Toggle = nil,
	}
	if g:IsStudio() then
		if i.TouchEnabled and not i.MouseEnabled then
			A.IsMobile = true
			A.OriginalMinSize = Vector2.new(480, 240)
		else
			A.IsMobile = false
			A.OriginalMinSize = Vector2.new(480, 360)
		end
	else
		pcall(function()
			A.DevicePlatform = i:GetPlatform()
		end)
		A.IsMobile = (A.DevicePlatform == Enum.Platform.Android or A.DevicePlatform == Enum.Platform.IOS)
		A.OriginalMinSize = A.IsMobile and Vector2.new(480, 240) or Vector2.new(480, 360)
	end
	local B = {
		Frame = { BorderSizePixel = 0 },
		ImageLabel = { BackgroundTransparency = 1, BorderSizePixel = 0 },
		ImageButton = { AutoButtonColor = false, BorderSizePixel = 0 },
		ScrollingFrame = { BorderSizePixel = 0 },
		TextLabel = { BorderSizePixel = 0, FontFace = "Font", RichText = true, TextColor3 = "FontColor" },
		TextButton = { AutoButtonColor = false, BorderSizePixel = 0, FontFace = "Font", RichText = true, TextColor3 = "FontColor" },
		TextBox = {
			BorderSizePixel = 0,
			FontFace = "Font",
			PlaceholderColor3 = function()
				local B, C, D = A.Scheme.FontColor:ToHSV()
				return Color3.fromHSV(B, C, D / 2)
			end,
			Text = "",
			TextColor3 = "FontColor",
		},
		UIListLayout = { SortOrder = Enum.SortOrder.LayoutOrder },
		UIStroke = {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		},
		Window = {
			Title = "No Title",
			Footer = "No Footer",
			Position = UDim2.fromOffset(6, 6),
			Size = UDim2.fromOffset(720, 600),
			IconSize = UDim2.fromOffset(30, 30),
			AutoShow = true,
			Center = true,
			Resizable = true,
			AlwaysOnTop = false,
			Snapping = false,
			SnapDistance = 28,
			SnapMargin = 8,
			SnapAvoidCoreGui = true,
			SearchbarSize = UDim2.fromScale(1, 1),
			GlobalSearch = false,
			CornerRadius = 4,
			NotifySide = "Right",
			ShowCustomCursor = true,
			Font = Enum.Font.Code,
			ToggleKeybind = Enum.KeyCode.RightControl,
			ShowMobileButtons = true,
			MobileButtonsSide = "Left",
			UnlockMouseWhileOpen = true,
			EnableSidebarResize = false,
			EnableCompacting = true,
			DisableCompactingSnap = false,
			SidebarCompacted = false,
			MinContainerWidth = 256,
			MinSidebarWidth = 128,
			SidebarCompactWidth = 48,
			SidebarCollapseThreshold = 0.5,
			CompactWidthActivation = 128,
			BackgroundImage = "",
			Animations = { ToggleWindow = false, TabSwitch = false, Groupbox = false, Dropdown = false, KeyPicker = false },
			TabTransitionTime = 0.22,
			TabSwipeOffset = 26,
			TabSwipeFrom = "bottom",
			TabButtonsStyle = { Gap = 0, Padding = 0, CornerRadius = 0, Indicator = false, IndicatorWidth = 2, IndicatorHeight = 20 },
		},
		Groupbox = {
			Side = 1,
			Name = "Groupbox",
			IconName = nil,
			Description = nil,
			Visible = true,
			Collapsed = false,
			DisableCollapsing = false,
			MaxHeight = nil,
			PopOut = true,
			MaxPopOutHeight = nil,
			PopOutWidth = nil,
		},
		Tabbox = { Side = 1, Name = nil, MaxHeight = nil, PopOut = true, MaxPopOutHeight = nil, PopOutWidth = nil },
		Settings = { Width = nil },
		Dialog = {
			Title = "Dialog",
			Description = "Description",
			AutoDismiss = true,
			OutsideClickDismiss = true,
			FooterButtons = {},
		},
		Loading = {
			Title = "mspaint",
			Icon = 95816097006870,
			IconSize = UDim2.fromOffset(30, 30),
			LoadingIcon = y.GetAsset("LoadingIcon"),
			LoadingIconColor = nil,
			LoadingIconTweenTime = 1,
			CurrentStep = 0,
			TotalSteps = 10,
			ShowSidebar = false,
			AutoResizeHeight = false,
			AlwaysOnTop = true,
			WindowWidth = 450,
			WindowHeight = 275,
			ContentWidth = 450,
			SidebarWidth = 250,
		},
		Toggle = {
			Text = "Toggle",
			Default = false,
			Callback = function() end,
			Changed = function() end,
			Risky = false,
			Disabled = false,
			Visible = true,
		},
		Input = {
			Text = "Input",
			Default = "",
			Finished = false,
			Numeric = false,
			ClearTextOnFocus = true,
			ClearTextOnBlur = false,
			Placeholder = "",
			AllowEmpty = true,
			EmptyReset = "---",
			Callback = function() end,
			Changed = function() end,
			VerifyValue = nil,
			Disabled = false,
			Visible = true,
		},
		Slider = {
			Text = "Slider",
			Default = 0,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Prefix = "",
			Suffix = "",
			Callback = function() end,
			Changed = function() end,
			Disabled = false,
			Visible = true,
			AllowRightClickInput = true,
		},
		Dropdown = {
			Values = {},
			DisabledValues = {},
			ValueImages = {},
			Multi = false,
			DragSelect = false,
			MaxVisibleDropdownItems = 8,
			KeepDisabledValuePosition = false,
			AutoWidth = false,
			Callback = function() end,
			Changed = function() end,
			Disabled = false,
			Visible = true,
		},
		Viewport = { Object = nil, Camera = nil, Clone = true, AutoFocus = true, Interactive = false, Height = 200, Visible = true },
		Image = {
			Image = "",
			Transparency = 0,
			BackgroundTransparency = 0,
			Color = Color3.new(1, 1, 1),
			RectOffset = Vector2.zero,
			RectSize = Vector2.zero,
			ScaleType = Enum.ScaleType.Fit,
			Height = 200,
			Visible = true,
		},
		Video = { Video = "", Looped = false, Playing = false, Volume = 1, Height = 200, Visible = true },
		UIPassthrough = { Instance = nil, Height = 24, Visible = true },
		KeyPicker = {
			Text = "KeyPicker",
			Default = "None",
			DefaultModifiers = {},
			Blacklisted = {},
			BlacklistedModifiers = {},
			Whitelisted = {},
			WhitelistedModifiers = {},
			Mode = "Toggle",
			Modes = { "Always", "Toggle", "Hold" },
			SyncToggleState = false,
			Callback = function() end,
			ChangedCallback = function() end,
			Changed = function() end,
			Clicked = function() end,
		},
		ColorPicker = { Default = Color3.new(1, 1, 1), Resizable = true, Callback = function() end, Changed = function() end },
	}
	local C = { Bottom = { 0, 1 }, Right = { 1, 0 } }
	local D = { Left = { 0.5, 1 }, Right = { 0.5, 1 } }
	local E = { left = 1, right = 2 }
	local F = { RedColor = "Red", WhiteColor = "White", DarkColor = "Dark" }
	local G = { Red = "RedColor", White = "WhiteColor", Dark = "DarkColor" }
	local function GetSchemeValue(H)
		if not H then
			return nil
		end
		local I = F[H]
		if I and A.Scheme[I] ~= nil then
			A.Scheme[H] = A.Scheme[I]
			A.Scheme[I] = nil
			return A.Scheme[H]
		end
		local J = G[H]
		if J and A.Scheme[J] ~= nil then
			return A.Scheme[J]
		end
		return A.Scheme[H]
	end
	local function GetTextStrokeColor(): Color3
		local H = A.Scheme.FontColor
		return (H.R * 0.299 + H.G * 0.587 + H.B * 0.114) > 0.5 and A.Scheme.DarkColor or A.Scheme.WhiteColor
	end
	local function WaitForEvent(H, I, J)
		local K = Instance.new("BindableEvent")
		local L = H:Once(function(...)
			if not J or typeof(J) == "function" and J(...) then
				K:Fire(true)
			else
				K:Fire(false)
			end
		end)
		task.delay(I, function()
			L:Disconnect()
			K:Fire(false)
		end)
		local M = K.Event:Wait()
		K:Destroy()
		return M
	end
	local function IsMouseInput(H: InputObject, I: boolean?)
		return H.UserInputType == Enum.UserInputType.MouseButton1
			or (I == true and H.UserInputType == Enum.UserInputType.MouseButton2)
			or H.UserInputType == Enum.UserInputType.Touch
	end
	local function IsClickInput(H: InputObject, I: boolean?)
		return IsMouseInput(H, I) and H.UserInputState == Enum.UserInputState.Begin and A.IsRobloxFocused
	end
	local function IsHoverInput(H: InputObject)
		return (H.UserInputType == Enum.UserInputType.MouseMovement or H.UserInputType == Enum.UserInputType.Touch)
			and H.UserInputState == Enum.UserInputState.Change
	end
	local function IsDragInput(H: InputObject, I: boolean?)
		return IsMouseInput(H, I)
			and (H.UserInputState == Enum.UserInputState.Begin or H.UserInputState == Enum.UserInputState.Change)
			and A.IsRobloxFocused
	end
	local function IsMouseClickInput(H: InputObject)
		return H.UserInputType == Enum.UserInputType.MouseButton1
			or H.UserInputType == Enum.UserInputType.MouseButton2
			or H.UserInputType == Enum.UserInputType.MouseButton3
	end
	local function IsMovementInput(H: InputObject)
		return (H.UserInputType == Enum.UserInputType.MouseMovement or H.UserInputType == Enum.UserInputType.Touch)
			and A.IsRobloxFocused
	end
	local function GetTableSize(H: { [any]: any })
		local I = 0
		for J, K in H do
			I += 1
		end
		return I
	end
	local function IsSequentialArray(H: { [any]: any })
		for I in H do
			if typeof(I) ~= "number" or I < 1 or I % 1 ~= 0 then
				return false
			end
		end
		return true
	end
	local function IsDropdownDivider(H: any): boolean
		return typeof(H) == "table" and H.DropdownDivider == true
	end
	function A:DropdownDivider(H: string?)
		return {
			DropdownDivider = true,
			Title = H,
		}
	end
	local function StopTween(H: TweenBase, I: boolean?)
		if not H then
			return
		end
		if H.PlaybackState == Enum.PlaybackState.Playing then
			H:Cancel()
		end
		if I == true then
			pcall(H.Destroy, H)
		end
	end
	local function Trim(H: string)
		return H:match("^%s*(.-)%s*$")
	end
	local function Round(H, I)
		assert(I >= 0, "Invalid rounding number.")
		if I == 0 then
			return math.floor(H)
		end
		return tonumber(string.format("%." .. I .. "f", H))
	end
	local function LowerText(H: string): string
		return (
			H:lower():gsub("[\195\206\208][\128-\191]", function(I)
				local K = utf8.codepoint(I)
				if
					(K >= 0xc0 and K <= 0xde and K ~= 0xd7)
					or (K >= 0x391 and K <= 0x3ab)
					or (K >= 0x410 and K <= 0x42f)
				then
					return utf8.char(K + 32)
				elseif K >= 0x400 and K <= 0x40f then
					return utf8.char(K + 80)
				end
				return I
			end)
		)
	end
	local function FuzzyScore(H: string, I: string): (boolean, number)
		if I == "" then
			return true, 0
		end
		if H == "" then
			return false, 0
		end
		local K = H:find(I, 1, true)
		if K then
			local L = K > 1 and H:sub(K - 1, K - 1) or ""
			local M = K == 1 or L:match("[%s%p_]") ~= nil
			return true, 1e5 - K + (M and 500 or 0) + (I:len() * 5)
		end
		local L, M = {}, {}
		for N in H:gmatch(utf8.charpattern) do
			table.insert(L, N)
		end
		for N in I:gmatch(utf8.charpattern) do
			table.insert(M, N)
		end
		local N, O = #L, #M
		if O > N then
			return false, 0
		end
		local P = 1
		local Q = 0
		local R = 0
		local S = 0
		for T = 1, N do
			if P > O then
				break
			end
			if L[T] == M[P] then
				local U = T > 1 and L[T - 1] or ""
				local V = T == 1 or U:match("[%s%p_]") ~= nil
				R = (S == T - 1) and (R + 1) or 1
				Q += 1 + (V and 6 or 0) + math.min(R - 1, 5) * 3
				S = T
				P += 1
			end
		end
		if P <= O then
			return false, 0
		end
		Q -= (S - O) * 0.05
		return true, Q
	end
	local function NormalizeSearch(H: string): string
		return (H:gsub("%s+", ""))
	end
	local function TryFuzzyMatch(H: any, I: string): (boolean, number)
		if typeof(H) ~= "string" or H == "" then
			return false, 0
		end
		return FuzzyScore(LowerText(H), I)
	end
	local function FuzzyMatchScore(H: any, I: string): number
		if typeof(H) ~= "string" or H == "" then
			return 0
		end
		local K = NormalizeSearch(LowerText(H))
		local L, M = FuzzyScore(K, I)
		if not L then
			return 0
		end
		if K == I then
			M += 1000
		end
		return M
	end
	local function MatchesSearch(H, I: string, K: boolean?): boolean
		if not H then
			return false
		end
		if K then
			return true
		end
		if TryFuzzyMatch(H.Text, I) then
			return true
		end
		if TryFuzzyMatch(H.Tooltip, I) then
			return true
		end
		if TryFuzzyMatch(H.DisabledTooltip, I) then
			return true
		end
		if typeof(H.Values) == "table" then
			local L = 0
			for M, N in H.Values do
				L += 1
				if L > 200 then
					break
				end
				if IsDropdownDivider(N) then
					continue
				end
				if TryFuzzyMatch(N, I) or (typeof(N) ~= "string" and TryFuzzyMatch(tostring(N), I)) then
					return true
				end
				if typeof(M) == "string" and TryFuzzyMatch(M, I) then
					return true
				end
			end
		end
		return false
	end
	local function GetPlayers(H: boolean?)
		local I = f:GetPlayers()
		if H then
			local K = table.find(I, q)
			if K then
				table.remove(I, K)
			end
		end
		table.sort(I, function(K, L)
			return K.Name:lower() < L.Name:lower()
		end)
		return I
	end
	local function GetTeams()
		local H = k:GetTeams()
		table.sort(H, function(I, K)
			return I.Name:lower() < K.Name:lower()
		end)
		return H
	end
	local H = {}
	local I = false
	local K = false
	local L = false
	local function IsTabShown(M): boolean
		if M.ParentTab then
			return M.ParentTab.ActiveSubTab == M and A.ActiveTab == M.ParentTab
		end
		return A.ActiveTab == M
	end
	local function FlushResizes()
		I = false
		local M = H
		H = {}
		if A.Unloaded then
			return
		end
		for N in M do
			if not N.Destroyed then
				N:Resize()
			end
		end
	end
	local function QueueResize(M)
		if not M or M.Destroyed or not M.Resize then
			return
		end
		local N = M.Tab
		if not M.PoppedOut and typeof(N) == "table" and N.Groupboxes and not IsTabShown(N) then
			N.DirtyBoxes = N.DirtyBoxes or {}
			N.DirtyBoxes[M] = true
			return
		end
		H[M] = true
		if I then
			return
		end
		I = true
		task.defer(FlushResizes)
	end
	local function FlushTabLayout(M)
		if not M then
			return
		end
		local N = M.DirtyBoxes
		if N then
			M.DirtyBoxes = nil
			for O in N do
				if not O.Destroyed then
					O:Resize(true)
				end
			end
		end
		if M.ActiveSubTab then
			FlushTabLayout(M.ActiveSubTab)
		end
	end
	local function QueueSearchUpdate()
		if K then
			return
		end
		K = true
		task.defer(function()
			K = false
			if A.Searching and not A.Unloaded then
				A:UpdateSearch(A.SearchText)
			end
		end)
	end
	function A:UpdateDependencyBoxes(M: boolean?)
		if not M then
			if L then
				return
			end
			L = true
			task.defer(A.UpdateDependencyBoxes, A, true)
			return
		end
		L = false
		if A.Unloaded then
			return
		end
		for N, O in A.DependencyBoxes do
			O:Update(true)
		end
		if A.Searching then
			A:UpdateSearch(A.SearchText)
		end
	end
	function A:UpdateAddons(M)
		if not M or not M.Addons then
			return
		end
		for N, O in M.Addons do
			O:Update()
		end
	end
	local function CheckDepbox(M, N, O: boolean?)
		local P = 0
		local Q = 0
		for R, S in M.Elements do
			if S.Type == "Divider" then
				S.Holder.Visible = false
				continue
			elseif S.SubButton then
				local T = false
				if MatchesSearch(S, N, O) and S.Visible then
					T = true
					Q = math.max(Q, FuzzyMatchScore(S.Text, N))
				else
					S.Base.Visible = false
				end
				if MatchesSearch(S.SubButton, N, O) and S.SubButton.Visible then
					T = true
					Q = math.max(Q, FuzzyMatchScore(S.SubButton.Text, N))
				else
					S.SubButton.Base.Visible = false
				end
				S.Holder.Visible = T
				if T then
					P += 1
				end
				continue
			end
			if S.Text and MatchesSearch(S, N, O) and S.Visible then
				S.Holder.Visible = true
				P += 1
				Q = math.max(Q, FuzzyMatchScore(S.Text, N))
			else
				S.Holder.Visible = false
			end
		end
		for R, S in M.DependencyBoxes do
			if not S.Visible then
				continue
			end
			local T, U = CheckDepbox(S, N, O)
			P += T
			if U > Q then
				Q = U
			end
		end
		M.Holder.Visible = P > 0
		return P, Q
	end
	local function RestoreDepbox(M)
		for N, O in M.Elements do
			O.Holder.Visible = O.Visible ~= false
			if O.SubButton then
				O.Base.Visible = O.Visible
				O.SubButton.Base.Visible = O.SubButton.Visible
			end
		end
		for N, O in M.DependencyBoxes do
			RestoreDepbox(O)
		end
		M.Holder.Visible = M.Visible
		if M.Visible then
			M:Resize()
		end
	end
	function SyncPopOutVisibility(M: any)
		if not M.PopOutFloat then
			return
		end
		M.PopOutFloat.Visible = M.BoxHolder.Visible ~= false and M.Visible ~= false
	end
	local function RegisterPopOutClone(M: Instance, N: Instance)
		local O = A.Registry[M]
		if O then
			local P = {}
			for Q, R in O do
				if Q ~= "FontFace" then
					P[Q] = R
				end
			end
			if next(P) then
				A.Registry[N] = P
			end
		end
		local P = M:GetChildren()
		local Q = N:GetChildren()
		for R = 1, math.min(#P, #Q) do
			RegisterPopOutClone(P[R], Q[R])
		end
	end
	local function DimPopOutClone(M: GuiObject)
		for N, O in M:QueryDescendants("TextLabel, TextButton, TextBox") do
			O.TextTransparency = math.max(O.TextTransparency, 0.45)
		end
		for N, O in M:QueryDescendants("ImageLabel, ImageButton") do
			O.ImageTransparency = math.max(O.ImageTransparency, 0.45)
		end
		for N, O in M:QueryDescendants("GuiButton") do
			O.Active = false
			O.AutoButtonColor = false
		end
	end
	local function IsScreenPointOutsideMain(M: Vector2): boolean
		local N = A.Window and A.Window.MainFrame
		if not N or not A.Toggled or not N.Visible then
			return true
		end
		return not A:MouseIsOverFrame(N, M)
	end
	local function GetTopFloatAt(M: Vector2): GuiObject?
		local N: GuiObject? = nil
		local O = -math.huge
		local P = A.Floats
		for Q, R in A.DraggableElements do
			if not R or not R.Parent or not R.Visible then
				continue
			end
			if P and R.Parent ~= P then
				continue
			end
			if not A:MouseIsOverFrame(R, M) then
				continue
			end
			local S = tonumber(select(
				2,
				pcall(function()
					return R:GetSiblingIndex()
				end)
			)) or 0
			local T = R.ZIndex * 100000 + S
			if T >= O then
				O = T
				N = R
			end
		end
		return N
	end
	local function GetPopOutBodyMaxHeight(M: any, N: number): number
		local O = M.PopOutFloat
		local P = A.ScreenGui
		if not O or not P then
			return math.huge
		end
		local Q = 12 * A.DPIScale
		local R = P.AbsolutePosition.Y + P.AbsoluteSize.Y - Q
		local S = math.min(R - O.AbsolutePosition.Y, P.AbsoluteSize.Y * 0.9)
		local T = math.max(0, S / A.DPIScale - N)
		local U = M.PopOutMaxHeight
		if typeof(U) == "number" then
			return math.min(T, math.max(0, U))
		end
		return T
	end
	local function ApplySearchToTab(M, N)
		if not M then
			return false, 0
		end
		local O = false
		local P = 0
		local Q = TryFuzzyMatch(M.Name, N) or TryFuzzyMatch(M.Description, N)
		P = math.max(P, FuzzyMatchScore(M.Name, N), FuzzyMatchScore(M.Description, N))
		for R, S in M.Groupboxes do
			if S.Visible == false then
				continue
			end
			local T = Q or (TryFuzzyMatch(S.Name, N) or TryFuzzyMatch(S.Description, N))
			P = math.max(P, FuzzyMatchScore(S.Name, N), FuzzyMatchScore(S.Description, N))
			local U = 0
			for V, W in S.Elements do
				if W.Type == "Divider" then
					W.Holder.Visible = false
					continue
				elseif W.SubButton then
					local X = false
					if MatchesSearch(W, N, T) and W.Visible then
						X = true
						P = math.max(P, FuzzyMatchScore(W.Text, N))
					else
						W.Base.Visible = false
					end
					if MatchesSearch(W.SubButton, N, T) and W.SubButton.Visible then
						X = true
						P = math.max(P, FuzzyMatchScore(W.SubButton.Text, N))
					else
						W.SubButton.Base.Visible = false
					end
					W.Holder.Visible = X
					if X then
						U += 1
					end
					continue
				end
				if W.Text and MatchesSearch(W, N, T) and W.Visible then
					W.Holder.Visible = true
					U += 1
					P = math.max(P, FuzzyMatchScore(W.Text, N))
				else
					W.Holder.Visible = false
				end
			end
			for V, W in S.DependencyBoxes do
				if not W.Visible then
					continue
				end
				local X, Y = CheckDepbox(W, N, T)
				U += X
				if Y > P then
					P = Y
				end
			end
			if U > 0 then
				QueueResize(S)
				O = true
			end
			S.BoxHolder.Visible = U > 0
			SyncPopOutVisibility(S)
		end
		for R, S in M.Tabboxes do
			local T = 0
			local U = {}
			local V = {}
			for W, X in S.Tabs do
				U[X] = 0
				local Y = Q or TryFuzzyMatch(X.Name, N)
				local Z = FuzzyMatchScore(X.Name, N)
				P = math.max(P, Z)
				for _, aa in X.Elements do
					if aa.Type == "Divider" then
						aa.Holder.Visible = false
						continue
					elseif aa.SubButton then
						local ab = false
						if MatchesSearch(aa, N, Y) and aa.Visible then
							ab = true
							local ac = FuzzyMatchScore(aa.Text, N)
							Z = math.max(Z, ac)
							P = math.max(P, ac)
						else
							aa.Base.Visible = false
						end
						if MatchesSearch(aa.SubButton, N, Y) and aa.SubButton.Visible then
							ab = true
							local ac = FuzzyMatchScore(aa.SubButton.Text, N)
							Z = math.max(Z, ac)
							P = math.max(P, ac)
						else
							aa.SubButton.Base.Visible = false
						end
						aa.Holder.Visible = ab
						if ab then
							U[X] += 1
						end
						continue
					end
					if aa.Text and MatchesSearch(aa, N, Y) and aa.Visible then
						aa.Holder.Visible = true
						U[X] += 1
						local ab = FuzzyMatchScore(aa.Text, N)
						Z = math.max(Z, ab)
						P = math.max(P, ab)
					else
						aa.Holder.Visible = false
					end
				end
				for aa, ab in X.DependencyBoxes do
					if not ab.Visible then
						continue
					end
					local ac, _ = CheckDepbox(ab, N, Y)
					U[X] += ac
					Z = math.max(Z, _)
					P = math.max(P, _)
				end
				V[X] = Z
			end
			local aa = nil
			local ab = -1
			for ac, W in U do
				ac.ButtonHolder.Visible = W > 0
				if W > 0 then
					T += 1
					O = true
					local X = V[ac] or 0
					if X > ab then
						ab = X
						aa = ac
					end
				end
			end
			local ac = S.ActiveTab
			local W = ac and (U[ac] or 0) > 0
			local X = ac and (V[ac] or -1) or -1
			if W and X >= ab then
				ac:Resize()
			elseif aa then
				aa:Show()
			end
			S.BoxHolder.Visible = T > 0
			SyncPopOutVisibility(S)
		end
		return O, P
	end
	local function ResetTab(aa)
		if not aa then
			return
		end
		for ab, ac in aa.Groupboxes do
			for M, N in ac.Elements do
				N.Holder.Visible = N.Visible ~= false
				if N.SubButton then
					N.Base.Visible = N.Visible
					N.SubButton.Base.Visible = N.SubButton.Visible
				end
			end
			for M, N in ac.DependencyBoxes do
				RestoreDepbox(N)
			end
			QueueResize(ac)
			ac.BoxHolder.Visible = ac.Visible ~= false
			SyncPopOutVisibility(ac)
		end
		for ab, ac in aa.Tabboxes do
			for M, N in ac.Tabs do
				for O, P in N.Elements do
					P.Holder.Visible = P.Visible ~= false
					if P.SubButton then
						P.Base.Visible = P.Visible
						P.SubButton.Base.Visible = P.SubButton.Visible
					end
				end
				for O, P in N.DependencyBoxes do
					RestoreDepbox(P)
				end
				N.ButtonHolder.Visible = true
			end
			if ac.ActiveTab then
				ac.ActiveTab:Resize()
			end
			ac.BoxHolder.Visible = true
			SyncPopOutVisibility(ac)
		end
	end
	function A:UpdateSearch(aa)
		A.SearchText = aa
		local ab = {}
		for ac, M in A.Tabs do
			if typeof(M) == "table" and not M.IsKeyTab and not M.IsCustomTab and not M.HasSubTabs then
				table.insert(ab, M)
			end
		end
		for ac, M in ab do
			ResetTab(M)
		end
		local ac = NormalizeSearch(LowerText(aa))
		if Trim(ac) == "" then
			A.Searching = false
			A.LastSearchTab = nil
			return
		end
		if not A.GlobalSearch and A.ActiveTab and A.ActiveTab.IsKeyTab then
			A.Searching = false
			A.LastSearchTab = nil
			return
		end
		A.Searching = true
		local M = nil
		local N = -1
		local O = -1
		local P = false
		local Q = A.ActiveTab and (A.ActiveTab.ActiveSubTab or A.ActiveTab)
		for R, S in ab do
			local T, U = ApplySearchToTab(S, ac)
			if not T then
				continue
			end
			if S == Q then
				P = true
				O = U
			end
			if U > N then
				N = U
				M = S
			end
		end
		if not A.GlobalSearch then
			for R, S in ab do
				if S ~= M then
					ResetTab(S)
				end
			end
		end
		local R = P and O >= N
		if R and A.ActiveTab then
			A.ActiveTab:RefreshSides()
		elseif M then
			local S = aa
			task.defer(function()
				if A.SearchText ~= S then
					return
				end
				local T = A.ActiveTab and (A.ActiveTab.ActiveSubTab or A.ActiveTab)
				if T ~= M then
					M:Show()
				elseif A.ActiveTab then
					A.ActiveTab:RefreshSides()
				end
			end)
		end
		A.LastSearchTab = nil
	end
	function A:AddToRegistry(aa, ab)
		A.Registry[aa] = ab
	end
	function A:RemoveFromRegistry(aa)
		A.Registry[aa] = nil
	end
	function A:UpdateColorsUsingRegistry()
		for aa, ab in A.Registry do
			for ac, M in ab do
				local N = GetSchemeValue(M)
				if N or typeof(M) == "function" then
					aa[ac] = N or M()
				end
			end
		end
	end
	function A:SetDPIScale(aa: number)
		A.DPIScale = aa / 100
		A.MinSize = A.OriginalMinSize * A.DPIScale
		for ab, ac in A.Scales do
			ac.Scale = A.DPIScale - (tonumber(A.ScalesOffset[ac]) or 0)
		end
		for ab, ac in v do
			if ac.Type == "Dropdown" then
				ac:RecalculateListSize()
				ac:RefreshPool()
			end
		end
		for ab, ac in A.Notifications do
			ac:Resize()
		end
	end
	function A:GiveSignal(aa: RBXScriptConnection | RBXScriptSignal)
		local ab = typeof(aa)
		if aa and (ab == "RBXScriptConnection" or ab == "RBXScriptSignal") then
			table.insert(A.Signals, aa)
		end
		return aa
	end
	function IsValidCustomIcon(aa: string)
		return typeof(aa) == "string"
			and (
				aa:match("^rbxasset://textures/")
				or aa:match("roblox%.com/asset/%?id=")
				or aa:match("rbxthumb://type=")
			)
	end
	local function IsCustomAssetIcon(aa: string, ab: boolean)
		return typeof(aa) == "string"
			and (
				aa:match("^content://")
				or (aa:match("^rbxasset://%x+/") or aa:match("^rbxasset://[^/]+/"))
				or (ab == true and aa:match("^rbxassetid://"))
			)
	end
	type Icon = {
		Url: string,
		Id: number,
		IconName: string,
		ImageRectOffset: Vector2,
		ImageRectSize: Vector2,
		FontFace: Font?,
		Text: string?,
		Custom: boolean?,
	}
	type IconModule = { Icons: { string }, GetAsset: (Name: string) -> Icon? }
	local aa = false
	local ab: IconModule | nil = nil
	function A:GetIcon(ac: string): Icon?
		if not aa or not ab then
			return nil
		end
		local M, N = pcall(ab.GetAsset, ac)
		return if M then N else nil
	end
	function A:GetCustomIcon(ac: string): any
		if not ac then
			return nil
		end
		if tonumber(ac) then
			ac = string.format("rbxassetid://%s", tostring(ac))
		end
		if IsCustomAssetIcon(ac, true) then
			return { Url = ac, ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero }
		elseif IsValidCustomIcon(ac) then
			return { Url = ac, ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero, Custom = true }
		end
		local M = A:GetIcon(ac)
		if M then
			return M
		end
		return nil
	end
	function A:Validate(ac: { [string]: any }, M: { [string]: any }): { [string]: any }
		if typeof(ac) ~= "table" then
			return M
		end
		for N, O in M do
			if typeof(N) == "number" then
				continue
			end
			if typeof(O) == "table" then
				ac[N] = A:Validate(ac[N], O)
			elseif ac[N] == nil then
				ac[N] = O
			end
		end
		return ac
	end
	local function FillInstance(ac: { [string]: any }, M: GuiObject)
		local N = A.Registry[M] or {}
		for O, P in ac do
			if O == "Parent" then
				continue
			end
			if O ~= "Text" then
				local Q = GetSchemeValue(P)
				if Q or typeof(P) == "function" then
					N[O] = P
					P = Q or P()
				else
					N[O] = nil
				end
			end
			M[O] = P
		end
		if next(N) ~= nil then
			A.Registry[M] = N
		end
		if ac.Parent ~= nil then
			M.Parent = ac.Parent
		end
	end
	local function New(ac: string, M: { [string]: any }): any
		local N = Instance.new(ac)
		if B[ac] then
			FillInstance(B[ac], N)
		end
		if M["Parent"] and not M["ZIndex"] then
			pcall(function()
				N.ZIndex = M.Parent.ZIndex
			end)
		end
		FillInstance(M, N)
		return N
	end
	local ac = { ImageColor3 = "TextColor3", ImageTransparency = "TextTransparency" }
	local M = {
		"Name",
		"AnchorPoint",
		"Position",
		"Size",
		"SizeConstraint",
		"LayoutOrder",
		"ZIndex",
		"Visible",
		"Rotation",
		"ImageColor3",
		"ImageTransparency",
	}
	local function IconProperties(N: string, O: { [string]: any }): { [string]: any }
		if N ~= "TextLabel" and N ~= "TextButton" then
			return O
		end
		local P: { [string]: any } = {}
		for Q, R in O do
			P[ac[Q] or Q] = R
		end
		return P
	end
	local function IsFontIcon(N: Icon?): boolean
		return N ~= nil and N.FontFace ~= nil
	end
	local function ImageContent(N: Icon?): { [string]: any }
		return {
			Image = N and N.Url or "",
			ImageRectOffset = N and N.ImageRectOffset or Vector2.zero,
			ImageRectSize = N and N.ImageRectSize or Vector2.zero,
		}
	end
	local function SetIconProperties(N: GuiObject, O: { [string]: any })
		FillInstance(IconProperties(N.ClassName, O), N)
	end
	local function TweenIcon(N: GuiObject, O: { [string]: any }): Tween
		local P = l:Create(N, A.TweenInfo, IconProperties(N.ClassName, O))
		P:Play()
		return P
	end
	function A:CreateIcon(N: Icon?, O: { [string]: any }?, P: boolean?): GuiObject
		local Q = IsFontIcon(N)
		local R = (if Q then "Text" else "Image") .. (if P then "Button" else "Label")
		local S: { [string]: any } = {
			BackgroundTransparency = 1,
			ImageColor3 = Color3.new(1, 1, 1),
		}
		if not Q then
			S.ScaleType = Enum.ScaleType.Fit
		end
		if O then
			for T, U in O do
				S[T] = U
			end
		end
		return A:ApplyIcon(New(R, IconProperties(R, S)), N)
	end
	function A:ApplyIcon(N: GuiObject, O: Icon?): GuiObject
		local P = IsFontIcon(O)
		local Q = N:IsA("TextLabel") or N:IsA("TextButton")
		if P ~= Q then
			local R = A.Registry[N] or {}
			local S: { [string]: any } = {
				Parent = N.Parent,
			}
			for T, U in M do
				local V = if Q then ac[U] or U else U
				S[U] = if R[V] ~= nil then R[V] else (N :: any)[V]
			end
			local T = A:CreateIcon(O, S, N:IsA("GuiButton"))
			A:RemoveFromRegistry(N)
			N:Destroy()
			return T
		end
		if P and O then
			FillInstance({
				FontFace = O.FontFace,
				RichText = false,
				Text = O.Text,
				TextScaled = true,
			}, N)
			if not N:FindFirstChild("IconPadding") then
				New(
					"UIPadding",
					{ Name = "IconPadding", PaddingLeft = UDim.new(-0.5, -0.5), PaddingRight = UDim.new(-0.5, 0), Parent = N }
				)
			end
		else
			FillInstance(ImageContent(O), N)
		end
		return N
	end
	function A:ApplyLucideIcon(N: ImageLabel | ImageButton, O: Icon, P: number?)
		N.Rotation = P or N.Rotation
		FillInstance(ImageContent(O), N)
	end
	local function ParentUI(N: Instance, O: boolean?)
		if not O then
			pcall(o, N)
		end
		local function tryParent(P)
			if typeof(P) ~= "Instance" then
				return false
			end
			local Q, R = pcall(function()
				N.Parent = P
				return N.Parent == P
			end)
			return Q and R
		end
		if not O and type(p) == "function" then
			local P, Q = pcall(p)
			if P and tryParent(Q) then
				return
			end
		end
		if tryParent(d) then
			return
		end
		local P, Q = pcall(function()
			return A.LocalPlayer:FindFirstChildOfClass("PlayerGui") or A.LocalPlayer:WaitForChild("PlayerGui", 5)
		end)
		if P and tryParent(Q) then
			return
		end
		pcall(function()
			N:Destroy()
		end)
		error("Obsidian: no usable GUI parent (gethui, CoreGui, PlayerGui)")
	end
	local function SetAlwaysOnTop(N: ScreenGui, O: boolean)
		if not N then
			return
		end
		pcall(function()
			if sethiddenproperty then
				sethiddenproperty(N, "OnTopOfCoreBlur", O)
			elseif setscriptable then
				setscriptable(N, "OnTopOfCoreBlur", true)
				N.OnTopOfCoreBlur = O
				setscriptable(N, "OnTopOfCoreBlur", false)
			end
		end)
	end
	local N = New("ScreenGui", {
		Name = "Obsidian",
		DisplayOrder = 998,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	ParentUI(N)
	A.ScreenGui = N
	N.DescendantRemoving:Connect(function(O)
		task.defer(function()
			if O.Parent and O:IsDescendantOf(N) then
				return
			end
			A:RemoveFromRegistry(O)
		end)
	end)
	local O = New("TextButton", {
		BackgroundTransparency = 1,
		Modal = false,
		Size = UDim2.fromScale(0, 0),
		AnchorPoint = Vector2.zero,
		Text = "",
		ZIndex = -999,
		Parent = N,
	})
	local P = New("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 10,
		Active = false,
		Parent = N,
	})
	local Q = New(
		"Frame",
		{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 20, Active = false, Parent = N }
	)
	A.Floats = P
	A.Overlay = Q
	local R
	local S
	local T = {}
	local U
	do
		R = New(
			"Frame",
			{
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(1, 1),
				Visible = false,
				ZIndex = 11000,
				Parent = N,
			}
		)
		S = New(
			"Frame",
			{
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(11, 11),
				Parent = R,
			}
		)
		New(
			"Frame",
			{
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = "DarkColor",
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.new(1, 0, 0, 3),
				ZIndex = 1,
				Parent = S,
			}
		)
		table.insert(
			T,
			New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = "WhiteColor",
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.new(1, -2, 0, 1),
					ZIndex = 2,
					Parent = S,
				}
			)
		)
		New(
			"Frame",
			{
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = "DarkColor",
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.new(0, 3, 1, 0),
				ZIndex = 1,
				Parent = S,
			}
		)
		table.insert(
			T,
			New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = "WhiteColor",
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.new(0, 1, 1, -2),
					ZIndex = 2,
					Parent = S,
				}
			)
		)
		U = A:CreateIcon(
			nil,
			{
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(20, 20),
				ZIndex = 3,
				Visible = false,
				Parent = R,
			}
		)
	end
	local function RestoreMouseIcon()
		pcall(function()
			g:UnbindFromRenderStep(A.ShowCursorBinding)
			g.RenderStepped:Wait()
		end)
		i.MouseIconEnabled = A.OriginalMouseIconEnabled
		if R then
			R.Visible = false
		end
	end
	local V
	local W = {}
	do
		V = New(
			"Frame",
			{
				AnchorPoint = Vector2.new(1, 0),
				BackgroundTransparency = 1,
				Position = UDim2.new(1, -6, 0, 6),
				Size = UDim2.new(0, 300, 1, -6),
				ZIndex = 200,
				Parent = N,
			}
		)
		table.insert(A.Scales, New("UIScale", { Parent = V }))
	end
	local X, Y, Z, _, ad, ae, af, ag
	function A:SetIconModule(ah: IconModule)
		aa = true
		ab = ah
		X = A:GetIcon("check")
		Y = A:GetIcon("chevron-up")
		Z = A:GetIcon("move-diagonal-2")
		_ = A:GetIcon("key")
		ad = A:GetIcon("move")
		ae = A:GetIcon("square-arrow-down-left")
		af = A:GetIcon("x")
		ag = A:GetIcon("settings")
	end
	local ah = (function()
		local ah = {
			{
				"align-vertical-distribute-center",
				"chevron-down",
				"list-restart",
				"table-cells-split",
				"gavel",
				"dna-off",
				"refresh-ccw-dot",
				"venus",
				"bean",
				"circle-question-mark",
				"folder-code",
				"bolt",
				"heater",
				"feather",
				"align-horizontal-distribute-center",
				"grip-vertical",
				"pill-bottle",
				"person-standing",
				"badge-swiss-franc",
				"between-horizontal-end",
				"file-braces-corner",
				"rotate-cw",
				"house-plus",
				"bus-front",
				"shield-ellipsis",
				"between-vertical-end",
				"globe-lock",
				"tags",
				"concierge-bell",
				"bookmark-minus",
				"plant-pot",
				"file-down",
				"picture-in-picture",
				"messages-square",
				"scissors",
				"file-check-corner",
				"phone-call",
				"anchor",
				"hand-helping",
				"text-wrap",
				"birdhouse",
				"wifi-off",
				"cloud-alert",
				"message-square",
				"cloud-download",
				"folder-plus",
				"cctv-off",
				"notebook-dot",
				"mirror-round",
				"user-round",
				"pointer",
				"between-horizontal-start",
				"chevrons-up-down",
				"brush",
				"message-circle-more",
				"parentheses",
				"book-up-2",
				"flame",
				"chevrons-up",
				"square-dashed",
				"square-mouse-pointer",
				"superscript",
				"signal",
				"wifi-cog",
				"hexagon",
				"navigation-2-off",
				"eye-off",
				"arrows-up-from-line",
				"file-code-corner",
				"square-centerline-dashed-horizontal",
				"panels-right-bottom",
				"scaling",
				"hash",
				"arrow-left-from-line",
				"ship",
				"ticket-percent",
				"calendar-clock",
				"x",
				"non-binary",
				"voicemail",
				"presentation",
				"tree-palm",
				"badge",
				"captions-off",
				"align-vertical-justify-center",
				"download",
				"mouse-right",
				"text-align-justify-start",
				"lens-convex",
				"shrimp-off",
				"focus",
				"diamond-percent",
				"arrow-big-up",
				"volume-x",
				"mouse-pointer-click",
				"face-slightly-smiling-plus",
				"hard-drive",
				"grid-2x2-x",
				"package-minus",
				"cloud",
				"pipette",
				"corner-left-down",
				"badge-cent",
				"cloud-lightning",
				"user-round-pen",
				"arrow-left-to-line",
				"book-open-text",
				"monitor-cloud",
				"parking-meter",
				"cat",
				"heart-handshake",
				"dam",
				"trees",
				"ham",
				"circle-pause",
				"chess-king",
				"bean-off",
				"clef-alto",
				"separator-horizontal",
				"ambulance",
				"globe-code",
				"citrus",
				"phone-missed",
				"calendar-off",
				"chart-column",
				"battery-medium",
				"square-minus",
				"star-check",
				"decimals-arrow-left",
				"folder-output",
				"menu",
				"bangladeshi-taka",
				"image-down",
				"terminal",
				"building-complex-plus",
				"circle-dot-dashed",
				"medal",
				"cake-slice",
				"git-graph",
				"armchair",
				"tickets",
				"qr-code",
				"copy",
				"goal",
				"book-bookmark",
				"trending-down",
				"creative-commons",
				"layers-arrow-down",
				"ev-charger",
				"user-star",
				"road",
				"nfc",
				"align-center-horizontal",
				"text-align-justify-end",
				"car",
				"notebook-tabs",
				"ear",
				"videotape",
				"sun-moon",
				"chart-scatter",
				"podium",
				"toolbox",
				"calendar",
				"calendar-cog",
				"gallery-horizontal",
				"clipboard-x",
				"list-sort-ascending",
				"book-open",
				"circle-pile",
				"rectangle-ellipsis",
				"badge-plus",
				"badge-info",
				"file-headphone",
				"bow-arrow",
				"clipboard-pen-line",
				"user-round-key",
				"folder-search",
				"utensils-crossed",
				"arrow-up",
				"arrow-up-from-dot",
				"align-vertical-justify-start",
				"layers-minus",
				"pause",
				"shrub",
				"flag",
				"biceps-flexed",
				"align-horizontal-distribute-end",
				"donut",
				"calendar-plus-2",
				"move-vertical",
				"file-pen-line",
				"badge-russian-ruble",
				"radius",
				"pilcrow",
				"corner-left-up",
				"georgian-lari",
				"cable",
				"book-user",
				"square-arrow-down",
				"circle-plus",
				"view",
				"cctv",
				"circle-arrow-left",
				"square-off",
				"octagon-alert",
				"panel-bottom-dashed",
				"book-a",
				"align-end-vertical",
				"thumbs-up",
				"globe",
				"rabbit",
				"layers-plus",
				"door-stairwell",
				"banknote-arrow-down",
				"message-square-off",
				"dice-4",
				"message-circle-x",
				"folder-x",
				"message-circle-warning",
				"map",
				"move",
				"zoom-out",
				"zoom-in",
				"arrow-up-left",
				"award",
				"zodiac-virgo",
				"layout-panel-top",
				"file-check",
				"list-music",
				"arrow-down-wide-narrow",
				"unfold-horizontal",
				"lens-concave",
				"zodiac-pisces",
				"stone",
				"motorbike",
				"music-4",
				"wind-arrow-up",
				"shield-x",
				"file-volume",
				"disc-3",
				"file-signal",
				"columns-4",
				"archive-x",
				"zodiac-libra",
				"square-dashed-kanban",
				"mouse-pointer-2",
				"clock-arrow-up",
				"clock-fading",
				"pencil-sparkles",
				"zodiac-leo",
				"vegan",
				"star-plus",
				"zodiac-gemini",
				"clef-bass",
				"message-circle-plus",
				"popsicle",
				"credit-card-plus",
				"square-chevron-left",
				"fast-forward",
				"user-pen",
				"chess-knight",
				"wifi-pen",
				"files",
				"send-to-back",
				"alarm-clock",
				"zodiac-aries",
				"zodiac-aquarius",
				"receipt",
				"wifi",
				"shopping-basket",
				"send",
				"x-line-top",
				"solar-panel",
				"shelving-unit",
				"worm",
				"workflow",
				"wine-off",
				"germ-off",
				"brush-cleaning",
				"skip-back",
				"wine",
				"book-audio",
				"wind-arrow-down",
				"file-scan",
				"cupcake",
				"midi-port",
				"message-square-dashed",
				"tic-tac-toe",
				"euro",
				"chevrons-left",
				"wifi-sync",
				"umbrella",
				"skip-forward",
				"clipboard-copy",
				"map-pin-off",
				"arrow-up-from-line",
				"circle-chevron-up",
				"magnet",
				"wifi-high",
				"circle-small",
				"align-vertical-space-between",
				"lamp-desk",
				"circle-arrow-up",
				"zap",
				"beaker",
				"sun-dim",
				"whistle",
				"wheat-off",
				"paintbrush",
				"wheat",
				"broccoli",
				"weight-tilde",
				"weight",
				"chevron-up",
				"send-horizontal",
				"flask-conical-off",
				"pen-tool",
				"database-check",
				"webcam-off",
				"form",
				"pencil-ruler",
				"dna",
				"arrow-big-down-dash",
				"chart-area",
				"bug-off",
				"webcam",
				"waypoints",
				"card-sim",
				"waves-vertical",
				"waves-ladder",
				"map-pin-search",
				"waves-horizontal",
				"eye-dashed",
				"save",
				"ellipse",
				"spell-check",
				"waves-arrow-down",
				"watch",
				"popcorn",
				"blocks",
				"washing-machine",
				"layer-arrow-up",
				"microchip",
				"heart",
				"badge-minus",
				"cloud-sun",
				"circle",
				"shield-alert",
				"wand-sparkles",
				"utensils",
				"map-minus",
				"wallpaper",
				"wallet-minimal",
				"separator-vertical",
				"wallet-cards",
				"wallet",
				"scan-square",
				"ampersands",
				"vote",
				"user-search",
				"volume-off",
				"fence",
				"rows-3",
				"square-user-round",
				"volume-1",
				"volume",
				"sunrise",
				"strikethrough",
				"calendar-days",
				"folder-bookmark",
				"volleyball",
				"banknote-arrow-up",
				"layout-arrow-right",
				"clock-arrow-right",
				"dollar-sign",
				"message-square-quote",
				"virus",
				"tag",
				"video",
				"list-minus",
				"cloud-hail",
				"package-plus",
				"eye-closed",
				"app-window-mac",
				"vibrate",
				"ellipsis",
				"copy-check",
				"venus-and-mars",
				"satellite",
				"bookmark-plus",
				"pentagon",
				"folder-key",
				"coffee",
				"circle-power",
				"logs",
				"hourglass",
				"tickets-plane",
				"folder-git",
				"vector-polygon",
				"bomb",
				"layers-2",
				"battery-full",
				"vault",
				"line-dot-bottom-vertical",
				"chart-gantt",
				"folder-tree",
				"command",
				"badge-dollar-sign",
				"align-start-vertical",
				"briefcase-conveyor-belt",
				"message-circle-question-mark",
				"badge-x",
				"bluetooth-off",
				"van",
				"square-square",
				"cannabis",
				"equal-approximately-not",
				"book",
				"grip-horizontal",
				"circle-minus",
				"audio-waveform",
				"moon-star",
				"arrow-down-narrow-wide",
				"maximize-2",
				"database-backup",
				"wand",
				"receipt-turkish-lira",
				"users-round",
				"calendar-minus-2",
				"copy-minus",
				"users",
				"folder-input",
				"book-image",
				"user-x",
				"mouse-left",
				"tag-plus",
				"shirt",
				"percent",
				"server-off",
				"move-up",
				"user-round-x",
				"user-round-search",
				"plug-2",
				"crosshair",
				"chess-rook",
				"brackets",
				"calendar-heart",
				"list-ordered",
				"image-plus",
				"star-x",
				"mic-off",
				"user-round-group",
				"arrow-big-left",
				"square-split-horizontal",
				"user-round-cog",
				"user-round-check",
				"clover",
				"sun-snow",
				"sofa",
				"user-round-arrow-left",
				"computer",
				"funnel-x",
				"user-minus",
				"clock-2",
				"calendar-fold",
				"fish-off",
				"baby",
				"database-x",
				"fold-vertical",
				"user-lock",
				"hop",
				"face-angry",
				"user-key",
				"cigarette",
				"calendar-chevrons-right",
				"user-group",
				"user-cog",
				"diamond-plus",
				"server-cog",
				"file-chart-column",
				"triangle-dashed",
				"git-pull-request-closed",
				"badge-check",
				"user",
				"usb-c-port",
				"layers-arrow-up",
				"plug-zap",
				"heading-4",
				"chess-queen",
				"graduation-cap",
				"grid-3x2",
				"zodiac-sagittarius",
				"square-dashed-x-corner",
				"square-dashed-bottom-code",
				"clock-7",
				"ethernet-port",
				"scan-text",
				"upload",
				"shower-head",
				"equal-not",
				"unplug",
				"move-down",
				"clock-arrow-down",
				"ticket-slash",
				"ruler",
				"locate",
				"unlink",
				"circle-user-round",
				"university",
				"ungroup",
				"list-filter",
				"map-pin-check",
				"egg-off",
				"unfold-vertical",
				"cog",
				"dog",
				"ice-cream-bowl",
				"swords",
				"spotlight",
				"panel-right-dashed",
				"undo-2",
				"paper-bag",
				"truck-electric",
				"undo",
				"check-line",
				"underline",
				"bubbles",
				"bot",
				"chart-bar-increasing",
				"umbrella-off",
				"playing-card",
				"air-vent",
				"type-outline",
				"dot",
				"flask-round",
				"mouth",
				"armenian-dram",
				"clipboard-paste",
				"chevron-last",
				"book-heart",
				"paperclip",
				"circle-parking",
				"globe-check",
				"cloud-check",
				"panel-left",
				"circle-chevron-right",
				"case-lower",
				"fan",
				"squares-unite",
				"arrow-down-up",
				"git-fork",
				"forward",
				"brain-circuit",
				"between-vertical-start",
				"database",
				"panel-right",
				"fingerprint-pattern",
				"turntable",
				"turkish-lira",
				"log-out",
				"git-branch-plus",
				"clipboard-minus",
				"file-text",
				"tube-lotion",
				"truck",
				"trophy",
				"table-rows-split",
				"milk-off",
				"tv-minimal",
				"cloud-upload",
				"banknote",
				"triangles-centerline-dashed-horizontal",
				"message-circle-dashed-check",
				"drumstick",
				"folder-closed",
				"calendar-search",
				"triangle-alert",
				"line-dot-top-vertical",
				"bell-ring",
				"circle-chevron-left",
				"triangle",
				"arrow-down",
				"arrow-up-down",
				"folder-dot",
				"tree-deciduous",
				"trending-up",
				"whole-word",
				"monitor",
				"disc-2",
				"trending-up-down",
				"square-asterisk",
				"user-shield",
				"transgender",
				"tv-minimal-play",
				"circle-stop",
				"align-vertical-space-around",
				"chess-bishop",
				"train-front-tunnel",
				"train-front",
				"arrow-big-down",
				"circle-parking-off",
				"calendar-x-2",
				"user-plus",
				"move-diagonal-2",
				"bandage",
				"gallery-horizontal-end",
				"panel-top-dashed",
				"traffic-cone",
				"tractor",
				"tram-front",
				"tower-control",
				"plug",
				"touchpad-off",
				"audio-lines",
				"touchpad",
				"torus",
				"tornado",
				"toothbrush-sparkles",
				"rocket",
				"toothbrush",
				"ear-off",
				"tool-case",
				"save-check",
				"toilet",
				"squares-exclude",
				"printer",
				"megaphone-off",
				"toggle-left",
				"arrow-big-right",
				"section",
				"file-clock",
				"timer-reset",
				"toy-brick",
				"square-chevron-down",
				"dice-1",
				"drill",
				"app-window",
				"robot-vacuum",
				"hand-metal",
				"timer",
				"spell-check-2",
				"timeline",
				"ticket-x",
				"list-plus",
				"sport-shoe",
				"rotate-ccw-key",
				"ticket-minus",
				"chart-pie",
				"replace",
				"message-circle-off",
				"copy-slash",
				"wind",
				"move-down-left",
				"layout-panel-left",
				"thermometer-sun",
				"circle-percent",
				"thermometer-snowflake",
				"circle-arrow-out-down-right",
				"square-x",
				"italic",
				"chart-column-increasing",
				"thermometer",
				"step-forward",
				"theater",
				"a-arrow-down",
				"broom-sparkles",
				"sticker",
				"lock-keyhole-open",
				"text-quote",
				"newspaper",
				"text-cursor-input",
				"text-cursor",
				"heart-pulse",
				"import",
				"badge-turkish-lira",
				"square-terminal",
				"file-music",
				"text-align-justify-center",
				"beef",
				"faucet",
				"file-user",
				"text-align-justify",
				"square-radical",
				"text-align-end",
				"image-upscale",
				"book-type",
				"text-align-center",
				"signpost-big",
				"test-tubes",
				"cloudy",
				"test-tube-diagonal",
				"rugby-ball",
				"brick-wall-fire",
				"navigation-off",
				"arrow-left",
				"car-taxi-front",
				"square-scissors",
				"mouth-off",
				"chevrons-right-left",
				"tent",
				"telescope",
				"house-wifi",
				"tangent",
				"saudi-riyal",
				"leaf",
				"square-dimensions",
				"face-slightly-smiling",
				"align-end-horizontal",
				"layer-arrow-down",
				"equal",
				"megaphone",
				"calendar-x",
				"tally-3",
				"table-of-contents",
				"egg",
				"tally-1",
				"rotate-cw-clock",
				"ship-cargo",
				"circle-pound-sterling",
				"video-off",
				"japanese-yen",
				"tablets",
				"tablet-smartphone",
				"refresh-cw-off",
				"library",
				"file-terminal",
				"circle-chevron-down",
				"accessibility",
				"table-properties",
				"square-library",
				"amphora",
				"hourglass-cog",
				"tally-2",
				"table-columns-split",
				"table-cells-merge",
				"building-complex",
				"table-2",
				"sheet",
				"circle-check-big",
				"table",
				"syringe",
				"map-pinned",
				"corner-down-left",
				"circuit-board",
				"power-off",
				"switch-camera",
				"swiss-franc",
				"shield-lock",
				"folder-open-dot",
				"book-dashed",
				"sunset",
				"sun-medium",
				"bluetooth",
				"tree-pine",
				"receipt-indian-rupee",
				"rotate-ccw-clock",
				"mic-audio-lines",
				"subscript",
				"stretch-vertical",
				"stretch-horizontal",
				"can-soda",
				"flask-conical",
				"hotel",
				"funnel",
				"square-star",
				"folder-sync",
				"monitor-pc",
				"zodiac-ophiuchus",
				"headset",
				"sticky-note-x",
				"arrow-up-narrow-wide",
				"fishing-hook",
				"chart-no-axes-column-increasing",
				"equal-approximately",
				"gap-horizontal",
				"frame",
				"calendar-arrow-down",
				"clock-12",
				"star-minus",
				"sticky-note-check",
				"sticky-note",
				"images",
				"lollipop",
				"book-text",
				"stethoscope",
				"lamp-floor",
				"file-plus-corner",
				"image",
				"step-back",
				"badge-euro",
				"bike",
				"angle",
				"star-off",
				"refrigerator",
				"star",
				"stamp",
				"squirrel",
				"file-video-camera",
				"option",
				"banknote-check",
				"scroll-text",
				"server-plus",
				"squircle",
				"search-alert",
				"repeat",
				"toggle-right",
				"square-user",
				"ferris-wheel",
				"camera-off",
				"square-text",
				"case-sensitive",
				"square-stack",
				"square-split-vertical",
				"soap-dispenser-droplet",
				"group",
				"square-slash",
				"battery",
				"rewind",
				"tent-tree",
				"square-round-corner",
				"rectangle-horizontal",
				"iv-bag",
				"square-plus",
				"square-play",
				"bitcoin",
				"square-pilcrow",
				"battery-plus",
				"database-search",
				"square-pi",
				"file-diff",
				"square-percent",
				"message-square-lock",
				"square-pause",
				"spline-pointer",
				"ligature",
				"axis-3d",
				"square-parking",
				"piano",
				"binoculars",
				"square-m",
				"square-kanban",
				"square-function",
				"rose",
				"land-plot",
				"mail-minus",
				"square-equal",
				"square-dot",
				"square-divide",
				"nut-off",
				"clipboard-pen",
				"bottle-wine",
				"alarm-clock-off",
				"shield-question-mark",
				"list",
				"monitor-pause",
				"square-arrow-right",
				"dome",
				"badge-pound-sterling",
				"bookmark-check",
				"sliders-horizontal",
				"wrench-off",
				"square-dashed-bottom",
				"a-arrow-up",
				"clock-check",
				"square-code",
				"square-chevron-up",
				"vibrate-off",
				"face-grinning",
				"zodiac-cancer",
				"ratio",
				"file-code",
				"sliders-vertical",
				"carton-off",
				"credit-card-reader",
				"square-chart-gantt",
				"cassette-tape",
				"battery-low",
				"square-centerline-dashed-vertical",
				"square-bottom-dashed-scissors",
				"signpost",
				"square-bookmark",
				"calendar-arrow-up",
				"landmark",
				"fish-symbol",
				"trash-off",
				"loader",
				"bold",
				"dice-2",
				"file-type",
				"clipboard-clock",
				"beer",
				"lectern",
				"square-arrow-up-right",
				"router",
				"phone-incoming",
				"binary",
				"move-diagonal",
				"square-arrow-right-exit",
				"door-closed",
				"square-arrow-right-enter",
				"layout-template",
				"square-arrow-out-up-right",
				"square-arrow-out-up-left",
				"monitor-off",
				"bookmark-off",
				"hand-heart",
				"square-arrow-out-down-left",
				"scan-qr-code",
				"message-square-check",
				"search-x",
				"square-arrow-down-right",
				"gamepad-directional",
				"brain",
				"monitor-up",
				"square",
				"sprout",
				"key",
				"clock-11",
				"spray-can",
				"ticket-plus",
				"arrow-up-0-1",
				"bell-electric",
				"shield-keyhole",
				"heading",
				"book-open-check",
				"panel-top-close",
				"lasso-select",
				"screen-share-off",
				"caravan",
				"speech",
				"speaker",
				"bus",
				"sparkles",
				"audio-lines-x",
				"chart-no-axes-gantt",
				"file-spreadsheet",
				"sparkle",
				"clipboard-list",
				"spade",
				"contact-round",
				"file-play",
				"keyboard-off",
				"soup",
				"file-badge",
				"battery-warning",
				"mail-question-mark",
				"arrow-down-from-line",
				"briefcase",
				"biohazard",
				"rectangle-circle",
				"braces",
				"scale-3d",
				"panel-top-bottom-dashed",
				"mail-x",
				"square-dashed-mouse-pointer",
				"square-sparkles",
				"lock-open",
				"snowflake",
				"pizza",
				"list-indent-decrease",
				"arrow-up-wide-narrow",
				"snail",
				"clock-5",
				"smartphone-nfc",
				"rotate-ccw",
				"align-horizontal-justify-center",
				"chevrons-down",
				"antenna",
				"memory-stick",
				"scan-eye",
				"smartphone",
				"square-check",
				"heart-plus",
				"door-closed-cog",
				"map-pin-minus-inside",
				"git-merge",
				"gallery-vertical-end",
				"square-dashed-plus",
				"hand-coins",
				"zodiac-capricorn",
				"wifi-low",
				"skull",
				"clock",
				"file-pen",
				"git-compare-arrows",
				"cloud-sun-rain",
				"align-horizontal-justify-start",
				"siren",
				"signature",
				"signal-zero",
				"calendar-plus",
				"signal-medium",
				"arrow-down-z-a",
				"bath",
				"signal-low",
				"unlink-2",
				"sigma",
				"shopping-cart-minus",
				"folder-check",
				"shuffle",
				"book-key",
				"ribbon",
				"microwave",
				"shrink",
				"gallery-vertical",
				"shrimp",
				"hard-drive-download",
				"square-dashed-text",
				"map-pin-pen",
				"move-up-left",
				"shopping-cart-plus",
				"folder-heart",
				"orbit",
				"shopping-bag",
				"ship-wheel",
				"arrow-up-a-z",
				"shield-user",
				"square-dashed-top-solid",
				"shield-plus",
				"shield-off",
				"git-pull-request-create",
				"swatch-book",
				"receipt-cent",
				"spool",
				"folder-archive",
				"folder-symlink",
				"can",
				"ban",
				"message-square-x",
				"paint-roller",
				"shield-half",
				"archive",
				"shield-cog-corner",
				"shield-cog",
				"shield-check",
				"circle-slash-2",
				"shield-ban",
				"cake",
				"cloud-rain",
				"chart-bar",
				"shield",
				"wrench",
				"shell",
				"gamepad",
				"share",
				"flag-triangle-right",
				"shapes",
				"settings-2",
				"bell",
				"settings",
				"server-crash",
				"music-3",
				"chart-bar-big",
				"user-check",
				"proportions",
				"server",
				"plane",
				"webhook-off",
				"carrot",
				"square-arrow-left",
				"file-cog",
				"circle-dashed",
				"search-slash",
				"search-code",
				"dices",
				"germ",
				"squares-subtract",
				"search",
				"scroll",
				"split",
				"list-sort-descending",
				"screen-share",
				"forklift",
				"lightbulb",
				"alarm-clock-minus",
				"heart-x",
				"eraser",
				"square-sigma",
				"school",
				"bluetooth-connected",
				"rotate-ccw-square",
				"chart-no-axes-column",
				"cannabis-off",
				"folder-kanban",
				"scan-search",
				"mars-stroke",
				"phone-off",
				"messages-circle",
				"scan-face",
				"file-box",
				"scan-box",
				"paint-bucket",
				"glass-water",
				"scan-barcode",
				"glasses",
				"piggy-bank",
				"scan",
				"cuboid",
				"cloud-off",
				"check-check",
				"activity",
				"axe",
				"plane-takeoff",
				"pin-off",
				"cloud-rain-wind",
				"save-plus",
				"gem",
				"copy-x",
				"file-axis-3d",
				"radical",
				"chart-column-decreasing",
				"save-off",
				"bug-play",
				"align-vertical-distribute-start",
				"file-braces",
				"waves-arrow-up",
				"tally-5",
				"satellite-dish",
				"sandwich",
				"salad",
				"circle-divide",
				"sailboat",
				"rows-2",
				"ruler-dimension-line",
				"life-buoy",
				"external-link",
				"rows-4",
				"volume-2",
				"battery-charging",
				"russian-ruble",
				"square-arrow-up-left",
				"brick-wall-shield",
				"footprints",
				"route-off",
				"building",
				"route",
				"fire-extinguisher",
				"rotate-cw-fading-clock",
				"tag-x",
				"book-alert",
				"link-2",
				"astroid",
				"bell-minus",
				"image-up",
				"closed-caption",
				"drum",
				"arrow-up-z-a",
				"sun",
				"rotate-3d",
				"roller-coaster",
				"file-key",
				"database-arrow-down",
				"robot-arm",
				"scissors-line-dashed",
				"layers",
				"reply",
				"replace-all",
				"ticket-check",
				"combine",
				"repeat-off",
				"repeat-2",
				"mountain",
				"mars",
				"picture-in-picture-2",
				"radio-off",
				"flower-2",
				"repeat-1",
				"squares-intersect",
				"remove-formatting",
				"regex",
				"keyboard-music",
				"star-half",
				"playing-cards-fan",
				"code-xml",
				"pencil-line",
				"mails",
				"brain-cog",
				"tablet",
				"refresh-cw",
				"pi",
				"trash",
				"book-down",
				"hdmi-port",
				"trailer",
				"case-upper",
				"circle-fading-arrow-up",
				"pilcrow-left",
				"croissant",
				"redo",
				"circle-arrow-right",
				"barcode",
				"rectangle-vertical",
				"rectangle-goggles",
				"bed",
				"git-merge-conflict",
				"divide",
				"grape",
				"receipt-swiss-franc",
				"party-popper",
				"file-chart-pie",
				"receipt-russian-ruble",
				"list-indent-increase",
				"dice-6",
				"receipt-japanese-yen",
				"blender",
				"receipt-euro",
				"zap-off",
				"square-check-big",
				"rat",
				"rainbow",
				"octagon-pause",
				"laptop-minimal",
				"radio-receiver",
				"radio",
				"map-pin-minus",
				"radiation",
				"chart-spline",
				"message-square-more",
				"radar",
				"chart-candlestick",
				"quote",
				"arrow-down-a-z",
				"pyramid",
				"puzzle",
				"move-horizontal",
				"file-sliders",
				"projector",
				"square-exclamation-point",
				"cup-soda",
				"printer-check",
				"map-pin-plus",
				"sword",
				"power",
				"pound-sterling",
				"earth",
				"slice",
				"dice-3",
				"milk",
				"mouse-pointer-ban",
				"crown",
				"circle-slash",
				"circle-star",
				"rotate-cw-square",
				"atom",
				"package-x",
				"bed-double",
				"layout-dashboard",
				"circle-dot",
				"file-exclamation-point",
				"hand-fist",
				"message-circle-code",
				"folder-git-2",
				"message-square-code",
				"plus",
				"towel-rack",
				"playing-cards",
				"arrow-big-left-dash",
				"play-off",
				"dumbbell",
				"play",
				"plane-landing",
				"houses",
				"scale",
				"pin",
				"flashlight",
				"panel-top-open",
				"pill",
				"mailbox",
				"notebook",
				"redo-2",
				"pickaxe",
				"square-menu",
				"chevrons-left-right",
				"monitor-smartphone",
				"laptop",
				"scan-line",
				"clock-4",
				"square-arrow-up",
				"book-minus",
				"file-question-mark",
				"phone-forwarded",
				"phone",
				"save-pen",
				"arrow-down-to-line",
				"phi",
				"refresh-ccw",
				"venetian-mask",
				"calendar-check-2",
				"pencil-off",
				"spline",
				"banknote-x",
				"git-pull-request-create-arrow",
				"pen-off",
				"circle-check",
				"pen-line",
				"hand",
				"pc-case",
				"paw-print",
				"bed-single",
				"parasol",
				"timer-off",
				"arrow-big-right-dash",
				"calendar-minus",
				"panels-left-bottom",
				"panel-top",
				"backpack",
				"panel-right-open",
				"panel-right-close",
				"panel-left-right-dashed",
				"panel-left-open",
				"mic-signal",
				"arrow-down-right",
				"panel-left-dashed",
				"letters",
				"wifi-zero",
				"eject",
				"panel-bottom-close",
				"panel-bottom",
				"layout-grid-circles",
				"image-off",
				"panda",
				"move-right",
				"paintbrush-vertical",
				"package-search",
				"square-chevron-right",
				"mail-search",
				"package-open",
				"bone-fracture",
				"crop",
				"package-2",
				"package",
				"origami",
				"lambda",
				"ampersand",
				"ad",
				"shopping-cart",
				"align-vertical-justify-end",
				"omega",
				"alarm-smoke",
				"dock",
				"file-input",
				"clock-8",
				"hand-grab",
				"cloud-cog",
				"blend",
				"hd",
				"radio-tower",
				"list-tree",
				"droplet",
				"octagon-minus",
				"eye",
				"cloud-sync",
				"square-dashed-x",
				"banana",
				"gpu",
				"nut",
				"notepad-text-dashed",
				"circle-equal",
				"face-slightly-frowning",
				"notepad-text",
				"library-big",
				"file-chart-column-increasing",
				"text-initial",
				"arrow-up-right",
				"network",
				"leafy-green",
				"message-square-dot",
				"file-chart-line",
				"columns-3-cog",
				"nepali-rupee",
				"navigation-2",
				"minimize-2",
				"navigation",
				"music-2",
				"cone",
				"engine",
				"file-image",
				"move-up-right",
				"palette",
				"barrel",
				"gallery-thumbnails",
				"move-left",
				"cpu",
				"move-down-right",
				"thumbs-down",
				"merge",
				"hamburger",
				"move-3d",
				"hat-glasses",
				"code",
				"mail",
				"mouse-pointer",
				"mouse-off",
				"list-clock",
				"carton",
				"circle-arrow-out-down-left",
				"kanban",
				"bone",
				"apple",
				"rocking-chair",
				"bot-off",
				"flower",
				"mop",
				"moon",
				"circle-arrow-out-up-left",
				"message-square-plus",
				"cable-car",
				"arrow-down-left",
				"square-activity",
				"monitor-stop",
				"cigarette-off",
				"monitor-speaker",
				"message-circle",
				"circle-arrow-out-up-right",
				"car-battery",
				"monitor-play",
				"fold-horizontal",
				"shovel",
				"calendar-1",
				"cloud-moon",
				"square-arrow-out-down-right",
				"lock-keyhole",
				"clock-plus",
				"circle-euro",
				"cloud-snow",
				"anvil",
				"arrow-big-up-dash",
				"monitor-dot",
				"monitor-cog",
				"monitor-check",
				"link-2-off",
				"minus",
				"list-chevrons-up-down",
				"chevrons-down-up",
				"clipboard-plus",
				"circle-x",
				"list-end",
				"milestone",
				"microscope",
				"chevrons-right",
				"audio-lines-off",
				"message-square-reply",
				"corner-down-right",
				"mic-vocal",
				"summary",
				"lamp-wall-down",
				"mic",
				"layout-arrow-down",
				"ellipsis-vertical",
				"globe-off",
				"square-stop",
				"arrow-up-1-0",
				"align-horizontal-justify-end",
				"scan-heart",
				"align-vertical-distribute-end",
				"heart-crack",
				"airplay",
				"message-square-warning",
				"message-square-text",
				"message-square-share",
				"monitor-x",
				"bell-check",
				"database-minus",
				"square-pen",
				"message-square-heart",
				"message-square-diff",
				"dice-5",
				"octagon",
				"ticket",
				"message-circle-heart",
				"message-circle-dashed",
				"briefcase-plus",
				"bookmark",
				"message-circle-check",
				"utility-pole",
				"maximize",
				"chart-bar-decreasing",
				"database-plus",
				"calendar-sync",
				"funnel-plus",
				"store",
				"circle-arrow-down",
				"notebook-pen",
				"egg-fried",
				"map-pin-x-inside",
				"map-pin-x",
				"corner-right-up",
				"hand-platter",
				"printer-3d",
				"user-round-plus",
				"panel-left-close",
				"map-pin",
				"pilcrow-right",
				"user-round-minus",
				"bell-off",
				"mail-pen",
				"mail-plus",
				"mail-clock",
				"mail-check",
				"mail-badge",
				"mouse-pointer-2-off",
				"drone",
				"slash",
				"credit-card-x",
				"aperture",
				"arrow-right-left",
				"circle-alert",
				"vector-square",
				"circle-gauge",
				"log-in",
				"check",
				"text-search",
				"arrow-down-to-dot",
				"monitor-down",
				"lock",
				"chef-hat",
				"calculator",
				"locate-fixed",
				"file-archive",
				"signal-high",
				"inbox",
				"loader-pinwheel",
				"loader-circle",
				"image-play",
				"align-horizontal-space-between",
				"corner-right-down",
				"calendar-check",
				"database-zap",
				"droplets",
				"list-video",
				"broom",
				"bird",
				"layout-list",
				"file-search",
				"lamp-ceiling",
				"alarm-clock-plus",
				"circle-dollar-sign",
				"usb",
				"house",
				"receipt-pound-sterling",
				"house-plug",
				"list-collapse",
				"id-card",
				"mouse",
				"minimize",
				"list-chevrons-down-up",
				"list-checks",
				"galaxy",
				"list-check",
				"book-x",
				"mirror-rectangular",
				"link",
				"line-style",
				"line-squiggle",
				"headphone-off",
				"asterisk",
				"line-dot-right-horizontal",
				"octagon-x",
				"languages",
				"lighthouse",
				"alarm-clock-check",
				"guitar",
				"calendar-range",
				"beer-off",
				"scooter",
				"square-parking-off",
				"notebook-text",
				"arrow-right-to-line",
				"clef-treble",
				"tally-4",
				"zodiac-taurus",
				"layout-grid",
				"door-open",
				"flag-triangle-left",
				"grid-3x3",
				"file",
				"layout-freeform",
				"pocket-knife",
				"book-copy",
				"castle",
				"car-front",
				"clock-alert",
				"reply-all",
				"cloud-moon-rain",
				"clipboard-type",
				"lasso",
				"list-todo",
				"printer-x",
				"lamp-wall-up",
				"list-start",
				"lamp",
				"a-large-small",
				"keyboard",
				"key-square",
				"map-plus",
				"kazakh-tenge",
				"kayak",
				"joystick",
				"database-arrow-up",
				"arrow-right-from-line",
				"flame-kindling",
				"square-power",
				"iteration-cw",
				"bring-to-front",
				"iteration-ccw",
				"inspection-panel",
				"bell-plus",
				"info",
				"infinity",
				"indian-rupee",
				"folders",
				"mail-warning",
				"image-minus",
				"id-card-lanyard",
				"ice-cream-cone",
				"bridge",
				"chart-line",
				"file-lock",
				"cast",
				"circle-fading-plus",
				"clock-10",
				"undo-dot",
				"target",
				"list-filter-plus",
				"house-heart",
				"drama",
				"compass",
				"baseline",
				"martini",
				"contrast",
				"hospital",
				"candy-off",
				"heart-minus",
				"book-check",
				"highlighter",
				"book-lock",
				"helicopter",
				"briefcase-medical",
				"calendars",
				"text-align-start",
				"heart-off",
				"hop-off",
				"warehouse",
				"sticky-notes",
				"drafting-compass",
				"save-all",
				"heading-6",
				"heading-5",
				"heading-3",
				"heading-2",
				"heading-1",
				"fishing-rod",
				"book-headphones",
				"credit-card",
				"haze",
				"hard-hat",
				"hard-drive-upload",
				"shredder",
				"panel-bottom-open",
				"door-closed-package",
				"handbag",
				"credit-card-check",
				"balloon",
				"map-pin-plus-inside",
				"bookmark-x",
				"badge-question-mark",
				"pen",
				"hammer",
				"candy-cane",
				"grip",
				"file-symlink",
				"gamepad-2",
				"grid-2x2-check",
				"grid-2x2",
				"globe-x",
				"git-pull-request-draft",
				"shield-minus",
				"circle-off",
				"dessert",
				"eclipse",
				"church",
				"columns-3",
				"cylinder",
				"badge-japanese-yen",
				"file-x",
				"receipt-text",
				"git-compare",
				"git-commit-vertical",
				"git-commit-horizontal",
				"circle-ellipsis",
				"file-output",
				"disc-album",
				"git-branch",
				"arrow-down-0-1",
				"captions",
				"gift",
				"ghost",
				"philippine-peso",
				"badge-alert",
				"gauge",
				"folder-pen",
				"cross",
				"gap-vertical",
				"chevron-right",
				"sticky-note-minus",
				"square-arrow-down-left",
				"share-2",
				"fullscreen",
				"fuel",
				"folder-up",
				"folder-search-2",
				"folder-root",
				"folder-open",
				"chess-pawn",
				"folder-minus",
				"briefcase-business",
				"folder-lock",
				"message-circle-reply",
				"folder-cog",
				"triangle-right",
				"folder-clock",
				"folder",
				"mop-sparkles",
				"type",
				"webhook",
				"flashlight-off",
				"align-horizontal-distribute-start",
				"flag-off",
				"fish",
				"pointer-off",
				"turtle",
				"camera",
				"film",
				"file-x-corner",
				"git-pull-request",
				"bluetooth-searching",
				"arrow-up-to-line",
				"squircle-dashed",
				"clock-3",
				"badge-percent",
				"face-expressionless",
				"file-up",
				"file-type-corner",
				"grid-2x2-plus",
				"file-stack",
				"box",
				"file-search-corner",
				"clock-1",
				"file-heart",
				"house-cog",
				"space",
				"file-minus-corner",
				"file-minus",
				"file-digit",
				"corner-up-left",
				"clock-6",
				"zodiac-scorpio",
				"key-round",
				"headphones",
				"tv",
				"factory",
				"face-neutral",
				"rss",
				"expand",
				"at-sign",
				"map-pin-check-inside",
				"sticky-note-off",
				"music",
				"handshake",
				"earth-lock",
				"circle-user",
				"copy-plus",
				"droplet-off",
				"virus-off",
				"line-dot-left-horizontal",
				"disc",
				"diff",
				"search-check",
				"clipboard-check",
				"columns-2",
				"diamond-minus",
				"clipboard",
				"align-center-vertical",
				"diameter",
				"delete",
				"club",
				"cloud-fog",
				"mosque",
				"currency",
				"map-pin-house",
				"package-check",
				"chevron-first",
				"pencil",
				"boxes",
				"list-x",
				"copyright",
				"copyleft",
				"corner-up-right",
				"cookie",
				"clock-arrow-left",
				"container",
				"contact",
				"badge-indian-rupee",
				"construction",
				"redo-dot",
				"component",
				"align-start-horizontal",
				"chart-column-stacked",
				"file-plus",
				"git-pull-request-arrow",
				"coins",
				"decimals-arrow-right",
				"bell-dot",
				"folder-down",
				"cloud-drizzle",
				"cloud-backup",
				"align-horizontal-space-around",
				"door-closed-locked",
				"clock-9",
				"diamond",
				"blinds",
				"clapperboard",
				"circle-play",
				"book-search",
				"git-branch-minus",
				"circle-dashed-check",
				"recycle",
				"mountain-snow",
				"luggage",
				"chevrons-left-right-ellipsis",
				"bot-message-square",
				"phone-outgoing",
				"smartphone-charging",
				"chevron-left",
				"train-track",
				"cherry",
				"chart-bar-stacked",
				"sticky-note-plus",
				"chart-no-axes-column-decreasing",
				"chart-network",
				"chart-column-big",
				"chart-no-axes-combined",
				"metronome",
				"triangles-centerline-dashed-vertical",
				"arrow-down-1-0",
				"credit-card-minus",
				"candy",
				"arrow-left-right",
				"lightbulb-off",
				"panels-top-left",
				"beef-off",
				"locate-off",
				"bug",
				"test-tube",
				"brick-wall",
				"cooking-pot",
				"boom-box",
				"book-up",
				"book-plus",
				"laptop-minimal-check",
				"mail-open",
				"park",
				"baggage-claim",
				"variable",
				"arrow-right",
				"archive-restore",
			},
			{ "rbxassetid://136111683851629", "rbxassetid://135883070486325" },
			{
				[48] = {
					{ 1, { 24, 24 }, { 175, 0 } },
					{ 1, { 24, 24 }, { 625, 25 } },
					{ 1, { 24, 24 }, { 750, 350 } },
					{ 2, { 24, 24 }, { 25, 125 } },
					{ 1, { 24, 24 }, { 200, 750 } },
					{ 1, { 24, 24 }, { 575, 250 } },
					{ 1, { 24, 24 }, { 475, 900 } },
					{ 2, { 24, 24 }, { 25, 425 } },
					{ 1, { 24, 24 }, { 25, 375 } },
					{ 1, { 24, 24 }, { 650, 50 } },
					{ 1, { 24, 24 }, { 450, 475 } },
					{ 1, { 24, 24 }, { 25, 425 } },
					{ 1, { 24, 24 }, { 25, 975 } },
					{ 1, {
						24,
						24,
					}, { 775, 100 } },
					{ 1, { 24, 24 }, { 50, 75 } },
					{ 1, { 24, 24 }, { 125, 850 } },
					{ 1, { 24, 24 }, { 950, 375 } },
					{ 1, { 24, 24 }, { 750, 550 } },
					{ 1, { 24, 24 }, { 300, 75 } },
					{ 1, { 24, 24 }, { 75, 350 } },
					{ 1, { 24, 24 }, {
						600,
						275,
					} },
					{ 1, { 24, 24 }, { 850, 575 } },
					{ 1, { 24, 24 }, { 675, 350 } },
					{ 1, { 24, 24 }, { 400, 150 } },
					{ 1, {
						24,
						24,
					}, { 525, 975 } },
					{ 1, { 24, 24 }, { 25, 400 } },
					{ 1, { 24, 24 }, { 500, 475 } },
					{ 2, { 24, 24 }, { 150, 50 } },
					{ 1, { 24, 24 }, { 0, 750 } },
					{ 1, { 24, 24 }, { 275, 225 } },
					{ 1, { 24, 24 }, { 725, 600 } },
					{ 1, { 24, 24 }, {
						250,
						625,
					} },
					{ 1, { 24, 24 }, { 400, 900 } },
					{ 1, { 24, 24 }, { 850, 325 } },
					{ 1, { 24, 24 }, { 925, 550 } },
					{ 1, {
						24,
						24,
					}, { 450, 425 } },
					{ 1, { 24, 24 }, { 675, 625 } },
					{ 1, { 24, 24 }, { 100, 100 } },
					{ 1, { 24, 24 }, { 850, 150 } },
					{ 2, { 24, 24 }, { 0, 250 } },
					{ 1, { 24, 24 }, { 300, 150 } },
					{ 2, { 24, 24 }, { 375, 150 } },
					{ 1, { 24, 24 }, { 150, 575 } },
					{ 1, { 24, 24 }, { 900, 275 } },
					{ 1, { 24, 24 }, { 50, 675 } },
					{ 1, { 24, 24 }, { 50, 875 } },
					{ 1, {
						24,
						24,
					}, { 200, 400 } },
					{ 1, { 24, 24 }, { 425, 800 } },
					{ 1, { 24, 24 }, { 400, 775 } },
					{ 2, { 24, 24 }, { 25, 400 } },
					{ 1, { 24, 24 }, { 400, 925 } },
					{ 1, { 24, 24 }, { 50, 375 } },
					{ 1, { 24, 24 }, { 300, 350 } },
					{ 1, { 24, 24 }, {
						25,
						500,
					} },
					{ 1, { 24, 24 }, { 675, 475 } },
					{ 1, { 24, 24 }, { 500, 775 } },
					{ 1, { 24, 24 }, { 425, 75 } },
					{ 1, { 24, 24 }, { 850, 75 } },
					{ 1, { 24, 24 }, { 275, 375 } },
					{ 1, { 24, 24 }, { 950, 750 } },
					{ 1, { 24, 24 }, { 925, 800 } },
					{ 2, { 24, 24 }, { 75, 50 } },
					{ 1, { 24, 24 }, { 625, 925 } },
					{ 2, { 24, 24 }, { 450, 75 } },
					{ 1, { 24, 24 }, { 950, 75 } },
					{ 1, { 24, 24 }, { 650, 575 } },
					{ 1, { 24, 24 }, { 200, 650 } },
					{ 1, { 24, 24 }, { 225, 100 } },
					{ 1, { 24, 24 }, { 375, 500 } },
					{ 1, { 24, 24 }, { 800, 850 } },
					{ 1, { 24, 24 }, { 625, 650 } },
					{ 1, { 24, 24 }, { 750, 700 } },
					{
						1,
						{ 24, 24 },
						{ 600, 400 },
					},
					{ 1, { 24, 24 }, { 75, 200 } },
					{ 1, { 24, 24 }, { 675, 850 } },
					{ 2, { 24, 24 }, { 50, 225 } },
					{ 1, { 24, 24 }, { 75, 475 } },
					{ 2, { 24, 24 }, { 450, 100 } },
					{ 1, { 24, 24 }, { 450, 775 } },
					{ 2, { 24, 24 }, { 300, 175 } },
					{ 1, { 24, 24 }, { 900, 450 } },
					{ 2, { 24, 24 }, { 200, 150 } },
					{ 1, { 24, 24 }, { 225, 150 } },
					{
						1,
						{ 24, 24 },
						{ 25, 550 },
					},
					{ 1, { 24, 24 }, { 100, 75 } },
					{ 1, { 24, 24 }, { 225, 600 } },
					{ 1, { 24, 24 }, { 425, 775 } },
					{ 2, { 24, 24 }, { 200, 50 } },
					{ 1, { 24, 24 }, { 675, 400 } },
					{ 1, { 24, 24 }, { 875, 675 } },
					{ 1, { 24, 24 }, { 650, 275 } },
					{ 1, { 24, 24 }, { 125, 675 } },
					{ 1, { 24, 24 }, { 125, 125 } },
					{ 2, { 24, 24 }, { 175, 300 } },
					{
						1,
						{ 24, 24 },
						{ 475, 725 },
					},
					{ 1, { 24, 24 }, { 25, 825 } },
					{ 1, { 24, 24 }, { 650, 350 } },
					{ 1, { 24, 24 }, { 250, 725 } },
					{ 1, { 24, 24 }, { 675, 575 } },
					{ 1, { 24, 24 }, { 450, 300 } },
					{ 1, { 24, 24 }, { 850, 475 } },
					{ 1, { 24, 24 }, { 325, 450 } },
					{ 1, { 24, 24 }, { 225, 125 } },
					{ 1, { 24, 24 }, { 725, 25 } },
					{ 2, { 24, 24 }, { 125, 300 } },
					{ 1, { 24, 24 }, { 25, 250 } },
					{ 1, { 24, 24 }, { 50, 425 } },
					{ 1, { 24, 24 }, { 350, 825 } },
					{ 1, { 24, 24 }, { 450, 825 } },
					{ 1, { 24, 24 }, { 225, 375 } },
					{ 1, { 24, 24 }, { 200, 800 } },
					{ 1, { 24, 24 }, { 550, 250 } },
					{ 2, { 24, 24 }, { 150, 200 } },
					{ 1, { 24, 24 }, { 25, 950 } },
					{ 1, { 24, 24 }, { 100, 575 } },
					{ 1, { 24, 24 }, { 75, 550 } },
					{
						1,
						{ 24, 24 },
						{ 50, 350 },
					},
					{ 1, { 24, 24 }, { 325, 375 } },
					{ 1, { 24, 24 }, { 525, 950 } },
					{ 1, { 24, 24 }, { 200, 0 } },
					{ 1, { 24, 24 }, { 525, 450 } },
					{ 1, { 24, 24 }, { 375, 325 } },
					{ 1, { 24, 24 }, { 600, 700 } },
					{ 1, { 24, 24 }, { 500, 75 } },
					{ 1, { 24, 24 }, { 525, 100 } },
					{ 1, { 24, 24 }, { 175, 225 } },
					{ 1, { 24, 24 }, { 950, 775 } },
					{ 1, { 24, 24 }, { 975, 875 } },
					{ 1, { 24, 24 }, { 275, 525 } },
					{ 1, { 24, 24 }, { 100, 825 } },
					{ 1, { 24, 24 }, { 850, 300 } },
					{ 1, { 24, 24 }, { 75, 300 } },
					{ 1, { 24, 24 }, { 475, 550 } },
					{ 2, { 24, 24 }, { 125, 100 } },
					{ 1, { 24, 24 }, { 475, 75 } },
					{ 1, { 24, 24 }, { 400, 275 } },
					{ 1, { 24, 24 }, { 950, 200 } },
					{ 1, { 24, 24 }, { 300, 250 } },
					{ 1, { 24, 24 }, { 825, 150 } },
					{ 1, { 24, 24 }, { 75, 150 } },
					{ 2, { 24, 24 }, { 225, 75 } },
					{ 1, { 24, 24 }, { 675, 675 } },
					{ 1, { 24, 24 }, { 450, 325 } },
					{ 1, { 24, 24 }, { 400, 575 } },
					{ 1, { 24, 24 }, { 350, 125 } },
					{ 2, { 24, 24 }, { 125, 225 } },
					{ 1, { 24, 24 }, { 150, 625 } },
					{ 1, { 24, 24 }, { 225, 825 } },
					{ 1, { 24, 24 }, { 325, 525 } },
					{ 2, { 24, 24 }, { 425, 25 } },
					{ 1, { 24, 24 }, { 650, 750 } },
					{ 1, { 24, 24 }, { 475, 750 } },
					{ 1, { 24, 24 }, { 0, 100 } },
					{ 2, { 24, 24 }, { 225, 25 } },
					{ 1, { 24, 24 }, { 525, 75 } },
					{ 1, { 24, 24 }, { 375, 850 } },
					{ 1, { 24, 24 }, { 800, 50 } },
					{ 2, { 24, 24 }, { 400, 75 } },
					{ 2, { 24, 24 }, { 50, 50 } },
					{ 1, { 24, 24 }, { 275, 350 } },
					{ 1, { 24, 24 }, { 450, 875 } },
					{ 2, { 24, 24 }, { 0, 300 } },
					{ 1, { 24, 24 }, { 300, 275 } },
					{ 1, { 24, 24 }, { 50, 500 } },
					{
						1,
						{ 24, 24 },
						{ 450, 500 },
					},
					{ 1, { 24, 24 }, { 0, 700 } },
					{ 1, { 24, 24 }, { 725, 375 } },
					{ 1, { 24, 24 }, { 25, 450 } },
					{ 1, { 24, 24 }, { 50, 625 } },
					{ 1, { 24, 24 }, { 675, 700 } },
					{ 1, { 24, 24 }, { 0, 350 } },
					{ 1, { 24, 24 }, { 100, 250 } },
					{ 1, { 24, 24 }, { 200, 675 } },
					{ 1, { 24, 24 }, { 25, 475 } },
					{ 1, { 24, 24 }, { 100, 600 } },
					{ 2, {
						24,
						24,
					}, { 175, 250 } },
					{ 1, { 24, 24 }, { 950, 0 } },
					{ 2, { 24, 24 }, { 300, 150 } },
					{ 1, { 24, 24 }, { 250, 75 } },
					{ 1, { 24, 24 }, { 100, 200 } },
					{ 1, { 24, 24 }, { 50, 125 } },
					{ 1, { 24, 24 }, { 175, 875 } },
					{ 1, { 24, 24 }, {
						400,
						875,
					} },
					{ 1, { 24, 24 }, { 800, 750 } },
					{ 1, { 24, 24 }, { 900, 25 } },
					{ 1, { 24, 24 }, { 450, 0 } },
					{ 1, { 24, 24 }, { 25, 100 } },
					{ 1, { 24, 24 }, { 425, 400 } },
					{ 1, { 24, 24 }, { 475, 100 } },
					{ 1, { 24, 24 }, { 800, 425 } },
					{ 1, { 24, 24 }, { 875, 25 } },
					{ 1, { 24, 24 }, { 325, 50 } },
					{ 1, { 24, 24 }, { 425, 925 } },
					{ 1, { 24, 24 }, { 975, 350 } },
					{ 1, { 24, 24 }, { 300, 475 } },
					{ 1, { 24, 24 }, { 150, 800 } },
					{ 1, { 24, 24 }, { 325, 225 } },
					{ 1, { 24, 24 }, { 375, 125 } },
					{ 1, { 24, 24 }, { 825, 800 } },
					{ 1, { 24, 24 }, { 0, 675 } },
					{ 2, { 24, 24 }, { 375, 100 } },
					{
						1,
						{ 24, 24 },
						{ 175, 425 },
					},
					{ 1, { 24, 24 }, { 125, 525 } },
					{ 1, { 24, 24 }, { 900, 825 } },
					{ 1, { 24, 24 }, { 950, 300 } },
					{ 1, { 24, 24 }, { 350, 900 } },
					{ 1, { 24, 24 }, { 425, 50 } },
					{ 1, { 24, 24 }, { 75, 50 } },
					{ 2, { 24, 24 }, { 150, 125 } },
					{ 1, { 24, 24 }, { 425, 550 } },
					{ 1, { 24, 24 }, { 625, 725 } },
					{ 1, { 24, 24 }, { 150, 900 } },
					{ 1, { 24, 24 }, { 275, 550 } },
					{ 1, { 24, 24 }, { 50, 325 } },
					{ 1, { 24, 24 }, { 275, 875 } },
					{ 1, { 24, 24 }, { 825, 0 } },
					{ 1, { 24, 24 }, { 525, 625 } },
					{ 1, { 24, 24 }, { 825, 125 } },
					{ 1, { 24, 24 }, { 550, 600 } },
					{ 1, { 24, 24 }, { 250, 875 } },
					{ 1, { 24, 24 }, { 775, 450 } },
					{ 2, { 24, 24 }, { 450, 125 } },
					{ 2, { 24, 24 }, { 475, 100 } },
					{ 1, { 24, 24 }, { 50, 250 } },
					{ 1, { 24, 24 }, { 0, 325 } },
					{ 2, { 24, 24 }, { 75, 475 } },
					{ 1, { 24, 24 }, { 825, 250 } },
					{ 1, { 24, 24 }, { 425, 450 } },
					{ 1, { 24, 24 }, { 825, 275 } },
					{ 1, { 24, 24 }, { 150, 125 } },
					{ 2, { 24, 24 }, {
						275,
						125,
					} },
					{ 1, { 24, 24 }, { 700, 375 } },
					{ 2, { 24, 24 }, { 175, 375 } },
					{ 2, { 24, 24 }, { 50, 0 } },
					{ 1, { 24, 24 }, { 675, 525 } },
					{ 1, { 24, 24 }, { 700, 525 } },
					{ 2, { 24, 24 }, { 225, 300 } },
					{ 1, { 24, 24 }, { 775, 750 } },
					{ 1, { 24, 24 }, { 350, 550 } },
					{ 1, { 24, 24 }, { 675, 150 } },
					{ 1, { 24, 24 }, { 650, 250 } },
					{ 1, { 24, 24 }, {
						150,
						600,
					} },
					{ 1, { 24, 24 }, { 125, 100 } },
					{ 2, { 24, 24 }, { 225, 325 } },
					{ 1, { 24, 24 }, { 825, 850 } },
					{ 1, {
						24,
						24,
					}, { 525, 675 } },
					{ 1, { 24, 24 }, { 300, 425 } },
					{ 1, { 24, 24 }, { 250, 475 } },
					{ 1, { 24, 24 }, { 850, 450 } },
					{ 2, { 24, 24 }, { 250, 300 } },
					{ 2, { 24, 24 }, { 100, 350 } },
					{ 1, { 24, 24 }, { 875, 975 } },
					{ 2, { 24, 24 }, { 275, 275 } },
					{ 1, { 24, 24 }, { 300, 400 } },
					{ 1, { 24, 24 }, { 625, 525 } },
					{ 1, { 24, 24 }, { 350, 975 } },
					{ 1, { 24, 24 }, { 75, 700 } },
					{ 1, { 24, 24 }, { 975, 700 } },
					{ 1, { 24, 24 }, { 825, 50 } },
					{ 2, { 24, 24 }, { 325, 100 } },
					{ 1, { 24, 24 }, { 50, 575 } },
					{ 2, { 24, 24 }, { 350, 175 } },
					{ 1, { 24, 24 }, { 250, 650 } },
					{ 1, { 24, 24 }, { 575, 900 } },
					{ 1, { 24, 24 }, { 50, 50 } },
					{ 2, { 24, 24 }, { 350, 200 } },
					{ 2, { 24, 24 }, { 375, 175 } },
					{
						1,
						{ 24, 24 },
						{ 725, 650 },
					},
					{ 2, { 24, 24 }, { 275, 250 } },
					{ 1, { 24, 24 }, { 600, 925 } },
					{ 1, { 24, 24 }, { 550, 925 } },
					{ 2, { 24, 24 }, { 475, 75 } },
					{ 1, { 24, 24 }, { 975, 625 } },
					{ 1, { 24, 24 }, { 675, 825 } },
					{ 2, { 24, 24 }, { 100, 425 } },
					{ 2, { 24, 24 }, { 125, 400 } },
					{ 2, { 24, 24 }, { 175, 350 } },
					{ 1, { 24, 24 }, { 125, 825 } },
					{ 1, { 24, 24 }, { 50, 475 } },
					{ 1, { 24, 24 }, { 925, 650 } },
					{ 2, { 24, 24 }, { 150, 375 } },
					{ 1, { 24, 24 }, {
						375,
						100,
					} },
					{ 2, { 24, 24 }, { 250, 275 } },
					{ 1, { 24, 24 }, { 725, 175 } },
					{ 1, { 24, 24 }, { 625, 175 } },
					{ 1, {
						24,
						24,
					}, { 600, 575 } },
					{ 1, { 24, 24 }, { 425, 725 } },
					{ 2, { 24, 24 }, { 125, 150 } },
					{ 1, { 24, 24 }, { 350, 500 } },
					{ 1, { 24, 24 }, { 375, 275 } },
					{ 2, { 24, 24 }, { 325, 200 } },
					{ 2, { 24, 24 }, { 400, 0 } },
					{ 1, { 24, 24 }, { 900, 675 } },
					{ 1, { 24, 24 }, { 200, 500 } },
					{ 1, { 24, 24 }, { 500, 625 } },
					{ 1, { 24, 24 }, { 75, 225 } },
					{ 1, { 24, 24 }, { 525, 150 } },
					{ 1, { 24, 24 }, { 150, 950 } },
					{ 2, { 24, 24 }, { 425, 100 } },
					{ 1, { 24, 24 }, { 575, 125 } },
					{ 1, { 24, 24 }, { 0, 175 } },
					{ 1, { 24, 24 }, { 625, 425 } },
					{ 1, { 24, 24 }, { 675, 0 } },
					{ 2, { 24, 24 }, {
						400,
						150,
					} },
					{ 1, { 24, 24 }, { 75, 325 } },
					{ 2, { 24, 24 }, { 100, 0 } },
					{ 2, { 24, 24 }, { 25, 475 } },
					{ 2, { 24, 24 }, { 75, 425 } },
					{ 1, { 24, 24 }, { 450, 800 } },
					{ 2, { 24, 24 }, { 50, 450 } },
					{ 1, { 24, 24 }, { 125, 400 } },
					{
						2,
						{ 24, 24 },
						{ 125, 375 },
					},
					{ 2, { 24, 24 }, { 100, 400 } },
					{ 1, { 24, 24 }, { 500, 150 } },
					{ 1, { 24, 24 }, { 600, 875 } },
					{ 1, { 24, 24 }, { 775, 150 } },
					{ 1, { 24, 24 }, { 975, 325 } },
					{ 1, { 24, 24 }, { 450, 350 } },
					{ 2, { 24, 24 }, { 225, 275 } },
					{ 1, { 24, 24 }, { 700, 250 } },
					{ 1, { 24, 24 }, { 875, 425 } },
					{ 1, { 24, 24 }, { 550, 275 } },
					{ 1, { 24, 24 }, { 25, 200 } },
					{ 1, { 24, 24 }, { 150, 450 } },
					{ 1, { 24, 24 }, { 550, 0 } },
					{ 2, { 24, 24 }, { 200, 300 } },
					{ 2, { 24, 24 }, { 250, 250 } },
					{ 1, { 24, 24 }, { 475, 125 } },
					{ 2, { 24, 24 }, { 275, 225 } },
					{ 2, { 24, 24 }, { 300, 200 } },
					{ 1, { 24, 24 }, { 400, 725 } },
					{ 2, { 24, 24 }, { 325, 175 } },
					{ 1, { 24, 24 }, { 225, 625 } },
					{ 1, { 24, 24 }, { 825, 625 } },
					{ 1, { 24, 24 }, { 600, 250 } },
					{ 1, { 24, 24 }, { 750, 850 } },
					{ 2, { 24, 24 }, {
						375,
						125,
					} },
					{ 2, { 24, 24 }, { 400, 100 } },
					{ 1, { 24, 24 }, { 375, 950 } },
					{ 1, { 24, 24 }, { 175, 275 } },
					{ 2, {
						24,
						24,
					}, { 425, 75 } },
					{ 1, { 24, 24 }, { 275, 775 } },
					{ 1, { 24, 24 }, { 675, 500 } },
					{ 1, { 24, 24 }, { 50, 950 } },
					{ 1, { 24, 24 }, { 50, 300 } },
					{ 1, { 24, 24 }, { 525, 225 } },
					{ 1, { 24, 24 }, { 425, 275 } },
					{ 1, { 24, 24 }, {
						650,
						850,
					} },
					{ 2, { 24, 24 }, { 0, 475 } },
					{ 2, { 24, 24 }, { 275, 175 } },
					{ 1, { 24, 24 }, { 650, 475 } },
					{ 2, { 24, 24 }, { 25, 450 } },
					{ 2, { 24, 24 }, { 75, 400 } },
					{ 1, { 24, 24 }, { 500, 975 } },
					{ 2, { 24, 24 }, { 100, 375 } },
					{ 2, { 24, 24 }, { 50, 425 } },
					{ 1, { 24, 24 }, { 525, 925 } },
					{ 1, { 24, 24 }, { 150, 50 } },
					{ 2, { 24, 24 }, { 125, 350 } },
					{ 2, { 24, 24 }, { 0, 425 } },
					{ 2, { 24, 24 }, { 200, 275 } },
					{ 1, { 24, 24 }, { 750, 125 } },
					{ 1, { 24, 24 }, { 725, 700 } },
					{ 1, { 24, 24 }, { 950, 850 } },
					{ 2, { 24, 24 }, { 250, 225 } },
					{ 2, { 24, 24 }, { 150, 325 } },
					{ 2, { 24, 24 }, { 125, 0 } },
					{ 2, { 24, 24 }, { 50, 25 } },
					{ 1, { 24, 24 }, { 25, 525 } },
					{ 1, { 24, 24 }, { 550, 375 } },
					{ 2, { 24, 24 }, { 275, 200 } },
					{ 1, { 24, 24 }, { 25, 350 } },
					{ 1, { 24, 24 }, { 75, 975 } },
					{ 1, { 24, 24 }, { 325, 400 } },
					{ 1, { 24, 24 }, { 475, 350 } },
					{ 1, { 24, 24 }, { 225, 925 } },
					{ 2, { 24, 24 }, { 325, 150 } },
					{ 2, { 24, 24 }, { 175, 25 } },
					{ 2, { 24, 24 }, { 425, 50 } },
					{ 1, { 24, 24 }, { 850, 250 } },
					{ 1, { 24, 24 }, { 750, 0 } },
					{ 1, { 24, 24 }, { 625, 625 } },
					{ 1, { 24, 24 }, { 250, 600 } },
					{ 1, { 24, 24 }, { 225, 0 } },
					{ 2, { 24, 24 }, { 475, 0 } },
					{ 1, { 24, 24 }, { 550, 300 } },
					{ 1, { 24, 24 }, { 575, 200 } },
					{ 2, { 24, 24 }, { 50, 400 } },
					{ 1, { 24, 24 }, {
						450,
						975,
					} },
					{ 1, { 24, 24 }, { 225, 275 } },
					{ 1, { 24, 24 }, { 800, 500 } },
					{ 1, { 24, 24 }, { 225, 700 } },
					{ 1, {
						24,
						24,
					}, { 300, 450 } },
					{ 1, { 24, 24 }, { 675, 25 } },
					{ 1, { 24, 24 }, { 225, 875 } },
					{ 1, { 24, 24 }, { 775, 250 } },
					{ 2, { 24, 24 }, { 250, 50 } },
					{ 1, { 24, 24 }, { 325, 600 } },
					{ 2, { 24, 24 }, { 150, 300 } },
					{ 1, { 24, 24 }, {
						0,
						450,
					} },
					{ 1, { 24, 24 }, { 250, 800 } },
					{ 1, { 24, 24 }, { 225, 175 } },
					{ 2, { 24, 24 }, { 175, 275 } },
					{ 1, { 24, 24 }, { 450, 625 } },
					{ 1, { 24, 24 }, { 500, 125 } },
					{ 1, { 24, 24 }, { 875, 75 } },
					{ 1, { 24, 24 }, { 100, 650 } },
					{ 1, { 24, 24 }, { 175, 175 } },
					{ 1, { 24, 24 }, { 0, 150 } },
					{ 1, { 24, 24 }, { 250, 275 } },
					{ 1, { 24, 24 }, { 600, 550 } },
					{ 1, { 24, 24 }, { 250, 125 } },
					{ 1, { 24, 24 }, { 125, 325 } },
					{ 2, { 24, 24 }, { 225, 225 } },
					{ 1, { 24, 24 }, { 900, 875 } },
					{ 1, { 24, 24 }, { 50, 525 } },
					{ 1, { 24, 24 }, { 500, 350 } },
					{ 1, { 24, 24 }, { 325, 175 } },
					{ 1, { 24, 24 }, { 150, 825 } },
					{ 1, { 24, 24 }, { 200, 475 } },
					{ 1, { 24, 24 }, { 25, 300 } },
					{ 1, { 24, 24 }, { 800, 400 } },
					{ 1, { 24, 24 }, { 275, 0 } },
					{ 1, { 24, 24 }, { 150, 975 } },
					{ 1, { 24, 24 }, { 475, 325 } },
					{ 2, { 24, 24 }, { 475, 25 } },
					{ 1, { 24, 24 }, { 750, 625 } },
					{ 2, { 24, 24 }, { 350, 100 } },
					{ 1, { 24, 24 }, { 550, 25 } },
					{ 1, { 24, 24 }, { 550, 225 } },
					{ 2, { 24, 24 }, { 325, 125 } },
					{ 1, { 24, 24 }, { 275, 650 } },
					{ 1, { 24, 24 }, { 175, 300 } },
					{ 2, { 24, 24 }, { 400, 50 } },
					{ 1, { 24, 24 }, { 600, 600 } },
					{ 2, { 24, 24 }, { 0, 175 } },
					{ 1, { 24, 24 }, { 650, 875 } },
					{ 1, { 24, 24 }, { 775, 525 } },
					{ 1, { 24, 24 }, { 925, 575 } },
					{ 1, { 24, 24 }, { 825, 400 } },
					{ 2, { 24, 24 }, { 50, 375 } },
					{ 2, { 24, 24 }, { 75, 350 } },
					{ 1, { 24, 24 }, { 575, 750 } },
					{ 1, { 24, 24 }, { 725, 75 } },
					{ 1, { 24, 24 }, { 650, 0 } },
					{ 1, { 24, 24 }, { 475, 50 } },
					{ 1, { 24, 24 }, { 575, 0 } },
					{ 1, { 24, 24 }, { 800, 300 } },
					{ 1, { 24, 24 }, { 375, 650 } },
					{ 1, { 24, 24 }, { 975, 900 } },
					{ 1, { 24, 24 }, { 775, 400 } },
					{ 2, { 24, 24 }, { 200, 225 } },
					{ 1, { 24, 24 }, { 225, 25 } },
					{ 1, { 24, 24 }, { 950, 825 } },
					{ 2, { 24, 24 }, { 225, 200 } },
					{ 2, { 24, 24 }, { 250, 175 } },
					{ 1, { 24, 24 }, { 400, 350 } },
					{ 2, { 24, 24 }, { 25, 75 } },
					{ 1, { 24, 24 }, { 600, 975 } },
					{ 2, { 24, 24 }, { 275, 150 } },
					{ 1, { 24, 24 }, { 25, 725 } },
					{ 1, { 24, 24 }, { 550, 400 } },
					{ 2, { 24, 24 }, { 350, 75 } },
					{ 1, { 24, 24 }, { 600, 125 } },
					{ 1, { 24, 24 }, { 0, 550 } },
					{ 1, { 24, 24 }, { 150, 750 } },
					{ 1, {
						24,
						24,
					}, { 300, 50 } },
					{ 1, { 24, 24 }, { 350, 450 } },
					{ 1, { 24, 24 }, { 600, 325 } },
					{ 2, { 24, 24 }, { 375, 50 } },
					{ 1, { 24, 24 }, { 875, 150 } },
					{ 1, { 24, 24 }, { 150, 700 } },
					{ 2, { 24, 24 }, { 400, 25 } },
					{ 1, { 24, 24 }, {
						200,
						450,
					} },
					{ 1, { 24, 24 }, { 100, 450 } },
					{ 2, { 24, 24 }, { 425, 0 } },
					{ 2, { 24, 24 }, { 0, 400 } },
					{ 1, { 24, 24 }, { 100, 700 } },
					{ 1, { 24, 24 }, { 975, 525 } },
					{ 1, { 24, 24 }, { 525, 350 } },
					{ 2, { 24, 24 }, { 25, 325 } },
					{ 1, { 24, 24 }, { 725, 250 } },
					{ 1, { 24, 24 }, { 200, 150 } },
					{ 2, { 24, 24 }, { 375, 75 } },
					{ 2, { 24, 24 }, { 75, 325 } },
					{ 1, { 24, 24 }, { 200, 850 } },
					{ 1, { 24, 24 }, { 550, 775 } },
					{ 1, { 24, 24 }, { 400, 600 } },
					{ 1, { 24, 24 }, { 0, 625 } },
					{ 1, { 24, 24 }, { 350, 625 } },
					{ 1, { 24, 24 }, { 200, 775 } },
					{ 2, { 24, 24 }, { 150, 400 } },
					{
						1,
						{ 24, 24 },
						{ 700, 975 },
					},
					{ 1, { 24, 24 }, { 875, 800 } },
					{ 1, { 24, 24 }, { 475, 250 } },
					{ 1, { 24, 24 }, { 375, 475 } },
					{ 1, { 24, 24 }, { 500, 950 } },
					{ 2, { 24, 24 }, { 100, 300 } },
					{ 1, { 24, 24 }, { 925, 625 } },
					{ 1, { 24, 24 }, { 450, 400 } },
					{ 2, { 24, 24 }, { 125, 275 } },
					{ 1, { 24, 24 }, { 975, 250 } },
					{ 1, { 24, 24 }, { 375, 350 } },
					{ 2, { 24, 24 }, { 0, 275 } },
					{ 1, { 24, 24 }, { 600, 825 } },
					{ 1, { 24, 24 }, { 400, 700 } },
					{ 2, { 24, 24 }, { 150, 250 } },
					{ 1, { 24, 24 }, { 500, 200 } },
					{ 2, { 24, 24 }, { 200, 200 } },
					{ 2, { 24, 24 }, { 225, 175 } },
					{ 1, { 24, 24 }, { 925, 175 } },
					{ 1, { 24, 24 }, { 600, 525 } },
					{ 1, { 24, 24 }, { 675, 175 } },
					{ 2, { 24, 24 }, { 250, 150 } },
					{ 1, { 24, 24 }, { 275, 475 } },
					{ 1, { 24, 24 }, { 500, 325 } },
					{ 1, { 24, 24 }, { 575, 450 } },
					{ 2, { 24, 24 }, {
						125,
						25,
					} },
					{ 1, { 24, 24 }, { 975, 650 } },
					{ 1, { 24, 24 }, { 850, 425 } },
					{ 2, { 24, 24 }, { 350, 50 } },
					{ 1, { 24, 24 }, { 575, 700 } },
					{ 2, { 24, 24 }, { 275, 100 } },
					{ 2, { 24, 24 }, { 300, 100 } },
					{ 1, { 24, 24 }, { 200, 425 } },
					{ 2, { 24, 24 }, { 375, 25 } },
					{ 1, { 24, 24 }, { 0, 525 } },
					{ 1, { 24, 24 }, { 75, 425 } },
					{ 1, { 24, 24 }, { 75, 525 } },
					{ 2, { 24, 24 }, { 0, 375 } },
					{ 1, { 24, 24 }, { 650, 675 } },
					{ 1, { 24, 24 }, { 75, 0 } },
					{ 2, { 24, 24 }, {
						50,
						325,
					} },
					{ 1, { 24, 24 }, { 250, 575 } },
					{ 1, { 24, 24 }, { 725, 200 } },
					{ 1, { 24, 24 }, { 350, 850 } },
					{ 1, {
						24,
						24,
					}, { 50, 175 } },
					{ 1, { 24, 24 }, { 125, 575 } },
					{ 1, { 24, 24 }, { 575, 75 } },
					{ 1, { 24, 24 }, { 200, 275 } },
					{ 1, { 24, 24 }, { 550, 725 } },
					{ 1, { 24, 24 }, { 125, 550 } },
					{ 1, { 24, 24 }, { 550, 425 } },
					{ 1, { 24, 24 }, {
						100,
						625,
					} },
					{ 1, { 24, 24 }, { 900, 375 } },
					{ 1, { 24, 24 }, { 550, 125 } },
					{ 1, { 24, 24 }, { 375, 225 } },
					{ 1, {
						24,
						24,
					}, { 850, 25 } },
					{ 1, { 24, 24 }, { 950, 875 } },
					{ 1, { 24, 24 }, { 175, 100 } },
					{ 1, { 24, 24 }, { 850, 125 } },
					{ 1, { 24, 24 }, { 675, 275 } },
					{ 1, { 24, 24 }, { 450, 75 } },
					{ 1, { 24, 24 }, { 0, 425 } },
					{ 1, { 24, 24 }, {
						300,
						500,
					} },
					{ 1, { 24, 24 }, { 800, 475 } },
					{ 1, { 24, 24 }, { 200, 700 } },
					{ 2, { 24, 24 }, { 175, 200 } },
					{ 2, {
						24,
						24,
					}, { 200, 175 } },
					{ 1, { 24, 24 }, { 250, 850 } },
					{ 1, { 24, 24 }, { 0, 950 } },
					{ 1, { 24, 24 }, { 150, 550 } },
					{ 1, { 24, 24 }, { 500, 400 } },
					{ 2, { 24, 24 }, { 225, 150 } },
					{ 2, { 24, 24 }, { 250, 125 } },
					{ 2, { 24, 24 }, {
						300,
						75,
					} },
					{ 2, { 24, 24 }, { 125, 50 } },
					{ 1, { 24, 24 }, { 550, 625 } },
					{ 2, { 24, 24 }, { 100, 275 } },
					{ 1, { 24, 24 }, { 475, 275 } },
					{ 1, { 24, 24 }, { 375, 25 } },
					{ 2, { 24, 24 }, { 350, 25 } },
					{ 1, { 24, 24 }, { 750, 400 } },
					{ 1, { 24, 24 }, { 0, 825 } },
					{ 1, { 24, 24 }, { 475, 450 } },
					{ 1, { 24, 24 }, { 400, 175 } },
					{ 2, { 24, 24 }, { 50, 300 } },
					{ 1, { 24, 24 }, { 375, 700 } },
					{ 1, { 24, 24 }, { 125, 300 } },
					{ 1, { 24, 24 }, { 575, 100 } },
					{ 2, { 24, 24 }, { 375, 0 } },
					{ 1, { 24, 24 }, { 100, 175 } },
					{ 1, { 24, 24 }, { 125, 175 } },
					{ 1, { 24, 24 }, { 400, 525 } },
					{
						2,
						{ 24, 24 },
						{ 225, 125 },
					},
					{ 2, { 24, 24 }, { 75, 275 } },
					{ 2, { 24, 24 }, { 475, 50 } },
					{ 1, { 24, 24 }, { 825, 375 } },
					{ 1, { 24, 24 }, { 700, 125 } },
					{ 2, { 24, 24 }, { 100, 250 } },
					{ 1, { 24, 24 }, { 875, 775 } },
					{ 2, { 24, 24 }, { 450, 0 } },
					{ 2, { 24, 24 }, { 300, 50 } },
					{ 2, { 24, 24 }, { 125, 250 } },
					{ 1, { 24, 24 }, { 525, 175 } },
					{ 1, { 24, 24 }, { 25, 150 } },
					{ 1, { 24, 24 }, { 100, 525 } },
					{ 2, { 24, 24 }, { 25, 300 } },
					{ 2, { 24, 24 }, { 0, 325 } },
					{ 1, { 24, 24 }, { 0, 225 } },
					{ 1, { 24, 24 }, { 150, 525 } },
					{ 1, { 24, 24 }, { 350, 225 } },
					{ 2, { 24, 24 }, {
						300,
						125,
					} },
					{ 1, { 24, 24 }, { 300, 900 } },
					{ 1, { 24, 24 }, { 100, 275 } },
					{ 1, { 24, 24 }, { 475, 475 } },
					{ 1, {
						24,
						24,
					}, { 725, 550 } },
					{ 2, { 24, 24 }, { 75, 250 } },
					{ 2, { 24, 24 }, { 100, 225 } },
					{ 2, { 24, 24 }, { 325, 25 } },
					{ 2, { 24, 24 }, { 150, 175 } },
					{ 1, { 24, 24 }, { 525, 800 } },
					{ 2, { 24, 24 }, { 225, 100 } },
					{ 1, { 24, 24 }, {
						50,
						275,
					} },
					{ 2, { 24, 24 }, { 200, 125 } },
					{ 2, { 24, 24 }, { 250, 75 } },
					{ 2, { 24, 24 }, { 275, 50 } },
					{ 2, { 24, 24 }, { 325, 0 } },
					{ 1, { 24, 24 }, { 575, 825 } },
					{ 2, { 24, 24 }, { 300, 25 } },
					{ 1, { 24, 24 }, { 825, 25 } },
					{ 2, { 24, 24 }, { 25, 275 } },
					{ 1, { 24, 24 }, { 925, 525 } },
					{ 2, { 24, 24 }, { 50, 250 } },
					{ 1, { 24, 24 }, { 850, 950 } },
					{ 1, { 24, 24 }, { 800, 550 } },
					{ 1, { 24, 24 }, { 925, 225 } },
					{ 2, { 24, 24 }, { 100, 200 } },
					{ 1, { 24, 24 }, { 175, 75 } },
					{ 1, { 24, 24 }, { 625, 850 } },
					{ 1, { 24, 24 }, { 400, 475 } },
					{ 2, { 24, 24 }, { 150, 150 } },
					{ 2, {
						24,
						24,
					}, { 125, 200 } },
					{ 1, { 24, 24 }, { 675, 975 } },
					{ 1, { 24, 24 }, { 50, 750 } },
					{ 1, { 24, 24 }, { 150, 675 } },
					{ 1, { 24, 24 }, { 200, 25 } },
					{ 1, { 24, 24 }, { 600, 800 } },
					{ 1, { 24, 24 }, { 825, 175 } },
					{ 2, { 24, 24 }, {
						125,
						175,
					} },
					{ 1, { 24, 24 }, { 775, 825 } },
					{ 2, { 24, 24 }, { 200, 100 } },
					{ 2, { 24, 24 }, { 300, 0 } },
					{ 1, { 24, 24 }, { 775, 325 } },
					{ 1, { 24, 24 }, { 625, 975 } },
					{ 1, { 24, 24 }, { 425, 975 } },
					{ 2, { 24, 24 }, { 75, 200 } },
					{ 1, { 24, 24 }, { 300, 325 } },
					{ 1, { 24, 24 }, { 775, 625 } },
					{ 1, { 24, 24 }, { 650, 500 } },
					{ 1, { 24, 24 }, {
						500,
						275,
					} },
					{ 2, { 24, 24 }, { 200, 325 } },
					{ 1, { 24, 24 }, { 250, 950 } },
					{ 1, { 24, 24 }, { 850, 225 } },
					{ 2, {
						24,
						24,
					}, { 225, 50 } },
					{ 1, { 24, 24 }, { 75, 600 } },
					{ 2, { 24, 24 }, { 250, 25 } },
					{ 1, { 24, 24 }, { 75, 575 } },
					{ 1, { 24, 24 }, { 900, 900 } },
					{ 1, { 24, 24 }, { 100, 925 } },
					{ 1, { 24, 24 }, { 575, 50 } },
					{ 2, { 24, 24 }, { 200, 75 } },
					{ 1, { 24, 24 }, { 900, 975 } },
					{ 2, { 24, 24 }, { 275, 0 } },
					{ 1, { 24, 24 }, { 0, 0 } },
					{ 1, { 24, 24 }, {
						100,
						425,
					} },
					{ 1, { 24, 24 }, { 950, 950 } },
					{ 1, { 24, 24 }, { 375, 725 } },
					{ 2, { 24, 24 }, { 50, 200 } },
					{ 1, {
						24,
						24,
					}, { 500, 725 } },
					{ 2, { 24, 24 }, { 125, 125 } },
					{ 2, { 24, 24 }, { 100, 150 } },
					{ 1, { 24, 24 }, { 100, 900 } },
					{ 1, { 24, 24 }, { 250, 775 } },
					{ 1, { 24, 24 }, { 275, 100 } },
					{ 1, { 24, 24 }, { 800, 975 } },
					{ 1, { 24, 24 }, { 0, 875 } },
					{ 2, { 24, 24 }, { 250, 0 } },
					{ 1, { 24, 24 }, { 350, 75 } },
					{ 1, { 24, 24 }, { 800, 75 } },
					{ 1, {
						24,
						24,
					}, { 400, 500 } },
					{ 2, { 24, 24 }, { 175, 75 } },
					{ 1, { 24, 24 }, { 875, 875 } },
					{ 2, { 24, 24 }, { 0, 225 } },
					{ 1, { 24, 24 }, { 325, 700 } },
					{ 1, { 24, 24 }, { 450, 50 } },
					{ 2, { 24, 24 }, { 25, 200 } },
					{ 1, { 24, 24 }, { 575, 975 } },
					{ 2, { 24, 24 }, { 50, 175 } },
					{ 1, { 24, 24 }, { 425, 325 } },
					{ 2, { 24, 24 }, { 100, 125 } },
					{ 1, { 24, 24 }, { 650, 775 } },
					{ 1, { 24, 24 }, { 375, 150 } },
					{ 1, { 24, 24 }, { 600, 625 } },
					{ 1, { 24, 24 }, { 0, 275 } },
					{
						1,
						{ 24, 24 },
						{ 550, 50 },
					},
					{ 1, { 24, 24 }, { 825, 925 } },
					{ 1, { 24, 24 }, { 375, 825 } },
					{ 1, { 24, 24 }, { 350, 300 } },
					{ 2, { 24, 24 }, { 150, 75 } },
					{ 2, { 24, 24 }, { 200, 25 } },
					{ 1, { 24, 24 }, { 650, 375 } },
					{ 2, { 24, 24 }, { 0, 200 } },
					{ 1, { 24, 24 }, { 975, 475 } },
					{ 1, { 24, 24 }, { 775, 300 } },
					{ 1, { 24, 24 }, { 925, 775 } },
					{ 1, {
						24,
						24,
					}, { 0, 850 } },
					{ 1, { 24, 24 }, { 100, 25 } },
					{ 1, { 24, 24 }, { 300, 750 } },
					{ 1, { 24, 24 }, { 425, 425 } },
					{ 1, { 24, 24 }, { 900, 250 } },
					{ 1, { 24, 24 }, { 325, 250 } },
					{ 2, { 24, 24 }, { 75, 125 } },
					{ 2, { 24, 24 }, {
						175,
						0,
					} },
					{ 1, { 24, 24 }, { 650, 200 } },
					{ 2, { 24, 24 }, { 125, 75 } },
					{ 1, { 24, 24 }, { 925, 500 } },
					{ 1, { 24, 24 }, { 725, 800 } },
					{ 1, { 24, 24 }, { 700, 0 } },
					{ 2, { 24, 24 }, { 450, 25 } },
					{ 1, { 24, 24 }, { 950, 100 } },
					{ 2, { 24, 24 }, { 25, 150 } },
					{ 2, { 24, 24 }, { 75, 100 } },
					{ 1, { 24, 24 }, { 425, 950 } },
					{ 1, { 24, 24 }, { 600, 475 } },
					{ 1, { 24, 24 }, { 525, 375 } },
					{ 1, { 24, 24 }, { 600, 75 } },
					{ 1, { 24, 24 }, { 50, 0 } },
					{ 2, { 24, 24 }, {
						150,
						25,
					} },
					{ 1, { 24, 24 }, { 750, 950 } },
					{ 1, { 24, 24 }, { 125, 75 } },
					{ 1, { 24, 24 }, { 800, 225 } },
					{ 2, { 24, 24 }, { 100, 100 } },
					{ 2, { 24, 24 }, { 0, 150 } },
					{ 2, { 24, 24 }, { 50, 100 } },
					{ 1, { 24, 24 }, { 450, 100 } },
					{
						2,
						{ 24, 24 },
						{ 75, 75 },
					},
					{ 1, { 24, 24 }, { 725, 775 } },
					{ 1, { 24, 24 }, { 650, 25 } },
					{ 2, { 24, 24 }, { 100, 75 } },
					{ 2, { 24, 24 }, { 100, 50 } },
					{ 1, { 24, 24 }, { 300, 825 } },
					{ 1, { 24, 24 }, { 375, 400 } },
					{ 1, { 24, 24 }, {
						400,
						300,
					} },
					{ 1, { 24, 24 }, { 950, 400 } },
					{ 2, { 24, 24 }, { 0, 125 } },
					{ 2, { 24, 24 }, { 25, 100 } },
					{ 1, { 24, 24 }, { 925, 600 } },
					{ 1, { 24, 24 }, { 150, 775 } },
					{ 1, { 24, 24 }, { 275, 200 } },
					{ 2, { 24, 24 }, { 100, 25 } },
					{ 2, { 24, 24 }, { 75, 25 } },
					{ 1, { 24, 24 }, { 75, 375 } },
					{ 2, { 24, 24 }, { 175, 175 } },
					{ 1, { 24, 24 }, { 900, 475 } },
					{ 1, { 24, 24 }, { 450, 950 } },
					{ 1, { 24, 24 }, { 800, 375 } },
					{ 2, { 24, 24 }, { 25, 50 } },
					{ 2, { 24, 24 }, { 75, 0 } },
					{ 2, { 24, 24 }, { 0, 50 } },
					{ 1, { 24, 24 }, { 200, 375 } },
					{ 1, { 24, 24 }, { 750, 175 } },
					{ 1, { 24, 24 }, { 825, 200 } },
					{ 1, { 24, 24 }, { 525, 425 } },
					{ 1, { 24, 24 }, { 850, 925 } },
					{ 1, { 24, 24 }, { 900, 50 } },
					{ 1, { 24, 24 }, { 200, 975 } },
					{ 2, { 24, 24 }, { 200, 350 } },
					{ 1, { 24, 24 }, { 250, 750 } },
					{ 2, { 24, 24 }, { 0, 0 } },
					{ 1, { 24, 24 }, { 25, 275 } },
					{ 1, { 24, 24 }, { 75, 825 } },
					{ 1, { 24, 24 }, { 400, 225 } },
					{ 1, { 24, 24 }, {
						475,
						375,
					} },
					{ 1, { 24, 24 }, { 275, 675 } },
					{ 1, { 24, 24 }, { 650, 300 } },
					{ 1, { 24, 24 }, { 200, 350 } },
					{ 1, {
						24,
						24,
					}, { 625, 100 } },
					{ 1, { 24, 24 }, { 925, 925 } },
					{ 1, { 24, 24 }, { 925, 975 } },
					{ 2, { 24, 24 }, { 25, 0 } },
					{ 1, { 24, 24 }, { 275, 750 } },
					{ 1, { 24, 24 }, { 200, 900 } },
					{ 1, { 24, 24 }, { 475, 25 } },
					{ 1, { 24, 24 }, {
						975,
						925,
					} },
					{ 1, { 24, 24 }, { 600, 450 } },
					{ 1, { 24, 24 }, { 800, 100 } },
					{ 1, { 24, 24 }, { 300, 725 } },
					{ 1, {
						24,
						24,
					}, { 925, 950 } },
					{ 1, { 24, 24 }, { 150, 200 } },
					{ 1, { 24, 24 }, { 425, 25 } },
					{ 1, { 24, 24 }, { 75, 125 } },
					{ 1, { 24, 24 }, { 900, 950 } },
					{ 1, { 24, 24 }, { 975, 425 } },
					{ 1, { 24, 24 }, { 950, 925 } },
					{ 1, { 24, 24 }, {
						850,
						975,
					} },
					{ 1, { 24, 24 }, { 875, 950 } },
					{ 1, { 24, 24 }, { 375, 525 } },
					{ 1, { 24, 24 }, { 800, 450 } },
					{ 1, {
						24,
						24,
					}, { 0, 375 } },
					{ 1, { 24, 24 }, { 825, 650 } },
					{ 1, { 24, 24 }, { 900, 600 } },
					{ 1, { 24, 24 }, { 900, 925 } },
					{ 1, { 24, 24 }, { 775, 700 } },
					{ 1, { 24, 24 }, { 825, 575 } },
					{ 2, { 24, 24 }, { 75, 225 } },
					{ 1, { 24, 24 }, {
						925,
						875,
					} },
					{ 1, { 24, 24 }, { 725, 150 } },
					{ 1, { 24, 24 }, { 250, 325 } },
					{ 1, { 24, 24 }, { 975, 825 } },
					{ 1, {
						24,
						24,
					}, { 350, 250 } },
					{ 1, { 24, 24 }, { 875, 900 } },
					{ 1, { 24, 24 }, { 925, 850 } },
					{ 1, { 24, 24 }, { 625, 950 } },
					{ 1, { 24, 24 }, { 75, 900 } },
					{ 1, { 24, 24 }, { 775, 975 } },
					{ 1, { 24, 24 }, { 100, 300 } },
					{ 1, { 24, 24 }, { 700, 700 } },
					{ 2, { 24, 24 }, { 175, 50 } },
					{ 1, { 24, 24 }, { 850, 900 } },
					{ 1, { 24, 24 }, { 625, 750 } },
					{ 1, { 24, 24 }, { 975, 75 } },
					{ 1, { 24, 24 }, { 925, 825 } },
					{ 1, { 24, 24 }, { 950, 800 } },
					{ 1, { 24, 24 }, { 275, 175 } },
					{ 1, { 24, 24 }, { 975, 775 } },
					{ 1, { 24, 24 }, { 150, 250 } },
					{ 1, { 24, 24 }, { 375, 425 } },
					{ 1, { 24, 24 }, { 750, 975 } },
					{ 1, { 24, 24 }, { 300, 575 } },
					{ 1, { 24, 24 }, { 775, 950 } },
					{ 1, { 24, 24 }, { 325, 825 } },
					{ 1, { 24, 24 }, { 825, 900 } },
					{ 1, { 24, 24 }, { 725, 875 } },
					{ 1, { 24, 24 }, { 550, 525 } },
					{ 1, { 24, 24 }, {
						325,
						25,
					} },
					{ 1, { 24, 24 }, { 850, 875 } },
					{ 1, { 24, 24 }, { 475, 825 } },
					{ 1, { 24, 24 }, { 375, 75 } },
					{ 1, { 24, 24 }, { 725, 975 } },
					{ 1, { 24, 24 }, { 775, 925 } },
					{ 1, { 24, 24 }, { 800, 900 } },
					{ 1, { 24, 24 }, { 500, 900 } },
					{ 1, { 24, 24 }, { 500, 550 } },
					{ 1, { 24, 24 }, { 925, 200 } },
					{ 1, { 24, 24 }, { 850, 850 } },
					{ 1, { 24, 24 }, {
						875,
						825,
					} },
					{ 1, { 24, 24 }, { 900, 800 } },
					{ 1, { 24, 24 }, { 250, 975 } },
					{ 1, { 24, 24 }, { 75, 625 } },
					{ 1, {
						24,
						24,
					}, { 50, 450 } },
					{ 1, { 24, 24 }, { 100, 0 } },
					{ 1, { 24, 24 }, { 825, 700 } },
					{ 1, { 24, 24 }, { 550, 550 } },
					{ 1, { 24, 24 }, { 225, 950 } },
					{ 1, { 24, 24 }, { 975, 675 } },
					{ 1, { 24, 24 }, { 450, 375 } },
					{ 1, { 24, 24 }, {
						375,
						0,
					} },
					{ 1, { 24, 24 }, { 300, 200 } },
					{ 1, { 24, 24 }, { 800, 775 } },
					{ 2, { 24, 24 }, { 75, 450 } },
					{ 1, { 24, 24 }, { 850, 825 } },
					{ 1, { 24, 24 }, { 25, 0 } },
					{ 1, { 24, 24 }, { 275, 450 } },
					{ 1, { 24, 24 }, { 900, 775 } },
					{ 1, { 24, 24 }, { 925, 750 } },
					{ 2, { 24, 24 }, { 0, 450 } },
					{ 1, { 24, 24 }, { 100, 750 } },
					{ 2, { 24, 24 }, { 325, 225 } },
					{ 1, { 24, 24 }, { 975, 400 } },
					{ 1, { 24, 24 }, { 350, 525 } },
					{ 1, { 24, 24 }, { 775, 800 } },
					{ 1, { 24, 24 }, { 425, 175 } },
					{ 1, { 24, 24 }, { 50, 725 } },
					{ 1, { 24, 24 }, { 750, 900 } },
					{ 1, { 24, 24 }, { 300, 300 } },
					{ 1, { 24, 24 }, { 200, 200 } },
					{ 1, { 24, 24 }, { 775, 875 } },
					{ 1, { 24, 24 }, { 825, 825 } },
					{ 1, { 24, 24 }, {
						975,
						600,
					} },
					{ 1, { 24, 24 }, { 850, 800 } },
					{ 1, { 24, 24 }, { 175, 375 } },
					{ 1, { 24, 24 }, { 475, 575 } },
					{ 1, {
						24,
						24,
					}, { 125, 775 } },
					{ 2, { 24, 24 }, { 275, 75 } },
					{ 1, { 24, 24 }, { 475, 625 } },
					{ 1, { 24, 24 }, { 50, 400 } },
					{ 1, { 24, 24 }, { 25, 775 } },
					{ 1, { 24, 24 }, { 450, 450 } },
					{ 1, { 24, 24 }, { 225, 475 } },
					{ 1, { 24, 24 }, {
						300,
						125,
					} },
					{ 1, { 24, 24 }, { 725, 350 } },
					{ 1, { 24, 24 }, { 925, 725 } },
					{ 1, { 24, 24 }, { 775, 650 } },
					{ 1, {
						24,
						24,
					}, { 625, 675 } },
					{ 1, { 24, 24 }, { 400, 50 } },
					{ 1, { 24, 24 }, { 275, 925 } },
					{ 1, { 24, 24 }, { 650, 975 } },
					{ 1, { 24, 24 }, { 325, 500 } },
					{ 1, { 24, 24 }, { 675, 950 } },
					{ 1, { 24, 24 }, { 800, 275 } },
					{ 1, { 24, 24 }, { 700, 925 } },
					{ 1, { 24, 24 }, { 725, 900 } },
					{ 1, { 24, 24 }, { 250, 925 } },
					{ 1, { 24, 24 }, { 250, 250 } },
					{ 1, { 24, 24 }, { 875, 125 } },
					{ 1, { 24, 24 }, { 775, 850 } },
					{ 1, { 24, 24 }, { 575, 875 } },
					{ 1, { 24, 24 }, { 475, 675 } },
					{ 1, { 24, 24 }, { 675, 800 } },
					{ 1, { 24, 24 }, { 850, 775 } },
					{ 1, { 24, 24 }, { 325, 625 } },
					{ 1, { 24, 24 }, { 400, 125 } },
					{ 1, { 24, 24 }, { 875, 325 } },
					{ 1, { 24, 24 }, { 875, 925 } },
					{ 1, { 24, 24 }, { 925, 700 } },
					{ 1, { 24, 24 }, { 775, 275 } },
					{ 1, { 24, 24 }, { 650, 75 } },
					{ 1, { 24, 24 }, { 950, 675 } },
					{ 2, { 24, 24 }, { 25, 250 } },
					{ 1, { 24, 24 }, { 200, 100 } },
					{ 1, { 24, 24 }, { 225, 200 } },
					{ 1, { 24, 24 }, { 950, 575 } },
					{ 1, { 24, 24 }, { 325, 675 } },
					{ 1, { 24, 24 }, { 75, 400 } },
					{ 1, { 24, 24 }, { 750, 525 } },
					{ 1, { 24, 24 }, { 350, 700 } },
					{ 1, { 24, 24 }, { 875, 600 } },
					{ 1, { 24, 24 }, { 500, 100 } },
					{ 1, { 24, 24 }, { 800, 800 } },
					{ 1, { 24, 24 }, {
						825,
						775,
					} },
					{ 1, { 24, 24 }, { 375, 175 } },
					{ 1, { 24, 24 }, { 850, 750 } },
					{ 1, { 24, 24 }, { 75, 250 } },
					{ 1, {
						24,
						24,
					}, { 325, 300 } },
					{ 1, { 24, 24 }, { 600, 300 } },
					{ 1, { 24, 24 }, { 875, 725 } },
					{ 1, { 24, 24 }, { 175, 525 } },
					{ 1, { 24, 24 }, { 900, 700 } },
					{ 1, { 24, 24 }, { 725, 50 } },
					{ 1, { 24, 24 }, { 825, 75 } },
					{ 1, { 24, 24 }, { 725, 325 } },
					{ 1, { 24, 24 }, { 950, 650 } },
					{ 1, { 24, 24 }, { 650, 225 } },
					{ 1, { 24, 24 }, { 125, 275 } },
					{ 1, { 24, 24 }, { 825, 300 } },
					{ 1, { 24, 24 }, { 25, 225 } },
					{ 1, { 24, 24 }, { 175, 350 } },
					{ 1, { 24, 24 }, { 350, 100 } },
					{ 1, { 24, 24 }, { 700, 675 } },
					{ 1, { 24, 24 }, { 500, 25 } },
					{ 1, { 24, 24 }, { 800, 650 } },
					{ 1, { 24, 24 }, { 775, 500 } },
					{ 1, { 24, 24 }, { 750, 375 } },
					{ 1, { 24, 24 }, { 800, 875 } },
					{ 1, { 24, 24 }, { 975, 800 } },
					{
						1,
						{ 24, 24 },
						{ 325, 775 },
					},
					{ 1, { 24, 24 }, { 650, 925 } },
					{ 1, { 24, 24 }, { 825, 500 } },
					{ 1, { 24, 24 }, { 900, 200 } },
					{ 1, { 24, 24 }, { 300, 25 } },
					{ 1, { 24, 24 }, { 675, 900 } },
					{ 1, { 24, 24 }, { 525, 200 } },
					{ 1, { 24, 24 }, { 725, 850 } },
					{ 1, { 24, 24 }, { 950, 475 } },
					{ 1, { 24, 24 }, { 150, 0 } },
					{ 1, { 24, 24 }, { 450, 200 } },
					{
						1,
						{ 24, 24 },
						{ 50, 150 },
					},
					{ 1, { 24, 24 }, { 875, 275 } },
					{ 1, { 24, 24 }, { 675, 775 } },
					{ 1, { 24, 24 }, { 700, 875 } },
					{ 1, { 24, 24 }, { 700, 950 } },
					{ 1, { 24, 24 }, { 125, 875 } },
					{ 1, { 24, 24 }, { 400, 425 } },
					{ 1, { 24, 24 }, { 550, 575 } },
					{ 1, { 24, 24 }, { 775, 200 } },
					{ 1, { 24, 24 }, { 400, 550 } },
					{ 1, { 24, 24 }, { 775, 900 } },
					{ 1, { 24, 24 }, { 950, 50 } },
					{ 2, { 24, 24 }, { 300, 250 } },
					{ 2, { 24, 24 }, { 400, 125 } },
					{ 1, { 24, 24 }, {
						875,
						700,
					} },
					{ 1, { 24, 24 }, { 200, 525 } },
					{ 1, { 24, 24 }, { 850, 50 } },
					{ 1, { 24, 24 }, { 900, 75 } },
					{ 1, { 24, 24 }, { 550, 200 } },
					{ 1, { 24, 24 }, { 100, 50 } },
					{ 1, { 24, 24 }, { 950, 625 } },
					{ 1, { 24, 24 }, { 600, 950 } },
					{ 1, { 24, 24 }, { 650, 900 } },
					{ 1, { 24, 24 }, { 450, 125 } },
					{ 1, { 24, 24 }, { 675, 875 } },
					{ 1, { 24, 24 }, {
						125,
						150,
					} },
					{ 1, { 24, 24 }, { 275, 125 } },
					{ 1, { 24, 24 }, { 700, 850 } },
					{ 2, { 24, 24 }, { 175, 225 } },
					{ 1, {
						24,
						24,
					}, { 750, 800 } },
					{ 1, { 24, 24 }, { 575, 950 } },
					{ 1, { 24, 24 }, { 525, 400 } },
					{ 1, { 24, 24 }, { 775, 775 } },
					{ 1, { 24, 24 }, { 150, 325 } },
					{ 1, { 24, 24 }, { 675, 725 } },
					{ 1, { 24, 24 }, { 625, 550 } },
					{ 1, { 24, 24 }, { 825, 725 } },
					{ 1, { 24, 24 }, { 375, 575 } },
					{ 1, { 24, 24 }, { 850, 700 } },
					{ 1, { 24, 24 }, { 700, 300 } },
					{ 1, { 24, 24 }, { 750, 925 } },
					{ 1, { 24, 24 }, { 475, 650 } },
					{ 1, { 24, 24 }, { 875, 350 } },
					{ 1, { 24, 24 }, {
						550,
						975,
					} },
					{ 1, { 24, 24 }, { 300, 625 } },
					{ 1, { 24, 24 }, { 775, 475 } },
					{ 1, { 24, 24 }, { 625, 900 } },
					{ 1, {
						24,
						24,
					}, { 700, 825 } },
					{ 1, { 24, 24 }, { 150, 150 } },
					{ 1, { 24, 24 }, { 800, 725 } },
					{ 1, { 24, 24 }, { 725, 950 } },
					{ 1, { 24, 24 }, { 850, 675 } },
					{ 1, { 24, 24 }, { 875, 650 } },
					{ 1, { 24, 24 }, { 675, 300 } },
					{ 2, { 24, 24 }, { 50, 75 } },
					{ 1, { 24, 24 }, { 950, 425 } },
					{ 1, { 24, 24 }, { 650, 950 } },
					{ 1, { 24, 24 }, { 575, 350 } },
					{
						1,
						{ 24, 24 },
						{ 925, 25 },
					},
					{ 1, { 24, 24 }, { 175, 400 } },
					{ 1, { 24, 24 }, { 150, 225 } },
					{ 1, { 24, 24 }, { 925, 250 } },
					{ 1, { 24, 24 }, { 500, 750 } },
					{ 1, { 24, 24 }, { 975, 550 } },
					{ 1, { 24, 24 }, { 100, 125 } },
					{ 1, { 24, 24 }, { 575, 925 } },
					{ 1, { 24, 24 }, { 550, 950 } },
					{ 1, { 24, 24 }, { 600, 900 } },
					{ 1, { 24, 24 }, { 625, 75 } },
					{ 1, { 24, 24 }, { 625, 875 } },
					{ 1, { 24, 24 }, { 275, 275 } },
					{ 1, { 24, 24 }, { 600, 150 } },
					{ 1, { 24, 24 }, { 25, 575 } },
					{ 1, { 24, 24 }, { 750, 775 } },
					{ 2, { 24, 24 }, { 50, 475 } },
					{ 1, { 24, 24 }, { 700, 800 } },
					{ 1, { 24, 24 }, { 300, 650 } },
					{ 1, { 24, 24 }, { 750, 750 } },
					{ 1, { 24, 24 }, { 925, 0 } },
					{ 1, { 24, 24 }, { 800, 700 } },
					{
						1,
						{ 24, 24 },
						{ 850, 650 },
					},
					{ 1, { 24, 24 }, { 100, 325 } },
					{ 1, { 24, 24 }, { 825, 675 } },
					{ 1, { 24, 24 }, { 950, 550 } },
					{ 1, { 24, 24 }, { 725, 500 } },
					{ 1, { 24, 24 }, { 125, 475 } },
					{ 2, { 24, 24 }, { 25, 375 } },
					{ 1, { 24, 24 }, { 750, 600 } },
					{ 1, { 24, 24 }, { 875, 625 } },
					{ 1, { 24, 24 }, { 750, 575 } },
					{ 2, { 24, 24 }, { 175, 325 } },
					{ 1, { 24, 24 }, { 450, 150 } },
					{ 1, { 24, 24 }, { 800, 825 } },
					{ 1, { 24, 24 }, { 325, 550 } },
					{ 1, { 24, 24 }, {
						475,
						200,
					} },
					{ 1, { 24, 24 }, { 700, 775 } },
					{ 1, { 24, 24 }, { 725, 750 } },
					{ 1, { 24, 24 }, { 750, 75 } },
					{ 1, {
						24,
						24,
					}, { 100, 850 } },
					{ 1, { 24, 24 }, { 975, 850 } },
					{ 1, { 24, 24 }, { 650, 825 } },
					{ 1, { 24, 24 }, { 800, 675 } },
					{ 1, { 24, 24 }, { 675, 925 } },
					{ 1, { 24, 24 }, { 700, 400 } },
					{ 1, { 24, 24 }, { 850, 625 } },
					{ 1, { 24, 24 }, { 725, 225 } },
					{ 1, { 24, 24 }, { 500, 575 } },
					{ 1, { 24, 24 }, { 0, 75 } },
					{ 1, { 24, 24 }, { 75, 925 } },
					{ 1, { 24, 24 }, { 400, 450 } },
					{ 1, { 24, 24 }, { 800, 950 } },
					{ 1, { 24, 24 }, { 975, 500 } },
					{ 1, { 24, 24 }, { 150, 300 } },
					{ 1, { 24, 24 }, { 975, 450 } },
					{ 1, { 24, 24 }, { 375, 250 } },
					{ 1, { 24, 24 }, { 75, 500 } },
					{ 1, { 24, 24 }, { 250, 675 } },
					{ 1, { 24, 24 }, { 550, 900 } },
					{ 1, { 24, 24 }, { 225, 900 } },
					{ 1, { 24, 24 }, { 575, 725 } },
					{
						1,
						{ 24, 24 },
						{ 875, 300 },
					},
					{ 1, { 24, 24 }, { 650, 800 } },
					{ 1, { 24, 24 }, { 625, 250 } },
					{ 1, { 24, 24 }, { 700, 750 } },
					{ 1, { 24, 24 }, { 525, 725 } },
					{ 1, { 24, 24 }, { 600, 375 } },
					{ 1, { 24, 24 }, { 725, 725 } },
					{ 1, { 24, 24 }, { 575, 400 } },
					{ 1, { 24, 24 }, { 375, 925 } },
					{ 1, { 24, 24 }, { 475, 975 } },
					{ 1, { 24, 24 }, { 675, 125 } },
					{ 1, { 24, 24 }, { 650, 100 } },
					{ 1, { 24, 24 }, { 225, 400 } },
					{ 1, { 24, 24 }, { 25, 25 } },
					{ 1, { 24, 24 }, { 350, 0 } },
					{ 1, { 24, 24 }, { 775, 550 } },
					{ 1, { 24, 24 }, { 900, 425 } },
					{ 1, { 24, 24 }, { 625, 125 } },
					{ 1, { 24, 24 }, { 850, 600 } },
					{ 1, { 24, 24 }, { 175, 775 } },
					{ 1, { 24, 24 }, { 475, 300 } },
					{ 1, { 24, 24 }, { 675, 200 } },
					{
						1,
						{ 24, 24 },
						{ 550, 800 },
					},
					{ 1, { 24, 24 }, { 600, 25 } },
					{ 1, { 24, 24 }, { 900, 550 } },
					{ 1, { 24, 24 }, { 525, 25 } },
					{ 1, { 24, 24 }, { 125, 50 } },
					{ 1, { 24, 24 }, { 575, 300 } },
					{ 2, { 24, 24 }, { 350, 150 } },
					{ 2, { 24, 24 }, { 25, 175 } },
					{ 1, { 24, 24 }, { 475, 950 } },
					{ 1, { 24, 24 }, { 500, 925 } },
					{ 1, { 24, 24 }, { 525, 900 } },
					{ 1, { 24, 24 }, { 450, 225 } },
					{ 1, { 24, 24 }, { 550, 875 } },
					{ 1, { 24, 24 }, { 750, 675 } },
					{ 1, { 24, 24 }, { 625, 800 } },
					{ 1, { 24, 24 }, { 575, 500 } },
					{ 1, { 24, 24 }, { 275, 575 } },
					{ 1, { 24, 24 }, { 700, 725 } },
					{ 2, { 24, 24 }, { 225, 250 } },
					{ 1, { 24, 24 }, { 250, 150 } },
					{ 1, { 24, 24 }, { 575, 850 } },
					{ 1, { 24, 24 }, { 950, 700 } },
					{ 1, { 24, 24 }, { 350, 175 } },
					{ 1, { 24, 24 }, { 750, 200 } },
					{ 1, { 24, 24 }, { 825, 600 } },
					{ 1, { 24, 24 }, {
						425,
						125,
					} },
					{ 1, { 24, 24 }, { 800, 625 } },
					{ 1, { 24, 24 }, { 175, 725 } },
					{ 1, { 24, 24 }, { 900, 525 } },
					{ 2, {
						24,
						24,
					}, { 200, 0 } },
					{ 1, { 24, 24 }, { 400, 75 } },
					{ 1, { 24, 24 }, { 275, 800 } },
					{ 1, { 24, 24 }, { 175, 150 } },
					{ 1, { 24, 24 }, { 200, 225 } },
					{ 1, { 24, 24 }, { 350, 675 } },
					{ 1, { 24, 24 }, { 175, 550 } },
					{ 1, { 24, 24 }, {
						25,
						800,
					} },
					{ 1, { 24, 24 }, { 275, 50 } },
					{ 2, { 24, 24 }, { 0, 100 } },
					{ 1, { 24, 24 }, { 475, 925 } },
					{ 1, { 24, 24 }, { 525, 875 } },
					{ 1, { 24, 24 }, { 100, 775 } },
					{ 1, { 24, 24 }, { 525, 275 } },
					{ 1, { 24, 24 }, { 625, 775 } },
					{ 1, { 24, 24 }, { 950, 525 } },
					{ 1, { 24, 24 }, { 125, 925 } },
					{ 1, { 24, 24 }, { 725, 675 } },
					{ 1, { 24, 24 }, {
						800,
						600,
					} },
					{ 2, { 24, 24 }, { 100, 175 } },
					{ 1, { 24, 24 }, { 125, 625 } },
					{ 1, { 24, 24 }, { 850, 550 } },
					{ 1, {
						24,
						24,
					}, { 875, 525 } },
					{ 1, { 24, 24 }, { 625, 575 } },
					{ 1, { 24, 24 }, { 200, 925 } },
					{ 1, { 24, 24 }, { 425, 875 } },
					{ 1, { 24, 24 }, { 525, 825 } },
					{ 1, { 24, 24 }, { 700, 225 } },
					{ 1, { 24, 24 }, { 900, 500 } },
					{ 1, { 24, 24 }, { 825, 975 } },
					{ 1, { 24, 24 }, { 925, 475 } },
					{ 1, { 24, 24 }, { 950, 450 } },
					{ 1, { 24, 24 }, { 750, 300 } },
					{ 1, { 24, 24 }, { 950, 900 } },
					{ 1, { 24, 24 }, { 625, 700 } },
					{ 1, { 24, 24 }, { 350, 400 } },
					{ 1, { 24, 24 }, {
						925,
						375,
					} },
					{ 1, { 24, 24 }, { 675, 450 } },
					{ 1, { 24, 24 }, { 425, 100 } },
					{ 2, { 24, 24 }, { 50, 125 } },
					{ 1, {
						24,
						24,
					}, { 400, 975 } },
					{ 1, { 24, 24 }, { 500, 800 } },
					{ 2, { 24, 24 }, { 250, 100 } },
					{ 1, { 24, 24 }, { 250, 225 } },
					{ 1, { 24, 24 }, { 500, 500 } },
					{ 2, { 24, 24 }, { 50, 275 } },
					{ 1, { 24, 24 }, { 325, 275 } },
					{ 1, { 24, 24 }, { 275, 400 } },
					{ 1, { 24, 24 }, { 350, 950 } },
					{ 1, { 24, 24 }, { 800, 0 } },
					{ 1, { 24, 24 }, { 500, 875 } },
					{ 1, { 24, 24 }, { 0, 650 } },
					{ 1, { 24, 24 }, { 350, 50 } },
					{ 1, { 24, 24 }, { 600, 775 } },
					{ 1, { 24, 24 }, { 650, 725 } },
					{ 1, { 24, 24 }, { 400, 25 } },
					{ 1, { 24, 24 }, { 800, 175 } },
					{ 1, { 24, 24 }, { 600, 225 } },
					{ 1, { 24, 24 }, {
						325,
						650,
					} },
					{ 1, { 24, 24 }, { 800, 575 } },
					{ 1, { 24, 24 }, { 425, 850 } },
					{ 1, { 24, 24 }, { 475, 400 } },
					{ 1, {
						24,
						24,
					}, { 825, 550 } },
					{ 1, { 24, 24 }, { 875, 225 } },
					{ 1, { 24, 24 }, { 775, 50 } },
					{ 1, { 24, 24 }, { 875, 500 } },
					{ 1, { 24, 24 }, { 225, 225 } },
					{ 1, { 24, 24 }, { 925, 450 } },
					{ 2, { 24, 24 }, { 425, 125 } },
					{ 1, { 24, 24 }, { 725, 925 } },
					{ 1, { 24, 24 }, { 375, 975 } },
					{ 1, { 24, 24 }, { 400, 950 } },
					{ 1, { 24, 24 }, { 900, 350 } },
					{ 1, { 24, 24 }, { 400, 650 } },
					{ 1, { 24, 24 }, { 500, 850 } },
					{ 1, { 24, 24 }, { 450, 900 } },
					{ 1, { 24, 24 }, { 525, 600 } },
					{ 1, { 24, 24 }, { 575, 775 } },
					{ 1, { 24, 24 }, { 250, 375 } },
					{ 1, { 24, 24 }, { 300, 850 } },
					{ 1, { 24, 24 }, { 600, 750 } },
					{ 1, { 24, 24 }, { 0, 600 } },
					{ 1, { 24, 24 }, { 650, 700 } },
					{ 1, { 24, 24 }, { 50, 200 } },
					{ 1, { 24, 24 }, { 700, 650 } },
					{ 1, { 24, 24 }, { 725, 625 } },
					{ 1, { 24, 24 }, { 950, 275 } },
					{ 1, { 24, 24 }, { 625, 275 } },
					{ 1, { 24, 24 }, { 775, 575 } },
					{ 1, { 24, 24 }, { 825, 875 } },
					{ 1, { 24, 24 }, { 650, 150 } },
					{ 1, { 24, 24 }, { 850, 500 } },
					{ 1, { 24, 24 }, { 425, 700 } },
					{ 2, { 24, 24 }, { 150, 0 } },
					{ 1, { 24, 24 }, { 925, 425 } },
					{
						1,
						{ 24, 24 },
						{ 975, 375 },
					},
					{ 1, { 24, 24 }, { 750, 100 } },
					{ 1, { 24, 24 }, { 825, 750 } },
					{ 1, { 24, 24 }, { 0, 800 } },
					{ 1, { 24, 24 }, { 525, 650 } },
					{ 1, { 24, 24 }, { 500, 700 } },
					{ 1, { 24, 24 }, { 700, 100 } },
					{ 1, { 24, 24 }, { 600, 100 } },
					{ 1, { 24, 24 }, { 550, 150 } },
					{ 1, { 24, 24 }, { 875, 550 } },
					{ 1, { 24, 24 }, { 125, 200 } },
					{ 1, { 24, 24 }, { 575, 675 } },
					{ 1, { 24, 24 }, { 0, 400 } },
					{ 1, { 24, 24 }, { 975, 100 } },
					{ 1, { 24, 24 }, { 375, 300 } },
					{ 1, { 24, 24 }, { 225, 650 } },
					{ 1, { 24, 24 }, { 925, 75 } },
					{ 1, { 24, 24 }, { 775, 375 } },
					{ 1, { 24, 24 }, { 350, 575 } },
					{ 1, { 24, 24 }, { 450, 700 } },
					{ 1, { 24, 24 }, { 500, 825 } },
					{ 2, { 24, 24 }, { 175, 150 } },
					{ 1, { 24, 24 }, { 600, 725 } },
					{ 1, { 24, 24 }, { 250, 0 } },
					{ 1, { 24, 24 }, { 700, 625 } },
					{ 1, { 24, 24 }, { 850, 0 } },
					{ 1, { 24, 24 }, { 675, 650 } },
					{ 1, { 24, 24 }, { 800, 525 } },
					{ 1, { 24, 24 }, { 600, 425 } },
					{ 1, { 24, 24 }, { 775, 675 } },
					{ 1, { 24, 24 }, { 875, 450 } },
					{ 1, { 24, 24 }, { 800, 125 } },
					{ 1, { 24, 24 }, { 700, 575 } },
					{
						1,
						{ 24, 24 },
						{ 925, 400 },
					},
					{ 1, { 24, 24 }, { 700, 425 } },
					{ 1, { 24, 24 }, { 325, 900 } },
					{ 1, { 24, 24 }, { 550, 825 } },
					{ 1, { 24, 24 }, { 450, 850 } },
					{ 1, { 24, 24 }, { 975, 750 } },
					{ 1, { 24, 24 }, { 400, 250 } },
					{ 1, { 24, 24 }, { 950, 250 } },
					{ 1, { 24, 24 }, { 375, 675 } },
					{ 1, { 24, 24 }, { 600, 850 } },
					{ 1, { 24, 24 }, { 550, 175 } },
					{ 1, { 24, 24 }, { 900, 750 } },
					{ 1, { 24, 24 }, { 100, 375 } },
					{ 1, { 24, 24 }, { 750, 150 } },
					{ 1, { 24, 24 }, {
						650,
						650,
					} },
					{ 1, { 24, 24 }, { 525, 775 } },
					{ 1, { 24, 24 }, { 875, 575 } },
					{ 1, { 24, 24 }, { 200, 75 } },
					{ 1, {
						24,
						24,
					}, { 725, 575 } },
					{ 1, { 24, 24 }, { 450, 925 } },
					{ 2, { 24, 24 }, { 75, 375 } },
					{ 1, { 24, 24 }, { 150, 400 } },
					{ 1, { 24, 24 }, { 900, 400 } },
					{ 1, { 24, 24 }, { 700, 900 } },
					{ 1, { 24, 24 }, { 400, 0 } },
					{ 1, { 24, 24 }, {
						700,
						275,
					} },
					{ 1, { 24, 24 }, { 300, 975 } },
					{ 1, { 24, 24 }, { 625, 50 } },
					{ 1, { 24, 24 }, { 325, 950 } },
					{ 1, {
						24,
						24,
					}, { 775, 225 } },
					{ 1, { 24, 24 }, { 350, 925 } },
					{ 1, { 24, 24 }, { 375, 900 } },
					{ 1, { 24, 24 }, { 425, 0 } },
					{ 1, { 24, 24 }, { 525, 750 } },
					{ 2, { 24, 24 }, { 175, 125 } },
					{ 1, { 24, 24 }, { 200, 50 } },
					{ 1, { 24, 24 }, {
						525,
						50,
					} },
					{ 1, { 24, 24 }, { 650, 625 } },
					{ 1, { 24, 24 }, { 675, 600 } },
					{ 1, { 24, 24 }, { 275, 75 } },
					{ 1, { 24, 24 }, { 825, 450 } },
					{ 1, { 24, 24 }, { 875, 400 } },
					{ 1, { 24, 24 }, { 925, 350 } },
					{ 1, { 24, 24 }, { 950, 325 } },
					{ 1, { 24, 24 }, { 750, 425 } },
					{ 1, { 24, 24 }, { 250, 25 } },
					{ 1, { 24, 24 }, { 975, 300 } },
					{ 1, { 24, 24 }, {
						650,
						425,
					} },
					{ 2, { 24, 24 }, { 300, 225 } },
					{ 1, { 24, 24 }, { 625, 225 } },
					{ 1, { 24, 24 }, { 375, 875 } },
					{ 1, {
						24,
						24,
					}, { 300, 950 } },
					{ 1, { 24, 24 }, { 925, 150 } },
					{ 1, { 24, 24 }, { 425, 600 } },
					{ 1, { 24, 24 }, { 400, 850 } },
					{ 1, { 24, 24 }, { 900, 325 } },
					{ 1, { 24, 24 }, { 475, 775 } },
					{ 1, { 24, 24 }, { 600, 650 } },
					{ 1, { 24, 24 }, { 950, 725 } },
					{ 1, { 24, 24 }, { 800, 325 } },
					{ 1, { 24, 24 }, { 650, 600 } },
					{ 1, { 24, 24 }, { 475, 0 } },
					{
						1,
						{ 24, 24 },
						{ 775, 25 },
					},
					{ 1, { 24, 24 }, { 725, 525 } },
					{ 1, { 24, 24 }, { 550, 700 } },
					{ 1, { 24, 24 }, { 750, 500 } },
					{ 1, { 24, 24 }, { 675, 375 } },
					{ 1, { 24, 24 }, { 175, 25 } },
					{ 1, { 24, 24 }, { 0, 50 } },
					{ 1, { 24, 24 }, {
						975,
						575,
					} },
					{ 1, { 24, 24 }, { 75, 100 } },
					{ 1, { 24, 24 }, { 825, 425 } },
					{ 1, { 24, 24 }, { 25, 75 } },
					{ 1, { 24, 24 }, { 525, 300 } },
					{ 1, { 24, 24 }, { 125, 750 } },
					{ 1, { 24, 24 }, { 450, 275 } },
					{ 1, { 24, 24 }, { 900, 100 } },
					{ 1, { 24, 24 }, { 75, 650 } },
					{ 1, { 24, 24 }, { 250, 200 } },
					{ 1, { 24, 24 }, { 525, 475 } },
					{ 1, { 24, 24 }, {
						475,
						875,
					} },
					{ 1, { 24, 24 }, { 625, 475 } },
					{ 1, { 24, 24 }, { 75, 750 } },
					{ 1, { 24, 24 }, { 925, 325 } },
					{ 1, {
						24,
						24,
					}, { 175, 675 } },
					{ 1, { 24, 24 }, { 500, 250 } },
					{ 1, { 24, 24 }, { 975, 725 } },
					{ 1, { 24, 24 }, { 125, 250 } },
					{ 1, { 24, 24 }, { 375, 600 } },
					{ 1, { 24, 24 }, { 975, 275 } },
					{ 1, { 24, 24 }, { 300, 925 } },
					{ 1, { 24, 24 }, { 325, 350 } },
					{ 1, { 24, 24 }, { 50, 800 } },
					{ 1, { 24, 24 }, { 275, 950 } },
					{ 1, { 24, 24 }, { 625, 450 } },
					{ 1, { 24, 24 }, { 550, 325 } },
					{ 2, { 24, 24 }, { 75, 175 } },
					{ 1, { 24, 24 }, { 0, 300 } },
					{ 1, { 24, 24 }, { 525, 700 } },
					{ 1, { 24, 24 }, { 750, 325 } },
					{ 1, { 24, 24 }, { 375, 775 } },
					{ 1, { 24, 24 }, { 500, 375 } },
					{ 1, { 24, 24 }, { 200, 550 } },
					{ 1, { 24, 24 }, { 550, 675 } },
					{ 1, { 24, 24 }, { 625, 600 } },
					{ 1, { 24, 24 }, { 500, 675 } },
					{ 1, { 24, 24 }, { 575, 650 } },
					{ 1, { 24, 24 }, { 750, 475 } },
					{ 1, { 24, 24 }, { 775, 0 } },
					{ 1, { 24, 24 }, { 525, 325 } },
					{ 1, { 24, 24 }, { 150, 725 } },
					{ 1, { 24, 24 }, { 850, 375 } },
					{ 1, { 24, 24 }, { 425, 825 } },
					{ 1, { 24, 24 }, { 325, 75 } },
					{ 1, { 24, 24 }, { 425, 525 } },
					{ 1, { 24, 24 }, { 925, 300 } },
					{ 1, { 24, 24 }, { 175, 600 } },
					{ 1, { 24, 24 }, { 225, 975 } },
					{ 2, { 24, 24 }, { 175, 100 } },
					{ 1, { 24, 24 }, { 825, 325 } },
					{ 1, { 24, 24 }, { 0, 975 } },
					{ 1, { 24, 24 }, { 325, 875 } },
					{ 1, { 24, 24 }, { 575, 425 } },
					{ 1, { 24, 24 }, { 325, 425 } },
					{ 1, { 24, 24 }, { 725, 400 } },
					{ 1, { 24, 24 }, { 450, 750 } },
					{ 1, { 24, 24 }, { 575, 625 } },
					{ 1, { 24, 24 }, { 125, 950 } },
					{ 1, { 24, 24 }, { 400, 200 } },
					{ 1, { 24, 24 }, { 100, 550 } },
					{ 1, { 24, 24 }, { 900, 150 } },
					{ 1, { 24, 24 }, {
						450,
						25,
					} },
					{ 1, { 24, 24 }, { 175, 50 } },
					{ 1, { 24, 24 }, { 550, 850 } },
					{ 1, { 24, 24 }, { 100, 400 } },
					{ 1, { 24, 24 }, { 675, 250 } },
					{ 1, { 24, 24 }, { 725, 475 } },
					{ 1, { 24, 24 }, { 775, 425 } },
					{ 1, { 24, 24 }, { 50, 600 } },
					{ 1, { 24, 24 }, { 250, 900 } },
					{ 1, { 24, 24 }, { 350, 200 } },
					{ 1, { 24, 24 }, { 0, 250 } },
					{ 1, { 24, 24 }, { 900, 725 } },
					{ 1, { 24, 24 }, { 900, 300 } },
					{ 1, { 24, 24 }, { 225, 425 } },
					{ 1, { 24, 24 }, { 925, 275 } },
					{ 1, { 24, 24 }, { 500, 650 } },
					{ 1, { 24, 24 }, { 25, 625 } },
					{ 1, { 24, 24 }, { 600, 0 } },
					{ 1, { 24, 24 }, { 975, 225 } },
					{ 1, { 24, 24 }, { 625, 300 } },
					{ 1, { 24, 24 }, { 950, 600 } },
					{ 1, { 24, 24 }, { 225, 325 } },
					{ 1, { 24, 24 }, { 675, 75 } },
					{ 1, { 24, 24 }, { 750, 875 } },
					{ 1, { 24, 24 }, { 350, 750 } },
					{ 1, { 24, 24 }, { 225, 500 } },
					{ 1, { 24, 24 }, { 300, 375 } },
					{ 1, { 24, 24 }, { 575, 175 } },
					{ 1, { 24, 24 }, { 25, 175 } },
					{ 1, { 24, 24 }, { 150, 100 } },
					{ 1, { 24, 24 }, { 300, 875 } },
					{ 1, { 24, 24 }, { 325, 850 } },
					{ 1, { 24, 24 }, { 375, 800 } },
					{ 1, { 24, 24 }, { 300, 775 } },
					{ 1, { 24, 24 }, { 450, 725 } },
					{ 1, { 24, 24 }, { 150, 925 } },
					{ 1, { 24, 24 }, { 475, 175 } },
					{ 1, { 24, 24 }, { 50, 650 } },
					{ 1, { 24, 24 }, { 450, 250 } },
					{ 1, { 24, 24 }, { 975, 125 } },
					{ 1, { 24, 24 }, { 575, 600 } },
					{ 1, { 24, 24 }, { 650, 525 } },
					{ 1, { 24, 24 }, { 325, 325 } },
					{ 1, { 24, 24 }, { 100, 225 } },
					{ 1, { 24, 24 }, {
						200,
						950,
					} },
					{ 1, { 24, 24 }, { 350, 425 } },
					{ 1, { 24, 24 }, { 725, 450 } },
					{ 2, { 24, 24 }, { 0, 75 } },
					{ 1, { 24, 24 }, { 575, 475 } },
					{ 1, { 24, 24 }, { 700, 475 } },
					{ 1, { 24, 24 }, { 100, 950 } },
					{ 1, { 24, 24 }, { 575, 275 } },
					{ 1, { 24, 24 }, { 475, 500 } },
					{ 1, { 24, 24 }, { 825, 950 } },
					{ 1, { 24, 24 }, { 175, 125 } },
					{ 1, { 24, 24 }, {
						125,
						25,
					} },
					{ 1, { 24, 24 }, { 625, 825 } },
					{ 1, { 24, 24 }, { 150, 25 } },
					{ 1, { 24, 24 }, { 225, 775 } },
					{ 1, { 24, 24 }, { 50, 25 } },
					{ 1, { 24, 24 }, { 950, 225 } },
					{ 1, { 24, 24 }, { 975, 200 } },
					{ 1, { 24, 24 }, { 175, 975 } },
					{ 1, { 24, 24 }, { 850, 350 } },
					{ 1, { 24, 24 }, { 275, 150 } },
					{ 1, { 24, 24 }, { 425, 375 } },
					{ 1, { 24, 24 }, {
						800,
						925,
					} },
					{ 1, { 24, 24 }, { 350, 800 } },
					{ 1, { 24, 24 }, { 400, 750 } },
					{ 1, { 24, 24 }, { 800, 25 } },
					{ 1, {
						24,
						24,
					}, { 850, 400 } },
					{ 2, { 24, 24 }, { 275, 25 } },
					{ 1, { 24, 24 }, { 700, 450 } },
					{ 1, { 24, 24 }, { 725, 425 } },
					{ 1, { 24, 24 }, { 200, 325 } },
					{ 1, { 24, 24 }, { 175, 325 } },
					{ 1, { 24, 24 }, { 800, 350 } },
					{ 2, { 24, 24 }, { 250, 200 } },
					{ 1, { 24, 24 }, { 975, 175 } },
					{ 1, { 24, 24 }, { 100, 500 } },
					{ 1, { 24, 24 }, { 400, 400 } },
					{ 1, { 24, 24 }, { 375, 200 } },
					{ 1, { 24, 24 }, { 575, 375 } },
					{ 2, { 24, 24 }, { 25, 25 } },
					{ 1, { 24, 24 }, { 150, 500 } },
					{ 1, { 24, 24 }, { 400, 825 } },
					{ 1, { 24, 24 }, { 700, 150 } },
					{ 1, { 24, 24 }, { 375, 750 } },
					{ 1, { 24, 24 }, { 350, 775 } },
					{ 1, { 24, 24 }, { 250, 525 } },
					{ 1, { 24, 24 }, { 800, 200 } },
					{ 1, { 24, 24 }, { 875, 475 } },
					{ 2, { 24, 24 }, { 100, 325 } },
					{ 1, { 24, 24 }, { 275, 975 } },
					{ 1, { 24, 24 }, { 325, 800 } },
					{ 1, { 24, 24 }, { 325, 975 } },
					{ 2, { 24, 24 }, { 150, 275 } },
					{ 1, { 24, 24 }, { 175, 250 } },
					{ 1, { 24, 24 }, { 875, 250 } },
					{ 1, { 24, 24 }, { 850, 275 } },
					{ 1, { 24, 24 }, { 950, 175 } },
					{ 1, { 24, 24 }, { 975, 150 } },
					{ 1, { 24, 24 }, { 125, 975 } },
					{ 1, { 24, 24 }, { 550, 650 } },
					{ 1, { 24, 24 }, { 125, 700 } },
					{ 1, { 24, 24 }, { 850, 725 } },
					{ 1, { 24, 24 }, {
						25,
						750,
					} },
					{ 1, { 24, 24 }, { 0, 200 } },
					{ 1, { 24, 24 }, { 275, 25 } },
					{ 1, { 24, 24 }, { 175, 475 } },
					{ 2, { 24, 24 }, { 125, 325 } },
					{ 1, { 24, 24 }, { 225, 450 } },
					{ 1, { 24, 24 }, { 275, 825 } },
					{ 1, { 24, 24 }, { 175, 450 } },
					{ 2, { 24, 24 }, { 25, 225 } },
					{ 1, { 24, 24 }, { 225, 50 } },
					{ 1, { 24, 24 }, { 275, 900 } },
					{ 1, { 24, 24 }, { 300, 800 } },
					{ 1, { 24, 24 }, { 150, 475 } },
					{ 1, { 24, 24 }, { 250, 300 } },
					{ 1, { 24, 24 }, { 450, 650 } },
					{ 1, { 24, 24 }, { 700, 175 } },
					{ 1, { 24, 24 }, { 725, 825 } },
					{ 1, { 24, 24 }, { 225, 800 } },
					{ 1, { 24, 24 }, { 500, 600 } },
					{ 1, { 24, 24 }, { 525, 575 } },
					{ 1, { 24, 24 }, { 400, 625 } },
					{ 1, { 24, 24 }, { 50, 100 } },
					{ 1, { 24, 24 }, {
						275,
						500,
					} },
					{ 1, { 24, 24 }, { 125, 425 } },
					{ 1, { 24, 24 }, { 325, 475 } },
					{ 1, { 24, 24 }, { 50, 775 } },
					{ 1, {
						24,
						24,
					}, { 600, 500 } },
					{ 1, { 24, 24 }, { 75, 450 } },
					{ 1, { 24, 24 }, { 325, 125 } },
					{ 1, { 24, 24 }, { 875, 200 } },
					{ 1, { 24, 24 }, { 675, 225 } },
					{ 1, { 24, 24 }, { 650, 400 } },
					{ 1, { 24, 24 }, { 75, 25 } },
					{ 1, { 24, 24 }, {
						425,
						250,
					} },
					{ 2, { 24, 24 }, { 50, 350 } },
					{ 1, { 24, 24 }, { 625, 400 } },
					{ 1, { 24, 24 }, { 850, 525 } },
					{ 1, {
						24,
						24,
					}, { 700, 325 } },
					{ 1, { 24, 24 }, { 100, 975 } },
					{ 1, { 24, 24 }, { 500, 525 } },
					{ 1, { 24, 24 }, { 400, 800 } },
					{ 1, { 24, 24 }, { 475, 700 } },
					{ 1, { 24, 24 }, { 175, 900 } },
					{ 1, { 24, 24 }, { 200, 875 } },
					{ 1, { 24, 24 }, { 500, 450 } },
					{ 1, { 24, 24 }, { 225, 850 } },
					{ 1, { 24, 24 }, { 350, 150 } },
					{ 1, { 24, 24 }, { 425, 750 } },
					{ 1, { 24, 24 }, { 250, 825 } },
					{ 1, { 24, 24 }, { 325, 750 } },
					{ 1, { 24, 24 }, { 350, 725 } },
					{ 1, { 24, 24 }, {
						300,
						700,
					} },
					{ 1, { 24, 24 }, { 200, 125 } },
					{ 1, { 24, 24 }, { 400, 675 } },
					{ 1, { 24, 24 }, { 875, 375 } },
					{ 1, {
						24,
						24,
					}, { 450, 600 } },
					{ 1, { 24, 24 }, { 475, 600 } },
					{ 1, { 24, 24 }, { 25, 50 } },
					{ 1, { 24, 24 }, { 50, 925 } },
					{ 1, { 24, 24 }, { 425, 150 } },
					{ 1, { 24, 24 }, { 325, 100 } },
					{ 1, { 24, 24 }, { 900, 575 } },
					{ 1, { 24, 24 }, {
						875,
						850,
					} },
					{ 1, { 24, 24 }, { 350, 875 } },
					{ 1, { 24, 24 }, { 250, 50 } },
					{ 1, { 24, 24 }, { 275, 425 } },
					{ 2, {
						24,
						24,
					}, { 50, 150 } },
					{ 2, { 24, 24 }, { 100, 450 } },
					{ 1, { 24, 24 }, { 900, 175 } },
					{ 1, { 24, 24 }, { 300, 525 } },
					{ 1, { 24, 24 }, { 0, 900 } },
					{ 1, { 24, 24 }, { 175, 800 } },
					{ 1, { 24, 24 }, { 275, 625 } },
					{ 1, { 24, 24 }, {
						950,
						125,
					} },
					{ 1, { 24, 24 }, { 475, 850 } },
					{ 1, { 24, 24 }, { 300, 175 } },
					{ 1, { 24, 24 }, { 250, 350 } },
					{ 1, {
						24,
						24,
					}, { 575, 25 } },
					{ 1, { 24, 24 }, { 400, 325 } },
					{ 1, { 24, 24 }, { 750, 650 } },
					{ 1, { 24, 24 }, { 700, 50 } },
					{ 1, { 24, 24 }, { 25, 675 } },
					{ 1, { 24, 24 }, { 325, 725 } },
					{ 1, { 24, 24 }, { 650, 450 } },
					{ 1, { 24, 24 }, {
						825,
						525,
					} },
					{ 1, { 24, 24 }, { 550, 500 } },
					{ 1, { 24, 24 }, { 675, 425 } },
					{ 1, { 24, 24 }, { 525, 525 } },
					{ 1, {
						24,
						24,
					}, { 0, 25 } },
					{ 1, { 24, 24 }, { 700, 350 } },
					{ 1, { 24, 24 }, { 800, 250 } },
					{ 1, { 24, 24 }, { 275, 850 } },
					{ 1, { 24, 24 }, { 850, 200 } },
					{ 1, { 24, 24 }, { 875, 175 } },
					{ 1, { 24, 24 }, { 925, 125 } },
					{ 1, { 24, 24 }, {
						500,
						300,
					} },
					{ 1, { 24, 24 }, { 300, 0 } },
					{ 1, { 24, 24 }, { 875, 50 } },
					{ 1, { 24, 24 }, { 900, 850 } },
					{ 1, { 24, 24 }, { 50, 975 } },
					{ 1, { 24, 24 }, { 150, 375 } },
					{ 1, { 24, 24 }, { 75, 950 } },
					{ 1, { 24, 24 }, { 125, 900 } },
					{
						1,
						{ 24, 24 },
						{ 150, 275 },
					},
					{ 1, { 24, 24 }, { 150, 875 } },
					{ 1, { 24, 24 }, { 175, 850 } },
					{ 1, { 24, 24 }, { 200, 825 } },
					{ 1, { 24, 24 }, { 775, 175 } },
					{ 1, { 24, 24 }, { 775, 350 } },
					{ 1, { 24, 24 }, { 450, 575 } },
					{ 1, { 24, 24 }, { 525, 500 } },
					{ 1, { 24, 24 }, { 550, 475 } },
					{ 1, { 24, 24 }, { 300, 225 } },
					{ 1, { 24, 24 }, { 475, 150 } },
					{ 1, { 24, 24 }, { 75, 800 } },
					{ 1, { 24, 24 }, { 275, 325 } },
					{ 1, { 24, 24 }, { 250, 425 } },
					{ 1, { 24, 24 }, {
						675,
						50,
					} },
					{ 2, { 24, 24 }, { 325, 75 } },
					{ 2, { 24, 24 }, { 225, 0 } },
					{ 1, { 24, 24 }, { 950, 150 } },
					{ 1, { 24, 24 }, { 725, 300 } },
					{ 1, { 24, 24 }, { 175, 650 } },
					{ 1, { 24, 24 }, { 75, 675 } },
					{ 1, { 24, 24 }, { 300, 100 } },
					{ 1, { 24, 24 }, { 175, 950 } },
					{ 1, { 24, 24 }, { 650, 125 } },
					{ 1, { 24, 24 }, { 850, 175 } },
					{ 1, { 24, 24 }, {
						125,
						450,
					} },
					{ 1, { 24, 24 }, { 175, 825 } },
					{ 1, { 24, 24 }, { 325, 150 } },
					{ 1, { 24, 24 }, { 925, 100 } },
					{ 1, {
						24,
						24,
					}, { 125, 350 } },
					{ 1, { 24, 24 }, { 975, 50 } },
					{ 1, { 24, 24 }, { 225, 300 } },
					{ 1, { 24, 24 }, { 275, 300 } },
					{ 2, { 24, 24 }, { 150, 100 } },
					{ 1, { 24, 24 }, { 150, 850 } },
					{ 1, { 24, 24 }, { 900, 125 } },
					{ 2, { 24, 24 }, { 450, 50 } },
					{ 2, { 24, 24 }, { 0, 25 } },
					{ 1, { 24, 24 }, { 200, 625 } },
					{ 1, { 24, 24 }, { 950, 500 } },
					{ 1, { 24, 24 }, { 350, 650 } },
					{ 1, { 24, 24 }, { 375, 625 } },
					{ 1, { 24, 24 }, { 425, 575 } },
					{ 1, { 24, 24 }, { 450, 550 } },
					{ 1, { 24, 24 }, { 475, 525 } },
					{ 1, { 24, 24 }, { 50, 850 } },
					{ 1, { 24, 24 }, { 225, 250 } },
					{ 1, { 24, 24 }, { 0, 775 } },
					{ 1, { 24, 24 }, { 550, 450 } },
					{ 1, { 24, 24 }, { 625, 375 } },
					{ 1, { 24, 24 }, { 675, 325 } },
					{ 1, { 24, 24 }, { 900, 650 } },
					{ 1, { 24, 24 }, { 325, 925 } },
					{ 1, { 24, 24 }, { 350, 475 } },
					{ 1, { 24, 24 }, { 750, 250 } },
					{ 1, { 24, 24 }, { 125, 650 } },
					{ 1, { 24, 24 }, { 175, 200 } },
					{ 1, { 24, 24 }, { 450, 675 } },
					{ 1, { 24, 24 }, {
						200,
						300,
					} },
					{ 1, { 24, 24 }, { 350, 25 } },
					{ 1, { 24, 24 }, { 950, 350 } },
					{ 1, { 24, 24 }, { 975, 25 } },
					{ 1, { 24, 24 }, { 150, 425 } },
					{ 1, { 24, 24 }, { 100, 875 } },
					{ 1, { 24, 24 }, { 550, 350 } },
					{ 1, { 24, 24 }, { 350, 600 } },
					{ 1, { 24, 24 }, { 300, 675 } },
					{ 1, { 24, 24 }, { 225, 750 } },
					{ 1, { 24, 24 }, { 450, 525 } },
					{ 1, { 24, 24 }, {
						650,
						325,
					} },
					{ 1, { 24, 24 }, { 900, 625 } },
					{ 1, { 24, 24 }, { 175, 500 } },
					{ 1, { 24, 24 }, { 200, 600 } },
					{ 1, {
						24,
						24,
					}, { 725, 125 } },
					{ 1, { 24, 24 }, { 250, 400 } },
					{ 1, { 24, 24 }, { 175, 575 } },
					{ 1, { 24, 24 }, { 575, 225 } },
					{ 1, { 24, 24 }, { 75, 275 } },
					{ 1, { 24, 24 }, { 300, 600 } },
					{ 1, { 24, 24 }, { 775, 600 } },
					{ 1, { 24, 24 }, { 875, 100 } },
					{ 1, { 24, 24 }, { 925, 50 } },
					{ 1, { 24, 24 }, { 950, 25 } },
					{ 1, { 24, 24 }, { 350, 325 } },
					{ 1, { 24, 24 }, { 900, 0 } },
					{ 1, { 24, 24 }, { 650, 175 } },
					{ 1, { 24, 24 }, { 975, 0 } },
					{ 1, { 24, 24 }, { 100, 150 } },
					{ 1, { 24, 24 }, { 0, 575 } },
					{ 1, { 24, 24 }, { 50, 900 } },
					{ 1, { 24, 24 }, { 75, 875 } },
					{ 1, { 24, 24 }, { 700, 600 } },
					{ 1, { 24, 24 }, { 250, 100 } },
					{ 1, { 24, 24 }, { 225, 725 } },
					{ 1, { 24, 24 }, { 75, 850 } },
					{ 1, { 24, 24 }, { 750, 50 } },
					{ 1, { 24, 24 }, { 250, 700 } },
					{ 1, { 24, 24 }, { 525, 125 } },
					{ 1, { 24, 24 }, { 975, 950 } },
					{ 1, { 24, 24 }, { 875, 750 } },
					{ 1, { 24, 24 }, { 775, 725 } },
					{ 1, { 24, 24 }, { 600, 350 } },
					{ 1, { 24, 24 }, { 625, 325 } },
					{ 1, { 24, 24 }, { 850, 100 } },
					{ 1, { 24, 24 }, { 0, 925 } },
					{ 1, { 24, 24 }, { 25, 900 } },
					{ 1, { 24, 24 }, { 125, 800 } },
					{ 1, { 24, 24 }, { 25, 600 } },
					{ 1, { 24, 24 }, { 175, 750 } },
					{ 1, { 24, 24 }, { 275, 250 } },
					{ 1, {
						24,
						24,
					}, { 200, 725 } },
					{ 1, { 24, 24 }, { 575, 575 } },
					{ 1, { 24, 24 }, { 425, 500 } },
					{ 2, { 24, 24 }, { 0, 350 } },
					{ 1, { 24, 24 }, { 500, 425 } },
					{ 1, { 24, 24 }, { 800, 150 } },
					{ 1, { 24, 24 }, { 750, 450 } },
					{ 2, { 24, 24 }, {
						25,
						350,
					} },
					{ 2, { 24, 24 }, { 150, 350 } },
					{ 1, { 24, 24 }, { 825, 100 } },
					{ 1, { 24, 24 }, { 0, 125 } },
					{ 1, { 24, 24 }, { 25, 875 } },
					{ 1, { 24, 24 }, { 100, 800 } },
					{ 1, { 24, 24 }, { 425, 900 } },
					{ 2, { 24, 24 }, { 150, 225 } },
					{ 1, { 24, 24 }, { 225, 350 } },
					{ 1, { 24, 24 }, { 225, 675 } },
					{ 1, { 24, 24 }, { 325, 575 } },
					{ 1, { 24, 24 }, {
						625,
						350,
					} },
					{ 1, { 24, 24 }, { 100, 350 } },
					{ 1, { 24, 24 }, { 325, 0 } },
					{ 1, { 24, 24 }, { 925, 900 } },
					{ 1, { 24, 24 }, { 575, 150 } },
					{ 1, { 24, 24 }, { 25, 325 } },
					{ 1, { 24, 24 }, { 125, 725 } },
					{ 1, { 24, 24 }, { 425, 475 } },
					{ 1, { 24, 24 }, { 475, 425 } },
					{ 1, { 24, 24 }, { 275, 700 } },
					{ 1, { 24, 24 }, { 575, 325 } },
					{ 1, { 24, 24 }, { 0, 500 } },
					{ 1, { 24, 24 }, { 700, 200 } },
					{ 1, { 24, 24 }, { 700, 25 } },
					{ 1, { 24, 24 }, { 175, 700 } },
					{ 1, { 24, 24 }, { 750, 275 } },
					{ 1, { 24, 24 }, { 925, 675 } },
					{ 1, { 24, 24 }, { 50, 825 } },
					{ 1, { 24, 24 }, { 25, 850 } },
					{
						1,
						{ 24, 24 },
						{ 275, 600 },
					},
					{ 1, { 24, 24 }, { 225, 550 } },
					{ 1, { 24, 24 }, { 500, 225 } },
					{ 2, { 24, 24 }, { 125, 425 } },
					{ 1, { 24, 24 }, { 825, 225 } },
					{ 1, { 24, 24 }, { 275, 725 } },
					{ 2, { 24, 24 }, { 75, 300 } },
					{ 1, { 24, 24 }, { 875, 0 } },
					{ 1, { 24, 24 }, { 75, 775 } },
					{ 1, { 24, 24 }, { 675, 750 } },
					{ 1, { 24, 24 }, { 300, 550 } },
					{ 1, { 24, 24 }, { 150, 175 } },
					{ 1, { 24, 24 }, { 625, 500 } },
					{ 1, { 24, 24 }, { 950, 975 } },
					{ 1, { 24, 24 }, { 675, 550 } },
					{ 1, { 24, 24 }, { 725, 275 } },
					{ 1, { 24, 24 }, { 775, 75 } },
					{ 1, { 24, 24 }, { 475, 225 } },
					{ 1, { 24, 24 }, { 525, 250 } },
					{ 1, { 24, 24 }, { 100, 725 } },
					{ 2, { 24, 24 }, { 350, 125 } },
					{ 1, { 24, 24 }, { 425, 650 } },
					{
						1,
						{ 24, 24 },
						{ 625, 200 },
					},
					{ 1, { 24, 24 }, { 725, 100 } },
					{ 1, { 24, 24 }, { 750, 725 } },
					{ 1, { 24, 24 }, { 250, 450 } },
					{ 1, { 24, 24 }, { 225, 525 } },
					{ 1, { 24, 24 }, { 150, 650 } },
					{ 1, { 24, 24 }, { 725, 0 } },
					{ 1, { 24, 24 }, { 125, 0 } },
					{ 1, { 24, 24 }, { 175, 625 } },
					{ 1, { 24, 24 }, { 225, 575 } },
					{ 1, { 24, 24 }, { 375, 375 } },
					{ 1, { 24, 24 }, { 0, 725 } },
					{ 1, { 24, 24 }, { 700, 500 } },
					{ 1, { 24, 24 }, { 600, 200 } },
					{ 1, { 24, 24 }, { 575, 550 } },
					{ 1, { 24, 24 }, { 700, 550 } },
					{ 1, { 24, 24 }, { 600, 50 } },
					{ 1, { 24, 24 }, { 825, 475 } },
					{ 1, { 24, 24 }, {
						525,
						0,
					} },
					{ 1, { 24, 24 }, { 575, 525 } },
					{ 1, { 24, 24 }, { 400, 375 } },
					{ 1, { 24, 24 }, { 425, 350 } },
					{ 1, { 24, 24 }, { 200, 575 } },
					{ 1, { 24, 24 }, { 625, 150 } },
					{ 1, { 24, 24 }, { 350, 375 } },
					{ 1, { 24, 24 }, { 675, 100 } },
					{ 1, { 24, 24 }, { 700, 75 } },
					{ 1, { 24, 24 }, { 125, 225 } },
					{ 1, { 24, 24 }, { 750, 25 } },
					{ 1, { 24, 24 }, {
						525,
						850,
					} },
					{ 1, { 24, 24 }, { 50, 700 } },
					{ 1, { 24, 24 }, { 25, 125 } },
					{ 1, { 24, 24 }, { 550, 75 } },
					{ 1, { 24, 24 }, { 775, 125 } },
					{ 1, { 24, 24 }, { 750, 225 } },
					{ 1, { 24, 24 }, { 250, 500 } },
					{ 1, { 24, 24 }, { 250, 550 } },
					{ 1, { 24, 24 }, { 250, 175 } },
					{ 1, { 24, 24 }, { 375, 550 } },
					{ 1, { 24, 24 }, { 25, 700 } },
					{ 1, { 24, 24 }, {
						125,
						600,
					} },
					{ 1, { 24, 24 }, { 75, 75 } },
					{ 1, { 24, 24 }, { 375, 450 } },
					{ 1, { 24, 24 }, { 425, 300 } },
					{ 1, { 24, 24 }, { 75, 725 } },
					{ 1, { 24, 24 }, { 200, 250 } },
					{ 1, { 24, 24 }, { 350, 350 } },
					{ 1, { 24, 24 }, { 25, 650 } },
					{ 1, { 24, 24 }, { 500, 0 } },
					{ 1, { 24, 24 }, { 25, 925 } },
					{ 1, { 24, 24 }, { 500, 175 } },
					{ 1, { 24, 24 }, { 575, 800 } },
					{ 1, { 24, 24 }, { 650, 550 } },
					{ 1, { 24, 24 }, { 175, 925 } },
					{ 1, { 24, 24 }, { 425, 225 } },
					{ 1, { 24, 24 }, { 125, 375 } },
					{ 1, { 24, 24 }, { 550, 750 } },
					{ 1, { 24, 24 }, { 750, 825 } },
					{ 1, { 24, 24 }, { 550, 100 } },
					{ 2, { 24, 24 }, { 350, 0 } },
					{ 1, { 24, 24 }, { 125, 500 } },
					{ 1, { 24, 24 }, { 50, 550 } },
					{ 1, { 24, 24 }, { 975, 975 } },
					{ 1, { 24, 24 }, { 425, 200 } },
					{ 1, { 24, 24 }, { 450, 175 } },
					{ 1, { 24, 24 }, { 625, 0 } },
					{ 1, { 24, 24 }, { 350, 275 } },
					{ 1, { 24, 24 }, { 825, 350 } },
					{ 2, { 24, 24 }, { 325, 50 } },
					{ 1, { 24, 24 }, { 75, 175 } },
					{ 1, {
						24,
						24,
					}, { 100, 675 } },
					{ 1, { 24, 24 }, { 100, 475 } },
					{ 1, { 24, 24 }, { 50, 225 } },
					{ 1, { 24, 24 }, { 525, 550 } },
					{ 1, { 24, 24 }, { 600, 675 } },
					{ 1, { 24, 24 }, { 375, 50 } },
					{ 1, { 24, 24 }, { 425, 675 } },
					{ 1, { 24, 24 }, {
						500,
						50,
					} },
					{ 2, { 24, 24 }, { 75, 150 } },
					{ 1, { 24, 24 }, { 325, 200 } },
					{ 1, { 24, 24 }, { 600, 175 } },
					{ 1, { 24, 24 }, { 150, 350 } },
					{ 1, { 24, 24 }, { 400, 100 } },
					{ 1, { 24, 24 }, { 0, 475 } },
					{ 1, { 24, 24 }, { 425, 625 } },
					{ 1, { 24, 24 }, { 900, 225 } },
					{ 1, { 24, 24 }, { 475, 800 } },
					{ 1, { 24, 24 }, { 200, 175 } },
					{ 2, { 24, 24 }, {
						200,
						250,
					} },
					{ 1, { 24, 24 }, { 225, 75 } },
					{ 1, { 24, 24 }, { 150, 75 } },
				},
			},
		}
		local ai: { string } = ah[1]
		local aj: { string } = ah[2]
		local ak: { [number]: { number | { number } } } = ah[3]
		local al = {
			Icons = ai,
		}
		function al.GetAsset(am: string)
			local an = table.find(ai, am)
			if not an then
				return nil
			end
			local ao = ak[48][an]
			if not ao then
				return nil
			end
			return {
				IconName = am,
				Url = aj[ao[1]],
				ImageRectSize = Vector2.new(ao[2][1], ao[2][2]),
				ImageRectOffset = Vector2.new(ao[3][1], ao[3][2]),
			}
		end
		return al
	end)()
	A:SetIconModule(ah)
	A.Cursor = {}
	function A.Cursor:ResetCross()
		for ai, aj in T do
			A.Registry[aj].BackgroundColor3 = "WhiteColor"
			aj.BackgroundColor3 = A.Scheme.WhiteColor
		end
	end
	function A.Cursor:ResetIcon()
		S.Visible = true
		U.Visible = false
		U.Size = UDim2.fromOffset(20, 20)
		SetIconProperties(U, { ImageColor3 = Color3.new(1, 1, 1) })
	end
	function A.Cursor:ResetCursor()
		A.Cursor:ResetCross()
		A.Cursor:ResetIcon()
	end
	function A.Cursor:ChangeCrossColor(ai: Color3)
		assert(typeof(ai) == "Color3", "Color3 expected.")
		for aj, ak in T do
			ak.BackgroundColor3 = ai
			A.Registry[ak].BackgroundColor3 = nil
		end
	end
	function A.Cursor:ChangeIcon(ai: string)
		if not ai or ai == "" then
			A.Cursor:ResetIcon()
			return
		end
		local aj = A:GetCustomIcon(ai)
		assert(aj, [[Image must be a valid Roblox asset or a valid URL or a valid lucide icon.]])
		S.Visible = false
		U = A:ApplyIcon(U, aj)
		U.Visible = true
	end
	function A.Cursor:ChangeIconColor(ai: Color3)
		assert(typeof(ai) == "Color3", "Color3 expected.")
		SetIconProperties(U, { ImageColor3 = ai })
	end
	function A.Cursor:ChangeIconSize(ai: UDim2)
		assert(typeof(ai) == "UDim2", "UDim2 expected.")
		U.Size = ai
	end
	function A:ChangeCursorCrossColor(ai: Color3)
		A.Cursor:ChangeCrossColor(ai)
	end
	function A:ResetCursorCross()
		A.Cursor:ResetCross()
	end
	function A:ChangeCursorIcon(ai: string)
		A.Cursor:ChangeIcon(ai)
	end
	function A:ChangeCursorIconColor(ai: Color3)
		A.Cursor:ChangeIconColor(ai)
	end
	function A:ChangeCursorIconSize(ai: UDim2)
		A.Cursor:ChangeIconSize(ai)
	end
	function A:ResetCursorIcon()
		A.Cursor:ResetIcon()
	end
	function A:GetBetterColor(ai: Color3, aj: number): Color3
		aj = aj * (A.IsLightTheme and -4 or 2)
		return Color3.fromRGB(
			math.clamp(ai.R * 255 + aj, 0, 255),
			math.clamp(ai.G * 255 + aj, 0, 255),
			math.clamp(ai.B * 255 + aj, 0, 255)
		)
	end
	function A:GetLighterColor(ai: Color3): Color3
		local aj, ak, al = ai:ToHSV()
		return Color3.fromHSV(aj, math.max(0, ak - 0.1), math.min(1, al + 0.1))
	end
	function A:GetDarkerColor(ai: Color3): Color3
		local aj, ak, al = ai:ToHSV()
		return Color3.fromHSV(aj, ak, al / 2)
	end
	function A:GetKeyString(ai: Enum.KeyCode)
		if ai.EnumType == Enum.KeyCode and ai.Value > 33 and ai.Value < 127 then
			return string.char(ai.Value)
		end
		return ai.Name
	end
	function A:GetTextBounds(ai: string, aj: Font, ak: number, al: number?): (number, number)
		local am = A.DPIScale
		local an = Instance.new("GetTextBoundsParams")
		an.Text = ai
		an.RichText = true
		an.Font = aj
		an.Size = ak * am
		if al then
			an.Width = al * am
		else
			an.Width = workspace.CurrentCamera.ViewportSize.X - 32
		end
		local ao = j:GetTextBoundsAsync(an)
		return math.ceil(ao.X / am), math.ceil(ao.Y / am)
	end
	function A:MouseIsOverFrame(ai: GuiObject, aj: Vector2): boolean
		local ak, al = ai.AbsolutePosition, ai.AbsoluteSize
		return aj.X >= ak.X and aj.X <= ak.X + al.X and aj.Y >= ak.Y and aj.Y <= ak.Y + al.Y
	end
	function A:IsInsideFrame(ai: GuiObject, aj: GuiObject)
		local ak = aj.AbsolutePosition
		local al = aj.AbsoluteSize
		local am = ai.AbsolutePosition
		local an = ai.AbsoluteSize
		return ak.X >= am.X and ak.X + al.X <= am.X + an.X and ak.Y >= am.Y and ak.Y + al.Y <= am.Y + an.Y
	end
	function A:SafeCallback(ai: (...any) -> ...any, ...: any)
		if not (ai and typeof(ai) == "function") then
			return
		end
		local aj = table.pack(xpcall(ai, function(aj)
			task.defer(error, debug.traceback(aj, 2))
			if A.NotifyOnError and A.Notify then
				A:Notify(aj)
			end
			return aj
		end, ...))
		if not aj[1] then
			return nil
		end
		return table.unpack(aj, 2, aj.n)
	end
	function GetOverlappingDraggable(ai: GuiObject, aj: Vector2?)
		local ak = aj or ai.AbsolutePosition
		local al = ai.AbsoluteSize
		for am, an in ipairs(A.DraggableElements) do
			if an == ai or not an.Visible or not an.Parent then
				continue
			end
			local ao = an.AbsolutePosition
			local ap = an.AbsoluteSize
			if ak.X < ao.X + ap.X and ak.X + al.X > ao.X and ak.Y < ao.Y + ap.Y and ak.Y + al.Y > ao.Y then
				return an
			end
		end
		return nil
	end
	function GetNonOverlappingPosition(ai: GuiObject, aj: UDim2?)
		local ak = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080))
			- Vector2.new(100, 100)
		local al = aj and Vector2.new(aj.X.Offset, aj.Y.Offset) or Vector2.new(6, 6)
		local am = 6
		local an = al.X
		local ao = al.Y
		local ap = ai.AbsoluteSize
		if ap.X == 0 and ap.Y == 0 then
			g.RenderStepped:Wait()
			ap = ai.AbsoluteSize
		end
		if ap.X == 0 then
			ap = Vector2.new(150, 40)
		end
		local aq = ap.X
		while true do
			local ar = GetOverlappingDraggable(ai, Vector2.new(an, ao))
			if not ar then
				break
			end
			if ar.AbsoluteSize.X > aq then
				aq = ar.AbsoluteSize.X
			end
			local as = ar.AbsolutePosition.Y + ar.AbsoluteSize.Y + am
			if as + ap.Y > ak.Y - am then
				local at = an + aq + am
				if at + ap.X > ak.X - am then
					break
				end
				ao = al.Y
				an = at
				aq = ap.X
			else
				ao = as
			end
		end
		return UDim2.fromOffset(an, ao)
	end
	function PositionDraggable(ai: GuiObject, aj: UDim2?)
		ai.Position = GetNonOverlappingPosition(ai, aj)
	end
	local function GetCoreGuiInset(): (Vector2, Vector2)
		local ai, aj, ak = pcall(function()
			return e:GetGuiInset()
		end)
		if ai and aj and ak then
			return aj, ak
		end
		return Vector2.zero, Vector2.zero
	end
	local function GetSnapEdges(ai: Vector2, aj: Vector2, ak: number, al: boolean)
		local am, an = Vector2.zero, aj
		if al then
			local ao, ap = GetCoreGuiInset()
			am = ao
			an = aj - ap
		end
		local ao = { LeftEdge = am.X + ak, Center = am.X + (an.X - am.X - ai.X) / 2, RightEdge = an.X - ai.X - ak }
		local ap = { TopEdge = am.Y + ak, Center = am.Y + (an.Y - am.Y - ai.Y) / 2, BottomEdge = an.Y - ai.Y - ak }
		return ao, ap
	end
	local function GetClosestSnapTarget(ai: number, aj: { [string]: number }, ak: number): (number?, string?)
		local al, am, an = nil, nil, ak
		for ao, ap in aj do
			local aq = math.abs(ai - ap)
			if aq <= an then
				an = aq
				al = ao
				am = ap
			end
		end
		return am, al
	end
	local function GetSnapGuideOffset(ai: string, aj: number, ak: number): number
		if ai == "RightEdge" or ai == "BottomEdge" then
			return aj + ak
		elseif ai == "Center" then
			return aj + ak / 2
		end
		return aj
	end
	function A:MakeDraggable(
		ai: GuiObject,
		aj: GuiObject,
		ak: boolean?,
		al: boolean?,
		am: { Enabled: boolean, Distance: number?, Margin: number?, AvoidCoreGui: boolean? }?
	)
		local an
		local ao
		local ap = false
		local aq
		local ar
		local as
		local at
		local au, av
		local function GetSnapGuides()
			if not au then
				au = New(
					"Frame",
					{
						BackgroundColor3 = "AccentColor",
						BackgroundTransparency = 0.25,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0.5, 0),
						Size = UDim2.new(0, 2, 1, 0),
						Visible = false,
						ZIndex = 10000,
						Parent = N,
					}
				)
			end
			if not av then
				av = New(
					"Frame",
					{
						BackgroundColor3 = "AccentColor",
						BackgroundTransparency = 0.25,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0, 0.5),
						Size = UDim2.new(1, 0, 0, 2),
						Visible = false,
						ZIndex = 10000,
						Parent = N,
					}
				)
			end
			return au, av
		end
		local function HideSnapGuides()
			if au then
				au.Visible = false
			end
			if av then
				av.Visible = false
			end
		end
		as = aj.InputBegan:Connect(function(aw: InputObject)
			if not IsClickInput(aw) or al and A.CantDragForced then
				return
			end
			an = aw.Position
			ao = ai.Position
			ap = true
			aq = aw
			ar = aw.Changed:Connect(function()
				if aw.UserInputState ~= Enum.UserInputState.End and aw.UserInputState ~= Enum.UserInputState.Cancel then
					return
				end
				ap = false
				aq = nil
				HideSnapGuides()
				if ar and ar.Connected then
					ar:Disconnect()
					ar = nil
				end
			end)
		end)
		at = i.InputChanged:Connect(function(aw: InputObject)
			if (not ak and not A.Toggled) or (al and A.CantDragForced) or not (N and N.Parent) then
				ap = false
				HideSnapGuides()
				if ar and ar.Connected then
					ar:Disconnect()
					ar = nil
				end
				return
			end
			if ap and IsHoverInput(aw) and (not aq or aq.UserInputType ~= Enum.UserInputType.Touch or aw == aq) then
				local ax = aw.Position - an
				local ay = ao.X.Offset + ax.X
				local az = ao.Y.Offset + ax.Y
				if am and am.Enabled and not (A.IsMobile or (i.TouchEnabled and not i.MouseEnabled)) then
					local aA = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
						or Vector2.new(1920, 1080)
					local aB = am.Distance or 28
					local aC = am.Margin or 8
					local aD = ao.X.Scale * aA.X + ay
					local aE = ao.Y.Scale * aA.Y + az
					local aF = ai.AbsoluteSize
					local aG, aH = GetSnapEdges(aF, aA, aC, am.AvoidCoreGui ~= false)
					local aI, aJ = GetClosestSnapTarget(aD, aG, aB)
					local aK, aL = GetClosestSnapTarget(aE, aH, aB)
					if aI then
						ay = aI - ao.X.Scale * aA.X
					end
					if aK then
						az = aK - ao.Y.Scale * aA.Y
					end
					local aM, aN = GetSnapGuides()
					aM.Visible = aI ~= nil
					if aI then
						aM.Position = UDim2.fromOffset(GetSnapGuideOffset(aJ, aI, aF.X), 0)
					end
					aN.Visible = aK ~= nil
					if aK then
						aN.Position = UDim2.fromOffset(0, GetSnapGuideOffset(aL, aK, aF.Y))
					end
				end
				ai.Position = UDim2.new(ao.X.Scale, ay, ao.Y.Scale, az)
			end
		end)
		A:GiveSignal(at)
		A:GiveSignal(as)
		ai.Destroying:Once(function()
			if at and at.Connected then
				at:Disconnect()
			end
			if as and as.Connected then
				as:Disconnect()
			end
			if ar and ar.Connected then
				ar:Disconnect()
			end
			if au then
				au:Destroy()
			end
			if av then
				av:Destroy()
			end
			local aw = table.find(A.Signals, at)
			if aw then
				table.remove(A.Signals, aw)
			end
			local ax = table.find(A.Signals, as)
			if ax then
				table.remove(A.Signals, ax)
			end
		end)
	end
	function A:MakeResizable(ai: GuiObject, aj: GuiObject, ak: (() -> ())?)
		local al
		local am
		local an = false
		local ao
		local ap
		local aq
		ap = aj.InputBegan:Connect(function(ar: InputObject)
			if not IsClickInput(ar) then
				return
			end
			al = ar.Position
			am = ai.Size
			an = true
			ao = ar.Changed:Connect(function()
				if ar.UserInputState ~= Enum.UserInputState.End then
					return
				end
				an = false
				if ao and ao.Connected then
					ao:Disconnect()
					ao = nil
				end
			end)
		end)
		aq = i.InputChanged:Connect(function(ar: InputObject)
			if not ai.Visible or not (N and N.Parent) then
				an = false
				if ao and ao.Connected then
					ao:Disconnect()
					ao = nil
				end
				return
			end
			if an and IsHoverInput(ar) then
				local as = ar.Position - al
				ai.Size = UDim2.new(
					am.X.Scale,
					math.clamp(am.X.Offset + as.X, A.MinSize.X, math.huge),
					am.Y.Scale,
					math.clamp(am.Y.Offset + as.Y, A.MinSize.Y, math.huge)
				)
				if ak then
					A:SafeCallback(ak)
				end
			end
		end)
		A:GiveSignal(aq)
		A:GiveSignal(ap)
		ai.Destroying:Once(function()
			if aq and aq.Connected then
				aq:Disconnect()
			end
			if ap and ap.Connected then
				ap:Disconnect()
			end
			if ao and ao.Connected then
				ao:Disconnect()
			end
			local ar = table.find(A.Signals, aq)
			if ar then
				table.remove(A.Signals, ar)
			end
			local as = table.find(A.Signals, ap)
			if as then
				table.remove(A.Signals, as)
			end
		end)
	end
	function A:MakeCover(ai: GuiObject, aj: string)
		local ak = C[aj] or { 0, 0 }
		local al = D[aj] or { 1, 0.5 }
		local am = New(
			"Frame",
			{
				AnchorPoint = Vector2.new(ak[1], ak[2]),
				BackgroundColor3 = ai.BackgroundColor3,
				Position = UDim2.fromScale(ak[1], ak[2]),
				Size = UDim2.fromScale(al[1], al[2]),
				Parent = ai,
			}
		)
		return am
	end
	function A:MakeLine(ai: GuiObject, aj)
		local ak = New(
			"Frame",
			{
				AnchorPoint = aj.AnchorPoint or Vector2.zero,
				BackgroundColor3 = "OutlineColor",
				LayoutOrder = aj.LayoutOrder or 0,
				Position = aj.Position,
				Size = aj.Size,
				ZIndex = aj.ZIndex or ai.ZIndex,
				Parent = ai,
			}
		)
		return ak
	end
	function A:AddOutline(ai: GuiObject)
		local aj = New("UIStroke", { Color = "OutlineColor", Thickness = 1, ZIndex = 2, Parent = ai })
		local ak = New("UIStroke", { Color = "DarkColor", Thickness = 1.5, ZIndex = 1, Parent = ai })
		return aj, ak
	end
	function A:AddBlank(ai: GuiObject, aj: UDim2)
		return New("Frame", { BackgroundTransparency = 1, Size = aj or UDim2.fromScale(0, 0), Parent = ai })
	end
	local ai = setmetatable({}, { __mode = "k" })
	function A:PlayTabAnimation(aj, ak: boolean, al: (() -> ())?, am: any?)
		if type(aj) ~= "table" or not aj.Container then
			if al then
				al()
			end
			return
		end
		local an = aj.Container :: Frame
		local ao = ai[an]
		if ao then
			StopTween(ao, true)
			ai[an] = nil
		end
		local ap = an.ZIndex
		if not (A.Animations and A.Animations.TabSwitch) then
			an.Visible = ak
			an.Position = UDim2.fromScale(0, 0)
			an.ZIndex = ap
			if al then
				al()
			end
			return
		end
		if ak then
			local aq = A.TabTransitionInfo or TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			local ar = A.TabSwipeOffset or 26
			local as = string.lower(A.TabSwipeFrom or "bottom")
			local at
			local au = {
				Left = UDim2.fromOffset(-ar, 0),
				Right = UDim2.fromOffset(ar, 0),
				Top = UDim2.fromOffset(0, -ar),
				Bottom = UDim2.fromOffset(0, ar),
			}
			am = am or A.PreviousTab
			if as == "auto" and am then
				local av = aj.Button.LayoutOrder
				local aw = am.Button.LayoutOrder
				if av and aw and aj.IsSubTab then
					at = av > aw and au.Right or au.Left
				elseif av and aw then
					at = av > aw and au.Top or au.Bottom
				else
					at = au.Bottom
				end
			elseif as == "left" then
				at = au.Left
			elseif as == "top" then
				at = au.Top
			elseif as == "right" then
				at = au.Right
			else
				at = au.Bottom
			end
			an.ZIndex = ap + 1
			an.Position = at
			an.Visible = true
			local av = l:Create(an, aq, { Position = UDim2.fromScale(0, 0) })
			ai[an] = av
			av:Play()
			local aw
			aw = av.Completed:Connect(function(ax)
				if aw then
					aw:Disconnect()
				end
				if ai[an] == av then
					ai[an] = nil
				end
				if ax == Enum.PlaybackState.Cancelled then
					return
				end
				an.ZIndex = ap
				if al then
					al()
				end
			end)
		else
			an.Visible = false
			an.Position = UDim2.fromScale(0, 0)
			an.ZIndex = ap
			if al then
				al()
			end
		end
	end
	function A:MakeBoxPopOut(
		aj: any,
		ak: {
			Enabled: boolean?,
			Header: GuiObject?,
			Children: (() -> { GuiObject })?,
			Before: (() -> ())?,
			After: (() -> ())?,
			MaxPopOutHeight: number?,
			PopOutWidth: number?,
		}
	)
		aj.PoppedOut = false
		aj.PopOutEnabled = ak.Enabled ~= false
		aj.PopOutFloat = nil
		aj.PopOutPlaceholder = nil
		aj.PopOutMaxHeight = if typeof(ak.MaxPopOutHeight) == "number" then ak.MaxPopOutHeight else nil
		aj.PopOutWidth = if typeof(ak.PopOutWidth) == "number" then ak.PopOutWidth else nil
		if not aj.PopOutEnabled then
			function aj:SetPoppedOut(al: boolean, am: UDim2) end
			function aj:TogglePoppedOut() end
			function aj:RefreshPopOutPlaceholder() end
			function aj:SetMaxPopOutHeight(al: number?) end
			function aj:SetPopOutWidth(al: number?) end
			return
		end
		local al = aj.BoxHolder
		local am = aj.Holder
		local an = ak.Header
		local ao
		local ap
		local aq
		local ar
		local as: { GuiObject } = {}
		local at: { [GuiObject]: Instance? } = {}
		local au: { [GuiObject]: number } = {}
		local av: "Idle" | "Holding" | "Dragging" = "Idle"
		local aw: InputObject?
		local ax: Vector2?
		local ay: UDim2?
		local az: RBXScriptConnection?
		local aA = false
		local function GetPopOutWidth(): number
			if typeof(aj.PopOutWidth) == "number" then
				return math.max(50, math.floor(aj.PopOutWidth + 0.5))
			end
			if typeof(aj.PopOutDockedWidth) == "number" then
				return math.max(50, math.floor(aj.PopOutDockedWidth + 0.5))
			end
			local aB = am.AbsoluteSize.X / A.DPIScale
			if aB < 50 then
				aB = 200
			end
			return math.max(50, math.floor(aB + 0.5))
		end
		local function ApplyPopOutWidth()
			if not (aj.PoppedOut and aq) then
				return
			end
			aq.Size = UDim2.fromOffset(GetPopOutWidth(), aq.Size.Y.Offset)
			if aj.Resize then
				aj:Resize()
			end
		end
		local function RaiseFloat()
			if not aq or not P then
				return
			end
			local aB = aq.ZIndex
			for aC, aD in P:GetChildren() do
				if aD:IsA("GuiObject") and aD ~= aq then
					aB = math.max(aB, aD.ZIndex)
				end
			end
			aq.ZIndex = aB + 1
			if aq.Parent == P then
				aq.Parent = Q
			end
			aq.Parent = P
		end
		local function CreatePlaceholder()
			local aB = New(
				"Frame",
				{
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = "BackgroundColor",
					BackgroundTransparency = 0.12,
					ClipsDescendants = true,
					Size = UDim2.new(1, 0, 0, 0),
					Parent = al,
				}
			)
			table.insert(
				A.Corners,
				New("UICorner", {
					CornerRadius = UDim.new(0, A.CornerRadius),
					Parent = aB,
				})
			)
			A:AddOutline(aB)
			ap = an:Clone()
			ap.Parent = aB
			RegisterPopOutClone(an, ap)
			DimPopOutClone(ap)
			if ae then
				local aC = A:CreateIcon(
					ae,
					{
						AnchorPoint = Vector2.new(1, 0.5),
						ImageColor3 = "WhiteColor",
						Position = UDim2.new(1, -8, 0.5, 0),
						Size = UDim2.fromOffset(22, 22),
						ZIndex = ap.ZIndex + 1,
						Parent = aB,
					},
					true
				)
				aC.MouseButton1Click:Connect(function()
					aj:SetPoppedOut(false)
				end)
			end
			return aB
		end
		function aj:RefreshPopOutPlaceholder()
			if not aj.PoppedOut or not ao or not an then
				return
			end
			if ap then
				ap:Destroy()
				ap = nil
			end
			ap = an:Clone()
			ap.Parent = ao
			RegisterPopOutClone(an, ap)
			DimPopOutClone(ap)
		end
		function aj:SetPoppedOut(aB: boolean, aC: UDim2?)
			if not aj.PopOutEnabled or aj.Destroyed then
				return
			end
			aB = aB == true
			if aj.PoppedOut == aB then
				if aB and aC and aq then
					aq.Position = aC
				end
				return
			end
			if aB then
				if ak.Before then
					ak.Before()
				end
				local aD = if ak.Children then ak.Children() else { am }
				as = {}
				table.clear(at)
				table.clear(au)
				for aE, aF in aD do
					if not aF or not aF.Parent then
						continue
					end
					table.insert(as, aF)
					at[aF] = aF.Parent
					au[aF] = aF.LayoutOrder
				end
				if #as == 0 then
					return
				end
				local aE = am.AbsoluteSize.X / A.DPIScale
				if aE < 50 then
					aE = 200
				end
				aj.PopOutDockedWidth = math.max(50, math.floor(aE + 0.5))
				local aF = GetPopOutWidth()
				local aG = am.AbsolutePosition
				ao = CreatePlaceholder()
				aj.PopOutPlaceholder = ao
				aq = New(
					"Frame",
					{
						Active = true,
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Position = aC or UDim2.fromOffset(aG.X / A.DPIScale, aG.Y / A.DPIScale),
						Size = UDim2.fromOffset(aF, 0),
						ZIndex = 1,
						Parent = P,
					}
				)
				ar = New("UIScale", { Parent = aq })
				table.insert(A.Scales, ar)
				ar.Scale = A.DPIScale - (tonumber(A.ScalesOffset[ar]) or 0)
				New("UIListLayout", { Padding = UDim.new(0, 6), Parent = aq })
				for aH, aI in as do
					aI.Parent = aq
				end
				if not table.find(A.DraggableElements, aq) then
					table.insert(A.DraggableElements, aq)
				end
				aj.PopOutFloat = aq
				aj.PoppedOut = true
				SyncPopOutVisibility(aj)
				RaiseFloat()
				aq:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
					aj:Resize()
				end)
				if ak.After then
					ak.After()
				end
				return
			end
			if aq then
				local aD = table.find(A.DraggableElements, aq)
				if aD then
					table.remove(A.DraggableElements, aD)
				end
			end
			if ar then
				local aD = table.find(A.Scales, ar)
				if aD then
					table.remove(A.Scales, aD)
				end
				ar = nil
			end
			for aD, aE in as do
				if not aE or not aE.Parent then
					continue
				end
				aE.Parent = at[aE] or al
				aE.LayoutOrder = au[aE] or 0
			end
			if ao then
				ao:Destroy()
				ao = nil
			end
			ap = nil
			if aq then
				aq:Destroy()
				aq = nil
			end
			aj.PopOutFloat = nil
			aj.PopOutPlaceholder = nil
			aj.PopOutDockedWidth = nil
			aj.PoppedOut = false
			table.clear(as)
			table.clear(at)
			table.clear(au)
			if ak.After then
				ak.After()
			end
		end
		function aj:TogglePoppedOut()
			aj:SetPoppedOut(not aj.PoppedOut)
		end
		function aj:SetMaxPopOutHeight(aB: number?)
			if aB ~= nil then
				assert(typeof(aB) == "number", "Height must be a number or nil")
				assert(aB >= 0, "Height must be higher than 0")
			end
			aj.PopOutMaxHeight = aB
			if aj.PoppedOut and aj.Resize then
				aj:Resize()
			end
		end
		function aj:SetPopOutWidth(aB: number?)
			if aB ~= nil then
				assert(typeof(aB) == "number", "Width must be a number or nil")
				assert(aB >= 0, "Width must be higher than 0")
			end
			aj.PopOutWidth = aB
			ApplyPopOutWidth()
		end
		local function StopDrag()
			if av == "Idle" then
				return
			end
			local aB = av == "Dragging"
			local aC = aA
			av = "Idle"
			aw = nil
			ax = nil
			ay = nil
			aA = false
			if az and az.Connected then
				az:Disconnect()
				az = nil
			end
			if not aB or not aj.PoppedOut or not aq then
				return
			end
			local aD = aq.AbsolutePosition + (aq.AbsoluteSize * 0.5)
			local aE = false
			if A.Toggled and ao and ao.Parent then
				local aF = ao.AbsolutePosition + (ao.AbsoluteSize * 0.5)
				aE = (aD - aF).Magnitude <= A.PopOutSnapDistance
			end
			if aE or (aC and not IsScreenPointOutsideMain(aD)) then
				aj:SetPoppedOut(false)
			end
		end
		local function BeginDrag(aB: InputObject)
			if av ~= "Idle" or aj.Destroyed or not (N and N.Parent) then
				return
			end
			local aC = Vector2.new(aB.Position.X, aB.Position.Y)
			local aD = GetTopFloatAt(aC)
			if aj.PoppedOut then
				if not aq or aD ~= aq then
					return
				end
			elseif aD ~= nil and not an:IsDescendantOf(aD) then
				return
			end
			av = "Holding"
			aw = aB
			ax = Vector2.new(aB.Position.X, aB.Position.Y)
			ay = nil
			aA = false
			if aj.PoppedOut and aq then
				RaiseFloat()
			end
			az = aB.Changed:Connect(function()
				if aB.UserInputState == Enum.UserInputState.End then
					StopDrag()
				end
			end)
			task.delay(A.PopOutHoldTime, function()
				if (av :: any) ~= "Holding" or aw ~= aB then
					return
				end
				av = "Dragging"
				if aj.PoppedOut and aq then
					RaiseFloat()
					ay = aq.Position
				end
			end)
		end
		local function UpdateDrag(aB: InputObject)
			if av ~= "Dragging" or not ax then
				return
			end
			if not (N and N.Parent) then
				StopDrag()
				return
			end
			local aC = Vector2.new(aB.Position.X, aB.Position.Y)
			local aD = aC - ax
			if not aj.PoppedOut then
				if aD.Magnitude < A.PopOutDragThreshold then
					return
				end
				aj:SetPoppedOut(true)
				if not aq then
					return
				end
				RaiseFloat()
				ay = aq.Position
				aA = true
			elseif aD.Magnitude >= A.PopOutDragThreshold then
				aA = true
			end
			if aq and ay then
				aq.Position = UDim2.new(ay.X.Scale, ay.X.Offset + aD.X, ay.Y.Scale, ay.Y.Offset + aD.Y)
			end
		end
		local function BindDragSource(aB: GuiObject)
			A:GiveSignal(aB.InputBegan:Connect(function(aC: InputObject)
				if IsClickInput(aC) then
					BeginDrag(aC)
				end
			end))
		end
		BindDragSource(an)
		for aB, aC in an:QueryDescendants("GuiObject:not(ImageButton)") do
			BindDragSource(aC)
		end
		A:GiveSignal(an.DescendantAdded:Connect(function(aB)
			if aB:IsA("GuiObject") and not aB:IsA("ImageButton") then
				BindDragSource(aB)
			end
		end))
		A:GiveSignal(i.InputChanged:Connect(function(aB: InputObject)
			if IsHoverInput(aB) then
				UpdateDrag(aB)
			end
		end))
	end
	function A:MakeOutline(aj: GuiObject, ak: number?, al: number?)
		local am = New(
			"Frame",
			{
				BackgroundColor3 = "DarkColor",
				Position = UDim2.fromOffset(-2, -2),
				Size = UDim2.new(1, 4, 1, 4),
				ZIndex = al,
				Parent = aj,
			}
		)
		local an = New(
			"Frame",
			{
				BackgroundColor3 = "OutlineColor",
				Position = UDim2.fromOffset(1, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = al,
				Parent = am,
			}
		)
		if ak and ak > 0 then
			New("UICorner", { CornerRadius = UDim.new(0, ak + 1), Parent = am })
			New("UICorner", { CornerRadius = UDim.new(0, ak), Parent = an })
		end
		return am, an
	end
	function A:AddDraggableLabel(...)
		local aj = select(1, ...)
		local ak
		local al
		local am = "left"
		if typeof(aj) == "table" then
			ak = aj.Text
			al = aj.Icon
			am = aj.IconPosition or "left"
		elseif typeof(aj) == "string" then
			ak = aj
			al = select(2, ...)
			am = select(3, ...) or "left"
		end
		if typeof(am) ~= "string" then
			am = "left"
		end
		am = string.lower(am)
		assert(am == "left" or am == "right", "Icon Position needs to be either 'left' or 'right'.")
		local an = { Connections = {}, Destroyed = false }
		local ao
		local ap = New(
			"TextLabel",
			{
				AutomaticSize = Enum.AutomaticSize.XY,
				BackgroundColor3 = "BackgroundColor",
				Size = UDim2.fromOffset(0, 0),
				Position = UDim2.fromOffset(6, 6),
				Text = ak,
				TextSize = 15,
				ZIndex = 1,
				Parent = P,
			}
		)
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = ap }))
		local aq = New(
			"UIPadding",
			{
				PaddingBottom = UDim.new(0, 6),
				PaddingLeft = UDim.new(0, 12),
				PaddingRight = UDim.new(0, 12),
				PaddingTop = UDim.new(0, 6),
				Parent = ap,
			}
		)
		table.insert(A.Scales, New("UIScale", { Parent = ap }))
		A:AddOutline(ap)
		A:MakeDraggable(ap, ap, true)
		function an:SetText(ar: string)
			ap.Text = ar
		end
		function an:SetIcon(ar: string)
			al = ar
			local as = al and Trim(tostring(al)) ~= ""
			if as then
				local at = A:GetCustomIcon(al)
				assert(at, [[Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.]])
				ao = if ao
					then A:ApplyIcon(ao, at)
					else A:CreateIcon(
						at,
						{ ImageColor3 = "FontColor", Size = UDim2.fromOffset(16, 16), ZIndex = 2, Parent = ap }
					)
			end
			if ao then
				ao.Visible = as
			end
			an:SetIconPosition(am)
		end
		function an:SetIconPosition(ar: string)
			am = string.lower(ar)
			assert(am == "left" or am == "right", "Icon Position needs to be either 'left' or 'right'.")
			local as = al and Trim(tostring(al)) ~= ""
			aq.PaddingLeft = UDim.new(0, (as and am == "left") and 34 or 12)
			aq.PaddingRight = UDim.new(0, (as and am == "right") and 34 or 12)
			if ao then
				if am == "left" then
					ao.AnchorPoint = Vector2.new(0, 0.5)
					ao.Position = UDim2.new(0, -22, 0.5, 0)
				else
					ao.AnchorPoint = Vector2.new(1, 0.5)
					ao.Position = UDim2.new(1, 22, 0.5, 0)
				end
			end
		end
		function an:SetVisible(ar: boolean)
			ap.Visible = ar
		end
		an:SetIcon(al)
		an.Label = ap
		if not table.find(A.DraggableElements, ap) then
			table.insert(A.DraggableElements, ap)
		end
		PositionDraggable(ap, ap.Position)
		function an:Destroy()
			an.Destroyed = true
			if an.Connections then
				for ar, as in an.Connections do
					as:Disconnect()
				end
			end
			local ar = table.find(A.DraggableElements, ap)
			if ar then
				table.remove(A.DraggableElements, ar)
			end
			if ap then
				ap:Destroy()
			end
		end
		return an
	end
	function A:AddDraggableButton(...)
		local aj = select(1, ...)
		local ak
		local al
		local am
		local an
		if typeof(aj) == "table" then
			ak = aj.Text
			al = aj.Callback or aj.Func
			am = aj.ExcludeScaling
			an = aj.ExcludeDragging
		elseif typeof(aj) == "string" then
			ak = aj
			al = select(2, ...)
			am = select(3, ...)
			an = select(4, ...)
		end
		local ao = { Connections = {}, Destroyed = false }
		local ap = New(
			"TextButton",
			{ BackgroundColor3 = "BackgroundColor", Position = UDim2.fromOffset(6, 6), TextSize = 16, ZIndex = 1, Parent = P }
		)
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = ap }))
		if not am then
			table.insert(A.Scales, New("UIScale", { Parent = ap }))
		end
		A:AddOutline(ap)
		local aq
		ap.InputBegan:Connect(function(ar: InputObject)
			if IsMouseInput(ar) then
				aq = ap.AbsolutePosition
			end
		end)
		ap.Activated:Connect(function()
			if aq and (ap.AbsolutePosition - aq).Magnitude > 10 then
				return
			end
			A:SafeCallback(al, ao)
		end)
		function ao:SetText(ar: string)
			local as, at = A:GetTextBounds(ar, A.Scheme.Font, 16)
			ap.Text = ar
			ap.Size = UDim2.fromOffset(as * 2, at * 2)
		end
		if not an then
			A:MakeDraggable(ap, ap, true)
		end
		ao:SetText(ak)
		ao.Button = ap
		if not table.find(A.DraggableElements, ap) then
			table.insert(A.DraggableElements, ap)
		end
		PositionDraggable(ap, ap.Position)
		function ao:Destroy()
			ao.Destroyed = true
			if ao.Connections then
				for ar, as in ao.Connections do
					as:Disconnect()
				end
			end
			local ar = table.find(A.DraggableElements, ap)
			if ar then
				table.remove(A.DraggableElements, ar)
			end
			if ap then
				ap:Destroy()
			end
		end
		return ao
	end
	function A:AddDraggableMenu(aj: string)
		local ak = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundColor3 = "BackgroundColor",
			Position = UDim2.fromOffset(6, 6),
			Size = UDim2.fromOffset(0, 0),
			ZIndex = 1,
			Parent = P,
		})
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = ak }))
		table.insert(A.Scales, New("UIScale", { Parent = ak }))
		A:AddOutline(ak)
		local al = A:MakeLine(ak, { Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 1) })
		local am = New(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 34),
				Text = aj,
				TextSize = 15,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = ak,
			}
		)
		local an = New("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), Parent = am })
		local ao = New(
			"Frame",
			{ BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 35), Size = UDim2.new(1, 0, 1, -35), Parent = ak }
		)
		New("UIListLayout", { Padding = UDim.new(0, 7), Parent = ao })
		New(
			"UIPadding",
			{
				PaddingBottom = UDim.new(0, 7),
				PaddingLeft = UDim.new(0, 7),
				PaddingRight = UDim.new(0, 7),
				PaddingTop = UDim.new(0, 7),
				Parent = ao,
			}
		)
		A:MakeDraggable(ak, am, true)
		if not table.find(A.DraggableElements, ak) then
			table.insert(A.DraggableElements, ak)
		end
		PositionDraggable(ak, ak.Position)
		return ak, ao, am, al, an
	end
	function A:AddDraggableImageButton(...)
		local aj = select(1, ...)
		local ak
		local al
		local am
		local an
		local ao
		if typeof(aj) == "table" then
			ak = aj.Icon
			al = aj.IconSize or 24
			am = aj.Callback or aj.Func
			an = aj.ExcludeScaling
			ao = aj.ExcludeDragging
		elseif typeof(aj) == "string" or typeof(aj) == "number" then
			ak = aj
			al = select(2, ...)
			am = select(3, ...)
			an = select(4, ...)
			ao = select(5, ...)
		end
		local ap = {}
		local aq = New(
			"TextButton",
			{
				BackgroundColor3 = "BackgroundColor",
				Position = UDim2.fromOffset(6, 6),
				Size = UDim2.fromOffset(al + 12, al + 12),
				Text = "",
				ZIndex = 1,
				Parent = P,
			}
		)
		local ar = A:CreateIcon(
			nil,
			{
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(al, al),
				ImageColor3 = "FontColor",
				ZIndex = 2,
				Parent = aq,
			}
		)
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = aq }))
		if not an then
			table.insert(
				A.Scales,
				New("UIScale", {
					Parent = aq,
				})
			)
		end
		A:AddOutline(aq)
		local as
		aq.InputBegan:Connect(function(at: InputObject)
			if IsMouseInput(at) then
				as = aq.AbsolutePosition
			end
		end)
		aq.Activated:Connect(function()
			if as and (aq.AbsolutePosition - as).Magnitude > 10 then
				return
			end
			A:SafeCallback(am, ap)
		end)
		function ap:SetIcon(at: string)
			ak = at or ak
			local au = A:GetCustomIcon(ak)
			assert(au, [[Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.]])
			ar = A:ApplyIcon(ar, au)
		end
		function ap:SetIconSize(at: number)
			al = at
			ar.Size = UDim2.fromOffset(al, al)
			aq.Size = UDim2.fromOffset(al + 12, al + 12)
		end
		if not ao then
			A:MakeDraggable(aq, aq, true)
		end
		ap:SetIcon(ak)
		ap.Button = aq
		if not table.find(A.DraggableElements, aq) then
			table.insert(A.DraggableElements, aq)
		end
		PositionDraggable(aq, aq.Position)
		return ap
	end
	do
		local aj = A:AddDraggableLabel("")
		aj:SetVisible(false)
		function A:SetWatermark(ak: string)
			aj:SetText(ak)
		end
		function A:SetWatermarkVisibility(ak: boolean)
			aj:SetVisible(ak)
		end
	end
	local aj
	local function CloseMenus(ak: any?, al: ((Menu: any) -> boolean)?)
		local am = {}
		while aj and aj ~= ak and not am[aj] do
			local an = aj
			if al and not al(an) then
				break
			end
			am[an] = true
			an:Close()
		end
	end
	function A:AddContextMenu(
		ak: GuiObject,
		al: UDim2 | (() -> ()),
		am: { [number]: number } | (() -> {}),
		an: number?,
		ao: ((Active: boolean) -> ())?,
		ap: boolean?,
		aq: ("top" | "bottom" | "no_left" | "no_top_left")?,
		ar: ("Dropdown" | "KeyPicker" | "none")?
	)
		local as
		local at = ak:FindFirstAncestorOfClass("ScreenGui")
		local au = Q
		if at and at ~= N and A.ActiveLoading and at == A.ActiveLoading.ScreenGui then
			au = at
		end
		if an then
			as = New(
				"ScrollingFrame",
				{
					AutomaticCanvasSize = Enum.AutomaticSize.None,
					AutomaticSize = an == 1 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
					BackgroundColor3 = "BackgroundColor",
					BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
					CanvasSize = UDim2.fromOffset(0, 0),
					ScrollBarImageColor3 = "OutlineColor",
					ScrollBarThickness = an == 2 and 2 or 0,
					Size = typeof(al) == "function" and UDim2.new() or al,
					TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
					Visible = false,
					ZIndex = 1,
					Parent = au,
				}
			)
		else
			as = New(
				"Frame",
				{
					BackgroundColor3 = "BackgroundColor",
					Size = typeof(al) == "function" and UDim2.new() or al,
					Visible = false,
					ZIndex = 1,
					Parent = au,
				}
			)
		end
		table.insert(A.Scales, New("UIScale", { Parent = as }))
		New("UIStroke", { Color = "OutlineColor", Parent = as })
		local av
		if ap ~= true then
			if aq == "top" then
				av = New("UICorner", {
					TopLeftRadius = UDim.new(0, A.CornerRadius / 2),
					TopRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomRightRadius = UDim.new(0, 0),
					BottomLeftRadius = UDim.new(0, 0),
					Parent = as,
				})
				table.insert(A.SpecificCorners, av)
			elseif aq == "bottom" then
				av = New(
					"UICorner",
					{
						TopLeftRadius = UDim.new(0, 0),
						TopRightRadius = UDim.new(0, 0),
						BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
						BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
						Parent = as,
					}
				)
				table.insert(A.SpecificCorners, av)
			elseif aq == "no_left" then
				av = New(
					"UICorner",
					{
						TopLeftRadius = UDim.new(0, 0),
						TopRightRadius = UDim.new(0, A.CornerRadius / 2),
						BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
						BottomLeftRadius = UDim.new(0, 0),
						Parent = as,
					}
				)
				table.insert(A.SpecificCorners, av)
			elseif aq == "no_top_left" then
				av = New(
					"UICorner",
					{
						TopLeftRadius = UDim.new(0, 0),
						TopRightRadius = UDim.new(0, A.CornerRadius / 2),
						BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
						BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
						Parent = as,
					}
				)
				table.insert(A.SpecificCorners, av)
			else
				av = New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = as })
				table.insert(A.Corners, av)
			end
		end
		local aw = {
			Connections = {},
			Destroyed = false,
			Active = false,
			ActiveCallback = ao,
			Holder = ak,
			Menu = as,
			Corner = av,
			List = nil,
			Signal = nil,
			Size = al,
			AutoSizeY = an == 1,
			OpenCloseTween = nil,
			Animated = function()
				if not ar or ar == "none" then
					return false
				end
				if not (A.Animations and A.Animations[ar] == true) then
					return false
				end
				return true,
					A[string.format("%sTransitionInfo", ar)] or TweenInfo.new(
						0.18,
						Enum.EasingStyle.Quad,
						Enum.EasingDirection.Out
					)
			end,
		}
		if an == 1 then
			aw.List = New("UIListLayout", { Parent = as })
		end
		function aw:Open()
			if aj == aw then
				return
			end
			local ax = nil
			local ay = aj
			while ay do
				if ak:IsDescendantOf(ay.Menu) then
					ax = ay
					break
				end
				ay = ay.ParentMenu
			end
			CloseMenus(ax)
			aw.ParentMenu = ax
			aj = aw
			aw.Active = true
			as.ZIndex = ax and ax.Menu.ZIndex + 1 or 1
			local az = if au == Q then Q else au
			as.Parent = nil
			as.Parent = az
			if typeof(am) == "function" then
				as.Position = UDim2.fromOffset(
					math.floor(ak.AbsolutePosition.X + am()[1]),
					math.floor(ak.AbsolutePosition.Y + am()[2])
				)
			else
				as.Position = UDim2.fromOffset(
					math.floor(ak.AbsolutePosition.X + am[1]),
					math.floor(ak.AbsolutePosition.Y + am[2])
				)
			end
			local aA = typeof(aw.Size) == "function" and aw.Size() or aw.Size
			if typeof(ao) == "function" then
				A:SafeCallback(ao, true)
			end
			if aw.OpenCloseTween then
				StopTween(aw.OpenCloseTween, true)
				aw.OpenCloseTween = nil
			end
			local aB, aC = aw.Animated()
			if aB == true then
				local aD = aA
				if aw.AutoSizeY then
					local aE = as.AbsoluteSize.Y
					as.AutomaticSize = Enum.AutomaticSize.None
					aD = UDim2.new(aA.X.Scale, aA.X.Offset, 0, aE)
				end
				as.Size = UDim2.new(aD.X.Scale, aD.X.Offset, 0, 0)
				as.Visible = true
				local aE = l:Create(as, aC, { Size = aD })
				aw.OpenCloseTween = aE
				aE.Completed:Once(function()
					if aw.OpenCloseTween == aE then
						StopTween(aw.OpenCloseTween, true)
						aw.OpenCloseTween = nil
						if aw.AutoSizeY then
							as.AutomaticSize = Enum.AutomaticSize.Y
						end
					end
				end)
				aE:Play()
			else
				as.Size = aA
				as.Visible = true
			end
			aw.Signal = ak:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
				if typeof(am) == "function" then
					as.Position = UDim2.fromOffset(
						math.floor(ak.AbsolutePosition.X + am()[1]),
						math.floor(ak.AbsolutePosition.Y + am()[2])
					)
				else
					as.Position = UDim2.fromOffset(
						math.floor(ak.AbsolutePosition.X + am[1]),
						math.floor(ak.AbsolutePosition.Y + am[2])
					)
				end
				local aD = aw.ParentMenu ~= nil or A:IsInsideFrame(A.WindowContainer, ak)
				if not aD then
					for aE, aF in A.DraggableElements do
						if not (aF and A:IsInsideFrame(aF, ak)) then
							continue
						end
						aD = true
						break
					end
				end
				if not aD and aw.Active then
					aw:Close()
				end
			end)
		end
		function aw:Close()
			if aj ~= aw then
				return
			end
			if aw.Signal then
				aw.Signal:Disconnect()
				aw.Signal = nil
			end
			aw.Active = false
			aj = aw.ParentMenu
			aw.ParentMenu = nil
			if typeof(ao) == "function" then
				A:SafeCallback(ao, false)
			end
			if aw.OpenCloseTween then
				StopTween(aw.OpenCloseTween, true)
				aw.OpenCloseTween = nil
			end
			local ax, ay = aw.Animated()
			if ax == true then
				if aw.AutoSizeY then
					as.AutomaticSize = Enum.AutomaticSize.None
				end
				local az = as.Size
				local aA = UDim2.new(az.X.Scale, az.X.Offset, 0, 0)
				local aB = l:Create(as, ay, { Size = aA })
				aw.OpenCloseTween = aB
				aB.Completed:Once(function()
					if aw.OpenCloseTween == aB then
						StopTween(aw.OpenCloseTween, true)
						aw.OpenCloseTween = nil
						as.Visible = false
						if aw.AutoSizeY then
							as.AutomaticSize = Enum.AutomaticSize.Y
						end
					end
				end)
				aB:Play()
			else
				as.Visible = false
			end
		end
		function aw:Toggle()
			if aw.Active then
				aw:Close()
			else
				aw:Open()
			end
		end
		function aw:SetSize(ax)
			aw.Size = ax
			if typeof(ax) ~= "function" then
				as.Size = ax
			elseif aw.Active then
				as.Size = ax()
			end
		end
		function aw:Destroy()
			aw.Destroyed = true
			if aw.Connections then
				for ax, ay in aw.Connections do
					ay:Disconnect()
				end
			end
			if aw.Active then
				CloseMenus(aw)
				aw:Close()
			end
			if aw.OpenCloseTween then
				StopTween(aw.OpenCloseTween, true)
				aw.OpenCloseTween = nil
			end
			local ax = table.find(A.ContextMenus, aw)
			if ax then
				table.remove(A.ContextMenus, ax)
			end
			if as then
				as:Destroy()
			end
		end
		table.insert(A.ContextMenus, aw)
		return aw
	end
	A:GiveSignal(i.InputBegan:Connect(function(ak: InputObject)
		if A.Unloaded then
			return
		end
		if IsClickInput(ak, true) then
			local al = ak.Position
			CloseMenus(nil, function(am)
				return not (A:MouseIsOverFrame(am.Menu, al) or A:MouseIsOverFrame(am.Holder, al))
			end)
		end
	end))
	local ak = New(
		"TextLabel",
		{ BackgroundColor3 = "BackgroundColor", TextSize = 14, TextWrapped = true, Visible = false, ZIndex = 30, Parent = N }
	)
	New(
		"UIPadding",
		{
			PaddingBottom = UDim.new(0, 2),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 4),
			PaddingTop = UDim.new(0, 2),
			Parent = ak,
		}
	)
	table.insert(A.Scales, New("UIScale", { Parent = ak }))
	New("UIStroke", { Color = "OutlineColor", Parent = ak })
	table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = ak }))
	local al = 0
	local am = ""
	local an = 0
	local function UpdateTooltipSize(ao: boolean?)
		if A.Unloaded or not ak.Visible then
			return
		end
		local ap = math.max(40, (workspace.CurrentCamera.ViewportSize.X - ak.AbsolutePosition.X - 8) / A.DPIScale)
		if not ao and ak.Text == am and math.abs(ap - an) < 1 and ak.Size.X.Offset > 0 then
			return
		end
		al += 1
		local aq = al
		local ar = ak.Text
		local as, at = A:GetTextBounds(ar, ak.FontFace, ak.TextSize, ap)
		if aq ~= al or ak.Text ~= ar then
			return
		end
		am = ar
		an = ap
		ak.Size = UDim2.fromOffset(as + 8, at + 4)
	end
	ak:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
		UpdateTooltipSize(false)
	end)
	local ao
	function A:AddTooltip(ap: string, aq: string, ar: GuiObject)
		local as = { Disabled = false, Hovering = false, Signals = {} }
		local function DoHover()
			if
				ao == ar
				or A.ActiveDialog
				or (aj and not ar:IsDescendantOf(aj.Menu) and A:MouseIsOverFrame(aj.Menu, r))
				or (as.Disabled and typeof(aq) ~= "string")
				or (not as.Disabled and typeof(ap) ~= "string")
			then
				return
			end
			ao = ar
			local at = ar:FindFirstAncestorOfClass("ScreenGui")
			if at and at ~= N and A.ActiveLoading and at == A.ActiveLoading.ScreenGui then
				ak.Parent = at
			else
				ak.Parent = N
			end
			ak.Text = as.Disabled and aq or ap
			ak.Position =
				UDim2.fromOffset(r.X + (A.ShowCustomCursor and 8 or 14), r.Y + (A.ShowCustomCursor and 8 or 12))
			ak.Visible = true
			UpdateTooltipSize(true)
			while
				(A.Toggled or A.ActiveLoading)
				and not A.ActiveDialog
				and A:MouseIsOverFrame(ar, r)
				and not (aj and not ar:IsDescendantOf(aj.Menu) and A:MouseIsOverFrame(aj.Menu, r))
			do
				ak.Position =
					UDim2.fromOffset(r.X + (A.ShowCustomCursor and 8 or 14), r.Y + (A.ShowCustomCursor and 8 or 12))
				g.RenderStepped:Wait()
			end
			ak.Visible = false
			ao = nil
		end
		local function GiveSignal(at: RBXScriptConnection | RBXScriptSignal)
			local au = typeof(at)
			if at and (au == "RBXScriptConnection" or au == "RBXScriptSignal") then
				table.insert(as.Signals, at)
			end
			return at
		end
		GiveSignal(ar.MouseEnter:Connect(DoHover))
		GiveSignal(ar.MouseMoved:Connect(DoHover))
		GiveSignal(ar.MouseLeave:Connect(function()
			if ao ~= ar then
				return
			end
			ak.Visible = false
			ao = nil
		end))
		function as:Destroy()
			for at = #as.Signals, 1, -1 do
				local au = table.remove(as.Signals, at)
				if au and au.Connected then
					au:Disconnect()
				end
			end
			if ao == ar then
				if ak then
					ak.Visible = false
				end
				ao = nil
			end
		end
		table.insert(w, ak)
		return as
	end
	function A:OnUnload(ap)
		table.insert(A.UnloadSignals, ap)
	end
	local ap, aq = {}, {}
	do
		local ar = {}
		function ar:AddKeyPicker(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.KeyPicker)
			local au = self
			local av = au.TextLabel
			if au.Type == "Button" or au.Type == "SubButton" then
				assert(at.Mode == "Press", [[KeyPicker on Buttons can only be applied with the 'Press' mode.]])
				av = au.Base
			end
			local aw = {
				Connections = {},
				Text = at.Text,
				Value = at.Default,
				Modifiers = at.DefaultModifiers,
				DisplayValue = at.Default,
				Blacklisted = at.Blacklisted,
				BlacklistedModifiers = at.BlacklistedModifiers,
				Whitelisted = at.Whitelisted,
				WhitelistedModifiers = at.WhitelistedModifiers,
				Toggled = false,
				Mode = at.Mode,
				SyncToggleState = at.SyncToggleState,
				NoUI = at.NoUI == true,
				MenuVisible = at.NoUI ~= true,
				Callback = at.Callback,
				ChangedCallback = at.ChangedCallback,
				Changed = at.Changed,
				Clicked = at.Clicked,
				Type = "KeyPicker",
				Idx = as,
			}
			if aw.Mode == "Press" then
				assert(
					au.Type == "Label" or au.Type == "Button" or au.Type == "SubButton",
					[[KeyPicker with the mode 'Press' can be only applied on Labels and Buttons.]]
				)
				aw.SyncToggleState = false
				at.Modes = { "Press" }
				at.Mode = "Press"
			end
			if aw.SyncToggleState then
				at.Modes = { "Toggle", "Hold" }
				if not table.find(at.Modes, at.Mode) then
					at.Mode = "Toggle"
				end
			end
			local ax = false
			local ay = au.Type == "Button" or au.Type == "SubButton"
			local az = {
				["MB1"] = Enum.UserInputType.MouseButton1,
				["MB2"] = Enum.UserInputType.MouseButton2,
				["MB3"] = Enum.UserInputType.MouseButton3,
			}
			local aA = {
				[Enum.UserInputType.MouseButton1] = "MB1",
				[Enum.UserInputType.MouseButton2] = "MB2",
				[Enum.UserInputType.MouseButton3] = "MB3",
			}
			local aB = {
				["LAlt"] = Enum.KeyCode.LeftAlt,
				["RAlt"] = Enum.KeyCode.RightAlt,
				["LCtrl"] = Enum.KeyCode.LeftControl,
				["RCtrl"] = Enum.KeyCode.RightControl,
				["LShift"] = Enum.KeyCode.LeftShift,
				["RShift"] = Enum.KeyCode.RightShift,
				["Tab"] = Enum.KeyCode.Tab,
				["CapsLock"] = Enum.KeyCode.CapsLock,
			}
			local aC = {
				[Enum.KeyCode.LeftAlt] = "LAlt",
				[Enum.KeyCode.RightAlt] = "RAlt",
				[Enum.KeyCode.LeftControl] = "LCtrl",
				[Enum.KeyCode.RightControl] = "RCtrl",
				[Enum.KeyCode.LeftShift] = "LShift",
				[Enum.KeyCode.RightShift] = "RShift",
				[Enum.KeyCode.Tab] = "Tab",
				[Enum.KeyCode.CapsLock] = "CapsLock",
			}
			local aD = function(aD)
				return aD.UserInputType == Enum.UserInputType.Keyboard and aC[aD.KeyCode] ~= nil
			end
			local aE = function()
				local aE = {}
				for aF, aG in aB do
					if table.find(aE, aF) then
						continue
					end
					if not i:IsKeyDown(aG) then
						continue
					end
					table.insert(aE, aF)
				end
				return aE
			end
			local aF = function(aF)
				if not (typeof(aF) == "table" and GetTableSize(aF) > 0) then
					return true
				end
				local aG = aE()
				local aH = true
				for aI, aJ in aF do
					if table.find(aG, aJ) then
						continue
					end
					aH = false
					break
				end
				return aH
			end
			local aG = function(aG)
				if not aG then
					return false
				end
				if aA[aG.UserInputType] ~= nil then
					return i:IsMouseButtonPressed(aG.UserInputType) and not i:GetFocusedTextBox()
				elseif aG.UserInputType == Enum.UserInputType.Keyboard then
					return i:IsKeyDown(aG.KeyCode) and not i:GetFocusedTextBox()
				else
					return false
				end
			end
			local aH = function(aH)
				local aI = {}
				for aJ, aK in aH do
					table.insert(aI, aB[aK])
				end
				return aI
			end
			local aI = function(aI)
				if typeof(aI) ~= "table" then
					return {}
				end
				local aJ = {}
				for aK, aL in aI do
					if not aB[aL] then
						continue
					end
					table.insert(aJ, aL)
				end
				return aJ
			end
			aw.Modifiers = aI(aw.Modifiers)
			local aJ = true
			local aK = nil
			local aL = 85
			local aM
			local aN
			local aO
			local aP = function(aP)
				if aP ~= Enum.PlaybackState.Completed then
					return
				end
				task.wait(1.5)
				if aO then
					aO:Play()
				end
			end
			local aQ = function(aQ)
				if aQ ~= Enum.PlaybackState.Completed then
					return
				end
				task.wait(1.5)
				if aN then
					aN:Play()
				end
			end
			local aR, aS
			local aT = function()
				if aR then
					aR:Disconnect()
					aR = nil
				end
				if aS then
					aS:Disconnect()
					aS = nil
				end
				if aN then
					StopTween(aN, true)
					aN = nil
				end
				if aO then
					StopTween(aO, true)
					aO = nil
				end
				g.RenderStepped:Wait()
			end
			local aU = New(
				"TextButton",
				{
					BackgroundColor3 = "MainColor",
					Size = UDim2.fromOffset(21, 21),
					Text = (ay and aJ) and "" or aw.Value,
					TextSize = 14,
					TextTransparency = 0.4,
					Parent = av,
				}
			)
			if ay and aJ then
				aU.ClipsDescendants = true
				aM = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 1, 0),
						Position = UDim2.new(0, 0, 0, 0),
						Text = aw.Value,
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Center,
						Parent = aU,
					}
				)
			end
			New("UIStroke", { Color = "OutlineColor", Parent = aU })
			local aV = New(
				"UICorner",
				{
					TopLeftRadius = UDim.new(0, A.CornerRadius / 2),
					TopRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
					Parent = aU,
				}
			)
			table.insert(A.SpecificCorners, aV)
			local aW = nil
			local function ApplyPickerTextTransparency(aX: number)
				StopTween(aW)
				aW = nil
				aU.TextTransparency = aX
				if aM then
					aM.TextTransparency = aX
				end
			end
			local function TweenPickerTextTransparency(aX: number)
				StopTween(aW)
				aW = l:Create(aU, A.TweenInfo, { TextTransparency = aX })
				aW:Play()
				if aM then
					l:Create(aM, A.TweenInfo, { TextTransparency = aX }):Play()
				end
			end
			table.insert(
				aw.Connections,
				aU.MouseEnter:Connect(function()
					if au.Disabled then
						return
					end
					TweenPickerTextTransparency(0)
				end)
			)
			table.insert(
				aw.Connections,
				aU.MouseLeave:Connect(function()
					if au.Disabled then
						return
					end
					TweenPickerTextTransparency(0.4)
				end)
			)
			if ay then
				local aX =
					New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 21), Parent = av.Parent })
				New(
					"UIListLayout",
					{ FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), Parent = aX }
				)
				New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill, Parent = av })
				av.Parent = aX
				aU.Parent = aX
				aU.Size = UDim2.new(0, 18, 1, 0)
			end
			local aX = { Normal = aw.Mode ~= "Toggle" }
			do
				local aY = New("TextButton", {
					BackgroundColor3 = "MainColor",
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 16),
					Text = "",
					Visible = not at.NoUI,
					Parent = A.KeybindContainer,
				})
				table.insert(
					A.Corners,
					New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aY })
				)
				local aZ = New("UIStroke", { Color = "OutlineColor", Enabled = false, Parent = aY })
				local a_ = New("UIPadding", { Parent = aY })
				local a0 = New(
					"TextLabel",
					{
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(0, 1),
						Text = "",
						TextSize = 14,
						TextTransparency = 0.5,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = aY,
					}
				)
				local a1 = New(
					"Frame",
					{
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundColor3 = "MainColor",
						Position = UDim2.fromScale(0, 0.5),
						Size = UDim2.fromOffset(14, 14),
						SizeConstraint = Enum.SizeConstraint.RelativeYY,
						Parent = aY,
					}
				)
				table.insert(
					A.Corners,
					New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = a1 })
				)
				New("UIStroke", { Color = "OutlineColor", Parent = a1 })
				local a2 = A:CreateIcon(
					X,
					{
						ImageColor3 = "FontColor",
						ImageTransparency = 1,
						Position = UDim2.fromOffset(2, 2),
						Size = UDim2.new(1, -4, 1, -4),
						Parent = a1,
					}
				)
				function aX:Display(a3)
					if aw.Mode == "Press" then
						a0.TextTransparency = 0.4
						SetIconProperties(a2, { ImageTransparency = 1 })
						return
					end
					a0.TextTransparency = a3 and 0 or 0.5
					SetIconProperties(a2, { ImageTransparency = a3 and 0 or 1 })
				end
				function aX:SetText(a3)
					a0.Text = a3
				end
				function aX:SetVisibility(a3)
					aY.Visible = a3
				end
				function aX:SetNormal(a3)
					aX.Normal = a3
					local a4 = aw.Mode == "Press"
					aY.Active = not a3 or a4
					a1.Visible = not a3
					aZ.Enabled = a4
					aY.BackgroundTransparency = a4 and 0 or 1
					aY.AutomaticSize = a4 and Enum.AutomaticSize.X or Enum.AutomaticSize.None
					aY.Size = a4 and UDim2.fromOffset(0, 20) or UDim2.new(1, 0, 0, 16)
					a_.PaddingLeft = UDim.new(0, a4 and 8 or 0)
					a_.PaddingRight = UDim.new(0, a4 and 8 or 0)
					a0.AutomaticSize = Enum.AutomaticSize.X
					a0.Size = UDim2.fromScale(0, 1)
					a0.TextXAlignment = Enum.TextXAlignment.Left
					a0.Position = (not a4 and not a3) and UDim2.fromOffset(22, 0) or UDim2.fromOffset(0, 0)
				end
				aw.DoClick = function(...) end
				table.insert(
					aw.Connections,
					aY.MouseButton1Click:Connect(function()
						if aw.Mode == "Press" then
							aw:DoClick()
							return
						end
						if aX.Normal then
							return
						end
						aw.Toggled = not aw.Toggled
						aw:DoClick()
						aw:Update()
					end)
				)
				table.insert(
					aw.Connections,
					aY.MouseEnter:Connect(function()
						if aw.Mode == "Press" and not au.Disabled then
							a0.TextTransparency = 0
						end
					end)
				)
				table.insert(
					aw.Connections,
					aY.MouseLeave:Connect(function()
						if aw.Mode == "Press" then
							a0.TextTransparency = 0.4
						end
					end)
				)
				aX.Holder = aY
				aX.Label = a0
				aX.Checkbox = a1
				aX.Loaded = true
				table.insert(A.KeybindToggles, aX)
			end
			local aY = {}
			local aZ = {}
			local a_ = GetTableSize(at.Modes) + 1
			local a0 = if a_ == 1 then "no_left" else "no_top_left"
			local a1
			a1 = A:AddContextMenu(
				aU,
				UDim2.fromOffset(62, 0),
				function()
					return { aU.AbsoluteSize.X + 1.5, 0.5 }
				end,
				1,
				function(a2: boolean)
					local a3 = UDim.new(0, A.CornerRadius / 2)
					local a4 = UDim.new(0, 0)
					aV.TopLeftRadius = a3
					aV.BottomLeftRadius = a3
					aV.TopRightRadius = a2 and a4 or a3
					aV.BottomRightRadius = a2 and a4 or a3
					local a5 = a1 and a1.Corner
					if a5 then
						if a0 == "no_left" then
							a5.TopLeftRadius = a4
							a5.BottomLeftRadius = a4
							a5.TopRightRadius = a3
							a5.BottomRightRadius = a3
						else
							a5.TopLeftRadius = a4
							a5.TopRightRadius = a3
							a5.BottomRightRadius = a3
							a5.BottomLeftRadius = a3
						end
					end
					for a6, a7 in aZ do
						local a8 = a7.Corner
						if a7.Style == "single" then
							a8.TopLeftRadius = a4
							a8.BottomLeftRadius = a4
							a8.TopRightRadius = a3
							a8.BottomRightRadius = a3
						elseif a7.Style == "first" then
							a8.TopLeftRadius = a4
							a8.TopRightRadius = a3
							a8.BottomLeftRadius = a4
							a8.BottomRightRadius = a4
						elseif a7.Style == "last" then
							a8.TopLeftRadius = a4
							a8.TopRightRadius = a4
							a8.BottomLeftRadius = a3
							a8.BottomRightRadius = a3
						end
					end
				end,
				false,
				a0,
				"KeyPicker"
			)
			aw.Menu = a1
			for a2, a3 in at.Modes do
				local a4 = {}
				local a5 = New(
					"TextButton",
					{
						BackgroundColor3 = "MainColor",
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, ay and 21 or (a_ == 1 and 18 or 19)),
						Text = a3,
						TextSize = 14,
						TextTransparency = 0.5,
						Parent = a1.Menu,
					}
				)
				if a2 == 1 and a_ == 1 then
					local a6 = New(
						"UICorner",
						{
							TopLeftRadius = UDim.new(0, 0),
							TopRightRadius = UDim.new(0, A.CornerRadius / 2),
							BottomLeftRadius = UDim.new(0, 0),
							BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
							Parent = a5,
						}
					)
					table.insert(A.SpecificCorners, a6)
					table.insert(aZ, { Corner = a6, Style = "single" })
				elseif a2 == 1 then
					local a6 = New(
						"UICorner",
						{
							TopLeftRadius = UDim.new(0, 0),
							TopRightRadius = UDim.new(0, A.CornerRadius / 2),
							BottomLeftRadius = UDim.new(0, 0),
							BottomRightRadius = UDim.new(0, 0),
							Parent = a5,
						}
					)
					table.insert(A.SpecificCorners, a6)
					table.insert(aZ, { Corner = a6, Style = "first" })
				elseif a2 == a_ then
					local a6 = New(
						"UICorner",
						{
							TopLeftRadius = UDim.new(0, 0),
							TopRightRadius = UDim.new(0, 0),
							BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
							BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
							Parent = a5,
						}
					)
					table.insert(A.SpecificCorners, a6)
					table.insert(aZ, {
						Corner = a6,
						Style = "last",
					})
				end
				function a4:Select()
					for a6, a7 in aY do
						a7:Deselect()
					end
					aw.Mode = a3
					a5.BackgroundTransparency = 0
					a5.TextTransparency = 0
					a1:Close()
					if aw.Update then
						aw:Update()
					end
				end
				function a4:Deselect()
					aw.Mode = nil
					a5.BackgroundTransparency = 1
					a5.TextTransparency = 0.5
				end
				table.insert(
					aw.Connections,
					a5.MouseButton1Click:Connect(function()
						a4:Select()
					end)
				)
				table.insert(
					aw.Connections,
					a5.MouseEnter:Connect(function()
						if aw.Mode == a3 then
							return
						end
						l:Create(a5, A.TweenInfo, { BackgroundTransparency = 0.7, TextTransparency = 0.1 }):Play()
					end)
				)
				table.insert(
					aw.Connections,
					a5.MouseLeave:Connect(function()
						if aw.Mode == a3 then
							return
						end
						l:Create(a5, A.TweenInfo, { BackgroundTransparency = 1, TextTransparency = 0.5 }):Play()
					end)
				)
				if aw.Mode == a3 then
					a4:Select()
				end
				aY[a3] = a4
			end
			do
				local a2 = New(
					"TextButton",
					{
						BackgroundColor3 = "MainColor",
						BackgroundTransparency = 1,
						LayoutOrder = a_,
						Size = UDim2.new(1, 0, 0, ay and 21 or 19),
						Text = "Remove",
						TextSize = 14,
						TextTransparency = 0.5,
						Parent = a1.Menu,
					}
				)
				local a3 = New(
					"UICorner",
					{
						TopLeftRadius = UDim.new(0, 0),
						TopRightRadius = UDim.new(0, 0),
						BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
						BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
						Parent = a2,
					}
				)
				table.insert(A.SpecificCorners, a3)
				table.insert(aZ, {
					Corner = a3,
					Style = "last",
				})
				table.insert(
					aw.Connections,
					a2.MouseButton1Click:Connect(function()
						a1:Close()
						aw:SetValue({ "None", aw.Mode, {} })
					end)
				)
				table.insert(
					aw.Connections,
					a2.MouseEnter:Connect(function()
						l:Create(a2, A.TweenInfo, {
							BackgroundTransparency = 0.7,
							TextTransparency = 0.1,
						}):Play()
					end)
				)
				table.insert(
					aw.Connections,
					a2.MouseLeave:Connect(function()
						l:Create(a2, A.TweenInfo, {
							BackgroundTransparency = 1,
							TextTransparency = 0.5,
						}):Play()
					end)
				)
			end
			local a2 = function(a2, a3: boolean?)
				ax = a2
				A.IsPicking = a2
				if au then
					au.AnyKeyPickerPicking = ax
				end
				if ay then
					av.Visible = not ax
					aK = nil
					g.RenderStepped:Wait()
				end
				if a3 ~= true then
					(aw :: any):Update()
				end
			end
			function aw:Display(a3)
				if A.Unloaded then
					return
				end
				local a4 = a3 or aw.DisplayValue
				if ay and aJ then
					local a5, a6 = A:GetTextBounds(a4, aU.FontFace, aU.TextSize, 10000)
					local a7 = a5 + 9
					local a8 = aK ~= a4
					local a9
					aM.Text = a4
					aK = a4
					if ax then
						aU.Size = UDim2.new(1, 0, 1, 0)
						g.RenderStepped:Wait()
						a9 = aU.AbsoluteSize.X
						if a9 <= 0 then
							a9 = aL
						end
					else
						a9 = math.min(a7, aL)
						aU.Size = UDim2.new(0, a9, 1, 0)
					end
					if a7 > a9 then
						aM.TextXAlignment = Enum.TextXAlignment.Left
						aM.Size = UDim2.new(0, a7, 1, 0)
						local ba = a7 - a9 - 4.5
						if ba > 0 then
							if a8 or not aN then
								aM.Position = UDim2.fromOffset(4.5, 0)
								aT()
								local bb = math.max(ba / 25, 0.35)
								local bc = TweenInfo.new(bb, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
								aN = l:Create(aM, bc, { Position = UDim2.fromOffset(-ba, 0) })
								aO = l:Create(aM, bc, { Position = UDim2.fromOffset(4.5, 0) })
								aN:Play()
								if aR then
									aR:Disconnect()
								end
								if aS then
									aS:Disconnect()
								end
								aR = aN.Completed:Connect(aP)
								aS = aO.Completed:Connect(aQ)
							end
						else
							aT()
							aM.TextXAlignment = Enum.TextXAlignment.Center
							aM.Size = UDim2.new(1, 0, 1, 0)
							aM.Position = UDim2.new(0, 0, 0, 0)
						end
					else
						aT()
						aM.TextXAlignment = Enum.TextXAlignment.Center
						aM.Size = UDim2.new(1, 0, 1, 0)
						aM.Position = UDim2.new(0, 0, 0, 0)
					end
				else
					local a5, a6 = A:GetTextBounds(a4, aU.FontFace, aU.TextSize, av.AbsoluteSize.X / A.DPIScale)
					aU.Text = a4
					aU.Size = ay and UDim2.new(0, a5 + 9, 1, 0) or UDim2.fromOffset(a5 + 9, 21)
				end
			end
			function aw:Update()
				local a3 = au.Disabled == true
				if a3 and ax then
					a2(false, true)
				end
				aw:Display()
				aU.Active = not a3
				ApplyPickerTextTransparency(a3 and 0.8 or 0.4)
				if a3 then
					if a1.Active then
						a1:Close()
					end
				end
				if aw.Mode == "Toggle" and au.Type == "Toggle" and au.Disabled then
					aX:SetVisibility(false)
					return
				end
				local a4 = aw:GetState()
				local a5 = A.ShowToggleFrameInKeybinds and aw.Mode == "Toggle"
				if aw.SyncToggleState and au.Value ~= a4 then
					au:SetValue(a4)
					a4 = aw:GetState()
				end
				if at.NoUI then
					return
				end
				if aX.Loaded then
					if a5 then
						aX:SetNormal(false)
					else
						aX:SetNormal(true)
					end
					aX:SetText(("[%s] %s (%s)"):format(aw.DisplayValue, aw.Text, aw.Mode))
					aX:SetVisibility(aw.MenuVisible ~= false)
					aX:Display(a4)
				end
			end
			function aw:GetState()
				if aw.Mode == "Always" then
					return true
				elseif aw.Mode == "Hold" then
					local a3 = aw.Value
					if a3 == "None" then
						return false
					end
					if not aF(aw.Modifiers) then
						return false
					end
					if ax then
						return false
					end
					if az[a3] ~= nil then
						if A.Toggled then
							return false
						end
						return i:IsMouseButtonPressed(az[a3]) and not i:GetFocusedTextBox()
					else
						return i:IsKeyDown(Enum.KeyCode[a3] :: any) and not i:GetFocusedTextBox()
					end
				else
					return aw.Toggled
				end
			end
			function aw:OnChanged(a3)
				aw.Changed = a3
			end
			function aw:OnClick(a3)
				aw.Clicked = a3
			end
			function aw:DoClick()
				if ax or au.Disabled then
					return
				end
				if aw.Mode == "Press" then
					if aw.Toggled and at.WaitForCallback == true then
						return
					end
					aw.Toggled = true
				end
				A:SafeCallback(aw.Callback, aw.Toggled)
				A:SafeCallback(aw.Clicked, aw.Toggled)
				if ay then
					A:SafeCallback(au.Func, aw.Toggled)
				end
				if A.ToggleKeybind == aw and A.Toggle then
					A:Toggle()
				end
				if aw.Mode == "Press" then
					aw.Toggled = false
				end
			end
			function aw:RunChanged(a3, a4)
				if au.Disabled then
					return
				end
				if a3 == nil or a4 == nil then
					a3, a4 = pcall(function()
						if aw.Value == "None" then
							return nil
						end
						if az[aw.Value] == nil then
							return Enum.KeyCode[aw.Value]
						end
						return az[aw.Value]
					end)
				end
				local a5 = aH(aw.Modifiers)
				A:SafeCallback(aw.ChangedCallback, a4, a5)
				A:SafeCallback(aw.Changed, a4, a5)
			end
			function aw:SetValue(a3)
				local a4, a5, a6 = a3[1], a3[2], a3[3]
				local a7, a8 = pcall(function()
					if a4 == "None" then
						a4 = nil
						return nil
					end
					if az[a4] == nil then
						return Enum.KeyCode[a4]
					end
					return az[a4]
				end)
				if a4 == nil then
					aw.Value = "None"
				elseif a7 then
					aw.Value = a4
				else
					aw.Value = "Unknown"
				end
				aw.Modifiers = aI(if typeof(a6) == "table" then a6 else aw.Modifiers)
				aw.DisplayValue = if GetTableSize(aw.Modifiers) > 0
					then (table.concat(aw.Modifiers, " + ") .. " + " .. aw.Value)
					else aw.Value
				if aY[a5] then
					aY[a5]:Select()
				end
				aw:Update()
				aw:RunChanged(a7, a8)
			end
			function aw:SetText(a3)
				aw.Text = a3
				aX:SetText(a3)
				aw:Update()
				local a4 = A.KeybindMenu
				if a4 and a4.SettingsOpen then
					a4:RefreshSettings()
				end
			end
			function aw:SetMenuVisibility(a3: boolean)
				assert(typeof(a3) == "boolean", "Visible must be a boolean")
				aw.MenuVisible = a3
				aw:Update()
				local a4 = A.KeybindMenu
				if a4 and a4.SettingsOpen then
					a4:RefreshSettings()
				end
			end
			table.insert(
				aw.Connections,
				aU.MouseButton1Click:Connect(function()
					if ax or A.IsPicking or au.Disabled then
						return
					end
					a2(true)
					if ay and aJ then
						aw:Display("...")
					else
						aU.Text = "..."
						aU.Size = ay and UDim2.new(0, 29, 1, 0) or UDim2.fromOffset(29, 21)
					end
					local a3 = {}
					local a4 = nil
					local a5 = function(a5)
						if a5.KeyCode == Enum.KeyCode.Escape then
							return true
						end
						local a6 = aD(a5)
						local a7
						if aA[a5.UserInputType] ~= nil then
							a7 = aA[a5.UserInputType]
						elseif a5.UserInputType == Enum.UserInputType.Keyboard then
							if a6 then
								a7 = aC[a5.KeyCode]
							else
								a7 = a5.KeyCode.Name
							end
						end
						if a7 then
							if a6 then
								if
									aw.WhitelistedModifiers
									and #aw.WhitelistedModifiers > 0
									and not table.find(aw.WhitelistedModifiers, a7)
								then
									return false
								end
								if aw.BlacklistedModifiers and table.find(aw.BlacklistedModifiers, a7) then
									return false
								end
							else
								if aw.Whitelisted and #aw.Whitelisted > 0 and not table.find(aw.Whitelisted, a7) then
									return false
								end
								if aw.Blacklisted and table.find(aw.Blacklisted, a7) then
									return false
								end
							end
						end
						return true
					end
					while true do
						local a6 = i.InputBegan:Wait()
						if i:GetFocusedTextBox() ~= nil then
							a2(false)
							return
						end
						if a5(a6) then
							a4 = a6
							break
						end
					end
					while aD(a4) do
						if a4.KeyCode == Enum.KeyCode.Escape then
							break
						end
						local a6 = aC[a4.KeyCode]
						if a6 then
							local a7 = if #a3 > 0
								then table.concat(a3, " + ") .. " + " .. a6 .. " + ..."
								else a6 .. " + ..."
							aw:Display(a7)
						end
						local a7 = nil
						local a8 = false
						local a9
						local ba
						a9 = i.InputBegan:Connect(function(bb)
							if i:GetFocusedTextBox() ~= nil then
								return
							end
							if a5(bb) then
								a7 = bb
							end
						end)
						ba = i.InputEnded:Connect(function(bb)
							if bb.KeyCode == a4.KeyCode then
								a8 = true
							end
						end)
						repeat
							task.wait()
						until a8 or a7 or i:GetFocusedTextBox() ~= nil or A.Unloaded
						if a9 then
							a9:Disconnect()
						end
						if ba then
							ba:Disconnect()
						end
						if i:GetFocusedTextBox() ~= nil or A.Unloaded then
							a2(false)
							return
						end
						if a8 then
							break
						elseif a7 then
							local bb = aC[a4.KeyCode]
							if bb and not table.find(a3, bb) then
								a3[#a3 + 1] = bb
							end
							a4 = a7
							if a4.KeyCode == Enum.KeyCode.Escape then
								break
							end
						end
					end
					local a6 = "Unknown"
					if aA[a4.UserInputType] ~= nil then
						a6 = aA[a4.UserInputType]
					elseif a4.UserInputType == Enum.UserInputType.Keyboard then
						a6 = a4.KeyCode == Enum.KeyCode.Escape and "None" or a4.KeyCode.Name
					end
					a3 = if a4.KeyCode == Enum.KeyCode.Escape or a6 == "Unknown" then {} else a3
					aw.Toggled = if au.Type == "Toggle" then au.Value else false
					aw:SetValue({ a6, aw.Mode, a3 })
					repeat
						task.wait()
					until not aG(a4) or i:GetFocusedTextBox()
					a2(false)
				end)
			)
			table.insert(
				aw.Connections,
				aU.MouseButton2Click:Connect(function()
					if au.Disabled then
						return
					end
					a1:Toggle()
				end)
			)
			table.insert(
				aw.Connections,
				i.InputBegan:Connect(function(a3: InputObject)
					if A.Unloaded then
						return
					end
					local a4 = IsMouseClickInput(a3)
					if
						au.Disabled
						or aw.Mode == "Always"
						or aw.Value == "Unknown"
						or aw.Value == "None"
						or ax
						or A.IsPicking
						or i:GetFocusedTextBox()
						or (a4 and A.Toggled)
					then
						return
					end
					local a5 = aw.Value
					local a6 = aF(aw.Modifiers)
					local a7 = false
					if
						a5
						and a6 == true
						and (
							aA[a3.UserInputType] == a5
							or (a3.UserInputType == Enum.UserInputType.Keyboard and a3.KeyCode.Name == a5)
						)
					then
						a7 = true
					end
					if a7 then
						if aw.Mode == "Toggle" then
							aw.Toggled = not aw.Toggled
							aw:DoClick()
						elseif aw.Mode == "Press" then
							aw:DoClick()
						elseif aw.Mode == "Hold" then
							InputChanged = a3.Changed:Connect(function()
								if aw:GetState() then
									return
								end
								aw:Update()
								if InputChanged and InputChanged.Connected then
									InputChanged:Disconnect()
									InputChanged = nil
								end
							end)
						end
						aw:Update()
					end
				end)
			)
			aw:Update()
			if not au.Addons then
				au.Addons = {}
			end
			table.insert(au.Addons, aw)
			aw.Default = aw.Value
			aw.DefaultModifiers = table.clone(aw.Modifiers or {})
			function aw:Destroy()
				aw.Destroyed = true
				if aR then
					aR:Disconnect()
					aR = nil
				end
				if aS then
					aS:Disconnect()
					aS = nil
				end
				if aw.Connections then
					for a3, a4 in aw.Connections do
						a4:Disconnect()
					end
				end
				if aX and aX.Loaded then
					if aX.Holder then
						aX.Holder:Destroy()
					end
					local a3 = table.find(A.KeybindToggles, aX)
					if a3 then
						table.remove(A.KeybindToggles, a3)
					end
				end
				if a1 then
					a1:Destroy()
				end
				if ay and aJ then
					if aN then
						aN:Destroy()
					end
					if aO then
						aO:Destroy()
					end
				end
				if aU then
					aU:Destroy()
				end
				if au and au.Addons then
					local a3 = table.find(au.Addons, aw)
					if a3 then
						table.remove(au.Addons, a3)
					end
				end
				v[as] = nil
				local a3 = A.KeybindMenu
				if a3 and a3.SettingsOpen then
					a3:RefreshSettings()
				end
			end
			v[as] = aw
			local a3 = A.KeybindMenu
			if a3 and a3.SettingsOpen then
				a3:RefreshSettings()
			end
			return self
		end
		local as = {}
		for at = 0, 1, 0.1 do
			table.insert(as, ColorSequenceKeypoint.new(at, Color3.fromHSV(at, 1, 1)))
		end
		function ar:AddColorPicker(at, au)
			if self.Destroyed then
				return nil
			end
			au = A:Validate(au, B.ColorPicker)
			local av = self
			local aw = av.TextLabel
			local ax = {
				Connections = {},
				Destroyed = false,
				Value = au.Default,
				Transparency = au.Transparency or 0,
				Title = au.Title,
				Callback = au.Callback,
				Changed = au.Changed,
				Type = "ColorPicker",
			}
			ax.Hue, ax.Sat, ax.Vib = ax.Value:ToHSV()
			local ay = New(
				"TextButton",
				{ BackgroundColor3 = ax.Value, Size = UDim2.fromOffset(21, 21), Text = "", Parent = aw }
			)
			local az = New("UIStroke", {
				Color = A:GetDarkerColor(ax.Value),
				Parent = ay,
			})
			local aA = New("UICorner", {
				TopLeftRadius = UDim.new(0, A.CornerRadius / 2),
				TopRightRadius = UDim.new(0, A.CornerRadius / 2),
				BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
				BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
				Parent = ay,
			})
			table.insert(A.SpecificCorners, aA)
			local aB = New(
				"ImageLabel",
				{
					Image = y.GetAsset("TransparencyTexture"),
					ImageTransparency = (1 - ax.Transparency),
					ScaleType = Enum.ScaleType.Tile,
					Position = UDim2.new(0, -1, 0, -1),
					Size = UDim2.new(1, 2, 1, 2),
					TileSize = UDim2.fromOffset(9, 9),
					Parent = ay,
				}
			)
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aB }))
			local aC = A.IsMobile and 140 or 200
			local aD = 16
			local aE = aC + aD + 6 + 12
			if au.Transparency then
				aE += aD + 6
			end
			local aF
			local aG
			aF = A:AddContextMenu(
				ay,
				UDim2.fromOffset(aE, 0),
				function()
					return { 0.5, ay.AbsoluteSize.Y + 1.5 }
				end,
				1,
				function(aH: boolean)
					local aI = UDim.new(0, A.CornerRadius / 2)
					local aJ = UDim.new(0, 0)
					aA.TopLeftRadius = aI
					aA.TopRightRadius = aI
					aA.BottomRightRadius = aH and aJ or aI
					aA.BottomLeftRadius = aH and aJ or aI
					local aK = aF and aF.Corner
					if aK then
						aK.TopLeftRadius = aJ
						aK.TopRightRadius = aI
						aK.BottomRightRadius = aI
						aK.BottomLeftRadius = aI
					end
					if aG then
						aG.TopLeftRadius = aJ
						aG.TopRightRadius = aJ
						aG.BottomLeftRadius = aI
						aG.BottomRightRadius = aI
					end
				end,
				false,
				"no_top_left"
			)
			aF.List.Padding = UDim.new(0, 0)
			ax.ColorMenu = aF
			local aH = New(
				"Frame",
				{
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 0),
					Parent = aF.Menu,
				}
			)
			New("UIListLayout", { Padding = UDim.new(0, 8), Parent = aH })
			New("UIPadding", {
				PaddingBottom = UDim.new(0, 6),
				PaddingLeft = UDim.new(0, 6),
				PaddingRight = UDim.new(0, 6),
				PaddingTop = UDim.new(0, 6),
				Parent = aH,
			})
			local aI = A.IsMobile and 30 or 22
			local aJ = New("Frame", {
				BackgroundColor3 = function()
					return A:GetBetterColor(A.Scheme.BackgroundColor, 4)
				end,
				Size = UDim2.new(1, 0, 0, aI),
				Parent = aF.Menu,
			})
			aG = New(
				"UICorner",
				{
					TopLeftRadius = UDim.new(0, 0),
					TopRightRadius = UDim.new(0, 0),
					BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
					BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
					Parent = aJ,
				}
			)
			table.insert(A.SpecificCorners, aG)
			A:MakeLine(aJ, { Position = UDim2.fromScale(0, 0), Size = UDim2.new(1, 0, 0, 1) })
			local aK = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = aJ })
			New(
				"UIPadding",
				{ PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, au.Resizable and (aI + 4) or 6), Parent = aK }
			)
			local aL = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = "",
					TextSize = 14,
					TextTransparency = 0.5,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Center,
					Parent = aK,
				}
			)
			local function RefreshFooterInfo()
				aL.Text = string.format(
					"#%s \u{e2}\u{20ac}\u{a2} %d, %d, %d",
					ax.Value:ToHex(),
					math.floor(ax.Value.R * 255),
					math.floor(ax.Value.G * 255),
					math.floor(ax.Value.B * 255)
				)
			end
			RefreshFooterInfo()
			if typeof(ax.Title) == "string" then
				New("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 8),
					Text = ax.Title,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = aH,
				})
			end
			local aM = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, aC),
				Parent = aH,
			})
			New(
				"UIListLayout",
				{ FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), Parent = aM }
			)
			local aN = New(
				"ImageButton",
				{ BackgroundColor3 = ax.Value, Image = y.GetAsset("SaturationMap"), Size = UDim2.fromOffset(aC, aC), Parent = aM }
			)
			local aO = New("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = "WhiteColor",
				Size = UDim2.fromOffset(6, 6),
				Parent = aN,
			})
			New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = aO })
			New("UIStroke", { Color = "DarkColor", Parent = aO })
			local aP = New("TextButton", { Size = UDim2.fromOffset(aD, aC), Text = "", Parent = aM })
			New("UIGradient", { Color = ColorSequence.new(as), Rotation = 90, Parent = aP })
			local aQ = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = "WhiteColor",
					BorderColor3 = "DarkColor",
					BorderSizePixel = 1,
					Position = UDim2.fromScale(0.5, ax.Hue),
					Size = UDim2.new(1, 2, 0, 1),
					Parent = aP,
				}
			)
			local aR, aS, aT
			if au.Transparency then
				aR = New(
					"ImageButton",
					{
						Image = y.GetAsset("TransparencyTexture"),
						ScaleType = Enum.ScaleType.Tile,
						Size = UDim2.fromOffset(aD, aC),
						TileSize = UDim2.fromOffset(8, 8),
						Parent = aM,
					}
				)
				aS = New("Frame", { BackgroundColor3 = ax.Value, Size = UDim2.fromScale(1, 1), Parent = aR })
				New(
					"UIGradient",
					{
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0),
							NumberSequenceKeypoint.new(1, 1),
						}),
						Parent = aS,
					}
				)
				aT = New(
					"Frame",
					{
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundColor3 = "WhiteColor",
						BorderColor3 = "DarkColor",
						BorderSizePixel = 1,
						Position = UDim2.fromScale(0.5, ax.Transparency),
						Size = UDim2.new(1, 2, 0, 1),
						Parent = aR,
					}
				)
			end
			local aU
			if au.Resizable then
				local aV = 200
				local aW = aD
				local aX = 6
				local aY = 140
				ax.MapWidth = aC
				ax.MapHeight = aC
				local function GetBarWidth(aZ)
					return math.clamp(math.floor((aZ / aV) * aW + 0.5), 12, 24)
				end
				local function GetContentWidth(aZ)
					local a_ = GetBarWidth(aZ)
					local a0 = aZ + a_ + aX
					if au.Transparency then
						a0 += (a_ + aX)
					end
					return a0 + 12
				end
				local aZ = 6 + 6 + 8 + 20 + 8 + 20 + aI
				if typeof(ax.Title) == "string" then
					aZ += 8 + 8
				end
				local function ClampToViewport(a_, a0)
					local a1 = workspace.CurrentCamera
					if not a1 then
						return a_, a0
					end
					local a2 = a1.ViewportSize
					local a3 = 12
					local a4 = a2.X - aF.Menu.AbsolutePosition.X - a3
					local a5 = a2.Y - aF.Menu.AbsolutePosition.Y - a3 - aZ
					while a_ > aY and GetContentWidth(a_) > a4 do
						a_ -= 4
					end
					if a0 > a5 then
						a0 = math.max(aY, math.floor(a5))
					end
					return a_, a0
				end
				local function UpdateColorMenuSize(a_, a0)
					a_ = math.max(aY, math.floor(a_ + 0.5))
					a0 = math.max(aY, math.floor(a0 + 0.5))
					a_, a0 = ClampToViewport(a_, a0)
					if a_ == ax.MapWidth and a0 == ax.MapHeight then
						return
					end
					local a1 = GetBarWidth(a_)
					local a2 = math.clamp(math.floor((math.min(a_, a0) / aV) * 6 + 0.5), 4, 10)
					aM.Size = UDim2.new(1, 0, 0, a0)
					aN.Size = UDim2.fromOffset(a_, a0)
					aO.Size = UDim2.fromOffset(a2, a2)
					aP.Size = UDim2.new(0, a1, 0, a0)
					if aR then
						aR.Size = UDim2.new(0, a1, 0, a0)
					end
					ax.MapWidth = a_
					ax.MapHeight = a0
					aF:SetSize(UDim2.new(0, GetContentWidth(a_), 0, 0))
				end
				aU = New("TextButton", {
					AnchorPoint = Vector2.new(1, 0),
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -A.CornerRadius / 4, 0, 0),
					Size = UDim2.fromScale(1, 1),
					SizeConstraint = Enum.SizeConstraint.RelativeYY,
					Text = "",
					Parent = aJ,
				})
				A:CreateIcon(
					Z,
					{
						ImageColor3 = "FontColor",
						ImageTransparency = 0.5,
						Position = UDim2.fromOffset(2, 2),
						Size = UDim2.new(1, -4, 1, -4),
						Parent = aU,
					}
				)
				table.insert(
					ax.Connections,
					aU.InputBegan:Connect(function(a_: InputObject)
						A.CantDragForced = true
						local a0 = Vector2.new(r.X, r.Y)
						local a1 = ax.MapWidth
						local a2 = ax.MapHeight
						while IsDragInput(a_) and not ax.Destroyed do
							local a3 = Vector2.new(r.X, r.Y) - a0
							UpdateColorMenuSize(a1 + a3.X, a2 + a3.Y)
							g.RenderStepped:Wait()
						end
						A.CantDragForced = false
					end)
				)
			end
			local aV = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 20),
				Parent = aH,
			})
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = UDim.new(0, 8),
					Parent = aV,
				}
			)
			local aW = New(
				"TextBox",
				{
					BackgroundColor3 = "MainColor",
					ClearTextOnFocus = false,
					Size = UDim2.fromScale(1, 1),
					Text = "#??????",
					TextSize = 14,
					Parent = aV,
				}
			)
			local aX = New("UIStroke", { Color = "OutlineColor", Parent = aW })
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aW }))
			local aY = New(
				"TextBox",
				{
					BackgroundColor3 = "MainColor",
					ClearTextOnFocus = false,
					Size = UDim2.fromScale(1, 1),
					Text = "?, ?, ?",
					TextSize = 14,
					Parent = aV,
				}
			)
			local aZ = New("UIStroke", { Color = "OutlineColor", Parent = aY })
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aY }))
			local a_
			a_ = A:AddContextMenu(
				ay,
				UDim2.fromOffset(93, 0),
				function()
					return { ay.AbsoluteSize.X + 1.5, 0.5 }
				end,
				1,
				function(a0: boolean)
					local a1 = UDim.new(0, A.CornerRadius / 2)
					local a2 = UDim.new(0, 0)
					aA.TopLeftRadius = a1
					aA.BottomLeftRadius = a1
					aA.TopRightRadius = a0 and a2 or a1
					aA.BottomRightRadius = a0 and a2 or a1
					local a3 = a_ and a_.Corner
					if a3 then
						a3.TopLeftRadius = a2
						a3.TopRightRadius = a1
						a3.BottomRightRadius = a1
						a3.BottomLeftRadius = a1
					end
				end,
				false,
				"no_top_left"
			)
			ax.ContextMenu = a_
			a_.List.Padding = UDim.new(0, 6)
			do
				local function CreateButton(a0, a1)
					local a2 = New(
						"TextButton",
						{
							BackgroundColor3 = "MainColor",
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 21),
							Text = a0,
							TextSize = 14,
							Parent = a_.Menu,
						}
					)
					table.insert(
						ax.Connections,
						a2.MouseButton1Click:Connect(function()
							A:SafeCallback(a1)
							a_:Close()
						end)
					)
					table.insert(
						ax.Connections,
						a2.MouseEnter:Connect(function()
							l:Create(a2, A.TweenInfo, { BackgroundTransparency = 0.7 }):Play()
						end)
					)
					table.insert(
						ax.Connections,
						a2.MouseLeave:Connect(function()
							l:Create(a2, A.TweenInfo, { BackgroundTransparency = 1 }):Play()
						end)
					)
				end
				CreateButton("Copy color", function()
					A.CopiedColor = { ax.Value, ax.Transparency }
				end)
				ax.SetValueRGB = function(...) end
				CreateButton("Paste color", function()
					if not A.CopiedColor then
						return
					end
					ax:SetValueRGB(A.CopiedColor[1], A.CopiedColor[2])
				end)
				if n then
					CreateButton("Copy Hex", function()
						n(tostring(ax.Value:ToHex()))
					end)
					CreateButton("Copy RGB", function()
						n(
							table.concat(
								{ math.floor(ax.Value.R * 255), math.floor(ax.Value.G * 255), math.floor(
									ax.Value.B * 255
								) },
								", "
							)
						)
					end)
				end
			end
			local a0 = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), Parent = aH })
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = UDim.new(0, 8),
					Parent = a0,
				}
			)
			local a1 = New(
				"TextButton",
				{ BackgroundColor3 = "MainColor", Size = UDim2.fromScale(1, 1), Text = "Copy color", TextSize = 14, Parent = a0 }
			)
			New("UIStroke", { Color = "OutlineColor", Parent = a1 })
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = a1 }))
			local a2 = New(
				"TextButton",
				{ BackgroundColor3 = "MainColor", Size = UDim2.fromScale(1, 1), Text = "Paste color", TextSize = 14, Parent = a0 }
			)
			New("UIStroke", { Color = "OutlineColor", Parent = a2 })
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = a2 }))
			local a3 = a1.Text
			local a4 = a2.Text
			local a5 = 0
			local a6 = 0
			table.insert(
				ax.Connections,
				a1.MouseEnter:Connect(function()
					l:Create(a1, A.TweenInfo, { BackgroundColor3 = A:GetBetterColor(A.Scheme.MainColor, 10) }):Play()
				end)
			)
			table.insert(
				ax.Connections,
				a1.MouseLeave:Connect(function()
					l:Create(a1, A.TweenInfo, { BackgroundColor3 = A.Scheme.MainColor }):Play()
				end)
			)
			table.insert(
				ax.Connections,
				a2.MouseEnter:Connect(function()
					l:Create(a2, A.TweenInfo, { BackgroundColor3 = A:GetBetterColor(A.Scheme.MainColor, 10) }):Play()
				end)
			)
			table.insert(
				ax.Connections,
				a2.MouseLeave:Connect(function()
					l:Create(a2, A.TweenInfo, { BackgroundColor3 = A.Scheme.MainColor }):Play()
				end)
			)
			table.insert(
				ax.Connections,
				a1.MouseButton1Click:Connect(function()
					A.CopiedColor = { ax.Value, ax.Transparency }
					a5 += 1
					local a7 = a5
					a1.Text = "Copied color"
					task.delay(1, function()
						if ax.Destroyed or a7 ~= a5 then
							return
						end
						a1.Text = a3
					end)
				end)
			)
			table.insert(
				ax.Connections,
				a2.MouseButton1Click:Connect(function()
					a6 += 1
					local a7 = a6
					if not A.CopiedColor then
						a2.Text = "Nothing to paste"
					else
						ax:SetValueRGB(A.CopiedColor[1], A.CopiedColor[2])
						a2.Text = "Pasted color"
					end
					task.delay(1, function()
						if ax.Destroyed or a7 ~= a6 then
							return
						end
						a2.Text = a4
					end)
				end)
			)
			function ax:SetHSVFromRGB(a7)
				ax.Hue, ax.Sat, ax.Vib = a7:ToHSV()
			end
			function ax:Display()
				if A.Unloaded then
					return
				end
				ax.Value = Color3.fromHSV(ax.Hue, ax.Sat, ax.Vib)
				aN.BackgroundColor3 = Color3.fromHSV(ax.Hue, 1, 1)
				if aS then
					aS.BackgroundColor3 = ax.Value
				end
				aO.Position = UDim2.fromScale(ax.Sat, 1 - ax.Vib)
				aQ.Position = UDim2.fromScale(0.5, ax.Hue)
				if aT then
					aT.Position = UDim2.fromScale(0.5, ax.Transparency)
				end
				aW.Text = "#" .. ax.Value:ToHex()
				aY.Text = table.concat(
					{ math.floor(ax.Value.R * 255), math.floor(ax.Value.G * 255), math.floor(ax.Value.B * 255) },
					", "
				)
				RefreshFooterInfo()
			end
			local function ApplyHolderVisual(a7: boolean)
				ay.Active = not a7
				az.Transparency = a7 and 0.5 or 0
				ay.BackgroundTransparency = a7 and 0.5 or 0
				if a7 then
					ay.BackgroundColor3 = ax.Value:Lerp(A.Scheme.BackgroundColor, 0.5)
					aB.ImageTransparency = math.clamp((1 - ax.Transparency) + 0.5, 0, 1)
				else
					ay.BackgroundColor3 = ax.Value
					az.Color = A:GetDarkerColor(ax.Value)
					aB.ImageTransparency = (1 - ax.Transparency)
				end
			end
			function ax:RunChanged()
				if av.Disabled then
					return
				end
				A:SafeCallback(ax.Callback, ax.Value)
				A:SafeCallback(ax.Changed, ax.Value)
			end
			function ax:Update()
				ax:Display()
				local a7 = av.Disabled == true
				ApplyHolderVisual(a7)
				if a7 then
					if aF.Active then
						aF:Close()
					end
					if a_.Active then
						a_:Close()
					end
				end
				ax:RunChanged()
			end
			function ax:OnChanged(a7)
				ax.Changed = a7
			end
			function ax:SetValue(a7, a8)
				if typeof(a7) == "Color3" then
					ax:SetValueRGB(a7, a8)
					return
				end
				local a9 = Color3.fromHSV(a7[1], a7[2], a7[3])
				ax.Transparency = au.Transparency and a8 or 0
				ax:SetHSVFromRGB(a9)
				ax:Update()
			end
			function ax:SetValueRGB(a7, a8)
				ax.Transparency = au.Transparency and a8 or 0
				ax:SetHSVFromRGB(a7)
				ax:Update()
			end
			table.insert(
				ax.Connections,
				ay.MouseButton1Click:Connect(function()
					if av.Disabled then
						return
					end
					aF:Toggle()
				end)
			)
			table.insert(
				ax.Connections,
				ay.MouseButton2Click:Connect(function()
					if av.Disabled then
						return
					end
					a_:Toggle()
				end)
			)
			table.insert(
				ax.Connections,
				aN.InputBegan:Connect(function(a7: InputObject)
					while IsDragInput(a7) and not ax.Destroyed do
						local a8 = aN.AbsolutePosition.X
						local a9 = a8 + aN.AbsoluteSize.X
						local ba = math.clamp(r.X, a8, a9)
						local bb = aN.AbsolutePosition.Y
						local bc = bb + aN.AbsoluteSize.Y
						local bd = math.clamp(r.Y, bb, bc)
						local be = ax.Sat
						local bf = ax.Vib
						ax.Sat = (ba - a8) / (a9 - a8)
						ax.Vib = 1 - ((bd - bb) / (bc - bb))
						if ax.Sat ~= be or ax.Vib ~= bf then
							ax:Update()
						end
						g.RenderStepped:Wait()
					end
				end)
			)
			table.insert(
				ax.Connections,
				aP.InputBegan:Connect(function(a7: InputObject)
					while IsDragInput(a7) and not ax.Destroyed do
						local a8 = aP.AbsolutePosition.Y
						local a9 = a8 + aP.AbsoluteSize.Y
						local ba = math.clamp(r.Y, a8, a9)
						local bb = ax.Hue
						ax.Hue = (ba - a8) / (a9 - a8)
						if ax.Hue ~= bb then
							ax:Update()
						end
						g.RenderStepped:Wait()
					end
				end)
			)
			if aR then
				table.insert(
					ax.Connections,
					aR.InputBegan:Connect(function(a7: InputObject)
						while IsDragInput(a7) and not ax.Destroyed do
							local a8 = aR.AbsolutePosition.Y
							local a9 = aR.AbsolutePosition.Y + aR.AbsoluteSize.Y
							local ba = math.clamp(r.Y, a8, a9)
							local bb = ax.Transparency
							ax.Transparency = (ba - a8) / (a9 - a8)
							if ax.Transparency ~= bb then
								ax:Update()
							end
							g.RenderStepped:Wait()
						end
					end)
				)
			end
			table.insert(
				ax.Connections,
				aW.FocusLost:Connect(function(a7)
					if not a7 then
						return
					end
					local a8, a9 = pcall(Color3.fromHex, aW.Text)
					if a8 and typeof(a9) == "Color3" then
						ax.Hue, ax.Sat, ax.Vib = a9:ToHSV()
					end
					ax:Update()
				end)
			)
			table.insert(
				ax.Connections,
				aY.FocusLost:Connect(function(a7)
					if not a7 then
						return
					end
					local a8, a9, ba = aY.Text:match("(%d+),%s*(%d+),%s*(%d+)")
					if a8 and a9 and ba then
						ax:SetHSVFromRGB(Color3.fromRGB(a8, a9, ba))
					end
					ax:Update()
				end)
			)
			for a7, a8 in { { aW, aX }, { aY, aZ } } do
				local a9, ba = a8[1], a8[2]
				table.insert(
					ax.Connections,
					a9.Focused:Connect(function()
						A.Registry[ba].Color = "AccentColor"
						l:Create(ba, A.TweenInfo, { Color = A.Scheme.AccentColor }):Play()
					end)
				)
				table.insert(
					ax.Connections,
					a9.FocusLost:Connect(function()
						A.Registry[ba].Color = "OutlineColor"
						l:Create(ba, A.TweenInfo, { Color = A.Scheme.OutlineColor }):Play()
					end)
				)
			end
			ax:Update()
			if not av.Addons then
				av.Addons = {}
			end
			table.insert(av.Addons, ax)
			ax.Default = ax.Value
			function ax:Destroy()
				ax.Destroyed = true
				if ax.Connections then
					for a7, a8 in ax.Connections do
						a8:Disconnect()
					end
				end
				if aF then
					aF:Destroy()
				end
				if aU then
					aU:Destroy()
				end
				if a_ then
					a_:Destroy()
				end
				if ay then
					ay:Destroy()
				end
				if av and av.Addons then
					local a7 = table.find(av.Addons, ax)
					if a7 then
						table.remove(av.Addons, a7)
					end
				end
				v[at] = nil
			end
			v[at] = ax
			return self
		end
		function ar:AddSettings(at)
			if self.Destroyed then
				return nil
			end
			local au = self
			if au.Settings and not au.Settings.Destroyed then
				return au.Settings
			end
			at = A:Validate(at, B.Settings)
			local av = {
				Connections = {},
				Destroyed = false,
				Elements = {},
				DependencyBoxes = {},
				Width = at.Width,
				Type = "Settings",
				Parent = au,
			}
			local aw = au.Type == "Button" or au.Type == "SubButton"
			local ax = au.Type == "Input" or au.Type == "Dropdown"
			local ay = ax and au.Container or nil
			local az = New("TextButton", { BackgroundColor3 = "MainColor", Size = UDim2.fromOffset(18, 18), Text = "" })
			New("UIStroke", { Color = "OutlineColor", Parent = az })
			local aA = New(
				"UICorner",
				{
					TopLeftRadius = UDim.new(0, A.CornerRadius / 2),
					TopRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
					Parent = az,
				}
			)
			table.insert(A.SpecificCorners, aA)
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 3),
					PaddingLeft = UDim.new(0, 3),
					PaddingRight = UDim.new(0, 3),
					PaddingTop = UDim.new(0, 3),
					Parent = az,
				}
			)
			local aB = A:CreateIcon(
				ag,
				{ ImageColor3 = "FontColor", ImageTransparency = 0.5, Size = UDim2.fromScale(1, 1), Parent = az }
			)
			if aw then
				New("UIFlexItem", { FlexMode = Enum.UIFlexMode.None, Parent = az })
				az.LayoutOrder = au.Base.LayoutOrder + 1
				az.Size = UDim2.new(0, 21, 1, 0)
				az.Parent = au.Base.Parent
			elseif ax then
				local aC = ay.Size.Y.Offset
				ay.Size = UDim2.new(1, -(aC + 6), 0, aC)
				az.AnchorPoint = Vector2.new(1, 1)
				az.Position = UDim2.fromScale(1, 1)
				az.Size = UDim2.fromOffset(aC, aC)
				az.Parent = au.Holder
			else
				az.Size = UDim2.fromOffset(21, 21)
				az.Parent = au.TextLabel
			end
			local function GetMenuSize()
				if typeof(av.Width) == "number" then
					return UDim2.fromOffset(av.Width, 0)
				end
				if not A.WindowContainer then
					return UDim2.fromOffset(200, 0)
				end
				local aC = (A.WindowContainer.AbsoluteSize.X / A.DPIScale - 12) / 2 - 7
				return UDim2.fromOffset(math.floor(aC), 0)
			end
			local aC
			aC = A:AddContextMenu(
				az,
				GetMenuSize,
				function()
					return {
						0.5,
						az.AbsoluteSize.Y + 1.5,
					}
				end,
				1,
				function(aD: boolean)
					local aE = UDim.new(0, A.CornerRadius / 2)
					local aF = UDim.new(0, 0)
					aA.TopLeftRadius = aE
					aA.TopRightRadius = aE
					aA.BottomRightRadius = aD and aF or aE
					aA.BottomLeftRadius = aD and aF or aE
					local aG = aC and aC.Corner
					if aG then
						aG.TopLeftRadius = aF
						aG.TopRightRadius = aE
						aG.BottomRightRadius = aE
						aG.BottomLeftRadius = aE
					end
					if au.Disabled then
						return
					end
					SetIconProperties(aB, { ImageTransparency = aD and 0 or 0.5 })
				end,
				false,
				"no_top_left"
			)
			av.Menu = aC
			local aD = New(
				"Frame",
				{ AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 0), Parent = aC.Menu }
			)
			New("UIListLayout", { Padding = UDim.new(0, 8), Parent = aD })
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 7),
					PaddingLeft = UDim.new(0, 7),
					PaddingRight = UDim.new(0, 7),
					PaddingTop = UDim.new(0, 7),
					Parent = aD,
				}
			)
			av.Holder = aD
			av.Container = aD
			av.Gear = az
			function av:Resize() end
			function av:SetWidth(aE: number?)
				if aE ~= nil then
					assert(typeof(aE) == "number", "Width must be a number or nil")
					assert(aE >= 0, "Width must be higher than 0")
				end
				av.Width = aE
				aC:SetSize(GetMenuSize)
			end
			function av:Open()
				if au.Disabled then
					return
				end
				aC:Open()
			end
			function av:Close()
				if not aC.Active then
					return
				end
				CloseMenus(aC)
				aC:Close()
			end
			function av:Toggle()
				if aC.Active then
					av:Close()
				else
					av:Open()
				end
			end
			function av:Update()
				local aE = au.Disabled == true
				az.Active = not aE
				az.BackgroundColor3 = aE and A.Scheme.BackgroundColor or A.Scheme.MainColor
				A.Registry[az].BackgroundColor3 = aE and "BackgroundColor" or "MainColor"
				SetIconProperties(aB, { ImageTransparency = aE and 0.8 or (aC.Active and 0 or 0.5) })
				if aE then
					av:Close()
				end
			end
			table.insert(
				av.Connections,
				az.MouseButton1Click:Connect(function()
					av:Toggle()
				end)
			)
			table.insert(
				av.Connections,
				az.MouseEnter:Connect(function()
					if au.Disabled then
						return
					end
					TweenIcon(aB, { ImageTransparency = 0 })
				end)
			)
			table.insert(
				av.Connections,
				az.MouseLeave:Connect(function()
					if au.Disabled then
						return
					end
					TweenIcon(aB, {
						ImageTransparency = aC.Active and 0 or 0.5,
					})
				end)
			)
			setmetatable(av, aq)
			function av:Destroy()
				av.Destroyed = true
				for aE, aF in av.Connections do
					aF:Disconnect()
				end
				for aE = #av.Elements, 1, -1 do
					local aF = av.Elements[aE]
					if aF and aF.Destroy then
						aF:Destroy()
					end
				end
				for aE = #av.DependencyBoxes, 1, -1 do
					local aF = av.DependencyBoxes[aE]
					if aF and aF.Destroy then
						aF:Destroy()
					end
				end
				aC:Destroy()
				if ay and ay.Parent then
					ay.Size = UDim2.new(1, 0, 0, ay.Size.Y.Offset)
				end
				if az then
					az:Destroy()
				end
				if au.Addons then
					local aE = table.find(au.Addons, av)
					if aE then
						table.remove(au.Addons, aE)
					end
				end
				if au.Settings == av then
					au.Settings = nil
				end
			end
			if not au.Addons then
				au.Addons = {}
			end
			table.insert(au.Addons, av)
			au.Settings = av
			av:Update()
			return av
		end
		ap.__index = ar
		ap.__namecall = function(at, au, ...)
			return ar[au](...)
		end
	end
	do
		local ar = {}
		function ar:AddDivider(...)
			if self.Destroyed then
				return nil
			end
			local as = select(1, ...)
			local at
			local au = 0
			local av = 0
			if typeof(as) == "table" then
				at = as.Text
				au = as.MarginTop or as.Margin or 0
				av = as.MarginBottom or as.Margin or 0
			elseif typeof(as) == "string" then
				at = as
			end
			local aw = self
			local ax = aw.Container
			local ay = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 6 + au + av), Parent = ax })
			local az = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = ay })
			New("UIPadding", { PaddingTop = UDim.new(0, au), PaddingBottom = UDim.new(0, av), Parent = ay })
			if at then
				local aA = New(
					"TextLabel",
					{
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						Text = at,
						TextSize = 14,
						TextTransparency = 0.5,
						TextXAlignment = Enum.TextXAlignment.Center,
						Parent = az,
					}
				)
				local aB, aC = A:GetTextBounds(at, aA.FontFace, aA.TextSize, aA.AbsoluteSize.X / A.DPIScale)
				local aD = aB // 2 + 10
				New(
					"Frame",
					{
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundColor3 = "MainColor",
						BorderColor3 = "OutlineColor",
						BorderSizePixel = 1,
						Position = UDim2.fromScale(0, 0.5),
						Size = UDim2.new(0.5, -aD, 0, 2),
						Parent = az,
					}
				)
				New(
					"Frame",
					{
						AnchorPoint = Vector2.new(1, 0.5),
						BackgroundColor3 = "MainColor",
						BorderColor3 = "OutlineColor",
						BorderSizePixel = 1,
						Position = UDim2.fromScale(1, 0.5),
						Size = UDim2.new(0.5, -aD, 0, 2),
						Parent = az,
					}
				)
			else
				New("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					BackgroundColor3 = "MainColor",
					BorderColor3 = "OutlineColor",
					BorderSizePixel = 1,
					Position = UDim2.fromScale(0, 0.5),
					Size = UDim2.new(1, 0, 0, 2),
					Parent = az,
				})
			end
			QueueResize(aw)
			local aA = {
				Connections = {},
				Destroyed = false,
				Holder = ay,
				Text = at,
				MarginTop = au,
				MarginBottom = av,
				Type = "Divider",
				Parent = aw,
			}
			function aA:SetVisible(aB)
				ay.Visible = aB == true
				QueueResize(aw)
			end
			function aA:Destroy()
				aA.Destroyed = true
				if aA.Connections then
					for aB, aC in aA.Connections do
						aC:Disconnect()
					end
				end
				if ay then
					ay:Destroy()
				end
				local aB = table.find(aw.Elements, aA)
				if aB then
					table.remove(aw.Elements, aB)
				end
				QueueResize(aw)
			end
			table.insert(aw.Elements, aA)
			return aA
		end
		function ar:AddLabel(...)
			if self.Destroyed then
				return nil
			end
			local as = {}
			local at = {}
			local au = select(1, ...)
			local av = select(2, ...)
			if typeof(au) == "table" or typeof(av) == "table" then
				local aw = typeof(au) == "table" and au or av
				as.Text = aw.Text or ""
				as.DoesWrap = aw.DoesWrap or false
				as.Size = aw.Size or 14
				as.Visible = if typeof(aw.Visible) == "boolean" then aw.Visible else true
				as.Idx = typeof(av) == "table" and au or nil
			else
				as.Text = au or ""
				as.DoesWrap = av or false
				as.Size = 14
				as.Visible = true
				as.Idx = select(3, ...) or nil
			end
			local aw = self
			local ax = aw.Container
			local ay = {
				Connections = {},
				Destroyed = false,
				Text = as.Text,
				DoesWrap = as.DoesWrap,
				Addons = at,
				Visible = as.Visible,
				Type = "Label",
				Parent = aw,
			}
			local az = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 18),
					Text = ay.Text,
					TextSize = as.Size,
					TextWrapped = ay.DoesWrap,
					TextXAlignment = aw.IsKeyTab and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
					Visible = ay.Visible,
					Parent = ax,
				}
			)
			function ay:Display()
				if not ay.DoesWrap then
					return
				end
				local aA = az.AbsoluteSize.X / A.DPIScale
				if aA <= 0 then
					return
				end
				local aB, aC = A:GetTextBounds(ay.Text, az.FontFace, az.TextSize, aA)
				az.Size = UDim2.new(1, 0, 0, aC + 4)
			end
			function ay:SetVisible(aA: boolean)
				ay.Visible = aA
				az.Visible = ay.Visible
				QueueResize(aw)
			end
			function ay:SetText(aA: string)
				ay.Text = aA
				az.Text = aA
				ay:Display()
				QueueResize(aw)
			end
			if ay.DoesWrap then
				ay:Display()
				local aA = az.AbsoluteSize
				table.insert(
					ay.Connections,
					az:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
						if az.AbsoluteSize == aA then
							return
						end
						ay:Display()
						aA = az.AbsoluteSize
						QueueResize(aw)
					end)
				)
			else
				New(
					"UIListLayout",
					{
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Right,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						Padding = UDim.new(0, 6),
						Parent = az,
					}
				)
			end
			QueueResize(aw)
			ay.TextLabel = az
			ay.Container = ax
			if not as.DoesWrap then
				setmetatable(ay, ap)
			end
			ay.Holder = az
			table.insert(aw.Elements, ay)
			if as.Idx then
				s[as.Idx] = ay
			else
				table.insert(s, ay)
			end
			function ay:Destroy()
				ay.Destroyed = true
				if ay.Connections then
					for aA, aB in ay.Connections do
						aB:Disconnect()
					end
				end
				if ay.Addons then
					for aA = #ay.Addons, 1, -1 do
						local aB = table.remove(ay.Addons, aA)
						if aB and aB.Destroy then
							aB:Destroy()
						end
					end
				end
				if az then
					az:Destroy()
				end
				local aA = table.find(aw.Elements, ay)
				if aA then
					table.remove(aw.Elements, aA)
				end
				QueueResize(aw)
				if as.Idx then
					s[as.Idx] = nil
				else
					local aB = table.find(s, ay)
					if aB then
						table.remove(s, aB)
					end
				end
			end
			return ay
		end
		function ar:AddButton(...)
			if self.Destroyed then
				return nil
			end
			local function GetInfo(...)
				local as = {}
				local at = select(1, ...)
				local au = select(2, ...)
				if typeof(at) == "table" or typeof(au) == "table" then
					local av = typeof(at) == "table" and at or au
					as.Text = av.Text or ""
					as.Func = av.Func or av.Callback or function() end
					as.DoubleClick = av.DoubleClick
					as.Icon = av.Icon or av.IconName
					as.Tooltip = av.Tooltip
					as.DisabledTooltip = av.DisabledTooltip
					as.Risky = av.Risky or false
					as.Disabled = av.Disabled or false
					as.Visible = if typeof(av.Visible) == "boolean" then av.Visible else true
					as.Idx = typeof(au) == "table" and at or nil
				else
					as.Text = at or ""
					as.Func = au or function() end
					as.DoubleClick = false
					as.Icon = nil
					as.Tooltip = nil
					as.DisabledTooltip = nil
					as.Risky = false
					as.Disabled = false
					as.Visible = true
					as.Idx = select(3, ...) or nil
				end
				return as
			end
			local as = GetInfo(...)
			local at = self
			local au = at.Container
			local av = {
				Connections = {},
				Destroyed = false,
				Text = as.Text,
				Func = as.Func,
				DoubleClick = as.DoubleClick,
				Icon = as.Icon,
				Tooltip = as.Tooltip,
				DisabledTooltip = as.DisabledTooltip,
				TooltipTable = nil,
				Risky = as.Risky,
				Disabled = as.Disabled,
				Visible = as.Visible,
				Locked = false,
				Base = nil,
				Stroke = nil,
				Content = nil,
				Label = nil,
				IconImage = nil,
				Addons = {},
				Tween = nil,
				Type = "Button",
				Parent = at,
			}
			local aw = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 21), Parent = au })
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = UDim.new(0, 6),
					Parent = aw,
				}
			)
			local function ApplyButtonIcon(ax, ay)
				local az = ax.Content
				if not az then
					return
				end
				local aA = A:GetCustomIcon(ay)
				if aA then
					ax.IconImage = if ax.IconImage
						then A:ApplyIcon(ax.IconImage, aA)
						else A:CreateIcon(aA, { LayoutOrder = 0, Size = UDim2.fromOffset(14, 14), Parent = az })
					ax.IconImage.Visible = true
					SetIconProperties(
						ax.IconImage,
						{
							ImageColor3 = if ax.Risky
								then "RedColor"
								elseif aA.Custom then "WhiteColor"
								else "FontColor",
							ImageTransparency = ax.Disabled and 0.8 or 0.4,
						}
					)
				elseif ax.IconImage then
					ax.IconImage.Visible = false
				end
			end
			local function CreateButton(ax)
				local ay = New(
					"TextButton",
					{
						Active = not ax.Disabled,
						BackgroundColor3 = ax.Disabled and "BackgroundColor" or "MainColor",
						LayoutOrder = ax.Type == "SubButton" and 2 or 0,
						Size = UDim2.fromScale(1, 1),
						Text = "",
						Visible = ax.Visible,
						Parent = aw,
					}
				)
				local az =
					New("UIStroke", { Color = "OutlineColor", Transparency = ax.Disabled and 0.5 or 0, Parent = ay })
				table.insert(
					A.Corners,
					New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = ay })
				)
				local aA = New(
					"Frame",
					{
						AnchorPoint = Vector2.new(0.5, 0.5),
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						Position = UDim2.fromScale(0.5, 0.5),
						Size = UDim2.fromOffset(0, 16),
						Parent = ay,
					}
				)
				New("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 6),
					Parent = aA,
				})
				New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = aA })
				ax.Content = aA
				ax.Label = New("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					LayoutOrder = 1,
					Size = UDim2.fromOffset(0, 16),
					Text = ax.Text,
					TextSize = 14,
					TextTransparency = ax.Disabled and 0.8 or 0.4,
					Visible = ax.Text ~= "",
					Parent = aA,
				})
				if ax.Risky then
					ax.Label.TextColor3 = A.Scheme.RedColor
					A.Registry[ax.Label].TextColor3 = "RedColor"
				end
				ApplyButtonIcon(ax, ax.Icon)
				return ay, az
			end
			local function InitEvents(ax)
				table.insert(
					ax.Connections,
					ax.Base.MouseEnter:Connect(function()
						if ax.Disabled then
							return
						end
						ax.Tween = l:Create(ax.Label, A.TweenInfo, { TextTransparency = 0 })
						ax.Tween:Play()
						if ax.IconImage and ax.IconImage.Visible then
							TweenIcon(ax.IconImage, {
								ImageTransparency = 0,
							})
						end
					end)
				)
				table.insert(
					ax.Connections,
					ax.Base.MouseLeave:Connect(function()
						if ax.Disabled then
							return
						end
						ax.Tween = l:Create(ax.Label, A.TweenInfo, { TextTransparency = 0.4 })
						ax.Tween:Play()
						if ax.IconImage and ax.IconImage.Visible then
							TweenIcon(ax.IconImage, { ImageTransparency = 0.4 })
						end
					end)
				)
				table.insert(
					ax.Connections,
					ax.Base.MouseButton1Click:Connect(function()
						if ax.Disabled or ax.Locked then
							return
						end
						if ax.DoubleClick then
							ax.Locked = true
							local ay = false
							if ax.IconImage then
								ay = ax.IconImage.Visible
								ax.IconImage.Visible = false
							end
							ax.Label.Text = "Are you sure?"
							ax.Label.Visible = true
							ax.Label.TextColor3 = A.Scheme.AccentColor
							A.Registry[ax.Label].TextColor3 = "AccentColor"
							local az = WaitForEvent(ax.Base.MouseButton1Click, 0.5)
							ax.Label.Text = ax.Text
							ax.Label.Visible = ax.Text ~= ""
							ax.Label.TextColor3 = ax.Risky and A.Scheme.RedColor or A.Scheme.FontColor
							A.Registry[ax.Label].TextColor3 = ax.Risky and "RedColor" or "FontColor"
							if ax.IconImage then
								ax.IconImage.Visible = ay
							end
							if az then
								A:SafeCallback(ax.Func)
							end
							g.RenderStepped:Wait()
							ax.Locked = false
							return
						end
						A:SafeCallback(ax.Func)
					end)
				)
			end
			av.Base, av.Stroke = CreateButton(av)
			InitEvents(av)
			function av:AddButton(...)
				local ax = GetInfo(...)
				local ay = {
					Connections = {},
					Destroyed = false,
					Text = ax.Text,
					Func = ax.Func,
					DoubleClick = ax.DoubleClick,
					Icon = ax.Icon,
					Tooltip = ax.Tooltip,
					DisabledTooltip = ax.DisabledTooltip,
					TooltipTable = nil,
					Risky = ax.Risky,
					Disabled = ax.Disabled,
					Visible = ax.Visible,
					Locked = false,
					Base = nil,
					Stroke = nil,
					Content = nil,
					Label = nil,
					IconImage = nil,
					Addons = {},
					Tween = nil,
					Type = "SubButton",
				}
				av.SubButton = ay
				ay.Base, ay.Stroke = CreateButton(ay)
				InitEvents(ay)
				function ay:UpdateColors()
					if A.Unloaded then
						return
					end
					StopTween(ay.Tween)
					ay.Base.BackgroundColor3 = ay.Disabled and A.Scheme.BackgroundColor or A.Scheme.MainColor
					ay.Label.TextTransparency = ay.Disabled and 0.8 or 0.4
					ay.Stroke.Transparency = ay.Disabled and 0.5 or 0
					if ay.IconImage and ay.IconImage.Visible then
						SetIconProperties(ay.IconImage, { ImageTransparency = ay.Disabled and 0.8 or 0.4 })
					end
					A.Registry[ay.Base].BackgroundColor3 = ay.Disabled and "BackgroundColor" or "MainColor"
				end
				function ay:SetDisabled(az: boolean)
					ay.Disabled = az
					if ay.TooltipTable then
						ay.TooltipTable.Disabled = ay.Disabled
					end
					ay.Base.Active = not ay.Disabled
					ay:UpdateColors()
					A:UpdateAddons(ay)
				end
				function ay:SetVisible(az: boolean)
					ay.Visible = az
					ay.Base.Visible = ay.Visible
					QueueResize(at)
				end
				function ay:SetText(az: string)
					ay.Text = az
					ay.Label.Text = az
					ay.Label.Visible = az ~= ""
				end
				function ay:SetIcon(az: string?)
					ay.Icon = az
					ApplyButtonIcon(ay, az)
				end
				if typeof(ay.Tooltip) == "string" or typeof(ay.DisabledTooltip) == "string" then
					ay.TooltipTable = A:AddTooltip(ay.Tooltip, ay.DisabledTooltip, ay.Base)
					ay.TooltipTable.Disabled = ay.Disabled
				end
				ay:UpdateColors()
				if ax.Idx then
					t[ax.Idx] = ay
				else
					table.insert(t, ay)
				end
				ay.AddKeyPicker = ap.__index.AddKeyPicker
				ay.AddSettings = ap.__index.AddSettings
				function ay:Destroy()
					ay.Destroyed = true
					if ay.Connections then
						for az, aA in ay.Connections do
							aA:Disconnect()
						end
					end
					if ay.Addons then
						for az = #ay.Addons, 1, -1 do
							local aA = table.remove(ay.Addons, az)
							if aA and aA.Destroy then
								aA:Destroy()
							end
						end
					end
					if ay.TooltipTable then
						ay.TooltipTable:Destroy()
					end
					if ay.Tween then
						ay.Tween:Destroy()
					end
					if ay.Base then
						ay.Base:Destroy()
					end
					if ax.Idx then
						t[ax.Idx] = nil
					else
						local az = table.find(t, ay)
						if az then
							table.remove(t, az)
						end
					end
				end
				return ay
			end
			function av:UpdateColors()
				if A.Unloaded then
					return
				end
				StopTween(av.Tween)
				av.Base.BackgroundColor3 = av.Disabled and A.Scheme.BackgroundColor or A.Scheme.MainColor
				av.Label.TextTransparency = av.Disabled and 0.8 or 0.4
				av.Stroke.Transparency = av.Disabled and 0.5 or 0
				if av.IconImage and av.IconImage.Visible then
					SetIconProperties(av.IconImage, { ImageTransparency = av.Disabled and 0.8 or 0.4 })
				end
				A.Registry[av.Base].BackgroundColor3 = av.Disabled and "BackgroundColor" or "MainColor"
			end
			function av:SetDisabled(ax: boolean)
				av.Disabled = ax
				if av.TooltipTable then
					av.TooltipTable.Disabled = av.Disabled
				end
				av.Base.Active = not av.Disabled
				av:UpdateColors()
				A:UpdateAddons(av)
			end
			function av:SetVisible(ax: boolean)
				av.Visible = ax
				aw.Visible = av.Visible
				QueueResize(at)
			end
			function av:SetText(ax: string)
				av.Text = ax
				av.Label.Text = ax
				av.Label.Visible = ax ~= ""
			end
			function av:SetIcon(ax: string?)
				av.Icon = ax
				ApplyButtonIcon(av, ax)
			end
			if typeof(av.Tooltip) == "string" or typeof(av.DisabledTooltip) == "string" then
				av.TooltipTable = A:AddTooltip(av.Tooltip, av.DisabledTooltip, av.Base)
				av.TooltipTable.Disabled = av.Disabled
			end
			av:UpdateColors()
			QueueResize(at)
			av.Holder = aw
			table.insert(at.Elements, av)
			if as.Idx then
				t[as.Idx] = av
			else
				table.insert(t, av)
			end
			av.AddKeyPicker = ap.__index.AddKeyPicker
			av.AddSettings = ap.__index.AddSettings
			function av:Destroy()
				av.Destroyed = true
				if av.Connections then
					for ax, ay in av.Connections do
						ay:Disconnect()
					end
				end
				if av.Addons then
					for ax = #av.Addons, 1, -1 do
						local ay = table.remove(av.Addons, ax)
						if ay and ay.Destroy then
							ay:Destroy()
						end
					end
				end
				if av.TooltipTable then
					av.TooltipTable:Destroy()
				end
				if av.Tween then
					av.Tween:Destroy()
				end
				if av.SubButton then
					av.SubButton:Destroy()
				end
				if aw then
					aw:Destroy()
				end
				local ax = table.find(at.Elements, av)
				if ax then
					table.remove(at.Elements, ax)
				end
				QueueResize(at)
				if as.Idx then
					t[as.Idx] = nil
				else
					local ay = table.find(t, av)
					if ay then
						table.remove(t, ay)
					end
				end
			end
			return av
		end
		function ar:AddCheckbox(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.Toggle)
			local au = self
			local av = au.Container
			local aw = {
				Connections = {},
				Destroyed = false,
				Text = at.Text,
				Value = at.Default,
				Tooltip = at.Tooltip,
				DisabledTooltip = at.DisabledTooltip,
				TooltipTable = nil,
				Callback = at.Callback,
				Changed = at.Changed,
				Risky = at.Risky,
				Disabled = at.Disabled,
				Visible = at.Visible,
				Addons = {},
				AnyKeyPickerPicking = false,
				Variant = "Checkbox",
				Type = "Toggle",
				Parent = au,
			}
			local ax = New("TextButton", {
				Active = not aw.Disabled,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 18),
				Text = "",
				Visible = aw.Visible,
				Parent = av,
			})
			local ay = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(26, 0),
					Size = UDim2.new(1, -26, 1, 0),
					Text = aw.Text,
					TextSize = 14,
					TextTransparency = 0.4,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = ax,
				}
			)
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 6),
					Parent = ay,
				}
			)
			local az = New("Frame", {
				BackgroundColor3 = "MainColor",
				Size = UDim2.fromScale(1, 1),
				SizeConstraint = Enum.SizeConstraint.RelativeYY,
				Parent = ax,
			})
			table.insert(
				A.Corners,
				New("UICorner", {
					CornerRadius = UDim.new(0, A.CornerRadius / 2),
					Parent = az,
				})
			)
			local aA = New("UIStroke", {
				Color = "OutlineColor",
				Parent = az,
			})
			local aB = A:CreateIcon(
				X,
				{
					ImageColor3 = "FontColor",
					ImageTransparency = 1,
					Position = UDim2.fromOffset(2, 2),
					Size = UDim2.new(1, -4, 1, -4),
					Parent = az,
				}
			)
			function aw:UpdateColors()
				aw:Display()
			end
			function aw:Display()
				if A.Unloaded then
					return
				end
				aA.Transparency = aw.Disabled and 0.5 or 0
				if aw.Disabled then
					ay.TextTransparency = 0.8
					SetIconProperties(aB, { ImageTransparency = aw.Value and 0.8 or 1 })
					az.BackgroundColor3 = A.Scheme.BackgroundColor
					A.Registry[az].BackgroundColor3 = "BackgroundColor"
					return
				end
				l:Create(ay, A.TweenInfo, {
					TextTransparency = aw.Value and 0 or 0.4,
				}):Play()
				TweenIcon(aB, { ImageTransparency = aw.Value and 0 or 1 })
				az.BackgroundColor3 = A.Scheme.MainColor
				A.Registry[az].BackgroundColor3 = "MainColor"
			end
			function aw:OnChanged(aC)
				aw.Changed = aC
			end
			function aw:RunChanged()
				if aw.Disabled then
					return
				end
				A:SafeCallback(aw.Callback, aw.Value)
				A:SafeCallback(aw.Changed, aw.Value)
			end
			function aw:SetValue(aC)
				aw.Value = aC
				aw:Display()
				for aD, aE in aw.Addons do
					if aE.Type == "KeyPicker" and aE.SyncToggleState then
						aE.Toggled = aw.Value
						aE:Update()
					end
				end
				if not aw.Disabled then
					A:UpdateDependencyBoxes()
				end
				if not aw.AnyKeyPickerPicking then
					aw:RunChanged()
				end
			end
			function aw:SetDisabled(aC: boolean)
				aw.Disabled = aC
				if aw.TooltipTable then
					aw.TooltipTable.Disabled = aw.Disabled
				end
				A:UpdateAddons(aw)
				ax.Active = not aw.Disabled
				aw:Display()
				A:UpdateDependencyBoxes()
			end
			function aw:SetVisible(aC: boolean)
				aw.Visible = aC
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			function aw:SetText(aC: string)
				aw.Text = aC
				ay.Text = aC
			end
			table.insert(
				aw.Connections,
				ax.MouseButton1Click:Connect(function()
					if aw.Disabled then
						return
					end
					aw:SetValue(not aw.Value)
				end)
			)
			if typeof(aw.Tooltip) == "string" or typeof(aw.DisabledTooltip) == "string" then
				aw.TooltipTable = A:AddTooltip(aw.Tooltip, aw.DisabledTooltip, ax)
				aw.TooltipTable.Disabled = aw.Disabled
			end
			if aw.Risky then
				ay.TextColor3 = A.Scheme.RedColor
				A.Registry[ay].TextColor3 = "RedColor"
			end
			aw:Display()
			QueueResize(au)
			aw.TextLabel = ay
			aw.Container = av
			setmetatable(aw, ap)
			aw.Holder = ax
			table.insert(au.Elements, aw)
			aw.Default = aw.Value
			u[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for aC, aD in aw.Connections do
						aD:Disconnect()
					end
				end
				if aw.TooltipTable then
					aw.TooltipTable:Destroy()
				end
				if ax then
					ax:Destroy()
				end
				if aw.Addons then
					for aC = #aw.Addons, 1, -1 do
						local aD = table.remove(aw.Addons, aC)
						if aD and aD.Destroy then
							aD:Destroy()
						end
					end
				end
				local aC = table.find(au.Elements, aw)
				if aC then
					table.remove(au.Elements, aC)
				end
				QueueResize(au)
				u[as] = nil
			end
			return aw
		end
		function ar:AddToggle(as, at)
			if self.Destroyed then
				return nil
			end
			if A.ForceCheckbox then
				return ar.AddCheckbox(self, as, at)
			end
			at = A:Validate(at, B.Toggle)
			local au = self
			local av = au.Container
			local aw = {
				Connections = {},
				Destroyed = false,
				Text = at.Text,
				Value = at.Default,
				Tooltip = at.Tooltip,
				DisabledTooltip = at.DisabledTooltip,
				TooltipTable = nil,
				Callback = at.Callback,
				Changed = at.Changed,
				Risky = at.Risky,
				Disabled = at.Disabled,
				Visible = at.Visible,
				Addons = {},
				AnyKeyPickerPicking = false,
				Variant = "Switch",
				Type = "Toggle",
				Parent = au,
			}
			local ax = New(
				"TextButton",
				{
					Active = not aw.Disabled,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 18),
					Text = "",
					Visible = aw.Visible,
					Parent = av,
				}
			)
			local ay = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -38, 1, 0),
					Text = aw.Text,
					TextSize = 14,
					TextTransparency = 0.4,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = ax,
				}
			)
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 6),
					Parent = ay,
				}
			)
			local az = New("Frame", {
				AnchorPoint = Vector2.new(1, 0),
				BackgroundColor3 = "MainColor",
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.fromOffset(32, 18),
				Parent = ax,
			})
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
				Parent = az,
			})
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 2),
					PaddingLeft = UDim.new(0, 2),
					PaddingRight = UDim.new(0, 2),
					PaddingTop = UDim.new(0, 2),
					Parent = az,
				}
			)
			local aA = New("UIStroke", { Color = "OutlineColor", Parent = az })
			local aB = New(
				"Frame",
				{
					BackgroundColor3 = "FontColor",
					Size = UDim2.fromScale(1, 1),
					SizeConstraint = Enum.SizeConstraint.RelativeYY,
					Parent = az,
				}
			)
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
				Parent = aB,
			})
			function aw:UpdateColors()
				aw:Display()
			end
			function aw:Display()
				if A.Unloaded then
					return
				end
				local aC = aw.Value and 1 or 0
				az.BackgroundTransparency = aw.Disabled and 0.75 or 0
				aA.Transparency = aw.Disabled and 0.75 or 0
				az.BackgroundColor3 = aw.Value and A.Scheme.AccentColor or A.Scheme.MainColor
				aA.Color = aw.Value and A.Scheme.AccentColor or A.Scheme.OutlineColor
				A.Registry[az].BackgroundColor3 = aw.Value and "AccentColor" or "MainColor"
				A.Registry[aA].Color = aw.Value and "AccentColor" or "OutlineColor"
				if aw.Disabled then
					ay.TextTransparency = 0.8
					aB.AnchorPoint = Vector2.new(aC, 0)
					aB.Position = UDim2.fromScale(aC, 0)
					aB.BackgroundColor3 = A:GetDarkerColor(A.Scheme.FontColor)
					A.Registry[aB].BackgroundColor3 = function()
						return A:GetDarkerColor(A.Scheme.FontColor)
					end
					return
				end
				l:Create(ay, A.TweenInfo, { TextTransparency = aw.Value and 0 or 0.4 }):Play()
				l:Create(aB, A.TweenInfo, { AnchorPoint = Vector2.new(aC, 0), Position = UDim2.fromScale(aC, 0) })
					:Play()
				aB.BackgroundColor3 = A.Scheme.FontColor
				A.Registry[aB].BackgroundColor3 = "FontColor"
			end
			function aw:OnChanged(aC)
				aw.Changed = aC
			end
			function aw:RunChanged()
				if aw.Disabled then
					return
				end
				A:SafeCallback(aw.Callback, aw.Value)
				A:SafeCallback(aw.Changed, aw.Value)
			end
			function aw:SetValue(aC)
				aw.Value = aC
				aw:Display()
				for aD, aE in aw.Addons do
					if aE.Type == "KeyPicker" and aE.SyncToggleState then
						aE.Toggled = aw.Value
						aE:Update()
					end
				end
				if not aw.Disabled then
					A:UpdateDependencyBoxes()
				end
				if not aw.AnyKeyPickerPicking then
					aw:RunChanged()
				end
			end
			function aw:SetDisabled(aC: boolean)
				aw.Disabled = aC
				if aw.TooltipTable then
					aw.TooltipTable.Disabled = aw.Disabled
				end
				A:UpdateAddons(aw)
				ax.Active = not aw.Disabled
				aw:Display()
				A:UpdateDependencyBoxes()
			end
			function aw:SetVisible(aC: boolean)
				aw.Visible = aC
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			function aw:SetText(aC: string)
				aw.Text = aC
				ay.Text = aC
			end
			table.insert(
				aw.Connections,
				ax.MouseButton1Click:Connect(function()
					if aw.Disabled then
						return
					end
					aw:SetValue(not aw.Value)
				end)
			)
			if typeof(aw.Tooltip) == "string" or typeof(aw.DisabledTooltip) == "string" then
				aw.TooltipTable = A:AddTooltip(aw.Tooltip, aw.DisabledTooltip, ax)
				aw.TooltipTable.Disabled = aw.Disabled
			end
			if aw.Risky then
				ay.TextColor3 = A.Scheme.RedColor
				A.Registry[ay].TextColor3 = "RedColor"
			end
			aw:Display()
			QueueResize(au)
			aw.TextLabel = ay
			aw.Container = av
			setmetatable(aw, ap)
			aw.Holder = ax
			table.insert(au.Elements, aw)
			aw.Default = aw.Value
			u[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for aC, aD in aw.Connections do
						aD:Disconnect()
					end
				end
				if aw.TooltipTable then
					aw.TooltipTable:Destroy()
				end
				if ax then
					ax:Destroy()
				end
				if aw.Addons then
					for aC = #aw.Addons, 1, -1 do
						local aD = table.remove(aw.Addons, aC)
						if aD and aD.Destroy then
							aD:Destroy()
						end
					end
				end
				local aC = table.find(au.Elements, aw)
				if aC then
					table.remove(au.Elements, aC)
				end
				QueueResize(au)
				u[as] = nil
			end
			return aw
		end
		function ar:AddInput(as, at)
			if self.Destroyed then
				return nil
			end
			if typeof(at) == "table" and (typeof(at.VerifyValue) == "function" and at.Finished ~= true) then
				at.Finished = true
			end
			at = A:Validate(at, B.Input)
			local au = self
			local av = au.Container
			local aw = {
				Connections = {},
				Destroyed = false,
				Text = at.Text,
				Value = at.Default,
				Finished = at.Finished,
				Numeric = at.Numeric,
				ClearTextOnFocus = at.ClearTextOnFocus,
				ClearTextOnBlur = at.ClearTextOnBlur,
				Placeholder = at.Placeholder,
				AllowEmpty = at.AllowEmpty,
				EmptyReset = at.EmptyReset,
				Tooltip = at.Tooltip,
				DisabledTooltip = at.DisabledTooltip,
				TooltipTable = nil,
				Callback = at.Callback,
				Changed = at.Changed,
				VerifyValue = at.VerifyValue,
				Disabled = at.Disabled,
				Visible = at.Visible,
				Addons = {},
				Holder = nil,
				Label = nil,
				Container = nil,
				Type = "Input",
			}
			local ax = New(
				"Frame",
				{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 39), Visible = aw.Visible, Parent = av }
			)
			local ay = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 14),
					Text = aw.Text,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = ax,
				}
			)
			local az = New(
				"TextBox",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundColor3 = "MainColor",
					ClearTextOnFocus = not aw.Disabled and aw.ClearTextOnFocus,
					PlaceholderText = aw.Placeholder,
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, 21),
					Text = aw.Value,
					TextEditable = not aw.Disabled,
					TextScaled = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = ax,
				}
			)
			New("UIPadding", {
				PaddingBottom = UDim.new(0, 3),
				PaddingLeft = UDim.new(0, 8),
				PaddingRight = UDim.new(0, 8),
				PaddingTop = UDim.new(0, 4),
				Parent = az,
			})
			local aA = New("UIStroke", { Color = "OutlineColor", Parent = az })
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = az }))
			function aw:UpdateColors()
				if A.Unloaded then
					return
				end
				ay.TextTransparency = aw.Disabled and 0.8 or 0
				az.TextTransparency = aw.Disabled and 0.8 or 0
				aA.Transparency = aw.Disabled and 0.5 or 0
				az.BackgroundColor3 = aw.Disabled and A.Scheme.BackgroundColor or A.Scheme.MainColor
				A.Registry[az].BackgroundColor3 = aw.Disabled and "BackgroundColor" or "MainColor"
			end
			function aw:OnChanged(aB)
				aw.Changed = aB
			end
			function aw:RunChanged()
				if aw.Disabled then
					return
				end
				A:SafeCallback(aw.Callback, aw.Value)
				A:SafeCallback(aw.Changed, aw.Value)
			end
			function aw:SetValue(aB)
				if not aw.AllowEmpty and Trim(aB) == "" then
					aB = aw.EmptyReset
				end
				if at.MaxLength and #aB > at.MaxLength then
					aB = aB:sub(1, at.MaxLength)
				end
				if aw.Numeric then
					if #tostring(aB) > 0 and not tonumber(aB) then
						aB = aw.Value
					end
				end
				if typeof(at.VerifyValue) == "function" and (aB ~= aw.EmptyReset and at.VerifyValue(aB) ~= true) then
					aB = aw.EmptyReset
				end
				aw.Value = aB
				az.Text = aB
				aw:RunChanged()
			end
			function aw:SetDisabled(aB: boolean)
				aw.Disabled = aB
				if aw.TooltipTable then
					aw.TooltipTable.Disabled = aw.Disabled
				end
				az.ClearTextOnFocus = not aw.Disabled and aw.ClearTextOnFocus
				az.TextEditable = not aw.Disabled
				aw:UpdateColors()
				A:UpdateAddons(aw)
			end
			function aw:SetVisible(aB: boolean)
				aw.Visible = aB
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			function aw:SetText(aB: string)
				aw.Text = aB
				ay.Text = aB
			end
			if aw.Finished then
				table.insert(
					aw.Connections,
					az.FocusLost:Connect(function(aB)
						if not aB then
							if aw.ClearTextOnBlur then
								az.Text = aw.Value
							end
							return
						end
						aw:SetValue(az.Text)
					end)
				)
			else
				table.insert(
					aw.Connections,
					az:GetPropertyChangedSignal("Text"):Connect(function()
						if az.Text == aw.Value then
							return
						end
						aw:SetValue(az.Text)
					end)
				)
			end
			table.insert(
				aw.Connections,
				az.Focused:Connect(function()
					if aw.Disabled then
						return
					end
					A.Registry[aA].Color = "AccentColor"
					l:Create(aA, A.TweenInfo, { Color = A.Scheme.AccentColor }):Play()
				end)
			)
			table.insert(
				aw.Connections,
				az.FocusLost:Connect(function()
					if aw.Disabled then
						return
					end
					A.Registry[aA].Color = "OutlineColor"
					l:Create(aA, A.TweenInfo, { Color = A.Scheme.OutlineColor }):Play()
				end)
			)
			if typeof(aw.Tooltip) == "string" or typeof(aw.DisabledTooltip) == "string" then
				aw.TooltipTable = A:AddTooltip(aw.Tooltip, aw.DisabledTooltip, az)
				aw.TooltipTable.Disabled = aw.Disabled
			end
			QueueResize(au)
			aw.Holder = ax
			aw.Label = ay
			aw.Container = az
			aw.AddSettings = ap.__index.AddSettings
			table.insert(au.Elements, aw)
			aw.Default = aw.Value
			if
				typeof(at.VerifyValue) == "function" and (
					aw.Default ~= aw.EmptyReset and at.VerifyValue(aw.Default) ~= true
				)
			then
				aw:SetValue(aw.EmptyReset)
				aw.Default = aw.EmptyReset
			end
			aw:UpdateColors()
			v[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for aB, aC in aw.Connections do
						aC:Disconnect()
					end
				end
				if aw.Addons then
					for aB = #aw.Addons, 1, -1 do
						local aC = table.remove(aw.Addons, aB)
						if aC and aC.Destroy then
							aC:Destroy()
						end
					end
				end
				if aw.TooltipTable then
					aw.TooltipTable:Destroy()
				end
				if ax then
					ax:Destroy()
				end
				local aB = table.find(au.Elements, aw)
				if aB then
					table.remove(au.Elements, aB)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aw
		end
		function ar:AddSlider(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.Slider)
			local au = self
			local av = au.Container
			local aw = {
				Connections = {},
				Destroyed = false,
				Text = at.Text,
				Value = at.Default,
				Min = at.Min,
				Max = at.Max,
				Prefix = at.Prefix,
				Suffix = at.Suffix,
				Compact = at.Compact,
				Rounding = at.Rounding,
				HideMax = at.HideMax,
				Tooltip = at.Tooltip,
				DisabledTooltip = at.DisabledTooltip,
				TooltipTable = nil,
				Callback = at.Callback,
				Changed = at.Changed,
				Disabled = at.Disabled,
				Visible = at.Visible,
				AllowRightClickInput = at.AllowRightClickInput,
				Type = "Slider",
			}
			local ax = New(
				"Frame",
				{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, at.Compact and 15 or 33), Visible = aw.Visible, Parent = av }
			)
			local ay
			if not at.Compact then
				ay = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 14),
						Text = aw.Text,
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = ax,
					}
				)
			end
			local az = New(
				"TextButton",
				{
					Active = not aw.Disabled,
					AnchorPoint = Vector2.new(0, 1),
					BackgroundColor3 = "MainColor",
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, 15),
					Text = "",
					Parent = ax,
				}
			)
			New("UIStroke", { Color = "OutlineColor", Parent = az })
			local aA = New("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Text = "",
				TextSize = 14,
				ZIndex = az.ZIndex + 2,
				Parent = az,
			})
			New(
				"UIStroke",
				{
					ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
					Color = GetTextStrokeColor,
					LineJoinMode = Enum.LineJoinMode.Miter,
					Parent = aA,
				}
			)
			local aB
			if at.AllowRightClickInput then
				aB = New("TextBox", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = "",
					TextSize = 14,
					ZIndex = az.ZIndex + 3,
					Visible = false,
					ClearTextOnFocus = false,
					Parent = az,
				})
				New("UIStroke", {
					ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
					Color = GetTextStrokeColor,
					LineJoinMode = Enum.LineJoinMode.Miter,
					Parent = aB,
				})
			end
			local aC = New("Frame", {
				BackgroundColor3 = "AccentColor",
				Size = UDim2.fromScale(0.5, 1),
				ZIndex = az.ZIndex + 1,
				Parent = az,
			})
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = az }))
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aC }))
			function aw:UpdateColors()
				if A.Unloaded then
					return
				end
				if ay then
					ay.TextTransparency = aw.Disabled and 0.8 or 0
				end
				aA.TextTransparency = aw.Disabled and 0.8 or 0
				if at.AllowRightClickInput then
					aB.TextTransparency = aw.Disabled and 0.8 or 0
				end
				aC.BackgroundColor3 = aw.Disabled and A.Scheme.OutlineColor or A.Scheme.AccentColor
				A.Registry[aC].BackgroundColor3 = aw.Disabled and "OutlineColor" or "AccentColor"
			end
			function aw:Display()
				if A.Unloaded then
					return
				end
				local aD = nil
				if at.FormatDisplayValue then
					aD = at.FormatDisplayValue(aw, aw.Value)
				end
				if aD then
					aA.Text = tostring(aD)
				else
					if at.Compact then
						aA.Text = string.format("%s: %s%s%s", aw.Text, aw.Prefix, aw.Value, aw.Suffix)
					elseif at.HideMax then
						aA.Text = string.format("%s%s%s", aw.Prefix, aw.Value, aw.Suffix)
					else
						aA.Text =
							string.format("%s%s%s/%s%s%s", aw.Prefix, aw.Value, aw.Suffix, aw.Prefix, aw.Max, aw.Suffix)
					end
				end
				local aE = (aw.Value - aw.Min) / (aw.Max - aw.Min)
				aC.Size = UDim2.fromScale(aE, 1)
			end
			function aw:OnChanged(aD)
				aw.Changed = aD
			end
			function aw:SetMax(aD)
				assert(aD > aw.Min, "Max value cannot be less than the current min value.")
				aw:SetValue(math.clamp(aw.Value, aw.Min, aD))
				aw.Max = aD
				aw:Display()
			end
			function aw:SetMin(aD)
				assert(aD < aw.Max, "Min value cannot be greater than the current max value.")
				aw:SetValue(math.clamp(aw.Value, aD, aw.Max))
				aw.Min = aD
				aw:Display()
			end
			function aw:RunChanged()
				if aw.Disabled then
					return
				end
				A:SafeCallback(aw.Callback, aw.Value)
				A:SafeCallback(aw.Changed, aw.Value)
			end
			function aw:SetValue(aD)
				local aE = tonumber(aD)
				if not aE or aE == aw.Value then
					return
				end
				aE = math.clamp(aE, aw.Min, aw.Max)
				aw.Value = aE
				aw:Display()
				aw:RunChanged()
			end
			function aw:SetDisabled(aD: boolean)
				aw.Disabled = aD
				if aw.TooltipTable then
					aw.TooltipTable.Disabled = aw.Disabled
				end
				az.Active = not aw.Disabled
				aw:UpdateColors()
			end
			function aw:SetVisible(aD: boolean)
				aw.Visible = aD
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			function aw:SetText(aD: string)
				aw.Text = aD
				if ay then
					ay.Text = aD
					return
				end
				aw:Display()
			end
			function aw:SetPrefix(aD: string)
				aw.Prefix = aD
				aw:Display()
			end
			function aw:SetSuffix(aD: string)
				aw.Suffix = aD
				aw:Display()
			end
			if at.AllowRightClickInput then
				local aD = ""
				table.insert(
					aw.Connections,
					aB:GetPropertyChangedSignal("Text"):Connect(function()
						local aE = aB.Text
						local aF = tonumber(aE)
						if #tostring(aE) > 0 and not aF and aE ~= "-" then
							aB.Text = aD
						else
							if aw.Rounding == 0 and aE:find("%.") then
								aB.Text = aD
								return
							end
							local aG = aE:find("%.")
							if aG and aw.Rounding > 0 then
								local aH = #aE - aG
								if aH > aw.Rounding then
									aB.Text = aD
									return
								end
							end
							aD = aE
						end
					end)
				)
				table.insert(
					aw.Connections,
					aB.FocusLost:Connect(function()
						aB.Visible = false
						aA.Visible = true
						local aE = tonumber(aB.Text)
						if not aE then
							return
						end
						aE = Round(aE, aw.Rounding)
						aw:SetValue(aE)
					end)
				)
			end
			local aD = 0
			table.insert(
				aw.Connections,
				az.InputBegan:Connect(function(aE: InputObject)
					local aF = IsClickInput(aE) or aE.UserInputType == Enum.UserInputType.MouseButton2
					if not aF or aw.Disabled then
						return
					end
					if at.AllowRightClickInput then
						local aG = aE.UserInputType == Enum.UserInputType.MouseButton2
						local aH = false
						if A.IsMobile and aE.UserInputType == Enum.UserInputType.Touch then
							if tick() - aD < 0.3 then
								aH = true
							end
							aD = tick()
						end
						if aG or aH then
							aB.Text = tostring(aw.Value)
							aB.Visible = true
							aA.Visible = false
							task.spawn(aB.CaptureFocus, aB)
							return
						end
					end
					if not IsClickInput(aE) then
						return
					end
					A.SliderScrollLocks = A.SliderScrollLocks or {}
					local aG = {}
					local function LockScroll(aH)
						if not aH or aG[aH] then
							return
						end
						local aI = A.SliderScrollLocks[aH]
						if not aI then
							aI = { Count = 0, Original = aH.ScrollingEnabled }
							A.SliderScrollLocks[aH] = aI
							aH.ScrollingEnabled = false
						end
						aI.Count += 1
						aG[aH] = aI
					end
					if A.ActiveTab then
						for aH, aI in A.ActiveTab.Sides do
							LockScroll(aI)
						end
					end
					if A.ActiveLoading and A.ActiveLoading.Sidebar then
						LockScroll(A.ActiveLoading.Sidebar.Container)
					end
					local aH = A.SliderInputEpoch or 0
					while
						IsDragInput(aE)
						and not aw.Destroyed
						and not A.Unloaded
						and (A.Toggled or A.ActiveLoading)
						and aH == (A.SliderInputEpoch or 0)
					do
						local aI = aE.UserInputType == Enum.UserInputType.Touch and aE.Position.X or r.X
						local aJ = math.clamp((aI - az.AbsolutePosition.X) / az.AbsoluteSize.X, 0, 1)
						local aK = aw.Value
						aw.Value = Round(aw.Min + ((aw.Max - aw.Min) * aJ), aw.Rounding)
						aw:Display()
						if aw.Value ~= aK then
							aw:RunChanged()
						end
						g.RenderStepped:Wait()
					end
					for aI, aJ in aG do
						if A.SliderScrollLocks[aI] == aJ then
							aJ.Count -= 1
							if aJ.Count == 0 then
								A.SliderScrollLocks[aI] = nil
								aI.ScrollingEnabled = aJ.Original
							end
						end
					end
				end)
			)
			if typeof(aw.Tooltip) == "string" or typeof(aw.DisabledTooltip) == "string" then
				aw.TooltipTable = A:AddTooltip(aw.Tooltip, aw.DisabledTooltip, az)
				aw.TooltipTable.Disabled = aw.Disabled
			end
			aw:UpdateColors()
			aw:Display()
			QueueResize(au)
			aw.Holder = ax
			table.insert(au.Elements, aw)
			aw.Default = aw.Value
			v[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for aE, aF in aw.Connections do
						aF:Disconnect()
					end
				end
				if aw.TooltipTable then
					aw.TooltipTable:Destroy()
				end
				if ax then
					ax:Destroy()
				end
				local aE = table.find(au.Elements, aw)
				if aE then
					table.remove(au.Elements, aE)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aw
		end
		function ar:AddDropdown(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.Dropdown)
			local au = self
			local av = au.Container
			if at.SpecialType == "Player" then
				at.Values = GetPlayers(at.ExcludeLocalPlayer)
				at.AllowNull = true
			elseif at.SpecialType == "Team" then
				at.Values = GetTeams()
				at.AllowNull = true
			end
			local aw = {
				Connections = {},
				Destroyed = false,
				Text = typeof(at.Text) == "string" and at.Text or nil,
				Value = at.Multi and {} or nil,
				Values = at.Values,
				DisabledValues = at.DisabledValues,
				ValueImages = at.ValueImages,
				FormatValue = at.FormatValue,
				FormatDisplayValue = at.FormatDisplayValue,
				FormatListValue = at.FormatListValue,
				Multi = at.Multi,
				DragSelect = at.Multi and not A.IsMobile and at.DragSelect == true,
				KeepDisabledValuePosition = at.KeepDisabledValuePosition == true,
				SpecialType = at.SpecialType,
				ExcludeLocalPlayer = at.ExcludeLocalPlayer,
				EnablePlayerImages = at.EnablePlayerImages,
				Tooltip = at.Tooltip,
				DisabledTooltip = at.DisabledTooltip,
				TooltipTable = nil,
				Callback = at.Callback,
				Changed = at.Changed,
				Disabled = at.Disabled,
				Visible = at.Visible,
				Addons = {},
				Holder = nil,
				Label = nil,
				Container = nil,
				Type = "Dropdown",
			}
			local ax = New(
				"Frame",
				{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, aw.Text and 39 or 21), Visible = aw.Visible, Parent = av }
			)
			local ay = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 14),
					Text = aw.Text,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					Visible = not not at.Text,
					ZIndex = 3,
					Parent = ax,
				}
			)
			local az = New(
				"TextButton",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundColor3 = "MainColor",
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, 21),
					Text = "",
					TextTransparency = 1,
					ZIndex = 2,
					Parent = ax,
				}
			)
			New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 4), Parent = az })
			local aA = New("UIStroke", {
				Color = "OutlineColor",
				Parent = az,
			})
			local aB = New(
				"UICorner",
				{
					TopLeftRadius = UDim.new(0, A.CornerRadius / 2),
					TopRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomRightRadius = UDim.new(0, A.CornerRadius / 2),
					BottomLeftRadius = UDim.new(0, A.CornerRadius / 2),
					Parent = az,
				}
			)
			table.insert(A.SpecificCorners, aB)
			local aC = A:CreateIcon(
				nil,
				{ Position = UDim2.fromOffset(-4, 3), Size = UDim2.fromOffset(16, 16), ImageTransparency = 1, ZIndex = 2, Parent = az }
			)
			local aD = New(
				"TextButton",
				{
					Active = not aw.Disabled,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 21),
					Text = "---",
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 2,
					Parent = az,
				}
			)
			local aE = A:CreateIcon(
				Y,
				{
					AnchorPoint = Vector2.new(1, 0.5),
					ImageColor3 = "FontColor",
					ImageTransparency = 0.5,
					Position = UDim2.fromScale(1, 0.5),
					Size = UDim2.fromOffset(16, 16),
					Parent = az,
				}
			)
			local aF
			if at.Searchable then
				aF = New("TextBox", {
					BackgroundTransparency = 1,
					PlaceholderText = "Search...",
					Position = UDim2.fromOffset(-8, 0),
					Size = UDim2.new(1, -12, 1, 0),
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					Visible = false,
					Parent = aD,
				})
				New("UIPadding", { PaddingLeft = UDim.new(0, 8), Parent = aF })
				table.insert(
					aw.Connections,
					aF.Focused:Connect(function()
						A.Registry[aA].Color = "AccentColor"
						l:Create(aA, A.TweenInfo, { Color = A.Scheme.AccentColor }):Play()
					end)
				)
				table.insert(
					aw.Connections,
					aF.FocusLost:Connect(function()
						A.Registry[aA].Color = "OutlineColor"
						l:Create(aA, A.TweenInfo, { Color = A.Scheme.OutlineColor }):Play()
					end)
				)
			end
			local aG = function(aG, aH)
				if not aG then
					return nil
				end
				local aI = nil
				if aw.SpecialType == "Player" and aw.EnablePlayerImages == true then
					local aJ = aG
					if typeof(aJ) ~= "Instance" and aH ~= nil then
						aJ = aH
					end
					if typeof(aJ) == "Instance" and aJ:IsA("Player") then
						aI = { Url = string.format(
							"rbxthumb://type=AvatarHeadShot&id=%s&w=48&h=48",
							tostring(aJ.UserId)
						) }
					end
				end
				if aw.ValueImages then
					local aJ = aw.ValueImages[aG]
					if aJ == nil and aH ~= nil then
						aJ = aw.ValueImages[aH]
					end
					if aJ then
						aI = A:GetCustomIcon(aJ)
					end
				end
				return aI
			end
			local aH = (function()
				local aH = {}
				function aH.new(aI, aJ)
					local aK = { touches = {}, active = nil, dead = false }
					local function invalidate()
						if aK.active then
							aK.active.valid = false
						end
					end
					function aK:GlobalBegan(aL)
						if self.dead or self.touches[aL] then
							return
						end
						self.touches[aL] = true
						if self.active and self.active.input ~= aL then
							invalidate()
						end
					end
					function aK:RowBegan(aL, aM, aN, aO)
						if self.dead or self.active then
							return
						end
						for aP in self.touches do
							if aP ~= aL then
								return
							end
						end
						self.active = { input = aL, row = aM, x = aN, y = aO, valid = true }
					end
					function aK:Changed(aL, aM, aN)
						local aO = self.active
						if aO and aO.input == aL and (math.abs(aM - aO.x) > 8 or math.abs(aN - aO.y) > 8) then
							aO.valid = false
						end
					end
					function aK:Invalidate()
						invalidate()
					end
					function aK:Ended(aL, aM, aN, aO)
						if self.dead then
							return
						end
						self.touches[aL] = nil
						local aP = self.active
						if not aP or aP.input ~= aL then
							return
						end
						self.active = nil
						if
							aP.valid
							and aO
							and math.abs(aM - aP.x) <= 8
							and math.abs(aN - aP.y) <= 8
							and aJ(aP.row, aM, aN)
						then
							aI(aP.row)
						end
					end
					function aK:Destroy()
						if self.dead then
							return
						end
						self.dead = true
						self.active = nil
						table.clear(self.touches)
					end
					return aK
				end
				return aH
			end)()
			local aI
			local aJ
			aJ = A:AddContextMenu(
				az,
				function()
					return UDim2.fromOffset((az.AbsoluteSize.X / A.DPIScale), 0)
				end,
				function()
					return { 0.5, az.AbsoluteSize.Y + 1.5 }
				end,
				2,
				function(aK: boolean)
					if aI then
						aI:Invalidate()
					end
					aD.TextTransparency = (aK and aF) and 1 or 0
					SetIconProperties(aE, { ImageTransparency = aK and 0 or 0.5, Rotation = aK and 180 or 0 })
					if aF then
						aF.Text = ""
						aF.Visible = aK
					end
					local aL = UDim.new(0, A.CornerRadius / 2)
					local aM = UDim.new(0, 0)
					aB.TopLeftRadius = aL
					aB.TopRightRadius = aL
					aB.BottomRightRadius = aK and aM or aL
					aB.BottomLeftRadius = aK and aM or aL
					local aN = aJ and aJ.Corner
					if aN then
						aN.TopLeftRadius = aM
						aN.TopRightRadius = aM
						aN.BottomRightRadius = aL
						aN.BottomLeftRadius = aL
					end
				end,
				false,
				"bottom",
				"Dropdown"
			)
			aw.Menu = aJ
			aI = aH.new(function(aK)
				if aK.Row.Entry == aK.Entry then
					aK.Select()
				end
			end, function(aK, aL, aM)
				local aN = Vector2.new(aL, aM)
				return not aw.Destroyed
					and aw.Visible ~= false
					and aJ.Active
					and aJ.Menu.Visible
					and aJ.Menu.Parent ~= nil
					and A:MouseIsOverFrame(aJ.Menu, aN)
					and A:MouseIsOverFrame(aK.Row.Button, aN)
			end)
			table.insert(
				aw.Connections,
				i.InputBegan:Connect(function(aK)
					if aK.UserInputType == Enum.UserInputType.Touch then
						aI:GlobalBegan(aK)
					end
				end)
			)
			table.insert(
				aw.Connections,
				i.InputChanged:Connect(function(aK)
					if aK.UserInputType == Enum.UserInputType.Touch then
						aI:Changed(aK, aK.Position.X, aK.Position.Y)
					end
				end)
			)
			table.insert(
				aw.Connections,
				i.InputEnded:Connect(function(aK)
					if aK.UserInputType == Enum.UserInputType.Touch then
						aI:Ended(aK, aK.Position.X, aK.Position.Y, aK.UserInputState == Enum.UserInputState.End)
					end
				end)
			)
			table.insert(
				aw.Connections,
				aJ.Menu:GetPropertyChangedSignal("Visible"):Connect(function()
					aI:Invalidate()
				end)
			)
			table.insert(
				aw.Connections,
				aJ.Menu:GetPropertyChangedSignal("Parent"):Connect(function()
					aI:Invalidate()
				end)
			)
			local aK = 21
			local aL = math.max(1, at.MaxVisibleDropdownItems + 2)
			local aM = {}
			local aN = {}
			local aO = {}
			local function GetListWidth()
				local aP = az.AbsoluteSize.X / A.DPIScale
				if not at.AutoWidth then
					return aP
				end
				for aQ, aR in aN do
					local aS = aO[aR.FormattedValue]
					if not aS then
						aS = A:GetTextBounds(aR.FormattedValue, A.Scheme.Font, 14)
						aO[aR.FormattedValue] = aS
					end
					local aT = 16
					if aR.ValueImage then
						aT += 18
					end
					if aR.IsDivider and aR.Title then
						aT += 40
					end
					aP = math.max(aP, aS + aT)
				end
				return math.ceil(aP)
			end
			function aw:RecalculateListSize(aP)
				local aQ = aP or #aN
				local aR = math.clamp(aQ * aK, 0, at.MaxVisibleDropdownItems * aK)
				aJ.Menu.CanvasSize = UDim2.fromOffset(0, aQ * aK)
				aJ:SetSize(function()
					return UDim2.fromOffset(GetListWidth(), aR)
				end)
			end
			function aw:UpdateColors()
				if A.Unloaded then
					return
				end
				ay.TextTransparency = aw.Disabled and 0.8 or 0
				aD.TextTransparency = aw.Disabled and 0.8 or 0
				SetIconProperties(aC, {
					ImageTransparency = aw.Disabled and 0.8 or 0,
				})
				SetIconProperties(aE, {
					ImageTransparency = aw.Disabled and 0.8 or aJ.Active and 0 or 0.5,
				})
			end
			function aw:Display()
				if A.Unloaded then
					return
				end
				local aP = ""
				local aQ = nil
				local aR = not IsSequentialArray(aw.Values)
				local aS = aw.FormatDisplayValue or aw.FormatValue
				if at.Multi then
					for aT, aU in aw.Values do
						local aV = aR and aT or aU
						if not IsDropdownDivider(aU) and aw.Value[aV] then
							if not aQ then
								aQ = aG(aV, aU)
							end
							aP = aP .. (aS and tostring(aS(aU)) or tostring(aU)) .. ", "
						end
					end
					aP = aP:sub(1, #aP - 2)
				else
					local aT = aw.Value
					if aR and aw.Value ~= nil then
						aT = aw.Values[aw.Value]
					end
					aQ = aG(aw.Value, aT)
					aP = aT and tostring(aT) or ""
					if aP ~= "" and aS then
						aP = tostring(aS(aP))
					end
				end
				local aT = aP:gsub("<[^>]*>", "")
				if utf8.len(aT) and utf8.len(aT) > 25 then
					aP = aT:sub(1, utf8.offset(aT, 23) - 1) .. "..."
				end
				aD.Text = (aP == "" and "---" or aP)
				aC = A:ApplyIcon(aC, aQ)
				SetIconProperties(aC, { ImageTransparency = if aQ then 0 else 1 })
				aD.Size = aQ and UDim2.new(1, -8, 0, 21) or UDim2.new(1, 0, 0, 21)
				aD.Position = aQ and UDim2.fromOffset(14, 0) or UDim2.fromOffset(0, 0)
			end
			function aw:OnChanged(aP)
				aw.Changed = aP
			end
			function aw:GetActiveValues(aP)
				local aQ = {}
				if at.Multi then
					for aR, aS in aw.Value do
						table.insert(aQ, aR)
					end
				else
					if aw.Value then
						table.insert(aQ, aw.Value)
					end
				end
				return aP == true and GetTableSize(aQ) or aQ
			end
			local aP = false
			local aQ = nil
			local aR = nil
			local aS = nil
			local aT = nil
			local aU = {}
			local aV = nil
			local aW = nil
			local function RecomputeFilteredEntries()
				local aX = aw.Values
				local aY = aw.DisabledValues
				local aZ = not IsSequentialArray(aX)
				local a_ = aw.FormatListValue or aw.FormatValue
				local a0 = aF and NormalizeSearch(LowerText(aF.Text)) or ""
				local a1 = a0 ~= ""
				local a2 = {}
				for a3 in aX do
					table.insert(a2, a3)
				end
				if not aZ then
					table.sort(a2)
				end
				local a3 = { { Items = {} } }
				local a4 = 0
				for a5, a6 in a2 do
					local a7 = aX[a6]
					if IsDropdownDivider(a7) then
						if not aZ then
							local a8 = a7.Title and tostring(a7.Title) or nil
							table.insert(
								a3,
								{ Divider = { IsDivider = true, Title = a8, FormattedValue = a8 or "" }, Items = {} }
							)
						end
						continue
					end
					local a8 = aZ and a6 or a7
					local a9 = tostring(a_ and a_(a7) or a7)
					local ba = 0
					if a1 then
						local bb, bc = FuzzyScore(LowerText((a9:gsub("<[^>]*>", ""))), a0)
						if not bb then
							continue
						end
						ba = bc
					end
					local bb = table.find(aY, a8) ~= nil or (a7 ~= nil and a7 ~= a8 and table.find(aY, a7) ~= nil)
					local bc = {
						Value = a8,
						RawValue = a7,
						FormattedValue = a9,
						IsDisabled = bb,
						ValueImage = aG(a8, a7),
						MatchScore = ba,
						Order = a4 + 1,
					}
					a4 += 1
					table.insert(a3[#a3].Items, bc)
				end
				table.clear(aN)
				for a5, a6 in a3 do
					local a7 = a6.Items
					if a1 then
						if #a7 == 0 then
							continue
						end
						table.sort(a7, function(a8, a9)
							if a8.MatchScore ~= a9.MatchScore then
								return a8.MatchScore > a9.MatchScore
							end
							return a8.Order < a9.Order
						end)
					end
					if a6.Divider then
						table.insert(aN, a6.Divider)
					end
					if aw.KeepDisabledValuePosition then
						for a8, a9 in a7 do
							table.insert(aN, a9)
						end
						continue
					end
					for a8, a9 in a7 do
						if not a9.IsDisabled then
							table.insert(aN, a9)
						end
					end
					for a8, a9 in a7 do
						if a9.IsDisabled then
							table.insert(aN, a9)
						end
					end
				end
			end
			local function GetFirstVisibleIndex()
				local aX = #aN
				if aX <= aL then
					return 1
				end
				local aY = aX - aL + 1
				local aZ = aJ.Menu.CanvasPosition.Y / A.DPIScale
				local a_ = math.floor(aZ / aK) + 1
				return math.clamp(a_, 1, aY)
			end
			function aw:RefreshPool()
				local aX = #aN
				local aY = GetFirstVisibleIndex()
				for aZ, a_ in aM do
					local a0 = aY + aZ - 1
					local a1 = aN[a0]
					a_.Entry = a1
					a_.Index = a1 and a0 or nil
					if not a1 then
						a_.Container.Visible = false
						continue
					end
					a_.Container.Visible = true
					a_.Container.Position = UDim2.fromOffset(0, (a0 - 1) * aK)
					local a2 = a0 == aX
					a_.Corner.BottomRightRadius = a2 and UDim.new(0, A.CornerRadius / 2) or UDim.new(0, 0)
					a_.Corner.BottomLeftRadius = a2 and UDim.new(0, A.CornerRadius / 2) or UDim.new(0, 0)
					a_.Button.Text = a1.FormattedValue
					a_.Button.TextXAlignment = a1.IsDivider and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
					a_.LeftLine.Visible = a1.IsDivider == true
					a_.RightLine.Visible = a1.IsDivider == true and a1.Title ~= nil
					if a1.IsDivider then
						a_.Image.Visible = false
						a_.Button.Size = UDim2.new(1, 0, 0, aK - 1)
						a_.Button.Position = UDim2.fromOffset(0, 0)
						if a1.Title then
							local a3 = A:GetTextBounds(a1.Title, A.Scheme.Font, 14)
							local a4 = a3 // 2 + 10
							a_.LeftLine.Size = UDim2.new(0.5, -7 - a4, 0, 2)
							a_.RightLine.Size = UDim2.new(0.5, -7 - a4, 0, 2)
						else
							a_.LeftLine.Size = UDim2.new(1, -14, 0, 2)
						end
						a_:UpdateButton()
						continue
					end
					if a1.ValueImage then
						a_.Image = A:ApplyIcon(a_.Image, a1.ValueImage)
						a_.Image.Visible = true
						a_.Button.Size = UDim2.new(1, -18, 0, aK)
						a_.Button.Position = UDim2.fromOffset(18, 0)
					else
						a_.Image.Visible = false
						a_.Button.Size = UDim2.new(1, 0, 0, aK)
						a_.Button.Position = UDim2.fromOffset(0, 0)
					end
					a_:UpdateButton()
				end
			end
			function aw:RunChanged()
				if aw.Disabled then
					return
				end
				A:SafeCallback(aw.Callback, aw.Value)
				A:SafeCallback(aw.Changed, aw.Value)
			end
			local function StopDragSelect()
				aP = false
				aQ = nil
				aR = nil
				aS = nil
				aT = nil
				table.clear(aU)
				if aV then
					aV:Disconnect()
					aV = nil
				end
				if aW then
					aW:Disconnect()
					aW = nil
				end
			end
			local aX = 0
			local function ApplyDragIndex(aY, aZ)
				local a_ = aN[aY]
				if not a_ or a_.IsDisabled or a_.IsDivider then
					return
				end
				local a0 = aU[a_.Value]
				if aZ then
					a0 = not a0
				end
				local a1 = a0 and true or false
				local a2 = aw.Value[a_.Value] and true or false
				if a1 == a2 then
					return
				end
				if not a1 and aX == 1 and not at.AllowNull then
					return
				end
				aw.Value[a_.Value] = a1 and true or nil
				aX += a1 and 1 or -1
			end
			local function ApplyDragRange(aY, aZ, a_)
				for a0 = aY, aZ do
					ApplyDragIndex(a0, a_)
				end
			end
			local function UpdateDrag(aY)
				if aY == nil or aY == aT then
					return
				end
				aT = aY
				local aZ = math.min(aQ, aY)
				local a_ = math.max(aQ, aY)
				aX = aw:GetActiveValues(true)
				if aR == nil then
					ApplyDragRange(aZ, a_, true)
				else
					if aR < aZ then
						ApplyDragRange(aR, aZ - 1, false)
					end
					if aS > a_ then
						ApplyDragRange(a_ + 1, aS, false)
					end
					if aZ < aR then
						ApplyDragRange(aZ, aR - 1, true)
					end
					if a_ > aS then
						ApplyDragRange(aS + 1, a_, true)
					end
				end
				aR = aZ
				aS = a_
				for a0, a1 in aM do
					a1:UpdateButton()
				end
			end
			local function CreatePoolRow()
				local aY = { Entry = nil, Index = nil }
				local aZ = New(
					"Frame",
					{
						BackgroundColor3 = "MainColor",
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, aK),
						Visible = false,
						Parent = aJ.Menu,
					}
				)
				local a_ = New(
					"UICorner",
					{
						TopLeftRadius = UDim.new(0, 0),
						TopRightRadius = UDim.new(0, 0),
						BottomRightRadius = UDim.new(0, 0),
						BottomLeftRadius = UDim.new(0, 0),
						Parent = aZ,
					}
				)
				table.insert(A.SpecificCorners, a_)
				local a0 = A:CreateIcon(
					nil,
					{
						ImageTransparency = 0.5,
						Size = UDim2.fromOffset(16, 16),
						Position = UDim2.fromOffset(4, 3),
						Visible = false,
						Parent = aZ,
					}
				)
				local a1 = New(
					"TextButton",
					{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, aK),
						RichText = true,
						Text = "",
						TextSize = 14,
						TextTransparency = 0.5,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = aZ,
					}
				)
				New("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7), Parent = a1 })
				local a2 = New(
					"Frame",
					{
						BackgroundColor3 = "MainColor",
						BorderColor3 = "OutlineColor",
						BorderSizePixel = 1,
						Position = UDim2.fromOffset(7, (aK - 1) / 2 - 1),
						Visible = false,
						Parent = aZ,
					}
				)
				local a3 = New("Frame", {
					AnchorPoint = Vector2.new(1, 0),
					BackgroundColor3 = "MainColor",
					BorderColor3 = "OutlineColor",
					BorderSizePixel = 1,
					Position = UDim2.new(1, -7, 0, (aK - 1) / 2 - 1),
					Visible = false,
					Parent = aZ,
				})
				aY.Container = aZ
				aY.Corner = a_
				aY.Image = a0
				aY.Button = a1
				aY.LeftLine = a2
				aY.RightLine = a3
				function aY:UpdateButton()
					local a4 = aY.Entry
					if not a4 then
						return
					end
					if a4.IsDivider then
						aY.Selected = false
						aZ.BackgroundTransparency = 1
						a1.TextTransparency = 0.5
						return
					end
					local a5
					if at.Multi then
						a5 = aw.Value[a4.Value]
					else
						a5 = aw.Value == a4.Value
					end
					aY.Selected = a5 and true or false
					aZ.BackgroundTransparency = a5 and 0 or 1
					a1.TextTransparency = a4.IsDisabled and 0.8 or a5 and 0 or 0.5
					if a4.ValueImage then
						SetIconProperties(aY.Image, { ImageTransparency = a4.IsDisabled and 0.8 or a5 and 0 or 0.5 })
					end
				end
				local function SelectRow()
					local a4 = aY.Entry
					if
						aw.Destroyed
						or aw.Visible == false
						or not aJ.Active
						or not a4
						or a4.IsDisabled
						or a4.IsDivider
						or aP
					then
						return
					end
					local a5
					if at.Multi then
						a5 = aw.Value[a4.Value]
					else
						a5 = aw.Value == a4.Value
					end
					local a6 = not a5
					if not (aw:GetActiveValues(true) == 1 and not a6 and not at.AllowNull) then
						a5 = a6
						if at.Multi then
							aw.Value[a4.Value] = a5 and true or nil
						else
							aw.Value = a5 and a4.Value or nil
						end
						for a7, a8 in aM do
							a8:UpdateButton()
						end
					end
					aY:UpdateButton()
					aw:Display()
					A:UpdateDependencyBoxes()
					aw:RunChanged()
					if not at.Multi then
						aJ:Close()
					end
				end
				table.insert(
					aw.Connections,
					a1.InputBegan:Connect(function(a4)
						if
							a4.UserInputType ~= Enum.UserInputType.Touch
							or not aJ.Active
							or aw.Destroyed
							or aw.Visible == false
						then
							return
						end
						aI:RowBegan(
							a4,
							{ Row = aY, Entry = aY.Entry, Select = SelectRow },
							a4.Position.X,
							a4.Position.Y
						)
					end)
				)
				table.insert(
					aw.Connections,
					a1.MouseButton1Click:Connect(function()
						if i:GetLastInputType() ~= Enum.UserInputType.Touch then
							SelectRow()
						end
					end)
				)
				table.insert(
					aw.Connections,
					a1.MouseEnter:Connect(function()
						local a4 = aY.Entry
						if not a4 or a4.IsDisabled or a4.IsDivider then
							return
						end
						if aY.Selected then
							return
						end
						l:Create(aZ, A.TweenInfo, { BackgroundTransparency = 0.85 }):Play()
						l:Create(a1, A.TweenInfo, { TextTransparency = 0.25 }):Play()
						TweenIcon(aY.Image, { ImageTransparency = 0.25 })
					end)
				)
				table.insert(
					aw.Connections,
					a1.MouseLeave:Connect(function()
						local a4 = aY.Entry
						if not a4 or a4.IsDisabled or a4.IsDivider then
							return
						end
						if aY.Selected then
							return
						end
						l:Create(aZ, A.TweenInfo, { BackgroundTransparency = 1 }):Play()
						l:Create(a1, A.TweenInfo, { TextTransparency = 0.5 }):Play()
						TweenIcon(aY.Image, { ImageTransparency = 0.5 })
					end)
				)
				table.insert(
					aw.Connections,
					a1.InputBegan:Connect(function(a4)
						if not (at.Multi and aw.DragSelect and not A.IsMobile) then
							return
						end
						local a5 = aY.Entry
						if not a5 or a5.IsDisabled or a5.IsDivider then
							return
						end
						if not IsMouseInput(a4) then
							return
						end
						aP = true
						aQ = aY.Index
						table.clear(aU)
						for a6, a7 in aN do
							if a7.IsDivider then
								continue
							end
							aU[a7.Value] = aw.Value[a7.Value]
						end
						UpdateDrag(aY.Index)
						if aV then
							aV:Disconnect()
						end
						if aW then
							aW:Disconnect()
						end
						aW = A:GiveSignal(i.InputChanged:Connect(function(a6)
							if not IsMovementInput(a6) and a6 ~= a4 then
								return
							end
							local a7 = a6.Position
							for a8, a9 in aM do
								if a9.Entry and A:MouseIsOverFrame(a9.Button, a7) then
									UpdateDrag(a9.Index)
									break
								end
							end
						end))
						aV = A:GiveSignal(i.InputEnded:Connect(function(a6)
							if a6 ~= a4 and not (IsMouseInput(a6) and a6.UserInputType == a4.UserInputType) then
								return
							end
							aw:Display()
							A:UpdateDependencyBoxes()
							aw:RunChanged()
							StopDragSelect()
						end))
						table.insert(aw.Connections, aV)
						table.insert(aw.Connections, aW)
					end)
				)
				return aY
			end
			function aw:BuildDropdownList()
				aI:Invalidate()
				StopDragSelect()
				RecomputeFilteredEntries()
				if aJ.Menu.CanvasPosition ~= Vector2.zero then
					aJ.Menu.CanvasPosition = Vector2.zero
				end
				aw:RefreshPool()
				aw:RecalculateListSize(#aN)
			end
			local aY = function()
				if #aM > 0 then
					return
				end
				for aY = 1, aL do
					table.insert(aM, CreatePoolRow())
				end
				aw:RefreshPool()
			end
			table.insert(
				aw.Connections,
				aJ.Menu:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					aI:Invalidate()
					aw:RefreshPool()
				end)
			)
			local function ValueExists(aZ)
				if IsDropdownDivider(aZ) then
					return false
				end
				if IsSequentialArray(aw.Values) then
					for a_, a0 in aw.Values do
						if a0 == aZ then
							return true
						end
					end
					return false
				end
				return aw.Values[aZ] ~= nil
			end
			function aw:SetValue(aZ)
				if at.Multi then
					if typeof(aZ) == "string" then
						aZ = if aZ == "" then {} else { [aZ] = true }
					end
					local a_ = {}
					for a0, a1 in aZ or {} do
						if typeof(a1) ~= "boolean" then
							a_[a1] = true
						elseif a1 and ValueExists(a0) then
							a_[a0] = true
						end
					end
					aw.Value = a_
				else
					if ValueExists(aZ) then
						aw.Value = aZ
					elseif not aZ then
						aw.Value = nil
					end
				end
				aw:Display()
				for a_, a0 in aM do
					a0:UpdateButton()
				end
				if not aw.Disabled then
					A:UpdateDependencyBoxes()
				end
				aw:RunChanged()
			end
			function aw:SetValues(aZ)
				aw.Values = aZ
				local a_ = false
				if at.Multi then
					for a0 in aw.Value do
						if not ValueExists(a0) then
							aw.Value[a0] = nil
							a_ = true
						end
					end
				elseif aw.Value ~= nil and not ValueExists(aw.Value) then
					aw.Value = nil
					a_ = true
				end
				aw:BuildDropdownList()
				aw:Display()
				if a_ and not aw.Disabled then
					A:UpdateDependencyBoxes()
				end
				if a_ then
					aw:RunChanged()
				end
			end
			function aw:AddValues(aZ)
				if typeof(aZ) ~= "table" and typeof(aZ) ~= "string" then
					return
				end
				local a_ = not IsSequentialArray(aw.Values)
				if a_ then
					if typeof(aZ) == "string" then
						aw.Values[aZ] = aZ
					elseif IsSequentialArray(aZ) then
						for a0, a1 in aZ do
							aw.Values[a1] = a1
						end
					else
						for a0, a1 in aZ do
							aw.Values[a0] = a1
						end
					end
				else
					if typeof(aZ) == "table" then
						for a0, a1 in aZ do
							table.insert(aw.Values, a1)
						end
					else
						table.insert(aw.Values, aZ)
					end
				end
				aw:BuildDropdownList()
			end
			function aw:SetDisabledValues(aZ)
				aw.DisabledValues = aZ
				aw:BuildDropdownList()
			end
			function aw:AddDisabledValues(aZ)
				if typeof(aZ) == "table" then
					for a_, a0 in aZ do
						table.insert(aw.DisabledValues, a0)
					end
				elseif typeof(aZ) == "string" then
					table.insert(aw.DisabledValues, aZ)
				else
					return
				end
				aw:BuildDropdownList()
			end
			function aw:SetValueImages(aZ)
				if typeof(aZ) ~= "table" then
					return
				end
				aw.ValueImages = aZ
				aw:BuildDropdownList()
			end
			function aw:AddValueImages(aZ)
				if typeof(aZ) ~= "table" then
					return
				end
				for a_, a0 in aZ do
					aw.ValueImages[a_] = a0
				end
				aw:BuildDropdownList()
			end
			function aw:SetDisabled(aZ: boolean)
				aw.Disabled = aZ
				if aw.TooltipTable then
					aw.TooltipTable.Disabled = aw.Disabled
				end
				aJ:Close()
				aD.Active = not aw.Disabled
				aw:UpdateColors()
				A:UpdateAddons(aw)
				A:UpdateDependencyBoxes()
			end
			function aw:SetVisible(aZ: boolean)
				aw.Visible = aZ
				if not aZ then
					aJ:Close()
				end
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			function aw:SetText(aZ: string)
				aw.Text = aZ
				ax.Size = UDim2.new(1, 0, 0, aZ and 39 or 21)
				ay.Text = aZ and aZ or ""
				ay.Visible = not not aZ
			end
			function aw:SetDragSelect(aZ: boolean)
				if not at.Multi or A.IsMobile then
					aZ = false
				end
				aw.DragSelect = aZ == true
				aw:BuildDropdownList()
			end
			local aZ = function()
				if aw.Disabled then
					return
				end
				aY()
				aJ:Toggle()
			end
			table.insert(aw.Connections, az.MouseButton1Click:Connect(aZ))
			table.insert(aw.Connections, aD.MouseButton1Click:Connect(aZ))
			if aF then
				table.insert(aw.Connections, aF:GetPropertyChangedSignal("Text"):Connect(aw.BuildDropdownList))
			end
			local a_ = (function()
				local a_ = {}
				local a0 = at.Default
				if a0 == nil then
					return a_
				end
				local a1 = not IsSequentialArray(aw.Values)
				local function ResolveOne(a2)
					if a1 then
						return aw.Values[a2] ~= nil and a2 or nil
					end
					for a3, a4 in aw.Values do
						if a4 == a2 then
							return a4
						end
					end
					return nil
				end
				local a2 = typeof(a0)
				if a2 == "string" then
					local a3 = ResolveOne(a0)
					if a3 ~= nil then
						table.insert(a_, a3)
					end
				elseif a2 == "table" then
					for a3, a4 in a0 do
						local a5 = ResolveOne(a4)
						if a5 ~= nil then
							table.insert(a_, a5)
						end
					end
				elseif aw.Values[a0] ~= nil and not IsDropdownDivider(aw.Values[a0]) then
					table.insert(a_, a1 and a0 or aw.Values[a0])
				end
				return a_
			end)()
			for a0, a1 in a_ do
				if at.Multi then
					aw.Value[a1] = true
				else
					aw.Value = a1
					break
				end
			end
			if typeof(aw.Tooltip) == "string" or typeof(aw.DisabledTooltip) == "string" then
				aw.TooltipTable = A:AddTooltip(aw.Tooltip, aw.DisabledTooltip, az)
				aw.TooltipTable.Disabled = aw.Disabled
			end
			aw:UpdateColors()
			aw:Display()
			aw:BuildDropdownList()
			QueueResize(au)
			aw.Holder = ax
			aw.Label = ay
			aw.Container = az
			aw.AddSettings = ap.__index.AddSettings
			table.insert(au.Elements, aw)
			aw.Default = a_
			aw.DefaultValues = aw.Values
			v[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				aI:Destroy()
				StopDragSelect()
				if aw.Connections then
					for a0, a1 in aw.Connections do
						a1:Disconnect()
					end
				end
				if aw.Addons then
					for a0 = #aw.Addons, 1, -1 do
						local a1 = table.remove(aw.Addons, a0)
						if a1 and a1.Destroy then
							a1:Destroy()
						end
					end
				end
				if aw.TooltipTable then
					aw.TooltipTable:Destroy()
				end
				if aJ then
					aJ:Destroy()
				end
				if ax then
					ax:Destroy()
				end
				local a0 = table.find(au.Elements, aw)
				if a0 then
					table.remove(au.Elements, a0)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aw
		end
		function ar:AddViewport(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.Viewport)
			local au = self
			local av = au.Container
			local aw, ax = false, false
			local ay, az = nil, 0
			local aA = at.Object
			if at.Clone and typeof(at.Object) == "Instance" then
				if at.Object.Archivable then
					aA = aA:Clone()
				else
					at.Object.Archivable = true
					aA = aA:Clone()
					at.Object.Archivable = false
				end
			end
			local aB = {
				Connections = {},
				Destroyed = false,
				Object = aA :: PVInstance,
				Camera = if not at.Camera then Instance.new("Camera") else at.Camera,
				Interactive = at.Interactive,
				AutoFocus = at.AutoFocus,
				Visible = at.Visible,
				Type = "Viewport",
			}
			assert(
				typeof(aB.Object) == "Instance" and (aB.Object:IsA("BasePart") or aB.Object:IsA("Model")),
				"Instance must be a BasePart or Model."
			)
			assert(
				typeof(aB.Camera) == "Instance" and aB.Camera:IsA("Camera"),
				"Camera must be a valid Camera instance."
			)
			local function GetModelSize(aC)
				if aC:IsA("BasePart") then
					return aC.Size
				end
				return select(2, aC:GetBoundingBox())
			end
			local function FocusCamera()
				local aC = GetModelSize(aB.Object)
				local aD = math.max(aC.X, aC.Y, aC.Z)
				local aE = aD * 2
				local aF = (aB.Object :: PVInstance):GetPivot().Position
				aB.Camera.CFrame = CFrame.new(aF + Vector3.new(0, aD / 2, aE), aF)
			end
			local function GetPivotPosition()
				return (aB.Object :: PVInstance):GetPivot().Position
			end
			local function OrbitCamera(aC: number, aD: number)
				local aE = GetPivotPosition()
				local aF = aB.Camera
				local aG = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), aC)
				aF.CFrame = CFrame.new(aE) * aG * CFrame.new(-aE) * aF.CFrame
				local aH = CFrame.fromAxisAngle(aF.CFrame.RightVector, aD)
				local aI = CFrame.new(aE) * aH * CFrame.new(-aE) * aF.CFrame
				if aI.UpVector.Y > 0.1 then
					aF.CFrame = aI
				end
			end
			local function ZoomCamera(aC: number)
				aB.Camera.CFrame += aB.Camera.CFrame.LookVector * aC
			end
			local aC = New(
				"Frame",
				{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, at.Height), Visible = aB.Visible, Parent = av }
			)
			local aD = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundColor3 = "MainColor",
					BorderColor3 = "OutlineColor",
					BorderSizePixel = 1,
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.fromScale(1, 1),
					Parent = aC,
				}
			)
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 3),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
					PaddingTop = UDim.new(0, 4),
					Parent = aD,
				}
			)
			local aE = New("ViewportFrame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Parent = aD,
				CurrentCamera = aB.Camera,
				Active = aB.Interactive,
			})
			table.insert(
				aB.Connections,
				aE.MouseEnter:Connect(function()
					if not aB.Interactive then
						return
					end
					for aF, aG in au.Tab.Sides do
						aG.ScrollingEnabled = false
					end
				end)
			)
			table.insert(
				aB.Connections,
				aE.MouseLeave:Connect(function()
					if not aB.Interactive then
						return
					end
					for aF, aG in au.Tab.Sides do
						aG.ScrollingEnabled = true
					end
				end)
			)
			table.insert(
				aB.Connections,
				aE.InputBegan:Connect(function(aF)
					if not aB.Interactive then
						return
					end
					if
						aF.UserInputType == Enum.UserInputType.MouseButton2
						or (aF.UserInputType == Enum.UserInputType.Touch and not ax)
					then
						aw = true
						ay = aF.Position
					end
				end)
			)
			table.insert(
				aB.Connections,
				i.InputEnded:Connect(function(aF)
					if A.Unloaded then
						return
					end
					if not aB.Interactive then
						return
					end
					if
						aF.UserInputType == Enum.UserInputType.MouseButton2
						or aF.UserInputType == Enum.UserInputType.Touch
					then
						aw = false
					end
				end)
			)
			table.insert(
				aB.Connections,
				i.InputChanged:Connect(function(aF)
					if A.Unloaded then
						return
					end
					if not aB.Interactive or not aw or ax then
						return
					end
					if
						aF.UserInputType == Enum.UserInputType.MouseMovement
						or aF.UserInputType == Enum.UserInputType.Touch
					then
						local aG = aF.Position - ay
						ay = aF.Position
						OrbitCamera(-aG.X * 0.01, -aG.Y * 0.01)
					end
				end)
			)
			table.insert(
				aB.Connections,
				aE.InputChanged:Connect(function(aF)
					if not aB.Interactive then
						return
					end
					if aF.UserInputType == Enum.UserInputType.MouseWheel then
						ZoomCamera(aF.Position.Z * 2)
					end
				end)
			)
			table.insert(
				aB.Connections,
				i.TouchPinch:Connect(function(aF, aG, aH, aI)
					if A.Unloaded then
						return
					end
					if not aB.Interactive or not A:MouseIsOverFrame(aE, aF[1]) then
						return
					end
					if aI == Enum.UserInputState.Begin then
						ax = true
						aw = false
						az = (aF[1] - aF[2]).Magnitude
					elseif aI == Enum.UserInputState.Change then
						local aJ = (aF[1] - aF[2]).Magnitude
						local aK = (aJ - az) * 0.1
						az = aJ
						ZoomCamera(aK)
					elseif aI == Enum.UserInputState.End or aI == Enum.UserInputState.Cancel then
						ax = false
					end
				end)
			);
			(aB.Object :: PVInstance).Parent = aE
			if aB.AutoFocus then
				FocusCamera()
			end
			function aB:SetObject(aF: Instance, aH: boolean?)
				assert(aF, "Object cannot be nil.")
				if aH then
					aF = aF:Clone()
				end
				if aB.Object then
					aB.Object:Destroy()
				end
				aB.Object = aF;
				(aB.Object :: PVInstance).Parent = aE
				QueueResize(au)
			end
			function aB:SetHeight(aF: number)
				assert(aF > 0, "Height must be greater than 0.")
				aC.Size = UDim2.new(1, 0, 0, aF)
				QueueResize(au)
			end
			function aB:Focus()
				if not aB.Object then
					return
				end
				FocusCamera()
			end
			function aB:SetCamera(aF: Instance)
				assert(aF and typeof(aF) == "Instance" and aF:IsA("Camera"), "Camera must be a valid Camera instance.")
				aB.Camera = aF
				aE.CurrentCamera = aF
			end
			function aB:SetCameraCFrame(aF: CFrame)
				assert(typeof(aF) == "CFrame", "CFrame must be a valid CFrame.")
				aB.Camera.CFrame = aF
			end
			function aB:GetCameraCFrame(): CFrame
				return aB.Camera.CFrame
			end
			function aB:Rotate(aF: number, aH: number?)
				if not aB.Object then
					return
				end
				OrbitCamera(math.rad(aF or 0), math.rad(aH or 0))
			end
			function aB:Zoom(aF: number)
				assert(typeof(aF) == "number", "Amount must be a number.")
				ZoomCamera(aF)
			end
			function aB:LookAt(aF: Vector3?)
				if not aF and not aB.Object then
					return
				end
				aB.Camera.CFrame = CFrame.lookAt(aB.Camera.CFrame.Position, aF or GetPivotPosition())
			end
			function aB:SetDistance(aF: number)
				assert(typeof(aF) == "number" and aF > 0, "Distance must be greater than 0.")
				if not aB.Object then
					return
				end
				local aH = GetPivotPosition()
				local aI = aB.Camera.CFrame.Position - aH
				local aJ = aI.Magnitude > 0 and aI.Unit or -aB.Camera.CFrame.LookVector
				aB.Camera.CFrame = CFrame.lookAt(aH + aJ * aF, aH)
			end
			function aB:GetDistance(): number
				if not aB.Object then
					return 0
				end
				return (aB.Camera.CFrame.Position - GetPivotPosition()).Magnitude
			end
			function aB:SetFieldOfView(aF: number)
				assert(typeof(aF) == "number", "FieldOfView must be a number.")
				aB.Camera.FieldOfView = math.clamp(aF, 1, 120)
			end
			function aB:SetInteractive(aF: boolean)
				aB.Interactive = aF
				aE.Active = aF
			end
			function aB:SetVisible(aF: boolean)
				aB.Visible = aF
				aC.Visible = aB.Visible
				QueueResize(au)
			end
			QueueResize(au)
			aB.Holder = aC
			table.insert(au.Elements, aB)
			v[as] = aB
			function aB:Destroy()
				aB.Destroyed = true
				if aB.Connections then
					for aF, aH in aB.Connections do
						aH:Disconnect()
					end
				end
				if aC then
					aC:Destroy()
				end
				local aF = table.find(au.Elements, aB)
				if aF then
					table.remove(au.Elements, aF)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aB
		end
		function ar:AddImage(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.Image)
			local au = self
			local av = au.Container
			local aw = {
				Connections = {},
				Destroyed = false,
				Image = at.Image,
				Color = at.Color,
				RectOffset = at.RectOffset,
				RectSize = at.RectSize,
				Height = at.Height,
				ScaleType = at.ScaleType,
				Transparency = at.Transparency,
				BackgroundTransparency = at.BackgroundTransparency,
				Visible = at.Visible,
				Type = "Image",
			}
			local ax = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, at.Height),
				Visible = aw.Visible,
				Parent = av,
			})
			local ay = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundColor3 = "MainColor",
					BackgroundTransparency = aw.BackgroundTransparency,
					ClipsDescendants = true,
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.fromScale(1, 1),
					Parent = ax,
				}
			)
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = ay }))
			New("UIStroke", { Color = "OutlineColor", Parent = ay })
			New("UIPadding", {
				PaddingBottom = UDim.new(0, 3),
				PaddingLeft = UDim.new(0, 8),
				PaddingRight = UDim.new(0, 8),
				PaddingTop = UDim.new(0, 4),
				Parent = ay,
			})
			local az = A:GetCustomIcon(aw.Image)
			assert(az, [[Image must be a valid Roblox asset or a valid URL or a valid lucide icon.]])
			local aA = New(
				"ImageLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					ImageTransparency = aw.Transparency,
					ImageColor3 = aw.Color,
					ScaleType = aw.ScaleType,
					Parent = ay,
				}
			)
			FillInstance(ImageContent(az), aA)
			function aw:SetHeight(aB: number)
				assert(aB > 0, "Height must be greater than 0.")
				aw.Height = aB
				ax.Size = UDim2.new(1, 0, 0, aB)
				QueueResize(au)
			end
			function aw:SetImage(aB: string)
				assert(typeof(aB) == "string", "Image must be a string.")
				local aC = A:GetCustomIcon(aB)
				assert(aC, [[Image must be a valid Roblox asset or a valid URL or a valid lucide icon.]])
				aw.RectOffset = aC.ImageRectOffset
				aw.RectSize = aC.ImageRectSize
				FillInstance(ImageContent(aC), aA)
				aw.Image = aC.Url
			end
			function aw:SetColor(aB: Color3)
				assert(typeof(aB) == "Color3", "Color must be a Color3 value.")
				aA.ImageColor3 = aB
				aw.Color = aB
			end
			function aw:SetRectOffset(aB: Vector2)
				assert(typeof(aB) == "Vector2", "RectOffset must be a Vector2 value.")
				aA.ImageRectOffset = aB
				aw.RectOffset = aB
			end
			function aw:SetRectSize(aB: Vector2)
				assert(typeof(aB) == "Vector2", "RectSize must be a Vector2 value.")
				aA.ImageRectSize = aB
				aw.RectSize = aB
			end
			function aw:SetScaleType(aB: Enum.ScaleType)
				assert(typeof(aB) == "EnumItem" and aB:IsA("ScaleType"), "ScaleType must be a valid Enum.ScaleType.")
				aA.ScaleType = aB
				aw.ScaleType = aB
			end
			function aw:SetTransparency(aB: number)
				assert(typeof(aB) == "number", "Transparency must be a number between 0 and 1.")
				assert(aB >= 0 and aB <= 1, "Transparency must be between 0 and 1.")
				aA.ImageTransparency = aB
				aw.Transparency = aB
			end
			function aw:SetVisible(aB: boolean)
				aw.Visible = aB
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			QueueResize(au)
			aw.Holder = ax
			table.insert(au.Elements, aw)
			v[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if ax then
					ax:Destroy()
				end
				local aB = table.find(au.Elements, aw)
				if aB then
					table.remove(au.Elements, aB)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aw
		end
		function ar:AddVideo(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.Video)
			local au = self
			local av = au.Container
			local aw = {
				Connections = {},
				Destroyed = false,
				Video = at.Video,
				Looped = at.Looped,
				Playing = at.Playing,
				Volume = at.Volume,
				Height = at.Height,
				Visible = at.Visible,
				Type = "Video",
			}
			local ax = New(
				"Frame",
				{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, at.Height), Visible = aw.Visible, Parent = av }
			)
			local ay = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundColor3 = "MainColor",
					BorderColor3 = "OutlineColor",
					BorderSizePixel = 1,
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.fromScale(1, 1),
					Parent = ax,
				}
			)
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 3),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
					PaddingTop = UDim.new(0, 4),
					Parent = ay,
				}
			)
			local az = New(
				"VideoFrame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Video = aw.Video,
					Looped = aw.Looped,
					Volume = aw.Volume,
					Parent = ay,
				}
			)
			az.Playing = aw.Playing
			function aw:SetHeight(aA: number)
				assert(aA > 0, "Height must be greater than 0.")
				aw.Height = aA
				ax.Size = UDim2.new(1, 0, 0, aA)
				QueueResize(au)
			end
			function aw:SetVideo(aA: string)
				assert(typeof(aA) == "string", "Video must be a string.")
				az.Video = aA
				aw.Video = aA
			end
			function aw:SetLooped(aA: boolean)
				assert(typeof(aA) == "boolean", "Looped must be a boolean.")
				az.Looped = aA
				aw.Looped = aA
			end
			function aw:SetVolume(aA: number)
				assert(typeof(aA) == "number", "Volume must be a number between 0 and 10.")
				az.Volume = aA
				aw.Volume = aA
			end
			function aw:SetPlaying(aA: boolean)
				assert(typeof(aA) == "boolean", "Playing must be a boolean.")
				az.Playing = aA
				aw.Playing = aA
			end
			function aw:Play()
				az.Playing = true
				aw.Playing = true
			end
			function aw:Pause()
				az.Playing = false
				aw.Playing = false
			end
			function aw:SetVisible(aA: boolean)
				aw.Visible = aA
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			QueueResize(au)
			aw.Holder = ax
			aw.VideoFrame = az
			table.insert(au.Elements, aw)
			v[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for aA, aB in aw.Connections do
						aB:Disconnect()
					end
				end
				if ax then
					ax:Destroy()
				end
				local aA = table.find(au.Elements, aw)
				if aA then
					table.remove(au.Elements, aA)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aw
		end
		function ar:AddUIPassthrough(as, at)
			if self.Destroyed then
				return nil
			end
			at = A:Validate(at, B.UIPassthrough)
			local au = self
			local av = au.Container
			assert(at.Instance, "Instance must be provided.")
			assert(
				typeof(at.Instance) == "Instance" and at.Instance:IsA("GuiBase2d"),
				"Instance must inherit from GuiBase2d."
			)
			assert(typeof(at.Height) == "number" and at.Height > 0, "Height must be a number greater than 0.")
			local aw = {
				Connections = {},
				Destroyed = false,
				Instance = at.Instance,
				Height = at.Height,
				Visible = at.Visible,
				Type = "UIPassthrough",
			}
			local ax = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, at.Height),
				Visible = aw.Visible,
				Parent = av,
			})
			aw.Instance.Parent = ax
			QueueResize(au)
			function aw:SetHeight(ay: number)
				assert(typeof(ay) == "number" and ay > 0, "Height must be a number greater than 0.")
				aw.Height = ay
				ax.Size = UDim2.new(1, 0, 0, ay)
				QueueResize(au)
			end
			function aw:SetInstance(ay: Instance)
				assert(ay, "Instance must be provided.")
				assert(typeof(ay) == "Instance" and ay:IsA("GuiBase2d"), "Instance must inherit from GuiBase2d.")
				if aw.Instance then
					aw.Instance.Parent = nil
				end
				aw.Instance = ay
				aw.Instance.Parent = ax
			end
			function aw:SetVisible(ay: boolean)
				aw.Visible = ay
				ax.Visible = aw.Visible
				QueueResize(au)
			end
			aw.Holder = ax
			table.insert(au.Elements, aw)
			v[as] = aw
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for ay, az in aw.Connections do
						az:Disconnect()
					end
				end
				if ax then
					ax:Destroy()
				end
				local ay = table.find(au.Elements, aw)
				if ay then
					table.remove(au.Elements, ay)
				end
				QueueResize(au)
				v[as] = nil
			end
			return aw
		end
		function ar:AddDependencyBox()
			if self.Destroyed then
				return nil
			end
			local as = self
			local at = as.Container
			local au
			local av
			do
				au = New(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Parent = at }
				)
				av = New("UIListLayout", { Padding = UDim.new(0, 8), Parent = au })
			end
			local aw = {
				Connections = {},
				Destroyed = false,
				Visible = false,
				Dependencies = {},
				Holder = au,
				Container = au,
				Elements = {},
				DependencyBoxes = {},
			}
			function aw:Resize()
				au.Size = UDim2.new(1, 0, 0, av.AbsoluteContentSize.Y / A.DPIScale)
				QueueResize(as)
			end
			function aw:Update(ax)
				for ay, az in aw.Dependencies do
					local aA = az[1]
					local aB = az[2]
					if aA.Disabled then
						au.Visible = false
						aw.Visible = false
						return
					end
					if aA.Type == "Toggle" and aA.Value ~= aB then
						au.Visible = false
						aw.Visible = false
						return
					elseif aA.Type == "Dropdown" then
						if typeof(aA.Value) == "table" then
							if not aA.Value[aB] then
								au.Visible = false
								aw.Visible = false
								return
							end
						else
							if aA.Value ~= aB then
								au.Visible = false
								aw.Visible = false
								return
							end
						end
					end
				end
				aw.Visible = true
				au.Visible = true
				if not A.Searching then
					QueueResize(aw)
				elseif not ax then
					QueueSearchUpdate()
				end
			end
			table.insert(
				aw.Connections,
				av:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					if not aw.Visible then
						return
					end
					QueueResize(aw)
				end)
			)
			function aw:SetupDependencies(ax)
				for ay, az in ax do
					assert(typeof(az) == "table", "Dependency should be a table.")
					assert(az[1] ~= nil, "Dependency is missing element.")
					assert(az[2] ~= nil, "Dependency is missing expected value.")
				end
				aw.Dependencies = ax
				aw:Update()
			end
			table.insert(
				aw.Connections,
				au:GetPropertyChangedSignal("Visible"):Connect(function()
					QueueResize(aw)
				end)
			)
			setmetatable(aw, aq)
			table.insert(as.DependencyBoxes, aw)
			table.insert(A.DependencyBoxes, aw)
			function aw:Destroy()
				aw.Destroyed = true
				if aw.Connections then
					for ax, ay in aw.Connections do
						ay:Disconnect()
					end
				end
				for ax, ay in table.clone(aw.Elements) do
					if ay.Destroy then
						ay:Destroy()
					end
				end
				for ax, ay in aw.DependencyBoxes do
					if ay.Destroy then
						ay:Destroy()
					end
				end
				if au then
					au:Destroy()
				end
				local ax = table.find(as.DependencyBoxes, aw)
				if ax then
					table.remove(as.DependencyBoxes, ax)
				end
				local ay = table.find(A.DependencyBoxes, aw)
				if ay then
					table.remove(A.DependencyBoxes, ay)
				end
			end
			return aw
		end
		function ar:AddDependencyGroupbox()
			if self.Destroyed then
				return nil
			end
			local as = self
			local at = as.Tab
			local au = as.BoxHolder
			local av
			local aw
			do
				av = New("Frame", {
					BackgroundColor3 = "BackgroundColor",
					Size = UDim2.fromScale(1, 0),
					Visible = false,
					Parent = au,
				})
				table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = av }))
				A:AddOutline(av)
				aw = New("UIListLayout", { Padding = UDim.new(0, 8), Parent = av })
				New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, 7),
						PaddingLeft = UDim.new(0, 7),
						PaddingRight = UDim.new(0, 7),
						PaddingTop = UDim.new(0, 7),
						Parent = av,
					}
				)
			end
			local ax = {
				Connections = {},
				Destroyed = false,
				Visible = false,
				Dependencies = {},
				BoxHolder = au,
				Holder = av,
				Container = av,
				Tab = at,
				Elements = {},
				DependencyBoxes = {},
			}
			function ax:Resize()
				av.Size = UDim2.new(1, 0, 0, (aw.AbsoluteContentSize.Y / A.DPIScale) + 18)
				if as.RefreshBoxHolderLayout then
					as.RefreshBoxHolderLayout()
				end
			end
			function ax:Update(ay)
				for az, aA in ax.Dependencies do
					local aB = aA[1]
					local aC = aA[2]
					if aB.Disabled then
						av.Visible = false
						ax.Visible = false
						return
					end
					if aB.Type == "Toggle" and aB.Value ~= aC then
						av.Visible = false
						ax.Visible = false
						return
					elseif aB.Type == "Dropdown" then
						if typeof(aB.Value) == "table" then
							if not aB.Value[aC] then
								av.Visible = false
								ax.Visible = false
								return
							end
						else
							if aB.Value ~= aC then
								av.Visible = false
								ax.Visible = false
								return
							end
						end
					end
				end
				ax.Visible = true
				if not A.Searching then
					av.Visible = true
					ax:Resize()
				elseif not ay then
					QueueSearchUpdate()
				end
			end
			function ax:SetupDependencies(ay)
				for az, aA in ay do
					assert(typeof(aA) == "table", "Dependency should be a table.")
					assert(aA[1] ~= nil, "Dependency is missing element.")
					assert(aA[2] ~= nil, "Dependency is missing expected value.")
				end
				ax.Dependencies = ay
				ax:Update()
			end
			setmetatable(ax, aq)
			table.insert(at.DependencyGroupboxes, ax)
			table.insert(A.DependencyBoxes, ax :: any)
			function ax:Destroy()
				ax.Destroyed = true
				if ax.Connections then
					for ay, az in ax.Connections do
						az:Disconnect()
					end
				end
				for ay, az in table.clone(ax.Elements) do
					if az.Destroy then
						az:Destroy()
					end
				end
				for ay, az in ax.DependencyBoxes do
					if az.Destroy then
						az:Destroy()
					end
				end
				if av then
					av:Destroy()
				end
				local ay = table.find(at.DependencyGroupboxes, ax)
				if ay then
					table.remove(at.DependencyGroupboxes, ay)
				end
				local az = table.find(A.DependencyBoxes, ax)
				if az then
					table.remove(A.DependencyBoxes, az)
				end
			end
			return ax
		end
		aq.__index = ar
		aq.__namecall = function(as, at, ...)
			return ar[at](...)
		end
	end
	function A:SetFont(ar)
		if typeof(ar) == "EnumItem" then
			ar = Font.fromEnum(ar :: any)
		end
		A.Scheme.Font = ar
		A:UpdateColorsUsingRegistry()
		for as, at in s do
			if at.DoesWrap then
				at:Display()
				at.Parent:Resize()
			end
		end
		if A.Window and A.Window.RefreshTitleSize then
			A.Window:RefreshTitleSize()
		end
	end
	function A:SetBackgroundImage(ar: string | number)
		assert(typeof(ar) == "string" or typeof(ar) == "number", "Expected string/number got " .. typeof(ar))
		A.Scheme.BackgroundImage = ar
		if A.Window then
			A.Window:SetBackgroundImage(ar)
		end
		A:UpdateColorsUsingRegistry()
	end
	local function GetNotifySide(): (boolean, boolean)
		local ar = tostring(A.NotifySide):lower()
		return ar:find("left") ~= nil, ar:find("bottom") ~= nil
	end
	function A:UpdateNotificationPositions(ar: boolean?)
		local as, at = GetNotifySide()
		local au, av, aw = as and 0 or 1, at and 1 or 0, at and -1 or 1
		local ax = 0
		for ay, az in W do
			local aA = A.Notifications[az]
			if not (aA and az.Parent) then
				continue
			end
			local aB = UDim2.new(au, 0, av, ax * aw)
			if ar or not aA.PositionInitialized then
				az.Position = aB
				aA.PositionInitialized = true
			elseif az.Position ~= aB then
				l:Create(az, A.NotifyTweenInfo, { Position = aB }):Play()
			end
			ax = ax + az.AbsoluteSize.Y / A.DPIScale + 8
		end
	end
	function A:SetNotifySide(ar: "Left" | "Right" | "TopLeft" | "TopRight" | "BottomLeft" | "BottomRight" | string)
		A.NotifySide = ar
		local as, at = GetNotifySide()
		local au = Vector2.new(as and 0 or 1, at and 1 or 0)
		V.AnchorPoint = au
		V.Position = UDim2.new(au.X, as and 6 or -6, au.Y, at and -6 or 6)
		for av in A.Notifications do
			if not (av and av.Parent) then
				continue
			end
			av.AnchorPoint = au
		end
		if A.UpdateNotificationPositions then
			A:UpdateNotificationPositions(true)
		end
	end
	function A:Notify(...)
		local ar = {}
		local as = select(1, ...)
		if typeof(as) == "table" then
			ar.Title = tostring(as.Title)
			ar.TitleColor = as.TitleColor
			ar.Description = tostring(as.Description)
			ar.DescriptionColor = as.DescriptionColor
			ar.Time = as.Time or 5
			ar.SoundId = as.SoundId
			ar.Steps = as.Steps
			ar.Persist = as.Persist
			ar.Callback = typeof(as.Callback) == "function" and as.Callback or nil
			ar.Closable = as.Closable == true
			ar.Icon = as.Icon
			ar.BigIcon = as.BigIcon
			ar.IconColor = as.IconColor
			ar.Volume = tonumber(as.Volume) or 3
		else
			ar.Description = tostring(as)
			ar.Time = select(2, ...) or 5
			ar.SoundId = select(3, ...)
			ar.Volume = select(4, ...) or 3
		end
		ar.Destroyed = false
		local at = false
		local au = nil
		if typeof(ar.Time) == "Instance" then
			au = ar.Time.Destroying:Connect(function()
				at = true
				au:Disconnect()
				au = nil
			end)
		end
		local av, aw = GetNotifySide()
		local ax = New(
			"Frame",
			{
				AnchorPoint = Vector2.new(av and 0 or 1, aw and 1 or 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(0, 0),
				Visible = false,
				Parent = V,
			}
		)
		local ay = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = "MainColor",
			Position = av and UDim2.new(-1, -8, 0, 0) or UDim2.new(1, 8, 0, 0),
			Size = UDim2.new(1, 0, 0, 0),
			ZIndex = 5,
			Parent = ax,
		})
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = ay }))
		A:AddOutline(ay)
		local az = New(
			"Frame",
			{ AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), Parent = ay }
		)
		New("UIListLayout", { Padding = UDim.new(0, 4), Parent = az })
		New("UIPadding", {
			PaddingBottom = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8),
			PaddingTop = UDim.new(0, 8),
			Parent = az,
		})
		local aA
		if ar.Closable then
			aA = A:CreateIcon(
				af,
				{
					AnchorPoint = Vector2.new(1, 0),
					ImageColor3 = "FontColor",
					ImageTransparency = 0.5,
					Position = UDim2.new(1, -8, 0, 8),
					Size = UDim2.fromOffset(14, 14),
					ZIndex = 6,
					Parent = ay,
				},
				true
			)
			aA.MouseEnter:Connect(function()
				TweenIcon(aA, {
					ImageTransparency = 0,
				})
			end)
			aA.MouseLeave:Connect(function()
				TweenIcon(aA, {
					ImageTransparency = 0.5,
				})
			end)
			aA.MouseButton1Click:Connect(function()
				ar:Destroy("user")
			end)
		end
		local aB = New(
			"Frame",
			{ BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0), Parent = az }
		)
		if ar.BigIcon then
			New(
				"UIListLayout",
				{
					Padding = UDim.new(0, 8),
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Parent = aB,
				}
			)
		end
		local aC
		if ar.BigIcon then
			local aD = A:GetCustomIcon(ar.BigIcon)
			if aD then
				aC = A:CreateIcon(
					aD,
					{ Size = UDim2.fromOffset(24, 24), ImageColor3 = ar.IconColor or "AccentColor", Parent = aB }
				)
			end
		end
		local aD = New(
			"Frame",
			{ BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0), Parent = aB }
		)
		New("UIListLayout", { Padding = UDim.new(0, 4), Parent = aD })
		local aE
		if ar.Title then
			aE = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), Parent = aD })
		end
		local aF
		if ar.Icon and aE then
			local aH = A:GetCustomIcon(ar.Icon)
			if aH then
				aF = A:CreateIcon(
					aH,
					{
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, 0, 0.5, 1),
						Size = UDim2.fromOffset(15, 15),
						ImageColor3 = ar.IconColor or "FontColor",
						Parent = aE,
					}
				)
			end
		end
		local aH
		local aI
		local aJ = 0
		local aK = 0
		local aL
		if ar.Title then
			aH = New(
				"TextLabel",
				{
					AutomaticSize = Enum.AutomaticSize.None,
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, (aF and 21 or 0), 0.5, 0),
					Size = UDim2.fromScale(0, 0),
					Text = ar.Title,
					TextColor3 = ar.TitleColor or "FontColor",
					TextSize = 15,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextWrapped = true,
					Parent = aE,
				}
			)
		end
		if ar.Description then
			aI = New(
				"TextLabel",
				{
					AutomaticSize = Enum.AutomaticSize.None,
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(0, 0),
					Text = ar.Description,
					TextColor3 = ar.DescriptionColor or "FontColor",
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					Parent = aD,
				}
			)
		end
		function ar:Resize()
			local aM = aC and 32 or 0
			local aN = aF and 21 or 0
			local aO = ar.Closable and 20 or 0
			local aP = math.max(40, (V.AbsoluteSize.X / A.DPIScale) - 24 - aM - aO)
			if aH then
				local aQ, aR = A:GetTextBounds(aH.Text, aH.FontFace, aH.TextSize, aP - aN)
				aH.Size = UDim2.fromOffset(aQ, aR)
				aJ = aQ + aN
				aE.Size = UDim2.fromOffset(aJ, math.max(aR, aF and 16 or 0))
			end
			if aI then
				local aQ, aR = A:GetTextBounds(aI.Text, aI.FontFace, aI.TextSize, aP)
				aI.Size = UDim2.fromOffset(aQ, aR)
				aK = aQ
			end
			ax.Size = UDim2.fromOffset(math.max(aJ, aK) + 24 + aM + aO, 0)
			if A.Notifications[ax] then
				task.defer(function()
					if ar.Destroyed or not ax.Parent then
						return
					end
					if ax.AbsoluteSize.Y <= 0 then
						task.defer(function()
							if ar.Destroyed or not ax.Parent then
								return
							end
							A:UpdateNotificationPositions(true)
						end)
						return
					end
					A:UpdateNotificationPositions(true)
				end)
			end
		end
		function ar:ChangeTitle(aM)
			if aH then
				ar.Title = tostring(aM)
				aH.Text = ar.Title
				ar:Resize()
			end
		end
		function ar:ChangeDescription(aM)
			if aI then
				ar.Description = tostring(aM)
				aI.Text = ar.Description
				ar:Resize()
			end
		end
		function ar:ChangeStep(aM)
			if aL and ar.Steps then
				aM = math.clamp(aM or 0, 0, ar.Steps)
				aL.Size = UDim2.fromScale(aM / ar.Steps, 1)
			end
		end
		function ar:Destroy(aM)
			if ar.Destroyed then
				return
			end
			aM = aM or "script"
			ar.Destroyed = true
			if ar.Callback then
				pcall(ar.Callback, aM)
			end
			if typeof(ar.Time) == "Instance" then
				pcall(ar.Time.Destroy, ar.Time)
			end
			if au then
				au:Disconnect()
			end
			if ax then
				local aN = table.find(W, ax)
				if aN then
					table.remove(W, aN)
				end
			end
			A:UpdateNotificationPositions()
			l:Create(
				ay,
				A.NotifyTweenInfo,
				{ Position = GetNotifySide() and UDim2.new(-1, -8, 0, -2) or UDim2.new(1, 8, 0, -2) }
			):Play()
			task.delay(A.NotifyTweenInfo.Time, function()
				A.Notifications[ax] = nil
				ax:Destroy()
			end)
		end
		local aM = New(
			"Frame",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 7),
				Visible = (ar.Persist ~= true and typeof(ar.Time) ~= "Instance") or typeof(ar.Steps) == "number",
				Parent = az,
			}
		)
		local aN = New(
			"Frame",
			{
				BackgroundColor3 = "BackgroundColor",
				BorderColor3 = "OutlineColor",
				BorderSizePixel = 1,
				Position = UDim2.fromOffset(0, 3),
				Size = UDim2.new(1, 0, 0, 2),
				Parent = aM,
			}
		)
		aL = New("Frame", { BackgroundColor3 = "AccentColor", Size = UDim2.fromScale(1, 1), Parent = aN })
		if typeof(ar.Time) == "Instance" then
			aL.Size = UDim2.fromScale(0, 1)
		end
		if ar.SoundId then
			local aO = ar.SoundId
			if typeof(aO) == "number" then
				aO = string.format("rbxassetid://%d", aO)
			end
			New("Sound", { SoundId = aO, Volume = tonumber(ar.Volume) or 3, PlayOnRemove = true, Parent = h }):Destroy()
		end
		ar.Holder = ay
		table.insert(W, ax)
		A.Notifications[ax] = ar
		ar:Resize()
		ax.Visible = true
		l:Create(ay, A.NotifyTweenInfo, { Position = UDim2.fromOffset(0, 0) }):Play()
		task.defer(function()
			if not ar.Destroyed then
				A:UpdateNotificationPositions(true)
			end
		end)
		task.delay(A.NotifyTweenInfo.Time, function()
			if ar.Persist then
				return
			elseif typeof(ar.Time) == "Instance" then
				repeat
					task.wait()
				until at or ar.Destroyed
			else
				l:Create(
					aL,
					TweenInfo.new(ar.Time, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
					{ Size = UDim2.fromScale(0, 1) }
				):Play()
				task.wait(ar.Time)
			end
			ar:Destroy("timer")
		end)
		return ar
	end
	function A:CreateWindow(ar)
		ar = A:Validate(ar, B.Window)
		local as: Vector2 = workspace.CurrentCamera.ViewportSize
		if g:IsStudio() and as.X <= 5 and as.Y <= 5 then
			repeat
				as = workspace.CurrentCamera.ViewportSize
				task.wait()
			until as.X > 5 and as.Y > 5
		end
		local at = as.X - 64
		local au = as.Y - 64
		A.OriginalMinSize = Vector2.new(math.min(A.OriginalMinSize.X, at), math.min(A.OriginalMinSize.Y, au))
		A.MinSize = Vector2.new(math.min(ar.MinContainerWidth, at), A.OriginalMinSize.Y)
		ar.Size = UDim2.fromOffset(
			math.clamp(ar.Size.X.Offset, A.MinSize.X, at),
			math.clamp(ar.Size.Y.Offset, A.MinSize.Y, au)
		)
		if typeof(ar.Font) == "EnumItem" then
			ar.Font = Font.fromEnum(ar.Font :: any)
		end
		ar.CornerRadius = math.min(ar.CornerRadius, 20)
		local av = ar.TabButtonsStyle
		if ar.Compact ~= nil then
			ar.SidebarCompacted = ar.Compact
		end
		if ar.SidebarMinWidth ~= nil then
			ar.MinSidebarWidth = ar.SidebarMinWidth
		end
		ar.MinSidebarWidth = math.max(64 + av.Padding * 2, ar.MinSidebarWidth)
		ar.SidebarCompactWidth = math.max(40 + av.Padding * 2, ar.SidebarCompactWidth)
		ar.SidebarCollapseThreshold = math.clamp(ar.SidebarCollapseThreshold, 0.1, 0.9)
		ar.CompactWidthActivation = math.max(40 + av.Padding * 2, ar.CompactWidthActivation)
		ar.SnapDistance = math.max(0, ar.SnapDistance)
		ar.SnapMargin = math.max(0, ar.SnapMargin)
		A.CornerRadius = ar.CornerRadius
		A:SetNotifySide(ar.NotifySide)
		A.ShowCustomCursor = ar.ShowCustomCursor
		A.Scheme.Font = ar.Font
		A.ToggleKeybind = ar.ToggleKeybind
		A.GlobalSearch = ar.GlobalSearch
		A.Animations = ar.Animations
		A.TabTransitionInfo =
			TweenInfo.new(math.max(0, ar.TabTransitionTime or 0.22), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		A.TabSwipeOffset = math.max(1, ar.TabSwipeOffset or 26)
		A.TabSwipeFrom = ar.TabSwipeFrom or "right"
		local aw = ar.SearchbarSize == UDim2.fromScale(1, 1)
		local ax
		local ay
		local az
		local aA
		local aB
		local aC
		local aD
		local aE
		local aF
		local aH
		local aI
		local aJ
		local aK
		local aL
		local aM = false
		local aN
		local aO
		local aP
		local aQ
		local aR = {
			Enabled = ar.Snapping,
			Distance = ar.SnapDistance,
			Margin = ar.SnapMargin,
			AvoidCoreGui = ar.SnapAvoidCoreGui,
		}
		local aS = math.ceil(ar.Size.X.Offset * 0.3)
		local aT = ar.SidebarCompacted
		local aU = aS
		local aV
		do
			local aW, aX, aY, aZ, a_ = A:AddDraggableMenu("Keybinds")
			aW.AnchorPoint = Vector2.new(0, 0.5)
			aW.Position = UDim2.new(0, 6, 0.5, 0)
			aW.Visible = false
			a_.PaddingRight = UDim.new(0, 34)
			local a0 = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(1, 0.5),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -8, 0, 17),
					Size = UDim2.fromOffset(0, 22),
					ZIndex = 2,
					Parent = aW,
				}
			)
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 4),
					Parent = a0,
				}
			)
			local a1 = A:CreateIcon(
				ag,
				{ ImageColor3 = "FontColor", LayoutOrder = 1, Size = UDim2.fromOffset(18, 18), Visible = false, ZIndex = 2, Parent = a0 },
				true
			)
			local a2 = A:CreateIcon(
				Y,
				{ ImageColor3 = "FontColor", LayoutOrder = 2, Rotation = 180, Size = UDim2.fromOffset(18, 18), ZIndex = 2, Parent = a0 },
				true
			)
			local a3, a4, a5, a6, a7 = A:AddDraggableMenu("Visible Keybinds")
			a3.Visible = false
			a7.PaddingRight = UDim.new(0, 34)
			local a8 = A:CreateIcon(af, {
				AnchorPoint = Vector2.new(1, 0.5),
				ImageColor3 = "FontColor",
				Position = UDim2.new(1, -8, 0, 17),
				Size = UDim2.fromOffset(18, 18),
				ZIndex = 2,
				Parent = a3,
			}, true)
			local a9 = {
				VisibilityControl = false,
				Collapsed = false,
				SettingsOpen = false,
				Frame = aW,
				Container = aX,
				SettingsFrame = a3,
				SettingsContainer = a4,
			}
			function a9:RefreshSettings()
				for ba, bb in a4:GetChildren() do
					if bb:IsA("GuiObject") and not bb:IsA("UIListLayout") and not bb:IsA("UIPadding") then
						bb:Destroy()
					end
				end
				for ba, bb in v do
					if bb.Type ~= "KeyPicker" or bb.NoUI == true then
						continue
					end
					local bc = New("TextButton", {
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 16),
						Text = "",
						Parent = a4,
					})
					local bd = bb.MenuVisible ~= false
					New(
						"TextLabel",
						{
							AutomaticSize = Enum.AutomaticSize.X,
							BackgroundTransparency = 1,
							Position = UDim2.fromOffset(22, 0),
							Size = UDim2.fromScale(0, 1),
							Text = ("[%s] %s (%s)"):format(
								bb.DisplayValue or bb.Value or "None",
								bb.Text or tostring(ba),
								bb.Mode or "Toggle"
							),
							TextSize = 14,
							TextTransparency = bd and 0 or 0.5,
							Parent = bc,
						}
					)
					local be = New(
						"Frame",
						{
							AnchorPoint = Vector2.new(0, 0.5),
							BackgroundColor3 = "MainColor",
							Position = UDim2.fromScale(0, 0.5),
							Size = UDim2.fromOffset(14, 14),
							Parent = bc,
						}
					)
					table.insert(
						A.Corners,
						New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = be })
					)
					New("UIStroke", { Color = "OutlineColor", Parent = be })
					A:CreateIcon(
						X,
						{
							ImageColor3 = "FontColor",
							ImageTransparency = bd and 0 or 1,
							Position = UDim2.fromOffset(2, 2),
							Size = UDim2.new(1, -4, 1, -4),
							Parent = be,
						}
					)
					bc.MouseButton1Click:Connect(function()
						local bf = v[ba]
						if not (bf and bf.Type == "KeyPicker" and bf.SetMenuVisibility) then
							return
						end
						bf:SetMenuVisibility(bf.MenuVisible == false)
					end)
				end
			end
			function a9:SetCollapsed(ba: boolean)
				ba = ba == true
				a9.Collapsed = ba
				aX.Visible = not ba
				aZ.Visible = not ba
				if ba then
					local bb = math.max(160, aW.AbsoluteSize.X / A.DPIScale)
					aW.AutomaticSize = Enum.AutomaticSize.None
					aW.Size = UDim2.fromOffset(bb, 34)
					a2.Rotation = 0
				else
					aW.AutomaticSize = Enum.AutomaticSize.XY
					aW.Size = UDim2.fromOffset(0, 0)
					a2.Rotation = 180
				end
			end
			function a9:ToggleCollapsed()
				a9:SetCollapsed(not a9.Collapsed)
			end
			function a9:SetSettingsOpen(ba: boolean)
				ba = ba == true
				if ba and not a9.VisibilityControl then
					return
				end
				a9.SettingsOpen = ba
				a3.Visible = ba
				if ba then
					a9:RefreshSettings()
					local bb = P.AbsoluteSize
					local bc = aW.AbsolutePosition - P.AbsolutePosition
					local bd = aW.AbsoluteSize
					local be = a3.AbsoluteSize
					local bf = bc.X + bd.X + 8
					if bf + be.X > bb.X then
						bf = bc.X - be.X - 8
					end
					a3.Position = UDim2.fromOffset(
						math.clamp(bf, 0, math.max(0, bb.X - be.X)),
						math.clamp(bc.Y, 0, math.max(0, bb.Y - be.Y))
					)
				end
			end
			function a9:ToggleSettings()
				a9:SetSettingsOpen(not a9.SettingsOpen)
			end
			function a9:SetVisibilityControl(ba: boolean)
				ba = ba == true
				a9.VisibilityControl = ba
				a1.Visible = ba
				a_.PaddingRight = UDim.new(0, ba and 56 or 34)
				if not ba then
					a9:SetSettingsOpen(false)
				end
			end
			function a9:Destroy()
				local ba = table.find(A.DraggableElements, a3)
				if ba then
					table.remove(A.DraggableElements, ba)
				end
				a3:Destroy()
				a9.SettingsFrame = nil
				a9.SettingsContainer = nil
				a9.SettingsOpen = false
				A.KeybindMenu = nil
			end
			a1.MouseButton1Click:Connect(function()
				a9:ToggleSettings()
			end)
			a2.MouseButton1Click:Connect(function()
				a9:ToggleCollapsed()
			end)
			a8.MouseButton1Click:Connect(function()
				a9:SetSettingsOpen(false)
			end)
			A.KeybindFrame = aW
			A.KeybindContainer = aX
			A.KeybindMenu = a9
			ax = New("TextButton", {
				BackgroundColor3 = function()
					return A:GetBetterColor(A.Scheme.BackgroundColor, -1)
				end,
				Name = "Main",
				Text = "",
				Position = ar.Position,
				Size = ar.Size,
				Visible = false,
				Parent = N,
			})
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = ax }))
			table.insert(A.Scales, New("UIScale", { Parent = ax }))
			A:AddOutline(ax)
			A:MakeLine(ax, { Position = UDim2.fromOffset(0, 48), Size = UDim2.new(1, 0, 0, 1) })
			ay = New(
				"Frame",
				{
					BackgroundColor3 = "OutlineColor",
					Position = UDim2.fromOffset(aS, 0),
					Size = UDim2.new(0, 1, 1, -21),
					Parent = ax,
					ZIndex = 2,
				}
			)
			local ba = A:GetCustomIcon(ar.BackgroundImage)
			aM = ba ~= nil
			aL = New(
				"ImageLabel",
				{
					Active = false,
					Position = UDim2.fromScale(0, 0),
					Size = UDim2.fromScale(1, 1),
					ScaleType = Enum.ScaleType.Stretch,
					ZIndex = Q.ZIndex + 1,
					BackgroundTransparency = 1,
					ImageTransparency = 0.75,
					Visible = false,
					Parent = N,
				}
			)
			FillInstance(ImageContent(ba), aL)
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = aL }))
			A:GiveSignal(g.RenderStepped:Connect(function()
				if not (aL and ax) then
					return
				end
				local bb = aM and ax.Visible
				aL.Visible = bb
				if not bb then
					return
				end
				aL.Position = UDim2.fromOffset(ax.AbsolutePosition.X, ax.AbsolutePosition.Y)
				aL.Size = UDim2.fromOffset(ax.AbsoluteSize.X, ax.AbsoluteSize.Y)
			end))
			if ar.Center then
				ax.Position = UDim2.new(0.5, -ax.Size.X.Offset / 2, 0.5, -ax.Size.Y.Offset / 2)
			end
			aQ = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 48), Parent = ax })
			A:MakeDraggable(ax, aQ, false, true, aR)
			az = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0, aS, 1, 0), Parent = aQ })
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 6),
					Parent = az,
				}
			)
			if ar.Icon then
				aB = A:CreateIcon(A:GetCustomIcon(ar.Icon), { Size = ar.IconSize, Parent = az })
			else
				aB = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Size = ar.IconSize,
						Text = ar.Title:sub(1, 1),
						TextScaled = true,
						Visible = false,
						Parent = az,
					}
				)
			end
			aA = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(0, 0),
					Text = ar.Title,
					TextSize = 20,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					Parent = az,
				}
			)
			aV = function()
				local bb = 0
				if aB and aB.Visible then
					bb = aB.Size.X.Offset + 6
				end
				local bc = math.max(0, (az.AbsoluteSize.X / A.DPIScale) - bb - 12)
				local bd = A:GetTextBounds(aA.Text, A.Scheme.Font, aA.TextSize)
				aA.Size = UDim2.new(0, math.min(bd, bc), 1, 0)
			end
			aV()
			aC = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -49, 0.5, 0),
					Size = UDim2.new(1, -aS - 57 - 1, 1, -16),
					Parent = aQ,
				}
			)
			New(
				"UIListLayout",
				{
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Left,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 8),
					Parent = aC,
				}
			)
			aE = New(
				"Frame",
				{
					Size = UDim2.fromScale(ar.DisableSearch and 1 or 0.5, 1),
					Visible = false,
					BackgroundTransparency = 1,
					Parent = aC,
				}
			)
			New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Grow, Parent = aE })
			New("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Parent = aE,
			})
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 8),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
					PaddingTop = UDim.new(0, 8),
					Parent = aE,
				}
			)
			aF = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Text = "",
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = aE,
				}
			)
			aH = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Text = "",
					TextWrapped = true,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTransparency = 0.5,
					Parent = aE,
				}
			)
			aD = New(
				"TextBox",
				{
					BackgroundColor3 = "MainColor",
					PlaceholderText = "Search",
					Size = ar.SearchbarSize,
					TextScaled = true,
					Visible = not (ar.DisableSearch or false),
					Parent = aC,
				}
			)
			New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink, Parent = aD })
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = aD }))
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 8),
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
					PaddingTop = UDim.new(0, 8),
					Parent = aD,
				}
			)
			local bb = New("UIStroke", { Color = "OutlineColor", Parent = aD })
			A:GiveSignal(aD.Focused:Connect(function()
				A.Registry[bb].Color = "AccentColor"
				l:Create(bb, A.TweenInfo, { Color = A.Scheme.AccentColor }):Play()
			end))
			A:GiveSignal(aD.FocusLost:Connect(function()
				A.Registry[bb].Color = "OutlineColor"
				l:Create(bb, A.TweenInfo, { Color = A.Scheme.OutlineColor }):Play()
			end))
			local bc = A:GetIcon("search")
			if bc then
				A:CreateIcon(
					bc,
					{
						ImageColor3 = "FontColor",
						ImageTransparency = 0.5,
						Size = UDim2.fromScale(1, 1),
						SizeConstraint = Enum.SizeConstraint.RelativeYY,
						Parent = aD,
					}
				)
			end
			if ad then
				A:CreateIcon(
					ad,
					{
						AnchorPoint = Vector2.new(1, 0.5),
						ImageColor3 = "OutlineColor",
						Position = UDim2.new(1, -10, 0.5, 0),
						Size = UDim2.fromOffset(28, 28),
						SizeConstraint = Enum.SizeConstraint.RelativeYY,
						Parent = aQ,
					}
				)
			end
			local bd = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, 20),
					ZIndex = 3,
					Parent = ax,
				}
			)
			aN = New("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = function()
					return A:GetBetterColor(A.Scheme.BackgroundColor, 4)
				end,
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.new(1, 0, 0, math.max(20, ar.CornerRadius * 2)),
				ZIndex = 3,
				Parent = bd,
			})
			A:MakeLine(
				ax,
				{ AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -20), Size = UDim2.new(1, 0, 0, 1), ZIndex = 3 }
			)
			local be = New(
				"Frame",
				{
					AnchorPoint = Vector2.new(0, 1),
					BackgroundTransparency = 1,
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, 20),
					ZIndex = 4,
					Parent = ax,
				}
			)
			aO = New(
				"UICorner",
				{
					TopLeftRadius = UDim.new(0, 0),
					TopRightRadius = UDim.new(0, 0),
					BottomLeftRadius = UDim.new(0, ar.CornerRadius),
					BottomRightRadius = UDim.new(0, ar.CornerRadius),
					Parent = aN,
				}
			)
			aP = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = ar.Footer,
					TextSize = 14,
					TextTransparency = 0.5,
					Parent = be,
				}
			)
			if ar.Resizable then
				aI = New(
					"TextButton",
					{
						AnchorPoint = Vector2.new(1, 0),
						BackgroundTransparency = 1,
						Position = UDim2.new(1, -ar.CornerRadius / 4, 0, 0),
						Size = UDim2.fromScale(1, 1),
						SizeConstraint = Enum.SizeConstraint.RelativeYY,
						Text = "",
						Parent = be,
					}
				)
				A:MakeResizable(ax, aI, function()
					for bf, bg in A.Tabs do
						bg:Resize(true)
					end
				end)
			end
			A:CreateIcon(
				Z,
				{
					ImageColor3 = "FontColor",
					ImageTransparency = 0.5,
					Position = UDim2.fromOffset(2, 2),
					Size = UDim2.new(1, -4, 1, -4),
					Parent = aI,
				}
			)
			aJ = New("ScrollingFrame", {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = "BackgroundColor",
				CanvasSize = UDim2.fromScale(0, 0),
				Position = UDim2.fromOffset(0, 49),
				ScrollBarImageTransparency = 1,
				ScrollBarThickness = 0,
				Size = UDim2.new(0, aS, 1, -70),
				Parent = ax,
			})
			New("UIListLayout", { Padding = UDim.new(0, av.Gap), Parent = aJ })
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, av.Padding),
					PaddingLeft = UDim.new(0, av.Padding),
					PaddingRight = UDim.new(0, av.Padding),
					PaddingTop = UDim.new(0, av.Padding),
					Parent = aJ,
				}
			)
			aK = New("Frame", {
				AnchorPoint = Vector2.new(1, 0),
				BackgroundColor3 = function()
					return A:GetBetterColor(A.Scheme.BackgroundColor, 1)
				end,
				ClipsDescendants = true,
				Name = "Container",
				Position = UDim2.new(1, 0, 0, 49),
				Size = UDim2.new(1, -aS - 1, 1, -70),
				Parent = ax,
			})
			New(
				"UIPadding",
				{
					PaddingBottom = UDim.new(0, 0),
					PaddingLeft = UDim.new(0, 6),
					PaddingRight = UDim.new(0, 6),
					PaddingTop = UDim.new(0, 0),
					Parent = aK,
				}
			)
			A.WindowContainer = aK
		end
		local aW = {}
		local aX = false
		local function SetUICorner(aZ, a_, a0)
			local a1 = aZ[a_]
			if a1.Offset == 0 and a1.Scale == 0 then
				return
			end
			aZ[a_] = a0
		end
		function aW:ChangeTitle(aZ)
			assert(typeof(aZ) == "string", "Expected string for title got: " .. typeof(aZ))
			aA.Text = aZ
			ar.Title = aZ
			aV()
		end
		function aW:RefreshTitleSize()
			aV()
		end
		function aW:SetBackgroundImage(aZ: string)
			local a_ = false
			if typeof(aZ) == "string" then
				local a0 = A:GetCustomIcon(aZ)
				if a0 then
					a_ = true
					FillInstance(ImageContent(a0), aL)
				elseif aZ:match("http://") or aZ:match("https://") then
					local a1 = aZ:match("(.+)%..+$")
					local a2, a3 = aZ:match("^(https?://)([^/]+)")
					if a1 and a3 then
						local a4 = string.sub(aZ, #a1 + 1, #aZ)
						local a6 = a1:gsub("\\", "/"):find("/[^/]*$")
						local a7 = a6 and aZ:sub(a6 + 1) or nil
						if a7 then
							a_ = true
							local a8 = a3 .. a7
							if #a8 > 255 then
								local a9 = 255 - #a3 - #a4
								if a9 < 0 then
									a8 = a3 .. a4
								else
									a8 = a3 .. string.sub(a7:sub(1, #a7 - #a4), 1, a9) .. a4
								end
							end
							if z[a7] == nil then
								y.AddAsset(a7, 0, aZ)
							else
								y.DownloadAsset(a7, true)
							end
							FillInstance(ImageContent({ Url = y.GetAsset(a7) }), aL)
						end
					end
				end
			end
			if not a_ then
				FillInstance(ImageContent(nil), aL)
			end
			aM = a_
			ar.BackgroundImage = aZ
		end
		function aW:SetFooter(aZ: string)
			assert(typeof(aZ) == "string", "Expected string for footer got: " .. typeof(aZ))
			aP.Text = aZ
			ar.Footer = aZ
		end
		function aW:SetAlwaysOnTop(aZ: boolean)
			ar.AlwaysOnTop = aZ == true
			SetAlwaysOnTop(A.ScreenGui, ar.AlwaysOnTop)
		end
		function aW:SetSnapping(aZ: boolean, a_: number?, a0: number?, a1: boolean?)
			ar.Snapping = aZ == true
			aR.Enabled = ar.Snapping
			if a_ then
				ar.SnapDistance = math.max(0, a_)
				aR.Distance = ar.SnapDistance
			end
			if a0 then
				ar.SnapMargin = math.max(0, a0)
				aR.Margin = ar.SnapMargin
			end
			if a1 ~= nil then
				ar.SnapAvoidCoreGui = a1 == true
				aR.AvoidCoreGui = ar.SnapAvoidCoreGui
			end
		end
		function aW:SetCornerRadius(aZ: number)
			assert(typeof(aZ) == "number", "Expected number for Radius got: " .. typeof(aZ))
			aZ = math.min(aZ, 20)
			local a_ = UDim.new(0, aZ / 2)
			local a0 = UDim.new(0, aZ)
			local a1 = A.CornerRadius / 2
			for a2, a3 in A.Corners do
				if math.abs(a3.CornerRadius.Offset - a1) < 0.001 then
					a3.CornerRadius = a_
				else
					a3.CornerRadius = a0
				end
			end
			for a2, a3 in A.SpecificCorners do
				SetUICorner(a3, "TopRightRadius", a_)
				SetUICorner(a3, "TopLeftRadius", a_)
				SetUICorner(a3, "BottomRightRadius", a_)
				SetUICorner(a3, "BottomLeftRadius", a_)
			end
			A.CornerRadius = aZ
			ar.CornerRadius = aZ
			if aI then
				aI.Position = UDim2.new(1, -aZ / 4, 0, 0)
			end
			if aO then
				aN.Size = UDim2.new(1, 0, 0, math.max(20, aZ * 2))
				aO.BottomLeftRadius = a0
				aO.BottomRightRadius = a0
			end
			for a2, a3 in A.ContextMenus do
				if a3.Destroyed then
					continue
				end
				if typeof(a3.ActiveCallback) ~= "function" then
					continue
				end
				if not a3.Active then
					local a4 = false
					for a6, a7 in A.ContextMenus do
						if a7 == a3 then
							continue
						end
						if a7.Active and a7.Holder == a3.Holder then
							a4 = true
							break
						end
					end
					if a4 then
						continue
					end
					a3.ActiveCallback(false)
					continue
				end
				a3.ActiveCallback(true)
			end
			for a2, a3 in v do
				if a3.Type == "Dropdown" and a3.RefreshPool then
					a3:RefreshPool()
				end
			end
			for a2, a3 in A.Tabs do
				if a3.IsKeyTab then
					continue
				end
				for a4, a6 in a3.Tabboxes do
					a6:UpdateCorners()
				end
			end
		end
		function aW:SetAnimations(
			aZ: { [string]: boolean }?,
			a_: number?,
			a0: number?,
			a1: ("left" | "right" | "top" | "bottom" | string)?
		)
			if typeof(aZ) == "table" then
				ar.Animations = aZ
				A.Animations = aZ
			end
			if typeof(a_) == "number" then
				local a2 = TweenInfo.new(math.max(0, a_ or 0.22), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				ar.TabTransitionInfo = a2
				A.TabTransitionInfo = a2
			end
			if typeof(a0) == "number" then
				a0 = math.max(1, a0)
				ar.TabSwipeOffset = a0
				A.TabSwipeOffset = a0
			end
			if typeof(a1) == "string" then
				a1 = string.lower(a1)
				ar.TabSwipeFrom = a1
				A.TabSwipeFrom = a1
			end
		end
		local function ApplyCompact()
			aT = aW:GetSidebarWidth() == ar.SidebarCompactWidth
			if ar.DisableCompactingSnap then
				aT = aW:GetSidebarWidth() <= ar.CompactWidthActivation
			end
			aA.Visible = not aT
			if not ar.Icon then
				aB.Visible = aT
			end
			for aZ, a_ in A.TabButtons do
				if not a_.Icon then
					continue
				end
				a_.Label.Visible = not aT
				a_.Padding.PaddingBottom = UDim.new(0, aT and 6 or 11)
				a_.Padding.PaddingLeft = UDim.new(0, aT and 6 or 12)
				a_.Padding.PaddingRight = UDim.new(0, aT and 6 or 12)
				a_.Padding.PaddingTop = UDim.new(0, aT and 6 or 11)
				a_.Icon.SizeConstraint = aT and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY
			end
		end
		function aW:IsSidebarCompacted()
			return aT
		end
		function aW:SetCompact(aZ)
			aW:SetSidebarWidth(aZ and ar.SidebarCompactWidth or aU)
		end
		function aW:GetSidebarWidth()
			return aJ.Size.X.Offset
		end
		function aW:SetSidebarWidth(aZ)
			aZ = math.clamp(aZ, 48, ax.Size.X.Offset - ar.MinContainerWidth - 1)
			ay.Position = UDim2.fromOffset(aZ, 0)
			az.Size = UDim2.new(0, aZ, 1, 0)
			aC.Size = UDim2.new(1, -aZ - 57 - 1, 1, -16)
			aJ.Size = UDim2.new(0, aZ, 1, -70)
			aK.Size = UDim2.new(1, -aZ - 1, 1, -70)
			if ar.EnableCompacting then
				ApplyCompact()
			end
			aV()
			if not aT then
				aU = aZ
			end
		end
		function aW:ShowTabInfo(aZ, a_)
			aF.Text = aZ
			aH.Text = a_ or ""
			aH.Visible = typeof(a_) == "string" and a_ ~= ""
			if aw then
				aD.Size = UDim2.fromScale(0.5, 1)
			end
			aE.Visible = true
		end
		function aW:HideTabInfo()
			aE.Visible = false
			if aw then
				aD.Size = UDim2.fromScale(1, 1)
			end
		end
		local function CreateTab(aZ, ...)
			local a_ = nil
			local a0 = nil
			local a1 = nil
			local a2 = nil
			local a3 = nil
			local a4 = false
			if select("#", ...) == 1 and typeof(...) == "table" then
				local a6 = select(1, ...)
				a_ = a6.Name or "Tab"
				a0 = a6.Icon
				a1 = a6.Description
				a2 = a6.Tooltip
				a3 = a6.Order
				a4 = a6.SubTabs == true and aZ == nil
			else
				a_ = select(1, ...)
				a0 = select(2, ...)
				a1 = select(3, ...)
				a3 = select(4, ...)
			end
			if not tonumber(a3) then
				a3 = if aZ then aZ.SubTabCount + 1 else #aJ:GetChildren()
			end
			local a6 = if aZ then aZ.Name .. "/" .. a_ else a_
			local a7: TextButton
			local a8
			local a9
			local ba
			local bb
			local bc
			local bd
			local be
			local bf
			local bg
			a0 = A:GetCustomIcon(a0)
			if aZ then
				a7 = New(
					"TextButton",
					{
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundColor3 = "MainColor",
						LayoutOrder = a3,
						Size = UDim2.fromScale(0, 1),
						Text = "",
						Parent = aZ.SubTabBar,
					}
				)
				table.insert(
					A.Corners,
					New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = a7 })
				)
				a9 = New("UIStroke", { Color = "OutlineColor", Parent = a7 })
				A:AddToRegistry(a9, {
					Color = function()
						return if aZ.ActiveSubTab and aZ.ActiveSubTab.Button == a7
							then A.Scheme.AccentColor
							else A.Scheme.OutlineColor
					end,
				})
				New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = a7 })
				New(
					"UIListLayout",
					{
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, 6),
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						Parent = a7,
					}
				)
				if a0 then
					bb = A:CreateIcon(
						a0,
						{
							ImageColor3 = a0.Custom and "WhiteColor" or "AccentColor",
							ImageTransparency = 0.5,
							LayoutOrder = 1,
							Size = UDim2.fromOffset(16, 16),
							Parent = a7,
						}
					)
				end
				ba = New(
					"TextLabel",
					{
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						LayoutOrder = 2,
						Size = UDim2.fromOffset(0, 16),
						Text = a_,
						TextSize = 14,
						TextTransparency = 0.5,
						Parent = a7,
					}
				)
			else
				a7 = New(
					"TextButton",
					{
						BackgroundColor3 = "MainColor",
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 40),
						Text = "",
						LayoutOrder = a3,
						Parent = aJ,
					}
				)
				New("UICorner", { CornerRadius = UDim.new(0, av.CornerRadius), Parent = a7 })
				if av.Indicator then
					a8 = New(
						"Frame",
						{
							AnchorPoint = Vector2.new(1, 0.5),
							BackgroundColor3 = "AccentColor",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, -2, 0.5, 0),
							Size = UDim2.fromOffset(av.IndicatorWidth, av.IndicatorHeight),
							Parent = a7,
						}
					)
					New("UICorner", {
						CornerRadius = UDim.new(1, 0),
						Parent = a8,
					})
				end
				local bh = New("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Parent = a7,
				})
				local bi = New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, aT and 6 or 11),
						PaddingLeft = UDim.new(0, aT and 6 or 12),
						PaddingRight = UDim.new(0, aT and 6 or 12),
						PaddingTop = UDim.new(0, aT and 6 or 11),
						Parent = bh,
					}
				)
				ba = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(30, 0),
						Size = UDim2.new(1, -30, 1, 0),
						Text = a_,
						TextSize = 16,
						TextTransparency = 0.5,
						TextXAlignment = Enum.TextXAlignment.Left,
						Visible = not aT,
						Parent = bh,
					}
				)
				if a0 then
					bb = A:CreateIcon(
						a0,
						{
							ImageColor3 = a0.Custom and "WhiteColor" or "AccentColor",
							ImageTransparency = 0.5,
							Size = UDim2.fromScale(1, 1),
							SizeConstraint = aT and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
							Parent = bh,
						}
					)
				end
				table.insert(A.TabButtons, { Label = ba, Padding = bi, Icon = bb })
			end
			bc = New(
				"Frame",
				{
					BackgroundTransparency = 1,
					Position = UDim2.fromScale(0, 0),
					Size = UDim2.fromScale(1, 1),
					Visible = false,
					Parent = if aZ then aZ.SubTabHolder else aK,
				}
			)
			if a4 then
				bf = New(
					"ScrollingFrame",
					{
						AutomaticCanvasSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						CanvasSize = UDim2.fromScale(0, 0),
						Position = UDim2.fromOffset(2, 5),
						ScrollBarThickness = 0,
						ScrollingDirection = Enum.ScrollingDirection.X,
						Size = UDim2.new(1, -4, 0, 30),
						Parent = bc,
					}
				)
				New(
					"UIListLayout",
					{
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, 8),
						SortOrder = Enum.SortOrder.LayoutOrder,
						Parent = bf,
					}
				)
				New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, 3),
						PaddingLeft = UDim.new(0, 1),
						PaddingRight = UDim.new(0, 1),
						PaddingTop = UDim.new(0, 3),
						Parent = bf,
					}
				)
				A:MakeLine(bc, { Position = UDim2.fromOffset(-6, 40), Size = UDim2.new(1, 12, 0, 1) })
				bg = New(
					"Frame",
					{
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Position = UDim2.fromOffset(0, 41),
						Size = UDim2.new(1, 0, 1, -41),
						Parent = bc,
					}
				)
			else
				bd = New(
					"ScrollingFrame",
					{
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollBarImageTransparency = 1,
						ScrollBarThickness = 0,
						Size = UDim2.new(0.5, -3, 1, 0),
						Parent = bc,
					}
				)
				New("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = bd })
				New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, 2),
						PaddingLeft = UDim.new(0, 2),
						PaddingRight = UDim.new(0, 2),
						PaddingTop = UDim.new(0, 2),
						Parent = bd,
					}
				)
				do
					New("Frame", { BackgroundTransparency = 1, LayoutOrder = -1, Parent = bd })
					New("Frame", {
						BackgroundTransparency = 1,
						LayoutOrder = 1,
						Parent = bd,
					})
				end
				be = New("ScrollingFrame", {
					AnchorPoint = Vector2.new(1, 0),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					CanvasSize = UDim2.fromScale(0, 0),
					Position = UDim2.fromScale(1, 0),
					ScrollBarImageTransparency = 1,
					ScrollBarThickness = 0,
					Size = UDim2.new(0.5, -3, 1, 0),
					Parent = bc,
				})
				New("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = be })
				New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, 2),
						PaddingLeft = UDim.new(0, 2),
						PaddingRight = UDim.new(0, 2),
						PaddingTop = UDim.new(0, 2),
						Parent = be,
					}
				)
				do
					New("Frame", { BackgroundTransparency = 1, LayoutOrder = -1, Parent = be })
					New("Frame", { BackgroundTransparency = 1, LayoutOrder = 1, Parent = be })
				end
			end
			local bh = {
				Name = a_,
				Description = a1,
				Tooltip = a2,
				TooltipTable = nil,
				Connections = {},
				Destroyed = false,
				Window = aW,
				ParentTab = aZ,
				IsSubTab = aZ ~= nil,
				Button = a7,
				Container = bc,
				Sides = { bd, be },
				WarningBox = { IsNormal = false, LockSize = false, Visible = false, Title = "WARNING", Text = "" },
				Groupboxes = {},
				Tabboxes = {},
				DependencyGroupboxes = {},
				HasSubTabs = a4,
				SubTabBar = bf,
				SubTabHolder = bg,
				SubTabs = {},
				SubTabCount = 0,
				ActiveSubTab = nil,
				PreviousSubTab = nil,
			}
			local bi = New(
				"Frame",
				{
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(0, 7),
					Size = UDim2.fromScale(1, 0),
					Visible = false,
					Parent = bc,
				}
			)
			local bj
			local bk
			local bl
			local bm
			local bn
			local bo
			local bp
			do
				bj = New(
					"Frame",
					{
						BackgroundColor3 = Color3.fromRGB(127, 0, 0),
						Position = UDim2.fromOffset(2, 0),
						Size = UDim2.new(1, -5, 0, 0),
						Parent = bi,
					}
				)
				A:AddToRegistry(bj, {
					BackgroundColor3 = function()
						return bh.WarningBox.IsNormal == true and A.Scheme.BackgroundColor or Color3.fromRGB(127, 0, 0)
					end,
				})
				table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = bj }))
				bk, bl = A:AddOutline(bj)
				A:AddToRegistry(bk, {
					Color = function()
						return bh.WarningBox.IsNormal == true and A.Scheme.OutlineColor or Color3.fromRGB(255, 50, 50)
					end,
				})
				A:AddToRegistry(bl, {
					Color = function()
						return bh.WarningBox.IsNormal == true and A.Scheme.DarkColor or Color3.fromRGB(85, 0, 0)
					end,
				})
				bm = New(
					"ScrollingFrame",
					{
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Size = UDim2.fromScale(1, 1),
						CanvasSize = UDim2.new(0, 0, 0, 0),
						ScrollBarThickness = 3,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						Parent = bj,
					}
				)
				New("UIPadding", {
					PaddingBottom = UDim.new(0, 4),
					PaddingLeft = UDim.new(0, 6),
					PaddingRight = UDim.new(0, 6),
					PaddingTop = UDim.new(0, 4),
					Parent = bm,
				})
				bn = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, -4, 0, 14),
						Text = "",
						TextColor3 = Color3.fromRGB(255, 50, 50),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = bm,
					}
				)
				A:AddToRegistry(bn, {
					TextColor3 = function()
						return bh.WarningBox.IsNormal == true and A.Scheme.FontColor or Color3.fromRGB(255, 50, 50)
					end,
				})
				bo = New(
					"UIStroke",
					{
						ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
						Color = Color3.fromRGB(169, 0, 0),
						LineJoinMode = Enum.LineJoinMode.Miter,
						Parent = bn,
					}
				)
				A:AddToRegistry(bo, {
					Color = function()
						return bh.WarningBox.IsNormal == true and A.Scheme.OutlineColor or Color3.fromRGB(169, 0, 0)
					end,
				})
				bp = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(0, 16),
						Size = UDim2.new(1, -4, 0, 0),
						Text = "",
						TextSize = 14,
						TextWrapped = true,
						Parent = bm,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
					}
				)
				New(
					"UIStroke",
					{
						ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
						Color = GetTextStrokeColor,
						LineJoinMode = Enum.LineJoinMode.Miter,
						Parent = bp,
					}
				)
			end
			function bh:UpdateWarningBox(bq)
				if a4 then
					error(string.format([[Tab '%s' uses SubTabs, update the warning box of a subtab instead]], a_))
				end
				if typeof(bq.IsNormal) == "boolean" then
					bh.WarningBox.IsNormal = bq.IsNormal
				end
				if typeof(bq.LockSize) == "boolean" then
					bh.WarningBox.LockSize = bq.LockSize
				end
				if typeof(bq.Visible) == "boolean" then
					bh.WarningBox.Visible = bq.Visible
				end
				if typeof(bq.Title) == "string" then
					bh.WarningBox.Title = bq.Title
				end
				if typeof(bq.Text) == "string" then
					bh.WarningBox.Text = bq.Text
				end
				bi.Visible = bh.WarningBox.Visible
				bn.Text = bh.WarningBox.Title
				bp.Text = bh.WarningBox.Text
				bh:Resize(true)
				bj.BackgroundColor3 = A.Registry[bj].BackgroundColor3()
				bl.Color = A.Registry[bl].Color()
				bk.Color = A.Registry[bk].Color()
				bn.TextColor3 = A.Registry[bn].TextColor3()
				bo.Color = A.Registry[bo].Color()
			end
			function bh:RefreshSides()
				if a4 then
					if bh.ActiveSubTab then
						bh.ActiveSubTab:RefreshSides()
					end
					return
				end
				local bq = bi.Visible and bj.Size.Y.Offset + 8 or 0
				if bh.SingleColumn then
					bd.Position = UDim2.fromOffset(0, bq)
					bd.Size = UDim2.new(1, 0, 1, -bq)
					be.Visible = false
					return
				end
				be.Visible = true
				bd.Position = UDim2.fromOffset(0, bq)
				bd.Size = UDim2.new(0.5, -3, 1, -bq)
				be.Position = UDim2.new(1, 0, 0, bq)
				be.Size = UDim2.new(0.5, -3, 1, -bq)
			end
			table.insert(
				bh.Connections,
				bc:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					bh:RefreshSides()
				end)
			)
			function bh:Resize(bq: boolean?)
				if bq then
					local br = math.floor((bc.AbsoluteSize.Y / A.DPIScale) / 3.25)
					local bs, bt = A:GetTextBounds(bp.Text, A.Scheme.Font, bp.TextSize, bp.AbsoluteSize.X / A.DPIScale)
					local bu = 24 + bt
					if bh.WarningBox.LockSize == true and bu >= br then
						bm.CanvasSize = UDim2.fromOffset(0, bu)
						bu = br
					else
						bm.CanvasSize = UDim2.fromOffset(0, 0)
					end
					bp.Size = UDim2.new(1, -4, 0, bt)
					bj.Size = UDim2.new(1, -5, 0, bu + 4)
				end
				bh:RefreshSides()
			end
			local function AddTabbox(bq, br)
				br = A:Validate(br, B.Tabbox)
				local bs = bq
				local bt = bs.Type == "Groupbox" or bs.Type == "SubTab"
				if typeof(br.Side) == "string" then
					local bu = string.lower(br.Side)
					if not E[bu] then
						error(string.format("Invalid side: %s", br.Side))
					end
					br.Side = E[bu]
				end
				local bu = New(
					"Frame",
					{
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 0),
						Parent = if bt then bs.Container else (br.Side == 1 and bd or be),
					}
				)
				New("UIListLayout", { Padding = UDim.new(0, 6), Parent = bu })
				New("UIPadding", { PaddingBottom = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), Parent = bu })
				local bv
				local bw
				do
					bv = New(
						"Frame",
						{ BackgroundColor3 = "BackgroundColor", Size = UDim2.fromScale(1, 0), Parent = bu }
					)
					table.insert(
						A.Corners,
						New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = bv })
					)
					A:AddOutline(bv)
					bw = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), Parent = bv })
					New(
						"UIListLayout",
						{
							FillDirection = Enum.FillDirection.Horizontal,
							HorizontalFlex = Enum.UIFlexAlignment.Fill,
							Parent = bw,
						}
					)
				end
				local bx = 0
				local by
				local bz
				local bA: any = {
					Type = "Tabbox",
					Connections = {},
					Destroyed = false,
					Visible = true,
					ActiveTab = nil,
					MaxHeight = br.MaxHeight,
					BoxHolder = bu,
					Holder = bv,
					Tabs = {},
					ParentBox = if bt then bs else nil,
				}
				function bA:UpdateCorners()
					for bB, bC in bA.Tabs do
						bC:UpdateCorners()
					end
				end
				function bA:Resize()
					if bA.ActiveTab then
						bA.ActiveTab:Resize()
					end
				end
				function bA:SetMaxHeight(bB: number?)
					if bB ~= nil then
						assert(typeof(bB) == "number", "MaxHeight must be a number or nil")
						assert(bB > 0, "MaxHeight must be higher than 0")
					end
					bA.MaxHeight = bB
					bA:Resize()
				end
				function bA:AddTab(bB, bC, bD)
					bx = bx + 1
					local bE = bx
					bz = bE
					if not by then
						by = bE
					end
					local bF = bB == nil or Trim(tostring(bB)) == ""
					local bG = bF and tostring(bE) or bB
					local bH = New(
						"TextButton",
						{
							BackgroundColor3 = "MainColor",
							BackgroundTransparency = 0,
							Size = UDim2.fromOffset(0, 34),
							Text = "",
							Parent = bw,
						}
					)
					local bI = New("UICorner", {
						TopLeftRadius = UDim.new(0, ar.CornerRadius),
						TopRightRadius = UDim.new(0, ar.CornerRadius),
						BottomRightRadius = UDim.new(0, 0),
						BottomLeftRadius = UDim.new(0, 0),
						Parent = bH,
					})
					table.insert(A.SpecificCorners, bI)
					local bJ = New(
						"Frame",
						{
							AnchorPoint = Vector2.new(0.5, 0.5),
							AutomaticSize = Enum.AutomaticSize.X,
							BackgroundTransparency = 1,
							Position = UDim2.fromScale(0.5, 0.5),
							Size = UDim2.fromOffset(0, 16),
							Parent = bH,
						}
					)
					New(
						"UIListLayout",
						{
							FillDirection = Enum.FillDirection.Horizontal,
							HorizontalAlignment = Enum.HorizontalAlignment.Center,
							VerticalAlignment = Enum.VerticalAlignment.Center,
							Padding = UDim.new(0, 8),
							Parent = bJ,
						}
					)
					local bK
					local bL = A:GetCustomIcon(bC)
					if bL then
						bK = A:CreateIcon(
							bL,
							{
								ImageColor3 = bL.Custom and "WhiteColor" or "AccentColor",
								ImageTransparency = 0.5,
								Size = bF and UDim2.fromOffset(16, 16) or UDim2.fromOffset(18, 18),
								Parent = bJ,
							}
						)
					end
					local bM
					if not bF then
						bM = New(
							"TextLabel",
							{
								AutomaticSize = Enum.AutomaticSize.X,
								BackgroundTransparency = 1,
								Size = UDim2.fromOffset(0, 16),
								Text = bB,
								TextSize = 15,
								TextTransparency = 0.5,
								Parent = bJ,
							}
						)
					end
					local bN = A:MakeLine(bH, {
						AnchorPoint = Vector2.new(0, 1),
						Position = UDim2.new(0, 0, 1, 1),
						Size = UDim2.new(1, 0, 0, 1),
					})
					local bO = New(
						"ScrollingFrame",
						{
							AutomaticCanvasSize = Enum.AutomaticSize.None,
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							CanvasSize = UDim2.fromOffset(0, 0),
							Position = UDim2.fromOffset(0, 35),
							ScrollBarImageTransparency = 1,
							ScrollBarThickness = 0,
							ScrollingEnabled = false,
							Size = UDim2.new(1, 0, 1, -35),
							Visible = false,
							Parent = bv,
						}
					)
					local bP = New("UIListLayout", { Padding = UDim.new(0, 8), Parent = bO })
					New("UIPadding", {
						PaddingBottom = UDim.new(0, 7),
						PaddingLeft = UDim.new(0, 7),
						PaddingRight = UDim.new(0, 7),
						PaddingTop = UDim.new(0, 7),
						Parent = bO,
					})
					local bQ = {
						Type = "SubTab",
						Name = bB,
						MaxHeight = bD,
						Connections = {},
						Destroyed = false,
						ButtonHolder = bH,
						Container = bO,
						ButtonCorner = bI,
						Tab = bh,
						Tabbox = bA,
						Elements = {},
						DependencyBoxes = {},
					}
					function bQ:Show()
						if bA.ActiveTab then
							bA.ActiveTab:Hide()
						end
						bH.BackgroundTransparency = 1
						if bM then
							bM.TextTransparency = 0
						end
						if bK then
							SetIconProperties(bK, { ImageTransparency = 0 })
						end
						bN.Visible = false
						bO.Visible = true
						bA.ActiveTab = bQ
						bQ:Resize()
						bA:RefreshPopOutPlaceholder()
					end
					function bQ:Hide()
						bH.BackgroundTransparency = 0
						if bM then
							bM.TextTransparency = 0.5
						end
						if bK then
							SetIconProperties(bK, {
								ImageTransparency = 0.5,
							})
						end
						bN.Visible = true
						bO.Visible = false
						bA.ActiveTab = nil
					end
					function bQ:Resize()
						if bA.ActiveTab ~= bQ then
							return
						end
						local bR = (bP.AbsoluteContentSize.Y / A.DPIScale) + 14
						local bS = bR
						local bT = bQ.MaxHeight or bA.MaxHeight
						if bA.PoppedOut then
							bS = math.min(bR, GetPopOutBodyMaxHeight(bA, 35))
						elseif typeof(bT) == "number" then
							bS = math.min(bR, math.max(bT - 35, 0))
						end
						local bU = bR > bS + 1
						bO.CanvasSize = UDim2.fromOffset(0, if bU then bR else 0)
						bO.ScrollingEnabled = bU
						bv.Size = UDim2.new(1, 0, 0, bS + 35)
						if bt then
							bs:Resize()
						end
					end
					function bQ:SetMaxHeight(bR: number?)
						if bR ~= nil then
							assert(typeof(bR) == "number", "MaxHeight must be a number or nil")
							assert(bR > 0, "MaxHeight must be higher than 0")
						end
						bQ.MaxHeight = bR
						bQ:Resize()
					end
					function bQ:UpdateCorners()
						local bR = ar.CornerRadius
						bI.TopLeftRadius = UDim.new(0, bE == by and bR or 0)
						bI.TopRightRadius = UDim.new(0, bE == bz and bR or 0)
					end
					function bQ:Destroy()
						bQ.Destroyed = true
						if bQ.Connections then
							for bR, bS in bQ.Connections do
								bS:Disconnect()
							end
						end
						for bR, bS in table.clone(bQ.Elements) do
							if bS.Destroy then
								bS:Destroy()
							end
						end
						for bR, bS in bQ.DependencyBoxes do
							if bS.Destroy then
								bS:Destroy()
							end
						end
						if bO then
							bO:Destroy()
						end
						if bH then
							bH:Destroy()
						end
					end
					if not bA.ActiveTab then
						bQ:Show()
					end
					bH.MouseButton1Click:Connect(bQ.Show)
					bQ.AddTabbox = AddTabbox
					setmetatable(bQ, aq)
					bA.Tabs[bG] = bQ
					bA:UpdateCorners()
					return bQ, bG
				end
				A:MakeBoxPopOut(bA, {
					Enabled = br.PopOut ~= false,
					MaxPopOutHeight = br.MaxPopOutHeight,
					PopOutWidth = br.PopOutWidth,
					Header = bw,
					Children = function()
						return {
							bv,
						}
					end,
					After = function()
						if bA.ActiveTab then
							bA.ActiveTab:Resize()
						end
						if bt then
							bs:Resize()
						end
					end,
				})
				function bA:Destroy()
					if bA.PoppedOut then
						bA:SetPoppedOut(false)
					end
					bA.Destroyed = true
					if bA.Connections then
						for bB, bC in bA.Connections do
							bC:Disconnect()
						end
					end
					for bB, bC in bA.Tabs do
						if bC.Destroy then
							bC:Destroy()
						end
					end
					if bv then
						bv:Destroy()
					end
					if bu then
						bu:Destroy()
					end
				end
				if br.Name then
					bh.Tabboxes[br.Name] = bA
				else
					table.insert(bh.Tabboxes, bA)
				end
				return bA
			end
			bh.AddTabbox = function(bq, br)
				if a4 then
					error(string.format("Tab '%s' uses SubTabs, add tabboxes to a subtab instead", a_))
				end
				return AddTabbox(bq, br)
			end
			function bh:AddLeftTabbox(bq)
				return bh:AddTabbox({ Side = 1, Name = bq })
			end
			function bh:AddRightTabbox(bq)
				return bh:AddTabbox({ Side = 2, Name = bq })
			end
			function bh:AddGroupbox(bq)
				if a4 then
					error(string.format("Tab '%s' uses SubTabs, add groupboxes to a subtab instead", a_))
				end
				bq = A:Validate(bq, B.Groupbox)
				if typeof(bq.Side) == "string" then
					local br = string.lower(bq.Side)
					if not E[br] then
						error(string.format("Invalid side: %s", bq.Side))
					end
					bq.Side = E[br]
				end
				local br = New(
					"Frame",
					{
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 0),
						Parent = (bq.Side == 1) and bd or be,
					}
				)
				local bs = New("UIListLayout", { Padding = UDim.new(0, 6), Parent = br })
				New("UIPadding", { PaddingBottom = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), Parent = br })
				local bt
				local bu
				local bv
				local bw
				local bx
				local by
				local bz
				local bA
				do
					bt = New(
						"Frame",
						{ BackgroundColor3 = "BackgroundColor", Size = UDim2.fromScale(1, 0), Parent = br }
					)
					table.insert(
						A.Corners,
						New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = bt })
					)
					New("UIListLayout", { Parent = bt })
					A:AddOutline(bt)
					bu = New(
						"Frame",
						{
							AutomaticSize = Enum.AutomaticSize.Y,
							BackgroundTransparency = 1,
							Size = UDim2.fromScale(1, 0),
							Parent = bt,
						}
					)
					New(
						"UIPadding",
						{
							PaddingBottom = UDim.new(0, 6),
							PaddingLeft = UDim.new(0, 6),
							PaddingRight = UDim.new(0, 6),
							PaddingTop = UDim.new(0, 6),
							Parent = bu,
						}
					)
					local bB = A:GetCustomIcon(bq.IconName)
					if bB then
						A:CreateIcon(bB, {
							AnchorPoint = Vector2.new(0, 0.5),
							ImageColor3 = bB.Custom and "WhiteColor" or "AccentColor",
							Position = UDim2.fromScale(0, 0.5),
							Size = UDim2.fromOffset(22, 22),
							Parent = bu,
						})
					end
					local bC = if bq.DisableCollapsing ~= true then 22 else 0
					local bD = New(
						"Frame",
						{
							AutomaticSize = Enum.AutomaticSize.Y,
							BackgroundTransparency = 1,
							Position = UDim2.fromOffset(bB and 24 or 0, 0),
							Size = UDim2.new(1, -bC - (bB and 24 or 0), 0, 0),
							Parent = bu,
						}
					)
					New("UIListLayout", { Parent = bD })
					New(
						"UIPadding",
						{
							PaddingBottom = UDim.new(0, 3),
							PaddingLeft = UDim.new(0, 6),
							PaddingRight = UDim.new(0, 6),
							PaddingTop = UDim.new(0, 3),
							Parent = bD,
						}
					)
					bv = New(
						"TextLabel",
						{
							AutomaticSize = Enum.AutomaticSize.Y,
							BackgroundTransparency = 1,
							Size = UDim2.fromScale(1, 0),
							Text = bq.Name,
							TextSize = 15,
							TextWrapped = true,
							TextXAlignment = Enum.TextXAlignment.Left,
							Parent = bD,
						}
					)
					New("UIPadding", { PaddingBottom = UDim.new(0, 1), Parent = bv })
					bw = New("TextLabel", {
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 0),
						Text = bq.Description or "",
						TextSize = 14,
						TextTransparency = 0.5,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						Visible = (bq.Description ~= nil),
						Parent = bD,
					})
					bz = A:CreateIcon(
						Y,
						{
							Visible = bq.DisableCollapsing ~= true,
							AnchorPoint = Vector2.new(1, 0.5),
							ImageColor3 = "WhiteColor",
							Position = UDim2.fromScale(1, 0.5),
							Rotation = 180,
							Size = UDim2.fromOffset(22, 22),
							Parent = bu,
						},
						true
					)
					bA = A:MakeLine(bt, { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 1) })
					bx = New("ScrollingFrame", {
						AutomaticCanvasSize = Enum.AutomaticSize.None,
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromOffset(0, 0),
						LayoutOrder = 2,
						ScrollBarImageTransparency = 1,
						ScrollBarThickness = 0,
						ScrollingEnabled = false,
						Size = UDim2.fromScale(1, 0),
						Parent = bt,
					})
					by = New(
						"UIListLayout",
						{ SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8), Parent = bx }
					)
					New(
						"UIPadding",
						{
							PaddingBottom = UDim.new(0, 7),
							PaddingLeft = UDim.new(0, 7),
							PaddingRight = UDim.new(0, 7),
							PaddingTop = UDim.new(0, 7),
							Parent = bx,
						}
					)
				end
				local bB: any = {
					Type = "Groupbox",
					Name = bq.Name,
					Description = bq.Description,
					Connections = {},
					Destroyed = false,
					Visible = true,
					Collapsed = false,
					MaxHeight = bq.MaxHeight,
					BoxHolder = br,
					Holder = bt,
					Container = bx,
					Tab = bh,
					DependencyBoxes = {},
					Elements = {},
				}
				local bC
				local bD
				local function RefreshBoxHolderLayout()
					br.AutomaticSize = Enum.AutomaticSize.None
					br.Size = UDim2.new(1, 0, 0, bs.AbsoluteContentSize.Y / A.DPIScale + 8)
					br.AutomaticSize = Enum.AutomaticSize.Y
				end
				bB.RefreshBoxHolderLayout = RefreshBoxHolderLayout
				function bB:Resize(bE: boolean?)
					if bC then
						StopTween(bC, true)
						bC = nil
					end
					local bF = not bE and bB.LaidOut and (bB.PoppedOut or IsTabShown(bh))
					bB.LaidOut = true
					local bG = (bu.AbsoluteSize.Y / A.DPIScale)
					local bH = (by.AbsoluteContentSize.Y / A.DPIScale) + 14
					local bI = bH
					if bB.PoppedOut then
						bI = math.min(bI, GetPopOutBodyMaxHeight(bB, bG + 1))
					elseif typeof(bB.MaxHeight) == "number" then
						bI = math.min(bI, math.max(bB.MaxHeight - bG - 1, 0))
					end
					local bJ = bH > bI + 1
					bx.CanvasSize = UDim2.fromOffset(0, if bJ then bH else 0)
					bx.ScrollingEnabled = bJ
					local bK = UDim2.new(1, 0, 0, if bB.Collapsed then bG else (bG + 1 + bI))
					bx.Size = UDim2.new(1, 0, 0, bI)
					bA.Visible = not bB.Collapsed
					if bF and A.Animations and A.Animations.Groupbox and bt.Size ~= bK then
						local bL = A.GroupboxTweenInfo
							or TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						local bM = l:Create(bt, bL, { Size = bK })
						bC = bM
						bM.Completed:Once(function()
							if bC == bM then
								StopTween(bC, true)
								bC = nil
							end
							RefreshBoxHolderLayout()
						end)
						bM:Play()
					else
						bt.Size = bK
						RefreshBoxHolderLayout()
					end
				end
				table.insert(
					bB.Connections,
					by:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
						if bB.Visible == false or bB.Destroyed then
							return
						end
						QueueResize(bB)
					end)
				)
				function bB:SetDescription(bE: string | nil)
					bB.Description = bE
					bw.Text = bE or ""
					bw.Visible = (bE ~= nil)
					QueueResize(bB)
				end
				function bB:SetCollapsed(bE: boolean)
					if bq.DisableCollapsing == true then
						return
					end
					bB.Collapsed = bE
					if bD then
						StopTween(bD, true)
						bD = nil
					end
					local bF = if bE then 0 else 180
					bx.Visible = not bE
					if A.Animations and A.Animations.Groupbox then
						local bG = A.GroupboxTweenInfo
							or TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
						local bH = l:Create(bz, bG, {
							Rotation = bF,
						})
						bD = bH
						bH.Completed:Once(function()
							if bD == bH then
								StopTween(bD, true)
								bD = nil
							end
						end)
						bH:Play()
					else
						bz.Rotation = bF
					end
					QueueResize(bB)
				end
				function bB:ToggleCollapsed()
					if bq.DisableCollapsing == true then
						return
					end
					bB:SetCollapsed(not bB.Collapsed)
				end
				function bB:SetMaxHeight(bE: number?)
					if bE ~= nil then
						assert(typeof(bE) == "number", "MaxHeight must be a number or nil")
						assert(bE > 0, "MaxHeight must be higher than 0")
					end
					bB.MaxHeight = bE
					QueueResize(bB)
				end
				A:MakeBoxPopOut(bB, {
					Enabled = bq.PopOut ~= false,
					MaxPopOutHeight = bq.MaxPopOutHeight,
					PopOutWidth = bq.PopOutWidth,
					Header = bu,
					Children = function()
						local bE = {}
						for bF, bG in br:GetChildren() do
							if bG:IsA("GuiObject") and bG ~= bB.PopOutPlaceholder then
								table.insert(bE, bG)
							end
						end
						return bE
					end,
					Before = function()
						bz.Visible = false
					end,
					After = function()
						bz.Visible = bq.DisableCollapsing ~= true
						QueueResize(bB)
					end,
				})
				function bB:Destroy()
					if bB.PoppedOut then
						bB:SetPoppedOut(false)
					end
					bB.Destroyed = true
					if bC then
						StopTween(bC, true)
						bC = nil
					end
					if bD then
						StopTween(bD, true)
						bD = nil
					end
					if bB.Connections then
						for bE, bF in bB.Connections do
							bF:Disconnect()
						end
					end
					for bE, bF in table.clone(bB.Elements) do
						if bF.Destroy then
							bF:Destroy()
						end
					end
					table.clear(bB.Elements)
					for bE, bF in bB.DependencyBoxes do
						if bF.Destroy then
							bF:Destroy()
						end
					end
					table.clear(bB.DependencyBoxes)
					if bt then
						bt:Destroy()
					end
					if br then
						br:Destroy()
					end
				end
				function bB:SetVisible(bE: boolean)
					bB.Visible = bE
					br.Visible = bE
					SyncPopOutVisibility(bB)
					if bE == true and A.Searching then
						QueueSearchUpdate()
					end
				end
				function bB:Show()
					bB:SetVisible(true)
				end
				function bB:Hide()
					bB:SetVisible(false)
				end
				if bq.DisableCollapsing ~= true then
					bz.MouseButton1Click:Connect(function()
						bB:ToggleCollapsed()
					end)
				end
				bB.AddTabbox = AddTabbox
				setmetatable(bB, aq)
				QueueResize(bB)
				bh.Groupboxes[bq.Name] = bB
				if bq.Visible == false then
					bB:Hide()
				end
				if bq.DisableCollapsing ~= true and bq.Collapsed == true then
					bB:SetCollapsed(true)
				end
				return bB
			end
			function bh:AddLeftGroupbox(bq, br, bs, bt, bu)
				return bh:AddGroupbox({ Side = 1, Name = bq, IconName = br, Visible = bs, Collapsed = bt, DisableCollapsing = bu })
			end
			function bh:AddRightGroupbox(bq, br, bs, bt, bu)
				return bh:AddGroupbox({ Side = 2, Name = bq, IconName = br, Visible = bs, Collapsed = bt, DisableCollapsing = bu })
			end
			local function IsActive()
				if aZ then
					return aZ.ActiveSubTab == bh
				end
				return A.ActiveTab == bh
			end
			function bh:Hover(bq)
				if IsActive() then
					return
				end
				l:Create(ba, A.TweenInfo, { TextTransparency = bq and 0.25 or 0.5 }):Play()
				if bb then
					TweenIcon(bb, { ImageTransparency = bq and 0.25 or 0.5 })
				end
			end
			function bh:UpdateTabInfo()
				local bq = bh.ActiveSubTab
				if bq then
					local br = string.format('<font transparency="0.5">%s /</font> <b>%s</b>', a_, bq.Name)
					aW:ShowTabInfo(br, bq.Description or a1)
				elseif a1 then
					aW:ShowTabInfo(a_, a1)
				else
					aW:HideTabInfo()
				end
			end
			local function SetButtonActive(bq: boolean)
				if a9 then
					local br =
						l:Create(a9, A.TweenInfo, { Color = bq and A.Scheme.AccentColor or A.Scheme.OutlineColor })
					local bs
					bs = br.Completed:Connect(function(bt)
						bs:Disconnect()
						if bt ~= Enum.PlaybackState.Completed or not A.Registry[a9] then
							return
						end
						a9.Color = A.Registry[a9].Color()
					end)
					br:Play()
				else
					l:Create(a7, A.TweenInfo, {
						BackgroundTransparency = bq and 0 or 1,
					}):Play()
				end
				if a8 then
					l:Create(a8, A.TweenInfo, { BackgroundTransparency = bq and 0 or 1 }):Play()
				end
				l:Create(ba, A.TweenInfo, { TextTransparency = bq and 0 or 0.5 }):Play()
				if bb then
					TweenIcon(bb, {
						ImageTransparency = bq and 0 or 0.5,
					})
				end
			end
			function bh:Show(bq: boolean?)
				if aZ then
					if aZ.ActiveSubTab == bh then
						if not bq and A.ActiveTab ~= aZ then
							aZ:Show()
						end
						return
					end
					local br = A.ActiveTab == aZ
					if aZ.ActiveSubTab then
						aZ.ActiveSubTab:Hide()
					end
					aZ.ActiveSubTab = bh
					aZ.Sides = bh.Sides
					SetButtonActive(true)
					if br then
						FlushTabLayout(bh)
						A:PlayTabAnimation(bh, true, nil, aZ.PreviousSubTab)
						bh:RefreshSides()
						aZ:UpdateTabInfo()
						if A.Searching then
							A:UpdateSearch(A.SearchText)
						end
					else
						bc.Position = UDim2.fromScale(0, 0)
						bc.Visible = true
						bh:RefreshSides()
						if not bq then
							aZ:Show()
						end
					end
					return
				end
				if A.ActiveTab == bh then
					return
				end
				if A.ActiveTab then
					A.ActiveTab:Hide()
				end
				SetButtonActive(true)
				bh:UpdateTabInfo()
				A.ActiveTab = bh
				FlushTabLayout(bh)
				A:PlayTabAnimation(bh, true)
				bh:RefreshSides()
				if A.Searching then
					A:UpdateSearch(A.SearchText)
				end
			end
			function bh:Hide()
				SetButtonActive(false)
				if aZ then
					A:PlayTabAnimation(bh, false)
					aZ.PreviousSubTab = bh
					if aZ.ActiveSubTab == bh then
						aZ.ActiveSubTab = nil
						aZ.Sides = {}
					end
					return
				end
				A:PlayTabAnimation(bh, false)
				aW:HideTabInfo()
				A.PreviousTab = bh
				A.ActiveTab = nil
			end
			function bh:SetVisible(bq: boolean)
				a7.Visible = bq
				if bq or not IsActive() then
					return
				end
				bh:Hide()
				if aZ then
					for br, bs in aZ.SubTabs do
						if bs ~= bh and bs.Button.Visible then
							bs:Show()
							break
						end
					end
				end
			end
			function bh:AddSubTab(...)
				if not a4 then
					error(string.format("Tab '%s' was not created with SubTabs = true", a_))
				end
				local bq = CreateTab(bh, ...)
				bh.SubTabCount += 1
				table.insert(bh.SubTabs, bq)
				if not bh.ActiveSubTab then
					bq:Show(true)
				end
				return bq
			end
			function bh:SetOrder(bq: number)
				a3 = bq
				a7.LayoutOrder = a3
			end
			function bh:SetTooltip(bq: string?)
				bh.Tooltip = bq
				if bh.TooltipTable then
					bh.TooltipTable:Destroy()
					bh.TooltipTable = nil
				end
				if typeof(bq) == "string" then
					bh.TooltipTable = A:AddTooltip(bq, nil, a7)
				end
			end
			function bh:Destroy()
				bh.Destroyed = true
				if bh.Connections then
					for bq, br in bh.Connections do
						br:Disconnect()
					end
				end
				if bh.TooltipTable then
					bh.TooltipTable:Destroy()
					bh.TooltipTable = nil
				end
				for bq, br in bh.Groupboxes do
					if br.Destroy then
						br:Destroy()
					end
				end
				table.clear(bh.Groupboxes)
				for bq, br in bh.Tabboxes do
					if br.Destroy then
						br:Destroy()
					end
				end
				table.clear(bh.Tabboxes)
				for bq, br in bh.DependencyGroupboxes do
					if br.Destroy then
						br:Destroy()
					end
				end
				for bq = #bh.SubTabs, 1, -1 do
					local br = bh.SubTabs[bq]
					if br and not br.Destroyed then
						br:Destroy()
					end
				end
				table.clear(bh.SubTabs)
				if aZ then
					local bq = table.find(aZ.SubTabs, bh)
					if bq then
						table.remove(aZ.SubTabs, bq)
					end
					if aZ.ActiveSubTab == bh then
						aZ.ActiveSubTab = nil
						aZ.Sides = {}
						local br = aZ.SubTabs[1]
						if br then
							br:Show(true)
						end
						if A.ActiveTab == aZ then
							aZ:UpdateTabInfo()
						end
					end
				end
				if bc then
					bc:Destroy()
				end
				if a7 then
					for bq, br in A.TabButtons do
						if typeof(br) == "table" and br.Button == a7 then
							table.remove(A.TabButtons, bq)
							break
						end
					end
					a7:Destroy()
				end
				A.Tabs[a6] = nil
			end
			if typeof(a2) == "string" then
				bh.TooltipTable = A:AddTooltip(a2, nil, a7)
			end
			if not aZ and not A.ActiveTab then
				bh:Show()
			end
			a7.MouseEnter:Connect(function()
				bh:Hover(true)
			end)
			a7.MouseLeave:Connect(function()
				bh:Hover(false)
			end)
			a7.MouseButton1Click:Connect(function()
				bh:Show()
			end)
			A.Tabs[a6] = bh
			return bh
		end
		function aW:AddTab(...)
			return CreateTab(nil, ...)
		end
		function aW:AddKeyTab(...)
			local aZ = nil
			local a_ = nil
			local a0 = nil
			local a1 = nil
			local a2 = nil
			if select("#", ...) == 1 and typeof(...) == "table" then
				local a3 = select(1, ...)
				aZ = a3.Name or "Tab"
				a_ = a3.Icon
				a0 = a3.Description
				a1 = a3.Tooltip
				a2 = a3.Order
			else
				aZ = select(1, ...) or "Tab"
				a_ = select(2, ...)
				a0 = select(3, ...)
				a2 = select(4, ...)
			end
			if not tonumber(a2) then
				a2 = #aJ:GetChildren()
			end
			a_ = a_ or "key"
			local a3: TextButton
			local a4
			local a6
			local a7
			local a8
			a_ = if a_ == "key" then _ else A:GetCustomIcon(a_)
			do
				a3 = New("TextButton", {
					BackgroundColor3 = "MainColor",
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 40),
					Text = "",
					LayoutOrder = a2,
					Parent = aJ,
				})
				New("UICorner", { CornerRadius = UDim.new(0, av.CornerRadius), Parent = a3 })
				if av.Indicator then
					a4 = New(
						"Frame",
						{
							AnchorPoint = Vector2.new(1, 0.5),
							BackgroundColor3 = "AccentColor",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, -2, 0.5, 0),
							Size = UDim2.fromOffset(av.IndicatorWidth, av.IndicatorHeight),
							Parent = a3,
						}
					)
					New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a4 })
				end
				local a9 = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = a3 })
				local ba = New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, aT and 6 or 11),
						PaddingLeft = UDim.new(0, aT and 6 or 12),
						PaddingRight = UDim.new(0, aT and 6 or 12),
						PaddingTop = UDim.new(0, aT and 6 or 11),
						Parent = a9,
					}
				)
				a6 = New("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(30, 0),
					Size = UDim2.new(1, -30, 1, 0),
					Text = aZ,
					TextSize = 16,
					TextTransparency = 0.5,
					TextXAlignment = Enum.TextXAlignment.Left,
					Visible = not aT,
					Parent = a9,
				})
				if a_ then
					a7 = A:CreateIcon(
						a_,
						{
							ImageColor3 = a_.Custom and "WhiteColor" or "AccentColor",
							ImageTransparency = 0.5,
							Size = UDim2.fromScale(1, 1),
							SizeConstraint = aT and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
							Parent = a9,
						}
					)
				end
				table.insert(A.TabButtons, { Label = a6, Padding = ba, Icon = a7 })
				a8 = New(
					"ScrollingFrame",
					{
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollBarThickness = 0,
						Position = UDim2.fromScale(0, 0),
						Size = UDim2.fromScale(1, 1),
						Visible = false,
						Parent = aK,
					}
				)
				New(
					"UIListLayout",
					{
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = UDim.new(0, 8),
						VerticalAlignment = Enum.VerticalAlignment.Center,
						Parent = a8,
					}
				)
				New("UIPadding", { PaddingLeft = UDim.new(0, 1), PaddingRight = UDim.new(0, 1), Parent = a8 })
			end
			local a9 = {
				Description = a0,
				IsKeyTab = true,
				Tooltip = a1,
				TooltipTable = nil,
				Elements = {},
				Window = aW,
				Button = a3,
				Container = a8,
			}
			function a9:AddKeyBox(ba)
				assert(typeof(ba) == "function", "Callback must be a function")
				local bb = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0.75, 0, 0, 21), Parent = a8 })
				local bc = New(
					"TextBox",
					{
						BackgroundColor3 = "MainColor",
						PlaceholderText = "Key",
						Size = UDim2.new(1, -71, 1, 0),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = bb,
					}
				)
				New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = bc })
				local bd = New("UIStroke", {
					Color = "OutlineColor",
					Parent = bc,
				})
				table.insert(
					A.Corners,
					New("UICorner", {
						CornerRadius = UDim.new(0, A.CornerRadius / 2),
						Parent = bc,
					})
				)
				bc.Focused:Connect(function()
					A.Registry[bd].Color = "AccentColor"
					l:Create(bd, A.TweenInfo, { Color = A.Scheme.AccentColor }):Play()
				end)
				bc.FocusLost:Connect(function()
					A.Registry[bd].Color = "OutlineColor"
					l:Create(bd, A.TweenInfo, { Color = A.Scheme.OutlineColor }):Play()
				end)
				local be = New(
					"TextButton",
					{
						AnchorPoint = Vector2.new(1, 0),
						BackgroundColor3 = "MainColor",
						Position = UDim2.fromScale(1, 0),
						Size = UDim2.new(0, 63, 1, 0),
						Text = "Execute",
						TextSize = 14,
						TextTransparency = 0.4,
						Parent = bb,
					}
				)
				New("UIStroke", { Color = "OutlineColor", Parent = be })
				table.insert(
					A.Corners,
					New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = be })
				)
				be.MouseEnter:Connect(function()
					l:Create(be, A.TweenInfo, { TextTransparency = 0 }):Play()
				end)
				be.MouseLeave:Connect(function()
					l:Create(be, A.TweenInfo, { TextTransparency = 0.4 }):Play()
				end)
				be.InputBegan:Connect(function(bf)
					if not IsClickInput(bf) then
						return
					end
					if not A:MouseIsOverFrame(be, bf.Position) then
						return
					end
					ba(bc.Text)
				end)
			end
			function a9:Destroy()
				if a8 then
					a8:Destroy()
				end
				if a3 then
					for ba, bb in A.TabButtons do
						if typeof(bb) == "table" and bb.Button == a3 then
							table.remove(A.TabButtons, ba)
							break
						end
					end
					a3:Destroy()
				end
				A.Tabs[aZ] = nil
			end
			function a9:SetOrder(ba: number)
				a2 = ba
				a3.LayoutOrder = a2
			end
			function a9:RefreshSides() end
			function a9:Resize() end
			function a9:UpdateCorners() end
			function a9:Hover(ba)
				if A.ActiveTab == a9 then
					return
				end
				l:Create(a6, A.TweenInfo, { TextTransparency = ba and 0.25 or 0.5 }):Play()
				if a7 then
					TweenIcon(a7, { ImageTransparency = ba and 0.25 or 0.5 })
				end
			end
			function a9:Show()
				if A.ActiveTab == a9 then
					return
				end
				if A.ActiveTab then
					A.ActiveTab:Hide()
				end
				l:Create(a3, A.TweenInfo, { BackgroundTransparency = 0 }):Play()
				if a4 then
					l:Create(a4, A.TweenInfo, { BackgroundTransparency = 0 }):Play()
				end
				l:Create(a6, A.TweenInfo, { TextTransparency = 0 }):Play()
				if a7 then
					TweenIcon(a7, { ImageTransparency = 0 })
				end
				A:PlayTabAnimation(a9, true)
				if a0 then
					aW:ShowTabInfo(aZ, a0)
				end
				a9:RefreshSides()
				A.ActiveTab = a9
				if A.Searching then
					A:UpdateSearch(A.SearchText)
				end
			end
			function a9:Hide()
				l:Create(a3, A.TweenInfo, { BackgroundTransparency = 1 }):Play()
				if a4 then
					l:Create(a4, A.TweenInfo, { BackgroundTransparency = 1 }):Play()
				end
				l:Create(a6, A.TweenInfo, { TextTransparency = 0.5 }):Play()
				if a7 then
					TweenIcon(a7, {
						ImageTransparency = 0.5,
					})
				end
				A:PlayTabAnimation(a9, false)
				aW:HideTabInfo()
				A.PreviousTab = a9
				A.ActiveTab = nil
			end
			function a9:SetVisible(ba: boolean)
				a3.Visible = ba
				if not ba and A.ActiveTab == a9 then
					a9:Hide()
				end
			end
			function a9:SetTooltip(ba: string?)
				a9.Tooltip = ba
				if a9.TooltipTable then
					a9.TooltipTable:Destroy()
					a9.TooltipTable = nil
				end
				if typeof(ba) == "string" then
					a9.TooltipTable = A:AddTooltip(ba, nil, a3)
				end
			end
			if typeof(a1) == "string" then
				a9.TooltipTable = A:AddTooltip(a1, nil, a3)
			end
			if not A.ActiveTab then
				a9:Show()
			end
			a3.MouseEnter:Connect(function()
				a9:Hover(true)
			end)
			a3.MouseLeave:Connect(function()
				a9:Hover(false)
			end)
			a3.MouseButton1Click:Connect(a9.Show)
			a9.Container = a8
			setmetatable(a9, aq)
			A.Tabs[aZ] = a9
			return a9
		end
		function aW:AddCustomTab(...)
			local aZ = nil
			local a_ = nil
			local a0 = nil
			local a1 = nil
			local a2 = nil
			if select("#", ...) == 1 and typeof(...) == "table" then
				local a3 = select(1, ...)
				aZ = a3.Name or "Tab"
				a_ = a3.Icon
				a0 = a3.Description
				a1 = a3.Tooltip
				a2 = a3.Order
			else
				aZ = select(1, ...) or "Tab"
				a_ = select(2, ...)
				a0 = select(3, ...)
				a2 = select(4, ...)
			end
			if not tonumber(a2) then
				a2 = #aJ:GetChildren()
			end
			local a3: TextButton
			local a4
			local a6
			local a7
			local a8
			a_ = A:GetCustomIcon(a_)
			do
				a3 = New(
					"TextButton",
					{
						BackgroundColor3 = "MainColor",
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 40),
						Text = "",
						LayoutOrder = a2,
						Parent = aJ,
					}
				)
				New("UICorner", { CornerRadius = UDim.new(0, av.CornerRadius), Parent = a3 })
				if av.Indicator then
					a4 = New("Frame", {
						AnchorPoint = Vector2.new(1, 0.5),
						BackgroundColor3 = "AccentColor",
						BackgroundTransparency = 1,
						Position = UDim2.new(0, -2, 0.5, 0),
						Size = UDim2.fromOffset(av.IndicatorWidth, av.IndicatorHeight),
						Parent = a3,
					})
					New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a4 })
				end
				local a9 = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = a3 })
				local ba = New(
					"UIPadding",
					{
						PaddingBottom = UDim.new(0, aT and 6 or 11),
						PaddingLeft = UDim.new(0, aT and 6 or 12),
						PaddingRight = UDim.new(0, aT and 6 or 12),
						PaddingTop = UDim.new(0, aT and 6 or 11),
						Parent = a9,
					}
				)
				a6 = New(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(30, 0),
						Size = UDim2.new(1, -30, 1, 0),
						Text = aZ,
						TextSize = 16,
						TextTransparency = 0.5,
						TextXAlignment = Enum.TextXAlignment.Left,
						Visible = not aT,
						Parent = a9,
					}
				)
				if a_ then
					a7 = A:CreateIcon(a_, {
						ImageColor3 = a_.Custom and "WhiteColor" or "AccentColor",
						ImageTransparency = 0.5,
						Size = UDim2.fromScale(1, 1),
						SizeConstraint = aT and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
						Parent = a9,
					})
				end
				table.insert(A.TabButtons, { Label = a6, Padding = ba, Icon = a7 })
				a8 = New(
					"Frame",
					{
						BackgroundTransparency = 1,
						Position = UDim2.fromScale(0, 0),
						Size = UDim2.fromScale(1, 1),
						Visible = false,
						Parent = aK,
					}
				)
			end
			local a9 = {
				Name = aZ,
				Description = a0,
				IsCustomTab = true,
				Tooltip = a1,
				TooltipTable = nil,
				Connections = {},
				Destroyed = false,
				Window = aW,
				Button = a3,
				Container = a8,
				Sides = {},
				Groupboxes = {},
				Tabboxes = {},
				DependencyGroupboxes = {},
			}
			function a9:RefreshSides() end
			function a9:Resize() end
			function a9:UpdateCorners() end
			function a9:Hover(ba)
				if A.ActiveTab == a9 then
					return
				end
				l:Create(a6, A.TweenInfo, { TextTransparency = ba and 0.25 or 0.5 }):Play()
				if a7 then
					TweenIcon(a7, { ImageTransparency = ba and 0.25 or 0.5 })
				end
			end
			function a9:Show()
				if A.ActiveTab == a9 then
					return
				end
				if A.ActiveTab then
					A.ActiveTab:Hide()
				end
				l:Create(a3, A.TweenInfo, { BackgroundTransparency = 0 }):Play()
				if a4 then
					l:Create(a4, A.TweenInfo, { BackgroundTransparency = 0 }):Play()
				end
				l:Create(a6, A.TweenInfo, { TextTransparency = 0 }):Play()
				if a7 then
					TweenIcon(a7, {
						ImageTransparency = 0,
					})
				end
				A:PlayTabAnimation(a9, true)
				if a0 then
					aW:ShowTabInfo(aZ, a0)
				end
				A.ActiveTab = a9
				if A.Searching then
					A:UpdateSearch(A.SearchText)
				end
			end
			function a9:Hide()
				l:Create(a3, A.TweenInfo, { BackgroundTransparency = 1 }):Play()
				if a4 then
					l:Create(a4, A.TweenInfo, { BackgroundTransparency = 1 }):Play()
				end
				l:Create(a6, A.TweenInfo, { TextTransparency = 0.5 }):Play()
				if a7 then
					TweenIcon(a7, {
						ImageTransparency = 0.5,
					})
				end
				A:PlayTabAnimation(a9, false)
				aW:HideTabInfo()
				A.PreviousTab = a9
				A.ActiveTab = nil
			end
			function a9:SetVisible(ba: boolean)
				a3.Visible = ba
				if not ba and A.ActiveTab == a9 then
					a9:Hide()
				end
			end
			function a9:SetOrder(ba: number)
				a2 = ba
				a3.LayoutOrder = a2
			end
			function a9:SetTooltip(ba: string?)
				a9.Tooltip = ba
				if a9.TooltipTable then
					a9.TooltipTable:Destroy()
					a9.TooltipTable = nil
				end
				if typeof(ba) == "string" then
					a9.TooltipTable = A:AddTooltip(ba, nil, a3)
				end
			end
			function a9:Destroy()
				a9.Destroyed = true
				if a9.Connections then
					for ba, bb in a9.Connections do
						bb:Disconnect()
					end
				end
				if a9.TooltipTable then
					a9.TooltipTable:Destroy()
					a9.TooltipTable = nil
				end
				if A.ActiveTab == a9 then
					a9:Hide()
				end
				if a8 then
					a8:Destroy()
				end
				if a3 then
					for ba, bb in A.TabButtons do
						if typeof(bb) == "table" and bb.Button == a3 then
							table.remove(A.TabButtons, ba)
							break
						end
					end
					a3:Destroy()
				end
				A.Tabs[aZ] = nil
			end
			if typeof(a1) == "string" then
				a9.TooltipTable = A:AddTooltip(a1, nil, a3)
			end
			if not A.ActiveTab then
				a9:Show()
			end
			table.insert(
				a9.Connections,
				a3.MouseEnter:Connect(function()
					a9:Hover(true)
				end)
			)
			table.insert(
				a9.Connections,
				a3.MouseLeave:Connect(function()
					a9:Hover(false)
				end)
			)
			table.insert(a9.Connections, a3.MouseButton1Click:Connect(a9.Show))
			A.Tabs[aZ] = a9
			return a8, a9
		end
		function aW:AddDialog(aZ, a_)
			a_ = A:Validate(a_, B.Dialog)
			local a0
			local a1
			local a2
			local a3
			local a4 = {}
			a1 = New(
				"TextButton",
				{
					AutoButtonColor = false,
					BackgroundColor3 = "DarkColor",
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = "",
					Active = false,
					ZIndex = 9000,
					Visible = true,
					Parent = ax,
				}
			)
			l:Create(a1, A.TweenInfo, {
				BackgroundTransparency = 0.5,
			}):Play()
			a0 = New(
				"TextButton",
				{
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = "BackgroundColor",
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(300, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 1,
					Parent = a1,
				}
			)
			table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, ar.CornerRadius), Parent = a0 }))
			A:AddOutline(a0)
			local a6 = New(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					ZIndex = 2,
					Parent = a0,
				}
			)
			local a7 = New("UIScale", { Scale = 0.95, Parent = a0 })
			l:Create(a7, A.TweenInfo, { Scale = 1 }):Play()
			local a8 = New("UIPadding", {
				PaddingBottom = UDim.new(0, 15),
				PaddingLeft = UDim.new(0, 15),
				PaddingRight = UDim.new(0, 15),
				PaddingTop = UDim.new(0, 15),
				Parent = a6,
			})
			local a9 =
				New("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = a6 })
			local ba = New(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = 1,
					ZIndex = 2,
					Parent = a6,
				}
			)
			New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ba })
			New("UIPadding", {
				PaddingBottom = UDim.new(0, 5),
				Parent = ba,
			})
			local bb = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 20),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1,
				ZIndex = 2,
				Parent = ba,
			})
			New(
				"UIListLayout",
				{
					Padding = UDim.new(0, 6),
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Parent = bb,
				}
			)
			if a_.Icon then
				local bc = A:GetCustomIcon(a_.Icon)
				if bc then
					A:CreateIcon(
						bc,
						{
							Size = UDim2.fromOffset(16, 16),
							ImageColor3 = a_.TitleColor or "FontColor",
							LayoutOrder = 1,
							ZIndex = 2,
							Parent = bb,
						}
					)
				end
			end
			local bc = New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 18),
					AutomaticSize = Enum.AutomaticSize.Y,
					Text = a_.Title,
					TextSize = 18,
					TextColor3 = a_.TitleColor or "FontColor",
					TextXAlignment = Enum.TextXAlignment.Left,
					LayoutOrder = 2,
					ZIndex = 2,
					Parent = bb,
				}
			)
			local bd = New("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 14),
				AutomaticSize = Enum.AutomaticSize.Y,
				Text = a_.Description,
				TextSize = 14,
				TextTransparency = a_.DescriptionColor and 0 or 0.2,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = a_.DescriptionColor or "FontColor",
				TextWrapped = true,
				LayoutOrder = 2,
				ZIndex = 2,
				Parent = ba,
			})
			a2 = New(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = 4,
					ZIndex = 2,
					Parent = a6,
				}
			)
			local be =
				New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = a2 })
			New("UIPadding", { PaddingBottom = UDim.new(0, 5), Parent = a2 })
			local bf = New(
				"Frame",
				{
					BackgroundColor3 = "OutlineColor",
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, 1),
					LayoutOrder = 5,
					ZIndex = 2,
					Parent = a6,
				}
			)
			a3 = New(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = 6,
					ZIndex = 2,
					Parent = a6,
				}
			)
			New(
				"UIListLayout",
				{
					Padding = UDim.new(0, 8),
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					Wraps = true,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Parent = a3,
				}
			)
			New("UIPadding", { PaddingTop = UDim.new(0, 5), Parent = a3 })
			local bg = {
				Destroyed = false,
				Elements = {},
				Container = a2,
				OutsideClickDismiss = a_.OutsideClickDismiss,
			}
			function bg:Resize()
				local bh = (ax.AbsoluteSize.X / A.DPIScale) * 0.75
				local bi = 400
				local bj = 0
				local bk = 0
				local bl = false
				for bm, bn in a4 do
					bl = true
					bk = bk + 1
					bj = bj + bn.Container.Size.X.Offset
				end
				local bm = bi
				if bl then
					local bn = bj + ((bk - 1) * 8) + 30
					bm = math.max(bi, math.min(bn, bh))
				end
				a0.Size = UDim2.fromOffset(bm, 0)
				local bn, bo = A:GetTextBounds(bd.Text, A.Scheme.Font, 14, bm - 30)
				bd.Size = UDim2.new(1, 0, 0, bo)
				local bp = false
				for bq, br in a2:GetChildren() do
					if not br:IsA("UIListLayout") and not br:IsA("UIPadding") then
						bp = true
						break
					end
				end
				a2.Visible = bp
				a3.Visible = bl
				bf.Visible = bl
			end
			function bg:SetTitle(bh)
				bc.Text = bh
				bg:Resize()
			end
			function bg:SetDescription(bh)
				bd.Text = bh
				bg:Resize()
			end
			function bg:Dismiss()
				if bg.Destroyed then
					return
				end
				bg.Destroyed = true
				if A.ActiveDialog == bg then
					A.ActiveDialog = nil
				end
				for bh = #bg.Elements, 1, -1 do
					local bi = bg.Elements[bh]
					if bi and bi.Destroy then
						bi:Destroy()
					end
				end
				table.clear(bg.Elements)
				local bh = l:Create(a7, A.TweenInfo, { Scale = 0.95 })
				l:Create(a1, A.TweenInfo, {
					BackgroundTransparency = 1,
				}):Play()
				bh:Play()
				task.delay(A.TweenInfo.Time, function()
					a1:Destroy()
				end)
				A.Dialogues[aZ] = nil
			end
			a1.MouseButton1Click:Connect(function()
				if a_.OutsideClickDismiss then
					bg:Dismiss()
				end
			end)
			function bg:RemoveFooterButton(bh)
				if a4[bh] then
					a4[bh].Container:Destroy()
					a4[bh] = nil
				end
			end
			function bg:SetButtonDisabled(bh, bi)
				if a4[bh] and type(a4[bh].SetDisabled) == "function" then
					a4[bh]:SetDisabled(bi)
				end
			end
			function bg:SetButtonOrder(bh, bi)
				if a4[bh] and a4[bh].Container then
					a4[bh].Container.LayoutOrder = bi
				end
			end
			function bg:AddFooterButton(bh, bi)
				bg:RemoveFooterButton(bh)
				local bj = bi.WaitTime or 0
				local bk = New(
					"Frame",
					{
						BackgroundTransparency = 1,
						Size = UDim2.fromOffset(0, 26),
						LayoutOrder = bi.Order or 0,
						ZIndex = 2,
						Parent = a3,
					}
				)
				local bl = "MainColor"
				local bm = "OutlineColor"
				local bn = bi.Variant or "Primary"
				if bn == "Primary" then
					bl = "FontColor"
					bm = "FontColor"
				elseif bn == "Secondary" then
					bl = "MainColor"
					bm = "OutlineColor"
				elseif bn == "Destructive" then
					bl = "DestructiveColor"
					bm = "DestructiveColor"
				elseif bn == "Ghost" then
					bl = "BackgroundColor"
					bm = "BackgroundColor"
				end
				local bo = New(
					"TextButton",
					{
						BackgroundColor3 = bl,
						BorderColor3 = bm,
						BackgroundTransparency = bj > 0 and 0.5 or 0,
						Size = UDim2.fromOffset(0, 26),
						Text = "",
						AutoButtonColor = false,
						ZIndex = 2,
						Parent = bk,
					}
				)
				A:AddOutline(bo)
				table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = bo }))
				local bp =
					New("UIPadding", { PaddingLeft = UDim.new(0, 15), PaddingRight = UDim.new(0, 15), Parent = bo })
				local bq = A.Scheme.FontColor
				if bn == "Primary" then
					bq = A.Scheme.BackgroundColor
				elseif bn == "Destructive" then
					bq = Color3.new(1, 1, 1)
				end
				local br = New("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = bi.Title or bh,
					TextColor3 = bq,
					TextTransparency = bj > 0 and 0.5 or 0,
					TextSize = 14,
					ZIndex = 2,
					Parent = bo,
				})
				local bs, bt = A:GetTextBounds(br.Text, A.Scheme.Font, 14, 250)
				bk.Size = UDim2.fromOffset(bs + 30, 26)
				bo.Size = UDim2.fromOffset(bs + 30, 26)
				local bu
				if bj > 0 then
					bu = New(
						"Frame",
						{
							BackgroundColor3 = "AccentColor",
							BorderSizePixel = 0,
							Position = UDim2.new(0, 0, 1, -2),
							Size = UDim2.new(0, 0, 0, 2),
							ZIndex = 2,
							Parent = bo,
						}
					)
					table.insert(
						A.Corners,
						New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = bu })
					)
				end
				local bv = bj <= 0
				local bw = {
					Container = bk,
					SetDisabled = function(bw, bx)
						bv = not bx
						if bx then
							l:Create(bo, A.TweenInfo, { BackgroundTransparency = 0.5 }):Play()
							l:Create(br, A.TweenInfo, { TextTransparency = 0.5 }):Play()
						else
							l:Create(bo, A.TweenInfo, {
								BackgroundTransparency = 0,
							}):Play()
							l:Create(br, A.TweenInfo, { TextTransparency = 0 }):Play()
						end
					end,
				}
				local bx = typeof(bl) == "Color3" and bl or A.Scheme[bl]
				local by = bn == "Ghost" and A.Scheme.MainColor or A:GetBetterColor(bx, 10)
				bo.MouseEnter:Connect(function()
					if not bv then
						return
					end
					l:Create(bo, A.TweenInfo, { BackgroundColor3 = by }):Play()
				end)
				bo.MouseLeave:Connect(function()
					if not bv then
						return
					end
					l:Create(bo, A.TweenInfo, { BackgroundColor3 = bx }):Play()
				end)
				bo.MouseButton1Click:Connect(function()
					if not bv then
						return
					end
					if bi.Callback then
						bi.Callback(bg)
					end
					if a_.AutoDismiss then
						bg:Dismiss()
					end
				end)
				if bj > 0 then
					l:Create(bu, TweenInfo.new(bj, Enum.EasingStyle.Linear), { Size = UDim2.new(1, 0, 0, 2) }):Play()
					task.delay(bj, function()
						bw:SetDisabled(false)
						if bu then
							l:Create(bu, A.TweenInfo, {
								BackgroundTransparency = 1,
							}):Play()
						end
					end)
				end
				a4[bh] = bw
			end
			for bh, bi in a_.FooterButtons do
				if type(bh) == "number" and bi.Id then
					bh = bi.Id
				end
				bg:AddFooterButton(bh, bi)
			end
			setmetatable(bg, aq)
			A.Dialogues[aZ] = bg
			bg:Resize()
			A.ActiveDialog = bg
			return bg
		end
		function aW:Toggle(aZ: boolean?)
			if aX then
				return
			end
			if A.ActiveLoading then
				if aZ == true then
					return
				end
				if not A.Toggled then
					return
				end
			end
			if typeof(aZ) == "boolean" then
				A.Toggled = aZ
			else
				A.Toggled = not A.Toggled
			end
			if not A.Toggled then
				A.SliderInputEpoch = (A.SliderInputEpoch or 0) + 1
				if A.SliderScrollLocks then
					for a_, a0 in A.SliderScrollLocks do
						A.SliderScrollLocks[a_] = nil
						pcall(function()
							a_.ScrollingEnabled = a0.Original
						end)
					end
				end
			end
			if A.Animations and A.Animations.ToggleWindow == true then
				local a_ = A.Toggled
				aX = true
				local a0 = New(
					"CanvasGroup",
					{
						BackgroundTransparency = 1,
						GroupTransparency = a_ and 1 or 0,
						Name = "MainFade",
						Size = UDim2.fromScale(1, 1),
						ZIndex = ax.ZIndex,
						Parent = N,
					}
				)
				ax.Visible = true
				ax.Parent = a0
				task.spawn(function()
					g.Heartbeat:Wait()
					g.Heartbeat:Wait()
					l:Create(a0, A.WindowAnimationInfo, {
						GroupTransparency = a_ and 0 or 1,
					}):Play()
					task.wait(A.WindowAnimationInfo.Time)
					aX = false
					if A.Unloaded then
						return
					end
					ax.Visible = A.Toggled
					ax.Parent = N
					a0:Destroy()
				end)
			else
				ax.Visible = A.Toggled
			end
			if ar.UnlockMouseWhileOpen then
				O.Modal = A.Toggled
			end
			if A.Toggled and not A.IsMobile then
				local a_ = A.ShowCursorBinding
				A.OriginalMouseIconEnabled = i.MouseIconEnabled
				pcall(function()
					g:UnbindFromRenderStep(a_)
				end)
				g:BindToRenderStep(a_, Enum.RenderPriority.Last.Value, function()
					i.MouseIconEnabled = not A.ShowCustomCursor
					R.Position = UDim2.fromOffset(r.X, r.Y)
					R.Visible = A.ShowCustomCursor
					if A.Unloaded == true or not (A.Toggled and N and N.Parent) then
						RestoreMouseIcon()
					end
				end)
			elseif not A.Toggled then
				RestoreMouseIcon()
				ak.Visible = false
				CloseMenus()
			end
		end
		function A:Toggle(aZ: boolean?)
			return aW:Toggle(aZ)
		end
		if ar.EnableSidebarResize then
			local aZ = (ar.MinSidebarWidth + ar.SidebarCompactWidth) * ar.SidebarCollapseThreshold
			local a_, a0
			local a1 = false
			local a2
			local a3 = New(
				"TextButton",
				{
					AnchorPoint = Vector2.new(0.5, 0),
					BackgroundTransparency = 1,
					Position = UDim2.fromScale(0.5, 0),
					Size = UDim2.new(0, 8, 1, 0),
					Text = "",
					Parent = ay,
				}
			)
			a3.MouseEnter:Connect(function()
				l:Create(ay, A.TweenInfo, {
					BackgroundColor3 = A:GetLighterColor(A.Scheme.OutlineColor),
				}):Play()
			end)
			a3.MouseLeave:Connect(function()
				if a1 then
					return
				end
				l:Create(ay, A.TweenInfo, {
					BackgroundColor3 = A.Scheme.OutlineColor,
				}):Play()
			end)
			a3.InputBegan:Connect(function(a4: InputObject)
				if not IsClickInput(a4) then
					return
				end
				A.CantDragForced = true
				a_ = a4.Position
				a0 = aW:GetSidebarWidth()
				a1 = true
				a2 = a4.Changed:Connect(function()
					if a4.UserInputState ~= Enum.UserInputState.End then
						return
					end
					A.CantDragForced = false
					l:Create(ay, A.TweenInfo, { BackgroundColor3 = A.Scheme.OutlineColor }):Play()
					a1 = false
					if a2 and a2.Connected then
						a2:Disconnect()
						a2 = nil
					end
				end)
			end)
			A:GiveSignal(i.InputChanged:Connect(function(a4: InputObject)
				if not A.Toggled or not (N and N.Parent) then
					a1 = false
					if a2 and a2.Connected then
						a2:Disconnect()
						a2 = nil
					end
					return
				end
				if a1 and IsHoverInput(a4) then
					local a6 = a4.Position - a_
					local a7 = a0 + a6.X
					if ar.DisableCompactingSnap then
						aW:SetSidebarWidth(a7)
						return
					end
					if a7 > aZ then
						aW:SetSidebarWidth(math.max(a7, ar.MinSidebarWidth))
					else
						aW:SetSidebarWidth(ar.SidebarCompactWidth)
					end
				end
			end))
		end
		aW:SetAlwaysOnTop(ar.AlwaysOnTop)
		if ar.EnableCompacting and ar.SidebarCompacted then
			aW:SetSidebarWidth(ar.SidebarCompactWidth)
		end
		if ar.AutoShow and not A.ActiveLoading then
			task.spawn(A.Toggle)
		end
		if A.IsMobile then
			local aZ = A:AddDraggableButton("Toggle", function()
				A:Toggle()
			end, true)
			local a_ = A:AddDraggableButton("Lock", function(a_)
				A.CantDragForced = not A.CantDragForced
				a_:SetText(A.CantDragForced and "Unlock" or "Lock")
			end, true)
			if ar.MobileButtonsSide == "Right" then
				aZ.Button.AnchorPoint = Vector2.new(1, 0)
				aZ.Button.Position = UDim2.new(1, -6, 0, 6)
				a_.Button.AnchorPoint = Vector2.new(1, 0)
				a_.Button.Position = UDim2.new(1, -(aZ.Button.Size.X.Offset + 12), 0, 6)
			else
				aZ.Button.AnchorPoint = Vector2.new(0, 0)
				aZ.Button.Position = UDim2.fromOffset(6, 6)
				a_.Button.AnchorPoint = Vector2.new(0, 0)
				a_.Button.Position = UDim2.fromOffset(aZ.Button.Size.X.Offset + 12, 6)
			end
			if ar.ShowMobileButtons == false then
				aZ.Button.Visible = false
				a_.Button.Visible = false
			end
		end
		A:GiveSignal(aD:GetPropertyChangedSignal("Text"):Connect(function()
			A:UpdateSearch(aD.Text)
		end))
		A:GiveSignal(i.InputBegan:Connect(function(aZ: InputObject)
			if A.Unloaded then
				return
			end
			if aZ.KeyCode == Enum.KeyCode.Escape then
				local a_ = i:GetFocusedTextBox()
				if a_ then
					a_:ReleaseFocus()
					return
				end
				if A.ActiveDialog and A.ActiveDialog.OutsideClickDismiss ~= false then
					A.ActiveDialog:Dismiss()
					return
				end
				if aj then
					aj:Close()
					return
				end
				return
			end
			if i:GetFocusedTextBox() then
				return
			end
			if aZ.KeyCode == A.ToggleKeybind then
				A:Toggle()
			end
		end))
		A:GiveSignal(i.WindowFocused:Connect(function()
			A.IsRobloxFocused = true
		end))
		A:GiveSignal(i.WindowFocusReleased:Connect(function()
			A.IsRobloxFocused = false
		end))
		aW.MainFrame = ax
		A.Window = aW
		return aW
	end
	function A:CreateLoading(ar)
		if A.ActiveLoading then
			return A.ActiveLoading
		end
		ar = A:Validate(ar, B.Loading)
		local as = {
			CurrentStep = ar.CurrentStep,
			TotalSteps = ar.TotalSteps,
			ShowSidebar = ar.ShowSidebar,
			AutoResizeHeight = ar.AutoResizeHeight,
			AlwaysOnTop = ar.AlwaysOnTop,
			IsError = false,
			Destroyed = false,
			WindowWidth = ar.WindowWidth,
			WindowHeight = ar.WindowHeight,
			BaseWindowHeight = ar.WindowHeight,
			WindowErrorHeight = ar.WindowHeight,
			ContentWidth = ar.ContentWidth,
			SidebarWidth = ar.SidebarWidth,
		}
		local at = New("ScreenGui", { Name = "ObsidianLoading", DisplayOrder = 999, ResetOnSpawn = false })
		ParentUI(at)
		as.ScreenGui = at
		SetAlwaysOnTop(at, ar.AlwaysOnTop)
		at.DescendantRemoving:Connect(function(au)
			task.defer(function()
				if au.Parent and au:IsDescendantOf(at) then
					return
				end
				A:RemoveFromRegistry(au)
			end)
		end)
		local au = New("TextButton", {
			Name = "Main",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = function()
				return A:GetBetterColor(A.Scheme.BackgroundColor, -1)
			end,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(
				as.ShowSidebar and (as.ContentWidth + as.SidebarWidth) or as.WindowWidth,
				as.WindowHeight
			),
			ClipsDescendants = true,
			Text = "",
			AutoButtonColor = false,
			Parent = at,
		})
		A:AddOutline(au)
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = au }))
		local av = New("UIScale", { Scale = A.IsMobile and 0.8 or 1, Parent = au })
		table.insert(A.Scales, av)
		A.ScalesOffset[av] = A.IsMobile and 0.2 or 0
		local aw = New(
			"Frame",
			{
				Name = "Content",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.new(0, as.ContentWidth, 1, 0),
				Parent = au,
			}
		)
		local ax = New(
			"Frame",
			{
				Name = "SideBar",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(as.ContentWidth, 0),
				Size = UDim2.new(0, as.ShowSidebar and as.SidebarWidth or 0, 1, 0),
				ClipsDescendants = true,
				Visible = as.ShowSidebar,
				Parent = au,
			}
		)
		local ay = New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = ax })
		table.insert(A.Corners, ay)
		A:AddOutline(ax)
		local az = New(
			"Frame",
			{
				BackgroundColor3 = "OutlineColor",
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.new(0, 1, 1, 0),
				Visible = as.ShowSidebar,
				Parent = ax,
			}
		)
		local aA = New(
			"Frame",
			{ Name = "TopBar", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 48), ZIndex = 2, Parent = aw }
		)
		A:MakeDraggable(au, aA, true, true)
		local aB = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Parent = aA,
		})
		New("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
			Parent = aB,
		})
		New("UIPadding", { PaddingLeft = UDim.new(0, 12), Parent = aB })
		if ar.Icon then
			A:CreateIcon(A:GetCustomIcon(ar.Icon), { Size = ar.IconSize, Parent = aB })
		else
			New(
				"TextLabel",
				{
					BackgroundTransparency = 1,
					Size = ar.IconSize,
					Text = ar.Title:sub(1, 1),
					TextScaled = true,
					Visible = false,
					Parent = aB,
				}
			)
		end
		local aC = ar.Icon and (ar.IconSize.X.Offset + 6) or 0
		local aD = math.max(0, (aB.AbsoluteSize.X / A.DPIScale) - aC - 12)
		local aE = math.min(A:GetTextBounds(ar.Title, A.Scheme.Font, 20), aD)
		local aF = New(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(0, aE, 1, 0),
				Text = ar.Title,
				TextSize = 20,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				Parent = aB,
			}
		)
		A:MakeLine(aw, { Position = UDim2.fromOffset(0, 48), Size = UDim2.new(1, 0, 0, 1) })
		local aH = New(
			"Frame",
			{
				Name = "InnerContent",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 49),
				Size = UDim2.new(1, 0, 1, -49),
				Parent = aw,
			}
		)
		New("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 12),
			Parent = aH,
		})
		local aI = New(
			"Frame",
			{ Name = "IconHolder", BackgroundTransparency = 1, Size = UDim2.fromOffset(64, 64), Parent = aH }
		)
		local aJ = A:CreateIcon(
			A:GetCustomIcon(ar.LoadingIcon),
			{
				Name = "LoaderIcon",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(1, 1),
				ImageColor3 = ar.LoadingIconColor
					or ((ar.LoadingIcon == B.Loading.LoadingIcon) and "AccentColor" or "WhiteColor"),
				Parent = aI,
			}
		)
		local aK
		if ar.LoadingIconTweenTime > 0 then
			aK = l:Create(
				aJ,
				TweenInfo.new(ar.LoadingIconTweenTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
				{ Rotation = 360 }
			)
			aK:Play()
		end
		local aL = New(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				AutomaticSize = as.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
				Size = as.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
				Text = "",
				TextSize = 18,
				TextWrapped = as.AutoResizeHeight,
				Parent = aH,
			}
		)
		local aM = New(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				AutomaticSize = as.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
				Size = as.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
				Text = "",
				TextSize = 14,
				TextTransparency = 0.5,
				TextWrapped = as.AutoResizeHeight,
				Parent = aH,
			}
		)
		local aN = New("Frame", { BackgroundColor3 = "MainColor", Size = UDim2.new(0.7, 0, 0, 15), Parent = aH })
		A:AddOutline(aN)
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aN }))
		local aO = New(
			"Frame",
			{ BackgroundColor3 = "AccentColor", BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = aN }
		)
		table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius / 2), Parent = aO }))
		local aP = New(
			"TextLabel",
			{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "", TextSize = 14, ZIndex = 2, Parent = aN }
		)
		New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			Color = GetTextStrokeColor,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Parent = aP,
		})
		local aQ = New("ScrollingFrame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			Size = UDim2.fromScale(1, 1),
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = "OutlineColor",
			Parent = ax,
		})
		local aR =
			New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = aQ })
		New(
			"UIPadding",
			{
				PaddingBottom = UDim.new(0, 12),
				PaddingLeft = UDim.new(0, 12),
				PaddingRight = UDim.new(0, 12),
				PaddingTop = UDim.new(0, 12),
				Parent = aQ,
			}
		)
		local aS = {
			Elements = {},
			DependencyBoxes = {},
			Tabboxes = {},
			BoxHolder = aQ,
			Container = aQ,
			Resize = function(aS)
				aQ.CanvasSize = UDim2.fromOffset(0, aR.AbsoluteContentSize.Y + 24)
			end,
			Tab = { Elements = {}, DependencyBoxes = {}, DependencyGroupboxes = {}, Tabboxes = {} },
		}
		aR:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			aS:Resize()
		end)
		setmetatable(aS, aq)
		as.Sidebar = aS
		local aT = New(
			"Frame",
			{
				Name = "Error",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 49),
				Size = UDim2.new(1, 0, 1, -49),
				ClipsDescendants = true,
				Visible = false,
				Parent = aw,
			}
		)
		local aU = New(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(15, 15),
				Size = UDim2.new(1, -30, 0, 18),
				Text = "Error",
				TextColor3 = "RedColor",
				TextSize = 18,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = aT,
			}
		)
		local aV = New(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(15, 39),
				Size = UDim2.new(1, -30, 1, -90),
				Text = "Error Message",
				TextSize = 14,
				TextTransparency = 0.2,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				Parent = aT,
			}
		)
		local aW = New(
			"Frame",
			{
				BackgroundColor3 = "OutlineColor",
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0.5, 0),
				Position = UDim2.new(0.5, 0, 1, -48),
				Size = UDim2.new(1, -30, 0, 1),
				Visible = false,
				Parent = aT,
			}
		)
		local aX = New(
			"Frame",
			{
				AnchorPoint = Vector2.new(0.5, 1),
				BackgroundTransparency = 1,
				Position = UDim2.new(0.5, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, 42),
				Visible = false,
				Parent = aT,
			}
		)
		New(
			"UIListLayout",
			{
				Padding = UDim.new(0, 8),
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = aX,
			}
		)
		New(
			"UIPadding",
			{ PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 15), PaddingRight = UDim.new(0, 15), Parent = aX }
		)
		function as:UpdateLayout()
			if as.IsError then
				as:RecalculateErrorHeight()
			end
			local aZ = as.ShowSidebar
			local a_ = aZ and (as.ContentWidth + as.SidebarWidth) or as.WindowWidth
			local a0 = as.IsError and as.WindowErrorHeight or as.WindowHeight
			if aZ then
				ax.Visible = true
				az.Visible = true
			end
			l:Create(au, A.TweenInfo, { Size = UDim2.fromOffset(a_, a0) }):Play()
			l:Create(
				ax,
				A.TweenInfo,
				{ Position = UDim2.fromOffset(as.ContentWidth, 0), Size = UDim2.new(
					0,
					aZ and as.SidebarWidth or 0,
					1,
					0
				) }
			):Play()
			l:Create(aw, A.TweenInfo, { Size = UDim2.new(0, aZ and as.ContentWidth or as.WindowWidth, 1, 0) }):Play()
			if not aZ then
				task.delay(A.TweenInfo.Time, function()
					if not as.ShowSidebar then
						ax.Visible = false
						az.Visible = false
					end
				end)
			end
		end
		function as:RecalculateLoadingHeight()
			if not as.AutoResizeHeight then
				return
			end
			local aZ = 49 + 48 + aH.UIListLayout.AbsoluteContentSize.Y
			as.WindowHeight = math.max(as.BaseWindowHeight, aZ)
		end
		function as:SetMessage(aZ)
			aL.Text = aZ
			if as.AutoResizeHeight then
				as:RecalculateLoadingHeight()
				as:UpdateLayout()
			end
		end
		function as:SetDescription(aZ)
			aM.Text = aZ
			if as.AutoResizeHeight then
				as:RecalculateLoadingHeight()
				as:UpdateLayout()
			end
		end
		function as:SetLoadingIcon(aZ)
			local a_ = A:GetCustomIcon(aZ)
			assert(a_, [[Image must be a valid Roblox asset or a valid URL or a valid lucide icon.]])
			local a0 = A:ApplyIcon(aJ, a_)
			if a0 ~= aJ then
				aJ = a0
				as:SetLoadingIconTweenTime(ar.LoadingIconTweenTime)
			end
		end
		function as:SetLoadingIconTweenTime(aZ)
			ar.LoadingIconTweenTime = aZ
			if aK then
				StopTween(aK, true)
				aK = nil
			end
			if aZ > 0 then
				aK = l:Create(
					aJ,
					TweenInfo.new(aZ, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
					{ Rotation = 360 }
				)
				aK:Play()
			else
				aJ.Rotation = 0
			end
		end
		function as:SetLoadingIconColor(aZ)
			SetIconProperties(aJ, { ImageColor3 = aZ })
		end
		function as:SetCurrentStep(aZ)
			as.CurrentStep = math.clamp(aZ, 0, as.TotalSteps)
			local a_ = as.CurrentStep / as.TotalSteps
			l:Create(aO, A.TweenInfo, { Size = UDim2.fromScale(a_, 1) }):Play()
			aP.Text = string.format("%d/%d", as.CurrentStep, as.TotalSteps)
		end
		function as:SetTotalSteps(aZ)
			as.TotalSteps = aZ
			as:SetCurrentStep(as.CurrentStep)
		end
		function as:SetWindowHeight(aZ)
			as.WindowHeight = aZ
			as:UpdateLayout()
		end
		function as:SetWindowWidth(aZ)
			as.WindowWidth = aZ
			as:UpdateLayout()
		end
		function as:SetContentWidth(aZ)
			as.ContentWidth = aZ
			as:UpdateLayout()
		end
		function as:SetSidebarWidth(aZ)
			as.SidebarWidth = aZ
			as:UpdateLayout()
		end
		function as:ShowSidebarPage(aZ)
			as.ShowSidebar = aZ
			as:UpdateLayout()
		end
		function as:ShowErrorPage(aZ)
			as.IsError = aZ
			aH.Visible = not aZ
			aT.Visible = aZ
			if as.ShowSidebar then
				as:ShowSidebarPage(not aZ)
			else
				as:UpdateLayout()
			end
		end
		function as:RecalculateErrorHeight()
			local aZ = (as.ShowSidebar and as.ContentWidth or as.WindowWidth) - 30
			local a_, a0 = A:GetTextBounds(aV.Text, A.Scheme.Font, 14, aZ)
			aV.Size = UDim2.new(1, -30, 0, a0)
			local a1 = aX.Visible
			local a2 = 49 + 15 + 18 + 6 + a0 + 15 + (a1 and 48 or 0)
			as.WindowErrorHeight = a2
		end
		function as:SetErrorMessage(aZ)
			aV.Text = aZ
			as:UpdateLayout()
		end
		function as:SetErrorButtons(aZ)
			assert(typeof(aZ) == "table", "Buttons must be a table")
			for a_, a0 in aX:GetChildren() do
				if a0:IsA("Frame") then
					a0:Destroy()
				end
			end
			local a_ = GetTableSize(aZ) > 0
			aX.Visible = a_
			aW.Visible = a_
			for a0, a1 in aZ do
				local a2 = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 26), Parent = aX })
				local a3 = "MainColor"
				local a4 = "OutlineColor"
				local a6 = a1.Variant or "Primary"
				if a6 == "Primary" then
					a3 = "FontColor"
					a4 = "FontColor"
				elseif a6 == "Secondary" then
					a3 = "MainColor"
					a4 = "OutlineColor"
				elseif a6 == "Destructive" then
					a3 = "DestructiveColor"
					a4 = "DestructiveColor"
				elseif a6 == "Ghost" then
					a3 = "BackgroundColor"
					a4 = "BackgroundColor"
				end
				local a7 = New("TextButton", {
					BackgroundColor3 = a3,
					BorderColor3 = a4,
					Size = UDim2.fromOffset(0, 26),
					Text = "",
					AutoButtonColor = false,
					Parent = a2,
				})
				A:AddOutline(a7)
				table.insert(A.Corners, New("UICorner", { CornerRadius = UDim.new(0, A.CornerRadius), Parent = a7 }))
				New("UIPadding", { PaddingLeft = UDim.new(0, 15), PaddingRight = UDim.new(0, 15), Parent = a7 })
				local a8 = A.Scheme.FontColor
				if a6 == "Primary" then
					a8 = A.Scheme.BackgroundColor
				elseif a6 == "Destructive" then
					a8 = Color3.new(1, 1, 1)
				end
				local a9 = New("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = a1.Title or a0,
					TextColor3 = a8,
					TextSize = 14,
					Parent = a7,
				})
				local ba, bb = A:GetTextBounds(a9.Text, A.Scheme.Font, 14, 250)
				a2.Size = UDim2.fromOffset(ba + 30, 26)
				a7.Size = UDim2.fromOffset(ba + 30, 26)
				local bc = typeof(a3) == "Color3" and a3 or A.Scheme[a3]
				local bd = a6 == "Ghost" and A.Scheme.MainColor or A:GetBetterColor(bc, 10)
				a7.MouseEnter:Connect(function()
					l:Create(a7, A.TweenInfo, { BackgroundColor3 = bd }):Play()
				end)
				a7.MouseLeave:Connect(function()
					l:Create(a7, A.TweenInfo, { BackgroundColor3 = bc }):Play()
				end)
				a7.MouseButton1Click:Connect(function()
					if a1.Callback then
						a1.Callback(as)
					end
				end)
			end
			as:UpdateLayout()
		end
		function as:Destroy()
			if aK then
				StopTween(aK, true)
				aK = nil
			end
			at:Destroy()
			as.Destroyed = true
			A.ActiveLoading = nil
			if A.Toggle and A.Toggled == false and A.Unloaded ~= true then
				A:Toggle(true)
			end
		end
		as.Continue = as.Destroy
		if A.Toggle and A.Toggled and A.Unloaded ~= true then
			A:Toggle(false)
		end
		as:SetCurrentStep(as.CurrentStep)
		A.ActiveLoading = as
		return as
	end
	local function OnPlayerChange()
		if A.Unloaded then
			return
		end
		local ar, as = GetPlayers(), GetPlayers(true)
		for at, au in v do
			if au.Type == "Dropdown" and au.SpecialType == "Player" then
				au:SetValues(au.ExcludeLocalPlayer and as or ar)
			end
		end
	end
	local function OnTeamChange()
		if A.Unloaded then
			return
		end
		local ar = GetTeams()
		for as, at in v do
			if at.Type == "Dropdown" and at.SpecialType == "Team" then
				at:SetValues(ar)
			end
		end
	end
	A:GiveSignal(f.PlayerAdded:Connect(OnPlayerChange))
	A:GiveSignal(f.PlayerRemoving:Connect(OnPlayerChange))
	A:GiveSignal(k.ChildAdded:Connect(OnTeamChange))
	A:GiveSignal(k.ChildRemoved:Connect(OnTeamChange))
	function A:Unload()
		if A.Unloaded then
			return
		end
		A.Unloaded = true
		A.SliderInputEpoch = (A.SliderInputEpoch or 0) + 1
		if A.SliderScrollLocks then
			for ar, as in A.SliderScrollLocks do
				A.SliderScrollLocks[ar] = nil
				pcall(function()
					ar.ScrollingEnabled = as.Original
				end)
			end
		end
		for ar = #A.Signals, 1, -1 do
			local as = table.remove(A.Signals, ar)
			if as and as.Connected then
				as:Disconnect()
			end
		end
		for ar = 1, #A.UnloadSignals do
			local as = table.remove(A.UnloadSignals, 1)
			if as then
				A:SafeCallback(as)
			end
		end
		for ar, as in table.clone(A.Tabs) do
			if as and as.Destroy and not as.Destroyed then
				A:SafeCallback(as.Destroy, as)
			end
		end
		for ar = #w, 1, -1 do
			local as = table.remove(w, ar)
			if as and as.Destroy then
				A:SafeCallback(as.Destroy, as)
			end
		end
		if A.ActiveLoading then
			A.ActiveLoading:Destroy()
		end
		if A.KeybindMenu then
			A.KeybindMenu:Destroy()
		end
		if N then
			N:Destroy()
		end
		table.clear(A.Registry)
		table.clear(v)
		table.clear(u)
		table.clear(t)
		table.clear(s)
		table.clear(w)
		table.clear(A.Tabs)
		table.clear(A.TabButtons)
		table.clear(A.Scales)
		table.clear(A.ScalesOffset)
		table.clear(A.Corners)
		table.clear(A.SpecificCorners)
		table.clear(A.ContextMenus)
		table.clear(A.Notifications)
		table.clear(A.Dialogues)
		table.clear(A.DraggableElements)
		table.clear(A.KeybindToggles)
		table.clear(A.DependencyBoxes)
		table.clear(ai)
		A.Toggle = function(...) end
		A.ScreenGui = nil
		A.Floats = nil
		A.Overlay = nil
		A.WindowContainer = nil
		A.KeybindFrame = nil
		A.KeybindContainer = nil
		A.KeybindMenu = nil
		if m().Library == A then
			m().Library = nil
		end
	end
	m().Library = A
	return A
end)()
local aa = (function()
	local aa = game:GetService("UserInputService")
	local ab = {}
	local function roundFluent(ac, ad)
		if ad == 0 then
			return math.floor(ac)
		end
		local ae = tostring(ac)
		local af = string.find(ae, ".", 1, true)
		return af and tonumber(string.sub(ae, 1, af + ad)) or ac
	end
	local function find(ac, ad)
		for ae, af in ipairs(ac or {}) do
			if af == ad then
				return true
			end
		end
		return false
	end
	function ab.new(ac, ad)
		local ae = { group = ac, dead = false, owned = {} }
		local function fire(af)
			if ae.dead then
				return
			end
			local ag = true
			if af.callback then
				local ah, ai = pcall(af.callback, af.Value)
				ag = ag and ah and ai ~= false
			end
			if af.changed then
				local ah, ai = pcall(af.changed, af.Value)
				ag = ag and ah and ai ~= false
			end
			return ag
		end
		local function add(af, ag, ah)
			assert(not ae.dead, "group adapter is destroyed")
			local ai = ah.Default
			local aj = ah.Values or {}
			if af == "Toggle" then
				ai = not not ai
			end
			if af == "Slider" then
				ai = roundFluent(math.clamp(ai, ah.Min, ah.Max), ah.Rounding)
			end
			if af == "Dropdown" then
				if ah.Multi then
					local ak = {}
					if type(ai) == "table" then
						for al, am in pairs(ai) do
							local an = type(al) == "number" and am or al
							if (type(al) == "number" or am == true) and find(aj, an) then
								ak[an] = true
							end
						end
					end
					ai = ak
				else
					if type(ai) == "number" then
						ai = aj[ai]
					end
					if ai ~= nil and not find(aj, ai) then
						ai = nil
					end
				end
			end
			if af == "Input" and ai == nil then
				ai = ""
			end
			local ak = { Value = ai, callback = ah.Callback, kind = af, Values = aj, muted = false }
			local al = ai
			if af == "Dropdown" and ah.Multi then
				al = {}
				for am, an in ipairs(aj) do
					if ai[an] then
						table.insert(al, an)
					end
				end
			end
			local am = {
				Text = ah.Title,
				Default = al,
				Min = ah.Min,
				Max = ah.Max,
				Rounding = ah.Rounding,
				Values = aj,
				Multi = ah.Multi,
				AllowNull = ah.AllowNull,
				Placeholder = ah.Placeholder,
				Numeric = ah.Numeric,
				Finished = ah.Finished,
				AllowEmpty = true,
				ClearTextOnFocus = false,
				AllowRightClickInput = false,
			}
			local an = assert(ac["Add" .. af](ac, ag, am), "missing Obsidian element")
			ak.raw = an
			function ak:OnChanged(ao)
				if self.owner.dead then
					return
				end
				self.changed = ao
				ao(self.Value)
			end
			function ak:SetValue(ao)
				if self.dead or self.owner.dead then
					return
				end
				if af == "Toggle" then
					ao = not not ao
				end
				if af == "Slider" then
					ao = roundFluent(math.clamp(ao, ah.Min, ah.Max), ah.Rounding)
				end
				if af == "Dropdown" and ah.Multi then
					local ap = {}
					if type(ao) == "table" then
						for aq, ar in pairs(ao) do
							local as = type(aq) == "number" and ar or aq
							if (type(aq) == "number" or ar == true) and find(self.Values, as) then
								ap[as] = true
							end
						end
					end
					ao = ap
				elseif af == "Dropdown" and ao and not find(self.Values, ao) then
					ao = self.Value
				end
				self.Value = ao
				self.muted = true
				an:SetValue(ao)
				self.muted = false
				fire(self)
			end
			function ak:SetValues(ao)
				assert(af == "Dropdown", "SetValues only supported for dropdowns")
				self.Values = ao or self.Values
				self.muted = true
				an:SetValues(self.Values)
				an.Value = self.Value
				if an.RefreshPool then
					an:RefreshPool()
				end
				if an.Display then
					an:Display()
				end
				self.muted = false
			end
			function ak:SetTitle(ao)
				if an.SetText then
					an:SetText(ao)
				end
			end
			ak.owner = ae
			an:OnChanged(function(ao)
				if ae.dead or ak.muted then
					return
				end
				if af == "Slider" then
					ao = roundFluent(math.clamp(ao, ah.Min, ah.Max), ah.Rounding)
					if an.Value ~= ao then
						ak.muted = true
						an:SetValue(ao)
						ak.muted = false
					end
				end
				local ap = ak.Value
				local aq = ad and (ad.AdapterNoticeSerial or 0) or 0
				ak.Value = ao
				local ar = fire(ak)
				if
					ar
					and not ae.dead
					and ak.Value == ao
					and ad
					and not ad.AdapterInitializing
					and (ad.AdapterNoticeSerial or 0) == aq
				then
					local as
					if af == "Toggle" and ao ~= ap then
						as = ao and "On" or "Off"
					elseif af == "Dropdown" and type(ao) == "string" then
						as = "Selected: " .. ao
					end
					if as then
						pcall(function()
							ad:Notify({ Title = ah.Title, Description = as, Time = 1.5 })
						end)
					end
				end
			end)
			if af == "Toggle" or af == "Slider" then
				if ak.callback then
					pcall(ak.callback, ak.Value)
				end
			end
			return ak
		end
		for af, ag in ipairs({ "Toggle", "Slider", "Dropdown", "Input" }) do
			ae["Add" .. ag] = function(ah, ai, aj)
				return add(ag, ai, aj)
			end
		end
		function ae:Notify(af)
			if self.dead or not ad then
				return
			end
			ad:Notify({ Title = af.Title, Description = af.Content, Time = af.Duration })
		end
		function ae:AddLabel(af)
			local ag = assert(ac:AddLabel({ Text = af, DoesWrap = true }))
			return {
				SetText = function(ah, ai)
					if not self.dead then
						if ag.Text ~= ai then ag:SetText(ai) end
					end
				end,
			}
		end
		function ae:AddButton(af)
			assert(not self.dead, "group adapter is destroyed")
			local ag = assert(ac:AddButton({
				Text = af.Title,
				Func = function(...)
					if not self.dead and af.Callback then
						af.Callback(...)
					end
				end,
			}))
			return {
				SetTitle = function(ah, ai)
					if ag.Text ~= ai then ag:SetText(ai) end
				end,
			}
		end
		function ae:BindSliderInput(af, ag, ah)
			local ai = { connections = {}, active = nil, dead = false }
			local function update(aj)
				local ak, al = ah()
				if type(aj) ~= "number" or al <= 0 then
					return
				end
				local am = math.clamp((aj - ak) / al, 0, 1)
				af:SetValue(
					af.raw.Min and (af.raw.Min + (af.raw.Max - af.raw.Min) * am) or (af.min + (af.max - af.min) * am)
				)
			end
			table.insert(
				ai.connections,
				ag.began:Connect(function(aj)
					if not ai.dead and not ai.active and (aj.kind == "touch" or aj.kind == "mouse") then
						ai.active = aj
						update(aj.x)
					end
				end)
			)
			table.insert(
				ai.connections,
				ag.changed:Connect(function(aj)
					local ak = ai.active
					if not ai.dead and ak and (aj == ak or (ak.kind == "mouse" and aj.kind == "mouseMove")) then
						update(aj.x)
					end
				end)
			)
			table.insert(
				ai.connections,
				ag.ended:Connect(function(aj)
					if ai.active == aj then
						ai.active = nil
					end
				end)
			)
			function ai:Cancel()
				self.active = nil
			end
			function ai:Destroy()
				if self.dead then
					return
				end
				self.dead = true
				self.active = nil
				for aj, ak in ipairs(self.connections) do
					ak:Disconnect()
				end
				table.clear(self.connections)
			end
			table.insert(self.owned, ai)
			return ai
		end
		function ae:Destroy()
			if self.dead then
				return
			end
			self.dead = true
			for af, ag in ipairs(self.owned) do
				ag:Destroy()
			end
			table.clear(self.owned)
		end
		local af = ae.AddSlider
		function ae:AddSlider(ag, ah)
			local ai = af(self, ag, ah)
			ai.min, ai.max = ah.Min, ah.Max
			return ai
		end
		return ae
	end
	function ab.wrapTab(ac, ad)
		local ae = ad.IsMobile == true or (aa.TouchEnabled and not aa.MouseEnabled) or workspace.CurrentCamera.ViewportSize.X < 800
		ac.SingleColumn = ae
		if ac.Sides and ac.Sides[1] then
			ac.Sides[1].ScrollBarThickness = 3
			ac.Sides[1].ScrollBarImageTransparency = 0.45
		end
		if ac.RefreshSides then
			ac:RefreshSides()
		end
		local af = { tab = ac, library = ad, groups = {}, active = nil, dead = false }
		function af:AddSection(ag, ah)
			assert(not self.dead, "tab adapter is destroyed")
			local ai = #self.groups + 1
			local aj = ae and "Left" or (ah or (ai % 2 == 1 and "Left" or "Right"))
			local ak = assert(self.tab:AddGroupbox({ Name = ag, Side = aj, PopOut = false, DisableCollapsing = true }))
			if ak.BoxHolder then
				ak.BoxHolder.LayoutOrder = ai
			end
			local al = ab.new(ak, self.library)
			table.insert(self.groups, al)
			self.active = al
			return al
		end
		local function active(ag)
			assert(not ag.dead, "tab adapter is destroyed")
			if not ag.active then
				ag:AddSection("")
			end
			return ag.active
		end
		for ag, ah in ipairs({ "Toggle", "Slider", "Dropdown", "Input" }) do
			af["Add" .. ah] = function(ai, aj, ak)
				return active(ai)["Add" .. ah](active(ai), aj, ak)
			end
		end
		function af:AddButton(ag)
			return active(self):AddButton(ag)
		end
		function af:AddLabel(ag)
			return active(self):AddLabel(ag)
		end
		function af:Destroy()
			if self.dead then
				return
			end
			self.dead = true
			for ag, ah in ipairs(self.groups) do
				ah:Destroy()
			end
			table.clear(self.groups)
		end
		return af
	end
	function ab.wrapWindow(ac, ad)
		local ae = { raw = ac, library = ad, tabs = {}, dead = false }
		setmetatable(ae, {
			__index = function(af, ag)
				if ag == "Minimized" then
					return not af.library.Toggled
				end
				return nil
			end,
		})
		function ae:AddTab(af)
			assert(not self.dead, "window adapter is destroyed")
			local ag = type(af) == "table" and af.Title or af
			local ah = type(af) == "table" and af.Icon or nil
			if ah == "" then
				ah = nil
			end
			local ai = assert(self.raw:AddTab(ag, ah))
			local aj = ab.wrapTab(ai, self.library)
			table.insert(self.tabs, aj)
			return aj
		end
		function ae:Minimize()
			if not self.dead then
				self.library:Toggle()
			end
		end
		function ae:SelectTab(af)
			local ag = self.tabs[af]
			if not self.dead and ag then
				ag.tab:Show()
			end
		end
		function ae:Destroy()
			if self.dead then
				return
			end
			self.dead = true
			for af, ag in ipairs(self.tabs) do
				ag:Destroy()
			end
			table.clear(self.tabs)
		end
		return ae
	end
	local ac = {
		["Default"] = { { 18, 20, 26 }, { 25, 29, 37 }, { 80, 195, 208 }, { 44, 52, 65 }, { 240, 244, 250 } },
		["BBot"] = { { 35, 35, 35 }, { 30, 30, 30 }, { 126, 72, 163 }, { 20, 20, 20 }, { 255, 255, 255 } },
		["Fatality"] = { { 25, 19, 53 }, { 30, 24, 66 }, { 197, 7, 84 }, { 60, 53, 93 }, { 255, 255, 255 } },
		["Jester"] = { { 28, 28, 28 }, { 36, 36, 36 }, { 219, 68, 103 }, { 55, 55, 55 }, { 255, 255, 255 } },
		["Mint"] = { { 28, 28, 28 }, { 36, 36, 36 }, { 61, 180, 136 }, { 55, 55, 55 }, { 255, 255, 255 } },
		["Tokyo Night"] = { { 22, 22, 31 }, { 25, 25, 37 }, { 103, 89, 179 }, { 50, 50, 50 }, { 255, 255, 255 } },
		["Ubuntu"] = { { 50, 50, 50 }, { 62, 62, 62 }, { 226, 88, 30 }, { 25, 25, 25 }, { 255, 255, 255 } },
		["Quartz"] = { { 29, 27, 38 }, { 35, 35, 48 }, { 66, 110, 135 }, { 39, 35, 47 }, { 255, 255, 255 } },
		["Nord"] = { { 46, 52, 64 }, { 59, 66, 82 }, { 136, 192, 208 }, { 76, 86, 106 }, { 236, 239, 244 } },
		["Dracula"] = { { 40, 42, 54 }, { 68, 71, 90 }, { 255, 121, 198 }, { 98, 114, 164 }, { 248, 248, 242 } },
		["Monokai"] = { { 30, 31, 28 }, {
			39,
			40,
			34,
		}, { 249, 38, 114 }, { 73, 72, 62 }, { 248, 248, 242 } },
		["Gruvbox"] = { { 40, 40, 40 }, { 60, 56, 54 }, { 251, 73, 52 }, { 80, 73, 69 }, { 235, 219, 178 } },
		["Solarized"] = { { 0, 43, 54 }, { 7, 54, 66 }, {
			203,
			75,
			22,
		}, { 88, 110, 117 }, { 131, 148, 150 } },
		["Catppuccin"] = { { 30, 30, 46 }, { 48, 45, 65 }, {
			245,
			194,
			231,
		}, { 87, 82, 104 }, {
			217,
			224,
			238,
		} },
		["One Dark"] = { { 33, 37, 43 }, { 40, 44, 52 }, { 198, 120, 221 }, { 92, 99, 112 }, { 171, 178, 191 } },
		["Cyberpunk"] = { { 26, 26, 46 }, { 38, 35, 53 }, { 0, 255, 159 }, { 65, 60, 94 }, { 249, 249, 249 } },
		["Oceanic Next"] = { { 22, 35, 42 }, { 27, 43, 52 }, { 102, 153, 204 }, { 52, 61, 70 }, { 216, 222, 233 } },
		["Material"] = { { 21, 21, 21 }, { 33, 33, 33 }, { 130, 170, 255 }, { 66, 66, 66 }, { 238, 255, 255 } },
	}
	function ab.wrapLibrary(ad)
		local ae = { native = ad, GUI = ad.ScreenGui, dead = false }
		function ae:SetTheme(af)
			local ag = assert(ac[af], "unsupported saved theme")
			local ah = { "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor" }
			for ai, aj in ipairs(ah) do
				local ak = ag[ai]
				self.native.Scheme[aj] = Color3.fromRGB(ak[1], ak[2], ak[3])
			end
			self.native.IsLightTheme = false
			self.native:UpdateColorsUsingRegistry()
			self.Theme = af
		end
		function ae:CreateWindow(af)
			assert(not self.dead, "library adapter is destroyed")
			local ag = assert(
				self.native:CreateWindow({
					Title = af.Title,
					Footer = af.Footer,
					Size = af.Size,
					ToggleKeybind = af.MinimizeKey,
					AutoShow = af.AutoShow ~= false,
					ShowCustomCursor = false,
					ShowMobileButtons = false,
				})
			)
			local viewport = workspace.CurrentCamera.ViewportSize
			self.native.MinSize = Vector2.new(math.min(800, viewport.X-32), math.min(480, viewport.Y-64))
			ag:SetSidebarWidth(math.min(190, viewport.X*0.28))
			self.window = ab.wrapWindow(ag, self.native)
			self:SetTheme(af.Theme or "Default")
			return self.window
		end
		function ae:Notify(af)
			if self.dead then
				return
			end
			self.native.AdapterNoticeSerial = (self.native.AdapterNoticeSerial or 0) + 1
			pcall(function()
				self.native:Notify({ Title = af.Title, Description = af.Content, Time = af.Duration })
			end)
		end
		function ae:CloseDropdowns()
			for af, ag in table.clone(self.native.ContextMenus) do
				if ag.Active then
					ag:Close()
				end
			end
		end
		function ae:Destroy()
			if self.dead then
				return
			end
			self.dead = true
			if self.window then
				self.window:Destroy()
			end
			self.native:Unload()
		end
		return ae
	end
	return ab
end)()
return { Library = a, Adapter = aa }
]==], 'EXA-Classic-UI')
local uiChunk=compile([=[-- Built by Olivia — https://discord.gg/ojailbreaks
-- EXA classic UI integration; controller actions remain owned by the kaitun.
return function(api, kit, installLogo)
    local env = getgenv()
    local Players = game:GetService("Players")
    local Input = game:GetService("UserInputService")
    local Http = game:GetService("HttpService")
    local player = Players.LocalPlayer
    local lib = kit.Adapter.wrapLibrary(kit.Library)
    local native = kit.Library
    native.AdapterInitializing = true
    local viewport = workspace.CurrentCamera.ViewportSize
    local function footerText(key)
        return "Bee Swarm Kaitun " .. tostring(api.Version) .. " | " .. key .. ": menu | F6: stop | F7: earnings"
    end
    local window = lib:CreateWindow({
        Title = "Kaitun", Footer = footerText(api.Config.MenuKey),
        Size = UDim2.fromOffset(math.min(860, viewport.X - 32), math.min(570, viewport.Y - 64)),
        MinimizeKey = (function()
            local ok, keyCode = pcall(function() return Enum.KeyCode[api.Config.MenuKey] end)
            return ok and keyCode or Enum.KeyCode.F8
        end)(), AutoShow = true, Theme = "Default",
    })
    -- Game callbacks may run at normal script identity; keep the menu readable there.
    lib.GUI.Parent = player:WaitForChild("PlayerGui")
    window.raw:SetSidebarWidth(155)
    native.MinSize = Vector2.new(math.min(660, viewport.X - 32), math.min(420, viewport.Y - 64))
    local UI = { API = api, Library = lib, Native = native, Window = window,
        Controls = {}, Settings = { Theme = "EXA Classic", AutoMinimize = true, MenuKey = api.Config.MenuKey },
        Connections = {}, Dead = false, Initializing = true, Pending = {}, Applying = false,
        Message = "Ready. Press Start Kaitun.", Labels = {} }
    env.BSS_KAITUN_UI = UI

    local function theme(name)
        if name == "EXA Classic" then
            lib:SetTheme("Default")
            local colors = {
                BackgroundColor = Color3.fromRGB(12, 12, 14),
                MainColor = Color3.fromRGB(19, 19, 22),
                AccentColor = Color3.fromRGB(130, 80, 255),
                OutlineColor = Color3.fromRGB(44, 44, 48),
                FontColor = Color3.fromRGB(237, 237, 241),
            }
            for key, value in pairs(colors) do native.Scheme[key] = value end
            native:UpdateColorsUsingRegistry()
        else lib:SetTheme(name) end
        UI.Settings.Theme = name
    end
    theme("EXA Classic")
    if installLogo then installLogo(window.raw.MainFrame) end
    -- Independent launcher stays visible while the menu and earnings are hidden.
    local launcherGui = Instance.new("ScreenGui")
    launcherGui.Name = "EXABSS_Launcher"
    launcherGui.ResetOnSpawn = false
    launcherGui.IgnoreGuiInset = false
    launcherGui.DisplayOrder = 80
    launcherGui.Parent = player:WaitForChild("PlayerGui")
    local launcher = Instance.new("TextButton")
    launcher.Name = "ToggleMenu"
    launcher.Size = UDim2.fromOffset(54, 54)
    launcher.Position = typeof(env.EXA_BSS_LAUNCHER_POSITION)=="UDim2" and env.EXA_BSS_LAUNCHER_POSITION or UDim2.new(0, 12, 0.5, -27)
    launcher.Active = true
    launcher.Text = ""
    launcher.BackgroundColor3 = Color3.fromRGB(18, 17, 28)
    launcher.BorderSizePixel = 0
    launcher.Parent = launcherGui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 15)
    corner.Parent = launcher
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(153, 97, 255)
    outline.Thickness = 1.5
    outline.Parent = launcher
    -- Reuse the bundled vector logo; no image download or asset permission needed.
    local logoTitle = Instance.new("TextLabel")
    logoTitle.Text = "EXA HUB"
    logoTitle.Visible = false
    logoTitle.Parent = launcher
    local logoSlot = Instance.new("TextLabel")
    logoSlot.Text = ""
    logoSlot.BackgroundTransparency = 1
    logoSlot.Size = UDim2.fromOffset(38, 38)
    logoSlot.Position = UDim2.fromOffset(8, 8)
    logoSlot.Parent = launcher
    if installLogo then installLogo(launcher) end
    logoTitle:Destroy()
    local closeMenu = Instance.new("TextButton")
    closeMenu.Name = "HideMenu"
    closeMenu.Text = "×"
    closeMenu.Font = Enum.Font.Gotham
    closeMenu.TextSize = 24
    closeMenu.TextColor3 = Color3.fromRGB(213, 204, 233)
    closeMenu.BackgroundColor3 = Color3.fromRGB(25, 23, 33)
    closeMenu.BorderSizePixel = 0
    closeMenu.Size = UDim2.fromOffset(30, 30)
    closeMenu.Position = UDim2.new(1, -38, 0, 10)
    closeMenu.ZIndex = 20
    closeMenu.Parent = window.raw.MainFrame
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = closeMenu
    function UI.ToggleMenu()
        if not UI.Dead then window:Minimize() end
        return native.Toggled
    end
    local launcherDrag={active=false,moved=false}
    function UI.MoveLauncherTo(point)
        if UI.Dead then return end
        local canvas=launcherGui.AbsoluteSize
        local size=launcher.AbsoluteSize
        local x=math.clamp(point.X,8,math.max(8,canvas.X-size.X-8))
        local y=math.clamp(point.Y,8,math.max(8,canvas.Y-size.Y-8))
        launcher.Position=UDim2.fromOffset(x,y)
        env.EXA_BSS_LAUNCHER_POSITION=launcher.Position
    end
    function UI.ClampLauncher()
        local size=launcherGui.AbsoluteSize
        local pos=launcher.Position
        if size.X>0 and size.Y>0 then UI.MoveLauncherTo(Vector2.new(pos.X.Scale*size.X+pos.X.Offset,pos.Y.Scale*size.Y+pos.Y.Offset)) end
    end
    table.insert(UI.Connections, launcher.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Keyboard then launcherDrag.moved=false return end
        if launcherDrag.active then return end
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            local size=launcherGui.AbsoluteSize
            local pos=launcher.Position
            launcherDrag.active=true
            launcherDrag.moved=false
            launcherDrag.pointer=input
            launcherDrag.start=Vector2.new(input.Position.X,input.Position.Y)
            launcherDrag.origin=Vector2.new(pos.X.Scale*size.X+pos.X.Offset,pos.Y.Scale*size.Y+pos.Y.Offset)
        end
    end))
    table.insert(UI.Connections, Input.InputChanged:Connect(function(input)
        if not launcherDrag.active or UI.Dead then return end
        if input==launcherDrag.pointer or (launcherDrag.pointer.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement) then
            local delta=Vector2.new(input.Position.X,input.Position.Y)-launcherDrag.start
            if delta.Magnitude>=6 then launcherDrag.moved=true end
            if launcherDrag.moved then UI.MoveLauncherTo(launcherDrag.origin+delta) end
        end
    end))
    table.insert(UI.Connections, Input.InputEnded:Connect(function(input)
        if launcherDrag.active and (input==launcherDrag.pointer or input.UserInputType==Enum.UserInputType.MouseButton1) then
            launcherDrag.active=false
            launcherDrag.pointer=nil
        end
    end))
    table.insert(UI.Connections, Input.WindowFocusReleased:Connect(function()
        launcherDrag.active=false
        launcherDrag.pointer=nil
    end))
    table.insert(UI.Connections, launcher.Activated:Connect(function()
        if not launcherDrag.moved then UI.ToggleMenu() end
    end))
    table.insert(UI.Connections, closeMenu.Activated:Connect(function()
        if native.Toggled then UI.ToggleMenu() end
    end))
    UI.Launcher = launcher


    local function notify(message)
        UI.Message = tostring(message)
        if not UI.Dead then lib:Notify({ Title = "Kaitun", Content = UI.Message, Duration = 3 }) end
    end

    -- Changing the menu key must not stop the kaitun: the library reads
    -- native.ToggleKeybind on every keypress, so updating it is enough.
    local function applyMenuKey(key)
        local ok, keyCode = pcall(function() return Enum.KeyCode[key] end)
        if not ok or not keyCode or key == "F6" or key == "F7" then return false end
        native.ToggleKeybind = keyCode
        UI.Settings.MenuKey = key
        pcall(function() window.raw:SetFooter(footerText(key)) end)
        if UI.Labels.MenuKey then
            UI.Labels.MenuKey:SetText(key .. ": show / hide menu")
        end
        return true
    end
    UI.ApplyMenuKey = applyMenuKey

    -- Shared formatters live above the HUD because the panel's updater closes
    -- over them; declared later they would resolve as globals and be nil.
    local function number(n)
        if type(n) ~= "number" then return "—" end
        if n >= 1e9 then return string.format("%.2f B", n / 1e9) end
        if n >= 1e6 then return string.format("%.2f M", n / 1e6) end
        if n >= 1e3 then return string.format("%.1f K", n / 1e3) end
        return string.format("%.0f", n)
    end
    local function escape(text)
        return tostring(text or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
    end

    ------------------------------------------------------------------ HUD
    -- Earnings panel: its own ScreenGui so it survives menu minimise and shows
    -- what the session actually produced, not only the next action.
    local hudGui = Instance.new("ScreenGui")
    hudGui.Name = "EXABSS_HUD"
    hudGui.ResetOnSpawn = false
    hudGui.IgnoreGuiInset = true
    hudGui.DisplayOrder = 60
    hudGui.Parent = player:WaitForChild("PlayerGui")

    local hudFrame = Instance.new("Frame")
    hudFrame.Name = "Panel"
    hudFrame.Size = UDim2.fromOffset(336, 486)
    hudFrame.Position = UDim2.new(0, 16, 0, 108)
    hudFrame.BackgroundColor3 = Color3.fromRGB(13, 13, 16)
    hudFrame.BackgroundTransparency = 0.06
    hudFrame.BorderSizePixel = 0
    hudFrame.Active = true
    hudFrame.Draggable = true
    hudFrame.Parent = hudGui
    local hudCorner = Instance.new("UICorner")
    hudCorner.CornerRadius = UDim.new(0, 8)
    hudCorner.Parent = hudFrame
    local hudStroke = Instance.new("UIStroke")
    hudStroke.Color = Color3.fromRGB(60, 40, 110)
    hudStroke.Thickness = 1
    hudStroke.Parent = hudFrame

    local function hudLabel(parent, name, text, x, y, w, h, size, color, bold)
        local label = Instance.new("TextLabel")
        label.Name = name
        label.BackgroundTransparency = 1
        label.Position = UDim2.fromOffset(x, y)
        label.Size = UDim2.fromOffset(w, h)
        label.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
        label.TextSize = size
        label.TextColor3 = color
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.Text = text
        label.Parent = parent
        return label
    end
    local ink = Color3.fromRGB(239, 237, 249)
    local muted = Color3.fromRGB(151, 148, 172)
    local purple = Color3.fromRGB(176, 140, 255)
    local green = Color3.fromRGB(114, 226, 177)
    hudFrame.ClipsDescendants = true
    hudCorner.CornerRadius = UDim.new(0, 14)
    hudStroke.Color = Color3.fromRGB(74, 61, 110)
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(Color3.fromRGB(29, 25, 41), Color3.fromRGB(13, 14, 21))
    gradient.Rotation = 75
    gradient.Parent = hudFrame
    hudLabel(hudFrame, "Brand", "K / SESSION EARNINGS", 16, 12, 220, 18, 11, purple, true)
    hudLabel(hudFrame, "Shortcut", "F7 · HIDE", 258, 12, 66, 18, 10, muted, false)
    local statusDot = Instance.new("Frame")
    statusDot.Size = UDim2.fromOffset(6, 6)
    statusDot.Position = UDim2.fromOffset(17, 41)
    statusDot.BackgroundColor3 = green
    statusDot.BorderSizePixel = 0
    statusDot.Parent = hudFrame
    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = statusDot
    local statusLabel = hudLabel(hudFrame, "Status", "Waiting for data", 31, 34, 190, 20, 11, muted, false)
    local timeLabel = hudLabel(hudFrame, "Uptime", "00:00:00", 246, 34, 74, 20, 11, muted, false)
    local hero = Instance.new("Frame")
    hero.Name = "HoneyHero"
    hero.Position = UDim2.fromOffset(8, 60)
    hero.Size = UDim2.fromOffset(320, 120)
    hero.BackgroundColor3 = Color3.fromRGB(45, 34, 56)
    hero.BackgroundTransparency = 0.2
    hero.BorderSizePixel = 0
    hero.Parent = hudFrame
    local heroCorner = Instance.new("UICorner")
    heroCorner.CornerRadius = UDim.new(0, 12)
    heroCorner.Parent = hero
    local heroGradient = Instance.new("UIGradient")
    heroGradient.Color = ColorSequence.new(Color3.fromRGB(91, 65, 114), Color3.fromRGB(27, 26, 39))
    heroGradient.Rotation = 20
    heroGradient.Parent = hero
    local heroOutline = Instance.new("UIStroke")
    heroOutline.Color = Color3.fromRGB(112, 86, 137)
    heroOutline.Transparency = 0.6
    heroOutline.Parent = hero
    hudLabel(hudFrame, "HoneyCaption", "HONEY EARNED", 16, 68, 290, 16, 10, muted, true)
    local honeyLabel = hudLabel(hudFrame, "HoneyEarned", "+0", 15, 86, 302, 39, 30, Color3.fromRGB(255, 218, 135), true)
    local rateLabel = hudLabel(hudFrame, "HoneyRate", "0 / hour", 17, 128, 302, 18, 11, muted, false)
    local honeyGradient = Instance.new("UIGradient")
    honeyGradient.Color = ColorSequence.new(Color3.fromRGB(255, 237, 184), Color3.fromRGB(255, 181, 89))
    honeyGradient.Parent = honeyLabel
    local chart = Instance.new("Frame")
    chart.Name = "HoneyActivity"
    chart.BackgroundTransparency = 1
    chart.Position = UDim2.fromOffset(17, 152)
    chart.Size = UDim2.fromOffset(302, 20)
    chart.Parent = hudFrame
    local chartBars, chartValues = {}, {}
    for i = 1, 30 do
        local bar = Instance.new("Frame")
        bar.Name = "Sample" .. i
        bar.AnchorPoint = Vector2.new(0, 1)
        bar.Position = UDim2.new(0, (i - 1) * 10.1, 1, 0)
        bar.Size = UDim2.fromOffset(7, 2)
        bar.BorderSizePixel = 0
        bar.BackgroundColor3 = purple:Lerp(Color3.fromRGB(255, 214, 143), i / 30)
        bar.BackgroundTransparency = 0.45
        bar.Parent = chart
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 3)
        corner.Parent = bar
        chartBars[i], chartValues[i] = bar, 0
    end
    local lastChartTime, lastChartHoney
    hudLabel(hudFrame, "Footer", "KAITUN  /  LIVE SESSION TELEMETRY", 16, 472, 304, 12, 8, muted, true)
    local function metric(name, caption, x)
        local card = Instance.new("Frame")
        card.Name = name .. "Card"
        card.Size = UDim2.fromOffset(96, 54)
        card.Position = UDim2.fromOffset(x, 190)
        card.BackgroundColor3 = Color3.fromRGB(36, 32, 49)
        card.BackgroundTransparency = 0.25
        card.BorderSizePixel = 0
        card.Parent = hudFrame
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = card
        hudLabel(card, name .. "Caption", caption, 10, 7, 80, 14, 9, muted, true)
        return hudLabel(card, name, "0", 10, 25, 80, 22, 16, ink, true)
    end
    local pollenLabel = metric("Pollen", "POLLEN", 16)
    local tokenLabel = metric("Tokens", "TOKENS", 120)
    local questLabel = metric("Quests", "QUESTS", 224)
    local bagLabel = hudLabel(hudFrame, "Backpack", "BACKPACK  0%", 16, 256, 304, 18, 10, muted, true)
    local track = Instance.new("Frame")
    track.Name = "BackpackTrack"
    track.Position = UDim2.fromOffset(16, 280)
    track.Size = UDim2.fromOffset(304, 5)
    track.BackgroundColor3 = Color3.fromRGB(49, 43, 66)
    track.BorderSizePixel = 0
    track.Parent = hudFrame
    local bagFill = Instance.new("Frame")
    bagFill.Name = "Fill"
    bagFill.Size = UDim2.fromScale(0, 1)
    bagFill.BackgroundColor3 = purple
    bagFill.BorderSizePixel = 0
    bagFill.Parent = track
    for _, frame in ipairs({track, bagFill}) do
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = frame
    end
    local memoryCard = Instance.new("Frame")
    memoryCard.Name="MemoryCard"
    memoryCard.Position=UDim2.fromOffset(16,294)
    memoryCard.Size=UDim2.fromOffset(304,58)
    memoryCard.BackgroundColor3=Color3.fromRGB(35,29,49)
    memoryCard.BorderSizePixel=0
    memoryCard.Parent=hudFrame
    local memoryCorner=Instance.new("UICorner")
    memoryCorner.CornerRadius=UDim.new(0,9)
    memoryCorner.Parent=memoryCard
    hudLabel(memoryCard,"Caption","MEMORY MATCH",10,7,145,16,10,purple,true)
    local memoryCount=hudLabel(memoryCard,"Completed","0 completed",170,7,124,16,11,ink,true)
    memoryCount.TextXAlignment=Enum.TextXAlignment.Right
    local memoryRewards=hudLabel(memoryCard,"Rewards","Earned: no confirmed rewards yet",10,30,284,18,11,muted,false)
    local details = Instance.new("ScrollingFrame")
    details.Name = "SessionDetails"
    details.Position = UDim2.fromOffset(16, 362)
    details.Size = UDim2.fromOffset(304, 104)
    details.BackgroundTransparency = 1
    details.BorderSizePixel = 0
    details.AutomaticCanvasSize = Enum.AutomaticSize.None
    details.CanvasSize = UDim2.new()
    details.ScrollBarThickness = 2
    details.ScrollBarImageColor3 = purple
    details.Parent = hudFrame
    local hudBody = hudLabel(details, "Details", "Waiting for data…", 0, 0, 292, 0, 11, muted, false)
    hudBody.TextTruncate = Enum.TextTruncate.None
    hudBody.TextWrapped = true
    hudBody.AutomaticSize = Enum.AutomaticSize.None
    hudBody.TextYAlignment = Enum.TextYAlignment.Top
    hudBody.LineHeight = 1.35

    function UI.ToggleHUD(value)
        if value == nil then hudGui.Enabled = not hudGui.Enabled else hudGui.Enabled = value end
        return hudGui.Enabled
    end

    local function short(seconds)
        seconds = math.max(0, math.floor(seconds or 0))
        return string.format("%02d:%02d:%02d", seconds // 3600, (seconds % 3600) // 60, seconds % 60)
    end

    local function hudLine(label, value)
        return label .. "  ·  " .. value
    end

    -- The panel is a fixed width in a monospace font; long quest or item names
    -- get cut with an ellipsis instead of spilling past the frame.
    local function clip(text, limit)
        text = tostring(text or "")
        if #text > limit then return text:sub(1, limit - 1) .. "…" end
        return text
    end

    UI.UpdateHUD = function(stats)
        if UI.Dead or not hudGui.Enabled then return end
        local capacity = math.max(1, stats.capacity or 0)
        local fill = math.floor(((stats.pollenNow or 0) / capacity) * 100)
        local gear = "0/" .. #api.Guide.gearPurchases
        if stats.gearOwned then gear = tostring(stats.gearOwned) .. "/" .. #api.Guide.gearPurchases end
        if stats.gearNext then
            gear ..= " · " .. stats.gearNext
            if stats.gearAffordable then gear ..= " · affordable" elseif stats.gearReason then gear ..= " · " .. stats.gearReason end
        else
            gear ..= " · complete"
        end
        local planters = (stats.plantersMissing and #stats.plantersMissing > 0)
            and (tostring(#stats.plantersMissing) .. " missing") or "complete"
        local lines = {
            hudLine("STATUS", (stats.running and "active" or "stopped") .. " · " .. tostring(stats.state)),
            hudLine("UPTIME", short(stats.uptime)),
            hudLine("HONEY", "+" .. number(stats.honeyEarned) .. " earned · total " .. number(stats.honeyNow)),
            hudLine("POLLEN", "+" .. number(stats.pollenEarned) .. "  (backpack " .. fill .. "%)"),
            hudLine("CLICKS", tostring(math.floor(stats.clicks or 0)) .. "  (" .. string.format("%.0f", stats.clicksPerMinute or 0) .. "/min)"),
            hudLine("TOKENS", tostring(stats.tokens or 0) .. " confirmed · " .. tostring(stats.tokenVisits or 0) .. " visits"),
            hudLine("QUESTS", tostring(stats.questsDone or 0) .. " completed this session · " .. tostring(stats.questsTotal or 0) .. " total"),
            hudLine("CURRENT", clip(stats.quest or "—", 30)),
            hudLine("FIELD", clip(stats.field or "—", 30)),
            hudLine("HIVE", tostring(stats.bees or 0) .. " bees · lvl " .. tostring(stats.levelMax or 0) .. " · " .. tostring(stats.gifted or 0) .. " gifted"),
            hudLine("BEES", "+" .. tostring(stats.eggsHatched or 0) .. " new · " .. tostring(stats.hiveFreeCells or 0) .. " empty cells · " .. number(stats.tickets or 0) .. " tickets"),
            hudLine("PLANTERS", clip(planters, 30)),
            hudLine("GUIDE", clip(stats.stage, 30)),
            hudLine("GEAR", clip(gear, 30)),
            hudLine("ROUTE", tostring(stats.routeLaps or 0) .. " laps · " .. tostring(stats.dodges or 0) .. " dodges"),
            hudLine("MONSTERS", tostring(stats.monstersKilled or 0) .. " defeated · " .. clip(stats.monsterLast or "—", 20)),
            hudLine("ANTIAFK", (stats.antiAFK and "on" or "off") .. " (" .. tostring(stats.antiAFKTicks or 0) .. ")"),
            hudLine("ERRORS", tostring(stats.errors or 0)),
        }
        statusLabel.Text = (stats.running and "Active · " or "Paused · ") .. tostring(stats.state or "Ready")
        statusDot.BackgroundColor3 = stats.running and green or Color3.fromRGB(242, 183, 104)
        timeLabel.Text = short(stats.uptime)
        local now, earned = stats.uptime or 0, stats.honeyEarned or 0
        if not lastChartTime or now < lastChartTime then
            lastChartTime, lastChartHoney = now, earned
        elseif now - lastChartTime >= 5 then
            table.remove(chartValues, 1)
            table.insert(chartValues, math.max(0, earned - lastChartHoney) / (now - lastChartTime))
            lastChartTime, lastChartHoney = now, earned
            local peak = 1
            for _, value in ipairs(chartValues) do peak = math.max(peak, value) end
            for i, bar in ipairs(chartBars) do
                bar.Size = UDim2.fromOffset(7, math.max(2, chartValues[i] / peak * 20))
                bar.BackgroundTransparency = chartValues[i] > 0 and 0.05 or 0.65
            end
        end
        honeyLabel.Text = (stats.honeyEarned or 0) >= 0 and ("+" .. number(stats.honeyEarned)) or number(stats.honeyEarned)
        rateLabel.Text = number((stats.honeyEarned or 0) * 3600 / math.max(1, stats.uptime or 0)) .. " / hour  ·  " .. number(stats.honeyNow) .. " total"
        pollenLabel.Text = number(stats.pollenEarned)
        tokenLabel.Text = number(stats.tokens)
        questLabel.Text = tostring(stats.questsDone or 0)
        bagLabel.Text = "BACKPACK  " .. tostring(fill) .. "%  ·  " .. number(stats.pollenNow) .. " / " .. number(stats.capacity)
        bagFill.Size = UDim2.fromScale(math.clamp(fill / 100, 0, 1), 1)
        bagFill.BackgroundColor3 = fill >= 90 and Color3.fromRGB(255, 190, 111) or purple
        -- Keep the full session detail available without covering the game.
        if stats.boss then
            local b=stats.boss
            table.insert(lines, hudLine("BOSS", b.message .. (b.health and (" · HP "..number(b.health.health)) or "")))
        end
        memoryCount.Text=tostring(stats.memoryMatchPlays or 0).." completed"
        local rewardNames,rewardRows={},{}
        for name in pairs(stats.memoryMatchRewards or {}) do table.insert(rewardNames,name) end
        table.sort(rewardNames,function(a,b)
            if a=="RoyalJelly" then return b~="RoyalJelly" end
            if b=="RoyalJelly" then return false end
            return a<b
        end)
        for _,name in ipairs(rewardNames) do
            local label=name:gsub("(%l)(%u)","%1 %2")
            local owned=(stats.memoryMatchInventory or {})[name]
            table.insert(rewardRows,label..": +"..number(stats.memoryMatchRewards[name]).." earned"
                ..(owned~=nil and (" / "..number(owned).." in bag") or ""))
        end
        memoryRewards.Text=#rewardRows>0 and table.concat(rewardRows," · ") or "Earned: no confirmed rewards yet"
        table.insert(lines,hudLine("MEMORY",tostring(stats.memoryMatchPlays or 0).." completed"))
        for _,row in ipairs(rewardRows) do table.insert(lines,"  "..row) end
        local detailLines = {}
        for i = 5, #lines do table.insert(detailLines, lines[i]) end
        hudBody.Text = table.concat(detailLines, "\n")
        local textSize = game:GetService("TextService"):GetTextSize(hudBody.Text, 11, Enum.Font.Gotham, Vector2.new(292, 10000))
        local detailHeight = math.max(#detailLines * 18, math.ceil(textSize.Y * 1.35) + 4)
        hudBody.Size = UDim2.fromOffset(292, detailHeight)
        details.CanvasSize = UDim2.fromOffset(0, detailHeight)
    end

    local function waitStopped()
        local deadline = os.clock() + 5
        while api.GetStatus().busy and os.clock() < deadline do task.wait(0.05) end
        assert(not api.GetStatus().busy, "The previous action is still finishing")
    end
    local function apply(name, value)
        if UI.Initializing or UI.Dead then return end
        UI.Pending[name] = value
        if UI.Applying then return end
        UI.Applying = true
        task.spawn(function()
            local resume = api.GetStatus().running
            api.Stop()
            local ok, err = pcall(function()
                waitStopped()
                while next(UI.Pending) and not UI.Dead do
                    local pending = UI.Pending
                    UI.Pending = {}
                    for key, v in pairs(pending) do api.SetOption(key, v) end
                end
            end)
            UI.Applying = false
            if not ok then notify(err)
            elseif resume and not UI.Dead then api.Start() end
        end)
    end
    local function button(group, title, callback)
        return group:AddButton({ Title = title, Callback = function()
            if UI.Dead then return end
            task.spawn(function()
                local ok, err = pcall(callback)
                if not ok then notify(err) end
            end)
        end })
    end
    local function toggle(group, option, title)
        local control = group:AddToggle("BSS_" .. option, {
            Title = title, Default = api.Config[option], Callback = function(value) apply(option, value) end,
        })
        UI.Controls[option] = control
        return control
    end
    local function slider(group, option, title, min, max, rounding, scale)
        scale = scale or 1
        local control = group:AddSlider("BSS_" .. option, {
            Title = title, Default = api.Config[option] * scale, Min = min, Max = max,
            Rounding = rounding or 0, Callback = function(value) apply(option, value / scale) end,
        })
        UI.Controls[option] = control
        return control
    end
    local function dropdown(group, option, title, values)
        local control = group:AddDropdown("BSS_" .. option, {
            Title = title, Values = values, Default = api.Config[option],
            Callback = function(value) if value then apply(option, value) end end,
        })
        UI.Controls[option] = control
        return control
    end

    local main = window:AddTab({ Title = "Kaitun", Icon = "" })
    local controls = main:AddSection("Main controls", "Left")
    UI.Labels.State = controls:AddLabel("Status: detenido")
    button(controls, "Start Kaitun", function()
        assert(not UI.Applying, "Wait for the settings update to finish")
        local ok, why = api.Start()
        assert(ok, why)
        UI.Message = "Kaitun started"
        if UI.Settings.AutoMinimize and native.Toggled then window:Minimize() end
    end)
    button(controls, "Stop Kaitun", function() api.Stop() UI.Message = "Kaitun stopped" end)
    button(controls, "Earnings window (F7)", function()
        local on = UI.ToggleHUD()
        UI.Message = on and "Earnings window shown" or "Earnings window hidden"
    end)
    button(controls, "Convert now", function()
        api.Stop() waitStopped()
        local ok, why = api.ConvertNow()
        assert(ok, why)
        notify("Conversion finished")
    end)
    toggle(controls, "AutoQuest", "Auto Quest — guide")
    toggle(controls, "AutoFarm", "Auto Farm — pollen")
    toggle(controls, "AutoConvert", "Auto Convert")
    toggle(controls, "DryRun", "Preview without executing")
    toggle(controls, "AutoAntiAFK", "Anti AFK")
    slider(controls, "AntiAFKSeconds", "Anti AFK interval (s)", 60, 900, 0)
    slider(controls, "MaxRuntimeSeconds", "Session limit (s; 0 = unlimited)", 0, 3600, 0)
    local eggSection = main:AddSection("Bees and eggs", "Left")
    toggle(eggSection, "AutoEggs", "Buy and hatch eggs")
    dropdown(eggSection, "EggBuyType", "Egg", { "Auto", "Silver" })
    slider(eggSection, "EggTicketReserve", "Reserved tickets", 0, 500, 0)
    eggSection:AddLabel("Gold, Diamond and Mythic eggs are saved: never hatched or spent automatically.")
    toggle(eggSection,"AutoDispensers","Claim free dispensers")
    UI.Labels.Dispensers=eggSection:AddLabel("Dispensers: ready")
    UI.Labels.Egg = eggSection:AddLabel("Eggs: —")
    eggSection:AddLabel("Fills empty cells using tickets.")
    eggSection:AddLabel("Auto: use owned eggs first, then buy Silver Eggs.")
    local progress = main:AddSection("Live progress", "Right")
    UI.Labels.Honey = progress:AddLabel("Honey: —")
    UI.Labels.Pollen = progress:AddLabel("Backpack: —")
    UI.Labels.Conversion = progress:AddLabel("Conversion: idle")
    UI.Labels.Quest = progress:AddLabel("Quest: —")
    UI.Labels.Objective = progress:AddLabel("Objective: —")
    UI.Labels.Field = progress:AddLabel("Field: —")
    UI.Labels.WhiteGoal = progress:AddLabel("White-arrow goal: —")
    UI.Labels.Materials = progress:AddLabel("Materiales pendientes: —")
    UI.Labels.Stats = progress:AddLabel("Clicks: 0 | Confirmed tokens: 0")
    UI.Labels.Message = progress:AddLabel("Ready")
    UI.Labels.Decision = progress:AddLabel("Reason: waiting for planner")
    UI.Labels.LastError = progress:AddLabel("Last error: none")
    UI.Labels.Efficiency = progress:AddLabel("Performance: measuring…")

    local farm = window:AddTab({ Title = "Pollen", Icon = "" })
    local click = farm:AddSection("Collector click", "Left")
    toggle(click, "AutoClick", "Auto Click — use the tool")
    dropdown(click, "CollectionMode", "Activation mode", { "Click", "Collector" })
    dropdown(click, "ClickMode", "Click type", { "Swing", "Tool" })
    UI.Labels.Click = click:AddLabel("Click: idle")
    click:AddLabel("Tool: game click handler. Swing: direct tool swing.")
    click:AddLabel("Clicks pause over the menu and during dialogue.")
    click:AddLabel("Works without moving or clicking the system mouse.")
    local bag = farm:AddSection("Backpack and field", "Right")
    toggle(bag,"AutoBoostFarm","Prioritize boosted fields")
    UI.Labels.FieldBoost=bag:AddLabel("Field boosts: waiting for detection")
    slider(bag, "ConvertAt", "Convert at backpack fill (%)", 50, 99, 0, 100)
    slider(bag, "FarmSlice", "Quest review interval (s)", 1, 20, 0)
    bag:AddLabel("With Auto Quest off, gather in the current field.")
    bag:AddLabel("Auto Quest selects the field for the objective.")
    toggle(bag,"AutoSprinkler","Auto Sprinkler")
    UI.Labels.Sprinklers=bag:AddLabel("Sprinklers: ready")
    toggle(bag,"AutoSprinklerBadges","Farm badges for sprinkler unlocks")
    UI.Labels.SprinklerBadges=bag:AddLabel("Sprinkler badges: checking progress")
    local move = farm:AddSection("Movement and dodging", "Right")
    toggle(move, "Sprint", "Sprint with hops (faster)")
    slider(move, "SprintHop", "Sprint hop distance (studs)", 8, 40, 0)
    slider(move, "SprintInterval", "Sprint interval (s)", 0.2, 1.5, 2)
    toggle(move, "DodgeMobs", "Predictive ground dodge")
    slider(move, "DodgeRadius", "Dodge radius (studs)", 8, 30, 0)
    slider(move, "DodgeHop", "Dodge escape hop (studs)", 8, 40, 0)
    slider(move, "FleeHealth", "Retreat below health (%)", 40, 95, 0, 100)
    UI.Labels.Dodge = move:AddLabel("Dodges: 0 | Nearby enemy: —")
    UI.Labels.Route = move:AddLabel("Lap: 0 | Waypoints: 0")
    move:AddLabel("Predicts nearby enemy movement; stays on the ground.")
    move:AddLabel("The route covers the whole field.")
    local sprouts = farm:AddSection("Sprouts", "Right")
    toggle(sprouts, "AutoSprouts", "Auto sprouts")
    slider(sprouts, "SproutRadius", "Working radius (studs)", 6, 30, 0)
    slider(sprouts, "SproutMaxGapSeconds", "Max time without a sprout (s)", 30, 1800, 0)
    slider(sprouts, "SproutMaxFarmSeconds", "Max time farming one sprout (s)", 30, 1800, 0)
    UI.Labels.Sprout = sprouts:AddLabel("Sprout: — | Disappeared: 0")
    sprouts:AddLabel("Sweeps the entire sprout field with a dense zigzag route.")
    sprouts:AddLabel("At the farm limit the sprout is left in place and other work resumes.")
    sprouts:AddLabel("Past the gap limit, waits for the next sprout before any other work.")

    local eventsTab = window:AddTab({ Title = "Events", Icon = "" })
    local eventOptions = eventsTab:AddSection("Auto Events", "Left")
    toggle(eventOptions, "AutoEvents", "Handle events automatically")
    toggle(eventOptions, "EventFireflies", "Nighttime fireflies")
    toggle(eventOptions, "EventBeanBugs", "Bean Bugs")
    toggle(eventOptions, "EventMeteors", "Mythic Meteors (impact area)")
    eventOptions:AddLabel("Gathering events:")
    toggle(eventOptions, "EventSprouts", "Sprouts")
    eventOptions:AddLabel("Sprouts: highest remaining pollen first; stay until it disappears.")
    toggle(eventOptions, "EventPuffshrooms", "Puffshrooms")
    slider(eventOptions, "EventMaxSeconds", "Max time per other event (s)", 10, 600, 0)
    slider(eventOptions, "EventResumeSeconds", "Guide resume interval (s)", 5, 300, 0)
    eventOptions:AddLabel("Convert pollen and recover health before events.")
    eventOptions:AddLabel("Does not spend items to summon events.")
    eventOptions:AddLabel("Puffshrooms: collect beside the stem, then follow the next accessible target.")
    local eventStatus = eventsTab:AddSection("Status", "Right")
    UI.Labels.Event = eventStatus:AddLabel("No active event")
    UI.Labels.EventsFound = eventStatus:AddLabel("No events detected")
    local memory = eventsTab:AddSection("Memory Match", "Left")
    toggle(memory, "AutoMemoryMatch", "Farm Memory Match tables")
    slider(memory, "MemoryMatchHoneyReserve", "Honey reserve (millions)", 0, 50, 2, 1e-6)
    UI.Labels.MemoryMatch = memory:AddLabel("Memory Match: idle")
    memory:AddLabel("Known pairs: missing guide materials first, then rare rewards. Hidden tiles are explored normally.")
    memory:AddLabel("Waits for table cooldown and keeps the honey reserve untouched.")

    local craftTab = window:AddTab({Title="Crafting",Icon=""})
    local crafting = craftTab:AddSection("Auto Craft", "Left")
    toggle(crafting,"AutoCraft","Craft missing guide materials")
    toggle(crafting,"CraftUseRoyalJelly","Use Royal Jelly in recipes")
    toggle(crafting,"AutoMaterials","Farm materials for the next guide item")
    toggle(crafting,"AutoMaterialMobs","Farm material drops from available monsters")
    crafting:AddLabel("Available drops first; permitted Blender recipes when farming is unavailable.")
    crafting:AddLabel("Royal Jelly use follows the toggle above, including intermediate recipes.")
    crafting:AddLabel("No ticket speedups. Existing orders are never cancelled early.")
    local craftInfo = craftTab:AddSection("Blender status", "Right")
    UI.Labels.Craft = craftInfo:AddLabel("Idle")
    UI.Labels.MaterialPlan = craftInfo:AddLabel("Inspecting material sources")

    local quests = window:AddTab({ Title = "Quests", Icon = "" })
    local order = quests:AddSection("Auto Quest", "Left")
    local npcs = { "Follow the guide", "Black Bear", "Mother Bear", "Science Bear", "Panda Bear", "Polar Bear", "Brown Bear", "Onett", "Spirit Bear", "Dapper Bear" }
    UI.Controls.FocusNPC = order:AddDropdown("BSS_FocusNPC", {
        Title = "NPC priority", Values = npcs,
        Default = api.Config.FocusNPC == "" and "Follow the guide" or api.Config.FocusNPC,
        Callback = function(value) if value then apply("FocusNPC", value == "Follow the guide" and "" or value) end end,
    })
    toggle(order,"BoostSupportQuests","Extra turns for Science and Polar Bear")
    order:AddLabel("Extra support turns alternate with guide quests.")
    toggle(order, "AutoFeedBasicTreats", "Use regular Treats for quests")
    toggle(order,"AutoQuestGoo","Use Gumdrops for goo quests")
    slider(order,"QuestGumdropsBudget","Gumdrops budget per run",0,100,0)
    toggle(order,"AutoQuestPlanters","Owned planters for nectar quests")
    toggle(order,"AutoHarvestPlanters","Harvest mature owned planters")
    toggle(order,"AutoQuestCraft","Craft useful quest ingredients")
    slider(order,"QuestCraftBudget","Quest crafts per run",0,20,0)
    slider(order,"EventWorkBudget","Event budget before quest review (s)",30,1800,0)
    toggle(order, "AutoCombat", "Defeat quest monsters")
    toggle(order, "AutoBosses", "Finish boss fights")
    slider(order, "SnailFightSeconds", "Stump Snail: fight time (s)", 60, 1800, 0)
    slider(order, "SnailBreakSeconds", "Stump Snail: other tasks (s)", 60, 1800, 0)
    order:AddLabel("Bosses stay engaged until defeated. Snail uses timed sessions; health recovery and no-damage detection remain active.")
    UI.Labels.Boss = order:AddLabel("Boss: ready")
    slider(order, "CombatTimeout", "Time per monster (s)", 15, 180, 0)
    slider(order, "TreatBudget", "Treat budget per run", 0, 1000, 0)
    UI.Labels.Order = order:AddLabel("Order: —")
    button(order, "Review quests and next action", function()
        assert(not api.GetStatus().busy, "Wait for the current action to finish")
        local inspected = api.Inspect()
        UI.Message = "Next: " .. (inspected.nextAction.quest or inspected.nextAction.kind)
    end)
    local active = quests:AddSection("Objectives and blockers", "Right")
    UI.Labels.QuestProgress = active:AddLabel("Waiting for quest data")
    UI.Labels.Blocked = active:AddLabel("No blockers detected")
    UI.Labels.QuestSupport=active:AddLabel("Quest support: ready")
    UI.Labels.FieldPauses=active:AddLabel("No fields paused")
    active:AddLabel("Ant Challenge requires its own controller.")

    local tokens = window:AddTab({ Title = "Tokens", Icon = "" })
    local pickup = tokens:AddSection("Collect bee drops", "Left")
    toggle(pickup, "AutoTokens", "Auto Tokens")
    dropdown(pickup, "TokenMode", "Collection mode", { "Teleport", "Walk" })
    slider(pickup, "TokenRadius", "Nearby radius (studs)", 5, 35, 0)
    slider(pickup, "TokenScanInterval", "Token sweep interval (s)", 0.1, 2, 2)
    slider(pickup, "TokenDwell", "Token dwell time (s)", 0.08, 3, 2)
    toggle(pickup, "TokenPriority", "Prioritize rare tokens")
    slider(pickup, "TokenChaseRadius", "Rare token range (studs)", 30, 120, 0)
    local tokenInfo = tokens:AddSection("Confirmation", "Right")
    UI.Labels.Tokens = tokenInfo:AddLabel("Visits: 0 | Confirmed: 0")
    UI.Labels.LootQueue=tokenInfo:AddLabel("Reward queue: empty")
    UI.Labels.TokenRare = tokenInfo:AddLabel("Last: — | Learned types: 0")
    tokenInfo:AddLabel("Sweeps the entire field and its edges; resumes pending reward piles.")
    tokenInfo:AddLabel("Rare drops: jellies, tickets, dice and eggs first.")
    tokenInfo:AddLabel("Learns each icon's reward when collecting it.")
    tokenInfo:AddLabel("Teleport visits tokens and returns to the previous position.")
    tokenInfo:AddLabel("Pauses while converting or talking to an NPC.")
    tokenInfo:AddLabel("Confirmed pickups use the server counter.")

    local guide = window:AddTab({ Title = "Guide", Icon = "" })
    local route = guide:AddSection("Progression profile", "Left")
    route:AddLabel("Guide: Goose_mannn / shared by @_odr1x")
    route:AddLabel("Mixed hive with a blue preference.")
    route:AddLabel("Early gear → 30/35/40/45 bees → advanced gear.")
    route:AddLabel("First Spirit Petal: Petal Belt.")
    route:AddLabel("Gifted types and SSA alongside gear progression.")
    local buys = guide:AddSection("Guide purchases", "Left")
    toggle(buys, "AutoGear", "Buy gear in guide order")
    toggle(buys, "AutoGuidePlanters", "Side planter purchases (protect primary goal reserves)")
    toggle(buys, "MacroMode", "Macro mode (allows Cobalt Guard)")
    toggle(buys, "BlueTilt", "Prefer blue fields")
    toggle(buys, "AutoCodes", "Redeem guide codes")
    toggle(buys, "AutoBuyTreats", "Buy Treats when running low")
    slider(buys, "TreatBuyMinimum", "Buy Treats below this amount", 0, 1000, 0)
    slider(buys, "TreatBuyAmount", "Treats per purchase", 1, 100, 0)
    slider(buys, "TreatBuyMax", "Treat purchases per session", 0, 10, 0)
    slider(buys, "TreatHoneyReserve", "Honey reserve", 0, 1000000, 0)
    UI.Labels.Gear = buys:AddLabel("Gear: —")
    buys:AddLabel("Purchases use the game's shop request.")
    buys:AddLabel("Gold, Diamond and Mythic eggs are protected, including equipment costs. Star Jelly keeps its guide reserve.")
    local hiveBox = guide:AddSection("Hive guide", "Right")
    UI.Labels.Hive = hiveBox:AddLabel("Hive: —")
    hiveBox:AddLabel("10x boost/focus/haste stacks; rule of four.")
    hiveBox:AddLabel("Keep each unique gifted type.")
    hiveBox:AddLabel("Avoid non-gifted Demon, Lion, Rage and Brave here.")
    local credit = guide:AddSection("Credits", "Right")
    credit:AddLabel("Built by Olivia")
    credit:AddLabel("https://discord.gg/ojailbreaks")
    credit:AddLabel("Classic interface from the local EXA HUB project.")
    credit:AddLabel("Original licenses included in this file.")

    local configTab = window:AddTab({ Title = "Config", Icon = "" })
    local reconnect=configTab:AddSection("Connection", "Left")
    reconnect:AddLabel("Automatic private-server rejoin: unavailable")
    reconnect:AddLabel("Private-server automatic rejoin is unavailable in this build; reconnect through Madium Accounts.")
    local performance=configTab:AddSection("Performance", "Right")
    UI.Controls.FPSLimit=performance:AddInput("BSS_FPSLimit",{
        Title="FPS limit",Default=api.Config.FPSLimit>=0 and tostring(api.Config.FPSLimit) or "",
        Placeholder="60",Numeric=true,Finished=true,
        Callback=function(value)
            if UI.Initializing or tostring(value)=="" then return end
            local ok,result=pcall(api.SetFPSLimit,value)
            UI.Message=ok and (result==0 and "FPS cap disabled" or "FPS limit: "..result) or tostring(result)
        end,
    })
    performance:AddLabel("Enter 15-1000. Use 0 for uncapped. Press Enter to apply.")
    toggle(performance,"FlowerRoutes","Route over actual flowers")
    button(performance,"Refresh field route",function()
        api.RefreshFieldRoutes()
        notify("Field route will rebuild on the next movement step")
    end)
    local appearance = configTab:AddSection("Interface", "Left")
    UI.Controls.Theme = appearance:AddDropdown("BSS_Theme", {
        Title = "Theme", Values = { "EXA Classic", "Dracula", "Mint", "Tokyo Night" }, Default = "EXA Classic",
        Callback = function(value) if value then theme(value) end end,
    })
    UI.Controls.AutoMinimize = appearance:AddToggle("BSS_AutoMinimize", {
        Title = "Hide menu on start", Default = true,
        Callback = function(value) UI.Settings.AutoMinimize = value end,
    })
    local menuKeys = {}
    for _, name in ipairs({ "F1", "F2", "F3", "F4", "F5", "F8", "F9", "F10", "F11", "F12",
        "RightControl", "LeftControl", "RightShift", "LeftShift", "Tab", "CapsLock",
        "Insert", "Home", "End", "PageUp", "PageDown", "Delete", "Backspace",
        "Backquote", "Minus", "Equals", "LeftBracket", "RightBracket", "Semicolon", "Quote",
        "Comma", "Period", "Slash", "BackSlash", "KeypadZero", "KeypadOne", "KeypadTwo" }) do
        local ok = pcall(function() return Enum.KeyCode[name] end)
        if ok then table.insert(menuKeys, name) end
    end
    UI.Controls.MenuKey = appearance:AddDropdown("BSS_MenuKey", {
        Title = "Menu visibility key", Values = menuKeys, Default = api.Config.MenuKey,
        Callback = function(value)
            if not value or UI.Dead then return end
            if applyMenuKey(value) then
                api.Config.MenuKey = value
                if api.SaveConfig then api.SaveConfig() end
                UI.Message = "Menu key: " .. value
            end
        end,
    })
    UI.Labels.MenuKey = appearance:AddLabel(api.Config.MenuKey .. ": show / hide menu")
    appearance:AddLabel("F6: stop immediately")
    appearance:AddLabel("F7: earnings window")
    button(appearance, "Close interface and stop", function() UI.Destroy() end)
    local files = configTab:AddSection("Local profile", "Right")
    local profilePath = "EXA_BSS_Profile_" .. tostring(game.Players.LocalPlayer.UserId) .. ".json"
    button(files, "Save configuration", function()
        local saved = { options = {}, theme = UI.Settings.Theme, autoMinimize = UI.Settings.AutoMinimize }
        for key, value in pairs(api.Config) do
            if key ~= "AutoStart" then saved.options[key] = value end
        end
        writefile(profilePath, Http:JSONEncode(saved))
        if api.SaveConfig then assert(api.SaveConfig()) end
        notify("Configuration saved")
    end)
    button(files, "Load configuration", function()
        local saved = Http:JSONDecode(readfile(profilePath))
        assert(type(saved) == "table" and type(saved.options) == "table", "Invalid profile")
        api.Stop() waitStopped()
        for key, value in pairs(saved.options) do
            if api.Config[key] ~= nil then api.SetOption(key, value) end
        end
        UI.Initializing = true
        for key, control in pairs(UI.Controls) do
            if api.Config[key] ~= nil then
                local value = api.Config[key]
                if key == "FocusNPC" and value == "" then value = "Follow the guide" end
                if key == "ConvertAt" then value *= 100 end
                control:SetValue(value)
            end
        end
        UI.Initializing = false
        applyMenuKey(api.Config.MenuKey)
        if saved.theme then UI.Controls.Theme:SetValue(saved.theme) end
        if type(saved.autoMinimize) == "boolean" then UI.Controls.AutoMinimize:SetValue(saved.autoMinimize) end
        notify("Profile loaded; press Start to continue")
    end)
    button(files, "Check planner", function()
        api.Stop() waitStopped()
        local passed = api.RunSelfTests()
        notify(tostring(#passed) .. " checks passed")
    end)

    api.ShouldPauseInput = function()
        if UI.Dead then return false end
        if Input:GetFocusedTextBox() then return true end
        local frame = window.raw.MainFrame
        if frame and frame.Parent and frame.Visible then
            local point, pos, size = Input:GetMouseLocation(), frame.AbsolutePosition, frame.AbsoluteSize
            if point.X >= pos.X and point.Y >= pos.Y and point.X <= pos.X + size.X and point.Y <= pos.Y + size.Y then return true end
        end
        return UI.Applying
    end

    local function refresh()
        if UI.Dead then return end
        local status = api.GetStatus()
        if UI.Labels.Dispensers and status.dispensers then
            UI.Labels.Dispensers:SetText("Dispensers: "..status.dispensers.claimed.." claimed | "..status.dispensers.message)
        end
        local snapshot = api.GetLastSnapshot()
        if UI.Labels.FieldBoost then UI.Labels.FieldBoost:SetText(status.fieldBoost and status.fieldBoost.message or "Field boosts: waiting for detection") end
        local action = status.nextAction or {}
        if api.EfficiencyReport then
            local p=api.EfficiencyReport()
            UI.Labels.Efficiency:SetText(string.format("Planner: %.1f ms | Token scans: %d",p.averagePlanMs,p.tokenScans))
        end
        UI.Labels.State:SetText("Status: " .. (status.running and status.state or "stopped"))
        local core = player:FindFirstChild("CoreStats")
        if core then
            UI.Labels.Honey:SetText("Honey: " .. number(core.Honey.Value))
            UI.Labels.Pollen:SetText("Backpack: " .. number(core.Pollen.Value) .. " / " .. number(core.Capacity.Value))
        end
        UI.Labels.Quest:SetText("Quest: " .. escape(action.quest or "—"))
        UI.Labels.Objective:SetText("Objective: " .. escape(action.objective or action.reason or "—"))
        UI.Labels.Field:SetText("Field: " .. escape(action.field or player:GetAttribute("CurrentZone") or "—"))
        UI.Labels.Stats:SetText("Clicks: " .. status.pollenClicks .. " | Confirmed tokens: " .. status.tokenCredits)
        local conversion = status.conversion or {}
        UI.Labels.Conversion:SetText("Conversion: " .. escape(conversion.phase or "Idle") .. "\nPollen: " .. number(conversion.converted) .. " | Honey: +" .. number(conversion.honeyGained))
        UI.Labels.Click:SetText("Click: " .. escape(status.clickState))
        UI.Labels.Tokens:SetText("Visits: " .. status.tokenVisits .. " | Confirmed: " .. status.tokenCredits)
        if UI.Labels.Dodge then
            local threat = "—"
            if status.threat then
                threat = escape(status.threat) .. " at " .. number(status.threatDistance or 0) .. " studs"
            end
            UI.Labels.Dodge:SetText("Dodges: " .. (status.dodges or 0) .. " | Nearby enemy: " .. threat)
        end
        if UI.Labels.SprinklerBadges then
            local progress=status.sprinklerBadges or {}
            UI.Labels.SprinklerBadges:SetText("Sprinkler badges: "..escape(progress.message or "Disabled"))
        end
        if UI.Labels.Sprinklers then
            local spr=status.sprinklers or {}
            UI.Labels.Sprinklers:SetText("Sprinklers: "..escape(spr.name or "None").." | "..(spr.placed or 0).."/"..(spr.total or 0).." | "..escape(spr.status or "Ready")..(spr.mode=="Puffshroom" and " | near Puffshroom" or ""))
        end
        if UI.Labels.Route then
            UI.Labels.Route:SetText("Lap: " .. (status.routeLaps or 0) .. " | Waypoints: " .. (status.routePoints or 0)
                .. " (" .. escape(status.routeField or "—") .. ")")
        end
        if UI.Labels.Sprout then
            local sproutState = status.sproutWaiting and " | waiting for sprout" or (status.sproutOverdue and " | gap reached" or "")
            local sproutGap = " | No sprout: " .. tostring(status.sproutGap or 0) .. "/" .. tostring(status.sproutMaxGap or 180) .. " s" .. sproutState
            local sproutFarm = status.sprout and (" | Farming: " .. tostring(status.sproutFarmElapsed or 0) .. "/" .. tostring(status.sproutFarmMax or 600) .. " s") or ""
            UI.Labels.Sprout:SetText("Sprout: " .. escape(status.sprout or "-") .. sproutFarm .. sproutGap
                .. " | Disappeared: " .. (status.sproutsPopped or 0) .. " | Left: " .. (status.sproutsAbandoned or 0))
        end
        if UI.Labels.Decision then
            UI.Labels.Decision:SetText("Reason: "..escape(status.decision or "Waiting")..(status.gainAge and (" | Last farm gain: "..status.gainAge.."s ago") or ""))
        end
        if UI.Labels.QuestSupport then
            UI.Labels.QuestSupport:SetText("Quest support: "..escape(status.questSupport and status.questSupport.message or "Ready"))
        end
        if UI.Labels.FieldPauses then
            local rows={}
            for _,item in ipairs(status.fieldPauses or {}) do rows[#rows+1]=item.field..": "..item.seconds.."s ("..tostring(item.reason or "Recovery")..")" end
            UI.Labels.FieldPauses:SetText(#rows>0 and table.concat(rows,"\n") or "No fields paused")
        end
        if UI.Labels.LootQueue then
            local jobs={}
            for _,job in ipairs(status.lootQueue or {}) do jobs[#jobs+1]=job.source..": "..job.remaining.." pending ("..tostring(job.field or "nearby")..")" end
            UI.Labels.LootQueue:SetText(#jobs>0 and table.concat(jobs,"\n") or "Reward queue: empty")
        end
        if UI.Labels.TokenRare then
            UI.Labels.TokenRare:SetText("Last: " .. escape(status.tokenName or "—") .. " | Retries: "..(status.tokenRetries or 0).." | "..escape(status.pickupState or "Ready"))
        end
        if UI.Labels.Gear then
            local g = status.gear
            local text = "—"
            if g and g.name then
                text = escape(g.name) .. " (" .. tostring(g.owned or 0) .. "/" .. tostring(g.total or #api.Guide.gearPurchases) .. ")"
                if g.affordable then text ..= " | affordable"
                elseif g.reason then text ..= " | " .. escape(g.reason) end
            elseif g then
                text = "complete (" .. tostring(g.owned or 0) .. "/" .. tostring(g.total or #api.Guide.gearPurchases) .. ")"
            end
            UI.Labels.Gear:SetText("Gear: " .. text)
        end
        if UI.Labels.Hive then
            local h = status.hive
            local text = "—"
            if h then
                text = tostring(h.bees or 0) .. " bees | lvl " .. tostring(h.levelMax or 0)
                    .. " | gifted " .. tostring(h.gifted or 0)
                if h.plantersMissing and #h.plantersMissing > 0 then
                    text ..= " | missing: " .. escape(table.concat(h.plantersMissing, ", "))
                end
            end
            UI.Labels.Hive:SetText("Hive: " .. text)
        end
        UI.Labels.Event:SetText(status.eventKind and ("Handling " .. escape(status.eventKind) .. " | " .. tostring(status.eventSeconds or 0) .. " s") or "No active event; following guide/quests")
        if UI.Labels.MemoryMatch then
            local mm = status.memoryMatch or {}
            local plan = status.memoryMatchPlan and status.memoryMatchPlan.nextTable
            local text = "Memory Match: "
            if mm.active then
                text ..= "playing " .. escape(mm.gameType or "?") .. " | " .. tostring(mm.chances or 0) .. " chances left"
            else
                text ..= escape(mm.status or "idle")
            end
            if mm.priorityPrize then text ..= " | target: "..escape(mm.priorityPrize)..(mm.priorityNeeded and " (guide)" or "") end
            if plan then text ..= " | next: " .. escape(plan.gameType or "?") .. " " .. number(plan.cost) end
            for _,entry in ipairs((status.memoryMatchPlan or {}).tables or {}) do
                if entry.accessReason then text ..= " | "..escape(entry.gameType..": "..entry.accessReason) end
            end
            text ..= " | runs: " .. tostring(status.memoryMatchPlays or 0)
            UI.Labels.MemoryMatch:SetText(text)
        end
        local eventRows = {}
        for _, item in ipairs(api.GetEvents()) do table.insert(eventRows, (escape(item.kind .. ": " .. item.field .. (item.remainingPollen and (" | " .. number(item.remainingPollen) .. " pollen left") or "")))) end
        UI.Labels.EventsFound:SetText(#eventRows > 0 and table.concat(eventRows, "\n") or "No accessible events detected")
        UI.Labels.Craft:SetText(escape(status.craftMessage or "Idle"))
        local material=status.materials or {}
        local rows={material.message or "No material plan"}
        rows[#rows+1]=api.Config.CraftUseRoyalJelly and "Royal Jelly: crafting allowed" or "Royal Jelly: protected"
        for _,need in ipairs(material.entries or {}) do
            rows[#rows+1]=need.item..": "..number(need.have).."/"..number(need.need)
                ..(need.root and "" or " (ingredient)")
                ..((need.retryIn or 0)>0 and (" | retry in "..need.retryIn.." s") or "")
        end
        UI.Labels.MaterialPlan:SetText(escape(table.concat(rows,"\n")))
        local recentErrors = status.errors or {}
        local latestError = recentErrors[#recentErrors]
        UI.Labels.LastError:SetText("Last error: " .. escape(latestError and latestError.message or "none"))
        local message = UI.Message
        if not status.running and latestError then
            message = "Stopped; last error: " .. tostring(latestError.message)
        end
        local mainGoal = status.gear or {}
        UI.Labels.WhiteGoal:SetText("White-arrow goal: " .. escape(mainGoal.name or "Gear purchase route completed"))
        local missing = {}
        for _, row in ipairs(mainGoal.missing or {}) do
            table.insert(missing, escape(row.name) .. ": " .. number(row.have) .. "/" .. number(row.need))
        end
        UI.Labels.Materials:SetText("Missing: " .. (#missing > 0 and table.concat(missing, " | ") or escape(mainGoal.reason or "No missing materials")))
        UI.Labels.Message:SetText(escape(message))
        if UI.Labels.Egg then
            local eggText = "Empty cells: " .. tostring(status.hiveFreeCells or 0)
                .. " | Hatched: " .. tostring(status.eggsHatched or 0)
                .. " | Purchased: " .. tostring(status.eggBuys or 0)
            if status.eggLast then eggText ..= " | Last: " .. escape(status.eggLast) end
            if status.eggReason and (status.hiveFreeCells or 0) == 0 then eggText ..= " | " .. escape(status.eggReason) end
            UI.Labels.Egg:SetText(eggText)
        end
        local priority = snapshot and snapshot.bees and (snapshot.bees < 10 and "Black → Mother → Panda → Brown" or snapshot.bees < 35 and "Science → Mother → Black → Panda → Polar → Brown" or "Mother → Onett → Spirit → Science → Panda → Dapper") or "—"
        UI.Labels.Order:SetText("Order: " .. priority)
        local rows = {}
        for _, q in ipairs(snapshot and snapshot.quests or {}) do
            if #rows >= 5 then break end
            for _, objective in ipairs(q.tasks) do
                if not objective.done then
                    table.insert(rows, escape(q.npc) .. ": " .. number(objective.current) .. "/" .. number(objective.goal) .. " · " .. escape(objective.description))
                    break
                end
            end
        end
        UI.Labels.QuestProgress:SetText(#rows > 0 and table.concat(rows, "\n\n") or "No pending active objectives")
        local blocked = {}
        for i, row in ipairs(status.blocked) do
            if i > 3 then break end
            table.insert(blocked, escape(row.quest) .. ": " .. escape(row.reason))
        end
        UI.Labels.Blocked:SetText(#blocked > 0 and table.concat(blocked, "\n\n") or "No blockers detected")
        -- The HUD reads from GetStats, which touches cache and status; a bad read
        -- must not take down the menu refresh loop.
        if UI.UpdateHUD then pcall(UI.UpdateHUD, api.GetStats()) end
    end
    local baseRefresh = refresh
    refresh = function()
        baseRefresh()
        local b=api.GetStatus().boss
        if UI.Labels.Boss and b then UI.Labels.Boss:SetText("Boss: "..b.message..(b.health and (" | HP "..number(b.health.health).."/"..number(b.health.maxHealth)) or "")) end
    end
    UI.Refresh = refresh
    function UI.Destroy()
        if UI.Dead then return end
        UI.Dead = true
        api.Stop()
        api.ShouldPauseInput = nil
        for _, connection in ipairs(UI.Connections) do connection:Disconnect() end
        table.clear(UI.Connections)
        if hudGui then hudGui:Destroy() end
        launcherGui:Destroy()
        lib:Destroy()
        if env.BSS_KAITUN_UI == UI then env.BSS_KAITUN_UI = nil end
    end
    table.insert(UI.Connections, Input.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.F6 then api.Stop() UI.Message = "Stopped with F6" end
        if input.KeyCode == Enum.KeyCode.F7 then
            local on = UI.ToggleHUD()
            UI.Message = on and "Earnings window shown" or "Earnings window hidden"
        end
    end))
    table.insert(UI.Connections, lib.GUI.Destroying:Connect(function() UI.Destroy() end))
    -- Viewport changes use the library DPI scale, keeping pointer coordinates aligned.
    local main = window.raw.MainFrame
    local hudScale = Instance.new("UIScale")
    hudScale.Parent = hudFrame
    local resizing = false
    local resizeRevision = 0
    local cameraConnection
    local function clampPanel(frame, width, height)
        local size, pos = frame.AbsoluteSize, frame.AbsolutePosition
        local x = math.clamp(pos.X, 8, math.max(8, width - size.X - 8))
        local y = math.clamp(pos.Y, 8, math.max(8, height - size.Y - 8))
        -- AbsolutePosition includes GUI insets and scaling. Never assign it back
        -- as a local Position: that made each mouse release move both panels.
        local dx, dy = x - pos.X, y - pos.Y
        if math.abs(dx) > 0.5 or math.abs(dy) > 0.5 then
            frame.Position += UDim2.fromOffset(dx, dy)
        end
    end
    UI.ClampPanels = function()
        local camera = workspace.CurrentCamera
        if camera then
            clampPanel(main, camera.ViewportSize.X, camera.ViewportSize.Y - 32)
            clampPanel(hudFrame, camera.ViewportSize.X, camera.ViewportSize.Y)
        end
    end
    function UI.ResizeForViewport(size)
        if UI.Dead or resizing or size.X < 64 or size.Y < 64 then return end
        resizing = true
        local width, height = math.max(1, size.X * 0.86 - 16), math.max(1, size.Y * 0.84 - 32)
        local narrow = size.X < 1100
        local logicalWidth = narrow and 560 or 860
        local logicalHeight = 570
        local scale = math.min(1, width / logicalWidth, height / logicalHeight)
        -- Main-window mobile offsets otherwise apply a second, hidden reduction.
        local mainScale = main:FindFirstChildOfClass("UIScale")
        if mainScale then native.ScalesOffset[mainScale] = 0 end
        native:SetDPIScale(scale * 100)
        native.MinSize = Vector2.new(math.min(460, logicalWidth), math.min(320, logicalHeight)) * scale
        main.Size = UDim2.fromOffset(logicalWidth, logicalHeight)
        window.raw:SetSidebarWidth(narrow and 110 or 155)
        for _, wrapped in ipairs(window.tabs) do
            local tab = wrapped.tab
            if tab and tab.Sides and tab.Sides[2] then
                for _, group in pairs(tab.Groupboxes or {}) do
                    local holder = group.BoxHolder
                    if holder then
                        local order = holder.LayoutOrder
                        holder.Parent = tab.Sides[narrow and 1 or (order % 2 == 1 and 1 or 2)]
                    end
                end
                tab.SingleColumn = narrow
                tab:RefreshSides()
            end
        end
        hudScale.Scale = math.min(1, width / 336, height / 486)
        clampPanel(main, size.X, size.Y - 32)
        clampPanel(hudFrame, size.X, size.Y)
        UI.Responsive = { viewport = size, scale = scale, singleColumn = narrow }
        resizeRevision += 1
        local revision = resizeRevision
        task.defer(function()
            task.wait()
            if not UI.Dead and revision == resizeRevision then
                clampPanel(main, size.X, size.Y - 32)
                clampPanel(hudFrame, size.X, size.Y)
                UI.ClampLauncher()
            end
        end)
        resizing = false
    end
    local function resizeViewport()
        local camera = workspace.CurrentCamera
        if camera then UI.ResizeForViewport(camera.ViewportSize) end
    end
    local function bindCamera()
        if cameraConnection then cameraConnection:Disconnect() end
        local camera = workspace.CurrentCamera
        cameraConnection = camera and camera:GetPropertyChangedSignal("ViewportSize"):Connect(resizeViewport)
        resizeViewport()
    end
    table.insert(UI.Connections, workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindCamera))
    table.insert(UI.Connections, Input.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local camera = workspace.CurrentCamera
            if camera then
                clampPanel(main, camera.ViewportSize.X, camera.ViewportSize.Y - 32)
                clampPanel(hudFrame, camera.ViewportSize.X, camera.ViewportSize.Y)
            end
        end
    end))
    table.insert(UI.Connections, lib.GUI.Destroying:Connect(function()
        if cameraConnection then cameraConnection:Disconnect() end
    end))
    bindCamera()
    window:SelectTab(1)
    native.AdapterInitializing = false
    UI.Initializing = false
    local ok, why = pcall(api.Inspect)
    if not ok then UI.Message = tostring(why) end
    refresh()
    task.spawn(function()
        while not UI.Dead do
            task.wait(0.5)
            if not UI.Dead then
                local success, err = pcall(function()
                    if native.Toggled then refresh()
                    elseif hudGui.Enabled and UI.UpdateHUD then UI.UpdateHUD(api.GetStats()) end
                end)
                if not success then UI.Message = tostring(err) end
            end
        end
    end)
    return UI
end
]=], 'BSS-Kaitun-UI')
local logoChunk=compile([=[-- Native vector mark: no external image asset or network request.
return function(window)
    if not window then return false end
    for _, title in ipairs(window:GetDescendants()) do
        if title:IsA("TextLabel") and (title.Text == "EXA HUB" or (title.Text == "Kaitun" and title.Size.X.Scale == 0)) then
            local slot
            for _, sibling in ipairs(title.Parent:GetChildren()) do
                if sibling ~= title and sibling:IsA("TextLabel") and sibling.AbsoluteSize.X <= 40 then
                    slot=sibling break
                end
            end
            if not slot then return false end
            slot.Visible=true
            local existing=slot:FindFirstChild("EXAEmblem")
            if existing then existing:Destroy() end
            slot.Size=UDim2.fromOffset(38,38)
            slot.Text=""
            local mark=Instance.new("Frame")
            mark.Name="EXAEmblem"
            mark.BackgroundTransparency=1
            mark.Size=UDim2.fromOffset(36,36)
            mark.AnchorPoint=Vector2.new(0.5,0.5)
            mark.Position=UDim2.fromScale(0.5,0.5)
            mark.Parent=slot
            for side=0,5 do
                local a,b=math.rad(side*60-90),math.rad((side+1)*60-90)
                local x1,y1=18+15*math.cos(a),18+15*math.sin(a)
                local x2,y2=18+15*math.cos(b),18+15*math.sin(b)
                local edge=Instance.new("Frame")
                edge.Name="HexEdge"
                edge.BorderSizePixel=0
                edge.BackgroundColor3=side<3 and Color3.fromRGB(173,91,255) or Color3.fromRGB(59,245,226)
                edge.AnchorPoint=Vector2.new(0.5,0.5)
                edge.Position=UDim2.fromOffset((x1+x2)/2,(y1+y2)/2)
                edge.Size=UDim2.fromOffset(15.5,2)
                edge.Rotation=math.deg(math.atan2(y2-y1,x2-x1))
                edge.ZIndex=slot.ZIndex+1
                edge.Parent=mark
                local glow=edge:Clone()
                glow.Name="NeonGlow"
                glow.Size=UDim2.fromOffset(16,6)
                glow.BackgroundTransparency=.86
                glow.ZIndex=slot.ZIndex
                glow.Parent=mark
                local inner=edge:Clone()
                inner.Name="InnerCircuit"
                inner.Position=UDim2.fromOffset(18+((x1+x2)/2-18)*.76,18+((y1+y2)/2-18)*.76)
                inner.Size=UDim2.fromOffset(11.5,.7)
                inner.BackgroundTransparency=.55
                inner.Parent=mark
            end
            local letter=Instance.new("TextLabel")
            letter.Name="Monogram"
            letter.BackgroundTransparency=1
            letter.Size=UDim2.fromScale(1,1)
            letter.Font=Enum.Font.GothamBold
            letter.Text="E"
            letter.TextSize=21
            letter.TextColor3=Color3.fromRGB(239,235,255)
            letter.ZIndex=slot.ZIndex+2
            letter.Parent=mark
            local cut=Instance.new("Frame")
            cut.Name="PowerCut"
            cut.BorderSizePixel=0
            cut.BackgroundColor3=Color3.fromRGB(59,245,226)
            cut.AnchorPoint=Vector2.new(.5,.5)
            cut.Position=UDim2.fromOffset(27,9)
            cut.Size=UDim2.fromOffset(6,2)
            cut.Rotation=-55
            cut.ZIndex=slot.ZIndex+3
            cut.Parent=mark
            return true
        end
    end
    return false
end
]=], 'EXA-Logo')
local kit=libraryChunk()
local factory=uiChunk()
local ok,result=pcall(factory,api,kit,logoChunk())
if not ok then api.Stop() pcall(function() kit.Library:Unload() end) error(result) end
return result
]=====]
local fn,problem=environment.loadstring(source,"EXA-Kaitun-Real-Bundle")
assert(fn,problem)
local ui=fn()
record.ui=ui
local api=assert(ui and ui.API,"Kaitun initialization failed")
api.SetFPSLimit(60)
if not api.GetStatus().running then assert(api.Start()) end
if type(lifecycle)=="table" and type(lifecycle.onCleanup)=="function" then
    lifecycle.onCleanup(function()
        if record.ui==ui then
            ui.Destroy()
            record.ui=nil
        end
    end)
end
print("EXA Kaitun "..api.Version.." running on Real at 60 FPS")
return {version=api.Version,running=api.GetStatus().running,player=game.Players.LocalPlayer.Name}
