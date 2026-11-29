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
# package org.allbinary.animation.vector

CircleFilledAnimation.jclass <- JR.newClass("CircleFilledAnimation", function() Animation.jclass, function() list(ColorCompositeInterface.jclass),
    list(width = 0, height = 0), FALSE)
CircleFilledAnimation.jclinitDone <- FALSE
CircleFilledAnimation.jclinit <- function() {
    if (!CircleFilledAnimation.jclinitDone) {
        CircleFilledAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CircleFilledAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CircleFilledAnimation.jinit_3 <- function(this, width, height, basicColor) {
        Animation.jinit_0(this)
        CircleFilledAnimation.jfields(this)
        this$width <- width
        this$height <- height
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
CircleFilledAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CircleFilledAnimation.jclass); CircleFilledAnimation.jinit_3(this, jp1, jp2, jp3); this }

CircleFilledAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(CircleFilledAnimation.jclass, "jm_nextFrame_0", CircleFilledAnimation.jvm_nextFrame_0)

CircleFilledAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_fillRect_4", x, y, this$width, this$height)
}
JR.defineMethod(CircleFilledAnimation.jclass, "jm_paintXY_3", CircleFilledAnimation.jvm_paintXY_3)

CircleFilledAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(CircleFilledAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(CircleFilledAnimation.jclass, "jm_getBasicColorP_0", CircleFilledAnimation.jvm_getBasicColorP_0)

CircleFilledAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(CircleFilledAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(CircleFilledAnimation.jclass, "jm_setBasicColorP_1", CircleFilledAnimation.jvm_setBasicColorP_1)



