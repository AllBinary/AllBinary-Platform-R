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

RepairTechnology.jclass <- JR.newClass("RepairTechnology", function() JObject.jclass, function() list(RTSInterface.jclass),
    list(level = 0, maxLevel = 0), FALSE)
RepairTechnology.jclinitDone <- FALSE
RepairTechnology.jclinit <- function() {
    if (!RepairTechnology.jclinitDone) {
        RepairTechnology.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RepairTechnology.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RepairTechnology.jinit_1 <- function(this, maxLevel) {
    JObject.jinit_0(this)
    RepairTechnology.jfields(this)
        this$maxLevel <- maxLevel
    invisible(this)
}
RepairTechnology.jnew_1 <- function(jp1) { this <- JR.newObject(RepairTechnology.jclass); RepairTechnology.jinit_1(this, jp1); this }

RepairTechnology.jvm_isCompleted_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RepairTechnology.jclass, "jm_isCompleted_0", RepairTechnology.jvm_isCompleted_0)

RepairTechnology.jvm_getPercentComplete_0 <- function(this) {
        return(0)
}
JR.defineMethod(RepairTechnology.jclass, "jm_getPercentComplete_0", RepairTechnology.jvm_getPercentComplete_0)

RepairTechnology.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(RepairTechnology.jclass, "jm_getLevel_0", RepairTechnology.jvm_getLevel_0)

RepairTechnology.jvm_getMaxLevel_0 <- function(this) {
        return(this$maxLevel)
}
JR.defineMethod(RepairTechnology.jclass, "jm_getMaxLevel_0", RepairTechnology.jvm_getMaxLevel_0)

RepairTechnology.jvm_getCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(RepairTechnology.jclass, "jm_getCost_0", RepairTechnology.jvm_getCost_0)

RepairTechnology.jvm_downgrade_0 <- function(this) {
}
JR.defineMethod(RepairTechnology.jclass, "jm_downgrade_0", RepairTechnology.jvm_downgrade_0)

RepairTechnology.jvm_getDowngradeCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(RepairTechnology.jclass, "jm_getDowngradeCost_0", RepairTechnology.jvm_getDowngradeCost_0)

RepairTechnology.jvm_isDowngradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RepairTechnology.jclass, "jm_isDowngradeable_0", RepairTechnology.jvm_isDowngradeable_0)

RepairTechnology.jvm_getUpgradeCost_0 <- function(this) {
        return(JR.imul((JR.imul(JR.send(this, "jm_getLevel_0"), JR.send(this, "jm_getLevel_0"))), 1000))
}
JR.defineMethod(RepairTechnology.jclass, "jm_getUpgradeCost_0", RepairTechnology.jvm_getUpgradeCost_0)

RepairTechnology.jvm_isUpgradeable_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") < JR.send(this, "jm_getMaxLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(RepairTechnology.jclass, "jm_isUpgradeable_0", RepairTechnology.jvm_isUpgradeable_0)

RepairTechnology.jvm_upgrade_0 <- function(this) {
        this$level <- JR.i32(this$level + 1)
        unitTechnologySingletonFactory <- UnitTechnologySingletonFactory.jm_getInstance_0()
        JR.send(unitTechnologySingletonFactory, "jm_setRepair_1", JR.i32(JR.send(unitTechnologySingletonFactory, "jm_getRepair_0") + (JR.imul(JR.send(this, "jm_getLevel_0"), 10))))
}
JR.defineMethod(RepairTechnology.jclass, "jm_upgrade_0", RepairTechnology.jvm_upgrade_0)

RepairTechnology.jvm_isSelfUpgradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RepairTechnology.jclass, "jm_isSelfUpgradeable_0", RepairTechnology.jvm_isSelfUpgradeable_0)



