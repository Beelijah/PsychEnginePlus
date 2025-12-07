-- results script by scrambled_egg3 on gamebanana & youtube

local isTesting = true -- press G to make this matter
local cameraOffset = 250
local numberSeperationX = 67 - 2 -- 67
local numberSeperationSmallX = 43
local loopSpeed = 0.045
local loopaX = 78
local loopa = 0

local amountOfNumbersInScore = 1 -- these dont do anything cool
local totalPlayerNotesHit = 0
local shouldSpamNumbers = false
local missesNonSustain = 0
local totalPlayerNotes = 0
local maxPlayerCombo = 0
local hasntSkipped = true
local isInResults = false
local scoreString = '0'
local loopaSmallX = 0
local thingyName = 'test'
local comboCount = 0
local randomT = 1
local sicks = 0
local goods = 0
local bads = 0
local shits = 0 -- we dont need to count misses as theres already a var for that
local fps = 0.0000001

function onCreatePost()
    makeLuaSprite('resultsBG', 'resultsScreenBackgroundColorThingy')
    setObjectCamera('resultsBG', 'hud')
    setProperty('resultsBG.visible', false)
    addLuaSprite('resultsBG', true)

    --for i = 0, getProperty('unspawnNotes.length')-1 do
    --    setPropertyFromGroup('unspawnNotes', i, 'hitHealth', 0)
    --    setPropertyFromGroup('unspawnNotes', i, 'ratingDisabled', true)
    --end
    
    -- ^ was testing this since https://gamebanana.com/questions/95207 needed help

    if difficultyName == 'Easy' then
        makeLuaSprite('difficultyTag', 'resultScreen/diff_easy')
    elseif difficultyName == 'Hard' then
        makeLuaSprite('difficultyTag', 'resultScreen/diff_hard')
    else -- some songs use other difficulties so just default to normal
        makeLuaSprite('difficultyTag', 'resultScreen/diff_normal')
    end
    setProperty('difficultyTag.x', 550)
    setProperty('difficultyTag.y', 60)
    setProperty('difficultyTag.visible', false)
    --setProperty('difficultyTag.y', 115)
    setObjectCamera('difficultyTag', 'hud')
    addLuaSprite('difficultyTag', true)
    

    makeLuaSprite('resultsBar', 'resultScreen/topBarBlack', 0, -150)
    setObjectCamera('resultsBar', 'hud')
    setProperty('resultsBar.visible', false)
    addLuaSprite('resultsBar', true)

    makeLuaSprite('objD', 'resultScreen/topBarBlack', loopSpeed, 0)
    makeLuaSprite('objG', 'resultScreen/topBarBlack', 0, 0)
    makeLuaSprite('objZZ', 'resultScreen/topBarBlack', 0, 0)
    makeLuaSprite('objZX', 'resultScreen/topBarBlack', 0, 0)

    makeAnimatedLuaSprite('speaker', 'resultScreen/soundSystem', -10, -178)
    addAnimationByPrefix('speaker', 'intro', 'sound system', 20, false)
    setObjectCamera('speaker', 'hud')
    setProperty('speaker.visible', false)
    addLuaSprite('speaker', true)

    makeAnimatedLuaSprite('results', 'resultScreen/results', -200, -15)
    addAnimationByPrefix('results', 'intro', 'results', 20, false)
    scaleObject('results', 1, 1.05)
    setObjectCamera('results', 'hud')
    setProperty('results.visible', false)
    addLuaSprite('results', true)

    makeAnimatedLuaSprite('ratings', 'resultScreen/ratingsPopin', -130, 135)
    addAnimationByPrefix('ratings', 'intro', 'Categories', 20, false)
    setObjectCamera('ratings', 'hud')
    setProperty('ratings.visible', false)
    addLuaSprite('ratings', true)

    makeAnimatedLuaSprite('score', 'resultScreen/scorePopin', -173, 516)
    addAnimationByPrefix('score', 'intro', 'tally score', 20, false)
    setObjectCamera('score', 'hud')
    setProperty('score.visible', false)
    addLuaSprite('score', true)

    repeat
        makeAnimatedLuaSprite('scoreNumber' .. loopa, 'resultScreen/score-digital-numbers', loopaX, 611)
        addAnimationByPrefix('scoreNumber' .. loopa, 'DISABLED', 'DISABLED', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'GONE', 'GONE', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'ZERO', 'ZERO DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'ONE', 'ONE DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'TWO', 'TWO DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'THREE', 'THREE DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'FOUR', 'FOUR DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'FIVE', 'FIVE DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'SIX', 'SIX DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'SEVEN', 'SEVEN DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'EIGHT', 'EIGHT DIGITAL', 20, false)
        addAnimationByPrefix('scoreNumber' .. loopa, 'NINE', 'NINE DIGITAL', 20, false)
        setObjectCamera('scoreNumber' .. loopa, 'hud')
        setProperty('scoreNumber' .. loopa .. '.visible', false)
        addLuaSprite('scoreNumber' .. loopa, true)

        loopa = loopa + 1
        loopaX = loopaX + numberSeperationX
    until loopa == 10

    precacheImage('resultScreen/tallieNumber')

    makeLuaSprite('blackCoverHUD', 'blackResultsScreenCover') -- long image name incase mod folder messes with it
    setObjectCamera('blackCoverHUD', 'hud')
    setProperty('blackCoverHUD.alpha', 0)
    addLuaSprite('blackCoverHUD', true)

    runTimer('loopThingyFromResultsScriptFromEggyScrambledThree', loopSpeed)
