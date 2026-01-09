local v0 = {};
OverDamping = function(v1, v2, v3, v4, v5, v6) --[[ Line: 37 ]] --[[ Name: OverDamping ]]
    local v7 = v2 * v2 - v3 * 4 / v1;
    local v8 = v2 + math.sqrt(v7);
    local v9 = v2 - math.sqrt(v7);
    local v10 = v8 * -0.5;
    local v11 = v9 * -0.5;
    local v12 = (v11 * v4 - v5) / (v11 - v10);
    local v13 = (v10 * v4 - v5) / (v10 - v11);
    local v14 = v6 / v3;
    return {
        Offset = function(v15) --[[ Line: 47 ]] --[[ Name: Offset ]]
            -- upvalues: v12 (copy), v10 (copy), v13 (copy), v11 (copy), v14 (copy)
            return v12 * math.exp(v10 * v15) + v13 * math.exp(v11 * v15) + v14;
        end, 
        Velocity = function(v16) --[[ Line: 50 ]] --[[ Name: Velocity ]]
            -- upvalues: v12 (copy), v10 (copy), v13 (copy), v11 (copy)
            return v12 * v10 * math.exp(v10 * v16) + v13 * v11 * math.exp(v11 * v16);
        end, 
        Acceleration = function(v17) --[[ Line: 53 ]] --[[ Name: Acceleration ]]
            -- upvalues: v12 (copy), v10 (copy), v13 (copy), v11 (copy)
            return v12 * v10 * v10 * math.exp(v10 * v17) + v13 * v11 * v11 * math.exp(v11 * v17);
        end
    };
end;
CriticalDamping = function(_, v19, v20, v21, v22, v23) --[[ Line: 60 ]] --[[ Name: CriticalDamping ]]
    local v24 = -v19 / 2;
    local l_v21_0 = v21;
    local v26 = v22 - v24 * v21;
    local v27 = v23 / v20;
    return {
        Offset = function(v28) --[[ Line: 66 ]] --[[ Name: Offset ]]
            -- upvalues: v24 (copy), l_v21_0 (copy), v26 (copy), v27 (copy)
            return math.exp(v24 * v28) * (l_v21_0 + v26 * v28) + v27;
        end, 
        Velocity = function(v29) --[[ Line: 69 ]] --[[ Name: Velocity ]]
            -- upvalues: v24 (copy), v26 (copy), l_v21_0 (copy)
            return math.exp(v24 * v29) * (v26 * v24 * v29 + l_v21_0 * v24 + v26);
        end, 
        Acceleration = function(v30) --[[ Line: 72 ]] --[[ Name: Acceleration ]]
            -- upvalues: v24 (copy), v26 (copy), l_v21_0 (copy)
            return v24 * math.exp(v24 * v30) * (v26 * v24 * v30 + l_v21_0 * v24 + v26 * 2);
        end
    };
end;
UnderDamping = function(v31, v32, v33, v34, v35, v36) --[[ Line: 79 ]] --[[ Name: UnderDamping ]]
    local v37 = v32 * v32 - v33 * 4 / v31;
    local v38 = -v32 / 2;
    local v39 = math.sqrt(-v37);
    local l_v34_0 = v34;
    local v41 = (v35 - v38 * v34) / v39;
    local v42 = v36 / v33;
    return {
        Offset = function(v43) --[[ Line: 87 ]] --[[ Name: Offset ]]
            -- upvalues: v38 (copy), l_v34_0 (copy), v39 (copy), v41 (copy), v42 (copy)
            return math.exp(v38 * v43) * (l_v34_0 * math.cos(v39 * v43) + v41 * math.sin(v39 * v43)) + v42;
        end, 
        Velocity = function(v44) --[[ Line: 90 ]] --[[ Name: Velocity ]]
            -- upvalues: v38 (copy), l_v34_0 (copy), v39 (copy), v41 (copy)
            return -math.exp(v38 * v44) * ((l_v34_0 * v39 - v41 * v38) * math.sin(v39 * v44) + (-v41 * v39 - l_v34_0 * v38) * math.cos(v39 * v44));
        end, 
        Acceleration = function(v45) --[[ Line: 93 ]] --[[ Name: Acceleration ]]
            -- upvalues: v38 (copy), v41 (copy), v39 (copy), l_v34_0 (copy)
            return -math.exp(v38 * v45) * ((v41 * v39 * v39 + l_v34_0 * 2 * v38 * v39 - v41 * v38 * v38) * math.sin(v39 * v45) + (l_v34_0 * v39 * v39 - v41 * 2 * v38 * v39 - l_v34_0 * v38 * v38) * math.cos(v39 * v45));
        end
    };
end;
v0.F = function(v46) --[[ Line: 100 ]] --[[ Name: F ]]
    local l_InitialOffset_0 = v46.InitialOffset;
    local l_InitialVelocity_0 = v46.InitialVelocity;
    local l_ExternalForce_0 = v46.ExternalForce;
    local l_Mass_0 = v46.Mass;
    local l_Damping_0 = v46.Damping;
    local l_Constant_0 = v46.Constant;
    local v53 = l_Damping_0 * l_Damping_0 - l_Constant_0 * 4 / l_Mass_0;
    if v53 > 0 then
        return OverDamping(l_Mass_0, l_Damping_0, l_Constant_0, l_InitialOffset_0, l_InitialVelocity_0, l_ExternalForce_0);
    elseif v53 == 0 then
        return CriticalDamping(l_Mass_0, l_Damping_0, l_Constant_0, l_InitialOffset_0, l_InitialVelocity_0, l_ExternalForce_0);
    else
        return UnderDamping(l_Mass_0, l_Damping_0, l_Constant_0, l_InitialOffset_0, l_InitialVelocity_0, l_ExternalForce_0);
    end;
end;
return v0;