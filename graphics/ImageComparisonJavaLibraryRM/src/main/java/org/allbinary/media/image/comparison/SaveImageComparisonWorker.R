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

SaveImageComparisonWorker.jclass <- JR.newClass("SaveImageComparisonWorker", function() JObject.jclass, function() list(ImageComparisonResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, running = FALSE, imageComparisonInfoVector = NULL), FALSE)
SaveImageComparisonWorker.jclinitDone <- FALSE
SaveImageComparisonWorker.jclinit <- function() {
    if (!SaveImageComparisonWorker.jclinitDone) {
        SaveImageComparisonWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SaveImageComparisonWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$imageComparisonInfoVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

SaveImageComparisonWorker.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SaveImageComparisonWorker.jfields(this)
    invisible(this)
}
SaveImageComparisonWorker.jnew_0 <- function() { this <- JR.newObject(SaveImageComparisonWorker.jclass); SaveImageComparisonWorker.jinit_0(this); this }

SaveImageComparisonWorker.jvm_onImageComparisonResultsEvent_1 <- function(this, imageComparisonResultsEvent) {
        JR.send(this$imageComparisonInfoVector, "jm_add_1", imageComparisonResultsEvent)
        JR.send(this, "jm_run_0")
}
JR.defineMethod(SaveImageComparisonWorker.jclass, "jm_onImageComparisonResultsEvent_1", SaveImageComparisonWorker.jvm_onImageComparisonResultsEvent_1)

SaveImageComparisonWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onImageComparisonResultsEvent_1", allBinaryEventObject)
}
JR.defineMethod(SaveImageComparisonWorker.jclass, "jm_onEvent_1", SaveImageComparisonWorker.jvm_onEvent_1)

SaveImageComparisonWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(SaveImageComparisonWorker.jclass, "jm_isRunning_0", SaveImageComparisonWorker.jvm_isRunning_0)

SaveImageComparisonWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(SaveImageComparisonWorker.jclass, "jm_setRunning_1", SaveImageComparisonWorker.jvm_setRunning_1)

SaveImageComparisonWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            imageComparisonResultsEvent <- JR.send(this$imageComparisonInfoVector, "jm_get_1", 0)
            imageComparisonInfo <- JR.send(imageComparisonResultsEvent, "jm_getImageComparisonResult_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(imageComparisonInfo), this, JR.get(this$commonStrings, "RUN"))
            JR.send(ComparisonImageInputOutput.jnew_0(), "jm_save_2", imageComparisonInfo, JR.send(imageComparisonInfo, "jm_getFrameTwo_0"))
            JR.send(this$imageComparisonInfoVector, "jm_remove_1", imageComparisonInfo)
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
JR.defineMethod(SaveImageComparisonWorker.jclass, "jm_run_0", SaveImageComparisonWorker.jvm_run_0)



