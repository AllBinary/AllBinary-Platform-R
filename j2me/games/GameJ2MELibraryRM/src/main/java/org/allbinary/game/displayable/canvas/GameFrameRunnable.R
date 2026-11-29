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

GameFrameRunnable.jclass <- JR.newClass("GameFrameRunnable", function() GameRunnable.jclass, function() list(),
    list(logUtil = NULL, gameTickDisplayInfoSingleton = NULL, allBinaryGameCanvas = NULL, gameTickTimeDelayHelper = NULL), FALSE)
GameFrameRunnable.jclinitDone <- FALSE
GameFrameRunnable.jclinit <- function() {
    if (!GameFrameRunnable.jclinitDone) {
        GameFrameRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameFrameRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$gameTickDisplayInfoSingleton <- GameTickDisplayInfoSingleton.jm_getInstance_0()
    invisible(NULL)
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    invisible(NULL)
}

GameFrameRunnable.jinit_1 <- function(this, allBinaryGameCanvas) {
    GameRunnable.jinit_0(this)
    GameFrameRunnable.jfields(this)
        this$allBinaryGameCanvas <- allBinaryGameCanvas
    invisible(this)
}
GameFrameRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(GameFrameRunnable.jclass); GameFrameRunnable.jinit_1(this, jp1); this }

GameFrameRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            allBinaryGameCanvas <- this$allBinaryGameCanvas
            JR.send(JR.send(allBinaryGameCanvas, "jm_getLoopTimeHelperP_0"), "jm_setStartTime_1", JR.send(this$gameTickTimeDelayHelper, "jm_setStartTime_0"))
            JR.send(this$gameTickDisplayInfoSingleton, "jm_update_0")
            JR.send(allBinaryGameCanvas, "jm_processGame_0")
            if (!JR.send(allBinaryGameCanvas, "jm_isRunning_0") || JR.send(allBinaryGameCanvas, "jm_isPaused_0")) {
                JR.send(allBinaryGameCanvas, "jm_notifyDonePainting_0")
            }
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
JR.defineMethod(GameFrameRunnable.jclass, "jm_run_0", GameFrameRunnable.jvm_run_0)



