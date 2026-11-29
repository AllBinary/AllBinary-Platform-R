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
# package org.allbinary.game.ag.ai.scroller

FlockingAI.jclass <- JR.newClass("FlockingAI", function() BasicAI.jclass, function() list(),
    list(allowedDistance = 0), FALSE)
FlockingAI.jclinitDone <- FALSE
FlockingAI.jclinit <- function() {
    if (!FlockingAI.jclinitDone) {
        FlockingAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FlockingAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FlockingAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        FlockingAI.jfields(this)
        allowedDistance <- JR.send(hashtable, "jm_get_1", BasePatrolAI.jstatic_MAX_DISTANCE())
        this$allowedDistance <- JR.send(allowedDistance, "jm_intValue_0")
    invisible(this)
}
FlockingAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(FlockingAI.jclass); FlockingAI.jinit_3(this, jp1, jp2, jp3); this }

FlockingAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        maxDistance <- 0
        farAllbinaryLayer <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
        groupLayerManagerListener <- GroupLayerManagerListener.jm_getInstance_0()
        list <- JR.send(groupLayerManagerListener, "jm_getList_1", JR.get(BasicGroupFactory.jm_getInstance_0(), "ENEMY"))
        size <- JR.send(list, "jm_size_0")
        allBinaryLayer <- NULL
        ownerLayerInterface <- NULL
        {
            index <- 0
            while (index < size) {
            allBinaryLayer <- JR.send(list, "jm_get_1", index)
            if (JR.send(allBinaryLayer, "jm_getType_0") != WeaponLayer.jm_getStaticType_0()) {
                distance <- JR.send(this, "jm_getXYDistance_1", allBinaryLayer)
                if (distance > maxDistance) {
                    maxDistance <- distance
                    farAllbinaryLayer <- allBinaryLayer
                    if (distance > this$allowedDistance) {
                        break
                    }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        if (maxDistance > this$allowedDistance) {
            if (!JR.same(farAllbinaryLayer, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())) {
                ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
                if (JR.send(farAllbinaryLayer, "jm_getXP_0") < JR.send(ownerLayerInterface, "jm_getXP_0")) {
                    JR.send(this, "jm_processKeyAI_1", Canvas.jstatic_LEFT())
                } else if (JR.send(farAllbinaryLayer, "jm_getXP_0") > JR.send(ownerLayerInterface, "jm_getXP_0")) {
                    JR.send(this, "jm_processKeyAI_1", Canvas.jstatic_RIGHT())
                } else if (JR.send(farAllbinaryLayer, "jm_getYP_0") > JR.send(ownerLayerInterface, "jm_getYP_0")) {
                    JR.send(this, "jm_processKeyAI_1", Canvas.jstatic_UP())
                } else if (JR.send(farAllbinaryLayer, "jm_getYP_0") < JR.send(ownerLayerInterface, "jm_getYP_0")) {
                    JR.send(this, "jm_processKeyAI_1", Canvas.jstatic_DOWN())
                }
            }
        }
}
JR.defineMethod(FlockingAI.jclass, "jm_processAI_1", FlockingAI.jvm_processAI_1)

FlockingAI.jvm_getXYDistance_1 <- function(this, allBinaryLayer) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        xTotalDistance <- JR.i32((JR.i32(JR.send(allBinaryLayer, "jm_getXP_0") + JR.send(allBinaryLayer, "jm_getHalfWidth_0"))) - (JR.i32(JR.send(ownerLayerInterface, "jm_getXP_0") + JR.send(ownerLayerInterface, "jm_getHalfWidth_0"))))
        yTotalDistance <- JR.i32((JR.i32(JR.send(allBinaryLayer, "jm_getYP_0") + JR.send(allBinaryLayer, "jm_getHalfHeight_0"))) - (JR.i32(JR.send(ownerLayerInterface, "jm_getYP_0") + JR.send(ownerLayerInterface, "jm_getHalfHeight_0"))))
        mathUtil <- MathUtil.jm_getInstance_0()
        totalDistance <- JR.i32(JR.send(mathUtil, "jm_abs_1", xTotalDistance) + JR.send(mathUtil, "jm_abs_1", yTotalDistance))
        return(totalDistance)
}
JR.defineMethod(FlockingAI.jclass, "jm_getXYDistance_1", FlockingAI.jvm_getXYDistance_1)



