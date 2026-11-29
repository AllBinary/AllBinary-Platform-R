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

GPoint.jclass <- JR.newClass("GPoint", function() JObject.jclass, function() list(),
    list(x = 0, y = 0, z = 0), FALSE)
GPoint.jcell_POINT_LABEL <- NULL
GPoint.jclinitDone <- FALSE
GPoint.jclinit <- function() {
    if (!GPoint.jclinitDone) {
        GPoint.jclinitDone <<- TRUE
        GPoint.jcell_POINT_LABEL <<- "Point: "
    }
    invisible(NULL)
}
GPoint.jstatic_POINT_LABEL <- function() { GPoint.jclinit(); GPoint.jcell_POINT_LABEL }
GPoint.jsetstatic_POINT_LABEL <- function(jvalue) { GPoint.jclinit(); GPoint.jcell_POINT_LABEL <<- jvalue; invisible(jvalue) }

GPoint.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GPoint.jinit_3 <- function(this, x, y, z) {
    JObject.jinit_0(this)
    GPoint.jfields(this)
        this$x <- x
        this$y <- y
        this$z <- z
    invisible(this)
}
GPoint.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GPoint.jclass); GPoint.jinit_3(this, jp1, jp2, jp3); this }

GPoint.jm_getInstance_1 <- function(point) {
        return(GPoint.jnew_3(JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"), JR.send(point, "jm_getZ_0")))
}

GPoint.jvm_getX_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(GPoint.jclass, "jm_getX_0", GPoint.jvm_getX_0)

GPoint.jvm_getY_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(GPoint.jclass, "jm_getY_0", GPoint.jvm_getY_0)

GPoint.jvm_getZ_0 <- function(this) {
        return(this$z)
}
JR.defineMethod(GPoint.jclass, "jm_getZ_0", GPoint.jvm_getZ_0)

GPoint.jvm_getRawX_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(GPoint.jclass, "jm_getRawX_0", GPoint.jvm_getRawX_0)

GPoint.jvm_getRawY_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(GPoint.jclass, "jm_getRawY_0", GPoint.jvm_getRawY_0)

GPoint.jvm_getRawZ_0 <- function(this) {
        return(this$z)
}
JR.defineMethod(GPoint.jclass, "jm_getRawZ_0", GPoint.jvm_getRawZ_0)

GPoint.jvm_toString_0 <- function(this) {
        return(GPoint.jm_toStringStatic_3(JR.send(this, "jm_getX_0"), JR.send(this, "jm_getY_0"), JR.send(this, "jm_getZ_0")))
}
JR.defineMethod(GPoint.jclass, "jm_toString_0", GPoint.jvm_toString_0)

GPoint.jm_toStringStatic_3 <- function(x, y, z) {
        stringBuffer <- StringMaker.jnew_0()
        positionStrings <- PositionStrings.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", GPoint.jstatic_POINT_LABEL())
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "X_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", x)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Y_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", y)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Z_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", z)
        return(JR.toString(stringBuffer))
}



