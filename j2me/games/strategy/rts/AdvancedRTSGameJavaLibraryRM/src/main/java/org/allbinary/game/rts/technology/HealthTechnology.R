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

HealthTechnology.jclass <- JR.newClass("HealthTechnology", function() JObject.jclass, function() list(RTSInterface.jclass),
    list(level = 0, maxLevel = 0), FALSE)
HealthTechnology.jclinitDone <- FALSE
HealthTechnology.jclinit <- function() {
    if (!HealthTechnology.jclinitDone) {
        HealthTechnology.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthTechnology.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HealthTechnology.jinit_1 <- function(this, maxLevel) {
    JObject.jinit_0(this)
    HealthTechnology.jfields(this)
        this$maxLevel <- maxLevel
    invisible(this)
}
HealthTechnology.jnew_1 <- function(jp1) { this <- JR.newObject(HealthTechnology.jclass); HealthTechnology.jinit_1(this, jp1); this }

HealthTechnology.jvm_isCompleted_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(HealthTechnology.jclass, "jm_isCompleted_0", HealthTechnology.jvm_isCompleted_0)

HealthTechnology.jvm_getPercentComplete_0 <- function(this) {
        return(0)
}
JR.defineMethod(HealthTechnology.jclass, "jm_getPercentComplete_0", HealthTechnology.jvm_getPercentComplete_0)

HealthTechnology.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(HealthTechnology.jclass, "jm_getLevel_0", HealthTechnology.jvm_getLevel_0)

HealthTechnology.jvm_getMaxLevel_0 <- function(this) {
        return(this$maxLevel)
}
JR.defineMethod(HealthTechnology.jclass, "jm_getMaxLevel_0", HealthTechnology.jvm_getMaxLevel_0)

HealthTechnology.jvm_getCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(HealthTechnology.jclass, "jm_getCost_0", HealthTechnology.jvm_getCost_0)

HealthTechnology.jvm_downgrade_0 <- function(this) {
}
JR.defineMethod(HealthTechnology.jclass, "jm_downgrade_0", HealthTechnology.jvm_downgrade_0)

HealthTechnology.jvm_getDowngradeCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(HealthTechnology.jclass, "jm_getDowngradeCost_0", HealthTechnology.jvm_getDowngradeCost_0)

HealthTechnology.jvm_isDowngradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(HealthTechnology.jclass, "jm_isDowngradeable_0", HealthTechnology.jvm_isDowngradeable_0)

HealthTechnology.jvm_getUpgradeCost_0 <- function(this) {
        return(JR.imul((JR.imul(JR.send(this, "jm_getLevel_0"), JR.send(this, "jm_getLevel_0"))), 1000))
}
JR.defineMethod(HealthTechnology.jclass, "jm_getUpgradeCost_0", HealthTechnology.jvm_getUpgradeCost_0)

HealthTechnology.jvm_isUpgradeable_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") < JR.send(this, "jm_getMaxLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(HealthTechnology.jclass, "jm_isUpgradeable_0", HealthTechnology.jvm_isUpgradeable_0)

HealthTechnology.jvm_upgrade_0 <- function(this) {
        this$level <- JR.i32(this$level + 1)
        unitTechnologySingletonFactory <- UnitTechnologySingletonFactory.jm_getInstance_0()
        JR.send(unitTechnologySingletonFactory, "jm_setHealth_1", JR.i32(JR.send(unitTechnologySingletonFactory, "jm_getHealth_0") + (JR.imul(JR.send(this, "jm_getLevel_0"), 100))))
}
JR.defineMethod(HealthTechnology.jclass, "jm_upgrade_0", HealthTechnology.jvm_upgrade_0)

HealthTechnology.jvm_isSelfUpgradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(HealthTechnology.jclass, "jm_isSelfUpgradeable_0", HealthTechnology.jvm_isSelfUpgradeable_0)



