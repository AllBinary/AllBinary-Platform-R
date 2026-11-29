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
# package org.allbinary.game.configuration.feature

Features.jclass <- JR.newClass("Features", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, list = NULL, defaultList = NULL), FALSE)
Features.jcell_SINGLETON <- NULL
Features.jclinitDone <- FALSE
Features.jclinit <- function() {
    if (!Features.jclinitDone) {
        Features.jclinitDone <<- TRUE
        Features.jcell_SINGLETON <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
Features.jstatic_SINGLETON <- function() { Features.jclinit(); Features.jcell_SINGLETON }
Features.jsetstatic_SINGLETON <- function(jvalue) { Features.jclinit(); Features.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

Features.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Features.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Features.jfields(this)
        this$list <- BasicArrayListD.jnew_0()
        this$defaultList <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_init_0")
    invisible(this)
}
Features.jnew_0 <- function() { this <- JR.newObject(Features.jclass); Features.jinit_0(this); this }

Features.jm_getInstance_0 <- function() {
        if (JR.same(Features.jstatic_SINGLETON(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            Features.jsetstatic_SINGLETON(Features.jnew_0())
        }
        return(Features.jstatic_SINGLETON())
}

Features.jvm_addDefault_1 <- function(this, gameFeature) {
        JR.send(this, "jm_add_1", gameFeature)
        if (!JR.send(this$defaultList, "jm_contains_1", gameFeature)) {
            JR.send(this$defaultList, "jm_add_1", gameFeature)
        }
}
JR.defineMethod(Features.jclass, "jm_addDefault_1", Features.jvm_addDefault_1)

Features.jvm_add_1 <- function(this, gameFeature) {
        if (!JR.send(this$list, "jm_contains_1", gameFeature)) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.toString(gameFeature))), this, JR.get(this$commonStrings, "ADD"))
            JR.send(this$list, "jm_add_1", gameFeature)
            JR.send(GameFeatureEventHandler.jm_getInstance_0(), "jm_fireEvent_1", GameFeatureEvent.jnew_2(gameFeature, JR.toString(gameFeature)))
        }
}
JR.defineMethod(Features.jclass, "jm_add_1", Features.jvm_add_1)

Features.jvm_removeDefault_1 <- function(this, gameFeature) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.toString(gameFeature))), this, "removeDefault")
        JR.send(this, "jm_remove_1", gameFeature)
        JR.send(this$defaultList, "jm_remove_1", gameFeature)
}
JR.defineMethod(Features.jclass, "jm_removeDefault_1", Features.jvm_removeDefault_1)

Features.jvm_remove_1 <- function(this, gameFeature) {
        if (JR.send(this$list, "jm_contains_1", gameFeature)) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "REMOVE"))
            JR.send(this$list, "jm_remove_1", gameFeature)
            JR.send(GameFeatureEventHandler.jm_getInstance_0(), "jm_fireEvent_1", GameFeatureEvent.jnew_2(gameFeature, JR.toString(gameFeature)))
        }
}
JR.defineMethod(Features.jclass, "jm_remove_1", Features.jvm_remove_1)

Features.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
            inputFeatureFactory <- InputFeatureFactory.jm_getInstance_0()
            sensorFeatureFactory <- SensorFeatureFactory.jm_getInstance_0()
            touchFeatureFactory <- TouchFeatureFactory.jm_getInstance_0()
            JR.send(this, "jm_addDefault_1", JR.get(gameFeatureFactory, "ARTIFICIAL_INTELLEGENCE_PROCESSOR"))
            JR.send(this, "jm_addDefault_1", JR.get(gameFeatureFactory, "COLLIDABLE_INTERFACE_LAYER_PROCESSOR"))
            JR.send(this, "jm_addDefault_1", JR.get(gameFeatureFactory, "GAME_INPUT_LAYER_PROCESSOR"))
            JR.send(this, "jm_addDefault_1", JR.get(gameFeatureFactory, "TICKABLE_LAYER_PROCESSOR"))
            JR.send(this, "jm_addDefault_1", JR.get(inputFeatureFactory, "MULTI_KEY_PRESS"))
            JR.send(this, "jm_addDefault_1", JR.get(inputFeatureFactory, "REMOVE_DUPLICATE_KEY_PRESSES"))
            JR.send(this, "jm_addDefault_1", JR.get(gameFeatureFactory, "SCREEN_SHAKE"))
            JR.send(this, "jm_addDefault_1", JR.get(gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))
            operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
            if (JR.send(operatingSystemInterface, "jm_isOverScan_0")) {
                JR.send(this, "jm_addDefault_1", JR.get(sensorFeatureFactory, "NO_ORIENTATION"))
                JR.send(this, "jm_addDefault_1", JR.get(touchFeatureFactory, "HIDE_SCREEN_BUTTONS"))
            } else {
                JR.send(this, "jm_addDefault_1", JR.get(sensorFeatureFactory, "ORIENTATION_SENSORS"))
                JR.send(this, "jm_addDefault_1", JR.get(touchFeatureFactory, "AUTO_HIDE_SHOW_SCREEN_BUTTONS"))
            }
            JR.send(this, "jm_addDefault_1", JR.get(touchFeatureFactory, "TOUCH_ENABLED"))
            JR.send(this, "jm_addDefault_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "FULL_SCREEN"))
            JR.send(this, "jm_addDefault_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ONDEMAND"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Features.jclass, "jm_init_0", Features.jvm_init_0)

Features.jvm_isDefault_1 <- function(this, gameFeature) {
        return(JR.send(this$defaultList, "jm_contains_1", gameFeature))
}
JR.defineMethod(Features.jclass, "jm_isDefault_1", Features.jvm_isDefault_1)

Features.jvm_isFeature_1 <- function(this, gameFeature) {
        return(JR.send(this$list, "jm_contains_1", gameFeature))
}
JR.defineMethod(Features.jclass, "jm_isFeature_1", Features.jvm_isFeature_1)

Features.jvm_toggle_1 <- function(this, gameFeature) {
        if (JR.send(this, "jm_isFeature_1", gameFeature)) {
            JR.send(this, "jm_remove_1", gameFeature)
        } else {
            JR.send(this, "jm_add_1", gameFeature)
        }
}
JR.defineMethod(Features.jclass, "jm_toggle_1", Features.jvm_toggle_1)



