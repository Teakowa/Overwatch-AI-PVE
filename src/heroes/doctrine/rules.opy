#!mainFile "../../main.opy"
#!optimizeStrict

rule "[Doctrine]: Scepter bonus heal":
    @Event playerReceivedHealing
    @Condition isHero(healer, Hero.DOCTRINE)
    @Condition eventAbility == Button.PRIMARY_FIRE
    @Condition healee != healer

    heal(healee, healer, healee.maxHealthPercent(DoctrineBuff[0]))
    wait(0.1)

rule "[Doctrine]: Scepter bonus damage":
    @Event playerDealtDamage
    @Hero doctrine
    @Condition eventAbility == Button.PRIMARY_FIRE
    @Condition victim.untargetable() == false

    damage(victim, attacker, victim.maxHealthPercent(DoctrineBuff[2] if eventWasCriticalHit else DoctrineBuff[1]))
    wait(0.1)

#!include "ability1.opy"
