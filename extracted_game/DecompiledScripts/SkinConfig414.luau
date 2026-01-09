local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0.Modules.Shared.EliminationRewards);
local v2 = {};
local function v6(v3) --[[ Line: 53 ]] --[[ Name: clearSurfaceAppearances ]]
    for _, v5 in pairs(v3:GetChildren()) do
        if v5:IsA("SurfaceAppearance") then
            v5:Destroy();
        end;
    end;
end;
local function v18(v7, v8) --[[ Line: 59 ]] --[[ Name: applyReskin ]]
    -- upvalues: v6 (copy)
    if not v8 then
        error("applyReskin->No surface appearance directory given");
        return;
    elseif not v7 then
        error("applyReskin->No tool given");
        return;
    else
        for _, v10 in pairs(v8:GetChildren()) do
            local v11 = string.split(v10.Name, ",");
            for _, v13 in pairs(v11) do
                local v14 = string.split(v13, "/");
                local l_FirstChild_0 = v7.Gun.Object.FirstPerson:FindFirstChild(v14[1]);
                if not l_FirstChild_0 then
                    warn("Couldn't resolve path for " .. v13);
                else
                    if #v14 > 1 then
                        for v16 = 2, #v14 do
                            local l_l_FirstChild_0_FirstChild_0 = l_FirstChild_0:FindFirstChild(v14[v16]);
                            if l_l_FirstChild_0_FirstChild_0 then
                                l_FirstChild_0 = l_l_FirstChild_0_FirstChild_0;
                            else
                                warn("Couldn't resolve skin pathname " .. v13);
                                break;
                            end;
                        end;
                    end;
                    if l_FirstChild_0 then
                        v6(l_FirstChild_0);
                        v10:Clone().Parent = l_FirstChild_0;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
local function v30(v19, v20) --[[ Line: 98 ]] --[[ Name: applyKnifeReskin ]]
    -- upvalues: v6 (copy)
    if not v20 then
        error("applyReskin->No surface appearance directory given");
        return;
    elseif not v19 then
        error("applyReskin->No tool given");
        return;
    else
        for _, v22 in pairs(v20:GetChildren()) do
            local v23 = string.split(v22.Name, ",");
            for _, v25 in pairs(v23) do
                local v26 = string.split(v25, "/");
                local l_FirstChild_1 = v19.Knife:FindFirstChild(v26[1]);
                if not l_FirstChild_1 then
                    warn("Couldn't resolve path for " .. v25);
                else
                    if #v26 > 1 then
                        for v28 = 2, #v26 do
                            local l_l_FirstChild_1_FirstChild_0 = l_FirstChild_1:FindFirstChild(v26[v28]);
                            if l_l_FirstChild_1_FirstChild_0 then
                                l_FirstChild_1 = l_l_FirstChild_1_FirstChild_0;
                            else
                                warn("Couldn't resolve skin pathname " .. v25);
                                break;
                            end;
                        end;
                    end;
                    if l_FirstChild_1 then
                        v6(l_FirstChild_1);
                        v22:Clone().Parent = l_FirstChild_1;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
local function v36(v31, v32) --[[ Line: 137 ]] --[[ Name: applyTrueCol ]]
    for _, v34 in pairs(v31.Gun.Object:GetDescendants()) do
        if v34:IsA("SurfaceAppearance") then
            v34:Destroy();
        elseif v34:IsA("BasePart") then
            v34.Material = Enum.Material.Neon;
        end;
    end;
    local l_Highlight_0 = Instance.new("Highlight");
    l_Highlight_0.Adornee = v31.Gun.Object.FirstPerson;
    l_Highlight_0.DepthMode = Enum.HighlightDepthMode.Occluded;
    l_Highlight_0.FillColor = v32 == "white" and Color3.fromRGB(239, 239, 239) or Color3.fromRGB(29, 29, 29);
    l_Highlight_0.FillTransparency = 0;
    l_Highlight_0.OutlineColor = v32 == "white" and Color3.fromRGB(29, 29, 29) or Color3.fromRGB(239, 239, 239);
    l_Highlight_0.OutlineTransparency = 0;
    l_Highlight_0.Parent = v31.Gun.Object.FirstPerson;
    v31:SetAttribute("ShellCustom", v32 == "white" and "TrueWhite" or "TrueBlack");
end;
local function v42(v37, v38) --[[ Line: 158 ]] --[[ Name: applyTrueColMelee ]]
    for _, v40 in pairs(v37.Knife:GetDescendants()) do
        if v40:IsA("SurfaceAppearance") then
            v40:Destroy();
        elseif v40:IsA("BasePart") then
            v40.Material = Enum.Material.Neon;
        end;
    end;
    local l_Highlight_1 = Instance.new("Highlight");
    l_Highlight_1.Adornee = v37.Knife;
    l_Highlight_1.DepthMode = Enum.HighlightDepthMode.Occluded;
    l_Highlight_1.FillColor = v38 == "white" and Color3.fromRGB(239, 239, 239) or Color3.fromRGB(29, 29, 29);
    l_Highlight_1.FillTransparency = 0;
    l_Highlight_1.OutlineColor = v38 == "white" and Color3.fromRGB(29, 29, 29) or Color3.fromRGB(239, 239, 239);
    l_Highlight_1.OutlineTransparency = 0;
    l_Highlight_1.Parent = v37.Knife;
end;
local function v45(v43) --[[ Line: 177 ]] --[[ Name: applyInvert ]]
    local l_Highlight_2 = Instance.new("Highlight");
    l_Highlight_2.Adornee = v43.Gun.Object.FirstPerson;
    l_Highlight_2.DepthMode = Enum.HighlightDepthMode.Occluded;
    l_Highlight_2.FillColor = Color3.fromRGB(120, 120, 120);
    l_Highlight_2.FillTransparency = -1.25;
    l_Highlight_2.OutlineColor = Color3.fromRGB(145, 145, 145);
    l_Highlight_2.OutlineTransparency = -10;
    l_Highlight_2.Parent = v43.Gun.Object.FirstPerson;
end;
local function v51(v46) --[[ Line: 190 ]] --[[ Name: applyTrueInvert ]]
    v46.Gun.Object.FirstPerson.Magazine.Bullet_1:Destroy();
    v46.Gun.Object.FirstPerson.Magazine.Bullet_2:Destroy();
    for _, v48 in pairs(v46.Gun.Object:GetDescendants()) do
        if v48:IsA("BasePart") and v48.Transparency < 1 then
            v48.Transparency = 0.999;
        end;
    end;
    local l_Highlight_3 = Instance.new("Highlight");
    l_Highlight_3.Adornee = v46.Gun.Object.FirstPerson;
    l_Highlight_3.DepthMode = Enum.HighlightDepthMode.Occluded;
    l_Highlight_3.FillColor = Color3.fromRGB(122, 122, 122);
    l_Highlight_3.FillTransparency = -1.5;
    l_Highlight_3.OutlineColor = Color3.fromRGB(117, 117, 117);
    l_Highlight_3.OutlineTransparency = -1000000;
    l_Highlight_3.Parent = v46.Gun.Object.FirstPerson;
    local l_Humanoid_0 = Instance.new("Humanoid");
    l_Humanoid_0.Name = "Effect";
    l_Humanoid_0.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    l_Humanoid_0.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
    l_Humanoid_0.MaxHealth = 0;
    l_Humanoid_0.Health = 0;
    l_Humanoid_0.BreakJointsOnDeath = false;
    l_Humanoid_0.EvaluateStateMachine = false;
    l_Humanoid_0.RequiresNeck = false;
    l_Humanoid_0.Parent = v46.Gun.Object.FirstPerson;
