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
# package org.allbinary.graphics.canvas.transition.progress

TitleProgressBarPortionSetProgressRunnable.jclass <- JR.newClass("TitleProgressBarPortionSetProgressRunnable", function() ProgressRunnable.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TitleProgressBarPortionSetProgressRunnable.jclinitDone <- FALSE
TitleProgressBarPortionSetProgressRunnable.jclinit <- function() {
    if (!TitleProgressBarPortionSetProgressRunnable.jclinitDone) {
        TitleProgressBarPortionSetProgressRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TitleProgressBarPortionSetProgressRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TitleProgressBarPortionSetProgressRunnable.jinit_2 <- function(this, midletActivity, progressCanvas) {
        ProgressRunnable.jinit_2(this, midletActivity, progressCanvas)
        TitleProgressBarPortionSetProgressRunnable.jfields(this)
    invisible(this)
}
TitleProgressBarPortionSetProgressRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TitleProgressBarPortionSetProgressRunnable.jclass); TitleProgressBarPortionSetProgressRunnable.jinit_2(this, jp1, jp2); this }

TitleProgressBarPortionSetProgressRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            progressCanvas <- this$progressCanvas
            JR.send(this$midletActivity, "jm_onSetProgress_2", JR.d2i((JR.send(this$progressCanvas, "jm_getValue_0") + JR.send(this$progressCanvas, "jm_getMaxValue_0") / JR.send(progressCanvas, "jm_getPortion_0"))), JR.send(this$progressCanvas, "jm_getText_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TitleProgressBarPortionSetProgressRunnable.jclass, "jm_run_0", TitleProgressBarPortionSetProgressRunnable.jvm_run_0)



