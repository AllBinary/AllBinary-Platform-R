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

BasicConstantVelocityMovement.jclass <- JR.newClass("BasicConstantVelocityMovement", function() Movement.jclass, function() list(VelocityInterfaceCompositeInterface.jclass),
    list(velocityProperties = NULL, speedBasicDecimal = NULL, axisMathVectorUtil = NULL), FALSE)
BasicConstantVelocityMovement.jclinitDone <- FALSE
BasicConstantVelocityMovement.jclinit <- function() {
    if (!BasicConstantVelocityMovement.jclinitDone) {
        BasicConstantVelocityMovement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicConstantVelocityMovement.jfields <- function(this) {
    invisible(NULL)
    this$speedBasicDecimal <- BasicDecimal.jstatic_ZERO_BIGDECIMAL()
    this$axisMathVectorUtil <- AxisMathVectorUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicConstantVelocityMovement.jinit_2 <- function(this, basicDecimal, velocityProperties) {
    Movement.jinit_0(this)
    BasicConstantVelocityMovement.jfields(this)
        JR.send(this, "jm_setSpeedBasicDecimal_1", basicDecimal)
        this$velocityProperties <- velocityProperties
    invisible(this)
}
BasicConstantVelocityMovement.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicConstantVelocityMovement.jclass); BasicConstantVelocityMovement.jinit_2(this, jp1, jp2); this }

BasicConstantVelocityMovement.jvm_init_3 <- function(this, speedBasicDecimal, angle, otherAngle) {
        this$speedBasicDecimal <- speedBasicDecimal
        angleFactory <- AngleFactory.jm_getInstance_0()
        JR.send(this$velocityProperties, "jm_setVelocityWithBigDecimal_3", speedBasicDecimal, JR.send(angleFactory, "jm_getAt_1", angle), JR.send(angleFactory, "jm_getAt_1", otherAngle))
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_init_3", BasicConstantVelocityMovement.jvm_init_3)

BasicConstantVelocityMovement.jvm_moveOutsideRadius_4 <- function(this, layer, radius, angle, otherAngle) {
        scaleFactorValue <- JR.send(this$speedBasicDecimal, "jm_getScaledFactorValue_0")
        xVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateX_2", radius, angle), scaleFactorValue)))
        yVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateY_2", radius, angle), scaleFactorValue)))
        zVector <- JR.i32((JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateZ_2", radius, otherAngle), scaleFactorValue)))
        JR.send(layer, "jm_moveDXYZ_3", xVector, yVector, zVector)
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_moveOutsideRadius_4", BasicConstantVelocityMovement.jvm_moveOutsideRadius_4)

BasicConstantVelocityMovement.jvm_process_1 <- function(this, layer) {
        JR.send(layer, "jm_moveDXYZ_3", JR.send(JR.send(this$velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0"), JR.send(JR.send(this$velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getScaled_0"), JR.send(JR.send(this$velocityProperties, "jm_getVelocityZBasicDecimalP_0"), "jm_getScaled_0"))
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_process_1", BasicConstantVelocityMovement.jvm_process_1)

BasicConstantVelocityMovement.jvm_toString_0 <- function(this) {
        return(JR.toString(this$velocityProperties))
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_toString_0", BasicConstantVelocityMovement.jvm_toString_0)

BasicConstantVelocityMovement.jvm_stop_0 <- function(this) {
        JR.send(this$velocityProperties, "jm_zero_0")
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_stop_0", BasicConstantVelocityMovement.jvm_stop_0)

BasicConstantVelocityMovement.jvm_getVelocityProperties_0 <- function(this) {
        return(this$velocityProperties)
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_getVelocityProperties_0", BasicConstantVelocityMovement.jvm_getVelocityProperties_0)

BasicConstantVelocityMovement.jvm_setVelocityProperties_1 <- function(this, velocityProperties) {
        this$velocityProperties <- velocityProperties
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_setVelocityProperties_1", BasicConstantVelocityMovement.jvm_setVelocityProperties_1)

BasicConstantVelocityMovement.jvm_setSpeedBasicDecimal_1 <- function(this, speedBasicDecimal) {
        this$speedBasicDecimal <- speedBasicDecimal
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_setSpeedBasicDecimal_1", BasicConstantVelocityMovement.jvm_setSpeedBasicDecimal_1)

BasicConstantVelocityMovement.jvm_getSpeedBasicDecimal_0 <- function(this) {
        return(this$speedBasicDecimal)
}
JR.defineMethod(BasicConstantVelocityMovement.jclass, "jm_getSpeedBasicDecimal_0", BasicConstantVelocityMovement.jvm_getSpeedBasicDecimal_0)



