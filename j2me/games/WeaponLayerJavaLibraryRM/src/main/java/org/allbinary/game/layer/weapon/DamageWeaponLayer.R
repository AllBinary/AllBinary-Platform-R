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

DamageWeaponLayer.jclass <- JR.newClass("DamageWeaponLayer", function() WeaponLayer.jclass, function() list(),
    list(), FALSE)
DamageWeaponLayer.jclinitDone <- FALSE
DamageWeaponLayer.jclinit <- function() {
    if (!DamageWeaponLayer.jclinitDone) {
        DamageWeaponLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DamageWeaponLayer.jfields <- function(this) {
    invisible(NULL)
}

DamageWeaponLayer.jinit_11 <- function(this, name, remoteInfo, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition, username, actorSessionId, id, multiPlayerType) {
        WeaponLayer.jinit_8(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition)
        DamageWeaponLayer.jfields(this)
        JR.send(this, "jm_setCollidableInferface_1", CollidableDamageWeaponBehavior.jnew_1(TRUE))
    invisible(this)
}
DamageWeaponLayer.jnew_11 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11) { this <- JR.newObject(DamageWeaponLayer.jclass); DamageWeaponLayer.jinit_11(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11); this }



