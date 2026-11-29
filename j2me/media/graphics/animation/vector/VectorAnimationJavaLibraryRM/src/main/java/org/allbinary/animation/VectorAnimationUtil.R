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
# package org.allbinary.animation

VectorAnimationUtil.jclass <- JR.newClass("VectorAnimationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
VectorAnimationUtil.jcell_instance <- NULL
VectorAnimationUtil.jclinitDone <- FALSE
VectorAnimationUtil.jclinit <- function() {
    if (!VectorAnimationUtil.jclinitDone) {
        VectorAnimationUtil.jclinitDone <<- TRUE
        VectorAnimationUtil.jcell_instance <<- VectorAnimationUtil.jnew_0()
    }
    invisible(NULL)
}
VectorAnimationUtil.jstatic_instance <- function() { VectorAnimationUtil.jclinit(); VectorAnimationUtil.jcell_instance }
VectorAnimationUtil.jsetstatic_instance <- function(jvalue) { VectorAnimationUtil.jclinit(); VectorAnimationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

VectorAnimationUtil.jfields <- function(this) {
    invisible(NULL)
}

VectorAnimationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorAnimationUtil.jfields(this)
    invisible(this)
}
VectorAnimationUtil.jnew_0 <- function() { this <- JR.newObject(VectorAnimationUtil.jclass); VectorAnimationUtil.jinit_0(this); this }

VectorAnimationUtil.jm_getInstance_0 <- function() {
        return(VectorAnimationUtil.jstatic_instance())
}

VectorAnimationUtil.jvm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2 <- function(this, vector, pointsPerFrame) {
        size <- JR.send(vector, "jm_size_0")
        points <- JR.newArray(0, size, pointsPerFrame, 2)
        nextBasicArrayList <- NULL
        framePoints <- NULL
        {
            index <- 0
            while (index < size) {
            nextBasicArrayList <- JR.aget(JR.get(vector, "objectArray"), index)
            framePoints <- JR.send(this, "jm_toFrameArrayFromPointBasicArrayList_1", nextBasicArrayList)
            {
                pointIndex <- 0
                while (pointIndex < JR.alength(framePoints)) {
                JR.aset(JR.aget(JR.aget(points, index), pointIndex), 0, JR.aget(JR.aget(framePoints, pointIndex), 0))
                JR.aset(JR.aget(JR.aget(points, index), pointIndex), 1, JR.aget(JR.aget(framePoints, pointIndex), 1))
                    pointIndex <- JR.i32(pointIndex + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(points)
}
JR.defineMethod(VectorAnimationUtil.jclass, "jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2", VectorAnimationUtil.jvm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2)

VectorAnimationUtil.jvm_toAnimationArrayFromListOfPointList_1 <- function(this, vector) {
        size <- JR.send(vector, "jm_size_0")
        points <- JR.newArray(0, size, 0, 0)
        nextBasicArrayList <- NULL
        framePoints <- NULL
        {
            index <- 0
            while (index < size) {
            nextBasicArrayList <- JR.aget(JR.get(vector, "objectArray"), index)
            framePoints <- JR.send(this, "jm_toFrameArrayFromPointBasicArrayList_1", nextBasicArrayList)
            JR.aset(points, index, JR.newArray(0, JR.alength(framePoints), 2))
            {
                pointIndex <- 0
                while (pointIndex < JR.alength(framePoints)) {
                JR.aset(JR.aget(JR.aget(points, index), pointIndex), 0, JR.aget(JR.aget(framePoints, pointIndex), 0))
                JR.aset(JR.aget(JR.aget(points, index), pointIndex), 1, JR.aget(JR.aget(framePoints, pointIndex), 1))
                    pointIndex <- JR.i32(pointIndex + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(points)
}
JR.defineMethod(VectorAnimationUtil.jclass, "jm_toAnimationArrayFromListOfPointList_1", VectorAnimationUtil.jvm_toAnimationArrayFromListOfPointList_1)

VectorAnimationUtil.jvm_toFrameArrayFromPointBasicArrayList_1 <- function(this, list) {
        points <- JR.newArray(0, JR.send(list, "jm_size_0"), 2)
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextPoint <- JR.aget(JR.get(list, "objectArray"), index)
            JR.aset(JR.aget(points, index), 0, JR.send(nextPoint, "jm_getX_0"))
            JR.aset(JR.aget(points, index), 1, JR.send(nextPoint, "jm_getY_0"))
                index <- JR.i32(index + 1)
            }
        }
        return(points)
}
JR.defineMethod(VectorAnimationUtil.jclass, "jm_toFrameArrayFromPointBasicArrayList_1", VectorAnimationUtil.jvm_toFrameArrayFromPointBasicArrayList_1)



