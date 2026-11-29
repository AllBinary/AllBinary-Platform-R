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

LurchRotationAI.jclass <- JR.newClass("LurchRotationAI", function() LurchAI.jclass, function() list(),
    list(rotationAnimationInterface = NULL), FALSE)
LurchRotationAI.jclinitDone <- FALSE
LurchRotationAI.jclinit <- function() {
    if (!LurchRotationAI.jclinitDone) {
        LurchRotationAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LurchRotationAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LurchRotationAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        LurchAI.jinit_2(this, ownerLayerInterface, gameInput)
        LurchRotationAI.jfields(this)
        rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        this$rotationAnimationInterface <- JR.send(rotationAnimationInterfaceCompositeInterface, "jm_getRotationAnimationInterface_0")
        JR.send(this, "jm_update_0")
    invisible(this)
}
LurchRotationAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LurchRotationAI.jclass); LurchRotationAI.jinit_2(this, jp1, jp2); this }

LurchRotationAI.jvm_reverse_0 <- function(this) {
        JR.sendSuper(LurchRotationAI.jclass, this, "jm_reverse_0")
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LurchRotationAI.jclass, "jm_reverse_0", LurchRotationAI.jvm_reverse_0)

LurchRotationAI.jvm_update_0 <- function(this) {
        if (JR.same(this$currentRelativeAngle, 0)) {
            rotationAnimationInterface <- this$rotationAnimationInterface
            angleIncrementInfo <- JR.send(JR.send(rotationAnimationInterface, "jm_getAngleInfoP_0"), "jm_getAngleIncrementInfo_0")
            rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
            JR.send(rotationAnimationInterfaceCompositeInterface, "jm_setFrame_1", JR.send(JR.get(angleIncrementInfo, "RIGHT_FRAME"), "jm_intValue_0"))
        } else if (JR.same(this$currentRelativeAngle, 180)) {
            rotationAnimationInterface <- this$rotationAnimationInterface
            angleIncrementInfo <- JR.send(JR.send(rotationAnimationInterface, "jm_getAngleInfoP_0"), "jm_getAngleIncrementInfo_0")
            rotationAnimationInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
            JR.send(rotationAnimationInterfaceCompositeInterface, "jm_setFrame_1", JR.send(JR.get(angleIncrementInfo, "LEFT_FRAME"), "jm_intValue_0"))
        }
}
JR.defineMethod(LurchRotationAI.jclass, "jm_update_0", LurchRotationAI.jvm_update_0)



