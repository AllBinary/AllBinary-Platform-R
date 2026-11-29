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
# package org.allbinary.game.ag.ai.tactical

HorizontalManeuverAI.jclass <- JR.newClass("HorizontalManeuverAI", function() BasicAI.jclass, function() list(),
    list(currentRelativeAngle = 0, currentSpeed = 0), FALSE)
HorizontalManeuverAI.jclinitDone <- FALSE
HorizontalManeuverAI.jclinit <- function() {
    if (!HorizontalManeuverAI.jclinitDone) {
        HorizontalManeuverAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontalManeuverAI.jfields <- function(this) {
    this$currentRelativeAngle <- 0
    invisible(NULL)
    invisible(NULL)
}

HorizontalManeuverAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        HorizontalManeuverAI.jfields(this)
        this$currentSpeed <- 5
    invisible(this)
}
HorizontalManeuverAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HorizontalManeuverAI.jclass); HorizontalManeuverAI.jinit_2(this, jp1, jp2); this }

HorizontalManeuverAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        x <- JR.send(ownerLayerInterface, "jm_getXP_0")
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getXP_0") - this$currentSpeed) <= 0) {
            JR.send(this, "jm_reverse_0")
            JR.send(this, "jm_drop_0")
        }
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getX2_0") + this$currentSpeed) > JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastWidth_0")) {
            JR.send(this, "jm_reverse_0")
            JR.send(this, "jm_accelerate_0")
            JR.send(this, "jm_drop_0")
        }
        if (this$currentRelativeAngle == 0) {
            x <- JR.i32(x + (this$currentSpeed))
        } else if (this$currentRelativeAngle == 180) {
            x <- JR.i32(x - (this$currentSpeed))
        }
        JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.send(ownerLayerInterface, "jm_getYP_0"), JR.send(ownerLayerInterface, "jm_getZP_0"))
        if (this$currentRelativeAngle == 0) {
            JR.sendSuper(HorizontalManeuverAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM0())
        } else if (this$currentRelativeAngle == 180) {
            JR.sendSuper(HorizontalManeuverAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_POUND())
        }
}
JR.defineMethod(HorizontalManeuverAI.jclass, "jm_processAI_1", HorizontalManeuverAI.jvm_processAI_1)

HorizontalManeuverAI.jvm_reverse_0 <- function(this) {
        if (this$currentRelativeAngle == 180) {
            this$currentRelativeAngle <- 0
        } else if (this$currentRelativeAngle == 0) {
            this$currentRelativeAngle <- 180
        }
}
JR.defineMethod(HorizontalManeuverAI.jclass, "jm_reverse_0", HorizontalManeuverAI.jvm_reverse_0)

HorizontalManeuverAI.jvm_accelerate_0 <- function(this) {
        if (this$currentSpeed < 20) {
            this$currentSpeed <- JR.i32(this$currentSpeed + 1)
        }
}
JR.defineMethod(HorizontalManeuverAI.jclass, "jm_accelerate_0", HorizontalManeuverAI.jvm_accelerate_0)

HorizontalManeuverAI.jvm_drop_0 <- function(this) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getY2_0") + JR.send(ownerLayerInterface, "jm_getHeight_0")) > JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastHeight_0")) {
            y <- 0
        } else {
            y <- JR.i32(y + (JR.i32(JR.send(ownerLayerInterface, "jm_getHeight_0") + 1)))
        }
        JR.send(ownerLayerInterface, "jm_setPosition_3", JR.send(ownerLayerInterface, "jm_getXP_0"), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
}
JR.defineMethod(HorizontalManeuverAI.jclass, "jm_drop_0", HorizontalManeuverAI.jvm_drop_0)



