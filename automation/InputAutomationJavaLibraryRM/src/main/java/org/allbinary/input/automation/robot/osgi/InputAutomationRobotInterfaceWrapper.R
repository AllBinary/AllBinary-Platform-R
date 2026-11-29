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
# package org.allbinary.input.automation.robot.osgi

InputAutomationRobotInterfaceWrapper.jclass <- JR.newClass("InputAutomationRobotInterfaceWrapper", function() JObject.jclass, function() list(),
    list(inputRobotInterface = NULL), FALSE)
InputAutomationRobotInterfaceWrapper.jclinitDone <- FALSE
InputAutomationRobotInterfaceWrapper.jclinit <- function() {
    if (!InputAutomationRobotInterfaceWrapper.jclinitDone) {
        InputAutomationRobotInterfaceWrapper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotInterfaceWrapper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InputAutomationRobotInterfaceWrapper.jinit_1 <- function(this, inputRobotInterface) {
    JObject.jinit_0(this)
    InputAutomationRobotInterfaceWrapper.jfields(this)
        JR.send(this, "jm_setInputRobotInterface_1", inputRobotInterface)
    invisible(this)
}
InputAutomationRobotInterfaceWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationRobotInterfaceWrapper.jclass); InputAutomationRobotInterfaceWrapper.jinit_1(this, jp1); this }

InputAutomationRobotInterfaceWrapper.jvm_getInputRobotInterface_0 <- function(this) {
        return(this$inputRobotInterface)
}
JR.defineMethod(InputAutomationRobotInterfaceWrapper.jclass, "jm_getInputRobotInterface_0", InputAutomationRobotInterfaceWrapper.jvm_getInputRobotInterface_0)

InputAutomationRobotInterfaceWrapper.jvm_setInputRobotInterface_1 <- function(this, inputRobotInterface) {
        this$inputRobotInterface <- inputRobotInterface
}
JR.defineMethod(InputAutomationRobotInterfaceWrapper.jclass, "jm_setInputRobotInterface_1", InputAutomationRobotInterfaceWrapper.jvm_setInputRobotInterface_1)



