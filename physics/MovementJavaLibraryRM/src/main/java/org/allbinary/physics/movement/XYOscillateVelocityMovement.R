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
# package org.allbinary.physics.movement

XYOscillateVelocityMovement.jclass <- JR.newClass("XYOscillateVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(oscillateMin = 0, oscillateMax = 0, oscillate = 0, oscillatePositive = FALSE), FALSE)
XYOscillateVelocityMovement.jclinitDone <- FALSE
XYOscillateVelocityMovement.jclinit <- function() {
    if (!XYOscillateVelocityMovement.jclinitDone) {
        XYOscillateVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XYOscillateVelocityMovement.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

XYOscillateVelocityMovement.jinit_3 <- function(this, speedBasicDecimal, oscillateMin, oscillateMax) {
        BasicConstantVelocityMovement.jinit_2(this, speedBasicDecimal, VelocityProperties.jnew_2(JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0")), JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0"))))
        XYOscillateVelocityMovement.jfields(this)
        this$oscillateMin <- oscillateMin
        this$oscillateMax <- oscillateMax
    invisible(this)
}
XYOscillateVelocityMovement.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(XYOscillateVelocityMovement.jclass); XYOscillateVelocityMovement.jinit_3(this, jp1, jp2, jp3); this }

XYOscillateVelocityMovement.jvm_process_1 <- function(this, layer) {
        JR.sendSuper(XYOscillateVelocityMovement.jclass, this, "jm_process_1", layer)
        if (this$oscillate < this$oscillateMin) {
            this$oscillatePositive <- TRUE
            JR.send(JR.send(JR.send(this, "jm_getVelocityProperties_0"), "jm_getVelocityYBasicDecimalP_0"), "jm_addint_1", 3000)
        } else if (this$oscillate > this$oscillateMax) {
            this$oscillatePositive <- FALSE
            JR.send(JR.send(JR.send(this, "jm_getVelocityProperties_0"), "jm_getVelocityYBasicDecimalP_0"), "jm_subtractint_1", 3000)
        }
        if (this$oscillatePositive) {
            this$oscillate <- JR.i32(this$oscillate + 1)
            JR.send(JR.send(JR.send(this, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_addint_1", 5000)
        } else {
            this$oscillate <- JR.i32(this$oscillate - 1)
            JR.send(JR.send(JR.send(this, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_subtractint_1", 5000)
        }
}
JR.defineMethod(XYOscillateVelocityMovement.jclass, "jm_process_1", XYOscillateVelocityMovement.jvm_process_1)



