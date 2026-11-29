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
# package org.allbinary.game.configuration.persistance

GamePersistanceSingleton.jclass <- JR.newClass("GamePersistanceSingleton", function() KeyValuePersistance.jclass, function() list(),
    list(), FALSE)
GamePersistanceSingleton.jcell_GAME_PERSISTANCE <- NULL
GamePersistanceSingleton.jclinitDone <- FALSE
GamePersistanceSingleton.jclinit <- function() {
    if (!GamePersistanceSingleton.jclinitDone) {
        GamePersistanceSingleton.jclinitDone <<- TRUE
        GamePersistanceSingleton.jcell_GAME_PERSISTANCE <<- GamePersistanceSingleton.jnew_0()
    }
    invisible(NULL)
}
GamePersistanceSingleton.jstatic_GAME_PERSISTANCE <- function() { GamePersistanceSingleton.jclinit(); GamePersistanceSingleton.jcell_GAME_PERSISTANCE }
GamePersistanceSingleton.jsetstatic_GAME_PERSISTANCE <- function(jvalue) { GamePersistanceSingleton.jclinit(); GamePersistanceSingleton.jcell_GAME_PERSISTANCE <<- jvalue; invisible(jvalue) }

GamePersistanceSingleton.jfields <- function(this) {
    invisible(NULL)
}

GamePersistanceSingleton.jinit_0 <- function(this) {
        KeyValuePersistance.jinit_1(this, JR.get(GamePersistanceStrings.jm_getInstance_0(), "SAVED_GAME_RECORD_ID"))
        GamePersistanceSingleton.jfields(this)
    invisible(this)
}
GamePersistanceSingleton.jnew_0 <- function() { this <- JR.newObject(GamePersistanceSingleton.jclass); GamePersistanceSingleton.jinit_0(this); this }

GamePersistanceSingleton.jm_getInstance_0 <- function() {
        return(GamePersistanceSingleton.jstatic_GAME_PERSISTANCE())
}



