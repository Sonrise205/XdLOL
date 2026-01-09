local v0 = {
    _initialized = false, 
    _initializing = false
};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_SoundService_0 = game:GetService("SoundService");
local l_TestService_0 = game:GetService("TestService");
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_Modules_0 = l_ReplicatedStorage_0:WaitForChild("Modules");
local _ = l_ReplicatedStorage_0:WaitForChild("Variables"):WaitForChild("Experiments");
local l_Controllers_0 = l_Modules_0:WaitForChild("Controllers");
local l_Configs_0 = l_Modules_0:WaitForChild("Configs");
local _ = l_Modules_0:WaitForChild("Shared");
local v12 = l_RunService_0:IsStudio();
local v13 = string.gsub("   _____ _   _ _____ _____  ______ _____    _____  _    _ ______ _       _____ _ \n  / ____| \\ | |_   _|  __ \\|  ____|  __ \\  |  __ \\| |  | |  ____| |     / ____| |\n | (___ |  \\| | | | | |__) | |__  | |__) | | |  | | |  | | |__  | |    | (___ | |\n  \\___ \\|   ` | | | |  ___/|  __| |  _  /  | |  | | |  | |  __| | |     \\___ \\| |\n  ____) | |\\  |_| |_| |    | |____| | \\ \\  | |__| | |__| | |____| |____ ____) |_|\n |_____/|_| \\_|_____|_|    |______|_|  \\_\\ |_____/ \\____/|______|______|_____/(_)\n( -_\226\128\162)\226\150\132\239\184\187\227\131\134\216\173\217\131\217\128\226\148\129\228\184\128\240\159\146\165                                                \240\159\146\165\226\149\190\226\148\129\226\149\164\227\131\135\226\149\166\239\184\187(\226\128\162_- )\n", " ", "\194\160");
v0.InitializeBaseFramework = function(_, v15) --[[ Line: 45 ]] --[[ Name: InitializeBaseFramework ]]
    -- upvalues: v0 (copy), l_RunService_0 (copy), l_MarketplaceService_0 (copy), l_ReplicatedStorage_0 (copy), l_Controllers_0 (copy), l_Configs_0 (copy), l_LocalPlayer_0 (copy), l_SoundService_0 (copy), l_TestService_0 (copy), v13 (copy), v12 (copy)
    local v16 = os.clock();
    if v0._initialized or v0._initializing then
        return;
    else
        v0._initializing = true;
        local v17 = 0;
        local v18 = 0;
        local v19 = 0;
        local v20 = {};
        local v21 = {};
        local v22 = nil;
        local function v24() --[[ Line: 68 ]] --[[ Name: updateLoadingScreenProgress ]]
            -- upvalues: v17 (ref), v18 (ref), v19 (ref), v15 (copy)
            local v23 = v17 / 21 + v18 / 16 + 1 + v19;
            v15(v23 / 4);
        end;
        repeat
            l_RunService_0.Heartbeat:Wait();
        until game:IsLoaded();
        v24();
        local l_status_0, l_result_0 = pcall(l_MarketplaceService_0.GetProductInfo, l_MarketplaceService_0, game.PlaceId);
        if l_status_0 then
            v22 = l_result_0.Updated;
        end;
        l_status_0 = function(v27) --[[ Line: 88 ]] --[[ Name: t_require ]]
            -- upvalues: v20 (copy), v17 (ref), v24 (copy)
            local v28 = os.clock();
            local v29 = require(v27);
            local v30 = os.clock() - v28;
            if v30 > 1 then
                table.insert(v20, (("%*: %* sec."):format(v27.Name, v30)));
            end;
            v17 = v17 + 1;
            v24();
            return v29;
        end;
        l_result_0 = function(v31, v32, ...) --[[ Line: 104 ]] --[[ Name: t_call ]]
            -- upvalues: v18 (ref), v21 (copy), v24 (copy)
            local v33 = os.clock();
            v32(...);
            v18 = v18 + 1;
            local v34 = os.clock() - v33;
            if v34 > 1 then
                table.insert(v21, (("%*: %* sec."):format(v31, v34)));
            end;
            v24();
        end;
        l_result_0("ClientData", l_status_0(script.ClientData).Init);
        local v35 = l_status_0(l_ReplicatedStorage_0.Modules.Shared:WaitForChild("SharedConstants"));
        local v36 = l_status_0(l_Controllers_0:WaitForChild("UIController"));
        local v37 = l_status_0(l_Controllers_0:WaitForChild("ToolController"));
        local v38 = l_status_0(l_Controllers_0:WaitForChild("AbilityController"));
        local v39 = l_status_0(l_Controllers_0:WaitForChild("CrosshairController"));
        local v40 = l_status_0(l_Controllers_0:WaitForChild("CharacterController"));
        local v41 = l_status_0(l_Controllers_0:WaitForChild("PreloadHandler"));
        local v42 = l_status_0(l_Controllers_0:WaitForChild("MiscRemoteListener"));
        local _ = l_status_0(l_Controllers_0:WaitForChild("MatchController"));
        local v44 = l_status_0(l_Controllers_0:WaitForChild("PingController"));
        local v45 = l_status_0(l_Controllers_0:WaitForChild("ChatController"));
        local v46 = l_status_0(l_Controllers_0:WaitForChild("EnvironmentalSound"));
        local v47 = l_status_0(l_Configs_0:WaitForChild("Settings"):WaitForChild("SettingsMain"));
        local v48 = l_status_0(l_Controllers_0:WaitForChild("InventoryController"));
        local v49 = l_status_0(l_Controllers_0:WaitForChild("StoreController"));
        local v50 = l_status_0(l_Controllers_0:WaitForChild("ClientMatchmaking"));
        local v51 = l_status_0(l_Controllers_0:WaitForChild("LobbyController"));
        local v52 = l_status_0(l_Controllers_0:WaitForChild("GamemodeController"));
        l_result_0("CrosshairController", v39.Setup, v39);
        l_result_0("ToolController", v37.Init, v37);
        l_result_0("AbilityController", v38.Init);
        l_result_0("UIController", v36.Init, v36);
        l_result_0("PreloadHandler", v41.Preload, v41, function(v53) --[[ Line: 148 ]]
            -- upvalues: v19 (ref), v24 (copy)
            v19 = v53;
            v24();
        end);
        l_result_0("EnvironmentalSound", v46.Init);
        l_result_0("MiscRemoteListener", v42.Init, v42);
        l_result_0("PingController", v44.Bind, v44);
        l_result_0("ChatController", v45.Init, v45);
        l_result_0("SettingsMain", v47.Init);
        l_result_0("InventoryController", v48.Init);
        l_result_0("StoreController", v49.Init);
        l_result_0("ClientMatchmaking", v50.Init);
        l_result_0("LobbyController", v51.Init);
        l_result_0("GamemodeController", v52.Init);
        l_status_0(l_Controllers_0:WaitForChild("MapVoteController"));
        l_status_0(l_Controllers_0:WaitForChild("WeaponController"):WaitForChild("Gun"));
        local v54 = false;
        local v55 = nil;
        local function v57(v56) --[[ Line: 166 ]] --[[ Name: InitCharacter ]]
            -- upvalues: v54 (ref), v55 (ref), v40 (copy)
            v54 = true;
            if v55 then
                v55:Cleanup();
            end;
            v55 = v40.new(v56);
            v55:Run();
        end;
        l_LocalPlayer_0.CharacterAdded:Connect(v57);
        if l_LocalPlayer_0.Character and not v54 then
            v57(l_LocalPlayer_0.Character);
        end;
        game.OnClose = function() --[[ Line: 182 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), l_SoundService_0 (ref)
            if l_ReplicatedStorage_0.Variables.Client.ClRagequit.Value then
                local l_RageQuit_0 = l_SoundService_0.Game.Local.Notifications.RageQuit;
                l_RageQuit_0:Play();
                task.wait(l_RageQuit_0.TimeLength);
            end;
        end;
        local v59 = game.PlaceId == v35.PlaceIDs.Testing;
        local v60 = game.PlaceId == v35.PlaceIDs.Hotfix;
        local v61 = os.clock() - v16;
        l_TestService_0:Message(table.concat({
            "", 
            v13, 
            "SNIPER DUELS Client Framework compiled successfully.", 
            "===================================================================================", 
            ("Branch: %*"):format(v12 and "Studio" or v60 and "Hotfix" or v59 and "Testing" or "Production"), 
            ("Total time taken: %* sec."):format(v61), 
            ("Place version: %*"):format((tostring(game.PlaceVersion))), 
            ("Client version: %*"):format((getfenv().version())), 
            ("Release: %*"):format(v22), 
            ("Now: %*"):format((DateTime.now():ToIsoDate())), 
            "===================================================================================", 
            #v20 == 0 and "No dependencies took longer than 1 second to load!" or ("Dependencies that took longer than 1 second to load: \n %*"):format((table.concat(v20, "\n "))), 
            #v21 == 0 and "No dependencies took longer than 1 second to run!" or ("Dependencies that took longer than 1 second to run: \n %*"):format((table.concat(v21, "\n "))), 
            "==================================================================================="
        }, "\n"));
        l_ReplicatedStorage_0.Remotes.ClientLoadingFinished:FireServer();
        v0._initialized = true;
        v0._initializing = false;
        return;
    end;
end;
return v0;