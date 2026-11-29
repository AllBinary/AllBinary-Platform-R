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

MineLayerCircularStaticPool.jclass <- JR.newClass("MineLayerCircularStaticPool", function() JObject.jclass, function() list(),
    list(), FALSE)
MineLayerCircularStaticPool.jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL <- NULL
MineLayerCircularStaticPool.jclinitDone <- FALSE
MineLayerCircularStaticPool.jclinit <- function() {
    if (!MineLayerCircularStaticPool.jclinitDone) {
        MineLayerCircularStaticPool.jclinitDone <<- TRUE
        MineLayerCircularStaticPool.jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL <<- WeaponLayerCircularPool.jnew_0()
    }
    invisible(NULL)
}
MineLayerCircularStaticPool.jstatic_WEAPON_LAYER_CIRCULAR_STATIC_POOL <- function() { MineLayerCircularStaticPool.jclinit(); MineLayerCircularStaticPool.jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL }
MineLayerCircularStaticPool.jsetstatic_WEAPON_LAYER_CIRCULAR_STATIC_POOL <- function(jvalue) { MineLayerCircularStaticPool.jclinit(); MineLayerCircularStaticPool.jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL <<- jvalue; invisible(jvalue) }

MineLayerCircularStaticPool.jfields <- function(this) {
    invisible(NULL)
}
MineLayerCircularStaticPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MineLayerCircularStaticPool.jfields(this)
    invisible(this)
}
MineLayerCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(MineLayerCircularStaticPool.jclass); MineLayerCircularStaticPool.jinit_0(this); this }

MineLayerCircularStaticPool.jm_init_1 <- function(viewPositionFactoryInterface) {
        MineCountedPickedUpLayerInterfaceFactory.jm_init_0()
        JR.send(MineLayerCircularStaticPool.jstatic_WEAPON_LAYER_CIRCULAR_STATIC_POOL(), "jm_initAllBinaryLayerCircularPool_2", MineLayerFactory.jnew_1(viewPositionFactoryInterface), 20)
}

MineLayerCircularStaticPool.jm_getInstance_0 <- function() {
        return(MineLayerCircularStaticPool.jstatic_WEAPON_LAYER_CIRCULAR_STATIC_POOL())
}



