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
# package org.allbinary.game.layer

LayerPlacer.jclass <- JR.newClass("LayerPlacer", function() JObject.jclass, function() list(),
    list(enumerationUtil = NULL, layerInterfaceVisitor = NULL, dimension = NULL), FALSE)
LayerPlacer.jclinitDone <- FALSE
LayerPlacer.jclinit <- function() {
    if (!LayerPlacer.jclinitDone) {
        LayerPlacer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerPlacer.jfields <- function(this) {
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LayerPlacer.jinit_2 <- function(this, layerInterfaceVisitor, dimension) {
    JObject.jinit_0(this)
    LayerPlacer.jfields(this)
        this$layerInterfaceVisitor <- layerInterfaceVisitor
        this$dimension <- dimension
    invisible(this)
}
LayerPlacer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LayerPlacer.jclass); LayerPlacer.jinit_2(this, jp1, jp2); this }

LayerPlacer.jvm_processList_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        layerPlacementInterface <- NULL
        {
            index <- 0
            while (index < size) {
            layerPlacementInterface <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(this, "jm_process_1", layerPlacementInterface)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(LayerPlacer.jclass, "jm_processList_1", LayerPlacer.jvm_processList_1)

LayerPlacer.jvm_process_1 <- function(this, layerPlacementInterface) {
        relativePoint <- JR.send(this, "jm_getPoint_1", layerPlacementInterface)
        layerInterfaceFactory <- LayerInterfaceFactory.jm_getInstance_0()
        hashtable <- JR.send(layerPlacementInterface, "jm_getInstance_0")
        enumeration <- JR.send(hashtable, "jm_keys_0")
        point <- NULL
        layerHashtable <- NULL
        x <- 0
        y <- 0
        z <- 0
        layerInterface <- NULL
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            point <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
            layerHashtable <- JR.send(hashtable, "jm_get_1", point)
            x <- JR.i32(JR.send(point, "jm_getX_0") + JR.send(relativePoint, "jm_getX_0"))
            y <- JR.i32(JR.send(point, "jm_getY_0") + JR.send(relativePoint, "jm_getY_0"))
            z <- JR.i32(JR.send(point, "jm_getZ_0") + JR.send(relativePoint, "jm_getZ_0"))
            layerInterface <- JR.send(layerInterfaceFactory, "jm_getNexInstance_4", layerHashtable, x, y, z)
            JR.send(this$layerInterfaceVisitor, "jm_visit_1", layerInterface)
        }
}
JR.defineMethod(LayerPlacer.jclass, "jm_process_1", LayerPlacer.jvm_process_1)

LayerPlacer.jvm_getPoint_1 <- function(this, layerPlacementInterface) {
        pointFactory <- PointFactory.jm_getInstance_0()
        layerPlacementType <- JR.send(layerPlacementInterface, "jm_getLayerType_0")
        if (JR.same(layerPlacementType, JR.get(LayerPlacementTypeFactory.jm_getInstance_0(), "MAP"))) {
            width <- JR.send(layerPlacementInterface, "jm_getWidth_0")
            height <- JR.send(layerPlacementInterface, "jm_getHeight_0")
            x <- (JR.idiv((JR.i32(JR.send(this$dimension, "jm_getX_0") - width)), 2))
            y <- (JR.idiv((JR.i32(JR.send(this$dimension, "jm_getY_0") - height)), 2))
            return(JR.send(pointFactory, "jm_createXY_2", x, y))
        } else if (JR.same(layerPlacementType, JR.get(LayerPlacementTypeFactory.jm_getInstance_0(), "UP"))) {
            width <- JR.send(layerPlacementInterface, "jm_getWidth_0")
            height <- JR.send(layerPlacementInterface, "jm_getHeight_0")
            x <- (JR.idiv((JR.i32(JR.send(this$dimension, "jm_getX_0") - width)), 2))
            y <- JR.i32(-height)
            return(JR.send(pointFactory, "jm_createXY_2", x, y))
        } else {
            JR.throw(Exception.jnew_1("PlacementType Not Recognized"))
        }
}
JR.defineMethod(LayerPlacer.jclass, "jm_getPoint_1", LayerPlacer.jvm_getPoint_1)



