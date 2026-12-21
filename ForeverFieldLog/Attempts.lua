local _, log = ...
-- NPC IDs are distinct from pet and item IDs. Only verified open-world mobs are mapped.
local openWorld = {
    [10828]=284164, -- High General Abbendis
    [7137]=284214,  -- Immolatus
    [2172]=284176,  -- Strider Clutchmother
    [14477]=286604, -- Grubthor
    [14473]=286573, -- Lapress
    [3581]=282047,  -- Sewer Beast
    [14268]=282637, -- Lord Condar
    [260422]=11903, -- Ashen Acolyte
}
local autoItems={}
for _,id in pairs(openWorld) do autoItems[id]=true end

function log.attemptMode(db,e)
    if not e or e.archive then return nil end
    if not autoItems[e.id] then return "Manual only for this hunt" end
    if not db.autoAttempts then return "Auto: off in Settings" end
    if log.killEventAvailable==false then return "Auto: unavailable on this client" end
    if db.hunt[e.id]~=true then return "Auto: pin this hunt first" end
    return "Auto: eligible outdoors"
end

local maxAttempts=999999
local seen, queue = {}, {}
local function usable(v)
    return type(issecretvalue)~="function" or not issecretvalue(v)
end
local function nonnegative(n)
    if type(n)~="number" or n~=n then return 0 end
    return math.max(0,math.min(maxAttempts,math.floor(n)))
end
function log.attempts(db,id)
    local row=db.attempts[id]
    if type(row)~="table" then return 0,0 end
    return nonnegative(row.auto),nonnegative(row.manual)
end
function log.adjustAttempt(db,id,delta,automatic)
    if type(id)~="number" then return end
    local auto,manual=log.attempts(db,id)
    if automatic then auto=nonnegative(auto+delta)
    else manual=nonnegative(manual+delta) end
    db.attempts[id]={auto=auto,manual=manual}
end
function log.trackable(e)
    return e and not e.archive and (e.category=="Rares" or e.attempt==true)
end
function log.recordKill(db,attacker,target)
    if not db or not db.autoAttempts or not usable(attacker) or not usable(target)
        or type(attacker)~="string" or type(target)~="string" then return end
    if not target:match("^Creature%-") or type(UnitGUID)~="function" or type(IsInInstance)~="function" then return end
    local ok,inside=pcall(IsInInstance)
    if not ok or not usable(inside) or inside~=false then return end
    local playerOK,player=pcall(UnitGUID,"player")
    local petOK,pet=pcall(UnitGUID,"pet")
    if not (playerOK and usable(player) and attacker==player)
        and not (petOK and usable(pet) and attacker==pet) then return end
    local npc=tonumber(target:match("^Creature%-%d+%-%d+%-%d+%-%d+%-(%d+)%-"))
    local id=npc and openWorld[npc]
    if not id or db.hunt[id]~=true then return end
    local ts=type(GetTime)=="function" and GetTime() or 0
    if not usable(ts) or type(ts)~="number" then ts=0 end
    local prior=seen[target]
    if prior and (ts==0 or ts-prior.ts<20) then return end
    local mark={guid=target,ts=ts}
    seen[target]=mark
    queue[#queue+1]=mark
    if #queue>96 then
        local first=table.remove(queue,1)
        if seen[first.guid]==first then seen[first.guid]=nil end
    end
    log.adjustAttempt(db,id,1,true)
    return id
end
