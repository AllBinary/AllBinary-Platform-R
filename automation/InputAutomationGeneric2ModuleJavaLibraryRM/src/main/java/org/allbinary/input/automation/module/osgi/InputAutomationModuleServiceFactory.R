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
# package org.allbinary.input.automation.module.osgi

InputAutomationModuleServiceFactory.jclass <- JR.newClass("InputAutomationModuleServiceFactory", function() JObject.jclass, function() list(ServiceFactory.jclass),
    list(logUtil = NULL, commonStrings = NULL, inputAutomationModuleInterfaceArray = NULL), FALSE)
InputAutomationModuleServiceFactory.jclinitDone <- FALSE
InputAutomationModuleServiceFactory.jclinit <- function() {
    if (!InputAutomationModuleServiceFactory.jclinitDone) {
        InputAutomationModuleServiceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleServiceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InputAutomationModuleServiceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModuleServiceFactory.jfields(this)
    invisible(this)
}
InputAutomationModuleServiceFactory.jnew_0 <- function() { this <- JR.newObject(InputAutomationModuleServiceFactory.jclass); InputAutomationModuleServiceFactory.jinit_0(this); this }

InputAutomationModuleServiceFactory.jvm_getService_2 <- function(this, bundle, registration) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getService")
        return(InputAutomationModuleService.jnew_1(JR.send(this, "jm_getInputAutomationModuleInterfaceArray_0")))
}
JR.defineMethod(InputAutomationModuleServiceFactory.jclass, "jm_getService_2", InputAutomationModuleServiceFactory.jvm_getService_2)

InputAutomationModuleServiceFactory.jvm_ungetService_3 <- function(this, bundle, registration, service) {
}
JR.defineMethod(InputAutomationModuleServiceFactory.jclass, "jm_ungetService_3", InputAutomationModuleServiceFactory.jvm_ungetService_3)

InputAutomationModuleServiceFactory.jvm_getInputAutomationModuleInterfaceArray_0 <- function(this) {
        return(this$inputAutomationModuleInterfaceArray)
}
JR.defineMethod(InputAutomationModuleServiceFactory.jclass, "jm_getInputAutomationModuleInterfaceArray_0", InputAutomationModuleServiceFactory.jvm_getInputAutomationModuleInterfaceArray_0)

InputAutomationModuleServiceFactory.jvm_setInputAutomationModuleInterfaceArray_1 <- function(this, inputAutomationModuleInterfaceArray) {
        this$inputAutomationModuleInterfaceArray <- inputAutomationModuleInterfaceArray
}
JR.defineMethod(InputAutomationModuleServiceFactory.jclass, "jm_setInputAutomationModuleInterfaceArray_1", InputAutomationModuleServiceFactory.jvm_setInputAutomationModuleInterfaceArray_1)



