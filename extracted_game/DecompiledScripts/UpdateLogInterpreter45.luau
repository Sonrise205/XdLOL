local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TextService_0 = game:GetService("TextService");
local l_UpdateLog_0 = l_ReplicatedStorage_0.Assets.UI._Templates.UpdateLog;
local l_BaseFrameTemplate_0 = l_UpdateLog_0.BaseFrameTemplate;
local l_Header_0 = l_UpdateLog_0.Header;
local l_Paragraph_0 = l_UpdateLog_0.Paragraph;
local l_ImageMedia_0 = l_UpdateLog_0.ImageMedia;
local l_BulletPoints_0 = l_UpdateLog_0.BulletPoints;
local v8 = {};
local v9 = {
    [1] = "PATCH NOTES", 
    [2] = "REGULAR UPDATE", 
    [3] = "MAJOR UPDATE"
};
local v10 = {
    "Sun", 
    "Mon", 
    "Tue", 
    "Wed", 
    "Thu", 
    "Fri", 
    "Sat"
};
local v11 = {
    "January", 
    "February", 
    "March", 
    "April", 
    "May", 
    "June", 
    "July", 
    "August", 
    "September", 
    "October", 
    "November", 
    "December"
};
local function v18(v12, v13, v14, v15, v16) --[[ Line: 67 ]] --[[ Name: scaleTextLabel ]]
    -- upvalues: l_TextService_0 (copy)
    local l_l_TextService_0_TextSize_0 = l_TextService_0:GetTextSize(v12.Text, v12.TextSize, Enum.Font.GothamBold, Vector2.new(v13 or v12.Size.X.Offset, v14 or v12.Size.Y.Offset));
    v12.Size = UDim2.fromOffset(l_l_TextService_0_TextSize_0.X + (v15 or 0), l_l_TextService_0_TextSize_0.Y + (v16 or 0));
end;
local v19 = {
    [0] = "th", 
    [1] = "st", 
    [2] = "nd", 
    [3] = "rd"
};
local function _(v20) --[[ Line: 81 ]] --[[ Name: getDaySuffix ]]
    -- upvalues: v19 (copy)
    if v20 > 10 and v20 < 20 then
        return "th";
    else
        local v21 = tostring(v20);
        return v19[tonumber((string.sub(v21, #v21, -1)))] or "th";
    end;
end;
local function v33(v23) --[[ Line: 92 ]] --[[ Name: unixTimeToFormattedDateStr ]]
    -- upvalues: v10 (copy), v11 (copy), v19 (copy)
    local v24 = DateTime.fromUnixTimestamp(v23):ToUniversalTime();
    local v25 = (math.floor(v23 / 86400) + 4) % 7 + 1;
    local v26 = "%*, %* %*%*, %*";
    local v27 = v10[v25];
    local v28 = v11[v24.Month];
    local l_Day_0 = v24.Day;
    local l_Day_1 = v24.Day;
    local v31;
    if l_Day_1 > 10 and l_Day_1 < 20 then
        v31 = "th";
    else
        local v32 = tostring(l_Day_1);
        v31 = v19[tonumber((string.sub(v32, #v32, -1)))] or "th";
    end;
    return (v26:format(v27, v28, l_Day_0, v31, v24.Year));
end;
local v46 = {
    paragraph = function(v34) --[[ Line: 99 ]]
        -- upvalues: l_Paragraph_0 (copy), v18 (copy)
        local v35 = l_Paragraph_0:Clone();
        v35.TextSize = v34.TextSize or v35.TextSize;
        v35.Text = v34.Value;
        v18(v35, 700, 9000000000, 10);
        return v35, v35.Size.Y.Offset;
    end, 
    header = function(v36) --[[ Line: 108 ]]
        -- upvalues: l_Header_0 (copy), v18 (copy)
        local v37 = l_Header_0:Clone();
        v37.Text = v36.Value;
        v18(v37, 700, 9000000000, 10);
        return v37, v37.Size.Y.Offset;
    end, 
    ["media/image"] = function(v38) --[[ Line: 116 ]]
        -- upvalues: l_ImageMedia_0 (copy)
        local v39 = l_ImageMedia_0:Clone();
        v39.Image = v38.Value;
        return v39, v39.Size.Y.Offset;
    end, 
    bullet = function(v40) --[[ Line: 123 ]]
        -- upvalues: l_BulletPoints_0 (copy), v18 (copy)
        local v41 = l_BulletPoints_0:Clone();
        local v42 = 0;
        for v43, v44 in v40.Value do
            local v45 = v41.Main._POINT_TEMPLATE:Clone();
            v45.Point.Text = v44;
            v18(v45.Point, 680, 9000000000, 10);
            v45.Size = v45.Point.Size;
            v45.Name = "Point";
            v45.Visible = true;
            v45.LayoutOrder = v43;
            v45.Parent = v41.Main;
            v42 = v42 + v45.Size.Y.Offset + v41.Main.UIListLayout.Padding.Offset;
        end;
        v41.Size = UDim2.new(1, -30, 0, v42);
        return v41, v42;
    end
};
v8.CreateUpdateLogFrame = function(v47) --[[ Line: 148 ]] --[[ Name: CreateUpdateLogFrame ]]
    -- upvalues: l_BaseFrameTemplate_0 (copy), v9 (copy), v33 (copy), v18 (copy), v46 (copy)
    local v48 = 64;
    local v49 = 0;
    local v50 = l_BaseFrameTemplate_0:Clone();
    local l_Top_0 = v50.Top;
    local l_Main_0 = v50.Main;
    if v47.BannerImageID then
        l_Top_0.Banner.Image = v47.BannerImageID;
        l_Top_0.Banner.Visible = true;
    else
        l_Top_0.Banner.Visible = false;
    end;
    l_Top_0.TopInfo.TextHolder.UpdateTitle.Text = v47.Title;
    l_Top_0.TopInfo.TextHolder.UpdateType.UpdateType.Text = v9[v47.UpdType] .. " ";
    l_Top_0.TopInfo.TextHolder.UpdateType.Date.Text = (" %*"):format((v33(v47.DateUNIX)));
    v18(l_Top_0.TopInfo.TextHolder.UpdateType.UpdateType, 9000000000, nil);
    v18(l_Top_0.TopInfo.TextHolder.UpdateType.Date, nil, nil);
    l_Top_0.Size = UDim2.new(1, 0, 0, l_Top_0.TopInfo.Size.Y.Offset + (l_Top_0.Banner.Visible and l_Top_0.Banner.Size.Y.Offset or 0));
    v48 = v48 + l_Top_0.Size.Y.Offset;
    for v53, v54 in v47.Items do
        local v55, v56 = v46[v54.Type](v54);
        v55.LayoutOrder = v53;
        v55.Parent = l_Main_0.Holder;
        v49 = v49 + v56 + l_Main_0.Holder.UIListLayout.Padding.Offset;
    end;
    l_Main_0.Size = UDim2.new(1, 0, 1, -l_Top_0.Size.Y.Offset);
    v48 = v48 + v49;
    v50.Size = UDim2.new(0, 760, 0, v48);
    return v50;
end;
return v8;