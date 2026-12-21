local _, log = ...
log.hunts = {}
local function add(id, requirement, alternative, points, event)
    log.hunts[id]={requirement=requirement,alternative=alternative,points=points or {},event=event}
end
local function point(map, zone, x, y, label, faction)
    return {map=map,zone=zone,x=x,y=y,label=label,faction=faction}
end
local jang=point(1434,"Stranglethorn Vale",26.7,76.3,"Jang in Booty Bay")
local bear=point(2548,"Riverglades",78.2,51.8,"Madam Swyndle in Powderfuse Port")
local treeH=point(1454,"Orgrimmar",nil,nil,"Winter Veil tree","Horde")
local treeA=point(1455,"Ironforge",nil,nil,"Winter Veil tree","Alliance")
for _,id in ipairs({276275,276272,276273,276274}) do
    add(id,"One Extravagant Extravaganza Coin. Win Master Angler to earn the coin.",
        nil,{jang},"derby")
end
add(19979,"Choose the Hook as your Master Angler quest reward.",
    "The coin lets you buy other rewards from Jang; it isn't used for the Hook.",{},"derby")
for _,id in ipairs({21301,21305,21308,21309}) do
    add(id,"Level 20. Open a Gaily Wrapped Present starting Dec. 25.",
        "One pet per eligible character's present. Trade the unopened pet item before learning if you want to swap.",
        {treeH,treeA},"gifts")
end
add(21328,"Level 10. Open the Festive Gift starting Dec. 25.",nil,{treeH,treeA},"gifts")
add(17712,"Level 30. Finish the Greench chain, then watch the mail for the disguise kit.",
    "The reusable disguise consumes a Snowball when used.",{},"winter")
add(21524,"While Winter Veil is running.",
    "Emperor Dagran Thaurissan in BRD, War Master Voone in LBRS, or Cannon Master Willey in Stratholme. Outdoor drops are possible.",{},"winter")
add(21525,"While Winter Veil is running.",
    "Prince Tortheldrin in Dire Maul West, Darkmaster Gandling in Scholomance, or Goraluk Anvilcrack in UBRS. Outdoor drops are possible.",{},"winter")
for _,id in ipairs({34085,34087,34086,17723,17716}) do
    add(id,({[34085]="Tailoring 250. The red pattern is sold at Winter Veil in Ironforge.",
             [34087]="Tailoring 250. The green pattern is sold at Winter Veil in Orgrimmar.",
             [34086]="Leatherworking 285. Seasonal Smokywood Pastures pattern.",
             [17723]="Tailoring 155. Look in the Greench Special Gift or the level-40 Ticking Present.",
             [17716]="Engineering 190. The schematic can come from the Greench Special Gift."})[id],
        "Crafted holiday clothing can be traded. A recipe is not its own collection slot.",{treeH,treeA},"winter")
end
add(270868,"Alliance: Azeroth Commerce Authority, Honored. Advertising License Application: 1,200 Merchant's Favor.",
    "A Quick Craft: Rotgath Stonebeard in Ironforge. Bring 15 Heavy Leather, 25 Mithril Bars, and 5 Goldthorn.")
add(270870,"Horde: Durotar Supply and Logistics, Honored. Advertising License Application: 1,200 Merchant's Favor.",
    "A Quick Craft: Karolek in Orgrimmar. Bring 30 Heavy Leather, 12 Mithril Bars, and 5 Goldthorn.")
add(276242,"Alliance, level 18 minimum. Finish Raene's Cleansing in Ashenvale.",
    "The original quest rod is separate; the permanent reward is the replica.")
add(221315,"Start Ever After from the Wanted Notice in Blackrock Depths.",
    "Rix Xizzix in Booty Bay replaces a lost copy; he doesn't grant the first unlock.")
add(22728,"Engineering 275. Gelvas Grimegate sells the schematic for 40 Darkmoon Faire tickets.",
    "A finished controller can be crafted from two Thorium Widgets, one Mithril Casing and one Gold Power Core.",{},"faire")
add(18660,"Gnomish Engineering 260. Look for the schematic from Weapon Technicians in Blackrock Depths.")
add(269900,"Engineering 190. Choose a Desolace centaur faction's schematic route.",
    "Gorhak: Magram Honored and 15 totems. Molkar: Gelkis Exalted and 60 totems.")
