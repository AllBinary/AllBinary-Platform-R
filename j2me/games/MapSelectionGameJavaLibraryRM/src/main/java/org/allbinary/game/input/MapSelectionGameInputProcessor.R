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

MapSelectionGameInputProcessor.jclass <- JR.newClass("MapSelectionGameInputProcessor", function() Processor.jclass, function() list(GameInputProcessorInterface.jclass, PlayerGameInputCompositeInterface.jclass),
    list(logUtil = NULL, gameCanvas = NULL, raceTrackGeographicMapInterfaceFactoryInterface = NULL, preGameSelectorPaintable = NULL, inputTimeHelper = NULL, playerGameInput = NULL, lockedIndex = 0, abRunnable = NULL), FALSE)
MapSelectionGameInputProcessor.jclinitDone <- FALSE
MapSelectionGameInputProcessor.jclinit <- function() {
    if (!MapSelectionGameInputProcessor.jclinitDone) {
        MapSelectionGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MapSelectionGameInputProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$inputTimeHelper <- TimeDelayHelper.jnew_1(650)
    invisible(NULL)
    invisible(NULL)
    this$abRunnable <- MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1(this)
    invisible(NULL)
}

MapSelectionGameInputProcessor.jinit_4 <- function(this, gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex) {
    Processor.jinit_0(this)
    MapSelectionGameInputProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
        this$raceTrackGeographicMapInterfaceFactoryInterface <- raceTrackGeographicMapInterfaceFactoryInterface
        this$preGameSelectorPaintable <- mapSelectorPaintable
        this$playerGameInput <- GameInputProcessorComposite.jnew_2("Map Selection", this)
        this$lockedIndex <- lockedIndex
    invisible(this)
}
MapSelectionGameInputProcessor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(MapSelectionGameInputProcessor.jclass); MapSelectionGameInputProcessor.jinit_4(this, jp1, jp2, jp3, jp4); this }

MapSelectionGameInputProcessor.jvm_process_0 <- function(this) {
        JR.send(JR.send(this, "jm_getPlayerGameInput_0"), "jm_update_0")
}
JR.defineMethod(MapSelectionGameInputProcessor.jclass, "jm_process_0", MapSelectionGameInputProcessor.jvm_process_0)

MapSelectionGameInputProcessor.jvm_onInput_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.send(list, "jm_get_1", index)
            key <- GameKeyEventUtil.jm_getKey_1(anyType)
            if (JR.same(key, Canvas.jstatic_LEFT()) || JR.same(key, Canvas.jstatic_RIGHT()) || JR.same(key, Canvas.jstatic_UP()) || JR.same(key, Canvas.jstatic_DOWN())) {
                if (JR.send(this$inputTimeHelper, "jm_isTimeTNT_0")) {
                    JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
                    JR.send(JR.send(this$preGameSelectorPaintable, "jm_getPreGameSelectionForm_0"), "jm_processInputKey_1", key)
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
            JR.send(list, "jm_clear_0")
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(MapSelectionGameInputProcessor.jclass, "jm_onInput_1", MapSelectionGameInputProcessor.jvm_onInput_1)

MapSelectionGameInputProcessor.jvm_processInput_1 <- function(this, layerManager) {
}
JR.defineMethod(MapSelectionGameInputProcessor.jclass, "jm_processInput_1", MapSelectionGameInputProcessor.jvm_processInput_1)

MapSelectionGameInputProcessor.jvm_initInputProcessors_0 <- function(this) {
}
JR.defineMethod(MapSelectionGameInputProcessor.jclass, "jm_initInputProcessors_0", MapSelectionGameInputProcessor.jvm_initInputProcessors_0)

MapSelectionGameInputProcessor.jvm_getName_0 <- function(this) {
        return(JR.send(this, "jm_toString_0"))
}
JR.defineMethod(MapSelectionGameInputProcessor.jclass, "jm_getName_0", MapSelectionGameInputProcessor.jvm_getName_0)

MapSelectionGameInputProcessor.jvm_getPlayerGameInput_0 <- function(this) {
        return(this$playerGameInput)
}
JR.defineMethod(MapSelectionGameInputProcessor.jclass, "jm_getPlayerGameInput_0", MapSelectionGameInputProcessor.jvm_getPlayerGameInput_0)

MapSelectionGameInputProcessor_MapSelectionRunnable.jclass <- JR.newClass("MapSelectionGameInputProcessor_MapSelectionRunnable", function() ABRunnable.jclass, function() list(),
    list(inputProcessor = NULL), FALSE)
MapSelectionGameInputProcessor_MapSelectionRunnable.jclinitDone <- FALSE
MapSelectionGameInputProcessor_MapSelectionRunnable.jclinit <- function() {
    if (!MapSelectionGameInputProcessor_MapSelectionRunnable.jclinitDone) {
        MapSelectionGameInputProcessor_MapSelectionRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MapSelectionGameInputProcessor_MapSelectionRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 <- function(this, inputProcessor) {
        ABRunnable.jinit_0(this)
        MapSelectionGameInputProcessor_MapSelectionRunnable.jfields(this)
            this$inputProcessor <- inputProcessor
        invisible(this)
}
MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(MapSelectionGameInputProcessor_MapSelectionRunnable.jclass); MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1(this, jp1); this }

MapSelectionGameInputProcessor_MapSelectionRunnable.jvm_run_0 <- function(this) {
            jcaught1 <- tryCatch({
                JR.send(this, "jm_setRunning_1", TRUE)
                JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
                track <- JR.i32(JR.send(JR.send(JR.get(this$inputProcessor, "preGameSelectorPaintable"), "jm_getPreGameSelectionForm_0"), "jm_getSelectedIndex_0") + 1)
                wave <- JR.send(JR.get(this$inputProcessor, "raceTrackGeographicMapInterfaceFactoryInterface"), "jm_getFirstWaveWithTrack_1", track)
                JR.send(JR.send(JR.send(JR.get(this$inputProcessor, "gameCanvas"), "jm_getLayerManager_0"), "jm_getGameInfo_0"), "jm_setCurrentLevel_1", wave)
                JR.send(JR.get(this$inputProcessor, "gameCanvas"), "jm_buildGameInit_1", FALSE)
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
JR.defineMethod(MapSelectionGameInputProcessor_MapSelectionRunnable.jclass, "jm_run_0", MapSelectionGameInputProcessor_MapSelectionRunnable.jvm_run_0)




