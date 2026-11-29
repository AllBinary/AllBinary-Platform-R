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
# package org.allbinary.gui.dialog

ExitCloseListener.jclass <- JR.newClass("ExitCloseListener", function() JObject.jclass, function() list(CloseJDialogListenerInterface.jclass),
    list(), FALSE)
ExitCloseListener.jclinitDone <- FALSE
ExitCloseListener.jclinit <- function() {
    if (!ExitCloseListener.jclinitDone) {
        ExitCloseListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ExitCloseListener.jfields <- function(this) {
    invisible(NULL)
}

ExitCloseListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ExitCloseListener.jfields(this)
    invisible(this)
}
ExitCloseListener.jnew_0 <- function() { this <- JR.newObject(ExitCloseListener.jclass); ExitCloseListener.jinit_0(this); this }

ExitCloseListener.jvm_onClose_0 <- function(this) {
        System.jm_exit_1(JR.i32(-1))
}
JR.defineMethod(ExitCloseListener.jclass, "jm_onClose_0", ExitCloseListener.jvm_onClose_0)



