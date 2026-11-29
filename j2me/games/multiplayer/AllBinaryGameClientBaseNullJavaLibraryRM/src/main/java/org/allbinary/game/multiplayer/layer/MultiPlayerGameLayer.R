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
# package org.allbinary.game.multiplayer.layer

MultiPlayerGameLayer.jclass <- JR.newClass("MultiPlayerGameLayer", function() CollidableDestroyableDamageableLayer.jclass, function() list(MultiPlayerGameLayerInterface.jclass),
    list(), FALSE)
MultiPlayerGameLayer.jclinitDone <- FALSE
MultiPlayerGameLayer.jclinit <- function() {
    if (!MultiPlayerGameLayer.jclinitDone) {
        MultiPlayerGameLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultiPlayerGameLayer.jfields <- function(this) {
    invisible(NULL)
}

MultiPlayerGameLayer.jinit_5 <- function(this, remoteInfo, groupInterface, name, layerInfo, viewPosition) {
        CollidableDestroyableDamageableLayer.jinit_4(this, groupInterface, name, layerInfo, viewPosition)
        MultiPlayerGameLayer.jfields(this)
    invisible(this)
}
MultiPlayerGameLayer.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(MultiPlayerGameLayer.jclass); MultiPlayerGameLayer.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

MultiPlayerGameLayer.jvm_getMultiplayerBehavior_0 <- function(this) {
        return(MultiplayerBehavior.jstatic_NULL_MULTIPLAYER_BEHAVIOR())
}
JR.defineMethod(MultiPlayerGameLayer.jclass, "jm_getMultiplayerBehavior_0", MultiPlayerGameLayer.jvm_getMultiplayerBehavior_0)

MultiPlayerGameLayer.jvm_setPingInfo_1 <- function(this, show) {
}
JR.defineMethod(MultiPlayerGameLayer.jclass, "jm_setPingInfo_1", MultiPlayerGameLayer.jvm_setPingInfo_1)

MultiPlayerGameLayer.jvm_setFiring_1 <- function(this, firing) {
}
JR.defineMethod(MultiPlayerGameLayer.jclass, "jm_setFiring_1", MultiPlayerGameLayer.jvm_setFiring_1)

MultiPlayerGameLayer.jvm_getFiring_0 <- function(this) {
        return(0)
}
JR.defineMethod(MultiPlayerGameLayer.jclass, "jm_getFiring_0", MultiPlayerGameLayer.jvm_getFiring_0)



