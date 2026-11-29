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
# package org.allbinary.midlet

ExitRunnable.jclass <- JR.newClass("ExitRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(logUtil = NULL, commonStrings = NULL, midlet = NULL, processor = NULL, isProgress = FALSE), FALSE)
ExitRunnable.jclinitDone <- FALSE
ExitRunnable.jclinit <- function() {
    if (!ExitRunnable.jclinitDone) {
        ExitRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ExitRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ExitRunnable.jinit_3 <- function(this, midlet, processor, isProgress) {
    JObject.jinit_0(this)
    ExitRunnable.jfields(this)
        this$midlet <- midlet
        this$isProgress <- isProgress
        this$processor <- processor
    invisible(this)
}
ExitRunnable.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ExitRunnable.jclass); ExitRunnable.jinit_3(this, jp1, jp2, jp3); this }

ExitRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this$midlet, "jm_destroyAppInRunnable_2", FALSE, this$isProgress)
            JR.send(this$midlet, "jm_setDisplay_1", NullCanvas.jstatic_NULL_CANVAS())
            JR.send(this$midlet, "jm_notifyDestroyed_0")
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this$processor, "jm_process_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            jcaught2 <- tryCatch({
                JR.send(this$processor, "jm_process_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ExitRunnable.jclass, "jm_run_0", ExitRunnable.jvm_run_0)



