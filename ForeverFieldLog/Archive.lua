local _, log = ...
log.archive = {}
local bucket = {}
local live = {}
for _,e in ipairs(log.entries) do live[e.id]=true end

local function reference(id, name, kind, status, where, note, url)
    if live[id] then return end
    local n=(bucket[status] or 0)+1
    bucket[status]=n
    local source=status
    local p=math.ceil(n/6)
    if p>1 then source=source .. " " .. p end
    log.archive[#log.archive+1]={id="ref:" .. kind .. ":" .. id, name=name, kind=kind, source=source,
      category="Archive", zone="Reference", method=status, where=where, note=note,url=url,archive=true}
end

local aa="https://www.wowhead.com/forever/quest=8864/festive-lunar-dresses"
local ab="https://www.wowhead.com/forever/quest=8865/festive-lunar-pant-suits"
local love="https://www.wowhead.com/forever/quest=9029/a-bubbling-cauldron"
local midsummer="https://www.wowhead.com/forever/quests/world-events/midsummer"
local flowers="https://www.wowhead.com/forever/guide/lotr-a-collectors-guide-to-wow-forever-34946"
local pack="https://worldofwarcraft.blizzard.com/en-us/forever"
local noSeason="The route appears in Forever records; verify when the event opens."
local function seasonal(id,name,kind,event,where,url)
    reference(id,name,kind,event,where,noSeason,url)
end
for _,row in ipairs({{21157,"Festive Green Dress"},{21538,"Festive Pink Dress"},{21539,"Festive Purple Dress"}}) do
    seasonal(row[1],row[2],"Cosmetic","Lunar Festival","Valadar Starsong in Moonglade: five Coins of Ancestry.",aa)
end
for _,row in ipairs({{21541,"Festive Black Pant Suit"},{21543,"Festive Teal Pant Suit"},{21544,"Festive Blue Pant Suit"}}) do
    seasonal(row[1],row[2],"Cosmetic","Lunar Festival","Valadar Starsong in Moonglade: five Coins of Ancestry.",ab)
end
seasonal(21154,"Festival Dress","Cosmetic","Lunar Festival Crafts","Festive Recipes in Moonglade; Tailoring 205.",flowers)
seasonal(21542,"Festival Suit","Cosmetic","Lunar Festival Crafts","Festive Recipes in Moonglade; Tailoring 205.",flowers)
reference(74610,"Lunar Lantern","Pet","Route unverified","Alliance-tagged Lunar Festival record.","No confirmed Forever vendor or currency yet.","https://wowcampfire.com/collections/companions/lunar-lantern-341")
reference(74611,"Festival Lantern","Pet","Route unverified","Horde-tagged Lunar Festival record.","No confirmed Forever vendor or currency yet.","https://wowcampfire.com/collections/companions/festival-lantern-342")
seasonal(23002,"Speedy","Pet","Children's Week","Finish the orphan chain in Stormwind or Orgrimmar. Choose one pet.", "https://www.wowhead.com/forever/item=23002/turtle-box")
seasonal(23007,"Mr. Wiggles","Pet","Children's Week","Finish the orphan chain in Stormwind or Orgrimmar. Choose one pet.", "https://www.wowhead.com/forever/item=23007/piglets-collar")
seasonal(23015,"Whiskers the Rat","Pet","Children's Week","Finish the orphan chain in Stormwind or Orgrimmar. Choose one pet.", "https://www.wowhead.com/forever/item=23015/rat-cage")
seasonal(22235,"Peddlefeet","Pet","Love Is in the Air Pets","Truesilver Shafted Arrow from a city Gift or Pledge of Adoration.", "https://www.wowhead.com/forever/item=22235/truesilver-shafted-arrow")
for _, row in ipairs({{22276,"Lovely Red Dress"},{22278,"Lovely Blue Dress"},{22280,"Lovely Purple Dress"},{22277,"Red Dinner Suit"},{22281,"Blue Dinner Suit"},{22282,"Purple Dinner Suit"}}) do
    seasonal(row[1],row[2],"Cosmetic","Love Is in the Air Outfits","Choose one from A Bubbling Cauldron after Dangerous Love.",love)
