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

NoBasicConstantVelocityMovement.jclass <- JR.newClass("NoBasicConstantVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(), FALSE)
NoBasicConstantVelocityMovement.jclinitDone <- FALSE
NoBasicConstantVelocityMovement.jclinit <- function() {
    if (!NoBasicConstantVelocityMovement.jclinitDone) {
        NoBasicConstantVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoBasicConstantVelocityMovement.jfields <- function(this) {
    invisible(NULL)
}

NoBasicConstantVelocityMovement.jinit_0 <- function(this) {
        BasicConstantVelocityMovement.jinit_2(this, BasicDecimal.jstatic_ZERO_BIGDECIMAL(), BasicVelocityProperties.jnew_0())
        NoBasicConstantVelocityMovement.jfields(this)
    invisible(this)
}
NoBasicConstantVelocityMovement.jnew_0 <- function() { this <- JR.newObject(NoBasicConstantVelocityMovement.jclass); NoBasicConstantVelocityMovement.jinit_0(this); this }

NoBasicConstantVelocityMovement.jvm_process_1 <- function(this, layer) {
}
JR.defineMethod(NoBasicConstantVelocityMovement.jclass, "jm_process_1", NoBasicConstantVelocityMovement.jvm_process_1)



