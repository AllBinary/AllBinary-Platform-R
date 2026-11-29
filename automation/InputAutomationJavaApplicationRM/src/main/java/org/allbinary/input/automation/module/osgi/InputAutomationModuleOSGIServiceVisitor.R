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
# package org.allbinary.input.automation.module.osgi

InputAutomationModuleOSGIServiceVisitor.jclass <- JR.newClass("InputAutomationModuleOSGIServiceVisitor", function() JObject.jclass, function() list(OSGIServiceVisitorInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
InputAutomationModuleOSGIServiceVisitor.jclinitDone <- FALSE
InputAutomationModuleOSGIServiceVisitor.jclinit <- function() {
    if (!InputAutomationModuleOSGIServiceVisitor.jclinitDone) {
        InputAutomationModuleOSGIServiceVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleOSGIServiceVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

InputAutomationModuleOSGIServiceVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModuleOSGIServiceVisitor.jfields(this)
    invisible(this)
}
InputAutomationModuleOSGIServiceVisitor.jnew_0 <- function() { this <- JR.newObject(InputAutomationModuleOSGIServiceVisitor.jclass); InputAutomationModuleOSGIServiceVisitor.jinit_0(this); this }

InputAutomationModuleOSGIServiceVisitor.jvm_visit_1 <- function(this, jp1) {
}
JR.defineMethod(InputAutomationModuleOSGIServiceVisitor.jclass, "jm_visit_1", InputAutomationModuleOSGIServiceVisitor.jvm_visit_1)



