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

NoHighScoresFactory.jclass <- JR.newClass("NoHighScoresFactory", function() HighScoresBase.jclass, function() list(),
    list(logUtil = NULL, NO_HIGH_SCORES = NULL), FALSE)
NoHighScoresFactory.jcell_instance <- NULL
NoHighScoresFactory.jclinitDone <- FALSE
NoHighScoresFactory.jclinit <- function() {
    if (!NoHighScoresFactory.jclinitDone) {
        NoHighScoresFactory.jclinitDone <<- TRUE
        NoHighScoresFactory.jcell_instance <<- NoHighScoresFactory.jnew_0()
    }
    invisible(NULL)
}
NoHighScoresFactory.jstatic_instance <- function() { NoHighScoresFactory.jclinit(); NoHighScoresFactory.jcell_instance }
NoHighScoresFactory.jsetstatic_instance <- function(jvalue) { NoHighScoresFactory.jclinit(); NoHighScoresFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NoHighScoresFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$NO_HIGH_SCORES <- JR.newArray(NULL, 0)
    invisible(NULL)
}

NoHighScoresFactory.jinit_0 <- function(this) {
    HighScoresBase.jinit_0(this)
    NoHighScoresFactory.jfields(this)
    invisible(this)
}
NoHighScoresFactory.jnew_0 <- function() { this <- JR.newObject(NoHighScoresFactory.jclass); NoHighScoresFactory.jinit_0(this); this }

NoHighScoresFactory.jm_getInstance_0 <- function() {
        return(NoHighScoresFactory.jstatic_instance())
}

NoHighScoresFactory.jvm_fetchHighScores_2 <- function(this, gameInfo, highScoresResultsListener) {
        JR.send(this$logUtil, "jm_putF_3", "Getting No HighScores", this, "fetchHighScores")
        JR.send(highScoresResultsListener, "jm_setHighScoresArray_1", this$NO_HIGH_SCORES)
}
JR.defineMethod(NoHighScoresFactory.jclass, "jm_fetchHighScores_2", NoHighScoresFactory.jvm_fetchHighScores_2)

NoHighScoresFactory.jvm_createHighScoresHelper_0 <- function(this) {
        return(HighScoresHelperBase.jnew_0())
}
JR.defineMethod(NoHighScoresFactory.jclass, "jm_createHighScoresHelper_0", NoHighScoresFactory.jvm_createHighScoresHelper_0)



