local textUnowns,az = {'abandoned','all seeing','mt silver','leave','cyndaquil','gold','red','who are you','tiresome','celebi','john monochrome','lost silver','dying','perish','typhlosion','useless','its cold','vultures','flash','im dead','no more','hurry'},{'a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z'}
local modeTxt,menuDodge,allowCountdown = '',true,false
local widthHP,textCount,textCountCopy,sing,hpCorp,missHP,confirm,space,textActual,textResult,spaceCount,fixTimer = 540,0,0,false,true,0,true,false,'','',0,0
local eyeX,eyeY = {-50,149,510,1045,1040},{-38,560,-38,-38,510}
function onStartCountdown()
if difficultyName == 'Hard' or difficultyName == 'hard' then
if not allowCountdown then
setPropertyFromClass('flixel.FlxG','sound.music.volume',0)
return Function_Stop
end
if allowCountdown then
setPropertyFromClass('flixel.FlxG','sound.music.volume',1)
return Function_Continue
end
end
end
function onCreate()
makeAnimatedLuaSprite('hbb','game/hb/bar_monochrome',680,(downscroll and 498 or 0))
addAnimationByPrefix('hbb','full','full',12,false)
addAnimationByPrefix('hbb','third','third',12,false)
addAnimationByPrefix('hbb','mid','mid',12,false)
addAnimationByPrefix('hbb','ful1','full',12,false) -- pa la 07
setProperty('hbb.flipY',downscroll)
setObjectCamera('hbb','camHUD')
addLuaSprite('hbb',false)

makeAnimatedLuaSprite('hbg','game/hb/barbg_monochrome',680,(downscroll and 498 or 0))
addAnimationByPrefix('hbg','full','full',12,false)
addAnimationByPrefix('hbg','third','third',12,false)
addAnimationByPrefix('hbg','mid','mid',12,false)
addAnimationByPrefix('hbg','ful1','full',12,false) -- pa la 07
setProperty('hbg.flipY',downscroll)
setObjectCamera('hbg','camHUD')
addLuaSprite('hbg',false)
if difficultyName == 'Hard' or difficultyName == 'hard'then
makeLuaSprite('menu','game/menu')
setObjectCamera('menu','camOther')
addLuaSprite('menu',false)
end
end
function onCreatePost()
for e = 1,5 do
makeAnimatedLuaSprite(e..'eye','Stages/monochrome/hud_eyes',eyeX[e],eyeY[e])
addAnimationByPrefix(e..'eye','idle','idle',24,false)
addAnimationByPrefix(e..'eye','loop','eyeball '..e..'_0',24,true)
addAnimationByPrefix(e..'eye','intro','eyeball '..e..'_enter',12,false)
addAnimationByPrefix(e..'eye','idl3','idle',24,false)
setObjectCamera(e..'eye','camHUD')
scaleObject(e..'eye',2,2)
addLuaSprite(e..'eye',true)
end
if difficultyName == 'Hard' or difficultyName == 'hard'then
runHaxeCode([[game.variables.set("you","");
FlxG.stage.window.onTextInput.add(function(text) {game.variables.set("you",text);
game.callOnLuas("onEvent",["youText",game.variables.get("you")]);});]])
scaleUnown = 1/0.42 -- 0.35 og
sclb = 3.7
makeAnimatedLuaSprite('clb','game/mechanics/alphachrome/celebi',-888,633)
addAnimationByPrefix('clb','idle','Celebi_idle',12,true)
addAnimationByPrefix('clb','youText','Celebi_tick',12,true)
addAnimationByPrefix('clb','intro','Celebi_arrive',24,false)
addAnimationByPrefix('clb','death','Celebi_away',24,false)
addAnimationByPrefix('clb','attack','Celebi_Song',24,false)
addOffset('clb','idle',0,0)
addOffset('clb','youText',22,48)
addOffset('clb','intro',6,9)
addOffset('clb','death',41,-7)
addOffset('clb','attack',174,229)
playAnim('clb','death',true,false,47)
setProperty('clb.scale.x',sclb)
setProperty('clb.scale.y',sclb)
setProperty('clb.color',getColorFromHex('7F7F7F'))
addLuaSprite('clb',false)
for lin = 1,15 do
makeAnimatedLuaSprite(lin..'line','game/mechanics/alphachrome/unown_alphabet',0,10000)
addAnimationByPrefix(lin..'line','nada','nada',24,false)
addAnimationByPrefix(lin..'line','off','UnownNone',24,true)
for l = 1,#az do
addAnimationByPrefix(lin..'line',az[l]..'_intro','Unown'..string.upper(az[l])..' Act',24,false)
addAnimationByPrefix(lin..'line',az[l]..'_text','Unown'..string.upper(az[l])..'0',24,true)
addAnimationByPrefix(lin..'line','nad4','nada',24,false) -- pa la 07
scaleObject(lin..'line',scaleUnown,scaleUnown)
addLuaSprite(lin..'line',true)

