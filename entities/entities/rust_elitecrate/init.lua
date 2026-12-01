AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")
util.AddNetworkString("grust_EliteOpen")
util.AddNetworkString("grust_EliteSync")
util.AddNetworkString("grust_EliteTake")
local MODEL = "models/environment/crates/elite_crate.mdl"
local FALLBACK = "models/props_junk/wood_crate001a.mdl"
local USE_DIST = 200 * 200
-- id, min amount, max amount
local LOOT = {{"RifleBody", 1, 2}, {"SemiAutoBody", 1, 2}, {"SmgBody", 1, 2}, {"MetalSpring", 1, 3}, {"MetalBlade", 1, 3}, {"RoadSign", 1, 2}, {"Rope", 1, 2}, {"Scrap", 50, 150}, {"Metal", 100, 300}, {"HQMetal", 20, 60}, {"GunPowder", 20, 50}, {"Cloth", 20, 50}, {"LowGradeFueld", 20, 50}, {"Ammo_556", 10, 30}, {"Syringe", 1, 2}, {"AssaultRifle", 1, 1}, {"RustLR300", 1, 1}, {"RustThompson", 1, 1},}
local function GiveToPlayer(ply, id, amt)
    if not IsValid(ply) or not ply.GInv then return false end
    local def = RustOfficial.GetItem(id)
    if not def then return false end
    local max = def.Max or 1
    local left = amt
    while left > 0 do
        local ok, slot = false, nil
        for i = 1, 24 do
            local sd = ply.GInv[i]
            if not sd or not next(sd) then
                ok, slot = true, i
                break
            end
        end

        if not ok then break end
        local cur = ply.GInv[slot] and ply.GInv[slot]["Inventory"]
        local space = max - ((cur and cur.Count) or 0)
        local add = math.min(space, left)
        if add <= 0 then break end
        ply.GInv[slot] = ply.GInv[slot] or {}
        ply.GInv[slot]["Inventory"] = {
            id = id,
            dur = 100,
            Count = add,
            slot = slot,
            wModel = def.wModel,
            weapon = def.weapon
        }

        left = left - add
    end

    if left < amt then
        SendInv(ply)
        return true
    end
    return false
end

function ENT:Initialize()
    self:SetModel(util.IsValidModel(MODEL) and MODEL or FALLBACK)
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then phys:Wake() end
    self.Inv = {}
    self:Fill()
end

function ENT:Fill()
    local slot = 0
    for i = 1, 6 do
        local selectloot = math.random(1, #LOOT)
        local getloot = LOOT[selectloot]
        local id, min, max = getloot[1], getloot[2], getloot[3]
        if RustOfficial.GetItem(id) then
            slot = slot + 1
            self.Inv[slot] = {
                id = id,
                amt = math.random(min, max)
            }
        end
    end
end

function ENT:SendContents(ply)
    if not IsValid(ply) then return end
    local count = 0
    for _ in pairs(self.Inv) do
        count = count + 1
    end

    net.Start("grust_EliteSync")
    net.WriteEntity(self)
    net.WriteUInt(count, 6)
    for slot, item in pairs(self.Inv) do
        net.WriteUInt(slot, 6)
        net.WriteString(item.id)
        net.WriteUInt(item.amt, 16)
    end

    net.Send(ply)
end

function ENT:Use(activator)
    if not IsValid(activator) or not activator:IsPlayer() then return end
    net.Start("grust_EliteOpen")
    net.WriteEntity(self)
    net.Send(activator)
    self:SendContents(activator)
end

local function Validate(ply, ent)
    if not IsValid(ent) or ent:GetClass() ~= "rust_elitecrate" then return false end
    return ply:GetPos():DistToSqr(ent:GetPos()) <= USE_DIST
end

function RespawnCrate(entz, pos)
    local ent = ents.Create("rust_elitecrate")
    if not IsValid(ent) then return end
    ent:SetPos(pos)
    ent:Spawn()
    ent:Activate()
    ent.Inv = {}
    ent:Fill()
    ent:SendContents(ply)
end

local lastTake = {}
net.Receive("grust_EliteTake", function(len, ply)
    if (lastTake[ply] or 0) > CurTime() then return end
    lastTake[ply] = CurTime() + 0.1
    local ent = net.ReadEntity()
    net.ReadUInt(3)
    local slot = net.ReadUInt(8)
    if not Validate(ply, ent) then return end
    local item = ent.Inv[slot]
    if not item then return end
    if GiveToPlayer(ply, item.id, item.amt) then
        ent.Inv[slot] = nil
        ent:SendContents(ply)
        if table.Count(ent.Inv) <= 0 then
            timer.Simple(60 * 5, function() RespawnCrate(ent, entPos) end)
            ent:Remove()
        end
    end
end)

hook.Add("PlayerDisconnected", "grust_elite_cleanup", function(ply) lastTake[ply] = nil end)
concommand.Add("grust_elite_fill", function(ply)
    if not IsValid(ply) or not ply:IsAdmin() then return end
    local ent = ply:GetEyeTrace().Entity
    if not IsValid(ent) or ent:GetClass() ~= "rust_elitecrate" then return end
    ent.Inv = {}
    ent:Fill()
    ent:SendContents(ply)
end)