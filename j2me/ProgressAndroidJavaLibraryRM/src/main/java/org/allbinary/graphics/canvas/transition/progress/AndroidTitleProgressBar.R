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

AndroidTitleProgressBar.jclass <- JR.newClass("AndroidTitleProgressBar", function() ProgressCanvas.jclass, function() list(),
    list(showTitleProgressBarRunnable = NULL, dismissTitleProgressBarRunnable = NULL, progressDialogPortionSetProgressRunnable = NULL, progressDialogSetProgressRunnable = NULL, progressActivity = NULL, portion = 0), FALSE)
AndroidTitleProgressBar.jclinitDone <- FALSE
AndroidTitleProgressBar.jclinit <- function() {
    if (!AndroidTitleProgressBar.jclinitDone) {
        AndroidTitleProgressBar.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidTitleProgressBar.jfields <- function(this) {
    this$showTitleProgressBarRunnable <- AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jnew_1(this)
    this$dismissTitleProgressBarRunnable <- AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jnew_1(this)
    this$progressDialogPortionSetProgressRunnable <- AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jnew_1(this)
    this$progressDialogSetProgressRunnable <- AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jnew_1(this)
    this$progressActivity <- NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY()
    this$portion <- 0
    invisible(NULL)
}

AndroidTitleProgressBar.jinit_3 <- function(this, title, backgroundBasicColor, foregroundBasicColor) {
        ProgressCanvas.jinit_3(this, title, backgroundBasicColor, foregroundBasicColor)
        AndroidTitleProgressBar.jfields(this)
    invisible(this)
}
AndroidTitleProgressBar.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AndroidTitleProgressBar.jclass); AndroidTitleProgressBar.jinit_3(this, jp1, jp2, jp3); this }

AndroidTitleProgressBar.jvm_init_1 <- function(this, activity) {
        this$progressActivity <- activity
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_init_1", AndroidTitleProgressBar.jvm_init_1)

AndroidTitleProgressBar.jvm_isInitialized_0 <- function(this) {
        if (!JR.same(this$progressActivity, NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY())) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_isInitialized_0", AndroidTitleProgressBar.jvm_isInitialized_0)

AndroidTitleProgressBar.jvm_start_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "START_METHOD_NAME"))
            JR.sendSuper(AndroidTitleProgressBar.jclass, this, "jm_start_0")
            JR.send(this$progressActivity, "jm_runOnUiThread_1", this$showTitleProgressBarRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "START_METHOD_NAME"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_start_0", AndroidTitleProgressBar.jvm_start_0)

AndroidTitleProgressBar.jvm_end_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "END_METHOD_NAME"))
            JR.send(this$progressActivity, "jm_runOnUiThread_1", this$dismissTitleProgressBarRunnable)
            JR.sendSuper(AndroidTitleProgressBar.jclass, this, "jm_end_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "END_METHOD_NAME"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_end_0", AndroidTitleProgressBar.jvm_end_0)

AndroidTitleProgressBar.jvm_addPortion_3 <- function(this, value, text, index) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AndroidTitleProgressBar.jclass, this, "jm_addPortion_3", value, text, index)
            this$portion <- value
            JR.send(this$progressActivity, "jm_runOnUiThread_1", this$progressDialogPortionSetProgressRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$ADD_PORTION, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_addPortion_3", AndroidTitleProgressBar.jvm_addPortion_3)

AndroidTitleProgressBar.jvm_addNormalPortion_2 <- function(this, value, text) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AndroidTitleProgressBar.jclass, this, "jm_addNormalPortion_2", value, text)
            this$portion <- value
            JR.send(this$progressActivity, "jm_runOnUiThread_1", this$progressDialogPortionSetProgressRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$ADD_PORTION, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_addNormalPortion_2", AndroidTitleProgressBar.jvm_addNormalPortion_2)

AndroidTitleProgressBar.jvm_setValue_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AndroidTitleProgressBar.jclass, this, "jm_setValue_1", value)
            JR.send(this$progressActivity, "jm_runOnUiThread_1", this$progressDialogSetProgressRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setValue", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_setValue_1", AndroidTitleProgressBar.jvm_setValue_1)

