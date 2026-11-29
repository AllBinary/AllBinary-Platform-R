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

VectorExplosionGenerator.jclass <- JR.newClass("VectorExplosionGenerator", function() JObject.jclass, function() list(),
    list(RANDOM = NULL, ROTATION = NULL, vectorAnimationUtil = NULL, randomRotationFactory = NULL), FALSE)
VectorExplosionGenerator.jcell_instance <- NULL
VectorExplosionGenerator.jclinitDone <- FALSE
VectorExplosionGenerator.jclinit <- function() {
    if (!VectorExplosionGenerator.jclinitDone) {
        VectorExplosionGenerator.jclinitDone <<- TRUE
        VectorExplosionGenerator.jcell_instance <<- VectorExplosionGenerator.jnew_0()
    }
    invisible(NULL)
}
VectorExplosionGenerator.jstatic_instance <- function() { VectorExplosionGenerator.jclinit(); VectorExplosionGenerator.jcell_instance }
VectorExplosionGenerator.jsetstatic_instance <- function(jvalue) { VectorExplosionGenerator.jclinit(); VectorExplosionGenerator.jcell_instance <<- jvalue; invisible(jvalue) }

VectorExplosionGenerator.jfields <- function(this) {
    this$RANDOM <- VectorExplosionType.jnew_0()
    this$ROTATION <- VectorExplosionType.jnew_0()
    this$vectorAnimationUtil <- VectorAnimationUtil.jm_getInstance_0()
    this$randomRotationFactory <- RandomRotationFactory.jm_getInstance_0()
    invisible(NULL)
}

VectorExplosionGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorExplosionGenerator.jfields(this)
    invisible(this)
}
VectorExplosionGenerator.jnew_0 <- function() { this <- JR.newObject(VectorExplosionGenerator.jclass); VectorExplosionGenerator.jinit_0(this); this }

VectorExplosionGenerator.jm_getInstance_0 <- function() {
        return(VectorExplosionGenerator.jstatic_instance())
}

VectorExplosionGenerator.jvm_createList_3 <- function(this, list, howMuch, type) {
        point <- NULL
        size <- JR.send(list, "jm_size_0")
        points <- JR.newArray(0, size, 2)
        {
            index <- 0
            while (index < size) {
            point <- JR.aget(JR.get(list, "objectArray"), index)
            JR.aset(JR.aget(points, index), 0, JR.send(point, "jm_getX_0"))
            JR.aset(JR.aget(points, index), 1, JR.send(point, "jm_getY_0"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.send(this, "jm_createListFromPoints_4", list, points, howMuch, type))
}
JR.defineMethod(VectorExplosionGenerator.jclass, "jm_createList_3", VectorExplosionGenerator.jvm_createList_3)

VectorExplosionGenerator.jvm_getInstance_3 <- function(this, points, howMuch, type) {
        pointsBasicArrayList <- JR.send(this, "jm_getInstanceStartFrame_4", points, howMuch, type, TRUE)
        tempBasicArrayList <- JR.aget(JR.get(pointsBasicArrayList, "objectArray"), 0)
        newPoints <- JR.send(this$vectorAnimationUtil, "jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2", pointsBasicArrayList, JR.send(tempBasicArrayList, "jm_size_0"))
        return(newPoints)
}
JR.defineMethod(VectorExplosionGenerator.jclass, "jm_getInstance_3", VectorExplosionGenerator.jvm_getInstance_3)

VectorExplosionGenerator.jvm_getInstanceStartFrame_4 <- function(this, points, howMuch, type, startFrame) {
        jcaught1 <- tryCatch({
            pointsBasicArrayList <- BasicArrayListS.jnew_1(howMuch)
            JR.send(pointsBasicArrayList, "jm_add_1", JR.send(this, "jm_createPointsBasicArrayList_1", points))
            frameIndex <- 0
            tempBasicArrayList <- NULL
            pointBasicArrayList <- NULL
            while (frameIndex < howMuch) {
                tempBasicArrayList <- JR.aget(JR.get(pointsBasicArrayList, "objectArray"), frameIndex)
                pointBasicArrayList <- JR.send(this, "jm_createListFromPoints_4", tempBasicArrayList, points, howMuch, type)
                JR.send(pointsBasicArrayList, "jm_add_1", pointBasicArrayList)
                frameIndex <- JR.i32(frameIndex + 1)
            }
            if (!startFrame) {
                JR.send(pointsBasicArrayList, "jm_removeAt_1", 0)
            }
            return(pointsBasicArrayList)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VectorExplosionGenerator.jclass, "jm_getInstanceStartFrame_4", VectorExplosionGenerator.jvm_getInstanceStartFrame_4)

VectorExplosionGenerator.jvm_createListFromPoints_4 <- function(this, tempBasicArrayList, points, howMuch, type) {
        index <- 0
        pointBasicArrayList <- BasicArrayListD.jnew_0()
        sectionBasicArrayList <- NULL
        while (index < JR.alength(points)) {
            sectionBasicArrayList <- BasicArrayListD.jnew_0()
            while (!JR.same(JR.aget(JR.aget(points, index), 0), 1000)) {
                JR.send(sectionBasicArrayList, "jm_add_1", JR.aget(JR.get(tempBasicArrayList, "objectArray"), index))
                index <- JR.i32(index + 1)
                if (index >= JR.alength(points)) {
                    break
                }
            }
            sectionBasicArrayList <- RandomTranslation.jm_getInstance_2(sectionBasicArrayList, howMuch)
            if (JR.same(type, this$ROTATION)) {
                sectionBasicArrayList <- JR.send(this$randomRotationFactory, "jm_getInstanceList_2", sectionBasicArrayList, howMuch)
            }
            size <- JR.send(sectionBasicArrayList, "jm_size_0")
            {
                index2 <- 0
                while (index2 < size) {
                JR.send(pointBasicArrayList, "jm_add_1", JR.aget(JR.get(sectionBasicArrayList, "objectArray"), index2))
                    index2 <- JR.i32(index2 + 1)
                }
            }
            if (index >= JR.alength(points)) {
                break
            } else if (JR.same(JR.aget(JR.aget(points, index), 0), 1000)) {
                JR.send(pointBasicArrayList, "jm_add_1", JR.aget(JR.get(tempBasicArrayList, "objectArray"), index))
                index <- JR.i32(index + 1)
            }
        }
        return(pointBasicArrayList)
}
JR.defineMethod(VectorExplosionGenerator.jclass, "jm_createListFromPoints_4", VectorExplosionGenerator.jvm_createListFromPoints_4)

VectorExplosionGenerator.jvm_createPointsBasicArrayList_1 <- function(this, points) {
        if (JR.alength(points) == 0) {
            JR.throw(Exception.jnew_1("Not Points Provided"))
        }
        firstPointBasicArrayList <- BasicArrayListS.jnew_1(JR.alength(points))
        pointFactory <- PointFactory.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(points)) {
            JR.send(firstPointBasicArrayList, "jm_add_1", JR.send(pointFactory, "jm_createXY_2", JR.aget(JR.aget(points, index), 0), JR.aget(JR.aget(points, index), 1)))
                index <- JR.i32(index + 1)
            }
        }
        return(firstPointBasicArrayList)
}
JR.defineMethod(VectorExplosionGenerator.jclass, "jm_createPointsBasicArrayList_1", VectorExplosionGenerator.jvm_createPointsBasicArrayList_1)



