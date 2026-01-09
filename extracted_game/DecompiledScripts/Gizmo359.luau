local v0 = {};
local v1 = {
    {
        Vector3.new(-0.5, -0.5, -0.5, 0), 
        (Vector3.new(0.5, -0.5, -0.5, 0))
    }, 
    {
        Vector3.new(0.5, -0.5, -0.5, 0), 
        (Vector3.new(0.5, -0.5, 0.5, 0))
    }, 
    {
        Vector3.new(0.5, -0.5, 0.5, 0), 
        (Vector3.new(-0.5, -0.5, 0.5, 0))
    }, 
    {
        Vector3.new(-0.5, -0.5, 0.5, 0), 
        (Vector3.new(-0.5, -0.5, -0.5, 0))
    }, 
    {
        Vector3.new(-0.5, 0.5, -0.5, 0), 
        (Vector3.new(0.5, 0.5, -0.5, 0))
    }, 
    {
        Vector3.new(0.5, 0.5, -0.5, 0), 
        (Vector3.new(0.5, 0.5, 0.5, 0))
    }, 
    {
        Vector3.new(0.5, 0.5, 0.5, 0), 
        (Vector3.new(-0.5, 0.5, 0.5, 0))
    }, 
    {
        Vector3.new(-0.5, 0.5, 0.5, 0), 
        (Vector3.new(-0.5, 0.5, -0.5, 0))
    }, 
    {
        Vector3.new(-0.5, -0.5, -0.5, 0), 
        (Vector3.new(-0.5, 0.5, -0.5, 0))
    }, 
    {
        Vector3.new(0.5, -0.5, -0.5, 0), 
        (Vector3.new(0.5, 0.5, -0.5, 0))
    }, 
    {
        Vector3.new(0.5, -0.5, 0.5, 0), 
        (Vector3.new(0.5, 0.5, 0.5, 0))
    }, 
    {
        Vector3.new(-0.5, -0.5, 0.5, 0), 
        (Vector3.new(-0.5, 0.5, 0.5, 0))
    }
};
local v2 = {
    {
        Vector3.new(0.5, 0, 0.5, 0), 
        (Vector3.new(0.5, 0, -0.5, 0))
    }, 
    {
        Vector3.new(0.5, 0, -0.5, 0), 
        (Vector3.new(-0.5, 0, -0.5, 0))
    }, 
    {
        Vector3.new(-0.5, 0, -0.5, 0), 
        (Vector3.new(-0.5, 0, 0.5, 0))
    }, 
    {
        Vector3.new(-0.5, 0, 0.5, 0), 
        (Vector3.new(0.5, 0, 0.5, 0))
    }
};
local v3 = {
    {
        Vector3.new(-0.5, -0.5, -0.5, 0), 
        (Vector3.new(0.5, 0.5, -0.5, 0))
    }, 
    {
        Vector3.new(0.5, 0.5, -0.5, 0), 
        (Vector3.new(-0.5, 0.5, 0.5, 0))
    }, 
    {
        Vector3.new(-0.5, 0.5, 0.5, 0), 
        (Vector3.new(0.5, -0.5, 0.5, 0))
    }, 
    {
        Vector3.new(0.5, -0.5, 0.5, 0), 
        (Vector3.new(-0.5, -0.5, -0.5, 0))
    }, 
    {
        Vector3.new(-0.5, -0.5, -0.5, 0), 
        (Vector3.new(-0.5, 0.5, 0.5, 0))
    }, 
    {
        Vector3.new(0.5, 0.5, -0.5, 0), 
        (Vector3.new(0.5, -0.5, 0.5, 0))
    }
};
v0.DrawBox = function(v4, v5, v6, v7) --[[ Line: 37 ]] --[[ Name: DrawBox ]]
    -- upvalues: v1 (copy), v3 (copy)
    local v8 = table.clone(v1);
    if v7 then
        for _, v10 in pairs(v3) do
            table.insert(v8, v10);
        end;
    end;
    for _, v12 in pairs(v8) do
        v4:AddLine((v5 * CFrame.new(v12[1] * v6)).Position, (v5 * CFrame.new(v12[2] * v6)).Position);
    end;
end;
v0.DrawPlane = function(v13, v14, v15) --[[ Line: 54 ]] --[[ Name: DrawPlane ]]
    -- upvalues: v2 (copy)
    v15 = Vector3.new(v15.X, 0, v15.Y);
    for v16 = 1, 4 do
        local v17 = v2[v16][1] * v15;
        local v18 = v2[v16][2] * v15;
        local v19 = v14 * CFrame.new(v17);
        local v20 = v14 * CFrame.new(v18);
        v13:AddLine(v19.Position, v20.Position);
    end;
