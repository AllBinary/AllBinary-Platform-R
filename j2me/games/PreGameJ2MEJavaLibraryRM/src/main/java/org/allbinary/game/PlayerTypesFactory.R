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
# package org.allbinary.game

PlayerTypesFactory.jclass <- JR.newClass("PlayerTypesFactory", function() JObject.jclass, function() list(),
    list(PLAYER_TYPE_ONE = NULL, PLAYER_TYPE_TWO = NULL, PLAYER_TYPE_THREE = NULL), FALSE)
PlayerTypesFactory.jcell_SINGLETON <- NULL
PlayerTypesFactory.jclinitDone <- FALSE
PlayerTypesFactory.jclinit <- function() {
    if (!PlayerTypesFactory.jclinitDone) {
        PlayerTypesFactory.jclinitDone <<- TRUE
        PlayerTypesFactory.jcell_SINGLETON <<- PlayerTypesFactory.jnew_0()
    }
    invisible(NULL)
}
PlayerTypesFactory.jstatic_SINGLETON <- function() { PlayerTypesFactory.jclinit(); PlayerTypesFactory.jcell_SINGLETON }
PlayerTypesFactory.jsetstatic_SINGLETON <- function(jvalue) { PlayerTypesFactory.jclinit(); PlayerTypesFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PlayerTypesFactory.jfields <- function(this) {
    this$PLAYER_TYPE_ONE <- PlayerType.jnew_2("Player Type One", 0)
    this$PLAYER_TYPE_TWO <- PlayerType.jnew_2("Player Type Two", 1)
    this$PLAYER_TYPE_THREE <- PlayerType.jnew_2("Player Type Three", 2)
    invisible(NULL)
}
PlayerTypesFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlayerTypesFactory.jfields(this)
    invisible(this)
}
PlayerTypesFactory.jnew_0 <- function() { this <- JR.newObject(PlayerTypesFactory.jclass); PlayerTypesFactory.jinit_0(this); this }

PlayerTypesFactory.jm_getInstance_0 <- function() {
        return(PlayerTypesFactory.jstatic_SINGLETON())
}



