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

WeaponLayerCircularPool.jclass <- JR.newClass("WeaponLayerCircularPool", function() AllBinaryLayerCircularPool.jclass, function() list(),
    list(), FALSE)
WeaponLayerCircularPool.jclinitDone <- FALSE
WeaponLayerCircularPool.jclinit <- function() {
    if (!WeaponLayerCircularPool.jclinitDone) {
        WeaponLayerCircularPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WeaponLayerCircularPool.jfields <- function(this) {
    invisible(NULL)
}

WeaponLayerCircularPool.jinit_0 <- function(this) {
    AllBinaryLayerCircularPool.jinit_0(this)
    WeaponLayerCircularPool.jfields(this)
    invisible(this)
}
WeaponLayerCircularPool.jnew_0 <- function() { this <- JR.newObject(WeaponLayerCircularPool.jclass); WeaponLayerCircularPool.jinit_0(this); this }

WeaponLayerCircularPool.jvm_getInstanceWeaponLayer_8 <- function(this, sourceLayerInterface, x, y, z, angle, otherAngle, weaponProperties, scoreable) {
        weaponLayer <- JR.sendSuper(WeaponLayerCircularPool.jclass, this, "jm_getNextInstance_0")
        JR.send(weaponLayer, "jm_initXYZ_3", x, y, z)
        JR.send(weaponLayer, "jm_init_5", sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable)
        return(weaponLayer)
}
JR.defineMethod(WeaponLayerCircularPool.jclass, "jm_getInstanceWeaponLayer_8", WeaponLayerCircularPool.jvm_getInstanceWeaponLayer_8)



