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

RectangleCollisionPointUtil.jclass <- JR.newClass("RectangleCollisionPointUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
RectangleCollisionPointUtil.jclinitDone <- FALSE
RectangleCollisionPointUtil.jclinit <- function() {
    if (!RectangleCollisionPointUtil.jclinitDone) {
        RectangleCollisionPointUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleCollisionPointUtil.jfields <- function(this) {
    invisible(NULL)
}

RectangleCollisionPointUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RectangleCollisionPointUtil.jfields(this)
    invisible(this)
}
RectangleCollisionPointUtil.jnew_0 <- function() { this <- JR.newObject(RectangleCollisionPointUtil.jclass); RectangleCollisionPointUtil.jinit_0(this); this }

RectangleCollisionPointUtil.jm_allPointsInside_5 <- function(rectX1, rectY1, rectX2, rectY2, list) {
        rectangleCollisionUtil <- RectangleCollisionUtil.jm_getInstance_0()
        point <- NULL
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            point <- JR.aget(JR.get(list, "objectArray"), index)
            if (!JR.send(rectangleCollisionUtil, "jm_isInside_6", rectX1, rectY1, rectX2, rectY2, JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))) {
                return(FALSE)
            }
            }
        }
        return(TRUE)
}

RectangleCollisionPointUtil.jm_allPointsInsideCell_7 <- function(rectX1, rectY1, rectX2, rectY2, list, xCellSize, yCellSize) {
        rectangleCollisionUtil <- RectangleCollisionUtil.jm_getInstance_0()
        point <- NULL
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            point <- JR.aget(JR.get(list, "objectArray"), index)
            if (!JR.send(rectangleCollisionUtil, "jm_isInside_6", rectX1, rectY1, rectX2, rectY2, JR.imul(JR.send(point, "jm_getX_0"), xCellSize), JR.imul(JR.send(point, "jm_getY_0"), yCellSize))) {
                return(FALSE)
            }
            }
        }
        return(TRUE)
}



