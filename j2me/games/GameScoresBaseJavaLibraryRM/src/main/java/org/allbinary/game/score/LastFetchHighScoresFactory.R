# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

LastFetchHighScoresFactory.jclass <- JR.newClass("LastFetchHighScoresFactory", function() JObject.jclass, function() list(),
    list(highScoresArray = NULL), FALSE)
LastFetchHighScoresFactory.jcell_instance <- NULL
LastFetchHighScoresFactory.jclinitDone <- FALSE
LastFetchHighScoresFactory.jclinit <- function() {
    if (!LastFetchHighScoresFactory.jclinitDone) {
        LastFetchHighScoresFactory.jclinitDone <<- TRUE
        LastFetchHighScoresFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
LastFetchHighScoresFactory.jstatic_instance <- function() { LastFetchHighScoresFactory.jclinit(); LastFetchHighScoresFactory.jcell_instance }
LastFetchHighScoresFactory.jsetstatic_instance <- function(jvalue) { LastFetchHighScoresFactory.jclinit(); LastFetchHighScoresFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LastFetchHighScoresFactory.jfields <- function(this) {
    this$highScoresArray <- JR.get(NoHighScoresFactory.jm_getInstance_0(), "NO_HIGH_SCORES")
    invisible(NULL)
}
LastFetchHighScoresFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LastFetchHighScoresFactory.jfields(this)
    invisible(this)
}
LastFetchHighScoresFactory.jnew_0 <- function() { this <- JR.newObject(LastFetchHighScoresFactory.jclass); LastFetchHighScoresFactory.jinit_0(this); this }

LastFetchHighScoresFactory.jm_getInstance_0 <- function() {
        if (JR.same(LastFetchHighScoresFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            LastFetchHighScoresFactory.jsetstatic_instance(LastFetchHighScoresFactory.jnew_0())
        }
        return(LastFetchHighScoresFactory.jstatic_instance())
}



