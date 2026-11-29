# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

CollidableUnitBehavior.jclass <- JR.newClass("CollidableUnitBehavior", function() CollidableRTSBehavior.jclass, function() list(),
    list(layerPartialCellPositionsUtil = NULL, simpleSteeringVisitor = NULL), FALSE)
CollidableUnitBehavior.jclinitDone <- FALSE
CollidableUnitBehavior.jclinit <- function() {
    if (!CollidableUnitBehavior.jclinitDone) {
        CollidableUnitBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableUnitBehavior.jfields <- function(this) {
    this$layerPartialCellPositionsUtil <- LayerPartialCellPositionsUtil.jm_getInstance_0()
    this$simpleSteeringVisitor <- CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0()
    invisible(NULL)
}

CollidableUnitBehavior.jinit_1 <- function(this, collidable) {
        CollidableRTSBehavior.jinit_1(this, collidable)
        CollidableUnitBehavior.jfields(this)
    invisible(this)
}
CollidableUnitBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableUnitBehavior.jclass); CollidableUnitBehavior.jinit_1(this, jp1); this }

CollidableUnitBehavior.jvm_collideNone_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        JR.send(this, "jm_chase_2", ownerLayer, collidableInterfaceCompositeInterface)
        rtsLayer <- collidableInterfaceCompositeInterface
        if (JR.send(rtsLayer, "jm_getType_0") == UnitLayer.jm_getStaticType_0()) {
            JR.send(this, "jm_collideUnit_2", ownerLayer, rtsLayer)
        }
}
JR.defineMethod(CollidableUnitBehavior.jclass, "jm_collideNone_2", CollidableUnitBehavior.jvm_collideNone_2)

CollidableUnitBehavior.jvm_steer_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ownerUnitLayer <- ownerLayer
        unitLayer <- collidableInterfaceCompositeInterface
        angleInfo2 <- JR.send(JR.send(unitLayer, "jm_getRotationAnimationInterface_0"), "jm_getAngleInfoP_0")
        angleInfo <- JR.send(JR.send(ownerUnitLayer, "jm_getRotationAnimationInterface_0"), "jm_getAngleInfoP_0")
        angle <- JR.i32(JR.send(angleInfo, "jm_getAngle_0") - JR.send(angleInfo2, "jm_getAngle_0"))
        if (angle < 90 || angle > 270) {
            return(TRUE)
        } else if (angle >= 90 || angle <= 270) {
            JR.send(JR.send(ownerUnitLayer, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForKey_2", ownerUnitLayer, Canvas.jstatic_RIGHT()))
            return(FALSE)
        }
        JR.throw(Exception.jnew_1("Error"))
}
JR.defineMethod(CollidableUnitBehavior.jclass, "jm_steer_2", CollidableUnitBehavior.jvm_steer_2)

CollidableUnitBehavior.jvm_chase_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        rtsLayer <- collidableInterfaceCompositeInterface
        if (JR.send(rtsLayer, "jm_getType_0") == UnitLayer.jm_getStaticType_0()) {
            if (!JR.send(JR.send(this$simpleSteeringVisitor, "jm_getList_0"), "jm_contains_1", collidableInterfaceCompositeInterface)) {
                JR.send(JR.send(this$simpleSteeringVisitor, "jm_getList_0"), "jm_add_1", collidableInterfaceCompositeInterface)
            }
            ownerUnitLayer <- ownerLayer
            list <- JR.send(JR.send(ownerUnitLayer, "jm_getUnitWaypointBehavior_0"), "jm_getSteeringVisitorList_0")
            if (!JR.send(list, "jm_contains_1", this$simpleSteeringVisitor)) {
                JR.send(list, "jm_add_1", this$simpleSteeringVisitor)
            }
        }
}
JR.defineMethod(CollidableUnitBehavior.jclass, "jm_chase_2", CollidableUnitBehavior.jvm_chase_2)

