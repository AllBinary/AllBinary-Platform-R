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

InputAutomationGenericModuleServiceFactory.jclass <- JR.newClass("InputAutomationGenericModuleServiceFactory", function() InputAutomationModuleServiceFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory <- NULL
InputAutomationGenericModuleServiceFactory.jclinitDone <- FALSE
InputAutomationGenericModuleServiceFactory.jclinit <- function() {
    if (!InputAutomationGenericModuleServiceFactory.jclinitDone) {
        InputAutomationGenericModuleServiceFactory.jclinitDone <<- TRUE
        InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory <<- InputAutomationGenericModuleServiceFactory.jnew_0()
    }
    invisible(NULL)
}
InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory <- function() { InputAutomationGenericModuleServiceFactory.jclinit(); InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory }
InputAutomationGenericModuleServiceFactory.jsetstatic_inputAutomationGenericModuleServiceFactory <- function(jvalue) { InputAutomationGenericModuleServiceFactory.jclinit(); InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory <<- jvalue; invisible(jvalue) }

InputAutomationGenericModuleServiceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InputAutomationGenericModuleServiceFactory.jinit_0 <- function(this) {
    InputAutomationModuleServiceFactory.jinit_0(this)
    InputAutomationGenericModuleServiceFactory.jfields(this)
        jcaught1 <- tryCatch({
            inputAutomationModuleInterfaceArray <- JR.newArray(NULL, 1)
            JR.aset(inputAutomationModuleInterfaceArray, 0, GenericModuleFactory.jnew_0())
            JR.send(this, "jm_setInputAutomationModuleInterfaceArray_1", inputAutomationModuleInterfaceArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
InputAutomationGenericModuleServiceFactory.jnew_0 <- function() { this <- JR.newObject(InputAutomationGenericModuleServiceFactory.jclass); InputAutomationGenericModuleServiceFactory.jinit_0(this); this }

InputAutomationGenericModuleServiceFactory.jm_getInstance_0 <- function() {
        return(InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory())
}



