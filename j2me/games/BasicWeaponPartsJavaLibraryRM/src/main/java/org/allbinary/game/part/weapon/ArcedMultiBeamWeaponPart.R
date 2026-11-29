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

ArcedMultiBeamWeaponPart.jclass <- JR.newClass("ArcedMultiBeamWeaponPart", function() BasicWeaponPart.jclass, function() list(),
    list(weaponLayerCircularStaticPool = NULL, total = 0, TOTAL_ANGLE = 0), FALSE)
ArcedMultiBeamWeaponPart.jclinitDone <- FALSE
ArcedMultiBeamWeaponPart.jclinit <- function() {
    if (!ArcedMultiBeamWeaponPart.jclinitDone) {
        ArcedMultiBeamWeaponPart.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ArcedMultiBeamWeaponPart.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$TOTAL_ANGLE <- JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")
    invisible(NULL)
}

ArcedMultiBeamWeaponPart.jinit_7 <- function(this, animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship) {
        BasicWeaponPart.jinit_5(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        ArcedMultiBeamWeaponPart.jfields(this)
        this$total <- total
        this$weaponLayerCircularStaticPool <- weaponLayerCircularStaticPool
    invisible(this)
}
ArcedMultiBeamWeaponPart.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(ArcedMultiBeamWeaponPart.jclass); ArcedMultiBeamWeaponPart.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

ArcedMultiBeamWeaponPart.jvm_processScore_5 <- function(this, allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        increment <- JR.i16((JR.idiv((JR.i32(this$total - 1)), this$TOTAL_ANGLE)))
        minAngle <- JR.i16((JR.i32(angle - (JR.shr((JR.imul(increment, this$total)), 1)))))
        next_ <- 0
        weaponLayer <- NULL
        {
            index <- 0
            while (index < this$total) {
            weaponLayer <- JR.send(this$weaponLayerCircularStaticPool, "jm_getInstanceWeaponLayer_8", JR.send(this, "jm_getOwnerLayerInterface_0"), JR.send(this$relativeRelationship, "jm_getX_0"), JR.send(this$relativeRelationship, "jm_getY_0"), 0, (JR.i32(minAngle + increment)), otherAngle, weaponProperties, scoreableInterface)
            JR.send(allbinaryLayerManager, "jm_append_1", weaponLayer)
            next_ <- JR.i32(next_ + (increment))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ArcedMultiBeamWeaponPart.jclass, "jm_processScore_5", ArcedMultiBeamWeaponPart.jvm_processScore_5)



