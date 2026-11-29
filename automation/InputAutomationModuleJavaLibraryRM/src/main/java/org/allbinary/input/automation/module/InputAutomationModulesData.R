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

InputAutomationModulesData.jclass <- JR.newClass("InputAutomationModulesData", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationModulesData.jcell_NAME <- NULL
InputAutomationModulesData.jclinitDone <- FALSE
InputAutomationModulesData.jclinit <- function() {
    if (!InputAutomationModulesData.jclinitDone) {
        InputAutomationModulesData.jclinitDone <<- TRUE
        InputAutomationModulesData.jcell_NAME <<- "INPUT_AUTOMATION_MODULES"
    }
    invisible(NULL)
}
InputAutomationModulesData.jstatic_NAME <- function() { InputAutomationModulesData.jclinit(); InputAutomationModulesData.jcell_NAME }
InputAutomationModulesData.jsetstatic_NAME <- function(jvalue) { InputAutomationModulesData.jclinit(); InputAutomationModulesData.jcell_NAME <<- jvalue; invisible(jvalue) }

InputAutomationModulesData.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationModulesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModulesData.jfields(this)
    invisible(this)
}
InputAutomationModulesData.jnew_0 <- function() { this <- JR.newObject(InputAutomationModulesData.jclass); InputAutomationModulesData.jinit_0(this); this }



