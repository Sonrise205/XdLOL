local l_RunService_0 = game:GetService("RunService");
return function(v1, v2) --[[ Line: 14 ]]
    -- upvalues: l_RunService_0 (copy)
    local v3 = 0;
    local v4 = nil;
    v4 = function(v5, v6) --[[ Line: 18 ]]
        -- upvalues: v3 (ref), l_RunService_0 (ref), v4 (ref)
        for _, v8 in pairs(v5:GetChildren()) do
            v3 = v3 + 1;
            if v3 % 256 == 0 then
                l_RunService_0.Heartbeat:Wait();
            end;
            if not v8.Parent or not v5.Parent or not v6.Parent then
                error("Failed to incrementally clone instance. One or more instances were destroyed.");
                return;
            else
                local v9 = Instance.fromExisting(v8);
                v9.Parent = v6;
                v4(v8, v9);
            end;
        end;
    end;
    v4(v1, v2);
    return v2;
end;