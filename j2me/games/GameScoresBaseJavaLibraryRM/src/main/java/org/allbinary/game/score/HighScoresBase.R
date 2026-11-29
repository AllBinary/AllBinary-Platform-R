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

HighScoresBase.jclass <- JR.newClass("HighScoresBase", function() JObject.jclass, function() list(HighScoresFactoryInterface.jclass),
    list(commonStrings = NULL), FALSE)
HighScoresBase.jclinitDone <- FALSE
HighScoresBase.jclinit <- function() {
    if (!HighScoresBase.jclinitDone) {
        HighScoresBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresBase.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

HighScoresBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HighScoresBase.jfields(this)
    invisible(this)
}
HighScoresBase.jnew_0 <- function() { this <- JR.newObject(HighScoresBase.jclass); HighScoresBase.jinit_0(this); this }

HighScoresBase.jvm_fetchHighScores_2 <- function(this, gameInfo, highScoresResultsListener) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(HighScoresBase.jclass, "jm_fetchHighScores_2", HighScoresBase.jvm_fetchHighScores_2)

HighScoresBase.jvm_fetchHighScoresPreload_3 <- function(this, gameInfo, highScoresResultsListener, preload) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(HighScoresBase.jclass, "jm_fetchHighScoresPreload_3", HighScoresBase.jvm_fetchHighScoresPreload_3)

HighScoresBase.jvm_createHighScoresHelper_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(HighScoresBase.jclass, "jm_createHighScoresHelper_0", HighScoresBase.jvm_createHighScoresHelper_0)



