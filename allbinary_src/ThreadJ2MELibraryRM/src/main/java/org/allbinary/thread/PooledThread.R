# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.thread

PooledThread.jclass <- JR.newClass("PooledThread", function() Thread.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, threadObjectUtil = NULL, threadPool = NULL, INTERRUPT_EXCEPTION = NULL), FALSE)
PooledThread.jclinitDone <- FALSE
PooledThread.jclinit <- function() {
    if (!PooledThread.jclinitDone) {
        PooledThread.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PooledThread.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$threadObjectUtil <- ThreadObjectUtil.jm_getInstance_0()
    invisible(NULL)
    this$INTERRUPT_EXCEPTION <- "Exit InterruptedException"
    invisible(NULL)
}

PooledThread.jinit_1 <- function(this, threadPool) {
        Thread.jinit_1(this, JR.send(threadPool, "jm_createName_0"))
        PooledThread.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$threadPool <- threadPool
    invisible(this)
}
PooledThread.jnew_1 <- function(jp1) { this <- JR.newObject(PooledThread.jclass); PooledThread.jinit_1(this, jp1); this }

PooledThread.jvm_run_0 <- function(this) {
        JR.send(this$threadPool, "jm_threadStarted_0")
        while (TRUE) {
            task2 <- JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")
            jcaught1 <- tryCatch({
                task2 <- JR.send(this$threadPool, "jm_getTask_0")
                JR.set(this$threadPool, "runningTask", TRUE)
                JR.send(this$threadPool, "jm_startTask_1", task2)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, InterruptedException.jclass)) {
                    ex <- jcaught1
                logUtil <- LogUtil.jm_getInstance_0()
                JR.send(logUtil, "jm_putF_3", this$INTERRUPT_EXCEPTION, this, JR.get(this$commonStrings, "RUN"))
                break
                } else JR.throw(jcaught1)
            }
            if (JR.same(task2, JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE"))) {
                break
            }
            jcaught1 <- tryCatch({
                JR.send(task2, "jm_run_0")
                JR.send(this$threadPool, "jm_completedTask_1", task2)
                JR.set(this$threadPool, "runningTask", FALSE)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                logUtil <- LogUtil.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task2))), this, JR.get(this$commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
        }
        JR.send(this$threadPool, "jm_threadStopped_0")
}
JR.defineMethod(PooledThread.jclass, "jm_run_0", PooledThread.jvm_run_0)



