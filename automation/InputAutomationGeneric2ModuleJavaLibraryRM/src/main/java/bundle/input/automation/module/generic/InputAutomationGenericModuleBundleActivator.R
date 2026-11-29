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
# package bundle.input.automation.module.generic

InputAutomationGenericModuleBundleActivator.jclass <- JR.newClass("InputAutomationGenericModuleBundleActivator", function() InputAutomationModuleBundleActivator.jclass, function() list(),
    list(), FALSE)
InputAutomationGenericModuleBundleActivator.jclinitDone <- FALSE
InputAutomationGenericModuleBundleActivator.jclinit <- function() {
    if (!InputAutomationGenericModuleBundleActivator.jclinitDone) {
        InputAutomationGenericModuleBundleActivator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationGenericModuleBundleActivator.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationGenericModuleBundleActivator.jinit_0 <- function(this) {
    InputAutomationModuleBundleActivator.jinit_0(this)
    InputAutomationGenericModuleBundleActivator.jfields(this)
    invisible(this)
}
InputAutomationGenericModuleBundleActivator.jnew_0 <- function() { this <- JR.newObject(InputAutomationGenericModuleBundleActivator.jclass); InputAutomationGenericModuleBundleActivator.jinit_0(this); this }

InputAutomationGenericModuleBundleActivator.jvm_init_0 <- function(this) {
        inputAutomationGenericModuleServiceFactory <- InputAutomationGenericModuleServiceFactory.jm_getInstance_0()
        JR.send(this, "jm_setInputAutomationModuleInterface_1", JR.send(inputAutomationGenericModuleServiceFactory, "jm_getInputAutomationModuleInterfaceArray_0"))
        JR.send(this, "jm_setServiceFactory_1", inputAutomationGenericModuleServiceFactory)
}
JR.defineMethod(InputAutomationGenericModuleBundleActivator.jclass, "jm_init_0", InputAutomationGenericModuleBundleActivator.jvm_init_0)



