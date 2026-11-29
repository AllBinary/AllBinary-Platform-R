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

ThreadFactoryUtil.jclass <- JR.newClass("ThreadFactoryUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ThreadFactoryUtil.jcell_instance <- NULL
ThreadFactoryUtil.jclinitDone <- FALSE
ThreadFactoryUtil.jclinit <- function() {
    if (!ThreadFactoryUtil.jclinitDone) {
        ThreadFactoryUtil.jclinitDone <<- TRUE
        ThreadFactoryUtil.jcell_instance <<- ThreadFactoryUtil.jnew_0()
    }
    invisible(NULL)
}
ThreadFactoryUtil.jstatic_instance <- function() { ThreadFactoryUtil.jclinit(); ThreadFactoryUtil.jcell_instance }
ThreadFactoryUtil.jsetstatic_instance <- function(jvalue) { ThreadFactoryUtil.jclinit(); ThreadFactoryUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ThreadFactoryUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
ThreadFactoryUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThreadFactoryUtil.jfields(this)
    invisible(this)
}
ThreadFactoryUtil.jnew_0 <- function() { this <- JR.newObject(ThreadFactoryUtil.jclass); ThreadFactoryUtil.jinit_0(this); this }

ThreadFactoryUtil.jm_getInstance_0 <- function() {
        return(ThreadFactoryUtil.jstatic_instance())
}

ThreadFactoryUtil.jvm_getInstanceGameCanvasRunnable_1 <- function(this, runnable) {
        return(JR.send(this, "jm_getInstanceType_2", runnable, JR.send(runnable, "jm_getType_0")))
}
JR.defineMethod(ThreadFactoryUtil.jclass, "jm_getInstanceGameCanvasRunnable_1", ThreadFactoryUtil.jvm_getInstanceGameCanvasRunnable_1)

ThreadFactoryUtil.jvm_getInstanceForRunnable_1 <- function(this, runnable) {
        return(JR.send(this, "jm_getInstanceType_2", runnable, JR.send(runnable, "jm_getType_0")))
}
JR.defineMethod(ThreadFactoryUtil.jclass, "jm_getInstanceForRunnable_1", ThreadFactoryUtil.jvm_getInstanceForRunnable_1)

ThreadFactoryUtil.jvm_getInstanceType_2 <- function(this, runnable, type) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        if (J2MEUtil.jm_isHTML_0()) {
            if (type == DemoCanvas.jstatic_TYPE() || type == AllBinaryGameCanvas.jstatic_TYPE()) {
                demoGameSingleThreadStartRunnable <- RunnableCanvasSingleThreadStartRunnable.jnew_1(runnable)
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", runnable))), this, JR.get(commonStrings, "CONSTRUCTOR"))
                primaryThreadPool <- PrimaryThreadPool.jm_getInstance_0()
                JR.send(primaryThreadPool, "jm_runTask_1", demoGameSingleThreadStartRunnable)
            } else {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Using Pseudo Thread for Runnable under PlayN/HTML5: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", runnable))), this, JR.get(commonStrings, "CONSTRUCTOR"))
                primaryThreadPool <- PrimaryThreadPool.jm_getInstance_0()
                JR.send(primaryThreadPool, "jm_runTask_1", runnable)
            }
        }
        thread <- Thread.jnew_2(runnable, JR.toString(runnable))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(thread), this, JR.get(commonStrings, "CONSTRUCTOR"))
        return(thread)
}
JR.defineMethod(ThreadFactoryUtil.jclass, "jm_getInstanceType_2", ThreadFactoryUtil.jvm_getInstanceType_2)

ThreadFactoryUtil.jvm_start_1 <- function(this, thread) {
        JR.send(thread, "jm_start_0")
}
JR.defineMethod(ThreadFactoryUtil.jclass, "jm_start_1", ThreadFactoryUtil.jvm_start_1)



