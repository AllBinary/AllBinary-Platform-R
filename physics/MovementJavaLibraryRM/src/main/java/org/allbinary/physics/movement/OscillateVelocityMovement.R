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

OscillateVelocityMovement.jclass <- JR.newClass("OscillateVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(oscillateMin = 0, oscillateMax = 0, oscillate = 0, oscillatePositive = FALSE), FALSE)
OscillateVelocityMovement.jclinitDone <- FALSE
OscillateVelocityMovement.jclinit <- function() {
    if (!OscillateVelocityMovement.jclinitDone) {
        OscillateVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OscillateVelocityMovement.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OscillateVelocityMovement.jinit_3 <- function(this, speedBasicDecimal, oscillateMin, oscillateMax) {
        BasicConstantVelocityMovement.jinit_2(this, speedBasicDecimal, VelocityProperties.jnew_2(JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0")), JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0"))))
        OscillateVelocityMovement.jfields(this)
        this$oscillateMin <- oscillateMin
        this$oscillateMax <- oscillateMax
    invisible(this)
}
OscillateVelocityMovement.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OscillateVelocityMovement.jclass); OscillateVelocityMovement.jinit_3(this, jp1, jp2, jp3); this }

OscillateVelocityMovement.jvm_process_1 <- function(this, layer) {
        JR.sendSuper(OscillateVelocityMovement.jclass, this, "jm_process_1", layer)
        if (this$oscillate < this$oscillateMin) {
            this$oscillatePositive <- TRUE
        } else if (this$oscillate > this$oscillateMax) {
            this$oscillatePositive <- FALSE
        }
        if (this$oscillatePositive) {
            this$oscillate <- JR.i32(this$oscillate + 1)
            JR.send(JR.send(JR.send(this, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_addint_1", 2000)
        } else {
            this$oscillate <- JR.i32(this$oscillate - 1)
            JR.send(JR.send(JR.send(this, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_subtractint_1", 2000)
        }
}
JR.defineMethod(OscillateVelocityMovement.jclass, "jm_process_1", OscillateVelocityMovement.jvm_process_1)



