local v0 = {
    SoundsUsed = {}, 
    CurrentLocation = "Exterior", 
    DefaultLocation = "Exterior", 
    ChangeCnt = 0
};
local l_RunService_0 = game:GetService("RunService");
local l_CollectionService_0 = game:GetService("CollectionService");
local l_TweenService_0 = game:GetService("TweenService");
local l_SoundService_0 = game:GetService("SoundService");
local l_abs_0 = math.abs;
local _ = l_SoundService_0.Game.World.Ambient.Outdoor.Volume;
local function _(v7) --[[ Line: 56 ]] --[[ Name: v3Sum ]]
    return v7.X + v7.Y + v7.Z;
end;
local function _(v9, v10) --[[ Line: 58 ]] --[[ Name: posInsidePart ]]
    -- upvalues: l_abs_0 (copy)
    local v11 = v10.CFrame:PointToObjectSpace(v9);
    local l_Size_0 = v10.Size;
    local v13 = false;
    if l_abs_0(v11.X) <= l_Size_0.X / 2 then
        v13 = false;
        if l_abs_0(v11.Y) <= l_Size_0.Y / 2 then
            v13 = l_abs_0(v11.Z) <= l_Size_0.Z / 2;
        end;
    end;
    return v13;
end;
local function _(v15) --[[ Line: 64 ]] --[[ Name: newUsedCntForSound ]]
    -- upvalues: v0 (copy)
    if not v0.SoundsUsed[v15] then
        v0.SoundsUsed[v15] = 0;
        return 0;
    else
        local l_SoundsUsed_0 = v0.SoundsUsed;
        l_SoundsUsed_0[v15] = l_SoundsUsed_0[v15] + 1;
        return v0.SoundsUsed[v15];
    end;
end;
local function v22(v18, v19) --[[ Line: 74 ]] --[[ Name: soundOut ]]
    -- upvalues: v0 (copy), l_TweenService_0 (copy)
    local v20;
    if not v0.SoundsUsed[v18] then
        v0.SoundsUsed[v18] = 0;
        v20 = 0;
    else
        local l_SoundsUsed_1 = v0.SoundsUsed;
        l_SoundsUsed_1[v18] = l_SoundsUsed_1[v18] + 1;
        v20 = v0.SoundsUsed[v18];
    end;
    l_TweenService_0:Create(v18, TweenInfo.new(v19, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Volume = 0
    }):Play();
    task.delay(v19, function() --[[ Line: 79 ]]
        -- upvalues: v20 (copy), v0 (ref), v18 (copy)
        if v20 ~= v0.SoundsUsed[v18] then
            return;
        else
            v18:Stop();
            return;
        end;
    end);
end;
local function v27(v23, v24, v25) --[[ Line: 86 ]] --[[ Name: soundIn ]]
    -- upvalues: v0 (copy), l_TweenService_0 (copy)
    if not v0.SoundsUsed[v23] then
        v0.SoundsUsed[v23] = 0;
    else
        local l_SoundsUsed_2 = v0.SoundsUsed;
        l_SoundsUsed_2[v23] = l_SoundsUsed_2[v23] + 1;
        l_SoundsUsed_2 = v0.SoundsUsed[v23];
    end;
    l_TweenService_0:Create(v23, TweenInfo.new(v24, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Volume = v25
    }):Play();
    if not v23.IsPlaying then
        v23:Play();
    end;
end;
local function _(v28) --[[ Line: 95 ]] --[[ Name: ambientStatsFromLocationTriggerPart ]]
    -- upvalues: l_SoundService_0 (copy)
    local l_v28_Attribute_0 = v28:GetAttribute("AmbientSound");
    return l_v28_Attribute_0 and l_v28_Attribute_0 ~= "<None>" and l_SoundService_0.AmbientSound:FindFirstChild(l_v28_Attribute_0), v28:GetAttribute("AmbientVolume");
end;
local function v33(v31) --[[ Line: 102 ]] --[[ Name: outdoorMuffle ]]
    -- upvalues: l_TweenService_0 (copy), l_SoundService_0 (copy)
    local v32 = -(v31 * 35);
    l_TweenService_0:Create(l_SoundService_0.Game.World.Ambient.Outdoor.EqualizerSoundEffect, TweenInfo.new(1.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        HighGain = v32, 
        MidGain = v32
    }):Play();
end;
local function v36(v34, _) --[[ Line: 111 ]] --[[ Name: outdoorVolume ]]
    -- upvalues: l_TweenService_0 (copy), l_SoundService_0 (copy)
    l_TweenService_0:Create(l_SoundService_0.Game.World.Ambient.Outdoor, TweenInfo.new(1.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Volume = v34
    }):Play();
