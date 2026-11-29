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
# package org.allbinary.game.configuration.event

BaseChangedGameFeatureListener.jclass <- JR.newClass("BaseChangedGameFeatureListener", function() JObject.jclass, function() list(GameFeatureListenerInterface.jclass),
    list(logUtil = NULL, gameFeatureUtil = NULL, list = NULL, changed = FALSE), FALSE)
BaseChangedGameFeatureListener.jclinitDone <- FALSE
BaseChangedGameFeatureListener.jclinit <- function() {
    if (!BaseChangedGameFeatureListener.jclinitDone) {
        BaseChangedGameFeatureListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseChangedGameFeatureListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$gameFeatureUtil <- GameFeatureUtil.jm_getInstance_0()
    this$list <- BasicArrayListD.jnew_0()
    this$changed <- TRUE
    invisible(NULL)
}
BaseChangedGameFeatureListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseChangedGameFeatureListener.jfields(this)
    invisible(this)
}
BaseChangedGameFeatureListener.jnew_0 <- function() { this <- JR.newObject(BaseChangedGameFeatureListener.jclass); BaseChangedGameFeatureListener.jinit_0(this); this }

BaseChangedGameFeatureListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_onEvent_1", BaseChangedGameFeatureListener.jvm_onEvent_1)

BaseChangedGameFeatureListener.jvm_onGameFeatureChange_1 <- function(this, gameFeatureEvent) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameFeatureUtil, "GAME_FEATURE_CHANGED")), "jm_append_1", JR.send(gameFeatureEvent, "jm_getWhatChanged_0"))), this, JR.get(this$gameFeatureUtil, "ON_GAME_FEATURE_CHANGE"))
        JR.send(this$list, "jm_add_1", JR.send(gameFeatureEvent, "jm_getGameOption_0"))
        JR.send(this, "jm_setChanged_1", TRUE)
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_onGameFeatureChange_1", BaseChangedGameFeatureListener.jvm_onGameFeatureChange_1)

BaseChangedGameFeatureListener.jvm_add_1 <- function(this, gameFeature) {
        JR.send(this$list, "jm_add_1", gameFeature)
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_add_1", BaseChangedGameFeatureListener.jvm_add_1)

BaseChangedGameFeatureListener.jvm_remove_1 <- function(this, gameFeature) {
        JR.send(this$list, "jm_remove_1", gameFeature)
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_remove_1", BaseChangedGameFeatureListener.jvm_remove_1)

BaseChangedGameFeatureListener.jvm_setChanged_1 <- function(this, initialized) {
        this$changed <- initialized
        if (!JR.send(this, "jm_isChanged_0")) {
            JR.send(this$list, "jm_clear_0")
        }
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_setChanged_1", BaseChangedGameFeatureListener.jvm_setChanged_1)

BaseChangedGameFeatureListener.jvm_isChangedFeature_1 <- function(this, gameFeature) {
        isChanged <- JR.send(this$list, "jm_contains_1", gameFeature)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "GameFeature: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", gameFeature))
        JR.send(stringBuffer, "jm_append_1", " isFeature: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", gameFeature))
        JR.send(stringBuffer, "jm_append_1", " isChanged: ")
        JR.send(stringBuffer, "jm_appendboolean_1", isChanged)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "isChanged")
        return(isChanged)
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_isChangedFeature_1", BaseChangedGameFeatureListener.jvm_isChangedFeature_1)

BaseChangedGameFeatureListener.jvm_isChanged_0 <- function(this) {
        return(this$changed)
}
JR.defineMethod(BaseChangedGameFeatureListener.jclass, "jm_isChanged_0", BaseChangedGameFeatureListener.jvm_isChanged_0)



