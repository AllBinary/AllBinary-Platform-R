# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

RTSLayerUtil.jclass <- JR.newClass("RTSLayerUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, groupCommonFactory = NULL, MAX_RELOAD_TIME = 0), FALSE)
RTSLayerUtil.jcell_instance <- NULL
RTSLayerUtil.jclinitDone <- FALSE
RTSLayerUtil.jclinit <- function() {
    if (!RTSLayerUtil.jclinitDone) {
        RTSLayerUtil.jclinitDone <<- TRUE
        RTSLayerUtil.jcell_instance <<- RTSLayerUtil.jnew_0()
    }
    invisible(NULL)
}
RTSLayerUtil.jstatic_instance <- function() { RTSLayerUtil.jclinit(); RTSLayerUtil.jcell_instance }
RTSLayerUtil.jsetstatic_instance <- function(jvalue) { RTSLayerUtil.jclinit(); RTSLayerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

RTSLayerUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$groupCommonFactory <- GroupCommonFactory.jm_getInstance_0()
    this$MAX_RELOAD_TIME <- JR.ldiv(Integer.jstatic_MAX_VALUE(), 100000)
    invisible(NULL)
}
RTSLayerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSLayerUtil.jfields(this)
    invisible(this)
}
RTSLayerUtil.jnew_0 <- function() { this <- JR.newObject(RTSLayerUtil.jclass); RTSLayerUtil.jinit_0(this); this }

RTSLayerUtil.jm_getInstance_0 <- function() {
        return(RTSLayerUtil.jstatic_instance())
}

