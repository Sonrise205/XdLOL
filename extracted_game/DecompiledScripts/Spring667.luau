local l_Eq_0 = require(script:WaitForChild("Eq"));
local l_sqrt_0 = math.sqrt;
local v2 = {
    OFFSET = "Offset", 
    VELOCITY = "Velocity", 
    ACCELERATION = "Acceleration", 
    GOAL = "Goal", 
    FREQUENCY = "Frequency"
};
local v3 = {};
local v4 = {};
v4.__index = function(v5, v6) --[[ Line: 147 ]]
    -- upvalues: v2 (copy), l_sqrt_0 (copy), v4 (copy)
    local v13 = {
        [v2.OFFSET] = function() --[[ Line: 149 ]]
            -- upvalues: v5 (copy)
            local v7 = tick() - v5.StartTick;
            return (v5.F.Offset(v7));
        end, 
        [v2.VELOCITY] = function() --[[ Line: 155 ]]
            -- upvalues: v5 (copy)
            local v8 = tick() - v5.StartTick;
            return (v5.F.Velocity(v8));
        end, 
        [v2.ACCELERATION] = function() --[[ Line: 161 ]]
            -- upvalues: v5 (copy)
            local v9 = tick() - v5.StartTick;
            return (v5.F.Acceleration(v9));
        end, 
        [v2.GOAL] = function() --[[ Line: 167 ]]
            -- upvalues: v5 (copy)
            return v5.ExternalForce / v5.Constant;
        end, 
        [v2.FREQUENCY] = function() --[[ Line: 172 ]]
            -- upvalues: v5 (copy), l_sqrt_0 (ref)
            local l_Damping_0 = v5.Damping;
            local l_Constant_0 = v5.Constant;
            local l_Mass_0 = v5.Mass;
            return l_sqrt_0(-l_Damping_0 * l_Damping_0 + 4 * l_Constant_0 / l_Mass_0) / 6.283185307179586;
        end
    };
    local v14 = rawget(v5, v6);
    if v14 ~= nil then
        return v14;
    else
        local v15 = v13[v6];
        if v15 ~= nil then
            return v15();
        else
            return v4[v6];
        end;
    end;
end;
v4.__tostring = function(v16) --[[ Line: 191 ]]
    local v17 = tick() - v16.StartTick;
    local l_F_0 = v16.F;
    local l_AdvancedObjectStringEnabled_0 = v16.AdvancedObjectStringEnabled;
    local v20 = nil;
    if l_AdvancedObjectStringEnabled_0 == false then
        return (string.format(".\n------------------------\nSPRING PROPERTIES BASIC:\n------------------------\n[DELTA PROPERTIES]:\n\t--> [OFFSET]: %.3f\n\t--> [VELOCITY]: %.3f\n\t--> [ACCELERATION]: %.3f\n", l_F_0.Offset(v17), l_F_0.Velocity(v17), l_F_0.Acceleration(v17)));
    else
        if l_AdvancedObjectStringEnabled_0 == true then
            v20 = string.format(".\n---------------------------\nSPRING PROPERTIES ADVANCED:\n---------------------------\n[BASE PROPERTIES]:\n\t--> MASS: %.3f\n\t--> DAMPING: %.3f\n\t--> STIFFNESS: %.3f\n\t--> GOAL: %.3f\n\t--> FREQUENCY: %.3f\n\t--> INITIAL OFFSET: %.3f\n\t--> INITIAL VELOCITY: %.3f\n\t--> EXTERNAL FORCE: %.3f\n\t--> START TICK: %f\n[DELTA PROPERTIES]:\n\t--> [OFFSET]: %.3f\n\t--> [VELOCITY]: %.3f\n\t--> [ACCELERATION]: %.3f\n", v16.Mass, v16.Damping, v16.Constant, v16.Goal, v16.Frequency, v16.InitialOffset, v16.InitialVelocity, v16.ExternalForce, v16.StartTick, l_F_0.Offset(v17), l_F_0.Velocity(v17), l_F_0.Acceleration(v17));
        end;
        return v20;
    end;
