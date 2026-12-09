#!mainFile "../../main.opy"

globalvar DoctrineBuff

macro INIT_DOCTRINE_WORKSHOP_SETTINGS():
    DoctrineBuff[0] = createWorkshopSettingInt("英雄：血律", "永生权杖：治疗额外回复目标最大生命值 %", DOCTRINE_SCEPTER_HEAL_PERCENT, 0, 50, 201)
    DoctrineBuff[1] = createWorkshopSettingInt("英雄：血律", "永生权杖：伤害额外造成目标最大生命值 %", DOCTRINE_SCEPTER_DAMAGE_PERCENT, 0, 50, 202)
    DoctrineBuff[2] = createWorkshopSettingInt("英雄：血律", "永生权杖：暴击额外造成目标最大生命值 %", DOCTRINE_SCEPTER_CRIT_DAMAGE_PERCENT, 0, 100, 203)
    DoctrineBuff[3] = createWorkshopSettingFloat("英雄：血律", "隐匿势能：相移持续时间", DOCTRINE_ABILITY1_PHASED_OUT_DURATION, 0, 3, 204)
