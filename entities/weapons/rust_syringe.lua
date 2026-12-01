AddCSLuaFile()
SWEP.PrintName = "Syringe"
SWEP.Category = ""
SWEP.Spawnable = true
SWEP.DrawCrosshair = false
SWEP.UseHands = true
SWEP.ViewModel = "models/weapons/darky_m/c_syringe_v2.mdl"
SWEP.WorldModel = "models/weapons/darky_m/w_syringe_v2.mdl"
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
    self:SetNextPrimaryFire(CurTime() + 2.5)
    self:SendWeaponAnim(ACT_VM_THROW)
    self:EmitSound("weapons/syringe_inject.wav")
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if SERVER then
        timer.Simple(0.2, function()
            local maxhp = math.Clamp(ply:Health() + 5, 0, ply:GetMaxHealth())
            ply:SetHealth(maxhp)
        end)

        timer.Simple(0.8, function()
            local maxhp = math.Clamp(ply:Health() + 5, 0, ply:GetMaxHealth())
            ply:SetHealth(maxhp)
        end)

        timer.Simple(1.5, function()
            local maxhp = math.Clamp(ply:Health() + 5, 0, ply:GetMaxHealth())
            ply:SetHealth(maxhp)
        end)

        timer.Simple(2, function()
            self.Uses = self.Uses + 1
            if self.Uses >= self.UsesMax then
                GInv_RemoveAmount(ply, "Syringe", 1)
                self:Remove()
            end
        end)
    end
end

function SWEP:SecondaryAttack()
    self:SetNextSecondaryFire(CurTime() + 2.5)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    self:EmitSound("weapons/rust_mp3/syringe-inject-friend.mp3")
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    local lock = ply:GetEyeTrace().Entity
    self.Targ = lock
    if SERVER then
        timer.Simple(0.2, function()
            local maxhp = math.Clamp(self.Targ:Health() + 5, 0, self.Targ:GetMaxHealth())
            self.Targ:SetHealth(maxhp)
        end)

        timer.Simple(0.8, function()
            local maxhp = math.Clamp(self.Targ:Health() + 5, 0, self.Targ:GetMaxHealth())
            self.Targ:SetHealth(maxhp)
        end)

        timer.Simple(1.5, function()
            local maxhp = math.Clamp(self.Targ:Health() + 5, 0, self.Targ:GetMaxHealth())
            self.Targ:SetHealth(maxhp)
        end)

        timer.Simple(2, function()
            self.Uses = self.Uses + 1
            if self.Uses >= self.UsesMax then
                GInv_RemoveAmount(ply, "Syringe", 1)
                self:Remove()
            end
        end)
    end
end