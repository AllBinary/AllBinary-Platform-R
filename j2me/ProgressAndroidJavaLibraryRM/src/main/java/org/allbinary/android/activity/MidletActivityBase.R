# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android.activity

MidletActivityBase.jclass <- JR.newClass("MidletActivityBase", function() Activity.jclass, function() list(GameFeatureListenerInterface.jclass, GameInitializedListenerInterface.jclass, SimpleProgressActivityInterface.jclass, KeyInputViewCompositeInterface.jclass, GenericMotionEventVerifyInterface.jclass),
    list(), FALSE)
MidletActivityBase.jclinitDone <- FALSE
MidletActivityBase.jclinit <- function() {
    if (!MidletActivityBase.jclinitDone) {
        MidletActivityBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MidletActivityBase.jfields <- function(this) {
    invisible(NULL)
}
MidletActivityBase.jinit_0 <- function(this) {
    Activity.jinit_0(this)
    MidletActivityBase.jfields(this)
    invisible(this)
}
MidletActivityBase.jnew_0 <- function() { this <- JR.newObject(MidletActivityBase.jclass); MidletActivityBase.jinit_0(this); this }

MidletActivityBase.jvm_onGameFeatureChange_1 <- function(this, gameFeatureEvent) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onGameFeatureChange_1", MidletActivityBase.jvm_onGameFeatureChange_1)

MidletActivityBase.jvm_onEvent_1 <- function(this, eventObject) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onEvent_1", MidletActivityBase.jvm_onEvent_1)

MidletActivityBase.jvm_onGameInitialized_1 <- function(this, gameInitializedEvent) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onGameInitialized_1", MidletActivityBase.jvm_onGameInitialized_1)

MidletActivityBase.jvm_onSetProgress_2 <- function(this, value, text) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onSetProgress_2", MidletActivityBase.jvm_onSetProgress_2)

MidletActivityBase.jvm_onDismissProgress_1 <- function(this, animationSequence) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onDismissProgress_1", MidletActivityBase.jvm_onDismissProgress_1)

MidletActivityBase.jvm_onShowProgress_2 <- function(this, indeterminate, animationSequence) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onShowProgress_2", MidletActivityBase.jvm_onShowProgress_2)

MidletActivityBase.jvm_getRootView_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(MidletActivityBase.jclass, "jm_getRootView_0", MidletActivityBase.jvm_getRootView_0)

MidletActivityBase.jvm_getView_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(MidletActivityBase.jclass, "jm_getView_0", MidletActivityBase.jvm_getView_0)

MidletActivityBase.jvm_setKeyInputView_1 <- function(this, keyInputView) {
}
JR.defineMethod(MidletActivityBase.jclass, "jm_setKeyInputView_1", MidletActivityBase.jvm_setKeyInputView_1)

MidletActivityBase.jvm_onGenericMotionEvent_1 <- function(this, event) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(MidletActivityBase.jclass, "jm_onGenericMotionEvent_1", MidletActivityBase.jvm_onGenericMotionEvent_1)



