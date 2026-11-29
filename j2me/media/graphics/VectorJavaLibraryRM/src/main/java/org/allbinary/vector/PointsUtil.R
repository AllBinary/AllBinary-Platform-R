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
# package org.allbinary.vector

PointsUtil.jclass <- JR.newClass("PointsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PointsUtil.jcell_instance <- NULL
PointsUtil.jclinitDone <- FALSE
PointsUtil.jclinit <- function() {
    if (!PointsUtil.jclinitDone) {
        PointsUtil.jclinitDone <<- TRUE
        PointsUtil.jcell_instance <<- PointsUtil.jnew_0()
    }
    invisible(NULL)
}
PointsUtil.jstatic_instance <- function() { PointsUtil.jclinit(); PointsUtil.jcell_instance }
PointsUtil.jsetstatic_instance <- function(jvalue) { PointsUtil.jclinit(); PointsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PointsUtil.jfields <- function(this) {
    invisible(NULL)
}
PointsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointsUtil.jfields(this)
    invisible(this)
}
PointsUtil.jnew_0 <- function() { this <- JR.newObject(PointsUtil.jclass); PointsUtil.jinit_0(this); this }

PointsUtil.jm_getInstance_0 <- function() {
        return(PointsUtil.jstatic_instance())
}

PointsUtil.jvm_adjustXY_3 <- function(this, points, x, y) {
        size <- JR.alength(points)
        newPoints <- JR.newArray(0, size, 0, 0)
        {
            index <- 0
            while (index < size) {
            size2 <- JR.alength(JR.aget(points, index))
            JR.aset(newPoints, index, JR.newArray(0, size2, 2))
            {
                index2 <- 0
                while (index2 < size2) {
                if (!JR.same(JR.aget(JR.aget(JR.aget(points, index), index2), 0), 1000)) {
                    JR.aset(JR.aget(JR.aget(newPoints, index), index2), 0, JR.i32(JR.aget(JR.aget(JR.aget(points, index), index2), 0) + x))
                    JR.aset(JR.aget(JR.aget(newPoints, index), index2), 1, JR.i32(JR.aget(JR.aget(JR.aget(points, index), index2), 1) + y))
                } else {
                    JR.aset(JR.aget(JR.aget(newPoints, index), index2), 0, 1000)
                    JR.aset(JR.aget(JR.aget(newPoints, index), index2), 1, 1000)
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(newPoints)
}
JR.defineMethod(PointsUtil.jclass, "jm_adjustXY_3", PointsUtil.jvm_adjustXY_3)

PointsUtil.jvm_adjust_2 <- function(this, points, both) {
        return(JR.send(this, "jm_adjust_3", points, both, both))
}
JR.defineMethod(PointsUtil.jclass, "jm_adjust_2", PointsUtil.jvm_adjust_2)

PointsUtil.jvm_adjust_3 <- function(this, points, x, y) {
        newPoints <- JR.newArray(0, JR.alength(points), 2)
        {
            index2 <- 0
            while (index2 < JR.alength(points)) {
            if (!JR.same(JR.aget(JR.aget(points, index2), 0), 1000)) {
                JR.aset(JR.aget(newPoints, index2), 0, JR.i32(JR.aget(JR.aget(points, index2), 0) + x))
                JR.aset(JR.aget(newPoints, index2), 1, JR.i32(JR.aget(JR.aget(points, index2), 1) + y))
            } else {
                JR.aset(JR.aget(newPoints, index2), 0, 1000)
                JR.aset(JR.aget(newPoints, index2), 1, 1000)
            }
                index2 <- JR.i32(index2 + 1)
            }
        }
        return(newPoints)
}
JR.defineMethod(PointsUtil.jclass, "jm_adjust_3", PointsUtil.jvm_adjust_3)