end;
local function v55(v52) --[[ Line: 221 ]] --[[ Name: applyReflectance ]]
    for _, v54 in pairs(v52.Gun.Object:GetDescendants()) do
        if v54:IsA("SurfaceAppearance") then
            v54:Destroy();
        elseif v54:IsA("BasePart") then
            v54.Material = Enum.Material.SmoothPlastic;
            v54.Reflectance = 1;
        end;
    end;
    v52:SetAttribute("ShellCustom", "Reflectance");
end;
local function v60(v56, v57) --[[ Line: 234 ]] --[[ Name: applyPartColor ]]
    for _, v59 in pairs(v56.Gun.Object:GetDescendants()) do
        if (v59:IsA("BasePart") or v59:IsA("UnionOperation")) and v59:HasTag("ApplyPartColor") then
            v59.Color = v57;
        end;
    end;
end;
local _ = function(v61, v62) --[[ Line: 242 ]] --[[ Name: applyChildren ]]
    local v63 = v62:Clone();
    for _, v65 in v63:GetChildren() do
        v65.Parent = v61;
    end;
    v63:Destroy();
end;
v2.Rarities = table.freeze({
    [1] = "Common", 
    [2] = "Uncommon", 
    [3] = "Rare", 
    [4] = "Legendary", 
    [5] = "Epic", 
    [6] = "Knife", 
    [7] = "Secret", 
    [8] = "Collectable"
});
v2.SkinConditionValues = table.freeze({
    MintCondition = 0.1, 
    StandardIssue = 0.55, 
    WellWorn = 1
});
v2.SkinConditionAbbreviations = table.freeze({
    MintCondition = "MC", 
    StandardIssue = "SI", 
    WellWorn = "WW"
});
v2.SkinConditionNiceNames = table.freeze({
    MintCondition = "Mint Condition", 
    StandardIssue = "Standard Issue", 
    WellWorn = "Well Worn"
});
v2.FragTrakrTypeNames = table.freeze({
    Kills = "Kills", 
    HeadshotKills = "Headshot Kills", 
    NoscopeKills = "Noscope Kills", 
    QuickscopeKills = "Quickscope Kills", 
    LowerBodyKills = "Lower Body Kills"
});
v2.KillEffects = table.freeze({
    "Darkheart", 
    "Cash"
});
v2.TracerEffects = table.freeze({
    "Surge", 
    "Binary", 
    "Loveshot", 
    "Omega", 
    "Voidcry", 
    "Inferno", 
    "Starbound", 
    "Blacklight", 
    "Plagueborn", 
    "VoidGrasp", 
    "Magician", 
    "Shock", 
    "NoxNostra", 
    "AstralPlain", 
    "Cryptic", 
    "RedMist", 
    "Ascended", 
    "Sakura", 
    "ArcticBreeze", 
    "AuroraBorealis", 
    "Giftsplosion", 
    "Nebuleum", 
    "Radiance"
});
v2.AvailableFragTrakrs = {
    Sniper = {
        "Kills", 
        "HeadshotKills", 
        "NoscopeKills", 
        "QuickscopeKills", 
        "LowerBodyKills"
    }, 
    Knife = {
        "Kills"
    }
};
v2.FragTrakrIcons = {
    Kills = v1[0].Icon, 
    HeadshotKills = v1[1].Icon, 
    NoscopeKills = v1[2].Icon, 
    QuickscopeKills = v1[3].Icon, 
    LowerBodyKills = v1[0].Icon
};
v2.RaritiesConfig = {
    Common = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(244, 244, 244)), 
            ColorSequenceKeypoint.new(0.0917, Color3.fromRGB(223, 223, 223)), 
            ColorSequenceKeypoint.new(0.542, Color3.fromRGB(181, 181, 181)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 130, 130))
        }), 
        BaseColor = Color3.fromRGB(181, 181, 181)
    }, 
    Uncommon = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(229, 240, 187)), 
            ColorSequenceKeypoint.new(0.187, Color3.fromRGB(177, 238, 107)), 
            ColorSequenceKeypoint.new(0.429, Color3.fromRGB(162, 218, 98)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(102, 138, 62))
        }), 
        BaseColor = Color3.fromRGB(177, 238, 107)
    }, 
    Rare = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(162, 206, 236)), 
            ColorSequenceKeypoint.new(0.121, Color3.fromRGB(103, 193, 235)), 
            ColorSequenceKeypoint.new(0.486, Color3.fromRGB(100, 189, 229)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(79, 108, 176))
        }), 
        BaseColor = Color3.fromRGB(79, 108, 176)
    }, 
    Legendary = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(216, 167, 232)), 
            ColorSequenceKeypoint.new(0.123, Color3.fromRGB(208, 137, 232)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 101, 171))
        }), 
        BaseColor = Color3.fromRGB(208, 137, 232)
    }, 
    Epic = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(252, 230, 174)), 
            ColorSequenceKeypoint.new(0.476, Color3.fromRGB(252, 181, 17)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(213, 167, 51))
        }), 
        BaseColor = Color3.fromRGB(252, 181, 17)
    }, 
    Knife = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(229, 149, 164)), 
            ColorSequenceKeypoint.new(0.211, Color3.fromRGB(229, 86, 92)), 
            ColorSequenceKeypoint.new(0.647, Color3.fromRGB(229, 46, 46)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 22, 22))
        }), 
        BaseColor = Color3.fromRGB(229, 46, 46)
    }, 
    Secret = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)), 
            ColorSequenceKeypoint.new(0.211, Color3.fromRGB(80, 80, 80)), 
            ColorSequenceKeypoint.new(0.647, Color3.fromRGB(53, 53, 53)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 90, 90))
        }), 
        BaseColor = Color3.fromRGB(53, 53, 53)
    }, 
    Collectable = {
        UIBtn_ColorGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(171, 162, 240)), 
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(103, 139, 218)), 
            ColorSequenceKeypoint.new(1, Color3.fromRGB(159, 183, 248))
        }), 
        BaseColor = Color3.fromRGB(103, 139, 218)
    }
};
v2.Skins = {
    DefaultSniper = {
        WeaponType = "Gun", 
        NiceName = "Default", 
        ImageID = "rbxassetid://115017985373243", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 1, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            0
        }, 
        ApplyFunc = nil
    }, 
    DefaultKnife = {
        WeaponType = "Knife", 
        NiceName = "Default", 
        ImageID = "rbxassetid://73300788107858", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 1, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            0
        }, 
        ApplyFunc = nil
    }, 
    Flames = {
        WeaponType = "Gun", 
        NiceName = "Flames", 
        ImageID = "rbxassetid://79656420970305", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v67, v68) --[[ Line: 448 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v67, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.Flames[v68]);
        end
    }, 
    SnakeSkin = {
        WeaponType = "Gun", 
        NiceName = "Snake Skin", 
        ImageID = "rbxassetid://97962245541226", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v69, v70) --[[ Line: 466 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v69, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.SnakeSkin[v70]);
        end
    }, 
    GreenStream = {
        WeaponType = "Gun", 
        NiceName = "Green Stream", 
        ImageID = "rbxassetid://120054666051532", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v71, v72) --[[ Line: 484 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v71, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.GreenStream[v72]);
        end
    }, 
    Lightning = {
        WeaponType = "Gun", 
        NiceName = "Lightning", 
        ImageID = "rbxassetid://83551310146503", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v73, v74) --[[ Line: 502 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v73, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.Lightning[v74]);
        end
    }, 
    CrimeScene = {
        WeaponType = "Gun", 
        NiceName = "Crime Scene", 
        ImageID = "rbxassetid://132556039106692", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v75, v76) --[[ Line: 520 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v75, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.CrimeScene[v76]);
        end
    }, 
    VanillaAWP = {
        WeaponType = "Gun", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://122466302385690", 
        CaseAssociation = "Release Case", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v77, v78) --[[ Line: 539 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v77, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.VanillaAWP[v78]);
        end
    }, 
    AWP_Bubblegum = {
        WeaponType = "Gun", 
        NiceName = "Bubblegum", 
        ImageID = "rbxassetid://99200765919446", 
        CaseAssociation = "Release Case", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v79, v80) --[[ Line: 556 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v79, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.Bubblegum[v80]);
        end
    }, 
    VanillaIntervention = {
        WeaponType = "Gun", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://87094546056084", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v81, v82) --[[ Line: 576 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v81, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.VanillaIntervention[v82]);
        end
    }, 
    Apex = {
        WeaponType = "Gun", 
        NiceName = "Apex", 
        ImageID = "rbxassetid://96644935130227", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v83, v84) --[[ Line: 596 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v83, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.Apex[v84]);
        end
    }, 
    SunsetRunner = {
        WeaponType = "Gun", 
        NiceName = "Sunset Runner", 
        ImageID = "rbxassetid://107897322082412", 
        CaseAssociation = "Release Case", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v85, v86) --[[ Line: 616 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v85, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.SunsetRunner[v86]);
        end
    }, 
    Wood = {
        WeaponType = "Gun", 
        NiceName = "Wood", 
        ImageID = "rbxassetid://118730281707353", 
        CaseAssociation = "Pre-Alpha 2025 Reward", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v87, _) --[[ Line: 639 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v87, l_ReplicatedStorage_0.Assets.SkinAssets.Etc.Wood.MintCondition);
        end
    }, 
    BlackAndYellow = {
        WeaponType = "Gun", 
        NiceName = "Black and Yellow", 
        ImageID = "rbxassetid://1450802602", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v89, v90) --[[ Line: 657 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v89, l_ReplicatedStorage_0.Assets.SkinAssets.Etc.BlackAndYellow[v90]);
        end
    }, 
    AWP_RainbowRunner = {
        WeaponType = "Gun", 
        NiceName = "Rainbow Runner", 
        ImageID = "rbxassetid://80967378021620", 
        CaseAssociation = "BOMBLINE Top Elite Reward", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v91, v92) --[[ Line: 677 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v91, l_ReplicatedStorage_0.Assets.SkinAssets.Etc.AWP_RainbowRunner[v92]);
        end
    }, 
    AWP_Broly = {
        WeaponType = "Gun", 
        NiceName = "Broly Awesome.", 
        ImageID = "rbxassetid://129117752210279", 
        CaseAssociation = "Dude broly is so cool.", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v93, v94) --[[ Line: 697 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v93, l_ReplicatedStorage_0.Assets.SkinAssets.Etc.Broly[v94]);
        end
    }, 
    RetroSlop = {
        WeaponType = "Gun", 
        NiceName = "Retroslop", 
        ImageID = "rbxassetid://73453081572173", 
        CaseAssociation = "Release 2025 Collectable", 
        OriginalTool = "RetroSlop", 
        OriginalWeaponName = "Classic", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }
    }, 
    RetroSlop_Red = {
        WeaponType = "Gun", 
        NiceName = "Retroslop", 
        ImageID = "rbxassetid://129588734847446", 
        CaseAssociation = "Release 2025 Collectable", 
        OriginalTool = "RetroSlop", 
        OriginalWeaponName = "Classic", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v95, _) --[[ Line: 743 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v60 (copy)
            v60(v95, Color3.fromRGB(208, 50, 50));
        end
    }, 
    RetroSlop_Green = {
        WeaponType = "Gun", 
        NiceName = "Retroslop", 
        ImageID = "rbxassetid://115078866432026", 
        CaseAssociation = "Release 2025 Collectable", 
        OriginalTool = "RetroSlop", 
        OriginalWeaponName = "Classic", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v97, _) --[[ Line: 765 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v60 (copy)
            v60(v97, Color3.fromRGB(54, 189, 39));
        end
    }, 
    RetroSlop_Blue = {
        WeaponType = "Gun", 
        NiceName = "Retroslop", 
        ImageID = "rbxassetid://90538679798319", 
        CaseAssociation = "Release 2025 Collectable", 
        OriginalTool = "RetroSlop", 
        OriginalWeaponName = "Classic", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v99, _) --[[ Line: 787 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v60 (copy)
            v60(v99, Color3.fromRGB(28, 142, 218));
        end
    }, 
    RetroSlop_Yellow = {
        WeaponType = "Gun", 
        NiceName = "Retroslop", 
        ImageID = "rbxassetid://133033212868666", 
        CaseAssociation = "Release 2025 Collectable", 
        OriginalTool = "RetroSlop", 
        OriginalWeaponName = "Classic", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v101, _) --[[ Line: 809 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v60 (copy)
            v60(v101, Color3.fromRGB(218, 182, 39));
        end
    }, 
    RetroSlop_Pink = {
        WeaponType = "Gun", 
        NiceName = "Retroslop", 
        ImageID = "rbxassetid://109424953757009", 
        CaseAssociation = "Release 2025 Collectable", 
        OriginalTool = "RetroSlop", 
        OriginalWeaponName = "Classic", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v103, _) --[[ Line: 831 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v60 (copy)
            v60(v103, Color3.fromRGB(204, 132, 217));
        end
    }, 
    AWP_FrankenAWP = {
        WeaponType = "Gun", 
        NiceName = "FrankenAWP", 
        ImageID = "rbxassetid://102758354594754", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Halloween 2025 Collectable</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        CannotHaveFestive = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v105, v106) --[[ Line: 855 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v105, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.FrankenAWP.Style1[v106]);
        end
    }, 
    AWP_FrankenAWP_Style2 = {
        WeaponType = "Gun", 
        NiceName = "FrankenAWP", 
        ImageID = "rbxassetid://138211467299927", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Halloween 2025 Collectable</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v107, v108) --[[ Line: 875 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v107, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.FrankenAWP.Style2[v108]);
        end
    }, 
    Intervention_HallowsPunisher = {
        WeaponType = "Gun", 
        NiceName = "Hallows Punisher", 
        ImageID = "rbxassetid://122501752273549", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Halloween 2025 Collectable</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v109, v110) --[[ Line: 895 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v109, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.HallowsPunisher.Style1[v110]);
        end
    }, 
    Intervention_HallowsPunisher_Style2 = {
        WeaponType = "Gun", 
        NiceName = "Hallows Punisher", 
        ImageID = "rbxassetid://126506799611384", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Halloween 2025 Collectable</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v111, v112) --[[ Line: 915 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v111, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.HallowsPunisher.Style2[v112]);
        end
    }, 
    Mummy = {
        WeaponType = "Gun", 
        NiceName = "Mummy", 
        ImageID = "rbxassetid://96001791803845", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v113, v114) --[[ Line: 934 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v113, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Mummy[v114]);
        end
    }, 
    Stalker = {
        WeaponType = "Gun", 
        NiceName = "Stalker", 
        ImageID = "rbxassetid://73067911008322", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v115, v116) --[[ Line: 952 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v115, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Stalker[v116]);
        end
    }, 
    Zombie = {
        WeaponType = "Gun", 
        NiceName = "Zombie", 
        ImageID = "rbxassetid://116146368083648", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v117, v118) --[[ Line: 970 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v117, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Zombie[v118]);
        end
    }, 
    Catseye = {
        WeaponType = "Gun", 
        NiceName = "Crimson Catseye", 
        ImageID = "rbxassetid://88493321668140", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v119, v120) --[[ Line: 988 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v119, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Catseye[v120]);
        end
    }, 
    VampireHunter = {
        WeaponType = "Gun", 
        NiceName = "Vampire Hunter", 
        ImageID = "rbxassetid://129676161983011", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v121, v122) --[[ Line: 1006 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v121, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.VampireHunter[v122]);
        end
    }, 
    Cauldron = {
        WeaponType = "Gun", 
        NiceName = "Cauldron", 
        ImageID = "rbxassetid://71478201523636", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v123, v124) --[[ Line: 1024 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v123, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Cauldron[v124]);
        end
    }, 
    AWP_WhiteSpiral = {
        WeaponType = "Gun", 
        NiceName = "White Spiral", 
        ImageID = "rbxassetid://89484693451229", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v125, v126) --[[ Line: 1042 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v125, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.WhiteSpiralAWP[v126]);
        end
    }, 
    AWP_Bewitched = {
        WeaponType = "Gun", 
        NiceName = "Bewitched", 
        ImageID = "rbxassetid://117672755746996", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v127, v128) --[[ Line: 1060 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v127, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Bewitched[v128]);
        end
    }, 
    Intervention_Reaper = {
        WeaponType = "Gun", 
        NiceName = "Reaper", 
        ImageID = "rbxassetid://96265329396650", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v129, v130) --[[ Line: 1078 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v129, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Reaper[v130]);
        end
    }, 
    AWP_RedSpiral = {
        WeaponType = "Gun", 
        NiceName = "Red Spiral", 
        ImageID = "rbxassetid://72032248299113", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v131, v132) --[[ Line: 1096 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v131, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.RedSpiralAWP[v132]);
        end
    }, 
    Intervention_BlackKnight = {
        WeaponType = "Gun", 
        NiceName = "Black Knight", 
        ImageID = "rbxassetid://120820219008378", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v133, v134) --[[ Line: 1114 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v133, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.BlackKnight[v134]);
        end
    }, 
    Bayonet_CandyCorn = {
        WeaponType = "Knife", 
        NiceName = "Candy Corn", 
        ImageID = "rbxassetid://112046487211551", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v135, v136) --[[ Line: 1133 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v135, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Knives.CandyCorn[v136]);
        end
    }, 
    Bayonet_Cultist = {
        WeaponType = "Knife", 
        NiceName = "Cultist", 
        ImageID = "rbxassetid://92071651102284", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v137, v138) --[[ Line: 1153 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v137, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Knives.Cultist[v138]);
        end
    }, 
    Bayonet_Vampiric = {
        WeaponType = "Knife", 
        NiceName = "Vampiric", 
        ImageID = "rbxassetid://74254417900271", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v139, v140) --[[ Line: 1172 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v139, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Knives.Vampiric[v140]);
        end
    }, 
    Bayonet_ZombieSlayer = {
        WeaponType = "Knife", 
        NiceName = "Zombie Slayer", 
        ImageID = "rbxassetid://128675624394663", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v141, v142) --[[ Line: 1191 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v141, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.Knives.ZombieSlayer[v142]);
        end
    }, 
    AWP_Elementist = {
        WeaponType = "Gun", 
        NiceName = "Elementalist", 
        ImageID = "rbxassetid://72283834159431", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v143, _) --[[ Line: 1212 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: l_ReplicatedStorage_0 (copy), v18 (copy)
            local l_ElementistAWP_0 = l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.ElementistAWP;
            l_ElementistAWP_0.EssenceFX.Essence:Clone().Parent = v143.Gun.Object.FirstPerson.Base;
            v18(v143, l_ElementistAWP_0.MintCondition);
        end
    }, 
    AWP_Elementist_Purple = {
        WeaponType = "Gun", 
        NiceName = "Umbr-Elementalist", 
        ImageID = "rbxassetid://106505827651276", 
        CaseAssociation = "<font color=\"rgb(255, 145, 0)\">Hallows Basket 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v146, _) --[[ Line: 1238 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: l_ReplicatedStorage_0 (copy), v18 (copy)
            local l_ElementistAWP_Purple_0 = l_ReplicatedStorage_0.Assets.SkinAssets.Event.Halloween2025.ElementistAWP_Purple;
            l_ElementistAWP_Purple_0.EssenceFX.Essence:Clone().Parent = v146.Gun.Object.FirstPerson.Base;
            v18(v146, l_ElementistAWP_Purple_0.MintCondition);
        end
    }, 
    Executioner_AsciiWhite = {
        WeaponType = "Gun", 
        NiceName = "Ascii White", 
        ImageID = "rbxassetid://90196192359178", 
        CaseAssociation = "December 2025 Collectable", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Executioner", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v149, v150) --[[ Line: 1266 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v149, l_ReplicatedStorage_0.Assets.SkinAssets.Collectables.NovDec2025.AsciiWhite[v150]);
            v149.Gun.Object.FirstPerson.Compensator.Transparency = 1;
            v149.Gun.Object.FirstPerson.LongBarrel.Transparency = 0;
            v149.Gun.Object.FirstPerson.Magazine.Magazine.Transparency = 1;
            v149.Gun.Object.FirstPerson.Magazine.ExtMagazine.Transparency = 0;
            v149.ToolHandle.FirePos.CFrame = CFrame.new(0.005, 0.466, -2.218) * CFrame.Angles(0, 1.5707963267948966, 0);
            v149.ToolHandle.Muzzle.CFrame = CFrame.new(0.005, 0.466, -2.218) * CFrame.Angles(0, 1.5707963267948966, 0);
        end
    }, 
    Executioner_Frostbite = {
        WeaponType = "Gun", 
        NiceName = "Frostbite", 
        ImageID = "rbxassetid://86323215932891", 
        CaseAssociation = "December 2025 Collectable", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Executioner", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 8, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v151, v152) --[[ Line: 1293 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v151, l_ReplicatedStorage_0.Assets.SkinAssets.Collectables.NovDec2025.Frostbite[v152]);
            v151.Gun.Object.FirstPerson.Compensator.Transparency = 1;
            v151.Gun.Object.FirstPerson.LongBarrel.Transparency = 0;
            v151.ToolHandle.FirePos.CFrame = CFrame.new(0.005, 0.466, -2.218) * CFrame.Angles(0, 1.5707963267948966, 0);
            v151.ToolHandle.Muzzle.CFrame = CFrame.new(0.005, 0.466, -2.218) * CFrame.Angles(0, 1.5707963267948966, 0);
        end
    }, 
    Tribal = {
        WeaponType = "Gun", 
        NiceName = "Tribal", 
        ImageID = "rbxassetid://70642864922217", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v153, v154) --[[ Line: 1317 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v153, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Tribal[v154]);
        end
    }, 
    Industrial = {
        WeaponType = "Gun", 
        NiceName = "Industrial", 
        ImageID = "rbxassetid://108958191125616", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v155, v156) --[[ Line: 1335 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v155, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Industrial[v156]);
        end
    }, 
    Tidal = {
        WeaponType = "Gun", 
        NiceName = "Tidal", 
        ImageID = "rbxassetid://123901893213148", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v157, v158) --[[ Line: 1353 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v157, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Tidal[v158]);
        end
    }, 
    DanceDance = {
        WeaponType = "Gun", 
        NiceName = "Dance Dance", 
        ImageID = "rbxassetid://124178547146990", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v159, v160) --[[ Line: 1371 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v159, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.DanceDance[v160]);
        end
    }, 
    AWP_Drifter = {
        WeaponType = "Gun", 
        NiceName = "Drifter", 
        ImageID = "rbxassetid://129522417207057", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v161, v162) --[[ Line: 1389 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v161, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Drifter[v162]);
        end
    }, 
    VanillaDeagle = {
        WeaponType = "Gun", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://111484974504797", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Deagle", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    VanillaShotgun = {
        WeaponType = "Gun", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://111484974504797", 
        OriginalTool = "Shotgun", 
        OriginalWeaponName = "Shotgun", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    AWP_Shogun = {
        WeaponType = "Gun", 
        NiceName = "Shogun", 
        ImageID = "rbxassetid://116188902740539", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v163, v164) --[[ Line: 1444 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v163, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Shogun[v164]);
        end
    }, 
    AWP_Dynasty = {
        WeaponType = "Gun", 
        NiceName = "Dynasty", 
        ImageID = "rbxassetid://93869105664575", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v165, v166) --[[ Line: 1464 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v165, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Dynasty[v166]);
        end
    }, 
    Intervention_Blossom = {
        WeaponType = "Gun", 
        NiceName = "Blossom", 
        ImageID = "rbxassetid://110834655827815", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v167, v168) --[[ Line: 1484 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v167, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Blossom[v168]);
        end
    }, 
    Survivor = {
        WeaponType = "Knife", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://99402450076338", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Survivor", 
        OriginalWeaponName = "Survivor", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Survivor_Bluesteel = {
        WeaponType = "Knife", 
        NiceName = "Bluesteel", 
        ImageID = "rbxassetid://115493900900708", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Survivor", 
        OriginalWeaponName = "Survivor", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v169, v170) --[[ Line: 1522 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v169, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Survivor.Bluesteel[v170]);
        end
    }, 
    Butterfly = {
        WeaponType = "Knife", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://95367192350154", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Butterfly_Venom = {
        WeaponType = "Knife", 
        NiceName = "Venom", 
        ImageID = "rbxassetid://89401417764194", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v171, v172) --[[ Line: 1559 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v171, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Butterfly.Venom[v172]);
        end
    }, 
    Butterfly_Frostbite = {
        WeaponType = "Knife", 
        NiceName = "Frostbite", 
        ImageID = "rbxassetid://130050086213125", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v173, v174) --[[ Line: 1578 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v173, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Butterfly.Frostbite[v174]);
        end
    }, 
    Butterfly_Darksteel = {
        WeaponType = "Knife", 
        NiceName = "Darksteel", 
        ImageID = "rbxassetid://121423640973645", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v175, v176) --[[ Line: 1598 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v175, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Butterfly.Darksteel[v176]);
        end
    }, 
    Butterfly_Cherry = {
        WeaponType = "Knife", 
        NiceName = "Cherry", 
        ImageID = "rbxassetid://132836217544888", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v177, v178) --[[ Line: 1617 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v177, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Butterfly.Cherry[v178]);
        end
    }, 
    Butterfly_Damascus = {
        WeaponType = "Knife", 
        NiceName = "Damascus", 
        ImageID = "rbxassetid://119025867730760", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v179, v180) --[[ Line: 1637 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v179, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Butterfly.Damascus[v180]);
        end
    }, 
    Karambit = {
        WeaponType = "Knife", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://83534643103877", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Karambit_Koi = {
        WeaponType = "Knife", 
        NiceName = "Koi", 
        ImageID = "rbxassetid://109091450154253", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v181, v182) --[[ Line: 1674 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v181, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Karambit.Koi[v182]);
        end
    }, 
    Karambit_Sakura = {
        WeaponType = "Knife", 
        NiceName = "Sakura", 
        ImageID = "rbxassetid://102642243883299", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v183, v184) --[[ Line: 1693 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v183, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Karambit.Sakura[v184]);
        end
    }, 
    Karambit_Viper = {
        WeaponType = "Knife", 
        NiceName = "Viper", 
        ImageID = "rbxassetid://98558897379776", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v185, v186) --[[ Line: 1712 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v185, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Karambit.Viper[v186]);
        end
    }, 
    Karambit_Aurora = {
        WeaponType = "Knife", 
        NiceName = "Aurora", 
        ImageID = "rbxassetid://77125719239919", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v187, v188) --[[ Line: 1732 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v187, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Karambit.Aurora[v188]);
        end
    }, 
    Karambit_Sunset = {
        WeaponType = "Knife", 
        NiceName = "Sunset", 
        ImageID = "rbxassetid://96102470439987", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v189, v190) --[[ Line: 1752 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v189, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Karambit.Sunset[v190]);
        end
    }, 
    Karambit_CaseHardened = {
        WeaponType = "Knife", 
        NiceName = "Case Hardened", 
        ImageID = "rbxassetid://134791627050971", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v191, v192) --[[ Line: 1772 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v191, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Karambit.CaseHardened[v192]);
        end
    }, 
    Katana_Vanilla = {
        WeaponType = "Knife", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://85127957571875", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Katana_Blacksteel = {
        WeaponType = "Knife", 
        NiceName = "Blacksteel", 
        ImageID = "rbxassetid://85892433544537", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v193, v194) --[[ Line: 1810 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v193, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Katana.Blacksteel[v194]);
        end
    }, 
    Katana_Cherry = {
        WeaponType = "Knife", 
        NiceName = "Cherry", 
        ImageID = "rbxassetid://121681965248447", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v195, v196) --[[ Line: 1829 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v195, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Katana.Cherry[v196]);
        end
    }, 
    Katana_Shogun = {
        WeaponType = "Knife", 
        NiceName = "Shogun", 
        ImageID = "rbxassetid://105457729925633", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v197, v198) --[[ Line: 1849 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v197, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Knives.Katana.Shogun[v198]);
        end
    }, 
    Katana_TrueBlack = {
        WeaponType = "Knife", 
        NiceName = "True Black", 
        ImageID = "rbxassetid://90814087440893", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v199, _) --[[ Line: 1869 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v42 (copy)
            v42(v199, "black");
        end
    }, 
    Katana_TrueWhite = {
        WeaponType = "Knife", 
        NiceName = "True White", 
        ImageID = "rbxassetid://120355045493642", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v201, _) --[[ Line: 1889 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v42 (copy)
            v42(v201, "white");
        end
    }, 
    Deagle_CaseHardened = {
        WeaponType = "Gun", 
        NiceName = "Case Hardened", 
        ImageID = "rbxassetid://87838992168265", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Deagle", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v203, v204) --[[ Line: 1909 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v203, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.DeagleCaseHardened[v204]);
        end
    }, 
    Deagle_Inverted = {
        WeaponType = "Gun", 
        NiceName = "Inverted", 
        ImageID = "rbxassetid://82587078131123", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Deagle", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v205, _) --[[ Line: 1929 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v45 (copy)
            v45(v205);
        end
    }, 
    Deagle_TrueInverted = {
        WeaponType = "Gun", 
        NiceName = "True Inverted", 
        ImageID = "rbxassetid://86360125898210", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Deagle", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v207, _) --[[ Line: 1949 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v51 (copy)
            v51(v207);
        end
    }, 
    Executioner_CaseHardened = {
        WeaponType = "Gun", 
        NiceName = "Case Hardened", 
        ImageID = "rbxassetid://85954642867555", 
        OriginalTool = "Deagle", 
        OriginalWeaponName = "Executioner", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v209, v210) --[[ Line: 1969 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v209, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.DeagleCaseHardened[v210]);
            v209.Gun.Object.FirstPerson.Compensator.Transparency = 1;
            v209.Gun.Object.FirstPerson.LongBarrel.Transparency = 0;
            v209.ToolHandle.FirePos.CFrame = CFrame.new(0.005, 0.466, -2.218) * CFrame.Angles(0, 1.5707963267948966, 0);
            v209.ToolHandle.Muzzle.CFrame = CFrame.new(0.005, 0.466, -2.218) * CFrame.Angles(0, 1.5707963267948966, 0);
        end
    }, 
    Intervention_Angelic = {
        WeaponType = "Gun", 
        NiceName = "Angelic", 
        ImageID = "rbxassetid://130783367365675", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v211, v212) --[[ Line: 1993 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v211, l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Angelic[v212]);
            local l_Barrel_0 = v211.Gun.Object.FirstPerson.Barrel;
            local v214 = l_ReplicatedStorage_0.Assets.SkinAssets.Case1.Angelic.Etc.FX.FXHolder:Clone();
            for _, v216 in v214:GetChildren() do
                v216.Parent = l_Barrel_0;
            end;
            v214:Destroy();
        end
    }, 
    Intervention_Inverted = {
        WeaponType = "Gun", 
        NiceName = "Inverted", 
        ImageID = "rbxassetid://92580813492181", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v217, v218) --[[ Line: 2015 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy), v45 (copy)
            v18(v217, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.VanillaIntervention[v218]);
            v45(v217);
        end
    }, 
    Intervention_TrueInverted = {
        WeaponType = "Gun", 
        NiceName = "True Inverted", 
        ImageID = "rbxassetid://132404009716407", 
        CaseAssociation = "Skin Case #1", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v219, v220) --[[ Line: 2037 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy), v51 (copy)
            v18(v219, l_ReplicatedStorage_0.Assets.SkinAssets.ReleaseCase.VanillaIntervention[v220]);
            v51(v219);
        end
    }, 
    AWP_Peppermint = {
        WeaponType = "Gun", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://76294797207951", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas 2025 Collectable</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        Rarity = 8, 
        ApplyFunc = function(v221, v222) --[[ Line: 2060 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v221, l_ReplicatedStorage_0.Assets.SkinAssets.Collectables.Christmas2025.AWP_Peppermint[v222]);
        end
    }, 
    Intervention_Peppermint = {
        WeaponType = "Gun", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://132714407314657", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas 2025 Collectable</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        Rarity = 8, 
        ApplyFunc = function(v223, v224) --[[ Line: 2080 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v223, l_ReplicatedStorage_0.Assets.SkinAssets.Collectables.Christmas2025.Intervention_Peppermint[v224]);
        end
    }, 
    NicePresent = {
        WeaponType = "Gun", 
        NiceName = "Nice Present", 
        ImageID = "rbxassetid://118829724764974", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v225, v226) --[[ Line: 2098 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v225, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.NicePresent[v226]);
        end
    }, 
    Glacial = {
        WeaponType = "Gun", 
        NiceName = "Glacial", 
        ImageID = "rbxassetid://97838468905033", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v227, v228) --[[ Line: 2116 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v227, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Glacial[v228]);
        end
    }, 
    Reindeer = {
        WeaponType = "Gun", 
        NiceName = "Reindeer", 
        ImageID = "rbxassetid://108035080444243", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 2, 
        ApplyFunc = function(v229, v230) --[[ Line: 2134 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v229, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Reindeer[v230]);
        end
    }, 
    FleurDeNoel = {
        WeaponType = "Gun", 
        NiceName = "Fleur De Noel", 
        ImageID = "rbxassetid://109616900126046", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v231, v232) --[[ Line: 2152 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v231, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.FleurDeNoel[v232]);
        end
    }, 
    NaughtyPresent = {
        WeaponType = "Gun", 
        NiceName = "Naughty Present", 
        ImageID = "rbxassetid://128341243874696", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v233, v234) --[[ Line: 2170 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v233, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.NaughtyPresent[v234]);
        end
    }, 
    Peppermint = {
        WeaponType = "Gun", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://131443154121884", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 3, 
        ApplyFunc = function(v235, v236) --[[ Line: 2188 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v235, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.StockPeppermint[v236]);
        end
    }, 
    AWP_Borealis = {
        WeaponType = "Gun", 
        NiceName = "Borealis", 
        ImageID = "rbxassetid://91108338964552", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v237, v238) --[[ Line: 2206 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v237, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Borealis[v238]);
        end
    }, 
    Intervention_EvergreenWinter = {
        WeaponType = "Gun", 
        NiceName = "Evergreen Winter", 
        ImageID = "rbxassetid://125641761692643", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 4, 
        ApplyFunc = function(v239, v240) --[[ Line: 2224 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v239, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.EvergreenWinter[v240]);
        end
    }, 
    Deagle_Snowflake = {
        WeaponType = "Gun", 
        NiceName = "Snowflake", 
        ImageID = "rbxassetid://103526358554075", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Deagle", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v241, v242) --[[ Line: 2242 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v241, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Snowflake[v242]);
        end
    }, 
    Intervention_Gingerbread = {
        WeaponType = "Gun", 
        NiceName = "Gingerbread", 
        ImageID = "rbxassetid://77379516289401", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v243, v244) --[[ Line: 2260 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v243, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Gingerbread[v244]);
        end
    }, 
    AWP_ArcticRecon = {
        WeaponType = "Gun", 
        NiceName = "Arctic Recon", 
        ImageID = "rbxassetid://115876969314253", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 5, 
        ApplyFunc = function(v245, v246) --[[ Line: 2278 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v245, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.ArcticRecon[v246]);
        end
    }, 
    Karambit_Peppermint = {
        WeaponType = "Knife", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://74193755551906", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v247, v248) --[[ Line: 2297 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v247, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Karambit.Karambit_Peppermint[v248]);
        end
    }, 
    Karambit_Cookie = {
        WeaponType = "Knife", 
        NiceName = "Cookie", 
        ImageID = "rbxassetid://130646266476874", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v249, v250) --[[ Line: 2317 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v249, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Karambit.Karambit_Cookie[v250]);
        end
    }, 
    Karambit_Nebuleum = {
        WeaponType = "Knife", 
        NiceName = "Nebuleum", 
        ImageID = "rbxassetid://127632668117154", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Karambit", 
        OriginalWeaponName = "Karambit", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v251, v252) --[[ Line: 2336 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v251, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Karambit.Nebuleum[v252]);
        end
    }, 
    Bayonet_Peppermint = {
        WeaponType = "Knife", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://81397794054097", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v253, v254) --[[ Line: 2355 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v253, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Bayonet.Bayonet_Peppermint[v254]);
        end
    }, 
    Bayonet_Cookie = {
        WeaponType = "Knife", 
        NiceName = "Cookie", 
        ImageID = "rbxassetid://106021229931196", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v255, v256) --[[ Line: 2375 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v255, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Bayonet.Bayonet_Cookie[v256]);
        end
    }, 
    Butterfly_Peppermint = {
        WeaponType = "Knife", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://130349024189361", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v257, v258) --[[ Line: 2394 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v257, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Butterfly.Butterfly_Peppermint[v258]);
        end
    }, 
    Butterfly_Cookie = {
        WeaponType = "Knife", 
        NiceName = "Cookie", 
        ImageID = "rbxassetid://104510164282808", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Butterfly", 
        OriginalWeaponName = "Butterfly", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v259, v260) --[[ Line: 2414 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v259, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Butterfly.Butterfly_Cookie[v260]);
        end
    }, 
    Katana_Peppermint = {
        WeaponType = "Knife", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://110116671290229", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v261, v262) --[[ Line: 2432 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v261, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Katana.Katana_Peppermint[v262]);
        end
    }, 
    Katana_Cookie = {
        WeaponType = "Knife", 
        NiceName = "Cookie", 
        ImageID = "rbxassetid://118943416513404", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v263, v264) --[[ Line: 2452 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v263, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Katana.Katana_Cookie[v264]);
        end
    }, 
    Katana_Frostborn = {
        WeaponType = "Knife", 
        NiceName = "Frostborn", 
        ImageID = "rbxassetid://77012023866549", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v265, v266) --[[ Line: 2472 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v265, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Katana.Frostborn[v266]);
        end
    }, 
    Katana_Nebuleum = {
        WeaponType = "Knife", 
        NiceName = "Nebuleum", 
        ImageID = "rbxassetid://79675998822525", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Katana", 
        OriginalWeaponName = "Katana", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v267, v268) --[[ Line: 2492 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v267, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Katana.Nebuleum[v268]);
        end
    }, 
    Survivor_Cookie = {
        WeaponType = "Knife", 
        NiceName = "Cookie", 
        ImageID = "rbxassetid://115503942110863", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Survivor", 
        OriginalWeaponName = "Survivor", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v269, v270) --[[ Line: 2512 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v269, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Survivor.Survivor_Cookie[v270]);
        end
    }, 
    Survivor_Peppermint = {
        WeaponType = "Knife", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://94530672838891", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Survivor", 
        OriginalWeaponName = "Survivor", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v271, v272) --[[ Line: 2531 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v271, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.Survivor.Survivor_Peppermint[v272]);
        end
    }, 
    CandyCane_Red = {
        WeaponType = "Knife", 
        NiceName = "Peppermint", 
        ImageID = "rbxassetid://127912922646023", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "CandyCane", 
        OriginalWeaponName = "Candy Cane", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v273, v274) --[[ Line: 2551 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v273, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.CandyCane.Red[v274]);
        end
    }, 
    CandyCane_Blue = {
        WeaponType = "Knife", 
        NiceName = "Blueberry", 
        ImageID = "rbxassetid://114678364345108", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "CandyCane", 
        OriginalWeaponName = "Candy Cane", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v275, v276) --[[ Line: 2571 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v275, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.CandyCane.Blue[v276]);
        end
    }, 
    CandyCane_Green = {
        WeaponType = "Knife", 
        NiceName = "Wintergreen", 
        ImageID = "rbxassetid://132612838501534", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "CandyCane", 
        OriginalWeaponName = "Candy Cane", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v277, v278) --[[ Line: 2591 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v277, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.CandyCane.Green[v278]);
        end
    }, 
    CandyCane_Rainbow = {
        WeaponType = "Knife", 
        NiceName = "Tutti Frutti", 
        ImageID = "rbxassetid://94036482439485", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "CandyCane", 
        OriginalWeaponName = "Candy Cane", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v279, v280) --[[ Line: 2611 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v279, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.Knives.CandyCane.Rainbow[v280]);
        end
    }, 
    Intervention_NorthStar = {
        WeaponType = "Gun", 
        NiceName = "North Star", 
        ImageID = "rbxassetid://134611055168207", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v281, v282) --[[ Line: 2631 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v281, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.NorthStar[v282]);
            local l_ToolHandle_0 = v281.ToolHandle;
            local v284 = l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.NorthStar.Etc.FX.FXHolder:Clone();
            for _, v286 in v284:GetChildren() do
                v286.Parent = l_ToolHandle_0;
            end;
            v284:Destroy();
        end
    }, 
    Intervention_LonelyStar = {
        WeaponType = "Gun", 
        NiceName = "Lonely Star", 
        ImageID = "rbxassetid://118212256403964", 
        CaseAssociation = "<font color=\"rgb(238, 79, 68)\">Christmas Present 2025</font>", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v287, v288) --[[ Line: 2652 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v287, l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.LonelyStar[v288]);
            local l_ToolHandle_1 = v287.ToolHandle;
            local v290 = l_ReplicatedStorage_0.Assets.SkinAssets.Event.Christmas2025.LonelyStar.Etc.FX.FXHolder:Clone();
            for _, v292 in v290:GetChildren() do
                v292.Parent = l_ToolHandle_1;
            end;
            v290:Destroy();
        end
    }, 
    AWP_NewYears2026 = {
        WeaponType = "Gun", 
        NiceName = "New Years 2026", 
        ImageID = "rbxassetid://111603315211776", 
        CaseAssociation = "New Years 2026 Collectable", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        Rarity = 8, 
        ApplyFunc = function(v293, v294) --[[ Line: 2675 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v293, l_ReplicatedStorage_0.Assets.SkinAssets.Collectables.NewYears2026.AWP_NewYears2026[v294]);
        end
    }, 
    Intervention_NewYears2026 = {
        WeaponType = "Gun", 
        NiceName = "New Years 2026", 
        ImageID = "rbxassetid://72633999982938", 
        CaseAssociation = "New Years 2026 Collectable", 
        OriginalTool = "Intervention", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        Rarity = 8, 
        ApplyFunc = function(v295, v296) --[[ Line: 2695 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v18 (copy), l_ReplicatedStorage_0 (copy)
            v18(v295, l_ReplicatedStorage_0.Assets.SkinAssets.Collectables.NewYears2026.Intervention_NewYears2026[v296]);
        end
    }, 
    TrueWhite = {
        WeaponType = "Gun", 
        NiceName = "True White", 
        ImageID = "rbxassetid://99697889064901", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v297, _) --[[ Line: 2747 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v36 (copy)
            v36(v297, "white");
        end
    }, 
    TrueBlack = {
        WeaponType = "Gun", 
        NiceName = "True Black", 
        ImageID = "rbxassetid://115809337698357", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v299, _) --[[ Line: 2767 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v36 (copy)
            v36(v299, "black");
        end
    }, 
    Default_Reflectance = {
        WeaponType = "Gun", 
        NiceName = "Reflectance", 
        ImageID = "rbxassetid://97304362855499", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v301, _) --[[ Line: 2788 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v55 (copy)
            v55(v301);
        end
    }, 
    Default_Inverted = {
        WeaponType = "Gun", 
        NiceName = "Inverted", 
        ImageID = "rbxassetid://81167011176232", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v303, _) --[[ Line: 2809 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v45 (copy)
            v45(v303);
        end
    }, 
    Default_TrueInverted = {
        WeaponType = "Gun", 
        NiceName = "True Inverted", 
        ImageID = "rbxassetid://97304362855499", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v305, _) --[[ Line: 2830 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v51 (copy)
            v51(v305);
        end
    }, 
    AWP_Inverted = {
        WeaponType = "Gun", 
        NiceName = "Inverted", 
        ImageID = "rbxassetid://92052369782953", 
        CaseAssociation = "Release Case", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v307, _) --[[ Line: 2851 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v45 (copy)
            v45(v307);
        end
    }, 
    AWP_TrueInverted = {
        WeaponType = "Gun", 
        NiceName = "True Inverted", 
        ImageID = "rbxassetid://89468317955123", 
        CaseAssociation = "Release Case", 
        OriginalTool = "AWP", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v309, _) --[[ Line: 2872 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v51 (copy)
            v51(v309);
        end
    }, 
    Prototype = {
        WeaponType = "Knife", 
        NiceName = "Prototype", 
        ImageID = "rbxassetid://112190155034157", 
        CaseAssociation = "Prototype 2025 Reward", 
        OriginalTool = "Prototype", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Pixel = {
        WeaponType = "Knife", 
        NiceName = "Pixel", 
        ImageID = "rbxassetid://75765040628987", 
        CaseAssociation = "BOMBLINE Transfer", 
        OriginalTool = "Pixel", 
        OriginalWeaponName = "BOMBLINE", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Kitchen = {
        WeaponType = "Knife", 
        NiceName = "Kitchen", 
        ImageID = "rbxassetid://72195157686731", 
        CaseAssociation = "BOMBLINE Transfer", 
        OriginalTool = "Kitchen", 
        OriginalWeaponName = "BOMBLINE", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Default_Bluesteel = {
        WeaponType = "Knife", 
        NiceName = "Bluesteel", 
        ImageID = "rbxassetid://107334839041637", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Default", 
        OriginalWeaponName = "Default", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v311, v312) --[[ Line: 2947 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v311, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Default.Default_Bluesteel[v312]);
        end
    }, 
    Bayonet = {
        WeaponType = "Knife", 
        NiceName = "Vanilla", 
        ImageID = "rbxassetid://118325419326107", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    Bayonet_Hypno = {
        WeaponType = "Knife", 
        NiceName = "Hypno", 
        ImageID = "rbxassetid://124498662510844", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        ApplyFunc = function(v313, v314) --[[ Line: 2984 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v313, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Hypno[v314]);
        end
    }, 
    Bayonet_Sunset = {
        WeaponType = "Knife", 
        NiceName = "Sunset", 
        ImageID = "rbxassetid://78009848000890", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v315, v316) --[[ Line: 3004 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v315, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Sunset[v316]);
        end
    }, 
    Bayonet_Aurora = {
        WeaponType = "Knife", 
        NiceName = "Aurora", 
        ImageID = "rbxassetid://90599693498198", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v317, v318) --[[ Line: 3024 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v317, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Aurora[v318]);
        end
    }, 
    Bayonet_Amethyst = {
        WeaponType = "Knife", 
        NiceName = "Amethyst", 
        ImageID = "rbxassetid://125629459056831", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v319, v320) --[[ Line: 3044 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v319, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Gems.Gem_Amethyst[v320]);
        end
    }, 
    Bayonet_Emerald = {
        WeaponType = "Knife", 
        NiceName = "Emerald", 
        ImageID = "rbxassetid://106949969318634", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v321, v322) --[[ Line: 3064 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v321, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Gems.Gem_Emerald[v322]);
        end
    }, 
    Bayonet_Ruby = {
        WeaponType = "Knife", 
        NiceName = "Ruby", 
        ImageID = "rbxassetid://96510495447482", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v323, v324) --[[ Line: 3084 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v323, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Gems.Gem_Ruby[v324]);
        end
    }, 
    Bayonet_Sapphire = {
        WeaponType = "Knife", 
        NiceName = "Sapphire", 
        ImageID = "rbxassetid://73932046357421", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.StandardIssue
        }, 
        ApplyFunc = function(v325, v326) --[[ Line: 3104 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v325, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Gems.Gem_Sapphire[v326]);
        end
    }, 
    Bayonet_Onyx = {
        WeaponType = "Knife", 
        NiceName = "Onyx", 
        ImageID = "rbxassetid://88508879577932", 
        CaseAssociation = "Release Case", 
        OriginalTool = "Bayonet", 
        OriginalWeaponName = "Bayonet", 
        CanHaveFragTrakr = true, 
        CanHaveFX = false, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v327, v328) --[[ Line: 3124 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: v30 (copy), l_ReplicatedStorage_0 (copy)
            v30(v327, l_ReplicatedStorage_0.Assets.SkinAssets.Knives.Bayonet.Gems.Gem_Onyx[v328]);
        end
    }, 
    JohnDuels = {
        WeaponType = "Knife", 
        NiceName = "John Duels", 
        ImageID = "rbxassetid://71253463711", 
        OriginalTool = "JohnDuels", 
        OriginalWeaponName = "01100101", 
        CanHaveFragTrakr = false, 
        CanHaveFX = false, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    LinkedSword = {
        WeaponType = "Knife", 
        NiceName = "Linked Sword", 
        ImageID = "rbxassetid://534533607", 
        OriginalTool = "LinkedSword", 
        OriginalWeaponName = "Sword", 
        CaseAssociation = "Exclusive Developer Item - Unobtainable", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v329, _) --[[ Line: 3162 ]] --[[ Name: ApplyFunc ]]
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.Name = "Equip";
            l_Sound_0.Volume = 0.4;
            l_Sound_0.SoundId = "http://www.roblox.com/asset/?id=12222225";
            l_Sound_0.SoundGroup = game:GetService("SoundService").Game.World.Weapons.Melee;
            l_Sound_0.RollOffMaxDistance = 35;
            l_Sound_0.RollOffMinDistance = 5;
            l_Sound_0.RollOffMode = Enum.RollOffMode.Linear;
            l_Sound_0.Parent = v329.ToolHandle.SoundPoint;
        end
    }, 
    Illumina = {
        WeaponType = "Knife", 
        NiceName = "Illumina", 
        ImageID = "rbxassetid://85935148373048", 
        OriginalTool = "Illumina", 
        OriginalWeaponName = "Sword", 
        MatchEndScreenPose = "Katana", 
        CaseAssociation = "Exclusive Developer Item - Unobtainable", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 6, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = nil
    }, 
    ScaryDoug = {
        WeaponType = "Knife", 
        NiceName = "Scary Doug", 
        ImageID = "rbxassetid://132230452211236", 
        OriginalTool = "LinkedSword", 
        OriginalWeaponName = "Sword", 
        CaseAssociation = "Exclusive Developer Item - Unobtainable", 
        CanHaveFragTrakr = true, 
        CanHaveFX = true, 
        Rarity = 7, 
        DisallowedConditions = {
            "WellWorn", 
            "StandardIssue"
        }, 
        FloatRange = {
            0, 
            v2.SkinConditionValues.MintCondition
        }, 
        ApplyFunc = function(v332, _) --[[ Line: 3209 ]] --[[ Name: ApplyFunc ]]
            -- upvalues: l_ReplicatedStorage_0 (copy)
            v332.Name = "ScaryDoug";
            v332.Knife.LinkedSword.Mesh.TextureId = "";
            v332.Knife.LinkedSword.Reflectance = 0;
            v332.Knife.LinkedSword.Material = Enum.Material.Neon;
            v332.Knife.LinkedSword.Color = Color3.fromRGB(0, 0, 0);
            local l_Highlight_4 = Instance.new("Highlight");
            l_Highlight_4.DepthMode = Enum.HighlightDepthMode.Occluded;
            l_Highlight_4.FillColor = Color3.fromRGB(255, 255, 255);
            l_Highlight_4.FillTransparency = 15;
            l_Highlight_4.OutlineTransparency = 0.99;
            l_Highlight_4.OutlineColor = Color3.fromRGB(255, 255, 255);
            l_Highlight_4.Adornee = v332.Knife.LinkedSword;
            l_Highlight_4.Parent = v332.Knife.LinkedSword;
            local v335 = l_ReplicatedStorage_0.Assets.SkinAssets.Etc.ScaryDoug.FX:Clone();
            v335.Parent = v332.Knife;
            v335.FX.Part0 = v332.ToolHandle;
            local l_Sound_1 = Instance.new("Sound");
            l_Sound_1.Name = "Idle";
            l_Sound_1.Volume = 2;
            l_Sound_1.SoundId = "rbxassetid://123555072756292";
            l_Sound_1.Looped = true;
            l_Sound_1.SoundGroup = game:GetService("SoundService").Game.World.Weapons.Melee;
            l_Sound_1.RollOffMaxDistance = 85;
            l_Sound_1.RollOffMinDistance = 5;
            l_Sound_1.RollOffMode = Enum.RollOffMode.Linear;
            l_Sound_1.Parent = v332.ToolHandle.SoundPoint;
            local l_Sound_2 = Instance.new("Sound");
            l_Sound_2.Name = "Equip";
            l_Sound_2.Volume = 0.4;
            l_Sound_2.SoundId = "rbxassetid://92500328682814";
            l_Sound_2.SoundGroup = game:GetService("SoundService").Game.World.Weapons.Melee;
            l_Sound_2.RollOffMaxDistance = 35;
            l_Sound_2.RollOffMinDistance = 5;
            l_Sound_2.RollOffMode = Enum.RollOffMode.Linear;
            l_Sound_2.Parent = v332.ToolHandle.SoundPoint;
        end
    }
};
v2.FragTrakrChancePercentage = 10;
v2.FestivePercentage = 10;
v2.FXChancePercentage = 1;
return v2;