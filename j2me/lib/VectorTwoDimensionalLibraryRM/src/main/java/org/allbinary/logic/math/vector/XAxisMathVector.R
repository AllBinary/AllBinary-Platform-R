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

XAxisMathVector.jclass <- JR.newClass("XAxisMathVector", function() MathVector.jclass, function() list(),
    list(), FALSE)
XAxisMathVector.jclinitDone <- FALSE
XAxisMathVector.jclinit <- function() {
    if (!XAxisMathVector.jclinitDone) {
        XAxisMathVector.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XAxisMathVector.jfields <- function(this) {
    invisible(NULL)
}

XAxisMathVector.jinit_2 <- function(this, magnitudeBasicDecimal, direction) {
        MathVector.jinit_2(this, magnitudeBasicDecimal, direction)
        XAxisMathVector.jfields(this)
        JR.send(this, "jm_calculate_0")
    invisible(this)
}
XAxisMathVector.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(XAxisMathVector.jclass); XAxisMathVector.jinit_2(this, jp1, jp2); this }

XAxisMathVector.jvm_calculate_0 <- function(this) {
        result <- YAxisMathVectorUtil.jm_calculate_2(JR.send(JR.send(this, "jm_getMagnitude_0"), "jm_getUnscaled_0"), JR.send(this, "jm_getDirection_0"))
        this$resultBasicDecimal <- BasicDecimal.jnew_1(result)
}
JR.defineMethod(XAxisMathVector.jclass, "jm_calculate_0", XAxisMathVector.jvm_calculate_0)



