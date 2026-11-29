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

CircleAnimation.jclass <- JR.newClass("CircleAnimation", function() Animation.jclass, function() list(ColorCompositeInterface.jclass),
    list(TOTAL_ANGLE = 0, width = 0, height = 0), FALSE)
CircleAnimation.jclinitDone <- FALSE
CircleAnimation.jclinit <- function() {
    if (!CircleAnimation.jclinitDone) {
        CircleAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CircleAnimation.jfields <- function(this) {
    this$TOTAL_ANGLE <- JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CircleAnimation.jinit_3 <- function(this, width, height, basicColor) {
    Animation.jinit_0(this)
    CircleAnimation.jfields(this)
        this$width <- width
        this$height <- height
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
CircleAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CircleAnimation.jclass); CircleAnimation.jinit_3(this, jp1, jp2, jp3); this }

CircleAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(CircleAnimation.jclass, "jm_nextFrame_0", CircleAnimation.jvm_nextFrame_0)

CircleAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawArc_6", x, y, this$width, this$height, 0, this$TOTAL_ANGLE)
}
JR.defineMethod(CircleAnimation.jclass, "jm_paintXY_3", CircleAnimation.jvm_paintXY_3)

CircleAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(CircleAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(CircleAnimation.jclass, "jm_getBasicColorP_0", CircleAnimation.jvm_getBasicColorP_0)

CircleAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(CircleAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(CircleAnimation.jclass, "jm_setBasicColorP_1", CircleAnimation.jvm_setBasicColorP_1)



