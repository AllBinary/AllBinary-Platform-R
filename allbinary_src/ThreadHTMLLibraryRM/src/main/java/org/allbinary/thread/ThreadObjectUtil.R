# Generated Code Do Not Modify
# package org.allbinary.thread

ThreadObjectUtil.jclass <- JR.newClass("ThreadObjectUtil", function() JObject.jclass, function() list(),
    list(NULL_PRIORITY_RUNNABLE = NULL), FALSE)
ThreadObjectUtil.jcell_instance <- NULL
ThreadObjectUtil.jclinitDone <- FALSE
ThreadObjectUtil.jclinit <- function() {
    if (!ThreadObjectUtil.jclinitDone) {
        ThreadObjectUtil.jclinitDone <<- TRUE
        ThreadObjectUtil.jcell_instance <<- ThreadObjectUtil.jnew_0()
    }
    invisible(NULL)
}
ThreadObjectUtil.jstatic_instance <- function() { ThreadObjectUtil.jclinit(); ThreadObjectUtil.jcell_instance }
ThreadObjectUtil.jsetstatic_instance <- function(jvalue) { ThreadObjectUtil.jclinit(); ThreadObjectUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ThreadObjectUtil.jfields <- function(this) {
    this$NULL_PRIORITY_RUNNABLE <- NullPriorityRunnable.jnew_0()
    invisible(NULL)
}
ThreadObjectUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThreadObjectUtil.jfields(this)
    invisible(this)
}
ThreadObjectUtil.jnew_0 <- function() { this <- JR.newObject(ThreadObjectUtil.jclass); ThreadObjectUtil.jinit_0(this); this }

ThreadObjectUtil.jm_getInstance_0 <- function() {
        return(ThreadObjectUtil.jstatic_instance())
}

ThreadObjectUtil.jvm_notifyObject_1 <- function(this, anyType) {
}
JR.defineMethod(ThreadObjectUtil.jclass, "jm_notifyObject_1", ThreadObjectUtil.jvm_notifyObject_1)

ThreadObjectUtil.jvm_waitObject_1 <- function(this, anyType) {
}
JR.defineMethod(ThreadObjectUtil.jclass, "jm_waitObject_1", ThreadObjectUtil.jvm_waitObject_1)

ThreadObjectUtil.jvm_waitObjectFor_2 <- function(this, anyType, delay) {
}
JR.defineMethod(ThreadObjectUtil.jclass, "jm_waitObjectFor_2", ThreadObjectUtil.jvm_waitObjectFor_2)

ThreadObjectUtil.jvm_processThread_1 <- function(this, runnable) {
        JR.send(runnable, "jm_run_0")
}
JR.defineMethod(ThreadObjectUtil.jclass, "jm_processThread_1", ThreadObjectUtil.jvm_processThread_1)



