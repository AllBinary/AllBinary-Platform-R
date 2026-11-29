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

ReloadTechnology.jclass <- JR.newClass("ReloadTechnology", function() JObject.jclass, function() list(RTSInterface.jclass),
    list(level = 0, maxLevel = 0), FALSE)
ReloadTechnology.jclinitDone <- FALSE
ReloadTechnology.jclinit <- function() {
    if (!ReloadTechnology.jclinitDone) {
        ReloadTechnology.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ReloadTechnology.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ReloadTechnology.jinit_1 <- function(this, maxLevel) {
    JObject.jinit_0(this)
    ReloadTechnology.jfields(this)
        this$maxLevel <- maxLevel
    invisible(this)
}
ReloadTechnology.jnew_1 <- function(jp1) { this <- JR.newObject(ReloadTechnology.jclass); ReloadTechnology.jinit_1(this, jp1); this }

ReloadTechnology.jvm_isCompleted_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_isCompleted_0", ReloadTechnology.jvm_isCompleted_0)

ReloadTechnology.jvm_getPercentComplete_0 <- function(this) {
        return(0)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_getPercentComplete_0", ReloadTechnology.jvm_getPercentComplete_0)

ReloadTechnology.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_getLevel_0", ReloadTechnology.jvm_getLevel_0)

ReloadTechnology.jvm_getMaxLevel_0 <- function(this) {
        return(this$maxLevel)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_getMaxLevel_0", ReloadTechnology.jvm_getMaxLevel_0)

ReloadTechnology.jvm_getCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_getCost_0", ReloadTechnology.jvm_getCost_0)

ReloadTechnology.jvm_downgrade_0 <- function(this) {
}
JR.defineMethod(ReloadTechnology.jclass, "jm_downgrade_0", ReloadTechnology.jvm_downgrade_0)

ReloadTechnology.jvm_getDowngradeCost_0 <- function(this) {
        return(0)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_getDowngradeCost_0", ReloadTechnology.jvm_getDowngradeCost_0)

ReloadTechnology.jvm_isDowngradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_isDowngradeable_0", ReloadTechnology.jvm_isDowngradeable_0)

ReloadTechnology.jvm_getUpgradeCost_0 <- function(this) {
        return(JR.imul((JR.imul(JR.send(this, "jm_getLevel_0"), JR.send(this, "jm_getLevel_0"))), 1000))
}
JR.defineMethod(ReloadTechnology.jclass, "jm_getUpgradeCost_0", ReloadTechnology.jvm_getUpgradeCost_0)

ReloadTechnology.jvm_isUpgradeable_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") < JR.send(this, "jm_getMaxLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(ReloadTechnology.jclass, "jm_isUpgradeable_0", ReloadTechnology.jvm_isUpgradeable_0)

ReloadTechnology.jvm_upgrade_0 <- function(this) {
        this$level <- JR.i32(this$level + 1)
        unitTechnologySingletonFactory <- UnitTechnologySingletonFactory.jm_getInstance_0()
        JR.send(unitTechnologySingletonFactory, "jm_setReload_1", JR.i32(JR.send(unitTechnologySingletonFactory, "jm_getReload_0") + (JR.imul(JR.send(this, "jm_getLevel_0"), 10))))
}
JR.defineMethod(ReloadTechnology.jclass, "jm_upgrade_0", ReloadTechnology.jvm_upgrade_0)

ReloadTechnology.jvm_isSelfUpgradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ReloadTechnology.jclass, "jm_isSelfUpgradeable_0", ReloadTechnology.jvm_isSelfUpgradeable_0)



