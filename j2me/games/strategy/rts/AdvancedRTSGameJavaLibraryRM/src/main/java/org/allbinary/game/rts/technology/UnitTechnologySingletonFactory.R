# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.rts.technology

UnitTechnologySingletonFactory.jclass <- JR.newClass("UnitTechnologySingletonFactory", function() JObject.jclass, function() list(),
    list(damage = 0, health = 0, reload = 0, repair = 0, speed = 0), FALSE)
UnitTechnologySingletonFactory.jcell_instance <- NULL
UnitTechnologySingletonFactory.jclinitDone <- FALSE
UnitTechnologySingletonFactory.jclinit <- function() {
    if (!UnitTechnologySingletonFactory.jclinitDone) {
        UnitTechnologySingletonFactory.jclinitDone <<- TRUE
        UnitTechnologySingletonFactory.jcell_instance <<- UnitTechnologySingletonFactory.jnew_0()
    }
    invisible(NULL)
}
UnitTechnologySingletonFactory.jstatic_instance <- function() { UnitTechnologySingletonFactory.jclinit(); UnitTechnologySingletonFactory.jcell_instance }
UnitTechnologySingletonFactory.jsetstatic_instance <- function(jvalue) { UnitTechnologySingletonFactory.jclinit(); UnitTechnologySingletonFactory.jcell_instance <<- jvalue; invisible(jvalue) }

UnitTechnologySingletonFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UnitTechnologySingletonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UnitTechnologySingletonFactory.jfields(this)
    invisible(this)
}
UnitTechnologySingletonFactory.jnew_0 <- function() { this <- JR.newObject(UnitTechnologySingletonFactory.jclass); UnitTechnologySingletonFactory.jinit_0(this); this }

UnitTechnologySingletonFactory.jm_getInstance_0 <- function() {
        return(UnitTechnologySingletonFactory.jstatic_instance())
}

UnitTechnologySingletonFactory.jvm_init_0 <- function(this) {
        JR.send(this, "jm_setDamage_1", 0)
        JR.send(this, "jm_setHealth_1", 0)
        JR.send(this, "jm_setReload_1", 0)
        JR.send(this, "jm_setRepair_1", 0)
        JR.send(this, "jm_setSpeed_1", 0)
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_init_0", UnitTechnologySingletonFactory.jvm_init_0)

UnitTechnologySingletonFactory.jvm_getDamage_0 <- function(this) {
        return(this$damage)
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_getDamage_0", UnitTechnologySingletonFactory.jvm_getDamage_0)

UnitTechnologySingletonFactory.jvm_setDamage_1 <- function(this, damage) {
        this$damage <- damage
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_setDamage_1", UnitTechnologySingletonFactory.jvm_setDamage_1)

UnitTechnologySingletonFactory.jvm_getHealth_0 <- function(this) {
        return(this$health)
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_getHealth_0", UnitTechnologySingletonFactory.jvm_getHealth_0)

UnitTechnologySingletonFactory.jvm_setHealth_1 <- function(this, health) {
        this$health <- health
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_setHealth_1", UnitTechnologySingletonFactory.jvm_setHealth_1)

UnitTechnologySingletonFactory.jvm_getReload_0 <- function(this) {
        return(this$reload)
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_getReload_0", UnitTechnologySingletonFactory.jvm_getReload_0)

UnitTechnologySingletonFactory.jvm_setReload_1 <- function(this, reload) {
        this$reload <- reload
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_setReload_1", UnitTechnologySingletonFactory.jvm_setReload_1)

UnitTechnologySingletonFactory.jvm_getRepair_0 <- function(this) {
        return(this$repair)
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_getRepair_0", UnitTechnologySingletonFactory.jvm_getRepair_0)

UnitTechnologySingletonFactory.jvm_setRepair_1 <- function(this, repair) {
        this$repair <- repair
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_setRepair_1", UnitTechnologySingletonFactory.jvm_setRepair_1)

UnitTechnologySingletonFactory.jvm_getSpeed_0 <- function(this) {
        return(this$speed)
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_getSpeed_0", UnitTechnologySingletonFactory.jvm_getSpeed_0)

UnitTechnologySingletonFactory.jvm_setSpeed_1 <- function(this, speed) {
        this$speed <- speed
}
JR.defineMethod(UnitTechnologySingletonFactory.jclass, "jm_setSpeed_1", UnitTechnologySingletonFactory.jvm_setSpeed_1)



