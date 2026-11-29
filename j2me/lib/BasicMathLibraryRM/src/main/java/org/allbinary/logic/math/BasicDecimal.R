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
# package org.allbinary.logic.math

BasicDecimal.jclass <- JR.newClass("BasicDecimal", function() JObject.jclass, function() list(),
    list(units = 0, scaled = 0, factor = 0, factorValue = 0), FALSE)
BasicDecimal.jcell_ZERO_BIGDECIMAL <- NULL
BasicDecimal.jclinitDone <- FALSE
BasicDecimal.jclinit <- function() {
    if (!BasicDecimal.jclinitDone) {
        BasicDecimal.jclinitDone <<- TRUE
        BasicDecimal.jcell_ZERO_BIGDECIMAL <<- BasicDecimal.jnew_1(0)
    }
    invisible(NULL)
}
BasicDecimal.jstatic_ZERO_BIGDECIMAL <- function() { BasicDecimal.jclinit(); BasicDecimal.jcell_ZERO_BIGDECIMAL }
BasicDecimal.jsetstatic_ZERO_BIGDECIMAL <- function(jvalue) { BasicDecimal.jclinit(); BasicDecimal.jcell_ZERO_BIGDECIMAL <<- jvalue; invisible(jvalue) }

BasicDecimal.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$factor <- JR.get(ScaleFactorFactory.jm_getInstance_0(), "DEFAULT_SCALE_FACTOR")
    this$factorValue <- JR.get(ScaleFactorFactory.jm_getInstance_0(), "DEFAULT_SCALE_VALUE")
    invisible(NULL)
}

BasicDecimal.jinit_1 <- function(this, units) {
    JObject.jinit_0(this)
    BasicDecimal.jfields(this)
        this$units <- units
        JR.send(this, "jm_updateScaled_0")
    invisible(this)
}
BasicDecimal.jnew_1 <- function(jp1) { this <- JR.newObject(BasicDecimal.jclass); BasicDecimal.jinit_1(this, jp1); this }

BasicDecimal.jm_createBigDecimal_1 <- function(bigDecimal) {
        return(BasicDecimal.jnew_1(JR.send(bigDecimal, "jm_getUnscaled_0")))
}

BasicDecimal.jvm_setint_1 <- function(this, value) {
        this$units <- value
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_setint_1", BasicDecimal.jvm_setint_1)

BasicDecimal.jvm_setlong_1 <- function(this, value) {
        this$units <- value
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_setlong_1", BasicDecimal.jvm_setlong_1)

BasicDecimal.jvm_set_1 <- function(this, bigDecimal) {
        this$units <- JR.send(bigDecimal, "jm_getUnscaled_0")
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_set_1", BasicDecimal.jvm_set_1)

BasicDecimal.jvm_addint_1 <- function(this, value) {
        this$units <- JR.i64(this$units + value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_addint_1", BasicDecimal.jvm_addint_1)

BasicDecimal.jvm_addlong_1 <- function(this, value) {
        this$units <- JR.i64(this$units + value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_addlong_1", BasicDecimal.jvm_addlong_1)

BasicDecimal.jvm_add_1 <- function(this, bigDecimal) {
        this$units <- JR.i64(this$units + JR.send(bigDecimal, "jm_getUnscaled_0"))
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_add_1", BasicDecimal.jvm_add_1)

BasicDecimal.jvm_subtractint_1 <- function(this, value) {
        this$units <- JR.i64(this$units - value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_subtractint_1", BasicDecimal.jvm_subtractint_1)

BasicDecimal.jvm_subtractlong_1 <- function(this, value) {
        this$units <- JR.i64(this$units - value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_subtractlong_1", BasicDecimal.jvm_subtractlong_1)

BasicDecimal.jvm_subtract_1 <- function(this, bigDecimal) {
        this$units <- JR.i64(this$units - JR.send(bigDecimal, "jm_getUnscaled_0"))
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_subtract_1", BasicDecimal.jvm_subtract_1)

BasicDecimal.jvm_multiplyint_1 <- function(this, value) {
        this$units <- JR.i64(this$units * value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_multiplyint_1", BasicDecimal.jvm_multiplyint_1)

BasicDecimal.jvm_multiplylong_1 <- function(this, value) {
        this$units <- JR.i64(this$units * value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_multiplylong_1", BasicDecimal.jvm_multiplylong_1)

BasicDecimal.jvm_multiply_1 <- function(this, bigDecimal) {
        this$units <- JR.i64(this$units * JR.send(bigDecimal, "jm_getUnscaled_0"))
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_multiply_1", BasicDecimal.jvm_multiply_1)

BasicDecimal.jvm_divideint_1 <- function(this, value) {
        this$units <- JR.ldiv(this$units, value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_divideint_1", BasicDecimal.jvm_divideint_1)

BasicDecimal.jvm_dividelong_1 <- function(this, value) {
        this$units <- JR.ldiv(this$units, value)
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_dividelong_1", BasicDecimal.jvm_dividelong_1)

BasicDecimal.jvm_divide_1 <- function(this, bigDecimal) {
        this$units <- JR.ldiv(this$units, JR.send(bigDecimal, "jm_getUnscaled_0"))
        JR.send(this, "jm_updateScaled_0")
}
JR.defineMethod(BasicDecimal.jclass, "jm_divide_1", BasicDecimal.jvm_divide_1)

BasicDecimal.jvm_getUnscaled_0 <- function(this) {
        return(this$units)
}
JR.defineMethod(BasicDecimal.jclass, "jm_getUnscaled_0", BasicDecimal.jvm_getUnscaled_0)

BasicDecimal.jvm_updateScaled_0 <- function(this) {
        this$scaled <- JR.i32((JR.ldiv(this$units, this$factorValue)))
}
JR.defineMethod(BasicDecimal.jclass, "jm_updateScaled_0", BasicDecimal.jvm_updateScaled_0)

BasicDecimal.jvm_getScaled_0 <- function(this) {
        return(this$scaled)
}
JR.defineMethod(BasicDecimal.jclass, "jm_getScaled_0", BasicDecimal.jvm_getScaled_0)

BasicDecimal.jvm_toString_0 <- function(this) {
        return(JR.str(this$units))
}
JR.defineMethod(BasicDecimal.jclass, "jm_toString_0", BasicDecimal.jvm_toString_0)

BasicDecimal.jvm_getScaledFactor_0 <- function(this) {
        return(this$factor)
}
JR.defineMethod(BasicDecimal.jclass, "jm_getScaledFactor_0", BasicDecimal.jvm_getScaledFactor_0)

BasicDecimal.jvm_getScaledFactorValue_0 <- function(this) {
        return(this$factorValue)
}
JR.defineMethod(BasicDecimal.jclass, "jm_getScaledFactorValue_0", BasicDecimal.jvm_getScaledFactorValue_0)



