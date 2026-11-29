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
# package org.allbinary.canvas

RunnableCanvas.jclass <- JR.newClass("RunnableCanvas", function() MyCanvas.jclass, function() list(RunnableInterface.jclass),
    list(nullUtil = NULL, stdUtil = NULL, systemWrapper = NULL, tsUtil = NULL, thread = NULL, currentThread = NULL, running = FALSE, loopTimeHelper = NULL, runnableCanvasRefreshHelper = NULL, commonLabels = NULL, threadObjectUtil = NULL, SET_RUNNING = NULL, IS_RUNNING = NULL, THREAD = NULL, NOT_EQUAL = NULL, PAUSE_SLEEP = NULL, START_PAUSE = NULL, END_PAUSE = NULL, PROCESS_LOOP_SLEEP = NULL, pauseWait = 0, notified = FALSE), FALSE)
RunnableCanvas.jclinitDone <- FALSE
RunnableCanvas.jclinit <- function() {
    if (!RunnableCanvas.jclinitDone) {
        RunnableCanvas.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RunnableCanvas.jfields <- function(this) {
    this$nullUtil <- NullUtil.jm_getInstance_0()
    this$stdUtil <- StdUtil.jm_getInstance_0()
    this$systemWrapper <- ABSystemWrapper.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$thread <- NullThread.jstatic_NULL_THREAD()
    this$currentThread <- NullThread.jstatic_NULL_THREAD()
    invisible(NULL)
    this$loopTimeHelper <- TimeDelayHelper.jnew_1(JR.get(NullWaitGameRunnable.jm_getInstance_0(), "WAIT"))
    this$runnableCanvasRefreshHelper <- Processor.jm_getInstance_0()
    this$commonLabels <- CommonLabels.jm_getInstance_0()
    this$threadObjectUtil <- ThreadObjectUtil.jm_getInstance_0()
    this$SET_RUNNING <- "setRunning"
    this$IS_RUNNING <- "isRunning"
    this$THREAD <- "Thread: "
    this$NOT_EQUAL <- " != "
    this$PAUSE_SLEEP <- "pause sleep"
    this$START_PAUSE <- "start pause - game thread sleep at: "
    this$END_PAUSE <- "end pause - game thread sleep at: "
    this$PROCESS_LOOP_SLEEP <- "processLoopSleep"
    this$pauseWait <- 0
    this$notified <- FALSE
    invisible(NULL)
}

RunnableCanvas.jinit_3 <- function(this, commandListener, childNameList, hasParam) {
        MyCanvas.jinit_2(this, JR.get(CommonStrings.jm_getInstance_0(), "UNKNOWN"), childNameList)
        RunnableCanvas.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "RunnableCanvas delay: "), "jm_appendint_1", JR.get(this$loopTimeHelper, "delay"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$runnableCanvasRefreshHelper <- RunnableCanvasRefreshHelper.jnew_1(this)
        if (!is.null(commandListener)) {
            JR.send(this, "jm_initCommands_1", commandListener)
        } else if (hasParam) {
            JR.send(this$logUtil, "jm_putF_3", "commandListener was null", this, "initCommands")
        }
    invisible(this)
}
RunnableCanvas.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(RunnableCanvas.jclass); RunnableCanvas.jinit_3(this, jp1, jp2, jp3); this }

RunnableCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this, "initCommands")
}
JR.defineMethod(RunnableCanvas.jclass, "jm_initCommands_1", RunnableCanvas.jvm_initCommands_1)

RunnableCanvas.jvm_isMainCanvas_0 <- function(this) {
        if (!is.null(JR.send(this, "jm_getCustomCommandListener_0"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(RunnableCanvas.jclass, "jm_isMainCanvas_0", RunnableCanvas.jvm_isMainCanvas_0)

RunnableCanvas.jvm_setThread_1 <- function(this, thread) {
        this$thread <- thread
}
JR.defineMethod(RunnableCanvas.jclass, "jm_setThread_1", RunnableCanvas.jvm_setThread_1)

RunnableCanvas.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
        if (!this$running) {
            this$thread <- NullThread.jstatic_NULL_THREAD()
            {
                JR.send(this$threadObjectUtil, "jm_notifyObject_1", this)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$IS_RUNNING), "jm_appendboolean_1", this$running)), this, this$SET_RUNNING)
}
JR.defineMethod(RunnableCanvas.jclass, "jm_setRunning_1", RunnableCanvas.jvm_setRunning_1)

RunnableCanvas.jvm_isRunning_0 <- function(this) {
        if (JR.same(this$thread, this$currentThread)) {
            return(this$running)
        } else {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$THREAD)
            if (!is.null(this$thread)) {
                JR.send(stringBuffer, "jm_append_1", JR.toString(this$thread))
            }
            JR.send(stringBuffer, "jm_append_1", this$NOT_EQUAL)
            if (!is.null(this$currentThread)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$currentThread))
            }
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$IS_RUNNING)
            return(FALSE)
        }
}
JR.defineMethod(RunnableCanvas.jclass, "jm_isRunning_0", RunnableCanvas.jvm_isRunning_0)

RunnableCanvas.jvm_getLoopTimeHelperP_0 <- function(this) {
        return(this$loopTimeHelper)
}
JR.defineMethod(RunnableCanvas.jclass, "jm_getLoopTimeHelperP_0", RunnableCanvas.jvm_getLoopTimeHelperP_0)

