// puto psych engine alchile que se joda we 

import flixel.text.FlxText;
import psychlua.CustomSubstate;
import backend.Controls;
import states.StoryMenuState;
import states.FreeplayState;
import flixel.math.FlxMath;
import substates.PauseSubState;
import backend.MusicBeatState;
import options.OptionsState;
import flixel.text.FlxTextBorderStyle;
import flixel.group.FlxTypedGroup;
import options.ControlsSubState;
import backend.DiscordClient;
import backend.Mods;
import flixel.sound.FlxSound;

var menuItems:FlxTypedGroup;
var pauseCam:FlxCamera = new FlxCamera();
var canSelc:Bool = true;

var buttonsCamera:FlxCamera = new FlxCamera();
var buttonsGroup:FlxTypedGroup<FlxSprite>;

var curSelected = 0;
var inSubMenu:Bool = false;
var option = ['RESUME', 'RESTART', 'CREDITS', 'EXIT'];
var pauseMusic:FlxSound = new FlxSound();

//thing
var kaka:FlxSprite;
var shit:FlxSprite = new FlxSprite();
var subMenu:FlxSprite = new FlxSprite().loadGraphic(Paths.image('Pause/Credits'));
var selection:FlxSprite = new FlxSprite().loadGraphic(Paths.image('Pause/Select'));
var songTime:FlxText = new FlxText(-130, 550, FlxG.width, '');
var songTxt:FlxText = new FlxText(-130, 470, FlxG.width, PlayState.SONG.song.toLowerCase());
var art1:FlxSprite = new FlxSprite(0, -180);
var art2:FlxSprite = new FlxSprite(0, -170);
var descTxt:FlxText = new FlxText(-70, 130, FlxG.width, '');
var music = 'tea-time';

function onPause() {
	CustomSubstate.openCustomSubstate('hypnoPause', true);
	return Function_Stop;
}

function convertPauseMenuSong(name:String) {
	name = name.toLowerCase();
	name = StringTools.replace(name, ' ', '-');
	return name;
}

function onCreate(){
    kaka = new FlxSprite().makeGraphic(FlxG.width + 100, FlxG.height + 100, FlxColor.BLACK);
    kaka.updateHitbox();
    kaka.alpha = 0;
    kaka.screenCenter();
    kaka.scrollFactor.set();
    kaka.cameras = [game.camOther];

    art1.cameras = [pauseCam];
    art1.scale.set(0.96, 0.96);

    art2.cameras = [pauseCam];
    art2.scale.set(PlayState.SONG.song == 'safety-lullaby' ? 0.96 : 0.98, PlayState.SONG.song == 'safety-lullaby' ? 0.96 : 0.98);

	shit.loadGraphic(Paths.image('Pause/GBMenu'));
	shit.screenCenter();
    shit.scale.set(1.1,1.1);
    shit.cameras = [pauseCam];
    shit.flipY = false;
    shit.flipX = false;
    shit.antialiasing = ClientPrefs.data.antialiasing;

    selection.x += 480;
    selection.cameras = [pauseCam];
    selection.antialiasing = ClientPrefs.data.antialiasing;

    songTxt.setFormat(Paths.font('fnt_pokemon_gb.ttf'), 42, FlxColor.BLACK, 'center');
    songTxt.cameras = [pauseCam];
    songTxt.antialiasing = false;
    if (PlayState.SONG.song == 'safety-lullaby')
        songTxt.x += 80;
    
    songTime.cameras = [pauseCam];
    songTime.setFormat(Paths.font('fnt_pokemon_gb.ttf'), 42, FlxColor.BLACK, 'center');
    songTime.antialiasing = false;

    subMenu.cameras = [pauseCam];
    subMenu.screenCenter().y -= 40;
    subMenu.scale.set(1.1, 1.1);
    subMenu.antialiasing = ClientPrefs.data.antialiasing;
    subMenu.visible = false;

    descTxt.cameras = [pauseCam];
    descTxt.antialiasing = false;
    descTxt.visible = false;
    descTxt.setFormat(Paths.font('fnt_pokemon_gb.ttf'), 41, FlxColor.BLACK, 'center');
}

