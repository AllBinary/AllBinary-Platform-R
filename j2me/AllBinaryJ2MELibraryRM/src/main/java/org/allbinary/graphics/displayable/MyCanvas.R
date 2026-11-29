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
# package org.allbinary.graphics.displayable

MyCanvas.jclass <- JR.newClass("MyCanvas", function() Canvas.jclass, function() list(DisplayableInterface.jclass, MyCommandInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, canvasStrings = NULL, stringUtil = NULL, displayInfo = NULL, name = NULL, childNameList = NULL, commandStack = NULL, commandListener = NULL, paused = FALSE, touchME = NULL), FALSE)
MyCanvas.jclinitDone <- FALSE
MyCanvas.jclinit <- function() {
    if (!MyCanvas.jclinitDone) {
        MyCanvas.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MyCanvas.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$canvasStrings <- CanvasStrings.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$commandListener <- NullCommandListener.jstatic_NULL_COMMAND_LISTENER()
    invisible(NULL)
    this$touchME <- TouchJ2ME.jnew_0()
    invisible(NULL)
}

MyCanvas.jinit_2 <- function(this, name, childNameList) {
    Canvas.jinit_0(this)
    MyCanvas.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this$displayInfo, "jm_update_2", this, JR.get(this$canvasStrings, "CONSTRUCTOR"))
        this$name <- name
        this$childNameList <- childNameList
        this$commandStack <- JR.send(StdUtil.jm_getInstance_0(), "jm_createStack_0")
    invisible(this)
}
MyCanvas.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MyCanvas.jclass); MyCanvas.jinit_2(this, jp1, jp2); this }

MyCanvas.jvm_getWidth_0 <- function(this) {
        return(JR.sendSuper(MyCanvas.jclass, this, "jm_getWidth_0"))
}
JR.defineMethod(MyCanvas.jclass, "jm_getWidth_0", MyCanvas.jvm_getWidth_0)

MyCanvas.jvm_getHeight_0 <- function(this) {
        return(JR.sendSuper(MyCanvas.jclass, this, "jm_getHeight_0"))
}
JR.defineMethod(MyCanvas.jclass, "jm_getHeight_0", MyCanvas.jvm_getHeight_0)

MyCanvas.jvm_setFullScreenMode_1 <- function(this, mode) {
        JR.sendSuper(MyCanvas.jclass, this, "jm_setFullScreenMode_1", mode)
        JR.send(this$displayInfo, "jm_update_2", this, JR.get(this$canvasStrings, "SET_FULL_SCREEN_MODE"))
}
JR.defineMethod(MyCanvas.jclass, "jm_setFullScreenMode_1", MyCanvas.jvm_setFullScreenMode_1)

MyCanvas.jvm_sizeChanged_2 <- function(this, w, h) {
        JR.send(this$displayInfo, "jm_update_2", this, JR.get(this$canvasStrings, "SIZE_CHANGED"))
}
JR.defineMethod(MyCanvas.jclass, "jm_sizeChanged_2", MyCanvas.jvm_sizeChanged_2)

MyCanvas.jvm_getCommandStack_0 <- function(this) {
        return(this$commandStack)
}
JR.defineMethod(MyCanvas.jclass, "jm_getCommandStack_0", MyCanvas.jvm_getCommandStack_0)

MyCanvas.jvm_isCommand_1 <- function(this, command) {
        return(JR.send(this$commandStack, "jm_contains_1", command))
}
JR.defineMethod(MyCanvas.jclass, "jm_isCommand_1", MyCanvas.jvm_isCommand_1)

MyCanvas.jvm_addCommand_1 <- function(this, command) {
        if (!JR.send(this$commandStack, "jm_contains_1", command)) {
            JR.send(this$commandStack, "jm_push_1", command)
            JR.sendSuper(MyCanvas.jclass, this, "jm_addCommand_1", command)
        }
}
JR.defineMethod(MyCanvas.jclass, "jm_addCommand_1", MyCanvas.jvm_addCommand_1)

MyCanvas.jvm_removeCommand_1 <- function(this, command) {
        JR.send(this$commandStack, "jm_removeElement_1", command)
        JR.sendSuper(MyCanvas.jclass, this, "jm_removeCommand_1", command)
}
JR.defineMethod(MyCanvas.jclass, "jm_removeCommand_1", MyCanvas.jvm_removeCommand_1)

