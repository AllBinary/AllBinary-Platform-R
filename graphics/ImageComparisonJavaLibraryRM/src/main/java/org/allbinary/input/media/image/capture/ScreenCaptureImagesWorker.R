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

ScreenCaptureImagesWorker.jclass <- JR.newClass("ScreenCaptureImagesWorker", function() BasicEventHandler.jclass, function() list(CaptureWorkerInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, running = FALSE, screenScavangerRobot = NULL), FALSE)
ScreenCaptureImagesWorker.jcell_index <- 0
ScreenCaptureImagesWorker.jclinitDone <- FALSE
ScreenCaptureImagesWorker.jclinit <- function() {
    if (!ScreenCaptureImagesWorker.jclinitDone) {
        ScreenCaptureImagesWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
ScreenCaptureImagesWorker.jstatic_index <- function() { ScreenCaptureImagesWorker.jclinit(); ScreenCaptureImagesWorker.jcell_index }
ScreenCaptureImagesWorker.jsetstatic_index <- function(jvalue) { ScreenCaptureImagesWorker.jclinit(); ScreenCaptureImagesWorker.jcell_index <<- jvalue; invisible(jvalue) }

ScreenCaptureImagesWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ScreenCaptureImagesWorker.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    ScreenCaptureImagesWorker.jfields(this)
        this$screenScavangerRobot <- ScreenScavangerRobot.jnew_0()
        ScreenCaptureImagesWorker.jsetstatic_index(ProcessingFrameIndexFactory.jm_next_0())
    invisible(this)
}
ScreenCaptureImagesWorker.jnew_0 <- function() { this <- JR.newObject(ScreenCaptureImagesWorker.jclass); ScreenCaptureImagesWorker.jinit_0(this); this }

ScreenCaptureImagesWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(ScreenCaptureImagesWorker.jclass, "jm_isRunning_0", ScreenCaptureImagesWorker.jvm_isRunning_0)

ScreenCaptureImagesWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(ScreenCaptureImagesWorker.jclass, "jm_setRunning_1", ScreenCaptureImagesWorker.jvm_setRunning_1)

ScreenCaptureImagesWorker.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(ScreenCaptureImagesWorker.jclass, "jm_setThread_1", ScreenCaptureImagesWorker.jvm_setThread_1)

ScreenCaptureImagesWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            while (JR.send(this, "jm_isRunning_0")) {
                JR.send(timeHelper, "jm_setStartTimeTNT_0")
                bufferedImage <- JR.aget(JR.send(this$screenScavangerRobot, "jm_getScreenAsBufferedImages_0"), 0)
                frame <- ScreenCaptureImagesWorker.jstatic_index()
                ScreenCaptureImagesWorker.jsetstatic_index(JR.i64(ScreenCaptureImagesWorker.jstatic_index() + 1))
                JR.send(CapturedBufferedImagesCacheSingleton.jm_getInstance_0(), "jm_add_1", BufferedImageFrameCacheable.jnew_2(bufferedImage, frame))
                capturedImageEvent <- CapturedImageWorkerResultsEvent.jnew_3(this, frame, bufferedImage)
                JR.send(this, "jm_fireEvent_1", capturedImageEvent)
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "ELAPSED")), JR.str(JR.send(timeHelper, "jm_getElapsedTNT_0"))), this, JR.get(this$commonStrings, "RUN"))
                JR.send(this, "jm_setRunning_1", FALSE)
            }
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
JR.defineMethod(ScreenCaptureImagesWorker.jclass, "jm_run_0", ScreenCaptureImagesWorker.jvm_run_0)



