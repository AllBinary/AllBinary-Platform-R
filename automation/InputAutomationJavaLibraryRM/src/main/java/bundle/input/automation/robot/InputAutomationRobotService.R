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
# package bundle.input.automation.robot

InputAutomationRobotService.jclass <- JR.newClass("InputAutomationRobotService", function() JObject.jclass, function() list(InputAutomationRobotServiceInterface.jclass),
    list(inputRobotInterfaceArray = NULL), FALSE)
InputAutomationRobotService.jclinitDone <- FALSE
InputAutomationRobotService.jclinit <- function() {
    if (!InputAutomationRobotService.jclinitDone) {
        InputAutomationRobotService.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotService.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InputAutomationRobotService.jinit_1 <- function(this, inputRobotInterfaceArray) {
    JObject.jinit_0(this)
    InputAutomationRobotService.jfields(this)
        JR.send(this, "jm_setInputRobotInterfaceArray_1", inputRobotInterfaceArray)
    invisible(this)
}
InputAutomationRobotService.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationRobotService.jclass); InputAutomationRobotService.jinit_1(this, jp1); this }

InputAutomationRobotService.jvm_getInputRobotInterfaceArray_0 <- function(this) {
        return(this$inputRobotInterfaceArray)
}
JR.defineMethod(InputAutomationRobotService.jclass, "jm_getInputRobotInterfaceArray_0", InputAutomationRobotService.jvm_getInputRobotInterfaceArray_0)

InputAutomationRobotService.jvm_setInputRobotInterfaceArray_1 <- function(this, inputRobotInterfaceArray) {
        this$inputRobotInterfaceArray <- inputRobotInterfaceArray
}
JR.defineMethod(InputAutomationRobotService.jclass, "jm_setInputRobotInterfaceArray_1", InputAutomationRobotService.jvm_setInputRobotInterfaceArray_1)



