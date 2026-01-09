local l_TeleportService_0 = game:GetService("TeleportService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v3 = {
    [Enum.TeleportResult.Failure] = "Unknown error.", 
    [Enum.TeleportResult.Flooded] = "Too many requests!", 
    [Enum.TeleportResult.GameFull] = "Server is full.", 
    [Enum.TeleportResult.GameEnded] = "The server has ended.", 
    [Enum.TeleportResult.GameNotFound] = "Server not found.", 
    [Enum.TeleportResult.Unauthorized] = "Unauthorized."
};
l_TeleportService_0.TeleportInitFailed:Connect(function(_, v5, v6) --[[ Line: 26 ]]
    -- upvalues: v3 (copy), v2 (copy)
    local v7 = v3[v5];
    if v7 then
        print((("%*::Failed to teleport::%*::%*"):format(script.Name, v7, v6)));
        v2:ErrorText("Error joining - " .. v7);
        v2:DoLoadingUI(false, "teleport");
        return;
    else
        print((("%*::Failed to teleport x2::%*"):format(script.Name, v6)));
        return;
    end;
end);
return function(v8, v9) --[[ Line: 38 ]]
    -- upvalues: l_TeleportService_0 (copy), v2 (copy), l_ReplicatedStorage_0 (copy)
    l_TeleportService_0:SetTeleportGui(v2.LoadingUI);
    v2:DoLoadingUI(true, "teleport");
    l_ReplicatedStorage_0.Remotes.Other.Teleport:FireServer(v8, v9);
end;