add(276236,"Earn 15 Legacy points, then claim the reward.", "Innkeeper Wiley at Ratchet handles the Barrens turn-in.",
    {point(1413,"The Barrens",62,39.4,"Innkeeper Wiley in Ratchet")})
add(275682,"Buy Nutritious Slime Sludge and keep it in your bags.",
    "Dance at an Excitable Slime until you get its quest.",{point(1458,"Undercity",55.5,64.1,"Boyle")})
add(284664,"Reach Revered and save 1,500 Merchant's Favor.",
    "Use your faction's trade vendor.",{point(1413,"The Barrens",49.4,29.4,"Gishah","Horde"),
    point(1433,"Redridge Mountains",10.7,71.3,"Tamelyn Aldridge","Alliance")})
local xan=point(1454,"Orgrimmar",33.8,79.8,"Xan'tish, patrol starting point","Horde")
for _,id in ipairs({10360,10361,10392,280703}) do add(id,"Horde vendor.",nil,{xan}) end
local donni=point(1429,"Elwynn Forest",44.2,53.4,"Donni Anthania","Alliance")
for _,id in ipairs({8485,8486,8487,8488}) do add(id,"Alliance vendor.",nil,{donni}) end
local yar=point(1426,"Dun Morogh",63.1,50.9,"Yarlyn Amberstill","Alliance")
for _,id in ipairs({280797,280801,8497}) do add(id,"Alliance vendor or trade.",nil,{yar}) end
for _,id in ipairs({23713,23712,268502,13342,13343,23716,23714,23705}) do
    add(id,"Black Market auction rotation. Check for an actual listing before traveling.",
        "No promised availability or fixed winning price.",{bear})
end
-- Points use Forever UI maps, not Retail or continent coordinates.
jang.x,jang.y=27.4,76.9
local halpa=point(1456,"Thunder Bluff",62.2,58.8,"Halpa","Horde")
for _,id in ipairs({280794,280795,10394}) do add(id,"Horde vendor.",nil,{halpa}) end
local payson=point(1458,"Undercity",67.6,44.2,"Jeremiah Payson","Horde")
for _,id in ipairs({10393,280697,280699}) do add(id,"Horde vendor.",nil,{payson}) end
local n=point(1434,"Stranglethorn Vale",28.1,74.4,"Narkk in Booty Bay")
for _,id in ipairs({8495,8496}) do add(id,"Vendor accessible to both factions.",nil,{n}) end
add(277508,"Horde vendor.",nil,{point(1454,"Orgrimmar",65.7,39.9,"Mayhoa Skyhoof","Horde")})
add(268109,"Sing near the waterfall frogs, then interact with the one that appears.","Check Zephras Isle access before traveling.",
    {point(2521,"Zephras Isle",51.5,72.3,"Singing Frogs waterfall")})
add(274956,"Use the chicken emote and bring Especially Delicious Berries.",nil,
    {point(2482,"Mount Hyjal",13.5,44.3,"Everwild berry bush")})
add(11903,"Loot Ashen Acolytes. The pin is one reported hunting point, not a fixed spawn.",nil,
    {point(2482,"Mount Hyjal",47.9,72.1,"Ashen Acolyte hunting area")})
add(284214,"Look for the rare Immolatus. The pin is a recorded search point, not a guarantee.",nil,
    {point(1448,"Felwood",43.1,41.4,"Immolatus search point")})
add(284176,"Look for Strider Clutchmother in southern Darkshore. She can roam.",nil,
    {point(1439,"Darkshore",34.8,87.3,"Clutchmother search point")})
add(282291,"Complete the Dawn Waker secret chain. Check Zephras Isle access.",nil,
    {point(2521,"Zephras Isle",58.13,24.06,"Altairus's Lair endpoint")})
add(280456,"Level 25. Start My Little Friends with Amaryllis Webb.",
    "Net the Arbor Tarantula in Stranglethorn, Hay Weevil in Arathi and Flesh Picker in Desolace, then return.",
    {point(1435,"Swamp of Sorrows",25.2,54.2,"Amaryllis Webb, quest start")})
