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
# package org.allbinary.bounds

RectangleLayerBounds.jclass <- JR.newClass("RectangleLayerBounds", function() LayerBounds.jclass, function() list(),
    list(), FALSE)
RectangleLayerBounds.jclinitDone <- FALSE
RectangleLayerBounds.jclinit <- function() {
    if (!RectangleLayerBounds.jclinitDone) {
        RectangleLayerBounds.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleLayerBounds.jfields <- function(this) {
    invisible(NULL)
}

RectangleLayerBounds.jinit_1 <- function(this, rectangle) {
        LayerBounds.jinit_1(this, rectangle)
        RectangleLayerBounds.jfields(this)
    invisible(this)
}
RectangleLayerBounds.jnew_1 <- function(jp1) { this <- JR.newObject(RectangleLayerBounds.jclass); RectangleLayerBounds.jinit_1(this, jp1); this }

RectangleLayerBounds.jvm_visit_1 <- function(this, boundsVisitorInterface) {
        if (JR.send(boundsVisitorInterface, "jm_getX_0") > JR.send(this$rectangle, "jm_getMaxX_0")) {
            JR.send(boundsVisitorInterface, "jm_maxX_0")
        }
        if (JR.send(boundsVisitorInterface, "jm_getY_0") > JR.send(this$rectangle, "jm_getMaxY_0")) {
            JR.send(boundsVisitorInterface, "jm_maxY_0")
        }
        if (JR.send(boundsVisitorInterface, "jm_getX_0") < JR.send(JR.send(this$rectangle, "jm_getPoint_0"), "jm_getX_0")) {
            JR.send(boundsVisitorInterface, "jm_minX_0")
        }
        if (JR.send(boundsVisitorInterface, "jm_getY_0") < JR.send(JR.send(this$rectangle, "jm_getPoint_0"), "jm_getY_0")) {
            JR.send(boundsVisitorInterface, "jm_minY_0")
        }
}
JR.defineMethod(RectangleLayerBounds.jclass, "jm_visit_1", RectangleLayerBounds.jvm_visit_1)



