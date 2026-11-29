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

VectorRotationGenerator.jclass <- JR.newClass("VectorRotationGenerator", function() JObject.jclass, function() list(),
    list(logUtil = NULL, vectorAnimationUtil = NULL, angleFactory = NULL), FALSE)
VectorRotationGenerator.jcell_instance <- NULL
VectorRotationGenerator.jclinitDone <- FALSE
VectorRotationGenerator.jclinit <- function() {
    if (!VectorRotationGenerator.jclinitDone) {
        VectorRotationGenerator.jclinitDone <<- TRUE
        VectorRotationGenerator.jcell_instance <<- VectorRotationGenerator.jnew_0()
    }
    invisible(NULL)
}
VectorRotationGenerator.jstatic_instance <- function() { VectorRotationGenerator.jclinit(); VectorRotationGenerator.jcell_instance }
VectorRotationGenerator.jsetstatic_instance <- function(jvalue) { VectorRotationGenerator.jclinit(); VectorRotationGenerator.jcell_instance <<- jvalue; invisible(jvalue) }

VectorRotationGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$vectorAnimationUtil <- VectorAnimationUtil.jm_getInstance_0()
    this$angleFactory <- AngleFactory.jm_getInstance_0()
    invisible(NULL)
}

VectorRotationGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorRotationGenerator.jfields(this)
    invisible(this)
}
VectorRotationGenerator.jnew_0 <- function() { this <- JR.newObject(VectorRotationGenerator.jclass); VectorRotationGenerator.jinit_0(this); this }

VectorRotationGenerator.jm_getInstance_0 <- function() {
        return(VectorRotationGenerator.jstatic_instance())
}

VectorRotationGenerator.jvm_getInstance_1 <- function(this, vectorRotationInfo) {
        return(JR.send(this, "jm_getInstanceFrames_4", JR.send(vectorRotationInfo, "jm_getWidth_0"), JR.send(vectorRotationInfo, "jm_getHeight_0"), JR.send(vectorRotationInfo, "jm_getPoints_0"), JR.send(vectorRotationInfo, "jm_getTotalFrames_0")))
}
JR.defineMethod(VectorRotationGenerator.jclass, "jm_getInstance_1", VectorRotationGenerator.jvm_getInstance_1)

VectorRotationGenerator.jvm_getInstanceFrames_4 <- function(this, width, height, points, frames) {
        jcaught1 <- tryCatch({
            totalAngle <- JR.get(this$angleFactory, "TOTAL_ANGLE")
            angleIncrement <- JR.idiv(totalAngle, frames)
            pointsBasicArrayList <- BasicArrayListS.jnew_1(JR.idiv(totalAngle, angleIncrement))
            pointBasicArrayList <- BasicArrayListS.jnew_1(JR.alength(points))
            pointFactory <- PointFactory.jm_getInstance_0()
            size <- JR.alength(points)
            {
                index <- 0
                while (index < size) {
                JR.send(pointBasicArrayList, "jm_add_1", JR.send(pointFactory, "jm_createXY_2", JR.aget(JR.aget(points, index), 0), JR.aget(JR.aget(points, index), 1)))
                    index <- JR.i32(index + 1)
                }
            }
            index <- 0
            while (index < totalAngle) {
                JR.send(pointsBasicArrayList, "jm_add_1", JR.send(this, "jm_getListAtAngle_4", width, height, pointBasicArrayList, JR.send(this$angleFactory, "jm_getAt_1", index)))
                index <- JR.i32(index + (angleIncrement))
            }
            newPoints <- JR.send(this$vectorAnimationUtil, "jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2", pointsBasicArrayList, JR.send(pointBasicArrayList, "jm_size_0"))
            return(newPoints)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            return(JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY_ARRAY"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VectorRotationGenerator.jclass, "jm_getInstanceFrames_4", VectorRotationGenerator.jvm_getInstanceFrames_4)

VectorRotationGenerator.jvm_getListAtAngle_4 <- function(this, width, height, pointBasicArrayList, angle) {
        graphicsPipe <- BasicGraphicsPipeline.jnew_1(pointBasicArrayList)
        JR.send(graphicsPipe, "jm_createMatrix_0")
        JR.send(graphicsPipe, "jm_translate_2", JR.i32(-(JR.shr(width, 1))), JR.i32(-(JR.shr(height, 1))))
        JR.send(graphicsPipe, "jm_rotateToAngle_1", angle)
        JR.send(graphicsPipe, "jm_translate_2", (JR.shr(width, 1)), (JR.shr(height, 1)))
        return(JR.send(graphicsPipe, "jm_getMatrix_0"))
}
JR.defineMethod(VectorRotationGenerator.jclass, "jm_getListAtAngle_4", VectorRotationGenerator.jvm_getListAtAngle_4)



