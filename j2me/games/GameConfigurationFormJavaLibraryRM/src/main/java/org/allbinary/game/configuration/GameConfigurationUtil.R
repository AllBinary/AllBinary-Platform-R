#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.configuration

GameConfigurationUtil.jclass <- JR.newClass("GameConfigurationUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, GAUGE_UPDATE = NULL, FROM = NULL, TO = NULL, COMPETITION_VALUE = 0), FALSE)
GameConfigurationUtil.jcell_instance <- NULL
GameConfigurationUtil.jclinitDone <- FALSE
GameConfigurationUtil.jclinit <- function() {
    if (!GameConfigurationUtil.jclinitDone) {
        GameConfigurationUtil.jclinitDone <<- TRUE
        GameConfigurationUtil.jcell_instance <<- GameConfigurationUtil.jnew_0()
    }
    invisible(NULL)
}
GameConfigurationUtil.jstatic_instance <- function() { GameConfigurationUtil.jclinit(); GameConfigurationUtil.jcell_instance }
GameConfigurationUtil.jsetstatic_instance <- function(jvalue) { GameConfigurationUtil.jclinit(); GameConfigurationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GameConfigurationUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$GAUGE_UPDATE <- "Gauge Update: "
    this$FROM <- " from: "
    this$TO <- " to: "
    this$COMPETITION_VALUE <- 1
    invisible(NULL)
}
GameConfigurationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameConfigurationUtil.jfields(this)
    invisible(this)
}
GameConfigurationUtil.jnew_0 <- function() { this <- JR.newObject(GameConfigurationUtil.jclass); GameConfigurationUtil.jinit_0(this); this }

GameConfigurationUtil.jm_getInstance_0 <- function() {
        return(GameConfigurationUtil.jstatic_instance())
}

GameConfigurationUtil.jvm_change_2 <- function(this, gameOptionsForm, gauge) {
        JR.send(this, "jm_update_1", gauge)
        gameConfigurationSingleton <- GameConfigurationSingleton.jm_getInstance_0()
        gameConfiguration <- JR.send(gameConfigurationSingleton, "jm_getInstanceByName_1", JR.send(gauge, "jm_getLabel_0"))
        JR.send(this, "jm_updateChallange_2", gameOptionsForm, gameConfiguration)
}
JR.defineMethod(GameConfigurationUtil.jclass, "jm_change_2", GameConfigurationUtil.jvm_change_2)

