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
# package org.allbinary.input.automation.osgi

InputAutomationServiceFactory.jclass <- JR.newClass("InputAutomationServiceFactory", function() JObject.jclass, function() list(ServiceFactory.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
InputAutomationServiceFactory.jcell_inputAutomationServiceFactory <- NULL
InputAutomationServiceFactory.jclinitDone <- FALSE
InputAutomationServiceFactory.jclinit <- function() {
    if (!InputAutomationServiceFactory.jclinitDone) {
        InputAutomationServiceFactory.jclinitDone <<- TRUE
        InputAutomationServiceFactory.jcell_inputAutomationServiceFactory <<- InputAutomationServiceFactory.jnew_0()
    }
    invisible(NULL)
}
InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory <- function() { InputAutomationServiceFactory.jclinit(); InputAutomationServiceFactory.jcell_inputAutomationServiceFactory }
InputAutomationServiceFactory.jsetstatic_inputAutomationServiceFactory <- function(jvalue) { InputAutomationServiceFactory.jclinit(); InputAutomationServiceFactory.jcell_inputAutomationServiceFactory <<- jvalue; invisible(jvalue) }

InputAutomationServiceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

InputAutomationServiceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationServiceFactory.jfields(this)
    invisible(this)
}
InputAutomationServiceFactory.jnew_0 <- function() { this <- JR.newObject(InputAutomationServiceFactory.jclass); InputAutomationServiceFactory.jinit_0(this); this }

InputAutomationServiceFactory.jm_getInstance_0 <- function() {
        return(InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory())
}

InputAutomationServiceFactory.jvm_getService_2 <- function(this, bundle, registration) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getService")
        return(InputAutomationJFrame.jm_getInstance_0())
}
JR.defineMethod(InputAutomationServiceFactory.jclass, "jm_getService_2", InputAutomationServiceFactory.jvm_getService_2)

InputAutomationServiceFactory.jvm_ungetService_3 <- function(this, bundle, registration, service) {
}
JR.defineMethod(InputAutomationServiceFactory.jclass, "jm_ungetService_3", InputAutomationServiceFactory.jvm_ungetService_3)



