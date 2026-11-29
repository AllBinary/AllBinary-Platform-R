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
# package org.allbinary.input.automation.configuration

InputAutomationConfigurationModuleChangeEvent.jclass <- JR.newClass("InputAutomationConfigurationModuleChangeEvent", function() JObject.jclass, function() list(),
    list(inputAutomationModuleConfiguration = NULL), FALSE)
InputAutomationConfigurationModuleChangeEvent.jclinitDone <- FALSE
InputAutomationConfigurationModuleChangeEvent.jclinit <- function() {
    if (!InputAutomationConfigurationModuleChangeEvent.jclinitDone) {
        InputAutomationConfigurationModuleChangeEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationConfigurationModuleChangeEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InputAutomationConfigurationModuleChangeEvent.jinit_1 <- function(this, inputAutomationModuleConfiguration) {
    JObject.jinit_0(this)
    InputAutomationConfigurationModuleChangeEvent.jfields(this)
        JR.send(this, "jm_setInputAutomationModuleConfiguration_1", inputAutomationModuleConfiguration)
    invisible(this)
}
InputAutomationConfigurationModuleChangeEvent.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationConfigurationModuleChangeEvent.jclass); InputAutomationConfigurationModuleChangeEvent.jinit_1(this, jp1); this }

InputAutomationConfigurationModuleChangeEvent.jvm_getInputAutomationModuleConfiguration_0 <- function(this) {
        return(this$inputAutomationModuleConfiguration)
}
JR.defineMethod(InputAutomationConfigurationModuleChangeEvent.jclass, "jm_getInputAutomationModuleConfiguration_0", InputAutomationConfigurationModuleChangeEvent.jvm_getInputAutomationModuleConfiguration_0)

InputAutomationConfigurationModuleChangeEvent.jvm_setInputAutomationModuleConfiguration_1 <- function(this, inputAutomationModuleConfiguration) {
        this$inputAutomationModuleConfiguration <- inputAutomationModuleConfiguration
}
JR.defineMethod(InputAutomationConfigurationModuleChangeEvent.jclass, "jm_setInputAutomationModuleConfiguration_1", InputAutomationConfigurationModuleChangeEvent.jvm_setInputAutomationModuleConfiguration_1)



