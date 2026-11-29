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
# package org.allbinary.input.automation.module

InputAutomationModuleFactoryFactory.jclass <- JR.newClass("InputAutomationModuleFactoryFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, hashMap = NULL, defaultListModelHelper = NULL, helpSetListenerInterface = NULL), FALSE)
InputAutomationModuleFactoryFactory.jclinitDone <- FALSE
InputAutomationModuleFactoryFactory.jclinit <- function() {
    if (!InputAutomationModuleFactoryFactory.jclinitDone) {
        InputAutomationModuleFactoryFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleFactoryFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationModuleFactoryFactory.jinit_2 <- function(this, inputAutomationModuleConfigurations, helpSetListenerInterface) {
    JObject.jinit_0(this)
    InputAutomationModuleFactoryFactory.jfields(this)
        this$helpSetListenerInterface <- helpSetListenerInterface
        this$defaultListModelHelper <- DefaultListModelHelper.jnew_0()
        this$hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        collection <- JR.send(JR.send(inputAutomationModuleConfigurations, "jm_getHashMap_0"), "jm_values_0")
        iterator <- JR.send(collection, "jm_iterator_0")
        inputAutomationModuleConfiguration <- NULL
        while (JR.send(iterator, "jm_hasNext_0")) {
            inputAutomationModuleConfiguration <- JR.send(iterator, "jm_next_0")
            JR.send(this, "jm_add_1", inputAutomationModuleConfiguration)
        }
        JR.send(this$defaultListModelHelper, "jm_initDefaultModelList_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Loaded ", JR.str(JR.send(this$hashMap, "jm_size_0")))), "/")), JR.str(JR.send(JR.send(this$defaultListModelHelper, "jm_getListModel_0"), "jm_getSize_0")))), " Input Automation Modules"), this, "Contructor")
    invisible(this)
}
InputAutomationModuleFactoryFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InputAutomationModuleFactoryFactory.jclass); InputAutomationModuleFactoryFactory.jinit_2(this, jp1, jp2); this }

InputAutomationModuleFactoryFactory.jvm_add_1 <- function(this, inputAutomationModuleConfiguration) {
        inputAutomationModuleInterface <- JR.send(inputAutomationModuleConfiguration, "jm_getInputAutomationModuleInterface_0")
        JR.send(this$hashMap, "jm_put_2", JR.send(inputAutomationModuleConfiguration, "jm_getName_0"), inputAutomationModuleInterface)
        JR.send(this$defaultListModelHelper, "jm_add_1", JR.send(inputAutomationModuleConfiguration, "jm_getName_0"))
        helpSet <- JR.send(inputAutomationModuleInterface, "jm_getHelpSet_0")
        if (!JavaHelpSetNotifier.jm_isNotified_1(helpSet)) {
            helpSetEvent <- HelpSetEvent.jnew_3(this, helpSet, HelpSetEvent.jstatic_HELPSET_ADDED())
            JR.send(this$helpSetListenerInterface, "jm_helpSetAdded_1", helpSetEvent)
        }
}
JR.defineMethod(InputAutomationModuleFactoryFactory.jclass, "jm_add_1", InputAutomationModuleFactoryFactory.jvm_add_1)

InputAutomationModuleFactoryFactory.jvm_getListModel_0 <- function(this) {
        return(JR.send(this$defaultListModelHelper, "jm_getListModel_0"))
}
JR.defineMethod(InputAutomationModuleFactoryFactory.jclass, "jm_getListModel_0", InputAutomationModuleFactoryFactory.jvm_getListModel_0)

InputAutomationModuleFactoryFactory.jvm_getInstance_1 <- function(this, moduleName) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Getting Module: ", JR.str(moduleName)), this, JR.get(commonStrings, "GET_INSTANCE"))
        inputAutomationModuleFactoryInterface <- JR.send(this$hashMap, "jm_get_1", moduleName)
        if (is.null(inputAutomationModuleFactoryInterface)) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Module: ", JR.str(moduleName))), " was null"), this, JR.get(commonStrings, "GET_INSTANCE"))
        }
        return(inputAutomationModuleFactoryInterface)
}
JR.defineMethod(InputAutomationModuleFactoryFactory.jclass, "jm_getInstance_1", InputAutomationModuleFactoryFactory.jvm_getInstance_1)



