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
# package org.allbinary.media.image.comparison.motion

SaveMotionRectanglesResultsWorker.jclass <- JR.newClass("SaveMotionRectanglesResultsWorker", function() JObject.jclass, function() list(MotionRectanglesResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, running = FALSE, motionRectanglesVector = NULL), FALSE)
SaveMotionRectanglesResultsWorker.jclinitDone <- FALSE
SaveMotionRectanglesResultsWorker.jclinit <- function() {
    if (!SaveMotionRectanglesResultsWorker.jclinitDone) {
        SaveMotionRectanglesResultsWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SaveMotionRectanglesResultsWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SaveMotionRectanglesResultsWorker.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SaveMotionRectanglesResultsWorker.jfields(this)
        this$motionRectanglesVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
SaveMotionRectanglesResultsWorker.jnew_0 <- function() { this <- JR.newObject(SaveMotionRectanglesResultsWorker.jclass); SaveMotionRectanglesResultsWorker.jinit_0(this); this }

SaveMotionRectanglesResultsWorker.jvm_getMotionRectanglesVector_0 <- function(this) {
        return(this$motionRectanglesVector)
}
JR.defineMethod(SaveMotionRectanglesResultsWorker.jclass, "jm_getMotionRectanglesVector_0", SaveMotionRectanglesResultsWorker.jvm_getMotionRectanglesVector_0)

SaveMotionRectanglesResultsWorker.jvm_onMotionRectanglesImageComparisonResultsEvent_1 <- function(this, motionRectanglesResultsEvent) {
        JR.send(JR.send(this, "jm_getMotionRectanglesVector_0"), "jm_add_1", motionRectanglesResultsEvent)
        JR.send(this, "jm_run_0")
}
JR.defineMethod(SaveMotionRectanglesResultsWorker.jclass, "jm_onMotionRectanglesImageComparisonResultsEvent_1", SaveMotionRectanglesResultsWorker.jvm_onMotionRectanglesImageComparisonResultsEvent_1)

SaveMotionRectanglesResultsWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onMotionRectanglesImageComparisonResultsEvent_1", allBinaryEventObject)
}
JR.defineMethod(SaveMotionRectanglesResultsWorker.jclass, "jm_onEvent_1", SaveMotionRectanglesResultsWorker.jvm_onEvent_1)

SaveMotionRectanglesResultsWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(SaveMotionRectanglesResultsWorker.jclass, "jm_isRunning_0", SaveMotionRectanglesResultsWorker.jvm_isRunning_0)

SaveMotionRectanglesResultsWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(SaveMotionRectanglesResultsWorker.jclass, "jm_setRunning_1", SaveMotionRectanglesResultsWorker.jvm_setRunning_1)

SaveMotionRectanglesResultsWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            motionRectanglesResultsEvent <- JR.send(JR.send(this, "jm_getMotionRectanglesVector_0"), "jm_get_1", 0)
            motionRectangles <- JR.send(motionRectanglesResultsEvent, "jm_getMotionRectangles_0")
            JR.send(MotionRectanglesImageInputOutput.jnew_0(), "jm_save_2", motionRectangles, JR.send(motionRectanglesResultsEvent, "jm_getFrame_0"))
            JR.send(JR.send(this, "jm_getMotionRectanglesVector_0"), "jm_remove_1", motionRectangles)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "ELAPSED")), JR.str(JR.send(timeHelper, "jm_getElapsedTNT_0"))), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, JR.get(this$commonStrings, "RUN"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SaveMotionRectanglesResultsWorker.jclass, "jm_run_0", SaveMotionRectanglesResultsWorker.jvm_run_0)



