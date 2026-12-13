local timeTween,coldown,dodge,starM,ttween,idSing,deadStar,mhc,missesM = 1.25,0.2,false,true,'sineIn',1,false,false,0
local loopTwo,loopOne,hypnoAnims,loopEvent,moreA = true,true,false,true,0
local posX = {1150,940,1138,1041,1190, 1350,940,1330,1300,1560,--[[alt]] 1145,1270,1165,1175,1120--[[finale]]}
local posY = {820,780,860,712,866, 840,730,1070,570,880,--[[alt]] 685,782,685,669,680--[[finale]]}
local offsetX = {-111,-90,-111,-127,-123, -111,-13,-124,-85,-165,--[[alt]] -2,0,0,-3,0--[[finale]]}
local offsetY = {-98,-96,-99,-72,-94, -98,-95,-100,-21,-101,--[[alt]] -1,0,-4,0,0--[[finale]]}
function onCreate()
makeAnimatedLuaSprite('penduIntro','game/mechanics/hypno/pendulum',580,-54)
addAnimationByPrefix('penduIntro','idle','intro0000',24,false)
addAnimationByPrefix('penduIntro','intro','intro',24,false)
addAnimationByPrefix('penduIntro','idl3','intro0000',24,false)
setObjectCamera('penduIntro','camHUD')
addLuaSprite('penduIntro')
for hip = 1,2 do
makeAnimatedLuaSprite(hip..'penduGame','game/mechanics/hypno/pendulumFix',1150,860)
addAnimationByPrefix(hip..'penduGame','idle','pendulumFix idle',24,false)
setProperty('1penduGame.alpha',0)
addLuaSprite(hip..'penduGame',true)

