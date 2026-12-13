function onCreatePost()
packGR = version >= '0.7' and 'substates.' or ''
setPropertyFromClass(packGR..'GameOverSubstate','characterName','gfhypnoscared')
end
function onGameOverStart()
timerFix = false
setProperty('boyfriend.x',getProperty('boyfriend.positionArray[0]')+((getProperty('boyfriend.width')/getProperty('boyfriend.scale.x'))*(getProperty('boyfriend.scale.x')-1))/2)
setProperty('boyfriend.y',getProperty('boyfriend.positionArray[1]')+((getProperty('boyfriend.height')/getProperty('boyfriend.scale.y'))*(getProperty('boyfriend.scale.y')-1))/2)
makeLuaSprite('fixCam','',175,-45)
makeGraphic('fixCam',1,1,'000000')
setProperty('fixCam.scale.x',2.19)
addLuaSprite('fixCam',false)

makeAnimatedLuaSprite('bg','Stages/alley/bg',-109.2,-217)
addAnimationByPrefix('bg','bg','bg',24,true)
scaleObject('bg',2.74,2.74)
addLuaSprite('bg',false)

makeLuaSprite('MoonGlow','Stages/alley/MoonGlow',125,-75)
scaleObject('MoonGlow',1.37,1.37)
addLuaSprite('MoonGlow',true)

makeAnimatedLuaSprite('fg','Stages/alley/fg',-315,-212)
addAnimationByPrefix('fg','fg','fg',24,true)
scaleObject('fg',2.74,2.74)
addLuaSprite('fg',true)

makeAnimatedLuaSprite('hypno_hand','Stages/alley/hypno_hand',71.5,98)
addAnimationByPrefix('hypno_hand','loop','hypno_hand_loop',24,true)
addAnimationByPrefix('hypno_hand','close','hypno_hand_close',24,false)
addAnimationByPrefix('hypno_hand','l0op','hypno_hand_loop',24,true)
scaleObject('hypno_hand',2.74,2.74)
addLuaSprite('hypno_hand',true)

makeLuaSprite('Overlay','Stages/alley/Overlay')
scaleObject('Overlay',2.74,2.74)
addLuaSprite('Overlay',true)
runTimer('normalCamera',1)
end
function onGameOverConfirm(retry)
timerFix = true
cancelTween('cmx',true)
cancelTween('cmy',true)
cancelTween('cmz',true)
cancelTimer('normalCamera',true)
if retry == false then
setProperty('fixCam.scale.x',1)
setProperty('fixCam.x',0)
setProperty('fixCam.y',0)
else
playAnim('hypno_hand','close',true)
doTweenX('cmxs','fixCam',175,2)
doTweenY('cmys','fixCam',-45,2)
doTweenX('cmze','fixCam.scale',2.19,2)
end
end
function onTimerCompleted(tag)
if tag == 'normalCamera' and not timerFix then
doTweenX('cmx','fixCam',0,0.25)
doTweenY('cmy','fixCam',0,0.25)
doTweenX('cmz','fixCam.scale',1,0.25)
end
end
function onUpdatePost(elapsed)
if inGameOver then
runHaxeCode('FlxG.camera.snapToTarget()')
setPropertyFromClass('flixel.FlxG','camera.scroll.x',getProperty('fixCam.x'))
setPropertyFromClass('flixel.FlxG','camera.scroll.y',getProperty('fixCam.y'))
setPropertyFromClass('flixel.FlxG','camera.zoom',getProperty('fixCam.scale.x'))
end
end