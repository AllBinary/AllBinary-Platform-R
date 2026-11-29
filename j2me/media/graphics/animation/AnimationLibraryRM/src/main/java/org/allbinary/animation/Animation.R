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

Animation.jclass <- JR.newClass("Animation", function() JObject.jclass, function() list(AnimationInterface.jclass, OpenGLSurfaceChangedInterface.jclass),
    list(basicSetColorUtil = NULL, basicColor = NULL, colorP = 0, changeBasicColorP = NULL, changeColorP = 0, alphaP = 0), FALSE)
Animation.jclinitDone <- FALSE
Animation.jclinit <- function() {
    if (!Animation.jclinitDone) {
        Animation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Animation.jfields <- function(this) {
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
    this$changeBasicColorP <- JR.get(BasicColorFactory.jm_getInstance_0(), "NULL_COLOR")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Animation.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Animation.jfields(this)
    invisible(this)
}
Animation.jnew_0 <- function() { this <- JR.newObject(Animation.jclass); Animation.jinit_0(this); this }

Animation.jvm_setAlpha_1 <- function(this, alpha) {
        this$alphaP <- alpha
}
JR.defineMethod(Animation.jclass, "jm_setAlpha_1", Animation.jvm_setAlpha_1)

Animation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(Animation.jclass, "jm_nextFrame_0", Animation.jvm_nextFrame_0)

Animation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
}
JR.defineMethod(Animation.jclass, "jm_paintXY_3", Animation.jvm_paintXY_3)

Animation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
}
JR.defineMethod(Animation.jclass, "jm_paintThreedXYZ_4", Animation.jvm_paintThreedXYZ_4)

Animation.jvm_isThreed_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(Animation.jclass, "jm_isThreed_0", Animation.jvm_isThreed_0)

Animation.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(Animation.jclass, "jm_getBasicColorP_0", Animation.jvm_getBasicColorP_0)

Animation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
        this$colorP <- JR.send(this$basicColor, "jm_intValue_0")
}
JR.defineMethod(Animation.jclass, "jm_setBasicColorP_1", Animation.jvm_setBasicColorP_1)

Animation.jvm_setBackgroundBasicColorP_1 <- function(this, basicColor) {
}
JR.defineMethod(Animation.jclass, "jm_setBackgroundBasicColorP_1", Animation.jvm_setBackgroundBasicColorP_1)

Animation.jvm_getChangeBasicColor_0 <- function(this) {
        return(this$changeBasicColorP)
}
JR.defineMethod(Animation.jclass, "jm_getChangeBasicColor_0", Animation.jvm_getChangeBasicColor_0)

Animation.jvm_changeBasicColor_1 <- function(this, basicColor) {
        this$changeBasicColorP <- basicColor
        this$changeColorP <- JR.send(this$changeBasicColorP, "jm_intValue_0")
}
JR.defineMethod(Animation.jclass, "jm_changeBasicColor_1", Animation.jvm_changeBasicColor_1)

Animation.jvm_getChangeColor_0 <- function(this) {
        return(this$changeColorP)
}
JR.defineMethod(Animation.jclass, "jm_getChangeColor_0", Animation.jvm_getChangeColor_0)

Animation.jvm_getColor_0 <- function(this) {
        return(this$colorP)
}
JR.defineMethod(Animation.jclass, "jm_getColor_0", Animation.jvm_getColor_0)

Animation.jvm_setScale_2 <- function(this, scaleX, scaleY) {
}
JR.defineMethod(Animation.jclass, "jm_setScale_2", Animation.jvm_setScale_2)

Animation.jvm_setMaxScale_2 <- function(this, maxScaleX, maxScaleY) {
}
JR.defineMethod(Animation.jclass, "jm_setMaxScale_2", Animation.jvm_setMaxScale_2)

Animation.jvm_set_1 <- function(this, gl) {
}
JR.defineMethod(Animation.jclass, "jm_set_1", Animation.jvm_set_1)

Animation.jvm_setDx_1 <- function(this, dx) {
}
JR.defineMethod(Animation.jclass, "jm_setDx_1", Animation.jvm_setDx_1)

Animation.jvm_getDx_0 <- function(this) {
        return(0)
}
JR.defineMethod(Animation.jclass, "jm_getDx_0", Animation.jvm_getDx_0)

Animation.jvm_setDy_1 <- function(this, dy) {
}
JR.defineMethod(Animation.jclass, "jm_setDy_1", Animation.jvm_setDy_1)

Animation.jvm_getDy_0 <- function(this) {
        return(0)
}
JR.defineMethod(Animation.jclass, "jm_getDy_0", Animation.jvm_getDy_0)



