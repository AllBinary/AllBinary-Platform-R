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
# package org.allbinary.graphics

CustomGPoint.jclass <- JR.newClass("CustomGPoint", function() GPoint.jclass, function() list(),
    list(cx = 0, cy = 0, cz = 0), FALSE)
CustomGPoint.jcell_NULL_CUSTOM_POINT <- NULL
CustomGPoint.jclinitDone <- FALSE
CustomGPoint.jclinit <- function() {
    if (!CustomGPoint.jclinitDone) {
        CustomGPoint.jclinitDone <<- TRUE
        CustomGPoint.jcell_NULL_CUSTOM_POINT <<- CustomGPoint.jnew_3(0, 0, 0)
    }
    invisible(NULL)
}
CustomGPoint.jstatic_NULL_CUSTOM_POINT <- function() { CustomGPoint.jclinit(); CustomGPoint.jcell_NULL_CUSTOM_POINT }
CustomGPoint.jsetstatic_NULL_CUSTOM_POINT <- function(jvalue) { CustomGPoint.jclinit(); CustomGPoint.jcell_NULL_CUSTOM_POINT <<- jvalue; invisible(jvalue) }

CustomGPoint.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CustomGPoint.jinit_3 <- function(this, x, y, z) {
        GPoint.jinit_3(this, x, y, z)
        CustomGPoint.jfields(this)
    invisible(this)
}
CustomGPoint.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CustomGPoint.jclass); CustomGPoint.jinit_3(this, jp1, jp2, jp3); this }

CustomGPoint.jm_getInstance_1 <- function(point) {
        return(CustomGPoint.jnew_3(JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"), JR.send(point, "jm_getZ_0")))
}

CustomGPoint.jm_getInstance3_2 <- function(x, y) {
        return(CustomGPoint.jnew_3(x, y, 3))
}

CustomGPoint.jvm_setX_1 <- function(this, x) {
        this$cx <- x
}
JR.defineMethod(CustomGPoint.jclass, "jm_setX_1", CustomGPoint.jvm_setX_1)

CustomGPoint.jvm_getX_0 <- function(this) {
        return(this$cx)
}
JR.defineMethod(CustomGPoint.jclass, "jm_getX_0", CustomGPoint.jvm_getX_0)

CustomGPoint.jvm_setY_1 <- function(this, y) {
        this$cy <- y
}
JR.defineMethod(CustomGPoint.jclass, "jm_setY_1", CustomGPoint.jvm_setY_1)

CustomGPoint.jvm_getY_0 <- function(this) {
        return(this$cy)
}
JR.defineMethod(CustomGPoint.jclass, "jm_getY_0", CustomGPoint.jvm_getY_0)

CustomGPoint.jvm_setZ_1 <- function(this, z) {
        this$cz <- z
}
JR.defineMethod(CustomGPoint.jclass, "jm_setZ_1", CustomGPoint.jvm_setZ_1)

CustomGPoint.jvm_getZ_0 <- function(this) {
        return(this$cz)
}
JR.defineMethod(CustomGPoint.jclass, "jm_getZ_0", CustomGPoint.jvm_getZ_0)



