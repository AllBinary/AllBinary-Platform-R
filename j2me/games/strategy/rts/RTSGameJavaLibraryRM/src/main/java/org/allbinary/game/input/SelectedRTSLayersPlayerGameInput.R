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
# package org.allbinary.game.input

SelectedRTSLayersPlayerGameInput.jclass <- JR.newClass("SelectedRTSLayersPlayerGameInput", function() PlayerGameInput.jclass, function() list(),
    list(inputProcessorArray = NULL, list = NULL, isSingleKeyProcessing = FALSE, selectedRTSLayersList = NULL, preSelectedRTSLayersList = NULL, paintSelectedRTSLayersList = NULL, rtsPlayerLayerInterface = NULL, selectRTSLayerVisitorInterface = NULL, upgradeGameNotificationEvent = NULL, noMoneyGameNotificationEvent = NULL, downgradeGameNotificationEvent = NULL), FALSE)
SelectedRTSLayersPlayerGameInput.jclinitDone <- FALSE
SelectedRTSLayersPlayerGameInput.jclinit <- function() {
    if (!SelectedRTSLayersPlayerGameInput.jclinitDone) {
        SelectedRTSLayersPlayerGameInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectedRTSLayersPlayerGameInput.jfields <- function(this) {
    this$inputProcessorArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    invisible(NULL)
    this$isSingleKeyProcessing <- JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS")) || JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_PRESS"))
    this$selectedRTSLayersList <- BasicArrayListD.jnew_0()
    this$preSelectedRTSLayersList <- BasicArrayListD.jnew_0()
    this$paintSelectedRTSLayersList <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SelectedRTSLayersPlayerGameInput.jinit_5 <- function(this, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface) {
        PlayerGameInput.jinit_3(this, list, BasicArrayListD.jnew_0(), playerInputId)
        SelectedRTSLayersPlayerGameInput.jfields(this)
        JR.send(this, "jm_initInputProcessors_0")
        this$rtsPlayerLayerInterface <- rtsPlayerLayerInterface
        this$list <- list
        this$selectRTSLayerVisitorInterface <- JR.send(selectRTSLayerVisitorFactoryInterface, "jm_create_1", this)
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$upgradeGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "UPGRADE"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$noMoneyGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NO_MONEY"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$downgradeGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "DOWNGRADE"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(this)
}
SelectedRTSLayersPlayerGameInput.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(SelectedRTSLayersPlayerGameInput.jclass); SelectedRTSLayersPlayerGameInput.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

SelectedRTSLayersPlayerGameInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$upgradeGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$noMoneyGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$downgradeGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_setAllBinaryGameLayerManager_1", SelectedRTSLayersPlayerGameInput.jvm_setAllBinaryGameLayerManager_1)

SelectedRTSLayersPlayerGameInput.jvm_isSelected_1 <- function(this, rtsLayer) {
        if (JR.send(this$selectedRTSLayersList, "jm_contains_1", rtsLayer)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_isSelected_1", SelectedRTSLayersPlayerGameInput.jvm_isSelected_1)

SelectedRTSLayersPlayerGameInput.jvm_upgrade_0 <- function(this) {
        anyChanged <- FALSE
        {
            index <- JR.i32(JR.send(this$selectedRTSLayersList, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(this$selectedRTSLayersList, "jm_get_1", index)
            if (JR.send(rtsLayer, "jm_isUpgradeable_0")) {
                capital <- JR.send(this$rtsPlayerLayerInterface, "jm_getCapital_0")
                upgradeCost <- JR.send(rtsLayer, "jm_getUpgradeCost_0")
                if (upgradeCost <= JR.send(capital, "jm_getTotalMoney_0")) {
                    anyChanged <- TRUE
                    JR.send(this$rtsPlayerLayerInterface, "jm_add_1", UpgradeSound.jm_getInstance_0())
                    JR.send(rtsLayer, "jm_upgrade_0")
                    JR.send(capital, "jm_removeMoney_1", upgradeCost)
                    if (!JR.send(this$rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                        JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$upgradeGameNotificationEvent)
                    }
                } else {
                    JR.send(this$rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                    if (!JR.send(this$rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                        JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$noMoneyGameNotificationEvent)
                    }
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        if (anyChanged) {
            rtsPlayerGameInput <- (JR.send(this$rtsPlayerLayerInterface, "jm_getPlayerGameInput_0"))
            JR.send(rtsPlayerGameInput, "jm_updatePaintable_0")
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_upgrade_0", SelectedRTSLayersPlayerGameInput.jvm_upgrade_0)

SelectedRTSLayersPlayerGameInput.jvm_downgrade_0 <- function(this) {
        anyChanged <- FALSE
        {
            index <- JR.send(this$selectedRTSLayersList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            rtsLayer <- JR.send(this$selectedRTSLayersList, "jm_get_1", index)
            if (JR.send(rtsLayer, "jm_isDowngradeable_0")) {
                anyChanged <- TRUE
                JR.send(this$rtsPlayerLayerInterface, "jm_add_1", DowngradeSound.jm_getInstance_0())
                downgradeCost <- JR.send(rtsLayer, "jm_getDowngradeCost_0")
                JR.send(rtsLayer, "jm_downgrade_0")
                capital <- JR.send(this$rtsPlayerLayerInterface, "jm_getCapital_0")
                JR.send(capital, "jm_addMoney_1", downgradeCost)
                if (!JR.send(this$rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$downgradeGameNotificationEvent)
                }
            }
            }
        }
        if (anyChanged) {
            rtsPlayerGameInput <- (JR.send(this$rtsPlayerLayerInterface, "jm_getPlayerGameInput_0"))
            JR.send(rtsPlayerGameInput, "jm_updatePaintable_0")
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_downgrade_0", SelectedRTSLayersPlayerGameInput.jvm_downgrade_0)

SelectedRTSLayersPlayerGameInput.jvm_initInputProcessors_0 <- function(this) {
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM1(), SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM3(), SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1(this))
        GameInputProcessorUtil.jm_init_1(this$inputProcessorArray)
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_initInputProcessors_0", SelectedRTSLayersPlayerGameInput.jvm_initInputProcessors_0)

SelectedRTSLayersPlayerGameInput.jvm_processInputKey_1 <- function(this, key) {
        if (!is.null(this$selectedRTSLayersList)) {
            JR.send(JR.aget(this$inputProcessorArray, key), "jm_processEvent_2", AllBinaryGameLayerManager.jm_getNullInstance_0(), GameKeyEvent.jstatic_NONE())
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_processInputKey_1", SelectedRTSLayersPlayerGameInput.jvm_processInputKey_1)

SelectedRTSLayersPlayerGameInput.jvm_processInput_1 <- function(this, layerManager) {
        jcaught1 <- tryCatch({
            size <- JR.send(this$list, "jm_size_0")
            key <- 0
            {
                index <- 0
                while (index < size) {
                gameKeyEvent <- JR.send(this$list, "jm_get_1", index)
                key <- JR.send(gameKeyEvent, "jm_getKey_0")
                JR.send(this, "jm_processInputKey_1", key)
                    index <- JR.i32(index + 1)
                }
            }
            if (this$isSingleKeyProcessing) {
                JR.send(this, "jm_clear_0")
            } else {
                JR.send(this, "jm_update_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "PROCESS_INPUT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_processInput_1", SelectedRTSLayersPlayerGameInput.jvm_processInput_1)

SelectedRTSLayersPlayerGameInput.jvm_getSelectedBasicArrayList_0 <- function(this) {
        return(this$selectedRTSLayersList)
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_getSelectedBasicArrayList_0", SelectedRTSLayersPlayerGameInput.jvm_getSelectedBasicArrayList_0)

SelectedRTSLayersPlayerGameInput.jvm_addSelectedRTSLayer_1 <- function(this, selectedLayer) {
        this$paintSelectedRTSLayersList <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
        if (JR.same(selectedLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.send(this, "jm_deselectAll_0")
            JR.send(this$selectedRTSLayersList, "jm_clear_0")
        } else {
            if (!JR.send(this$selectedRTSLayersList, "jm_contains_1", selectedLayer)) {
                JR.send(this$selectedRTSLayersList, "jm_add_1", selectedLayer)
            }
        }
        this$paintSelectedRTSLayersList <- this$selectedRTSLayersList
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_addSelectedRTSLayer_1", SelectedRTSLayersPlayerGameInput.jvm_addSelectedRTSLayer_1)

SelectedRTSLayersPlayerGameInput.jvm_setSelectedRTSLayer_1 <- function(this, selectedLayer) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Selected Layer: ")
        if (!is.null(selectedLayer)) {
            JR.send(stringBuffer, "jm_append_1", JR.send(selectedLayer, "jm_getName_0"))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "setSelectedRTSLayer")
        this$paintSelectedRTSLayersList <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
        JR.send(this$selectRTSLayerVisitorInterface, "jm_visit_1", selectedLayer)
        JR.send(this, "jm_deselectAll_0")
        if (JR.send(this$selectedRTSLayersList, "jm_size_0") > 0) {
            JR.send(JR.send(this, "jm_getPreSelectedRTSLayersList_0"), "jm_clear_0")
            tempList <- JR.send(this, "jm_getPreSelectedRTSLayersList_0")
            this$preSelectedRTSLayersList <- this$selectedRTSLayersList
            this$selectedRTSLayersList <- tempList
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Preselected: "), "jm_append_1", JR.toString(this$preSelectedRTSLayersList))), this, "setSelectedRTSLayer")
        }
        if (!JR.same(selectedLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.send(this$selectedRTSLayersList, "jm_add_1", selectedLayer)
        }
        this$paintSelectedRTSLayersList <- this$selectedRTSLayersList
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_setSelectedRTSLayer_1", SelectedRTSLayersPlayerGameInput.jvm_setSelectedRTSLayer_1)

SelectedRTSLayersPlayerGameInput.jvm_getLastSelectedRtsLayer_0 <- function(this) {
        if (JR.send(this, "jm_isAnyRTSLayerSelected_0")) {
            return(JR.send(this$selectedRTSLayersList, "jm_get_1", JR.i32(JR.send(this$selectedRTSLayersList, "jm_size_0") - 1)))
        } else {
            return(CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_getLastSelectedRtsLayer_0", SelectedRTSLayersPlayerGameInput.jvm_getLastSelectedRtsLayer_0)

SelectedRTSLayersPlayerGameInput.jvm_selectAllPreselected_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Select all Preselected: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$preSelectedRTSLayersList))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selectAllPreselected")
        {
            index <- JR.i32(JR.send(this$preSelectedRTSLayersList, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(this$preSelectedRTSLayersList, "jm_get_1", index)
            JR.send(rtsLayer, "jm_select_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_selectAllPreselected_0", SelectedRTSLayersPlayerGameInput.jvm_selectAllPreselected_0)

SelectedRTSLayersPlayerGameInput.jvm_deselectAllPreselected_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Deselect all Preselected: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$preSelectedRTSLayersList))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "deselectAllPreselected")
        {
            index <- JR.i32(JR.send(this$preSelectedRTSLayersList, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(this$preSelectedRTSLayersList, "jm_get_1", index)
            JR.send(rtsLayer, "jm_deselect_0")
                index <- JR.i32(index - 1)
            }
        }
        JR.send(this$preSelectedRTSLayersList, "jm_clear_0")
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_deselectAllPreselected_0", SelectedRTSLayersPlayerGameInput.jvm_deselectAllPreselected_0)

SelectedRTSLayersPlayerGameInput.jvm_deselectAll_0 <- function(this) {
        {
            index <- JR.i32(JR.send(this$selectedRTSLayersList, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(this$selectedRTSLayersList, "jm_get_1", index)
            JR.send(rtsLayer, "jm_deselect_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_deselectAll_0", SelectedRTSLayersPlayerGameInput.jvm_deselectAll_0)

SelectedRTSLayersPlayerGameInput.jvm_isAnyRTSLayerSelected_0 <- function(this) {
        if (JR.send(this$selectedRTSLayersList, "jm_size_0") == 0) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_isAnyRTSLayerSelected_0", SelectedRTSLayersPlayerGameInput.jvm_isAnyRTSLayerSelected_0)

SelectedRTSLayersPlayerGameInput.jvm_getPaintSelectedRTSLayersList_0 <- function(this) {
        return(this$paintSelectedRTSLayersList)
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_getPaintSelectedRTSLayersList_0", SelectedRTSLayersPlayerGameInput.jvm_getPaintSelectedRTSLayersList_0)

SelectedRTSLayersPlayerGameInput.jvm_getPreSelectedRTSLayersList_0 <- function(this) {
        return(this$preSelectedRTSLayersList)
}
JR.defineMethod(SelectedRTSLayersPlayerGameInput.jclass, "jm_getPreSelectedRTSLayersList_0", SelectedRTSLayersPlayerGameInput.jvm_getPreSelectedRTSLayersList_0)



