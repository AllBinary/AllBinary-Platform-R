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

ShowTitleProgressBarRunnable.jclass <- JR.newClass("ShowTitleProgressBarRunnable", function() ProgressRunnable.jclass, function() list(),
    list(logUtil = NULL, FADE_IN_HALF = NULL), FALSE)
ShowTitleProgressBarRunnable.jclinitDone <- FALSE
ShowTitleProgressBarRunnable.jclinit <- function() {
    if (!ShowTitleProgressBarRunnable.jclinitDone) {
        ShowTitleProgressBarRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShowTitleProgressBarRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$FADE_IN_HALF <- JR.arrayOf(numeric(0), JR.get(TransistionTypes.jm_getInstance_0(), "FADE_IN_TO_HALF_ALPHA"), JR.get(TransistionTypes.jm_getInstance_0(), "FADE_IN_FROM_HALF_ALPHA"))
    invisible(NULL)
}

ShowTitleProgressBarRunnable.jinit_2 <- function(this, midletActivity, progressCanvas) {
        ProgressRunnable.jinit_2(this, midletActivity, progressCanvas)
        ShowTitleProgressBarRunnable.jfields(this)
    invisible(this)
}
ShowTitleProgressBarRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ShowTitleProgressBarRunnable.jclass); ShowTitleProgressBarRunnable.jinit_2(this, jp1, jp2); this }

ShowTitleProgressBarRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$midletActivity, "jm_onShowProgress_2", FALSE, this$FADE_IN_HALF)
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
JR.defineMethod(ShowTitleProgressBarRunnable.jclass, "jm_run_0", ShowTitleProgressBarRunnable.jvm_run_0)



