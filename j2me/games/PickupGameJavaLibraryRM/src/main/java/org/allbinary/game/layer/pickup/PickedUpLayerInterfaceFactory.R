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
# package org.allbinary.game.layer.pickup

PickedUpLayerInterfaceFactory.jclass <- JR.newClass("PickedUpLayerInterfaceFactory", function() PickedUpLayerInterfaceFactoryBase.jclass, function() list(),
    list(pickedUpLayerType = NULL, iconLayer = NULL, animationInterface = NULL), FALSE)
PickedUpLayerInterfaceFactory.jclinitDone <- FALSE
PickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!PickedUpLayerInterfaceFactory.jclinitDone) {
        PickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PickedUpLayerInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PickedUpLayerInterfaceFactory.jinit_3 <- function(this, pickeUpLayerType, iconLayer, animationInterface) {
    PickedUpLayerInterfaceFactoryBase.jinit_0(this)
    PickedUpLayerInterfaceFactory.jfields(this)
        this$pickedUpLayerType <- pickeUpLayerType
        this$animationInterface <- animationInterface
        this$iconLayer <- iconLayer
    invisible(this)
}
PickedUpLayerInterfaceFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PickedUpLayerInterfaceFactory.jclass); PickedUpLayerInterfaceFactory.jinit_3(this, jp1, jp2, jp3); this }

PickedUpLayerInterfaceFactory.jvm_getIconLayer_0 <- function(this) {
        return(this$iconLayer)
}
JR.defineMethod(PickedUpLayerInterfaceFactory.jclass, "jm_getIconLayer_0", PickedUpLayerInterfaceFactory.jvm_getIconLayer_0)

PickedUpLayerInterfaceFactory.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(PickedUpLayerInterfaceFactory.jclass, "jm_getAnimationInterface_0", PickedUpLayerInterfaceFactory.jvm_getAnimationInterface_0)

PickedUpLayerInterfaceFactory.jvm_getPickedUpLayerType_0 <- function(this) {
        return(this$pickedUpLayerType)
}
JR.defineMethod(PickedUpLayerInterfaceFactory.jclass, "jm_getPickedUpLayerType_0", PickedUpLayerInterfaceFactory.jvm_getPickedUpLayerType_0)



