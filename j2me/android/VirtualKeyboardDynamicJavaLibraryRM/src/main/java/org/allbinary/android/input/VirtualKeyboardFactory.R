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
# package org.allbinary.android.input

VirtualKeyboardFactory.jclass <- JR.newClass("VirtualKeyboardFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
VirtualKeyboardFactory.jcell_virtualKeyboard <- NULL
VirtualKeyboardFactory.jclinitDone <- FALSE
VirtualKeyboardFactory.jclinit <- function() {
    if (!VirtualKeyboardFactory.jclinitDone) {
        VirtualKeyboardFactory.jclinitDone <<- TRUE
        VirtualKeyboardFactory.jcell_virtualKeyboard <<- VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD()
    }
    invisible(NULL)
}
VirtualKeyboardFactory.jstatic_virtualKeyboard <- function() { VirtualKeyboardFactory.jclinit(); VirtualKeyboardFactory.jcell_virtualKeyboard }
VirtualKeyboardFactory.jsetstatic_virtualKeyboard <- function(jvalue) { VirtualKeyboardFactory.jclinit(); VirtualKeyboardFactory.jcell_virtualKeyboard <<- jvalue; invisible(jvalue) }

VirtualKeyboardFactory.jfields <- function(this) {
    invisible(NULL)
}
VirtualKeyboardFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VirtualKeyboardFactory.jfields(this)
    invisible(this)
}
VirtualKeyboardFactory.jnew_0 <- function() { this <- JR.newObject(VirtualKeyboardFactory.jclass); VirtualKeyboardFactory.jinit_0(this); this }

VirtualKeyboardFactory.jm_init_1 <- function(activity) {
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION <= 2) {
            VirtualKeyboardFactory.jsetstatic_virtualKeyboard(VirtualKeyboardAPI1.jnew_1(activity))
        } else {
            VirtualKeyboardFactory.jsetstatic_virtualKeyboard(VirtualKeyboardAPI3.jnew_1(activity))
        }
}

VirtualKeyboardFactory.jm_getInstance_0 <- function() {
        return(VirtualKeyboardFactory.jstatic_virtualKeyboard())
}



