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

LurchAI.jclass <- JR.newClass("LurchAI", function() BasicAI.jclass, function() list(),
    list(currentRelativeAngle = 0, currentSpeed = 0), FALSE)
LurchAI.jclinitDone <- FALSE
LurchAI.jclinit <- function() {
    if (!LurchAI.jclinitDone) {
        LurchAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LurchAI.jfields <- function(this) {
    this$currentRelativeAngle <- 0
    invisible(NULL)
    invisible(NULL)
}

LurchAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        LurchAI.jfields(this)
    invisible(this)
}
LurchAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LurchAI.jclass); LurchAI.jinit_2(this, jp1, jp2); this }

LurchAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        if (this$currentSpeed == JR.i32(-1)) {
            this$currentSpeed <- 5
        } else {
            this$currentSpeed <- JR.i32(-1)
        }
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
            JR.sendSuper(LurchAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM0())
        } else if (this$currentRelativeAngle == 180) {
            JR.sendSuper(LurchAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_POUND())
        }
}
JR.defineMethod(LurchAI.jclass, "jm_processAI_1", LurchAI.jvm_processAI_1)

LurchAI.jvm_reverse_0 <- function(this) {
        if (this$currentRelativeAngle == 180) {
            this$currentRelativeAngle <- 0
        } else if (this$currentRelativeAngle == 0) {
            this$currentRelativeAngle <- 180
        }
}
JR.defineMethod(LurchAI.jclass, "jm_reverse_0", LurchAI.jvm_reverse_0)

LurchAI.jvm_accelerate_0 <- function(this) {
        if (this$currentSpeed < 20) {
            this$currentSpeed <- JR.i32(this$currentSpeed + 1)
        }
}
JR.defineMethod(LurchAI.jclass, "jm_accelerate_0", LurchAI.jvm_accelerate_0)

LurchAI.jvm_drop_0 <- function(this) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        if (JR.i32(JR.send(ownerLayerInterface, "jm_getY2_0") + JR.send(ownerLayerInterface, "jm_getHeight_0")) > JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastHeight_0")) {
            y <- 0
        } else {
            y <- JR.i32(y + (JR.i32(JR.send(ownerLayerInterface, "jm_getHeight_0") + 1)))
        }
        JR.send(ownerLayerInterface, "jm_setPosition_3", JR.send(ownerLayerInterface, "jm_getXP_0"), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
}
JR.defineMethod(LurchAI.jclass, "jm_drop_0", LurchAI.jvm_drop_0)



