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
# package org.allbinary.input.automation

InputAutomationData.jclass <- JR.newClass("InputAutomationData", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationData.jcell_NAME <- NULL
InputAutomationData.jcell_INSTALLATION <- NULL
InputAutomationData.jclinitDone <- FALSE
InputAutomationData.jclinit <- function() {
    if (!InputAutomationData.jclinitDone) {
        InputAutomationData.jclinitDone <<- TRUE
        InputAutomationData.jcell_NAME <<- "INPUT_AUTOMATION"
        InputAutomationData.jcell_INSTALLATION <<- "INPUT_AUTOMATION_INSTALLATION"
    }
    invisible(NULL)
}
InputAutomationData.jstatic_NAME <- function() { InputAutomationData.jclinit(); InputAutomationData.jcell_NAME }
InputAutomationData.jsetstatic_NAME <- function(jvalue) { InputAutomationData.jclinit(); InputAutomationData.jcell_NAME <<- jvalue; invisible(jvalue) }
InputAutomationData.jstatic_INSTALLATION <- function() { InputAutomationData.jclinit(); InputAutomationData.jcell_INSTALLATION }
InputAutomationData.jsetstatic_INSTALLATION <- function(jvalue) { InputAutomationData.jclinit(); InputAutomationData.jcell_INSTALLATION <<- jvalue; invisible(jvalue) }

InputAutomationData.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationData.jfields(this)
    invisible(this)
}
InputAutomationData.jnew_0 <- function() { this <- JR.newObject(InputAutomationData.jclass); InputAutomationData.jinit_0(this); this }



