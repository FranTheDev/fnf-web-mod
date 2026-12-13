local posYT,countT,countFix,countM,countA,countR,offsetTime,countReal = 300,0,0,0,0,0,0,0,0
function onCreatePost()
onTextColum(1)
onTextColum(2)
onTextColum(3)
onTextColum(4)
onTextColum(5)
end
function onEvent(name,value1,value2)
if name == 'hypnoLyrics' then
countFix = countFix%5+1
countReal = countReal+1
setTextString(countFix..'text',value1)
if countReal > 0 and countReal % 2 == 0 then
posYT = 260
else
posYT = 460
end
setProperty(countFix..'text.y',posYT)
if value2 == 'hypno' then
setTextColor(countFix..'text','FF0066')
elseif value2 == 'hypnoMid' then
setTextColor(countFix..'text','FF3F8C')
else
setTextColor(countFix..'text','FFFFFF')
end
if countReal == 11 then
offsetTime = -0.2
end
doTweenX(countFix..'moveXPos',countFix..'text',getProperty(countFix..'text.x')+500,5)
setObjectCamera(countFix..'text','camGame')
runTimer(countReal..'starAlpha',0.5+offsetTime)
end
end
function onTimerCompleted(tag)
for timers = 1,58 do
if tag == timers..'starAlpha' then
countT = countT%5+1
doTweenAlpha(countT..'midA',countT..'text',0.75,0.5+offsetTime)
runTimer(countT..'midA',0.5+offsetTime)
end
if tag == timers..'midA' then
countM = countM%5+1
doTweenAlpha(countM..'hi',countM..'text',1,0.5+offsetTime)
runTimer(countM..'hi',0.5+offsetTime)
end
if tag == timers..'hi' then
countA = countA%5+1
doTweenAlpha(countA..'bay',countA..'text',0,0.5+offsetTime)
runTimer(countA..'bay',0.5+offsetTime)
end
if tag == timers..'bay' then
countR = countR%5+1
cancelTween(countR..'moveXPos',true)
setTextString(countR..'text','')
setProperty(countR..'text.alpha',1)
end
end
end
function onTextColum(colums)
makeLuaText(colums..'text')
setObjectCamera(colums..'text','camGame')
setTextFont(colums..'text','Hypnosis.ttf')
scaleObject(colums..'text',2,2)
setTextSize(colums..'text',50)
setProperty(colums..'text.borderColor',0)
setTextAlignment(colums..'text','left')
addLuaText(colums..'text')
end
-- fake, no se puede poner texto en camGame, CR4FMA