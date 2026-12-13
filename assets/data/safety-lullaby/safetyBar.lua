function RGB(rbg)
return string.format('%.2x%.2x%.2x',rbg[1],rbg[2],rbg[3])
end
function onCreatePost()
makeLuaSprite('hbb','game/hb/hypnobar',346,getProperty('healthBar.y'))
setProperty('hbb.color',getColorFromHex(RGB(getProperty('boyfriend.healthColorArray'))))
setObjectCamera('hbb','camHUD')
addLuaSprite('hbb')

makeLuaSprite('hba','game/hb/hypnobar',346,getProperty('healthBar.y'))
setProperty('hba.color',getColorFromHex(RGB(getProperty('dad.healthColorArray'))))
setObjectCamera('hba','camHUD')
addLuaSprite('hba')

makeLuaSprite('hbg','game/hb/hypnobg',335,getProperty('healthBar.y')-18)
setObjectCamera('hbg','camHUD')
addLuaSprite('hbg')
setObjectOrder('iconP1',20)
setObjectOrder('iconP2',30)
end
function onUpdatePost()
setProperty('hba.alpha',getProperty('healthBar.alpha'))
setProperty('hbb.alpha',getProperty('healthBar.alpha'))
setProperty('hba._frame.frame.width',1+(579*(1-getProperty('healthBar.percent')/100)))
setProperty('hbg.alpha',getProperty('healthBar.alpha'))
setProperty('hba.visible',getProperty('healthBar.visible'))
setProperty('hbb.visible',getProperty('healthBar.visible'))
setProperty('hbg.visible',getProperty('healthBar.visible'))
setProperty('healthBar.offset.x',-30000)
setProperty('healthBarBG.offset.x',-30000)
setProperty('healthBar.bg.offset.x',-30000)

setTextString('scoreTxt', string.format('Score: %d / accuracy: %.2f%% / misses: %d', score, rating * 100, misses))
end
