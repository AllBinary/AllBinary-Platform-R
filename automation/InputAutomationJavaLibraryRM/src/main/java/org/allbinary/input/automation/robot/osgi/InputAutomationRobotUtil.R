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

InputAutomationRobotUtil.jclass <- JR.newClass("InputAutomationRobotUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationRobotUtil.jclinitDone <- FALSE
InputAutomationRobotUtil.jclinit <- function() {
    if (!InputAutomationRobotUtil.jclinitDone) {
        InputAutomationRobotUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotUtil.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationRobotUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationRobotUtil.jfields(this)
    invisible(this)
}
InputAutomationRobotUtil.jnew_0 <- function() { this <- JR.newObject(InputAutomationRobotUtil.jclass); InputAutomationRobotUtil.jinit_0(this); this }

InputAutomationRobotUtil.jm_getChangeEvent_1 <- function(inputRobotInterface) {
        inputAutomationRobotInterfaceWrapper <- InputAutomationRobotInterfaceWrapper.jnew_1(inputRobotInterface)
        inputAutomationRobotChangeEvent <- InputAutomationRobotChangeEvent.jnew_1(inputAutomationRobotInterfaceWrapper)
        return(inputAutomationRobotChangeEvent)
}



