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

BasicColorUtil.jclass <- JR.newClass("BasicColorUtil", function() JObject.jclass, function() list(),
    list(ZERO_ARRAY = NULL, ALPHA = 0, isAlpha = FALSE, ffOpaque = FALSE), FALSE)
BasicColorUtil.jcell_instance <- NULL
BasicColorUtil.jclinitDone <- FALSE
BasicColorUtil.jclinit <- function() {
    if (!BasicColorUtil.jclinitDone) {
        BasicColorUtil.jclinitDone <<- TRUE
        BasicColorUtil.jcell_instance <<- BasicColorUtil.jnew_0()
    }
    invisible(NULL)
}
BasicColorUtil.jstatic_instance <- function() { BasicColorUtil.jclinit(); BasicColorUtil.jcell_instance }
BasicColorUtil.jsetstatic_instance <- function(jvalue) { BasicColorUtil.jclinit(); BasicColorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BasicColorUtil.jfields <- function(this) {
    this$ZERO_ARRAY <- JR.newArray(NULL, 0)
    this$ALPHA <- JR.i32(0xFF000000)
    this$isAlpha <- TRUE
    this$ffOpaque <- TRUE
    invisible(NULL)
}
BasicColorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicColorUtil.jfields(this)
    invisible(this)
}
BasicColorUtil.jnew_0 <- function() { this <- JR.newObject(BasicColorUtil.jclass); BasicColorUtil.jinit_0(this); this }

BasicColorUtil.jm_getInstance_0 <- function() {
        return(BasicColorUtil.jstatic_instance())
}

BasicColorUtil.jvm_getRGB_3 <- function(this, red, green, blue) {
        value <- 0
        if (this$isAlpha) {
            if (this$ffOpaque) {
                value <- this$ALPHA
            }
        }
        value <- JR.bor((JR.shl(red, 16)), value)
        value <- JR.bor((JR.shl(green, 8)), value)
        value <- JR.bor(blue, value)
        return(value)
}
JR.defineMethod(BasicColorUtil.jclass, "jm_getRGB_3", BasicColorUtil.jvm_getRGB_3)

BasicColorUtil.jvm_getARGB_4 <- function(this, alphaValue, r, g, b) {
        return(JR.i32(JR.i32(JR.i32((JR.band((JR.shl(alphaValue, 24)), this$ALPHA)) + (JR.band((JR.shl(r, 16)), 0x00FF0000))) + (JR.band((JR.shl(g, 8)), 0x0000FF00))) + (JR.band(b, 0x000000FF))))
}
JR.defineMethod(BasicColorUtil.jclass, "jm_getARGB_4", BasicColorUtil.jvm_getARGB_4)

BasicColorUtil.jvm_get_2 <- function(this, alphaValue, color) {
        return(JR.i32((JR.band((JR.shl(alphaValue, 24)), this$ALPHA)) + color))
}
JR.defineMethod(BasicColorUtil.jclass, "jm_get_2", BasicColorUtil.jvm_get_2)

BasicColorUtil.jvm_invert_1 <- function(this, color) {
        return(JR.bor((JR.i32(0xFFFFFF - color)), this$ALPHA))
}
JR.defineMethod(BasicColorUtil.jclass, "jm_invert_1", BasicColorUtil.jvm_invert_1)



