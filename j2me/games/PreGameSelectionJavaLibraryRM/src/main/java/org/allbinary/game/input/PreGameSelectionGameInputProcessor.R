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
# package org.allbinary.game.input

PreGameSelectionGameInputProcessor.jclass <- JR.newClass("PreGameSelectionGameInputProcessor", function() Processor.jclass, function() list(GameInputProcessorInterface.jclass, PlayerGameInputCompositeInterface.jclass),
    list(logUtil = NULL, gameCanvas = NULL, preGameSelectorPaintable = NULL, inputTimeHelper = NULL, nextGameState = NULL, playerGameInput = NULL, lockedIndex = 0, abRunnable = NULL), FALSE)
PreGameSelectionGameInputProcessor.jclinitDone <- FALSE
PreGameSelectionGameInputProcessor.jclinit <- function() {
    if (!PreGameSelectionGameInputProcessor.jclinitDone) {
        PreGameSelectionGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameSelectionGameInputProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$inputTimeHelper <- TimeDelayHelper.jnew_1(650)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$abRunnable <- PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jnew_1(this)
    invisible(NULL)
}

PreGameSelectionGameInputProcessor.jinit_4 <- function(this, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex) {
    Processor.jinit_0(this)
    PreGameSelectionGameInputProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
        this$preGameSelectorPaintable <- preGameSelectorPaintable
        this$nextGameState <- nextGameState
        this$playerGameInput <- GameInputProcessorComposite.jnew_2("Pre Game Selection", this)
        this$lockedIndex <- lockedIndex
    invisible(this)
}
PreGameSelectionGameInputProcessor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PreGameSelectionGameInputProcessor.jclass); PreGameSelectionGameInputProcessor.jinit_4(this, jp1, jp2, jp3, jp4); this }

PreGameSelectionGameInputProcessor.jvm_process_0 <- function(this) {
        JR.send(JR.send(this, "jm_getPlayerGameInput_0"), "jm_update_0")
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_process_0", PreGameSelectionGameInputProcessor.jvm_process_0)

PreGameSelectionGameInputProcessor.jvm_onInput_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.send(list, "jm_get_1", index)
            key <- GameKeyEventUtil.jm_getKey_1(anyType)
            if (JR.same(key, Canvas.jstatic_LEFT()) || JR.same(key, Canvas.jstatic_RIGHT()) || JR.same(key, Canvas.jstatic_UP()) || JR.same(key, Canvas.jstatic_DOWN())) {
                if (JR.send(this$inputTimeHelper, "jm_isTimeTNT_0")) {
                    JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
                    JR.send(JR.send(JR.send(this, "jm_getPreGameSelectorPaintable_0"), "jm_getPreGameSelectionForm_0"), "jm_processInputKey_1", key)
                    break
                }
            } else if (key == Canvas.jstatic_KEY_NUM0()) {
                selectedIndex <- JR.send(JR.send(this$preGameSelectorPaintable, "jm_getPreGameSelectionForm_0"), "jm_getSelectedIndex_0")
                if (selectedIndex < this$lockedIndex || !JR.send(LockedUtil.jm_getInstance_0(), "jm_isLocked_0")) {
                    if (!JR.send(this$abRunnable, "jm_isRunning_0")) {
                        JR.send(this$abRunnable, "jm_setRunning_1", TRUE)
                        JR.send(ThreadObjectUtil.jm_getInstance_0(), "jm_processThread_1", this$abRunnable)
                    }
                    break
                } else {
                    JR.send(LockedFeatureNotificationUtil.jm_getInstance_0(), "jm_fire_0")
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(list, "jm_clear_0")
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_onInput_1", PreGameSelectionGameInputProcessor.jvm_onInput_1)

PreGameSelectionGameInputProcessor.jvm_getPreGameSelectorPaintable_0 <- function(this) {
        return(this$preGameSelectorPaintable)
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_getPreGameSelectorPaintable_0", PreGameSelectionGameInputProcessor.jvm_getPreGameSelectorPaintable_0)

PreGameSelectionGameInputProcessor.jvm_processInput_1 <- function(this, layerManager) {
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_processInput_1", PreGameSelectionGameInputProcessor.jvm_processInput_1)

PreGameSelectionGameInputProcessor.jvm_initInputProcessors_0 <- function(this) {
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_initInputProcessors_0", PreGameSelectionGameInputProcessor.jvm_initInputProcessors_0)

PreGameSelectionGameInputProcessor.jvm_getName_0 <- function(this) {
        return(JR.send(this, "jm_toString_0"))
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_getName_0", PreGameSelectionGameInputProcessor.jvm_getName_0)

PreGameSelectionGameInputProcessor.jvm_getPlayerGameInput_0 <- function(this) {
        return(this$playerGameInput)
}
JR.defineMethod(PreGameSelectionGameInputProcessor.jclass, "jm_getPlayerGameInput_0", PreGameSelectionGameInputProcessor.jvm_getPlayerGameInput_0)

PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclass <- JR.newClass("PreGameSelectionGameInputProcessor_PreGameSelectionRunnable", function() ABRunnable.jclass, function() list(),
    list(inputProcessor = NULL), FALSE)
PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclinitDone <- FALSE
PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclinit <- function() {
    if (!PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclinitDone) {
        PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jinit_1 <- function(this, inputProcessor) {
        ABRunnable.jinit_0(this)
        PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jfields(this)
            this$inputProcessor <- inputProcessor
        invisible(this)
}
PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclass); PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jinit_1(this, jp1); this }

PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jvm_run_0 <- function(this) {
            jcaught1 <- tryCatch({
                JR.send(this, "jm_setRunning_1", TRUE)
                JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
                JR.send(JR.get(this$inputProcessor, "gameCanvas"), "jm_setGameState_1", JR.get(this$inputProcessor, "nextGameState"))
                JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this$inputProcessor, "jm_getPlayerGameInput_0"))
                JR.send(this, "jm_setRunning_1", FALSE)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this, "jm_setRunning_1", FALSE)
                logUtil <- LogUtil.jm_getInstance_0()
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jclass, "jm_run_0", PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jvm_run_0)




