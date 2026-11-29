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
# package org.allbinary.game.input

CompleteMotionGestureInputEventHandler.jclass <- JR.newClass("CompleteMotionGestureInputEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
CompleteMotionGestureInputEventHandler.jcell_SINGLETON <- NULL
CompleteMotionGestureInputEventHandler.jclinitDone <- FALSE
CompleteMotionGestureInputEventHandler.jclinit <- function() {
    if (!CompleteMotionGestureInputEventHandler.jclinitDone) {
        CompleteMotionGestureInputEventHandler.jclinitDone <<- TRUE
        CompleteMotionGestureInputEventHandler.jcell_SINGLETON <<- CompleteMotionGestureInputEventHandler.jnew_0()
    }
    invisible(NULL)
}
CompleteMotionGestureInputEventHandler.jstatic_SINGLETON <- function() { CompleteMotionGestureInputEventHandler.jclinit(); CompleteMotionGestureInputEventHandler.jcell_SINGLETON }
CompleteMotionGestureInputEventHandler.jsetstatic_SINGLETON <- function(jvalue) { CompleteMotionGestureInputEventHandler.jclinit(); CompleteMotionGestureInputEventHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

CompleteMotionGestureInputEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

CompleteMotionGestureInputEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    CompleteMotionGestureInputEventHandler.jfields(this)
    invisible(this)
}
CompleteMotionGestureInputEventHandler.jnew_0 <- function() { this <- JR.newObject(CompleteMotionGestureInputEventHandler.jclass); CompleteMotionGestureInputEventHandler.jinit_0(this); this }

CompleteMotionGestureInputEventHandler.jm_getInstance_0 <- function() {
        return(CompleteMotionGestureInputEventHandler.jstatic_SINGLETON())
}

CompleteMotionGestureInputEventHandler.jvm_addListener_1 <- function(this, completeMotionGestureInputEventListener) {
        if (!JR.send(this$list, "jm_contains_1", completeMotionGestureInputEventListener)) {
            JR.send(this$list, "jm_add_1", completeMotionGestureInputEventListener)
        }
}
JR.defineMethod(CompleteMotionGestureInputEventHandler.jclass, "jm_addListener_1", CompleteMotionGestureInputEventHandler.jvm_addListener_1)

CompleteMotionGestureInputEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(CompleteMotionGestureInputEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(CompleteMotionGestureInputEventHandler.jclass, "jm_removeAllListeners_0", CompleteMotionGestureInputEventHandler.jvm_removeAllListeners_0)

CompleteMotionGestureInputEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(CompleteMotionGestureInputEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(CompleteMotionGestureInputEventHandler.jclass, "jm_removeListener_1", CompleteMotionGestureInputEventHandler.jvm_removeListener_1)

CompleteMotionGestureInputEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                completeMotionGestureInputEventListener <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(completeMotionGestureInputEventListener, "jm_onCompleteMotionGestureInputEvent_1", eventObject)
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
        JR.sendSuper(CompleteMotionGestureInputEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(CompleteMotionGestureInputEventHandler.jclass, "jm_fireEvent_1", CompleteMotionGestureInputEventHandler.jvm_fireEvent_1)

CompleteMotionGestureInputEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        completeMotionGestureInputEventListenerInterface <- eventListenerInterface
        JR.send(completeMotionGestureInputEventListenerInterface, "jm_onCompleteMotionGestureInputEvent_1", eventObject)
}
JR.defineMethod(CompleteMotionGestureInputEventHandler.jclass, "jm_process_2", CompleteMotionGestureInputEventHandler.jvm_process_2)



