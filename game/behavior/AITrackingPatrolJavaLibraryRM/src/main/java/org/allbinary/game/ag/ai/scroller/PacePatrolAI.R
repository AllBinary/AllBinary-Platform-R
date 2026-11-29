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

PacePatrolAI.jclass <- JR.newClass("PacePatrolAI", function() BasePatrolAI.jclass, function() list(TrackingEventListenerInterface.jclass),
    list(trackingList = NULL, firingDistance = 0, isFollowLimitedByTerrain = FALSE), FALSE)
PacePatrolAI.jclinitDone <- FALSE
PacePatrolAI.jclinit <- function() {
    if (!PacePatrolAI.jclinitDone) {
        PacePatrolAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PacePatrolAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$isFollowLimitedByTerrain <- FALSE
    invisible(NULL)
}

PacePatrolAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        BasePatrolAI.jinit_3(this, hashtable, ownerLayerInterface, gameInput)
        PacePatrolAI.jfields(this)
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        this$trackingList <- BasicArrayListD.jnew_0()
    invisible(this)
}
PacePatrolAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PacePatrolAI.jclass); PacePatrolAI.jinit_3(this, jp1, jp2, jp3); this }

PacePatrolAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        JR.send(this, "jm_update_0")
        direction <- JR.send(this, "jm_setFiringDirectionForTargetIfInRange_0")
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (JR.same(direction, JR.get(directionFactory, "LEFT"))) {
            if (!JR.same(this$lastKeyDirection, this$keyDirection) || !this$isFollowLimitedByTerrain) {
                JR.sendSuper(PacePatrolAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_LEFT())
            }
            this$keyDirection <- Canvas.jstatic_LEFT()
            this$lastKeyDirection <- this$keyDirection
            this$xTotalDistance <- 0
            JR.sendSuper(PacePatrolAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
        } else if (JR.same(direction, JR.get(directionFactory, "RIGHT"))) {
            if (!JR.same(this$lastKeyDirection, this$keyDirection) || !this$isFollowLimitedByTerrain) {
                JR.sendSuper(PacePatrolAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_RIGHT())
            }
            this$keyDirection <- Canvas.jstatic_RIGHT()
            this$lastKeyDirection <- this$keyDirection
            this$xTotalDistance <- 0
            JR.sendSuper(PacePatrolAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
        } else {
            JR.sendSuper(PacePatrolAI.jclass, this, "jm_processKeyAI_1", this$keyDirection)
        }
}
JR.defineMethod(PacePatrolAI.jclass, "jm_processAI_1", PacePatrolAI.jvm_processAI_1)

PacePatrolAI.jvm_setFiringDirectionForTargetIfInRange_0 <- function(this) {
        directionFactory <- DirectionFactory.jm_getInstance_0()
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        direction <- JR.get(directionFactory, "NOT_BORDERED_WITH")
        lastTrackingEvent <- NULL
        lastTrackingLayerInterface <- NULL
        directionCompositeInterface <- NULL
        size <- JR.send(this$trackingList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            lastTrackingEvent <- JR.send(this$trackingList, "jm_get_1", 0)
            lastTrackingLayerInterface <- JR.send(lastTrackingEvent, "jm_getLayerInterface_0")
            x <- JR.send(lastTrackingLayerInterface, "jm_getXP_0")
            y <- JR.send(lastTrackingLayerInterface, "jm_getYP_0")
            yDistance <- JR.i32(JR.i32(JR.send(ownerLayerInterface, "jm_getYP_0") - y) - JR.send(ownerLayerInterface, "jm_getHeight_0"))
            xDistance <- JR.i32(JR.i32(JR.send(ownerLayerInterface, "jm_getXP_0") - x) - JR.send(ownerLayerInterface, "jm_getWidth_0"))
            absXDistance <- Math.jm_abs_1(xDistance)
            absYDistance <- Math.jm_abs_1(yDistance)
            if (absYDistance <= 100) {
                if (absXDistance < JR.idiv(JR.send(this, "jm_getFiringDistance_0"), 2)) {
                    directionCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
                    if (xDistance < 0 && JR.same(JR.send(directionCompositeInterface, "jm_getDirection_0"), JR.get(directionFactory, "RIGHT"))) {
                        direction <- JR.get(directionFactory, "RIGHT")
                    } else if (xDistance > 0 && JR.same(JR.send(directionCompositeInterface, "jm_getDirection_0"), JR.get(directionFactory, "LEFT"))) {
                        direction <- JR.get(directionFactory, "LEFT")
                    }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(direction)
}
JR.defineMethod(PacePatrolAI.jclass, "jm_setFiringDirectionForTargetIfInRange_0", PacePatrolAI.jvm_setFiringDirectionForTargetIfInRange_0)

PacePatrolAI.jvm_disable_0 <- function(this) {
}
JR.defineMethod(PacePatrolAI.jclass, "jm_disable_0", PacePatrolAI.jvm_disable_0)

PacePatrolAI.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(PacePatrolAI.jclass, "jm_onEvent_1", PacePatrolAI.jvm_onEvent_1)

PacePatrolAI.jvm_onMovement_1 <- function(this, trackingEvent) {
        JR.send(this$trackingList, "jm_clear_0")
        JR.send(this$trackingList, "jm_add_1", trackingEvent)
}
JR.defineMethod(PacePatrolAI.jclass, "jm_onMovement_1", PacePatrolAI.jvm_onMovement_1)

PacePatrolAI.jvm_getFiringDistance_0 <- function(this) {
        return(this$firingDistance)
}
JR.defineMethod(PacePatrolAI.jclass, "jm_getFiringDistance_0", PacePatrolAI.jvm_getFiringDistance_0)

PacePatrolAI.jvm_setFiringDistance_1 <- function(this, firingDistance) {
        this$firingDistance <- firingDistance
}
JR.defineMethod(PacePatrolAI.jclass, "jm_setFiringDistance_1", PacePatrolAI.jvm_setFiringDistance_1)



