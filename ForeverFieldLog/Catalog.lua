local _, log = ...
local function add(id,name,kind,source,zone,category,method,where,note,url,zones)
    log.entries[#log.entries+1]={id=id,name=name,kind=kind,source=source,zone=zone,category=category,
        method=method,where=where,note=note,url=url,zones=zones}
end
local hotfix = "https://worldofwarcraft.blizzard.com/en-gb/news/24315281/wow-forever-hotfixes-november-9-2026"
local seasonal = "https://www.wowhead.com/forever/guide/holidays/feast-of-winter-veil"
add(21524,"Red Winter Hat","Cosmetic","Winter Veil Hats","Multiple dungeons","Events","Holiday boss drop",
    "Emperor Dagran Thaurissan (BRD), War Master Voone (LBRS), Cannon Master Willey (Stratholme).",
    "Cosmetic for all classes after the Dec. 17 hotfix. Outdoor enemies can also drop winter hats.",seasonal,
    {"Blackrock Depths","Blackrock Spire","Lower Blackrock Spire","Stratholme"})
add(21525,"Green Winter Hat","Cosmetic","Winter Veil Hats","Multiple dungeons","Events","Holiday boss drop",
    "Prince Tortheldrin (Dire Maul West), Darkmaster Gandling (Scholomance), Goraluk Anvilcrack (UBRS).",
    "Cosmetic for all classes after the Dec. 17 hotfix. No need to collect ordinary dungeon gear.",hotfix,
    {"Dire Maul","Scholomance","Blackrock Spire","Upper Blackrock Spire"})
