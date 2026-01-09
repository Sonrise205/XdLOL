local l_SoundService_0 = game:GetService("SoundService");
local v1 = {
    Metal = {
        "rbxassetid://130643534097746", 
        "rbxassetid://132711714774934", 
        "rbxassetid://81852682160979", 
        "rbxassetid://131618596883300"
    }, 
    Dirt = {
        "rbxassetid://73303290378182", 
        "rbxassetid://88667949880381", 
        "rbxassetid://100309301454063", 
        "rbxassetid://135908146613931"
    }, 
    Wood = {
        "rbxassetid://76783230286420", 
        "rbxassetid://111673792173138", 
        "rbxassetid://109195848149007", 
        "rbxassetid://70919584208636"
    }, 
    Glass = {
        "rbxassetid://134029442750174", 
        "rbxassetid://127799629231537", 
        "rbxassetid://130738279701085", 
        "rbxassetid://109742149803812"
    }, 
    Sand = {
        "rbxassetid://101609544534435", 
        "rbxassetid://79467192842266", 
        "rbxassetid://90519065789027"
    }, 
    Brick = {
        "rbxassetid://90375634653780", 
        "rbxassetid://72015305158244", 
        "rbxassetid://99845751254568", 
        "rbxassetid://83676714725899"
    }
};
local v2 = {
    DiamondPlate = "Metal", 
    WoodPlanks = "Wood"
};
setmetatable(v1, {
    __index = function(_, v4) --[[ Line: 47 ]] --[[ Name: __index ]]
        -- upvalues: v2 (copy), v1 (copy)
        if v2[v4] then
            return (rawget(v1, v2[v4]));
        else
            return (rawget(v1, "Dirt"));
        end;
    end
});
return {
    Sounds = v1, 
    Properties = {
        RollOffMaxDistance = 35, 
        RollOffMinDistance = 5, 
        Volume = 1, 
        SoundGroup = l_SoundService_0.Game.World.Weapons.Bullet.Impact
    }
};