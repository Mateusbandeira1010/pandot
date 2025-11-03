local positions = {
    {x = 1046, y = 1026, z = 7},
    {x = 1033, y = 1028, z = 7},
    {x = 1024, y = 1026, z = 7},
    {x = 1054, y = 1025, z = 8},
    {x = 1046, y = 1025, z = 8}, 
    {x = 1049, y = 1022, z = 7},
    {x = 1038, y = 1022, z = 7},
    {x = 1042, y = 1023, z = 7},
    {x = 1033, y = 1028, z = 7},
    {x = 1029, y = 1025, z = 7},
}

function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
    local randomPos = positions[math.random(1, #positions)]
    doTeleportThing(cid, randomPos)
    return true
end
