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
# package org.allbinary.game.score

RemoteErrorHighScoresSingletonFactory.jclass <- JR.newClass("RemoteErrorHighScoresSingletonFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RemoteErrorHighScoresSingletonFactory.jcell_SINGLETON <- NULL
RemoteErrorHighScoresSingletonFactory.jclinitDone <- FALSE
RemoteErrorHighScoresSingletonFactory.jclinit <- function() {
    if (!RemoteErrorHighScoresSingletonFactory.jclinitDone) {
        RemoteErrorHighScoresSingletonFactory.jclinitDone <<- TRUE
        RemoteErrorHighScoresSingletonFactory.jcell_SINGLETON <<- HighScores.jnew_3(JR.get(CommonStrings.jm_getInstance_0(), "LOADING"), "Remote High Scores Did Not Load", JR.get(CommonStrings.jm_getInstance_0(), "PERIODS"))
    }
    invisible(NULL)
}
RemoteErrorHighScoresSingletonFactory.jstatic_SINGLETON <- function() { RemoteErrorHighScoresSingletonFactory.jclinit(); RemoteErrorHighScoresSingletonFactory.jcell_SINGLETON }
RemoteErrorHighScoresSingletonFactory.jsetstatic_SINGLETON <- function(jvalue) { RemoteErrorHighScoresSingletonFactory.jclinit(); RemoteErrorHighScoresSingletonFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RemoteErrorHighScoresSingletonFactory.jfields <- function(this) {
    invisible(NULL)
}
RemoteErrorHighScoresSingletonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RemoteErrorHighScoresSingletonFactory.jfields(this)
    invisible(this)
}
RemoteErrorHighScoresSingletonFactory.jnew_0 <- function() { this <- JR.newObject(RemoteErrorHighScoresSingletonFactory.jclass); RemoteErrorHighScoresSingletonFactory.jinit_0(this); this }

RemoteErrorHighScoresSingletonFactory.jm_getInstance_0 <- function() {
        return(RemoteErrorHighScoresSingletonFactory.jstatic_SINGLETON())
}



