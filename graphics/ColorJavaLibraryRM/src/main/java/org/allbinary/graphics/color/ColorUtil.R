# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

ColorUtil.jclass <- JR.newClass("ColorUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ColorUtil.jcell_instance <- NULL
ColorUtil.jclinitDone <- FALSE
ColorUtil.jclinit <- function() {
    if (!ColorUtil.jclinitDone) {
        ColorUtil.jclinitDone <<- TRUE
        ColorUtil.jcell_instance <<- ColorUtil.jnew_0()
    }
    invisible(NULL)
}
ColorUtil.jstatic_instance <- function() { ColorUtil.jclinit(); ColorUtil.jcell_instance }
ColorUtil.jsetstatic_instance <- function(jvalue) { ColorUtil.jclinit(); ColorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ColorUtil.jfields <- function(this) {
    invisible(NULL)
}
ColorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorUtil.jfields(this)
    invisible(this)
}
ColorUtil.jnew_0 <- function() { this <- JR.newObject(ColorUtil.jclass); ColorUtil.jinit_0(this); this }

ColorUtil.jm_getInstance_0 <- function() {
        return(ColorUtil.jstatic_instance())
}

ColorUtil.jvm_isGreyishOrWhiteLike_1 <- function(this, color) {
        if (Math.jm_abs_1(JR.i32(JR.send(color, "jm_getRed_0") - JR.send(color, "jm_getGreen_0"))) > 20 || Math.jm_abs_1(JR.i32(JR.send(color, "jm_getRed_0") - JR.send(color, "jm_getBlue_0"))) > 20 || Math.jm_abs_1(JR.i32(JR.send(color, "jm_getGreen_0") - JR.send(color, "jm_getBlue_0"))) > 20) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(ColorUtil.jclass, "jm_isGreyishOrWhiteLike_1", ColorUtil.jvm_isGreyishOrWhiteLike_1)

ColorUtil.jvm_isDark_1 <- function(this, color) {
        if (JR.send(color, "jm_getRed_0") < 0x77 && JR.send(color, "jm_getRed_0") < 0x77 && JR.send(color, "jm_getRed_0") < 0x77) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(ColorUtil.jclass, "jm_isDark_1", ColorUtil.jvm_isDark_1)



