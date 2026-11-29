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
# package org.allbinary.game.input.form

TechRTSFormInput.jclass <- JR.newClass("TechRTSFormInput", function() RTSFormInput.jclass, function() list(),
    list(EVENT = NULL, noMoneyGameNotificationEvent = NULL), FALSE)
TechRTSFormInput.jclinitDone <- FALSE
TechRTSFormInput.jclinit <- function() {
    if (!TechRTSFormInput.jclinitDone) {
        TechRTSFormInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TechRTSFormInput.jfields <- function(this) {
    this$EVENT <- AllBinaryEventObject.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
}

TechRTSFormInput.jinit_1 <- function(this, groupInterface) {
        RTSFormInput.jinit_1(this, groupInterface)
        TechRTSFormInput.jfields(this)
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$noMoneyGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NO_MONEY"), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(this)
}
TechRTSFormInput.jnew_1 <- function(jp1) { this <- JR.newObject(TechRTSFormInput.jclass); TechRTSFormInput.jinit_1(this, jp1); this }

TechRTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(TechRTSFormInput.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$noMoneyGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(TechRTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", TechRTSFormInput.jvm_setAllBinaryGameLayerManager_1)

TechRTSFormInput.jvm_processGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        JR.sendSuper(TechRTSFormInput.jclass, this, "jm_process_1", layerManager)
        commonStrings <- CommonStrings.jm_getInstance_0()
        stringMaker <- StringMaker.jnew_0()
        technologyRTSInterfaceImageItem <- item
        rtsInterface <- JR.send(technologyRTSInterfaceImageItem, "jm_getRtsInterface_0")
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", "isUpgradeable: "), "jm_appendboolean_1", JR.send(rtsInterface, "jm_isUpgradeable_0"))), this, JR.get(commonStrings, "PROCESS"))
        if (JR.send(rtsInterface, "jm_isUpgradeable_0")) {
            cost <- JR.send(rtsInterface, "jm_getUpgradeCost_0")
            capital <- JR.send(rtsPlayerLayerInterface, "jm_getCapital_0")
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(stringMaker, "jm_appendint_1", cost), "jm_append_1", "<="), "jm_appendint_1", JR.send(capital, "jm_getTotalMoney_0"))), this, JR.get(commonStrings, "PROCESS"))
            if (cost <= JR.send(capital, "jm_getTotalMoney_0")) {
                JR.send(rtsPlayerLayerInterface, "jm_add_1", BuildingSound.jm_getInstance_0())
                JR.send(capital, "jm_removeMoney_1", cost)
                JR.send(rtsInterface, "jm_upgrade_0")
                JR.send(technologyRTSInterfaceImageItem, "jm_update_0")
                JR.send(TechEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$EVENT)
            } else {
                JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$noMoneyGameNotificationEvent)
                }
            }
        }
}
JR.defineMethod(TechRTSFormInput.jclass, "jm_processGameSpecific_5", TechRTSFormInput.jvm_processGameSpecific_5)