function onCreatePost(){
    pauseCam.bgColor = 0x00;
    pauseCam.zoom = 0.7;
    FlxG.cameras.add(pauseCam, false);

    if (buildTarget == 'android'){
        buttonsCamera.bgColor = 0x00;
        FlxG.cameras.add(buttonsCamera, false);

        buttonsGroup = new FlxTypedGroup();
        buttonsGroup.cameras = [buttonsCamera];
    }

    menuItems = new FlxTypedGroup();
    menuItems.cameras = [pauseCam];

    songTime.text = 'TIME:' + game.timeTxt.text;


    if (buildTarget == 'android'){
        for (j in 0...3){
            var buttons:FlxSprite = new FlxSprite();
            buttons.frames = Paths.getSparrowAtlas('mobile/virtualpad');
            buttons.ID = j;
            buttonsGroup.add(buttons);
            switch(buttons.ID){
                case 0:
                    buttons.animation.addByPrefix('hold', 'up1', false);
                    buttons.animation.addByPrefix('press', 'up2', false);
                    buttons.animation.play('hold');
                    buttons.y += 470;
                case 1:
                    buttons.animation.addByPrefix('hold', 'down1', false);
                    buttons.animation.addByPrefix('press', 'down2', false);
                    buttons.animation.play('hold');
                    buttons.y += 600;
                case 2:
                    buttons.animation.addByPrefix('hold', 'a1', false);
                    buttons.animation.addByPrefix('press', 'a2', false);
                    buttons.animation.play('hold');
                    buttons.y += 600;
                    buttons.x += 1150;
            }
        }
    }

    
    for (i in 0...option.length){
        var menuItem:FlxText = new FlxText(0, 0, FlxG.width, option[i]);
        menuItem.setFormat(Paths.font('fnt_pokemon_gb.ttf'), 41, FlxColor.BLACK, 'center');
        menuItem.ID = i;
        menuItems.add(menuItem);
        switch(menuItem.ID){
            case 0:
                menuItem.y += 90;
            case 1:
                menuItem.y += 170;
                menuItem.x += 20;
            case 2:
                menuItem.y += 250; 
                menuItem.x += 20;
            case 3:
                menuItem.y += 340;
                menuItem.x -= 40;
        }
        menuItem.antialiasing = false;
    }
    FlxG.sound.list.add(pauseMusic);
    pauseMusic.loadEmbedded(Paths.music(convertPauseMenuSong(music)), true);
    pauseMusic.play(false, FlxG.random.int(0, Std.int(pauseMusic.length / 2)));
    pauseMusic.volume = 0;
}
function onCustomSubstateCreatePost(t){
    switch(t){
        case 'hypnoPause':
            FlxG.sound.play(Paths.sound('pause/gameboy-open-sfx'), 0.4);

            kaka.alpha = 0;
			FlxTween.tween(kaka, {alpha: 0.6}, 0.4, {ease: FlxEase.cubeOut});

            art1.x = -900;
            FlxTween.tween(art1, {x: -300}, 0.4, {ease: FlxEase.cubeOut});//no es tan preciso pero sirve

            art2.x = 1320;
            FlxTween.tween(art2, {x: PlayState.SONG.song == 'safety-lullaby' ? 670 : 620}, 0.4, {ease: FlxEase.cubeOut});

            add(kaka);
            add(art1);
            add(art2);
            add(shit);
            add(selection);
            add(songTxt);
            add(songTime);
            add(menuItems);
            add(subMenu);
            add(descTxt);

            if (buildTarget == 'android'){
                add(buttonsGroup);
                FlxG.mouse.visible = true;
            } 
            changeShit(0);
            FlxTween.tween(pauseMusic, {volume: 0.6}, 2);// esta mamada antes tenia un bug que el unico que lo notaba era BFO
 
    }
}

