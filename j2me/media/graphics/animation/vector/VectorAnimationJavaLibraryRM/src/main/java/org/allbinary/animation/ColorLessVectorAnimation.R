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
# package org.allbinary.animation

ColorLessVectorAnimation.jclass <- JR.newClass("ColorLessVectorAnimation", function() VectorAnimation.jclass, function() list(),
    list(), FALSE)
ColorLessVectorAnimation.jclinitDone <- FALSE
ColorLessVectorAnimation.jclinit <- function() {
    if (!ColorLessVectorAnimation.jclinitDone) {
        ColorLessVectorAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorLessVectorAnimation.jfields <- function(this) {
    invisible(NULL)
}

ColorLessVectorAnimation.jinit_2 <- function(this, currentPoints, animationBehavior) {
        VectorAnimation.jinit_3(this, currentPoints, JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), animationBehavior)
        ColorLessVectorAnimation.jfields(this)
    invisible(this)
}
ColorLessVectorAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ColorLessVectorAnimation.jclass); ColorLessVectorAnimation.jinit_2(this, jp1, jp2); this }

ColorLessVectorAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this, "jm_paintVectors_3", graphics, x, y)
}
JR.defineMethod(ColorLessVectorAnimation.jclass, "jm_paintXY_3", ColorLessVectorAnimation.jvm_paintXY_3)



