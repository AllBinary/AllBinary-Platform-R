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

DemoCanvasBasicStartInputProcessor.jclass <- JR.newClass("DemoCanvasBasicStartInputProcessor", function() BasicMenuInputProcessor.jclass, function() list(),
    list(), FALSE)
DemoCanvasBasicStartInputProcessor.jclinitDone <- FALSE
DemoCanvasBasicStartInputProcessor.jclinit <- function() {
    if (!DemoCanvasBasicStartInputProcessor.jclinitDone) {
        DemoCanvasBasicStartInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoCanvasBasicStartInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

DemoCanvasBasicStartInputProcessor.jinit_2 <- function(this, gameKeyEventList, gameCanvas) {
        BasicMenuInputProcessor.jinit_3(this, gameKeyEventList, JR.i32(-1), gameCanvas)
        DemoCanvasBasicStartInputProcessor.jfields(this)
    invisible(this)
}
DemoCanvasBasicStartInputProcessor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DemoCanvasBasicStartInputProcessor.jclass); DemoCanvasBasicStartInputProcessor.jinit_2(this, jp1, jp2); this }

DemoCanvasBasicStartInputProcessor.jvm_processInputList_0 <- function(this) {
        list <- JR.send(this, "jm_getGameKeyEventList_0")
        size <- JR.send(list, "jm_size_0")
        gameKeyEvent <- NULL
        {
            index <- 0
            while (index < size) {
            gameKeyEvent <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Start GameKey: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", gameKeyEvent))), this, JR.get(GameInputStrings.jm_getInstance_0(), "PROCESS_INPUT"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(JR.send(JR.send(this, "jm_getCanvas_0"), "jm_getCustomCommandListener_0"), "jm_commandAction_2", JR.get(GameCommandsFactory.jm_getInstance_0(), "START_COMMAND"), NullCanvas.jstatic_NULL_CANVAS())
        return(size)
}
JR.defineMethod(DemoCanvasBasicStartInputProcessor.jclass, "jm_processInputList_0", DemoCanvasBasicStartInputProcessor.jvm_processInputList_0)



