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

RemoteHighScoresSubmissionProcessorFactory.jclass <- JR.newClass("RemoteHighScoresSubmissionProcessorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON <- NULL
RemoteHighScoresSubmissionProcessorFactory.jclinitDone <- FALSE
RemoteHighScoresSubmissionProcessorFactory.jclinit <- function() {
    if (!RemoteHighScoresSubmissionProcessorFactory.jclinitDone) {
        RemoteHighScoresSubmissionProcessorFactory.jclinitDone <<- TRUE
        RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON <<- RemoteHighScoresSubmissionProcessor.jnew_0()
    }
    invisible(NULL)
}
RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON <- function() { RemoteHighScoresSubmissionProcessorFactory.jclinit(); RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON }
RemoteHighScoresSubmissionProcessorFactory.jsetstatic_SINGLETON <- function(jvalue) { RemoteHighScoresSubmissionProcessorFactory.jclinit(); RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RemoteHighScoresSubmissionProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
RemoteHighScoresSubmissionProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RemoteHighScoresSubmissionProcessorFactory.jfields(this)
    invisible(this)
}
RemoteHighScoresSubmissionProcessorFactory.jnew_0 <- function() { this <- JR.newObject(RemoteHighScoresSubmissionProcessorFactory.jclass); RemoteHighScoresSubmissionProcessorFactory.jinit_0(this); this }

RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0 <- function() {
        return(RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON())
}