add(11023,"Ancona Chicken","Pet","Magus Tirth","Thousand Needles","Other","Vendor","Buy from Magus Tirth · Thousand Needles (78.3, 75.7).","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/ancona-chicken-52",nil)
add(280797,"Arctic Hare","Pet","Yarlyn Amberstill","Dun Morogh","Other","Vendor","Buy from Yarlyn Amberstill · Dun Morogh (63.1, 50.9) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/arctic-hare-4180",nil)
log.entries[#log.entries].faction="Alliance"
add(268503,"Azure Whelpling","Pet","Spell Eater","Winterspring","Rares","Mob drop","Loot from Spell Eater · Winterspring · level 54–56.","Source recorded in the Forever database; no live drop rate assumed.","https://wowcampfire.com/collections/companions/azure-whelpling-57",nil)
add(282047,"Baby Crocolisk","Pet","Sewer Beast","Stormwind City","Rares","Mob drop","Loot from Sewer Beast · Stormwind City · level 50.","Source recorded in the Forever database; no live drop rate assumed.","https://wowcampfire.com/collections/companions/baby-crocolisk-5162",nil)
add(10360,"Black Kingsnake","Pet","Xan'tish","Orgrimmar","Other","Vendor","Buy from Xan'tish · Orgrimmar (33.8, 79.8) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/black-kingsnake-75",nil)
log.entries[#log.entries].faction="Horde"
add(8485,"Bombay","Pet","Donni Anthania","Elwynn Forest","Other","Vendor","Buy from Donni Anthania · Elwynn Forest (44.2, 53.4) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/bombay-40",nil)
log.entries[#log.entries].faction="Alliance"
add(280794,"Brown Ground Squirrel","Pet","Halpa","Thunder Bluff","Other","Vendor","Buy from Halpa · Thunder Bluff (62.0, 58.4) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/brown-ground-squirrel-5154",nil)
log.entries[#log.entries].faction="Horde"
add(10394,"Brown Prairie Dog","Pet","Halpa","Thunder Bluff","Other","Vendor","Buy from Halpa · Thunder Bluff (62.0, 58.4) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/brown-prairie-dog-70",nil)
log.entries[#log.entries].faction="Horde"
add(280801,"Brown Rabbit","Pet","Yarlyn Amberstill","Dun Morogh","Other","Vendor","Buy from Yarlyn Amberstill · Dun Morogh (63.1, 50.9) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/brown-rabbit-5157",nil)
log.entries[#log.entries].faction="Alliance"
add(10361,"Brown Snake","Pet","Xan'tish","Orgrimmar","Other","Vendor","Buy from Xan'tish · Orgrimmar (33.8, 79.8) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/brown-snake-77",nil)
log.entries[#log.entries].faction="Horde"
add(8496,"Cockatiel","Pet","Narkk","Stranglethorn Vale","Other","Vendor","Buy from Narkk · Stranglethorn Vale (28.1, 74.4).","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/cockatiel-47",nil)
add(10393,"Cockroach","Pet","Jeremiah Payson","Undercity","Other","Vendor","Buy from Jeremiah Payson · Undercity (67.6, 44.2) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/cockroach-55",nil)
log.entries[#log.entries].faction="Horde"
add(282637,"Condor Hatchling","Pet","Lord Condar","Loch Modan","Rares","Mob drop","Loot from Lord Condar · Loch Modan · level 16.","Source recorded in the Forever database; no live drop rate assumed.","https://wowcampfire.com/collections/companions/condor-hatchling-5167",nil)
add(8486,"Cornish Rex","Pet","Donni Anthania","Elwynn Forest","Other","Vendor","Buy from Donni Anthania · Elwynn Forest (44.2, 53.4) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/cornish-rex-41",nil)
log.entries[#log.entries].faction="Alliance"
add(10392,"Crimson Snake","Pet","Xan'tish","Orgrimmar","Other","Vendor","Buy from Xan'tish · Orgrimmar (33.8, 79.8) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/crimson-snake-78",nil)
log.entries[#log.entries].faction="Horde"
add(10822,"Dark Whelpling","Pet","Badlands Whelps","Badlands","Rares","World drop","Scalding Whelps in Badlands; Searing Whelps in Dustwallow Marsh.","","https://wowcampfire.com/collections/companions/dark-whelpling-56",{"Dustwallow Marsh"})
add(280803,"Eagle Owl","Pet","Shylenai","Darnassus","Other","Vendor","Buy from Shylenai · Darnassus (69.6, 45.9) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/eagle-owl-5158",nil)
log.entries[#log.entries].faction="Alliance"
add(8498,"Emerald Whelpling","Pet","Dreaming Whelp","Swamp of Sorrows","Rares","Mob drop","Loot from Dreaming Whelp · Swamp of Sorrows · level 35–36.","Source recorded in the Forever database; no live drop rate assumed.","https://wowcampfire.com/collections/companions/emerald-whelpling-59",nil)
add(8500,"Great Horned Owl","Pet","Shylenai","Darnassus","Other","Vendor","Buy from Shylenai · Darnassus (69.6, 45.9) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/great-horned-owl-68",nil)
log.entries[#log.entries].faction="Alliance"
add(8492,"Green Wing Macaw","Pet","Defias Pirate","The Deadmines","Rares","Mob drop","Loot from Defias Pirate · The Deadmines · level 19–20.","Source recorded in the Forever database; no live drop rate assumed.","https://wowcampfire.com/collections/companions/green-wing-macaw-50",nil)
add(8501,"Hawk Owl","Pet","Shylenai","Darnassus","Other","Vendor","Buy from Shylenai · Darnassus (69.6, 45.9) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/hawk-owl-67",nil)
log.entries[#log.entries].faction="Alliance"
add(19450,"Jubling","Pet","Darkmoon Faire","Darkmoon Faire","Events","Quest","Morja's Jubling quest; bring Dark Iron Ale.","Use the source link to check the Faire location and availability.","https://wowcampfire.com/collections/companions/jubling-106",{"Elwynn Forest","Mulgore","Darkmoon Island"})
add(280703,"Jungle Boa","Pet","Xan'tish","Orgrimmar","Other","Vendor","Buy from Xan'tish · Orgrimmar (33.8, 79.8) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/jungle-boa-5153",nil)
log.entries[#log.entries].faction="Horde"
add(15996,"Lifelike Toad","Pet","Engineering Pets","Profession","Other","Crafted","Learned from Schematic: Lifelike Mechanical Toad (Engineering 265).","You may be able to buy the finished pet from another player.","https://wowcampfire.com/collections/companions/lifelike-toad-95",nil)
add(11826,"Lil' Smoky","Pet","Engineering Pets","Profession","Other","Crafted","Learned from Schematic: Lil' Smoky (Engineering 205).","You may be able to buy the finished pet from another player.","https://wowcampfire.com/collections/companions/lil-smoky-86",nil)
add(10398,"Mechanical Chicken","Pet","Mechanical Chicken Rescue","Stranglethorn Vale","Other","Quest","Complete the OOX rescue quests in Feralas, Tanaris and Hinterlands, then the Booty Bay follow-up.","","https://wowcampfire.com/collections/companions/mechanical-chicken-83",{"Feralas","Tanaris","The Hinterlands"})
add(4401,"Mechanical Squirrel","Pet","Engineering Pets","Profession","Other","Crafted","Learned from Schematic: Mechanical Squirrel (Engineering 75).","You may be able to buy the finished pet from another player.","https://wowcampfire.com/collections/companions/mechanical-squirrel-39",nil)
add(284664,"Minimule","Pet","Minimule Vendors","The Barrens","Other","Vendor","Gishah (49.4, 29.4) for Horde; Tamelyn Aldridge (10.7, 71.3) in Redridge for Alliance.","","https://wowcampfire.com/collections/companions/minimule-5176",{"Redridge Mountains"})
add(8487,"Orange Tabby","Pet","Donni Anthania","Elwynn Forest","Other","Vendor","Buy from Donni Anthania · Elwynn Forest (44.2, 53.4) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/orange-tabby-43",nil)
log.entries[#log.entries].faction="Alliance"
add(280697,"Plagued Cockroach","Pet","Jeremiah Payson","Undercity","Other","Vendor","Buy from Jeremiah Payson · Undercity (67.6, 44.2) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/plagued-cockroach-5151",nil)
log.entries[#log.entries].faction="Horde"
add(277508,"Prairie Wolf Pup","Pet","Mayhoa Skyhoof","Orgrimmar","Other","Vendor","Buy from Mayhoa Skyhoof · Orgrimmar (65.5, 39.6) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/prairie-wolf-pup-5121",nil)
log.entries[#log.entries].faction="Horde"
add(280795,"Red Ground Squirrel","Pet","Halpa","Thunder Bluff","Other","Vendor","Buy from Halpa · Thunder Bluff (62.0, 58.4) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/red-ground-squirrel-5155",nil)
log.entries[#log.entries].faction="Horde"
add(8495,"Senegal","Pet","Narkk","Stranglethorn Vale","Other","Vendor","Buy from Narkk · Stranglethorn Vale (28.1, 74.4).","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/senegal-51",nil)
add(280347,"Shadowgale Squirrel","Pet","Vayn Moongaze","Zephras Isle","Other","Reputation vendor","Vayn Moongaze (63.8, 36.0).","Requires Nightclaw Druids reputation per the vendor record.","https://wowcampfire.com/collections/companions/shadowgale-squirrel-5135",nil)
add(8490,"Siamese","Pet","Cookie","The Deadmines","Rares","Boss drop","Loot from Cookie · Deadmines · level 20.","Source recorded in the Forever database; no live drop rate assumed.","https://wowcampfire.com/collections/companions/siamese-44",nil)
add(8488,"Silver Tabby","Pet","Donni Anthania","Elwynn Forest","Other","Vendor","Buy from Donni Anthania · Elwynn Forest (44.2, 53.4) · Alliance.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/silver-tabby-45",nil)
log.entries[#log.entries].faction="Alliance"
add(12529,"Smolderweb Hatchling","Pet","Kibler's Dungeon Pets","Burning Steppes","Other","Dungeon quest","Kibler's En-Ay-Es-Tee-Why quest sends you into Blackrock Spire.","","https://wowcampfire.com/collections/companions/smolderweb-hatchling-90",{"Blackrock Spire","Lower Blackrock Spire"})
add(8497,"Snowshoe Rabbit","Pet","Yarlyn Amberstill","Dun Morogh","Other","Vendor or quest","Yarlyn Amberstill (63.1, 50.9); Alliance vendor route.","","https://wowcampfire.com/collections/companions/snowshoe-rabbit-72",nil)
log.entries[#log.entries].faction="Alliance"
add(277714,"Spectral Bear Cub","Pet","Legacy Rewards","The Barrens","Other","Legacy","Legacy Reward: Spectral Bear Cub.","Check your Legacy progress and claim from the indicated quest.","https://wowcampfire.com/collections/companions/spectral-bear-cub-5122",nil)
add(11474,"Sprite Darter Hatchling","Pet","Feralas Sprite Darters","Feralas","Rares","Drop or quest","Horde drop route: Sprite Darters in Feralas. Alliance also has a quest route.","","https://wowcampfire.com/collections/companions/sprite-darter-hatchling-87",{"The Hinterlands"})
add(11825,"Tiny Walking Bomb","Pet","Engineering Pets","Profession","Other","Crafted","Learned from Schematic: Pet Bombling (Engineering 205).","You may be able to buy the finished pet from another player.","https://wowcampfire.com/collections/companions/tiny-walking-bomb-85",nil)
add(21277,"Tranquil Mechanical Yeti","Pet","Engineering Pets","Profession","Other","Crafted","Crafted through Engineering.","You may be able to buy the finished pet from another player.","https://wowcampfire.com/collections/companions/tranquil-mechanical-yeti-116",nil)
add(11026,"Tree Frog","Pet","Darkmoon Faire","Darkmoon Faire","Events","Vendor","Flik, while the Darkmoon Faire is active.","","https://wowcampfire.com/collections/companions/tree-frog-65",{"Elwynn Forest","Mulgore","Darkmoon Island"})
add(280699,"Undercity Cockroach","Pet","Jeremiah Payson","Undercity","Other","Vendor","Buy from Jeremiah Payson · Undercity (67.6, 44.2) · Horde.","Check vendor stock before making a special trip.","https://wowcampfire.com/collections/companions/undercity-cockroach-5152",nil)
log.entries[#log.entries].faction="Horde"
add(280456,"Weevil K. Neevil","Pet","My Little Friends","Swamp of Sorrows","Other","Quest","My Little Friends specimen quest.","Amaryllis Webb (25.2, 54.2); collect specimens from Stranglethorn Vale, Arathi Highlands, and Desolace.","https://wowcampfire.com/collections/companions/weevil-k-neevil-5136",nil)
add(8489,"White Kitten","Pet","Xaphod Bizznox","Stonetalon Mountains","Other","Limited vendor","Xaphod Bizznox (71.4, 99.5); Alliance alternative: Lil Timmy in Stormwind.","","https://wowcampfire.com/collections/companions/white-kitten-46",{"Stormwind City"})
add(11027,"Wood Frog","Pet","Darkmoon Faire","Darkmoon Faire","Events","Vendor","Flik, while the Darkmoon Faire is active.","","https://wowcampfire.com/collections/companions/wood-frog-64",{"Elwynn Forest","Mulgore","Darkmoon Island"})
add(12264,"Worg Pup","Pet","Kibler's Dungeon Pets","Burning Steppes","Other","Dungeon quest","Kibler's Exotic Pets: use the cage on a Bloodaxe Worg Pup inside Blackrock Spire.","","https://wowcampfire.com/collections/companions/worg-pup-89",{"Blackrock Spire","Lower Blackrock Spire"})
add(279471,"Alcaz Operative Insignia","Toy","Alcaz Investigation","Stranglethorn Vale","Other","Quest","Follow the Alcaz investigation chain for your faction.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/alcaz-operative-insignia-1750",nil)
add(269900,"Centaur Banner Deployment Device","Toy","Engineering Toys","Profession","Other","Crafted","Engineering 190. Gorhak: Magram Honored and 15 totems; Molkar: Gelkis Exalted and 60.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/centaur-banner-deployment-device-1692",nil)
add(270868,"Dwarven Tradeskill Signpost","Toy","Commerce Authority","Redridge Mountains","Other","Quest","Alliance: Tamelyn Aldridge in Redridge. A Quick Craft follows Honored reputation and the advertising license application.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/dwarven-tradeskill-signpost-1693",nil)
add(21540,"Elune's Lantern","Toy","Lunar Festival","Moonglade","Events","Holiday quest","Elune's Blessing from Valadar Starsong in Nighthaven.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/elunes-lantern-29",nil)
add(276896,"Everlasting Silvermoon Shimmerwine","Toy","Silvermoon Shimmerwine","City of Dalaran","Other","Quest","A Taste of Home from Arille Azuregaze. Find the wine in northern Azshara.","Listed for Forever; see the source for access requirements.","https://www.wowhead.com/forever/quest=96609/a-taste-of-home",{"Azshara"})
add(1973,"Orb of Deception","Toy","World Drops","Anywhere","Rares","World drop","Rare world drop; chests may also contain it.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/orb-of-deception-1",nil)
add(270870,"Orcish Tradeskill Signpost","Toy","Durotar Supply and Logistics","The Barrens","Other","Quest","Horde: Gishah in the Barrens. A Quick Craft follows Honored reputation and the advertising license application.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/orcish-tradeskill-signpost-1694",nil)
add(13379,"Piccolo of the Flaming Fire","Toy","Hearthsinger Forresten","Stratholme","Rares","Boss drop","Loot Hearthsinger Forresten in Stratholme.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/piccolo-of-the-flaming-fire-378",nil)
add(276242,"Replica Dartol's Rod of Transformation","Toy","Raene's Cleansing","Ashenvale","Other","Quest","Alliance: the Ashenvale chain starting at Krolg.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/replica-dartols-rod-of-transformation-1754",nil)
add(17716,"Snowmaster 9000","Toy","Winter Veil Engineering","Profession","Events","Crafted","Engineering 190. The seasonal schematic can come from the Smokywood Pastures Special Gift.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/snowmaster-9000-239",nil)
add(22728,"Steam Tonk Controller","Toy","Engineering Toys","Profession","Other","Crafted","Engineering 275. Gelvas Grimegate sells the schematic at the Darkmoon Faire for 40 tickets.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/steam-tonk-controller-1762",nil)
add(221315,"Traveler's Symbols","Toy","Traveler's Symbols","Blackrock Depths","Other","Secret quest","Start Ever After from the Wanted Notice in Blackrock Depths.","Rix Xizzix supplies replacements in Booty Bay, not the initial unlock.","https://www.wowhead.com/forever/guide/travelers-symbols-toy-secret-walkthrough",nil)
add(18660,"World Enlarger","Toy","Engineering Toys","Profession","Other","Crafted","Gnomish Engineering 260; schematic listed from Weapon Technician in BRD.","Listed for Forever; see the source for access requirements.","https://wowcampfire.com/collections/toys/world-enlarger-256",nil)
add(286604,"Spawn of Grubthor","Pet","Grubthor","Silithus","Rares","Rare drop","Hunt Grubthor, the rare Silithus rock borer.",
    "Player-reported on the Forever item page. Exact odds are unknown here.","https://www.wowhead.com/forever/item=286604/spawn-of-grubthor")

local factionMetadata = {[270868]="Alliance",[276896]="Alliance",[276242]="Alliance",[270870]="Horde"}
local splitRoutes = {
 [8489]={
   Horde={zone="Stonetalon Mountains",where="Limited stock from Xaphod Bizznox (71.4, 99.5)."},
   Alliance={zone="Stormwind City",zones={"Stonetalon Mountains"},where="Lil Timmy in Stormwind or Xaphod Bizznox in Stonetalon Mountains."},
 },
 [284664]={
   Horde={zone="The Barrens",where="Gishah (49.4, 29.4). Requires Revered and 1,500 Merchant's Favor."},
   Alliance={zone="Redridge Mountains",where="Tamelyn Aldridge (10.7, 71.3). Requires Revered and 1,500 Merchant's Favor."},
 },
}
for _, item in ipairs(log.entries) do
    item.faction=item.faction or factionMetadata[item.id]
    item.routes=splitRoutes[item.id]
end

local collector = "https://www.wowhead.com/forever/guide/lotr-a-collectors-guide-to-wow-forever-34946"
local winter = "https://www.wowhead.com/forever/guide/holidays/feast-of-winter-veil"
local jang = "https://www.wowhead.com/forever/npc=15078/jang"
local bmah = "https://www.wowhead.com/forever/guide/black-market-auction-house-overview-guide"
local lasher = "https://www.wowhead.com/forever/npc=249717/flesh-eating-lasher"
local function faction(f) log.entries[#log.entries].faction=f end
local function art(key) log.entries[#log.entries].art=key end

add(286573,"Unleashed Swarm","Toy","Lapress","Silithus","Rares","Rare drop","Loot the rare elite Lapress in Silithus.","Player-reported live drop; no drop rate assumed.","https://www.wowhead.com/forever/item=286573/unleashed-swarm")
art("worm")
add(279519,"Gift of Cenarius","Toy","Hyjal Summit Trash","Hyjal Summit","Rares","Raid drop","Rare drop from Hyjal Summit trash, including Druid of the Claw.","This is a collectible, not raid gear.","https://www.wowhead.com/forever/item=279519/gift-of-cenarius",{"Mount Hyjal"})
art("lantern")
add(268109,"Musical Gustjumper","Pet","Zephras Isle Waterfall","Zephras Isle","Other","Secret","Sing to the waterfall frogs near 51.5, 72.3. Click the frog that appears.","Check Zephras Isle access before traveling.","https://www.wowhead.com/forever/item=268109/musical-gustjumper")
art("frog")
add(274956,"Wild Chicken","Pet","Everwild Chicken","Mount Hyjal","Other","Secret","Use the chicken emote by the Wild Chicken near 13.5, 44.3, bring Especially Delicious Berries, then loot the egg.","This is distinct from the Westfall Prairie Chicken.",collector)
add(284214,"Minfernal","Pet","Immolatus","Felwood","Rares","Rare drop","Drops from Immolatus, the rare at level 56.","Exact odds are not established.",collector)
add(282291,"Shen'dorei Wisp","Pet","Dawn Waker Secret","Zephras Isle","Other","Secret","Complete the Dawn Waker secret chain. Its endpoint is in Altairus's Lair.","Check Zephras Isle access; it is not a normal kill drop.","https://www.wowhead.com/forever/guide/dawn-waker-secret-walkthrough")
art("lantern")
add(284176,"Tallstrider Hatchling","Pet","Strider Clutchmother","Darkshore","Rares","Rare drop","Loot the rare Strider Clutchmother in southern Darkshore.","Player-reported on the live Forever NPC page.","https://www.wowhead.com/forever/npc=2172/strider-clutchmother")
art("owl")
add(11903,"Corrupted Kitten","Pet","Ashen Acolyte","Mount Hyjal","Rares","Mob drop","Find Ashen Acolytes near 47.9, 71.8 in Mount Hyjal.","This is the Mount Hyjal source, not Winterspring.","https://www.wowhead.com/forever/item=11903/cat-carrier-corrupted-kitten")
add(11110,"Prairie Chicken","Pet","Farmer Saldean","Westfall","Other","Secret quest","Bring Special Chicken Feed, do the chicken emote, complete CLUCK!, and loot the egg.","The documented direct route uses the Alliance vendor.","https://www.wowhead.com/forever/quest=3861/cluck")
faction("Alliance")
add(249895,"Frosty Lashling","Pet","Flesh-Eating Lasher","Blackmaw Hold","Rares","Repeatable quest","Trade Fel-Tainted Flesh through Feeding Time! for Regurgitated Seed Pods.","Reported from December pods; the season-switch rules are not verified.",lasher,{"Mount Hyjal","Barrow Deeps"})
add(249898,"Wilted Lashling","Pet","Flesh-Eating Lasher","Blackmaw Hold","Rares","Repeatable quest","Feeding Time! and Regurgitated Seed Pods.","Documented on the vendor sequence earlier; current pool may differ.",lasher,{"Mount Hyjal","Barrow Deeps"})
add(268502,"Bronze Whelpling","Pet","Madam Swyndle","Riverglades","Other","Black Market auction","Check Madam Swyndle in Powderfuse Port.","Rotating auction, not guaranteed to be listed.",bmah)
add(249897,"Flowery Lashling","Pet","Flesh-Eating Lasher","Blackmaw Hold","Rares","Seasonal quest or auction","Feed the Lasher for seed pods; also seen at Madam Swyndle.","Warm-season pod timing is not verified here.",lasher,{"Mount Hyjal","Barrow Deeps","Riverglades"})
add(249896,"Viridian Lashling","Pet","Flesh-Eating Lasher","Blackmaw Hold","Rares","Seasonal quest or auction","Feed the Lasher for seed pods; also seen at Madam Swyndle.","Warm-season pod timing is not verified here.",lasher,{"Mount Hyjal","Barrow Deeps","Riverglades"})
add(23713,"Hippogryph Hatchling","Pet","Madam Swyndle","Riverglades","Other","Black Market auction","Check Madam Swyndle in Powderfuse Port.","Rotating auction, not guaranteed to be listed.",bmah)
add(23712,"White Tiger Cub","Pet","Madam Swyndle","Riverglades","Other","Black Market auction","Check Madam Swyndle in Powderfuse Port.","Rotating auction, not guaranteed to be listed.",bmah)
art("cat")
add(13342,"Pet Fish","Pet","Black Market Curios","Riverglades","Other","Black Market auction","Reusable companion curio, reported from Madam Swyndle.","Mark it by hand; it's not a learned companion species.","https://www.wowhead.com/forever/item=13342/pet-fish")
add(13343,"Pet Stone","Pet","Black Market Curios","Riverglades","Other","Black Market auction","Reusable companion curio, reported from Madam Swyndle.","Mark it by hand; it's not a learned companion species.","https://www.wowhead.com/forever/item=13343/pet-stone")
add(34085,"Red Winter Clothes","Cosmetic","Winter Veil Clothing","Ironforge","Events","Crafted","Tailoring 250. Check the Ironforge holiday vendor for the pattern.","Finished clothes are tradable. The pattern route is not a restriction on who can wear them.",winter,{"Orgrimmar"})
add(34087,"Green Winter Clothes","Cosmetic","Winter Veil Clothing","Orgrimmar","Events","Crafted","Tailoring 250. Check the Orgrimmar holiday vendor for the pattern.","Finished clothes are tradable on either faction.",winter,{"Ironforge"})
add(34086,"Winter Boots","Cosmetic","Winter Veil Clothing","Orgrimmar","Events","Crafted","Leatherworking 285. Check a Smokywood Pastures vendor for the pattern.","The boots are cosmetic; they are not an ordinary dungeon drop.",winter,{"Ironforge"})
add(17723,"Green Holiday Shirt","Cosmetic","Winter Veil Clothing","Orgrimmar","Events","Crafted","Tailoring 155. Pattern from the Greench reward or the Ticking Present.","The pattern is a source, not its own collectible slot.","https://www.wowhead.com/forever/item=17723/green-holiday-shirt",{"Ironforge"})
add(17712,"Winter Veil Disguise Kit","Toy","Smokywood Pastures Gifts","Orgrimmar","Events","Physical toy","Finish the Greench chain and claim A Smokywood Pastures' Thank You! Check the mail about a day later.","Reusable snowman disguise. Requires a Snowball.","https://zephras.com/forever/enUS/item/17712/",{"Ironforge"})
art("snowman")
add(21328,"Wand of Holiday Cheer","Toy","Smokywood Pastures Gifts","Orgrimmar","Events","Physical toy","Open the Festive Gift beneath the tree starting Dec. 25. The gift requires level 10.","Reusable physical reward. Record it manually if it isn't in the Toy Box.","https://www.wowhead.com/forever/item=21328/wand-of-holiday-cheer",{"Ironforge"})
add(276272,"Master Angler's Fishing Hat","Cosmetic","Fishing Extravaganza","Stranglethorn Vale","Events","Prize vendor","Jang in Booty Bay for one Extravagant Extravaganza Coin.","This cosmetic is distinct from the Lucky Fishing Hat.",jang)
art("greenhat")
add(276273,"Empty Fish Bucket","Cosmetic","Fishing Extravaganza","Stranglethorn Vale","Events","Prize vendor","Jang in Booty Bay for one Extravagant Extravaganza Coin.","Cosmetic off-hand.",jang)
add(276274,"Surfer Shoes","Cosmetic","Fishing Extravaganza","Stranglethorn Vale","Events","Prize vendor","Jang in Booty Bay for one Extravagant Extravaganza Coin.","Fishing contest novelty reward.",jang)
add(19979,"Hook of the Master Angler","Toy","Fishing Extravaganza","Stranglethorn Vale","Events","Physical toy","Pick this as your Master Angler quest prize. It is not a coin-vendor reward.","A reusable fish transformation trinket. Record manually.","https://www.wowhead.com/forever/quest=8193/master-angler")

add(23716,"Carved Ogre Idol","Toy","Black Market Curios","Riverglades","Other","Physical toy","Check Madam Swyndle in Powderfuse Port.","Reusable ogre transformation. Rotating stock.",bmah)
add(23714,"Perpetual Purple Firework","Toy","Black Market Curios","Riverglades","Other","Physical toy","Check Madam Swyndle in Powderfuse Port.","Reusable firework. Rotating stock.",bmah)
add(23705,"Tabard of Flame","Cosmetic","Black Market Curios","Riverglades","Other","Black Market auction","Check Madam Swyndle in Powderfuse Port.","A rotating appearance collectible.",bmah)

-- Fishing prizes are the explicit exception to ordinary stat gear being out of scope.
local derby="Fishing Extravaganza"
local strangle="Stranglethorn Vale"
local fishbot="https://www.wowhead.com/forever/npc=15079/fishbot-5000"
local method="https://www.method.gg/wow-forever/stranglethorn-fishing-extravaganza-in-wow-forever-what-it-is-how-to-win"
add(19970,"Arcanite Fishing Pole","Prize",derby,strangle,"Events","Master Angler prize",
    "Turn in 40 Speckled Tastyfish to Riggle Bassbait in Booty Bay as a qualifying finisher.",
    "A lasting prize with +35 Fishing.","https://www.wowhead.com/forever/quest=8193/master-angler")
art("fishing-rod")
add(19972,"Lucky Fishing Hat","Prize",derby,strangle,"Events","Rare-fish turn-in",
    "Give Keefer's Angelfish to Fishbot 5000. No contest win or coin needed.",
    "Cloth hat with +5 Fishing; not the coin cosmetic.",fishbot)
art("fishing-hat")
add(19969,"Nat Pagle's Extreme Anglin' Boots","Prize",derby,strangle,"Events","Rare-fish turn-in",
    "Give Brownell's Blue Striped Racer to Fishbot 5000. No contest win or coin needed.",
    "+5 Fishing; distinct from Surfer Shoes.",fishbot)
art("fishing-boots")
add(19971,"High Test Eternium Fishing Line","Prize",derby,strangle,"Events","Rare-fish turn-in",
    "Give Dezian Queenfish to Fishbot 5000. No contest win or coin needed.",
    "Applies a permanent +5 Fishing enchant to a pole. Mark it once earned, even if you applied it.",fishbot)
art("fishing-line")
add(19808,"Rockhide Strongfish","Prize",derby,strangle,"Events","Rare catch",
    "Fish from contest pools. This fish-shaped mace is a direct catch, not a turn-in.",
    "Tradable before equipping.",method)
art("fishing-mace")
for _,e in ipairs(log.entries) do
    if e.id==19979 then
        e.where="Jang in Booty Bay lists it for one Extravagant Extravaganza Coin."
        e.note="Reusable fish transformation. The Master Angler quest record also lists it as a prize choice."
        e.url="https://www.wowhead.com/forever/npc=15078/jang"
    elseif e.id==276272 then e.art="fishing-hat"
    elseif e.id==276273 then e.art="fishing-bucket"
    elseif e.id==276274 then e.kind="Prize"; e.art="fishing-boots"; e.note="Water-walking novelty shoes, not Nat Pagle's +5 Fishing boots."
    end
end
