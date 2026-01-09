local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v3 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local v4 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.InputMap);
local v5 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v6 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v15 = {
    GetAbilityModule = function(_, v8) --[[ Line: 36 ]] --[[ Name: GetAbilityModule ]]
        local l_FirstChild_0 = script.Abilities:FindFirstChild(v8);
        if not l_FirstChild_0 then
            return nil;
        else
            return require(l_FirstChild_0);
        end;
    end, 
    GetAbilityConfig = function(_, v11) --[[ Line: 46 ]] --[[ Name: GetAbilityConfig ]]
        -- upvalues: l_ReplicatedStorage_0 (copy)
        local l_FirstChild_1 = l_ReplicatedStorage_0.Modules.Configs.AbilityConfigs:FindFirstChild(v11);
        if not l_FirstChild_1 then
            return nil;
        else
            return require(l_FirstChild_1);
        end;
    end, 
    UseAbility = function(v13) --[[ Line: 56 ]] --[[ Name: UseAbility ]]
        -- upvalues: l_ReplicatedStorage_0 (copy)
        local v14 = v13.CurrentAbilityActive and v13:GetAbilityModule(v13.CurrentAbilityActive);
        if v14 and v14.CanUse then
            l_ReplicatedStorage_0.Remotes.Abilities.UseAbility:FireServer();
            v14.Use();
        end;
    end
};
v15.ActiveAbilityChanged = function(v16) --[[ Line: 65 ]] --[[ Name: ActiveAbilityChanged ]]
    -- upvalues: v15 (copy), v5 (copy)
    v15.CurrentAbilityActive = v16;
    if v15.CurrentAbilityActive then
        local l_v15_AbilityModule_0 = v15:GetAbilityModule(v15.CurrentAbilityActive);
        local l_v15_AbilityConfig_0 = v15:GetAbilityConfig(v15.CurrentAbilityActive);
        if not l_v15_AbilityModule_0 or not l_v15_AbilityConfig_0 then
            return;
        else
            l_v15_AbilityModule_0.Reset();
            v5.InGameUI.Bottom.Backpack.AbilityBtn.AbilityIcon.Icon.Image = v15:GetAbilityConfig(v15.CurrentAbilityActive).Icon;
            v5.InGameUI.Bottom.Backpack.AbilityBtn.Visible = true;
            return;
        end;
    else
        v5.InGameUI.Bottom.Backpack.AbilityBtn.Visible = false;
        return;
    end;
end;
v15.Init = function() --[[ Line: 84 ]] --[[ Name: Init ]]
    -- upvalues: l_ContextActionService_0 (copy), v15 (copy), l_LocalPlayer_0 (copy), v6 (copy), v3 (copy), v4 (copy), l_ReplicatedStorage_0 (copy)
    l_ContextActionService_0:BindAction("Ability", function() --[[ Line: 85 ]]
        -- upvalues: v15 (ref), l_LocalPlayer_0 (ref), v6 (ref), v3 (ref)
        if not v15.CurrentAbilityActive then
            return;
        elseif not l_LocalPlayer_0.Character then
            return;
        elseif not l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
            return;
        elseif l_LocalPlayer_0.Character.Humanoid.Health <= 0 then
            return;
        elseif not v6.Cache.InShootingRange and (not v3.CurrentMatch or not v3.CurrentMatch.Arena) then
            return;
        else
            v15:UseAbility();
            return;
        end;
    end, false, table.unpack(v4.Ability));
    l_ReplicatedStorage_0.Remotes.Abilities.AbilitySet.OnClientEvent:Connect(v15.ActiveAbilityChanged);
end;
return v15;