makeAnimatedLuaSprite(hip..'pendulum','game/mechanics/hypno/pendulumFix',0,-320)
addAnimationByPrefix(hip..'pendulum','idle','pendulumFix idle',24,false)
setObjectCamera(hip..'pendulum','camHUD')
setProperty(hip..'pendulum.alpha',0)
addLuaSprite(hip..'pendulum')
end
makeAnimatedLuaSprite('hand','game/mechanics/hypno/handHypno',538,-193)
addAnimationByPrefix('hand','idle','intro0000',24,false)
addAnimationByPrefix('hand','intro','intro',24,false)
addAnimationByPrefix('hand','idl3','intro0000',24,false)
setObjectCamera('hand','camHUD')
addLuaSprite('hand')
if difficultyName == 'Hard' or difficultyName == 'hard' then
makeAnimatedLuaSprite('bgf','game/mechanics/hypno/GF_hypno')
addAnimationByPrefix('bgf','idle','idle',6,true)
scaleObject('bgf',1280/384,720/232)
setProperty('bgf.alpha',0)
setObjectCamera('bgf','camOther')
addLuaSprite('bgf',true)
end
end
function onCreatePost()
if difficultyName == 'Hard' or difficultyName == 'hard' then
makeLuaSprite('space',nil,0,480)
makeGraphic('space',1,1,'0055FF')
setObjectCamera('space','hud')
scaleObject('space',1500,240)
addLuaSprite('space',true)
end
end
function onEvent(name,value1,value2)
if name == 'pendum' then
setObjectCamera('space', 'other')
playAnim('hand','intro',true)
playAnim('penduIntro','intro',true)
runTimer('endAnim',39/24)
end
end
function opponentNoteHit(id,direction,noteType,isSustainNote)
idSing = direction + 2 + moreA
end
function onUpdatePost(elapsed)
if dadName == 'hypno-alt' then
moreA = 5
elseif dadName == 'hypno_end' then
moreA = 10
setProperty('hand.alpha',0)
for hip = 1,2 do
setProperty(hip..'pendulum.alpha',0)
end
setProperty('camHUD.visible',false)
end
if stringStartsWith(getProperty('dad.animation.curAnim.name'),'idle') then
idSing = 1 + moreA
end
setProperty('2penduGame.x',posX[idSing])
setProperty('2penduGame.y',posY[idSing])
setProperty('2penduGame.offset.x',(getProperty('dad._frame.offset.x')+offsetX[idSing])/-1)
setProperty('2penduGame.offset.y',(getProperty('dad._frame.offset.y')+offsetY[idSing])/-1)
setProperty('1penduGame.x',getProperty('2penduGame.x'))
setProperty('1penduGame.y',getProperty('2penduGame.y'))
setProperty('1penduGame.offset.x',getProperty('2penduGame.offset.x'))
setProperty('1penduGame.offset.y',getProperty('2penduGame.offset.y'))
if difficultyName == 'Hard' or difficultyName == 'hard' then
if (((getMouseX('camOther') > getProperty('space.x') and getMouseX('camOther') < getProperty('space.x')+getProperty('space.width') and mouseClicked('space')) and (getMouseY('camOther') > getProperty('space.y') and getMouseY('camOther') < getProperty('space.y')+getProperty('space.height') and mouseClicked())) and not keyPressed('left') and not keyPressed('down') and not keyPressed('up') and not keyPressed('right')) then
setProperty('space.alpha',0.35)
if mhc == true then
if getProperty('bgf.alpha') > 0 then
doTweenAlpha('hi','bgf',getProperty('bgf.alpha')-0.1,1)
end
cancelTween('goobye',true)
cancelTimer('miss',true)
dodge = true
if missesM == 0 or missesM < 0 then
missesM = 0
elseif missesM > 0 then
missesM = missesM - 1
end
mhc = false
loopTwo = true
loopOne = true
end
else
setProperty('space.alpha',0)
end
if getProperty('bgf.alpha') >= 0.3 then
if loopEvent == true then
triggerEvent('Alt Idle Animation','BF','-hipnosis')
hypnoAnims = true
loopEvent = false
end
elseif getProperty('bgf.alpha') < 0.3 then
if loopEvent == false then
triggerEvent('Alt Idle Animation','BF','')
hypnoAnims = false
loopEvent = true
end
end
if missesM == 6 then
if loopTwo == true then
doTweenAlpha('goobye','bgf',1,1)
loopOne = false
end
end
if missesM >= 8 then
if loopTwo == true then
doTweenAlpha('goobye','bgf',1,0.5)
loopTwo = false
end
end
if getProperty('bgf.alpha') == 1 then -- si el alpha es 1 te mueres xddd
if deadStar == false then
runTimer('DieHypno',2.5)
deadStar = true
end
else
if deadStar == true then
cancelTimer('DieHypno',true)
deadStar = false
end
end
end
end
function goodNoteHit(id,dir,noteType,isSustainNote)
if hypnoAnims == true then
triggerEvent('Play Animation',getProperty('singAnimations['..dir..']')..'-hipnosis','BF')
end
end
function onTimerCompleted(tag)
if difficultyName == 'Hard' or difficultyName == 'hard' then
if tag == 'DieHypno' then
setHealth(0)
end
if tag == 'miss' then
if dodge == false then
missesM = missesM + 1
mhc = false
end
end
if tag == 'presSpace' then
mhc = true
if dodge == false then
doTweenAlpha('hi','bgf',getProperty('bgf.alpha')+0.1,1)
end
end
end
if tag == 'fade' then
onFade()
elseif tag == 'endAnim' then
doTweenAlpha('onPendum','2pendulum',1,1)
elseif tag == 'coldownleft' then
dodge = false
runTimer('fade',getRandomFloat(0,timeTween))
doTweenAngle('leftPendum','2pendulum',48,timeTween,ttween)
doTweenAngle('leftPega','2penduGame',48,timeTween,ttween)
runTimer('presSpace',timeTween/2)
runTimer('miss',timeTween/2+0.3)
elseif tag == 'coldownright' then
dodge = false
runTimer('fade',getRandomFloat(0,timeTween))
doTweenAngle('rightPendum','2pendulum',-48,timeTween,ttween)
doTweenAngle('rightPega','2penduGame',-48,timeTween,ttween)
if starM == true then
runTimer('presSpace',timeTween+0.6)
runTimer('miss',timeTween+0.9)
starM = false
else
runTimer('presSpace',timeTween/2)
runTimer('miss',timeTween/2+0.3)
end
end
end
function onTweenCompleted(tag)
if tag == 'onPendum' then
removeLuaSprite('penduIntro',true)
runTimer('coldownright',coldown)
elseif tag == 'leftPendum' then
runTimer('coldownright',coldown)
elseif tag == 'rightPendum' then
runTimer('coldownleft',coldown)
end
end
function onFade()
if getProperty('1penduGame.alpha') == 0 then
setProperty('1penduGame.alpha',0.5)
setProperty('1penduGame.angle',getProperty('2penduGame.angle'))
doTweenAlpha('bayFage','1penduGame',0,timeTween)
end
if getProperty('1pendulum.alpha') == 0 then
setProperty('1pendulum.alpha',0.5)
setProperty('1pendulum.angle',getProperty('2pendulum.angle'))
setProperty('1pendulum.x',getProperty('2pendulum.x'))
setProperty('1pendulum.y',getProperty('2pendulum.y'))
doTweenAlpha('bayFade','1pendulum',0,timeTween)
end
end