end;
v0.Init = function() --[[ Line: 117 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy), l_CollectionService_0 (copy), l_RunService_0 (copy), l_SoundService_0 (copy), l_abs_0 (copy), v22 (copy), v27 (copy), v33 (copy), v36 (copy)
    v0.LocationTriggers = l_CollectionService_0:GetTagged("LocationTrigger");
    for v37 = #v0.LocationTriggers, 1, -1 do
        if not v0.LocationTriggers[v37]:IsDescendantOf(workspace) then
            table.remove(v0.LocationTriggers, v37);
        end;
    end;
    l_CollectionService_0:GetInstanceAddedSignal("LocationTrigger"):Connect(function(v38) --[[ Line: 124 ]]
        -- upvalues: v0 (ref)
        if table.find(v0.LocationTriggers, v38) then
            return;
        else
            table.insert(v0.LocationTriggers, v38);
            return;
        end;
    end);
    l_CollectionService_0:GetInstanceRemovedSignal("LocationTrigger"):Connect(function(v39) --[[ Line: 129 ]]
        -- upvalues: v0 (ref)
        local v40 = table.find(v0.LocationTriggers, v39);
        if v40 then
            table.remove(v0.LocationTriggers, v40);
        end;
    end);
    l_RunService_0:BindToRenderStep("LocationTriggers", Enum.RenderPriority.Camera.Value + 5, function() --[[ Line: 137 ]]
        -- upvalues: l_SoundService_0 (ref), v0 (ref), l_abs_0 (ref), v22 (ref), v27 (ref), v33 (ref), v36 (ref)
        local v41 = nil;
        local l_l_SoundService_0_Listener_0, v43 = l_SoundService_0:GetListener();
        v41 = if l_l_SoundService_0_Listener_0 == Enum.ListenerType.CFrame then v43.Position else if l_l_SoundService_0_Listener_0 == Enum.ListenerType.Camera then workspace.CurrentCamera.CFrame.Position else v43.CFrame.Position;
        l_l_SoundService_0_Listener_0 = nil;
        v43 = 1e999;
        for _, v45 in pairs(v0.LocationTriggers) do
            local v46 = v45.CFrame:PointToObjectSpace(v41);
            local l_Size_1 = v45.Size;
            local v48 = false;
            if l_abs_0(v46.X) <= l_Size_1.X / 2 then
                v48 = false;
                if l_abs_0(v46.Y) <= l_Size_1.Y / 2 then
                    v48 = l_abs_0(v46.Z) <= l_Size_1.Z / 2;
                end;
            end;
            if v48 then
                local l_Size_2 = v45.Size;
                v48 = l_Size_2.X + l_Size_2.Y + l_Size_2.Z;
                if v48 < v43 then
                    v43 = v48;
                    l_l_SoundService_0_Listener_0 = v45;
                end;
            end;
        end;
        local l_CurrentLocationTrigger_0 = v0.CurrentLocationTrigger;
        v0.CurrentLocationTrigger = l_l_SoundService_0_Listener_0;
        if l_CurrentLocationTrigger_0 == v0.CurrentLocationTrigger then
            return;
        else
            v0.ChangeCnt = v0.ChangeCnt + 1;
            local _ = v0.ChangeCnt;
            if l_CurrentLocationTrigger_0 then
                local l_l_CurrentLocationTrigger_0_Attribute_0 = l_CurrentLocationTrigger_0:GetAttribute("AmbientSound");
                local v53 = l_l_CurrentLocationTrigger_0_Attribute_0 and l_l_CurrentLocationTrigger_0_Attribute_0 ~= "<None>" and l_SoundService_0.AmbientSound:FindFirstChild(l_l_CurrentLocationTrigger_0_Attribute_0);
                local _ = l_CurrentLocationTrigger_0:GetAttribute("AmbientVolume");
                if v53 then
                    v22(v53, 1.25);
                end;
            elseif not l_CurrentLocationTrigger_0 and l_CurrentLocationTrigger_0 ~= l_l_SoundService_0_Listener_0 and v0.DefaultAmbienceSound then
                v22(v0.DefaultAmbienceSound, 1.25);
            end;
            if l_l_SoundService_0_Listener_0 then
                local l_l_l_SoundService_0_Listener_0_0 = l_l_SoundService_0_Listener_0;
                local l_l_l_l_SoundService_0_Listener_0_0_Attribute_0 = l_l_l_SoundService_0_Listener_0_0:GetAttribute("AmbientSound");
                local v57 = l_l_l_l_SoundService_0_Listener_0_0_Attribute_0 and l_l_l_l_SoundService_0_Listener_0_0_Attribute_0 ~= "<None>" and l_SoundService_0.AmbientSound:FindFirstChild(l_l_l_l_SoundService_0_Listener_0_0_Attribute_0);
                local l_l_l_l_SoundService_0_Listener_0_0_Attribute_1 = l_l_l_SoundService_0_Listener_0_0:GetAttribute("AmbientVolume");
                if v57 then
                    v27(v57, 1.25, l_l_l_l_SoundService_0_Listener_0_0_Attribute_1 or 0.5);
                end;
                v0.CurrentLocation = l_l_SoundService_0_Listener_0:GetAttribute("AmbientSound") or v0.DefaultLocation;
                if l_l_SoundService_0_Listener_0:GetAttribute("MuffleOutdoors") then
                    v33(l_l_SoundService_0_Listener_0:GetAttribute("MuffleAmount"));
                end;
                l_l_l_SoundService_0_Listener_0_0 = l_l_SoundService_0_Listener_0:GetAttribute("OutdoorsVolume");
                if l_l_l_SoundService_0_Listener_0_0 then
                    v36(l_l_l_SoundService_0_Listener_0_0, 1.25);
                    return;
                end;
            else
                v0.CurrentLocation = v0.DefaultLocation;
                v33(0);
                v36(1.25, 1.25);
            end;
            return;
        end;
    end);
end;
v0.GetLocationTypeFromPosition = function(_, v60) --[[ Line: 214 ]] --[[ Name: GetLocationTypeFromPosition ]]
    -- upvalues: v0 (copy)
    local l_v0_LocationTriggerFromPosition_0 = v0:GetLocationTriggerFromPosition(v60);
    if not l_v0_LocationTriggerFromPosition_0 then
        return "Exterior";
    else
        return l_v0_LocationTriggerFromPosition_0:GetAttribute("AtmoLocation") or "Exterior";
    end;
end;
v0.GetLocationTriggerFromPosition = function(_, v63) --[[ Line: 222 ]] --[[ Name: GetLocationTriggerFromPosition ]]
    -- upvalues: v0 (copy), l_abs_0 (copy)
    if not v0.LocationTriggers then
        return nil;
    else
        for _, v65 in pairs(v0.LocationTriggers) do
            local v66 = v65.CFrame:PointToObjectSpace(v63);
            local l_Size_3 = v65.Size;
            local v68 = false;
            if l_abs_0(v66.X) <= l_Size_3.X / 2 then
                v68 = false;
                if l_abs_0(v66.Y) <= l_Size_3.Y / 2 then
                    v68 = l_abs_0(v66.Z) <= l_Size_3.Z / 2;
                end;
            end;
            if v68 then
                return v65;
            end;
        end;
        return nil;
    end;
end;
v0.GetAppropriateSoundGroupNameFromPosition = function(_, v70) --[[ Line: 237 ]] --[[ Name: GetAppropriateSoundGroupNameFromPosition ]]
    -- upvalues: v0 (copy)
    local l_v0_LocationTriggerFromPosition_1 = v0:GetLocationTriggerFromPosition(v70);
    if not l_v0_LocationTriggerFromPosition_1 then
        return nil;
    else
        local l_l_v0_LocationTriggerFromPosition_1_Attribute_0 = l_v0_LocationTriggerFromPosition_1:GetAttribute("ReverbEffect");
        if not l_l_v0_LocationTriggerFromPosition_1_Attribute_0 or l_l_v0_LocationTriggerFromPosition_1_Attribute_0 == "" or l_l_v0_LocationTriggerFromPosition_1_Attribute_0 == "<None>" then
            return nil;
        else
            return l_l_v0_LocationTriggerFromPosition_1_Attribute_0;
        end;
    end;
end;
v0.GetAppropriateSoundGroupNameFromLocationTrigger = function(_, v74) --[[ Line: 254 ]] --[[ Name: GetAppropriateSoundGroupNameFromLocationTrigger ]]
    local l_v74_Attribute_0 = v74:GetAttribute("ReverbEffect");
    if not l_v74_Attribute_0 or l_v74_Attribute_0 == "" or l_v74_Attribute_0 == "<None>" then
        return nil;
    else
        return l_v74_Attribute_0;
    end;
end;
v0.GetAppropriateSoundGroupFromAncestorSoundgroup = function(_, v77, v78) --[[ Line: 265 ]] --[[ Name: GetAppropriateSoundGroupFromAncestorSoundgroup ]]
    local l_ReverbEffects_0 = v77:FindFirstChild("ReverbEffects");
    if not l_ReverbEffects_0 then
        warn("EnvironmentalSound::GetAppropriateSoundGroupFromAncestorSoundgroup -> No ReverbEffects SoundGroup found in", v77:GetFullName());
        return v77;
    else
        local l_l_ReverbEffects_0_FirstChild_0 = l_ReverbEffects_0:FindFirstChild(v78);
        if not l_l_ReverbEffects_0_FirstChild_0 then
            warn(("EnvironmentalSound::GetAppropriateSoundGroupFromAncestorSoundgroup -> Reverb SoundGroup %* not found in"):format(v78), l_ReverbEffects_0:GetFullName());
            return v77;
        else
            return l_l_ReverbEffects_0_FirstChild_0;
        end;
    end;
end;
v0.SetSoundGroup = function(_, v82, v83, v84) --[[ Line: 284 ]] --[[ Name: SetSoundGroup ]]
    -- upvalues: v0 (copy)
    local l_v0_AppropriateSoundGroupNameFromPosition_0 = v0:GetAppropriateSoundGroupNameFromPosition(v84);
    v82.SoundGroup = l_v0_AppropriateSoundGroupNameFromPosition_0 and v0:GetAppropriateSoundGroupFromAncestorSoundgroup(v83, l_v0_AppropriateSoundGroupNameFromPosition_0) or v83;
end;
return v0;