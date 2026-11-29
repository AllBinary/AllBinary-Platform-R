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

InputAutomationConfigurationUtil.jclass <- JR.newClass("InputAutomationConfigurationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationConfigurationUtil.jclinitDone <- FALSE
InputAutomationConfigurationUtil.jclinit <- function() {
    if (!InputAutomationConfigurationUtil.jclinitDone) {
        InputAutomationConfigurationUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationConfigurationUtil.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationConfigurationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationConfigurationUtil.jfields(this)
    invisible(this)
}
InputAutomationConfigurationUtil.jnew_0 <- function() { this <- JR.newObject(InputAutomationConfigurationUtil.jclass); InputAutomationConfigurationUtil.jinit_0(this); this }

InputAutomationConfigurationUtil.jm_getChangeEvent_1 <- function(inputAutomationModuleInterface) {
        inputAutomationModuleConfiguration <- InputAutomationModuleConfiguration.jnew_1(inputAutomationModuleInterface)
        inputAutomationConfigurationModuleChangeEvent <- InputAutomationConfigurationModuleChangeEvent.jnew_1(inputAutomationModuleConfiguration)
        return(inputAutomationConfigurationModuleChangeEvent)
}



