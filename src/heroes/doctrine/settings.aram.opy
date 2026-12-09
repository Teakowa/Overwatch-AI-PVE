#!mainFile "../../aramMain.opy"

# ARAM 工作坊设置槽位紧张（main 与 aram 共用 128 上限），
# 该模式只暴露治疗/伤害两个百分比，暴击按伤害的两倍结算，相移时长使用常量。

globalvar DoctrineBuff

macro INIT_DOCTRINE_WORKSHOP_SETTINGS():
    DoctrineBuff[0] = createWorkshopSettingInt("英雄：血律", "永生权杖：治疗额外回复目标最大生命值 %", DOCTRINE_SCEPTER_HEAL_PERCENT, 0, 50, 205)
    DoctrineBuff[1] = createWorkshopSettingInt("英雄：血律", "永生权杖：伤害额外造成目标最大生命值 %", DOCTRINE_SCEPTER_DAMAGE_PERCENT, 0, 50, 206)
    DoctrineBuff[2] = DoctrineBuff[1] * 2
    DoctrineBuff[3] = DOCTRINE_ABILITY1_PHASED_OUT_DURATION
