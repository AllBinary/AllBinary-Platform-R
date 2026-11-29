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

ConstantVelocityNotifyViewChangeMovement.jclass <- JR.newClass("ConstantVelocityNotifyViewChangeMovement", function() Movement.jclass, function() list(),
    list(basicVelocityProperties = NULL, speedBasicDecimal = NULL, axisMathVectorUtil = NULL), FALSE)
ConstantVelocityNotifyViewChangeMovement.jclinitDone <- FALSE
ConstantVelocityNotifyViewChangeMovement.jclinit <- function() {
    if (!ConstantVelocityNotifyViewChangeMovement.jclinitDone) {
        ConstantVelocityNotifyViewChangeMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ConstantVelocityNotifyViewChangeMovement.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$axisMathVectorUtil <- AxisMathVectorUtil.jm_getInstance_0()
    invisible(NULL)
}

ConstantVelocityNotifyViewChangeMovement.jinit_0 <- function(this) {
    Movement.jinit_0(this)
    ConstantVelocityNotifyViewChangeMovement.jfields(this)
        this$speedBasicDecimal <- BasicDecimal.jstatic_ZERO_BIGDECIMAL()
        this$basicVelocityProperties <- BasicVelocityProperties.jnew_0()
    invisible(this)
}
ConstantVelocityNotifyViewChangeMovement.jnew_0 <- function() { this <- JR.newObject(ConstantVelocityNotifyViewChangeMovement.jclass); ConstantVelocityNotifyViewChangeMovement.jinit_0(this); this }

ConstantVelocityNotifyViewChangeMovement.jvm_init_3 <- function(this, speedBasicDecimal, angle, otherAngle) {
        this$speedBasicDecimal <- speedBasicDecimal
        angleFactory <- AngleFactory.jm_getInstance_0()
        JR.send(this$basicVelocityProperties, "jm_setVelocityWithBigDecimal_3", speedBasicDecimal, JR.send(angleFactory, "jm_getAt_1", angle), JR.send(angleFactory, "jm_getAt_1", otherAngle))
}
JR.defineMethod(ConstantVelocityNotifyViewChangeMovement.jclass, "jm_init_3", ConstantVelocityNotifyViewChangeMovement.jvm_init_3)

ConstantVelocityNotifyViewChangeMovement.jvm_moveOutsideRadius_4 <- function(this, layer, radius, angle, otherAngle) {
        scaleFactorValue <- JR.send(this$speedBasicDecimal, "jm_getScaledFactorValue_0")
        xVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateX_2", radius, angle), scaleFactorValue)))
        yVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateY_2", radius, angle), scaleFactorValue)))
        zVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateZ_2", radius, otherAngle), scaleFactorValue)))
        JR.send(layer, "jm_moveDXYZ_3", xVector, yVector, zVector)
}
JR.defineMethod(ConstantVelocityNotifyViewChangeMovement.jclass, "jm_moveOutsideRadius_4", ConstantVelocityNotifyViewChangeMovement.jvm_moveOutsideRadius_4)

ConstantVelocityNotifyViewChangeMovement.jvm_process_1 <- function(this, layer) {
        x <- JR.send(JR.send(this$basicVelocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0")
        y <- JR.send(JR.send(this$basicVelocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getScaled_0")
        z <- JR.send(JR.send(this$basicVelocityProperties, "jm_getVelocityZBasicDecimalP_0"), "jm_getScaled_0")
        JR.send(layer, "jm_moveDXYZ_3", x, y, z)
        if (x != 0 || y != 0 || z != 0) {
            JR.send(layer, "jm_onViewPositionChangeEvent_0")
        }
}
JR.defineMethod(ConstantVelocityNotifyViewChangeMovement.jclass, "jm_process_1", ConstantVelocityNotifyViewChangeMovement.jvm_process_1)

ConstantVelocityNotifyViewChangeMovement.jvm_stop_0 <- function(this) {
        JR.send(this$basicVelocityProperties, "jm_zero_0")
}
JR.defineMethod(ConstantVelocityNotifyViewChangeMovement.jclass, "jm_stop_0", ConstantVelocityNotifyViewChangeMovement.jvm_stop_0)



