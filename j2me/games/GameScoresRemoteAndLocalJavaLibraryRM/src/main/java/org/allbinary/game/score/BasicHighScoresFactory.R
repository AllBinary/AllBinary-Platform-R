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

BasicHighScoresFactory.jclass <- JR.newClass("BasicHighScoresFactory", function() HighScoresBase.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, softwareInformation = NULL, highScoresArray = NULL, TOP = NULL, SCORES = NULL, PERSONAL_HIGH_SCORES = NULL, WORLD_TOP_SCORES = NULL, FETCH = NULL), FALSE)
BasicHighScoresFactory.jclinitDone <- FALSE
BasicHighScoresFactory.jclinit <- function() {
    if (!BasicHighScoresFactory.jclinitDone) {
        BasicHighScoresFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicHighScoresFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$highScoresArray <- JR.newArray(NULL, 2)
    this$TOP <- "Top"
    this$SCORES <- "Scores"
    this$PERSONAL_HIGH_SCORES <- "Personal Top Scores"
    this$WORLD_TOP_SCORES <- "World Top Scores"
    this$FETCH <- "fetchHighScores"
    invisible(NULL)
}

BasicHighScoresFactory.jinit_2 <- function(this, abeClientInformation, softwareInformation) {
    HighScoresBase.jinit_0(this)
    BasicHighScoresFactory.jfields(this)
        this$abeClientInformation <- abeClientInformation
        this$softwareInformation <- softwareInformation
    invisible(this)
}
BasicHighScoresFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicHighScoresFactory.jclass); BasicHighScoresFactory.jinit_2(this, jp1, jp2); this }

BasicHighScoresFactory.jvm_fetchHighScores_2 <- function(this, gameInfo, highScoresResultsListener) {
        JR.send(this$logUtil, "jm_putF_3", "Getting Remote/Local HighScores", this, this$FETCH)
        JR.send(this, "jm_fetchHighScoresPreload_3", gameInfo, highScoresResultsListener, TRUE)
}
JR.defineMethod(BasicHighScoresFactory.jclass, "jm_fetchHighScores_2", BasicHighScoresFactory.jvm_fetchHighScores_2)

BasicHighScoresFactory.jvm_fetchHighScoresPreload_3 <- function(this, gameInfo, highScoresResultsListener, preload) {
        JR.send(SecondaryThreadPool.jm_getInstance_0(), "jm_runTask_1", local({
            jaclass <- JR.newClass("BasicHighScoresFactory$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    JR.send(logUtil, "jm_putF_3", JR.get(JR.get(this$.jouter, "commonStrings"), "START"), this, JR.get(this, "FETCH"))
                    JR.aset(JR.get(this, "highScoresArray"), 0, RecordStoreHighScores.jm_getInstance_6(JR.get(this, "abeClientInformation"), gameInfo, JR.get(this, "TOP"), JR.get(this, "PERSONAL_HIGH_SCORES"), JR.get(this, "SCORES"), ScoreComparator.jnew_1(TRUE)))
                    gameType <- JR.send(gameInfo, "jm_getGameType_0")
                    gameTypeFactory <- GameTypeFactory.jm_getInstance_0()
                    gameInfo2 <- gameInfo
                    if (JR.same(gameType, JR.get(gameTypeFactory, "SINGLE_PLAYER")) || JR.same(gameType, JR.get(gameTypeFactory, "BOT"))) {
                        gameInfo2 <- JR.get(BasicHighScoresGameInfoFactory.jm_getInstance_0(), "SINGLE_PLAYER_SERVER")
                    } else if (JR.same(gameType, JR.get(gameTypeFactory, "MULTI_PLAYER"))) {
                        gameInfo2 <- JR.get(BasicHighScoresGameInfoFactory.jm_getInstance_0(), "MULTI_PLAYER_SERVER")
                    }
                    JR.aset(JR.get(this, "highScoresArray"), 1, RemoteHighScores.jm_getInstancePreload_7(JR.get(this, "abeClientInformation"), JR.get(this, "softwareInformation"), gameInfo2, JR.get(this, "WORLD_TOP_SCORES"), JR.get(this, "SCORES"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"), preload))
                    JR.send(logUtil, "jm_putF_3", JR.get(JR.get(this$.jouter, "commonStrings"), "END"), this, JR.get(this, "FETCH"))
                    JR.set(LastFetchHighScoresFactory.jm_getInstance_0(), "highScoresArray", JR.get(this, "highScoresArray"))
                    JR.send(highScoresResultsListener, "jm_setHighScoresArray_1", JR.get(this, "highScoresArray"))
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    JR.send(logUtil, "jm_put_4", JR.get(JR.get(this, "commonStrings"), "EXCEPTION"), this, JR.get(this, "FETCH"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ARunnable.jinit_0(jself)
            jself
        }))
}
JR.defineMethod(BasicHighScoresFactory.jclass, "jm_fetchHighScoresPreload_3", BasicHighScoresFactory.jvm_fetchHighScoresPreload_3)

BasicHighScoresFactory.jvm_createHighScoresHelper_0 <- function(this) {
        return(HighScoresHelper2.jnew_0())
}
JR.defineMethod(BasicHighScoresFactory.jclass, "jm_createHighScoresHelper_0", BasicHighScoresFactory.jvm_createHighScoresHelper_0)

BasicHighScoresFactory.jm_loaded_1 <- function(index2) {
        if (index2 >= 0) {
            return(TRUE)
        }
        return(FALSE)
}



