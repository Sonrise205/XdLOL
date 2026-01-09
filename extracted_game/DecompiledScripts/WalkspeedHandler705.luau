return {
    Walkspeed = 18, 
    Humanoid = nil, 
    Tags = {}, 
    ChangeWSWithTag = function(v0, v1, v2) --[[ Line: 28 ]] --[[ Name: ChangeWSWithTag ]]
        if v0.Tags[v1] then
            return;
        else
            v0.Tags[v1] = v2;
            v0:ChangeWS(v2);
            return;
        end;
    end, 
    RemoveTag = function(v3, v4) --[[ Line: 37 ]] --[[ Name: RemoveTag ]]
        if not v3.Tags[v4] then
            return;
        else
            v3:ChangeWS(-v3.Tags[v4]);
            v3.Tags[v4] = nil;
            return;
        end;
    end, 
    ChangeWS = function(v5, v6) --[[ Line: 46 ]] --[[ Name: ChangeWS ]]
        v5.Walkspeed = v5.Walkspeed + v6;
        if not v5.Humanoid then
            return;
        else
            v5.Humanoid.WalkSpeed = v5.Walkspeed;
            return;
        end;
    end, 
    SetWS = function(v7, v8) --[[ Line: 56 ]] --[[ Name: SetWS ]]
        v7.Walkspeed = v8;
        if not v7.Humanoid then
            return;
        else
            v7.Humanoid.WalkSpeed = v7.Walkspeed;
            return;
        end;
    end
};