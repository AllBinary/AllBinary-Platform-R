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

GameConfigurationPersistanceSingleton.jclass <- JR.newClass("GameConfigurationPersistanceSingleton", function() KeyValuePersistance.jclass, function() list(),
    list(), FALSE)
GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE <- NULL
GameConfigurationPersistanceSingleton.jclinitDone <- FALSE
GameConfigurationPersistanceSingleton.jclinit <- function() {
    if (!GameConfigurationPersistanceSingleton.jclinitDone) {
        GameConfigurationPersistanceSingleton.jclinitDone <<- TRUE
        GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE <<- GameConfigurationPersistanceSingleton.jnew_0()
    }
    invisible(NULL)
}
GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE <- function() { GameConfigurationPersistanceSingleton.jclinit(); GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE }
GameConfigurationPersistanceSingleton.jsetstatic_GAME_PERSISTANCE <- function(jvalue) { GameConfigurationPersistanceSingleton.jclinit(); GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE <<- jvalue; invisible(jvalue) }

GameConfigurationPersistanceSingleton.jfields <- function(this) {
    invisible(NULL)
}

GameConfigurationPersistanceSingleton.jinit_0 <- function(this) {
        KeyValuePersistance.jinit_1(this, JR.get(GamePersistanceStrings.jm_getInstance_0(), "SAVED_GAME_CONFIGURATION_RECORD_ID"))
        GameConfigurationPersistanceSingleton.jfields(this)
    invisible(this)
}
GameConfigurationPersistanceSingleton.jnew_0 <- function() { this <- JR.newObject(GameConfigurationPersistanceSingleton.jclass); GameConfigurationPersistanceSingleton.jinit_0(this); this }

GameConfigurationPersistanceSingleton.jm_getInstance_0 <- function() {
        return(GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE())
}



