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
# package org.allbinary.input.automation.module

AbstractInputAutomationWorker.jclass <- JR.newClass("AbstractInputAutomationWorker", function() JObject.jclass, function() list(RunnableInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, index = 0, running = FALSE, inputAutomationActionInterface = NULL, captureWorkerInterface = NULL, imageComparisonWorker = NULL, motionRectanglesWorker = NULL, captureThread = NULL), FALSE)
AbstractInputAutomationWorker.jclinitDone <- FALSE
AbstractInputAutomationWorker.jclinit <- function() {
    if (!AbstractInputAutomationWorker.jclinitDone) {
        AbstractInputAutomationWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbstractInputAutomationWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbstractInputAutomationWorker.jinit_1 <- function(this, inputAutomationActionInterface) {
    JObject.jinit_0(this)
    AbstractInputAutomationWorker.jfields(this)
    invisible(this)
}
AbstractInputAutomationWorker.jnew_1 <- function(jp1) { this <- JR.newObject(AbstractInputAutomationWorker.jclass); AbstractInputAutomationWorker.jinit_1(this, jp1); this }

AbstractInputAutomationWorker.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_setThread_1", AbstractInputAutomationWorker.jvm_setThread_1)

AbstractInputAutomationWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_isRunning_0", AbstractInputAutomationWorker.jvm_isRunning_0)

AbstractInputAutomationWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_setRunning_1", AbstractInputAutomationWorker.jvm_setRunning_1)

AbstractInputAutomationWorker.jvm_isAnyDataWorkerRunning_0 <- function(this) {
        if (!is.null(this$captureThread) && (JR.send(this$captureThread, "jm_isAlive_0") || JR.send(JR.send(this, "jm_getCaptureWorker_0"), "jm_isRunning_0") || JR.send(JR.send(this, "jm_getMotionRectanglesWorker_0"), "jm_isRunning_0") || JR.send(JR.send(this, "jm_getImageComparisonWorker_0"), "jm_isRunning_0"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_isAnyDataWorkerRunning_0", AbstractInputAutomationWorker.jvm_isAnyDataWorkerRunning_0)

AbstractInputAutomationWorker.jvm_startDataWorkers_0 <- function(this) {
        if (!JR.send(this, "jm_isAnyDataWorkerRunning_0")) {
            this$captureThread <- Thread.jnew_1(JR.send(this, "jm_getCaptureWorker_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Starting CaptureWorkers - Need more images - Thread State: ", JR.str(JR.toString(JR.send(this$captureThread, "jm_getState_0")))), this, "startCaptureWorkers")
            JR.send(this$captureThread, "jm_start_0")
        }
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_startDataWorkers_0", AbstractInputAutomationWorker.jvm_startDataWorkers_0)

AbstractInputAutomationWorker.jvm_waitForDataWorkers_0 <- function(this) {
        while (JR.send(this, "jm_isAnyDataWorkerRunning_0")) {
            JR.send(this$logUtil, "jm_putF_3", "Waiting", this, JR.get(this$commonStrings, "RUN"))
            Thread.jm_sleep_1(250)
        }
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_waitForDataWorkers_0", AbstractInputAutomationWorker.jvm_waitForDataWorkers_0)

AbstractInputAutomationWorker.jvm_stopDataWorkers_0 <- function(this) {
        JR.send(JR.send(this, "jm_getCaptureWorker_0"), "jm_setRunning_1", FALSE)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_stopDataWorkers_0", AbstractInputAutomationWorker.jvm_stopDataWorkers_0)

AbstractInputAutomationWorker.jvm_process_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_process_0", AbstractInputAutomationWorker.jvm_process_0)

AbstractInputAutomationWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            while (JR.send(this, "jm_isRunning_0")) {
                JR.send(timeHelper, "jm_setStartTimeTNT_0")
                JR.send(this, "jm_process_0")
                this$index <- JR.i64(this$index + 1)
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "ELAPSED")), JR.str(JR.send(timeHelper, "jm_getElapsedTNT_0")))), " Index: ")), JR.str(this$index)), this, JR.get(this$commonStrings, "RUN"))
            }
            JR.send(this, "jm_stopDataWorkers_0")
            JR.send(this, "jm_waitForDataWorkers_0")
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
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_run_0", AbstractInputAutomationWorker.jvm_run_0)

AbstractInputAutomationWorker.jvm_getInputAutomationActionInterface_0 <- function(this) {
        return(this$inputAutomationActionInterface)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_getInputAutomationActionInterface_0", AbstractInputAutomationWorker.jvm_getInputAutomationActionInterface_0)

AbstractInputAutomationWorker.jvm_setInputAutomationActionInterface_1 <- function(this, inputAutomationActionInterface) {
        this$inputAutomationActionInterface <- inputAutomationActionInterface
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_setInputAutomationActionInterface_1", AbstractInputAutomationWorker.jvm_setInputAutomationActionInterface_1)

AbstractInputAutomationWorker.jvm_getCaptureWorker_0 <- function(this) {
        return(this$captureWorkerInterface)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_getCaptureWorker_0", AbstractInputAutomationWorker.jvm_getCaptureWorker_0)

AbstractInputAutomationWorker.jvm_setCaptureWorker_1 <- function(this, captureWorkerInterface) {
        this$captureWorkerInterface <- captureWorkerInterface
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_setCaptureWorker_1", AbstractInputAutomationWorker.jvm_setCaptureWorker_1)

AbstractInputAutomationWorker.jvm_getImageComparisonWorker_0 <- function(this) {
        return(this$imageComparisonWorker)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_getImageComparisonWorker_0", AbstractInputAutomationWorker.jvm_getImageComparisonWorker_0)

AbstractInputAutomationWorker.jvm_setImageComparisonWorker_1 <- function(this, imageComparisonWorker) {
        this$imageComparisonWorker <- imageComparisonWorker
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_setImageComparisonWorker_1", AbstractInputAutomationWorker.jvm_setImageComparisonWorker_1)

AbstractInputAutomationWorker.jvm_getMotionRectanglesWorker_0 <- function(this) {
        return(this$motionRectanglesWorker)
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_getMotionRectanglesWorker_0", AbstractInputAutomationWorker.jvm_getMotionRectanglesWorker_0)

AbstractInputAutomationWorker.jvm_setMotionRectanglesWorker_1 <- function(this, motionRectanglesWorker) {
        this$motionRectanglesWorker <- motionRectanglesWorker
}
JR.defineMethod(AbstractInputAutomationWorker.jclass, "jm_setMotionRectanglesWorker_1", AbstractInputAutomationWorker.jvm_setMotionRectanglesWorker_1)



