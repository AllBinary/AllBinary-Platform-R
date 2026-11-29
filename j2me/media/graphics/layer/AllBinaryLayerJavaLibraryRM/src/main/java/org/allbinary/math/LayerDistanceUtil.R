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
# package org.allbinary.math

LayerDistanceUtil.jclass <- JR.newClass("LayerDistanceUtil", function() JObject.jclass, function() list(),
    list(mathUtil = NULL), FALSE)
LayerDistanceUtil.jcell_instance <- NULL
LayerDistanceUtil.jclinitDone <- FALSE
LayerDistanceUtil.jclinit <- function() {
    if (!LayerDistanceUtil.jclinitDone) {
        LayerDistanceUtil.jclinitDone <<- TRUE
        LayerDistanceUtil.jcell_instance <<- LayerDistanceUtil.jnew_0()
    }
    invisible(NULL)
}
LayerDistanceUtil.jstatic_instance <- function() { LayerDistanceUtil.jclinit(); LayerDistanceUtil.jcell_instance }
LayerDistanceUtil.jsetstatic_instance <- function(jvalue) { LayerDistanceUtil.jclinit(); LayerDistanceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LayerDistanceUtil.jfields <- function(this) {
    this$mathUtil <- MathUtil.jm_getInstance_0()
    invisible(NULL)
}
LayerDistanceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerDistanceUtil.jfields(this)
    invisible(this)
}
LayerDistanceUtil.jnew_0 <- function() { this <- JR.newObject(LayerDistanceUtil.jclass); LayerDistanceUtil.jinit_0(this); this }

LayerDistanceUtil.jm_getInstance_0 <- function() {
        return(LayerDistanceUtil.jstatic_instance())
}

LayerDistanceUtil.jvm_getDistance_2 <- function(this, layerInterface, layerInterface2) {
        dx <- JR.i32((JR.i32(JR.send(layerInterface, "jm_getXP_0") + JR.send(layerInterface, "jm_getHalfWidth_0"))) - (JR.i32(JR.send(layerInterface2, "jm_getXP_0") + JR.send(layerInterface2, "jm_getHalfWidth_0"))))
        dy <- JR.i32((JR.i32(JR.send(layerInterface, "jm_getYP_0") + JR.send(layerInterface, "jm_getHalfHeight_0"))) - (JR.i32(JR.send(layerInterface2, "jm_getYP_0") + JR.send(layerInterface2, "jm_getHalfHeight_0"))))
        return(JR.send(this$mathUtil, "jm_sqrt_1", JR.i32((JR.imul(dx, dx)) + (JR.imul(dy, dy)))))
}
JR.defineMethod(LayerDistanceUtil.jclass, "jm_getDistance_2", LayerDistanceUtil.jvm_getDistance_2)

LayerDistanceUtil.jvm_getDistance3D_2 <- function(this, layerInterface, layerInterface2) {
        dx <- JR.i32((JR.i32(JR.send(layerInterface, "jm_getXP_0") + JR.send(layerInterface, "jm_getHalfWidth_0"))) - (JR.i32(JR.send(layerInterface2, "jm_getXP_0") + JR.send(layerInterface2, "jm_getHalfWidth_0"))))
        dy <- JR.i32((JR.i32(JR.send(layerInterface, "jm_getYP_0") + JR.send(layerInterface, "jm_getHalfHeight_0"))) - (JR.i32(JR.send(layerInterface2, "jm_getYP_0") + JR.send(layerInterface2, "jm_getHalfHeight_0"))))
        dz <- JR.i32((JR.i32(JR.send(layerInterface, "jm_getZP_0") + JR.send(layerInterface, "jm_getHalfDepth_0"))) - (JR.i32(JR.send(layerInterface2, "jm_getZP_0") + JR.send(layerInterface2, "jm_getHalfDepth_0"))))
        return(JR.send(this$mathUtil, "jm_sqrt_1", JR.i32(JR.i32((JR.imul(dx, dx)) + (JR.imul(dy, dy))) + (JR.imul(dz, dz)))))
}
JR.defineMethod(LayerDistanceUtil.jclass, "jm_getDistance3D_2", LayerDistanceUtil.jvm_getDistance3D_2)

LayerDistanceUtil.jvm_getDistanceAt_2 <- function(this, layerInterface, point) {
        dx <- JR.i32(JR.send(layerInterface, "jm_getXP_0") - JR.send(point, "jm_getX_0"))
        dy <- JR.i32(JR.send(layerInterface, "jm_getYP_0") - JR.send(point, "jm_getY_0"))
        return(JR.send(this$mathUtil, "jm_sqrt_1", JR.i32((JR.imul(dx, dx)) + (JR.imul(dy, dy)))))
}
JR.defineMethod(LayerDistanceUtil.jclass, "jm_getDistanceAt_2", LayerDistanceUtil.jvm_getDistanceAt_2)



