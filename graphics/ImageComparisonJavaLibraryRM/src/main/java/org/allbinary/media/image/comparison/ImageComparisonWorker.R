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
# package org.allbinary.media.image.comparison

ImageComparisonWorker.jclass <- JR.newClass("ImageComparisonWorker", function() BasicEventHandler.jclass, function() list(CapturedImageWorkerResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, bufferedImageVector = NULL, imageComparatorConstraintsInterface = NULL, imageComparator = NULL, running = FALSE, index2 = 0), FALSE)
ImageComparisonWorker.jclinitDone <- FALSE
ImageComparisonWorker.jclinit <- function() {
    if (!ImageComparisonWorker.jclinitDone) {
        ImageComparisonWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$bufferedImageVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageComparisonWorker.jinit_1 <- function(this, imageComparatorConstraintsInterface) {
    BasicEventHandler.jinit_0(this)
    ImageComparisonWorker.jfields(this)
        this$imageComparatorConstraintsInterface <- imageComparatorConstraintsInterface
        this$imageComparator <- ImageComparator.jnew_1(imageComparatorConstraintsInterface)
    invisible(this)
}
ImageComparisonWorker.jnew_1 <- function(jp1) { this <- JR.newObject(ImageComparisonWorker.jclass); ImageComparisonWorker.jinit_1(this, jp1); this }

ImageComparisonWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(ImageComparisonWorker.jclass, "jm_isRunning_0", ImageComparisonWorker.jvm_isRunning_0)

ImageComparisonWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(ImageComparisonWorker.jclass, "jm_setRunning_1", ImageComparisonWorker.jvm_setRunning_1)

ImageComparisonWorker.jvm_onCaptureEvent_1 <- function(this, capturedImageWorkerResultsEvent) {
        JR.send(this$bufferedImageVector, "jm_add_1", capturedImageWorkerResultsEvent)
        if (JR.send(this$bufferedImageVector, "jm_size_0") > 1) {
            JR.send(this, "jm_run_0")
        }
}
JR.defineMethod(ImageComparisonWorker.jclass, "jm_onCaptureEvent_1", ImageComparisonWorker.jvm_onCaptureEvent_1)

ImageComparisonWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onCaptureEvent_1", allBinaryEventObject)
}
JR.defineMethod(ImageComparisonWorker.jclass, "jm_onEvent_1", ImageComparisonWorker.jvm_onEvent_1)

ImageComparisonWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            if (JR.send(this$imageComparatorConstraintsInterface, "jm_isFrameAllowed_1", this$index2)) {
                capturedImageWorkerResultsEvent <- JR.newArray(NULL, 2)
                JR.aset(capturedImageWorkerResultsEvent, 0, JR.send(this$bufferedImageVector, "jm_get_1", 0))
                JR.aset(capturedImageWorkerResultsEvent, 1, JR.send(this$bufferedImageVector, "jm_get_1", 1))
                if (JR.send(this$imageComparatorConstraintsInterface, "jm_isImageValid_1", JR.send(JR.aget(capturedImageWorkerResultsEvent, 0), "jm_getBufferedImage_0")) && JR.send(this$imageComparatorConstraintsInterface, "jm_isImageValid_1", JR.send(JR.aget(capturedImageWorkerResultsEvent, 1), "jm_getBufferedImage_0"))) {
                    imageComparisonResult <- JR.send(this$imageComparator, "jm_compare_5", JR.send(JR.aget(capturedImageWorkerResultsEvent, 0), "jm_getBufferedImage_0"), JR.send(JR.aget(capturedImageWorkerResultsEvent, 1), "jm_getBufferedImage_0"), JR.send(JR.aget(capturedImageWorkerResultsEvent, 0), "jm_getFrame_0"), JR.send(JR.aget(capturedImageWorkerResultsEvent, 1), "jm_getFrame_0"), 0)
                    frame <- JR.send(JR.aget(capturedImageWorkerResultsEvent, 1), "jm_getFrame_0")
                    imageComparisonResultFrameCacheable <- ImageComparisonResultFrameCacheable.jnew_2(imageComparisonResult, frame)
                    JR.send(ImageComparisonResultCacheSingleton.jm_getInstance_0(), "jm_add_1", imageComparisonResultFrameCacheable)
                    JR.send(this, "jm_fireEvent_1", ImageComparisonResultsEvent.jnew_2(this, imageComparisonResult))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Image Comparison Result: "), "jm_append_1", JR.toString(imageComparisonResult)), "jm_append_1", " for frame: "), "jm_appendlong_1", frame)), this, JR.get(this$commonStrings, "RUN"))
                } else {
                    JR.send(this$logUtil, "jm_putF_3", "An Image Was Not Valid: Image Worker Event Processing terminated", this, JR.get(this$commonStrings, "RUN"))
                }
            }
            JR.send(this$bufferedImageVector, "jm_remove_1", 0)
            this$index2 <- JR.i32(this$index2 + 1)
            message <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Frame: "), "jm_appendint_1", this$index2), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "ELAPSED")), "jm_appendlong_1", JR.send(timeHelper, "jm_getElapsedTNT_0")))
            JR.send(this$logUtil, "jm_putF_3", message, this, JR.get(this$commonStrings, "RUN"))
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
JR.defineMethod(ImageComparisonWorker.jclass, "jm_run_0", ImageComparisonWorker.jvm_run_0)



