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

GameCanvasPauseRunnable.jclass <- JR.newClass("GameCanvasPauseRunnable", function() GameRunnable.jclass, function() list(),
    list(logUtil = NULL, allBinaryGameCanvas = NULL), FALSE)
GameCanvasPauseRunnable.jclinitDone <- FALSE
GameCanvasPauseRunnable.jclinit <- function() {
    if (!GameCanvasPauseRunnable.jclinitDone) {
        GameCanvasPauseRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameCanvasPauseRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GameCanvasPauseRunnable.jinit_1 <- function(this, allBinaryGameCanvas) {
    GameRunnable.jinit_0(this)
    GameCanvasPauseRunnable.jfields(this)
        this$allBinaryGameCanvas <- allBinaryGameCanvas
    invisible(this)
}
GameCanvasPauseRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(GameCanvasPauseRunnable.jclass); GameCanvasPauseRunnable.jinit_1(this, jp1); this }

GameCanvasPauseRunnable.jvm_run_0 <- function(this) {
}
JR.defineMethod(GameCanvasPauseRunnable.jclass, "jm_run_0", GameCanvasPauseRunnable.jvm_run_0)

GameCanvasPauseRunnable.jvm_processLoopSleep_0 <- function(this) {
        jcaught1 <- tryCatch({
            features <- Features.jm_getInstance_0()
            isOpenGL <- JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))
            if (isOpenGL) {
                JR.send(this$allBinaryGameCanvas, "jm_processSleep_0")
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
JR.defineMethod(GameCanvasPauseRunnable.jclass, "jm_processLoopSleep_0", GameCanvasPauseRunnable.jvm_processLoopSleep_0)



