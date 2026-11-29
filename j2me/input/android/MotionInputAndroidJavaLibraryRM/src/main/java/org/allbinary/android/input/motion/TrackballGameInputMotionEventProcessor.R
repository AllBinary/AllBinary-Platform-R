#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion

TrackballGameInputMotionEventProcessor.jclass <- JR.newClass("TrackballGameInputMotionEventProcessor", function() MotionEventProcessor.jclass, function() list(),
    list(logUtil = NULL, listener = NULL, commonStrings = NULL), FALSE)
TrackballGameInputMotionEventProcessor.jcell_PROCESSOR <- NULL
TrackballGameInputMotionEventProcessor.jclinitDone <- FALSE
TrackballGameInputMotionEventProcessor.jclinit <- function() {
    if (!TrackballGameInputMotionEventProcessor.jclinitDone) {
        TrackballGameInputMotionEventProcessor.jclinitDone <<- TRUE
        TrackballGameInputMotionEventProcessor.jcell_PROCESSOR <<- TrackballGameInputMotionEventProcessor.jnew_0()
    }
    invisible(NULL)
}
TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR <- function() { TrackballGameInputMotionEventProcessor.jclinit(); TrackballGameInputMotionEventProcessor.jcell_PROCESSOR }
TrackballGameInputMotionEventProcessor.jsetstatic_PROCESSOR <- function(jvalue) { TrackballGameInputMotionEventProcessor.jclinit(); TrackballGameInputMotionEventProcessor.jcell_PROCESSOR <<- jvalue; invisible(jvalue) }

TrackballGameInputMotionEventProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$listener <- SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

TrackballGameInputMotionEventProcessor.jinit_0 <- function(this) {
    MotionEventProcessor.jinit_0(this)
    TrackballGameInputMotionEventProcessor.jfields(this)
    invisible(this)
}
TrackballGameInputMotionEventProcessor.jnew_0 <- function() { this <- JR.newObject(TrackballGameInputMotionEventProcessor.jclass); TrackballGameInputMotionEventProcessor.jinit_0(this); this }

TrackballGameInputMotionEventProcessor.jm_getInstance_0 <- function() {
        return(TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR())
}

TrackballGameInputMotionEventProcessor.jvm_process_1 <- function(this, motionEvent) {
        jcaught1 <- tryCatch({
            x <- JR.send(motionEvent, "jm_getX_0")
            y <- JR.send(motionEvent, "jm_getY_0")
            if (x < 0) {
                JR.send(this$listener, "jm_onCompleteMotionGestureInputEvent_1", LeftTrackballInputToGameKeyEventAction.jm_getInstance_0())
            } else if (x > 0) {
                JR.send(this$listener, "jm_onCompleteMotionGestureInputEvent_1", RightTrackballInputToGameKeyEventAction.jm_getInstance_0())
            }
            if (y < 0) {
                JR.send(this$listener, "jm_onCompleteMotionGestureInputEvent_1", UpTrackballInputToGameKeyEventAction.jm_getInstance_0())
            } else if (y > 0) {
                JR.send(this$listener, "jm_onCompleteMotionGestureInputEvent_1", DownTrackballInputToGameKeyEventAction.jm_getInstance_0())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TrackballGameInputMotionEventProcessor.jclass, "jm_process_1", TrackballGameInputMotionEventProcessor.jvm_process_1)