end
seasonal(22279,"Lovely Black Dress","Cosmetic","Love Is in the Air Outfits","Rare reward listed from city gifts.", "https://www.wowhead.com/forever/item=22279/lovely-black-dress")
seasonal(23083,"Spirit of Summer","Pet","Midsummer Fire Festival","A Light in Dark Places: flames in Dire Maul, Blackrock Spire, Stratholme, and Scholomance.",midsummer)
seasonal(23323,"Crown of the Fire Festival","Cosmetic","Midsummer Fire Festival","A Thief's Reward, after stealing the opposing capital flames.",midsummer)
seasonal(23324,"Mantle of the Fire Festival","Cosmetic","Midsummer Fire Festival","Wild Fires in the Eastern Kingdoms.",midsummer)
for _,row in ipairs({{44803,"Spring Circlet"},{6833,"White Tuxedo Shirt"},{6835,"Black Tuxedo Pants"}}) do
    seasonal(row[1],row[2],"Cosmetic","Noblegarden","Brightly Colored Eggs in original starting zones; not Zephras Isle.",flowers)
end
reference(285354,"Azurky","Pet","Account offers","Official 6- or 12-month offer.","Optional entitlement. No in-game farm.","https://worldofwarcraft.blizzard.com/en-us/news/24310658")
for _,row in ipairs({{281167,"Zergling"},{281166,"Panda Cub"},{281168,"Mini Diablo"},{280614,"Pachimari"}}) do
    reference(row[1],row[2],"Pet","Account offers","Listed in Forever's paid upgrade packs.","Optional entitlement. Old client flags are not additional hunt slots.",pack)
end
reference(280740,"Shen'dorei Windwell","Toy","Account offers","Skyborne Heroic Pack.","Optional entitlement. No in-game farm.","https://news.blizzard.com/en-us/article/24317866/purchase-world-of-warcraft-forever-upgrades-and-begin-your-next-journey-in-azeroth")
reference(288185,"Adventurer's Tent","Toy","Regional bonuses","China-region annual pass bonus.","Not counted for the US hunt.","https://wow.blizzard.cn/news/20261112/43836_1319444.html")
reference(229368,"Gill'el","Pet","Regional bonuses","China-region pass reward.","Not counted for the US hunt.","https://wow.blizzard.cn/forever/")
reference(289439,"Pouch of Violet Dust","Toy","Retired promotions","Launch Twitch reward, later removed.","The campfire effect was time limited.","https://worldofwarcraft.blizzard.com/en-us/news/24317678/set-your-campfire-ablaze-with-the-pouch-of-violet-dust")
reference(5263,"Pocket Lint","Toy","Excluded records","Junk tooltip, no learn or use effect.","A client collection flag is not a functional Toy Box unlock.","https://www.wowhead.com/forever/item=5263/pocket-lint")

