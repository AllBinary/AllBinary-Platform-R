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

VectorAnimation.jclass <- JR.newClass("VectorAnimation", function() IndexedAnimation.jclass, function() list(VectorAnimationInterface.jclass),
    list(currentPoints = NULL, circularIndexUtil = NULL), FALSE)
VectorAnimation.jclinitDone <- FALSE
VectorAnimation.jclinit <- function() {
    if (!VectorAnimation.jclinitDone) {
        VectorAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorAnimation.jfields <- function(this) {
    this$currentPoints <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY_ARRAY")
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(0)
    invisible(NULL)
}

VectorAnimation.jinit_3 <- function(this, currentPoints, basicColor, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        VectorAnimation.jfields(this)
        JR.send(this, "jm_setPoints_1", currentPoints)
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
VectorAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(VectorAnimation.jclass); VectorAnimation.jinit_3(this, jp1, jp2, jp3); this }

VectorAnimation.jm_createVectorAnimation_3 <- function(currentPoints2, basicColor, animationBehavior) {
        currentPoints <- JR.newArray(0, 1, JR.alength(currentPoints2), 2)
        size <- JR.alength(currentPoints2)
        {
            index <- 0
            while (index < size) {
            JR.aset(JR.aget(JR.aget(currentPoints, 0), index), 0, JR.aget(JR.aget(currentPoints2, index), 0))
            JR.aset(JR.aget(JR.aget(currentPoints, 0), index), 1, JR.aget(JR.aget(currentPoints2, index), 1))
                index <- JR.i32(index + 1)
            }
        }
        return(VectorAnimation.jnew_3(currentPoints, basicColor, animationBehavior))
}

VectorAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getBasicColorP_0")) || JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(VectorAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
        if (changed) {
            JR.send(this, "jm_updateModifiers_0")
        }
}
JR.defineMethod(VectorAnimation.jclass, "jm_setBasicColorP_1", VectorAnimation.jvm_setBasicColorP_1)

VectorAnimation.jvm_changeBasicColor_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getChangeBasicColor_0")) || JR.send(JR.send(this, "jm_getChangeBasicColor_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(VectorAnimation.jclass, this, "jm_changeBasicColor_1", basicColor)
        if (changed) {
            JR.send(this, "jm_updateModifiers_0")
        }
}
JR.defineMethod(VectorAnimation.jclass, "jm_changeBasicColor_1", VectorAnimation.jvm_changeBasicColor_1)

VectorAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        changed <- FALSE
        if (!JR.same(this$alphaP, alpha)) {
            changed <- TRUE
        }
        JR.sendSuper(VectorAnimation.jclass, this, "jm_setAlpha_1", alpha)
        if (changed) {
            JR.send(this, "jm_updateModifiers_0")
        }
}
JR.defineMethod(VectorAnimation.jclass, "jm_setAlpha_1", VectorAnimation.jvm_setAlpha_1)

VectorAnimation.jvm_setScale_2 <- function(this, scaleX, scaleY) {
}
JR.defineMethod(VectorAnimation.jclass, "jm_setScale_2", VectorAnimation.jvm_setScale_2)

VectorAnimation.jvm_setMaxScale_2 <- function(this, maxScaleX, maxScaleY) {
}
JR.defineMethod(VectorAnimation.jclass, "jm_setMaxScale_2", VectorAnimation.jvm_setMaxScale_2)

VectorAnimation.jvm_updateModifiers_0 <- function(this) {
}
JR.defineMethod(VectorAnimation.jclass, "jm_updateModifiers_0", VectorAnimation.jvm_updateModifiers_0)

VectorAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(VectorAnimation.jclass, "jm_getAnimationSize_0", VectorAnimation.jvm_getAnimationSize_0)

VectorAnimation.jvm_getSize_0 <- function(this) {
        return(JR.alength(this$currentPoints))
}
JR.defineMethod(VectorAnimation.jclass, "jm_getSize_0", VectorAnimation.jvm_getSize_0)

VectorAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(VectorAnimation.jclass, "jm_setSequence_1", VectorAnimation.jvm_setSequence_1)

VectorAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(VectorAnimation.jclass, "jm_getSequence_0", VectorAnimation.jvm_getSequence_0)

VectorAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(VectorAnimation.jclass, "jm_nextFrame_0", VectorAnimation.jvm_nextFrame_0)

VectorAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_previous_0")
}
JR.defineMethod(VectorAnimation.jclass, "jm_previousFrame_0", VectorAnimation.jvm_previousFrame_0)

VectorAnimation.jvm_paintVectors_3 <- function(this, graphics, x, y) {
        jcaught1 <- tryCatch({
            nextPointX <- 0
            nextPointY <- 0
            nextPoint <- NULL
            point <- NULL
            currentPointsFrame <- JR.aget(this$currentPoints, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
            size <- JR.alength(currentPointsFrame)
            index <- JR.i32(size - 2)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                nextPoint <- JR.aget(currentPointsFrame, index)
                point <- JR.aget(currentPointsFrame, JR.i32(index + 1))
                nextPointX <- JR.aget(nextPoint, 0)
                nextPointY <- JR.aget(nextPoint, 1)
                if (nextPointX != 1000) {
                    JR.send(graphics, "jm_drawLine_4", JR.i32(JR.aget(point, 0) + x), JR.i32(JR.aget(point, 1) + y), JR.i32(nextPointX + x), JR.i32(nextPointY + y))
                } else {
                    index <- JR.i32(index - 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "paintVectors", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VectorAnimation.jclass, "jm_paintVectors_3", VectorAnimation.jvm_paintVectors_3)

VectorAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, this$basicColor)
        JR.send(this, "jm_paintVectors_3", graphics, x, y)
}
JR.defineMethod(VectorAnimation.jclass, "jm_paintXY_3", VectorAnimation.jvm_paintXY_3)

VectorAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getIndex_0"))
}
JR.defineMethod(VectorAnimation.jclass, "jm_getFrame_0", VectorAnimation.jvm_getFrame_0)

VectorAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
}
JR.defineMethod(VectorAnimation.jclass, "jm_setFrame_1", VectorAnimation.jvm_setFrame_1)

VectorAnimation.jvm_getPoints_1 <- function(this, frame) {
        return(JR.aget(this$currentPoints, frame))
}
JR.defineMethod(VectorAnimation.jclass, "jm_getPoints_1", VectorAnimation.jvm_getPoints_1)

VectorAnimation.jvm_setPoints_1 <- function(this, currentPoints) {
        this$currentPoints <- currentPoints
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(currentPoints))
}
JR.defineMethod(VectorAnimation.jclass, "jm_setPoints_1", VectorAnimation.jvm_setPoints_1)

VectorAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(VectorAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(VectorAnimation.jclass, "jm_getBasicColorP_0", VectorAnimation.jvm_getBasicColorP_0)



