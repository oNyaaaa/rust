AddCSLuaFile()
SWEP.PrintName = "Syringe"
SWEP.Category = ""
SWEP.Spawnable = true
SWEP.DrawCrosshair = false
SWEP.UseHands = true
SWEP.ViewModel = "models/weapons/darky_m/c_bandages.mdl"
SWEP.WorldModel = "models/weapons/darky_m/w_bandages.mdl"
SWEP.Slot = 5
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.Uses = 0
SWEP.UsesMax = 1
SWEP.Targ = NULL
function SWEP:Initialize()
    self:SetHoldType("grenade")
end

function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + 5.5)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    self:SendWeaponAnim(ACT_VM_THROW)
    self:EmitSound("zohart/bandages/wraparm.wav")
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if SERVER then
        local maxhp = math.Clamp(ply:Health() + 8, 0, ply:GetMaxHealth())
        ply:SetHealth(maxhp)
        local selfus = self.Uses
        local selfusm = self.UsesMax
        timer.Simple(5, function()
            selfus = selfus + 1
            if selfus >= selfusm then
                GInv_RemoveAmount(ply, "Bandage", 1)
                self:Remove()
            end
        end)
    end
end

function SWEP:SecondaryAttack()
    self:SetNextSecondaryFire(CurTime() + 2.5)
end