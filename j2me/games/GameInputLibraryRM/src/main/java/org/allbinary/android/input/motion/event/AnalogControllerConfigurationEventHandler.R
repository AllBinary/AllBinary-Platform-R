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
# package org.allbinary.android.input.motion.event

AnalogControllerConfigurationEventHandler.jclass <- JR.newClass("AnalogControllerConfigurationEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
AnalogControllerConfigurationEventHandler.jcell_instance <- NULL
AnalogControllerConfigurationEventHandler.jclinitDone <- FALSE
AnalogControllerConfigurationEventHandler.jclinit <- function() {
    if (!AnalogControllerConfigurationEventHandler.jclinitDone) {
        AnalogControllerConfigurationEventHandler.jclinitDone <<- TRUE
        AnalogControllerConfigurationEventHandler.jcell_instance <<- AnalogControllerConfigurationEventHandler.jnew_0()
    }
    invisible(NULL)
}
AnalogControllerConfigurationEventHandler.jstatic_instance <- function() { AnalogControllerConfigurationEventHandler.jclinit(); AnalogControllerConfigurationEventHandler.jcell_instance }
AnalogControllerConfigurationEventHandler.jsetstatic_instance <- function(jvalue) { AnalogControllerConfigurationEventHandler.jclinit(); AnalogControllerConfigurationEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

AnalogControllerConfigurationEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

AnalogControllerConfigurationEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    AnalogControllerConfigurationEventHandler.jfields(this)
    invisible(this)
}
AnalogControllerConfigurationEventHandler.jnew_0 <- function() { this <- JR.newObject(AnalogControllerConfigurationEventHandler.jclass); AnalogControllerConfigurationEventHandler.jinit_0(this); this }

AnalogControllerConfigurationEventHandler.jm_getInstance_0 <- function() {
        return(AnalogControllerConfigurationEventHandler.jstatic_instance())
}

AnalogControllerConfigurationEventHandler.jvm_addListener_1 <- function(this, analogControllerConfigurationEventListenerInterface) {
        if (!JR.send(this$list, "jm_contains_1", analogControllerConfigurationEventListenerInterface)) {
            JR.send(this$list, "jm_add_1", analogControllerConfigurationEventListenerInterface)
        }
}
JR.defineMethod(AnalogControllerConfigurationEventHandler.jclass, "jm_addListener_1", AnalogControllerConfigurationEventHandler.jvm_addListener_1)

AnalogControllerConfigurationEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(AnalogControllerConfigurationEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(AnalogControllerConfigurationEventHandler.jclass, "jm_removeAllListeners_0", AnalogControllerConfigurationEventHandler.jvm_removeAllListeners_0)

AnalogControllerConfigurationEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(AnalogControllerConfigurationEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(AnalogControllerConfigurationEventHandler.jclass, "jm_removeListener_1", AnalogControllerConfigurationEventHandler.jvm_removeListener_1)

AnalogControllerConfigurationEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onAnalogControllerConfigurationEvent_1", eventObject)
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
        JR.sendSuper(AnalogControllerConfigurationEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(AnalogControllerConfigurationEventHandler.jclass, "jm_fireEvent_1", AnalogControllerConfigurationEventHandler.jvm_fireEvent_1)

AnalogControllerConfigurationEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        analogControllerConfigurationEventListenerInterface <- (eventListenerInterface)
        JR.send(analogControllerConfigurationEventListenerInterface, "jm_onAnalogControllerConfigurationEvent_1", eventObject)
}
JR.defineMethod(AnalogControllerConfigurationEventHandler.jclass, "jm_process_2", AnalogControllerConfigurationEventHandler.jvm_process_2)



