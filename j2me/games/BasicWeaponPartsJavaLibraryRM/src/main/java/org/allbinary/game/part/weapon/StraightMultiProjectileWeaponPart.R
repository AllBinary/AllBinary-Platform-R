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

StraightMultiProjectileWeaponPart.jclass <- JR.newClass("StraightMultiProjectileWeaponPart", function() BasicWeaponPart.jclass, function() list(),
    list(weaponLayerCircularStaticPool = NULL, total = 0, noDecimalTrigTable = NULL), FALSE)
StraightMultiProjectileWeaponPart.jclinitDone <- FALSE
StraightMultiProjectileWeaponPart.jclinit <- function() {
    if (!StraightMultiProjectileWeaponPart.jclinitDone) {
        StraightMultiProjectileWeaponPart.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StraightMultiProjectileWeaponPart.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$noDecimalTrigTable <- NoDecimalTrigTable.jm_getInstance_0()
    invisible(NULL)
}

StraightMultiProjectileWeaponPart.jinit_7 <- function(this, animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship) {
        BasicWeaponPart.jinit_5(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        StraightMultiProjectileWeaponPart.jfields(this)
        this$total <- total
        this$weaponLayerCircularStaticPool <- weaponLayerCircularStaticPool
    invisible(this)
}
StraightMultiProjectileWeaponPart.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(StraightMultiProjectileWeaponPart.jclass); StraightMultiProjectileWeaponPart.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

StraightMultiProjectileWeaponPart.jm_createStraightMultiProjectileWeaponPart_2 <- function(animationInterface, weaponLayerCircularStaticPool) {
        return(StraightMultiProjectileWeaponPart.jnew_7(animationInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER(), weaponLayerCircularStaticPool, 2, WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES(), NoScoreable.jm_getInstance_0(), RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP()))
}

StraightMultiProjectileWeaponPart.jvm_processScore_5 <- function(this, allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        sourceLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        reducedWidth <- (JR.idiv(JR.imul(JR.send(sourceLayerInterface, "jm_getWidth_0"), 8), 10))
        halfWidth <- (JR.shr(reducedWidth, 1))
        x <- JR.send(this$relativeRelationship, "jm_getX_0")
        y <- JR.send(this$relativeRelationship, "jm_getY_0")
        sine <- 0
        beamX <- 0
        cosine <- 0
        beamY <- 0
        weaponLayer <- NULL
        increment <- JR.idiv(reducedWidth, (JR.i32(this$total - 1)))
        next_ <- JR.i32(-halfWidth)
        {
            index <- 0
            while (index < this$total) {
            sine <- (JR.i64(next_ * JR.send(this$noDecimalTrigTable, "jm_sin_1", angle)))
            beamX <- JR.i32((JR.ldiv(sine, JR.get(this$noDecimalTrigTable, "SCALE"))))
            cosine <- (JR.i64(next_ * JR.send(this$noDecimalTrigTable, "jm_cos_1", angle)))
            beamY <- JR.i32(-JR.i32((JR.ldiv(cosine, JR.get(this$noDecimalTrigTable, "SCALE")))))
            weaponLayer <- JR.send(this$weaponLayerCircularStaticPool, "jm_getInstanceWeaponLayer_8", sourceLayerInterface, JR.i32(x + beamX), JR.i32(y + beamY), 0, angle, otherAngle, weaponProperties, scoreableInterface)
            JR.send(allbinaryLayerManager, "jm_append_1", weaponLayer)
            next_ <- JR.i32(next_ + (increment))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(StraightMultiProjectileWeaponPart.jclass, "jm_processScore_5", StraightMultiProjectileWeaponPart.jvm_processScore_5)



