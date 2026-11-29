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
# package org.allbinary.input.automation.module

InputAutomationModuleData.jclass <- JR.newClass("InputAutomationModuleData", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationModuleData.jcell_NAME <- NULL
InputAutomationModuleData.jcell_MODULE_NAME_END <- NULL
InputAutomationModuleData.jclinitDone <- FALSE
InputAutomationModuleData.jclinit <- function() {
    if (!InputAutomationModuleData.jclinitDone) {
        InputAutomationModuleData.jclinitDone <<- TRUE
        InputAutomationModuleData.jcell_NAME <<- "INPUT_AUTOMATION_MODULE"
        InputAutomationModuleData.jcell_MODULE_NAME_END <<- " Module"
    }
    invisible(NULL)
}
InputAutomationModuleData.jstatic_NAME <- function() { InputAutomationModuleData.jclinit(); InputAutomationModuleData.jcell_NAME }
InputAutomationModuleData.jsetstatic_NAME <- function(jvalue) { InputAutomationModuleData.jclinit(); InputAutomationModuleData.jcell_NAME <<- jvalue; invisible(jvalue) }
InputAutomationModuleData.jstatic_MODULE_NAME_END <- function() { InputAutomationModuleData.jclinit(); InputAutomationModuleData.jcell_MODULE_NAME_END }
InputAutomationModuleData.jsetstatic_MODULE_NAME_END <- function(jvalue) { InputAutomationModuleData.jclinit(); InputAutomationModuleData.jcell_MODULE_NAME_END <<- jvalue; invisible(jvalue) }

InputAutomationModuleData.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationModuleData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModuleData.jfields(this)
    invisible(this)
}
InputAutomationModuleData.jnew_0 <- function() { this <- JR.newObject(InputAutomationModuleData.jclass); InputAutomationModuleData.jinit_0(this); this }



