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

NoZBasicConstantVelocityMovement.jclass <- JR.newClass("NoZBasicConstantVelocityMovement", function() Movement.jclass, function() list(VelocityInterfaceCompositeInterface.jclass),
    list(velocityProperties = NULL, speedBasicDecimal = NULL, axisMathVectorUtil = NULL), FALSE)
NoZBasicConstantVelocityMovement.jclinitDone <- FALSE
NoZBasicConstantVelocityMovement.jclinit <- function() {
    if (!NoZBasicConstantVelocityMovement.jclinitDone) {
        NoZBasicConstantVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoZBasicConstantVelocityMovement.jfields <- function(this) {
    invisible(NULL)
    this$speedBasicDecimal <- BasicDecimal.jstatic_ZERO_BIGDECIMAL()
    this$axisMathVectorUtil <- AxisMathVectorUtil.jm_getInstance_0()
    invisible(NULL)
}

NoZBasicConstantVelocityMovement.jinit_2 <- function(this, basicDecimal, velocityProperties) {
    Movement.jinit_0(this)
    NoZBasicConstantVelocityMovement.jfields(this)
        JR.send(this, "jm_setSpeedBasicDecimal_1", basicDecimal)
        this$velocityProperties <- velocityProperties
    invisible(this)
}
NoZBasicConstantVelocityMovement.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(NoZBasicConstantVelocityMovement.jclass); NoZBasicConstantVelocityMovement.jinit_2(this, jp1, jp2); this }

NoZBasicConstantVelocityMovement.jvm_init_3 <- function(this, speedBasicDecimal, angle, otherAngle) {
        this$speedBasicDecimal <- speedBasicDecimal
        angleFactory <- AngleFactory.jm_getInstance_0()
        JR.send(this$velocityProperties, "jm_setVelocityWithBigDecimal_3", speedBasicDecimal, JR.send(angleFactory, "jm_getAt_1", angle), JR.send(angleFactory, "jm_getAt_1", otherAngle))
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_init_3", NoZBasicConstantVelocityMovement.jvm_init_3)

NoZBasicConstantVelocityMovement.jvm_moveOutsideRadius_4 <- function(this, layer, radius, angle, otherAngle) {
        scaleFactorValue <- JR.send(this$speedBasicDecimal, "jm_getScaledFactorValue_0")
        xVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateX_2", radius, angle), scaleFactorValue)))
        yVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateY_2", radius, angle), scaleFactorValue)))
        JR.send(layer, "jm_moveDXYZ_3", xVector, yVector, 0)
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_moveOutsideRadius_4", NoZBasicConstantVelocityMovement.jvm_moveOutsideRadius_4)

NoZBasicConstantVelocityMovement.jvm_process_1 <- function(this, layer) {
        JR.send(layer, "jm_moveDXYZ_3", JR.send(JR.send(this$velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0"), JR.send(JR.send(this$velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getScaled_0"), 0)
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_process_1", NoZBasicConstantVelocityMovement.jvm_process_1)

NoZBasicConstantVelocityMovement.jvm_toString_0 <- function(this) {
        return(JR.toString(this$velocityProperties))
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_toString_0", NoZBasicConstantVelocityMovement.jvm_toString_0)

NoZBasicConstantVelocityMovement.jvm_stop_0 <- function(this) {
        JR.send(this$velocityProperties, "jm_zero_0")
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_stop_0", NoZBasicConstantVelocityMovement.jvm_stop_0)

NoZBasicConstantVelocityMovement.jvm_getVelocityProperties_0 <- function(this) {
        return(this$velocityProperties)
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_getVelocityProperties_0", NoZBasicConstantVelocityMovement.jvm_getVelocityProperties_0)

NoZBasicConstantVelocityMovement.jvm_setVelocityProperties_1 <- function(this, velocityProperties) {
        this$velocityProperties <- velocityProperties
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_setVelocityProperties_1", NoZBasicConstantVelocityMovement.jvm_setVelocityProperties_1)

NoZBasicConstantVelocityMovement.jvm_setSpeedBasicDecimal_1 <- function(this, speedBasicDecimal) {
        this$speedBasicDecimal <- speedBasicDecimal
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_setSpeedBasicDecimal_1", NoZBasicConstantVelocityMovement.jvm_setSpeedBasicDecimal_1)

NoZBasicConstantVelocityMovement.jvm_getSpeedBasicDecimal_0 <- function(this) {
        return(this$speedBasicDecimal)
}
JR.defineMethod(NoZBasicConstantVelocityMovement.jclass, "jm_getSpeedBasicDecimal_0", NoZBasicConstantVelocityMovement.jvm_getSpeedBasicDecimal_0)



