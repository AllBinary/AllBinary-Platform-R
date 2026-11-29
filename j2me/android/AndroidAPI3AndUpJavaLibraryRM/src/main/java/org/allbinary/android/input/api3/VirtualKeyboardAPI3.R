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
# package org.allbinary.android.input.api3

VirtualKeyboardAPI3.jclass <- JR.newClass("VirtualKeyboardAPI3", function() VirtualKeyboard.jclass, function() list(VirtualKeyboardEventListenerInterface.jclass),
    list(virtualKeyboard = FALSE, activity = NULL, showVirtualKeyboardRunnable = NULL, hideVirtualKeyboardRunnable = NULL), FALSE)
VirtualKeyboardAPI3.jcell_MAX_API <- 0
VirtualKeyboardAPI3.jcell_MIN_API <- 0
VirtualKeyboardAPI3.jclinitDone <- FALSE
VirtualKeyboardAPI3.jclinit <- function() {
    if (!VirtualKeyboardAPI3.jclinitDone) {
        VirtualKeyboardAPI3.jclinitDone <<- TRUE
        VirtualKeyboardAPI3.jcell_MAX_API <<- Integer.jstatic_MAX_VALUE()
        VirtualKeyboardAPI3.jcell_MIN_API <<- 3
    }
    invisible(NULL)
}
VirtualKeyboardAPI3.jstatic_MAX_API <- function() { VirtualKeyboardAPI3.jclinit(); VirtualKeyboardAPI3.jcell_MAX_API }
VirtualKeyboardAPI3.jsetstatic_MAX_API <- function(jvalue) { VirtualKeyboardAPI3.jclinit(); VirtualKeyboardAPI3.jcell_MAX_API <<- jvalue; invisible(jvalue) }
VirtualKeyboardAPI3.jstatic_MIN_API <- function() { VirtualKeyboardAPI3.jclinit(); VirtualKeyboardAPI3.jcell_MIN_API }
VirtualKeyboardAPI3.jsetstatic_MIN_API <- function(jvalue) { VirtualKeyboardAPI3.jclinit(); VirtualKeyboardAPI3.jcell_MIN_API <<- jvalue; invisible(jvalue) }

VirtualKeyboardAPI3.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

VirtualKeyboardAPI3.jinit_1 <- function(this, activity) {
        VirtualKeyboard.jinit_0(this)
        VirtualKeyboardAPI3.jfields(this)
        this$activity <- activity
        this$showVirtualKeyboardRunnable <- ShowVirtualKeyboardRunnable.jnew_1(this$activity)
        this$hideVirtualKeyboardRunnable <- HideVirtualKeyboardRunnable.jnew_1(this$activity)
        virtualKeyboardEventHandler <- VirtualKeyboardEventHandler.jm_getInstance_0()
        JR.send(virtualKeyboardEventHandler, "jm_removeAllListeners_0")
        JR.send(virtualKeyboardEventHandler, "jm_addListenerInterface_1", this)
    invisible(this)
}
VirtualKeyboardAPI3.jnew_1 <- function(jp1) { this <- JR.newObject(VirtualKeyboardAPI3.jclass); VirtualKeyboardAPI3.jinit_1(this, jp1); this }

VirtualKeyboardAPI3.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(VirtualKeyboardAPI3.jclass, "jm_onEvent_1", VirtualKeyboardAPI3.jvm_onEvent_1)

VirtualKeyboardAPI3.jvm_onVirtualKeyboardEvent_1 <- function(this, virtualKeyboardEvent) {
        isShow <- JR.send(virtualKeyboardEvent, "jm_getSource_0")
        if (JR.send(isShow, "jm_booleanValue_0")) {
            JR.send(this, "jm_showVirtualKeyboard_0")
        } else {
            JR.send(this, "jm_hideVirtualKeyboard_0")
        }
}
JR.defineMethod(VirtualKeyboardAPI3.jclass, "jm_onVirtualKeyboardEvent_1", VirtualKeyboardAPI3.jvm_onVirtualKeyboardEvent_1)

VirtualKeyboardAPI3.jvm_forceHide_0 <- function(this) {
        JR.send(this, "jm_hideVirtualKeyboard_0")
}
JR.defineMethod(VirtualKeyboardAPI3.jclass, "jm_forceHide_0", VirtualKeyboardAPI3.jvm_forceHide_0)

VirtualKeyboardAPI3.jvm_hide_0 <- function(this) {
        if (this$virtualKeyboard) {
            JR.send(this, "jm_forceHide_0")
        }
}
JR.defineMethod(VirtualKeyboardAPI3.jclass, "jm_hide_0", VirtualKeyboardAPI3.jvm_hide_0)

VirtualKeyboardAPI3.jvm_showVirtualKeyboard_0 <- function(this) {
        JR.send(this$activity, "jm_runOnUiThread_1", this$showVirtualKeyboardRunnable)
        this$virtualKeyboard <- TRUE
}
JR.defineMethod(VirtualKeyboardAPI3.jclass, "jm_showVirtualKeyboard_0", VirtualKeyboardAPI3.jvm_showVirtualKeyboard_0)

VirtualKeyboardAPI3.jvm_hideVirtualKeyboard_0 <- function(this) {
        JR.send(this$activity, "jm_runOnUiThread_1", this$hideVirtualKeyboardRunnable)
        this$virtualKeyboard <- FALSE
}
JR.defineMethod(VirtualKeyboardAPI3.jclass, "jm_hideVirtualKeyboard_0", VirtualKeyboardAPI3.jvm_hideVirtualKeyboard_0)