function onCustomSubstateUpdate(t, elapsed) {
	switch(t) {
        case 'hypnoPause':
            songTime.text = 'TIME: ' + game.timeTxt.text;
                
            if (inSubMenu){
                if (FlxG.keys.justPressed.ENTER){
                    inSubMenu = false;
                    new FlxTimer().start(0.2, function(tmr:FlxTimer){
                        canSelc = true;
                    });
                }

                if (buildTarget == 'android'){
                    buttonsGroup.members[0].visible = false;
                    buttonsGroup.members[1].visible = false;
                    if (mouseOverlaps(buttonsGroup.members[2])){
                        if (FlxG.mouse.justPressed){
                            inSubMenu = false;
                            buttonsGroup.members[2].animation.play('press');
                            new FlxTimer().start(0.1, function(tmr:FlxTimer){
                                canSelc = true;
                                buttonsGroup.members[0].visible = true;
                                buttonsGroup.members[1].visible = true;
                                buttonsGroup.members[2].animation.play('hold');
                            });
                        }
                    }
                }

            }
            subMenu.visible = inSubMenu ? true : false;
            descTxt.visible = inSubMenu ? true : false;
            if (PlayState.SONG.song == 'safety-lullaby'){
                descTxt.text = 'COMPOSERS/ \nSTURM    \n  MARSTARBRO \n   WRATHSTETIC \nREDTV53  \n \nCHARTERS/  \nGIBZ679  \nLEGOLEO  ';
                art1.loadGraphic(Paths.image('Pause/safety_lullaby/tex_girlfriend_pause'));
                art2.loadGraphic(Paths.image('Pause/safety_lullaby/tex_hypno_pause'));
            }

            if (PlayState.SONG.song == 'monochrome')
            {
                descTxt.text = 'COMPOSERS/ \n   EDEN ESSENCE\n  MARSTARBRO \n \nCHARTERS/\nLEGOLEO';
                art1.loadGraphic(Paths.image('Pause/monochrome/tex_mono_bf_pause_0'));
                art2.loadGraphic(Paths.image('Pause/monochrome/tex_mono_gold_pause_0'));
                if (curStep == 1008){
                    art1.loadGraphic(Paths.image('Pause/monochrome/tex_mono_bf_pause_1'));
                    art2.loadGraphic(Paths.image('Pause/monochrome/tex_mono_gold_pause_1'));
                }
            }

            if (FlxG.keys.justPressed.F5) //for testing
                MusicBeatState.resetState();

            if (canSelc){
                if (Controls.instance.UI_UP_P)
                    changeShit(-1);
                if (Controls.instance.UI_DOWN_P)
                    changeShit(1);

                if (FlxG.keys.justPressed.ENTER){
                    if (!inSubMenu){
                        switch(option[curSelected]){
                            case 'RESUME':
                                CustomSubstate.closeCustomSubstate();
                                FlxTween.cancelTweensOf(pauseMusic);
                                FlxTween.tween(pauseMusic, {volume: 0}, 0.25, {ease: FlxEase.quadOut});
                            case 'RESTART':
                                game.persistentUpdate = false;
					            FlxG.camera.followLerp = 0;
					            PauseSubState.restartSong();
                                FlxTween.cancelTweensOf(pauseMusic);
                                FlxTween.tween(pauseMusic, {volume: 0}, 0.25, {ease: FlxEase.quadOut});
                            case 'CREDITS':
                                inSubMenu = true;  
                                canSelc = false;  
                            case 'EXIT':
                                DiscordClient.resetClientID();
					            PlayState.deathCounter = 0;
                                FlxTween.cancelTweensOf(pauseMusic);
                                FlxTween.tween(pauseMusic, {volume: 0}, 0.25, {ease: FlxEase.quadOut});
					            PlayState.seenCutscene = false;
                                Mods.loadTopMod();
					            if(PlayState.isStoryMode) 
                                    MusicBeatState.switchState(new StoryMenuState());
					            else 
                                    MusicBeatState.switchState(new FreeplayState());

					            FlxG.sound.playMusic(Paths.music('freakyMenu'));
					            PlayState.changedDifficulty = false;
					            PlayState.chartingMode = false;
					            FlxG.camera.followLerp = 0;    
                        }
                    }
                }

                if (buildTarget == 'android'){
                    if (mouseOverlaps(buttonsGroup.members[0]))
                        if (FlxG.mouse.justPressed){
                            changeShit(-1);
                            buttonsGroup.members[0].animation.play('press');
                            new FlxTimer().start(0.1, function(tmr:FlxTimer){
                                buttonsGroup.members[0].animation.play('hold');
                            });
                        }
                    if (mouseOverlaps(buttonsGroup.members[1]))
                        if (FlxG.mouse.justPressed){
                            changeShit(1);
                            buttonsGroup.members[1].animation.play('press');
                            new FlxTimer().start(0.1, function(tmr:FlxTimer){
                                buttonsGroup.members[1].animation.play('hold');
                            });
                        }
                    if (mouseOverlaps(buttonsGroup.members[2])){
                        if (FlxG.mouse.justPressed){
                            if (!inSubMenu){
                                switch(option[curSelected]){
                                    case 'RESUME':
                                        CustomSubstate.closeCustomSubstate();     
                                        FlxTween.cancelTweensOf(pauseMusic);
                                        FlxTween.tween(pauseMusic, {volume: 0}, 0.25, {ease: FlxEase.quadOut});                 
                                    case 'RESTART':
                                         game.persistentUpdate = false;
					                    FlxG.camera.followLerp = 0;
                                        FlxTween.cancelTweensOf(pauseMusic);
                                        FlxTween.tween(pauseMusic, {volume: 0}, 0.25, {ease: FlxEase.quadOut});        
					                    PauseSubState.restartSong();
                                    case 'CREDITS':
                                        inSubMenu = true;    
                                        canSelc = false;  
                                    case 'EXIT':
					                    PlayState.deathCounter = 0;
					                    PlayState.seenCutscene = false;
                                        FlxTween.cancelTweensOf(pauseMusic);
                                        FlxTween.tween(pauseMusic, {volume: 0}, 0.25, {ease: FlxEase.quadOut});        
                                        Mods.loadTopMod();
					                    if(PlayState.isStoryMode) 
                                            MusicBeatState.switchState(new StoryMenuState());
					                    else 
                                            MusicBeatState.switchState(new FreeplayState());

					                    FlxG.sound.playMusic(Paths.music('freakyMenu'));
					                    PlayState.changedDifficulty = false;
					                    PlayState.chartingMode = false;
					                    FlxG.camera.followLerp = 0;    
                                }
                            }
                        }
                    }
                }

            }
    }
}

