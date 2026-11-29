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
# package org.allbinary.game.score.remote

RemoteHighScoresData.jclass <- JR.newClass("RemoteHighScoresData", function() JObject.jclass, function() list(),
    list(HIGH_SCORES = NULL, CUSTOMER_USER_NAME = NULL, DISPLAY_NAME = NULL, SCORE = NULL, GAME_INFO = NULL, GAME_CONFIGURATION = NULL), FALSE)
RemoteHighScoresData.jcell_SINGLETON <- NULL
RemoteHighScoresData.jclinitDone <- FALSE
RemoteHighScoresData.jclinit <- function() {
    if (!RemoteHighScoresData.jclinitDone) {
        RemoteHighScoresData.jclinitDone <<- TRUE
        RemoteHighScoresData.jcell_SINGLETON <<- RemoteHighScoresData.jnew_0()
    }
    invisible(NULL)
}
RemoteHighScoresData.jstatic_SINGLETON <- function() { RemoteHighScoresData.jclinit(); RemoteHighScoresData.jcell_SINGLETON }
RemoteHighScoresData.jsetstatic_SINGLETON <- function(jvalue) { RemoteHighScoresData.jclinit(); RemoteHighScoresData.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RemoteHighScoresData.jfields <- function(this) {
    this$HIGH_SCORES <- "HIGH_SCORES"
    this$CUSTOMER_USER_NAME <- "CUSTOMER_USER_NAME"
    this$DISPLAY_NAME <- "DISPLAY_NAME"
    this$SCORE <- "SCORE"
    this$GAME_INFO <- "GAME_INFO"
    this$GAME_CONFIGURATION <- "GAME_CONFIGURATION"
    invisible(NULL)
}
RemoteHighScoresData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RemoteHighScoresData.jfields(this)
    invisible(this)
}
RemoteHighScoresData.jnew_0 <- function() { this <- JR.newObject(RemoteHighScoresData.jclass); RemoteHighScoresData.jinit_0(this); this }

RemoteHighScoresData.jm_getInstance_0 <- function() {
        return(RemoteHighScoresData.jstatic_SINGLETON())
}



