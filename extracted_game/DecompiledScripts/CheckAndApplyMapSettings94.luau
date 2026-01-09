local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
return function(v2, v3) --[[ Line: 15 ]]
    -- upvalues: v1 (copy)
    if v1.Settings.ShadowsDisabled then
        v1.Utils.bulkSetPartProperiesForMap(v2, "CastShadow", false, true);
    elseif v3 then
        v1.Utils.bulkRestorePartPropertiesForMap(v2, "CastShadow");
    end;
    if v1.Settings.MaterialsDisabled then
        v1.Utils.bulkSetPartProperiesForMap(v2, "Material", Enum.Material.Plastic, true);
        return;
    else
        if v3 then
            v1.Utils.bulkRestorePartPropertiesForMap(v2, "Material");
        end;
        return;
    end;
end;