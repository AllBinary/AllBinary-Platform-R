# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.building

BuildingPropertiesFactory.jclass <- JR.newClass("BuildingPropertiesFactory", function() JObject.jclass, function() list(),
    list(damageFloatersPaintableInterface = NULL), FALSE)
BuildingPropertiesFactory.jcell_instance <- NULL
BuildingPropertiesFactory.jclinitDone <- FALSE
BuildingPropertiesFactory.jclinit <- function() {
    if (!BuildingPropertiesFactory.jclinitDone) {
        BuildingPropertiesFactory.jclinitDone <<- TRUE
        BuildingPropertiesFactory.jcell_instance <<- BuildingPropertiesFactory.jnew_0()
    }
    invisible(NULL)
}
BuildingPropertiesFactory.jstatic_instance <- function() { BuildingPropertiesFactory.jclinit(); BuildingPropertiesFactory.jcell_instance }
BuildingPropertiesFactory.jsetstatic_instance <- function(jvalue) { BuildingPropertiesFactory.jclinit(); BuildingPropertiesFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BuildingPropertiesFactory.jfields <- function(this) {
    this$damageFloatersPaintableInterface <- NullPaintable.jm_getInstance_0()
    invisible(NULL)
}
BuildingPropertiesFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BuildingPropertiesFactory.jfields(this)
    invisible(this)
}
BuildingPropertiesFactory.jnew_0 <- function() { this <- JR.newObject(BuildingPropertiesFactory.jclass); BuildingPropertiesFactory.jinit_0(this); this }

BuildingPropertiesFactory.jm_getInstance_0 <- function() {
        return(BuildingPropertiesFactory.jstatic_instance())
}

BuildingPropertiesFactory.jvm_getEfficiencyPerLevel_1 <- function(this, buildingLayer) {
        return(JR.i32(JR.idiv(10000, JR.send(buildingLayer, "jm_getMaxLevel_0")) + JR.irem(10000, JR.send(buildingLayer, "jm_getMaxLevel_0"))))
}
JR.defineMethod(BuildingPropertiesFactory.jclass, "jm_getEfficiencyPerLevel_1", BuildingPropertiesFactory.jvm_getEfficiencyPerLevel_1)

BuildingPropertiesFactory.jvm_getDamageFloaters_1 <- function(this, buildingLayer) {
        damageFloaters <- DamageFloaters.jm_getInstance_0()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "DAMAGE_FLOATERS"))) {
            damageFloaters <- PtsDamageFloaters.jnew_1(buildingLayer)
            this$damageFloatersPaintableInterface <- damageFloaters
        } else {
            damageFloaters <- DamageFloaters.jnew_0()
        }
        return(damageFloaters)
}
JR.defineMethod(BuildingPropertiesFactory.jclass, "jm_getDamageFloaters_1", BuildingPropertiesFactory.jvm_getDamageFloaters_1)

BuildingPropertiesFactory.jvm_getHealthBar_1 <- function(this, buildingLayer) {
        healthBar <- NullPaintable.jm_getInstance_0()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "HEALTH_BARS"))) {
            healthBar <- HealthBar.jnew_4(buildingLayer, JR.send(buildingLayer, "jm_getHealthInterface_0"), HealthBarTwodAnimation.jnew_2(buildingLayer, JR.get(BasicHudFactory.jm_getInstance_0(), "BOTTOMLEFT")), JR.i32(-1))
        }
        return(healthBar)
}
JR.defineMethod(BuildingPropertiesFactory.jclass, "jm_getHealthBar_1", BuildingPropertiesFactory.jvm_getHealthBar_1)

BuildingPropertiesFactory.jvm_getHashtable_0 <- function(this) {
        return(JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0"))
}
JR.defineMethod(BuildingPropertiesFactory.jclass, "jm_getHashtable_0", BuildingPropertiesFactory.jvm_getHashtable_0)

BuildingPropertiesFactory.jvm_getTrackingEvent_1 <- function(this, buildingLayer) {
        return(TrackingEvent.jnew_1(buildingLayer))
}
JR.defineMethod(BuildingPropertiesFactory.jclass, "jm_getTrackingEvent_1", BuildingPropertiesFactory.jvm_getTrackingEvent_1)



