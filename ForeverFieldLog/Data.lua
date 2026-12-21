local _, log = ...
local wow = "https://www.wowhead.com/forever/item="
local gifts = "https://www.wowhead.com/forever/quest=8768/a-gaily-wrapped-present"
local giftText = "Open a Gaily Wrapped Present under the Winter Veil tree at level 20+. One of four pet gifts; use the item to learn it. Check alts for extra rolls."
log.entries = {
 {id=284164, name="Scarlet Hearthstone", kind="Toy", zone="Eastern Plaguelands", method="Rare", where="High General Abbendis, Tyr's Hand",
  note="Loot the toy and learn it. Using the toy creates a separate hearthstone in your bags. Live drop chance is not pinned here.",
  url="https://us.forums.blizzard.com/en/wow/t/potential-world-first-scarlet-hearthstone-toy-found-in-wow-forever/2415410"},
 {id=275682, name="Excitable Slime", kind="Pet", zone="Undercity", method="Secret quest", horde=true, where="Boyle and the canal slimes",
  note="Bring Nutritious Slime Sludge from Boyle. Target an Excitable Slime and /dance until the interaction offers its quest.",
  url="https://www.wowhead.com/forever/npc=266735/excitable-slime"},
 {id=276275, name="Bitter Baitling", kind="Pet", zone="Stranglethorn Vale", method="Fishing event", where="Stranglethorn Fishing Extravaganza, Booty Bay",
  note="Redeem one Extravagant Extravaganza Coin from Master Angler. This is the little worm, not a random rare-fish reward.",
  url=wow.."276275"},
 {id=276236, name="Holstered Replica Ironforge Air Rifle", kind="Toy", zone="Anywhere", method="Legacy", where="Legacy progression reward",
  note="Earn 15 Legacy points to unlock the permanent toy reward.",
  url="https://www.azebott.com/item/276236-holstered-replica-ironforge-air-rifle"},
 {id=8491, name="Black Tabby Cat", kind="Pet", zone="Silverpine Forest", method="Rare", where="Dalaran Spellscribe; Cat Carrier (Black Tabby)",
  note="Check the rare Dalaran Spellscribe in the Dalaran area of Silverpine. This is a farm lead, not a guaranteed drop.",
  url=wow.."8491"},
 {id=8494, name="Hyacinth Macaw", kind="Pet", zone="Stranglethorn Vale", method="World drop", where="Bloodsail pirates; Parrot Cage (Hyacinth Macaw)",
  note="Listed as a pirate drop near Booty Bay. No verified live drop rate here.",
  url=wow.."8494"},
 {id=20769, name="Disgusting Oozeling", kind="Pet", zone="Western Plaguelands", method="Bag drop", where="Oozing Bags from high-level oozes",
  note="Kill eligible oozes and open their Oozing Bags. Western Plaguelands is one starting zone, not the only source.",
  url=wow.."20769"},
 {id=8499, name="Tiny Crimson Whelpling", kind="Pet", zone="Wetlands", method="World drop", where="Red whelps near the eastern Wetlands",
  note="Check Crimson, Red, and Flamesnorting Whelps. Listed in Forever databases; no confirmed live drop rate here.",
  url=wow.."8499"},
 {id=21301, name="Green Helper Box", kind="Pet", zone="Orgrimmar", method="Winter Veil", zones={"Ironforge"}, where="Gaily Wrapped Present under the faction capital tree", note=giftText, url=gifts},
 {id=21305, name="Red Helper Box", kind="Pet", zone="Orgrimmar", method="Winter Veil", zones={"Ironforge"}, where="Gaily Wrapped Present under the faction capital tree", note=giftText, url=gifts},
 {id=21308, name="Winter Reindeer", kind="Pet", zone="Orgrimmar", method="Winter Veil", zones={"Ironforge"}, where="Jingling Bell, Gaily Wrapped Present", note=giftText, url=gifts},
 {id=21309, name="Tiny Snowman", kind="Pet", zone="Orgrimmar", method="Winter Veil", zones={"Ironforge"}, where="Snowman Kit, Gaily Wrapped Present", note=giftText, url=gifts},
}

local sources = {
    [284164]={"High General Abbendis","Rares"},
    [275682]={"Undercity Canal","Other"},
    [276275]={"Fishing Extravaganza","Events"},
    [276236]={"Legacy Rewards","Other"},
    [8491]={"Dalaran Spellscribe","Rares"},
    [8494]={"Bloodsail Pirates","Rares"},
    [20769]={"Oozing Bags","Rares"},
    [8499]={"Wetlands Whelps","Rares"},
}
for _, item in ipairs(log.entries) do
    local source=sources[item.id]
    if source then item.source,item.category=source[1],source[2]
    else item.source,item.category="Winter Veil Presents","Events" end
end
