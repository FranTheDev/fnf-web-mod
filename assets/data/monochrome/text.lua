function onCreate()
setProperty('camZooming',false)
setProperty('camZoomingMult',0)
end
function onCreatePost()
setProperty('camZooming',false)
setProperty('camZoomingMult',0)
end
function opponentNoteHit(id,direction,noteType,isSustainNote)
if dadName == 'gold' then
setProperty('dad.singDuration',6)
elseif dadName == 'goldp2' then
if isSustainNote then
setProperty('dad.singDuration',8)
else
setProperty('dad.singDuration',5)
end
end
runTimer('endingAnims',0.001)
end
function onTimerCompleted(tag)
if tag == 'endingAnims' then
if dadName == 'gold' then
setProperty('dad.singDuration',8)
elseif dadName == 'goldp2' then
setProperty('dad.singDuration',6)
end
end
end