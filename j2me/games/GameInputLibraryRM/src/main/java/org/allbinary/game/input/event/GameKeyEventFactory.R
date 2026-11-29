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
# package org.allbinary.game.input.event

GameKeyEventFactory.jclass <- JR.newClass("GameKeyEventFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, TOUCH_BUTTON_SOURCE_ID = 0, MOTION_GESTURE_SOURCE_ID = 0, MAX_SOURCES = 0, ARRAY = NULL), FALSE)
GameKeyEventFactory.jcell_instance <- NULL
GameKeyEventFactory.jclinitDone <- FALSE
GameKeyEventFactory.jclinit <- function() {
    if (!GameKeyEventFactory.jclinitDone) {
        GameKeyEventFactory.jclinitDone <<- TRUE
        GameKeyEventFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameKeyEventFactory.jstatic_instance <- function() { GameKeyEventFactory.jclinit(); GameKeyEventFactory.jcell_instance }
GameKeyEventFactory.jsetstatic_instance <- function(jvalue) { GameKeyEventFactory.jclinit(); GameKeyEventFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameKeyEventFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$TOUCH_BUTTON_SOURCE_ID <- 2
    this$MOTION_GESTURE_SOURCE_ID <- 3
    this$MAX_SOURCES <- 4
    this$ARRAY <- JR.newArray(NULL, this$MAX_SOURCES, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    invisible(NULL)
}

GameKeyEventFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyEventFactory.jfields(this)
    invisible(this)
}
GameKeyEventFactory.jnew_0 <- function() { this <- JR.newObject(GameKeyEventFactory.jclass); GameKeyEventFactory.jinit_0(this); this }

GameKeyEventFactory.jm_getInstance_0 <- function() {
        if (JR.same(GameKeyEventFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameKeyEventFactory.jsetstatic_instance(GameKeyEventFactory.jnew_0())
        }
        return(GameKeyEventFactory.jstatic_instance())
}

GameKeyEventFactory.jvm_init_0 <- function(this) {
        nullUtil <- NullUtil.jm_getInstance_0()
        size <- JR.get(InputFactory.jm_getInstance_0(), "MAX")
        {
            index <- this$MAX_SOURCES
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            {
                index2 <- size
                while ({ jvalue <- JR.i32(index2 - 1); index2 <- jvalue; jvalue } >= 0) {
                JR.aset(JR.aget(this$ARRAY, index), index2, GameKeyEvent.jm_createEvent_3(JR.get(nullUtil, "NULL_OBJECT"), index, index2))
                }
            }
            }
        }
}
JR.defineMethod(GameKeyEventFactory.jclass, "jm_init_0", GameKeyEventFactory.jvm_init_0)

GameKeyEventFactory.jvm_getInstanceForKey_2 <- function(this, anyType, key) {
        gameKeyEvent <- JR.aget(JR.aget(this$ARRAY, JR.send(anyType, "jm_getSourceId_0")), key)
        return(gameKeyEvent)
}
JR.defineMethod(GameKeyEventFactory.jclass, "jm_getInstanceForKey_2", GameKeyEventFactory.jvm_getInstanceForKey_2)

GameKeyEventFactory.jvm_getInstanceForInput_2 <- function(this, anyType, input) {
        gameKeyEvent <- JR.aget(JR.aget(this$ARRAY, JR.send(anyType, "jm_getSourceId_0")), JR.send(input, "jm_getId_0"))
        return(gameKeyEvent)
}
JR.defineMethod(GameKeyEventFactory.jclass, "jm_getInstanceForInput_2", GameKeyEventFactory.jvm_getInstanceForInput_2)



