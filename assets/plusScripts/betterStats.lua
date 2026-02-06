-- Score: 0 | Misses: 0 | Rating: ?

local sicks = 0
local goods = 0
local bads = 0
local shits = 0

function onUpdateScore(miss)
    local roundedrating = math.floor(rating * 10000 + 0.5) / 100 .. '%'

    if roundedrating == '0%' then
        roundedrating = '?'
    end

    if isBetterStatsScore then
        runHaxeCode("scoreTxt.text = 'Score: " .. score .. " | Misses: ".. misses .." | Rating: ".. roundedrating .."';")
    else
        runHaxeCode("scoreTxt.text = 'Misses: ".. misses .." | Rating: ".. roundedrating .."';")
    end

    setTextString('betterStatsText', 'Sicks: '.. sicks .. '\nGoods: '.. goods .. '\nBads: '.. bads .. '\nShits: '.. shits .. '\n\nMisses: '.. misses .. '')
end

function goodNoteHit(index, noteData, noteType, isSustain)
    if getPropertyFromGroup('notes', index, 'rating') == 'sick' then
        sicks = sicks + 1
    elseif getPropertyFromGroup('notes', index, 'rating') == 'good' then
        goods = goods + 1
    elseif getPropertyFromGroup('notes', index, 'rating') == 'bad' then
        bads = bads + 1
    elseif getPropertyFromGroup('notes', index, 'rating') == 'shit' then
        shits = shits + 1
    end
end

function onCreatePost()
    if isBetterStatsNotes then
        makeLuaText('betterStatsText', 'Sicks: 0\nGoods: 0\nBads: 0\nShits: 0\n\nMisses: 0', 1280, 20)
        setTextSize('betterStatsText', betterStatsSize)
        setTextAlignment('betterStatsText', 'left')
        screenCenter('betterStatsText', 'y')
        setObjectCamera('betterStatsText', 'hud')
        addLuaText('betterStatsText')
    end
end