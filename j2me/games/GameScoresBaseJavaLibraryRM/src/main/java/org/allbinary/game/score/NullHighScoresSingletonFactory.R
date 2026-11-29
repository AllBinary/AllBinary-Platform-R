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

NullHighScoresSingletonFactory.jclass <- JR.newClass("NullHighScoresSingletonFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
NullHighScoresSingletonFactory.jcell_SINGLETON <- NULL
NullHighScoresSingletonFactory.jclinitDone <- FALSE
NullHighScoresSingletonFactory.jclinit <- function() {
    if (!NullHighScoresSingletonFactory.jclinitDone) {
        NullHighScoresSingletonFactory.jclinitDone <<- TRUE
        NullHighScoresSingletonFactory.jcell_SINGLETON <<- HighScores.jnew_3(JR.get(CommonStrings.jm_getInstance_0(), "LOADING"), "High Scores Not Loaded", JR.get(CommonStrings.jm_getInstance_0(), "PERIODS"))
    }
    invisible(NULL)
}
NullHighScoresSingletonFactory.jstatic_SINGLETON <- function() { NullHighScoresSingletonFactory.jclinit(); NullHighScoresSingletonFactory.jcell_SINGLETON }
NullHighScoresSingletonFactory.jsetstatic_SINGLETON <- function(jvalue) { NullHighScoresSingletonFactory.jclinit(); NullHighScoresSingletonFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullHighScoresSingletonFactory.jfields <- function(this) {
    invisible(NULL)
}
NullHighScoresSingletonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullHighScoresSingletonFactory.jfields(this)
    invisible(this)
}
NullHighScoresSingletonFactory.jnew_0 <- function() { this <- JR.newObject(NullHighScoresSingletonFactory.jclass); NullHighScoresSingletonFactory.jinit_0(this); this }

NullHighScoresSingletonFactory.jm_getInstance_0 <- function() {
        return(NullHighScoresSingletonFactory.jstatic_SINGLETON())
}



