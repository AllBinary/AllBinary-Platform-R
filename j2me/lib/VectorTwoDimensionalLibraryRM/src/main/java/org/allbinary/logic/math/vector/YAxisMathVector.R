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

YAxisMathVector.jclass <- JR.newClass("YAxisMathVector", function() MathVector.jclass, function() list(),
    list(), FALSE)
YAxisMathVector.jclinitDone <- FALSE
YAxisMathVector.jclinit <- function() {
    if (!YAxisMathVector.jclinitDone) {
        YAxisMathVector.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

YAxisMathVector.jfields <- function(this) {
    invisible(NULL)
}

YAxisMathVector.jinit_2 <- function(this, magnitudeBasicDecimal, direction) {
        MathVector.jinit_2(this, magnitudeBasicDecimal, direction)
        YAxisMathVector.jfields(this)
        JR.send(this, "jm_calculate_0")
    invisible(this)
}
YAxisMathVector.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(YAxisMathVector.jclass); YAxisMathVector.jinit_2(this, jp1, jp2); this }

YAxisMathVector.jvm_getResult_0 <- function(this) {
        return(this$resultBasicDecimal)
}
JR.defineMethod(YAxisMathVector.jclass, "jm_getResult_0", YAxisMathVector.jvm_getResult_0)

YAxisMathVector.jvm_calculate_0 <- function(this) {
        result <- YAxisMathVectorUtil.jm_calculate_2(JR.send(JR.send(this, "jm_getMagnitude_0"), "jm_getUnscaled_0"), JR.send(this, "jm_getDirection_0"))
        this$resultBasicDecimal <- BasicDecimal.jnew_1(result)
}
JR.defineMethod(YAxisMathVector.jclass, "jm_calculate_0", YAxisMathVector.jvm_calculate_0)



