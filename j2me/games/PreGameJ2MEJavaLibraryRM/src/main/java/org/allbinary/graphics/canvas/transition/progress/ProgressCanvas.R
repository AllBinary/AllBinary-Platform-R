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
# package org.allbinary.graphics.canvas.transition.progress

ProgressCanvas.jclass <- JR.newClass("ProgressCanvas", function() RunnableCanvas.jclass, function() list(PaintableInterface.jclass, UpdateMyFontInterface.jclass),
    list(hasPainted = FALSE, backgroundBasicColor = NULL, GAUGE_PAINTABLE = NULL, maxValue = 0, gauge = NULL, TEXT = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, allbinaryMidlet = NULL, value = 0, text = NULL, background = FALSE, paintable = NULL, inProgress = FALSE, IN_GAME_PROCESSOR = NULL, inGameProcessor = NULL, progressEndListener = NULL, backgroundLabel = NULL, START_BACKGROUND = NULL, ADD_PORTION = NULL, ADD_EARLY_PORTION = NULL), FALSE)
ProgressCanvas.jclinitDone <- FALSE
ProgressCanvas.jclinit <- function() {
    if (!ProgressCanvas.jclinitDone) {
        ProgressCanvas.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProgressCanvas.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$GAUGE_PAINTABLE <- ProgressPaintable.jnew_1(this)
    this$maxValue <- 100.0
    invisible(NULL)
    this$TEXT <- JR.get(this$commonStrings, "LOADING")
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$allbinaryMidlet <- AllBinaryMidlet.jm_getNullInstance_0()
    invisible(NULL)
    this$text <- this$TEXT
    this$background <- TRUE
    this$paintable <- this$GAUGE_PAINTABLE
    this$inProgress <- FALSE
    this$IN_GAME_PROCESSOR <- local({
        jaclass <- JR.newClass("ProgressCanvas$Anonymous", function() Processor.jclass, function() list(), list(), FALSE)
            pathFindingThreadPool <- NULL
        JR.defineMethod(jaclass, "jm_process_0", function(this) {
            JR.send(JR.get(this, "pathFindingThreadPool"), "jm_runAPriorityTask_0")
})
        jself <- JR.newObject(jaclass)
        jself$.jouter <- this
        Processor.jinit_0(jself)
            pathFindingThreadPool <- PathFindingThreadPool.jm_getInstance_0()
        jself
    })
    this$inGameProcessor <- Processor.jm_getInstance_0()
    this$progressEndListener <- ProgressEndListener.jstatic_instance()
    this$backgroundLabel <- "Background AI Game Loading..."
    this$START_BACKGROUND <- "startBackground"
    this$ADD_PORTION <- "addPortion"
    this$ADD_EARLY_PORTION <- "addEarlyPortion"
    invisible(NULL)
}

ProgressCanvas.jinit_3 <- function(this, title, backgroundBasicColor, foregroundBasicColor) {
        RunnableCanvas.jinit_3(this, NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), JR.get(CanvasStrings.jm_getInstance_0(), "EMPTY_CHILD_NAME_LIST"), FALSE)
        ProgressCanvas.jfields(this)
        this$backgroundBasicColor <- backgroundBasicColor
        this$gauge <- ABCustomGaugeItem.jnew_5(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.d2i(this$maxValue), 0, backgroundBasicColor, foregroundBasicColor)
    invisible(this)
}
ProgressCanvas.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ProgressCanvas.jclass); ProgressCanvas.jinit_3(this, jp1, jp2, jp3); this }

ProgressCanvas.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        JR.send(this$gauge, "jm_setHeight_1", JR.i32(JR.send(font, "jm_getHeight_0") + 2))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(ProgressCanvas.jclass, "jm_updateMeasurement_1", ProgressCanvas.jvm_updateMeasurement_1)

ProgressCanvas.jvm_init_1 <- function(this, gameMidlet) {
        this$allbinaryMidlet <- gameMidlet
}
JR.defineMethod(ProgressCanvas.jclass, "jm_init_1", ProgressCanvas.jvm_init_1)

