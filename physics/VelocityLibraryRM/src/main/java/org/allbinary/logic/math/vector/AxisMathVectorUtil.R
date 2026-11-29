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
# package org.allbinary.logic.math.vector

AxisMathVectorUtil.jclass <- JR.newClass("AxisMathVectorUtil", function() JObject.jclass, function() list(),
    list(noDecimalTrigTable = NULL), FALSE)
AxisMathVectorUtil.jcell_instance <- NULL
AxisMathVectorUtil.jclinitDone <- FALSE
AxisMathVectorUtil.jclinit <- function() {
    if (!AxisMathVectorUtil.jclinitDone) {
        AxisMathVectorUtil.jclinitDone <<- TRUE
        AxisMathVectorUtil.jcell_instance <<- AxisMathVectorUtil.jnew_0()
    }
    invisible(NULL)
}
AxisMathVectorUtil.jstatic_instance <- function() { AxisMathVectorUtil.jclinit(); AxisMathVectorUtil.jcell_instance }
AxisMathVectorUtil.jsetstatic_instance <- function(jvalue) { AxisMathVectorUtil.jclinit(); AxisMathVectorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AxisMathVectorUtil.jfields <- function(this) {
    this$noDecimalTrigTable <- NoDecimalTrigTable.jm_getInstance_0()
    invisible(NULL)
}
AxisMathVectorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AxisMathVectorUtil.jfields(this)
    invisible(this)
}
AxisMathVectorUtil.jnew_0 <- function() { this <- JR.newObject(AxisMathVectorUtil.jclass); AxisMathVectorUtil.jinit_0(this); this }

AxisMathVectorUtil.jm_getInstance_0 <- function() {
        return(AxisMathVectorUtil.jstatic_instance())
}

AxisMathVectorUtil.jvm_calculateX_2 <- function(this, magnitude, angle) {
        return(JR.ldiv(JR.i64(magnitude * JR.send(this$noDecimalTrigTable, "jm_cos_1", angle)), 10))
}
JR.defineMethod(AxisMathVectorUtil.jclass, "jm_calculateX_2", AxisMathVectorUtil.jvm_calculateX_2)

AxisMathVectorUtil.jvm_calculateY_2 <- function(this, magnitude, angle) {
        return(JR.ldiv(JR.i64(magnitude * JR.send(this$noDecimalTrigTable, "jm_sin_1", angle)), 10))
}
JR.defineMethod(AxisMathVectorUtil.jclass, "jm_calculateY_2", AxisMathVectorUtil.jvm_calculateY_2)

AxisMathVectorUtil.jvm_calculateZ_2 <- function(this, magnitude, otherAngle) {
        return(JR.ldiv(JR.i64(magnitude * JR.send(this$noDecimalTrigTable, "jm_sin_1", otherAngle)), 10))
}
JR.defineMethod(AxisMathVectorUtil.jclass, "jm_calculateZ_2", AxisMathVectorUtil.jvm_calculateZ_2)



