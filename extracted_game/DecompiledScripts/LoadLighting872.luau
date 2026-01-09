local l_Lighting_0 = game:GetService("Lighting");
local function v4(v1) --[[ Line: 4 ]] --[[ Name: randStr ]]
    local v2 = "";
    for _ = 1, v1 do
        v2 = v2 .. string.char(math.random(33, 126));
    end;
    return v2;
end;
local _ = function() --[[ Line: 12 ]] --[[ Name: cleanUp ]]
    -- upvalues: l_Lighting_0 (copy)
    local function v8(v5) --[[ Line: 13 ]] --[[ Name: worker ]]
        for _, v7 in pairs(v5:GetChildren()) do
            if string.sub(v7.Name, 1, 9) == "LIGHTING-" then
                v7:Destroy();
            end;
        end;
    end;
    v8(l_Lighting_0);
    v8(workspace.Terrain);
end;
local function _(v10, v11) --[[ Line: 25 ]] --[[ Name: convertProperties ]]
    for v12, v13 in pairs(v10:GetAttributes()) do
        v11[v12] = v13;
    end;
end;
return function(v15) --[[ Line: 31 ]]
    -- upvalues: l_Lighting_0 (copy), v4 (copy)
    local function v19(v16) --[[ Line: 13 ]] --[[ Name: worker ]]
        for _, v18 in pairs(v16:GetChildren()) do
            if string.sub(v18.Name, 1, 9) == "LIGHTING-" then
                v18:Destroy();
            end;
        end;
    end;
    v19(l_Lighting_0);
    v19(workspace.Terrain);
    v19 = l_Lighting_0;
    for v20, v21 in pairs(v15:GetAttributes()) do
        v19[v20] = v21;
    end;
    for _, v23 in pairs(v15:GetChildren()) do
        if string.sub(v23.Name, 1, 7) == "_CLOUDS" then
            local l_Clouds_0 = Instance.new("Clouds");
            for v25, v26 in pairs(v23:GetAttributes()) do
                l_Clouds_0[v25] = v26;
            end;
            l_Clouds_0.Name = "LIGHTING-" .. v4(8);
            l_Clouds_0.Parent = workspace.Terrain;
        else
            local v27 = v23:Clone();
            v27.Name = "LIGHTING-" .. v4(8);
            v27.Parent = l_Lighting_0;
        end;
    end;
end;