AndroidTitleProgressBar.jvm_waitUntilDisplayed_0 <- function(this) {
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_waitUntilDisplayed_0", AndroidTitleProgressBar.jvm_waitUntilDisplayed_0)

AndroidTitleProgressBar.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(AndroidTitleProgressBar.jclass, "jm_paint_1", AndroidTitleProgressBar.jvm_paint_1)

AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclass <- JR.newClass("AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(androidTitleProgressBar = NULL), FALSE)
AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclinitDone <- FALSE
AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclinit <- function() {
    if (!AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclinitDone) {
        AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_1 <- function(this, androidTitleProgressBar) {
        JObject.jinit_0(this)
        AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jfields(this)
            this$androidTitleProgressBar <- androidTitleProgressBar
        invisible(this)
}
AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclass); AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_1(this, jp1); this }

AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            jcaught1 <- tryCatch({
                value <- JR.d2i(JR.send(this$androidTitleProgressBar, "jm_getValue_0"))
                JR.send(JR.get(this$androidTitleProgressBar, "progressActivity"), "jm_onTitleProgressBarSetProgress_1", value)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclass, "jm_run_0", AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jvm_run_0)


AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclass <- JR.newClass("AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(androidTitleProgressBar = NULL), FALSE)
AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclinitDone <- FALSE
AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclinit <- function() {
    if (!AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclinitDone) {
        AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_1 <- function(this, androidTitleProgressBar) {
        JObject.jinit_0(this)
        AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jfields(this)
            this$androidTitleProgressBar <- androidTitleProgressBar
        invisible(this)
}
AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclass); AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_1(this, jp1); this }

AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            jcaught1 <- tryCatch({
                value <- (JR.send(this$androidTitleProgressBar, "jm_getValue_0") + JR.send(this$androidTitleProgressBar, "jm_getMaxValue_0") / JR.get(this$androidTitleProgressBar, "portion"))
                JR.send(JR.get(this$androidTitleProgressBar, "progressActivity"), "jm_onTitleProgressBarSetProgress_1", value)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclass, "jm_run_0", AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jvm_run_0)


AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclass <- JR.newClass("AndroidTitleProgressBar_ShowTitleProgressBarRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(androidTitleProgressBar = NULL), FALSE)
AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclinitDone <- FALSE
AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclinit <- function() {
    if (!AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclinitDone) {
        AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_1 <- function(this, androidTitleProgressBar) {
        JObject.jinit_0(this)
        AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jfields(this)
            this$androidTitleProgressBar <- androidTitleProgressBar
        invisible(this)
}
AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclass); AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_1(this, jp1); this }

AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            jcaught1 <- tryCatch({
                maxValue <- JR.d2i(JR.send(this$androidTitleProgressBar, "jm_getMaxValue_0"))
                JR.send(JR.get(this$androidTitleProgressBar, "progressActivity"), "jm_onShowTitleProgressBar_2", maxValue, FALSE)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclass, "jm_run_0", AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jvm_run_0)


AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclass <- JR.newClass("AndroidTitleProgressBar_DismissTitleProgressBarRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(androidTitleProgressBar = NULL), FALSE)
AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclinitDone <- FALSE
AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclinit <- function() {
    if (!AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclinitDone) {
        AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_1 <- function(this, androidTitleProgressBar) {
        JObject.jinit_0(this)
        AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jfields(this)
            this$androidTitleProgressBar <- androidTitleProgressBar
        invisible(this)
}
AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclass); AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_1(this, jp1); this }

AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            jcaught1 <- tryCatch({
                JR.send(JR.get(this$androidTitleProgressBar, "progressActivity"), "jm_onDismissTitleProgressBar_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclass, "jm_run_0", AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jvm_run_0)




