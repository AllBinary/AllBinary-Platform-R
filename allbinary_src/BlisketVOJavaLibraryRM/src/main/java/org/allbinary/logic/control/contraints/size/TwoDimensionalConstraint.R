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
# package org.allbinary.logic.control.contraints.size

TwoDimensionalConstraint.jclass <- JR.newClass("TwoDimensionalConstraint", function() JObject.jclass, function() list(TwoDimensionalConstraintInterface.jclass),
    list(widthSizeConstraintInterface = NULL, heightSizeConstraintInterface = NULL), FALSE)
TwoDimensionalConstraint.jclinitDone <- FALSE
TwoDimensionalConstraint.jclinit <- function() {
    if (!TwoDimensionalConstraint.jclinitDone) {
        TwoDimensionalConstraint.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TwoDimensionalConstraint.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TwoDimensionalConstraint.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    TwoDimensionalConstraint.jfields(this)
    invisible(this)
}
TwoDimensionalConstraint.jnew_1 <- function(jp1) { this <- JR.newObject(TwoDimensionalConstraint.jclass); TwoDimensionalConstraint.jinit_1(this, jp1); this }

TwoDimensionalConstraint.jvm_getHeight_0 <- function(this) {
        return(this$heightSizeConstraintInterface)
}
JR.defineMethod(TwoDimensionalConstraint.jclass, "jm_getHeight_0", TwoDimensionalConstraint.jvm_getHeight_0)

TwoDimensionalConstraint.jvm_getWidth_0 <- function(this) {
        return(this$widthSizeConstraintInterface)
}
JR.defineMethod(TwoDimensionalConstraint.jclass, "jm_getWidth_0", TwoDimensionalConstraint.jvm_getWidth_0)

TwoDimensionalConstraint.jvm_setHeight_1 <- function(this, heightSizeConstraintInterface) {
        this$heightSizeConstraintInterface <- heightSizeConstraintInterface
}
JR.defineMethod(TwoDimensionalConstraint.jclass, "jm_setHeight_1", TwoDimensionalConstraint.jvm_setHeight_1)

TwoDimensionalConstraint.jvm_setWidth_1 <- function(this, widthSizeConstraintInterface) {
        this$widthSizeConstraintInterface <- widthSizeConstraintInterface
}
JR.defineMethod(TwoDimensionalConstraint.jclass, "jm_setWidth_1", TwoDimensionalConstraint.jvm_setWidth_1)



