# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.view

NullEmulatorView.jclass <- JR.newClass("NullEmulatorView", function() JObject.jclass, function() list(EmulatorViewInterface.jclass),
    list(), FALSE)
NullEmulatorView.jcell_NULL_EMULATOR_VIEW <- NULL
NullEmulatorView.jclinitDone <- FALSE
NullEmulatorView.jclinit <- function() {
    if (!NullEmulatorView.jclinitDone) {
        NullEmulatorView.jclinitDone <<- TRUE
        NullEmulatorView.jcell_NULL_EMULATOR_VIEW <<- NullEmulatorView.jnew_0()
    }
    invisible(NULL)
}
NullEmulatorView.jstatic_NULL_EMULATOR_VIEW <- function() { NullEmulatorView.jclinit(); NullEmulatorView.jcell_NULL_EMULATOR_VIEW }
NullEmulatorView.jsetstatic_NULL_EMULATOR_VIEW <- function(jvalue) { NullEmulatorView.jclinit(); NullEmulatorView.jcell_NULL_EMULATOR_VIEW <<- jvalue; invisible(jvalue) }

NullEmulatorView.jfields <- function(this) {
    invisible(NULL)
}
NullEmulatorView.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullEmulatorView.jfields(this)
    invisible(this)
}
NullEmulatorView.jnew_0 <- function() { this <- JR.newObject(NullEmulatorView.jclass); NullEmulatorView.jinit_0(this); this }

NullEmulatorView.jvm_setMidlet_1 <- function(this, midlet) {
}
JR.defineMethod(NullEmulatorView.jclass, "jm_setMidlet_1", NullEmulatorView.jvm_setMidlet_1)

NullEmulatorView.jvm_onEmulatorInitComplete_1 <- function(this, midletActivity) {
}
JR.defineMethod(NullEmulatorView.jclass, "jm_onEmulatorInitComplete_1", NullEmulatorView.jvm_onEmulatorInitComplete_1)

NullEmulatorView.jvm_onSetDisplayable_1 <- function(this, displayable) {
}
JR.defineMethod(NullEmulatorView.jclass, "jm_onSetDisplayable_1", NullEmulatorView.jvm_onSetDisplayable_1)



