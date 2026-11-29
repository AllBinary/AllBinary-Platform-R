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

InputAutomationRobotChangeEvent.jclass <- JR.newClass("InputAutomationRobotChangeEvent", function() JObject.jclass, function() list(),
    list(inputAutomationRobotInterfaceWrapper = NULL), FALSE)
InputAutomationRobotChangeEvent.jclinitDone <- FALSE
InputAutomationRobotChangeEvent.jclinit <- function() {
    if (!InputAutomationRobotChangeEvent.jclinitDone) {
        InputAutomationRobotChangeEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotChangeEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InputAutomationRobotChangeEvent.jinit_1 <- function(this, inputAutomationRobotInterfaceWrapper) {
    JObject.jinit_0(this)
    InputAutomationRobotChangeEvent.jfields(this)
        JR.send(this, "jm_setInputAutomationRobotInterfaceWrapper_1", inputAutomationRobotInterfaceWrapper)
    invisible(this)
}
InputAutomationRobotChangeEvent.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationRobotChangeEvent.jclass); InputAutomationRobotChangeEvent.jinit_1(this, jp1); this }

InputAutomationRobotChangeEvent.jvm_getInputAutomationRobotInterfaceWrapper_0 <- function(this) {
        return(this$inputAutomationRobotInterfaceWrapper)
}
JR.defineMethod(InputAutomationRobotChangeEvent.jclass, "jm_getInputAutomationRobotInterfaceWrapper_0", InputAutomationRobotChangeEvent.jvm_getInputAutomationRobotInterfaceWrapper_0)

InputAutomationRobotChangeEvent.jvm_setInputAutomationRobotInterfaceWrapper_1 <- function(this, inputAutomationRobotInterfaceWrapper) {
        this$inputAutomationRobotInterfaceWrapper <- inputAutomationRobotInterfaceWrapper
}
JR.defineMethod(InputAutomationRobotChangeEvent.jclass, "jm_setInputAutomationRobotInterfaceWrapper_1", InputAutomationRobotChangeEvent.jvm_setInputAutomationRobotInterfaceWrapper_1)