ProgressCanvas.jvm_update_1 <- function(this, graphics) {
}
JR.defineMethod(ProgressCanvas.jclass, "jm_update_1", ProgressCanvas.jvm_update_1)

ProgressCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
}
JR.defineMethod(ProgressCanvas.jclass, "jm_initCommands_1", ProgressCanvas.jvm_initCommands_1)

ProgressCanvas.jvm_getMaxValue_0 <- function(this) {
        return(this$maxValue)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_getMaxValue_0", ProgressCanvas.jvm_getMaxValue_0)

ProgressCanvas.jvm_start_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "START_METHOD_NAME"))
        JR.send(this, "jm_setBackground_1", TRUE)
        JR.send(this$gauge, "jm_setHeight_1", 30)
        JR.send(this$gauge, "jm_setLabel_1", JR.get(this$commonStrings, "PLEASE_WAIT"))
        JR.send(this, "jm_setText_1", this$TEXT)
        JR.send(this, "jm_setValue_1", 0)
        this$inGameProcessor <- Processor.jm_getInstance_0()
        this$paintable <- this$GAUGE_PAINTABLE
        this$inProgress <- TRUE
}
JR.defineMethod(ProgressCanvas.jclass, "jm_start_0", ProgressCanvas.jvm_start_0)

ProgressCanvas.jvm_startBackground_1 <- function(this, background) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$START_BACKGROUND)
        JR.send(this, "jm_setBackground_1", background)
        this$myFontProcessor <- this$updateMyFontProcessor
        JR.send(this$gauge, "jm_setLabel_1", this$backgroundLabel)
        JR.send(this, "jm_setText_1", this$TEXT)
        JR.send(this, "jm_setValue_1", 0)
        this$inGameProcessor <- Processor.jm_getInstance_0()
        this$paintable <- this$GAUGE_PAINTABLE
}
JR.defineMethod(ProgressCanvas.jclass, "jm_startBackground_1", ProgressCanvas.jvm_startBackground_1)

ProgressCanvas.jvm_endActual_0 <- function(this) {
        JR.send(this$allbinaryMidlet, "jm_commandAction_2", JR.get(GameCommandsFactory.jm_getInstance_0(), "SHOW_GAME_CANVAS"), NullCanvas.jstatic_NULL_CANVAS())
        this$inProgress <- FALSE
        JR.send(this, "jm_inGame_0")
}
JR.defineMethod(ProgressCanvas.jclass, "jm_endActual_0", ProgressCanvas.jvm_endActual_0)

ProgressCanvas.jvm_inGame_0 <- function(this) {
        JR.send(this$progressEndListener, "jm_onEndEvent_0")
        this$inGameProcessor <- this$IN_GAME_PROCESSOR
}
JR.defineMethod(ProgressCanvas.jclass, "jm_inGame_0", ProgressCanvas.jvm_inGame_0)

ProgressCanvas.jvm_end_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "END_METHOD_NAME"))
        JR.send(this$gauge, "jm_setValue_1", JR.send(this, "jm_getMaxValue_0"))
        JR.send(this, "jm_endActual_0")
        this$paintable <- NullPaintable.jm_getInstance_0()
}
JR.defineMethod(ProgressCanvas.jclass, "jm_end_0", ProgressCanvas.jvm_end_0)

ProgressCanvas.jvm_endFromInitialLazyLoadingComplete_0 <- function(this) {
        JR.send(this$progressEndListener, "jm_onEndEvent_0")
        JR.send(this$gauge, "jm_setValue_1", JR.send(this, "jm_getMaxValue_0"))
        this$inGameProcessor <- this$IN_GAME_PROCESSOR
}
JR.defineMethod(ProgressCanvas.jclass, "jm_endFromInitialLazyLoadingComplete_0", ProgressCanvas.jvm_endFromInitialLazyLoadingComplete_0)

