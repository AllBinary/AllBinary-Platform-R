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

MineCountedPickedUpLayerInterfaceFactory.jclass <- JR.newClass("MineCountedPickedUpLayerInterfaceFactory", function() CountedPickedUpLayerInterfaceFactory.jclass, function() list(),
    list(weaponLayerCircularStaticPool = NULL, weaponProperties = NULL, smallIntegerSingletonFactory = NULL), FALSE)
MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <- NULL
MineCountedPickedUpLayerInterfaceFactory.jclinitDone <- FALSE
MineCountedPickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!MineCountedPickedUpLayerInterfaceFactory.jclinitDone) {
        MineCountedPickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
        MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    }
    invisible(NULL)
}
MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface <- function() { MineCountedPickedUpLayerInterfaceFactory.jclinit(); MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface }
MineCountedPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface <- function(jvalue) { MineCountedPickedUpLayerInterfaceFactory.jclinit(); MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- jvalue; invisible(jvalue) }

MineCountedPickedUpLayerInterfaceFactory.jfields <- function(this) {
    this$weaponLayerCircularStaticPool <- MineLayerCircularStaticPool.jm_getInstance_0()
    this$weaponProperties <- WeaponProperties.jnew_5(JR.i64(-1), JR.i64(-1), 0, 8000, JR.i16(10))
    this$smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
    invisible(NULL)
}

MineCountedPickedUpLayerInterfaceFactory.jinit_0 <- function(this) {
        CountedPickedUpLayerInterfaceFactory.jinit_3(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance_0(), "MINE"), IconLayerFactory.jm_getInstance_3(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(MineWeaponResources.jm_getInstance_0(), "DROP_ICON_RESOURCE")), "jm_getInstance_1", 0), 10, 10), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(MineWeaponResources.jm_getInstance_0(), "DROP_RESOURCE")), "jm_getInstance_1", 0))
        MineCountedPickedUpLayerInterfaceFactory.jfields(this)
    invisible(this)
}
MineCountedPickedUpLayerInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(MineCountedPickedUpLayerInterfaceFactory.jclass); MineCountedPickedUpLayerInterfaceFactory.jinit_0(this); this }

MineCountedPickedUpLayerInterfaceFactory.jm_init_0 <- function() {
        MineCountedPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface(MineCountedPickedUpLayerInterfaceFactory.jnew_0())
}

MineCountedPickedUpLayerInterfaceFactory.jm_getInstance_0 <- function() {
        return(MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface())
}

MineCountedPickedUpLayerInterfaceFactory.jvm_getTotal_0 <- function(this) {
        return(3)
}
JR.defineMethod(MineCountedPickedUpLayerInterfaceFactory.jclass, "jm_getTotal_0", MineCountedPickedUpLayerInterfaceFactory.jvm_getTotal_0)

MineCountedPickedUpLayerInterfaceFactory.jvm_getNextInstance_4 <- function(this, hashtable, x, y, z) {
        sourceLayerInterface <- JR.send(hashtable, "jm_get_1", JR.send(this$smallIntegerSingletonFactory, "jm_getAt_1", 0))
        angle <- JR.send(hashtable, "jm_get_1", JR.send(this$smallIntegerSingletonFactory, "jm_getAt_1", 1))
        scoreableInterface <- sourceLayerInterface
        return(JR.send(this$weaponLayerCircularStaticPool, "jm_getInstanceWeaponLayer_8", sourceLayerInterface, x, y, z, JR.send(angle, "jm_intValue_0"), 0, this$weaponProperties, scoreableInterface))
}
JR.defineMethod(MineCountedPickedUpLayerInterfaceFactory.jclass, "jm_getNextInstance_4", MineCountedPickedUpLayerInterfaceFactory.jvm_getNextInstance_4)



