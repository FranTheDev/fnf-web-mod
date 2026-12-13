function onCreatePost()
    -- Crea automáticamente un rectángulo negro para cubrir la pantalla sin requerir imágenes externas
    makeLuaSprite('BlackFlash', '', -700, -400)
    makeGraphic('BlackFlash', 3000, 2000, '000000')
    setObjectCamera('BlackFlash', 'other') -- 'other' pone el negro por encima de la interfaz y notas
    setProperty('BlackFlash.alpha', 0)
    setProperty('BlackFlash.visible', false)
    addLuaSprite('BlackFlash', true)
end

function onEvent(name, value1, value2)
    if name == 'BlackOut' then
        local duration = tonumber(value2)
        if duration == nil or duration <= 0 then
            duration = 0.01 
        end

        if value1 == 'true' or value1 == '1' then
            setProperty('BlackFlash.visible', true)
            doTweenAlpha('blackFlashFadeIn', 'BlackFlash', 1, duration, 'linear')
        elseif value1 == 'false' or value1 == '0' then
            doTweenAlpha('blackFlashFadeOut', 'BlackFlash', 0, duration, 'linear')
        end
    end
end

function onTweenCompleted(tag)
    if tag == 'blackFlashFadeOut' then
        setProperty('BlackFlash.visible', false)
    end
end
