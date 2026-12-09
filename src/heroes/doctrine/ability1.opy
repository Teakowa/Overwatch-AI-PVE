#!mainFile "../../main.opy"
#!optimizeStrict

rule "[Doctrine]: Shrouded Momentum cleanses and phases out":
    @Event eachPlayer
    @Hero doctrine
    @Condition eventPlayer.isUsingAbility1() == true

    resetStatuses()
    eventPlayer.setStatusEffect(eventPlayer, Status.PHASED_OUT, DoctrineBuff[3])
    wait(DoctrineBuff[3] + 0.1)
