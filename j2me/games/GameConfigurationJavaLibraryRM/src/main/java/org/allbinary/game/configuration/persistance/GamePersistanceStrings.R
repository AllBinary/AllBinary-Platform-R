# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

GamePersistanceStrings.jclass <- JR.newClass("GamePersistanceStrings", function() JObject.jclass, function() list(),
    list(SAVED_GAME_RECORD_ID = NULL, SAVED_GAME_CONFIGURATION_RECORD_ID = NULL, DEFAULT_INPUT_MAPPING_RECORD_ID = NULL, SAVED_INPUT_CONFIGURATION_RECORD_ID = NULL), FALSE)
GamePersistanceStrings.jcell_instance <- NULL
GamePersistanceStrings.jclinitDone <- FALSE
GamePersistanceStrings.jclinit <- function() {
    if (!GamePersistanceStrings.jclinitDone) {
        GamePersistanceStrings.jclinitDone <<- TRUE
        GamePersistanceStrings.jcell_instance <<- GamePersistanceStrings.jnew_0()
    }
    invisible(NULL)
}
GamePersistanceStrings.jstatic_instance <- function() { GamePersistanceStrings.jclinit(); GamePersistanceStrings.jcell_instance }
GamePersistanceStrings.jsetstatic_instance <- function(jvalue) { GamePersistanceStrings.jclinit(); GamePersistanceStrings.jcell_instance <<- jvalue; invisible(jvalue) }

GamePersistanceStrings.jfields <- function(this) {
    this$SAVED_GAME_RECORD_ID <- "_SG"
    this$SAVED_GAME_CONFIGURATION_RECORD_ID <- "_SGC"
    this$DEFAULT_INPUT_MAPPING_RECORD_ID <- "_DIM"
    this$SAVED_INPUT_CONFIGURATION_RECORD_ID <- "_SIC"
    invisible(NULL)
}
GamePersistanceStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GamePersistanceStrings.jfields(this)
    invisible(this)
}
GamePersistanceStrings.jnew_0 <- function() { this <- JR.newObject(GamePersistanceStrings.jclass); GamePersistanceStrings.jinit_0(this); this }

GamePersistanceStrings.jm_getInstance_0 <- function() {
        return(GamePersistanceStrings.jstatic_instance())
}



