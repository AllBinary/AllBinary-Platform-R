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
# package org.allbinary.thread

ThreadPool.jclass <- JR.newClass("ThreadPool", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, NULL_RUNNABLE = NULL, threadPoolStrings = NULL, threadObjectUtil = NULL, poolName = NULL, priority = 0, isAlive = FALSE, taskQueue = NULL, threadID = 0, numThreads = 0, runningTask = FALSE), FALSE)
ThreadPool.jcell_ROOT_NAME <- NULL
ThreadPool.jcell_NORMAL_PRIORITY <- 0
ThreadPool.jclinitDone <- FALSE
ThreadPool.jclinit <- function() {
    if (!ThreadPool.jclinitDone) {
        ThreadPool.jclinitDone <<- TRUE
        ThreadPool.jcell_ROOT_NAME <<- "-PooledThread-"
        ThreadPool.jcell_NORMAL_PRIORITY <<- Thread.jstatic_NORM_PRIORITY()
    }
    invisible(NULL)
}
ThreadPool.jstatic_ROOT_NAME <- function() { ThreadPool.jclinit(); ThreadPool.jcell_ROOT_NAME }
ThreadPool.jsetstatic_ROOT_NAME <- function(jvalue) { ThreadPool.jclinit(); ThreadPool.jcell_ROOT_NAME <<- jvalue; invisible(jvalue) }
ThreadPool.jstatic_NORMAL_PRIORITY <- function() { ThreadPool.jclinit(); ThreadPool.jcell_NORMAL_PRIORITY }
ThreadPool.jsetstatic_NORMAL_PRIORITY <- function(jvalue) { ThreadPool.jclinit(); ThreadPool.jcell_NORMAL_PRIORITY <<- jvalue; invisible(jvalue) }

ThreadPool.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$NULL_RUNNABLE <- NullRunnable.jm_getInstance_0()
    this$threadPoolStrings <- ThreadPoolStrings.jm_getInstance_0()
    this$threadObjectUtil <- ThreadObjectUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$isAlive <- FALSE
    this$taskQueue <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
    JObject.jinit_0(this)
    ThreadPool.jfields(this)
        this$poolName <- poolName
        this$priority <- priority
        this$numThreads <- numThreads
    invisible(this)
}
ThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ThreadPool.jclass); ThreadPool.jinit_3(this, jp1, jp2, jp3); this }

ThreadPool.jvm_init_0 <- function(this) {
        if (!this$isAlive) {
            this$isAlive <- TRUE
            this$taskQueue <- BasicArrayListD.jnew_0()
            pooledThread <- NULL
            {
                i <- 0
                while (i < this$numThreads) {
                pooledThread <- PooledThread.jnew_1(this)
                JR.send(pooledThread, "jm_setPriority_1", this$priority)
                JR.send(pooledThread, "jm_start_0")
                    i <- JR.i32(i + 1)
                }
            }
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_init_0", ThreadPool.jvm_init_0)

ThreadPool.jvm_runAPriorityTask_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ThreadPool.jclass, "jm_runAPriorityTask_0", ThreadPool.jvm_runAPriorityTask_0)

ThreadPool.jvm_runTaskWithPriority_1 <- function(this, task) {
        {
            if (!this$isAlive) {
                JR.send(this, "jm_init_0")
            }
            if (!is.null(task)) {
                size <- JR.send(this$taskQueue, "jm_size_0")
                runnable <- NULL
                lowerPriorityRunnable <- JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")
                {
                    index <- 0
                    while (index < size) {
                    runnable <- JR.send(this$taskQueue, "jm_get_1", index)
                    if (JR.send(runnable, "jm_getPriority_0") > JR.send(task, "jm_getPriority_0")) {
                        lowerPriorityRunnable <- runnable
                        break
                    }
                        index <- JR.i32(index + 1)
                    }
                }
                if (JR.same(lowerPriorityRunnable, JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE"))) {
                    JR.send(this$taskQueue, "jm_add_1", task)
                } else {
                    index <- JR.send(this$taskQueue, "jm_indexOf_1", lowerPriorityRunnable)
                    JR.send(this$taskQueue, "jm_addAt_2", index, task)
                }
                JR.send(this, "jm_notify_0")
            }
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_runTaskWithPriority_1", ThreadPool.jvm_runTaskWithPriority_1)

ThreadPool.jvm_runTask_1 <- function(this, task) {
        {
            if (!this$isAlive) {
                JR.send(this, "jm_init_0")
            }
            if (!is.null(task)) {
                JR.send(this$taskQueue, "jm_add_1", task)
                JR.send(this, "jm_notify_0")
            }
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_runTask_1", ThreadPool.jvm_runTask_1)

ThreadPool.jvm_getTask_0 <- function(this) {
        {
            while (JR.send(this$taskQueue, "jm_size_0") == 0) {
                if (!this$isAlive) {
                    return(this$NULL_RUNNABLE)
                }
                JR.send(this, "jm_wait_0")
            }
            runnable <- JR.send(this$taskQueue, "jm_removeAt_1", 0)
            return(runnable)
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_getTask_0", ThreadPool.jvm_getTask_0)

ThreadPool.jvm_clear_0 <- function(this) {
        {
            if (this$isAlive) {
                JR.send(this$taskQueue, "jm_clear_0")
            }
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_clear_0", ThreadPool.jvm_clear_0)

ThreadPool.jvm_close_0 <- function(this) {
        {
            if (this$isAlive) {
                this$isAlive <- FALSE
                JR.send(this$taskQueue, "jm_clear_0")
            }
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_close_0", ThreadPool.jvm_close_0)

ThreadPool.jvm_join_0 <- function(this) {
        {
            this$isAlive <- FALSE
            JR.send(this$taskQueue, "jm_clear_0")
            JR.send(this, "jm_notifyAll_0")
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_join_0", ThreadPool.jvm_join_0)

ThreadPool.jvm_isBusy_0 <- function(this) {
        if (!this$isAlive) {
            return(FALSE)
        }
        if (JR.send(this$taskQueue, "jm_size_0") > 0) {
            return(TRUE)
        }
        if (this$runningTask) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(ThreadPool.jclass, "jm_isBusy_0", ThreadPool.jvm_isBusy_0)

ThreadPool.jvm_threadStarted_0 <- function(this) {
}
JR.defineMethod(ThreadPool.jclass, "jm_threadStarted_0", ThreadPool.jvm_threadStarted_0)

ThreadPool.jvm_threadStopped_0 <- function(this) {
        if (this$numThreads == 1) {
            this$isAlive <- FALSE
            JR.send(this$taskQueue, "jm_clear_0")
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_threadStopped_0", ThreadPool.jvm_threadStopped_0)

ThreadPool.jvm_startTask_1 <- function(this, task) {
}
JR.defineMethod(ThreadPool.jclass, "jm_startTask_1", ThreadPool.jvm_startTask_1)

ThreadPool.jvm_completedTask_1 <- function(this, task) {
}
JR.defineMethod(ThreadPool.jclass, "jm_completedTask_1", ThreadPool.jvm_completedTask_1)

ThreadPool.jvm_createName_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$poolName), "jm_append_1", ThreadPool.jstatic_ROOT_NAME()), "jm_appendint_1", { jvalue <- this$threadID; this$threadID <- JR.i32(jvalue + 1); jvalue })))
}
JR.defineMethod(ThreadPool.jclass, "jm_createName_0", ThreadPool.jvm_createName_0)



