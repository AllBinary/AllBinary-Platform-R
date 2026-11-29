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
# package org.allbinary.game.ag.ai

DiveAndDirectionalTrackingAI.jclass <- JR.newClass("DiveAndDirectionalTrackingAI", function() BasicAI.jclass, function() list(TrackingEventListenerInterface.jclass, DestroyedEventListenerInterface.jclass),
    list(mathUtil = NULL, directionFactory = NULL, gameTickTimeDelayHelper = NULL, timeDelayHelper = NULL, list = NULL, directionalInterface = NULL, velocityInterface = NULL, directionToKeyMap = NULL, initialDropped = FALSE, diveP = FALSE, directionOfTarget = NULL, MIN_DISTANCE = 0, lastTrackingLayerInterface = NULL, artificialIntelligenceInterface = NULL, aiVistor = NULL, lastDirection = NULL), FALSE)
DiveAndDirectionalTrackingAI.jclinitDone <- FALSE
DiveAndDirectionalTrackingAI.jclinit <- function() {
    if (!DiveAndDirectionalTrackingAI.jclinitDone) {
        DiveAndDirectionalTrackingAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DiveAndDirectionalTrackingAI.jfields <- function(this) {
    this$mathUtil <- MathUtil.jm_getInstance_0()
    this$directionFactory <- DirectionFactory.jm_getInstance_0()
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(500)
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    this$directionToKeyMap <- JR.arrayOf(numeric(0), Canvas.jstatic_LEFT(), Canvas.jstatic_DOWN(), Canvas.jstatic_UP(), Canvas.jstatic_RIGHT())
    invisible(NULL)
    invisible(NULL)
    this$directionOfTarget <- Direction.jm_getInstance_1(0)
    this$MIN_DISTANCE <- 40
    this$lastTrackingLayerInterface <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
    invisible(NULL)
    this$lastDirection <- JR.get(DirectionFactory.jm_getInstance_0(), "NO_DIRECTION")
    invisible(NULL)
}

DiveAndDirectionalTrackingAI.jinit_4 <- function(this, ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitor) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        DiveAndDirectionalTrackingAI.jfields(this)
        this$aiVistor <- visitor
        this$artificialIntelligenceInterface <- artificialIntelligenceInterface
        directionalCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        this$directionalInterface <- JR.send(directionalCompositeInterface, "jm_getDirectionalInterface_0")
        velocityInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        this$velocityInterface <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
        JR.send(DestroyedEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
DiveAndDirectionalTrackingAI.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(DiveAndDirectionalTrackingAI.jclass); DiveAndDirectionalTrackingAI.jinit_4(this, jp1, jp2, jp3, jp4); this }

DiveAndDirectionalTrackingAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this, "jm_isBeyondTarget_0")) {
            JR.send(this, "jm_init_0")
            JR.send(this$velocityInterface, "jm_zero_0")
        }
        if (!this$diveP) {
            JR.send(this, "jm_target_1", allBinaryLayerManager)
        } else {
            JR.send(this, "jm_dive_0")
            JR.send(this, "jm_attack_0")
        }
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_processAI_1", DiveAndDirectionalTrackingAI.jvm_processAI_1)

