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

HorizontaRotationManeuverAI.jclass <- JR.newClass("HorizontaRotationManeuverAI", function() BasicAI.jclass, function() list(ArtificialIntelligenceTransitionInterface.jclass),
    list(circularIndexUtil = NULL, currentSpeedDivisor = 0, rotationAnimationInterface = NULL, baseVelocityInterface = NULL, velocityInterface = NULL), FALSE)
HorizontaRotationManeuverAI.jclinitDone <- FALSE
HorizontaRotationManeuverAI.jclinit <- function() {
    if (!HorizontaRotationManeuverAI.jclinitDone) {
        HorizontaRotationManeuverAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontaRotationManeuverAI.jfields <- function(this) {
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstanceAt_2(10, Integer.jstatic_MAX_VALUE())
    this$currentSpeedDivisor <- 5
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HorizontaRotationManeuverAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        HorizontaRotationManeuverAI.jfields(this)
        rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        this$rotationAnimationInterface <- JR.send(rotationAnimationInterfaceCompositeInterface, "jm_getRotationAnimationInterface_0")
        velocityInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        this$baseVelocityInterface <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
        this$velocityInterface <- this$baseVelocityInterface
        rotationAnimationInterface <- this$rotationAnimationInterface
        angleIncrementInfo <- JR.send(JR.send(rotationAnimationInterface, "jm_getAngleInfoP_0"), "jm_getAngleIncrementInfo_0")
        JR.send(rotationAnimationInterfaceCompositeInterface, "jm_setFrame_1", JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0"))
    invisible(this)
}
HorizontaRotationManeuverAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HorizontaRotationManeuverAI.jclass); HorizontaRotationManeuverAI.jinit_2(this, jp1, jp2); this }

HorizontaRotationManeuverAI.jvm_transition_0 <- function(this) {
        rotationAnimationInterface <- this$rotationAnimationInterface
        angleIncrementInfo <- JR.send(JR.send(rotationAnimationInterface, "jm_getAngleInfoP_0"), "jm_getAngleIncrementInfo_0")
        rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        JR.send(rotationAnimationInterfaceCompositeInterface, "jm_setFrame_1", JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0"))
        allbinaryLayer <- JR.send(this, "jm_getOwnerLayerInterface_0")
        JR.send(allbinaryLayer, "jm_setPosition_3", JR.send(allbinaryLayer, "jm_getXP_0"), 1, JR.send(allbinaryLayer, "jm_getZP_0"))
}
JR.defineMethod(HorizontaRotationManeuverAI.jclass, "jm_transition_0", HorizontaRotationManeuverAI.jvm_transition_0)

HorizontaRotationManeuverAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        rotationAnimationInterface <- (this$rotationAnimationInterface)
        angleIncrementInfo <- JR.send(JR.send(rotationAnimationInterface, "jm_getAngleInfoP_0"), "jm_getAngleIncrementInfo_0")
        frame <- JR.send(this$rotationAnimationInterface, "jm_getFrame_0")
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getXP_0") - JR.send(ownerLayerInterface, "jm_getWidth_0")) <= 0 && frame == JR.send(JR.get(angleIncrementInfo, "LEFT_FRAME"), "jm_intValue_0")) {
            JR.send(this, "jm_reverse_0")
            JR.send(this, "jm_drop_0")
        }
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getX2_0") + JR.send(ownerLayerInterface, "jm_getWidth_0")) > JR.send(displayInfo, "jm_getLastWidth_0") && frame == JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0")) {
            JR.send(this, "jm_reverse_0")
            JR.send(this, "jm_accelerate_0")
            JR.send(this, "jm_drop_0")
        }
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        if (JR.irem(index, this$currentSpeedDivisor) == 0 && JR.irem(index, 2) == 0) {
            JR.sendSuper(HorizontaRotationManeuverAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_UP())
            JR.send(this$velocityInterface, "jm_limitMaxXYVelocity_1", JR.idiv(JR.send(this$velocityInterface, "jm_getMaxForwardVelocity_0"), this$currentSpeedDivisor))
        }
        JR.send(this$circularIndexUtil, "jm_next_0")
        if (frame == JR.send(JR.get(angleIncrementInfo, "LEFT_FRAME"), "jm_intValue_0")) {
            JR.sendSuper(HorizontaRotationManeuverAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM0())
        } else if (frame == JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0")) {
            JR.sendSuper(HorizontaRotationManeuverAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_POUND())
        }
}
JR.defineMethod(HorizontaRotationManeuverAI.jclass, "jm_processAI_1", HorizontaRotationManeuverAI.jvm_processAI_1)

HorizontaRotationManeuverAI.jvm_reverse_0 <- function(this) {
        rotationAnimationInterface <- this$rotationAnimationInterface
        angleIncrementInfo <- JR.send(JR.send(rotationAnimationInterface, "jm_getAngleInfoP_0"), "jm_getAngleIncrementInfo_0")
        frame <- JR.send(this$rotationAnimationInterface, "jm_getFrame_0")
        if (frame == JR.send(JR.get(angleIncrementInfo, "LEFT_FRAME"), "jm_intValue_0")) {
            rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
            JR.send(rotationAnimationInterfaceCompositeInterface, "jm_setFrame_1", JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0"))
            JR.send(this$baseVelocityInterface, "jm_zero_0")
        } else if (frame == JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0")) {
            rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
            JR.send(rotationAnimationInterfaceCompositeInterface, "jm_setFrame_1", JR.send(JR.get(angleIncrementInfo, "LEFT_FRAME"), "jm_intValue_0"))
            JR.send(this$baseVelocityInterface, "jm_zero_0")
        }
}
JR.defineMethod(HorizontaRotationManeuverAI.jclass, "jm_reverse_0", HorizontaRotationManeuverAI.jvm_reverse_0)

HorizontaRotationManeuverAI.jvm_accelerate_0 <- function(this) {
        if (this$currentSpeedDivisor > 1) {
            this$currentSpeedDivisor <- JR.i32(this$currentSpeedDivisor - 1)
        }
}
JR.defineMethod(HorizontaRotationManeuverAI.jclass, "jm_accelerate_0", HorizontaRotationManeuverAI.jvm_accelerate_0)

HorizontaRotationManeuverAI.jvm_drop_0 <- function(this) {
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getY2_0") + JR.send(ownerLayerInterface, "jm_getHeight_0")) > JR.send(displayInfo, "jm_getLastHeight_0")) {
            y <- 0
        } else {
            y <- JR.i32(y + (JR.i32(JR.send(ownerLayerInterface, "jm_getHeight_0") + 1)))
        }
        JR.send(ownerLayerInterface, "jm_setPosition_3", JR.send(ownerLayerInterface, "jm_getXP_0"), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
}
JR.defineMethod(HorizontaRotationManeuverAI.jclass, "jm_drop_0", HorizontaRotationManeuverAI.jvm_drop_0)

HorizontaRotationManeuverAI.jvm_getId_0 <- function(this) {
        return(ArtificialIntelligence.jstatic_AI_ID())
}
JR.defineMethod(HorizontaRotationManeuverAI.jclass, "jm_getId_0", HorizontaRotationManeuverAI.jvm_getId_0)



