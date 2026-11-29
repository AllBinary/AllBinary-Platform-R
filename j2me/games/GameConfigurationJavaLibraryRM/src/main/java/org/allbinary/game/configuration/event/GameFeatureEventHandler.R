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

GameFeatureEventHandler.jclass <- JR.newClass("GameFeatureEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
GameFeatureEventHandler.jcell_gameKeyEventHandler <- NULL
GameFeatureEventHandler.jclinitDone <- FALSE
GameFeatureEventHandler.jclinit <- function() {
    if (!GameFeatureEventHandler.jclinitDone) {
        GameFeatureEventHandler.jclinitDone <<- TRUE
        GameFeatureEventHandler.jcell_gameKeyEventHandler <<- GameFeatureEventHandler.jnew_0()
    }
    invisible(NULL)
}
GameFeatureEventHandler.jstatic_gameKeyEventHandler <- function() { GameFeatureEventHandler.jclinit(); GameFeatureEventHandler.jcell_gameKeyEventHandler }
GameFeatureEventHandler.jsetstatic_gameKeyEventHandler <- function(jvalue) { GameFeatureEventHandler.jclinit(); GameFeatureEventHandler.jcell_gameKeyEventHandler <<- jvalue; invisible(jvalue) }

GameFeatureEventHandler.jfields <- function(this) {
    invisible(NULL)
}

GameFeatureEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    GameFeatureEventHandler.jfields(this)
    invisible(this)
}
GameFeatureEventHandler.jnew_0 <- function() { this <- JR.newObject(GameFeatureEventHandler.jclass); GameFeatureEventHandler.jinit_0(this); this }

GameFeatureEventHandler.jm_getInstance_0 <- function() {
        return(GameFeatureEventHandler.jstatic_gameKeyEventHandler())
}

GameFeatureEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        gameFeatureListenerInterface <- (eventListenerInterface)
        JR.send(gameFeatureListenerInterface, "jm_onGameFeatureChange_1", eventObject)
}
JR.defineMethod(GameFeatureEventHandler.jclass, "jm_process_2", GameFeatureEventHandler.jvm_process_2)



