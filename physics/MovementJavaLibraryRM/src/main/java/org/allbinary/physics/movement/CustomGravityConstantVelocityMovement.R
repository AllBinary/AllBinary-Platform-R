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

CustomGravityConstantVelocityMovement.jclass <- JR.newClass("CustomGravityConstantVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(customGravity = 0, gravityUtil = NULL), FALSE)
CustomGravityConstantVelocityMovement.jclinitDone <- FALSE
CustomGravityConstantVelocityMovement.jclinit <- function() {
    if (!CustomGravityConstantVelocityMovement.jclinitDone) {
        CustomGravityConstantVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomGravityConstantVelocityMovement.jfields <- function(this) {
    invisible(NULL)
    this$gravityUtil <- GravityUtil.jm_getInstance_0()
    invisible(NULL)
}

CustomGravityConstantVelocityMovement.jinit_2 <- function(this, speedBasicDecimal, customGravity) {
        BasicConstantVelocityMovement.jinit_2(this, speedBasicDecimal, VelocityProperties.jnew_2(JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0")), JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0"))))
        CustomGravityConstantVelocityMovement.jfields(this)
        this$customGravity <- customGravity
    invisible(this)
}
CustomGravityConstantVelocityMovement.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CustomGravityConstantVelocityMovement.jclass); CustomGravityConstantVelocityMovement.jinit_2(this, jp1, jp2); this }

CustomGravityConstantVelocityMovement.jvm_process_1 <- function(this, layer) {
        JR.sendSuper(CustomGravityConstantVelocityMovement.jclass, this, "jm_process_1", layer)
        JR.send(this$gravityUtil, "jm_process_2", JR.send(this, "jm_getVelocityProperties_0"), this$customGravity)
        velocityProperties <- JR.send(this, "jm_getVelocityProperties_0")
        JR.send(velocityProperties, "jm_limitMaxYForwardVelocity_0")
}
JR.defineMethod(CustomGravityConstantVelocityMovement.jclass, "jm_process_1", CustomGravityConstantVelocityMovement.jvm_process_1)



