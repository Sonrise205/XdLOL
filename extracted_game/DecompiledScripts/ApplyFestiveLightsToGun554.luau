local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v3 = require(l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs.GetWeaponConfig);
return function(v4, v5) --[[ Line: 17 ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v3 (copy)
    if v5.CannotHaveFestive or v5.WeaponType ~= "Gun" or v4:FindFirstChild("FestiveLights") then
        return;
    else
        local l_FirstChild_0 = l_ReplicatedStorage_0.Assets.SkinAssets.FestiveLightsModels:FindFirstChild(v5.OriginalTool);
        local v7 = v3(v5.OriginalTool, v5.WeaponType);
        local l_ToolHandle_0 = v4:FindFirstChild("ToolHandle");
        if not l_FirstChild_0 then
            warn((("[%*]: Can't find festive lights model for weapon %*, looking for: %*."):format(script.Name, v4:GetFullName(), v5.OriginalTool)));
            return;
        elseif not l_ToolHandle_0 then
            warn((("[%*]: Could not find ToolHandle for weapon %*."):format(script.Name, (v4:GetFullName()))));
            return;
        else
            l_FirstChild_0 = l_FirstChild_0:Clone();
            local l_Weld_0 = Instance.new("Weld");
            l_Weld_0.Part0 = l_ToolHandle_0;
            l_Weld_0.Part1 = l_FirstChild_0.Main;
            l_Weld_0.C0 = v7.FestiveLightsC0;
            l_Weld_0.Name = "FestiveWeld";
            l_Weld_0.Parent = l_ToolHandle_0;
            l_FirstChild_0.Name = "FestiveLights";
            l_FirstChild_0.Parent = v4;
            return;
        end;
    end;
end;