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
# package org.allbinary.game.midlet

DemoRunnable.jclass <- JR.newClass("DemoRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(logUtil = NULL, commonStrings = NULL, demoGameMidlet = NULL, startDemoGameMidletEvent = NULL), FALSE)
DemoRunnable.jclinitDone <- FALSE
DemoRunnable.jclinit <- function() {
    if (!DemoRunnable.jclinitDone) {
        DemoRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

DemoRunnable.jinit_1 <- function(this, demoGameMidlet) {
    JObject.jinit_0(this)
    DemoRunnable.jfields(this)
        this$demoGameMidlet <- demoGameMidlet
        this$startDemoGameMidletEvent <- DemoGameMidletEvent.jnew_2(this$demoGameMidlet, JR.get(DemoGameMidletStateFactory.jm_getInstance_0(), "START_DEMO"))
    invisible(this)
}
DemoRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(DemoRunnable.jclass); DemoRunnable.jinit_1(this, jp1); this }

DemoRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", "GameCanvasRunnableInterface")), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this$demoGameMidlet, "jm_commandAction_2", JR.get(MyCommandsFactory.jm_getInstance_0(), "SET_DISPLAYABLE"), ProgressCanvasFactory.jm_getInstance_0())
            JR.send(this$demoGameMidlet, "jm_setGameCanvasRunnableInterface_1", JR.send(this$demoGameMidlet, "jm_createDemoGameCanvasRunnableInterface_0"))
            JR.send(this$demoGameMidlet, "jm_demoSetup_0")
            JR.send(DemoGameMidletEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$startDemoGameMidletEvent)
            JR.send(this$demoGameMidlet, "jm_startGameCanvasRunnableInterface_0")
            JR.send(this$demoGameMidlet, "jm_postDemoSetup_0")
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DemoRunnable.jclass, "jm_run_0", DemoRunnable.jvm_run_0)



