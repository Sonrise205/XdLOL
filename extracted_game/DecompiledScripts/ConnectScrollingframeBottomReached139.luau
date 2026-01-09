return function(v0, v1) --[[ Line: 13 ]]
    v0:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 14 ]]
        -- upvalues: v0 (copy), v1 (copy)
        local l_CanvasPosition_0 = v0.CanvasPosition;
        local l_AbsoluteCanvasSize_0 = v0.AbsoluteCanvasSize;
        local l_AbsoluteWindowSize_0 = v0.AbsoluteWindowSize;
        if l_CanvasPosition_0.Y >= (l_AbsoluteCanvasSize_0.Y - l_AbsoluteWindowSize_0.Y) * 0.98 then
            v1();
        end;
    end);
end;