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
# package org.allbinary.game.score.displayable

HighScoreRunnable.jclass <- JR.newClass("HighScoreRunnable", function() ARunnable.jclass, function() list(),
    list(highScoresCanvas = NULL), FALSE)
HighScoreRunnable.jclinitDone <- FALSE
HighScoreRunnable.jclinit <- function() {
    if (!HighScoreRunnable.jclinitDone) {
        HighScoreRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoreRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HighScoreRunnable.jinit_1 <- function(this, highScoresCanvas) {
    ARunnable.jinit_0(this)
    HighScoreRunnable.jfields(this)
        this$highScoresCanvas <- highScoresCanvas
    invisible(this)
}
HighScoreRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(HighScoreRunnable.jclass); HighScoreRunnable.jinit_1(this, jp1); this }

HighScoreRunnable.jvm_run_0 <- function(this) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        logUtil <- LogUtil.jm_getInstance_0()
        highScoresCanvas <- this$highScoresCanvas
        jcaught1 <- tryCatch({
            isHTML <- J2MEUtil.jm_isHTML_0()
            if (!isHTML) {
                while (!JR.get(highScoresCanvas, "hasPainted")) {
                    invisible(NULL)
                }
                JR.set(highScoresCanvas, "hasPainted", FALSE)
            }
            stringMaker <- StringMaker.jnew_0()
            systemWrapper <- ABSystemWrapper.jm_getInstance_0()
            currentTimeMillis <- JR.send(systemWrapper, "jm_currentTimeMillis_0")
            JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", "HighScoresCanvas - Request repaint to be sure: "), "jm_appendlong_1", currentTimeMillis)), this, JR.get(commonStrings, "RUN"))
            JR.send(JR.get(highScoresCanvas, "repaintBehavior"), "jm_onChangeRepaint_1", highScoresCanvas)
            if (!isHTML) {
                while (!JR.get(highScoresCanvas, "hasPainted")) {
                    invisible(NULL)
                }
            }
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", "HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: "), "jm_appendlong_1", currentTimeMillis)), this, JR.get(commonStrings, "RUN"))
            JR.send(highScoresCanvas, "jm_executeUpdate_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HighScoreRunnable.jclass, "jm_run_0", HighScoreRunnable.jvm_run_0)



