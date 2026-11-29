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

BasicWeaponPart.jclass <- JR.newClass("BasicWeaponPart", function() JObject.jclass, function() list(PartInterface.jclass, SalvoInterface.jclass),
    list(animationInterface = NULL, ownerLayerInterface = NULL, weaponProperties = NULL, scoreableInterface = NULL, relativeRelationship = NULL), FALSE)
BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART <- NULL
BasicWeaponPart.jclinitDone <- FALSE
BasicWeaponPart.jclinit <- function() {
    if (!BasicWeaponPart.jclinitDone) {
        BasicWeaponPart.jclinitDone <<- TRUE
        BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART <<- BasicWeaponPart.jm_createBasicWeaponPart_1(JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0))
    }
    invisible(NULL)
}
BasicWeaponPart.jstatic_NULL_BASIC_WEAPON_PART <- function() { BasicWeaponPart.jclinit(); BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART }
BasicWeaponPart.jsetstatic_NULL_BASIC_WEAPON_PART <- function(jvalue) { BasicWeaponPart.jclinit(); BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART <<- jvalue; invisible(jvalue) }

BasicWeaponPart.jfields <- function(this) {
    this$animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    this$ownerLayerInterface <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    this$weaponProperties <- WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES()
    this$scoreableInterface <- NoScoreable.jm_getInstance_0()
    this$relativeRelationship <- RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP()
    invisible(NULL)
}

BasicWeaponPart.jinit_5 <- function(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) {
    JObject.jinit_0(this)
    BasicWeaponPart.jfields(this)
        JR.send(this, "jm_init_4", sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        JR.send(this, "jm_setAnimationInterface_1", animationInterface)
    invisible(this)
}
BasicWeaponPart.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(BasicWeaponPart.jclass); BasicWeaponPart.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

BasicWeaponPart.jm_createBasicWeaponPart_1 <- function(animationInterface) {
        return(BasicWeaponPart.jnew_5(animationInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER(), WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES(), NoScoreable.jm_getInstance_0(), RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP()))
}

BasicWeaponPart.jvm_init_4 <- function(this, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) {
        JR.send(this, "jm_setOwnerLayerInterface_1", sourceLayerInterface)
        JR.send(this, "jm_setWeaponProperties_1", weaponProperties)
        this$scoreableInterface <- scoreableInterface
        this$relativeRelationship <- relativeRelationship
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_init_4", BasicWeaponPart.jvm_init_4)

BasicWeaponPart.jvm_process_3 <- function(this, allbinaryLayerManager, angle, otherAngle) {
        JR.send(this, "jm_processScore_5", allbinaryLayerManager, angle, otherAngle, JR.send(this, "jm_getWeaponProperties_0"), this$scoreableInterface)
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_process_3", BasicWeaponPart.jvm_process_3)

BasicWeaponPart.jvm_processScore_5 <- function(this, allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_processScore_5", BasicWeaponPart.jvm_processScore_5)

BasicWeaponPart.jvm_getOwnerLayerInterface_0 <- function(this) {
        return(this$ownerLayerInterface)
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_getOwnerLayerInterface_0", BasicWeaponPart.jvm_getOwnerLayerInterface_0)

BasicWeaponPart.jvm_setOwnerLayerInterface_1 <- function(this, ownerLayerInterface) {
        this$ownerLayerInterface <- ownerLayerInterface
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_setOwnerLayerInterface_1", BasicWeaponPart.jvm_setOwnerLayerInterface_1)

BasicWeaponPart.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_getAnimationInterface_0", BasicWeaponPart.jvm_getAnimationInterface_0)

BasicWeaponPart.jvm_setAnimationInterface_1 <- function(this, animationInterface) {
        this$animationInterface <- animationInterface
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_setAnimationInterface_1", BasicWeaponPart.jvm_setAnimationInterface_1)

BasicWeaponPart.jvm_paint_1 <- function(this, graphics) {
        viewPosition <- JR.send(JR.send(this, "jm_getOwnerLayerInterface_0"), "jm_getViewPosition_0")
        viewX <- JR.send(viewPosition, "jm_getX_0")
        viewY <- JR.send(viewPosition, "jm_getY_0")
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, viewX, viewY)
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_paint_1", BasicWeaponPart.jvm_paint_1)

BasicWeaponPart.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_paintThreed_1", BasicWeaponPart.jvm_paintThreed_1)

BasicWeaponPart.jvm_getWeaponProperties_0 <- function(this) {
        return(this$weaponProperties)
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_getWeaponProperties_0", BasicWeaponPart.jvm_getWeaponProperties_0)

BasicWeaponPart.jvm_setWeaponProperties_1 <- function(this, weaponProperties) {
        this$weaponProperties <- weaponProperties
}
JR.defineMethod(BasicWeaponPart.jclass, "jm_setWeaponProperties_1", BasicWeaponPart.jvm_setWeaponProperties_1)



