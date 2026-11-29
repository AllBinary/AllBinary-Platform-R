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
# package org.allbinary.game.displayable

GameLevelDisplayChangeEventListenersFactory.jclass <- JR.newClass("GameLevelDisplayChangeEventListenersFactory", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
GameLevelDisplayChangeEventListenersFactory.jcell_instance <- NULL
GameLevelDisplayChangeEventListenersFactory.jclinitDone <- FALSE
GameLevelDisplayChangeEventListenersFactory.jclinit <- function() {
    if (!GameLevelDisplayChangeEventListenersFactory.jclinitDone) {
        GameLevelDisplayChangeEventListenersFactory.jclinitDone <<- TRUE
        GameLevelDisplayChangeEventListenersFactory.jcell_instance <<- GameLevelDisplayChangeEventListenersFactory.jnew_0()
    }
    invisible(NULL)
}
GameLevelDisplayChangeEventListenersFactory.jstatic_instance <- function() { GameLevelDisplayChangeEventListenersFactory.jclinit(); GameLevelDisplayChangeEventListenersFactory.jcell_instance }
GameLevelDisplayChangeEventListenersFactory.jsetstatic_instance <- function(jvalue) { GameLevelDisplayChangeEventListenersFactory.jclinit(); GameLevelDisplayChangeEventListenersFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameLevelDisplayChangeEventListenersFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
GameLevelDisplayChangeEventListenersFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameLevelDisplayChangeEventListenersFactory.jfields(this)
    invisible(this)
}
GameLevelDisplayChangeEventListenersFactory.jnew_0 <- function() { this <- JR.newObject(GameLevelDisplayChangeEventListenersFactory.jclass); GameLevelDisplayChangeEventListenersFactory.jinit_0(this); this }

GameLevelDisplayChangeEventListenersFactory.jm_getInstance_0 <- function() {
        return(GameLevelDisplayChangeEventListenersFactory.jstatic_instance())
}

GameLevelDisplayChangeEventListenersFactory.jvm_add_1 <- function(this, displayChangeEventListener) {
        JR.send(this$list, "jm_add_1", displayChangeEventListener)
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", displayChangeEventListener)
}
JR.defineMethod(GameLevelDisplayChangeEventListenersFactory.jclass, "jm_add_1", GameLevelDisplayChangeEventListenersFactory.jvm_add_1)

GameLevelDisplayChangeEventListenersFactory.jvm_clear_0 <- function(this) {
        displayChangeEventHandler <- DisplayChangeEventHandler.jm_getInstance_0()
        displayChangeEventListener <- NULL
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            displayChangeEventListener <- JR.aget(JR.get(this$list, "objectArray"), index)
            JR.send(displayChangeEventHandler, "jm_removeListener_1", displayChangeEventListener)
            }
        }
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(GameLevelDisplayChangeEventListenersFactory.jclass, "jm_clear_0", GameLevelDisplayChangeEventListenersFactory.jvm_clear_0)



