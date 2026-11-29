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
# package org.allbinary.graphics.color

ColorChangeEvent.jclass <- JR.newClass("ColorChangeEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(basicColor = NULL), FALSE)
ColorChangeEvent.jclinitDone <- FALSE
ColorChangeEvent.jclinit <- function() {
    if (!ColorChangeEvent.jclinitDone) {
        ColorChangeEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorChangeEvent.jfields <- function(this) {
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
}

ColorChangeEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        ColorChangeEvent.jfields(this)
    invisible(this)
}
ColorChangeEvent.jnew_1 <- function(jp1) { this <- JR.newObject(ColorChangeEvent.jclass); ColorChangeEvent.jinit_1(this, jp1); this }

ColorChangeEvent.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(ColorChangeEvent.jclass, "jm_setBasicColorP_1", ColorChangeEvent.jvm_setBasicColorP_1)

ColorChangeEvent.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(ColorChangeEvent.jclass, "jm_getBasicColorP_0", ColorChangeEvent.jvm_getBasicColorP_0)



