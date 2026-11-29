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
# package org.allbinary.logic.system.security.licensing

InputAutomationClientInformation.jclass <- JR.newClass("InputAutomationClientInformation", function() AbeClientInformation.jclass, function() list(),
    list(), FALSE)
InputAutomationClientInformation.jclinitDone <- FALSE
InputAutomationClientInformation.jclinit <- function() {
    if (!InputAutomationClientInformation.jclinitDone) {
        InputAutomationClientInformation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationClientInformation.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationClientInformation.jinit_0 <- function(this) {
        AbeClientInformation.jinit_4(this, "InputAutomationTool", "0.0.1", "InputAutomationTool 0.0.1", "IA")
        InputAutomationClientInformation.jfields(this)
    invisible(this)
}
InputAutomationClientInformation.jnew_0 <- function() { this <- JR.newObject(InputAutomationClientInformation.jclass); InputAutomationClientInformation.jinit_0(this); this }



