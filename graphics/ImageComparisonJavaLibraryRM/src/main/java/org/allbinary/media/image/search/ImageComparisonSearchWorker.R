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
# package org.allbinary.media.image.search

ImageComparisonSearchWorker.jclass <- JR.newClass("ImageComparisonSearchWorker", function() BasicEventHandler.jclass, function() list(ImageComparisonResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageComparisonInfoVector = NULL, index = 0, running = FALSE, imageSearchConstraintsInterface = NULL), FALSE)
ImageComparisonSearchWorker.jclinitDone <- FALSE
ImageComparisonSearchWorker.jclinit <- function() {
    if (!ImageComparisonSearchWorker.jclinitDone) {
        ImageComparisonSearchWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonSearchWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageComparisonSearchWorker.jinit_1 <- function(this, imageSearchConstraintsInterface) {
    BasicEventHandler.jinit_0(this)
    ImageComparisonSearchWorker.jfields(this)
        this$imageComparisonInfoVector <- BasicArrayListD.jnew_0()
        this$imageSearchConstraintsInterface <- imageSearchConstraintsInterface
    invisible(this)
}
ImageComparisonSearchWorker.jnew_1 <- function(jp1) { this <- JR.newObject(ImageComparisonSearchWorker.jclass); ImageComparisonSearchWorker.jinit_1(this, jp1); this }

ImageComparisonSearchWorker.jvm_onImageComparisonResultsEvent_1 <- function(this, imageComparisonResultsEvent) {
        JR.send(this$imageComparisonInfoVector, "jm_add_1", JR.send(imageComparisonResultsEvent, "jm_getImageComparisonResult_0"))
        JR.send(this, "jm_run_0")
}
JR.defineMethod(ImageComparisonSearchWorker.jclass, "jm_onImageComparisonResultsEvent_1", ImageComparisonSearchWorker.jvm_onImageComparisonResultsEvent_1)

ImageComparisonSearchWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onImageComparisonResultsEvent_1", allBinaryEventObject)
}
JR.defineMethod(ImageComparisonSearchWorker.jclass, "jm_onEvent_1", ImageComparisonSearchWorker.jvm_onEvent_1)

ImageComparisonSearchWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(ImageComparisonSearchWorker.jclass, "jm_isRunning_0", ImageComparisonSearchWorker.jvm_isRunning_0)

ImageComparisonSearchWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(ImageComparisonSearchWorker.jclass, "jm_setRunning_1", ImageComparisonSearchWorker.jvm_setRunning_1)

ImageComparisonSearchWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            imageComparisonInfo <- JR.send(this$imageComparisonInfoVector, "jm_get_1", 0)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(imageComparisonInfo), this, JR.get(this$commonStrings, "RUN"))
            latestBufferedImage <- JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 1)
            JR.send(this$imageComparisonInfoVector, "jm_remove_1", imageComparisonInfo)
            this$index <- JR.i64(this$index + 1)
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
JR.defineMethod(ImageComparisonSearchWorker.jclass, "jm_run_0", ImageComparisonSearchWorker.jvm_run_0)



