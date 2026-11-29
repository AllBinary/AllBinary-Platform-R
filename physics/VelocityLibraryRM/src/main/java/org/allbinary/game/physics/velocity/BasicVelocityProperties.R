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

BasicVelocityProperties.jclass <- JR.newClass("BasicVelocityProperties", function() JObject.jclass, function() list(BasicVelocityInterface.jclass),
    list(logUtil = NULL, velocityXBasicDecimal = NULL, velocityYBasicDecimal = NULL, velocityZBasicDecimal = NULL, axisMathVectorUtil = NULL, directionUtil = NULL), FALSE)
BasicVelocityProperties.jclinitDone <- FALSE
BasicVelocityProperties.jclinit <- function() {
    if (!BasicVelocityProperties.jclinitDone) {
        BasicVelocityProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicVelocityProperties.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$axisMathVectorUtil <- AxisMathVectorUtil.jm_getInstance_0()
    this$directionUtil <- DirectionUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicVelocityProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicVelocityProperties.jfields(this)
        this$velocityXBasicDecimal <- BasicDecimal.jnew_1(0)
        this$velocityYBasicDecimal <- BasicDecimal.jnew_1(0)
        this$velocityZBasicDecimal <- BasicDecimal.jnew_1(0)
    invisible(this)
}
BasicVelocityProperties.jnew_0 <- function() { this <- JR.newObject(BasicVelocityProperties.jclass); BasicVelocityProperties.jinit_0(this); this }

BasicVelocityProperties.jvm_zero_0 <- function(this) {
        JR.send(this$velocityXBasicDecimal, "jm_setint_1", 0)
        JR.send(this$velocityYBasicDecimal, "jm_setint_1", 0)
        JR.send(this$velocityZBasicDecimal, "jm_setint_1", 0)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_zero_0", BasicVelocityProperties.jvm_zero_0)

BasicVelocityProperties.jvm_getVelocityXBasicDecimalP_0 <- function(this) {
        return(this$velocityXBasicDecimal)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_getVelocityXBasicDecimalP_0", BasicVelocityProperties.jvm_getVelocityXBasicDecimalP_0)

BasicVelocityProperties.jvm_getVelocityYBasicDecimalP_0 <- function(this) {
        return(this$velocityYBasicDecimal)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_getVelocityYBasicDecimalP_0", BasicVelocityProperties.jvm_getVelocityYBasicDecimalP_0)

BasicVelocityProperties.jvm_getVelocityZBasicDecimalP_0 <- function(this) {
        return(this$velocityZBasicDecimal)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_getVelocityZBasicDecimalP_0", BasicVelocityProperties.jvm_getVelocityZBasicDecimalP_0)

BasicVelocityProperties.jvm_setVelocityWithBigDecimalAndDirection_3 <- function(this, magnitudeBasicDecimal, direction, otherDirection) {
        angle <- JR.send(this$directionUtil, "jm_getAngle_1", direction)
        otherAngle <- JR.send(this$directionUtil, "jm_getAngle_1", otherDirection)
        JR.send(this, "jm_setVelocityWithBigDecimal_3", magnitudeBasicDecimal, angle, otherAngle)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_setVelocityWithBigDecimalAndDirection_3", BasicVelocityProperties.jvm_setVelocityWithBigDecimalAndDirection_3)

BasicVelocityProperties.jvm_setVelocityWithDirection_3 <- function(this, magnitude, direction, otherDirection) {
        angle <- JR.send(this$directionUtil, "jm_getAngle_1", direction)
        otherAngle <- JR.send(this$directionUtil, "jm_getAngle_1", otherDirection)
        JR.send(this, "jm_setVelocity_3", magnitude, angle, otherAngle)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_setVelocityWithDirection_3", BasicVelocityProperties.jvm_setVelocityWithDirection_3)

BasicVelocityProperties.jvm_addVelocityWithBigDecimalAndDirection_3 <- function(this, magnitudeBasicDecimal, direction, otherDirection) {
        angle <- JR.send(this$directionUtil, "jm_getAngle_1", direction)
        otherAngle <- JR.send(this$directionUtil, "jm_getAngle_1", otherDirection)
        JR.send(this, "jm_addVelocityWithBigDecimal_3", magnitudeBasicDecimal, angle, otherAngle)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_addVelocityWithBigDecimalAndDirection_3", BasicVelocityProperties.jvm_addVelocityWithBigDecimalAndDirection_3)

BasicVelocityProperties.jvm_addVelocityWithDirection_3 <- function(this, magnitude, direction, otherDirection) {
        angle <- JR.send(this$directionUtil, "jm_getAngle_1", direction)
        otherAngle <- JR.send(this$directionUtil, "jm_getAngle_1", otherDirection)
        JR.send(this, "jm_addVelocity_3", magnitude, angle, otherAngle)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_addVelocityWithDirection_3", BasicVelocityProperties.jvm_addVelocityWithDirection_3)

BasicVelocityProperties.jvm_setVelocityWithBigDecimal_3 <- function(this, magnitudeBasicDecimal, angle, otherAngle) {
        magnitude <- JR.send(magnitudeBasicDecimal, "jm_getUnscaled_0")
        JR.send(this, "jm_setVelocity_3", magnitude, angle, otherAngle)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_setVelocityWithBigDecimal_3", BasicVelocityProperties.jvm_setVelocityWithBigDecimal_3)

BasicVelocityProperties.jvm_addVelocityWithBigDecimal_3 <- function(this, magnitudeBasicDecimal, angle, otherAngle) {
        magnitude <- JR.send(magnitudeBasicDecimal, "jm_getUnscaled_0")
        JR.send(this, "jm_addVelocity_3", magnitude, angle, otherAngle)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_addVelocityWithBigDecimal_3", BasicVelocityProperties.jvm_addVelocityWithBigDecimal_3)

BasicVelocityProperties.jvm_setVelocity_3 <- function(this, magnitude, angle, otherAngle) {
        JR.send(this, "jm_setVelocityi_3", magnitude, JR.send(angle, "jm_getValue_0"), JR.send(otherAngle, "jm_getValue_0"))
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_setVelocity_3", BasicVelocityProperties.jvm_setVelocity_3)

BasicVelocityProperties.jvm_addVelocity_3 <- function(this, magnitude, angle, otherAngle) {
        JR.send(this, "jm_addVelocityi_3", magnitude, JR.send(angle, "jm_getValue_0"), JR.send(otherAngle, "jm_getValue_0"))
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_addVelocity_3", BasicVelocityProperties.jvm_addVelocity_3)

BasicVelocityProperties.jvm_setVelocityi_3 <- function(this, magnitude, angle, otherAngle) {
        xVector <- (JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateX_2", magnitude, angle), JR.send(this$velocityXBasicDecimal, "jm_getScaledFactorValue_0")))
        yVector <- (JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateY_2", magnitude, angle), JR.send(this$velocityYBasicDecimal, "jm_getScaledFactorValue_0")))
        zVector <- (JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateZ_2", magnitude, otherAngle), JR.send(this$velocityZBasicDecimal, "jm_getScaledFactorValue_0")))
        JR.send(this$velocityXBasicDecimal, "jm_setlong_1", xVector)
        JR.send(this$velocityYBasicDecimal, "jm_setlong_1", yVector)
        JR.send(this$velocityZBasicDecimal, "jm_setlong_1", zVector)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_setVelocityi_3", BasicVelocityProperties.jvm_setVelocityi_3)

BasicVelocityProperties.jvm_addVelocityi_3 <- function(this, magnitude, angle, otherAngle) {
        xVector <- (JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateX_2", magnitude, angle), JR.send(this$velocityXBasicDecimal, "jm_getScaledFactorValue_0")))
        yVector <- (JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateY_2", magnitude, angle), JR.send(this$velocityYBasicDecimal, "jm_getScaledFactorValue_0")))
        zVector <- (JR.ldiv(JR.send(this$axisMathVectorUtil, "jm_calculateZ_2", magnitude, otherAngle), JR.send(this$velocityZBasicDecimal, "jm_getScaledFactorValue_0")))
        JR.send(this$velocityXBasicDecimal, "jm_addlong_1", xVector)
        JR.send(this$velocityYBasicDecimal, "jm_addlong_1", yVector)
        JR.send(this$velocityZBasicDecimal, "jm_addlong_1", zVector)
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_addVelocityi_3", BasicVelocityProperties.jvm_addVelocityi_3)

BasicVelocityProperties.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        positionStrings <- PositionStrings.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", "Velocity ")
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "X_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$velocityXBasicDecimal))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Y_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$velocityYBasicDecimal))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Z_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$velocityZBasicDecimal))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicVelocityProperties.jclass, "jm_toString_0", BasicVelocityProperties.jvm_toString_0)



