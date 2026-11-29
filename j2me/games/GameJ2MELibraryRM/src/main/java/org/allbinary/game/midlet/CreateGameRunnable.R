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

CreateGameRunnable.jclass <- JR.newClass("CreateGameRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(logUtil = NULL, commonStrings = NULL, demoGameMidlet = NULL, hashtable = NULL, startGameMidletEvent = NULL), FALSE)
CreateGameRunnable.jclinitDone <- FALSE
CreateGameRunnable.jclinit <- function() {
    if (!CreateGameRunnable.jclinitDone) {
        CreateGameRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CreateGameRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CreateGameRunnable.jinit_2 <- function(this, demoGameMidlet, hashtable) {
    JObject.jinit_0(this)
    CreateGameRunnable.jfields(this)
        this$demoGameMidlet <- demoGameMidlet
        this$hashtable <- hashtable
        this$startGameMidletEvent <- DemoGameMidletEvent.jnew_2(this, JR.get(DemoGameMidletStateFactory.jm_getInstance_0(), "START_GAME"))
    invisible(this)
}
CreateGameRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CreateGameRunnable.jclass); CreateGameRunnable.jinit_2(this, jp1, jp2); this }

CreateGameRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(this$demoGameMidlet, "jm_commandAction_2", JR.get(MyCommandsFactory.jm_getInstance_0(), "SET_DISPLAYABLE"), progressCanvas)
            JR.send(this$demoGameMidlet, "jm_stopGameCanvasRunnableInterface_0")
            JR.send(this$demoGameMidlet, "jm_setGameCanvasRunnableInterface_1", JR.send(this$demoGameMidlet, "jm_createGameCanvasRunnableInterface_0"))
            JR.send(JR.send(this$demoGameMidlet, "jm_getGameCanvasRunnableInterface_0"), "jm_setLoadStateHashtable_1", this$hashtable)
            JR.send(this$demoGameMidlet, "jm_startGameCanvasRunnableInterface_0")
            JR.send(DemoGameMidletEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$startGameMidletEvent)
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
JR.defineMethod(CreateGameRunnable.jclass, "jm_run_0", CreateGameRunnable.jvm_run_0)



