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
# package org.allbinary.game.configuration.event

GameInitializedEventHandler.jclass <- JR.newClass("GameInitializedEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
GameInitializedEventHandler.jcell_gameKeyEventHandler <- NULL
GameInitializedEventHandler.jclinitDone <- FALSE
GameInitializedEventHandler.jclinit <- function() {
    if (!GameInitializedEventHandler.jclinitDone) {
        GameInitializedEventHandler.jclinitDone <<- TRUE
        GameInitializedEventHandler.jcell_gameKeyEventHandler <<- GameInitializedEventHandler.jnew_0()
    }
    invisible(NULL)
}
GameInitializedEventHandler.jstatic_gameKeyEventHandler <- function() { GameInitializedEventHandler.jclinit(); GameInitializedEventHandler.jcell_gameKeyEventHandler }
GameInitializedEventHandler.jsetstatic_gameKeyEventHandler <- function(jvalue) { GameInitializedEventHandler.jclinit(); GameInitializedEventHandler.jcell_gameKeyEventHandler <<- jvalue; invisible(jvalue) }

GameInitializedEventHandler.jfields <- function(this) {
    invisible(NULL)
}

GameInitializedEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    GameInitializedEventHandler.jfields(this)
    invisible(this)
}
GameInitializedEventHandler.jnew_0 <- function() { this <- JR.newObject(GameInitializedEventHandler.jclass); GameInitializedEventHandler.jinit_0(this); this }

GameInitializedEventHandler.jm_getInstance_0 <- function() {
        return(GameInitializedEventHandler.jstatic_gameKeyEventHandler())
}

GameInitializedEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        gameInitializedListenerInterface <- (eventListenerInterface)
        JR.send(gameInitializedListenerInterface, "jm_onGameInitialized_1", eventObject)
}
JR.defineMethod(GameInitializedEventHandler.jclass, "jm_process_2", GameInitializedEventHandler.jvm_process_2)



