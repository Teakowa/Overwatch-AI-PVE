#!mainFile "../../main.opy"

globalvar HudsonBuff

macro INIT_HUDSON_WORKSHOP_SETTINGS():
    HudsonBuff[0] = createWorkshopSettingInt("英雄：哈德逊", "击退：额外造成目标最大生命值 %", HUDSON_KNOCKBACK_DAMAGE_PERCENT, 0, 50, 207)
    HudsonBuff[1] = createWorkshopSettingInt("英雄：哈德逊", "击退：所有技能冷却缩减 %", HUDSON_COOLDOWN_REDUCTION_PERCENT, 0, 100, 208)
    HudsonBuff[2] = createWorkshopSettingInt("英雄：哈德逊", "击退：回复自身已损失生命值 %", HUDSON_MISSING_HEALTH_HEAL_PERCENT, 0, 100, 209)
