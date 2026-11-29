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

RemoteHighScoresProcessorFactory.jclass <- JR.newClass("RemoteHighScoresProcessorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RemoteHighScoresProcessorFactory.jcell_SINGLETON <- NULL
RemoteHighScoresProcessorFactory.jclinitDone <- FALSE
RemoteHighScoresProcessorFactory.jclinit <- function() {
    if (!RemoteHighScoresProcessorFactory.jclinitDone) {
        RemoteHighScoresProcessorFactory.jclinitDone <<- TRUE
        RemoteHighScoresProcessorFactory.jcell_SINGLETON <<- RemoteHighScoresProcessor.jnew_0()
    }
    invisible(NULL)
}
RemoteHighScoresProcessorFactory.jstatic_SINGLETON <- function() { RemoteHighScoresProcessorFactory.jclinit(); RemoteHighScoresProcessorFactory.jcell_SINGLETON }
RemoteHighScoresProcessorFactory.jsetstatic_SINGLETON <- function(jvalue) { RemoteHighScoresProcessorFactory.jclinit(); RemoteHighScoresProcessorFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RemoteHighScoresProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
RemoteHighScoresProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RemoteHighScoresProcessorFactory.jfields(this)
    invisible(this)
}
RemoteHighScoresProcessorFactory.jnew_0 <- function() { this <- JR.newObject(RemoteHighScoresProcessorFactory.jclass); RemoteHighScoresProcessorFactory.jinit_0(this); this }

RemoteHighScoresProcessorFactory.jm_getInstance_0 <- function() {
        return(RemoteHighScoresProcessorFactory.jstatic_SINGLETON())
}