add(276896,"Level 44. A Taste of Home from Arille Azuregaze in Dalaran.",
    "Bring ten Silvermoon Shimmerwine from Blood Elf Reclaimers and Surveyors in northern Azshara.")
add(279471,"Level 48 for the quest chain. Start with The Man in the Iron Chains; don't kill the Questioner before Mason gives it.",
    "State Secrets awards a fragment once per eligible character. Six tradeable Fractured Insignia can also be bought or traded and combined at level 40.")
add(21540,"Level 40 during Lunar Festival. Elune's Blessing: defeat Omen and receive its blessing, then turn in to Valadar Starsong.",
    nil,{point(1450,"Moonglade",53.6,35.3,"Valadar Starsong in Nighthaven")},"lunar")
add(13379,"Level 53 to use. Find Hearthsinger Forresten in Stratholme.")
add(1973,"Level 54 to use. World drop.",
    "Tradable before learning, so the auction house is another route.")
log.hunts[221315].requirement="Level 48. Start Ever After from the Wanted Notice in Blackrock Depths."

local function readable(value)
    return type(issecretvalue)~="function" or not issecretvalue(value)
end
local function realmClock()
    if type(C_DateAndTime)~="table" or type(C_DateAndTime.GetCurrentCalendarTime)~="function" then return end
    local okay,t=pcall(C_DateAndTime.GetCurrentCalendarTime)
    if not okay or not readable(t) or type(t)~="table" then return end
    for _,k in ipairs({"year","month","monthDay","hour","minute"}) do
        if not readable(t[k]) or type(t[k])~="number" then return end
    end
    if t.month<1 or t.month>12 or t.monthDay<1 or t.monthDay>31 or t.hour<0 or t.hour>23 or t.minute<0 or t.minute>59 then return end
    return ((t.year*100+t.month)*100+t.monthDay)*10000+t.hour*100+t.minute
end
function log.eventStatus(event)
    if not event then return nil,"ordinary" end
    local now=realmClock()
    if event=="winter" or event=="gifts" then
        if not now then return "Winter Veil · realm time unavailable","unknown" end
        if now<202612150600 then return "Winter Veil scheduled Dec. 15, 06:00 realm time","later" end
        if now>=202701020600 then return "The 2026 Winter Veil window has ended","later" end
        if event=="gifts" then
            if now<202612250000 then return "Presents open Dec. 25. Exact hour unconfirmed.","later" end
            return "Gift period scheduled. Check the tree for availability.","unknown"
        end
        return "Winter Veil is scheduled now · ends Jan. 2 at 06:00 realm time","now"
    elseif event=="derby" then
        if not now then return "Sunday contest · check the realm calendar","unknown" end
        if now<202612271400 then return "Next listed contest: Dec. 27, 14:00 realm time","later" end
        if now<202612271600 then return "Contest scheduled now · ends at 16:00 realm time","now" end
        return "Sunday contest · check the next realm calendar entry","unknown"
    elseif event=="lunar" then return "Lunar Festival only · check the realm calendar","unknown"
    elseif event=="faire" then return "Darkmoon Faire only · check the realm calendar","unknown" end
end

function log.findPoint(e,mode,here)
    local data=log.hunts[e.id]
    if not data then return end
    local best, weight
    for _,p in ipairs(data.points) do
        if (not p.faction or mode=="All" or mode==p.faction)
            and p.map and p.x and p.y and p.x>0 and p.x<100 and p.y>0 and p.y<100 then
            local w=p.zone==here and 2 or 1
            if not weight or w>weight then best,weight=p,w end
        end
    end
    return best
end

function log.setPin(p)
    local api=C_Map
    if not p or type(api)~="table" or type(api.SetUserWaypoint)~="function"
        or type(api.CanSetUserWaypointOnMap)~="function" or not UiMapPoint
        or type(UiMapPoint.CreateFromCoordinates)~="function" then return false end
    local ok,allowed=pcall(api.CanSetUserWaypointOnMap,p.map)
    if not ok or allowed~=true then return false end
    local made,point=pcall(UiMapPoint.CreateFromCoordinates,p.map,p.x/100,p.y/100)
    if not made or not point then return false end
    local set,result=pcall(api.SetUserWaypoint,point)
    return set and result==true
