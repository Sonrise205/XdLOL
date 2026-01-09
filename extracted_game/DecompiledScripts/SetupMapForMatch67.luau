local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_CollectionService_0 = game:GetService("CollectionService");
local v2 = require(l_ReplicatedStorage_0.Modules.Misc.LoadLighting);
local v3 = require(l_ReplicatedStorage_0.Modules.Misc.CheckAndApplyMapSettings);
return function(v4) --[[ Line: 16 ]]
    -- upvalues: l_CollectionService_0 (copy), v3 (copy), v2 (copy)
    local v5 = workspace:WaitForChild(v4, 12);
    if not v5 then
        return nil;
    else
        for _, v7 in l_CollectionService_0:GetTagged("StreamedMap") do
            if v7 ~= v5 then
                v7:Destroy();
            end;
        end;
        local v8 = v5:GetChildren()[1];
        local v9 = {
            "Boundary", 
            "KillPart", 
            "MapPivot"
        };
        for _, v11 in pairs(v8:GetDescendants()) do
            if v11:IsA("BasePart") then
                if v11:IsDescendantOf(v8.GameBin.Spawns) then
                    v11.Transparency = 1;
                else
                    for _, v13 in pairs(v11:GetTags()) do
                        if table.find(v9, v13) then
                            v11.Transparency = 1;
                            break;
                        end;
                    end;
                end;
            end;
        end;
        v3(v8, false);
        v2(v8.Map.LightingConfig);
        v9 = Instance.new("Model");
        v8.Map.Amb:Play();
        v8.Parent = v9;
        v5:Destroy();
        v9.Name = "Arena";
        v9.Parent = workspace;
        return v9;
    end;
end;