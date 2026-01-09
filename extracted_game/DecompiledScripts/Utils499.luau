local l_RunService_0 = game:GetService("RunService");
return {
    FrequencyPostSimulation = function(v1, v2) --[[ Line: 6 ]] --[[ Name: FrequencyPostSimulation ]]
        -- upvalues: l_RunService_0 (copy)
        local v3 = time();
        v2 = 1 / v2;
        return l_RunService_0.PostSimulation:Connect(function() --[[ Line: 9 ]]
            -- upvalues: v3 (ref), v2 (ref), v1 (copy)
            local v4 = time() - v3;
            if v4 < v2 then
                return;
            else
                v3 = time();
                v1(v4);
                return;
            end;
        end);
    end, 
    FrequencyHeartbeat = function(v5, v6) --[[ Line: 19 ]] --[[ Name: FrequencyHeartbeat ]]
        -- upvalues: l_RunService_0 (copy)
        local v7 = time();
        v6 = 1 / v6;
        return l_RunService_0.Heartbeat:Connect(function() --[[ Line: 22 ]]
            -- upvalues: v7 (ref), v6 (ref), v5 (copy)
            local v8 = time() - v7;
            if v8 < v6 then
                return;
            else
                v7 = time();
                v5(v8);
                return;
            end;
        end);
    end
};