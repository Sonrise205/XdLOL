return function(v0, v1) --[[ Line: 12 ]]
    v0.Text = v1;
    local l_FirstChild_0 = v0.Parent:FindFirstChild(v0.Name .. "BG");
    if l_FirstChild_0 then
        l_FirstChild_0.Text = v1;
    end;
end;