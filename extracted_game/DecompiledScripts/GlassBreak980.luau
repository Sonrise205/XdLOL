local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_CollectionService_0 = game:GetService("CollectionService");
local _ = game:GetService("AssetService");
local v4 = require(script.BreakSounds);
local _ = require(l_ReplicatedStorage_0.Modules.Lib.Gizmo);
local v6 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v7 = {};
local v8 = 0;
local v9 = {};
local l_new_0 = CFrame.new;
local l_Angles_0 = CFrame.Angles;
local function _() --[[ Line: 17 ]]
    -- upvalues: l_Angles_0 (copy)
    return l_Angles_0(12.566370614359172 * math.random(), 12.566370614359172 * math.random(), 12.566370614359172 * math.random());
end;
local function v17(v13, v14) --[[ Line: 24 ]] --[[ Name: getClosestPoint ]]
    local v15 = v13.CFrame:PointToObjectSpace(v14);
    local v16 = v13.Size * 0.5;
    return v13.CFrame * Vector3.new(math.clamp(v15.X, -v16.X, v16.X), math.clamp(v15.Y, -v16.Y, v16.Y), (math.clamp(v15.Z, -v16.Z, v16.Z)));
end;
local function v33(v18, v19, v20) --[[ Line: 38 ]] --[[ Name: Triangle_Draw ]]
    local v21 = v19 - v18;
    local v22 = v20 - v18;
    local v23 = v20 - v19;
    local v24 = v21:Dot(v21);
    local v25 = v22:Dot(v22);
    local v26 = v23:Dot(v23);
    if v25 < v24 and v26 < v24 then
        local l_v18_0 = v18;
        v18 = v20;
        v20 = l_v18_0;
    elseif v26 < v25 and v24 < v25 then
        local l_v19_0 = v19;
        v19 = v18;
        v18 = l_v19_0;
    end;
    v21 = v19 - v18;
    v22 = v20 - v18;
    v23 = v20 - v19;
    local l_Unit_0 = v22:Cross(v21).Unit;
    local l_Unit_1 = v23:Cross(l_Unit_0).Unit;
    local l_Unit_2 = v23.Unit;
    local v32 = math.abs((v21:Dot(l_Unit_1)));
    return {
        {
            Size = Vector3.new(1, v32, (math.abs((v21:Dot(l_Unit_2))))), 
            CFrame = CFrame.fromMatrix((v18 + v19) / 2, l_Unit_0, l_Unit_1, l_Unit_2)
        }, 
        {
            Size = Vector3.new(1, v32, (math.abs((v22:Dot(l_Unit_2))))), 
            CFrame = CFrame.fromMatrix((v18 + v20) / 2, -l_Unit_0, l_Unit_1, -l_Unit_2)
        }
    };
