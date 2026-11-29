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
# package bundle.input.automation.module

InputAutomationModuleService.jclass <- JR.newClass("InputAutomationModuleService", function() JObject.jclass, function() list(InputAutomationModuleServiceInterface.jclass),
    list(inputAutomationModuleInterfaceArray = NULL), FALSE)
InputAutomationModuleService.jclinitDone <- FALSE
InputAutomationModuleService.jclinit <- function() {
    if (!InputAutomationModuleService.jclinitDone) {
        InputAutomationModuleService.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleService.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InputAutomationModuleService.jinit_1 <- function(this, inputAutomationModuleInterfaceArray) {
    JObject.jinit_0(this)
    InputAutomationModuleService.jfields(this)
        JR.send(this, "jm_setInputAutomationModuleInterfaceArray_1", inputAutomationModuleInterfaceArray)
    invisible(this)
}
InputAutomationModuleService.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationModuleService.jclass); InputAutomationModuleService.jinit_1(this, jp1); this }

InputAutomationModuleService.jvm_getInputAutomationModuleInterfaceArray_0 <- function(this) {
        return(this$inputAutomationModuleInterfaceArray)
}
JR.defineMethod(InputAutomationModuleService.jclass, "jm_getInputAutomationModuleInterfaceArray_0", InputAutomationModuleService.jvm_getInputAutomationModuleInterfaceArray_0)

InputAutomationModuleService.jvm_setInputAutomationModuleInterfaceArray_1 <- function(this, inputAutomationModuleInterfaceArray) {
        this$inputAutomationModuleInterfaceArray <- inputAutomationModuleInterfaceArray
}
JR.defineMethod(InputAutomationModuleService.jclass, "jm_setInputAutomationModuleInterfaceArray_1", InputAutomationModuleService.jvm_setInputAutomationModuleInterfaceArray_1)