end
local sh=point(1457,"Darnassus",69.6,45.9,"Shylenai","Alliance")
for _,id in ipairs({280803,8500,8501}) do add(id,"Alliance vendor.",nil,{sh}) end
add(282047,"Search Stormwind canals for the rare Sewer Beast. It moves.",
    "The marker is a reported search point, not a fixed or simultaneous second spawn.",
    {point(1453,"Stormwind City",71.2,48.8,"Sewer Beast canal search")})
add(282637,"Hunt Lord Condar. The marker is a reported search point.",nil,
    {point(1432,"Loch Modan",63.9,76.8,"Lord Condar search point")})
add(286604,"Hunt the rare Grubthor. No measured drop rate is assumed.",nil,
    {point(1451,"Silithus",44.4,80.8,"Grubthor search point")})
log.hunts[282291].points={point(2521,"Zephras Isle",42.83,23.45,"Ailee Farheart, chain start")}
log.hunts[19979].requirement="Reach Riggle with 40 Speckled Tastyfish during the Sunday event and qualify for the turn-in."
log.hunts[19979].alternative="The Hook is listed as a prize choice and on Jang's coin-vendor list. Check the live reward window."
for _,id in ipairs({276275,276272,276273,276274}) do
    log.hunts[id].requirement="One Extravagant Extravaganza Coin. Bring 40 Speckled Tastyfish to Riggle Bassbait and qualify for the turn-in."
end
add(284164,"Rare elite. Bring help if needed.",
    "Keep both the cathedral and the nearby barracks in mind. This is a reported search point, not an exact spawn. The bag hearthstone created by the toy is not a second collectible.",
    {point(1423,"Eastern Plaguelands",80.1,74.4,"Abbendis search area, Tyr's Hand")})
local nextSteps={
 [284164]="Look for High General Abbendis at Tyr's Hand.",
 [275682]="Buy Nutritious Slime Sludge from Boyle, then dance at a canal slime.",
 [276275]="Take one Extravagant Extravaganza Coin to Jang.",
 [276272]="Take one Extravagant Extravaganza Coin to Jang.",
 [276273]="Take one Extravagant Extravaganza Coin to Jang.",
 [276274]="Take one Extravagant Extravaganza Coin to Jang.",
 [21301]="Open a Gaily Wrapped Present under the tree from Dec. 25.",
 [21305]="Open a Gaily Wrapped Present under the tree from Dec. 25.",
 [21308]="Open a Gaily Wrapped Present under the tree from Dec. 25.",
 [21309]="Open a Gaily Wrapped Present under the tree from Dec. 25.",
 [284214]="Search Felwood for the rare Immolatus.",
 [282291]="Start the Dawn Waker chain with Ailee Farheart.",
 [268109]="Find the waterfall frogs and use the sing emote.",
 [279519]="Look for eligible trash in Hyjal Summit.",
}
for item,step in pairs(nextSteps) do
    if not log.hunts[item] then log.hunts[item]={points={}} end
    log.hunts[item].next=step
end
local fishbot=point(1434,"Stranglethorn Vale",27.3,76.9,"Fishbot 5000 in Booty Bay")
local riggle=point(1434,"Stranglethorn Vale",27.4,76.8,"Riggle Bassbait in Booty Bay")
add(19970,"Catch and turn in 40 Speckled Tastyfish as a qualifying finisher.",
    "A qualifying run also awards a winner's coin and the temporary Master Angler title.",{riggle},"derby")
local rares={
    [19972]="Keefer's Angelfish",
    [19969]="Brownell's Blue Striped Racer",
    [19971]="Dezian Queenfish",
}
for id,name in pairs(rares) do
    add(id,"Bring one " .. name .. " from a contest pool to Fishbot 5000. No win or coin required.",
        "Use spares for Flipfin's Tip the Scales quests; those consume the rare fish for Tastyfish, not the permanent reward.",{fishbot},"derby")
    log.hunts[id].next="Take " .. name .. " to Fishbot 5000."
end
add(19808,"Fish tournament pools; this rare catch is the finished reward, not quest bait.",
    "It's tradable before equipping; the auction house is another route.",{},"derby")
add(19979,"Jang lists it for one winner's coin. The Master Angler quest record separately lists the Hook as a prize.",
    "It is a reusable fish transformation, with faster swimming and underwater breathing.",{jang,riggle},"derby")
