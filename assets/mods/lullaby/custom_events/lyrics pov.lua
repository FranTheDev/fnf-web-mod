function onEvent(name, value1, value2)
    if name == 'lyrics pov' then
        local duration = 3 

        removeLuaText('povLyricsText', true)

        makeLuaText('povLyricsText', value1, 1280, 0, 620)

        setTextFont('povLyricsText', 'Hypnosis.ttf')
        setTextSize('povLyricsText', 55)
        setTextAlignment('povLyricsText', 'center')

        -- Lógica simplificada para Value 2
        local textColor = 'FFFFFF' -- Blanco por defecto si está vacío
        local colorInput = string.lower(value2)
        
        if colorInput == 'r' then
            textColor = 'FF0000' -- Rojo
        elseif colorInput == 'b' then
            textColor = 'FFFFFF' -- Blanco
        elseif colorInput ~= '' then
            -- Por si acaso quieres poner un código hexadecimal directo
            textColor = value2 
        end

        setTextColor('povLyricsText', textColor)

        addLuaText('povLyricsText')
        setObjectCamera('povLyricsText', 'other')

        setObjectAlpha('povLyricsText', 0)
        doTweenAlpha('povFadeIn', 'povLyricsText', 1, 0.2, 'linear')

        runTimer('povDuration', duration - 0.2)
        
        -- Inicia el temblor de las letras
        runTimer('povShake', 0.05, math.floor((duration - 0.2) / 0.05))
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'povDuration' then
        doTweenAlpha('povFadeOut', 'povLyricsText', 0, 0.2, 'linear')
    elseif tag == 'povShake' then
        -- Desplaza ligeramente la posición en X e Y de forma aleatoria para simular el temblor
        local randomX = math.random(-3, 3)
        local randomY = math.random(-3, 3)
        setProperty('povLyricsText.offset.x', randomX)
        setProperty('povLyricsText.offset.y', randomY)
    end
end

function onTweenCompleted(tag)
    if tag == 'povFadeOut' then
        removeLuaText('povLyricsText', true)
    end
end
