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

InputAutomationModuleServiceConsumer.jclass <- JR.newClass("InputAutomationModuleServiceConsumer", function() InputAutomationServiceConsumer.jclass, function() list(),
    list(), FALSE)
InputAutomationModuleServiceConsumer.jclinitDone <- FALSE
InputAutomationModuleServiceConsumer.jclinit <- function() {
    if (!InputAutomationModuleServiceConsumer.jclinitDone) {
        InputAutomationModuleServiceConsumer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleServiceConsumer.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationModuleServiceConsumer.jinit_1 <- function(this, bundleContext) {
        InputAutomationServiceConsumer.jinit_3(this, JR.send("InputAutomationModuleServiceInterface", "jm_getName_0"), bundleContext, InputAutomationModuleOSGIServiceVisitor.jnew_0())
        InputAutomationModuleServiceConsumer.jfields(this)
    invisible(this)
}
InputAutomationModuleServiceConsumer.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationModuleServiceConsumer.jclass); InputAutomationModuleServiceConsumer.jinit_1(this, jp1); this }



