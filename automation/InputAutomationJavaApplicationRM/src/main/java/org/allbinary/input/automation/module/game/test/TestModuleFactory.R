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
# package org.allbinary.input.automation.module.game.test

TestModuleFactory.jclass <- JR.newClass("TestModuleFactory", function() AbstractInputAutomationFactory.jclass, function() list(),
    list(blankModuleConfigurationJPanel = NULL), FALSE)
TestModuleFactory.jcell_NAME <- NULL
TestModuleFactory.jclinitDone <- FALSE
TestModuleFactory.jclinit <- function() {
    if (!TestModuleFactory.jclinitDone) {
        TestModuleFactory.jclinitDone <<- TRUE
        TestModuleFactory.jcell_NAME <<- JR.concat("Test New Game", JR.str(InputAutomationModuleData.jstatic_MODULE_NAME_END()))
    }
    invisible(NULL)
}
TestModuleFactory.jstatic_NAME <- function() { TestModuleFactory.jclinit(); TestModuleFactory.jcell_NAME }
TestModuleFactory.jsetstatic_NAME <- function(jvalue) { TestModuleFactory.jclinit(); TestModuleFactory.jcell_NAME <<- jvalue; invisible(jvalue) }

TestModuleFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TestModuleFactory.jinit_0 <- function(this) {
        AbstractInputAutomationFactory.jinit_2(this, TestModuleFactory.jstatic_NAME(), BlankModuleConfigurationJPanel.jnew_0())
        TestModuleFactory.jfields(this)
    invisible(this)
}
TestModuleFactory.jnew_0 <- function() { this <- JR.newObject(TestModuleFactory.jclass); TestModuleFactory.jinit_0(this); this }

TestModuleFactory.jvm_getName_0 <- function(this) {
        return(TestModuleFactory.jstatic_NAME())
}
JR.defineMethod(TestModuleFactory.jclass, "jm_getName_0", TestModuleFactory.jvm_getName_0)

TestModuleFactory.jvm_getConfigurationJPanel_0 <- function(this) {
        return(this$blankModuleConfigurationJPanel)
}
JR.defineMethod(TestModuleFactory.jclass, "jm_getConfigurationJPanel_0", TestModuleFactory.jvm_getConfigurationJPanel_0)

TestModuleFactory.jvm_getInstance_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TestModuleFactory.jclass, "jm_getInstance_0", TestModuleFactory.jvm_getInstance_0)



