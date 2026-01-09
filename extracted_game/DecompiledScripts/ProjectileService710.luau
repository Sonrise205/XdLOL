local v0 = {};
v0.__index = v0;
local v1 = game:GetService("RunService"):IsStudio();
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(l_ReplicatedStorage_0.Modules.Lib.Gizmo);
local v4 = {
    "PlayerProjectileHitbox"
};
local l_RunService_0 = game:GetService("RunService");
local v6 = l_RunService_0:IsClient() and l_RunService_0.RenderStepped or l_RunService_0.Heartbeat;
local v7 = nil;
v7 = function(v8) --[[ Line: 77 ]]
    -- upvalues: v7 (ref)
    local v9 = {};
    for v10, v11 in pairs(v8) do
        if typeof(v11) == "table" then
            v9[v10] = v7(v11);
        else
            v9[v10] = v11;
        end;
    end;
    return v9;
end;
v0.new = function(v12, v13, v14) --[[ Line: 93 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v7 (ref), v1 (copy)
    local v15 = setmetatable({}, v0);
    v15.Settings = v7(v14);
    v15.ProjectileTemplate = v12;
    v15.RaycastParams = v13;
    v15.OnHit = function(v16) --[[ Line: 100 ]] --[[ Name: OnHit ]]
        -- upvalues: v15 (copy)
        v15.OnHitCallback = v16;
    end;
    v15.OnRicochet = function(v17) --[[ Line: 103 ]] --[[ Name: OnRicochet ]]
        -- upvalues: v15 (copy)
        v15.OnRicochetCallback = v17;
    end;
    v15.OnGlassBreak = function(v18) --[[ Line: 106 ]] --[[ Name: OnGlassBreak ]]
        -- upvalues: v15 (copy)
        v15.OnGlassBreakCallback = v18;
    end;
    if not v12.Anchored then
        warn("ProjectileService::WARNING: The projectile template is not anchored!");
    end;
    if v12.CanCollide then
        warn("ProjectileService::WARNING: The projectile has CanCollide enabled!");
    end;
    if v1 then
        local l_WireframeHandleAdornment_0 = Instance.new("WireframeHandleAdornment");
        l_WireframeHandleAdornment_0.Adornee = workspace;
        l_WireframeHandleAdornment_0.Color3 = Color3.new(1, 0, 0);
        l_WireframeHandleAdornment_0.Parent = workspace.Camera;
        v15.cur_gizmo = l_WireframeHandleAdornment_0;
    end;
    return v15;
end;
v0.Step = function(v20) --[[ Line: 129 ]] --[[ Name: Step ]]
    -- upvalues: v1 (copy), v3 (copy), v4 (copy)
    local l_Position_0 = v20.cur_projectile_cf.Position;
    local v22 = v20.cur_projectile_direction_unit * v20.Settings.Speed * 0.0078125;
    local v23 = workspace:Raycast(l_Position_0, v22, v20.RaycastParams);
    if v1 and v20.cur_gizmo then
        if v23 then
            v20.cur_gizmo.Color3 = Color3.new(0, 1, 0);
            v3.DrawBox(v20.cur_gizmo, CFrame.new(v23.Position), Vector3.new(1, 1, 1, 0), true);
        else
            v20.cur_gizmo.Color3 = Color3.new(1, 0, 0);
        end;
        v20.cur_gizmo:AddLine(l_Position_0, v23 and v23.Position or l_Position_0 + v22);
    end;
    if v23 then
        local _ = v23.Position;
        local l_Normal_0 = v23.Normal;
        local v26 = false;
        if v20.Settings.BreaksGlass and v23.Instance:HasTag("Glass") and v20.OnGlassBreakCallback then
            v20.OnGlassBreakCallback(v23);
            v26 = true;
        elseif v20.Settings.Ricochet and v20.Settings.Ricochet.Ricochet and not v23.Instance:IsDescendantOf(workspace.Characters) and not table.find(v4, v23.Instance.Name) then
            local v27 = v20.cur_projectile_direction_unit - 2 * v20.cur_projectile_direction_unit:Dot(l_Normal_0) * l_Normal_0;
            if math.deg((math.acos((l_Normal_0:Dot(-v20.cur_projectile_direction_unit))))) > v20.Settings.Ricochet.MinimumAngleDegreesToInitiateRicochet and v20.ricochet_cnt < v20.Settings.Ricochet.MaxRicochets then
                v26 = true;
                v20.ricochet_cnt = v20.ricochet_cnt + 1;
                v20.cur_projectile_cf = CFrame.lookAlong(v23.Position, v27) * CFrame.Angles(-v20.Settings.RotSpeed * v20.total_dt_elapsed, 0, 0);
                v20.cur_projectile_direction_unit = v27;
                if v20.Settings.Ricochet.RicochetDropMultiplier and v20.Settings.Ricochet.RicochetDropMultiplier ~= 0 then
                    v20.cur_drop = v20.cur_drop * v20.Settings.Ricochet.RicochetDropMultiplier;
                end;
                if v20.OnRicochetCallback then
                    task.spawn(v20.OnRicochetCallback, v23, v20.cur_projectile);
                end;
            end;
        end;
        if not v26 then
            if v20.OnHitCallback then
                task.spawn(v20.OnHitCallback, v23, v20.cur_projectile);
            end;
            return true, v23;
        end;
    else
        v20.cur_projectile_cf = CFrame.new(v20.cur_projectile_cf.Position + v20.cur_projectile_direction_unit * v20.Settings.Speed * 0.0078125) * v20.cur_projectile_cf.Rotation;
    end;
    if v20.cur_drop ~= 0 then
        v20.cur_drop = v20.cur_drop + v20.Settings.Drop * 0.0078125;
        v20.cur_projectile_direction_unit = (v20.cur_projectile_direction_unit - Vector3.new(0, v20.Settings.Drop * 0.0078125, 0)).Unit;
    end;
    if v20.Settings.RotSpeed and v20.Settings.RotSpeed ~= 0 then
        v20.cur_projectile_cf = v20.cur_projectile_cf * CFrame.Angles(-v20.Settings.RotSpeed * 0.0078125, 0, 0);
    end;
    return false;
end;
v0.Predict = function(v28, v29, v30) --[[ Line: 195 ]] --[[ Name: Predict ]]
    if v28.active then
        warn("A projectile is currently active! Aborting.");
        return;
    else
        local v31 = math.ceil(v28.Settings.TTL / 0.0078125);
        v28.cur_projectile_direction_unit = v30;
        v28.cur_projectile_cf = CFrame.lookAlong(v29, v30);
        v28.total_dt_elapsed = 0;
        v28.ricochet_cnt = 0;
        v28.cur_drop = v28.Settings.Drop or 0;
        v28.accumulator = 0;
        v28.interpolation_factor = 0;
        v28.active = true;
        local v32 = nil;
        local v33 = nil;
        for _ = 1, v31 do
            local v35, v36 = v28:Step();
            v33 = v35;
            v32 = v36;
            if v33 then
                break;
            end;
        end;
        v28.active = false;
        if v28.cur_gizmo then
            task.delay(5, function() --[[ Line: 224 ]]
                -- upvalues: v28 (copy)
                v28.cur_gizmo:Clear();
                v28.cur_gizmo:Destroy();
            end);
        end;
        return v32, v28.cur_projectile_cf;
    end;
end;
v0.Shoot = function(v37, v38, v39, v40) --[[ Line: 233 ]] --[[ Name: Shoot ]]
    -- upvalues: v6 (copy)
    if v37.active then
        warn("A projectile is currently active! Aborting.");
        return;
    else
        local v41 = CFrame.lookAlong(v38, v39);
        local v42 = v37.ProjectileTemplate:Clone();
        v42.Parent = v37.Settings.Container;
        v42.CFrame = v41;
        if v42.CanQuery and v37.RaycastParams and v37.RaycastParams.FilterType == Enum.RaycastFilterType.Exclude then
            v37.RaycastParams:AddToFilter(v42);
        end;
        v37.cur_projectile = v42;
        v37.cur_projectile_direction_unit = v39;
        v37.cur_projectile_cf = CFrame.new(v41.Position) * v41.Rotation;
        v37.total_dt_elapsed = 0;
        v37.ricochet_cnt = 0;
        v37.cur_drop = v37.Settings.Drop or 0;
        v37.accumulator = v40 or 0;
        v37.interpolation_factor = 0;
        v37.active = true;
        local v43 = nil;
        while v37.total_dt_elapsed < v37.Settings.TTL do
            while v37.accumulator > 0.0078125 do
                v43 = v37:Step();
                if not v43 then
                    v37.accumulator = v37.accumulator - 0.0078125;
                else
                    break;
                end;
            end;
            v42.CFrame = v37.cur_projectile_cf;
            if not v43 then
                repeat
                    local v44 = v6:Wait();
                    v37.accumulator = v37.accumulator + v44;
                    v37.total_dt_elapsed = v37.total_dt_elapsed + v44;
                until v37.accumulator >= 0.0078125;
            else
                break;
            end;
        end;
        if v37.cur_gizmo then
            task.delay(5, function() --[[ Line: 284 ]]
                -- upvalues: v37 (copy)
                v37.cur_gizmo:Clear();
                v37.cur_gizmo:Destroy();
            end);
        end;
        if not v43 then
            v37.cur_projectile:Destroy();
        end;
        v37.active = false;
        return;
    end;
end;
return v0;