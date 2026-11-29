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
# package org.allbinary.android.input.api1

VirtualKeyboardAPI1.jclass <- JR.newClass("VirtualKeyboardAPI1", function() VirtualKeyboard.jclass, function() list(VirtualKeyboardEventListenerInterface.jclass),
    list(), FALSE)
VirtualKeyboardAPI1.jcell_MIN_API <- 0
VirtualKeyboardAPI1.jcell_MAX_API <- 0
VirtualKeyboardAPI1.jclinitDone <- FALSE
VirtualKeyboardAPI1.jclinit <- function() {
    if (!VirtualKeyboardAPI1.jclinitDone) {
        VirtualKeyboardAPI1.jclinitDone <<- TRUE
        VirtualKeyboardAPI1.jcell_MIN_API <<- 1
        VirtualKeyboardAPI1.jcell_MAX_API <<- 2
    }
    invisible(NULL)
}
VirtualKeyboardAPI1.jstatic_MIN_API <- function() { VirtualKeyboardAPI1.jclinit(); VirtualKeyboardAPI1.jcell_MIN_API }
VirtualKeyboardAPI1.jsetstatic_MIN_API <- function(jvalue) { VirtualKeyboardAPI1.jclinit(); VirtualKeyboardAPI1.jcell_MIN_API <<- jvalue; invisible(jvalue) }
VirtualKeyboardAPI1.jstatic_MAX_API <- function() { VirtualKeyboardAPI1.jclinit(); VirtualKeyboardAPI1.jcell_MAX_API }
VirtualKeyboardAPI1.jsetstatic_MAX_API <- function(jvalue) { VirtualKeyboardAPI1.jclinit(); VirtualKeyboardAPI1.jcell_MAX_API <<- jvalue; invisible(jvalue) }

VirtualKeyboardAPI1.jfields <- function(this) {
    invisible(NULL)
}

VirtualKeyboardAPI1.jinit_1 <- function(this, activity) {
    VirtualKeyboard.jinit_0(this)
    VirtualKeyboardAPI1.jfields(this)
    invisible(this)
}
VirtualKeyboardAPI1.jnew_1 <- function(jp1) { this <- JR.newObject(VirtualKeyboardAPI1.jclass); VirtualKeyboardAPI1.jinit_1(this, jp1); this }

VirtualKeyboardAPI1.jvm_onVirtualKeyboardEvent_1 <- function(this, virtualKeyboardEvent) {
        JR.sendSuper(VirtualKeyboardAPI1.jclass, this, "jm_onVirtualKeyboardEvent_1", virtualKeyboardEvent)
}
JR.defineMethod(VirtualKeyboardAPI1.jclass, "jm_onVirtualKeyboardEvent_1", VirtualKeyboardAPI1.jvm_onVirtualKeyboardEvent_1)

VirtualKeyboardAPI1.jvm_onEvent_1 <- function(this, eventObject) {
        JR.sendSuper(VirtualKeyboardAPI1.jclass, this, "jm_onEvent_1", eventObject)
}
JR.defineMethod(VirtualKeyboardAPI1.jclass, "jm_onEvent_1", VirtualKeyboardAPI1.jvm_onEvent_1)