DiveAndDirectionalTrackingAI.jvm_init_0 <- function(this) {
        this$diveP <- FALSE
        this$directionOfTarget <- JR.get(DirectionFactory.jm_getInstance_0(), "NOT_BORDERED_WITH")
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_init_0", DiveAndDirectionalTrackingAI.jvm_init_0)

DiveAndDirectionalTrackingAI.jvm_target_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this$list, "jm_size_0") == 0) {
            return(invisible(NULL))
        }
        lastTrackingEvent <- JR.send(this$list, "jm_removeAt_1", 0)
        this$lastTrackingLayerInterface <- JR.send(lastTrackingEvent, "jm_getLayerInterface_0")
        layerInterface <- this$lastTrackingLayerInterface
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        groupArray <- JR.send(layerInterface, "jm_getGroupInterface_0")
        ownerGroupArray <- JR.send(ownerLayerInterface, "jm_getGroupInterface_0")
        if (JR.same(groupArray, ownerGroupArray)) {
            return(invisible(NULL))
        }
        x <- JR.send(this$lastTrackingLayerInterface, "jm_getXP_0")
        y <- JR.send(this$lastTrackingLayerInterface, "jm_getYP_0")
        yDistance <- JR.i32(JR.i32(JR.send(ownerLayerInterface, "jm_getYP_0") - y) - JR.send(ownerLayerInterface, "jm_getHeight_0"))
        xDistance <- JR.i32(JR.i32(JR.send(ownerLayerInterface, "jm_getXP_0") - x) - JR.send(ownerLayerInterface, "jm_getWidth_0"))
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (JR.send(this$mathUtil, "jm_abs_1", yDistance) > JR.send(this$mathUtil, "jm_abs_1", xDistance)) {
            if (yDistance > this$MIN_DISTANCE) {
                this$directionOfTarget <- JR.get(directionFactory, "UP")
            } else if (yDistance < JR.i32(-this$MIN_DISTANCE)) {
                this$directionOfTarget <- JR.get(directionFactory, "DOWN")
            }
        } else {
            if (xDistance > this$MIN_DISTANCE) {
                this$directionOfTarget <- JR.get(directionFactory, "LEFT")
            } else if (xDistance < JR.i32(-this$MIN_DISTANCE)) {
                this$directionOfTarget <- JR.get(directionFactory, "RIGHT")
            }
        }
        if (!this$initialDropped && !JR.same(this$directionOfTarget, JR.get(directionFactory, "NOT_BORDERED_WITH"))) {
            JR.send(this, "jm_drop_0")
        }
        if (this$initialDropped) {
            if (JR.same(this$directionOfTarget, JR.get(directionFactory, "UP")) || JR.same(this$directionOfTarget, JR.get(directionFactory, "DOWN"))) {
                JR.send(this, "jm_verticalTargeting_1", x)
            } else if (JR.same(this$directionOfTarget, JR.get(directionFactory, "LEFT")) || JR.same(this$directionOfTarget, JR.get(directionFactory, "RIGHT"))) {
                JR.send(this, "jm_horizontalTargeting_1", y)
            } else {
                JR.send(this$artificialIntelligenceInterface, "jm_processAI_1", allBinaryLayerManager)
            }
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_target_1", DiveAndDirectionalTrackingAI.jvm_target_1)

DiveAndDirectionalTrackingAI.jvm_verticalTargeting_1 <- function(this, x) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        if (JR.send(ownerLayerInterface, "jm_getXP_0") < x) {
            JR.send(this, "jm_moveRight_0")
        }
        if (JR.send(ownerLayerInterface, "jm_getXP_0") > x) {
            JR.send(this, "jm_moveLeft_0")
        }
        if (JR.send(ownerLayerInterface, "jm_getXP_0") > JR.i32(x - 3) && JR.send(ownerLayerInterface, "jm_getXP_0") < JR.i32(x + 3)) {
            JR.send(this, "jm_setDive_0")
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_verticalTargeting_1", DiveAndDirectionalTrackingAI.jvm_verticalTargeting_1)

DiveAndDirectionalTrackingAI.jvm_horizontalTargeting_1 <- function(this, y) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        if (JR.send(ownerLayerInterface, "jm_getYP_0") < y) {
            JR.send(this, "jm_moveDown_0")
        }
        if (JR.send(ownerLayerInterface, "jm_getYP_0") > y) {
            JR.send(this, "jm_moveUp_0")
        }
        if (JR.send(ownerLayerInterface, "jm_getYP_0") > JR.i32(y - 3) && JR.send(ownerLayerInterface, "jm_getYP_0") < JR.i32(y + 3)) {
            JR.send(this, "jm_setDive_0")
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_horizontalTargeting_1", DiveAndDirectionalTrackingAI.jvm_horizontalTargeting_1)

DiveAndDirectionalTrackingAI.jvm_setDive_0 <- function(this) {
        this$diveP <- TRUE
        JR.send(this$velocityInterface, "jm_zero_0")
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_setDive_0", DiveAndDirectionalTrackingAI.jvm_setDive_0)

DiveAndDirectionalTrackingAI.jvm_moveRight_0 <- function(this) {
        JR.send(this, "jm_setLastDirection_1", JR.get(this$directionFactory, "RIGHT"))
        JR.send(this$directionalInterface, "jm_setFrameByDirection_1", this$lastDirection)
        JR.send(this$aiVistor, "jm_visit_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_moveRight_0", DiveAndDirectionalTrackingAI.jvm_moveRight_0)

DiveAndDirectionalTrackingAI.jvm_moveLeft_0 <- function(this) {
        JR.send(this, "jm_setLastDirection_1", JR.get(this$directionFactory, "LEFT"))
        JR.send(this$directionalInterface, "jm_setFrameByDirection_1", this$lastDirection)
        JR.send(this$aiVistor, "jm_visit_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_moveLeft_0", DiveAndDirectionalTrackingAI.jvm_moveLeft_0)

DiveAndDirectionalTrackingAI.jvm_moveDown_0 <- function(this) {
        JR.send(this, "jm_setLastDirection_1", JR.get(this$directionFactory, "DOWN"))
        JR.send(this$directionalInterface, "jm_setFrameByDirection_1", this$lastDirection)
        JR.send(this$aiVistor, "jm_visit_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_moveDown_0", DiveAndDirectionalTrackingAI.jvm_moveDown_0)

DiveAndDirectionalTrackingAI.jvm_moveUp_0 <- function(this) {
        JR.send(this, "jm_setLastDirection_1", JR.get(this$directionFactory, "UP"))
        JR.send(this$directionalInterface, "jm_setFrameByDirection_1", this$lastDirection)
        JR.send(this$aiVistor, "jm_visit_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_moveUp_0", DiveAndDirectionalTrackingAI.jvm_moveUp_0)

DiveAndDirectionalTrackingAI.jvm_dive_0 <- function(this) {
        JR.send(this$directionalInterface, "jm_setFrameByDirection_1", this$directionOfTarget)
        JR.send(this$aiVistor, "jm_visit_1", this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_dive_0", DiveAndDirectionalTrackingAI.jvm_dive_0)

DiveAndDirectionalTrackingAI.jvm_attack_0 <- function(this) {
        JR.sendSuper(DiveAndDirectionalTrackingAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_attack_0", DiveAndDirectionalTrackingAI.jvm_attack_0)

DiveAndDirectionalTrackingAI.jvm_drop_0 <- function(this) {
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            this$initialDropped <- TRUE
            JR.send(this$aiVistor, "jm_visit_1", this)
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_drop_0", DiveAndDirectionalTrackingAI.jvm_drop_0)

DiveAndDirectionalTrackingAI.jvm_isBeyondTarget_0 <- function(this) {
        if (JR.same(this$directionOfTarget, JR.get(this$directionFactory, "DOWN"))) {
            if (JR.send(JR.send(this, "jm_getOwnerLayerInterface_0"), "jm_getYP_0") > JR.i32(JR.send(this$lastTrackingLayerInterface, "jm_getYP_0") + this$MIN_DISTANCE)) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        } else if (JR.same(this$directionOfTarget, JR.get(this$directionFactory, "UP"))) {
            if (JR.send(JR.send(this, "jm_getOwnerLayerInterface_0"), "jm_getYP_0") < JR.i32(JR.send(this$lastTrackingLayerInterface, "jm_getYP_0") + this$MIN_DISTANCE)) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        } else if (JR.same(this$directionOfTarget, JR.get(this$directionFactory, "RIGHT"))) {
            if (JR.send(JR.send(this, "jm_getOwnerLayerInterface_0"), "jm_getXP_0") > JR.i32(JR.send(this$lastTrackingLayerInterface, "jm_getXP_0") + this$MIN_DISTANCE)) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        } else if (JR.same(this$directionOfTarget, JR.get(this$directionFactory, "LEFT"))) {
            if (JR.send(JR.send(this, "jm_getOwnerLayerInterface_0"), "jm_getXP_0") < JR.i32(JR.send(this$lastTrackingLayerInterface, "jm_getXP_0") + this$MIN_DISTANCE)) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        } else {
            return(FALSE)
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_isBeyondTarget_0", DiveAndDirectionalTrackingAI.jvm_isBeyondTarget_0)

DiveAndDirectionalTrackingAI.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_onEvent_1", DiveAndDirectionalTrackingAI.jvm_onEvent_1)

DiveAndDirectionalTrackingAI.jvm_onMovement_1 <- function(this, trackingEvent) {
        JR.send(this$list, "jm_add_1", trackingEvent)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_onMovement_1", DiveAndDirectionalTrackingAI.jvm_onMovement_1)

DiveAndDirectionalTrackingAI.jvm_onDestroyed_1 <- function(this, destroyedEvent) {
        if (JR.same(JR.send(this, "jm_getOwnerLayerInterface_0"), JR.send(destroyedEvent, "jm_getLayerInterface_0"))) {
            JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
            JR.send(DestroyedEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_onDestroyed_1", DiveAndDirectionalTrackingAI.jvm_onDestroyed_1)

DiveAndDirectionalTrackingAI.jvm_setLastDirection_1 <- function(this, lastDirection) {
        this$lastDirection <- lastDirection
        value <- JR.send(JR.send(this, "jm_getLastDirection_0"), "jm_getValue_0")
        if (value < 4) {
            JR.sendSuper(DiveAndDirectionalTrackingAI.jclass, this, "jm_setLastKey_1", JR.aget(this$directionToKeyMap, value))
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_setLastDirection_1", DiveAndDirectionalTrackingAI.jvm_setLastDirection_1)

DiveAndDirectionalTrackingAI.jvm_setLastKey_1 <- function(this, lastKey) {
        JR.sendSuper(DiveAndDirectionalTrackingAI.jclass, this, "jm_setLastKey_1", lastKey)
        if (JR.same(JR.send(this, "jm_getLastKey_0"), Canvas.jstatic_LEFT())) {
            this$lastDirection <- JR.get(DirectionFactory.jm_getInstance_0(), "LEFT")
        } else if (JR.same(JR.send(this, "jm_getLastKey_0"), Canvas.jstatic_DOWN())) {
            this$lastDirection <- JR.get(DirectionFactory.jm_getInstance_0(), "DOWN")
        } else if (JR.same(JR.send(this, "jm_getLastKey_0"), Canvas.jstatic_UP())) {
            this$lastDirection <- JR.get(DirectionFactory.jm_getInstance_0(), "UP")
        } else if (JR.same(JR.send(this, "jm_getLastKey_0"), Canvas.jstatic_RIGHT())) {
            this$lastDirection <- JR.get(DirectionFactory.jm_getInstance_0(), "RIGHT")
        }
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_setLastKey_1", DiveAndDirectionalTrackingAI.jvm_setLastKey_1)

DiveAndDirectionalTrackingAI.jvm_getLastDirection_0 <- function(this) {
        return(this$lastDirection)
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_getLastDirection_0", DiveAndDirectionalTrackingAI.jvm_getLastDirection_0)

DiveAndDirectionalTrackingAI.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(DiveAndDirectionalTrackingAI.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", " LastDirection: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getLastDirection_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DiveAndDirectionalTrackingAI.jclass, "jm_toString_0", DiveAndDirectionalTrackingAI.jvm_toString_0)



