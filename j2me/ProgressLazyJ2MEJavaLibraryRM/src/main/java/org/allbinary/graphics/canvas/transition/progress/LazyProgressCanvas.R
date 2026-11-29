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
# package org.allbinary.graphics.canvas.transition.progress

LazyProgressCanvas.jclass <- JR.newClass("LazyProgressCanvas", function() ProgressCanvas.jclass, function() list(),
    list(), FALSE)
LazyProgressCanvas.jclinitDone <- FALSE
LazyProgressCanvas.jclinit <- function() {
    if (!LazyProgressCanvas.jclinitDone) {
        LazyProgressCanvas.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LazyProgressCanvas.jfields <- function(this) {
    invisible(NULL)
}

LazyProgressCanvas.jinit_3 <- function(this, title, backgroundBasicColor, foregroundBasicColor) {
        ProgressCanvas.jinit_3(this, title, backgroundBasicColor, foregroundBasicColor)
        LazyProgressCanvas.jfields(this)
    invisible(this)
}
LazyProgressCanvas.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(LazyProgressCanvas.jclass); LazyProgressCanvas.jinit_3(this, jp1, jp2, jp3); this }

LazyProgressCanvas.jvm_start_0 <- function(this) {
        JR.sendSuper(LazyProgressCanvas.jclass, this, "jm_start_0")
        this$hasPainted <- FALSE
}
JR.defineMethod(LazyProgressCanvas.jclass, "jm_start_0", LazyProgressCanvas.jvm_start_0)

LazyProgressCanvas.jvm_end_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "END_METHOD_NAME"))
            JR.send(this, "jm_endActual_0")
            this$paintable <- this$GAUGE_PAINTABLE
            JR.send(ImageCacheFactory.jm_getInstance_0(), "jm_runTask_0")
            JR.send(ImageCacheFactory.jm_getInstance_0(), "jm_progressEnded_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "END_METHOD_NAME"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LazyProgressCanvas.jclass, "jm_end_0", LazyProgressCanvas.jvm_end_0)

LazyProgressCanvas.jvm_inGame_0 <- function(this) {
        this$inGameProcessor <- Processor.jm_getInstance_0()
}
JR.defineMethod(LazyProgressCanvas.jclass, "jm_inGame_0", LazyProgressCanvas.jvm_inGame_0)

LazyProgressCanvas.jvm_endFromInitialLazyLoadingComplete_0 <- function(this) {
        JR.sendSuper(LazyProgressCanvas.jclass, this, "jm_endFromInitialLazyLoadingComplete_0")
        this$paintable <- NullPaintable.jm_getInstance_0()
}
JR.defineMethod(LazyProgressCanvas.jclass, "jm_endFromInitialLazyLoadingComplete_0", LazyProgressCanvas.jvm_endFromInitialLazyLoadingComplete_0)

LazyProgressCanvas.jvm_endIfPaintedSinceStart_0 <- function(this) {
        if (JR.same(this$paintable, this$GAUGE_PAINTABLE) && this$hasPainted) {
            JR.send(this, "jm_endFromInitialLazyLoadingComplete_0")
        }
}
JR.defineMethod(LazyProgressCanvas.jclass, "jm_endIfPaintedSinceStart_0", LazyProgressCanvas.jvm_endIfPaintedSinceStart_0)



