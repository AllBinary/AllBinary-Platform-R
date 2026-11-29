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

#This is mainly for network communications.
SecondaryThreadPool.jclass <- JR.newClass("SecondaryThreadPool", function() ThreadPool.jclass, function() list(),
    list(), FALSE)
SecondaryThreadPool.jcell_instance <- NULL
SecondaryThreadPool.jclinitDone <- FALSE
SecondaryThreadPool.jclinit <- function() {
    if (!SecondaryThreadPool.jclinitDone) {
        SecondaryThreadPool.jclinitDone <<- TRUE
        SecondaryThreadPool.jcell_instance <<- SecondaryThreadPool.jnew_3("Secondary", 1, ThreadPool.jstatic_NORMAL_PRIORITY())
    }
    invisible(NULL)
}
SecondaryThreadPool.jstatic_instance <- function() { SecondaryThreadPool.jclinit(); SecondaryThreadPool.jcell_instance }
SecondaryThreadPool.jsetstatic_instance <- function(jvalue) { SecondaryThreadPool.jclinit(); SecondaryThreadPool.jcell_instance <<- jvalue; invisible(jvalue) }

SecondaryThreadPool.jfields <- function(this) {
    invisible(NULL)
}

SecondaryThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
        ThreadPool.jinit_3(this, poolName, numThreads, priority)
        SecondaryThreadPool.jfields(this)
    invisible(this)
}
SecondaryThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(SecondaryThreadPool.jclass); SecondaryThreadPool.jinit_3(this, jp1, jp2, jp3); this }

SecondaryThreadPool.jm_getInstance_0 <- function() {
        return(SecondaryThreadPool.jstatic_instance())
}

SecondaryThreadPool.jvm_runTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$threadPoolStrings, "ADD_TASK"))
        JR.sendSuper(SecondaryThreadPool.jclass, this, "jm_runTask_1", task)
}
JR.defineMethod(SecondaryThreadPool.jclass, "jm_runTask_1", SecondaryThreadPool.jvm_runTask_1)

SecondaryThreadPool.jvm_startTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$threadPoolStrings, "START_TASK")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(SecondaryThreadPool.jclass, "jm_startTask_1", SecondaryThreadPool.jvm_startTask_1)

SecondaryThreadPool.jvm_completedTask_1 <- function(this, task) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$threadPoolStrings, "COMPLETE_TASK")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", task)), "jm_appendlong_1", System.jm_currentTimeMillis_0())), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(SecondaryThreadPool.jclass, "jm_completedTask_1", SecondaryThreadPool.jvm_completedTask_1)



