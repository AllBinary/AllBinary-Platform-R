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
# package org.allbinary.math

RectangleCollisionUtil.jclass <- JR.newClass("RectangleCollisionUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
RectangleCollisionUtil.jcell_instance <- NULL
RectangleCollisionUtil.jclinitDone <- FALSE
RectangleCollisionUtil.jclinit <- function() {
    if (!RectangleCollisionUtil.jclinitDone) {
        RectangleCollisionUtil.jclinitDone <<- TRUE
        RectangleCollisionUtil.jcell_instance <<- RectangleCollisionUtil.jnew_0()
    }
    invisible(NULL)
}
RectangleCollisionUtil.jstatic_instance <- function() { RectangleCollisionUtil.jclinit(); RectangleCollisionUtil.jcell_instance }
RectangleCollisionUtil.jsetstatic_instance <- function(jvalue) { RectangleCollisionUtil.jclinit(); RectangleCollisionUtil.jcell_instance <<- jvalue; invisible(jvalue) }

RectangleCollisionUtil.jfields <- function(this) {
    invisible(NULL)
}

RectangleCollisionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RectangleCollisionUtil.jfields(this)
    invisible(this)
}
RectangleCollisionUtil.jnew_0 <- function() { this <- JR.newObject(RectangleCollisionUtil.jclass); RectangleCollisionUtil.jinit_0(this); this }

RectangleCollisionUtil.jm_getInstance_0 <- function() {
        return(RectangleCollisionUtil.jstatic_instance())
}

RectangleCollisionUtil.jvm_isCollision_8 <- function(this, rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) {
        if (rect2X1 >= rectX2 || rect2Y1 >= rectY2 || rect2X2 <= rectX1 || rect2Y2 <= rectY1) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(RectangleCollisionUtil.jclass, "jm_isCollision_8", RectangleCollisionUtil.jvm_isCollision_8)

RectangleCollisionUtil.jvm_isInside_6 <- function(this, rectX1, rectY1, rectX2, rectY2, x, y) {
        if (x >= rectX2 || y >= rectY2 || x <= rectX1 || y <= rectY1) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(RectangleCollisionUtil.jclass, "jm_isInside_6", RectangleCollisionUtil.jvm_isInside_6)



