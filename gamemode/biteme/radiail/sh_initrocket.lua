-- lua/autorun/sh_radial_menu.lua
RadialMenu = RadialMenu or {}
-- ===== CONFIG =====
-- name = label shown on the wheel, class = scripted entity to spawn
RadialMenu.Items = {
    {
        name = "Rocket",
        class = "item_rpgrocket",
        Mat = Material("materials/items/ammo/rocket.png", "nobip smooth"),
    },
    {
        name = "",
        class = "",
        Mat = Material("materials/icons/ammo.png", "nobip smooth"),
    },
    {
        name = "",
        class = "",
        Mat = Material("materials/icons/ammo.png", "nobip smooth"),
    },
    {
        name = "",
        class = "",
        Mat = Material("materials/icons/ammo.png", "nobip smooth"),
    },
}

RadialMenu.InnerRadius = 70
RadialMenu.OuterRadius = 220
RadialMenu.SpawnDistance = 400 -- max trace distance for placement
RadialMenu.Cooldown = 0.5 -- seconds between spawns per player
RadialMenu.AdminOnly = false
-- weapon that opens the wheel (hold it, press the open key)
RadialMenu.WeaponClass = "rust_rpg" -- compared in lowercase, so case doesn't matter
RadialMenu.OpenKey = MOUSE_RIGHT
RadialMenu.RequireWeapon = true -- false = the +radial bind works with any weapon
-- ===== SNAP CONFIG =====
RadialMenu.SnapRange = 256 -- how far from where you aim to look for pieces to snap to
RadialMenu.WallHeight = 128 -- height of your wall model (ceilings stack this high)
-- free = true  -> can be placed on the ground if nothing to snap to
-- free = false -> refuses to place unless it finds a socket
-- mode: "edge"  = bottom-centre sits on the top edge of the target (walls/doors)
--       "side"  = placed next to the target, same angle (foundations)
--       "stack" = placed WallHeight above the target's top (ceilings)
--       "top"   = placed on top of the target (stairs)
-- angOffset: rotate the piece if your model faces the wrong way on an edge
--            (try 90, -90 or 180 on the yaw)
RadialMenu.Snap = {}
-- ==================
local function IsDeployWeapon(wep)
    return IsValid(wep) and string.lower(wep:GetClass()) == string.lower(RadialMenu.WeaponClass)
end

-- ================= SERVER =================
if SERVER then
    util.AddNetworkString("RocketMenu_Spawn")
    local lastSpawn = {}
    -- world-space direction from a local direction
    local function WorldDir(ent, v)
        return (ent:LocalToWorld(v) - ent:GetPos()):GetNormalized()
    end

    -- candidate attach points on a target piece
    local function Sockets(target, rule)
        local mins, maxs = target:OBBMins(), target:OBBMaxs()
        local c = (mins + maxs) / 2
        local out = {}
        if rule.mode == "edge" or rule.mode == "side" then
            local z = (rule.mode == "edge") and maxs.z or mins.z
            local pts = {{Vector(maxs.x, c.y, z), Vector(1, 0, 0), "x"}, {Vector(mins.x, c.y, z), Vector(-1, 0, 0), "x"}, {Vector(c.x, maxs.y, z), Vector(0, 1, 0), "y"}, {Vector(c.x, mins.y, z), Vector(0, -1, 0), "y"},}
            for _, p in ipairs(pts) do
                out[#out + 1] = {
                    pos = target:LocalToWorld(p[1]),
                    normal = WorldDir(target, p[2]),
                    axis = p[3],
                }
            end
        else -- stack / top
            out[1] = {
                pos = target:LocalToWorld(Vector(c.x, c.y, maxs.z)),
                normal = WorldDir(target, Vector(0, 0, 1)),
            }
        end
        return out
    end

    local rocketselected = net.Receive("RocketMenu_Spawn", function(len, ply) ply.RocketSelected = RadialMenu.Items[net.ReadInt(8)].class end)
    hook.Add("PlayerDisconnected", "RocketMenu_Cleanup", function(ply) lastSpawn[ply] = nil end)
    return
end

-- ================= CLIENT =================
local open = false
local selected = 0
local openTime = 0
local cx, cy
local function GetSelected()
    local items = RadialMenu.Items
    local n = #items
    if n == 0 then return 0 end
    local dx, dy = gui.MouseX() - cx, gui.MouseY() - cy
    if math.sqrt(dx * dx + dy * dy) < RadialMenu.InnerRadius then return 0 end
    local seg = 360 / n
    local ang = math.deg(math.atan2(dy, dx))
    local rel = (ang + 90 + seg / 2) % 360
    return math.floor(rel / seg) + 1
