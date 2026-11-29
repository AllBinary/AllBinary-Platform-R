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
# package org.allbinary.game.score

HighScoresCanvasLevelChangeInputProcessor.jclass <- JR.newClass("HighScoresCanvasLevelChangeInputProcessor", function() HighScoresCanvasInputProcessor.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfoSingleton = NULL, INSTRUCTIONS = NULL, myFontProcessor = NULL, anchor = 0, fontHeight = 0), FALSE)
HighScoresCanvasLevelChangeInputProcessor.jclinitDone <- FALSE
HighScoresCanvasLevelChangeInputProcessor.jclinit <- function() {
    if (!HighScoresCanvasLevelChangeInputProcessor.jclinitDone) {
        HighScoresCanvasLevelChangeInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresCanvasLevelChangeInputProcessor.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$INSTRUCTIONS <- "(Right = Next Track, Left = Previous Track)"
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    this$fontHeight <- 0
    invisible(NULL)
}

HighScoresCanvasLevelChangeInputProcessor.jinit_1 <- function(this, highScoresCanvas) {
        HighScoresCanvasInputProcessor.jinit_1(this, highScoresCanvas)
        HighScoresCanvasLevelChangeInputProcessor.jfields(this)
    invisible(this)
}
HighScoresCanvasLevelChangeInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(HighScoresCanvasLevelChangeInputProcessor.jclass); HighScoresCanvasLevelChangeInputProcessor.jinit_1(this, jp1); this }

HighScoresCanvasLevelChangeInputProcessor.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(HighScoresCanvasLevelChangeInputProcessor.jclass, "jm_updateMeasurement_1", HighScoresCanvasLevelChangeInputProcessor.jvm_updateMeasurement_1)

HighScoresCanvasLevelChangeInputProcessor.jvm_open_0 <- function(this) {
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_addListener_1", this)
}
JR.defineMethod(HighScoresCanvasLevelChangeInputProcessor.jclass, "jm_open_0", HighScoresCanvasLevelChangeInputProcessor.jvm_open_0)

HighScoresCanvasLevelChangeInputProcessor.jvm_close_0 <- function(this) {
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
}
JR.defineMethod(HighScoresCanvasLevelChangeInputProcessor.jclass, "jm_close_0", HighScoresCanvasLevelChangeInputProcessor.jvm_close_0)

HighScoresCanvasLevelChangeInputProcessor.jvm_update_0 <- function(this) {
        list <- JR.send(this, "jm_getGameKeyEventList_0")
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.aget(JR.get(list, "objectArray"), index)
            key <- GameKeyEventUtil.jm_getKey_1(anyType)
            if (JR.same(key, Canvas.jstatic_RIGHT())) {
                JR.send(JR.send(JR.send(this, "jm_getHighScoresCanvas_0"), "jm_getGameInfo_0"), "jm_nextGameLevel_0")
            } else if (JR.same(key, Canvas.jstatic_LEFT())) {
                JR.send(JR.send(JR.send(this, "jm_getHighScoresCanvas_0"), "jm_getGameInfo_0"), "jm_previousGameLevel_0")
            }
            JR.send(JR.send(this, "jm_getHighScoresCanvas_0"), "jm_executeUpdate_0")
                index <- JR.i32(index + 1)
            }
        }
        JR.send(list, "jm_clear_0")
}
JR.defineMethod(HighScoresCanvasLevelChangeInputProcessor.jclass, "jm_update_0", HighScoresCanvasLevelChangeInputProcessor.jvm_update_0)

HighScoresCanvasLevelChangeInputProcessor.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        width <- JR.send(this$displayInfoSingleton, "jm_getLastWidth_0")
        topScoresWidth <- (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", this$INSTRUCTIONS), 1))
        JR.send(graphics, "jm_drawString_4", this$INSTRUCTIONS, JR.i32((JR.shr(width, 1)) - topScoresWidth), JR.imul(this$fontHeight, 2), this$anchor)
}
JR.defineMethod(HighScoresCanvasLevelChangeInputProcessor.jclass, "jm_paint_1", HighScoresCanvasLevelChangeInputProcessor.jvm_paint_1)