end;
v0.BreakGlass = function(_, v35, v36, v37) --[[ Line: 58 ]] --[[ Name: BreakGlass ]]
    -- upvalues: v6 (copy), l_new_0 (copy), v33 (copy), v17 (copy), l_Angles_0 (copy), v4 (copy), v7 (copy)
    local v38 = false;
    v36 = v36 or v35.CFrame.Position;
    if not v35:GetAttribute("og_size") then
        v35:SetAttribute("og_size", v35.Size);
    end;
    if not v35:GetAttribute("og_cf") then
        v35:SetAttribute("og_cf", v35.CFrame);
    end;
    if not v35:GetAttribute("og_transparency") then
        v35:SetAttribute("og_transparency", v35.Transparency);
    end;
    if not v35:GetAttribute("og_cancollide") then
        v35:SetAttribute("og_cancollide", v35.CanCollide);
    end;
    local function v41() --[[ Line: 76 ]] --[[ Name: texturesInvis ]]
        -- upvalues: v35 (copy)
        for _, v40 in pairs(v35:GetChildren()) do
            if v40:IsA("Texture") or v40:IsA("Decal") then
                if not v40:GetAttribute("og_transparency") then
                    v40:SetAttribute("og_transparency", v40.Transparency);
                end;
                v40.Transparency = 1;
            end;
        end;
    end;
    if not v6.Settings.GlassBreakDisabled then
        local l_Size_0 = v35.Size;
        local l_CFrame_0 = v35.CFrame;
        local v44 = 0.1;
        v37 = v37 and v37 * 0.95 or Vector3.new(0, 0, 0, 0);
        local v45 = {};
        if l_Size_0.X < l_Size_0.Y and l_Size_0.X < l_Size_0.Z then
            v44 = l_Size_0.X;
            v45 = {
                l_CFrame_0 * l_new_0(0, l_Size_0.Y / 2, l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(0, l_Size_0.Y / 2, -l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, 0, -l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, -l_Size_0.Y / 2, -l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, -l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(0, -l_Size_0.Y / 2, l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, 0, l_Size_0.Z / 2)
            };
        elseif l_Size_0.Y < l_Size_0.X and l_Size_0.Y < l_Size_0.Z then
            v44 = l_Size_0.Y;
            v45 = {
                l_CFrame_0 * l_new_0(l_Size_0.X / 2, 0, l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, 0, l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(-l_Size_0.X / 2, 0, l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(-l_Size_0.X / 2, 0, 0), 
                l_CFrame_0 * l_new_0(-l_Size_0.X / 2, 0, -l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(0, 0, -l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(l_Size_0.X / 2, 0, -l_Size_0.Z / 2), 
                l_CFrame_0 * l_new_0(l_Size_0.X / 2, 0, 0)
            };
        else
            v44 = l_Size_0.Z;
            v45 = {
                l_CFrame_0 * l_new_0(l_Size_0.X / 2, l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(0, l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(-l_Size_0.X / 2, l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(-l_Size_0.X / 2, 0, 0), 
                l_CFrame_0 * l_new_0(-l_Size_0.X / 2, -l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(0, -l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(l_Size_0.X / 2, -l_Size_0.Y / 2, 0), 
                l_CFrame_0 * l_new_0(l_Size_0.X / 2, 0, 0)
            };
        end;
        if (workspace.CurrentCamera.CFrame.Position - l_CFrame_0.Position).Magnitude < 40 then
            local v46 = {
                1, 
                3, 
                5, 
                7
            };
            local v47 = true;
            for _, v49 in pairs(v46) do
                local _, v51 = workspace.CurrentCamera:WorldToViewportPoint(v45[v49].Position);
                if not v51 then
                    v47 = false;
                    break;
                end;
            end;
            if v47 then
                v38 = true;
            end;
        end;
        local v52 = {
            CanCollide = v35.CanCollide, 
            CanQuery = v35.CanQuery, 
            Color = v35.Color, 
            Material = v35.Material, 
            Reflectance = v35.Reflectance, 
            Transparency = v35.Transparency
        };
        local v53 = {};
        local _ = v37 * 0.95;
        for v55, v56 in pairs(v45) do
            local v57 = v45[v55 + 1] or v45[1];
            for _, v59 in (v33(v56.Position, v57.Position, v36)) do
                local l_WedgePart_0 = Instance.new("WedgePart");
                l_WedgePart_0.Name = "GlassDebris";
                l_WedgePart_0.Size = Vector3.new(v44, v59.Size.Y, v59.Size.Z);
                l_WedgePart_0.CFrame = v59.CFrame;
                l_WedgePart_0.CanTouch = false;
                l_WedgePart_0.CollisionGroup = "Clipping";
                l_WedgePart_0.TopSurface = Enum.SurfaceType.Smooth;
                l_WedgePart_0.BottomSurface = Enum.SurfaceType.Smooth;
                for _, v62 in pairs(v35:GetChildren()) do
                    if v62:IsA("Texture") or v62:IsA("Decal") then
                        v62:Clone().Parent = l_WedgePart_0;
                    end;
                end;
                for v63, v64 in v52 do
                    l_WedgePart_0[v63] = v64;
                end;
                l_WedgePart_0.Parent = workspace.Debris;
                if v37 then
                    l_WedgePart_0:ApplyImpulseAtPosition(v37 * ((1 - math.min((v17(l_WedgePart_0, v36) - v36).Magnitude / 10, 0, 1)) * 0.95), v36);
                end;
                table.insert(v53, l_WedgePart_0);
            end;
            if v38 then
                for _ = 1, 4 do
                    local l_WedgePart_1 = Instance.new("WedgePart");
                    l_WedgePart_1.Name = "HDM_GlassDebris";
                    l_WedgePart_1.Size = Vector3.new(v44, math.random(40, 120) / 100, math.random(40, 120) / 100);
                    l_WedgePart_1.CFrame = l_new_0(v36 + Vector3.new(math.random(-25, 25) / 10, math.random(-25, 25) / 10, math.random(-25, 25) / 10)) * l_Angles_0(12.566370614359172 * math.random(), 12.566370614359172 * math.random(), 12.566370614359172 * math.random());
                    l_WedgePart_1.AssemblyLinearVelocity = math.random(1, 2) == 1 and v37 or -v37;
                    l_WedgePart_1.AssemblyAngularVelocity = Vector3.new(math.random(-100, 100) / 10, math.random(-100, 100) / 10, math.random(-100, 100) / 10);
                    l_WedgePart_1.CanCollide = false;
                    l_WedgePart_1.CanQuery = false;
                    l_WedgePart_1.CanTouch = false;
                    l_WedgePart_1.TopSurface = Enum.SurfaceType.Smooth;
                    l_WedgePart_1.BottomSurface = Enum.SurfaceType.Smooth;
                    for v67, v68 in v52 do
                        l_WedgePart_1[v67] = v68;
                    end;
                    l_WedgePart_1.Parent = workspace.Debris;
                    table.insert(v53, l_WedgePart_1);
                end;
            end;
        end;
        v41();
        do
            local l_v53_0 = v53;
            task.delay(3, function() --[[ Line: 235 ]]
                -- upvalues: l_v53_0 (ref)
                for _, v71 in pairs(l_v53_0) do
                    if v71 and v71.Parent then
                        v71:Destroy();
                    end;
                end;
                table.clear(l_v53_0);
                l_v53_0 = nil;
            end);
        end;
    else
        v41();
    end;
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.Name = "breaksnd";
    l_Sound_0.SoundId = v4.IDs[math.random(1, #v4.IDs)];
    for v73, v74 in pairs(v4.Properties) do
        l_Sound_0[v73] = v74;
    end;
    l_Sound_0.Parent = v35;
    l_Sound_0:Play();
    task.delay(6, function() --[[ Line: 257 ]]
        -- upvalues: l_Sound_0 (copy)
        if l_Sound_0 and l_Sound_0.Parent then
            l_Sound_0:Destroy();
        end;
    end);
    v35:SetAttribute("broken", true);
    v35.Transparency = 1;
    v35.CanCollide = false;
    v35.CanQuery = false;
    table.insert(v7, v35);
end;
local function v80(v75) --[[ Line: 269 ]] --[[ Name: Glass_ResetBroken ]]
    v75.Transparency = v75:GetAttribute("og_transparency") or v75.Transparency;
    v75.Size = v75:GetAttribute("og_size") or v75.Size;
    v75.CFrame = v75:GetAttribute("og_cf") or v75.CFrame;
    v75.CanCollide = v75:GetAttribute("og_cancollide") or v75.CanCollide;
    v75.CanQuery = true;
    for _, v77 in pairs(v75:GetChildren()) do
        if v77:IsA("Texture") or v77:IsA("Decal") then
            v77.Transparency = v77:GetAttribute("og_transparency") or v77.Transparency;
        end;
    end;
    v75:SetAttribute("broken", false);
    for _, v79 in pairs(v75:GetChildren()) do
        if v79:IsA("Sound") and v79.Name == "breaksnd" then
            v79:Destroy();
        end;
    end;
end;
v0.GlassRespawn_All = function(_) --[[ Line: 287 ]] --[[ Name: GlassRespawn_All ]]
    -- upvalues: v7 (copy), v80 (copy)
    for v82 = #v7, 1, -1 do
        local v83 = v7[v82];
        v80(v83);
        table.remove(v7, v82);
    end;
    table.clear(v7);
end;
v0.GlassRespawn_Single = function(_, v85) --[[ Line: 299 ]] --[[ Name: GlassRespawn_Single ]]
    -- upvalues: v7 (copy), v80 (copy)
    local v86 = table.find(v7, v85);
    if v86 then
        table.remove(v7, v86);
    end;
    v80(v85);
end;
v0.GlassReplicate_NewId = function(_, v88) --[[ Line: 309 ]] --[[ Name: GlassReplicate_NewId ]]
    -- upvalues: v8 (ref), v9 (copy), v0 (copy)
    v8 = v8 + 1;
    v9[v8] = v88;
    task.delay(6, function() --[[ Line: 314 ]]
        -- upvalues: v9 (ref), v8 (ref), v0 (ref)
        if v9[v8] then
            for _, v90 in pairs(v9[v8]) do
                v0:GlassRespawn_Single(v90);
            end;
        end;
        v9[v8] = nil;
    end);
    return v8;
end;
l_ReplicatedStorage_0.Remotes.Other.GlassBreak.OnClientEvent:Connect(function(...) --[[ Line: 327 ]]
    -- upvalues: v9 (copy), v0 (copy), l_CollectionService_0 (copy)
    local v91 = {
        ...
    };
    if typeof(v91[1]) == "number" and typeof(v91[2]) == "boolean" then
        local v92 = v9[v91[1]];
        if not v92 then
            return;
        else
            if not v91[2] then
                for _, v94 in pairs(v92) do
                    v0:GlassRespawn_Single(v94);
                end;
            end;
            v9[v91[1]] = nil;
            return;
        end;
    else
        local v95 = v91[1];
        local l_Arena_0 = workspace:FindFirstChild("Arena");
        if not l_Arena_0 then
            return;
        else
            for _, v98 in pairs(v95.pa) do
                local l_l_CollectionService_0_Tagged_0 = l_CollectionService_0:GetTagged("Glass");
                for _, v101 in pairs(l_l_CollectionService_0_Tagged_0) do
                    if v101.Name == v98.p and v101:IsDescendantOf(l_Arena_0) and not v101:GetAttribute("broken") then
                        v0:BreakGlass(v101, v98.o, v95.d);
                        break;
                    end;
                end;
            end;
            return;
        end;
    end;
end);
return v0;