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

SpeedTechnology.jclass <- JR.newClass("SpeedTechnology", function() JObject.jclass, function() list(RTSInterface.jclass),
    list(level = 0, maxLevel = 0), FALSE)
SpeedTechnology.jclinitDone <- FALSE
SpeedTechnology.jclinit <- function() {
    if (!SpeedTechnology.jclinitDone) {
        SpeedTechnology.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpeedTechnology.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SpeedTechnology.jinit_1 <- function(this, maxLevel) {
    JObject.jinit_0(this)
    SpeedTechnology.jfields(this)
        this$maxLevel <- maxLevel
    invisible(this)
}
SpeedTechnology.jnew_1 <- function(jp1) { this <- JR.newObject(SpeedTechnology.jclass); SpeedTechnology.jinit_1(this, jp1); this }

SpeedTechnology.jvm_isCompleted_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_isCompleted_0", SpeedTechnology.jvm_isCompleted_0)

SpeedTechnology.jvm_getPercentComplete_0 <- function(this) {
        return(0)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_getPercentComplete_0", SpeedTechnology.jvm_getPercentComplete_0)

SpeedTechnology.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_getLevel_0", SpeedTechnology.jvm_getLevel_0)

SpeedTechnology.jvm_getMaxLevel_0 <- function(this) {
        return(this$maxLevel)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_getMaxLevel_0", SpeedTechnology.jvm_getMaxLevel_0)

SpeedTechnology.jvm_getCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_getCost_0", SpeedTechnology.jvm_getCost_0)

SpeedTechnology.jvm_downgrade_0 <- function(this) {
}
JR.defineMethod(SpeedTechnology.jclass, "jm_downgrade_0", SpeedTechnology.jvm_downgrade_0)

SpeedTechnology.jvm_getDowngradeCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_getDowngradeCost_0", SpeedTechnology.jvm_getDowngradeCost_0)

SpeedTechnology.jvm_isDowngradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_isDowngradeable_0", SpeedTechnology.jvm_isDowngradeable_0)

SpeedTechnology.jvm_getUpgradeCost_0 <- function(this) {
        return(JR.imul((JR.imul(JR.send(this, "jm_getLevel_0"), JR.send(this, "jm_getLevel_0"))), 1000))
}
JR.defineMethod(SpeedTechnology.jclass, "jm_getUpgradeCost_0", SpeedTechnology.jvm_getUpgradeCost_0)

SpeedTechnology.jvm_isUpgradeable_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") < JR.send(this, "jm_getMaxLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(SpeedTechnology.jclass, "jm_isUpgradeable_0", SpeedTechnology.jvm_isUpgradeable_0)

SpeedTechnology.jvm_upgrade_0 <- function(this) {
        this$level <- JR.i32(this$level + 1)
        unitTechnologySingletonFactory <- UnitTechnologySingletonFactory.jm_getInstance_0()
        JR.send(unitTechnologySingletonFactory, "jm_setSpeed_1", JR.i32(JR.send(unitTechnologySingletonFactory, "jm_getSpeed_0") + (JR.imul(JR.send(this, "jm_getLevel_0"), 100))))
}
JR.defineMethod(SpeedTechnology.jclass, "jm_upgrade_0", SpeedTechnology.jvm_upgrade_0)

SpeedTechnology.jvm_isSelfUpgradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(SpeedTechnology.jclass, "jm_isSelfUpgradeable_0", SpeedTechnology.jvm_isSelfUpgradeable_0)



