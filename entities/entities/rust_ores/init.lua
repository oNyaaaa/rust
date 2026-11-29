AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
function ENT:Initialize()
    self:SetModel("models/environment/ores/ore_node_stage1.mdl")
    self:SetSkin(math.random(1, 3))
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_VPHYSICS)
    local phys = self:GetPhysicsObject()
    self.firsthit = false
    if IsValid(phys) then phys:Wake() end
    self.SetHealthz = 300
    self.SpawnTime = CurTime()
end

function ENT:SpawnFunction(ply, tr)
    if not tr.Hit then return end
    local ent = ents.Create("rust_ores")
    ent:SetPos(tr.HitPos + tr.HitNormal * 32)
    ent:Spawn()
    ent:Activate()
    return ent
end

function ENT:RecoveryTime(pos)
    timer.Simple(60 * 5, function()
        if not util.IsInWorld(pos) then return end
        local ent = ents.Create("rust_ores")
        ent:SetPos(pos)
        ent:Spawn()
        ent:Activate()
    end)
end

local allowedWeps = {
    ["rust_rock"] = true,
    ["rust_stone_pickaxe"] = true,
    ["rust_pickaxe"] = true,
}

local MultiPly = {
    ["rust_rock"] = 1,
    ["rust_stone_pickaxe"] = 1.5,
    ["rust_pickaxe"] = 1.8,
}

function ENT:NewWeakspot()
    local mins, maxs = self:OBBMins(), self:OBBMaxs()
    local center = self:LocalToWorld((mins + maxs) / 2)
    local radius = (maxs - mins):Length() + 50
    local old = self:GetNW2Vector("Weakspot")
    for _ = 1, 30 do
        -- random direction around the rock, slightly biased upward so the top is possible
        local dir = Vector(math.Rand(-0.6, 0.6), math.Rand(-0.6, 0.6), math.Rand(0.4, 1))
        dir:Normalize()
        local tr = util.TraceLine({
            start = center + dir * radius,
            endpos = center,
            filter = function(e) return e == self end
        })

        if tr.Hit and tr.Entity == self then
            local pos = tr.HitPos + tr.HitNormal * 2
            -- skip spots too close to the previous one so it actually moves
            if old == vector_origin or pos:DistToSqr(old) > 30 * 30 then
                self:SetNW2Vector("Weakspot", pos)
                return
            end
        end
    end

    -- fallback if no trace hit: top of the rock
    self:SetNW2Vector("Weakspot", self:LocalToWorld(Vector(0, 0, maxs.z)))
end

function GRUST_GetItemFromWep(ply, wepID)
    local total = 0
    for _, c in ipairs({INV, HOT}) do
        for i = 1, SIZE[c] do
            local it = GetItem(ply, c, i)
            if it and it.id == wepID and it.Count < GetMaxStack(it.id) then total = total + it.Count end
        end
    end
    return total
end

local placeHolster = {30, 60, 90, 120}
function ENT:OnTakeDamage(dmg)
    if not IsValid(self) then return end
    if not self.ws then
        self:NewWeakspot()
        self.ws = true
    end

    local attacker = dmg:GetAttacker()
    if not (IsValid(attacker) and attacker:IsPlayer()) then return end
    local wep = attacker:GetActiveWeapon()
    if not IsValid(wep) then return end
    if not allowedWeps[wep:GetClass()] then return end
    local ws = self:GetNW2Vector("Weakspot")
    if self.SetHealthz == nil then self.SetHealthz = 300 end
    self.SetHealthz = self.SetHealthz - 30
    local ent = self
    if self:GetSkin() == 3 then
        local item = RustOfficial.GetItem("Stone")
        if ent.amount == nil then ent.amount = 0 end
        if ent.amount >= #placeHolster then ent.amount = 0 end
        local mathd = GRUST_GetItemFromWep(attacker, "Stone")
        ent.amount = ent.amount + 1
        if mathd >= item.Max then ent.amount = 1 end
        if ws ~= vector_origin and attacker:GetEyeTrace().HitPos:DistToSqr(ws) < 25 * 25 then
            local Multi = MultiPly[wep:GetClass()]
            AddItemsToGmodCount(attacker, item.name, 100, nil, placeHolster[ent.amount] * Multi)
        else
            AddItemsToGmodCount(attacker, item.name, 100, nil, 30)
        end
    elseif self:GetSkin() == 2 then
        local item = RustOfficial.GetItem("SulfurOre")
        if ent.amount == nil then ent.amount = 0 end
        if ent.amount >= #placeHolster then ent.amount = 0 end
        local mathd = GRUST_GetItemFromWep(attacker, "Stone")
        ent.amount = ent.amount + 1
        if mathd >= item.Max then ent.amount = 1 end
        if ws ~= vector_origin and attacker:GetEyeTrace().HitPos:DistToSqr(ws) < 25 * 25 then
            local Multi = MultiPly[wep:GetClass()]
            AddItemsToGmodCount(attacker, item.name, 100, nil, placeHolster[ent.amount] * Multi)
        else
            AddItemsToGmodCount(attacker, item.name, 100, nil, 30)
        end
    else
        local item = RustOfficial.GetItem("MetalOre")
        if ent.amount == nil then ent.amount = 0 end
        if ent.amount >= #placeHolster then ent.amount = 0 end
        local mathd = GRUST_GetItemFromWep(attacker, "Stone")
        ent.amount = ent.amount + 1
        if mathd >= item.Max then ent.amount = 1 end
        if ws ~= vector_origin and attacker:GetEyeTrace().HitPos:DistToSqr(ws) < 25 * 25 then
            local Multi = MultiPly[wep:GetClass()]
            AddItemsToGmodCount(attacker, item.name, 100, nil, placeHolster[ent.amount] * Multi)
        else
            AddItemsToGmodCount(attacker, item.name, 100, nil, 30)
        end
    end

    if self.SetHealthz <= 240 then
        self:SetModel("models/environment/ores/ore_node_stage2.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        local phys = self:GetPhysicsObject()
        self.firsthit = false
        if IsValid(phys) then phys:Wake() end
    end

    if self.SetHealthz <= 150 then
        self:SetModel("models/environment/ores/ore_node_stage3.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        local phys = self:GetPhysicsObject()
        self.firsthit = false
        if IsValid(phys) then phys:Wake() end
    end

    if self.SetHealthz <= 60 then
        self:SetModel("models/environment/ores/ore_node_stage4.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        local phys = self:GetPhysicsObject()
        self.firsthit = false
        if IsValid(phys) then phys:Wake() end
    end

    if ws ~= vector_origin and attacker:GetEyeTrace().HitPos:DistToSqr(ws) < 25 * 25 then
        self.SetHealthz = (self.SetHealthz or 300) - 30 -- bonus on top of the normal 30
        self:NewWeakspot()
        attacker:EmitSound("farming/flare_hit.wav")
    else
        attacker:EmitSound("tools/rock_strike_1.mp3")
    end

    if self.SetHealthz <= 0 then
        self:RecoveryTime(self:GetPos())
        self:Remove()
    end
end

function ENT:Think()
end

function ENT:Use(btn, ply)
end

function ENT:StartTouch(ent)
    return false
end

function ENT:EndTouch(ent)
    return false
end

function ENT:Touch(ent)
    return false
end