RunnableCanvas.jvm_setWait_1 <- function(this, wait) {
        JR.set(this$loopTimeHelper, "delay", wait)
        this$pauseWait <- JR.i64(wait * 3)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "setWait - delay: "), "jm_appendint_1", JR.get(this$loopTimeHelper, "delay"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
}
JR.defineMethod(RunnableCanvas.jclass, "jm_setWait_1", RunnableCanvas.jvm_setWait_1)

RunnableCanvas.jvm_getWait_0 <- function(this) {
        return(JR.get(this$loopTimeHelper, "delay"))
}
JR.defineMethod(RunnableCanvas.jclass, "jm_getWait_0", RunnableCanvas.jvm_getWait_0)

RunnableCanvas.jvm_setCurrentThread_0 <- function(this) {
        this$currentThread <- Thread.jm_currentThread_0()
}
JR.defineMethod(RunnableCanvas.jclass, "jm_setCurrentThread_0", RunnableCanvas.jvm_setCurrentThread_0)

RunnableCanvas.jvm_setCurrentThreadFake_0 <- function(this) {
        this$currentThread <- this$thread
}
JR.defineMethod(RunnableCanvas.jclass, "jm_setCurrentThreadFake_0", RunnableCanvas.jvm_setCurrentThreadFake_0)

RunnableCanvas.jvm_showNotify_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_stopWaiting_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "showNotify", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RunnableCanvas.jclass, "jm_showNotify_0", RunnableCanvas.jvm_showNotify_0)

RunnableCanvas.jvm_stopWaiting_0 <- function(this) {
        this$notified <- TRUE
        {
            JR.send(this$threadObjectUtil, "jm_notifyObject_1", this)
        }
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(RunnableCanvas.jclass, "jm_stopWaiting_0", RunnableCanvas.jvm_stopWaiting_0)

RunnableCanvas.jvm_waitOnNotify_1 <- function(this, wait) {
        if (!this$notified) {
            if (wait > 0) {
                JR.send(this$threadObjectUtil, "jm_waitObjectFor_2", this, wait)
            } else {
                JR.send(this$threadObjectUtil, "jm_waitObject_1", this)
            }
        }
}
JR.defineMethod(RunnableCanvas.jclass, "jm_waitOnNotify_1", RunnableCanvas.jvm_waitOnNotify_1)

RunnableCanvas.jvm_processSleep_0 <- function(this) {
        Thread.jm_sleep_1(this$pauseWait)
}
JR.defineMethod(RunnableCanvas.jclass, "jm_processSleep_0", RunnableCanvas.jvm_processSleep_0)

RunnableCanvas.jvm_isPausable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RunnableCanvas.jclass, "jm_isPausable_0", RunnableCanvas.jvm_isPausable_0)

RunnableCanvas.jvm_processGameSleep_1 <- function(this, sleep) {
        Thread.jm_sleep_1(sleep)
}
JR.defineMethod(RunnableCanvas.jclass, "jm_processGameSleep_1", RunnableCanvas.jvm_processGameSleep_1)

RunnableCanvas.jvm_processLoopSleep_0 <- function(this) {
        JR.send(this$runnableCanvasRefreshHelper, "jm_process_0")
        if (JR.send(this, "jm_isPaused_0")) {
            stringMaker <- StringMaker.jnew_0()
            if (JR.send(this, "jm_isRunning_0") && !JR.send(this, "jm_isSingleThread_0")) {
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                currentTimeMillis <- JR.send(this$systemWrapper, "jm_currentTimeMillis_0")
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", this$START_PAUSE), "jm_appendlong_1", currentTimeMillis), "jm_append_1", this$PAUSE_SLEEP), "jm_appendlong_1", this$pauseWait)), this, this$PROCESS_LOOP_SLEEP)
                while (JR.send(this, "jm_isPaused_0") && JR.send(this, "jm_isRunning_0") && !JR.send(this, "jm_isSingleThread_0")) {
                    JR.send(this, "jm_processSleep_0")
                    if (!JR.send(this, "jm_isPausable_0")) {
                        JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$END_PAUSE), "jm_appendlong_1", currentTimeMillis)), this, this$PROCESS_LOOP_SLEEP)
                        return(invisible(NULL))
                    }
                }
            }
        }
        elapsedTime <- JR.send(this$loopTimeHelper, "jm_getElapsedTNT_0")
        wait <- JR.get(this$loopTimeHelper, "delay")
        if (elapsedTime > wait) {
            elapsedTime <- wait
        } else {
            JR.send(this, "jm_processGameSleep_1", JR.i64(wait - elapsedTime))
        }
}
JR.defineMethod(RunnableCanvas.jclass, "jm_processLoopSleep_0", RunnableCanvas.jvm_processLoopSleep_0)

RunnableCanvas.jvm_isSingleThread_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RunnableCanvas.jclass, "jm_isSingleThread_0", RunnableCanvas.jvm_isSingleThread_0)

RunnableCanvas.jvm_run_0 <- function(this) {
        JR.send(this, "jm_setCurrentThread_0")
}
JR.defineMethod(RunnableCanvas.jclass, "jm_run_0", RunnableCanvas.jvm_run_0)

RunnableCanvas.jvm_end2_0 <- function(this) {
}
JR.defineMethod(RunnableCanvas.jclass, "jm_end2_0", RunnableCanvas.jvm_end2_0)

RunnableCanvas.jvm_getType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(RunnableCanvas.jclass, "jm_getType_0", RunnableCanvas.jvm_getType_0)



