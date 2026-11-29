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

MotionRectanglesWorker.jclass <- JR.newClass("MotionRectanglesWorker", function() BasicEventHandler.jclass, function() list(ImageComparisonResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageComparisonInfoVector = NULL, motionRectangleConstraintsInterface = NULL, index = 0, running = FALSE), FALSE)
MotionRectanglesWorker.jclinitDone <- FALSE
MotionRectanglesWorker.jclinit <- function() {
    if (!MotionRectanglesWorker.jclinitDone) {
        MotionRectanglesWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectanglesWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$imageComparisonInfoVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionRectanglesWorker.jinit_1 <- function(this, motionRectangleConstraintsInterface) {
    BasicEventHandler.jinit_0(this)
    MotionRectanglesWorker.jfields(this)
        this$motionRectangleConstraintsInterface <- motionRectangleConstraintsInterface
    invisible(this)
}
MotionRectanglesWorker.jnew_1 <- function(jp1) { this <- JR.newObject(MotionRectanglesWorker.jclass); MotionRectanglesWorker.jinit_1(this, jp1); this }

MotionRectanglesWorker.jvm_onImageComparisonResultsEvent_1 <- function(this, imageComparisonResultsEvent) {
        JR.send(this$imageComparisonInfoVector, "jm_add_1", imageComparisonResultsEvent)
        JR.send(this, "jm_run_0")
}
JR.defineMethod(MotionRectanglesWorker.jclass, "jm_onImageComparisonResultsEvent_1", MotionRectanglesWorker.jvm_onImageComparisonResultsEvent_1)

MotionRectanglesWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onImageComparisonResultsEvent_1", allBinaryEventObject)
}
JR.defineMethod(MotionRectanglesWorker.jclass, "jm_onEvent_1", MotionRectanglesWorker.jvm_onEvent_1)

MotionRectanglesWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(MotionRectanglesWorker.jclass, "jm_isRunning_0", MotionRectanglesWorker.jvm_isRunning_0)

MotionRectanglesWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(MotionRectanglesWorker.jclass, "jm_setRunning_1", MotionRectanglesWorker.jvm_setRunning_1)

MotionRectanglesWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            imageComparisonResultsEvent <- JR.send(this$imageComparisonInfoVector, "jm_get_1", 0)
            imageComparisonInfo <- JR.send(imageComparisonResultsEvent, "jm_getImageComparisonResult_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(imageComparisonInfo), this, JR.get(this$commonStrings, "RUN"))
            allMotionRectangles <- AllMotionRectangles.jnew_1(imageComparisonInfo)
            JR.send(AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0(), "jm_add_1", MotionRectanglesResultsFrameCacheable.jnew_2(allMotionRectangles, JR.send(imageComparisonInfo, "jm_getFrameTwo_0")))
            consolidatedMotionRectangles <- ConsolidateMotionRectangles.jnew_1(allMotionRectangles)
            JR.send(ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0(), "jm_add_1", MotionRectanglesResultsFrameCacheable.jnew_2(consolidatedMotionRectangles, JR.send(imageComparisonInfo, "jm_getFrameTwo_0")))
            constrainedMotionRectangles <- ConstrainedMotionRectangles.jnew_2(this$motionRectangleConstraintsInterface, consolidatedMotionRectangles)
            JR.send(constrainedMotionRectangles, "jm_applyMotionRectangleConstraints_1", consolidatedMotionRectangles)
            JR.send(ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0(), "jm_add_1", MotionRectanglesResultsFrameCacheable.jnew_2(constrainedMotionRectangles, JR.send(imageComparisonInfo, "jm_getFrameTwo_0")))
            JR.send(this, "jm_fireEvent_1", MotionRectanglesResultsEvent.jnew_3(this, JR.send(imageComparisonInfo, "jm_getFrameTwo_0"), constrainedMotionRectangles))
            JR.send(this$imageComparisonInfoVector, "jm_remove_1", imageComparisonResultsEvent)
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
JR.defineMethod(MotionRectanglesWorker.jclass, "jm_run_0", MotionRectanglesWorker.jvm_run_0)



