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

AdjustedCircleAnimation.jclass <- JR.newClass("AdjustedCircleAnimation", function() CircleAnimation.jclass, function() list(),
    list(xAdjustment = 0, yAdjustment = 0), FALSE)
AdjustedCircleAnimation.jclinitDone <- FALSE
AdjustedCircleAnimation.jclinit <- function() {
    if (!AdjustedCircleAnimation.jclinitDone) {
        AdjustedCircleAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedCircleAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedCircleAnimation.jinit_3 <- function(this, width, height, basicColor) {
        CircleAnimation.jinit_3(this, width, height, basicColor)
        AdjustedCircleAnimation.jfields(this)
    invisible(this)
}
AdjustedCircleAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AdjustedCircleAnimation.jclass); AdjustedCircleAnimation.jinit_3(this, jp1, jp2, jp3); this }

AdjustedCircleAnimation.jm_createAnimation_5 <- function(width, height, xAdjustment, yAdjustment, basicColor) {
        adjustedCircleAnimation <- AdjustedCircleAnimation.jnew_3(width, height, basicColor)
        JR.send(adjustedCircleAnimation, "jm_initXY_2", xAdjustment, yAdjustment)
        return(adjustedCircleAnimation)
}

AdjustedCircleAnimation.jm_createW_4 <- function(width, height, innerWidth, basicColor) {
        adjustedCircleAnimation <- AdjustedCircleAnimation.jnew_3(width, height, basicColor)
        JR.send(adjustedCircleAnimation, "jm_init_1", innerWidth)
        return(adjustedCircleAnimation)
}

AdjustedCircleAnimation.jvm_initXY_2 <- function(this, xAdjustment, yAdjustment) {
        this$xAdjustment <- xAdjustment
        this$yAdjustment <- yAdjustment
}
JR.defineMethod(AdjustedCircleAnimation.jclass, "jm_initXY_2", AdjustedCircleAnimation.jvm_initXY_2)

AdjustedCircleAnimation.jvm_init_1 <- function(this, innerWidth) {
        if (AndroidUtil.jm_isAndroid_0()) {
            widthPortion <- (JR.idiv((JR.imul((JR.idiv(innerWidth, 3)), 10)), 7))
            this$xAdjustment <- JR.i32(-(JR.i32((JR.shr(this$width, 1)) - widthPortion)))
            this$yAdjustment <- this$xAdjustment
        } else {
            this$xAdjustment <- JR.i32(-(JR.i32((JR.shr(this$width, 1)) - innerWidth)))
            this$yAdjustment <- this$xAdjustment
        }
}
JR.defineMethod(AdjustedCircleAnimation.jclass, "jm_init_1", AdjustedCircleAnimation.jvm_init_1)

AdjustedCircleAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawArc_6", JR.i32(x + this$xAdjustment), JR.i32(y + this$yAdjustment), this$width, this$height, 0, this$TOTAL_ANGLE)
}
JR.defineMethod(AdjustedCircleAnimation.jclass, "jm_paintXY_3", AdjustedCircleAnimation.jvm_paintXY_3)



