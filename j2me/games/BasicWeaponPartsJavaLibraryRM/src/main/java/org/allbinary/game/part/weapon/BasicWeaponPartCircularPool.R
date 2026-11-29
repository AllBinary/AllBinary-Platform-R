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
# package org.allbinary.game.part.weapon

BasicWeaponPartCircularPool.jclass <- JR.newClass("BasicWeaponPartCircularPool", function() JObject.jclass, function() list(),
    list(basicWeaponPart = NULL), FALSE)
BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL <- NULL
BasicWeaponPartCircularPool.jclinitDone <- FALSE
BasicWeaponPartCircularPool.jclinit <- function() {
    if (!BasicWeaponPartCircularPool.jclinitDone) {
        BasicWeaponPartCircularPool.jclinitDone <<- TRUE
        BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL <<- BasicWeaponPartCircularPool.jnew_0()
    }
    invisible(NULL)
}
BasicWeaponPartCircularPool.jstatic_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL <- function() { BasicWeaponPartCircularPool.jclinit(); BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL }
BasicWeaponPartCircularPool.jsetstatic_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL <- function(jvalue) { BasicWeaponPartCircularPool.jclinit(); BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL <<- jvalue; invisible(jvalue) }

BasicWeaponPartCircularPool.jfields <- function(this) {
    this$basicWeaponPart <- BasicWeaponPart.jstatic_NULL_BASIC_WEAPON_PART()
    invisible(NULL)
}
BasicWeaponPartCircularPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicWeaponPartCircularPool.jfields(this)
    invisible(this)
}
BasicWeaponPartCircularPool.jnew_0 <- function() { this <- JR.newObject(BasicWeaponPartCircularPool.jclass); BasicWeaponPartCircularPool.jinit_0(this); this }

BasicWeaponPartCircularPool.jvm_init_1 <- function(this, basicWeaponPartFactoryInterface) {
        this$basicWeaponPart <- JR.send(basicWeaponPartFactoryInterface, "jm_getInstance_0")
}
JR.defineMethod(BasicWeaponPartCircularPool.jclass, "jm_init_1", BasicWeaponPartCircularPool.jvm_init_1)

BasicWeaponPartCircularPool.jvm_getInstance_4 <- function(this, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) {
        JR.send(this$basicWeaponPart, "jm_init_4", sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        return(this$basicWeaponPart)
}
JR.defineMethod(BasicWeaponPartCircularPool.jclass, "jm_getInstance_4", BasicWeaponPartCircularPool.jvm_getInstance_4)



