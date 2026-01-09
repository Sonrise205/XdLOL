local _ = {};
local function _(v1, v2) --[[ Line: 17 ]] --[[ Name: readi16AsFloat ]]
    return buffer.readi16(v1, v2) / 1000;
end;
local function _(v4, v5, v6) --[[ Line: 22 ]] --[[ Name: writeFloatAsi16 ]]
    buffer.writei16(v4, v5, v6 * 1000);
end;
local function _(v8, v9, v10) --[[ Line: 27 ]] --[[ Name: writei24 ]]
    if v10 < 0 then
        v10 = v10 + 16777216;
    end;
    buffer.writeu16(v8, v9, v10 / 256);
    buffer.writeu8(v8, v9 + 2, v10 % 256);
end;
local function _(v12, v13) --[[ Line: 35 ]] --[[ Name: readi24 ]]
    local v14 = buffer.readu16(v12, v13) * 256 + buffer.readu8(v12, v13 + 2);
    if v14 >= 8388608 then
        return v14 - 16777216;
    else
        return v14;
    end;
end;
local function v28(v16, v17) --[[ Line: 43 ]] --[[ Name: writeCFrame ]]
    local v18 = buffer.len(v16);
    local v19 = buffer.create(v18 + 15);
    buffer.copy(v19, 0, v16);
    local l_X_0 = v17.X;
    local l_Y_0 = v17.Y;
    local l_Z_0 = v17.Z;
    local v23, v24, v25 = v17:ToEulerAnglesYXZ();
    local v26 = v18 + 0;
    local v27 = l_X_0 * 100;
    if v27 < 0 then
        v27 = v27 + 16777216;
    end;
    buffer.writeu16(v19, v26, v27 / 256);
    buffer.writeu8(v19, v26 + 2, v27 % 256);
    v26 = v18 + 3;
    v27 = l_Y_0 * 100;
    if v27 < 0 then
        v27 = v27 + 16777216;
    end;
    buffer.writeu16(v19, v26, v27 / 256);
    buffer.writeu8(v19, v26 + 2, v27 % 256);
    v26 = v18 + 6;
    v27 = l_Z_0 * 100;
    if v27 < 0 then
        v27 = v27 + 16777216;
    end;
    buffer.writeu16(v19, v26, v27 / 256);
    buffer.writeu8(v19, v26 + 2, v27 % 256);
    buffer.writei16(v19, v18 + 9, v23 * 1000);
    buffer.writei16(v19, v18 + 11, v24 * 1000);
    buffer.writei16(v19, v18 + 13, v25 * 1000);
    return v19;
end;
local function v37(v29, v30) --[[ Line: 62 ]] --[[ Name: readCFrame ]]
    local v31 = v30 + 0;
    local v32 = buffer.readu16(v29, v31) * 256 + buffer.readu8(v29, v31 + 2);
    local v33 = (if v32 >= 8388608 then v32 - 16777216 else v32) / 100;
    v32 = v30 + 3;
    local v34 = buffer.readu16(v29, v32) * 256 + buffer.readu8(v29, v32 + 2);
    local v35 = (if v34 >= 8388608 then v34 - 16777216 else v34) / 100;
    v34 = v30 + 6;
    local v36 = buffer.readu16(v29, v34) * 256 + buffer.readu8(v29, v34 + 2);
    v31 = (if v36 >= 8388608 then v36 - 16777216 else v36) / 100;
    v32 = buffer.readi16(v29, v30 + 9) / 1000;
    v34 = buffer.readi16(v29, v30 + 11) / 1000;
    v36 = buffer.readi16(v29, v30 + 13) / 1000;
    return CFrame.new(v33, v35, v31) * CFrame.Angles(v32, v34, v36);
end;
local function v50(v38, v39) --[[ Line: 73 ]] --[[ Name: writeSimpleCFrame ]]
    local v40 = buffer.len(v38);
    local v41 = buffer.create(v40 + 11);
    buffer.copy(v41, 0, v38);
    local l_X_1 = v39.X;
    local l_Y_1 = v39.Y;
    local l_Z_1 = v39.Z;
    local _, v46, _ = v39:ToEulerAnglesYXZ();
    local v48 = v40 + 0;
    local v49 = l_X_1 * 100;
    if v49 < 0 then
        v49 = v49 + 16777216;
    end;
    buffer.writeu16(v41, v48, v49 / 256);
    buffer.writeu8(v41, v48 + 2, v49 % 256);
    v48 = v40 + 3;
    v49 = l_Y_1 * 100;
    if v49 < 0 then
        v49 = v49 + 16777216;
    end;
    buffer.writeu16(v41, v48, v49 / 256);
    buffer.writeu8(v41, v48 + 2, v49 % 256);
    v48 = v40 + 6;
    v49 = l_Z_1 * 100;
    if v49 < 0 then
        v49 = v49 + 16777216;
    end;
    buffer.writeu16(v41, v48, v49 / 256);
    buffer.writeu8(v41, v48 + 2, v49 % 256);
    buffer.writei16(v41, v40 + 9, v46 * 1000);
    return v41;
