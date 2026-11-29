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

ProfilingRefreshHelper.jclass <- JR.newClass("ProfilingRefreshHelper", function() AndroidGameStatistics.jclass, function() list(),
    list(firstTime = FALSE, bestFrameProcessingTime = 0, worstFrameProcessingTime = 0, frameProcessingTimeElapsed = 0), FALSE)
ProfilingRefreshHelper.jcell_instance <- NULL
ProfilingRefreshHelper.jclinitDone <- FALSE
ProfilingRefreshHelper.jclinit <- function() {
    if (!ProfilingRefreshHelper.jclinitDone) {
        ProfilingRefreshHelper.jclinitDone <<- TRUE
        ProfilingRefreshHelper.jcell_instance <<- ProfilingRefreshHelper.jnew_0()
    }
    invisible(NULL)
}
ProfilingRefreshHelper.jstatic_instance <- function() { ProfilingRefreshHelper.jclinit(); ProfilingRefreshHelper.jcell_instance }
ProfilingRefreshHelper.jsetstatic_instance <- function(jvalue) { ProfilingRefreshHelper.jclinit(); ProfilingRefreshHelper.jcell_instance <<- jvalue; invisible(jvalue) }

ProfilingRefreshHelper.jfields <- function(this) {
    this$firstTime <- TRUE
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ProfilingRefreshHelper.jinit_0 <- function(this) {
    AndroidGameStatistics.jinit_0(this)
    ProfilingRefreshHelper.jfields(this)
    invisible(this)
}
ProfilingRefreshHelper.jnew_0 <- function() { this <- JR.newObject(ProfilingRefreshHelper.jclass); ProfilingRefreshHelper.jinit_0(this); this }

ProfilingRefreshHelper.jm_getInstance_0 <- function() {
        return(ProfilingRefreshHelper.jstatic_instance())
}

ProfilingRefreshHelper.jvm_initView_1 <- function(this, view) {
        JR.sendSuper(ProfilingRefreshHelper.jclass, this, "jm_initView_1", view)
        this$frameProcessingTimeElapsed <- JR.send(JR.send(this, "jm_getTimeDelayHelper_0"), "jm_getStartTime_0")
        this$bestFrameProcessingTime <- Integer.jstatic_MAX_VALUE()
        this$worstFrameProcessingTime <- 0
}
JR.defineMethod(ProfilingRefreshHelper.jclass, "jm_initView_1", ProfilingRefreshHelper.jvm_initView_1)

ProfilingRefreshHelper.jvm_nextFrame_0 <- function(this) {
        this$frameProcessingTimeElapsed <- JR.i64(System.jm_currentTimeMillis_0() - this$frameProcessingTimeElapsed)
        if (this$firstTime != TRUE) {
            if (this$frameProcessingTimeElapsed > this$worstFrameProcessingTime) {
                this$worstFrameProcessingTime <- JR.i32(this$frameProcessingTimeElapsed)
            }
            if (this$frameProcessingTimeElapsed < this$bestFrameProcessingTime) {
                this$bestFrameProcessingTime <- JR.i32(this$frameProcessingTimeElapsed)
            }
        } else {
            this$firstTime <- FALSE
        }
        JR.sendSuper(ProfilingRefreshHelper.jclass, this, "jm_nextFrame_0")
}
JR.defineMethod(ProfilingRefreshHelper.jclass, "jm_nextFrame_0", ProfilingRefreshHelper.jvm_nextFrame_0)

ProfilingRefreshHelper.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.sendSuper(ProfilingRefreshHelper.jclass, this, "jm_toString_0")), "jm_append_1", " Worst: "), "jm_appendint_1", this$worstFrameProcessingTime), "jm_append_1", " Best: "), "jm_appendint_1", this$bestFrameProcessingTime)))
}
JR.defineMethod(ProfilingRefreshHelper.jclass, "jm_toString_0", ProfilingRefreshHelper.jvm_toString_0)



