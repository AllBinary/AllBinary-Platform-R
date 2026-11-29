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

DemoGameStartupRunnable.jclass <- JR.newClass("DemoGameStartupRunnable", function() ABRunnable.jclass, function() list(),
    list(logUtil = NULL, demoCanvas = NULL), FALSE)
DemoGameStartupRunnable.jcell_TYPE <- 0
DemoGameStartupRunnable.jclinitDone <- FALSE
DemoGameStartupRunnable.jclinit <- function() {
    if (!DemoGameStartupRunnable.jclinitDone) {
        DemoGameStartupRunnable.jclinitDone <<- TRUE
        DemoGameStartupRunnable.jcell_TYPE <<- 4
    }
    invisible(NULL)
}
DemoGameStartupRunnable.jstatic_TYPE <- function() { DemoGameStartupRunnable.jclinit(); DemoGameStartupRunnable.jcell_TYPE }
DemoGameStartupRunnable.jsetstatic_TYPE <- function(jvalue) { DemoGameStartupRunnable.jclinit(); DemoGameStartupRunnable.jcell_TYPE <<- jvalue; invisible(jvalue) }

DemoGameStartupRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DemoGameStartupRunnable.jinit_1 <- function(this, demoCanvas) {
    ABRunnable.jinit_0(this)
    DemoGameStartupRunnable.jfields(this)
        this$demoCanvas <- demoCanvas
    invisible(this)
}
DemoGameStartupRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(DemoGameStartupRunnable.jclass); DemoGameStartupRunnable.jinit_1(this, jp1); this }

DemoGameStartupRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setRunning_1", TRUE)
            JR.send(this$demoCanvas, "jm_stopGameDemo_0")
            JR.send(this$demoCanvas, "jm_create_0")
            JR.send(this$demoCanvas, "jm_start_0")
            JR.send(this, "jm_setRunning_1", FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this, "jm_setRunning_1", FALSE)
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DemoGameStartupRunnable.jclass, "jm_run_0", DemoGameStartupRunnable.jvm_run_0)

DemoGameStartupRunnable.jvm_getType_0 <- function(this) {
        return(DemoGameStartupRunnable.jstatic_TYPE())
}
JR.defineMethod(DemoGameStartupRunnable.jclass, "jm_getType_0", DemoGameStartupRunnable.jvm_getType_0)