GameConfigurationUtil.jvm_update_1 <- function(this, gauge) {
        gameConfigurationSingleton <- GameConfigurationSingleton.jm_getInstance_0()
        gameConfiguration <- JR.send(gameConfigurationSingleton, "jm_getInstanceByName_1", JR.send(gauge, "jm_getLabel_0"))
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        value <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.i32(JR.send(gauge, "jm_getValue_0") + JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$GAUGE_UPDATE)
        JR.send(stringBuffer, "jm_append_1", JR.send(gameConfiguration, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", this$FROM)
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(gameConfiguration, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", this$TO)
        JR.send(stringBuffer, "jm_appendint_1", JR.send(value, "jm_intValue_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "UPDATE"))
        JR.send(gameConfiguration, "jm_setValue_1", value)
}
JR.defineMethod(GameConfigurationUtil.jclass, "jm_update_1", GameConfigurationUtil.jvm_update_1)

GameConfigurationUtil.jvm_setDefault_1 <- function(this, gauge) {
        gameConfigurationSingleton <- GameConfigurationSingleton.jm_getInstance_0()
        gameConfiguration <- JR.send(gameConfigurationSingleton, "jm_getInstanceByName_1", JR.send(gauge, "jm_getLabel_0"))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Gauge Default: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(gameConfiguration, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", this$TO)
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(gameConfiguration, "jm_getDefaultValue_0"), "jm_intValue_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "setDefault")
        JR.send(gauge, "jm_setValue_1", JR.i32(JR.send(JR.send(gameConfiguration, "jm_getDefaultValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
        JR.send(gameConfiguration, "jm_setValue_1", JR.send(gameConfiguration, "jm_getDefaultValue_0"))
}
JR.defineMethod(GameConfigurationUtil.jclass, "jm_setDefault_1", GameConfigurationUtil.jvm_setDefault_1)

GameConfigurationUtil.jvm_updateChallange_2 <- function(this, gameOptionsForm, gameConfiguration) {
        gameConfigurationSingleton <- GameConfigurationSingleton.jm_getInstance_0()
        gameConfigurationCentral <- GameConfigurationCentral.jm_getInstance_0()
        if (JR.same(gameConfiguration, JR.get(gameConfigurationCentral, "CHALLENGE_LEVEL"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "updateChallange")
            JR.send(JR.get(gameConfigurationCentral, "COLLIDE_DAMAGE"), "jm_setValue_1", JR.send(gameConfiguration, "jm_getValue_0"))
            JR.send(JR.get(gameConfigurationCentral, "ATTACK_CHALLENGE_LEVEL"), "jm_setValue_1", JR.send(gameConfiguration, "jm_getValue_0"))
            JR.send(JR.get(gameConfigurationCentral, "DURABILITY_CHALLENGE_LEVEL"), "jm_setValue_1", JR.send(gameConfiguration, "jm_getValue_0"))
            JR.send(JR.get(gameConfigurationCentral, "SPEED_CHALLENGE_LEVEL"), "jm_setValue_1", JR.send(gameConfiguration, "jm_getValue_0"))
            size <- JR.send(gameOptionsForm, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                item <- JR.send(gameOptionsForm, "jm_get_1", index)
                if (JR.instanceOf(item, GameConfigurationGauge.jclass)) {
                    gauge <- item
                    name <- JR.send(item, "jm_getLabel_0")
                    nextGameConfiguration <- JR.send(gameConfigurationSingleton, "jm_getInstanceByName_1", name)
                    if (JR.same(nextGameConfiguration, JR.get(gameConfigurationCentral, "COLLIDE_DAMAGE"))) {
                        JR.send(gauge, "jm_setValue_1", JR.i32(JR.send(JR.send(JR.get(gameConfigurationCentral, "COLLIDE_DAMAGE"), "jm_getValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
                    } else if (JR.same(nextGameConfiguration, JR.get(gameConfigurationCentral, "DURABILITY_CHALLENGE_LEVEL"))) {
                        JR.send(gauge, "jm_setValue_1", JR.i32(JR.send(JR.send(JR.get(gameConfigurationCentral, "DURABILITY_CHALLENGE_LEVEL"), "jm_getValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
                    } else if (JR.same(nextGameConfiguration, JR.get(gameConfigurationCentral, "ATTACK_CHALLENGE_LEVEL"))) {
                        JR.send(gauge, "jm_setValue_1", JR.i32(JR.send(JR.send(JR.get(gameConfigurationCentral, "ATTACK_CHALLENGE_LEVEL"), "jm_getValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
                    } else if (JR.same(nextGameConfiguration, JR.get(gameConfigurationCentral, "SPEED_CHALLENGE_LEVEL"))) {
                        JR.send(gauge, "jm_setValue_1", JR.i32(JR.send(JR.send(JR.get(gameConfigurationCentral, "SPEED_CHALLENGE_LEVEL"), "jm_getValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(GameConfigurationUtil.jclass, "jm_updateChallange_2", GameConfigurationUtil.jvm_updateChallange_2)

GameConfigurationUtil.jvm_updateCompetitionValue_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "updateCompetitionValue")
        gameConfigurationCentral <- GameConfigurationCentral.jm_getInstance_0()
        this$COMPETITION_VALUE <- JR.i32(JR.i32(JR.i32(JR.send(JR.send(JR.get(gameConfigurationCentral, "COLLIDE_DAMAGE"), "jm_getValue_0"), "jm_intValue_0") + JR.send(JR.send(JR.get(gameConfigurationCentral, "ATTACK_CHALLENGE_LEVEL"), "jm_getValue_0"), "jm_intValue_0")) + JR.send(JR.send(JR.get(gameConfigurationCentral, "DURABILITY_CHALLENGE_LEVEL"), "jm_getValue_0"), "jm_intValue_0")) + JR.send(JR.send(JR.get(gameConfigurationCentral, "SPEED_CHALLENGE_LEVEL"), "jm_getValue_0"), "jm_intValue_0"))
        this$COMPETITION_VALUE <- (JR.shr(this$COMPETITION_VALUE, 2))
}
JR.defineMethod(GameConfigurationUtil.jclass, "jm_updateCompetitionValue_0", GameConfigurationUtil.jvm_updateCompetitionValue_0)

GameConfigurationUtil.jvm_getCompetitionValue_0 <- function(this) {
        return(this$COMPETITION_VALUE)
}
JR.defineMethod(GameConfigurationUtil.jclass, "jm_getCompetitionValue_0", GameConfigurationUtil.jvm_getCompetitionValue_0)



