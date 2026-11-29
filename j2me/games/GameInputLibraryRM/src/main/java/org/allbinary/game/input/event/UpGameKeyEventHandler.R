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

UpGameKeyEventHandler.jclass <- JR.newClass("UpGameKeyEventHandler", function() UpGameKeyEventHandlerBase.jclass, function() list(),
    list(playerInputIdFactory = NULL), FALSE)
UpGameKeyEventHandler.jcell_instance <- NULL
UpGameKeyEventHandler.jcell_instanceArray <- NULL
UpGameKeyEventHandler.jclinitDone <- FALSE
UpGameKeyEventHandler.jclinit <- function() {
    if (!UpGameKeyEventHandler.jclinitDone) {
        UpGameKeyEventHandler.jclinitDone <<- TRUE
        UpGameKeyEventHandler.jcell_instance <<- UpGameKeyEventHandler.jnew_0()
        UpGameKeyEventHandler.jcell_instanceArray <<- JR.arrayOf(list(), UpGameKeyEventHandlerBase.jnew_0(), UpGameKeyEventHandlerBase.jnew_0(), UpGameKeyEventHandlerBase.jnew_0(), UpGameKeyEventHandlerBase.jnew_0(), UpGameKeyEventHandlerBase.jnew_0(), UpGameKeyEventHandlerBase.jnew_0())
    }
    invisible(NULL)
}
UpGameKeyEventHandler.jstatic_instance <- function() { UpGameKeyEventHandler.jclinit(); UpGameKeyEventHandler.jcell_instance }
UpGameKeyEventHandler.jsetstatic_instance <- function(jvalue) { UpGameKeyEventHandler.jclinit(); UpGameKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }
UpGameKeyEventHandler.jstatic_instanceArray <- function() { UpGameKeyEventHandler.jclinit(); UpGameKeyEventHandler.jcell_instanceArray }
UpGameKeyEventHandler.jsetstatic_instanceArray <- function(jvalue) { UpGameKeyEventHandler.jclinit(); UpGameKeyEventHandler.jcell_instanceArray <<- jvalue; invisible(jvalue) }

UpGameKeyEventHandler.jfields <- function(this) {
    this$playerInputIdFactory <- LocalPlayerInputIdFactory.jm_getInstance_0()
    invisible(NULL)
}

UpGameKeyEventHandler.jinit_0 <- function(this) {
    UpGameKeyEventHandlerBase.jinit_0(this)
    UpGameKeyEventHandler.jfields(this)
    invisible(this)
}
UpGameKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(UpGameKeyEventHandler.jclass); UpGameKeyEventHandler.jinit_0(this); this }

UpGameKeyEventHandler.jm_getInstance_0 <- function() {
        return(UpGameKeyEventHandler.jstatic_instance())
}

UpGameKeyEventHandler.jvm_getInstanceForDevice_1 <- function(this, deviceId) {
        playerInputId <- JR.send(this$playerInputIdFactory, "jm_getPlayerForDevice_1", deviceId)
        return(JR.aget(UpGameKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(UpGameKeyEventHandler.jclass, "jm_getInstanceForDevice_1", UpGameKeyEventHandler.jvm_getInstanceForDevice_1)

UpGameKeyEventHandler.jvm_getInstanceForPlayer_1 <- function(this, playerInputId) {
        return(JR.aget(UpGameKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(UpGameKeyEventHandler.jclass, "jm_getInstanceForPlayer_1", UpGameKeyEventHandler.jvm_getInstanceForPlayer_1)

UpGameKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.sendSuper(UpGameKeyEventHandler.jclass, this, "jm_removeAllListeners_0")
        {
            index <- JR.i32(JR.alength(UpGameKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(UpGameKeyEventHandler.jstatic_instanceArray(), index), "jm_removeAllListeners_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(UpGameKeyEventHandler.jclass, "jm_removeAllListeners_0", UpGameKeyEventHandler.jvm_removeAllListeners_0)

UpGameKeyEventHandler.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(UpGameKeyEventHandler.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(UpGameKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(UpGameKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListenerSingleThreaded_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(UpGameKeyEventHandler.jclass, "jm_removeListenerSingleThreaded_1", UpGameKeyEventHandler.jvm_removeListenerSingleThreaded_1)

UpGameKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(UpGameKeyEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(UpGameKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(UpGameKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListener_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(UpGameKeyEventHandler.jclass, "jm_removeListener_1", UpGameKeyEventHandler.jvm_removeListener_1)



