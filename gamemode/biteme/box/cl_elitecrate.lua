if SERVER then return end

local CONT_LOOT = 3
local USE_DIST = 200 * 200

function GRUST_CloseElite()
    if IsValid(GRUST_ELITE) then GRUST_ELITE:Remove() end
    GRUST_ELITE = nil
    GRUST_ELITE_ENT = nil
    GRUST_ELITE_INV = nil
    GRUST_ELITE_OWNINV = nil
    GRUST_ELITE_OWNHOTBAR = nil
end

local function CreateEliteWindow(ent)
    if not IsValid(ent) then return end
    GRUST_CloseElite()
    GRUST_ELITE_ENT = ent

    local frame = vgui.Create("DFrame")
    if not IsValid(frame) then return end
    frame:SetSize(1160, 650)
    frame:Center()
    frame:SetTitle("Elite Crate")
    frame:MakePopup()
    frame.Paint = function(s, w, h) draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 100)) end
    GRUST_ELITE = frame

    -- Crate inventory
    local lootInv = vgui.Create("grust_LootInventory", frame)
    if not IsValid(lootInv) then
        frame:Remove()
        ErrorNoHalt("[gRust] Failed to create grust_LootInventory\n")
        return
    end

    lootInv:SetPos(30, 70)
    lootInv.TakeNet = "grust_EliteTake"
    lootInv.TakeEnt = ent
    GRUST_ELITE_INV = lootInv

    -- Player inventory
    local ownInv = vgui.Create("grust_Inventory", frame)
    if not IsValid(ownInv) then
        frame:Remove()
        return
    end

    ownInv:SetPos(590, 70)
    ownInv:SetInventory(GRUST_LASTINV or {})
    GRUST_ELITE_OWNINV = ownInv

    -- Player hotbar
    local ownHotbar = vgui.Create("grust_Hotbar", frame)
    if IsValid(ownHotbar) then
        ownHotbar:SetPos(590, 440)
        ownHotbar:SetInventory(GRUST_LASTINV or {})
        GRUST_ELITE_OWNHOTBAR = ownHotbar
    end

    frame.OnClose = function()
        GRUST_ELITE = nil
        GRUST_ELITE_ENT = nil
        GRUST_ELITE_INV = nil
        GRUST_ELITE_OWNINV = nil
        GRUST_ELITE_OWNHOTBAR = nil
    end
end

net.Receive("grust_EliteOpen", function()
    CreateEliteWindow(net.ReadEntity())
end)

net.Receive("grust_EliteSync", function()
    local ent = net.ReadEntity()
    local items = {}
    for _ = 1, net.ReadUInt(6) do
        local slot = net.ReadUInt(6)
        items[slot] = {
            id = net.ReadString(),
            amt = net.ReadUInt(16)
        }
    end

    if not IsValid(GRUST_ELITE) or GRUST_ELITE_ENT ~= ent then return end
    if not IsValid(GRUST_ELITE_INV) then return end

    local data = {}
    for slot, item in pairs(items) do
        data[slot] = { id = item.id, dur = 100, count = item.amt }
    end
    GRUST_ELITE_INV:SetInventory({ [CONT_LOOT] = data })
end)

hook.Add("Think", "grust_elite_autoclose", function()
    if not IsValid(GRUST_ELITE) or not IsValid(GRUST_ELITE_ENT) then return end
    local ent = GRUST_ELITE_ENT
    if not IsValid(ent) or ent:GetPos():DistToSqr(LocalPlayer():GetPos()) > USE_DIST then GRUST_CloseElite() end
end)

concommand.Add("grust_closeelite", GRUST_CloseElite)