makeAnimatedLuaSprite(az[l],'game/mechanics/alphachrome/Buttons',199,224)
setObjectCamera(az[l],'camOther')
addAnimationByPrefix(az[l],az[l]..'_noPress',az[l]..' noPress',24,false)
addAnimationByPrefix(az[l],az[l]..'_Press',az[l]..' Press',24,false)
addAnimationByPrefix(az[l],az[l]..'_noPr3ss',az[l]..' noPress',24,false) -- pa la 07
setProperty(az[l]..'.alpha',0)
addLuaSprite(az[l],false)
end
end
end
end
function onEvent(name,value1,value2)
if name == 'stage' then
if value1 == 'phase2' and missHP == 0 then
missHP = missHP + 1
hpCorp = false
playAnim('hbb','third',true)
playAnim('hbg','third',true)
playAnim('2eye','intro',true)
playAnim('3eye','intro',true)
playAnim('4eye','intro',true)
elseif value1 == 'nm2b' then
hpCorp = false
elseif value1 == 'bayBlack' then
hpCorp = true
if missHP < 2 then
playAnim('1eye','loop',true)
playAnim('5eye','loop',true)
end
end
end
if difficultyName == 'Hard' or difficultyName == 'hard'then
if name == 'clb' then
playAnim('clb','intro',true)
end
if name == 'youText' then
onText(value1)
end
if name == 'txtMono' then
if value1 == '' then
textCopy = textUnowns[getRandomInt(1,#textUnowns)]
else
textCopy = value1
end
for n = 1,15 do
playAnim(n..'line','nada',true)
end
for spr = 1,string.len(textCopy) do
if string.sub(textCopy,spr,spr) ~= ' ' then
playAnim(spr..'line',string.sub(textCopy,spr,spr)..'_text',true)
end
setProperty(spr..'line.color',getColorFromHex('FFFFFF'))
setProperty(spr..'line.offset.y',getRandomFloat(-50,50))
if spr == 1 then
setProperty('1line.x',-600)--2560
else
setProperty(spr..'line.x',getProperty((spr-1)..'line.x')+(getProperty((spr-1)..'line.frameWidth')*scaleUnown))
end
if string.sub(textCopy,spr,spr) ~= ' ' then
playAnim(spr..'line','off',true)
end
doTweenY(spr..'hiUns',spr..'line',100,1,'linear')
end
setProperty('1line.offset.x',(1280-(getProperty(string.len(textCopy)..'line.x')+(getProperty(string.len(textCopy)..'line.frameWidth')*scaleUnown)-getProperty('1line.x')))/-2)
runTimer('textIntro',1.5)--11.5
runTimer('escribeWe',getRandomFloat(5,10))
end
end
end
function onTimerCompleted(tag,loop,idLoop)
if difficultyName == 'Hard' or difficultyName == 'hard'then
for l = 1,#az do
if tag == az[l]..'staticButton' then
if getProperty(az[l]..'.animation.name') == az[l]..'_Press' then
playAnim(az[l],az[l]..'_noPress',true)
end
end
end
if tag == 'missText' then
if idLoop == 3 then
setProperty((textCount+1)..'line.color',getColorFromHex('404040'))
setProperty((textCount+1)..'line.angle',-5)
elseif idLoop == 2 then
setProperty((textCount+1)..'line.color',getColorFromHex('FFFFFF'))
setProperty((textCount+1)..'line.angle',5)
elseif idLoop == 1 then
setProperty((textCount+1)..'line.color',getColorFromHex('404040'))
setProperty((textCount+1)..'line.angle',-5)
elseif idLoop == 0 then
setProperty((textCount+1)..'line.color',getColorFromHex('FFFFFF'))
setProperty((textCount+1)..'line.angle',0)
end
end
if tag == 'escribeWe' then
runTimer('healthBay',0.5)
end
if tag == 'healthBay' then
if confirm == false then
cancelTimer('missText',true)
for spr = 1,15 do
doTweenY(spr..'hiUns',spr..'line',10000,5,'linear')
end
missHP = missHP + 1
if missHP == 1 then
playAnim('hbb','third',true)
playAnim('hbg','third',true)
playAnim('2eye','intro',true)
playAnim('3eye','intro',true)
playAnim('4eye','intro',true)
elseif missHP == 2 then
playAnim('hbb','mid',true)
playAnim('hbg','mid',true)
playAnim('1eye','intro',true)
playAnim('5eye','intro',true)
elseif missHP == 3 then
addHealth(-2.1)
end
sing = false
textCount = 0
space = false
spaceCount = 0
hpCorp = false
textCountCopy = 0
playAnim('clb','attack',true)
onTeclade(0,0.5)
textResult = ''
confirm = true
end
end
if tag == 'textIntro' then
for spr = 1,#textCopy do
if string.sub(textCopy,spr,spr) ~= ' ' then
playAnim(spr..'line',string.sub(textCopy,spr,spr)..'_intro',true)
end
sing = true
confirm = false
onTeclade(0.35,0.5)
end
runTimer('textReveal',9/24)
end
if tag == 'textReveal' then
for spr = 1,#textCopy do
if string.sub(textCopy,spr,spr) ~= ' ' then
playAnim(spr..'line',string.sub(textCopy,spr,spr)..'_text',true)
end
end
end
if tag == 'click' then
playSound('clickText')
end
if tag == 'bayMenu' then
setPropertyFromClass('flixel.FlxG','sound.music.volume',1)
removeLuaSprite('menu',true)
allowCountdown = true
onStartCountdown()
startCountdown()
end
end
if tag == 'coldye1' then
playAnim('2eye','loop',true)
playAnim('3eye','loop',true)
playAnim('4eye','loop',true)
fixTimer = 0
elseif tag == 'coldye2' then
playAnim('1eye','loop',true)
playAnim('5eye','loop',true)
fixTimer = 0
end
end
function onGameOverStart()
runHaxeCode('FlxG.stage.window.textInputEnabled = false')
end
function onUpdatePost(elapsed)
if difficultyName == 'Hard' or difficultyName == 'hard' then
if menuDodge == true and checkFileExists('images/game/menu.png') and luaSpriteExists('menu') and not luaSpriteExists('bfRun') then
if ((getMouseX('camOther') > 0 and getMouseX('camOther') < 640) and mouseClicked('menu')) then
modeTxt = 'keys'
doTweenAlpha('bayMenu','menu',0,1)
runTimer('click',000.1)
runTimer('bayMenu',1)
menuDodge = false
end
if ((getMouseX('camOther') > 700 and getMouseX('camOther') < 1280) and mouseClicked('menu')) then
modeTxt = 'buttons'
doTweenAlpha('bayMenu','menu',0,1)
runTimer('click',000.1)
runTimer('bayMenu',1)
menuDodge = false
end
end
setProperty('boyfriend.stunned',sing)
if modeTxt == 'keys' then
if confirm == false and inGameOver == false  and mouseClicked() then
runHaxeCode('FlxG.stage.window.textInputEnabled = true')
end
elseif modeTxt == 'buttons' then
for l = 1,#az do
if ((getMouseX('camOther') > getProperty(az[l]..'.x')+getProperty(az[l]..'._frame.offset.x')-1 and getMouseX('camOther') < getProperty(az[l]..'.x')+getProperty(az[l]..'._frame.offset.x')+getProperty(az[l]..'._frame.frame.width')-1 and mouseClicked(az[l])) and (getMouseY('camOther') > getProperty(az[l]..'.y')+getProperty(az[l]..'._frame.offset.y')-1 and getMouseY('camOther') < getProperty(az[l]..'.y')+getProperty(az[l]..'._frame.offset.y')+getProperty(az[l]..'._frame.frame.height')-1 and mouseClicked(az[l]))) and getProperty(az[l]..'.alpha') > 0 and confirm == false then-- ya ni me acuerdo como rayos hice esto XD-CRFAMA
onText(az[l])
playAnim(az[l],az[l]..'_Press',true)
runTimer(az[l]..'staticButton',0.25)
end
end
end
if getProperty('clb.animation.finished') then
if getProperty('clb.animation.name') == 'intro' then
playAnim('clb','idle',true)
end
end
end
if missHP == 1 then
widthHP = 459
elseif missHP == 2 then
widthHP = 264
elseif missHP == 3 then
widthHP = 2
end
for ed = 1,5 do
if getProperty(ed..'eye.animation.finished') then
if getProperty(ed..'eye.animation.name') == 'intro' then
if fixTimer == 0 then
runTimer('coldye'..missHP,0.5)
fixTimer = 1
end
end
end
end
if getProperty('hbb.animation.finished') then
if hpCorp == false then
hpCorp = true
end
end
if hpCorp == true then
setProperty('hbb._frame.frame.width',1+((widthHP-1)*(getProperty('healthBar.percent')/100)))
end
setProperty('healthBar.x',-30000)
setProperty('scoreTxt.visible',false)
setProperty('timeTxt.visible',false)
setProperty('timeBar.visible',false)
setProperty('iconP1.visible',false)
setProperty('iconP2.visible',false)
setProperty('healthBar'..(version >= '0.7' and '.bg' or 'BG')..'.x',-30000)
setProperty('timeBar'..(version >= '0.7' and '.bg' or 'BG')..'.visible',false)
for pox = 2,#textCopy do
setProperty(pox..'line.offset.x',getProperty('1line.offset.x'))
end
end
function onTeclade(alpha,timer)
if modeTxt == 'keys' then
runHaxeCode('FlxG.stage.window.textInputEnabled = '..(alpha == 0 and 'false' or 'true'))
elseif modeTxt == 'buttons' then
for l = 1,#az do
doTweenAlpha(az[l]..'A',az[l],alpha,timer)
end
end
end
function onText(txt)
textActual = txt
textCount = textCount + 1
if textCount == 1 then
playAnim('clb','youText',true)
end
if textCount > 0 then
if textActual..' ' == string.sub(textCopy,textCount,textCount+1) then--spaceBot
space = true
textCount = textCount + 1
textResult = textResult..textActual..' '
textCountCopy = textCountCopy + 1
spaceCount = textCount
end
if textActual == string.sub(textCopy,textCount,textCount) then
space = false
cancelTimer('missText',true)
textCountCopy = textCountCopy + 1
textResult = textResult..textActual
else
if string.sub(textCopy,textCount,textCount) ~= ' ' then
if space == true then
textCount = spaceCount
else
textCount = textCountCopy
end
runTimer('missText',0.1,4)
textResult = string.sub(textCopy,1,textCount)
end
end
for pointLines = 1,textCount do
setProperty(pointLines..'line.color',getColorFromHex('404040'))
end
if textResult == textCopy then
sing = false
textCount = 0
space = false
spaceCount = 0
confirm = true
textCountCopy = 0
cancelTimer('escribeWe',true)
cancelTimer('healthBay',true)
cancelTimer('missText',true)
playAnim('clb','death',true)
for spr = 1,15 do
doTweenY(spr..'hiUns',spr..'line',10000,3,'linear')
end
onTeclade(0,0.5)
textResult = ''
end
end
end
-- script hecho por: CRAFMA, disfruten el port gente :D (hice el 99% de monochrome)