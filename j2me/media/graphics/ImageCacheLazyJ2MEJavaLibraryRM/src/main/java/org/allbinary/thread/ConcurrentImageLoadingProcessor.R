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

ConcurrentImageLoadingProcessor.jclass <- JR.newClass("ConcurrentImageLoadingProcessor", function() BaseImageLoadingProcessor.jclass, function() list(),
    list(logUtil = NULL, runnable = NULL), FALSE)
ConcurrentImageLoadingProcessor.jclinitDone <- FALSE
ConcurrentImageLoadingProcessor.jclinit <- function() {
    if (!ConcurrentImageLoadingProcessor.jclinitDone) {
        ConcurrentImageLoadingProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ConcurrentImageLoadingProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ConcurrentImageLoadingProcessor.jinit_1 <- function(this, imageCache) {
    BaseImageLoadingProcessor.jinit_0(this)
    ConcurrentImageLoadingProcessor.jfields(this)
        this$runnable <- ConcurrentImageLoadingProcessor_ImageCacheRunnable.jnew_1(imageCache)
    invisible(this)
}
ConcurrentImageLoadingProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ConcurrentImageLoadingProcessor.jclass); ConcurrentImageLoadingProcessor.jinit_1(this, jp1); this }

ConcurrentImageLoadingProcessor.jvm_runTask_0 <- function(this) {
        if (!JR.send(this$runnable, "jm_isRunning_0")) {
            JR.send(ImageThreadPool.jm_getInstance_0(), "jm_runTask_1", this$runnable)
        }
}
JR.defineMethod(ConcurrentImageLoadingProcessor.jclass, "jm_runTask_0", ConcurrentImageLoadingProcessor.jvm_runTask_0)

ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclass <- JR.newClass("ConcurrentImageLoadingProcessor_ImageCacheRunnable", function() ABRunnable.jclass, function() list(),
    list(imageCache = NULL), FALSE)
ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclinitDone <- FALSE
ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclinit <- function() {
    if (!ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclinitDone) {
        ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ConcurrentImageLoadingProcessor_ImageCacheRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_1 <- function(this, imageCache) {
        ABRunnable.jinit_0(this)
        ConcurrentImageLoadingProcessor_ImageCacheRunnable.jfields(this)
            this$imageCache <- imageCache
        invisible(this)
}
ConcurrentImageLoadingProcessor_ImageCacheRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclass); ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_1(this, jp1); this }

ConcurrentImageLoadingProcessor_ImageCacheRunnable.jvm_run_0 <- function(this) {
            logUtil <- LogUtil.jm_getInstance_0()
            jcaught1 <- tryCatch({
                JR.send(this, "jm_setRunning_1", TRUE)
                JR.send(this$imageCache, "jm_waitForLoadNow_0")
                JR.send(this$imageCache, "jm_loadImages_0")
                JR.send(this$imageCache, "jm_loadRemainingAnimations_0")
                JR.send(this, "jm_setRunning_1", FALSE)
                progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
                if (!JR.get(progressCanvas, "inProgress")) {
                    JR.send(progressCanvas, "jm_endFromInitialLazyLoadingComplete_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this, "jm_setRunning_1", FALSE)
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclass, "jm_run_0", ConcurrentImageLoadingProcessor_ImageCacheRunnable.jvm_run_0)