CollidableUnitBehavior.jvm_collideUnit_2 <- function(this, ownerLayer, unitLayer) {
        ownerUnitLayer <- ownerLayer
        partialPositionList <- UnitLayer.jm_getPartialpositionlist_0()
        geographicMapCompositeInterface <- JR.get(ownerUnitLayer, "allBinaryGameLayerManagerP")
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        basicGeographicMap <- geographicMapInterface
        dropCellPositionHistory <- DropCellPositionHistory.jm_getInstance_0()
        tiledLayerUtil <- TiledLayerUtil.jm_getInstance_0()
        tiledLayer <- JR.send(basicGeographicMap, "jm_getAllBinaryTiledLayer_0")
        if (JR.send(ownerLayer, "jm_getXP_0") < JR.send(unitLayer, "jm_getXP_0") && JR.send(ownerLayer, "jm_getX2_0") > JR.send(unitLayer, "jm_getXP_0")) {
            diff <- JR.i32(JR.send(ownerLayer, "jm_getWidth_0") + 1)
            JR.send(this$layerPartialCellPositionsUtil, "jm_getAllDXY_5", basicGeographicMap, ownerLayer, JR.i32(-diff), 0, partialPositionList)
            if (!JR.send(dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", partialPositionList)) {
                x <- JR.i32(JR.send(unitLayer, "jm_getXP_0") - diff)
                y <- JR.send(ownerLayer, "jm_getYP_0")
                x <- JR.send(tiledLayerUtil, "jm_keepOnMapX_3", tiledLayer, x, JR.send(ownerLayer, "jm_getWidth_0"))
                y <- JR.send(tiledLayerUtil, "jm_keepOnMapY_3", tiledLayer, y, JR.send(ownerLayer, "jm_getHeight_0"))
                JR.send(ownerLayer, "jm_setPosition_3", x, y, JR.send(ownerLayer, "jm_getZP_0"))
            }
            JR.send(this$layerPartialCellPositionsUtil, "jm_getAllDXY_5", basicGeographicMap, unitLayer, diff, 0, partialPositionList)
            if (!JR.send(dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", partialPositionList)) {
                x <- JR.i32(JR.send(unitLayer, "jm_getXP_0") + diff)
                y <- JR.send(unitLayer, "jm_getYP_0")
                x <- JR.send(tiledLayerUtil, "jm_keepOnMapX_3", tiledLayer, x, JR.send(unitLayer, "jm_getWidth_0"))
                y <- JR.send(tiledLayerUtil, "jm_keepOnMapY_3", tiledLayer, y, JR.send(unitLayer, "jm_getHeight_0"))
                JR.send(unitLayer, "jm_setPosition_3", x, y, JR.send(unitLayer, "jm_getZP_0"))
            }
        }
        if (JR.send(ownerLayer, "jm_getYP_0") < JR.send(unitLayer, "jm_getYP_0") && JR.send(ownerLayer, "jm_getY2_0") > JR.send(unitLayer, "jm_getYP_0")) {
            diff <- JR.i32(JR.send(ownerLayer, "jm_getHeight_0") + 1)
            JR.send(this$layerPartialCellPositionsUtil, "jm_getAllDXY_5", basicGeographicMap, ownerLayer, 0, JR.i32(-diff), partialPositionList)
            if (!JR.send(dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", partialPositionList)) {
                x <- JR.send(ownerLayer, "jm_getXP_0")
                y <- JR.i32(JR.send(unitLayer, "jm_getYP_0") - diff)
                x <- JR.send(tiledLayerUtil, "jm_keepOnMapX_3", tiledLayer, x, JR.send(ownerLayer, "jm_getWidth_0"))
                y <- JR.send(tiledLayerUtil, "jm_keepOnMapY_3", tiledLayer, y, JR.send(ownerLayer, "jm_getHeight_0"))
                JR.send(ownerLayer, "jm_setPosition_3", x, y, JR.send(ownerLayer, "jm_getZP_0"))
            }
            JR.send(this$layerPartialCellPositionsUtil, "jm_getAllDXY_5", basicGeographicMap, unitLayer, 0, diff, partialPositionList)
            if (!JR.send(dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", partialPositionList)) {
                x <- JR.send(unitLayer, "jm_getXP_0")
                y <- JR.i32(JR.send(unitLayer, "jm_getYP_0") + diff)
                x <- JR.send(tiledLayerUtil, "jm_keepOnMapX_3", tiledLayer, x, JR.send(unitLayer, "jm_getWidth_0"))
                y <- JR.send(tiledLayerUtil, "jm_keepOnMapY_3", tiledLayer, y, JR.send(unitLayer, "jm_getHeight_0"))
                JR.send(unitLayer, "jm_setPosition_3", x, y, JR.send(unitLayer, "jm_getZP_0"))
            }
        }
}
JR.defineMethod(CollidableUnitBehavior.jclass, "jm_collideUnit_2", CollidableUnitBehavior.jvm_collideUnit_2)

CollidableUnitBehavior_SimpleSteeringVisitor.jclass <- JR.newClass("CollidableUnitBehavior_SimpleSteeringVisitor", function() SteeringVisitor.jclass, function() list(),
    list(), FALSE)
CollidableUnitBehavior_SimpleSteeringVisitor.jclinitDone <- FALSE
CollidableUnitBehavior_SimpleSteeringVisitor.jclinit <- function() {
    if (!CollidableUnitBehavior_SimpleSteeringVisitor.jclinitDone) {
        CollidableUnitBehavior_SimpleSteeringVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableUnitBehavior_SimpleSteeringVisitor.jfields <- function(this) {
    invisible(NULL)
}
CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 <- function(this) {
    SteeringVisitor.jinit_0(this)
    CollidableUnitBehavior_SimpleSteeringVisitor.jfields(this)
    invisible(this)
}
CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0 <- function() { this <- JR.newObject(CollidableUnitBehavior_SimpleSteeringVisitor.jclass); CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0(this); this }

CollidableUnitBehavior_SimpleSteeringVisitor.jvm_visit_1 <- function(this, anyType) {
            logUtil <- LogUtil.jm_getInstance_0()
            jcaught1 <- tryCatch({
                ownerLayer <- anyType
                if (JR.send(JR.send(this, "jm_getList_0"), "jm_size_0") > 0) {
                    allbinaryLayer <- JR.send(JR.send(this, "jm_getList_0"), "jm_get_1", 0)
                    clear <- JR.send(this, "jm_steer_2", ownerLayer, allbinaryLayer)
                    if (clear) {
                        JR.send(JR.send(this, "jm_getList_0"), "jm_clear_0")
                        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                    }
                    return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
                }
                return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "visit", e)
                return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(CollidableUnitBehavior_SimpleSteeringVisitor.jclass, "jm_visit_1", CollidableUnitBehavior_SimpleSteeringVisitor.jvm_visit_1)




