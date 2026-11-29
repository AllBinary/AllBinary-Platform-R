# Generated Code Do Not Modify
# package org.allbinary.game.score

BasicHighScoresFactory.jclass <- JR.newClass("BasicHighScoresFactory", function() HighScoresBase.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, highScoresArray = NULL, TOP = NULL, SCORES = NULL, PERSONAL_HIGH_SCORES = NULL, FETCH = NULL), FALSE)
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
    this$highScoresArray <- JR.newArray(NULL, 1)
    this$TOP <- "Top"
    this$SCORES <- "Scores"
    this$PERSONAL_HIGH_SCORES <- "Personal Top Scores"
    this$FETCH <- "fetchHighScores"
    invisible(NULL)
}

BasicHighScoresFactory.jinit_2 <- function(this, abeClientInformation, softwareInformation) {
    HighScoresBase.jinit_0(this)
    BasicHighScoresFactory.jfields(this)
        this$abeClientInformation <- abeClientInformation
    invisible(this)
}
BasicHighScoresFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicHighScoresFactory.jclass); BasicHighScoresFactory.jinit_2(this, jp1, jp2); this }

BasicHighScoresFactory.jvm_fetchHighScores_2 <- function(this, gameInfo, highScoresResultsListener) {
        JR.send(this$logUtil, "jm_putF_3", "Getting Local HighScores", this, this$FETCH)
        JR.send(this, "jm_fetchHighScoresPreload_3", gameInfo, highScoresResultsListener, TRUE)
}
JR.defineMethod(BasicHighScoresFactory.jclass, "jm_fetchHighScores_2", BasicHighScoresFactory.jvm_fetchHighScores_2)

BasicHighScoresFactory.jvm_fetchHighScoresPreload_3 <- function(this, gameInfo, highScoresResultsListener, preload) {
        jcaught1 <- tryCatch({
            JR.aset(this$highScoresArray, 0, RecordStoreHighScores.jm_getInstance_6(this$abeClientInformation, gameInfo, this$TOP, this$PERSONAL_HIGH_SCORES, this$SCORES, ScoreComparator.jnew_1(TRUE)))
            JR.send(highScoresResultsListener, "jm_setHighScoresArray_1", this$highScoresArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$FETCH, e)
            } else JR.throw(jcaught1)
        }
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



