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
# package org.allbinary.game.displayable.canvas

GameCanvasInputProcessor.jclass <- JR.newClass("GameCanvasInputProcessor", function() InputProcessor.jclass, function() list(),
    list(logUtil = NULL, allBinaryGameCanvas = NULL, downGameKeyEventHandler = NULL, upGameKeyEventHandler = NULL, downKeyEventHandler = NULL, smallIntegerSingletonFactory = NULL, inputToGameKeyMapping = NULL, NONE = NULL, gameKeyEventFactory = NULL), FALSE)
GameCanvasInputProcessor.jclinitDone <- FALSE
GameCanvasInputProcessor.jclinit <- function() {
    if (!GameCanvasInputProcessor.jclinitDone) {
        GameCanvasInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameCanvasInputProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$downGameKeyEventHandler <- DownGameKeyEventHandler.jm_getInstance_0()
    this$upGameKeyEventHandler <- UpGameKeyEventHandler.jm_getInstance_0()
    this$downKeyEventHandler <- DownKeyEventHandler.jm_getInstance_0()
    this$smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
    this$inputToGameKeyMapping <- JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0")
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    invisible(NULL)
}

GameCanvasInputProcessor.jinit_1 <- function(this, allBinaryGameCanvas) {
    InputProcessor.jinit_0(this)
    GameCanvasInputProcessor.jfields(this)
        this$allBinaryGameCanvas <- allBinaryGameCanvas
        JR.send(this$inputToGameKeyMapping, "jm_init_1", this$allBinaryGameCanvas)
    invisible(this)
}
GameCanvasInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(GameCanvasInputProcessor.jclass); GameCanvasInputProcessor.jinit_1(this, jp1); this }

GameCanvasInputProcessor.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this$allBinaryGameCanvas, keyCode)
            if (!JR.same(gameKey, this$NONE)) {
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this$allBinaryGameCanvas, gameKey)
                JR.send(this$downGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.send(this$downGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "NO_KEY")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"))
            }
            keyCodeAsInteger <- JR.send(this$smallIntegerSingletonFactory, "jm_getAtNoThrow_1", keyCode)
            JR.send(this$downKeyEventHandler, "jm_fireEventI_1", keyCodeAsInteger)
            JR.send(JR.send(this$downKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEventI_1", keyCodeAsInteger)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Key Event Error", this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameCanvasInputProcessor.jclass, "jm_keyPressedByDevice_2", GameCanvasInputProcessor.jvm_keyPressedByDevice_2)

GameCanvasInputProcessor.jvm_keyReleasedByDevice_3 <- function(this, canvas, keyCode, deviceId) {
        JR.send(this, "jm_removeGameKeyEvent_4", canvas, keyCode, deviceId, FALSE)
}
JR.defineMethod(GameCanvasInputProcessor.jclass, "jm_keyReleasedByDevice_3", GameCanvasInputProcessor.jvm_keyReleasedByDevice_3)

GameCanvasInputProcessor.jvm_removeGameKeyEvent_4 <- function(this, canvas, keyCode, deviceId, repeated) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", canvas, keyCode)
            if (!JR.same(gameKey, this$NONE)) {
                gameKeyEventSourceInterface <- canvas
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", gameKeyEventSourceInterface, gameKey)
                JR.send(this$upGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.send(this$upGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "NO_KEY")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "REMOVE_KEY_EVENT"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Key Event Error", this, JR.get(this$gameInputStrings, "REMOVE_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameCanvasInputProcessor.jclass, "jm_removeGameKeyEvent_4", GameCanvasInputProcessor.jvm_removeGameKeyEvent_4)