end;
v0.DrawIcosahedron = function(v21, v22, v23, v24) --[[ Line: 70 ]] --[[ Name: DrawIcosahedron ]]
    v24 = v24 or 2;
    local v25 = {
        {
            -1, 
            1.618033988749895, 
            0
        }, 
        {
            1, 
            1.618033988749895, 
            0
        }, 
        {
            -1, 
            -1.618033988749895, 
            0
        }, 
        {
            1, 
            -1.618033988749895, 
            0
        }, 
        {
            0, 
            -1, 
            1.618033988749895
        }, 
        {
            0, 
            1, 
            1.618033988749895
        }, 
        {
            0, 
            -1, 
            -1.618033988749895
        }, 
        {
            0, 
            1, 
            -1.618033988749895
        }, 
        {
            1.618033988749895, 
            0, 
            -1
        }, 
        {
            1.618033988749895, 
            0, 
            1
        }, 
        {
            -1.618033988749895, 
            0, 
            -1
        }, 
        {
            -1.618033988749895, 
            0, 
            1
        }
    };
    local v26 = {
        {
            1, 
            12, 
            6
        }, 
        {
            1, 
            6, 
            2
        }, 
        {
            1, 
            2, 
            8
        }, 
        {
            1, 
            8, 
            11
        }, 
        {
            1, 
            11, 
            12
        }, 
        {
            2, 
            6, 
            10
        }, 
        {
            6, 
            12, 
            5
        }, 
        {
            12, 
            11, 
            3
        }, 
        {
            11, 
            8, 
            7
        }, 
        {
            8, 
            2, 
            9
        }, 
        {
            4, 
            10, 
            5
        }, 
        {
            4, 
            5, 
            3
        }, 
        {
            4, 
            3, 
            7
        }, 
        {
            4, 
            7, 
            9
        }, 
        {
            4, 
            9, 
            10
        }, 
        {
            5, 
            10, 
            6
        }, 
        {
            3, 
            5, 
            12
        }, 
        {
            7, 
            3, 
            11
        }, 
        {
            9, 
            7, 
            8
        }, 
        {
            10, 
            9, 
            2
        }
    };
    for v27, v28 in v25 do
        v25[v27] = Vector3.new(v28[1], v28[2], v28[3]);
    end;
    for v29, v30 in v26 do
        for v31, v32 in v30 do
            v26[v29][v31] = v25[v32];
        end;
    end;
    for _ = 1, v24 do
        for _ = 1, #v26 do
            local v35 = table.remove(v26, 1);
            local v36 = (v35[1] + v35[2]) / 2;
            local v37 = (v35[2] + v35[3]) / 2;
            local v38 = (v35[3] + v35[1]) / 2;
            table.insert(v26, {
                v35[1], 
                v36, 
                v38
            });
            table.insert(v26, {
                v35[2], 
                v37, 
                v36
            });
            table.insert(v26, {
                v35[3], 
                v38, 
                v37
            });
            table.insert(v26, {
                v36, 
                v37, 
                v38
            });
        end;
    end;
    for _, v40 in ipairs(v26) do
        v21:AddLine(v40[1].Unit * v23 + v22, v40[2].Unit * v23 + v22);
        v21:AddLine(v40[2].Unit * v23 + v22, v40[3].Unit * v23 + v22);
        v21:AddLine(v40[3].Unit * v23 + v22, v40[1].Unit * v23 + v22);
    end;
end;
v0.DrawCircle = function(v41, v42, v43, v44, v45) --[[ Line: 100 ]] --[[ Name: DrawCircle ]]
    v44 = v44 or 32;
    local function _(v46) --[[ Line: 103 ]] --[[ Name: calc ]]
        -- upvalues: v44 (ref), v43 (copy), v42 (copy), v45 (copy)
        local v47 = 6.283185307179586 * (v46 / v44);
        local v48 = math.cos(v47) * v43;
        local v49 = math.sin(v47) * v43;
        return CFrame.lookAlong(v42 + Vector3.new(v48, 0, v49), v45);
    end;
    for v51 = 1, v44 do
        local v52 = 6.283185307179586 * (v51 / v44);
        local v53 = math.cos(v52) * v43;
        local v54 = math.sin(v52) * v43;
        local v55 = CFrame.lookAlong(v42 + Vector3.new(v53, 0, v54), v45);
        v52 = nil;
        if v44 < v51 + 1 then
            v53 = 6.283185307179586 * (1 / v44);
            v54 = math.cos(v53) * v43;
            local v56 = math.sin(v53) * v43;
            v52 = CFrame.lookAlong(v42 + Vector3.new(v54, 0, v56), v45);
        else
            v54 = 6.283185307179586 * ((v51 + 1) / v44);
            local v57 = math.cos(v54) * v43;
            local v58 = math.sin(v54) * v43;
            v52 = CFrame.lookAlong(v42 + Vector3.new(v57, 0, v58), v45);
        end;
        v41:AddLine(v55.Position, v52.Position);
    end;
end;
return v0;