end

function onUpdate(elapsed)
    fps = elapsed

    if isTesting then
        setHealth(2)
        --debugPrint('                      max combo: ' .. maxPlayerCombo)
        --debugPrint('                      max sicks: ' .. sicks)

        if keyboardJustPressed('G') then
            if hasntSkipped then
                runHaxeCode([[FlxG.sound.music.time = 17950;]])
                runHaxeCode([[resyncVocals();]])

                hasntSkipped = false
            else
                restartSong(true)
            end
        end
    end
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

    if not isSustain then
        --setProperty('combo', getProperty('combo') - 1)

        comboCount = comboCount + 1
        totalPlayerNotesHit = totalPlayerNotesHit + 1
    end

    if comboCount > maxPlayerCombo then
        maxPlayerCombo = comboCount
    end
end

function noteMiss(index, noteData, noteType, isSustain)
    if not isSustain then
        missesNonSustain = missesNonSustain + 1

        comboCount = 0
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'moreStuffFifteenThreeHundred' then
        setProperty('ratings.visible', true)
        setProperty('difficultyTag.visible', true)
        doTweenY('diffTagY', 'difficultyTag', 123, 0.4, 'quartOut')

        playAnim('ratings', 'intro', true)
        runTimer('lksdjfgdks', 0.8)
        runTimer('lksdjfgdxs', 0.4)
    end

    if tag == 'loopThingyFromResultsScriptFromEggyScrambledThree' then
        if shouldSpamNumbers then
            loopa = 9
            repeat
                randomT = getRandomInt(0, 9)

                if randomT == 0 then
                    playAnim('scoreNumber' .. loopa, 'ZERO', true, false, 5)
                elseif randomT == 1 then
                    playAnim('scoreNumber' .. loopa, 'ONE', true, false, 5)
                elseif randomT == 2 then
                    playAnim('scoreNumber' .. loopa, 'TWO', true, false, 5)
                elseif randomT == 3 then
                    playAnim('scoreNumber' .. loopa, 'THREE', true, false, 5)
                elseif randomT == 4 then
                    playAnim('scoreNumber' .. loopa, 'FOUR', true, false, 5)
                elseif randomT == 5 then
                    playAnim('scoreNumber' .. loopa, 'FIVE', true, false, 5)
                elseif randomT == 6 then
                    playAnim('scoreNumber' .. loopa, 'SIX', true, false, 5)
                elseif randomT == 7 then
                    playAnim('scoreNumber' .. loopa, 'SEVEN', true, false, 5)
                elseif randomT == 8 then
                    playAnim('scoreNumber' .. loopa, 'EIGHT', true, false, 5)
                elseif randomT == 9 then
                    playAnim('scoreNumber' .. loopa, 'NINE', true, false, 5)
                end

                loopa = loopa - 1
            until loopa == 9 - amountOfNumbersInScore
        end

        runTimer('loopThingyFromResultsScriptFromEggyScrambledThree', getProperty('objD.x'))

        if isTesting then
            sicks = 9 .. getRandomInt(10, 1000)
            goods = 9 .. getRandomInt(10, 49)
            bads = 9 .. getRandomInt(10, 23)
            shits = 9 .. getRandomInt(1, 9)
        end

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '0' then
                playAnim('totalNotesNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '1' then
                playAnim('totalNotesNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '2' then
                playAnim('totalNotesNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '3' then
                playAnim('totalNotesNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '4' then
                playAnim('totalNotesNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '5' then
                playAnim('totalNotesNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '6' then
                playAnim('totalNotesNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '7' then
                playAnim('totalNotesNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '8' then
                playAnim('totalNotesNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objD.y')), loopaT, loopaT) == '9' then
                playAnim('totalNotesNumber' .. loopa, 'NINE')
            end

            if getProperty('objD.y') == 0 then
                playAnim('totalNotesNumber' .. loopa, 'GONE')
            end

            if getProperty('objD.y') == -1 then
                playAnim('totalNotesNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(totalPlayerNotes)

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '0' then
                playAnim('comboNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '1' then
                playAnim('comboNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '2' then
                playAnim('comboNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '3' then
                playAnim('comboNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '4' then
                playAnim('comboNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '5' then
                playAnim('comboNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '6' then
                playAnim('comboNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '7' then
                playAnim('comboNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '8' then
                playAnim('comboNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objG.y')), loopaT, loopaT) == '9' then
                playAnim('comboNumber' .. loopa, 'NINE')
            end

            if getProperty('objG.y') == 0 then
                playAnim('comboNumber' .. loopa, 'GONE')
            end

            if getProperty('objG.y') == -1 then
                playAnim('comboNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(maxPlayerCombo)

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '0' then
                playAnim('sickNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '1' then
                playAnim('sickNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '2' then
                playAnim('sickNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '3' then
                playAnim('sickNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '4' then
                playAnim('sickNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '5' then
                playAnim('sickNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '6' then
                playAnim('sickNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '7' then
                playAnim('sickNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '8' then
                playAnim('sickNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objG.x')), loopaT, loopaT) == '9' then
                playAnim('sickNumber' .. loopa, 'NINE')
            end

            if getProperty('objG.x') == 0 then
                playAnim('sickNumber' .. loopa, 'GONE')
            end

            if getProperty('objG.x') == -1 then
                playAnim('sickNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(sicks)

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '0' then
                playAnim('goodNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '1' then
                playAnim('goodNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '2' then
                playAnim('goodNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '3' then
                playAnim('goodNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '4' then
                playAnim('goodNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '5' then
                playAnim('goodNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '6' then
                playAnim('goodNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '7' then
                playAnim('goodNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '8' then
                playAnim('goodNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objZZ.x')), loopaT, loopaT) == '9' then
                playAnim('goodNumber' .. loopa, 'NINE')
            end

            if getProperty('objZZ.x') == 0 then
                playAnim('goodNumber' .. loopa, 'GONE')
            end

            if getProperty('objZZ.x') == -1 then
                playAnim('goodNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(goods)

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '0' then
                playAnim('badNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '1' then
                playAnim('badNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '2' then
                playAnim('badNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '3' then
                playAnim('badNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '4' then
                playAnim('badNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '5' then
                playAnim('badNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '6' then
                playAnim('badNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '7' then
                playAnim('badNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '8' then
                playAnim('badNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objZZ.y')), loopaT, loopaT) == '9' then
                playAnim('badNumber' .. loopa, 'NINE')
            end

            if getProperty('objZZ.y') == 0 then
                playAnim('badNumber' .. loopa, 'GONE')
            end

            if getProperty('objZZ.y') == -1 then
                playAnim('badNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(bads)

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '0' then
                playAnim('shitNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '1' then
                playAnim('shitNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '2' then
                playAnim('shitNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '3' then
                playAnim('shitNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '4' then
                playAnim('shitNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '5' then
                playAnim('shitNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '6' then
                playAnim('shitNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '7' then
                playAnim('shitNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '8' then
                playAnim('shitNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objZX.x')), loopaT, loopaT) == '9' then
                playAnim('shitNumber' .. loopa, 'NINE')
            end

            if getProperty('objZX.x') == 0 then
                playAnim('shitNumber' .. loopa, 'GONE')
            end

            if getProperty('objZX.x') == -1 then
                playAnim('shitNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(shits)

        loopa = 0
        loopaT = 1
        repeat
            if string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '0' then
                playAnim('missNumber' .. loopa, 'ZERO')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '1' then
                playAnim('missNumber' .. loopa, 'ONE')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '2' then
                playAnim('missNumber' .. loopa, 'TWO')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '3' then
                playAnim('missNumber' .. loopa, 'THREE')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '4' then
                playAnim('missNumber' .. loopa, 'FOUR')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '5' then
                playAnim('missNumber' .. loopa, 'FIVE')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '6' then
                playAnim('missNumber' .. loopa, 'SIX')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '7' then
                playAnim('missNumber' .. loopa, 'SEVEN')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '8' then
                playAnim('missNumber' .. loopa, 'EIGHT')
            elseif string.sub(tostring(getProperty('objZX.y')), loopaT, loopaT) == '9' then
                playAnim('missNumber' .. loopa, 'NINE')
            end

            if getProperty('objZX.y') == 0 then
                playAnim('missNumber' .. loopa, 'GONE')
            end

            if getProperty('objZX.y') == -1 then
                playAnim('missNumber' .. loopa, 'ZERO')
            end

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == string.len(missesNonSustain)
    end


    if tag == 'lksdjfgdks' then
        setProperty('score.visible', true)
        playAnim('score', 'intro', true)

        runTimer('lksdjfgdksf', 0.8)

        loopa = 0
        repeat
            setProperty('scoreNumber' .. loopa .. '.visible', true)

            loopa = loopa + 1
        until loopa == 10

        loopa = 9
        repeat
            playAnim('scoreNumber' .. loopa, 'GONE')

            loopa = loopa - 1
        until loopa == 9 - amountOfNumbersInScore

        --[[
            string.sub(scoreString, 1, 1)

            2nd option is the one you wanna get
            3rd option is 2nd option + 1
        ]]
    end

    if tag == 'lksdjfgdksf' then
        shouldSpamNumbers = true

        doTweenX('sldkfjsldkfjslidkfjXwoietjh', 'objD', 0.5, 2.5, 'quartIn')
    end

    --[[
        totalNotesTween = 0
        maxComboTween = 0
        SickTween = 0
        GoodTween = 0
        BadTween = 0
        ShitTween = 0
        MissTween = 0
    ]]

    if tag == 'lksdjfgdxs' then
        if totalPlayerNotes == 0 then
            setProperty('objD.y', -1)
        else
            doTweenY('sdofijgheixzogieiuw', 'objD', totalPlayerNotes, 0.5)
        end

        runTimer('lksdjfgdxsy', 0.2)
    end

    if tag == 'lksdjfgdxsy' then
        if maxPlayerCombo == 0 then
            setProperty('objG.y', -1)
        else
            doTweenY('sdofijgheixzogieiuww', 'objG', maxPlayerCombo, 0.5)
        end

        runTimer('fgdfiu', 0.2)
    end

    if tag == 'fgdfiu' then
        if sicks == 0 then
            setProperty('objG.x', -1)
        else
            doTweenX('sdofijgheixzogifdeiuww', 'objG', sicks, 0.5)
        end

        runTimer('fgdfiugh', 0.2)
    end

    if tag == 'fgdfiugh' then
        if goods == 0 then
            setProperty('objZZ.x', -1)
        else
            doTweenX('sdofijgheixzogifdeiuww', 'objZZ', goods, 0.5)
        end

        runTimer('fgdfiugxh', 0.2)
    end

    if tag == 'fgdfiugxh' then
        if bads == 0 then
            setProperty('objZZ.y', -1)
        else
            doTweenY('sdofijgheixzogifdeiuww', 'objZZ', bads, 0.5)
        end

        runTimer('fgdfiugxrh', 0.2)
    end

    if tag == 'fgdfiugxrh' then
        if shits == 0 then
            setProperty('objZX.x', -1)
        else
            doTweenX('sdofijgheixzogifdeiuww', 'objZX', shits, 0.5)
        end

        runTimer('fgdfiugxrxh', 0.2)
    end

    if tag == 'fgdfiugxrxh' then
        if shits == 0 then
            setProperty('objZX.y', -1)
        else
            doTweenY('sdofijgheixzogifdeiuww', 'objZX', missesNonSustain, 0.5)
        end
    end
end

function onTweenCompleted(tag, vars)
    if tag == 'sldkfjsldkfjslidkfjXwoietjh' then
        shouldSpamNumbers = false

        if isTesting then
            sicks = 9 .. getRandomInt(10, 99)
            goods = 9 .. getRandomInt(10, 99)
            bads = 9 .. getRandomInt(10, 99)
            shits = 9 .. getRandomInt(10, 99)
        end

        loopa = 10 - amountOfNumbersInScore
        if score < 0 then
            loopaT = 2
        else
            loopaT = 1
        end
        repeat
            if string.sub(scoreString, loopaT, loopaT) == '0' then
                playAnim('scoreNumber' .. loopa, 'ZERO', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '1' then
                playAnim('scoreNumber' .. loopa, 'ONE', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '2' then
                playAnim('scoreNumber' .. loopa, 'TWO', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '3' then
                playAnim('scoreNumber' .. loopa, 'THREE', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '4' then
                playAnim('scoreNumber' .. loopa, 'FOUR', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '5' then
                playAnim('scoreNumber' .. loopa, 'FIVE', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '6' then
                playAnim('scoreNumber' .. loopa, 'SIX', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '7' then
                playAnim('scoreNumber' .. loopa, 'SEVEN', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '8' then
                playAnim('scoreNumber' .. loopa, 'EIGHT', true)
            elseif string.sub(scoreString, loopaT, loopaT) == '9' then
                playAnim('scoreNumber' .. loopa, 'NINE', true)
            end

            --debugPrint(string.sub(scoreString, loopaT, loopaT))

            loopa = loopa + 1
            loopaT = loopaT + 1
        until loopa == 10
    end

    if tag == 'blackCoverAlphaTween' then
        setProperty('results.visible', true)
        setProperty('speaker.visible', true)
        setProperty('resultsBar.visible', true)
        setProperty('resultsBG.visible', true)

        totalPlayerNotes = totalPlayerNotesHit + missesNonSustain

        nameThingy = 'totalNotes'
        loopa = 0
        loopaSmallX = 370
        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 150)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(totalPlayerNotes)

        nameThingy = 'combo'
        loopa = 0
        loopaSmallX = 370
        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 200)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(maxPlayerCombo)

        nameThingy = 'sick'
        loopa = 0
        loopaSmallX = 235
        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 280)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            doTweenColor(nameThingy .. 'NumTween' .. loopa, nameThingy .. 'Number' .. loopa, '89e4a0', fps)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(sicks)

        nameThingy = 'good'
        loopa = 0
        loopaSmallX = 210
        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 335)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            doTweenColor(nameThingy .. 'NumTween' .. loopa, nameThingy .. 'Number' .. loopa, '88c9e3', fps)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(goods)

        nameThingy = 'bad'
        loopa = 0
        loopaSmallX = 190
        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 390)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            doTweenColor(nameThingy .. 'NumTween' .. loopa, nameThingy .. 'Number' .. loopa, 'e6d086', fps)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(goods)

        nameThingy = 'shit'
        loopa = 0
        loopaSmallX = 220

        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 445)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            doTweenColor(nameThingy .. 'NumTween' .. loopa, nameThingy .. 'Number' .. loopa, 'ea8d8c', fps)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(shits)

        nameThingy = 'miss'
        loopa = 0
        loopaSmallX = 265

        repeat
            makeAnimatedLuaSprite(nameThingy .. 'Number' .. loopa, 'resultScreen/tallieNumber', loopaSmallX, 500)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ZERO', '0', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'ONE', '1', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'TWO', '2', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'THREE', '3', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FOUR', '4', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'FIVE', '5', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SIX', '6', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'SEVEN', '7', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'EIGHT', '8', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'NINE', '9', 999, false)
            addAnimationByPrefix(nameThingy .. 'Number' .. loopa, 'GONE', 'hidden', 999, false)
            doTweenColor(nameThingy .. 'NumTween' .. loopa, nameThingy .. 'Number' .. loopa, 'c68be8', fps)
            playAnim(nameThingy .. 'Number' .. loopa, 'GONE', true)
            setObjectCamera(nameThingy .. 'Number' .. loopa, 'hud')
            addLuaSprite(nameThingy .. 'Number' .. loopa, true)

            loopa = loopa + 1
            loopaSmallX = loopaSmallX + numberSeperationSmallX
        until loopa == string.len(missesNonSustain)

        --debugPrint(maxPlayerCombo)

        playAnim('speaker', 'intro', true)
        playAnim('results', 'intro', true)

        runTimer('moreStuffFifteenThreeHundred', 0.85)
        doTweenY('barCoverYTween', 'resultsBar', 0, 0.75, 'quartOut')
        doTweenAlpha('blackCoverAlphaTween2', 'blackCoverHUD', 0, 0.75, 'quartOut')
        doTweenZoom('hudZoomThingyFunHahaSuperDuperCoolKidFifteen', 'hud', 1, fps)
    end
end

function transitionOut()
    doTweenAlpha('blackCoverAlphaTween', 'blackCoverHUD', 1, 1, 'quartOut')
    setCameraFollowPoint(getCameraFollowX() - cameraOffset, getCameraFollowY() - cameraOffset)

    if score < 0 then
        amountOfNumbersInScore = string.len(score) - 1
    else
        amountOfNumbersInScore = string.len(score)
    end

    scoreString = tostring(score)
end




-- these functions are rarely edited

function onStartCountdown()
    print('results script by scrambled_egg3 on gamebanana & youtube')
end

function onCreate()
    if isTesting then
        setProperty('skipCountdown', true)
    end
end

function onGameOver()
    if isTesting or ifIsInResults then
        return Function_Stop;
    end
end

function onEndSong()
    transitionOut()

    return Function_Stop;
end
