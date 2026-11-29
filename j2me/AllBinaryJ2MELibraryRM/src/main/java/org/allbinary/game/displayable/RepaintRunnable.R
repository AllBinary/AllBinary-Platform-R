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
# package org.allbinary.game.displayable

RepaintRunnable.jclass <- JR.newClass("RepaintRunnable", function() ARunnable.jclass, function() list(),
    list(canvas = NULL), FALSE)
RepaintRunnable.jclinitDone <- FALSE
RepaintRunnable.jclinit <- function() {
    if (!RepaintRunnable.jclinitDone) {
        RepaintRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RepaintRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

RepaintRunnable.jinit_1 <- function(this, canvas) {
    ARunnable.jinit_0(this)
    RepaintRunnable.jfields(this)
        this$canvas <- canvas
    invisible(this)
}
RepaintRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(RepaintRunnable.jclass); RepaintRunnable.jinit_1(this, jp1); this }

RepaintRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$canvas, "jm_repaint_0")
            JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_process_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RepaintRunnable.jclass, "jm_run_0", RepaintRunnable.jvm_run_0)



