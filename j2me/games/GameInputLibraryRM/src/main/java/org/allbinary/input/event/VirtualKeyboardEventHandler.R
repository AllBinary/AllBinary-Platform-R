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
# package org.allbinary.input.event

VirtualKeyboardEventHandler.jclass <- JR.newClass("VirtualKeyboardEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(SHOW_EVENT = NULL, HIDE_EVENT = NULL), FALSE)
VirtualKeyboardEventHandler.jcell_gameKeyEventHandler <- NULL
VirtualKeyboardEventHandler.jclinitDone <- FALSE
VirtualKeyboardEventHandler.jclinit <- function() {
    if (!VirtualKeyboardEventHandler.jclinitDone) {
        VirtualKeyboardEventHandler.jclinitDone <<- TRUE
        VirtualKeyboardEventHandler.jcell_gameKeyEventHandler <<- VirtualKeyboardEventHandler.jnew_0()
    }
    invisible(NULL)
}
VirtualKeyboardEventHandler.jstatic_gameKeyEventHandler <- function() { VirtualKeyboardEventHandler.jclinit(); VirtualKeyboardEventHandler.jcell_gameKeyEventHandler }
VirtualKeyboardEventHandler.jsetstatic_gameKeyEventHandler <- function(jvalue) { VirtualKeyboardEventHandler.jclinit(); VirtualKeyboardEventHandler.jcell_gameKeyEventHandler <<- jvalue; invisible(jvalue) }

VirtualKeyboardEventHandler.jfields <- function(this) {
    this$SHOW_EVENT <- VirtualKeyboardEvent.jnew_1(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
    this$HIDE_EVENT <- VirtualKeyboardEvent.jnew_1(JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(NULL)
}

VirtualKeyboardEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    VirtualKeyboardEventHandler.jfields(this)
    invisible(this)
}
VirtualKeyboardEventHandler.jnew_0 <- function() { this <- JR.newObject(VirtualKeyboardEventHandler.jclass); VirtualKeyboardEventHandler.jinit_0(this); this }

VirtualKeyboardEventHandler.jm_getInstance_0 <- function() {
        return(VirtualKeyboardEventHandler.jstatic_gameKeyEventHandler())
}

VirtualKeyboardEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        virtualKeyboardEventListenerInterface <- eventListenerInterface
        JR.send(virtualKeyboardEventListenerInterface, "jm_onVirtualKeyboardEvent_1", eventObject)
}
JR.defineMethod(VirtualKeyboardEventHandler.jclass, "jm_process_2", VirtualKeyboardEventHandler.jvm_process_2)

VirtualKeyboardEventHandler.jvm_open_0 <- function(this) {
        jcaught1 <- tryCatch({
            Thread.jm_sleep_1(120)
            JR.send(this, "jm_fireEvent_1", this$SHOW_EVENT)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "open", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VirtualKeyboardEventHandler.jclass, "jm_open_0", VirtualKeyboardEventHandler.jvm_open_0)

VirtualKeyboardEventHandler.jvm_close_0 <- function(this) {
        jcaught1 <- tryCatch({
            Thread.jm_sleep_1(120)
            JR.send(this, "jm_fireEvent_1", this$HIDE_EVENT)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CLOSE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VirtualKeyboardEventHandler.jclass, "jm_close_0", VirtualKeyboardEventHandler.jvm_close_0)