ProgressCanvas.jvm_isInGame_0 <- function(this) {
        if (JR.same(this$inGameProcessor, this$IN_GAME_PROCESSOR)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_isInGame_0", ProgressCanvas.jvm_isInGame_0)

ProgressCanvas.jvm_endIfPaintedSinceStart_0 <- function(this) {
}
JR.defineMethod(ProgressCanvas.jclass, "jm_endIfPaintedSinceStart_0", ProgressCanvas.jvm_endIfPaintedSinceStart_0)

ProgressCanvas.jvm_addEarlyPortion_3 <- function(this, value, text, index) {
        JR.send(this, "jm_setText_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", text), "jm_append_1", JR.toString(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", index)))))
        JR.send(this$gauge, "jm_setValue_1", JR.send(this$gauge, "jm_getValue_0") + JR.send(this, "jm_getMaxValue_0") / value)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_addEarlyPortion_3", ProgressCanvas.jvm_addEarlyPortion_3)

ProgressCanvas.jvm_addPortion_3 <- function(this, value, text, index) {
        JR.send(this, "jm_setText_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", text), "jm_append_1", JR.toString(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", index)))))
        PreLogUtil.jm_put_3(this$text, this, this$ADD_PORTION)
        JR.send(this$gauge, "jm_setValue_1", JR.send(this$gauge, "jm_getValue_0") + JR.send(this, "jm_getMaxValue_0") / value)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_addPortion_3", ProgressCanvas.jvm_addPortion_3)

ProgressCanvas.jvm_addNormalPortion_2 <- function(this, value, text) {
        if (!JR.same(this$text, text)) {
            PreLogUtil.jm_put_3(text, this, this$ADD_PORTION)
        }
        JR.send(this, "jm_setText_1", text)
        JR.send(this$gauge, "jm_setValue_1", JR.send(this$gauge, "jm_getValue_0") + JR.send(this, "jm_getMaxValue_0") / value)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_addNormalPortion_2", ProgressCanvas.jvm_addNormalPortion_2)

ProgressCanvas.jvm_setValue_1 <- function(this, value) {
        this$value <- value
        JR.send(this$gauge, "jm_setValue_1", value)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_setValue_1", ProgressCanvas.jvm_setValue_1)

ProgressCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$paintable, "jm_paint_1", graphics)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_paint_1", ProgressCanvas.jvm_paint_1)

ProgressCanvas.jvm_paint2_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_setColor_1", JR.send(this$backgroundBasicColor, "jm_intValue_0"))
        JR.send(graphics, "jm_fillRect_4", 0, 0, JR.send(this$displayInfo, "jm_getLastWidth_0"), JR.send(this$displayInfo, "jm_getLastHeight_0"))
        JR.send(this$gauge, "jm_paintXY_3", graphics, 0, 0)
        this$hasPainted <- TRUE
}
JR.defineMethod(ProgressCanvas.jclass, "jm_paint2_1", ProgressCanvas.jvm_paint2_1)

ProgressCanvas.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(ProgressCanvas.jclass, "jm_paintThreed_1", ProgressCanvas.jvm_paintThreed_1)

ProgressCanvas.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_getValue_0", ProgressCanvas.jvm_getValue_0)

ProgressCanvas.jvm_setText_1 <- function(this, text) {
        this$text <- text
}
JR.defineMethod(ProgressCanvas.jclass, "jm_setText_1", ProgressCanvas.jvm_setText_1)

ProgressCanvas.jvm_getText_0 <- function(this) {
        return(this$text)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_getText_0", ProgressCanvas.jvm_getText_0)

ProgressCanvas.jvm_setBackground_1 <- function(this, background) {
        this$background <- background
}
JR.defineMethod(ProgressCanvas.jclass, "jm_setBackground_1", ProgressCanvas.jvm_setBackground_1)

ProgressCanvas.jvm_isBackground_0 <- function(this) {
        return(this$background)
}
JR.defineMethod(ProgressCanvas.jclass, "jm_isBackground_0", ProgressCanvas.jvm_isBackground_0)



