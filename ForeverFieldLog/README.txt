FOREVER FIELD LOG v0.9.20
An illustrated World of Warcraft: Forever collection journal (Interface 16001).

INSTALL
Extract the ZIP and place its ForeverFieldLog folder in your Forever client's
Interface/AddOns directory. Check that the .toc is directly inside that folder.
Exit WoW before upgrading so it saves your journal. Replace only the
ForeverFieldLog addon folder. Leave the WTF folder and its SavedVariables
alone. Start WoW, check Forever Field Log in the AddOns list, then click
the minimap lantern. Pins and checkmarks carry over.

OPEN AND BROWSE
Click the minimap lantern to open the log, right-click for Hunts's
Nearby tab, or drag to move it. Hunts opens the same Nearby tab from
inside the journal. Try Other areas or Has requirements if Nearby is empty.
The source list sits on the left and its collectible slots sit on the
right. Scroll or use arrows to browse pages.
Hover or click a slot for its exact name. Missing slots are dim. Search works
on item, source, and zone names. You can pin any hunt to find it again.
The lantern is all you need to open the journal.

HUNT DETAILS
Click Hunt details for the source, prerequisites and alternatives. Verified
points include the NPC or search area, copyable coordinates, and Set waypoint.
The waypoint is only requested when clicked. If the client rejects it, use
the coordinates. No automatic movement, target selection, or game actions.
Current Winter Veil and Fishing Extravaganza windows use verified December
2026 realm-time data. Scheduled now does not mean a winner slot or rare mob
is available. The tree opens Dec 25; its unlock hour isn't confirmed. If
realm time is unavailable or a future event is unverified, the UI says so.

FACTION, TYPES, AND REFERENCE
Settings defaults to My faction, using your current character. You can force Horde,
Alliance or All factions. Other-faction exclusive routes are hidden, not
deleted. Both-faction collectibles can show a different vendor or zone.
Collectible type filters are separate. Counts follow faction and type, not a
temporary search. Some items may be tradable across factions; use All factions to
research routes rather than assuming a Horde or Alliance tag means untradable.
Settings also opens the reference archive. Pending holiday routes, promo and
regional collectibles, retired rewards, and unverified database entries are
there without inflating the hunt count. Details are in Catalog-coverage.tsv.

COVERAGE
112 tracked entries: 75 pets, 22 learned or physical toys, 9 cosmetics, and
6 pieces of contest gear, including the durable fishing-line upgrade.
A separate reference archive contains 84 entries. Includes both
Santa hats, the four gift pets, holiday clothing, snowman disguise, holiday
wand, and collectible boss and rare drops. The still-unrevealed Dec 25 gift
is not guessed. Ordinary gear, one-use food and buffs, professions patterns as
standalone slots, and ordinary mounts are out of scope. We do not claim
every unknown client record is obtainable or every future reward is present.

OWNERSHIP
The addon reads the Pet Journal where a species match is known, and the Toy
Box when available. A pet item still in bags does not count as learned.
Collection notices appear for newly observed learned unlocks, not loot
picked up or already known at login; turn them off in Settings.
A missing or incomplete game API never clears a manual checkmark. Mark
physical toys and cosmetics manually. Ownership alone doesn't claim a source
kill. Different sources do not count the same collectible twice.
The illustrated journal and 32 slot motifs are original generated art.
The Scarlet Hearthstone, Minfernal, Shen'dorei Wisp, Musical Gustjumper,
Corrupted Kitten, and Gift of Cenarius have their own illustrations.

RESUME AND ATTEMPTS
Resume hunt reopens the last explicitly chosen item for the current character.
Right-clicking the minimap lantern opens Hunts's Nearby tab, not your last hunt.
Choose a rare slot to see recorded attempts, and use Log attempt for a manual
entry. Undo manual leaves confirmed kills unchanged. The auto tally counts documented
outdoor kills by your toon or pet for mapped NPCs when their collectible is
pinned. Protected IDs, kills attributed to someone else, instances, and
duplicate events do not count. If the client doesn't report an eligible kill,
add it by hand instead. The count is logged attempts, not lifetime KC.

