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
# package org.allbinary.game.combat.canvas

CombatGameCanvas.jclass <- JR.newClass("CombatGameCanvas", function() AllBinaryGameCanvas.jclass, function() list(),
    list(), FALSE)
CombatGameCanvas.jcell_basicLayerProcessor <- NULL
CombatGameCanvas.jclinitDone <- FALSE
CombatGameCanvas.jclinit <- function() {
    if (!CombatGameCanvas.jclinitDone) {
        CombatGameCanvas.jclinitDone <<- TRUE
        CombatGameCanvas.jcell_basicLayerProcessor <<- JR.newArray(NULL, 0)
    }
    invisible(NULL)
}
CombatGameCanvas.jstatic_basicLayerProcessor <- function() { CombatGameCanvas.jclinit(); CombatGameCanvas.jcell_basicLayerProcessor }
CombatGameCanvas.jsetstatic_basicLayerProcessor <- function(jvalue) { CombatGameCanvas.jclinit(); CombatGameCanvas.jcell_basicLayerProcessor <<- jvalue; invisible(jvalue) }

CombatGameCanvas.jfields <- function(this) {
    invisible(NULL)
}

CombatGameCanvas.jinit_5 <- function(this, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) {
        AllBinaryGameCanvas.jinit_5(this, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered)
        CombatGameCanvas.jfields(this)
    invisible(this)
}
CombatGameCanvas.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(CombatGameCanvas.jclass); CombatGameCanvas.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

CombatGameCanvas.jvm_CombatGameCanvas_init_0 <- function(this) {
        JR.send(DestroyEventCircularStaticPool.jm_getInstance_0(), "jm_init_1", this)
        JR.send(ProgressCanvasFactory.jm_getInstance_0(), "jm_addNormalPortion_2", 50, "Destroy Events")
}
JR.defineMethod(CombatGameCanvas.jclass, "jm_CombatGameCanvas_init_0", CombatGameCanvas.jvm_CombatGameCanvas_init_0)

CombatGameCanvas.jvm_initApp_1 <- function(this, abeClientInformation) {
        JR.send(this, "jm_CombatGameCanvas_init_0")
        JR.sendSuper(CombatGameCanvas.jclass, this, "jm_initApp_1", abeClientInformation)
}
JR.defineMethod(CombatGameCanvas.jclass, "jm_initApp_1", CombatGameCanvas.jvm_initApp_1)

CombatGameCanvas.jvm_initConfigurablePortion_1 <- function(this, portion) {
        DestroyedLayerProcessor.jm_init_0()
        JR.send(ProgressCanvasFactory.jm_getInstance_0(), "jm_addNormalPortion_2", portion, "Basic Processors")
        features <- Features.jm_getInstance_0()
        gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(gameFeatureFactory, "DROPPED_ITEMS")) && JR.send(features, "jm_isFeature_1", JR.get(gameFeatureFactory, "DROPPED_ITEMS_FROM_DEATH"))) {
            CombatGameCanvas.jsetstatic_basicLayerProcessor(JR.newArray(NULL, 2))
            JR.aset(CombatGameCanvas.jstatic_basicLayerProcessor(), 0, DestroyedLayerProcessor.jm_getInstance_0())
            JR.aset(CombatGameCanvas.jstatic_basicLayerProcessor(), 1, DropLayerProcessor.jm_getInstance_0())
        } else {
            CombatGameCanvas.jsetstatic_basicLayerProcessor(JR.newArray(NULL, 1))
            JR.aset(CombatGameCanvas.jstatic_basicLayerProcessor(), 0, DestroyedLayerProcessor.jm_getInstance_0())
        }
}
JR.defineMethod(CombatGameCanvas.jclass, "jm_initConfigurablePortion_1", CombatGameCanvas.jvm_initConfigurablePortion_1)

CombatGameCanvas.jvm_processPlayingGame_0 <- function(this) {
        JR.sendSuper(CombatGameCanvas.jclass, this, "jm_processPlayingGame_0")
        {
            index <- JR.alength(CombatGameCanvas.jstatic_basicLayerProcessor())
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(CombatGameCanvas.jstatic_basicLayerProcessor(), index), "jm_process_1", this$gameLayerManager)
            }
        }
}
JR.defineMethod(CombatGameCanvas.jclass, "jm_processPlayingGame_0", CombatGameCanvas.jvm_processPlayingGame_0)

CombatGameCanvas.jvm_cleanupGame_0 <- function(this) {
        JR.sendSuper(CombatGameCanvas.jclass, this, "jm_cleanupGame_0")
        {
            index <- JR.alength(CombatGameCanvas.jstatic_basicLayerProcessor())
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.send(JR.aget(CombatGameCanvas.jstatic_basicLayerProcessor(), index), "jm_getList_0"), "jm_clear_0")
            }
        }
        JR.send(GroupLayerManagerListener.jm_getInstance_0(), "jm_clear_0")
        JR.send(GroupLayerManagerListener.jm_getInstance_0(), "jm_log_0")
        JR.send(DestroyedEventHandler.jm_getInstance_0(), "jm_removeAllListeners_0")
        JR.send(this, "jm_cleanupManager_0")
}
JR.defineMethod(CombatGameCanvas.jclass, "jm_cleanupGame_0", CombatGameCanvas.jvm_cleanupGame_0)

CombatGameCanvas.jvm_cleanupManager_0 <- function(this) {
        JR.send(this$gameLayerManager, "jm_cleanup_0")
}
JR.defineMethod(CombatGameCanvas.jclass, "jm_cleanupManager_0", CombatGameCanvas.jvm_cleanupManager_0)