RTSLayerUtil.jvm_createWeaponProperties_3 <- function(this, weaponProperties, currentLevel, lastLevel) {
        reloadTime <- JR.send(weaponProperties, "jm_getReloadTime_0")
        if (lastLevel > currentLevel) {
            reloadTime <- JR.i64(reloadTime + 50)
        } else if (lastLevel < currentLevel) {
            reloadTime <- JR.i64(reloadTime - 50)
        }
        newWeaponProperties <- WeaponProperties.jnew_5(reloadTime, JR.send(weaponProperties, "jm_getTargetingTime_0"), JR.send(JR.send(weaponProperties, "jm_getSpeed_0"), "jm_getUnscaled_0"), JR.imul(JR.idiv(JR.send(weaponProperties, "jm_getDamage_0"), lastLevel), currentLevel), JR.send(weaponProperties, "jm_getDissipation_0"))
        return(newWeaponProperties)
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_createWeaponProperties_3", RTSLayerUtil.jvm_createWeaponProperties_3)

RTSLayerUtil.jvm_downgrade_1 <- function(this, rtsLayer) {
        JR.send(rtsLayer, "jm_setLevel_1", JR.i32(JR.send(rtsLayer, "jm_getLevel_0") - 1))
        partInterfaceArray <- JR.send(rtsLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        partInterface <- NULL
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            partInterface <- JR.aget(partInterfaceArray, index)
            JR.send(partInterface, "jm_setWeaponProperties_1", JR.send(this, "jm_createWeaponProperties_3", JR.send(partInterface, "jm_getWeaponProperties_0"), JR.send(rtsLayer, "jm_getLevel_0"), JR.i32(JR.send(rtsLayer, "jm_getLevel_0") + 1)))
            }
        }
        JR.send(rtsLayer, "jm_select_0")
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_downgrade_1", RTSLayerUtil.jvm_downgrade_1)

RTSLayerUtil.jvm_upgrade_1 <- function(this, rtsLayer) {
        JR.send(rtsLayer, "jm_setLevel_1", JR.i32(JR.send(rtsLayer, "jm_getLevel_0") + 1))
        partInterfaceArray <- JR.send(rtsLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        partInterface <- NULL
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            partInterface <- JR.aget(partInterfaceArray, index)
            JR.send(partInterface, "jm_setWeaponProperties_1", JR.send(this, "jm_createWeaponProperties_3", JR.send(partInterface, "jm_getWeaponProperties_0"), JR.send(rtsLayer, "jm_getLevel_0"), JR.i32(JR.send(rtsLayer, "jm_getLevel_0") - 1)))
            }
        }
        JR.send(rtsLayer, "jm_select_0")
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_upgrade_1", RTSLayerUtil.jvm_upgrade_1)

RTSLayerUtil.jvm_getCostExponential_1 <- function(this, cost) {
        return((JR.ldiv((JR.i64(JR.i64(cost * cost) * cost)), (JR.i64(cost * 1000)))))
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_getCostExponential_1", RTSLayerUtil.jvm_getCostExponential_1)

RTSLayerUtil.jvm_getWeaponPropertiesCost_1 <- function(this, weaponProperties) {
        cost <- (JR.i64((JR.i32(JR.send(weaponProperties, "jm_getDamage_0") + JR.send(weaponProperties, "jm_getRange_0"))) + (JR.lshr((JR.ldiv(this$MAX_RELOAD_TIME, JR.send(weaponProperties, "jm_getReloadTime_0"))), 1))))
        cost <- JR.send(this, "jm_getCostExponential_1", cost)
        return(JR.i32(cost))
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_getWeaponPropertiesCost_1", RTSLayerUtil.jvm_getWeaponPropertiesCost_1)

RTSLayerUtil.jvm_getCost_1 <- function(this, rtsLayer) {
        total <- 0
        partInterfaceArray <- JR.send(rtsLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        partInterface <- NULL
        weaponProperties <- NULL
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            partInterface <- JR.aget(partInterfaceArray, index)
            weaponProperties <- JR.send(partInterface, "jm_getWeaponProperties_0")
            total <- JR.i32(total + (JR.send(this, "jm_getWeaponPropertiesCost_1", weaponProperties)))
                index <- JR.i32(index - 1)
            }
        }
        return(total)
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_getCost_1", RTSLayerUtil.jvm_getCost_1)

RTSLayerUtil.jvm_getDowngradeCost_1 <- function(this, rtsLayer) {
        partInterfaceArray <- JR.send(rtsLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        downgradeCost <- 0
        partInterface <- NULL
        weaponProperties <- NULL
        downgradeWeaponCost <- 0
        currentWeaponCost <- 0
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            partInterface <- JR.aget(partInterfaceArray, index)
            weaponProperties <- JR.send(partInterface, "jm_getWeaponProperties_0")
            downgradeWeaponCost <- JR.send(this, "jm_getWeaponPropertiesCost_1", JR.send(this, "jm_createWeaponProperties_3", weaponProperties, JR.i32(JR.send(rtsLayer, "jm_getLevel_0") - 1), JR.send(rtsLayer, "jm_getLevel_0")))
            currentWeaponCost <- JR.send(this, "jm_getWeaponPropertiesCost_1", weaponProperties)
            downgradeCost <- JR.i32(downgradeCost + ((JR.i32(currentWeaponCost - downgradeWeaponCost))))
                index <- JR.i32(index - 1)
            }
        }
        downgradeCost <- JR.idiv(JR.imul(downgradeCost, 9), 10)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Total Cost: "), "jm_appendint_1", downgradeCost)), this, "getDowngradeCost")
        return(downgradeCost)
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_getDowngradeCost_1", RTSLayerUtil.jvm_getDowngradeCost_1)

RTSLayerUtil.jvm_getUpgradeCost_1 <- function(this, rtsLayer) {
        upgradeCost <- 0
        partInterfaceArray <- JR.send(rtsLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        partInterface <- NULL
        weaponProperties <- NULL
        upgradedWeaponCost <- 0
        currentWeaponCost <- 0
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            partInterface <- JR.aget(partInterfaceArray, index)
            weaponProperties <- JR.send(partInterface, "jm_getWeaponProperties_0")
            upgradedWeaponCost <- JR.send(this, "jm_getWeaponPropertiesCost_1", JR.send(this, "jm_createWeaponProperties_3", weaponProperties, JR.i32(JR.send(rtsLayer, "jm_getLevel_0") + 1), JR.send(rtsLayer, "jm_getLevel_0")))
            currentWeaponCost <- JR.send(this, "jm_getWeaponPropertiesCost_1", weaponProperties)
            upgradeCost <- JR.i32(upgradeCost + ((JR.i32(upgradedWeaponCost - currentWeaponCost))))
                index <- JR.i32(index - 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Total Cost: "), "jm_appendint_1", upgradeCost)), this, "getUpgradeCost")
        return(upgradeCost)
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_getUpgradeCost_1", RTSLayerUtil.jvm_getUpgradeCost_1)

RTSLayerUtil.jvm_destroyAndClear_1 <- function(this, list) {
        rtsLayer <- NULL
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(list, "jm_get_1", index)
            JR.send(rtsLayer, "jm_setDestroyed_1", TRUE)
                index <- JR.i32(index - 1)
            }
        }
        JR.send(list, "jm_clear_0")
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_destroyAndClear_1", RTSLayerUtil.jvm_destroyAndClear_1)

RTSLayerUtil.jvm_createFakeRTSLayerHashtable_1 <- function(this, baseRaceTrackGeographicMap) {
        hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        layerManager <- FakeLayerManager.jnew_1(GameInfo.jstatic_NONE())
        JR.send(layerManager, "jm_setGeographicMapInterface_1", JR.arrayOf(list(), baseRaceTrackGeographicMap))
        JR.send(hashtable, "jm_put_2", AllBinaryGameLayerManager.jstatic_ID(), layerManager)
        JR.send(hashtable, "jm_put_2", JR.get(DirectionFactory.jm_getInstance_0(), "NAME"), JR.get(DirectionFactory.jm_getInstance_0(), "LEFT"))
        JR.send(hashtable, "jm_put_2", JR.get(this$groupCommonFactory, "ID"), JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"))
        return(hashtable)
}
JR.defineMethod(RTSLayerUtil.jclass, "jm_createFakeRTSLayerHashtable_1", RTSLayerUtil.jvm_createFakeRTSLayerHashtable_1)



