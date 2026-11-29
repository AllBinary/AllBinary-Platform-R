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

DismissTitleProgressBarRunnable.jclass <- JR.newClass("DismissTitleProgressBarRunnable", function() ProgressRunnable.jclass, function() list(),
    list(logUtil = NULL, ZOOM_OUT_AND_IN = NULL), FALSE)
DismissTitleProgressBarRunnable.jclinitDone <- FALSE
DismissTitleProgressBarRunnable.jclinit <- function() {
    if (!DismissTitleProgressBarRunnable.jclinitDone) {
        DismissTitleProgressBarRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DismissTitleProgressBarRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$ZOOM_OUT_AND_IN <- JR.arrayOf(numeric(0), JR.get(TransistionTypes.jm_getInstance_0(), "ZOOM_OUT"), JR.get(TransistionTypes.jm_getInstance_0(), "ZOOM_IN"))
    invisible(NULL)
}

DismissTitleProgressBarRunnable.jinit_2 <- function(this, midletActivity, progressCanvas) {
        ProgressRunnable.jinit_2(this, midletActivity, progressCanvas)
        DismissTitleProgressBarRunnable.jfields(this)
    invisible(this)
}
DismissTitleProgressBarRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DismissTitleProgressBarRunnable.jclass); DismissTitleProgressBarRunnable.jinit_2(this, jp1, jp2); this }

DismissTitleProgressBarRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$midletActivity, "jm_onDismissProgress_1", this$ZOOM_OUT_AND_IN)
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
JR.defineMethod(DismissTitleProgressBarRunnable.jclass, "jm_run_0", DismissTitleProgressBarRunnable.jvm_run_0)



