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
# package org.allbinary.game.ag.ai.scroller

HorizontalScreenPatrolAI.jclass <- JR.newClass("HorizontalScreenPatrolAI", function() BasicAI.jclass, function() list(),
    list(keyDirection = 0, displayInfoSingleton = NULL, firingX = 0, firedIndex = 0, MAX_FIRE = 0, timeDelayHelper = NULL, secondaryPlayerQueue = NULL, sound = NULL), FALSE)
HorizontalScreenPatrolAI.jcell_SOUND <- NULL
HorizontalScreenPatrolAI.jclinitDone <- FALSE
HorizontalScreenPatrolAI.jclinit <- function() {
    if (!HorizontalScreenPatrolAI.jclinitDone) {
        HorizontalScreenPatrolAI.jclinitDone <<- TRUE
        HorizontalScreenPatrolAI.jcell_SOUND <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 433)
    }
    invisible(NULL)
}
HorizontalScreenPatrolAI.jstatic_SOUND <- function() { HorizontalScreenPatrolAI.jclinit(); HorizontalScreenPatrolAI.jcell_SOUND }
HorizontalScreenPatrolAI.jsetstatic_SOUND <- function(jvalue) { HorizontalScreenPatrolAI.jclinit(); HorizontalScreenPatrolAI.jcell_SOUND <<- jvalue; invisible(jvalue) }

HorizontalScreenPatrolAI.jfields <- function(this) {
    this$keyDirection <- Canvas.jstatic_LEFT()
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$firingX <- JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0")
    this$firedIndex <- 0
    this$MAX_FIRE <- 28
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(240)
    this$secondaryPlayerQueue <- SecondaryPlayerQueueFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

HorizontalScreenPatrolAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        HorizontalScreenPatrolAI.jfields(this)
        this$sound <- JR.send(hashtable, "jm_get_1", HorizontalScreenPatrolAI.jstatic_SOUND())
        if (is.null(this$sound)) {
            JR.throw(Exception.jnew_1("No Sound Provided!!"))
        }
    invisible(this)
}
HorizontalScreenPatrolAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(HorizontalScreenPatrolAI.jclass); HorizontalScreenPatrolAI.jinit_3(this, jp1, jp2, jp3); this }

HorizontalScreenPatrolAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        JR.sendSuper(HorizontalScreenPatrolAI.jclass, this, "jm_processKeyAI_1", this$keyDirection)
        if (JR.send(this$timeDelayHelper, "jm_isTimeTNT_0")) {
            layerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
            currentOwnerLayerX <- JR.send(layerInterface, "jm_getXP_0")
            if (currentOwnerLayerX < JR.i32(-JR.send(layerInterface, "jm_getWidth_0"))) {
                y <- JR.send(MyRandomFactory.jm_getInstance_0(), "jm_getAbsoluteNextIntAllowZero_1", 50)
                JR.send(layerInterface, "jm_setPosition_3", JR.i32(JR.i32(JR.send(this$displayInfoSingleton, "jm_getLastWidth_0") + JR.send(layerInterface, "jm_getWidth_0")) + 50), y, JR.send(layerInterface, "jm_getZP_0"))
                this$firedIndex <- 0
                this$firingX <- JR.i32(JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0") + JR.send(MyRandomFactory.jm_getInstance_0(), "jm_getNextInt_1", JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0")))
                JR.send(this$secondaryPlayerQueue, "jm_add_1", this$sound)
            }
            if (currentOwnerLayerX < this$firingX && currentOwnerLayerX > JR.i32(-JR.send(layerInterface, "jm_getWidth_0"))) {
                JR.sendSuper(HorizontalScreenPatrolAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
                gameLayerManager <- allBinaryLayerManager
                FIRE <- JR.shr((JR.i32(JR.send(JR.send(gameLayerManager, "jm_getGameInfo_0"), "jm_getCurrentLevel_0") + 12)), 2)
                if (FIRE > this$MAX_FIRE) {
                    FIRE <- this$MAX_FIRE
                }
                if (this$firedIndex > FIRE) {
                    this$firedIndex <- 0
                    this$firingX <- Integer.jstatic_MIN_VALUE()
                }
                this$firedIndex <- JR.i32(this$firedIndex + 1)
            }
        }
}
JR.defineMethod(HorizontalScreenPatrolAI.jclass, "jm_processAI_1", HorizontalScreenPatrolAI.jvm_processAI_1)

HorizontalScreenPatrolAI.jvm_nextDirection_0 <- function(this) {
}
JR.defineMethod(HorizontalScreenPatrolAI.jclass, "jm_nextDirection_0", HorizontalScreenPatrolAI.jvm_nextDirection_0)



