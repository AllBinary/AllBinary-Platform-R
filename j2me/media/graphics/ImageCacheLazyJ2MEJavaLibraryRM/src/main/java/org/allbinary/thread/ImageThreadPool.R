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
ImageThreadPool.jclass <- JR.newClass("ImageThreadPool", function() ThreadPool.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ImageThreadPool.jcell_instance <- NULL
ImageThreadPool.jclinitDone <- FALSE
ImageThreadPool.jclinit <- function() {
    if (!ImageThreadPool.jclinitDone) {
        ImageThreadPool.jclinitDone <<- TRUE
        ImageThreadPool.jcell_instance <<- ImageThreadPool.jnew_3("ImageLoader", 1, ThreadPool.jstatic_NORMAL_PRIORITY())
    }
    invisible(NULL)
}
ImageThreadPool.jstatic_instance <- function() { ImageThreadPool.jclinit(); ImageThreadPool.jcell_instance }
ImageThreadPool.jsetstatic_instance <- function(jvalue) { ImageThreadPool.jclinit(); ImageThreadPool.jcell_instance <<- jvalue; invisible(jvalue) }

ImageThreadPool.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageThreadPool.jinit_3 <- function(this, poolName, numThreads, priority) {
        ThreadPool.jinit_3(this, poolName, numThreads, priority)
        ImageThreadPool.jfields(this)
    invisible(this)
}
ImageThreadPool.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ImageThreadPool.jclass); ImageThreadPool.jinit_3(this, jp1, jp2, jp3); this }

ImageThreadPool.jm_getInstance_0 <- function() {
        return(ImageThreadPool.jstatic_instance())
}

ImageThreadPool.jvm_runTask_1 <- function(this, task) {
        JR.sendSuper(ImageThreadPool.jclass, this, "jm_runTask_1", task)
}
JR.defineMethod(ImageThreadPool.jclass, "jm_runTask_1", ImageThreadPool.jvm_runTask_1)

ImageThreadPool.jvm_startTask_1 <- function(this, task) {
}
JR.defineMethod(ImageThreadPool.jclass, "jm_startTask_1", ImageThreadPool.jvm_startTask_1)

ImageThreadPool.jvm_completedTask_1 <- function(this, task) {
}
JR.defineMethod(ImageThreadPool.jclass, "jm_completedTask_1", ImageThreadPool.jvm_completedTask_1)



