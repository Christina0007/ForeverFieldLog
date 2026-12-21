local addon, log = ...
local unpack = unpack or table.unpack
local frame, db, settings, settingsText, settingsButton, minimapButton
local openLog, placeMinimap, openRoute, notifyUnlock
local routePanel, routeButton, nextHunt, routeStatus, localMode
local journalPage, buildJournalPage, refreshJournalPage, archiveBack, showBoard, scopeLabel, refreshRouteControls
local fishingLabels={}
local observedReady=false
local observedNative={}
local reveal
local resumeButton, pendingResume, resumeHint
local attemptText, plusAttempt, minusAttempt, counterTip, discoveryLabel, scaleLabel
local settingChoices, kindChoices = {}, {}
local kindLabels={All="All types",Pet="Pets",Toy="Toys",Cosmetic="Cosmetics",Prize="Contest gear"}
local category, view, near, query = "All", "All", false, ""
local selected, page = nil, 1
local archiveReturn
local rows, filters, slots = {}, {}, {}
local pageSize = 8
local factionModes={Auto=true,Horde=true,Alliance=true,All=true}

local function init()
    if type(ForeverFieldLogDB) ~= "table" then ForeverFieldLogDB = {} end
    db = ForeverFieldLogDB
    if type(db.owned) ~= "table" then db.owned = {} end
    if type(db.hunt) ~= "table" then db.hunt = {} end
    if not factionModes[db.factionMode] then db.factionMode="Auto" end
    if not kindLabels[db.kindMode] then db.kindMode="All" end
    if type(db.unlockToast)~="boolean" then db.unlockToast=true end
    if type(db.autoAttempts)~="boolean" then db.autoAttempts=true end
    if type(db.attempts)~="table" then db.attempts={} end
    if type(db.lastHunt)~="table" then db.lastHunt={} end
    if type(db.discoveries)~="table" then db.discoveries={} end
    if type(db.evidence)~="table" then db.evidence={} end
    if type(db.window)~="table" then db.window={} end
    if not db.redHelperItemFixed then
        for _,map in ipairs({db.owned,db.hunt}) do
            if map[21302] == true then map[21305]=true end
            map[21302]=nil
        end
        db.redHelperItemFixed=true
    end
    -- Pins are boolean; malformed legacy values must not offer auto logging.
    for id,pinned in pairs(db.hunt) do if pinned~=true then db.hunt[id]=nil end end
end

local learnedSpecies={}
local journalDirty=true
local function readJournal()
    if not journalDirty then return end
    journalDirty=false
    learnedSpecies={}
    local journal=C_PetJournal
    if type(journal)~="table" or type(journal.GetOwnedPetIDs)~="function" or
        type(journal.GetPetInfoTableByPetID)~="function" then return end
    local ok,ids=pcall(journal.GetOwnedPetIDs)
    if not ok or type(ids)~="table" then return end
    for _,petID in ipairs(ids) do
        local good,record=pcall(journal.GetPetInfoTableByPetID,petID)
        if good and type(record)=="table" and type(record.speciesID)=="number" then
            learnedSpecies[record.speciesID]=true
        end
    end
end

local function logDate()
    if type(date)~="function" then return nil end
    local ok,stamp=pcall(date,"%Y-%m-%d")
    return ok and type(stamp)=="string" and stamp or nil
end

local function recordDate(id, kind)
    local stamp=logDate()
    if stamp and not db.discoveries[id] then
        local seq=math.max(0,math.min(1000000000,tonumber(db.discoverySequence) or 0))+1
        db.discoverySequence=seq
        db.discoveries[id]={date=stamp,kind=kind,seq=seq}
    end
end

local function scanFishingLine()
    if db.evidence[19971] or type(GetInventoryItemLink)~="function" then return end
    local ok,link=pcall(GetInventoryItemLink,"player",16)
    if not ok or (type(issecretvalue)=="function" and issecretvalue(link)) or type(link)~="string" then return end
    local item, enchant=link:match("|Hitem:(%d+):(%d+):")
    if item and tonumber(item)>0 and tonumber(enchant)==2603 then
        db.evidence[19971]=true
        recordDate(19971,"seen")
    end
end

local function discoveryText(e)
    if not e or e.archive then return "" end
    local entry=db.discoveries[e.id]
    if type(entry)~="table" or type(entry.date)~="string" then return "" end
    return (entry.kind=="seen" and "First verified: " or "First logged: ") .. entry.date
end

local function autoSource(e)
    if e.archive then return nil end
    if e.id==19971 and db.evidence[19971]==true then return "Rod enchant" end
    if e.kind=="Pet" and e.species and learnedSpecies[e.species] then return "Pet Journal" end
    if e.kind~="Toy" or type(PlayerHasToy)~="function" then return nil end
    local ok,owned=pcall(PlayerHasToy,e.id)
    if ok and owned==true then return "Toy Box" end
end

local function autoOwned(e) return autoSource(e)~=nil end

local function owned(e)
    return db.owned[e.id] == true or autoOwned(e)
end

