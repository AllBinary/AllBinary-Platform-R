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
# package org.allbinary.game.ag.layer.pickup

FallingPickupLayerFactory.jclass <- JR.newClass("FallingPickupLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(), FALSE)
FallingPickupLayerFactory.jclinitDone <- FALSE
FallingPickupLayerFactory.jclinit <- function() {
    if (!FallingPickupLayerFactory.jclinitDone) {
        FallingPickupLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FallingPickupLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
FallingPickupLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FallingPickupLayerFactory.jfields(this)
    invisible(this)
}
FallingPickupLayerFactory.jnew_0 <- function() { this <- JR.newObject(FallingPickupLayerFactory.jclass); FallingPickupLayerFactory.jinit_0(this); this }

FallingPickupLayerFactory.jvm_getInstance_0 <- function(this) {
        return(FallingPickupLayer.jnew_1(RemoteInfo.jstatic_REMOTE_INFO()))
}
JR.defineMethod(FallingPickupLayerFactory.jclass, "jm_getInstance_0", FallingPickupLayerFactory.jvm_getInstance_0)



