local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
return function(v2, v3, v4, v5, v6) --[[ Line: 13 ]]
    -- upvalues: l_RunService_0 (copy), l_TweenService_0 (copy)
    local v7 = 0;
    while v7 < v3 do
        v7 = v7 + l_RunService_0.RenderStepped:Wait();
        local l_l_TweenService_0_Value_0 = l_TweenService_0:GetValue(math.min(1, v7 / v3), v5, v6);
        local v9 = l_l_TweenService_0_Value_0 + v4;
        if l_l_TweenService_0_Value_0 < 0 then
            local v10 = -l_l_TweenService_0_Value_0;
            v2.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v10), 
                NumberSequenceKeypoint.new(v9, 1), 
                NumberSequenceKeypoint.new(1, 1)
            });
        elseif v9 > 1 then
            local v11 = 1 - (v9 * 1000 - 1000) / (v4 * 1000);
            v2.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0), 
                NumberSequenceKeypoint.new(l_l_TweenService_0_Value_0, 0), 
                NumberSequenceKeypoint.new(1, v11)
            });
        else
            v2.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0), 
                NumberSequenceKeypoint.new(l_l_TweenService_0_Value_0, 0), 
                NumberSequenceKeypoint.new(v9, 1), 
                NumberSequenceKeypoint.new(1, 1)
            });
        end;
    end;
    v2.Transparency = NumberSequence.new(0);
end;