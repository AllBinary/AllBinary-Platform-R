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
# package org.allbinary.game.score.displayable

HighScoresCanvas.jclass <- JR.newClass("HighScoresCanvas", function() GameCommandCanvas.jclass, function() list(HighScoresResultsListener.jclass),
    list(paintable = NULL, highScoreCommandsFactory = NULL, waitPaintable = NULL, highScoresPaintable = NULL, highScoresFactoryInterface = NULL, colorFillPaintable = NULL, highScoresHelper = NULL, gameInfo = NULL, highScoresCanvasInputProcessor = NULL, currentCommand = NULL, hasPainted = FALSE), FALSE)
HighScoresCanvas.jcell_NAME <- NULL
HighScoresCanvas.jclinitDone <- FALSE
HighScoresCanvas.jclinit <- function() {
    if (!HighScoresCanvas.jclinitDone) {
        HighScoresCanvas.jclinitDone <<- TRUE
        HighScoresCanvas.jcell_NAME <<- "HighScoresCanvas"
    }
    invisible(NULL)
}
HighScoresCanvas.jstatic_NAME <- function() { HighScoresCanvas.jclinit(); HighScoresCanvas.jcell_NAME }
HighScoresCanvas.jsetstatic_NAME <- function(jvalue) { HighScoresCanvas.jclinit(); HighScoresCanvas.jcell_NAME <<- jvalue; invisible(jvalue) }

