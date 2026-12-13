function onEvent(name, value1, value2)
    if name == 'lyrics pov' then
        local duration = tonumber(value2)
        if duration == nil or duration <= 0 then
            duration = 3 
        end

        removeLuaText('povLyricsText', true)

        makeLuaText('povLyricsText', value1, 1280, 0, 620)

        setTextFont('povLyricsText', 'Hypnosis.ttf')
        setTextSize('povLyricsText', 55)
        setTextAlignment('povLyricsText', 'center')
        setTextColor('povLyricsText', 'FFFFFF')

        addLuaText('povLyricsText')
        setObjectCamera('povLyricsText', 'other')

        setObjectAlpha('povLyricsText', 0)
        doTweenAlpha('povFadeIn', 'povLyricsText', 1, 0.2, 'linear')

        runTimer('povDuration', duration - 0.2)
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'povDuration' then
        doTweenAlpha('povFadeOut', 'povLyricsText', 0, 0.2, 'linear')
    end
end

function onTweenCompleted(tag)
    if tag == 'povFadeOut' then
        removeLuaText('povLyricsText', true)
    end
end
