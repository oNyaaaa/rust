local function CalculateDamage(baseDamage, distance, hitgroup)
    local distMeters = distance * 0.01905
    local falloff = 1.0
    if distMeters > 40 then falloff = math.Clamp(1.0 - ((distMeters - 40) / 160) * 0.45, 0.55, 1.0) end
    local mult = 1.0
    if hitgroup == HITGROUP_HEAD then
        mult = 2.0
    elseif hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH then
        mult = 1.0
    elseif hitgroup == HITGROUP_LEFTARM or hitgroup == HITGROUP_RIGHTARM or hitgroup == HITGROUP_LEFTLEG or hitgroup == HITGROUP_RIGHTLEG then
        mult = 0.75
    end
    return math.Round(baseDamage * falloff * mult, 1)
end

hook.Add("ScalePlayerDamage", "BallDmg", function(ply, hitgroup, dmginfo)
    local attk = dmginfo:GetAttacker()
    local dist = attk:GetPos():Distance(ply:GetPos())
    CalculateDamage(dmginfo:GetDamage(), dist, hitgroup)
end)