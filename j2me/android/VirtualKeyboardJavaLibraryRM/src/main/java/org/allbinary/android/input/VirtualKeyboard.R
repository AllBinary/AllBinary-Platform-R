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

VirtualKeyboard.jclass <- JR.newClass("VirtualKeyboard", function() JObject.jclass, function() list(),
    list(), FALSE)
VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD <- NULL
VirtualKeyboard.jclinitDone <- FALSE
VirtualKeyboard.jclinit <- function() {
    if (!VirtualKeyboard.jclinitDone) {
        VirtualKeyboard.jclinitDone <<- TRUE
        VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD <<- VirtualKeyboard.jnew_0()
    }
    invisible(NULL)
}
VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD <- function() { VirtualKeyboard.jclinit(); VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD }
VirtualKeyboard.jsetstatic_NULL_VIRTUAL_KEYBOARD <- function(jvalue) { VirtualKeyboard.jclinit(); VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD <<- jvalue; invisible(jvalue) }

VirtualKeyboard.jfields <- function(this) {
    invisible(NULL)
}
VirtualKeyboard.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VirtualKeyboard.jfields(this)
    invisible(this)
}
VirtualKeyboard.jnew_0 <- function() { this <- JR.newObject(VirtualKeyboard.jclass); VirtualKeyboard.jinit_0(this); this }

VirtualKeyboard.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(VirtualKeyboard.jclass, "jm_onEvent_1", VirtualKeyboard.jvm_onEvent_1)

VirtualKeyboard.jvm_onVirtualKeyboardEvent_1 <- function(this, virtualKeyboardEvent) {
}
JR.defineMethod(VirtualKeyboard.jclass, "jm_onVirtualKeyboardEvent_1", VirtualKeyboard.jvm_onVirtualKeyboardEvent_1)

VirtualKeyboard.jvm_forceHide_0 <- function(this) {
}
JR.defineMethod(VirtualKeyboard.jclass, "jm_forceHide_0", VirtualKeyboard.jvm_forceHide_0)

VirtualKeyboard.jvm_hide_0 <- function(this) {
}
JR.defineMethod(VirtualKeyboard.jclass, "jm_hide_0", VirtualKeyboard.jvm_hide_0)



