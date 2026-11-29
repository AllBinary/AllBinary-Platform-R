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
# package org.allbinary.game.displayable.canvas

SaveHighScoreRunnable.jclass <- JR.newClass("SaveHighScoreRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(progressCanvas = NULL, isLast = FALSE, textBox = NULL), FALSE)
SaveHighScoreRunnable.jclinitDone <- FALSE
SaveHighScoreRunnable.jclinit <- function() {
    if (!SaveHighScoreRunnable.jclinitDone) {
        SaveHighScoreRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SaveHighScoreRunnable.jfields <- function(this) {
    this$progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SaveHighScoreRunnable.jinit_2 <- function(this, isLast, textBox) {
    JObject.jinit_0(this)
    SaveHighScoreRunnable.jfields(this)
        this$isLast <- isLast
        this$textBox <- textBox
    invisible(this)
}
SaveHighScoreRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SaveHighScoreRunnable.jclass); SaveHighScoreRunnable.jinit_2(this, jp1, jp2); this }

SaveHighScoreRunnable.jvm_run_0 <- function(this) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            if (this$isLast) {
                JR.send(this$textBox, "jm_submit_0")
            } else {
                JR.send(this$textBox, "jm_saveHighScore_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "run", e)
            JR.send(this$progressCanvas, "jm_end_0")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SaveHighScoreRunnable.jclass, "jm_run_0", SaveHighScoreRunnable.jvm_run_0)



