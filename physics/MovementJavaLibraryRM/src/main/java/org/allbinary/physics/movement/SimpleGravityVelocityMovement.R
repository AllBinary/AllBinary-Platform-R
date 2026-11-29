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

SimpleGravityVelocityMovement.jclass <- JR.newClass("SimpleGravityVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(gravityUtil = NULL), FALSE)
SimpleGravityVelocityMovement.jclinitDone <- FALSE
SimpleGravityVelocityMovement.jclinit <- function() {
    if (!SimpleGravityVelocityMovement.jclinitDone) {
        SimpleGravityVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleGravityVelocityMovement.jfields <- function(this) {
    this$gravityUtil <- GravityUtil.jm_getInstance_0()
    invisible(NULL)
}

SimpleGravityVelocityMovement.jinit_1 <- function(this, speedBasicDecimal) {
        BasicConstantVelocityMovement.jinit_2(this, speedBasicDecimal, VelocityProperties.jnew_2(JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0")), JR.i32(JR.send(speedBasicDecimal, "jm_getUnscaled_0"))))
        SimpleGravityVelocityMovement.jfields(this)
    invisible(this)
}
SimpleGravityVelocityMovement.jnew_1 <- function(jp1) { this <- JR.newObject(SimpleGravityVelocityMovement.jclass); SimpleGravityVelocityMovement.jinit_1(this, jp1); this }

SimpleGravityVelocityMovement.jvm_process_1 <- function(this, layer) {
        JR.send(this$gravityUtil, "jm_process_2", JR.send(this, "jm_getVelocityProperties_0"), JR.get(this$gravityUtil, "GAME_GRAVITY_VELOCITY"))
        JR.sendSuper(SimpleGravityVelocityMovement.jclass, this, "jm_process_1", layer)
}
JR.defineMethod(SimpleGravityVelocityMovement.jclass, "jm_process_1", SimpleGravityVelocityMovement.jvm_process_1)



