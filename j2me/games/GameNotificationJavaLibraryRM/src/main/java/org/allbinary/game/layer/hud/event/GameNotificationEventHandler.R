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
# package org.allbinary.game.layer.hud.event

GameNotificationEventHandler.jclass <- JR.newClass("GameNotificationEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(enabled = FALSE), FALSE)
GameNotificationEventHandler.jcell_instance <- NULL
GameNotificationEventHandler.jclinitDone <- FALSE
GameNotificationEventHandler.jclinit <- function() {
    if (!GameNotificationEventHandler.jclinitDone) {
        GameNotificationEventHandler.jclinitDone <<- TRUE
        GameNotificationEventHandler.jcell_instance <<- GameNotificationEventHandler.jnew_0()
    }
    invisible(NULL)
}
GameNotificationEventHandler.jstatic_instance <- function() { GameNotificationEventHandler.jclinit(); GameNotificationEventHandler.jcell_instance }
GameNotificationEventHandler.jsetstatic_instance <- function(jvalue) { GameNotificationEventHandler.jclinit(); GameNotificationEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

GameNotificationEventHandler.jfields <- function(this) {
    this$enabled <- TRUE
    invisible(NULL)
}

GameNotificationEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    GameNotificationEventHandler.jfields(this)
    invisible(this)
}
GameNotificationEventHandler.jnew_0 <- function() { this <- JR.newObject(GameNotificationEventHandler.jclass); GameNotificationEventHandler.jinit_0(this); this }

GameNotificationEventHandler.jvm_removeAllListeners_0 <- function(this) {
        eventListenerInterface <- NullEventListener.jstatic_NULL_EVENT_LISTENER()
        list <- this$eventListenerInterfaceList
        if (JR.send(list, "jm_size_0") > 0) {
            eventListenerInterface <- JR.aget(JR.get(list, "objectArray"), 0)
        }
        JR.sendSuper(GameNotificationEventHandler.jclass, this, "jm_removeAllListeners_0")
        if (!JR.same(eventListenerInterface, NullEventListener.jstatic_NULL_EVENT_LISTENER())) {
            JR.send(this, "jm_addListenerInterface_1", eventListenerInterface)
        }
}
JR.defineMethod(GameNotificationEventHandler.jclass, "jm_removeAllListeners_0", GameNotificationEventHandler.jvm_removeAllListeners_0)

GameNotificationEventHandler.jm_getInstance_0 <- function() {
        return(GameNotificationEventHandler.jstatic_instance())
}

GameNotificationEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        if (!this$enabled) {
            return(invisible(NULL))
        }
        gameNotificationListenerInterface <- eventListenerInterface
        JR.send(gameNotificationListenerInterface, "jm_onGameNotificationEvent_1", eventObject)
}
JR.defineMethod(GameNotificationEventHandler.jclass, "jm_process_2", GameNotificationEventHandler.jvm_process_2)



