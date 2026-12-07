local up_1 = game
local up_2 = "Players"
local v3 = up_1:GetService(up_2)
local up_4 = "ProximityPromptService"
local v5 = game:GetService(up_4)
local up_6 = game
local up_7 = "RunService"
local v8 = up_6:GetService(up_7)
up_6 = game
local up_9 = "TweenService"
local v10 = up_6:GetService(up_9)
up_6 = game
local up_11 = "HttpService"
local v12 = up_6:GetService(up_11)
up_6 = game
local v13 = up_6:GetService("MarketplaceService")
up_6 = v3.LocalPlayer
local up_14 = "PlayerGui"
local v15 = up_6:WaitForChild(up_14)
local function fn_64(arg_55)
    local up_56 = tostring
    local v57 = up_56(arg_55)
    local v58 = v57:gsub("%D", "")
    local function fn_61()
        local v59 = game:GetObjects(("rbxassetid://" .. v58))
        if v59 then
            if 0 < (#v59) then
                local v60 = v59[1]:IsA("Decal")
                if v60 then
                    return v59[1].Texture
                end
            end
        end
    end
    local v62, v63 = pcall(fn_61)
    if v62 then
        if v63 then
            if v63 ~= "" then
                return v63
            end
        end
    end
    return ("rbxthumb://type=Asset&id=" .. v58 .. "&w=420&h=420")
end
local v65 = fn_64("111413665419179")
local v66 = v15
if type(gethui) == "function" then
    local v66_ok, v66_result = pcall(function()
        return gethui()
    end)
    if v66_ok and typeof(v66_result) == "Instance" then
        v66 = v66_result
    end
end
local up_67 = "JenAntiHitGui"
local v68 = v66:FindFirstChild(up_67)
if v68 then
    local v69 = v68:Destroy()
end
v68 = false
local up_70 = false
up_67 = false
local tbl_71 = {}
local tbl_72 = {}
local up_73 = "steal"
local up_74 = "rob"
local up_75 = "loot"
local up_76 = "grab"
local up_77 = "take"
table.insert(tbl_72, up_73)
table.insert(tbl_72, up_74)
table.insert(tbl_72, up_75)
table.insert(tbl_72, up_76)
table.insert(tbl_72, up_77)
local function fn_86(arg_78)
    local v79 = string.lower(((arg_78.ActionText or "") .. " " .. (arg_78.ObjectText or "") .. " " .. (arg_78.Name or "")))
    local v80, v81, v82 = ipairs(tbl_72)
    for k_83, v_84 in v80, v81, v82 do
        local v85 = string.find(v79, v_84)
        if v85 then
            return true
        end
    end
    return false
end
local tbl_87 = {}
up_75 = Vector3
up_75 = up_75.new
up_76 = 500.62
up_77 = 241.28
local v88 = up_75(up_76, up_77, -366.64)
up_76 = Vector3
up_76 = up_76.new
up_77 = 504.45
local v89 = up_76(up_77, 155.8, -366.35)
up_77 = Vector3
up_77 = up_77.new
local v90 = up_77(508.3, 70.28, -366.03)
local v91 = Vector3.new(513.86, 70.28, -366.25)
local up_92 = -366.47
local v93 = Vector3.new(519.43, 70.28, up_92)
up_92 = 70.28
local up_94 = -366.59
local v95 = Vector3.new(524.32, up_92, up_94)
up_92 = 529.22
up_94 = 70.28
local v96 = Vector3.new(up_92, up_94, -366.71)
up_92 = Vector3
up_92 = up_92.new
up_94 = 538.01
local v97 = up_92(up_94, 70.28, -365.55)
up_94 = Vector3
up_94 = up_94.new
local up_98 = -364.4
local v99 = up_94(546.8, 70.28, up_98)
table.insert(tbl_87, v88)
table.insert(tbl_87, v89)
table.insert(tbl_87, v90)
table.insert(tbl_87, v91)
table.insert(tbl_87, v93)
table.insert(tbl_87, v95)
table.insert(tbl_87, v96)
table.insert(tbl_87, v97)
table.insert(tbl_87, v99)
local tbl_100 = {}
v89 = Color3
v89 = v89.fromRGB
v90 = 20
local v101 = v89(v90, 12, 28)
tbl_100.Background = v101
v101 = Color3
v101 = v101.fromRGB
v90 = 36
local v102 = v101(v90, 22, 48)
tbl_100.Card = v102
v102 = Color3
v102 = v102.fromRGB
v90 = 236
local v103 = v102(v90, 72, 153)
tbl_100.Border = v103
v103 = Color3
v103 = v103.fromRGB
v90 = 168
local v104 = v103(v90, 85, 247)
tbl_100.AccentPurple = v104
v104 = Color3
v104 = v104.fromRGB
v90 = 244
local v105 = v104(v90, 114, 182)
tbl_100.AccentPink = v105
v105 = Color3
v105 = v105.fromRGB
v90 = 219
local v106 = v105(v90, 39, 119)
tbl_100.ActiveState = v106
v106 = Color3
v106 = v106.fromRGB
v90 = 42
local v107 = v106(v90, 26, 56)
tbl_100.InactiveState = v107
v107 = Color3
v107 = v107.fromRGB
v90 = 255
local v108 = v107(v90, 192, 230)
tbl_100.TextTitle = v108
v108 = Color3
v108 = v108.fromRGB
v90 = 255
local v109 = v108(v90, 255, 255)
tbl_100.TextNormal = v109
v109 = Color3
v109 = v109.fromRGB
v90 = 190
local v110 = v109(v90, 160, 205)
tbl_100.TextMuted = v110
v110 = Color3
v110 = v110.fromRGB
v90 = 225
local v111 = v110(v90, 29, 72)
tbl_100.CloseBtn = v111
v111 = Color3
v111 = v111.fromRGB
v90 = 55
local v112 = v111(v90, 35, 75)
tbl_100.MinBtn = v112
v112 = Instance
v112 = v112.new
v90 = "ScreenGui"
local v113 = v112(v90)
v113.Name = "JenAntiHitGui"
v113.ResetOnSpawn = false
v113.IgnoreGuiInset = true
v90 = Enum
v90 = v90.ZIndexBehavior
v90 = v90.Global
v113.ZIndexBehavior = v90
v113.DisplayOrder = 1000
v113.Parent = v66
v90 = Instance
v90 = v90.new
local v114 = v90("TextButton")
v114.Name = "OpenToggleBtn"
v97 = 44
local v115 = UDim2.new(0, 44, 0, v97)
v114.Size = v115
v97 = 0
local v116 = UDim2.new(0.04, 0, 0.45, v97)
v114.Position = v116
v114.BackgroundColor3 = tbl_100.Background
v114.BackgroundTransparency = 0.2
v114.Text = ""
v114.Active = true
v114.Draggable = true
v114.Visible = false
v114.ZIndex = 2000
v114.Parent = v113
local v117 = Instance.new("UICorner")
local v118 = UDim.new(1, 0)
v117.CornerRadius = v118
v117.Parent = v114
local v119 = Instance.new("UIStroke")
v119.Color = tbl_100.Border
v119.Thickness = 2
v119.Parent = v114
local v120 = Instance.new("ImageLabel")
v97 = 0
v99 = 26
local v121 = UDim2.new(v97, v99, 0, 26)
v120.Size = v121
v97 = 0.5
v99 = -13
local v122 = UDim2.new(v97, v99, 0.5, -13)
v120.Position = v122
v120.BackgroundTransparency = 1
v120.Image = v65
v120.ScaleType = Enum.ScaleType.Fit
v120.ZIndex = 2001
v120.Parent = v114
v97 = "TextLabel"
local v123 = Instance.new(v97)
v97 = UDim2
v97 = v97.fromScale
v99 = 1
local v124 = v97(v99, 1)
v123.Size = v124
v123.BackgroundTransparency = 1
v123.Text = "JEN"
v124 = tbl_100.TextTitle
v123.TextColor3 = v124
v124 = Enum
v124 = v124.Font
v124 = v124.GothamBold
v123.Font = v124
v123.TextSize = 11
v123.ZIndex = 2000
v123.Parent = v114
v124 = Instance
v124 = v124.new
v99 = "Frame"
local v125 = v124(v99)
v125.Name = "MainFrame"
v99 = UDim2
v99 = v99.new
up_98 = 0
local v126 = v99(0, 240, up_98, 165)
v125.Size = v126
v126 = UDim2
v126 = v126.new
up_98 = 0.5
local v127 = v126(0.5, -120, up_98, -82)
v125.Position = v127
v127 = tbl_100.Background
v125.BackgroundColor3 = v127
v125.BackgroundTransparency = 0.4
v125.BorderSizePixel = 0
v125.Active = true
v125.Draggable = true
v125.Parent = v113
v127 = Instance
v127 = v127.new
local v128 = v127("UIScale")
v128.Scale = 1
v128.Parent = v125
local v129 = Instance.new("UICorner")
up_98 = 0
local v130 = UDim.new(up_98, 10)
v129.CornerRadius = v130
v129.Parent = v125
up_98 = "UIStroke"
local v131 = Instance.new(up_98)
up_98 = tbl_100.Border
v131.Color = up_98
v131.Thickness = 1.6
v131.Parent = v125
up_98 = Instance
up_98 = up_98.new
local v132 = up_98("ImageLabel")
v132.Name = "BackgroundImage"
local v133 = UDim2.fromScale(1, 1)
v132.Size = v133
v132.BackgroundTransparency = 1
v132.Image = v65
v132.ScaleType = Enum.ScaleType.Crop
v132.ImageTransparency = 0.55
v132.Visible = true
v132.Parent = v125
local v134 = Instance.new("UICorner")
local v135 = UDim.new(0, 10)
v134.CornerRadius = v135
v134.Parent = v132
local v136 = Instance.new("ImageLabel")
local v137 = UDim2.fromOffset(26, 26)
v136.Size = v137
local v138 = UDim2.new(0, 10, 0, 7)
v136.Position = v138
v136.BackgroundTransparency = 1
v136.Image = v65
v136.ScaleType = Enum.ScaleType.Fit
v136.Parent = v125
local v139 = Instance.new("TextLabel")
v139.Name = "TitleLabel"
local v140 = UDim2.new(1, -95, 0, 35)
v139.Size = v140
local v141 = UDim2.new(0, 42, 0, 3)
v139.Position = v141
v139.BackgroundTransparency = 1
v139.Text = "JEN ANTI HIT"
v139.TextColor3 = tbl_100.TextTitle
v139.TextSize = 15
v139.Font = Enum.Font.GothamBold
v139.TextXAlignment = Enum.TextXAlignment.Left
v139.Parent = v125
local function fn_142()
    v125.Visible = false
    v114.Visible = true
end
local function fn_143()
    v114.Visible = false
    v125.Visible = true
end
local v144 = v114.MouseButton1Click:Connect(fn_143)
local v145 = Instance.new("TextButton")
local up_146 = 22
local v147 = UDim2.new(0, 22, 0, up_146)
v145.Size = v147
up_146 = 8
local v148 = UDim2.new(1, -54, 0, up_146)
v145.Position = v148
v145.BackgroundColor3 = tbl_100.MinBtn
v145.Text = "-"
v145.TextColor3 = tbl_100.TextNormal
v145.TextSize = 14
v145.Font = Enum.Font.GothamBold
v145.Parent = v125
local v149 = Instance.new("UICorner")
local v150 = UDim.new(0, 6)
v149.CornerRadius = v150
v149.Parent = v145
local v151 = Instance.new("UIStroke")
v151.Color = tbl_100.AccentPurple
v151.Thickness = 1
v151.Transparency = 0.5
v151.Parent = v145
up_146 = fn_142
local v152 = v145.MouseButton1Click:Connect(up_146)
local v153 = Instance.new("TextButton")
up_146 = 0
local up_154 = 0
local v155 = UDim2.new(up_146, 22, up_154, 22)
v153.Size = v155
up_146 = 1
up_154 = 0
local v156 = UDim2.new(up_146, -28, up_154, 8)
v153.Position = v156
v153.BackgroundColor3 = tbl_100.CloseBtn
v153.Text = "X"
up_146 = 255
up_154 = 255
local v157 = Color3.fromRGB(up_146, 255, up_154)
v153.TextColor3 = v157
v153.TextSize = 11
v153.Font = Enum.Font.GothamBold
v153.Parent = v125
up_146 = "UICorner"
local v158 = Instance.new(up_146)
up_146 = UDim
up_146 = up_146.new
up_154 = 6
local v159 = up_146(0, up_154)
v158.CornerRadius = v159
v158.Parent = v153
v159 = v153.MouseButton1Click
local function fn_161()
    local v160 = v113:Destroy()
end
local v162 = v159:Connect(fn_161)
v162 = Instance
v162 = v162.new
local v163 = v162("TextButton")
fn_161 = 0.5
local up_164 = 0
local up_165 = 22
local v166 = UDim2.new(fn_161, -12, up_164, up_165)
v163.Size = v166
fn_161 = 0
up_164 = 0
up_165 = 38
local v167 = UDim2.new(fn_161, 8, up_164, up_165)
v163.Position = v167
v163.BackgroundColor3 = tbl_100.AccentPurple
v163.Text = "Main"
fn_161 = 255
up_164 = 255
local v168 = Color3.fromRGB(fn_161, 255, up_164)
v163.TextColor3 = v168
v163.TextSize = 12
v163.Font = Enum.Font.GothamBold
v163.Parent = v125
fn_161 = "UICorner"
local v169 = Instance.new(fn_161)
fn_161 = UDim
fn_161 = fn_161.new
up_164 = 5
local v170 = fn_161(0, up_164)
v169.CornerRadius = v170
v169.Parent = v163
v170 = Instance
v170 = v170.new
local v171 = v170("TextButton")
up_164 = 0.5
up_165 = -12
local up_172 = 0
local v173 = UDim2.new(up_164, up_165, up_172, 22)
v171.Size = v173
up_164 = 0.5
up_165 = 4
up_172 = 0
local v174 = UDim2.new(up_164, up_165, up_172, 38)
v171.Position = v174
v171.BackgroundColor3 = tbl_100.Card
v171.Text = "Misc"
v171.TextColor3 = tbl_100.TextMuted
v171.TextSize = 12
v171.Font = Enum.Font.GothamSemibold
v171.Parent = v125
up_164 = "UICorner"
local v175 = Instance.new(up_164)
up_164 = UDim
up_164 = up_164.new
up_165 = 0
up_172 = 5
local v176 = up_164(up_165, up_172)
v175.CornerRadius = v176
v175.Parent = v171
v176 = Instance
v176 = v176.new
up_165 = "Frame"
local v177 = v176(up_165)
up_165 = UDim2
up_165 = up_165.new
up_172 = 1
local up_178 = 1
local up_179 = -68
local v180 = up_165(up_172, 0, up_178, up_179)
v177.Size = v180
v180 = UDim2
v180 = v180.new
up_172 = 0
up_178 = 0
up_179 = 66
local v181 = v180(up_172, 0, up_178, up_179)
v177.Position = v181
v177.BackgroundTransparency = 1
v177.Visible = true
v177.Parent = v125
v181 = Instance
v181 = v181.new
up_172 = "Frame"
local v182 = v181(up_172)
up_172 = UDim2
up_172 = up_172.new
up_178 = 0
up_179 = 1
local v183 = up_172(1, up_178, up_179, -68)
v182.Size = v183
v183 = UDim2
v183 = v183.new
up_178 = 0
up_179 = 0
local v184 = v183(0, up_178, up_179, 66)
v182.Position = v184
v182.BackgroundTransparency = 1
v182.Visible = false
v182.Parent = v125
v184 = v163.MouseButton1Click
local function fn_186()
    v177.Visible = true
    v182.Visible = false
    v163.BackgroundColor3 = tbl_100.AccentPurple
    local v185 = Color3.fromRGB(255, 255, 255)
    v163.TextColor3 = v185
    v163.Font = Enum.Font.GothamBold
    v171.BackgroundColor3 = tbl_100.Card
    v171.TextColor3 = tbl_100.TextMuted
    v171.Font = Enum.Font.GothamSemibold
end
local v187 = v184:Connect(fn_186)
v187 = v171.MouseButton1Click
local function fn_189()
    v177.Visible = false
    v182.Visible = true
    v171.BackgroundColor3 = tbl_100.AccentPurple
    local v188 = Color3.fromRGB(255, 255, 255)
    v171.TextColor3 = v188
    v171.Font = Enum.Font.GothamBold
    v163.BackgroundColor3 = tbl_100.Card
    v163.TextColor3 = tbl_100.TextMuted
    v163.Font = Enum.Font.GothamSemibold
end
local v190 = v187:Connect(fn_189)
v190 = Instance
v190 = v190.new
local v191 = v190("TextButton")
v191.Name = "AntiHitBtn"
fn_189 = 1
up_179 = -20
local up_192 = 32
local v193 = UDim2.new(fn_189, up_179, 0, up_192)
v191.Size = v193
fn_189 = 0
up_179 = 10
up_192 = 8
local v194 = UDim2.new(fn_189, up_179, 0, up_192)
v191.Position = v194
v191.BackgroundColor3 = tbl_100.InactiveState
v191.BackgroundTransparency = 0.2
v191.Text = "Anti-Hit: OFF"
v191.TextColor3 = tbl_100.TextNormal
v191.TextSize = 12
v191.Font = Enum.Font.GothamSemibold
v191.Parent = v177
fn_189 = "UICorner"
local v195 = Instance.new(fn_189)
fn_189 = UDim
fn_189 = fn_189.new
up_179 = 0
local v196 = fn_189(up_179, 6)
v195.CornerRadius = v196
v195.Parent = v191
v196 = Instance
v196 = v196.new
up_179 = "UIStroke"
local v197 = v196(up_179)
up_179 = tbl_100.AccentPurple
v197.Color = up_179
v197.Thickness = 1
v197.Transparency = 0.6
v197.Parent = v191
up_179 = Instance
up_179 = up_179.new
local v198 = up_179("TextButton")
v198.Name = "InstantPickupBtn"
up_192 = 1
local up_199 = -20
local up_200 = 32
local v201 = UDim2.new(up_192, up_199, 0, up_200)
v198.Size = v201
up_192 = 0
up_199 = 10
up_200 = 46
local v202 = UDim2.new(up_192, up_199, 0, up_200)
v198.Position = v202
v198.BackgroundColor3 = tbl_100.InactiveState
v198.BackgroundTransparency = 0.2
v198.Text = "Instant Pick Up: OFF"
v198.TextColor3 = tbl_100.TextNormal
v198.TextSize = 12
v198.Font = Enum.Font.GothamSemibold
v198.Parent = v177
up_192 = "UICorner"
local v203 = Instance.new(up_192)
up_192 = UDim
up_192 = up_192.new
up_199 = 0
local v204 = up_192(up_199, 6)
v203.CornerRadius = v204
v203.Parent = v198
v204 = Instance
v204 = v204.new
up_199 = "UIStroke"
local v205 = v204(up_199)
up_199 = tbl_100.AccentPurple
v205.Color = up_199
v205.Thickness = 1
v205.Transparency = 0.6
v205.Parent = v198
up_199 = workspace
up_199 = up_199.DescendantAdded
local function fn_208(arg_206)
    local v207 = arg_206:IsA("ProximityPrompt")
    if v207 then
        if up_70 then
            if tbl_71[arg_206] == nil then
                tbl_71[arg_206] = arg_206.HoldDuration
            end
            arg_206.HoldDuration = 0
        end
    end
end
local v209 = up_199:Connect(fn_208)
v209 = v198.MouseButton1Click
local function fn_223()
    up_70 = (not up_70)
    if up_70 then
        v198.Text = "Instant Pick Up: ON"
        v198.BackgroundColor3 = tbl_100.ActiveState
        v205.Color = tbl_100.Border
        v205.Transparency = 0.2
        local v210 = workspace:GetDescendants()
        local v211, v212, v213 = ipairs(v210)
        for k_214, v_215 in v211, v212, v213 do
            local v216 = v_215:IsA("ProximityPrompt")
            if v216 then
                if tbl_71[v_215] == nil then
                    tbl_71[v_215] = v_215.HoldDuration
                end
                v_215.HoldDuration = 0
            end
        end
    else
        v198.Text = "Instant Pick Up: OFF"
        v198.BackgroundColor3 = tbl_100.InactiveState
        v205.Color = tbl_100.AccentPurple
        v205.Transparency = 0.6
        local v217, v218, v219 = pairs(tbl_71)
        for k_220, v_221 in v217, v218, v219 do
            if k_220 then
                if k_220.Parent then
                    k_220.HoldDuration = v_221
                end
            end
        end
        local v222 = table.clear(tbl_71)
    end
end
local v224 = v209:Connect(fn_223)
v224 = v191.MouseButton1Click
local function fn_225()
    v68 = (not v68)
    if v68 then
        v191.Text = "Anti-Hit: ON"
        v191.BackgroundColor3 = tbl_100.ActiveState
        v197.Color = tbl_100.Border
        v197.Transparency = 0.2
    else
        v191.Text = "Anti-Hit: OFF"
        v191.BackgroundColor3 = tbl_100.InactiveState
        v197.Color = tbl_100.AccentPurple
        v197.Transparency = 0.6
    end
end
local v226 = v224:Connect(fn_225)
v226 = Instance
v226 = v226.new
local v227 = v226("TextButton")
v227.Name = "BgStyleBtn"
fn_225 = 1
local up_228 = -20
local up_229 = 32
local v230 = UDim2.new(fn_225, up_228, 0, up_229)
v227.Size = v230
fn_225 = 0
up_228 = 10
up_229 = 8
local v231 = UDim2.new(fn_225, up_228, 0, up_229)
v227.Position = v231
v227.BackgroundColor3 = tbl_100.InactiveState
v227.BackgroundTransparency = 0.2
v227.Text = "Background: Jen Theme"
v227.TextColor3 = tbl_100.TextNormal
v227.TextSize = 12
v227.Font = Enum.Font.GothamSemibold
v227.Parent = v182
fn_225 = "UICorner"
local v232 = Instance.new(fn_225)
fn_225 = UDim
fn_225 = fn_225.new
up_228 = 0
local v233 = fn_225(up_228, 6)
v232.CornerRadius = v233
v232.Parent = v227
v233 = 3
up_228 = v227.MouseButton1Click
local function fn_234()
    v233 = (v233 + 1)
    if 3 < v233 then
        v233 = 1
    end
    if v233 == 1 then
        v227.Text = "Background: Deep Purple"
        v132.Visible = false
        v125.BackgroundColor3 = tbl_100.Background
        v125.BackgroundTransparency = 0.1
    else
        if v233 == 2 then
            v227.Text = "Background: Transparent"
            v132.Visible = false
            v125.BackgroundTransparency = 1
        else
            if v233 == 3 then
                v227.Text = "Background: Jen Theme"
                v125.BackgroundTransparency = 0.4
                v132.Visible = true
            end
        end
    end
end
local v235 = up_228:Connect(fn_234)
v235 = Instance
v235 = v235.new
local v236 = v235("TextButton")
v236.Name = "ScaleBtn"
fn_234 = 1
local up_237 = -20
local up_238 = 0
local v239 = UDim2.new(fn_234, up_237, up_238, 32)
v236.Size = v239
fn_234 = 0
up_237 = 10
up_238 = 0
local v240 = UDim2.new(fn_234, up_237, up_238, 46)
v236.Position = v240
v236.BackgroundColor3 = tbl_100.InactiveState
v236.BackgroundTransparency = 0.2
v236.Text = "GUI Scale: 1.0x"
v236.TextColor3 = tbl_100.TextNormal
v236.TextSize = 12
v236.Font = Enum.Font.GothamSemibold
v236.Parent = v182
fn_234 = "UICorner"
local v241 = Instance.new(fn_234)
fn_234 = UDim
fn_234 = fn_234.new
up_237 = 0
up_238 = 6
local v242 = fn_234(up_237, up_238)
v241.CornerRadius = v242
v241.Parent = v236
local tbl_243 = {}
up_237 = 0.8
up_238 = 1
local up_244 = 1.4
table.insert(tbl_243, up_237)
table.insert(tbl_243, up_238)
table.insert(tbl_243, 1.2)
table.insert(tbl_243, up_244)
up_237 = 2
up_238 = v236.MouseButton1Click
local function fn_245()
    up_237 = (up_237 + 1)
    if (#tbl_243) < up_237 then
        up_237 = 1
    end
    v128.Scale = tbl_243[up_237]
    v236.Text = ("GUI Scale: " .. tbl_243[up_237] .. "x")
end
local v246 = up_238:Connect(fn_245)
v246 = Instance
v246 = v246.new
local v247 = v246("Frame")
v247.Name = "TeleportOverlay"
fn_245 = 1
local v248 = UDim2.fromScale(fn_245, 1)
v247.Size = v248
fn_245 = 15
local v249 = Color3.fromRGB(fn_245, 8, 20)
v247.BackgroundColor3 = v249
v247.BackgroundTransparency = 1
v247.Visible = false
v247.ZIndex = 5000
v247.Parent = v113
fn_245 = "ImageLabel"
local v250 = Instance.new(fn_245)
fn_245 = Vector2
fn_245 = fn_245.new
local v251 = fn_245(0.5, 0.5)
v250.AnchorPoint = v251
v251 = UDim2
v251 = v251.new
local up_252 = 0.38
local v253 = v251(0.5, 0, up_252, 0)
v250.Position = v253
v253 = UDim2
v253 = v253.fromOffset
local v254 = v253(125, 125)
v250.Size = v254
v250.BackgroundTransparency = 1
v250.Image = v65
v254 = Enum
v254 = v254.ScaleType
v254 = v254.Fit
v250.ScaleType = v254
v250.ZIndex = 5001
v250.Parent = v247
v254 = Instance
v254 = v254.new
local v255 = v254("TextLabel")
up_252 = 0
local v256 = Vector2.new(0.5, up_252)
v255.AnchorPoint = v256
up_252 = 0
local up_257 = 5
local v258 = UDim2.new(0.5, up_252, 0.5, up_257)
v255.Position = v258
up_252 = 36
local v259 = UDim2.fromOffset(400, up_252)
v255.Size = v259
v255.BackgroundTransparency = 1
v255.Text = "JEN ANTI HIT LOADING..."
v255.TextColor3 = tbl_100.AccentPink
v255.Font = Enum.Font.GothamBold
v255.TextSize = 22
v255.ZIndex = 5001
v255.Parent = v247
local v260 = Instance.new("Frame")
up_252 = 0.5
local v261 = Vector2.new(up_252, 0)
v260.AnchorPoint = v261
up_252 = 0.5
up_257 = 0.57
local v262 = UDim2.new(up_252, 0, up_257, 10)
v260.Position = v262
up_252 = 260
local v263 = UDim2.fromOffset(up_252, 6)
v260.Size = v263
up_252 = 35
up_257 = 45
local v264 = Color3.fromRGB(up_252, 20, up_257)
v260.BackgroundColor3 = v264
v260.BorderSizePixel = 0
v260.ZIndex = 5001
v260.Parent = v247
up_252 = "UICorner"
local v265 = Instance.new(up_252)
up_252 = UDim
up_252 = up_252.new
up_257 = 0
local v266 = up_252(1, up_257)
v265.CornerRadius = v266
v265.Parent = v260
v266 = Instance
v266 = v266.new
local v267 = v266("Frame")
up_257 = 0
local v268 = UDim2.new(up_257, 0, 1, 0)
v267.Size = v268
v267.BackgroundColor3 = tbl_100.Border
v267.BorderSizePixel = 0
v267.ZIndex = 5002
v267.Parent = v260
up_257 = "UICorner"
local v269 = Instance.new(up_257)
up_257 = UDim
up_257 = up_257.new
local v270 = up_257(1, 0)
v269.CornerRadius = v270
v269.Parent = v267
local function fn_291(arg_271)
    if not (v68) then
        return
    end
    if arg_271 then
        if not (arg_271.Parent) then
            return
        end
    else
        return
    end
    v247.Visible = true
    v247.BackgroundTransparency = 0
    local v272 = UDim2.new(0, 0, 1, 0)
    v267.Size = v272
    v255.Text = "JEN ANTI HIT LOADING..."
    local v273, v274, v275 = ipairs(tbl_87)
    for k_276, v_277 in v273, v274, v275 do
        if not (v68) then
            v247.Visible = false
            return
        end
        local v278 = TweenInfo.new(0.12)
        local tbl_279 = {}
        local v280 = UDim2.new((k_276 / (#tbl_87)), 0, 1, 0)
        tbl_279.Size = v280
        local v281 = v10:Create(v267, v278, tbl_279)
        local v282 = v281:Play()
        if k_276 == (#tbl_87) then
            v255.Text = "JEN ANTI HIT READY!"
        end
        local v283 = CFrame.new(v_277)
        arg_271:PivotTo(v283)
        if k_276 < (#tbl_87) then
            local v284 = v8.Heartbeat:Wait()
        end
    end
    local v285 = task.wait(0.25)
    local v286 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tbl_287 = {}
    tbl_287.BackgroundTransparency = 1
    local v288 = v10:Create(v247, v286, tbl_287)
    local v289 = v288:Play()
    local v290 = v288.Completed:Wait()
    v247.Visible = false
end
local function fn_296(arg_292, arg_293)
    if arg_293 ~= up_6 then
        return
    end
    if v68 then
        if up_67 then
            return
        end
    else
        return
    end
    local v294 = fn_86(arg_292)
    if not (v294) then
        return
    end
    if not (up_6.Character) then
        return
    end
    up_67 = true
    local v295 = fn_291(up_6.Character)
    up_67 = false
end
local v297 = v5.PromptTriggered:Connect(fn_296)