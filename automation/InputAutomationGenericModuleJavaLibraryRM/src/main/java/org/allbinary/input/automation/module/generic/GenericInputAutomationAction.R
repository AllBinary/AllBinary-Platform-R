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
# package org.allbinary.input.automation.module.generic

GenericInputAutomationAction.jclass <- JR.newClass("GenericInputAutomationAction", function() JObject.jclass, function() list(InputAutomationActionInterface.jclass),
    list(), FALSE)
GenericInputAutomationAction.jclinitDone <- FALSE
GenericInputAutomationAction.jclinit <- function() {
    if (!GenericInputAutomationAction.jclinitDone) {
        GenericInputAutomationAction.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericInputAutomationAction.jfields <- function(this) {
    invisible(NULL)
}

GenericInputAutomationAction.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericInputAutomationAction.jfields(this)
    invisible(this)
}
GenericInputAutomationAction.jnew_0 <- function() { this <- JR.newObject(GenericInputAutomationAction.jclass); GenericInputAutomationAction.jinit_0(this); this }

GenericInputAutomationAction.jvm_test_0 <- function(this) {
}
JR.defineMethod(GenericInputAutomationAction.jclass, "jm_test_0", GenericInputAutomationAction.jvm_test_0)

GenericInputAutomationAction.jvm_getInputRobotInterfaceArray_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GenericInputAutomationAction.jclass, "jm_getInputRobotInterfaceArray_0", GenericInputAutomationAction.jvm_getInputRobotInterfaceArray_0)



