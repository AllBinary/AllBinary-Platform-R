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

RunnableCanvasSingleThreadStartRunnable.jclass <- JR.newClass("RunnableCanvasSingleThreadStartRunnable", function() GameRunnable.jclass, function() list(),
    list(logUtil = NULL, runnableCanvas = NULL), FALSE)
RunnableCanvasSingleThreadStartRunnable.jclinitDone <- FALSE
RunnableCanvasSingleThreadStartRunnable.jclinit <- function() {
    if (!RunnableCanvasSingleThreadStartRunnable.jclinitDone) {
        RunnableCanvasSingleThreadStartRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RunnableCanvasSingleThreadStartRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

RunnableCanvasSingleThreadStartRunnable.jinit_1 <- function(this, demoCanvas) {
    GameRunnable.jinit_0(this)
    RunnableCanvasSingleThreadStartRunnable.jfields(this)
        this$runnableCanvas <- demoCanvas
    invisible(this)
}
RunnableCanvasSingleThreadStartRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(RunnableCanvasSingleThreadStartRunnable.jclass); RunnableCanvasSingleThreadStartRunnable.jinit_1(this, jp1); this }

RunnableCanvasSingleThreadStartRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$runnableCanvas, "jm_run_0")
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
JR.defineMethod(RunnableCanvasSingleThreadStartRunnable.jclass, "jm_run_0", RunnableCanvasSingleThreadStartRunnable.jvm_run_0)

RunnableCanvasSingleThreadStartRunnable.jvm_processLoopSleep_0 <- function(this) {
        JR.send(this$runnableCanvas, "jm_processLoopSleep_0")
}
JR.defineMethod(RunnableCanvasSingleThreadStartRunnable.jclass, "jm_processLoopSleep_0", RunnableCanvasSingleThreadStartRunnable.jvm_processLoopSleep_0)