FISHING EXTRAVAGANZA
The single Fishing Extravaganza page shows ten lasting rewards. Fishbot
turn-ins, the winner's prizes, and the direct fish-mace catch have separate
route cards. Fish, currency, gold containers, and the temporary title are
described in the reference archive rather than required for completion.

JOURNAL SIZE AND DISCOVERY DATES
In Settings, use Smaller, Larger, or Reset layout. Drag the title to move the
journal. Size and position carry over; the journal fits smaller viewports.
First logged appears for new manual checkmarks and learned unlocks observed
from now on. Older entries are left undated rather than guessed. Undoing a
manual mark also clears its date. This is a local journal date, not proof of
the original drop date.
An equipped pole with Forever's permanent High Test Eternium Fishing Line
enchant counts the line reward and records the date first verified. The
checkmark stays after a weapon swap or reload. If the line is applied to a
banked or unequipped rod, equip it once for verification. A manual mark is
still available if the game client does not report the enchant.

TONIGHT AND FINDS
Hunts groups uncollected entries as Nearby, Other areas, and Has requirements.
Nearby is the current zone or a cataloged zone alias, not distance on a map.
Has requirements flags published event timing, reputation, currency, vendor
rotation, and access requirements; it does not read whether you meet them.
Open routes are suggestions, not live spawn checks. Choose a row for its
next step. Current faction and collectible-type filters apply.
Finds shows newly dated checkmarks and verifications, newest first. It
includes source and current logged attempts where supported. It does not
guess lifetime attempts or dates for older checkmarks. Click a row to jump
back to the item's source page.
Fishing Extravaganza has separate counts for winner prizes, rare-fish
turn-ins, and the direct catch, without splitting the journal source.

LIVE CHECK
1. Left-click the lantern, then try Settings and each faction.
2. Right-click the lantern in a known zone, such as Scholomance during Winter
   Veil. Check that it opens Hunts's Nearby tab.
3. Choose Winter Veil Presents: four pet slots. A known learned pet should
   update via Pet Journal; holding a gift in bags should not.
4. Resize and drag the journal, then reload. Check that it reopens where
   you left it and that the Fishing Extravaganza grid is readable.
5. On a pinned rare hunt, confirm your own kill adds exactly one attempt.
   The fishing-line regression was tested on a mock pole; no line needed.
The packaged Lua passes a mock WoW UI and data test. Real WoW rendering,
keyboard focus, and API responses have not been tested on this computer.

0.9.5 USABILITY PASS
Back to Hunts returns to the selected tab and page. Clear filters recovers
from an empty search without changing faction or collectible type. Show
source link reveals and selects the link for copying; changing items hides
it again. Long Hunt Details cards scroll. A check marks a collected slot;
a little brass square in the upper right marks a pinned hunt. Missing items
keep their color, with lighter dimming than before. The collection total
does not change when you search; it follows faction and collectible type.

0.9.5 NAVIGATION POLISH
Browsing slots or the Finds timeline no longer replaces the hunt you were
working on. Opening Hunt Details for a missing find, pinning a missing
find, or recording an attempt can update Resume. A completed find does not
show as an active Resume target. Right-click the lantern to get the local
view without Settings or old hunt details in the way. The reference archive
has its own Back to Journal button and no collection-only filters.

0.9.3 NAVIGATION AND FOCUS
Settings sits below the header actions. Resuming a hunt closes Settings,
and switching to Hunts or Finds releases any text field focus. Hunts
uses plain-language tab labels. No new features, art or collection entries.

0.9.4 ONE NEARBY VIEW, LESS RE-TYPING
Hunts and the lantern's right click now reach the same Nearby tab. The
separate This Zone button is gone; the optional legacy /ffl here still works.
The header shows when your search is scoped. On an empty filtered search,
Clear view filters keeps the words you typed and leaves faction and type
settings alone. Clear search removes the words, not the archive itself.

