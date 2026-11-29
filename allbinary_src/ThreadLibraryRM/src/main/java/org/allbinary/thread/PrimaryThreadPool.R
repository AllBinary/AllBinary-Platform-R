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

PrimaryThreadPool.jclass <- JR.newClass("PrimaryThreadPool", function() ThreadPool.jclass, function() list(),
    list(), FALSE)
PrimaryThreadPool.jcell_THREAD_POOL <- NULL
PrimaryThreadPool.jclinitDone <- FALSE
PrimaryThreadPool.jclinit <- function() {
    if (!PrimaryThreadPool.jclinitDone) {
        PrimaryThreadPool.jclinitDone <<- TRUE
        PrimaryThreadPool.jcell_THREAD_POOL <<- ThreadPool.jnew_3("Primary", 1, ThreadPool.jstatic_NORMAL_PRIORITY())
    }
    invisible(NULL)
}
PrimaryThreadPool.jstatic_THREAD_POOL <- function() { PrimaryThreadPool.jclinit(); PrimaryThreadPool.jcell_THREAD_POOL }
PrimaryThreadPool.jsetstatic_THREAD_POOL <- function(jvalue) { PrimaryThreadPool.jclinit(); PrimaryThreadPool.jcell_THREAD_POOL <<- jvalue; invisible(jvalue) }

PrimaryThreadPool.jfields <- function(this) {
    invisible(NULL)
}

PrimaryThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
        ThreadPool.jinit_3(this, poolName, numThreads, priority)
        PrimaryThreadPool.jfields(this)
    invisible(this)
}
PrimaryThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PrimaryThreadPool.jclass); PrimaryThreadPool.jinit_3(this, jp1, jp2, jp3); this }

PrimaryThreadPool.jm_getInstance_0 <- function() {
        return(PrimaryThreadPool.jstatic_THREAD_POOL())
}

PrimaryThreadPool.jvm_runTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$threadPoolStrings, "ADD_TASK"))
        JR.sendSuper(PrimaryThreadPool.jclass, this, "jm_runTask_1", task)
}
JR.defineMethod(PrimaryThreadPool.jclass, "jm_runTask_1", PrimaryThreadPool.jvm_runTask_1)

PrimaryThreadPool.jvm_startTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$threadPoolStrings, "START_TASK")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task))), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(PrimaryThreadPool.jclass, "jm_startTask_1", PrimaryThreadPool.jvm_startTask_1)

PrimaryThreadPool.jvm_completedTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$threadPoolStrings, "COMPLETE_TASK")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task))), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(PrimaryThreadPool.jclass, "jm_completedTask_1", PrimaryThreadPool.jvm_completedTask_1)



