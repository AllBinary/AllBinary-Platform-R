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

WeaponLayerArrayLayerCircularStaticPool.jclass <- JR.newClass("WeaponLayerArrayLayerCircularStaticPool", function() JObject.jclass, function() list(),
    list(MAX = 0, circularIndexUtil = NULL, WEAPONLAYER_ARRAY = NULL, TWO_WEAPONLAYER_ARRAY = NULL, THREE_WEAPONLAYER_ARRAY = NULL), FALSE)
WeaponLayerArrayLayerCircularStaticPool.jcell_instance <- NULL
WeaponLayerArrayLayerCircularStaticPool.jclinitDone <- FALSE
WeaponLayerArrayLayerCircularStaticPool.jclinit <- function() {
    if (!WeaponLayerArrayLayerCircularStaticPool.jclinitDone) {
        WeaponLayerArrayLayerCircularStaticPool.jclinitDone <<- TRUE
        WeaponLayerArrayLayerCircularStaticPool.jcell_instance <<- WeaponLayerArrayLayerCircularStaticPool.jnew_0()
    }
    invisible(NULL)
}
WeaponLayerArrayLayerCircularStaticPool.jstatic_instance <- function() { WeaponLayerArrayLayerCircularStaticPool.jclinit(); WeaponLayerArrayLayerCircularStaticPool.jcell_instance }
WeaponLayerArrayLayerCircularStaticPool.jsetstatic_instance <- function(jvalue) { WeaponLayerArrayLayerCircularStaticPool.jclinit(); WeaponLayerArrayLayerCircularStaticPool.jcell_instance <<- jvalue; invisible(jvalue) }

WeaponLayerArrayLayerCircularStaticPool.jfields <- function(this) {
    this$MAX <- 5
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(this$MAX)
    this$WEAPONLAYER_ARRAY <- JR.newArray(NULL, JR.imul(this$MAX, 2))
    this$TWO_WEAPONLAYER_ARRAY <- JR.newArray(NULL, this$MAX)
    this$THREE_WEAPONLAYER_ARRAY <- JR.newArray(NULL, this$MAX)
    invisible(NULL)
}
WeaponLayerArrayLayerCircularStaticPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WeaponLayerArrayLayerCircularStaticPool.jfields(this)
    invisible(this)
}
WeaponLayerArrayLayerCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(WeaponLayerArrayLayerCircularStaticPool.jclass); WeaponLayerArrayLayerCircularStaticPool.jinit_0(this); this }

WeaponLayerArrayLayerCircularStaticPool.jm_getInstance_0 <- function() {
        return(WeaponLayerArrayLayerCircularStaticPool.jstatic_instance())
}

WeaponLayerArrayLayerCircularStaticPool.jvm_init_0 <- function(this) {
        {
            index <- 0
            while (index < this$MAX) {
            JR.aset(this$WEAPONLAYER_ARRAY, index, JR.newArray(NULL, 1))
            JR.aset(this$TWO_WEAPONLAYER_ARRAY, index, JR.newArray(NULL, 2))
            JR.aset(this$THREE_WEAPONLAYER_ARRAY, index, JR.newArray(NULL, 3))
                index <- JR.i32(index + 1)
            }
        }
        this$WEAPONLAYER_ARRAY <- this$WEAPONLAYER_ARRAY
        this$TWO_WEAPONLAYER_ARRAY <- this$TWO_WEAPONLAYER_ARRAY
        this$THREE_WEAPONLAYER_ARRAY <- this$THREE_WEAPONLAYER_ARRAY
}
JR.defineMethod(WeaponLayerArrayLayerCircularStaticPool.jclass, "jm_init_0", WeaponLayerArrayLayerCircularStaticPool.jvm_init_0)

WeaponLayerArrayLayerCircularStaticPool.jvm_getWeaponLayerArrays_1 <- function(this, size) {
        if (size == 1) {
            return(this$WEAPONLAYER_ARRAY)
        } else if (size == 2) {
            return(this$TWO_WEAPONLAYER_ARRAY)
        } else if (size == 3) {
            return(this$THREE_WEAPONLAYER_ARRAY)
        }
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WeaponLayerArrayLayerCircularStaticPool.jclass, "jm_getWeaponLayerArrays_1", WeaponLayerArrayLayerCircularStaticPool.jvm_getWeaponLayerArrays_1)

WeaponLayerArrayLayerCircularStaticPool.jvm_getInstanceArray_1 <- function(this, size) {
        weaponLayerArray <- JR.aget(JR.send(this, "jm_getWeaponLayerArrays_1", size), JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        JR.send(this$circularIndexUtil, "jm_next_0")
        return(weaponLayerArray)
}
JR.defineMethod(WeaponLayerArrayLayerCircularStaticPool.jclass, "jm_getInstanceArray_1", WeaponLayerArrayLayerCircularStaticPool.jvm_getInstanceArray_1)