end;
v3.new = function(v21, v22, v23, v24, v25, v26) --[[ Line: 229 ]] --[[ Name: new ]]
    -- upvalues: v4 (copy)
    assert(v21 > 0, "Mass for spring system cannot be less than or equal to 0");
    assert(v23 > 0, "Spring constant for spring system cannot be less than or equal to 0");
    v24 = v24 or 0;
    v25 = v25 or 0;
    v26 = v26 or 0;
    local v27 = v26 * v23;
    local v28 = {
        Mass = v21, 
        Damping = v22, 
        Constant = v23, 
        InitialOffset = v24 - v26, 
        InitialVelocity = v25, 
        ExternalForce = v27, 
        AdvancedObjectStringEnabled = false, 
        StartTick = 0
    };
    setmetatable(v28, v4);
    v28:Reset();
    return v28;
end;
v3.fromFrequency = function(v29, v30, v31, v32, v33, v34) --[[ Line: 269 ]] --[[ Name: fromFrequency ]]
    -- upvalues: v4 (copy)
    assert(v29 > 0, "Mass for spring system cannot be less than or equal to 0");
    assert(v31 > 0, "Spring frequency for spring system cannot be less than or equal to 0");
    local v35 = v29 * 0.25 * (39.47841760435743 * v31 * v31 + v30 * v30);
    v32 = v32 or 0;
    v33 = v33 or 0;
    v34 = v34 or 0;
    local v36 = v34 * v35;
    local v37 = {
        Mass = v29, 
        Damping = v30, 
        Constant = v35, 
        InitialOffset = v32 - v34, 
        InitialVelocity = v33, 
        ExternalForce = v36, 
        AdvancedObjectStringEnabled = false, 
        StartTick = 0
    };
    setmetatable(v37, v4);
    v37:Reset();
    return v37;
end;
v4.Reset = function(v38) --[[ Line: 308 ]] --[[ Name: Reset ]]
    -- upvalues: l_Eq_0 (copy)
    v38.F = l_Eq_0.F(v38);
    v38.StartTick = tick();
end;
v4.SetExternalForce = function(v39, v40) --[[ Line: 318 ]] --[[ Name: SetExternalForce ]]
    v39.ExternalForce = v40;
    v39.InitialOffset = v39.Offset - v40 / v39.Constant;
    v39.InitialVelocity = v39.Velocity;
    v39:Reset();
end;
v4.SetGoal = function(v41, v42) --[[ Line: 331 ]] --[[ Name: SetGoal ]]
    v41.ExternalForce = v42 * v41.Constant;
    v41.InitialOffset = v41.Offset - v42;
    v41.InitialVelocity = v41.Velocity;
    v41:Reset();
end;
v4.SetFrequency = function(v43, v44) --[[ Line: 345 ]] --[[ Name: SetFrequency ]]
    v43.Constant = 0.25 * v43.Mass * (39.47841760435743 * v44 * v44 + v43.Damping * v43.Damping);
    v43.InitialOffset = v43.Offset;
    v43.InitialVelocity = v43.Velocity;
    v43:Reset();
end;
v4.SnapToCriticalDamping = function(v45) --[[ Line: 359 ]] --[[ Name: SnapToCriticalDamping ]]
    -- upvalues: l_sqrt_0 (copy)
    v45.Damping = l_sqrt_0(v45.Constant / v45.Mass) * 2;
    v45.InitialOffset = v45.Offset;
    v45.InitialVelocity = v45.Velocity;
    v45:Reset();
end;
v4.SetOffset = function(v46, v47, v48) --[[ Line: 372 ]] --[[ Name: SetOffset ]]
    v46.InitialOffset = v47 - v46.Goal;
    v46.InitialVelocity = v48 and 0 or v46.Velocity;
    v46:Reset();
end;
v4.AddOffset = function(v49, v50) --[[ Line: 383 ]] --[[ Name: AddOffset ]]
    v49.InitialOffset = v49.Offset + v50;
    v49.InitialVelocity = v49.Velocity;
    v49:Reset();
end;
v4.SetVelocity = function(v51, v52) --[[ Line: 394 ]] --[[ Name: SetVelocity ]]
    v51.InitialOffset = v51.Offset;
    v51.InitialVelocity = v52;
    v51:Reset();
end;
v4.AddVelocity = function(v53, v54) --[[ Line: 405 ]] --[[ Name: AddVelocity ]]
    v53.InitialOffset = v53.Offset;
    v53.InitialVelocity = v53.Velocity + v54;
    v53:Reset();
end;
v4.Print = function(v55) --[[ Line: 414 ]] --[[ Name: Print ]]
    local v56 = tostring(v55);
    print(v56);
end;
return v3;