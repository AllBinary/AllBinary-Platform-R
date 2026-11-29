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

FallingPickupLayer.jclass <- JR.newClass("FallingPickupLayer", function() PickupLayer.jclass, function() list(TickableInterface.jclass),
    list(), FALSE)
FallingPickupLayer.jcell_NAME <- NULL
FallingPickupLayer.jclinitDone <- FALSE
FallingPickupLayer.jclinit <- function() {
    if (!FallingPickupLayer.jclinitDone) {
        FallingPickupLayer.jclinitDone <<- TRUE
        FallingPickupLayer.jcell_NAME <<- "FallingPickupLayer"
    }
    invisible(NULL)
}
FallingPickupLayer.jstatic_NAME <- function() { FallingPickupLayer.jclinit(); FallingPickupLayer.jcell_NAME }
FallingPickupLayer.jsetstatic_NAME <- function(jvalue) { FallingPickupLayer.jclinit(); FallingPickupLayer.jcell_NAME <<- jvalue; invisible(jvalue) }

FallingPickupLayer.jfields <- function(this) {
    invisible(NULL)
}

FallingPickupLayer.jinit_1 <- function(this, remoteInfo) {
        PickupLayer.jinit_7(this, FallingPickupLayer.jstatic_NAME(), remoteInfo, 0, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY(), JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0), ViewPosition.jm_getInstanceD_0())
        FallingPickupLayer.jfields(this)
    invisible(this)
}
FallingPickupLayer.jnew_1 <- function(jp1) { this <- JR.newObject(FallingPickupLayer.jclass); FallingPickupLayer.jinit_1(this, jp1); this }

FallingPickupLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        JR.send(this, "jm_setPosition_3", this$x, JR.i32(this$y + 1), this$z)
}
JR.defineMethod(FallingPickupLayer.jclass, "jm_processTick_1", FallingPickupLayer.jvm_processTick_1)

FallingPickupLayer.jvm_implmentsTickableInterface_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(FallingPickupLayer.jclass, "jm_implmentsTickableInterface_0", FallingPickupLayer.jvm_implmentsTickableInterface_0)



