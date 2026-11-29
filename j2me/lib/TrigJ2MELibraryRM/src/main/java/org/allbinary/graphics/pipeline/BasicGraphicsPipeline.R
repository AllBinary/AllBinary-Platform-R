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
# package org.allbinary.graphics.pipeline

BasicGraphicsPipeline.jclass <- JR.newClass("BasicGraphicsPipeline", function() JObject.jclass, function() list(),
    list(pointBasicArrayList = NULL, noDecimalTrigTable = NULL), FALSE)
BasicGraphicsPipeline.jclinitDone <- FALSE
BasicGraphicsPipeline.jclinit <- function() {
    if (!BasicGraphicsPipeline.jclinitDone) {
        BasicGraphicsPipeline.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGraphicsPipeline.jfields <- function(this) {
    invisible(NULL)
    this$noDecimalTrigTable <- NoDecimalTrigTable.jm_getInstance_0()
    invisible(NULL)
}

BasicGraphicsPipeline.jinit_1 <- function(this, points) {
    JObject.jinit_0(this)
    BasicGraphicsPipeline.jfields(this)
        this$pointBasicArrayList <- points
    invisible(this)
}
BasicGraphicsPipeline.jnew_1 <- function(jp1) { this <- JR.newObject(BasicGraphicsPipeline.jclass); BasicGraphicsPipeline.jinit_1(this, jp1); this }

BasicGraphicsPipeline.jvm_setInitMatrix_1 <- function(this, points) {
        this$pointBasicArrayList <- points
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_setInitMatrix_1", BasicGraphicsPipeline.jvm_setInitMatrix_1)

BasicGraphicsPipeline.jvm_createMatrix_0 <- function(this) {
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_createMatrix_0", BasicGraphicsPipeline.jvm_createMatrix_0)

BasicGraphicsPipeline.jvm_translate_2 <- function(this, x, y) {
        newBasicArrayList <- BasicArrayListD.jnew_0()
        size <- JR.send(this$pointBasicArrayList, "jm_size_0")
        pointFactory <- PointFactory.jm_getInstance_0()
        secondPoint <- NULL
        {
            index <- 0
            while (index < size) {
            secondPoint <- JR.aget(JR.get(this$pointBasicArrayList, "objectArray"), index)
            if (JR.send(secondPoint, "jm_getX_0") != 1000) {
                JR.send(newBasicArrayList, "jm_add_1", JR.send(pointFactory, "jm_createXY_2", JR.i32(JR.send(secondPoint, "jm_getX_0") + x), JR.i32(JR.send(secondPoint, "jm_getY_0") + y)))
            } else {
                JR.send(newBasicArrayList, "jm_add_1", secondPoint)
            }
                index <- JR.i32(index + 1)
            }
        }
        this$pointBasicArrayList <- newBasicArrayList
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_translate_2", BasicGraphicsPipeline.jvm_translate_2)

BasicGraphicsPipeline.jvm_rotateToAngle_1 <- function(this, angle) {
        JR.send(this, "jm_rotate_1", JR.send(angle, "jm_getValue_0"))
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_rotateToAngle_1", BasicGraphicsPipeline.jvm_rotateToAngle_1)

BasicGraphicsPipeline.jvm_rotate_1 <- function(this, angle) {
        newBasicArrayList <- BasicArrayListD.jnew_0()
        secondPoint <- NULL
        y <- 0
        secondX <- 0
        secondY <- 0
        point <- NULL
        pointFactory <- PointFactory.jm_getInstance_0()
        size <- JR.send(this$pointBasicArrayList, "jm_size_0")
        sin <- 0
        cos <- 0
        {
            index <- 0
            while (index < size) {
            secondPoint <- JR.aget(JR.get(this$pointBasicArrayList, "objectArray"), index)
            if (JR.send(secondPoint, "jm_getX_0") != 1000) {
                sin <- JR.send(this$noDecimalTrigTable, "jm_sin_1", angle)
                cos <- JR.send(this$noDecimalTrigTable, "jm_cos_1", angle)
                y <- JR.i64(JR.send(secondPoint, "jm_getY_0") * sin)
                secondX <- JR.i64((JR.i64(JR.send(secondPoint, "jm_getX_0") * cos)) - y)
                secondY <- JR.i64((JR.i64(JR.send(secondPoint, "jm_getX_0") * sin)) + (JR.i64(JR.send(secondPoint, "jm_getY_0") * cos)))
                point <- JR.send(pointFactory, "jm_createXY_2", JR.idiv(JR.i32(secondX), 10000), JR.idiv(JR.i32(secondY), 10000))
                JR.send(newBasicArrayList, "jm_add_1", point)
            } else {
                JR.send(newBasicArrayList, "jm_add_1", secondPoint)
            }
                index <- JR.i32(index + 1)
            }
        }
        this$pointBasicArrayList <- newBasicArrayList
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_rotate_1", BasicGraphicsPipeline.jvm_rotate_1)

BasicGraphicsPipeline.jvm_mirror_1 <- function(this, width) {
        pointFactory <- PointFactory.jm_getInstance_0()
        halfWidth <- (JR.shr(width, 1))
        newBasicArrayList <- BasicArrayListD.jnew_0()
        secondPoint <- NULL
        newX <- 0
        point <- NULL
        size <- JR.send(this$pointBasicArrayList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            secondPoint <- JR.aget(JR.get(this$pointBasicArrayList, "objectArray"), index)
            if (JR.send(secondPoint, "jm_getX_0") != 1000) {
                newX <- 0
                if (JR.send(secondPoint, "jm_getX_0") > halfWidth) {
                    newX <- JR.i32(halfWidth - (JR.i32(JR.send(secondPoint, "jm_getX_0") - halfWidth)))
                } else {
                    newX <- JR.i32(halfWidth + (JR.i32(halfWidth - JR.send(secondPoint, "jm_getX_0"))))
                }
                point <- JR.send(pointFactory, "jm_createXY_2", newX, JR.send(secondPoint, "jm_getY_0"))
                JR.send(newBasicArrayList, "jm_add_1", point)
            } else {
                JR.send(newBasicArrayList, "jm_add_1", secondPoint)
            }
                index <- JR.i32(index + 1)
            }
        }
        this$pointBasicArrayList <- newBasicArrayList
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_mirror_1", BasicGraphicsPipeline.jvm_mirror_1)

BasicGraphicsPipeline.jvm_getMatrix_0 <- function(this) {
        return(this$pointBasicArrayList)
}
JR.defineMethod(BasicGraphicsPipeline.jclass, "jm_getMatrix_0", BasicGraphicsPipeline.jvm_getMatrix_0)



