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

InputAutomationConfigurationFactory.jclass <- JR.newClass("InputAutomationConfigurationFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, inputAutomationConfiguration = NULL), FALSE)
InputAutomationConfigurationFactory.jcell_instance <- NULL
InputAutomationConfigurationFactory.jclinitDone <- FALSE
InputAutomationConfigurationFactory.jclinit <- function() {
    if (!InputAutomationConfigurationFactory.jclinitDone) {
        InputAutomationConfigurationFactory.jclinitDone <<- TRUE
        InputAutomationConfigurationFactory.jcell_instance <<- InputAutomationConfigurationFactory.jnew_0()
    }
    invisible(NULL)
}
InputAutomationConfigurationFactory.jstatic_instance <- function() { InputAutomationConfigurationFactory.jclinit(); InputAutomationConfigurationFactory.jcell_instance }
InputAutomationConfigurationFactory.jsetstatic_instance <- function(jvalue) { InputAutomationConfigurationFactory.jclinit(); InputAutomationConfigurationFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InputAutomationConfigurationFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$inputAutomationConfiguration <- NULL
    invisible(NULL)
}

InputAutomationConfigurationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationConfigurationFactory.jfields(this)
    invisible(this)
}
InputAutomationConfigurationFactory.jnew_0 <- function() { this <- JR.newObject(InputAutomationConfigurationFactory.jclass); InputAutomationConfigurationFactory.jinit_0(this); this }

InputAutomationConfigurationFactory.jm_getInstance_0 <- function() {
        return(InputAutomationConfigurationFactory.jstatic_instance())
}

InputAutomationConfigurationFactory.jvm_init_1 <- function(this, abeClientInformation) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        INPUT_AUTOMATION_CONFIGURATION <- "InputAutomationConfiguration"
        file <- InputAutomationConfiguration.jm_getFile_0()
        if (JR.send(file, "jm_isFile_0")) {
            JR.send(logUtil, "jm_putF_3", "LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, JR.get(commonStrings, "INIT"))
            jaxbContext <- JAXBContext.jm_newInstance_1("InputAutomationConfiguration")
            unmarshaller <- JR.send(jaxbContext, "jm_createUnmarshaller_0")
            root <- JR.send(unmarshaller, "jm_unmarshal_2", StreamSource.jnew_1(FileInputStream.jnew_1(file)), "InputAutomationConfiguration")
            this$inputAutomationConfiguration <- JR.send(root, "jm_getValue_0")
            inputAutomationModuleConfigurationList <- JR.send(this$inputAutomationConfiguration, "jm_getInputAutomationModuleConfigurationList_0")
            JR.send(logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("isInstalled: ", JR.boolean(JR.send(this$inputAutomationConfiguration, "jm_isInstalled_0")))), " inputAutomationModuleConfigurationList: ")), JR.str(inputAutomationModuleConfigurationList)), INPUT_AUTOMATION_CONFIGURATION, JR.get(commonStrings, "INIT"))
            if (!is.null(inputAutomationModuleConfigurationList)) {
                size <- JR.send(inputAutomationModuleConfigurationList, "jm_size_0")
                inputAutomationModuleConfiguration <- NULL
                {
                    index <- 0
                    while (index < size) {
                    inputAutomationModuleConfiguration <- JR.send(inputAutomationModuleConfigurationList, "jm_get_1", index)
                    JR.send(inputAutomationModuleConfiguration, "jm_init_1", abeClientInformation)
                        index <- JR.i32(index + 1)
                    }
                }
            }
            JR.send(logUtil, "jm_putF_3", "LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, JR.get(commonStrings, "INIT"))
        } else {
            JR.send(logUtil, "jm_putF_3", "New Configuration", INPUT_AUTOMATION_CONFIGURATION, JR.get(commonStrings, "INIT"))
            this$inputAutomationConfiguration <- InputAutomationConfiguration.jnew_0()
        }
}
JR.defineMethod(InputAutomationConfigurationFactory.jclass, "jm_init_1", InputAutomationConfigurationFactory.jvm_init_1)



