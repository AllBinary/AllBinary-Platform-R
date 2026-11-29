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
# package org.allbinary.media.image.comparison.color

ColorDelta.jclass <- JR.newClass("ColorDelta", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(rgb1 = 0, rgb2 = 0, key = NULL), FALSE)
ColorDelta.jclinitDone <- FALSE
ColorDelta.jclinit <- function() {
    if (!ColorDelta.jclinitDone) {
        ColorDelta.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorDelta.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ColorDelta.jinit_2 <- function(this, rgb1, rgb2) {
    JObject.jinit_0(this)
    ColorDelta.jfields(this)
        JR.send(this, "jm_setRgb1_1", rgb1)
        JR.send(this, "jm_setRgb2_1", rgb2)
        this$key <- ColorDelta.jm_getKey_2(rgb1, rgb2)
    invisible(this)
}
ColorDelta.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ColorDelta.jclass); ColorDelta.jinit_2(this, jp1, jp2); this }

ColorDelta.jvm_getKey_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(ColorDelta.jclass, "jm_getKey_0", ColorDelta.jvm_getKey_0)

ColorDelta.jm_getKey_2 <- function(rgb1, rgb2) {
        return(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.str(rgb1)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_append_1", JR.str(rgb2))))
}

ColorDelta.jvm_getRgb1_0 <- function(this) {
        return(this$rgb1)
}
JR.defineMethod(ColorDelta.jclass, "jm_getRgb1_0", ColorDelta.jvm_getRgb1_0)

ColorDelta.jvm_setRgb1_1 <- function(this, rgb1) {
        this$rgb1 <- rgb1
}
JR.defineMethod(ColorDelta.jclass, "jm_setRgb1_1", ColorDelta.jvm_setRgb1_1)

ColorDelta.jvm_getRgb2_0 <- function(this) {
        return(this$rgb2)
}
JR.defineMethod(ColorDelta.jclass, "jm_getRgb2_0", ColorDelta.jvm_getRgb2_0)

ColorDelta.jvm_setRgb2_1 <- function(this, rgb2) {
        this$rgb2 <- rgb2
}
JR.defineMethod(ColorDelta.jclass, "jm_setRgb2_1", ColorDelta.jvm_setRgb2_1)

ColorDelta.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "ColorDelta: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getKey_0"))), "jm_append_1", " RGB1: "), "jm_appendint_1", JR.send(this, "jm_getRgb1_0")), "jm_append_1", " RGB2: "), "jm_appendint_1", JR.send(this, "jm_getRgb2_0"))))
}
JR.defineMethod(ColorDelta.jclass, "jm_toString_0", ColorDelta.jvm_toString_0)



