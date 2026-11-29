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

MathVector.jclass <- JR.newClass("MathVector", function() JObject.jclass, function() list(MathVectorInterface.jclass),
    list(magnitudeBasicDecimal = NULL, direction = 0, resultBasicDecimal = NULL), FALSE)
MathVector.jclinitDone <- FALSE
MathVector.jclinit <- function() {
    if (!MathVector.jclinitDone) {
        MathVector.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MathVector.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MathVector.jinit_2 <- function(this, magnitudeBasicDecimal, direction) {
    JObject.jinit_0(this)
    MathVector.jfields(this)
        this$magnitudeBasicDecimal <- magnitudeBasicDecimal
        this$direction <- direction
    invisible(this)
}
MathVector.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MathVector.jclass); MathVector.jinit_2(this, jp1, jp2); this }

MathVector.jvm_getMagnitude_0 <- function(this) {
        return(this$magnitudeBasicDecimal)
}
JR.defineMethod(MathVector.jclass, "jm_getMagnitude_0", MathVector.jvm_getMagnitude_0)

MathVector.jvm_getDirection_0 <- function(this) {
        return(this$direction)
}
JR.defineMethod(MathVector.jclass, "jm_getDirection_0", MathVector.jvm_getDirection_0)

MathVector.jvm_getResult_0 <- function(this) {
        return(this$resultBasicDecimal)
}
JR.defineMethod(MathVector.jclass, "jm_getResult_0", MathVector.jvm_getResult_0)



