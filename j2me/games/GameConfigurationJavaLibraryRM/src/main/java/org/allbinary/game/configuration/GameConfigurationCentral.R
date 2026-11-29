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

GameConfigurationCentral.jclass <- JR.newClass("GameConfigurationCentral", function() JObject.jclass, function() list(),
    list(logUtil = NULL, SCALE = NULL, ORIENTATION = NULL, SENSOR_UPDATE_RATE = NULL, VIBRATION = NULL, CHALLENGE_LEVEL = NULL, COLLIDE_DAMAGE = NULL, DURABILITY_CHALLENGE_LEVEL = NULL, SPEED_CHALLENGE_LEVEL = NULL, ATTACK_CHALLENGE_LEVEL = NULL, CONTROL_LEVEL = NULL, PLAYER_INPUT_WAIT = NULL, SPEED = NULL, SOUND_VOLUME = NULL, MAX_GAME_OBJECTS = NULL, MAX_LAYERS = NULL, gameControlFidelity = 0), FALSE)
GameConfigurationCentral.jcell_SINGLETON <- NULL
GameConfigurationCentral.jclinitDone <- FALSE
GameConfigurationCentral.jclinit <- function() {
    if (!GameConfigurationCentral.jclinitDone) {
        GameConfigurationCentral.jclinitDone <<- TRUE
        GameConfigurationCentral.jcell_SINGLETON <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameConfigurationCentral.jstatic_SINGLETON <- function() { GameConfigurationCentral.jclinit(); GameConfigurationCentral.jcell_SINGLETON }
GameConfigurationCentral.jsetstatic_SINGLETON <- function(jvalue) { GameConfigurationCentral.jclinit(); GameConfigurationCentral.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

GameConfigurationCentral.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$gameControlFidelity <- 36
    invisible(NULL)
}

GameConfigurationCentral.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameConfigurationCentral.jfields(this)
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        this$SCALE <- GameConfiguration.jnew_4("Scale", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3))
        this$ORIENTATION <- GameConfiguration.jnew_4("Orientation", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 8))
        this$SENSOR_UPDATE_RATE <- GameConfiguration.jnew_4("Sensor Update Rate", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3))
        this$VIBRATION <- GameConfiguration.jnew_4("Vibration", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3))
        this$CHALLENGE_LEVEL <- GameConfiguration.jnew_4("Global Challenge Level", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$COLLIDE_DAMAGE <- GameConfiguration.jnew_4("Collide Damage Challenge Level", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$DURABILITY_CHALLENGE_LEVEL <- GameConfiguration.jnew_4("Enemy Durability Challenge Level", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$SPEED_CHALLENGE_LEVEL <- GameConfiguration.jnew_4("Enemy Speed Challenge Level", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$ATTACK_CHALLENGE_LEVEL <- GameConfiguration.jnew_4("Enemy Attack Challenge Level", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 3), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$CONTROL_LEVEL <- GameConfiguration.jnew_4("Control Fidelity", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 5), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$PLAYER_INPUT_WAIT <- GameConfiguration.jnew_4("Input Wait", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 5), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$SPEED <- GameConfiguration.jnew_4("Game Speed (Device Specific)", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 5), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$SOUND_VOLUME <- GameConfiguration.jnew_4("Sound Volume", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 6), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        this$MAX_GAME_OBJECTS <- GameConfiguration.jnew_4("Max Game Objects", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 20), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 50))
        this$MAX_LAYERS <- GameConfiguration.jnew_4("Max Layers", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 20), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 1), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 50))
    invisible(this)
}
GameConfigurationCentral.jnew_0 <- function() { this <- JR.newObject(GameConfigurationCentral.jclass); GameConfigurationCentral.jinit_0(this); this }

GameConfigurationCentral.jm_getInstance_0 <- function() {
        if (JR.same(GameConfigurationCentral.jstatic_SINGLETON(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameConfigurationCentral.jsetstatic_SINGLETON(GameConfigurationCentral.jnew_0())
        }
        return(GameConfigurationCentral.jstatic_SINGLETON())
}

GameConfigurationCentral.jvm_load_1 <- function(this, abeClientInformation) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
            keyValuePersistance <- GameConfigurationPersistanceSingleton.jm_getInstance_0()
            JR.send(keyValuePersistance, "jm_clear_0")
            JR.send(keyValuePersistance, "jm_loadAll_1", abeClientInformation)
            list <- JR.send(keyValuePersistance, "jm_getIds_0")
            if (JR.send(list, "jm_size_0") > 0) {
                hashtable <- JR.send(keyValuePersistance, "jm_get_1", 0)
                anyType <- JR.send(this$SCALE, "jm_getName_0")
                value <- JR.send(hashtable, "jm_get_1", anyType)
                JR.send(this$SCALE, "jm_setValue_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.send(Integer.jm_valueOf_1(value), "jm_intValue_0")))
            } else {
                JR.send(this$logUtil, "jm_putF_3", "No Game Configuration To Load", this, JR.get(commonStrings, "LOAD"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "LOAD"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameConfigurationCentral.jclass, "jm_load_1", GameConfigurationCentral.jvm_load_1)

GameConfigurationCentral.jvm_setGameControlFidelity_1 <- function(this, gameControlFidelity) {
        this$gameControlFidelity <- gameControlFidelity
}
JR.defineMethod(GameConfigurationCentral.jclass, "jm_setGameControlFidelity_1", GameConfigurationCentral.jvm_setGameControlFidelity_1)

GameConfigurationCentral.jvm_getGameControlFidelity_0 <- function(this) {
        return(this$gameControlFidelity)
}
JR.defineMethod(GameConfigurationCentral.jclass, "jm_getGameControlFidelity_0", GameConfigurationCentral.jvm_getGameControlFidelity_0)

GameConfigurationCentral.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        commonStrings <- CommonSeps.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$SCALE, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$SCALE, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$ORIENTATION, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$ORIENTATION, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$SENSOR_UPDATE_RATE, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$SENSOR_UPDATE_RATE, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$VIBRATION, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$VIBRATION, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$CHALLENGE_LEVEL, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$CHALLENGE_LEVEL, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$COLLIDE_DAMAGE, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$COLLIDE_DAMAGE, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$DURABILITY_CHALLENGE_LEVEL, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$DURABILITY_CHALLENGE_LEVEL, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$SPEED_CHALLENGE_LEVEL, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$SPEED_CHALLENGE_LEVEL, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$ATTACK_CHALLENGE_LEVEL, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$ATTACK_CHALLENGE_LEVEL, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$CONTROL_LEVEL, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$CONTROL_LEVEL, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$SPEED, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$SPEED, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$MAX_GAME_OBJECTS, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$MAX_GAME_OBJECTS, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$MAX_LAYERS, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$MAX_LAYERS, "jm_getValue_0"), "jm_intValue_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GameConfigurationCentral.jclass, "jm_toString_0", GameConfigurationCentral.jvm_toString_0)