function onCustomSubstateDestroy(name){
    if (name == 'hypnoPause'){
        remove(kaka);
        remove(shit);
        remove(selection);
        remove(songTxt);
        remove(songTime);
        remove(menuItems);
        remove(art1);
        remove(art2);      
        remove(subMenu);
        remove(descTxt);

        if (buildTarget == 'android')
            remove(buttonsGroup);  

    }
}

function changeShit(pene:Int = 0){
	curSelected += pene;

	if (curSelected >= option.length)
		curSelected = 0;
	if (curSelected < 0)
		curSelected = option.length - 1;

    switch(curSelected){
        case 0:
            selection.y = 90;
        case 1:
            selection.y = 170;
        case 2:
            selection.y = 250;   
        case 3:
            selection.y = 340;         
    }

}

function mouseOverlaps(object, ?offsetX:Float, ?offsetY:Float) {
	offsetX ??= 0;
	offsetY ??= 0;

	var overlapX:Bool = (FlxG.mouse.getScreenPosition(game.camOther).x + offsetX) >= object.x && (FlxG.mouse.getScreenPosition(game.camOther).x + offsetX) <= object.x + object.width;
	var overlapY:Bool = (FlxG.mouse.getScreenPosition(game.camOther).y + offsetY) >= object.y && (FlxG.mouse.getScreenPosition(game.camOther).y + offsetY) <= object.y + object.height;

	return overlapX && overlapY;
}