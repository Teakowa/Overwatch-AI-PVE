#!mainFile "../../main.opy"
#!optimizeStrict

rule "[Hudson]: Knockback bonus damage, cooldown cut and self heal":
    @Event playerDealtKnockback
    @Hero hudson
    @Condition eventAbility == Button.SECONDARY_FIRE or eventAbility == Button.ABILITY_2 or eventAbility == Button.ULTIMATE

    damage(victim, eventPlayer, victim.maxHealthPercent(HudsonBuff[0]))
    eventPlayer.setAbilityCooldown(Button.SECONDARY_FIRE, eventPlayer.getAbilityCooldown(Button.SECONDARY_FIRE).percentOf(100 - HudsonBuff[1]))
    eventPlayer.setAbilityCooldown(Button.ABILITY_1, eventPlayer.getAbilityCooldown(Button.ABILITY_1).percentOf(100 - HudsonBuff[1]))
    eventPlayer.setAbilityCooldown(Button.ABILITY_2, eventPlayer.getAbilityCooldown(Button.ABILITY_2).percentOf(100 - HudsonBuff[1]))
    heal(eventPlayer, eventPlayer, (eventPlayer.getMaxHealth() - eventPlayer.getHealth()) * HudsonBuff[2] / 100)
    wait(0.1)
