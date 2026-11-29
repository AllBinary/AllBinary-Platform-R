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

BasePatrolAI.jclass <- JR.newClass("BasePatrolAI", function() BasicAI.jclass, function() list(),
    list(maxDistance = NULL, currentDistance = 0, xTotalDistance = 0, lastKeyDirection = 0, keyDirection = 0), FALSE)
BasePatrolAI.jcell_MAX_DISTANCE <- NULL
BasePatrolAI.jcell_DIRECTION_ARRAY <- NULL
BasePatrolAI.jcell_FIRING_DISTANCE <- NULL
BasePatrolAI.jcell_SPEED <- NULL
BasePatrolAI.jclinitDone <- FALSE
BasePatrolAI.jclinit <- function() {
    if (!BasePatrolAI.jclinitDone) {
        BasePatrolAI.jclinitDone <<- TRUE
        BasePatrolAI.jcell_MAX_DISTANCE <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 2)
        BasePatrolAI.jcell_DIRECTION_ARRAY <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 3)
        BasePatrolAI.jcell_FIRING_DISTANCE <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 4)
        BasePatrolAI.jcell_SPEED <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 5)
    }
    invisible(NULL)
}
BasePatrolAI.jstatic_MAX_DISTANCE <- function() { BasePatrolAI.jclinit(); BasePatrolAI.jcell_MAX_DISTANCE }
BasePatrolAI.jsetstatic_MAX_DISTANCE <- function(jvalue) { BasePatrolAI.jclinit(); BasePatrolAI.jcell_MAX_DISTANCE <<- jvalue; invisible(jvalue) }
BasePatrolAI.jstatic_DIRECTION_ARRAY <- function() { BasePatrolAI.jclinit(); BasePatrolAI.jcell_DIRECTION_ARRAY }
BasePatrolAI.jsetstatic_DIRECTION_ARRAY <- function(jvalue) { BasePatrolAI.jclinit(); BasePatrolAI.jcell_DIRECTION_ARRAY <<- jvalue; invisible(jvalue) }
BasePatrolAI.jstatic_FIRING_DISTANCE <- function() { BasePatrolAI.jclinit(); BasePatrolAI.jcell_FIRING_DISTANCE }
BasePatrolAI.jsetstatic_FIRING_DISTANCE <- function(jvalue) { BasePatrolAI.jclinit(); BasePatrolAI.jcell_FIRING_DISTANCE <<- jvalue; invisible(jvalue) }
BasePatrolAI.jstatic_SPEED <- function() { BasePatrolAI.jclinit(); BasePatrolAI.jcell_SPEED }
BasePatrolAI.jsetstatic_SPEED <- function(jvalue) { BasePatrolAI.jclinit(); BasePatrolAI.jcell_SPEED <<- jvalue; invisible(jvalue) }

BasePatrolAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$lastKeyDirection <- Canvas.jstatic_RIGHT()
    this$keyDirection <- Canvas.jstatic_RIGHT()
    invisible(NULL)
}

BasePatrolAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        BasePatrolAI.jfields(this)
        this$maxDistance <- JR.send(hashtable, "jm_get_1", BasePatrolAI.jstatic_MAX_DISTANCE())
        this$currentDistance <- JR.send(this$maxDistance, "jm_intValue_0")
    invisible(this)
}
BasePatrolAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasePatrolAI.jclass); BasePatrolAI.jinit_3(this, jp1, jp2, jp3); this }

BasePatrolAI.jvm_update_0 <- function(this) {
        JR.send(this, "jm_updateTotalDistance_0")
        JR.send(this, "jm_changeDirectionIfReachedPacingAreaMax_0")
}
JR.defineMethod(BasePatrolAI.jclass, "jm_update_0", BasePatrolAI.jvm_update_0)

BasePatrolAI.jvm_updateTotalDistance_0 <- function(this) {
        velocityInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        velocityProperties <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
        this$xTotalDistance <- JR.i32(this$xTotalDistance + (JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0")))
}
JR.defineMethod(BasePatrolAI.jclass, "jm_updateTotalDistance_0", BasePatrolAI.jvm_updateTotalDistance_0)

BasePatrolAI.jvm_changeDirectionIfReachedPacingAreaMax_0 <- function(this) {
        mathUtil <- MathUtil.jm_getInstance_0()
        totalDistance <- JR.send(mathUtil, "jm_abs_1", this$xTotalDistance)
        if (totalDistance > this$currentDistance) {
            JR.send(this, "jm_nextDirection_0")
        }
}
JR.defineMethod(BasePatrolAI.jclass, "jm_changeDirectionIfReachedPacingAreaMax_0", BasePatrolAI.jvm_changeDirectionIfReachedPacingAreaMax_0)

BasePatrolAI.jvm_nextDirection_0 <- function(this) {
        if (JR.same(this$lastKeyDirection, Canvas.jstatic_LEFT())) {
            this$keyDirection <- Canvas.jstatic_RIGHT()
            this$lastKeyDirection <- this$keyDirection
            this$xTotalDistance <- 0
        } else if (JR.same(this$lastKeyDirection, Canvas.jstatic_RIGHT())) {
            this$keyDirection <- Canvas.jstatic_LEFT()
            this$lastKeyDirection <- this$keyDirection
            this$xTotalDistance <- 0
        }
}
JR.defineMethod(BasePatrolAI.jclass, "jm_nextDirection_0", BasePatrolAI.jvm_nextDirection_0)

BasePatrolAI.jvm_disable_0 <- function(this) {
}
JR.defineMethod(BasePatrolAI.jclass, "jm_disable_0", BasePatrolAI.jvm_disable_0)



