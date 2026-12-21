local _, log=...
log.fishingGroups={
    {name="Winner prizes",ids={19970,19979,276272,276273,276274,276275}},
    {name="Rare-fish turn-ins",ids={19972,19969,19971}},
    {name="Direct catch",ids={19808}},
}
local derby={}
for group, block in ipairs(log.fishingGroups) do
    for i,id in ipairs(block.ids) do derby[id]={group=group,index=i,order=group*10+i} end
end
log.fishingSlot=derby

local token={[276272]=true,[276273]=true,[276274]=true,[276275]=true,[19979]=true}
local profession={[22728]=true,[18660]=true,[269900]=true}
local function routeGate(e,d)
    if token[e.id] then return e.id==19979 and "Winner prize or coin" or "Winner's coin" end
    local method=e.method:lower()
    local requirement=(d and d.requirement or ""):lower()
    local note=(e.note or ""):lower()
    local text=method.." "..requirement.." "..note
    if text:find("black market",1,true) or text:find("rotating",1,true) then return "Check rotating stock" end
    if text:find("reputation",1,true) or text:find("honored",1,true) or
        text:find("revered",1,true) or text:find("exalted",1,true) then return "Check reputation" end
    if text:find("merchant's favor",1,true) or text:find("legacy points",1,true) or
        text:find("tickets",1,true) then return "Check currency" end
    if profession[e.id] or method=="crafted" then return "Check recipe or trade" end
    if method:find("raid drop",1,true) then return "Raid access needed" end
    if method=="boss drop" then return "Dungeon access needed" end
    if method:find("seasonal",1,true) or (e.category=="Events" and (not d or not d.event)) then return "Check event availability" end
    if method:find("quest",1,true) then return "Check quest access" end
end

function log.tonight(e,r,here,pinned)
    local d=log.hunts[e.id]
    local timing,state=log.eventStatus(d and d.event)
    local localRoute=here~="" and r.zone==here
    for _,a in ipairs(r.zones or {}) do if here~="" and a==here then localRoute=true end end
    local gate=routeGate(e,d)
    local bucket,summary
    -- Jang may take a saved coin outside the contest. The calendar describes
    -- earning the coin, not confirmed vendor hours or the player's inventory.
    if token[e.id] then bucket,summary="gates",gate
    elseif state=="later" or state=="unknown" then
        bucket,summary="gates",timing or "Check event availability"
    elseif gate then bucket,summary="gates",gate
    elseif localRoute then bucket,summary="near",state=="now" and "Event scheduled in this zone" or "This zone"
    elseif state=="now" then bucket,summary="open","Event scheduled now"
    else bucket,summary="open","No event restriction listed" end
    return {entry=e,bucket=bucket,localRoute=localRoute,subtitle=summary.."  ·  "..r.zone,
        pinned=pinned==true,scheduled=state=="now"}
end

function log.sortTonight(a,b)
    if a.localRoute~=b.localRoute then return a.localRoute end
    if a.pinned~=b.pinned then return a.pinned end
    if a.scheduled~=b.scheduled then return a.scheduled end
    if a.entry.name~=b.entry.name then return a.entry.name<b.entry.name end
    return a.entry.id<b.entry.id
end

function log.sortFinds(a,b)
    if a.stamp.date~=b.stamp.date then return a.stamp.date>b.stamp.date end
    local n,m=tonumber(a.stamp.seq) or 0,tonumber(b.stamp.seq) or 0
    if n~=m then return n>m end
    return a.entry.id<b.entry.id
end
