# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.pickup

PickedUpLayerInterfaceFactoryBase.jclass <- JR.newClass("PickedUpLayerInterfaceFactoryBase", function() JObject.jclass, function() list(PickedUpLayerInterfaceFactoryInterface.jclass),
    list(), FALSE)
PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE <- NULL
PickedUpLayerInterfaceFactoryBase.jclinitDone <- FALSE
PickedUpLayerInterfaceFactoryBase.jclinit <- function() {
    if (!PickedUpLayerInterfaceFactoryBase.jclinitDone) {
        PickedUpLayerInterfaceFactoryBase.jclinitDone <<- TRUE
        PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE <<- PickedUpLayerInterfaceFactoryBase.jnew_0()
    }
    invisible(NULL)
}
PickedUpLayerInterfaceFactoryBase.jstatic_NULL_PICKED_UP_LAYER_FACTORY_BASE <- function() { PickedUpLayerInterfaceFactoryBase.jclinit(); PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE }
PickedUpLayerInterfaceFactoryBase.jsetstatic_NULL_PICKED_UP_LAYER_FACTORY_BASE <- function(jvalue) { PickedUpLayerInterfaceFactoryBase.jclinit(); PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE <<- jvalue; invisible(jvalue) }

PickedUpLayerInterfaceFactoryBase.jfields <- function(this) {
    invisible(NULL)
}
PickedUpLayerInterfaceFactoryBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PickedUpLayerInterfaceFactoryBase.jfields(this)
    invisible(this)
}
PickedUpLayerInterfaceFactoryBase.jnew_0 <- function() { this <- JR.newObject(PickedUpLayerInterfaceFactoryBase.jclass); PickedUpLayerInterfaceFactoryBase.jinit_0(this); this }

PickedUpLayerInterfaceFactoryBase.jvm_getIconLayer_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PickedUpLayerInterfaceFactoryBase.jclass, "jm_getIconLayer_0", PickedUpLayerInterfaceFactoryBase.jvm_getIconLayer_0)

PickedUpLayerInterfaceFactoryBase.jvm_getAnimationInterface_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PickedUpLayerInterfaceFactoryBase.jclass, "jm_getAnimationInterface_0", PickedUpLayerInterfaceFactoryBase.jvm_getAnimationInterface_0)

PickedUpLayerInterfaceFactoryBase.jvm_getPickedUpLayerType_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PickedUpLayerInterfaceFactoryBase.jclass, "jm_getPickedUpLayerType_0", PickedUpLayerInterfaceFactoryBase.jvm_getPickedUpLayerType_0)



