# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

InputAutomationClientInformationFactory.jclass <- JR.newClass("InputAutomationClientInformationFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationClientInformationFactory.jcell_instance <- NULL
InputAutomationClientInformationFactory.jclinitDone <- FALSE
InputAutomationClientInformationFactory.jclinit <- function() {
    if (!InputAutomationClientInformationFactory.jclinitDone) {
        InputAutomationClientInformationFactory.jclinitDone <<- TRUE
        InputAutomationClientInformationFactory.jcell_instance <<- InputAutomationClientInformation.jnew_0()
    }
    invisible(NULL)
}
InputAutomationClientInformationFactory.jstatic_instance <- function() { InputAutomationClientInformationFactory.jclinit(); InputAutomationClientInformationFactory.jcell_instance }
InputAutomationClientInformationFactory.jsetstatic_instance <- function(jvalue) { InputAutomationClientInformationFactory.jclinit(); InputAutomationClientInformationFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InputAutomationClientInformationFactory.jfields <- function(this) {
    invisible(NULL)
}
InputAutomationClientInformationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationClientInformationFactory.jfields(this)
    invisible(this)
}
InputAutomationClientInformationFactory.jnew_0 <- function() { this <- JR.newObject(InputAutomationClientInformationFactory.jclass); InputAutomationClientInformationFactory.jinit_0(this); this }

InputAutomationClientInformationFactory.jm_getInstance_0 <- function() {
        return(InputAutomationClientInformationFactory.jstatic_instance())
}



