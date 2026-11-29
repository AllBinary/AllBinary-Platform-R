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
# package org.allbinary.game.layer.geographic.map

MiniMapLayer.jclass <- JR.newClass("MiniMapLayer", function() AllBinaryLayer.jclass, function() list(GeographicMapCellPositionEventListenerInterface.jclass),
    list(allBinaryTiledLayer = NULL, geographicMapCellPositionFactory = NULL, list = NULL, basicColorList = NULL, positionList = NULL, animationInterface = NULL), FALSE)
MiniMapLayer.jclinitDone <- FALSE
MiniMapLayer.jclinit <- function() {
    if (!MiniMapLayer.jclinitDone) {
        MiniMapLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MiniMapLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MiniMapLayer.jinit_2 <- function(this, geographicMapInterface, viewPosition) {
        AllBinaryLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Rectangle.jnew_3(JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", 0, JR.send(viewPosition, "jm_getY_0")), JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getWidth_0"), JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getHeight_0")), viewPosition)
        MiniMapLayer.jfields(this)
        this$allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        this$geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        this$animationInterface <- CircleFilledAnimation.jnew_3(JR.send(this$allBinaryTiledLayer, "jm_getCellWidth_0"), JR.send(this$allBinaryTiledLayer, "jm_getCellHeight_0"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
        this$list <- BasicArrayListD.jnew_0()
        this$basicColorList <- BasicArrayListD.jnew_0()
        this$positionList <- BasicArrayListD.jnew_0()
        JR.send(GeographicMapCellPositionEventHandler.jm_getInstance_0(), "jm_addListener_1", this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
MiniMapLayer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MiniMapLayer.jclass); MiniMapLayer.jinit_2(this, jp1, jp2); this }

MiniMapLayer.jvm_init_0 <- function(this) {
        JR.send(this$allBinaryTiledLayer, "jm_setPosition_3", this$x, this$y, this$z)
}
JR.defineMethod(MiniMapLayer.jclass, "jm_init_0", MiniMapLayer.jvm_init_0)

MiniMapLayer.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(MiniMapLayer.jclass, "jm_onEvent_1", MiniMapLayer.jvm_onEvent_1)

MiniMapLayer.jvm_onRemoveGeographicMapCellPositionEvent_1 <- function(this, geographicMapCellPositionEvent) {
        colorCompositeInterface <- JR.send(geographicMapCellPositionEvent, "jm_getSource_0")
        index <- JR.send(this$list, "jm_indexOf_1", colorCompositeInterface)
        if (index >= 0) {
            JR.send(this$list, "jm_removeAt_1", index)
            JR.send(this$basicColorList, "jm_removeAt_1", index)
            JR.send(this$positionList, "jm_removeAt_1", index)
        }
}
JR.defineMethod(MiniMapLayer.jclass, "jm_onRemoveGeographicMapCellPositionEvent_1", MiniMapLayer.jvm_onRemoveGeographicMapCellPositionEvent_1)

MiniMapLayer.jvm_onGeographicMapCellPositionEvent_1 <- function(this, geographicMapCellPositionEvent) {
        colorCompositeInterface <- JR.send(geographicMapCellPositionEvent, "jm_getSource_0")
        layerIndex <- JR.i32(-1)
        size <- JR.send(this$list, "jm_size_0")
        nextColorCompositeInterface <- NULL
        {
            index <- 0
            while (index < size) {
            nextColorCompositeInterface <- JR.send(this$list, "jm_get_1", index)
            if (JR.same(nextColorCompositeInterface, colorCompositeInterface)) {
                layerIndex <- index
                break
            }
                index <- JR.i32(index + 1)
            }
        }
        geographicMapCellPosition <- JR.send(this$geographicMapCellPositionFactory, "jm_getInstance_1", JR.send(geographicMapCellPositionEvent, "jm_getGeographicMapCellPosition_0"))
        point <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
        if (layerIndex == JR.i32(-1)) {
            JR.send(this$list, "jm_add_1", colorCompositeInterface)
            basicColor <- JR.send(colorCompositeInterface, "jm_getBasicColorP_0")
            JR.send(this$basicColorList, "jm_add_1", basicColor)
            JR.send(this$positionList, "jm_add_1", point)
            layerIndex <- JR.i32(JR.send(this$basicColorList, "jm_size_0") - 1)
        } else {
            JR.send(this$positionList, "jm_set_2", layerIndex, point)
        }
}
JR.defineMethod(MiniMapLayer.jclass, "jm_onGeographicMapCellPositionEvent_1", MiniMapLayer.jvm_onGeographicMapCellPositionEvent_1)

MiniMapLayer.jvm_paintDots_1 <- function(this, graphics) {
        localPositionList <- this$positionList
        localBasicColorList <- this$basicColorList
        length <- JR.send(localPositionList, "jm_size_0")
        point <- NULL
        basicColor <- NULL
        {
            index <- length
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            point <- JR.send(localPositionList, "jm_get_1", index)
            basicColor <- JR.send(localBasicColorList, "jm_get_1", index)
            JR.send(graphics, "jm_setColor_1", JR.send(basicColor, "jm_intValue_0"))
            JR.send(this$animationInterface, "jm_setBasicColorP_1", basicColor)
            JR.send(this$animationInterface, "jm_paintXY_3", graphics, JR.i32(JR.send(point, "jm_getX_0") + this$x), JR.i32(JR.send(point, "jm_getY_0") + this$y))
            }
        }
}
JR.defineMethod(MiniMapLayer.jclass, "jm_paintDots_1", MiniMapLayer.jvm_paintDots_1)

MiniMapLayer.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$allBinaryTiledLayer, "jm_paint_1", graphics)
        JR.send(this, "jm_paintDots_1", graphics)
}
JR.defineMethod(MiniMapLayer.jclass, "jm_paint_1", MiniMapLayer.jvm_paint_1)