end

local function ArcPoly(a0, a1, r0, r1)
    local poly = {}
    local steps = 10
    for i = 0, steps do
        local a = math.rad(a0 + (a1 - a0) * (i / steps))
        poly[#poly + 1] = {
            x = cx + math.cos(a) * r1,
            y = cy + math.sin(a) * r1
        }
    end

    for i = steps, 0, -1 do
        local a = math.rad(a0 + (a1 - a0) * (i / steps))
        poly[#poly + 1] = {
            x = cx + math.cos(a) * r0,
            y = cy + math.sin(a) * r0
        }
    end
    return poly
end

surface.CreateFont("RocketMenu_Font", {
    font = "Roboto",
    size = 20,
    weight = 700
})

surface.CreateFont("RocketMenu_Center", {
    font = "Roboto",
    size = 24,
    weight = 800
})

local function OpenMenu()
    if open then return end
    open = true
    openTime = SysTime()
    selected = 0
    cx, cy = ScrW() / 2, ScrH() / 2
    gui.EnableScreenClicker(true)
    input.SetCursorPos(cx, cy)
end

local function CloseMenu(doSelect)
    if not open then return end
    open = false
    gui.EnableScreenClicker(false)
    if doSelect and selected > 0 then
        net.Start("RocketMenu_Spawn")
        net.WriteUInt(selected, 8)
        net.SendToServer()
        surface.PlaySound("buttons/button15.wav")
    end
end

-- optional manual bind: bind g +radial   (releasing the key does nothing)
concommand.Add("+radialrocket", function()
    if RadialMenu.RequireWeapon and not IsDeployWeapon(LocalPlayer():GetActiveWeapon()) then return end
    OpenMenu()
end)

concommand.Add("-radialrocket", function() end)
-- open with the deploy weapon: press right-click once, then pick with left-click
local wasDown = false
hook.Add("Think", "RocketMenu_WeaponOpen", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    local holding = IsDeployWeapon(ply:GetActiveWeapon())
    local keyDown = input.IsMouseDown(RadialMenu.OpenKey)
    if open then
        -- weapon switched or died: cancel
        if not holding or not ply:Alive() then CloseMenu(false) end
    elseif holding and keyDown and not wasDown and ply:Alive() and not vgui.CursorVisible() and not gui.IsGameUIVisible() then
        OpenMenu()
    end

    wasDown = keyDown
end)

hook.Add("GUIMousePressed", "RocketMenu_Click", function(code)
    if not open then return end
    if SysTime() - openTime < 0.2 then -- ignore the click that opened it
        return
    end

    if code == MOUSE_LEFT then
        CloseMenu(true) -- place the hovered piece and close
    elseif code == MOUSE_RIGHT then
        CloseMenu(false) -- cancel
    end
end)

hook.Add("HUDPaint", "RocketMenu_Draw", function()
    if not open then return end
    local items = RadialMenu.Items
    local n = #items
    local seg = 360 / n
    local gap = 1.5
    selected = GetSelected()
    draw.NoTexture()
    for i, item in ipairs(items) do
        local center = -90 + (i - 1) * seg
        local a0, a1 = center - seg / 2 + gap, center + seg / 2 - gap
        local hovered = i == selected
        surface.SetDrawColor(hovered and Color(60, 140, 255, 220) or Color(20, 20, 20, 190))
        local r1 = hovered and RadialMenu.OuterRadius + 12 or RadialMenu.OuterRadius
        surface.DrawPoly(ArcPoly(a0, a1, RadialMenu.InnerRadius, r1))
        local mid = math.rad(center)
        local tr = (RadialMenu.InnerRadius + RadialMenu.OuterRadius) / 2
        draw.SimpleText(item.name, "RocketMenu_Font", cx + math.cos(mid) * tr, cy + math.sin(mid) * tr, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    --local label = selected > 0 and items[selected].class or "Right-click to cancel"
    --draw.SimpleText(label, "RocketMenu_Center", cx, cy, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    local mat = items[selected] ~= nil and items[selected].Mat or ""
    if mat == "" then return end
    surface.SetMaterial(mat)
    surface.SetDrawColor(color_white)
    surface.DrawTexturedRect(cx - 30, cy - 25, 64, 64)
end)

-- stop the weapon from firing while the wheel is open
hook.Add("CreateMove", "RocketMenu_BlockAttack", function(cmd)
    if open then
        cmd:RemoveKey(IN_ATTACK)
        cmd:RemoveKey(IN_ATTACK2)
    end
end)