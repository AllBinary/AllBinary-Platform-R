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
# package org.allbinary.canvas

RunnableCanvasRefreshHelper.jclass <- JR.newClass("RunnableCanvasRefreshHelper", function() Processor.jclass, function() list(),
    list(runnableCanvas = NULL), FALSE)
RunnableCanvasRefreshHelper.jclinitDone <- FALSE
RunnableCanvasRefreshHelper.jclinit <- function() {
    if (!RunnableCanvasRefreshHelper.jclinitDone) {
        RunnableCanvasRefreshHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RunnableCanvasRefreshHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

RunnableCanvasRefreshHelper.jinit_1 <- function(this, runnableCanvas) {
    Processor.jinit_0(this)
    RunnableCanvasRefreshHelper.jfields(this)
        this$runnableCanvas <- runnableCanvas
    invisible(this)
}
RunnableCanvasRefreshHelper.jnew_1 <- function(jp1) { this <- JR.newObject(RunnableCanvasRefreshHelper.jclass); RunnableCanvasRefreshHelper.jinit_1(this, jp1); this }

RunnableCanvasRefreshHelper.jvm_process_0 <- function(this) {
        JR.send(this$runnableCanvas, "jm_repaint_0")
}
JR.defineMethod(RunnableCanvasRefreshHelper.jclass, "jm_process_0", RunnableCanvasRefreshHelper.jvm_process_0)



