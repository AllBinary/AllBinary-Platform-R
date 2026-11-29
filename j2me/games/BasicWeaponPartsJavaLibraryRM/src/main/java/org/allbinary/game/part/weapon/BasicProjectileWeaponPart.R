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

BasicProjectileWeaponPart.jclass <- JR.newClass("BasicProjectileWeaponPart", function() BasicWeaponPart.jclass, function() list(),
    list(weaponLayerCircularStaticPool = NULL), FALSE)
BasicProjectileWeaponPart.jclinitDone <- FALSE
BasicProjectileWeaponPart.jclinit <- function() {
    if (!BasicProjectileWeaponPart.jclinitDone) {
        BasicProjectileWeaponPart.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProjectileWeaponPart.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicProjectileWeaponPart.jinit_6 <- function(this, animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, weaponProperties, scoreableInterface, relativeRelationship) {
        BasicWeaponPart.jinit_5(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        BasicProjectileWeaponPart.jfields(this)
        this$weaponLayerCircularStaticPool <- weaponLayerCircularStaticPool
    invisible(this)
}
BasicProjectileWeaponPart.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(BasicProjectileWeaponPart.jclass); BasicProjectileWeaponPart.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

BasicProjectileWeaponPart.jm_createBasicProjectileWeaponPart_2 <- function(animationInterface, weaponLayerCircularStaticPool) {
        return(BasicProjectileWeaponPart.jnew_6(animationInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER(), weaponLayerCircularStaticPool, WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES(), NoScoreable.jm_getInstance_0(), RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP()))
}

BasicProjectileWeaponPart.jvm_processScore_5 <- function(this, allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        weaponLayer <- JR.send(this$weaponLayerCircularStaticPool, "jm_getInstanceWeaponLayer_8", JR.send(this, "jm_getOwnerLayerInterface_0"), JR.send(this$relativeRelationship, "jm_getX_0"), JR.send(this$relativeRelationship, "jm_getY_0"), JR.send(this$relativeRelationship, "jm_getZ_0"), angle, otherAngle, weaponProperties, scoreableInterface)
        JR.send(allbinaryLayerManager, "jm_append_1", weaponLayer)
}
JR.defineMethod(BasicProjectileWeaponPart.jclass, "jm_processScore_5", BasicProjectileWeaponPart.jvm_processScore_5)