local function reconcileLearned(announce, onlyKind, onlyID)
    readJournal()
    local newly={}
    local count=0
    for _,e in ipairs(log.entries) do
        local native=autoOwned(e)
        if native or db.owned[e.id] then count=count+1 end
        if native and (not onlyKind or e.kind==onlyKind) and (not onlyID or e.id==onlyID) then
            if announce and observedReady and not observedNative[e.id] and not db.owned[e.id] then
                recordDate(e.id,"learned")
                newly[#newly+1]=e
            end
            observedNative[e.id]=true
        end
    end
    observedReady=true
    if #newly>0 and notifyUnlock and db.unlockToast then
        reveal=newly[1].id
        notifyUnlock(newly,count,#log.entries)
    end
end

local function zone()
    return type(GetRealZoneText) == "function" and (GetRealZoneText() or "") or ""
end

local function characterKey()
    if type(UnitFullName)~="function" then return nil end
    local ok,name,realm=pcall(UnitFullName,"player")
    if not ok or (type(issecretvalue)=="function" and (issecretvalue(name) or issecretvalue(realm)))
        or type(name)~="string" or name=="" then return nil end
    if type(realm)~="string" or realm=="" then
        if type(GetNormalizedRealmName)=="function" then
            local good,value=pcall(GetNormalizedRealmName)
            if good and (type(issecretvalue)~="function" or not issecretvalue(value)) then realm=value end
        end
    end
    if type(realm)~="string" or realm=="" then return nil end
    return name .. "-" .. realm
end

local function remember(e)
    local k=characterKey()
    if k and e and not e.archive and type(e.id)=="number" and not owned(e) then db.lastHunt[k]=e.id end
end

local function savedHunt()
    local k=characterKey()
    local id=k and db.lastHunt[k]
    if id then
        for _,e in ipairs(log.entries) do
            if e.id==id and not owned(e) then return id end
        end
    end
end

local function factionView()
    if db.factionMode~="Auto" then return db.factionMode end
    if type(UnitFactionGroup)=="function" then
        local ok, name=pcall(UnitFactionGroup,"player")
        if ok and (name=="Horde" or name=="Alliance") then return name end
    end
    return "All"
end

local function factionAllowed(e, mode)
    local requirement=e.faction or (e.horde and "Horde")
    return mode=="All" or not requirement or requirement==mode
end

local function activeRoute(e, mode)
    return e.routes and e.routes[mode] or e
end

local function matches(e, here, mode)
    local r=activeRoute(e,mode)
    if view~="Archive" and category~="All" and e.category~=category then return false end
    if view == "Missing" and owned(e) then return false end
    if localMode then
        local d=log.hunts[e.id]
        if d and d.event then
            local _,state=log.eventStatus(d.event)
            if state=="later" then return false end
        end
    end
    if view == "Hunts" and not db.hunt[e.id] then return false end
    if near and r.zone~=here then
        local found=false
        for _,alias in ipairs(r.zones or {}) do if alias==here then found=true; break end end
        if not found then return false end
    end
    local hay = string.lower(e.name .. " " .. e.source .. " " .. r.zone .. " " .. e.method .. " " .. r.where .. " " .. e.note)
    if string.find(hay, query, 1, true) then return true end
    for _,alias in ipairs(r.zones or {}) do
        if string.find(string.lower(alias), query, 1, true) then return true end
    end
    return false
end

local ART="Interface\\AddOns\\ForeverFieldLog\\Art\\"
local INK={.95,.88,.76}
local GOLD={.96,.74,.42}
local MUTED={.72,.65,.60}
local function label(parent, font, x, y, width)
    local f = parent:CreateFontString(nil, "OVERLAY", font)
    f:SetPoint("TOPLEFT", x, y)
    if width then f:SetWidth(width) end
    f:SetJustifyH("LEFT")
    f:SetTextColor(unpack(INK))
    return f
end

local function plate(parent, color, layer)
    local t = parent:CreateTexture(nil, layer or "BACKGROUND")
    t:SetAllPoints()
    t:SetColorTexture(unpack(color))
    return t
end

local function button(parent, width, caption, handler)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(width, 23)
    b.rim=plate(b,{.39,.27,.17,1},"BACKGROUND")
    b.fill=plate(b,{.13,.085,.10,1},"BORDER")
    b.fill:ClearAllPoints()
    b.fill:SetPoint("TOPLEFT",1,-1)
    b.fill:SetPoint("BOTTOMRIGHT",-1,1)
    local f=b:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
    f:SetPoint("CENTER")
    f:SetTextColor(unpack(INK))
    b:SetFontString(f)
    b:SetText(caption)
    b:SetScript("OnEnter",function(self)
        if self:IsEnabled() then self.rim:SetColorTexture(.81,.57,.28,1) end
    end)
    b:SetScript("OnLeave",function(self)
        if self.active then self.rim:SetColorTexture(.78,.54,.25,1)
        else self.rim:SetColorTexture(.39,.27,.17,1) end
    end)
    b:SetScript("OnDisable",function() f:SetTextColor(.57,.49,.46) end)
    b:SetScript("OnEnable",function() f:SetTextColor(unpack(INK)) end)
    b:SetScript("OnClick", handler)
    return b
end

local title, info, sub, status, mark, hunt, url, nav, prev, nextPage, progress, sourceButton, clearButton, archiveButton
local specificIcon={
    [284164]="scarlet-hearthstone",[284214]="minfernal",[282291]="shendorei-wisp",
    [268109]="musical-gustjumper",[11903]="corrupted-kitten",[279519]="gift-cenarius",
    [21524]="redhat",[21525]="greenhat",[21305]="redgift",[21301]="greengift",
    [21309]="snowman",[275682]="slime",[20769]="slime",
    [13379]="flute",[1973]="runestone",[21540]="lantern",[276275]="worm",[286604]="worm",[21308]="reindeer",
}
local function iconFor(e)
    local art=e.art or specificIcon[e.id]
    if not art then
        local name=string.lower(e.name)
        if name:find("whelpling",1,true) or name:find("dragon",1,true) then art="dragon"
        elseif name:find("tabby",1,true) or name:find("cat",1,true) or name:find("siamese",1,true) then art="cat"
        elseif name:find("owl",1,true) or name:find("macaw",1,true) or name:find("condor",1,true) then art="owl"
        elseif name:find("frog",1,true) or name:find("toad",1,true) then art="frog"
        elseif name:find("snake",1,true) or name:find("boa",1,true) then art="snake"
        elseif name:find("wolf",1,true) or name:find("worg",1,true) then art="wolf"
        elseif e.kind=="Toy" then art=e.method=="Crafted" and "clockwork" or "runestone"
        elseif e.method=="Crafted" then art="clockwork"
        else art="paw" end
    end
    return ART..art
end

local function suggestion(mode,here)
    local pick,score
    for _,e in ipairs(log.entries) do
        if factionAllowed(e,mode) and not owned(e) and (db.kindMode=="All" or e.kind==db.kindMode) then
            local d=log.hunts[e.id]
            local status, state=log.eventStatus(d and d.event)
            local p=log.findPoint(e,mode,here)
            local zoneName=activeRoute(e,mode).zone
            if (not d or not d.event or state=="now") and zoneName~="Anywhere" and zoneName~="Profession" then
                local rank=(db.hunt[e.id] and 100 or 0)+(p and 12 or 0)+(e.category=="Rares" and 6 or 0)
                if not score or rank>score then pick,score=e,rank end
            end
        end
    end
    return pick
end

-- Check the current query and view, changing only settings that exclude
-- the record. Report a restriction only when changing Settings can help.
local function hiddenBySettings(display,archive,here,mode)
    local alternateModes={"Horde","Alliance","All"}
    local both
    for _,e in ipairs(display) do
        local otherType=db.kindMode~="All" and e.kind~=db.kindMode
        local allowed=archive or factionAllowed(e,mode)
        local currentMatch=allowed and matches(e,here,mode)
        if otherType and currentMatch then return "collectible type" end
        if not archive and not currentMatch and (not allowed or e.routes) then
            for _,alternate in ipairs(alternateModes) do
                if alternate~=mode and factionAllowed(e,alternate) and matches(e,here,alternate) then
                    if not otherType then return "faction" end
                    both="faction and collectible type"
                    break
                end
            end
        end
    end
    return both
end

local function refresh()
    if not frame then return end
    readJournal()
    local groups, byName, done, total, here, mode = {}, {}, 0, 0, zone(), factionView()
    local archive=view=="Archive"
    local restricted=not archive and (near or category~="All" or view=="Missing" or view=="Hunts")
    local scope={}
    if archive then scope[#scope+1]="Archive"
    else
        if view=="Missing" then scope[#scope+1]="Missing" end
        if view=="Hunts" then scope[#scope+1]="Pinned" end
        if category~="All" then scope[#scope+1]=category end
        if near then scope[#scope+1]="This zone" end
    end
    if db.kindMode~="All" then scope[#scope+1]=kindLabels[db.kindMode] end
    scopeLabel:SetText(#scope>0 and ("View: "..table.concat(scope," · ")) or "A COLLECTOR'S JOURNAL")
    local display=archive and (log.archive or {}) or log.entries
    for _, e in ipairs(display) do
      if (archive or factionAllowed(e,mode)) and (db.kindMode=="All" or e.kind==db.kindMode) then
        local r=activeRoute(e,mode)
        total=total+1
        if owned(e) then done = done + 1 end
        local g = byName[e.source]
        if not g then
            g={id=e.source, entries={}, matching={}, done=0, zone=r.zone}
            byName[e.source]=g
        end
        g.entries[#g.entries+1]=e
        if owned(e) then g.done=g.done+1 end
        if matches(e, here, mode) then
            if #g.matching == 0 then groups[#groups+1]=g end
            g.matching[#g.matching+1]=e
        end
      end
    end
    local fishing=byName["Fishing Extravaganza"]
    if fishing then
        local function before(a,b)
            local first,second=log.fishingSlot[a.id],log.fishingSlot[b.id]
            return (first and first.order or 99)<(second and second.order or 99)
        end
        table.sort(fishing.entries,before); table.sort(fishing.matching,before)
    end
    if pendingResume then
        local target=pendingResume
        pendingResume=nil
        for i,g in ipairs(groups) do
            for _,slot in ipairs(g.matching) do
                if slot.id==target then
                    selected=g.id; frame.selectedItem=target
                    page=math.floor((i-1)/pageSize)+1
                    break
                end
            end
        end
    end
    local maxPage=math.max(1,math.ceil(#groups/pageSize))
    page=math.max(1,math.min(page,maxPage))
    local first=(page-1)*pageSize+1
    local g
    for i=1,pageSize do
        local row, candidate=rows[i],groups[first+i-1]
        row.group=candidate
        if candidate then
            row.name:SetText(candidate.id)
            row.where:SetText(archive and (#candidate.entries .. " reference entries") or
                (candidate.done .. "/" .. #candidate.entries .. " collected  ·  " .. candidate.zone))
            row:Show()
            if candidate.id==selected then g=candidate end
        else row:Hide() end
    end
    if not g then g=groups[first] end
    selected=g and g.id
    for _,row in ipairs(rows) do
        if row.group and row.group.id==selected then
            row.bg:SetColorTexture(.32,.21,.145,.92); row.accent:SetColorTexture(.91,.65,.34,1)
            row.name:SetTextColor(unpack(GOLD))
        else
            row.bg:SetColorTexture(.115,.072,.102,.78); row.accent:SetColorTexture(.36,.22,.24,.9)
            row.name:SetTextColor(unpack(INK))
        end
    end
    status:SetText(archive and (total .. " reference entries") or ("Collection: " .. done .. "/" .. total .. "  |cff8e9aaa" .. mode .. "|r"))
    if archiveButton then
        if archive then archiveButton:Hide() else archiveButton:Show() end
    end
    if archive then archiveBack:Show() else archiveBack:Hide() end
    if settingsText then
        settingsText:SetText("Showing " .. (mode=="All" and "both factions" or mode .. " routes") .. ".")
        for _,choice in ipairs(settingChoices) do
            local active=(choice.mode==db.factionMode)
            choice.btn:SetText(choice.caption .. (active and " •" or ""))
            choice.btn.active=active
            if active then choice.btn.rim:SetColorTexture(.79,.53,.25,1)
            else choice.btn.rim:SetColorTexture(.39,.27,.17,1) end
        end
        for _,choice in ipairs(kindChoices) do
            local active=(choice.mode==db.kindMode)
            choice.btn:SetText(choice.caption .. (active and " •" or ""))
            choice.btn.active=active
            if active then choice.btn.rim:SetColorTexture(.79,.53,.25,1)
            else choice.btn.rim:SetColorTexture(.39,.27,.17,1) end
        end
    end
    nav:SetText(page .. "/" .. maxPage)
    progress:SetWidth(math.max(1,177*done/math.max(1,total)))
    if done>0 and not archive then progress:Show() else progress:Hide() end
    prev:SetEnabled(page>1)
    nextPage:SetEnabled(page<maxPage)
    for _,f in ipairs(filters) do
        if archive then f.btn:Hide() else f.btn:Show() end
        local active=not archive and f.test()
        f.btn.active=active
        f.btn:SetText(f.caption)
        if active then
            f.btn.rim:SetColorTexture(.78,.54,.25,1); f.btn.fill:SetColorTexture(.27,.17,.11,1)
        else
            f.btn.rim:SetColorTexture(.39,.27,.17,1); f.btn.fill:SetColorTexture(.13,.085,.10,1)
        end
    end
    local e
    if g then
        for _,candidate in ipairs(g.matching) do
            if candidate.id==frame.selectedItem then e=candidate; break end
        end
        if not e and frame.explicitItem then
            for _,candidate in ipairs(g.entries) do if candidate.id==frame.selectedItem then e=candidate; break end end
        end
        e=e or g.matching[1]
    end
    if routePanel and routePanel:IsShown() then
        if not routePanel.returnToBoard and routePanel.fromEntry~=(e and e.id) then routePanel:Hide()
        else refreshRouteControls(routePanel) end
    end
    if frame.entry~=e then frame.sourceOpen=false; url:ClearFocus() end
    frame.entry=e
    frame.selectedItem=e and e.id
    frame.groupCount=g and #g.entries or 0
    local derby=not archive and g and g.id=="Fishing Extravaganza"
    local expanded=g and #g.entries>6
    info:ClearAllPoints()
    info:SetPoint("TOPLEFT",frame,"TOPLEFT",343,derby and -270 or expanded and -257 or -216)
    local fishDone,fishTotal={0,0,0},{0,0,0}
    if derby then
        for _,f in ipairs(g.entries) do
            local group=log.fishingSlot[f.id].group
            fishTotal[group]=fishTotal[group]+1
            if owned(f) then fishDone[group]=fishDone[group]+1 end
        end
    end
    for index,labelNode in ipairs(fishingLabels) do
        if fishTotal[index]>0 then
            labelNode:SetText(log.fishingGroups[index].name.."  "..fishDone[index].."/"..fishTotal[index])
            labelNode:Show()
        else labelNode:Hide() end
    end
    for i,slot in ipairs(slots) do
        slot:ClearAllPoints()
        local column,row=(i-1)%6,math.floor((i-1)/6)
        slot:SetPoint("TOPLEFT",frame,"TOPLEFT",343+column*(expanded and 50 or 52),-164-row*43)
        slot:SetSize(expanded and 39 or 45,expanded and 39 or 45)
        local item=g and g.entries[i]
        if derby and item then
            local f=log.fishingSlot[item.id]
            local x=f.group==3 and 537 or 343+(f.index-1)*50
            slot:ClearAllPoints()
            slot:SetPoint("TOPLEFT",frame,"TOPLEFT",x,f.group==1 and -175 or -227)
            slot:SetSize(35,35)
        end
        slot.entry=item
        if item then
            local isOwned=owned(item)
            if not archive and db.hunt[item.id] then slot.pin:Show() else slot.pin:Hide() end
            slot.icon:SetTexture(iconFor(item))
            slot.icon:SetDesaturated(false)
            slot.icon:SetAlpha((isOwned or archive) and 1 or .76)
            slot.badge:SetText(archive and "" or isOwned and "|cff8fd690✓|r" or "")
            if item.id==reveal then slot.bg:SetColorTexture(1,.83,.40,1)
            elseif e and e.id==item.id then slot.bg:SetColorTexture(.85,.59,.20,1)
            else slot.bg:SetColorTexture(.32,.27,.21,1) end
            slot:Show()
        else slot.pin:Hide(); slot:Hide() end
    end
    frame.suggestion=nil
    resumeHint:SetText("")
    if savedHunt() then resumeButton:Show() else resumeButton:Hide() end
    if log.trackable(e) then
        local auto,manual=log.attempts(db,e.id)
        attemptText:SetText(auto .. " confirmed  ·  " .. manual .. " manual")
        counterTip:SetText(log.attemptMode(db,e))
        attemptText:Show(); counterTip:Show(); plusAttempt:Show(); minusAttempt:Show()
        minusAttempt:SetEnabled(manual>0)
    else
        attemptText:Hide(); counterTip:Hide(); plusAttempt:Hide(); minusAttempt:Hide()
    end
    nextHunt:Hide()
    clearButton:Hide()
    frame.settingsRecovery=nil
    routeStatus:SetText("")
    discoveryLabel:SetText(discoveryText(e))
    if journalPage and journalPage:IsShown() then refreshJournalPage() end
    if not e then
        info:ClearAllPoints()
        info:SetPoint("TOPLEFT",frame,"TOPLEFT",343,-157)
        nextHunt:ClearAllPoints()
        nextHunt:SetPoint("TOPLEFT",info,"BOTTOMLEFT",0,-9)
        clearButton:ClearAllPoints()
        clearButton:SetPoint("TOPLEFT",info,"BOTTOMLEFT",0,-9)
        title:SetText(localMode and "Nothing left nearby" or "No matching sources"); sub:SetText("")
        local setting=hiddenBySettings(display,archive,here,mode)
        frame.settingsRecovery=setting~=nil
        if setting then
            info:SetText("Your Settings hide matching results. Change "..setting.." to see them.")
        elseif localMode then
            local pick=suggestion(mode,here)
            frame.suggestion=pick
            if pick then
                info:SetText("Next hunt suggestion\n\n|cffffc766" .. pick.name .. "|r\n" ..
                    activeRoute(pick,mode).zone .. "\n\n" .. activeRoute(pick,mode).where ..
                    (db.hunt[pick.id] and "\n\nFrom your pinned hunts." or ""))
                nextHunt:Show()
                clearButton:ClearAllPoints()
                clearButton:SetPoint("LEFT",nextHunt,"RIGHT",8,0)
            else
                info:SetText("No eligible hunts in this view. Try another faction or collectible type in Settings.")
            end
        else
            if archive then
                info:SetText("No reference entries match. Clear search to stay in the archive.")
            elseif view=="Hunts" then
                info:SetText(query~="" and "No pinned sources match. Clear view filters to keep these search words."
                    or "No pinned hunts in this view. Pin a hunt from its details.")
            elseif restricted then
                info:SetText(query~="" and "No matches with these filters. Clear view filters to keep your search."
                    or "Nothing matches these filters. Clear filters to see more sources.")
            else
                info:SetText("No matches. Try another name or zone, or check faction and type in Settings.")
            end
        end
        if setting then
            clearButton:SetText("Open Settings")
            clearButton:Show()
        elseif query~="" or restricted then
            clearButton:SetText(restricted and (query~="" and "Clear view filters" or "Clear filters") or "Clear search")
            clearButton:Show()
        end
        mark:Hide(); hunt:Hide(); routeButton:Hide(); url:Hide(); sourceButton:Hide()
        return
    end
    title:SetText(g.id)
    local route=activeRoute(e,mode)
    local native=autoSource(e)
    local detail=log.hunts[e.id]
    local event = log.eventStatus(detail and detail.event)
    local allSlots=g and #g.entries>#g.matching
    routeStatus:SetText(event or (allSlots and "Showing all rewards for this source" or ""))
    sub:SetText(archive and "Reference only · not in your completion count" or
        (g.done .. "/" .. #g.entries .. " collected  ·  " .. g.zone))
    info:SetText("|cffffc766" .. e.name .. "|r\n" .. e.kind .. "  ·  " .. e.method ..
        (e.faction and ("  ·  " .. e.faction) or (e.horde and "  ·  Horde" or "")) .. (archive and "" or (owned(e) and "  ·  Collected" or "  ·  Missing")) ..
        "\n\n" .. ((detail and detail.next) and ("Next: " .. detail.next) or route.where) ..
        (archive and ("\n"..e.note) or ""))
    if derby then
        local group=log.fishingSlot[e.id].group
        local caption=group==1 and "Qualifying finish or winner's coin"
            or group==2 and "Fishbot 5000 · no win required" or "Catch it from a contest pool"
        info:SetText("|cffffc766"..e.name.."|r\n"..caption..
            (native and ("  ·  Verified") or (owned(e) and "  ·  Collected" or "  ·  Missing")))
    end
    if archive then mark:Hide(); hunt:Hide()
    else mark:Show(); hunt:Show() end
    routeButton:SetText(archive and "Reference details" or "Hunt details")
    routeButton:Show()
    sourceButton:Show()
    sourceButton:SetText(frame.sourceOpen and "Hide link" or "Show source link")
    if frame.sourceOpen then url:Show() else url:Hide() end
    mark:SetText(native and (native=="Rod enchant" and "Verified on rod" or ("In " .. native)) or (owned(e) and "Undo collected" or "Mark collected"))
    mark:SetEnabled(not native)
    hunt:SetText(db.hunt[e.id] and "Unpin hunt" or "Pin hunt")
    local ref=route.url or e.url
    if url:GetText()~=ref then url:SetText(ref); url:SetCursorPosition(0) end
end

local function togglePin(e)
    if not e or e.archive then return end
    db.hunt[e.id]=not db.hunt[e.id] or nil
    if db.hunt[e.id] then remember(e) end
    refresh()
end
local function changeAttempt(e,delta)
    if not log.trackable(e) then return end
    log.adjustAttempt(db,e.id,delta,false)
    if delta>0 then remember(e) end
    refresh()
end

local function changeSearchSilently(text)
    frame.restoringSearch=true
    frame.search:SetText(text)
    frame.restoringSearch=false
    query=string.lower(text)
end

local function enterArchive()
    if view=="Archive" then return end
    archiveReturn={view=view,category=category,near=near,localMode=localMode,
        text=frame.search:GetText(),page=page,source=selected,item=frame.selectedItem,
        explicit=frame.explicitItem,link=frame.sourceOpen}
    if routePanel then routePanel:Hide() end
    if settings then settings:Hide() end
    view,category,near,localMode,page="Archive","All",false,false,1
    selected=nil; frame.selectedItem=nil; frame.explicitItem=false
    frame.search:ClearFocus(); url:ClearFocus()
    changeSearchSilently("")
    refresh()
end

local function leaveArchive()
    local prior=archiveReturn
    archiveReturn=nil
    if routePanel then routePanel:Hide() end
    if settings then settings:Hide() end
    frame.search:ClearFocus(); url:ClearFocus()
    if not prior then
        view,category,near,localMode,page="All","All",false,false,1
        frame.selectedItem=nil; frame.explicitItem=false
        changeSearchSilently("")
        refresh()
        return
    end
    view,category,near,localMode=prior.view,prior.category,prior.near,prior.localMode
    selected,page=prior.source,prior.page
    frame.selectedItem=prior.item
    frame.explicitItem=prior.explicit
    changeSearchSilently(prior.text)
    refresh()
    if prior.link and frame.entry and frame.entry.id==prior.item then
        frame.sourceOpen=true
        refresh()
    end
end

local BASE_W,BASE_H=690,461
local function bound(v,lo,hi)
    return math.max(lo,math.min(hi,v))
end
local function finite(v)
    return type(v)=="number" and v==v and v<math.huge and v>-math.huge
end
local function requestedScale()
    return finite(db.window.scale) and bound(db.window.scale,.75,1.4) or 1
end
local function viewport()
    local w,h=UIParent:GetWidth(),UIParent:GetHeight()
    if finite(w) and finite(h) and w>0 and h>0 then return w,h end
end
local function layout()
    local w,h=viewport()
    local scale=requestedScale()
    if w then scale=math.min(scale,w/(BASE_W+24),h/(BASE_H+24)) end
    frame:SetScale(scale)
    frame:ClearAllPoints()
    local x,y=0,0
    if w and finite(db.window.x) and finite(db.window.y) then
        local marginX=math.max(0,(w-BASE_W*scale)/2-10)
        local marginY=math.max(0,(h-BASE_H*scale)/2-10)
        x=bound(db.window.x*w,-marginX,marginX)
        y=bound(db.window.y*h,-marginY,marginY)
    end
    frame:SetPoint("CENTER",UIParent,"CENTER",x/scale,y/scale)
    if scaleLabel then scaleLabel:SetText(math.floor(scale*100+.5).."%") end
end
local function savePosition()
    local w,h=viewport()
    if not w then return end
    local x,y=frame:GetCenter()
    local scale=frame:GetEffectiveScale()/UIParent:GetEffectiveScale()
    if finite(x) and finite(y) and finite(scale) then
        db.window.x=x*scale/w-.5
        db.window.y=y*scale/h-.5
    end
end

-- A display transition invalidates the drag's coordinate space. End it
-- without overwriting the last completed position with a mixed-scale center.
local function stopJournalDrag(commit)
    if not frame or not frame.dragging then return end
    frame.dragging=false
    frame:StopMovingOrSizing()
    if commit then savePosition() end
end

local function build()
    scaleLabel=nil
    fishingLabels={}
    frame = CreateFrame("Frame", "ForeverFieldLogFrame", UIParent)
    frame:SetSize(BASE_W,BASE_H)
    layout()
    frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:SetMovable(true)
    local base=plate(frame,{.075,.042,.065,1},"BACKGROUND")
    local border=frame:CreateTexture(nil,"ARTWORK",nil,-5)
    border:SetAllPoints()
    border:SetTexture(ART.."journal")
    border:SetTexCoord(0,690/1024,0,461/512)
    frame:EnableMouseWheel(true)
    frame:SetScript("OnMouseWheel",function(_, delta)
        page=page+(delta>0 and -1 or 1)
        refresh()
    end)
    frame:Hide()
    frame:SetScript("OnShow",function() journalDirty=true; scanFishingLine(); refresh() end)
    local header = CreateFrame("Frame",nil,frame)
    header:SetPoint("TOPLEFT",18,-7); header:SetPoint("TOPRIGHT",-42,-7); header:SetHeight(69)
    header:EnableMouse(true); header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() frame.dragging=true; frame:StartMoving() end)
    header:SetScript("OnDragStop", function()
        if frame.dragging then stopJournalDrag(true); layout() end
    end)
    local heading=label(header,"GameFontNormalLarge",49,-17)
    heading:SetTextColor(unpack(GOLD)); heading:SetText("Forever Field Log")
    scopeLabel=label(header,"GameFontHighlightSmall",49,-41,300)
    scopeLabel:SetMaxLines(1)
    scopeLabel:SetTextColor(unpack(MUTED)); scopeLabel:SetText("A COLLECTOR'S JOURNAL")
    local close=button(frame,26,"X",function() frame:Hide() end)
    close:SetPoint("TOPRIGHT",-15,-14)
    settingsButton=button(frame,70,"Settings",function()
        if settings:IsShown() then settings:Hide() else
            if routePanel then routePanel:Hide() end
            if journalPage then journalPage:Hide() end
            frame.search:ClearFocus(); url:ClearFocus(); settings:Show(); refresh()
        end
    end)
    settingsButton:SetPoint("TOPRIGHT",-137,-14)
    resumeButton=button(frame,97,"Resume hunt",function()
        if journalPage then journalPage:Hide() end
        local target=savedHunt()
        if not target then return end
        local e
        for _,candidate in ipairs(log.entries) do if candidate.id==target then e=candidate; break end end
        if not e or not factionAllowed(e,factionView()) then
            resumeHint:SetText("Switch faction to resume.")
            return
        end
        if db.kindMode~="All" and e.kind~=db.kindMode then
            resumeHint:SetText("Switch collectible type to resume.")
            return
        end
        archiveReturn=nil
        view,category,near,localMode="All","All",false,false
        frame.search:ClearFocus(); url:ClearFocus()
        frame.search:SetText("")
        pendingResume=target; refresh()
        if frame.entry and frame.entry.id==target then
            if settings then settings:Hide() end
            openRoute(e)
        end
    end)
    resumeButton:SetPoint("RIGHT",settingsButton,"LEFT",-5,0)
    resumeHint=label(frame,"GameFontHighlightSmall",191,-66,205)
    resumeHint:SetTextColor(unpack(GOLD))
    resumeHint:SetMaxLines(1)
    resumeButton:Hide()
    frame:SetScript("OnHide",function()
        stopJournalDrag(false)
        if settings then settings:Hide() end
        if routePanel then routePanel:Hide() end
        if journalPage then journalPage:Hide() end
        frame.search:ClearFocus(); url:ClearFocus()
    end)
    if type(UISpecialFrames) == "table" then table.insert(UISpecialFrames,"ForeverFieldLogFrame") end

    local search = CreateFrame("EditBox",nil,frame)
    search:SetFontObject(GameFontHighlightSmall)
    search:SetTextInsets(8,56,0,0)
    plate(search,{.13,.085,.10,1},"BACKGROUND")
    frame.search = search
    search:SetAutoFocus(false); search:SetSize(232,24); search:SetPoint("TOPLEFT",22,-89)
    search:SetMaxLetters(100)
    search:SetScript("OnTextChanged",function(s,userInput)
        if frame.restoringSearch then return end
        if userInput then
            if journalPage then journalPage:Hide() end
            if routePanel then routePanel:Hide() end
        end
        query = string.lower(s:GetText()); page = 1; frame.explicitItem=false; refresh()
    end)
    search:SetScript("OnEscapePressed",function(s) s:ClearFocus() end)
    search:SetScript("OnEnterPressed",function(s) s:ClearFocus() end)
    local function clearQuery()
        if journalPage then journalPage:Hide() end
        if routePanel then routePanel:Hide() end
        changeSearchSilently("")
        page=1; frame.explicitItem=false
        search:SetFocus()
        refresh()
    end
    local clearText=button(search,45,"Clear",clearQuery)
    clearText:SetSize(45,20)
    clearText:SetPoint("RIGHT",search,"RIGHT",-2,0)
    clearText:SetFrameLevel(search:GetFrameLevel()+2)
    clearText:Hide()
    frame.clearText=clearText
    local hint=label(search,"GameFontHighlightSmall",8,-6,174)
    hint:SetTextColor(unpack(MUTED)); hint:SetText("Search item, source, or zone")
    frame.searchHint=hint
    local function updateHint(box)
        local empty=box:GetText()==""
        if empty and not box:HasFocus() then hint:Show() else hint:Hide() end
        if empty then clearText:Hide() else clearText:Show() end
    end
    search:HookScript("OnTextChanged",updateHint)
    search:HookScript("OnEditFocusGained",updateHint)
    search:HookScript("OnEditFocusLost",updateHint)
    local x = 268
    local function filter(caption,width,handler,test)
        local b = button(frame,width,caption,function() if journalPage then journalPage:Hide() end; if routePanel then routePanel:Hide() end; handler(); page=1; frame.explicitItem=false; refresh() end)
        b:SetPoint("TOPLEFT",x,-89); x = x + width + 4
        filters[#filters+1] = {btn=b,caption=caption,test=test}
    end
    local function hasViewFilters()
        return view~="Archive" and (near or category~="All" or view=="Missing" or view=="Hunts")
    end
    local function clearViewFilters()
        if routePanel then routePanel:Hide() end
        view,category,near,localMode,page="All","All",false,false,1
        frame.explicitItem=false
    end
    filter("All sources",70,clearViewFilters,function() return category=="All" and view=="All" and not near end)
    filter("Rares",50,function() category=category=="Rares" and "All" or "Rares" end,function() return category=="Rares" end)
    filter("Events",55,function() category=category=="Events" and "All" or "Events" end,function() return category=="Events" end)
    filter("Other",50,function() category=category=="Other" and "All" or "Other" end,function() return category=="Other" end)
    filter("Missing",61,function() view=view=="Missing" and "All" or "Missing"; localMode=false end,function() return view=="Missing" end)
    filter("Pinned",55,function() view=view=="Hunts" and "All" or "Hunts"; localMode=false end,function() return view=="Hunts" end)
    archiveBack=button(frame,124,"Back to Journal",leaveArchive)
    archiveBack:SetPoint("TOPLEFT",268,-89)
    archiveBack:Hide()

    for i=1,pageSize do
        local row=CreateFrame("Button",nil,frame)
        row:SetPoint("TOPLEFT",21,-125-(i-1)*34)
        row:SetSize(293,31)
        row.bg=plate(row,{.115,.072,.102,.78},"BACKGROUND")
        row.accent=row:CreateTexture(nil,"ARTWORK"); row.accent:SetWidth(2)
        row.accent:SetPoint("TOPLEFT",0,0); row.accent:SetPoint("BOTTOMLEFT",0,0)
        row.name=label(row,"GameFontHighlight",9,-4,275)
        row.name:SetMaxLines(1)
        row.where=label(row,"GameFontDisableSmall",9,-17,275); row.where:SetTextColor(unpack(MUTED))
        row:SetScript("OnClick",function(s)
            if s.group then
                if routePanel then routePanel:Hide() end
                selected=s.group.id; frame.selectedItem=nil; frame.explicitItem=false
                refresh()
            end
        end)
        rows[i]=row
    end
    title=label(frame,"GameFontNormalLarge",343,-122,320); title:SetTextColor(unpack(GOLD))
    sub=label(frame,"GameFontDisableSmall",344,-142,322); sub:SetTextColor(unpack(MUTED))
    for i,point in ipairs({{343,-161},{343,-213},{537,-213}}) do
        local header=label(frame,"GameFontNormalSmall",point[1],point[2],i==1 and 320 or i==2 and 190 or 125)
        header:SetTextColor(unpack(GOLD)); header:Hide()
        fishingLabels[i]=header
    end
    for i=1,12 do
        local slot=CreateFrame("Button",nil,frame)
        slot:SetPoint("TOPLEFT",343+(i-1)*52,-164); slot:SetSize(45,45)
        slot.bg=slot:CreateTexture(nil,"BACKGROUND"); slot.bg:SetAllPoints()
        slot.icon=slot:CreateTexture(nil,"ARTWORK")
        slot.icon:SetPoint("TOPLEFT",3,-3); slot.icon:SetPoint("BOTTOMRIGHT",-3,3)
        slot.badge=label(slot,"GameFontNormalLarge",0,0)
        slot.badge:ClearAllPoints(); slot.badge:SetPoint("BOTTOMRIGHT",-4,2)
        slot.pin=slot:CreateTexture(nil,"OVERLAY")
        slot.pin:SetSize(5,5); slot.pin:SetPoint("TOPRIGHT",-4,-4)
        slot.pin:SetColorTexture(.96,.74,.42,1)
        slot.pin:Hide()
        slot:SetScript("OnClick",function(s)
            if s.entry then frame.selectedItem=s.entry.id; frame.explicitItem=true; refresh() end
        end)
        slot:SetScript("OnEnter",function(s)
            if GameTooltip and s.entry then
                GameTooltip:SetOwner(s,"ANCHOR_RIGHT")
                GameTooltip:SetText(s.entry.name)
                GameTooltip:AddLine(s.entry.archive and "Reference only" or (owned(s.entry) and "Collected" or "Missing"),.83,.81,.75)
                if db.hunt[s.entry.id] and not s.entry.archive then GameTooltip:AddLine("Pinned hunt",.96,.74,.42) end
                local first=discoveryText(s.entry)
                if first~="" then GameTooltip:AddLine(first,.72,.65,.60) end
                GameTooltip:Show()
            end
        end)
        slot:SetScript("OnLeave",function() if GameTooltip then GameTooltip:Hide() end end)
        slots[i]=slot
    end
    info=label(frame,"GameFontHighlight",343,-216,323)
    info:SetWordWrap(true); info:SetMaxLines(5)
    routeStatus=label(frame,"GameFontHighlightSmall",343,-315,321)
    routeStatus:SetTextColor(unpack(GOLD))
    attemptText=label(frame,"GameFontNormalSmall",343,-293,153)
    attemptText:SetTextColor(unpack(GOLD))
    counterTip=label(frame,"GameFontDisableSmall",343,-307,225)
    counterTip:SetTextColor(unpack(MUTED))
    plusAttempt=button(frame,78,"Log attempt",function()
        changeAttempt(frame.entry,1)
    end)
    plusAttempt:SetPoint("TOPLEFT",586,-290)
    minusAttempt=button(frame,81,"Undo manual",function()
        changeAttempt(frame.entry,-1)
    end)
    minusAttempt:SetPoint("RIGHT",plusAttempt,"LEFT",-4,0)
    routeStatus:ClearAllPoints()
    routeStatus:SetPoint("TOPLEFT",343,-319)
    mark=button(frame,120,"Mark collected",function()
        local e=frame.entry
        if e and not e.archive and not autoOwned(e) then
            if owned(e) then db.owned[e.id]=nil; db.discoveries[e.id]=nil
            else db.owned[e.id]=true; recordDate(e.id,"manual") end
            refresh()
        end
    end)
    mark:SetPoint("TOPLEFT",343,-338)
    hunt=button(frame,98,"Pin hunt",function() togglePin(frame.entry) end)
    hunt:SetPoint("LEFT",mark,"RIGHT",7,0)
    routeButton=button(frame,106,"Hunt details",function()
        if frame.entry then openRoute(frame.entry) end
    end)
    routeButton:SetPoint("LEFT",hunt,"RIGHT",7,0)
    nextHunt=button(frame,120,"View hunt",function()
        if frame.suggestion then openRoute(frame.suggestion) end
    end)
    nextHunt:SetPoint("TOPLEFT",343,-338)
    nextHunt:Hide()
    clearButton=button(frame,134,"Clear filters",function()
        if frame.settingsRecovery then
            if not settings:IsShown() then
                frame.search:ClearFocus(); url:ClearFocus(); settings:Show(); refresh()
            end
            return
        end
        if hasViewFilters() then clearViewFilters(); refresh()
        else clearQuery() end
    end)
    clearButton:SetPoint("TOPLEFT",470,-338)
    clearButton:Hide()
    sourceButton=button(frame,118,"Show source link",function()
        frame.sourceOpen=not frame.sourceOpen
        refresh()
        if frame.sourceOpen then frame.search:ClearFocus(); url:SetFocus(); url:HighlightText() else url:ClearFocus() end
    end)
    sourceButton:SetPoint("TOPLEFT",343,-370)
    url=CreateFrame("EditBox",nil,frame)
    url:SetFontObject(GameFontHighlightSmall)
    url:SetTextInsets(6,6,0,0)
    plate(url,{.13,.085,.10,1},"BACKGROUND")
    url:SetAutoFocus(false); url:SetSize(190,23); url:SetPoint("TOPLEFT",467,-370)
    url:SetScript("OnEditFocusGained",function(s) s:HighlightText() end)
    url:SetScript("OnEscapePressed",function(s) s:ClearFocus() end)
    url:SetScript("OnEnterPressed",function(s) s:ClearFocus() end)
    url:SetScript("OnTextChanged",function(s,userInput)
        if userInput and frame.entry then local e=frame.entry; s:SetText(activeRoute(e,factionView()).url or e.url); s:HighlightText() end
    end)

    status=label(frame,"GameFontNormalSmall",22,-408)
    status:SetTextColor(unpack(GOLD))
    local rail=frame:CreateTexture(nil,"ARTWORK")
    rail:SetPoint("TOPLEFT",22,-425); rail:SetSize(197,3); rail:SetColorTexture(.40,.25,.21,1)
    progress=frame:CreateTexture(nil,"OVERLAY")
    progress:SetPoint("TOPLEFT",rail,"TOPLEFT"); progress:SetHeight(3)
    progress:SetColorTexture(.91,.64,.30,1)
    prev=button(frame,26,"<",function() page=page-1; refresh() end); prev:SetPoint("TOPLEFT",206,-405)
    nav=label(frame,"GameFontHighlightSmall",238,-412)
    nextPage=button(frame,26,">",function() page=page+1; refresh() end); nextPage:SetPoint("TOPLEFT",270,-405)

    settings=CreateFrame("Frame",nil,frame)
    settings:SetSize(239,378)
    settings:SetPoint("TOPRIGHT",frame,"TOPRIGHT",-16,-75)
    settings:SetFrameLevel(frame:GetFrameLevel()+20)
    settings:EnableMouse(true)
    plate(settings,{.67,.43,.22,1},"BACKGROUND")
    local panel=plate(settings,{.11,.061,.092,.99},"BORDER")
    panel:ClearAllPoints(); panel:SetPoint("TOPLEFT",1,-1); panel:SetPoint("BOTTOMRIGHT",-1,1)
    label(settings,"GameFontNormalLarge",13,-11,207):SetText("Faction")
    settingsText=label(settings,"GameFontHighlightSmall",13,-39,213)
    for i,mode in ipairs({"Auto","Horde","Alliance","All"}) do
        local caption=mode=="All" and "All factions" or mode=="Auto" and "My faction" or mode
        local b=button(settings,99,caption,function()
            db.factionMode=mode; page=1; frame.explicitItem=false; refresh()
        end)
        local col=(i-1)%2
        b:SetPoint("TOPLEFT",13+col*112,-62-math.floor((i-1)/2)*29)
        settingChoices[#settingChoices+1]={mode=mode,caption=caption,btn=b}
    end
    label(settings,"GameFontNormalSmall",13,-123,209):SetText("Collectible type")
    for i,mode in ipairs({"All","Pet","Toy","Cosmetic","Prize"}) do
        local caption=kindLabels[mode]
        local b=button(settings,99,caption,function()
            db.kindMode=mode; page=1; frame.explicitItem=false; refresh()
        end)
        b:SetPoint("TOPLEFT",13+((i-1)%2)*112,-142-math.floor((i-1)/2)*29)
        kindChoices[#kindChoices+1]={mode=mode,caption=caption,btn=b}
    end
    archiveButton=button(settings,211,"Browse reference archive",enterArchive)
    archiveButton:SetPoint("TOPLEFT",13,-233)
    discoveryLabel=label(frame,"GameFontHighlightSmall",343,-421,320)
    discoveryLabel:SetTextColor(unpack(MUTED))
    label(settings,"GameFontNormalSmall",13,-331,210):SetText("Journal size")
    local function changeSize(delta)
        db.window.scale=bound(requestedScale()+delta,.75,1.4)
        layout()
    end
    local smaller=button(settings,53,"Smaller",function() changeSize(-.1) end)
    smaller:SetPoint("TOPLEFT",13,-348)
    scaleLabel=label(settings,"GameFontHighlightSmall",73,-355,40)
    local larger=button(settings,45,"Larger",function() changeSize(.1) end)
    larger:SetPoint("TOPLEFT",111,-348)
    local reset=button(settings,74,"Reset layout",function()
        db.window={}
        layout()
    end)
    reset:SetPoint("TOPLEFT",159,-348)
    layout()
    local toastOption=button(settings,211,"Collection notices: On",function(self)
        db.unlockToast=not db.unlockToast
        self:SetText(db.unlockToast and "Collection notices: On" or "Collection notices: Off")
    end)
    toastOption:SetPoint("TOPLEFT",13,-263)
    toastOption:SetText(db.unlockToast and "Collection notices: On" or "Collection notices: Off")
    local auto=button(settings,211,"Auto attempts: eligible pins",function(self)
        db.autoAttempts=not db.autoAttempts
        self:SetText(db.autoAttempts and "Auto attempts: eligible pins" or "Auto attempts: off")
    end)
    auto:SetPoint("TOPLEFT",13,-293)
    auto:SetText(db.autoAttempts and "Auto attempts: eligible pins" or "Auto attempts: off")
    settings:Hide()
    buildJournalPage()
end

local function openFromBoard(e,preview)
    if not e then return end
    if journalPage then journalPage:Hide() end
    if settings then settings:Hide() end
    if preview then
        -- Hunts is a temporary route preview. Do not replace the journal
        -- corpus, filters, query, page, selection, or opened source link.
        openRoute(e,true)
        refresh()
    else
        -- Clicking an item in Finds deliberately takes you to its source.
        archiveReturn=nil
        view,category,near,localMode="All","All",false,false
        frame.search:SetText("")
        pendingResume=e.id
        refresh()
    end
end

local BOARD_ROWS=6
refreshJournalPage=function()
    local panel=journalPage
    local mode,here=factionView(),zone()
    local groups={near={},open={},gates={},finds={}}
    for _,e in ipairs(log.entries) do
        if factionAllowed(e,mode) and (db.kindMode=="All" or db.kindMode==e.kind) then
            if panel.mode=="finds" then
                local stamp=db.discoveries[e.id]
                if owned(e) and type(stamp)=="table" and type(stamp.date)=="string"
                    and stamp.date:match("^%d%d%d%d%-%d%d%-%d%d$") then
                    local subtitle=stamp.date.."  ·  "..e.source
                    if log.trackable(e) then
                        local a,b=log.attempts(db,e.id)
                        subtitle=subtitle.."  ·  "..(a+b)..((a+b)==1 and " logged attempt now" or " logged attempts now")
                    end
                    if stamp.kind=="seen" then subtitle=subtitle.."  ·  Verified" end
                    groups.finds[#groups.finds+1]={entry=e,stamp=stamp,subtitle=subtitle}
                end
            elseif not owned(e) then
                local row=log.tonight(e,activeRoute(e,mode),here,db.hunt[e.id])
                groups[row.bucket][#groups[row.bucket]+1]=row
            end
        end
    end
    local list=groups[panel.mode]
    table.sort(list,panel.mode=="finds" and log.sortFinds or log.sortTonight)
    local pages=math.max(1,math.ceil(#list/BOARD_ROWS))
    panel.page=math.max(1,math.min(pages,panel.page))
    panel.paging:SetText(panel.page.." of "..pages)
    panel.prev:SetEnabled(panel.page>1); panel.next:SetEnabled(panel.page<pages)
    panel.title:SetText(panel.mode=="finds" and "Finds timeline" or "Hunts")
    panel.actionHint:SetText(#list==0 and "" or (panel.mode=="finds" and "Click a row to open its source." or "Click a row to preview its hunt."))
    panel.subtitle:SetText(panel.mode=="finds"
        and ("Newest logged first  ·  "..#list.." dated finds")
        or ((here~="" and here or "Zone unavailable").."  ·  Routes, not live spawn or unlock checks"))
    panel.empty:SetText(#list==0 and
        (panel.mode=="finds" and "No dated finds in this view yet. Older checkmarks stay undated."
        or panel.mode=="near" and "No unchecked local routes in this view. Try Other areas or Has requirements."
        or "No missing items in this view.") or "")
    for key,b in pairs(panel.tabs) do
        if panel.mode=="finds" then b:Hide()
        else
            b:Show(); b.active=key==panel.mode
            b:SetText(b.caption.."  "..#groups[key])
            b.rim:SetColorTexture(b.active and .79 or .39,b.active and .53 or .27,b.active and .25 or .17,1)
        end
    end
    for i,row in ipairs(panel.rows) do
        local record=list[(panel.page-1)*BOARD_ROWS+i]
        row.entry=record and record.entry
        if record then
            row.icon:SetTexture(iconFor(record.entry))
            row.name:SetText((record.pinned and "★  " or "")..record.entry.name)
            row.meta:SetText(record.subtitle)
            row:Show()
        else row:Hide() end
    end
end

buildJournalPage=function()
    local panel=CreateFrame("Frame","ForeverFieldLogJournalPage",frame)
    journalPage=panel
    panel:SetSize(646,309)
    panel:SetPoint("TOPLEFT",frame,"TOPLEFT",21,-119)
    panel:SetFrameLevel(frame:GetFrameLevel()+16); panel:EnableMouse(true)
    panel:EnableMouseWheel(true)
    panel:SetScript("OnMouseWheel",function(_,delta)
        panel.page=panel.page+(delta>0 and -1 or 1)
        refreshJournalPage()
    end)
    plate(panel,{.64,.43,.23,1},"BACKGROUND")
    local backdrop=plate(panel,{.105,.062,.086,1},"BORDER")
    backdrop:ClearAllPoints(); backdrop:SetPoint("TOPLEFT",1,-1); backdrop:SetPoint("BOTTOMRIGHT",-1,1)
    panel.title=label(panel,"GameFontNormalLarge",13,-10,486)
    panel.subtitle=label(panel,"GameFontDisableSmall",14,-34,600)
    panel.empty=label(panel,"GameFontHighlight",14,-86,606)
    local close=button(panel,104,"Back to Journal",function() panel:Hide() end)
    close:SetPoint("TOPRIGHT",-10,-9)
    panel.tabs={}
    for i,model in ipairs({{"near","Nearby"},{"open","Other areas"},{"gates","Has requirements"}}) do
        local key,caption=model[1],model[2]
        local tab=button(panel,132,caption,function() panel.mode=key; panel.page=1; refreshJournalPage() end)
        tab.caption=caption
        tab:SetPoint("TOPLEFT",13+(i-1)*138,-51)
        panel.tabs[key]=tab
    end
    panel.rows={}
    for i=1,BOARD_ROWS do
        local row=CreateFrame("Button",nil,panel)
        row:SetSize(620,32); row:SetPoint("TOPLEFT",13,-81-(i-1)*32)
        row.bg=plate(row,{.18,.105,.133,1},"BACKGROUND")
        row.bg:ClearAllPoints()
        row.bg:SetPoint("TOPLEFT",0,0)
        row.bg:SetPoint("BOTTOMRIGHT",0,2)
        row.icon=row:CreateTexture(nil,"ARTWORK")
        row.icon:SetSize(24,24); row.icon:SetPoint("LEFT",5,0)
        row.name=label(row,"GameFontHighlight",36,-3,565); row.name:SetMaxLines(1)
        row.meta=label(row,"GameFontDisableSmall",36,-17,565); row.meta:SetMaxLines(1)
        row:SetScript("OnEnter",function() row.bg:SetColorTexture(.31,.19,.158,1) end)
        row:SetScript("OnLeave",function() row.bg:SetColorTexture(.18,.105,.133,1) end)
        row:SetScript("OnClick",function(self) openFromBoard(self.entry,panel.mode~="finds") end)
        panel.rows[i]=row
    end
    panel.prev=button(panel,73,"Previous",function() panel.page=panel.page-1; refreshJournalPage() end)
    panel.next=button(panel,73,"Next",function() panel.page=panel.page+1; refreshJournalPage() end)
    panel.prev:SetPoint("TOPLEFT",13,-278); panel.next:SetPoint("TOPLEFT",100,-278)
    panel.paging=label(panel,"GameFontDisableSmall",186,-284,60)
    panel.actionHint=label(panel,"GameFontDisableSmall",267,-284,361)
    showBoard=function(mode,force)
        if not force and panel:IsShown() and (panel.mode==mode or mode=="near" and panel.mode~="finds") then
            panel:Hide(); return
        end
        if routePanel then routePanel:Hide() end
        if settings then settings:Hide() end
        frame.search:ClearFocus(); url:ClearFocus()
        panel.mode=mode; panel.page=1; panel:Show()
        refresh()
    end
    local tonight=button(frame,73,"Hunts",function() showBoard("near") end)
    local finds=button(frame,73,"Finds",function() showBoard("finds") end)
    tonight:SetPoint("TOPRIGHT",-218,-45)
    finds:SetPoint("TOPRIGHT",-137,-45)
    tonight:SetFrameLevel(frame:GetFrameLevel()+3); finds:SetFrameLevel(frame:GetFrameLevel()+3)
    panel:Hide()
end

refreshRouteControls=function(node)
    local e=node.entry
    if not e or e.archive then
        node.togglePin:Hide(); node.addAttempt:Hide(); node.undoAttempt:Hide()
        node.attemptState:Hide(); node.attemptMode:Hide(); node.statusBand:Hide(); return
    end
    local pinned=db.hunt[e.id]==true
    local x=node.point and 99 or 11
    node.togglePin:ClearAllPoints()
    node.togglePin:SetPoint("TOPLEFT",x,-258)
    node.togglePin:SetText(pinned and "Unpin hunt" or "Pin hunt")
    node.togglePin:Show()
    if not log.trackable(e) then
        node.addAttempt:Hide(); node.undoAttempt:Hide(); node.attemptState:Hide(); node.attemptMode:Hide(); node.statusBand:Hide()
        return
    end
    local auto,manual=log.attempts(db,e.id)
    node.undoAttempt:ClearAllPoints(); node.undoAttempt:SetPoint("TOPLEFT",x+79,-258)
    node.addAttempt:ClearAllPoints(); node.addAttempt:SetPoint("TOPLEFT",x+166,-258)
    node.undoAttempt:SetEnabled(manual>0)
    node.attemptState:SetText(auto.." confirmed  ·  "..manual.." manual")
    node.attemptMode:SetText(log.attemptMode(db,e))
    node.addAttempt:Show(); node.undoAttempt:Show(); node.statusBand:Show(); node.attemptState:Show(); node.attemptMode:Show()
end

openRoute=function(e,returnToBoard)
    frame.search:ClearFocus(); url:ClearFocus()
    remember(e)
    local node=routePanel
    if not node then
        node=CreateFrame("Frame","ForeverFieldLogHuntPane",frame)
        routePanel=node
        node:SetSize(349,308)
        node:SetFrameLevel(frame:GetFrameLevel()+18)
        node:SetPoint("TOPLEFT",frame,"TOPLEFT",318,-119)
        node:EnableMouse(true)
        plate(node,{.64,.43,.23,1},"BACKGROUND")
        local bg=plate(node,{.11,.063,.085,1},"BORDER")
        bg:ClearAllPoints(); bg:SetPoint("TOPLEFT",1,-1); bg:SetPoint("BOTTOMRIGHT",-1,1)
        node.title=label(node,"GameFontNormalLarge",11,-14,225)
        node.title:SetTextColor(unpack(GOLD))
        node.title:SetMaxLines(2)
        local body=CreateFrame("ScrollFrame",nil,node)
        node.body=body
        body:SetSize(321,132); body:SetPoint("TOPLEFT",11,-58)
        local content=CreateFrame("Frame",nil,body)
        node.bodyContent=content
        content:SetSize(321,132); body:SetScrollChild(content)
        node.details=label(content,"GameFontHighlight",0,0,317)
        node.details:SetWordWrap(true)
        local scrollHint=label(node,"GameFontDisableSmall",11,-194,321)
        node.scrollHint=scrollHint
        scrollHint:SetText("Scroll for more details")
        body:EnableMouseWheel(true)
        local function wheel(_,delta)
            local here=body:GetVerticalScroll() or 0
            body:SetVerticalScroll(bound(here-delta*29,0,node.maxScroll or 0))
        end
        body:SetScript("OnMouseWheel",wheel)
        node:EnableMouseWheel(true)
        node:SetScript("OnMouseWheel",wheel)
        local function back()
            local restore=node.returnToBoard
            node:Hide()
            if restore and journalPage then journalPage:Show(); refreshJournalPage() end
        end
        node.goBack=back
        node.pinStatus=label(node,"GameFontHighlightSmall",11,-234,319)
        node.pinStatus:SetTextColor(unpack(GOLD))
        local edit=CreateFrame("EditBox",nil,node)
        node.coordinates=edit
        edit:SetFontObject(GameFontHighlightSmall)
        edit:SetAutoFocus(false); edit:SetSize(321,21)
        edit:SetTextInsets(6,6,0,0); edit:SetPoint("TOPLEFT",11,-207)
        plate(edit,{.19,.115,.12,1},"BACKGROUND")
        edit:SetScript("OnEditFocusGained",function(self) self:HighlightText() end)
        edit:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
        edit:SetScript("OnEnterPressed",function(self) self:ClearFocus() end)
        edit:SetScript("OnTextChanged",function(self,userInput)
            if userInput then self:SetText(node.copyText or "") end
        end)
        node.map=button(node,82,"Set waypoint",function()
            local placed=log.setPin(node.point)
            node.pinStatus:SetText(placed and "Waypoint set on your world map." or "Waypoint unavailable here. Copy the coordinates above.")
        end)
        node.map:SetPoint("TOPLEFT",11,-258)
        node.togglePin=button(node,73,"Pin hunt",function() togglePin(node.entry) end)
        node.undoAttempt=button(node,81,"Undo manual",function() changeAttempt(node.entry,-1) end)
        node.addAttempt=button(node,75,"Log attempt",function() changeAttempt(node.entry,1) end)
        node.statusBand=node:CreateTexture(nil,"ARTWORK")
        node.statusBand:SetPoint("TOPLEFT",node,"TOPLEFT",9,-282)
        node.statusBand:SetSize(331,24)
        node.statusBand:SetColorTexture(.19,.113,.124,1)
        node.attemptState=label(node,"GameFontHighlightSmall",14,-283,304)
        node.attemptState:SetTextColor(unpack(INK))
        node.attemptMode=label(node,"GameFontHighlightSmall",14,-294,304)
        node.attemptMode:SetTextColor(unpack(GOLD))
        local back=button(node,96,"Back",function() node.goBack() end)
        node.back=back
        back:SetPoint("TOPRIGHT",-10,-9)
        node:SetScript("OnHide",function() edit:ClearFocus(); node.returnToBoard=nil end)
    end
    local mode=factionView()
    local route=activeRoute(e,mode)
    local detail=log.hunts[e.id]
    local status=log.eventStatus(detail and detail.event)
    local point=log.findPoint(e,mode,zone())
    node.point=not e.archive and point or nil
    node.entry=e
    node.returnToBoard=returnToBoard
    node.back:SetText(returnToBoard and "Back to Hunts" or "Back")
    node.fromEntry=frame.entry and frame.entry.id
    node.title:SetText(e.name)
    local title=e.archive and "Reference only" or "Next step"
    local text="|cffffc766"..title.."|r\n" .. (detail and (detail.next or detail.requirement) or route.where)
    if detail and detail.next and detail.requirement then text=text .. "\n\n" .. detail.requirement end
    if detail and detail.alternative then text=text .. "\n\n" .. detail.alternative
    elseif detail and route.where~=detail.requirement and route.where~=detail.next then text=text .. "\n\n" .. route.where end
    if not (detail and detail.alternative) and e.note and e.note~="" and
        not e.note:find("^Listed for Forever") and e.note~=route.where then
        text=text.."\n\n"..e.note
    end
    if status then text=text .. "\n\n|cffffc766" .. status .. "|r" end
    node:Show()
    node.details:SetText(text)
    local height=node.details:GetStringHeight()
    if not finite(height) then height=132 end
    node.maxScroll=math.max(0,math.ceil(height)-130)
    node.bodyContent:SetHeight(math.max(132,math.ceil(height)+2))
    node.body:SetVerticalScroll(0)
    if node.maxScroll>0 then node.scrollHint:Show() else node.scrollHint:Hide() end
    if node.point then
        node.copyText=string.format("%s %.1f, %.1f",point.zone,point.x,point.y)
        node.coordinates:SetText(node.copyText); node.coordinates:SetCursorPosition(0)
        node.coordinates:Show(); node.map:Show()
        node.pinStatus:SetText(point.label)
    else
        node.copyText=route.zone
        node.coordinates:Hide(); node.map:Hide()
        node.pinStatus:SetText(e.archive and "" or "No verified coordinate for this route.")
    end
    refreshRouteControls(node)
end

local toast, toastSerial
notifyUnlock=function(unlocks,count,total)
    if not toast then
        toast=CreateFrame("Frame",nil,UIParent)
        toast:SetFrameStrata("HIGH")
        toast:SetSize(318,65)
        toast:SetPoint("TOP",UIParent,"TOP",0,-116)
        plate(toast,{.75,.49,.22,1},"BACKGROUND")
        local bg=plate(toast,{.13,.069,.095,.99},"BORDER")
        bg:ClearAllPoints(); bg:SetPoint("TOPLEFT",2,-2); bg:SetPoint("BOTTOMRIGHT",-2,2)
        toast.icon=toast:CreateTexture(nil,"ARTWORK")
        toast.icon:SetPoint("TOPLEFT",10,-11); toast.icon:SetSize(42,42)
        toast.title=label(toast,"GameFontNormal",61,-10,246)
        toast.title:SetTextColor(unpack(GOLD))
        toast.name=label(toast,"GameFontHighlight",61,-30,248)
        toast:SetScript("OnHide",function() reveal=nil end)
        local dismiss=button(toast,18,"X",function() toast:Hide(); if frame and frame:IsShown() then refresh() end end)
        dismiss:SetPoint("TOPRIGHT",-4,-4)
    end
    toast.icon:SetTexture(iconFor(unlocks[1]))
    toast.title:SetText("Collection logged  ·  " .. count .. "/" .. total)
    toast.name:SetText(unlocks[1].name .. (#unlocks>1 and (" +" .. (#unlocks-1)) or ""))
    toast:Show()
    toastSerial=(toastSerial or 0)+1
    local key=toastSerial
    if C_Timer and C_Timer.After then
        C_Timer.After(4.5,function()
            if key==toastSerial then toast:Hide(); if frame and frame:IsShown() then refresh() end end
        end)
    end
end

SLASH_FOREVERFIELDLOG1="/ffl"
SLASH_FOREVERFIELDLOG2="/fieldlog"
openLog=function(message)
    if not db then init() end
    if not frame then build() end
    if message=="__nearby" then
        frame:Show()
        showBoard("near",true)
    elseif string.lower(message or ""):match("^%s*here%s*$") then
        if journalPage then journalPage:Hide() end
        if settings then settings:Hide() end
        if routePanel then routePanel:Hide() end
        frame.search:ClearFocus(); url:ClearFocus()
        archiveReturn=nil
        category, view, near, page, localMode = "All", "Missing", true, 1, true
        frame.search:SetText("")
        frame:Show(); refresh()
    elseif frame:IsShown() then frame:Hide()
    else
        if not frame.entry and not near and view=="All" and query=="" then pendingResume=savedHunt() end
        frame:Show()
    end
end
SlashCmdList.FOREVERFIELDLOG=openLog

local function makeMinimap()
    if not Minimap or minimapButton then return end
    local b=CreateFrame("Button","ForeverFieldLogMinimap",Minimap)
    minimapButton=b
    b:SetFrameStrata("MEDIUM"); b:SetFrameLevel(Minimap:GetFrameLevel()+10)
    b:SetSize(29,29)
    b:RegisterForClicks("LeftButtonUp","RightButtonUp")
    b:RegisterForDrag("LeftButton")
    local border=plate(b,{.77,.52,.27,1},"BACKGROUND")
    local icon=b:CreateTexture(nil,"ARTWORK")
    icon:SetPoint("TOPLEFT",2,-2); icon:SetPoint("BOTTOMRIGHT",-2,2)
    icon:SetTexture(ART.."lantern")
    placeMinimap=function()
        local a=type(db.minimapAngle)=="number" and db.minimapAngle==db.minimapAngle and math.abs(db.minimapAngle)<10 and db.minimapAngle or 2.2
        local width=Minimap:GetWidth()
        local radius=((finite(width) and width>0) and width or 140)/2+4
        b:ClearAllPoints()
        b:SetPoint("CENTER",Minimap,"CENTER",math.cos(a)*radius,math.sin(a)*radius)
    end
    b:SetScript("OnClick",function(_, mouse) openLog(mouse=="RightButton" and "__nearby" or "") end)
    b:SetScript("OnEnter",function(self)
        if not GameTooltip then return end
        GameTooltip:SetOwner(self,"ANCHOR_LEFT"); GameTooltip:SetText("Forever Field Log")
        GameTooltip:AddLine("Left click: Open journal",1,1,1)
        GameTooltip:AddLine("Right click: Hunts — Nearby",1,1,1)
        GameTooltip:AddLine("Drag to move",.8,.7,.6); GameTooltip:Show()
    end)
    b:SetScript("OnLeave",function() if GameTooltip then GameTooltip:Hide() end end)
    b:SetScript("OnDragStart",function(self)
        self:SetScript("OnUpdate",function()
            local cx,cy=Minimap:GetCenter()
            if not finite(cx) or not finite(cy) then return end
            local px,py=GetCursorPosition()
            local scale=Minimap:GetEffectiveScale()
            if not finite(px) or not finite(py) or not finite(scale) or scale<=0 then return end
            local dx,dy=px/scale-cx,py/scale-cy
            if dx*dx+dy*dy<4 then return end
            if math.atan2 then db.minimapAngle=math.atan2(dy,dx)
            elseif dx==0 then db.minimapAngle=dy>=0 and math.pi/2 or -math.pi/2
            else db.minimapAngle=math.atan(dy/dx)+(dx<0 and math.pi or 0) end
            placeMinimap()
        end)
    end)
    b:SetScript("OnDragStop",function(self) self:SetScript("OnUpdate",nil) end)
    b:SetScript("OnHide",function(self) self:SetScript("OnUpdate",nil) end)
    placeMinimap()
end

local events=CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("ZONE_CHANGED_NEW_AREA")
events:RegisterEvent("ZONE_CHANGED")
pcall(events.RegisterEvent,events,"TOYS_UPDATED")
pcall(events.RegisterEvent,events,"NEW_TOY_ADDED")
pcall(events.RegisterEvent,events,"COMPANION_LEARNED")
pcall(events.RegisterEvent,events,"PET_JOURNAL_LIST_UPDATE")
do
    local ok,result=pcall(events.RegisterEvent,events,"PARTY_KILL")
    log.killEventAvailable=ok and result~=false
end
pcall(events.RegisterEvent,events,"PLAYER_EQUIPMENT_CHANGED")
pcall(events.RegisterEvent,events,"PLAYER_ENTERING_WORLD")
pcall(events.RegisterEvent,events,"DISPLAY_SIZE_CHANGED")
pcall(events.RegisterEvent,events,"UI_SCALE_CHANGED")
local announcedUntil=0
local function nowSeconds()
    return type(GetTime)=="function" and GetTime() or 0
end
events:SetScript("OnEvent",function(_,event,name,victim)
    if event=="ADDON_LOADED" then
        if name==addon then init() end
    elseif event=="PLAYER_LOGIN" then
        if not db then init() end
        makeMinimap()
        scanFishingLine()
        local function seed() journalDirty=true; if not observedReady then reconcileLearned(false) end end
        if C_Timer and C_Timer.After then C_Timer.After(3,seed) else seed() end
    elseif event=="PLAYER_EQUIPMENT_CHANGED" or event=="PLAYER_ENTERING_WORLD" then
        if not db then return end
        scanFishingLine()
    elseif event=="DISPLAY_SIZE_CHANGED" or event=="UI_SCALE_CHANGED" then
        if frame then stopJournalDrag(false); layout() end
        if placeMinimap then placeMinimap() end
    elseif event=="PARTY_KILL" then
        local id=log.recordKill(db,name,victim)
        if not id then return end
    elseif event=="COMPANION_LEARNED" then
        journalDirty=true
        announcedUntil=nowSeconds()+5
        reconcileLearned(true,"Pet")
    elseif event=="PET_JOURNAL_LIST_UPDATE" then
        journalDirty=true
        local untilTime=announcedUntil
        if untilTime>0 and nowSeconds()<=untilTime then reconcileLearned(true,"Pet")
        else reconcileLearned(false,"Pet") end
    elseif event=="NEW_TOY_ADDED" or event=="TOYS_UPDATED" then
        local id=(type(name)=="number" and name>0) and name or nil
        reconcileLearned(id~=nil or event=="NEW_TOY_ADDED","Toy",id)
    end
    if frame and frame:IsShown() then refresh() end
end)