0.9.5 STAY IN HUNT DETAILS
You can pin a hunt, set its waypoint, and record or undo a manual attempt
without leaving Hunt Details. The counter updates here when the client
reports a supported pinned kill. The Undo manual button changes manual attempts
only. Untracked collectible routes do not show attempt controls; reference
cards do not show hunt actions. Back returns to the Hunts tab and page
you came from.

0.9.6 ATTEMPT LABELS
Log attempt adds a manual entry; Undo manual cannot subtract a confirmed
kill. The status tells you whether the hunt is manual-only, needs a pin,
has auto tracking off in Settings, or is eligible outdoors. Eligibility
does not guarantee a kill will be counted by the live client.

0.9.7 READABILITY AND SEARCH
The search field has a visible hint when empty and unfocused. Empty Pinned
searches point directly to Clear view filters, which keeps your query.
Attempt count and eligibility have a stronger footer treatment at small
scales. Repeated direction text was shortened without dropping the rare
elite warning.

0.9.8 SPACING
The empty-state action sits directly under its explanation. The Hunt
Details pane uses the available space for wider gaps between the four
actions without reducing their button sizes.

0.9.9 SAVED PIN REPAIR
If an older or malformed save contains a nonboolean pin flag, it is not
treated as a verified pin. Valid pins and attempt history remain intact.

0.9.10 TONIGHT PREVIEW
Opening a hunt from Hunts leaves the journal's search, filter, selected
source, page, and reference-archive view in place. Pin and attempt changes
made in the preview still count. Finds still jumps to the item on purpose.

0.9.11 ARCHIVE RETURN
Back to Journal restores the search, active view filters, page, selected
item and any open source link you had before entering the reference archive.
Faction and collectible-type changes made in Settings remain in effect.

0.9.12 SEARCH AND VIEW ARE SEPARATE
All sources widens the tracked view without erasing the words you typed.
Clear inside the search box removes the words and keeps your filters or
reference archive. Clear view filters does the reverse when a filtered
search has no matches. Faction and collectible type remain in Settings.

0.9.13 FIND BY ALTERNATE ZONE
Search includes alternate zones already listed for the current route, subject
to your faction and collectible-type choices. The journal view uses the same
type names as Settings. My faction still follows the current character.

0.9.14 KEYBOARD FOCUS
Opening Hunt Details releases the search or source-link field. Escape and
Enter in the coordinates field stop editing without leaving Hunt Details.
Use Back to return to the journal or your Hunts tab.

0.9.15 READABILITY AT SMALL SIZES
Hunt Details buttons have more room for their text. Hunts and Finds
separate neighboring rows visually without shrinking the click targets.
Hunts makes it clear that opening a row previews the hunt.

0.9.16 EMPTY RESULTS WITH A WAY BACK
If faction or collectible type hides a matching result, Open Settings takes
you to the relevant controls without clearing your search or current view.
An ordinary no-match search still offers its normal recovery.

0.9.17 FACTION ROUTE RECOVERY
Shared collectibles can have different vendors for Horde and Alliance.
When your search matches a route hidden by faction, the journal now points
you to Settings without changing your text or filters.

0.9.18 ROOM FOR LABELS
The Archive details, layout controls, and Hunts tabs have room for wider
font rendering at smaller sizes. Their labels and behavior are unchanged.

0.9.20 HUNTS AND DISPLAY CHANGES
Hunts replaces the old Tonight label; it works any time of day. Right-click
the lantern to open Hunts at Nearby. The auto-attempt toggle refers to
eligible pins. Details show whether a given hunt can count automatically.
The lantern keeps its angle through minimap resizing and does not jump when
the cursor crosses the center. If the display changes during a journal drag,
the journal fits the new screen and keeps the last completed position.
