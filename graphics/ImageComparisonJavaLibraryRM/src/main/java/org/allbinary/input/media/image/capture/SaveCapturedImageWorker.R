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
# package org.allbinary.input.media.image.capture

SaveCapturedImageWorker.jclass <- JR.newClass("SaveCapturedImageWorker", function() BasicEventHandler.jclass, function() list(CapturedImageWorkerResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, running = FALSE, capturedImageWorkerResultsEventVector = NULL), FALSE)
SaveCapturedImageWorker.jclinitDone <- FALSE
SaveCapturedImageWorker.jclinit <- function() {
    if (!SaveCapturedImageWorker.jclinitDone) {
        SaveCapturedImageWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SaveCapturedImageWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$capturedImageWorkerResultsEventVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

SaveCapturedImageWorker.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    SaveCapturedImageWorker.jfields(this)
    invisible(this)
}
SaveCapturedImageWorker.jnew_0 <- function() { this <- JR.newObject(SaveCapturedImageWorker.jclass); SaveCapturedImageWorker.jinit_0(this); this }

SaveCapturedImageWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(SaveCapturedImageWorker.jclass, "jm_isRunning_0", SaveCapturedImageWorker.jvm_isRunning_0)

SaveCapturedImageWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(SaveCapturedImageWorker.jclass, "jm_setRunning_1", SaveCapturedImageWorker.jvm_setRunning_1)

SaveCapturedImageWorker.jvm_onCaptureEvent_1 <- function(this, capturedImageEvent) {
        JR.send(this$capturedImageWorkerResultsEventVector, "jm_add_1", capturedImageEvent)
        JR.send(this, "jm_run_0")
}
JR.defineMethod(SaveCapturedImageWorker.jclass, "jm_onCaptureEvent_1", SaveCapturedImageWorker.jvm_onCaptureEvent_1)

SaveCapturedImageWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onCaptureEvent_1", allBinaryEventObject)
}
JR.defineMethod(SaveCapturedImageWorker.jclass, "jm_onEvent_1", SaveCapturedImageWorker.jvm_onEvent_1)

SaveCapturedImageWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            capturedImageWorkerResultsEvent <- (JR.send(this$capturedImageWorkerResultsEventVector, "jm_get_1", 0))
            screenBufferedImage <- JR.send(capturedImageWorkerResultsEvent, "jm_getBufferedImage_0")
            JR.send(CapturedImageInputOutput.jnew_0(), "jm_save_2", screenBufferedImage, JR.send(capturedImageWorkerResultsEvent, "jm_getFrame_0"))
            JR.send(this$capturedImageWorkerResultsEventVector, "jm_remove_1", capturedImageWorkerResultsEvent)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "ELAPSED")), JR.str(JR.send(timeHelper, "jm_getElapsedTNT_0"))), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", FALSE)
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
JR.defineMethod(SaveCapturedImageWorker.jclass, "jm_run_0", SaveCapturedImageWorker.jvm_run_0)



