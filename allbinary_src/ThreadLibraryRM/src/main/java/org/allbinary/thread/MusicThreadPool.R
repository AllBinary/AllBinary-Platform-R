# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

MusicThreadPool.jclass <- JR.newClass("MusicThreadPool", function() ThreadPool.jclass, function() list(),
    list(), FALSE)
MusicThreadPool.jcell_THREAD_POOL <- NULL
MusicThreadPool.jclinitDone <- FALSE
MusicThreadPool.jclinit <- function() {
    if (!MusicThreadPool.jclinitDone) {
        MusicThreadPool.jclinitDone <<- TRUE
        MusicThreadPool.jcell_THREAD_POOL <<- ThreadPool.jnew_3("Music", 2, ThreadPool.jstatic_NORMAL_PRIORITY())
    }
    invisible(NULL)
}
MusicThreadPool.jstatic_THREAD_POOL <- function() { MusicThreadPool.jclinit(); MusicThreadPool.jcell_THREAD_POOL }
MusicThreadPool.jsetstatic_THREAD_POOL <- function(jvalue) { MusicThreadPool.jclinit(); MusicThreadPool.jcell_THREAD_POOL <<- jvalue; invisible(jvalue) }

MusicThreadPool.jfields <- function(this) {
    invisible(NULL)
}

MusicThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
        ThreadPool.jinit_3(this, poolName, numThreads, priority)
        MusicThreadPool.jfields(this)
    invisible(this)
}
MusicThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(MusicThreadPool.jclass); MusicThreadPool.jinit_3(this, jp1, jp2, jp3); this }

MusicThreadPool.jm_getInstance_0 <- function() {
        return(MusicThreadPool.jstatic_THREAD_POOL())
}

MusicThreadPool.jvm_runTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$threadPoolStrings, "ADD_TASK"))
        JR.sendSuper(MusicThreadPool.jclass, this, "jm_runTask_1", task)
}
JR.defineMethod(MusicThreadPool.jclass, "jm_runTask_1", MusicThreadPool.jvm_runTask_1)

MusicThreadPool.jvm_startTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$threadPoolStrings, "START_TASK")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(MusicThreadPool.jclass, "jm_startTask_1", MusicThreadPool.jvm_startTask_1)

MusicThreadPool.jvm_completedTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$threadPoolStrings, "COMPLETE_TASK")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(MusicThreadPool.jclass, "jm_completedTask_1", MusicThreadPool.jvm_completedTask_1)