end;
local function v59(v51, v52) --[[ Line: 90 ]] --[[ Name: readSimpleCFrame ]]
    local v53 = v52 + 0;
    local v54 = buffer.readu16(v51, v53) * 256 + buffer.readu8(v51, v53 + 2);
    local v55 = (if v54 >= 8388608 then v54 - 16777216 else v54) / 100;
    v54 = v52 + 3;
    local v56 = buffer.readu16(v51, v54) * 256 + buffer.readu8(v51, v54 + 2);
    local v57 = (if v56 >= 8388608 then v56 - 16777216 else v56) / 100;
    v56 = v52 + 6;
    local v58 = buffer.readu16(v51, v56) * 256 + buffer.readu8(v51, v56 + 2);
    v53 = (if v58 >= 8388608 then v58 - 16777216 else v58) / 100;
    v54 = buffer.readi16(v51, v52 + 9) / 1000;
    return CFrame.new(v55, v57, v53) * CFrame.Angles(0, v54, 0);
end;
return {
    writeToClient = function(v60, v61, v62) --[[ Line: 191 ]] --[[ Name: writeToClient ]]
        -- upvalues: v28 (copy)
        local v63 = buffer.create(5);
        buffer.writef32(v63, 0, v60);
        buffer.writeu8(v63, 4, v61);
        return (v28(v63, v62));
    end, 
    writeToClientSimplified = function(v64, v65, v66) --[[ Line: 171 ]] --[[ Name: writeToClientSimplified ]]
        -- upvalues: v50 (copy)
        local v67 = buffer.create(5);
        buffer.writef32(v67, 0, v64);
        buffer.writeu8(v67, 4, v65);
        if v66 then
            return (v50(v67, v66));
        else
            return v67;
        end;
    end, 
    readToClient = function(v68) --[[ Line: 183 ]] --[[ Name: readToClient ]]
        -- upvalues: v37 (copy)
        local v69 = buffer.readf32(v68, 0);
        local v70 = buffer.readu8(v68, 4);
        local v71 = v37(v68, 5);
        return {
            t = v69, 
            p = v70, 
            c = v71
        };
    end, 
    readToClientSimplified = function(v72) --[[ Line: 159 ]] --[[ Name: readToClientSimplified ]]
        -- upvalues: v59 (copy)
        local v73 = buffer.readf32(v72, 0);
        local v74 = buffer.readu8(v72, 4);
        local v75 = nil;
        if buffer.len(v72) >= 11 then
            v75 = v59(v72, 5);
        end;
        return {
            t = v73, 
            p = v74, 
            c = v75
        };
    end, 
    writeFromClient = function(v76, v77) --[[ Line: 151 ]] --[[ Name: writeFromClient ]]
        -- upvalues: v28 (copy)
        local v78 = buffer.create(10);
        buffer.writef32(v78, 0, v76);
        v28(v78, v77);
        return (v28(v78, v77));
    end, 
    writeFromClientSimplified = function(v79, v80) --[[ Line: 140 ]] --[[ Name: writeFromClientSimplified ]]
        -- upvalues: v50 (copy)
        local v81 = buffer.create(4);
        buffer.writef32(v81, 0, v79);
        if not v80 then
            return v81;
        else
            return (v50(v81, v80));
        end;
    end, 
    readFromClient = function(v82) --[[ Line: 122 ]] --[[ Name: readFromClient ]]
        -- upvalues: v37 (copy)
        local v83 = buffer.readf32(v82, 0);
        local v84 = v37(v82, 4);
        return {
            t = v83, 
            c = v84
        };
    end, 
    readFromClientSimplified = function(v85) --[[ Line: 129 ]] --[[ Name: readFromClientSimplified ]]
        -- upvalues: v59 (copy)
        local v86 = buffer.readf32(v85, 0);
        local v87 = nil;
        if buffer.len(v85) > 5 then
            v87 = v59(v85, 4);
        end;
        return {
            t = v86, 
            c = v87
        };
    end, 
    readRegisterIdentifier = function(v88) --[[ Line: 199 ]] --[[ Name: readRegisterIdentifier ]]
        local v89 = buffer.readu8(v88, 0);
        return {
            p = buffer.readstring(v88, 1, buffer.len(v88) - 1), 
            id = v89
        };
    end, 
    writeRegisterIdentifier = function(v90, v91) --[[ Line: 206 ]] --[[ Name: writeRegisterIdentifier ]]
        local v92 = string.len(v90);
        local v93 = buffer.create(v92 + 1);
        buffer.writeu8(v93, 0, v91);
        buffer.writestring(v93, 1, v90);
        return v93;
    end, 
    writeOutOfProximityArray = function(v94) --[[ Line: 100 ]] --[[ Name: writeOutOfProximityArray ]]
        local v95 = buffer.create(#v94);
        for v96 = 0, #v94 - 1 do
            buffer.writeu8(v95, v96, v94[v96 + 1]);
        end;
        return v95;
    end, 
    readOutOfProximityArray = function(v97) --[[ Line: 109 ]] --[[ Name: readOutOfProximityArray ]]
        local v98 = buffer.len(v97) - 1;
        local v99 = {};
        for v100 = 0, v98 do
            table.insert(v99, (buffer.readu8(v97, v100)));
        end;
        return v99;
    end
};