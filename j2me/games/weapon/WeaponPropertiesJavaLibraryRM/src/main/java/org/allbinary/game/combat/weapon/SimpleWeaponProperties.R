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
# package org.allbinary.game.combat.weapon

SimpleWeaponProperties.jclass <- JR.newClass("SimpleWeaponProperties", function() JObject.jclass, function() list(),
    list(damage = 0, dissipation = 0, range = 0), FALSE)
SimpleWeaponProperties.jclinitDone <- FALSE
SimpleWeaponProperties.jclinit <- function() {
    if (!SimpleWeaponProperties.jclinitDone) {
        SimpleWeaponProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleWeaponProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}
SimpleWeaponProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SimpleWeaponProperties.jfields(this)
    invisible(this)
}
SimpleWeaponProperties.jnew_0 <- function() { this <- JR.newObject(SimpleWeaponProperties.jclass); SimpleWeaponProperties.jinit_0(this); this }

SimpleWeaponProperties.jvm_set_1 <- function(this, simpleWeaponProperties) {
        JR.send(this, "jm_setDamage_1", JR.send(simpleWeaponProperties, "jm_getDamage_0"))
        JR.send(this, "jm_setDissipation_1", JR.send(simpleWeaponProperties, "jm_getDissipation_0"))
        JR.send(this, "jm_setRange_1", JR.send(simpleWeaponProperties, "jm_getRange_0"))
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_set_1", SimpleWeaponProperties.jvm_set_1)

SimpleWeaponProperties.jvm_setDamage_1 <- function(this, damage) {
        this$damage <- damage
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_setDamage_1", SimpleWeaponProperties.jvm_setDamage_1)

SimpleWeaponProperties.jvm_getDamage_0 <- function(this) {
        return(this$damage)
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_getDamage_0", SimpleWeaponProperties.jvm_getDamage_0)

SimpleWeaponProperties.jvm_setDissipation_1 <- function(this, dissipation) {
        this$dissipation <- dissipation
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_setDissipation_1", SimpleWeaponProperties.jvm_setDissipation_1)

SimpleWeaponProperties.jvm_getDissipation_0 <- function(this) {
        return(this$dissipation)
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_getDissipation_0", SimpleWeaponProperties.jvm_getDissipation_0)

SimpleWeaponProperties.jvm_getRange_0 <- function(this) {
        return(this$range)
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_getRange_0", SimpleWeaponProperties.jvm_getRange_0)

SimpleWeaponProperties.jvm_setRange_1 <- function(this, range) {
        this$range <- range
}
JR.defineMethod(SimpleWeaponProperties.jclass, "jm_setRange_1", SimpleWeaponProperties.jvm_setRange_1)



