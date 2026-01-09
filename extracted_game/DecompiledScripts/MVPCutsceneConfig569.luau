local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local function v8(v4) --[[ Line: 16 ]] --[[ Name: Animation_YieldUntilAnimationTracksLoaded ]]
    -- upvalues: l_RunService_0 (copy)
    while l_RunService_0.RenderStepped:Wait() do
        local v5 = true;
        for _, v7 in pairs(v4) do
            if v7.Length == 0 then
                v5 = false;
                break;
            end;
        end;
        if v5 then
            break;
        end;
    end;
end;
return {
    Yard = {
        {
            Name = "Fatality", 
            DefaultBehaviorDisabled = false
        }
    }, 
    Rooftop = {
        {
            Name = "AntonChigurhExplosion", 
            DefaultBehaviorDisabled = false, 
            Behavior = function(v9, v10, _, v12, _) --[[ Line: 45 ]] --[[ Name: Behavior ]]
                -- upvalues: v2 (copy), v8 (copy)
                local v14 = v2.Skins[v12.Skin];
                local v15 = {};
                local v16 = v10.Camera.AnimationController.Animator:LoadAnimation(v10.Camera.Animation);
                table.insert(v15, v16);
                v16:GetMarkerReachedSignal("end"):Once(function() --[[ Line: 53 ]]
                    -- upvalues: v9 (copy)
                    v9();
                end);
                v16:GetMarkerReachedSignal("explosion"):Once(function() --[[ Line: 57 ]]
                    -- upvalues: v10 (copy)
                    for _, v18 in pairs(v10.Scriptables.explEffect:GetChildren()) do
                        v18:Emit(v18.Rate);
                    end;
                end);
                local v19 = nil;
                if v14.OriginalTool == "Default" then
                    v19 = v10.Characters._PLAYER.AnimationDefault;
                    v10.Characters._PLAYER.Intervention:Destroy();
                    v10.Characters._PLAYER.AWP:Destroy();
                    v2:ApplySkin(v10.Characters._PLAYER.Default, v12.Skin, v2:GetSkinCondition(v12));
                elseif v14.OriginalTool == "Intervention" then
                    v19 = v10.Characters._PLAYER.AnimationIntervention;
                    v10.Characters._PLAYER.Default:Destroy();
                    v10.Characters._PLAYER.AWP:Destroy();
                    v2:ApplySkin(v10.Characters._PLAYER.Intervention, v12.Skin, v2:GetSkinCondition(v12));
                elseif v14.OriginalTool == "AWP" then
                    v19 = v10.Characters._PLAYER.AnimationAWP;
                    v10.Characters._PLAYER.Default:Destroy();
                    v10.Characters._PLAYER.Intervention:Destroy();
                    v2:ApplySkin(v10.Characters._PLAYER.AWP, v12.Skin, v2:GetSkinCondition(v12));
                end;
                if not v19 then
                    v9();
                    return;
                else
                    table.insert(v15, v10.Characters._PLAYER.Humanoid.Animator:LoadAnimation(v19));
                    v8(v15);
                    for _, v21 in pairs(v15) do
                        v21:Play();
                    end;
                    return;
                end;
            end
        }
    }
};