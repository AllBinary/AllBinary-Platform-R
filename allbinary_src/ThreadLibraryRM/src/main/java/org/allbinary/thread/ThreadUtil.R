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

ThreadUtil.jclass <- JR.newClass("ThreadUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, JOIN = NULL), FALSE)
ThreadUtil.jcell_instance <- NULL
ThreadUtil.jclinitDone <- FALSE
ThreadUtil.jclinit <- function() {
    if (!ThreadUtil.jclinitDone) {
        ThreadUtil.jclinitDone <<- TRUE
        ThreadUtil.jcell_instance <<- ThreadUtil.jnew_0()
    }
    invisible(NULL)
}
ThreadUtil.jstatic_instance <- function() { ThreadUtil.jclinit(); ThreadUtil.jcell_instance }
ThreadUtil.jsetstatic_instance <- function(jvalue) { ThreadUtil.jclinit(); ThreadUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ThreadUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$JOIN <- "join"
    invisible(NULL)
}
ThreadUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThreadUtil.jfields(this)
    invisible(this)
}
ThreadUtil.jnew_0 <- function() { this <- JR.newObject(ThreadUtil.jclass); ThreadUtil.jinit_0(this); this }

ThreadUtil.jm_getInstance_0 <- function() {
        return(ThreadUtil.jstatic_instance())
}

ThreadUtil.jvm_isRunning_1 <- function(this, thread) {
        if (!is.null(thread) && JR.send(thread, "jm_isAlive_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(ThreadUtil.jclass, "jm_isRunning_1", ThreadUtil.jvm_isRunning_1)

ThreadUtil.jvm_join_1 <- function(this, thread) {
        if (JR.send(ThreadUtil.jm_getInstance_0(), "jm_isRunning_1", thread)) {
            JR.send(this$logUtil, "jm_putF_3", "Waiting for Thread To Join/End", this, this$JOIN)
            JR.send(thread, "jm_join_0")
        }
}
JR.defineMethod(ThreadUtil.jclass, "jm_join_1", ThreadUtil.jvm_join_1)



