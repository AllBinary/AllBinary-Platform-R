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

GameKeyCompleteMotionGestureInputEventFactory.jclass <- JR.newClass("GameKeyCompleteMotionGestureInputEventFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, eventList = NULL), FALSE)
GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON <- NULL
GameKeyCompleteMotionGestureInputEventFactory.jclinitDone <- FALSE
GameKeyCompleteMotionGestureInputEventFactory.jclinit <- function() {
    if (!GameKeyCompleteMotionGestureInputEventFactory.jclinitDone) {
        GameKeyCompleteMotionGestureInputEventFactory.jclinitDone <<- TRUE
        GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON <<- GameKeyCompleteMotionGestureInputEventFactory.jnew_0()
    }
    invisible(NULL)
}
GameKeyCompleteMotionGestureInputEventFactory.jstatic_SINGLETON <- function() { GameKeyCompleteMotionGestureInputEventFactory.jclinit(); GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON }
GameKeyCompleteMotionGestureInputEventFactory.jsetstatic_SINGLETON <- function(jvalue) { GameKeyCompleteMotionGestureInputEventFactory.jclinit(); GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

GameKeyCompleteMotionGestureInputEventFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$eventList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
GameKeyCompleteMotionGestureInputEventFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyCompleteMotionGestureInputEventFactory.jfields(this)
    invisible(this)
}
GameKeyCompleteMotionGestureInputEventFactory.jnew_0 <- function() { this <- JR.newObject(GameKeyCompleteMotionGestureInputEventFactory.jclass); GameKeyCompleteMotionGestureInputEventFactory.jinit_0(this); this }

GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance_0 <- function() {
        return(GameKeyCompleteMotionGestureInputEventFactory.jstatic_SINGLETON())
}

GameKeyCompleteMotionGestureInputEventFactory.jvm_add_1 <- function(this, gameKeyCompleteMotionGestureInputEvent) {
        JR.send(this$eventList, "jm_add_1", gameKeyCompleteMotionGestureInputEvent)
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEventFactory.jclass, "jm_add_1", GameKeyCompleteMotionGestureInputEventFactory.jvm_add_1)

GameKeyCompleteMotionGestureInputEventFactory.jvm_updateAll_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_appendint_1", JR.send(this$eventList, "jm_size_0"))), this, "updateAll")
        {
            index <- JR.i32(JR.send(this$eventList, "jm_size_0") - 1)
            while (index >= 0) {
            gameKeyCompleteMotionGestureInputEvent <- JR.aget(JR.get(this$eventList, "objectArray"), index)
            JR.send(gameKeyCompleteMotionGestureInputEvent, "jm_update_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(GameKeyCompleteMotionGestureInputEventFactory.jclass, "jm_updateAll_0", GameKeyCompleteMotionGestureInputEventFactory.jvm_updateAll_0)



