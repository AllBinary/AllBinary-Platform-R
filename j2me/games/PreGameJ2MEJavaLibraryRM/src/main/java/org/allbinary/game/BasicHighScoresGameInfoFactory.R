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

BasicHighScoresGameInfoFactory.jclass <- JR.newClass("BasicHighScoresGameInfoFactory", function() JObject.jclass, function() list(),
    list(MULTI_PLAYER_SERVER = NULL, SINGLE_PLAYER_SERVER = NULL), FALSE)
BasicHighScoresGameInfoFactory.jcell_SINGLETON <- NULL
BasicHighScoresGameInfoFactory.jclinitDone <- FALSE
BasicHighScoresGameInfoFactory.jclinit <- function() {
    if (!BasicHighScoresGameInfoFactory.jclinitDone) {
        BasicHighScoresGameInfoFactory.jclinitDone <<- TRUE
        BasicHighScoresGameInfoFactory.jcell_SINGLETON <<- BasicHighScoresGameInfoFactory.jnew_0()
    }
    invisible(NULL)
}
BasicHighScoresGameInfoFactory.jstatic_SINGLETON <- function() { BasicHighScoresGameInfoFactory.jclinit(); BasicHighScoresGameInfoFactory.jcell_SINGLETON }
BasicHighScoresGameInfoFactory.jsetstatic_SINGLETON <- function(jvalue) { BasicHighScoresGameInfoFactory.jclinit(); BasicHighScoresGameInfoFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

BasicHighScoresGameInfoFactory.jfields <- function(this) {
    this$MULTI_PLAYER_SERVER <- GameInfo.jnew_5(JR.get(GameTypeFactory.jm_getInstance_0(), "MULTI_PLAYER"), GameMode.jstatic_SERVER(), JR.get(PlayerTypesFactory.jm_getInstance_0(), "PLAYER_TYPE_ONE"), 0, 0)
    this$SINGLE_PLAYER_SERVER <- GameInfo.jnew_5(JR.get(GameTypeFactory.jm_getInstance_0(), "SINGLE_PLAYER"), GameMode.jstatic_SERVER(), JR.get(PlayerTypesFactory.jm_getInstance_0(), "PLAYER_TYPE_ONE"), 0, 0)
    invisible(NULL)
}
BasicHighScoresGameInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicHighScoresGameInfoFactory.jfields(this)
    invisible(this)
}
BasicHighScoresGameInfoFactory.jnew_0 <- function() { this <- JR.newObject(BasicHighScoresGameInfoFactory.jclass); BasicHighScoresGameInfoFactory.jinit_0(this); this }

BasicHighScoresGameInfoFactory.jm_getInstance_0 <- function() {
        return(BasicHighScoresGameInfoFactory.jstatic_SINGLETON())
}



