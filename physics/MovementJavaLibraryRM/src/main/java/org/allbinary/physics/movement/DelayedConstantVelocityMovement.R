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

DelayedConstantVelocityMovement.jclass <- JR.newClass("DelayedConstantVelocityMovement", function() BasicConstantVelocityMovement.jclass, function() list(),
    list(timeDelayHelper = NULL), FALSE)
DelayedConstantVelocityMovement.jclinitDone <- FALSE
DelayedConstantVelocityMovement.jclinit <- function() {
    if (!DelayedConstantVelocityMovement.jclinitDone) {
        DelayedConstantVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DelayedConstantVelocityMovement.jfields <- function(this) {
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(60)
    invisible(NULL)
}

DelayedConstantVelocityMovement.jinit_2 <- function(this, basicDecimal, velocityProperties) {
        BasicConstantVelocityMovement.jinit_2(this, basicDecimal, velocityProperties)
        DelayedConstantVelocityMovement.jfields(this)
    invisible(this)
}
DelayedConstantVelocityMovement.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DelayedConstantVelocityMovement.jclass); DelayedConstantVelocityMovement.jinit_2(this, jp1, jp2); this }

DelayedConstantVelocityMovement.jvm_init_3 <- function(this, speedBasicDecimal, angle, otherAngle) {
}
JR.defineMethod(DelayedConstantVelocityMovement.jclass, "jm_init_3", DelayedConstantVelocityMovement.jvm_init_3)

DelayedConstantVelocityMovement.jvm_process_1 <- function(this, layer) {
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            JR.sendSuper(DelayedConstantVelocityMovement.jclass, this, "jm_process_1", layer)
        }
}
JR.defineMethod(DelayedConstantVelocityMovement.jclass, "jm_process_1", DelayedConstantVelocityMovement.jvm_process_1)



