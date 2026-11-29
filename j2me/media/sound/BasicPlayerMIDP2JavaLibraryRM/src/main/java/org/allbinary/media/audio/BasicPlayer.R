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
# package org.allbinary.media.audio

#BasicPlayerMIDP2JavaLibrary
BasicPlayer.jclass <- JR.newClass("BasicPlayer", function() JObject.jclass, function() list(Player.jclass, TimeBaseInterface.jclass, Controllable2.jclass),
    list(listenersList = NULL, timeBase = NULL, stateP = 0, loopCountP = 0), FALSE)
BasicPlayer.jcell_CONTROL_TYPE <- NULL
BasicPlayer.jclinitDone <- FALSE
BasicPlayer.jclinit <- function() {
    if (!BasicPlayer.jclinitDone) {
        BasicPlayer.jclinitDone <<- TRUE
        BasicPlayer.jcell_CONTROL_TYPE <<- "ToneControl"
    }
    invisible(NULL)
}
BasicPlayer.jstatic_CONTROL_TYPE <- function() { BasicPlayer.jclinit(); BasicPlayer.jcell_CONTROL_TYPE }
BasicPlayer.jsetstatic_CONTROL_TYPE <- function(jvalue) { BasicPlayer.jclinit(); BasicPlayer.jcell_CONTROL_TYPE <<- jvalue; invisible(jvalue) }

BasicPlayer.jfields <- function(this) {
    this$listenersList <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicPlayer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicPlayer.jfields(this)
        JR.send(this, "jm_setLoopCount_1", 0)
        JR.send(this, "jm_setState_1", Player.jstatic_UNREALIZED())
    invisible(this)
}
BasicPlayer.jnew_0 <- function() { this <- JR.newObject(BasicPlayer.jclass); BasicPlayer.jinit_0(this); this }

BasicPlayer.jvm_getContentType_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(BasicPlayer.jclass, "jm_getContentType_0", BasicPlayer.jvm_getContentType_0)

BasicPlayer.jvm_getControl_1 <- function(this, controlType) {
        return(NullControl.jnew_0())
}
JR.defineMethod(BasicPlayer.jclass, "jm_getControl_1", BasicPlayer.jvm_getControl_1)

BasicPlayer.jvm_getControls_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(BasicPlayer.jclass, "jm_getControls_0", BasicPlayer.jvm_getControls_0)

BasicPlayer.jvm_close_0 <- function(this) {
}
JR.defineMethod(BasicPlayer.jclass, "jm_close_0", BasicPlayer.jvm_close_0)

BasicPlayer.jvm_addPlayerListener_1 <- function(this, playerListener) {
        if (!JR.send(this$listenersList, "jm_contains_1", playerListener)) {
            JR.send(this$listenersList, "jm_add_1", playerListener)
        }
}
JR.defineMethod(BasicPlayer.jclass, "jm_addPlayerListener_1", BasicPlayer.jvm_addPlayerListener_1)

BasicPlayer.jvm_removePlayerListener_1 <- function(this, playerListener) {
        JR.send(this$listenersList, "jm_remove_1", playerListener)
}
JR.defineMethod(BasicPlayer.jclass, "jm_removePlayerListener_1", BasicPlayer.jvm_removePlayerListener_1)

BasicPlayer.jvm_getState_0 <- function(this) {
        return(this$stateP)
}
JR.defineMethod(BasicPlayer.jclass, "jm_getState_0", BasicPlayer.jvm_getState_0)

BasicPlayer.jvm_setState_1 <- function(this, state) {
        this$stateP <- state
}
JR.defineMethod(BasicPlayer.jclass, "jm_setState_1", BasicPlayer.jvm_setState_1)

BasicPlayer.jvm_getDuration_0 <- function(this) {
        return(0)
}
JR.defineMethod(BasicPlayer.jclass, "jm_getDuration_0", BasicPlayer.jvm_getDuration_0)

BasicPlayer.jvm_getMediaTime_0 <- function(this) {
        return(0)
}
JR.defineMethod(BasicPlayer.jclass, "jm_getMediaTime_0", BasicPlayer.jvm_getMediaTime_0)

BasicPlayer.jvm_getTimeBase_0 <- function(this) {
        return(this$timeBase)
}
JR.defineMethod(BasicPlayer.jclass, "jm_getTimeBase_0", BasicPlayer.jvm_getTimeBase_0)

BasicPlayer.jvm_setTimeBase_1 <- function(this, timeBase) {
        this$timeBase <- timeBase
}
JR.defineMethod(BasicPlayer.jclass, "jm_setTimeBase_1", BasicPlayer.jvm_setTimeBase_1)

BasicPlayer.jvm_deallocate_0 <- function(this) {
}
JR.defineMethod(BasicPlayer.jclass, "jm_deallocate_0", BasicPlayer.jvm_deallocate_0)

BasicPlayer.jvm_prefetch_0 <- function(this) {
}
JR.defineMethod(BasicPlayer.jclass, "jm_prefetch_0", BasicPlayer.jvm_prefetch_0)

BasicPlayer.jvm_realize_0 <- function(this) {
}
JR.defineMethod(BasicPlayer.jclass, "jm_realize_0", BasicPlayer.jvm_realize_0)

BasicPlayer.jvm_setLoopCount_1 <- function(this, count) {
        this$loopCountP <- count
}
JR.defineMethod(BasicPlayer.jclass, "jm_setLoopCount_1", BasicPlayer.jvm_setLoopCount_1)

BasicPlayer.jvm_getLoopCount_0 <- function(this) {
        return(this$loopCountP)
}
JR.defineMethod(BasicPlayer.jclass, "jm_getLoopCount_0", BasicPlayer.jvm_getLoopCount_0)

BasicPlayer.jvm_setMediaTime_1 <- function(this, now) {
        return(0)
}
JR.defineMethod(BasicPlayer.jclass, "jm_setMediaTime_1", BasicPlayer.jvm_setMediaTime_1)

BasicPlayer.jvm_start_0 <- function(this) {
        JR.send(this, "jm_setState_1", Player.jstatic_STARTED())
}
JR.defineMethod(BasicPlayer.jclass, "jm_start_0", BasicPlayer.jvm_start_0)

BasicPlayer.jvm_stop_0 <- function(this) {
        JR.send(this, "jm_setState_1", Player.jstatic_PREFETCHED())
}
JR.defineMethod(BasicPlayer.jclass, "jm_stop_0", BasicPlayer.jvm_stop_0)

BasicPlayer.jvm_setVolume_2 <- function(this, leftVolume, rightVolume) {
}
JR.defineMethod(BasicPlayer.jclass, "jm_setVolume_2", BasicPlayer.jvm_setVolume_2)



