function onCreatePost()

    setProperty('timeBar.visible', false)
    setProperty('timeBarBG.visible', false)
    setProperty('timeTxt.visible', false)
    
    function onUpdatePost(elapsed)
for opt = 0,3 do
setPropertyFromGroup('opponentStrums',opt,'x',-1000)
end
end
end