-- Generated record index: unmapped clients stay reference-only.
reference("client-74","Albino Snake","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/albino-snake-74")
reference("client-5140","Black Furbolg Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/black-furbolg-pet-5140")
reference("client-1248","Blossoming Ancient","Pet","Unconfirmed beta art","Visible in a beta art batch; Blizzard said those assets were not intended for this version.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/blossoming-ancient-1248")
reference("client-5147","Blue Ent Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/blue-ent-pet-5147")
reference("client-5141","Brown Furbolg Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/brown-furbolg-pet-5141")
reference("client-5047","Child of By'zaali","Pet","Route unverified","Encrypted entry. No confirmed acquisition source.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/child-of-byzaali-5047")
reference("client-4172","Cockatoo","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/cockatoo-4172")
reference("client-4185","Elven Wisp","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/elven-wisp-4185")
reference("client-5139","Galestrider Chick","Pet","Route unverified","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/galestrider-chick-5139")
reference("client-5148","Gray Ent Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/gray-ent-pet-5148")
reference("client-5142","Gray Furbolg Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/gray-furbolg-pet-5142")
reference("client-4182","Green Water Snake","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/green-water-snake-4182")
reference("client-121","Gurky","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/gurky-121")
reference("client-93","Mini Diablo","Pet","Legacy pet records","Older variant; the separate paid Forever version is in Account offers.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/mini-diablo-93")
reference("client-5008","Mini Uber Diablo","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/mini-uber-diablo-5008")
reference("client-1168","Murki","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/murki-1168")
reference("client-107","Murky","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/murky-107")
reference("client-5149","Orange Ent Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/orange-ent-pet-5149")
reference("client-92","Panda Cub","Pet","Legacy pet records","Older variant; the separate paid Forever version is in Account offers.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/panda-cub-92")
reference("client-5080","Pinky","Pet","Unconfirmed beta art","Visible in a beta art batch; Blizzard said those assets were not intended for this version.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/pinky-5080")
reference("client-124","Poley","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/poley-124")
reference("client-5145","Purple Ent Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/purple-ent-pet-5145")
reference("client-5146","Red Ent Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/red-ent-pet-5146")
reference("client-4183","Ribbon Snake","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/ribbon-snake-4183")
reference("client-4184","Scarlet Snake","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/scarlet-snake-4184")
reference("client-162","Sinister Squashling","Pet","Unverified pets","Hallow's End client entry. No Forever reward route verified.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/sinister-squashling-162")
reference("client-69","Snowy Owl","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/snowy-owl-69")
reference("client-5018","Snowy Wolf Pup","Pet","Route unverified","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/snowy-wolf-pup-5018")
reference("client-5143","Tan Furbolg Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/tan-furbolg-pet-5143")
reference("client-1073","Terky","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/terky-1073")
reference("client-757","Tiny Green Dragon","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/tiny-green-dragon-757")
reference("client-758","Tiny Red Dragon","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/tiny-red-dragon-758")
reference("client-111","White Baby Murloc","Pet","Legacy pet records","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/white-baby-murloc-111")
reference("client-5144","White Furbolg Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/white-furbolg-pet-5144")
reference("client-5150","Yellow Ent Pet","Pet","Unverified pets","A database listing is not evidence that this can be collected on the live US realm.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/yellow-ent-pet-5150")
reference("client-94","Zergling","Pet","Legacy pet records","Older variant; the separate paid Forever version is in Account offers.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/companions/zergling-94")
reference("client-1776","Unrevealed entry #1776","Toy","Route unverified","The client exposes a collection record but no identified item.","No hunt or completion credit until a live route is established.","https://wowcampfire.com/collections/toys/1776")

-- Non-durable contest items are reference, not required collection slots.
local guide="https://foreverfishing.co/fishing-tournament/"
local ctx="Fishing Extravaganza reference"
reference(19807,"Speckled Tastyfish","Prize",ctx,"Forty fish for a qualifying Master Angler turn-in. Temporary tournament fish.","Not a permanent prize.",guide)
reference(274026,"Extravagant Extravaganza Coin","Prize",ctx,"One coin per qualifying Master Angler reward turn-in.","Currency for Jang; spending the coin is not a lost collection slot.",guide)
reference(19805,"Keefer's Angelfish","Prize",ctx,"Fishbot 5000: trade for Lucky Fishing Hat.","Save one for the permanent reward before trading spares to Flipfin.",guide)
reference(19803,"Brownell's Blue Striped Racer","Prize",ctx,"Fishbot 5000: trade for Nat Pagle's Extreme Anglin' Boots.","Save one for the permanent reward before trading spares to Flipfin.",guide)
reference(19806,"Dezian Queenfish","Prize",ctx,"Fishbot 5000: trade for High Test Eternium Fishing Line.","Save one for the permanent reward before trading spares to Flipfin.",guide)
reference(19978,"Fishing Tournament!","Prize",ctx,"Tournament flier, not a durable reward.","The Master Angler title is temporary and not a log slot.",guide)
reference(276278,"Handful of Coins","Prize",ctx,"One Speckled Tastyfish for a consumable gold container.","Not a permanent prize.",guide)
reference(276279,"Small Bag of Coins","Prize",ctx,"Five Speckled Tastyfish for a consumable gold container.","Not a permanent prize.",guide)
reference(276280,"Hefty Sack of Coins","Prize",ctx,"Ten Speckled Tastyfish for a consumable gold container.","Not a permanent prize.",guide)
reference(274974,"Message in a Bottle","Prize",ctx,"Found in beta or vendor data at a cost of 20 fish.","Not verified for purchase on live Forever.",guide)
