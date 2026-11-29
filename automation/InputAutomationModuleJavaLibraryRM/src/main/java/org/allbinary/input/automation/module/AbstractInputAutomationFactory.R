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

AbstractInputAutomationFactory.jclass <- JR.newClass("AbstractInputAutomationFactory", function() InputAutomationModuleFactoryInterface.jclass, function() list(),
    list(name = NULL, jPanel = NULL, helpSet = NULL), FALSE)
AbstractInputAutomationFactory.jclinitDone <- FALSE
AbstractInputAutomationFactory.jclinit <- function() {
    if (!AbstractInputAutomationFactory.jclinitDone) {
        AbstractInputAutomationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbstractInputAutomationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbstractInputAutomationFactory.jinit_3 <- function(this, name, jPanel, helpSet) {
    InputAutomationModuleFactoryInterface.jinit_0(this)
    AbstractInputAutomationFactory.jfields(this)
        this$name <- name
        this$jPanel <- jPanel
        this$helpSet <- helpSet
    invisible(this)
}
AbstractInputAutomationFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AbstractInputAutomationFactory.jclass); AbstractInputAutomationFactory.jinit_3(this, jp1, jp2, jp3); this }

AbstractInputAutomationFactory.jinit_2 <- function(this, name, jPanel) {
    InputAutomationModuleFactoryInterface.jinit_0(this)
    AbstractInputAutomationFactory.jfields(this)
        this$name <- name
        this$jPanel <- jPanel
        url <- JR.send(JR.className(this), "jm_getResource_1", "/help/Help.hs")
        this$helpSet <- JR.send(JavaHelpUtil.jm_getInstance_0(), "jm_getHelpSet_1", url)
    invisible(this)
}
AbstractInputAutomationFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbstractInputAutomationFactory.jclass); AbstractInputAutomationFactory.jinit_2(this, jp1, jp2); this }

AbstractInputAutomationFactory.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(AbstractInputAutomationFactory.jclass, "jm_getName_0", AbstractInputAutomationFactory.jvm_getName_0)

AbstractInputAutomationFactory.jvm_getConfigurationJPanel_0 <- function(this) {
        return(this$jPanel)
}
JR.defineMethod(AbstractInputAutomationFactory.jclass, "jm_getConfigurationJPanel_0", AbstractInputAutomationFactory.jvm_getConfigurationJPanel_0)

AbstractInputAutomationFactory.jvm_getHelpSet_0 <- function(this) {
        return(this$helpSet)
}
JR.defineMethod(AbstractInputAutomationFactory.jclass, "jm_getHelpSet_0", AbstractInputAutomationFactory.jvm_getHelpSet_0)



