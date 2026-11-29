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

DemoGameRunnable.jclass <- JR.newClass("DemoGameRunnable", function() GameRunnable.jclass, function() list(),
    list(logUtil = NULL, demoCanvas = NULL, gameTickTimeDelayHelper = NULL), FALSE)
DemoGameRunnable.jclinitDone <- FALSE
DemoGameRunnable.jclinit <- function() {
    if (!DemoGameRunnable.jclinitDone) {
        DemoGameRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoGameRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    invisible(NULL)
}

DemoGameRunnable.jinit_1 <- function(this, demoCanvas) {
    GameRunnable.jinit_0(this)
    DemoGameRunnable.jfields(this)
        this$demoCanvas <- demoCanvas
    invisible(this)
}
DemoGameRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(DemoGameRunnable.jclass); DemoGameRunnable.jinit_1(this, jp1); this }

DemoGameRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this$demoCanvas, "jm_getLoopTimeHelperP_0"), "jm_setStartTime_1", JR.send(this$gameTickTimeDelayHelper, "jm_setStartTime_0"))
            JR.send(this$demoCanvas, "jm_processGame_0")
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
JR.defineMethod(DemoGameRunnable.jclass, "jm_run_0", DemoGameRunnable.jvm_run_0)

DemoGameRunnable.jvm_processLoopSleep_0 <- function(this) {
        JR.send(this$demoCanvas, "jm_processLoopSleep_0")
}
JR.defineMethod(DemoGameRunnable.jclass, "jm_processLoopSleep_0", DemoGameRunnable.jvm_processLoopSleep_0)



