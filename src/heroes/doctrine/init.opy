#!mainFile "../../main.opy"
#!optimizeStrict

def heroInitDoctrine():
    @Name "[doctrine/init.opy]: heroInitDoctrine()"

    if eventPlayer.getTeam() != Team.1:
        goto lbl_0
    eventPlayer.startForcingName(random.choice(["血律", "抽血摩西", "打针摩西", "吸血鬼摩西"]))
    lbl_0:
