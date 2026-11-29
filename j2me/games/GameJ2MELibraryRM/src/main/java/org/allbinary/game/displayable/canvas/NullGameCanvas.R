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

NullGameCanvas.jclass <- JR.newClass("NullGameCanvas", function() AllBinaryGameCanvas.jclass, function() list(),
    list(runningNull = FALSE), FALSE)
NullGameCanvas.jcell_instance <- NULL
NullGameCanvas.jcell_NO_GAME <- NULL
NullGameCanvas.jcell_TYPE <- 0
NullGameCanvas.jclinitDone <- FALSE
NullGameCanvas.jclinit <- function() {
    if (!NullGameCanvas.jclinitDone) {
        NullGameCanvas.jclinitDone <<- TRUE
        NullGameCanvas.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        NullGameCanvas.jcell_NO_GAME <<- "No Background Game"
        NullGameCanvas.jcell_TYPE <<- 1
    }
    invisible(NULL)
}
NullGameCanvas.jstatic_instance <- function() { NullGameCanvas.jclinit(); NullGameCanvas.jcell_instance }
NullGameCanvas.jsetstatic_instance <- function(jvalue) { NullGameCanvas.jclinit(); NullGameCanvas.jcell_instance <<- jvalue; invisible(jvalue) }
NullGameCanvas.jstatic_NO_GAME <- function() { NullGameCanvas.jclinit(); NullGameCanvas.jcell_NO_GAME }
NullGameCanvas.jsetstatic_NO_GAME <- function(jvalue) { NullGameCanvas.jclinit(); NullGameCanvas.jcell_NO_GAME <<- jvalue; invisible(jvalue) }
NullGameCanvas.jstatic_TYPE <- function() { NullGameCanvas.jclinit(); NullGameCanvas.jcell_TYPE }
NullGameCanvas.jsetstatic_TYPE <- function(jvalue) { NullGameCanvas.jclinit(); NullGameCanvas.jcell_TYPE <<- jvalue; invisible(jvalue) }

NullGameCanvas.jfields <- function(this) {
    this$runningNull <- TRUE
    invisible(NULL)
}

NullGameCanvas.jinit_1 <- function(this, gameLayerManager) {
        AllBinaryGameCanvas.jinit_5(this, NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), gameLayerManager, NoHighScoresFactory.jm_getInstance_0(), BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(), FALSE)
        NullGameCanvas.jfields(this)
        JR.sendSuper(NullGameCanvas.jclass, this, "jm_setWait_1", 1200)
    invisible(this)
}
NullGameCanvas.jnew_1 <- function(jp1) { this <- JR.newObject(NullGameCanvas.jclass); NullGameCanvas.jinit_1(this, jp1); this }

NullGameCanvas.jm_createNull_0 <- function() {
        jcaught1 <- tryCatch({
            return(NullGameCanvas.jnew_1(AllBinaryGameLayerManager.jm_getNullInstance_0()))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(LogUtil.jm_getInstance_0(), "jm_put_4", JR.get(CommonStrings.jm_getInstance_0(), "EXCEPTION"), "NullGameCanvas", JR.get(CommonStrings.jm_getInstance_0(), "GET_INSTANCE"), e)
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

NullGameCanvas.jm_getInstance_0 <- function() {
        if (JR.same(NullGameCanvas.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            NullGameCanvas.jsetstatic_instance(NullGameCanvas.jm_createNull_0())
        }
        return(NullGameCanvas.jstatic_instance())
}

NullGameCanvas.jm_createCanvas_1 <- function(gameLayerManager) {
        nullGameCanvas <- NullGameCanvas.jnew_1(gameLayerManager)
        JR.send(nullGameCanvas, "jm_setInitialized_1", TRUE)
        JR.send(nullGameCanvas, "jm_setTitle_1", NullGameCanvas.jstatic_NO_GAME())
        return(nullGameCanvas)
}

NullGameCanvas.jvm_isGameOver_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullGameCanvas.jclass, "jm_isGameOver_0", NullGameCanvas.jvm_isGameOver_0)

NullGameCanvas.jvm_setRunning_1 <- function(this, running) {
        this$runningNull <- running
}
JR.defineMethod(NullGameCanvas.jclass, "jm_setRunning_1", NullGameCanvas.jvm_setRunning_1)

NullGameCanvas.jvm_isRunning_0 <- function(this) {
        return(this$runningNull)
}
JR.defineMethod(NullGameCanvas.jclass, "jm_isRunning_0", NullGameCanvas.jvm_isRunning_0)

NullGameCanvas.jvm_pause_0 <- function(this) {
        JR.send(this, "jm_setPaused_1", TRUE)
}
JR.defineMethod(NullGameCanvas.jclass, "jm_pause_0", NullGameCanvas.jvm_pause_0)

NullGameCanvas.jvm_unPause_0 <- function(this) {
        JR.send(this, "jm_setPaused_1", FALSE)
}
JR.defineMethod(NullGameCanvas.jclass, "jm_unPause_0", NullGameCanvas.jvm_unPause_0)

NullGameCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(NullGameCanvas.jclass, "jm_initCommands_1", NullGameCanvas.jvm_initCommands_1)

NullGameCanvas.jvm_buildGameInit_1 <- function(this, isProgress) {
}
JR.defineMethod(NullGameCanvas.jclass, "jm_buildGameInit_1", NullGameCanvas.jvm_buildGameInit_1)

NullGameCanvas.jvm_draw_1 <- function(this, graphics) {
}
JR.defineMethod(NullGameCanvas.jclass, "jm_draw_1", NullGameCanvas.jvm_draw_1)

NullGameCanvas.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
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
JR.defineMethod(NullGameCanvas.jclass, "jm_run_0", NullGameCanvas.jvm_run_0)

NullGameCanvas.jvm_getType_0 <- function(this) {
        return(NullGameCanvas.jstatic_TYPE())
}
JR.defineMethod(NullGameCanvas.jclass, "jm_getType_0", NullGameCanvas.jvm_getType_0)



