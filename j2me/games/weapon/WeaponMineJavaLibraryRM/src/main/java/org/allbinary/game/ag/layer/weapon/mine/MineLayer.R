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
# package org.allbinary.game.ag.layer.weapon.mine

MineLayer.jclass <- JR.newClass("MineLayer", function() SimpleWeaponLayer.jclass, function() list(),
    list(viewPositionEventHandler = NULL), FALSE)
MineLayer.jcell_NAME <- NULL
MineLayer.jclinitDone <- FALSE
MineLayer.jclinit <- function() {
    if (!MineLayer.jclinitDone) {
        MineLayer.jclinitDone <<- TRUE
        MineLayer.jcell_NAME <<- "MineLayer"
    }
    invisible(NULL)
}
MineLayer.jstatic_NAME <- function() { MineLayer.jclinit(); MineLayer.jcell_NAME }
MineLayer.jsetstatic_NAME <- function(jvalue) { MineLayer.jclinit(); MineLayer.jcell_NAME <<- jvalue; invisible(jvalue) }

MineLayer.jfields <- function(this) {
    this$viewPositionEventHandler <- ViewPositionEventHandler.jm_getInstance_0()
    invisible(NULL)
}

MineLayer.jinit_1 <- function(this, viewPosition) {
        SimpleWeaponLayer.jinit_8(this, MineLayer.jstatic_NAME(), RemoteInfo.jstatic_REMOTE_INFO(), JR.i32(-1), JR.send(NoMovementFactory.jm_getInstance_0(), "jm_getMovmentInstance_0"), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(MineWeaponResources.jm_getInstance_0(), "RESOURCE")), "jm_getInstance_1", 0), SimpleWeaponLayer.jm_createDestroyed_0(), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 10, 10), viewPosition)
        MineLayer.jfields(this)
    invisible(this)
}
MineLayer.jnew_1 <- function(jp1) { this <- JR.newObject(MineLayer.jclass); MineLayer.jinit_1(this, jp1); this }

MineLayer.jvm_initXYZ_3 <- function(this, x, y, z) {
        JR.send(this, "jm_setPosition_3", JR.i32(x + 5), JR.i32(y + 5), z)
        JR.send(this$viewPositionEventHandler, "jm_addListener_1", this)
        JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", DropWeaponSound.jm_getInstance_0())
}
JR.defineMethod(MineLayer.jclass, "jm_initXYZ_3", MineLayer.jvm_initXYZ_3)

MineLayer.jvm_damage_2 <- function(this, damage, damageType) {
        this$totalDamage <- JR.i32(JR.send(this, "jm_getInitDamage_0") + 1)
}
JR.defineMethod(MineLayer.jclass, "jm_damage_2", MineLayer.jvm_damage_2)

MineLayer.jvm_getDamage_1 <- function(this, damageType) {
        JR.sendSuper(MineLayer.jclass, this, "jm_getDamage_1", damageType)
        return(JR.send(this, "jm_getInitDamage_0"))
}
JR.defineMethod(MineLayer.jclass, "jm_getDamage_1", MineLayer.jvm_getDamage_1)

MineLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        JR.sendSuper(MineLayer.jclass, this, "jm_setDestroyed_1", destroyed)
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(this$viewPositionEventHandler, "jm_removeListener_1", this)
        }
}
JR.defineMethod(MineLayer.jclass, "jm_setDestroyed_1", MineLayer.jvm_setDestroyed_1)



