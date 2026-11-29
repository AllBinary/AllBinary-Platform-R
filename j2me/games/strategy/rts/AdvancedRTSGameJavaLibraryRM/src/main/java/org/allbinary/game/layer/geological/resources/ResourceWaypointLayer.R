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
# package org.allbinary.game.layer.geological.resources

ResourceWaypointLayer.jclass <- JR.newClass("ResourceWaypointLayer", function() WaypointLayer.jclass, function() list(),
    list(), FALSE)
ResourceWaypointLayer.jclinitDone <- FALSE
ResourceWaypointLayer.jclinit <- function() {
    if (!ResourceWaypointLayer.jclinitDone) {
        ResourceWaypointLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResourceWaypointLayer.jfields <- function(this) {
    invisible(NULL)
}

ResourceWaypointLayer.jinit_10 <- function(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        WaypointLayer.jinit_10(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        ResourceWaypointLayer.jfields(this)
    invisible(this)
}
ResourceWaypointLayer.jnew_10 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10) { this <- JR.newObject(ResourceWaypointLayer.jclass); ResourceWaypointLayer.jinit_10(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10); this }

ResourceWaypointLayer.jvm_createHudPaintable_0 <- function(this) {
        rtsLayerHudPaintable <- GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0()
        JR.send(rtsLayerHudPaintable, "jm_setBasicColorP_1", JR.send(this$allBinaryGameLayerManagerP, "jm_getForegroundBasicColor_0"))
        JR.send(rtsLayerHudPaintable, "jm_setRtsLayer_1", this)
        return(rtsLayerHudPaintable)
}
JR.defineMethod(ResourceWaypointLayer.jclass, "jm_createHudPaintable_0", ResourceWaypointLayer.jvm_createHudPaintable_0)

ResourceWaypointLayer.jvm_getHudPaintable_0 <- function(this) {
        rtsLayerHudPaintable <- GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0()
        return(rtsLayerHudPaintable)
}
JR.defineMethod(ResourceWaypointLayer.jclass, "jm_getHudPaintable_0", ResourceWaypointLayer.jvm_getHudPaintable_0)



