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
# package org.allbinary.game.layer.weapon

SimpleWeaponLayer.jclass <- JR.newClass("SimpleWeaponLayer", function() WeaponLayer.jclass, function() list(),
    list(), FALSE)
SimpleWeaponLayer.jclinitDone <- FALSE
SimpleWeaponLayer.jclinit <- function() {
    if (!SimpleWeaponLayer.jclinitDone) {
        SimpleWeaponLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleWeaponLayer.jfields <- function(this) {
    invisible(NULL)
}

SimpleWeaponLayer.jinit_8 <- function(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition) {
        WeaponLayer.jinit_8(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition)
        SimpleWeaponLayer.jfields(this)
        JR.send(this, "jm_setCollidableInferface_1", CollidableWeaponBehavior.jnew_1(TRUE))
    invisible(this)
}
SimpleWeaponLayer.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(SimpleWeaponLayer.jclass); SimpleWeaponLayer.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

SimpleWeaponLayer.jm_createDestroyed_0 <- function() {
        return(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_getProcedural_1", JR.get(ExplosionResources.jm_getInstance_0(), "THIRD_EXPLOSION_RESOURCE")), "jm_getInstanceAnimation_1", JR.send(NullIndexedAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)))
}



