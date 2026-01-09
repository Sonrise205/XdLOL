local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
return function(v3, v4) --[[ Line: 16 ]]
    -- upvalues: v1 (copy)
    local l_FragTrakr_0 = v3:FindFirstChild("FragTrakr");
    if not l_FragTrakr_0 or not v4.FragTrakr then
        if l_FragTrakr_0 then
            l_FragTrakr_0.Transparency = 1;
            l_FragTrakr_0.SurfaceGui.Enabled = false;
        end;
        return;
    else
        l_FragTrakr_0.Transparency = l_FragTrakr_0:GetAttribute("Visible") and 0 or 1;
        l_FragTrakr_0.SurfaceGui.Enabled = true;
        if not v4.FragTrakrCount then
            return;
        else
            local l_Holder_0 = l_FragTrakr_0.SurfaceGui:FindFirstChild("Holder");
            if l_Holder_0 then
                l_Holder_0.Icon.Image = v1.FragTrakrIcons[v4.FragTrakr];
                if v4.FragTrakrCount < 999999 then
                    l_Holder_0.Count.Text = table.concat(string.split(string.format("%06d", v4.FragTrakrCount or 0), ""), " ");
                    return;
                else
                    l_Holder_0.Count.Text = "9 9 9 9 9 9";
                    l_Holder_0.Count.TextColor3 = Color3.fromRGB(255, 0, 255);
                    l_Holder_0.Icon.ImageColor3 = Color3.fromRGB(255, 0, 255);
                    return;
                end;
            elseif v4.FragTrakrCount < 999999 then
                l_FragTrakr_0.SurfaceGui.Count.Text = table.concat(string.split(tostring(v4.FragTrakrCount), ""), " ");
                return;
            else
                l_Holder_0.Count.Text = "9 9 9 9 9 9";
                l_FragTrakr_0.SurfaceGui.Count.Text = Color3.fromRGB(255, 0, 255);
                return;
            end;
        end;
    end;
end;