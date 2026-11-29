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
# package org.allbinary.game.physics.velocity

DragVelocityBehavior.jclass <- JR.newClass("DragVelocityBehavior", function() VelocityBehaviorBase.jclass, function() list(),
    list(), FALSE)
DragVelocityBehavior.jcell_instance <- NULL
DragVelocityBehavior.jclinitDone <- FALSE
DragVelocityBehavior.jclinit <- function() {
    if (!DragVelocityBehavior.jclinitDone) {
        DragVelocityBehavior.jclinitDone <<- TRUE
        DragVelocityBehavior.jcell_instance <<- DragVelocityBehavior.jnew_0()
    }
    invisible(NULL)
}
DragVelocityBehavior.jstatic_instance <- function() { DragVelocityBehavior.jclinit(); DragVelocityBehavior.jcell_instance }
DragVelocityBehavior.jsetstatic_instance <- function(jvalue) { DragVelocityBehavior.jclinit(); DragVelocityBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

DragVelocityBehavior.jfields <- function(this) {
    invisible(NULL)
}
DragVelocityBehavior.jinit_0 <- function(this) {
    VelocityBehaviorBase.jinit_0(this)
    DragVelocityBehavior.jfields(this)
    invisible(this)
}
DragVelocityBehavior.jnew_0 <- function() { this <- JR.newObject(DragVelocityBehavior.jclass); DragVelocityBehavior.jinit_0(this); this }

DragVelocityBehavior.jvm_reduce_3 <- function(this, velocityProperties, nominator, denominator) {
        if (JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getUnscaled_0") != 0) {
            basicDecimal <- JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0")
            JR.send(basicDecimal, "jm_multiplyint_1", nominator)
            JR.send(basicDecimal, "jm_divideint_1", denominator)
        }
        if (JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0") != 0) {
            basicDecimal <- JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0")
            JR.send(basicDecimal, "jm_multiplyint_1", nominator)
            JR.send(basicDecimal, "jm_divideint_1", denominator)
        }
}
JR.defineMethod(DragVelocityBehavior.jclass, "jm_reduce_3", DragVelocityBehavior.jvm_reduce_3)

DragVelocityBehavior.jvm_reduceX_3 <- function(this, velocityProperties, nominator, denominator) {
        basicDecimal <- JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0")
        if (JR.send(basicDecimal, "jm_getUnscaled_0") != 0) {
            JR.send(basicDecimal, "jm_multiplyint_1", nominator)
            JR.send(basicDecimal, "jm_divideint_1", denominator)
        }
}
JR.defineMethod(DragVelocityBehavior.jclass, "jm_reduceX_3", DragVelocityBehavior.jvm_reduceX_3)

DragVelocityBehavior.jvm_reduceY_3 <- function(this, velocityProperties, nominator, denominator) {
        if (JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0") != 0) {
            basicDecimal <- JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0")
            JR.send(basicDecimal, "jm_multiplyint_1", nominator)
            JR.send(basicDecimal, "jm_divideint_1", denominator)
        }
}
JR.defineMethod(DragVelocityBehavior.jclass, "jm_reduceY_3", DragVelocityBehavior.jvm_reduceY_3)



