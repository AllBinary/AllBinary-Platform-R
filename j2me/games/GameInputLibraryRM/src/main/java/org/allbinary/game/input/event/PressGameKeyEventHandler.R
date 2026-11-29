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
# package org.allbinary.game.input.event

PressGameKeyEventHandler.jclass <- JR.newClass("PressGameKeyEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
PressGameKeyEventHandler.jcell_instance <- NULL
PressGameKeyEventHandler.jclinitDone <- FALSE
PressGameKeyEventHandler.jclinit <- function() {
    if (!PressGameKeyEventHandler.jclinitDone) {
        PressGameKeyEventHandler.jclinitDone <<- TRUE
        PressGameKeyEventHandler.jcell_instance <<- PressGameKeyEventHandler.jnew_0()
    }
    invisible(NULL)
}
PressGameKeyEventHandler.jstatic_instance <- function() { PressGameKeyEventHandler.jclinit(); PressGameKeyEventHandler.jcell_instance }
PressGameKeyEventHandler.jsetstatic_instance <- function(jvalue) { PressGameKeyEventHandler.jclinit(); PressGameKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

PressGameKeyEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

PressGameKeyEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    PressGameKeyEventHandler.jfields(this)
    invisible(this)
}
PressGameKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(PressGameKeyEventHandler.jclass); PressGameKeyEventHandler.jinit_0(this); this }

PressGameKeyEventHandler.jm_getInstance_0 <- function() {
        return(PressGameKeyEventHandler.jstatic_instance())
}

PressGameKeyEventHandler.jvm_addListener_1 <- function(this, playerGameInput) {
        if (!JR.send(this$list, "jm_contains_1", playerGameInput)) {
            JR.send(this$list, "jm_add_1", playerGameInput)
        }
}
JR.defineMethod(PressGameKeyEventHandler.jclass, "jm_addListener_1", PressGameKeyEventHandler.jvm_addListener_1)

PressGameKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(PressGameKeyEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(PressGameKeyEventHandler.jclass, "jm_removeAllListeners_0", PressGameKeyEventHandler.jvm_removeAllListeners_0)

PressGameKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(PressGameKeyEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(PressGameKeyEventHandler.jclass, "jm_removeListener_1", PressGameKeyEventHandler.jvm_removeListener_1)

PressGameKeyEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onPressGameKeyEvent_1", eventObject)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(EventStrings.jm_getInstance_0(), "FIRE_EVENT"), e)
                } else JR.throw(jcaught1)
            }
            }
        }
        JR.sendSuper(PressGameKeyEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(PressGameKeyEventHandler.jclass, "jm_fireEvent_1", PressGameKeyEventHandler.jvm_fireEvent_1)

PressGameKeyEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        pressGameKeyEventListenerInterface <- (eventListenerInterface)
        JR.send(pressGameKeyEventListenerInterface, "jm_onPressGameKeyEvent_1", eventObject)
}
JR.defineMethod(PressGameKeyEventHandler.jclass, "jm_process_2", PressGameKeyEventHandler.jvm_process_2)



