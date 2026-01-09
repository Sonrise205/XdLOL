return function(v0, v1, v2, v3, v4, v5) --[[ Line: 18 ]]
    local v6 = nil;
    local l_v0_State_0 = v0:GetState();
    local l_Magnitude_0 = v0.MoveDirection.Magnitude;
    v6 = if v1 then v5.Aiming else if l_v0_State_0 == Enum.HumanoidStateType.Freefall then v5.FreeFalling else if v2 then v5.Crouching else v5.Idling;
    if not v1 then
        if l_Magnitude_0 > 0.1 then
            v6 = v6 + v5.MovingAddition;
        end;
        if v4 then
            v6 = v6 + v5.SprintingAddition;
        end;
        if v3 then
            v6 = v6 + v5.SlidingAddition;
        end;
    end;
    return v6;
end;