MyCanvas.jvm_removeAllCommands_0 <- function(this) {
        size <- JR.send(this$commandStack, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.sendSuper(MyCanvas.jclass, this, "jm_removeCommand_1", JR.send(this$commandStack, "jm_pop_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(MyCanvas.jclass, "jm_removeAllCommands_0", MyCanvas.jvm_removeAllCommands_0)

MyCanvas.jvm_setCommandListener_1 <- function(this, l) {
        JR.sendSuper(MyCanvas.jclass, this, "jm_setCommandListener_1", l)
        this$commandListener <- l
}
JR.defineMethod(MyCanvas.jclass, "jm_setCommandListener_1", MyCanvas.jvm_setCommandListener_1)

MyCanvas.jvm_getCustomCommandListener_0 <- function(this) {
        return(this$commandListener)
}
JR.defineMethod(MyCanvas.jclass, "jm_getCustomCommandListener_0", MyCanvas.jvm_getCustomCommandListener_0)

MyCanvas.jvm_isPaused_0 <- function(this) {
        return(this$paused)
}
JR.defineMethod(MyCanvas.jclass, "jm_isPaused_0", MyCanvas.jvm_isPaused_0)

MyCanvas.jvm_removePauseCommand_0 <- function(this) {
        JR.send(this, "jm_removeCommand_1", JR.get(MyCommandsFactory.jm_getInstance_0(), "PAUSE_COMMAND"))
}
JR.defineMethod(MyCanvas.jclass, "jm_removePauseCommand_0", MyCanvas.jvm_removePauseCommand_0)

MyCanvas.jvm_pause_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$canvasStrings, "PAUSE"))
        JR.send(this, "jm_removePauseCommand_0")
        JR.send(this, "jm_addCommand_1", JR.get(MyCommandsFactory.jm_getInstance_0(), "RESUME_COMMAND"))
        JR.send(this, "jm_setPaused_1", TRUE)
}
JR.defineMethod(MyCanvas.jclass, "jm_pause_0", MyCanvas.jvm_pause_0)

MyCanvas.jvm_unPause_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$canvasStrings, "UN_PAUSE"))
        JR.send(this, "jm_removeCommand_1", JR.get(MyCommandsFactory.jm_getInstance_0(), "RESUME_COMMAND"))
        JR.send(this, "jm_addCommand_1", JR.get(MyCommandsFactory.jm_getInstance_0(), "PAUSE_COMMAND"))
        JR.send(this, "jm_setPaused_1", FALSE)
}
JR.defineMethod(MyCanvas.jclass, "jm_unPause_0", MyCanvas.jvm_unPause_0)

MyCanvas.jvm_process_0 <- function(this) {
        JR.send(this$displayInfo, "jm_process_0")
}
JR.defineMethod(MyCanvas.jclass, "jm_process_0", MyCanvas.jvm_process_0)

MyCanvas.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(MyCanvas.jclass, "jm_paint_1", MyCanvas.jvm_paint_1)

MyCanvas.jvm_draw_1 <- function(this, graphics) {
}
JR.defineMethod(MyCanvas.jclass, "jm_draw_1", MyCanvas.jvm_draw_1)

MyCanvas.jvm_hasChild_1 <- function(this, displayable) {
        return(JR.send(this$childNameList, "jm_contains_1", JR.get(displayable, "name")))
}
JR.defineMethod(MyCanvas.jclass, "jm_hasChild_1", MyCanvas.jvm_hasChild_1)

MyCanvas.jvm_destroy_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Destroyed MyCanvas", this, "destroy")
}
JR.defineMethod(MyCanvas.jclass, "jm_destroy_0", MyCanvas.jvm_destroy_0)

MyCanvas.jvm_setPaused_1 <- function(this, isPaused) {
        this$paused <- isPaused
}
JR.defineMethod(MyCanvas.jclass, "jm_setPaused_1", MyCanvas.jvm_setPaused_1)

MyCanvas.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
}
JR.defineMethod(MyCanvas.jclass, "jm_keyPressedByDevice_2", MyCanvas.jvm_keyPressedByDevice_2)

MyCanvas.jvm_keyRepeatedByDevice_2 <- function(this, keyCode, deviceId) {
}
JR.defineMethod(MyCanvas.jclass, "jm_keyRepeatedByDevice_2", MyCanvas.jvm_keyRepeatedByDevice_2)

MyCanvas.jvm_keyReleasedByDevice_2 <- function(this, keyCode, deviceId) {
}
JR.defineMethod(MyCanvas.jclass, "jm_keyReleasedByDevice_2", MyCanvas.jvm_keyReleasedByDevice_2)

MyCanvas.jvm_pointerDragged_2 <- function(this, x, y) {
        JR.send(this$touchME, "jm_pointerDragged_2", x, y)
}
JR.defineMethod(MyCanvas.jclass, "jm_pointerDragged_2", MyCanvas.jvm_pointerDragged_2)

MyCanvas.jvm_pointerPressed_2 <- function(this, x, y) {
        JR.send(this$touchME, "jm_pointerPressed_2", x, y)
}
JR.defineMethod(MyCanvas.jclass, "jm_pointerPressed_2", MyCanvas.jvm_pointerPressed_2)

MyCanvas.jvm_pointerReleased_2 <- function(this, x, y) {
        JR.send(this$touchME, "jm_pointerReleased_2", x, y)
}
JR.defineMethod(MyCanvas.jclass, "jm_pointerReleased_2", MyCanvas.jvm_pointerReleased_2)

MyCanvas.jvm_nextSong_3 <- function(this, nextSongSound, leftVolume, rightVolume) {
}
JR.defineMethod(MyCanvas.jclass, "jm_nextSong_3", MyCanvas.jvm_nextSong_3)



