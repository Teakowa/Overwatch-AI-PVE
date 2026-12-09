#!mainFile "../../aramMain.opy"

# ARAM 工作坊设置槽位紧张（main 与 aram 共用 128 上限），
# 该模式只暴露击退额外伤害百分比，冷却缩减与自疗回复使用常量。

globalvar HudsonBuff

macro INIT_HUDSON_WORKSHOP_SETTINGS():
    HudsonBuff[0] = createWorkshopSettingInt("英雄：哈德逊", "击退：额外造成目标最大生命值 %", HUDSON_KNOCKBACK_DAMAGE_PERCENT, 0, 50, 210)
    HudsonBuff[1] = HUDSON_COOLDOWN_REDUCTION_PERCENT
    HudsonBuff[2] = HUDSON_MISSING_HEALTH_HEAL_PERCENT
