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
# package org.allbinary.media.graphics.geography.map

GeographicMapCellPosition.jclass <- JR.newClass("GeographicMapCellPosition", function() CellPosition.jclass, function() list(),
    list(point = NULL, midPoint = NULL), FALSE)
GeographicMapCellPosition.jclinitDone <- FALSE
GeographicMapCellPosition.jclinit <- function() {
    if (!GeographicMapCellPosition.jclinitDone) {
        GeographicMapCellPosition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPosition.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GeographicMapCellPosition.jinit_6 <- function(this, column, row, columns, rows, width, height) {
        CellPosition.jinit_4(this, column, row, columns, rows)
        GeographicMapCellPosition.jfields(this)
        x <- JR.imul(JR.send(this, "jm_getColumn_0"), width)
        y <- JR.imul(JR.send(this, "jm_getRow_0"), height)
        pointFactory <- PointFactory.jm_getInstance_0()
        this$point <- JR.send(pointFactory, "jm_createXY_2", x, y)
        this$midPoint <- JR.send(pointFactory, "jm_createXY_2", JR.i32(x + (JR.shr(width, 1))), JR.i32(y + (JR.shr(height, 1))))
    invisible(this)
}
GeographicMapCellPosition.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(GeographicMapCellPosition.jclass); GeographicMapCellPosition.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

GeographicMapCellPosition.jvm_getPoint_0 <- function(this) {
        return(this$point)
}
JR.defineMethod(GeographicMapCellPosition.jclass, "jm_getPoint_0", GeographicMapCellPosition.jvm_getPoint_0)

GeographicMapCellPosition.jvm_getMidPoint_0 <- function(this) {
        return(this$midPoint)
}
JR.defineMethod(GeographicMapCellPosition.jclass, "jm_getMidPoint_0", GeographicMapCellPosition.jvm_getMidPoint_0)

GeographicMapCellPosition.jvm_setMidPoint_1 <- function(this, midPoint) {
        this$midPoint <- midPoint
}
JR.defineMethod(GeographicMapCellPosition.jclass, "jm_setMidPoint_1", GeographicMapCellPosition.jvm_setMidPoint_1)



