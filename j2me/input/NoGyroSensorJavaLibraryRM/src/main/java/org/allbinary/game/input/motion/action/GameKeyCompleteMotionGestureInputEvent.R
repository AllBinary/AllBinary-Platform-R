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
    list(gameKey = NULL, gameKeyEvent = NULL), FALSE)
GameKeyCompleteMotionGestureInputEvent.jclinitDone <- FALSE
GameKeyCompleteMotionGestureInputEvent.jclinit <- function() {
    if (!GameKeyCompleteMotionGestureInputEvent.jclinitDone) {
        GameKeyCompleteMotionGestureInputEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameKeyCompleteMotionGestureInputEvent.jfields <- function(this) {
    this$gameKey <- GameKey.jstatic_NULL_GAME_KEY()
    this$gameKeyEvent <- GameKeyEvent.jstatic_NONE()
    invisible(NULL)
}

GameKeyCompleteMotionGestureInputEvent.jinit_3 <- function(this, name, motionGestureInput, inputToGameKeyMapping) {
        CompleteMotionGestureInputEvent.jinit_2(this, name, motionGestureInput)
        GameKeyCompleteMotionGestureInputEvent.jfields(this)
    invisible(this)
}
GameKeyCompleteMotionGestureInputEvent.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GameKeyCompleteMotionGestureInputEvent.jclass); GameKeyCompleteMotionGestureInputEvent.jinit_3(this, jp1, jp2, jp3); this }

GameKeyCompleteMotionGestureInputEvent.jvm_getSourceId_0 <- function(this) {
        return(0)
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEvent.jclass, "jm_getSourceId_0", GameKeyCompleteMotionGestureInputEvent.jvm_getSourceId_0)

GameKeyCompleteMotionGestureInputEvent.jvm_update_0 <- function(this) {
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



