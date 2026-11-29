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

GenericModuleFactory.jclass <- JR.newClass("GenericModuleFactory", function() AbstractInputAutomationFactory.jclass, function() list(),
    list(), FALSE)
GenericModuleFactory.jcell_NAME <- NULL
GenericModuleFactory.jclinitDone <- FALSE
GenericModuleFactory.jclinit <- function() {
    if (!GenericModuleFactory.jclinitDone) {
        GenericModuleFactory.jclinitDone <<- TRUE
        GenericModuleFactory.jcell_NAME <<- JR.concat("Generic", JR.str(InputAutomationModuleData.jstatic_MODULE_NAME_END()))
    }
    invisible(NULL)
}
GenericModuleFactory.jstatic_NAME <- function() { GenericModuleFactory.jclinit(); GenericModuleFactory.jcell_NAME }
GenericModuleFactory.jsetstatic_NAME <- function(jvalue) { GenericModuleFactory.jclinit(); GenericModuleFactory.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericModuleFactory.jfields <- function(this) {
    invisible(NULL)
}

GenericModuleFactory.jinit_0 <- function(this) {
        AbstractInputAutomationFactory.jinit_2(this, GenericModuleFactory.jstatic_NAME(), GenericModuleConfigurationJPanel.jnew_0())
        GenericModuleFactory.jfields(this)
    invisible(this)
}
GenericModuleFactory.jnew_0 <- function() { this <- JR.newObject(GenericModuleFactory.jclass); GenericModuleFactory.jinit_0(this); this }

GenericModuleFactory.jvm_getInstance_0 <- function(this) {
        genericProfile <- JR.send((JR.send(this, "jm_getConfigurationJPanel_0")), "jm_getSelectedGenericProfile_0")
        inputAutomationActionInterface <- GenericInputAutomationAction.jnew_0()
        return(GenericInputAutomationWorker.jnew_4(inputAutomationActionInterface, genericProfile, NoMotionRectangleConstraints.jnew_0(), NoImageComparatorConstraints.jnew_0()))
}
JR.defineMethod(GenericModuleFactory.jclass, "jm_getInstance_0", GenericModuleFactory.jvm_getInstance_0)



