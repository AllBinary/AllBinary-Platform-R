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
# package org.allbinary.game.combat.destroy.event

DestroyedEventHandler.jclass <- JR.newClass("DestroyedEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
DestroyedEventHandler.jcell_instance <- NULL
DestroyedEventHandler.jclinitDone <- FALSE
DestroyedEventHandler.jclinit <- function() {
    if (!DestroyedEventHandler.jclinitDone) {
        DestroyedEventHandler.jclinitDone <<- TRUE
        DestroyedEventHandler.jcell_instance <<- DestroyedEventHandler.jnew_0()
    }
    invisible(NULL)
}
DestroyedEventHandler.jstatic_instance <- function() { DestroyedEventHandler.jclinit(); DestroyedEventHandler.jcell_instance }
DestroyedEventHandler.jsetstatic_instance <- function(jvalue) { DestroyedEventHandler.jclinit(); DestroyedEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

DestroyedEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

DestroyedEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    DestroyedEventHandler.jfields(this)
    invisible(this)
}
DestroyedEventHandler.jnew_0 <- function() { this <- JR.newObject(DestroyedEventHandler.jclass); DestroyedEventHandler.jinit_0(this); this }

DestroyedEventHandler.jm_getInstance_0 <- function() {
        return(DestroyedEventHandler.jstatic_instance())
}

DestroyedEventHandler.jvm_addListener_1 <- function(this, collidableDestroyableDamageableLayer) {
        if (!JR.send(this$list, "jm_contains_1", collidableDestroyableDamageableLayer)) {
            JR.send(this$list, "jm_add_1", collidableDestroyableDamageableLayer)
        }
}
JR.defineMethod(DestroyedEventHandler.jclass, "jm_addListener_1", DestroyedEventHandler.jvm_addListener_1)

DestroyedEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(DestroyedEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(DestroyedEventHandler.jclass, "jm_removeAllListeners_0", DestroyedEventHandler.jvm_removeAllListeners_0)

DestroyedEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(DestroyedEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(DestroyedEventHandler.jclass, "jm_removeListener_1", DestroyedEventHandler.jvm_removeListener_1)

DestroyedEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                collidableDestroyableDamageableLayer <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(collidableDestroyableDamageableLayer, "jm_onDestroyed_1", eventObject)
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
        JR.sendSuper(DestroyedEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(DestroyedEventHandler.jclass, "jm_fireEvent_1", DestroyedEventHandler.jvm_fireEvent_1)

DestroyedEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        destroyedEventListenerInterface <- eventListenerInterface
        JR.send(destroyedEventListenerInterface, "jm_onDestroyed_1", eventObject)
}
JR.defineMethod(DestroyedEventHandler.jclass, "jm_process_2", DestroyedEventHandler.jvm_process_2)



