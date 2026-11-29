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
# package org.allbinary.game.input.motion.action

GameKeyCompleteMotionGestureInputEvent.jclass <- JR.newClass("GameKeyCompleteMotionGestureInputEvent", function() CompleteMotionGestureInputEvent.jclass, function() list(GameKeyEventSourceInterface.jclass),
    list(gameKeyEventFactory = NULL, SOURCE_ID = 0, gameKey = NULL, gameKeyEvent = NULL, inputToGameKeyMapping = NULL), FALSE)
GameKeyCompleteMotionGestureInputEvent.jclinitDone <- FALSE
GameKeyCompleteMotionGestureInputEvent.jclinit <- function() {
    if (!GameKeyCompleteMotionGestureInputEvent.jclinitDone) {
        GameKeyCompleteMotionGestureInputEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameKeyCompleteMotionGestureInputEvent.jfields <- function(this) {
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    this$SOURCE_ID <- JR.get(this$gameKeyEventFactory, "MOTION_GESTURE_SOURCE_ID")
    this$gameKey <- GameKey.jstatic_NULL_GAME_KEY()
    this$gameKeyEvent <- GameKeyEvent.jstatic_NONE()
    invisible(NULL)
    invisible(NULL)
}

GameKeyCompleteMotionGestureInputEvent.jinit_3 <- function(this, name, motionGestureInput, inputToGameKeyMapping) {
        CompleteMotionGestureInputEvent.jinit_2(this, name, motionGestureInput)
        GameKeyCompleteMotionGestureInputEvent.jfields(this)
        this$inputToGameKeyMapping <- inputToGameKeyMapping
        JR.send(GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance_0(), "jm_add_1", this)
        JR.send(this, "jm_update_0")
    invisible(this)
}
GameKeyCompleteMotionGestureInputEvent.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GameKeyCompleteMotionGestureInputEvent.jclass); GameKeyCompleteMotionGestureInputEvent.jinit_3(this, jp1, jp2, jp3); this }

GameKeyCompleteMotionGestureInputEvent.jvm_getSourceId_0 <- function(this) {
        return(this$SOURCE_ID)
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_getSourceId_0", GameKeyCompleteMotionGestureInputEvent.jvm_getSourceId_0)

GameKeyCompleteMotionGestureInputEvent.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setGameKey_1", JR.send(this$inputToGameKeyMapping, "jm_getInstance_1", JR.send(JR.send(this, "jm_getMotionGestureInput_0"), "jm_getId_0")))
            JR.send(this, "jm_setGameKeyEvent_1", JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, JR.send(this, "jm_getGameKey_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_update_0", GameKeyCompleteMotionGestureInputEvent.jvm_update_0)

GameKeyCompleteMotionGestureInputEvent.jvm_setGameKeyEvent_1 <- function(this, gameKeyEvent) {
        this$gameKeyEvent <- gameKeyEvent
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_setGameKeyEvent_1", GameKeyCompleteMotionGestureInputEvent.jvm_setGameKeyEvent_1)

GameKeyCompleteMotionGestureInputEvent.jvm_getGameKeyEvent_0 <- function(this) {
        return(this$gameKeyEvent)
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_getGameKeyEvent_0", GameKeyCompleteMotionGestureInputEvent.jvm_getGameKeyEvent_0)

GameKeyCompleteMotionGestureInputEvent.jvm_setGameKey_1 <- function(this, gameKey) {
        this$gameKey <- gameKey
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_setGameKey_1", GameKeyCompleteMotionGestureInputEvent.jvm_setGameKey_1)

GameKeyCompleteMotionGestureInputEvent.jvm_getGameKey_0 <- function(this) {
        return(this$gameKey)
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_getGameKey_0", GameKeyCompleteMotionGestureInputEvent.jvm_getGameKey_0)



