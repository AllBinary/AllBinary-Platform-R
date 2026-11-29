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
    list(logUtil = NULL, commonStrings = NULL, NULL_RUNNABLE = NULL, threadPoolStrings = NULL, threadObjectUtil = NULL, isAlive = FALSE, taskQueue = NULL, numThreads = 0, runningTask = FALSE, currentPriorityRunnable = NULL), FALSE)
ThreadPool.jcell_NORMAL_PRIORITY <- 0
ThreadPool.jclinitDone <- FALSE
ThreadPool.jclinit <- function() {
    if (!ThreadPool.jclinitDone) {
        ThreadPool.jclinitDone <<- TRUE
        ThreadPool.jcell_NORMAL_PRIORITY <<- 5
    }
    invisible(NULL)
}
ThreadPool.jstatic_NORMAL_PRIORITY <- function() { ThreadPool.jclinit(); ThreadPool.jcell_NORMAL_PRIORITY }
ThreadPool.jsetstatic_NORMAL_PRIORITY <- function(jvalue) { ThreadPool.jclinit(); ThreadPool.jcell_NORMAL_PRIORITY <<- jvalue; invisible(jvalue) }

ThreadPool.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$NULL_RUNNABLE <- NullRunnable.jm_getInstance_0()
    this$threadPoolStrings <- ThreadPoolStrings.jm_getInstance_0()
    this$threadObjectUtil <- ThreadObjectUtil.jm_getInstance_0()
    invisible(NULL)
    this$taskQueue <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    this$currentPriorityRunnable <- JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")
    invisible(NULL)
}

ThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
    JObject.jinit_0(this)
    ThreadPool.jfields(this)
    invisible(this)
}
ThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ThreadPool.jclass); ThreadPool.jinit_3(this, jp1, jp2, jp3); this }

ThreadPool.jvm_runAPriorityTask_0 <- function(this) {
        if (!JR.send(this$currentPriorityRunnable, "jm_isDone_0")) {
            JR.send(this$currentPriorityRunnable, "jm_run_0")
        } else {
            runnable <- JR.send(this, "jm_getTask_0")
            if (JR.same(runnable, this$NULL_RUNNABLE)) {
                return(invisible(NULL))
            }
            this$currentPriorityRunnable <- runnable
            if (!(JR.same(this$currentPriorityRunnable, JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")))) {
                JR.send(this$currentPriorityRunnable, "jm_reset_0")
                JR.send(this$currentPriorityRunnable, "jm_run_0")
            }
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_runAPriorityTask_0", ThreadPool.jvm_runAPriorityTask_0)

ThreadPool.jvm_runATask_0 <- function(this) {
        runnable <- JR.send(this, "jm_getTask_0")
        if (!is.null(runnable)) {
            JR.send(runnable, "jm_run_0")
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_runATask_0", ThreadPool.jvm_runATask_0)

ThreadPool.jvm_init_0 <- function(this) {
        if (!this$isAlive) {
            this$isAlive <- TRUE
            this$taskQueue <- BasicArrayListD.jnew_0()
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_init_0", ThreadPool.jvm_init_0)

ThreadPool.jvm_runTaskWithPriority_1 <- function(this, task) {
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
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_runTaskWithPriority_1", ThreadPool.jvm_runTaskWithPriority_1)

ThreadPool.jvm_runTask_1 <- function(this, task) {
        if (!this$isAlive) {
            JR.send(this, "jm_init_0")
        }
        if (!is.null(task)) {
            JR.send(this$taskQueue, "jm_add_1", task)
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_runTask_1", ThreadPool.jvm_runTask_1)

ThreadPool.jvm_getTask_0 <- function(this) {
        if (JR.send(this$taskQueue, "jm_isEmpty_0")) {
            return(this$NULL_RUNNABLE)
        }
        return(JR.send(this$taskQueue, "jm_removeAt_1", 0))
}
JR.defineMethod(ThreadPool.jclass, "jm_getTask_0", ThreadPool.jvm_getTask_0)

ThreadPool.jvm_clear_0 <- function(this) {
        JR.send(this$taskQueue, "jm_clear_0")
}
JR.defineMethod(ThreadPool.jclass, "jm_clear_0", ThreadPool.jvm_clear_0)

ThreadPool.jvm_close_0 <- function(this) {
        if (this$isAlive) {
            this$isAlive <- FALSE
            JR.send(this$taskQueue, "jm_clear_0")
            this$currentPriorityRunnable <- JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_close_0", ThreadPool.jvm_close_0)

ThreadPool.jvm_join_0 <- function(this) {
        this$isAlive <- FALSE
        JR.send(this$taskQueue, "jm_clear_0")
        this$currentPriorityRunnable <- JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")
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
            this$currentPriorityRunnable <- JR.get(this$threadObjectUtil, "NULL_PRIORITY_RUNNABLE")
        }
}
JR.defineMethod(ThreadPool.jclass, "jm_threadStopped_0", ThreadPool.jvm_threadStopped_0)

ThreadPool.jvm_startTask_1 <- function(this, task) {
}
JR.defineMethod(ThreadPool.jclass, "jm_startTask_1", ThreadPool.jvm_startTask_1)

ThreadPool.jvm_completedTask_1 <- function(this, task) {
}
JR.defineMethod(ThreadPool.jclass, "jm_completedTask_1", ThreadPool.jvm_completedTask_1)



