local starVideo,starP2Video = false,false
function onCreate()
setProperty('skipCountdown',true)
addHaxeLibrary('VideoHandler')
makeLuaSprite('introP2','nada')
addLuaSprite('introP2',false)
makeLuaSprite('video','nada')
setObjectCamera('video','camHUD')
addLuaSprite('video',false)
makeLuaSprite('fond')
makeGraphic('fond',1280,720,'A4A3A2')
setObjectCamera('fond','camHUD')
setProperty('fond.alpha',0)
addLuaSprite('fond',false)
end
function onSongStart()
startVideo('Mykonos')
setProperty('inCutscene',false)
setPropertyFromClass('flixel.FlxG','sound.music.volume',1)
end
function onEvent(name,value1,value2)
if name == 'videoStartP2' then
starP2Video = true
scaleObject('introP2',4,4)
setProperty('introP2.x',-1041+((479*(4-1))/2))
setProperty('introP2.y',-425+((664*(4-1))/2))
if stringStartsWith(version,'0.6') then
runHaxeCode([[viP2 = new VideoHandler();
viP2.playVideo(Paths.video("goldp2_1Intro"));
viP2.visible = false;]])
elseif version >= '0.7' then
runHaxeCode([[var viP2 = new VideoHandler();
viP2.playVideo(Paths.video("goldp2_1Intro"));
viP2.visible = false;
game.variables.set("luaViP2",viP2);
viP2.finishCallback = function()
{game.variables.remove("luaViP2");
game.getLuaObject("introP2").destroy();
game.dad.visible = true;
game.callOnLuas("playAnim",["extrAnims","die",true]);};]])
end
end
if name == 'play_video(Mn)' then
tableSet,starVideo = stringSplit(value2,','),true
scaleObject('video',tableSet[1]/tableSet[2],tableSet[3]/tableSet[4])
setProperty('video.x',((tableSet[1]/getProperty('video.scale.x'))*(getProperty('video.scale.x')-1))/2)
setProperty('video.y',((tableSet[3]/getProperty('video.scale.y'))*(getProperty('video.scale.y')-1))/2)
if stringStartsWith(version,'0.6') then
runHaxeCode([[video = new VideoHandler();
video.playVideo(Paths.video("]]..value1..[["));
video.visible = null;
video.finishCallback = function()
{game.getLuaObject("video").destroy();
game.getLuaObject("fond").color = 0xFF0F110F;
game.getLuaObject("fond").alpha = 1;};]])
elseif version >= '0.7' then
runHaxeCode([[var video = new VideoHandler();
video.playVideo(Paths.video("]]..value1..[["));
video.visible = null;
game.variables.set("luaVideo",video);
video.finishCallback = function()
{game.variables.remove("luaVideo");
game.getLuaObject("video").destroy();
game.getLuaObject("fond").color = 0xFF0F110F;
game.getLuaObject("fond").alpha = 1;};]])
end
end
end
function onUpdate(elapsed)
onGoldIntro()
end
function onUpdatePost(elapsed)
for opt = 0,3 do
setPropertyFromGroup('opponentStrums',opt,'x',-1000)
end
if starVideo == true then
if luaSpriteExists('video') then
if stringStartsWith(version,'0.6') then
runHaxeCode('if (video != null) {if (game.getLuaObject("video") != null && video.bitmapData != null) {game.getLuaObject("video").loadGraphic(video.bitmapData);}};')
elseif version >= '0.7' then
runHaxeCode('if (game.variables.get("luaVideo") != null) {if (game.getLuaObject("video") != null && game.variables.get("luaVideo").bitmapData != null) {game.getLuaObject("video").loadGraphic(game.variables.get("luaVideo").bitmapData);}}')
end
end
end
onGoldIntro()
end
function onPause()
if starVideo == true then
if luaSpriteExists('video') then
if stringStartsWith(version,'0.6') then
runHaxeCode('video.pause();')
elseif version >= '0.7' then
runHaxeCode('if (game.variables.get("luaVideo") != null) {if (game.getLuaObject("video") != null && game.variables.get("luaVideo").bitmapData != null) {game.variables.get("luaVideo").pause();}};')
end
end
if starP2Video == true then
if luaSpriteExists('introP2') then
if stringStartsWith(version,'0.6') then
runHaxeCode('viP2.pause();')
elseif version >= '0.7' and getProperty('paused') == false then
runHaxeCode('if (game.variables.get("luaViP2") != null) {if (game.getLuaObject("introP2") != null && game.variables.get("luaViP2").bitmapData != null) {game.variables.get("luaViP2").pause();}};')
end
end
end
end
end
function onResume()
if starVideo == true then
if luaSpriteExists('video') then
if stringStartsWith(version,'0.6') then
runHaxeCode('video.resume();')
elseif version >= '0.7' then
runHaxeCode('if (game.variables.get("luaVideo") != null) {if (game.getLuaObject("video") != null && game.variables.get("luaVideo").bitmapData != null) {game.variables.get("luaVideo").resume();}};')
end
end
end
if starP2Video == true then
if luaSpriteExists('introP2') then
if stringStartsWith(version,'0.6') then
runHaxeCode('viP2.resume();')
elseif version >= '0.7' then
runHaxeCode('if (game.variables.get("luaViP2") != null) {if (game.getLuaObject("introP2") != null && game.variables.get("luaViP2").bitmapData != null) {game.variables.get("luaViP2").resume();}};')
end
end
end
end
function onGoldIntro()
if starP2Video == true then
if luaSpriteExists('introP2') then
if stringStartsWith(version,'0.6') then
if getProperty('paused') == true then
runHaxeCode('viP2.pause();')
elseif getProperty('paused') == false then
runHaxeCode('if (viP2 != null) {if (game.getLuaObject("introP2") != null && viP2.bitmapData != null) {viP2.resume(); game.getLuaObject("introP2").loadGraphic(viP2.bitmapData); viP2.finishCallback = function() {game.getLuaObject("introP2").destroy(); game.dad.visible = true; game.callOnLuas("playAnim",["extrAnims","die",true]);}}};')
end
elseif version >= '0.7' then
if getProperty('paused') == true then
runHaxeCode('if (game.variables.get("luaViP2") != null) {if (game.getLuaObject("introP2") != null && game.variables.get("luaViP2").bitmapData != null) {game.variables.get("luaViP2").pause();}};')
elseif getProperty('paused') == false then
runHaxeCode('if (game.variables.get("luaViP2") != null) {if (game.getLuaObject("introP2") != null && game.variables.get("luaViP2").bitmapData != null) {game.variables.get("luaViP2").resume(); game.getLuaObject("introP2").loadGraphic(game.variables.get("luaViP2").bitmapData);}};')
end
end
end
end
end