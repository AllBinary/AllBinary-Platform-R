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

NewInputAutomationModulesData.jclass <- JR.newClass("NewInputAutomationModulesData", function() JObject.jclass, function() list(),
    list(), FALSE)
NewInputAutomationModulesData.jcell_NAME <- NULL
NewInputAutomationModulesData.jclinitDone <- FALSE
NewInputAutomationModulesData.jclinit <- function() {
    if (!NewInputAutomationModulesData.jclinitDone) {
        NewInputAutomationModulesData.jclinitDone <<- TRUE
        NewInputAutomationModulesData.jcell_NAME <<- "NEW_INPUT_AUTOMATION_MODULES"
    }
    invisible(NULL)
}
NewInputAutomationModulesData.jstatic_NAME <- function() { NewInputAutomationModulesData.jclinit(); NewInputAutomationModulesData.jcell_NAME }
NewInputAutomationModulesData.jsetstatic_NAME <- function(jvalue) { NewInputAutomationModulesData.jclinit(); NewInputAutomationModulesData.jcell_NAME <<- jvalue; invisible(jvalue) }

NewInputAutomationModulesData.jfields <- function(this) {
    invisible(NULL)
}

NewInputAutomationModulesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NewInputAutomationModulesData.jfields(this)
    invisible(this)
}
NewInputAutomationModulesData.jnew_0 <- function() { this <- JR.newObject(NewInputAutomationModulesData.jclass); NewInputAutomationModulesData.jinit_0(this); this }