HighScoresCanvas.jfields <- function(this) {
    this$paintable <- NullPaintable.jm_getInstance_0()
    this$highScoreCommandsFactory <- HighScoreCommandsFactory.jm_getInstance_0()
    this$waitPaintable <- SimpleTextPaintable.jnew_2(JR.get(this$commonStrings, "PLEASE_WAIT_FOR_SERVER"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$highScoresHelper <- HighScoresHelperBase.jnew_0()
    invisible(NULL)
    invisible(NULL)
    this$currentCommand <- JR.aget(JR.get(this$highScoreCommandsFactory, "HIGH_SCORE_COMMANDS"), 0)
    this$hasPainted <- FALSE
    invisible(NULL)
}

HighScoresCanvas.jinit_6 <- function(this, commandListener, allBinaryGameLayerManager, gameInfo, paintable, highScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface) {
        GameCommandCanvas.jinit_4(this, commandListener, HighScoresCanvas.jstatic_NAME(), JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(allBinaryGameLayerManager, "jm_getForegroundBasicColor_0"))
        HighScoresCanvas.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$highScoresPaintable <- paintable
        this$highScoresFactoryInterface <- highScoresFactoryInterface
        this$highScoresCanvasInputProcessor <- JR.send(highScoresCanvasInputProcessorFactoryInterface, "jm_getInstance_1", this)
        this$gameInfo <- gameInfo
        JR.send(this$waitPaintable, "jm_setBasicColorP_1", JR.send(allBinaryGameLayerManager, "jm_getForegroundBasicColor_0"))
        JR.send(JR.send(this, "jm_getHighScoresPaintable_0"), "jm_setBasicColorP_1", JR.send(allBinaryGameLayerManager, "jm_getForegroundBasicColor_0"))
        this$colorFillPaintable <- JR.send(ColorFillPaintableFactory.jm_getInstance_0(), "jm_getInstance_2", JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), FALSE)
        if (JR.alength(JR.send(this$highScoresHelper, "jm_getHighScoresArray_0")) == JR.alength(JR.get(NoHighScoresFactory.jm_getInstance_0(), "NO_HIGH_SCORES"))) {
            JR.send(this, "jm_setPaintable_1", this$waitPaintable)
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Show HighScores that are already loaded", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            JR.send(this, "jm_updateCommand_1", this$currentCommand)
            JR.send(this, "jm_setPaintable_1", JR.send(this, "jm_getHighScoresPaintable_0"))
        }
        JR.send(SecondaryThreadPool.jm_getInstance_0(), "jm_runTask_1", HighScoreRunnable.jnew_1(this))
    invisible(this)
}
HighScoresCanvas.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(HighScoresCanvas.jclass); HighScoresCanvas.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

HighScoresCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_initCommands_1", HighScoresCanvas.jvm_initCommands_1)

HighScoresCanvas.jvm_open_0 <- function(this) {
        JR.sendSuper(HighScoresCanvas.jclass, this, "jm_open_0")
        JR.send(this$highScoresCanvasInputProcessor, "jm_open_0")
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_open_0", HighScoresCanvas.jvm_open_0)

HighScoresCanvas.jvm_close_0 <- function(this) {
        JR.sendSuper(HighScoresCanvas.jclass, this, "jm_close_0")
        JR.send(this$highScoresCanvasInputProcessor, "jm_close_0")
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_close_0", HighScoresCanvas.jvm_close_0)

HighScoresCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$colorFillPaintable, "jm_paint_1", graphics)
        JR.send(this$paintable, "jm_paint_1", graphics)
        if (!JR.same(this$waitPaintable, this$paintable)) {
            JR.send(this$highScoresCanvasInputProcessor, "jm_paint_1", graphics)
        }
        JR.sendSuper(HighScoresCanvas.jclass, this, "jm_paint_1", graphics)
        this$hasPainted <- TRUE
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_paint_1", HighScoresCanvas.jvm_paint_1)

HighScoresCanvas.jvm_executeUpdate_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$highScoresFactoryInterface, "jm_fetchHighScores_2", JR.send(this, "jm_getGameInfo_0"), this)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_executeUpdate_0", HighScoresCanvas.jvm_executeUpdate_0)

HighScoresCanvas.jvm_getHighScoresPaintable_0 <- function(this) {
        return(this$highScoresPaintable)
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_getHighScoresPaintable_0", HighScoresCanvas.jvm_getHighScoresPaintable_0)

HighScoresCanvas.jvm_setHighScoresArray_1 <- function(this, highScoresArray) {
        jcaught1 <- tryCatch({
            if (!is.null(highScoresArray)) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_appendint_1", JR.alength(highScoresArray))), this, "setHighScoresArray")
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "setHighScoresArray")
            }
            JR.send(this$highScoresHelper, "jm_setHighScoresArray_1", highScoresArray)
            JR.send(this, "jm_updateCommand_1", this$currentCommand)
            JR.send(this, "jm_setPaintable_1", JR.send(this, "jm_getHighScoresPaintable_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_setHighScoresArray_1", HighScoresCanvas.jvm_setHighScoresArray_1)

HighScoresCanvas.jvm_updateCommand_1 <- function(this, command) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", command))), this, JR.get(this$commonStrings, "UPDATE"))
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        if (JR.send(this$highScoreCommandsFactory, "jm_isHighScoreCommand_1", command)) {
            index <- JR.send(this$highScoreCommandsFactory, "jm_getIndex_1", command)
            nextIndex <- JR.i32(index + 1)
            highScoresArray <- JR.send(this$highScoresHelper, "jm_getHighScoresArray_0")
            if (nextIndex >= JR.alength(highScoresArray)) {
                nextIndex <- 0
            }
            if (JR.alength(highScoresArray) > 0) {
                JR.send(JR.send(this, "jm_getHighScoresPaintable_0"), "jm_setHighScores_1", JR.aget(highScoresArray, index))
            } else {
                JR.send(JR.send(this, "jm_getHighScoresPaintable_0"), "jm_setHighScores_1", NullHighScoresSingletonFactory.jm_getInstance_0())
            }
            if (index != nextIndex) {
                JR.send(this, "jm_removeAllCommands_0")
                JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"))
                JR.send(this, "jm_addCommand_1", JR.aget(JR.get(this$highScoreCommandsFactory, "HIGH_SCORE_COMMANDS"), nextIndex))
            }
        }
        this$currentCommand <- command
        JR.send(this, "jm_close_0")
        JR.sendSuper(HighScoresCanvas.jclass, this, "jm_initMenu_0")
        JR.send(this, "jm_open_0")
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_updateCommand_1", HighScoresCanvas.jvm_updateCommand_1)

HighScoresCanvas.jvm_getGameInfo_0 <- function(this) {
        return(this$gameInfo)
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_getGameInfo_0", HighScoresCanvas.jvm_getGameInfo_0)

HighScoresCanvas.jvm_setPaintable_1 <- function(this, paintable) {
        this$paintable <- paintable
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(HighScoresCanvas.jclass, "jm_setPaintable_1", HighScoresCanvas.jvm_setPaintable_1)



