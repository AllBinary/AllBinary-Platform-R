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
# package org.allbinary.collision

RectangleCollisionUtil.jclass <- JR.newClass("RectangleCollisionUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
RectangleCollisionUtil.jclinitDone <- FALSE
RectangleCollisionUtil.jclinit <- function() {
    if (!RectangleCollisionUtil.jclinitDone) {
        RectangleCollisionUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleCollisionUtil.jfields <- function(this) {
    invisible(NULL)
}

RectangleCollisionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RectangleCollisionUtil.jfields(this)
    invisible(this)
}
RectangleCollisionUtil.jnew_0 <- function() { this <- JR.newObject(RectangleCollisionUtil.jclass); RectangleCollisionUtil.jinit_0(this); this }

RectangleCollisionUtil.jm_isCollision_2 <- function(jp1, jp2) {
}

RectangleCollisionUtil.jm_isCollision_8 <- function(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) {
        if (rect2X1 >= rectX2 || rect2Y1 >= rectY2 || rect2X2 <= rectX1 || rect2Y2 <= rectY1) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}



