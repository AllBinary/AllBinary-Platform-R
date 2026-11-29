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
# package org.allbinary.input.automation.module.generic

SavedCaptureImagesWorker.jclass <- JR.newClass("SavedCaptureImagesWorker", function() BasicEventHandler.jclass, function() list(CaptureWorkerInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, running = FALSE, screenScavangerRobot = NULL, savedCaptureGenericProfileDataWorkerType = NULL), FALSE)
SavedCaptureImagesWorker.jcell_index <- 0
SavedCaptureImagesWorker.jclinitDone <- FALSE
SavedCaptureImagesWorker.jclinit <- function() {
    if (!SavedCaptureImagesWorker.jclinitDone) {
        SavedCaptureImagesWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
SavedCaptureImagesWorker.jstatic_index <- function() { SavedCaptureImagesWorker.jclinit(); SavedCaptureImagesWorker.jcell_index }
SavedCaptureImagesWorker.jsetstatic_index <- function(jvalue) { SavedCaptureImagesWorker.jclinit(); SavedCaptureImagesWorker.jcell_index <<- jvalue; invisible(jvalue) }

SavedCaptureImagesWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SavedCaptureImagesWorker.jinit_1 <- function(this, savedCaptureGenericProfileDataWorkerType) {
    BasicEventHandler.jinit_0(this)
    SavedCaptureImagesWorker.jfields(this)
        this$savedCaptureGenericProfileDataWorkerType <- savedCaptureGenericProfileDataWorkerType
        this$screenScavangerRobot <- ScreenScavangerRobot.jnew_0()
        SavedCaptureImagesWorker.jsetstatic_index(ProcessingFrameIndexFactory.jm_next_0())
    invisible(this)
}
SavedCaptureImagesWorker.jnew_1 <- function(jp1) { this <- JR.newObject(SavedCaptureImagesWorker.jclass); SavedCaptureImagesWorker.jinit_1(this, jp1); this }

SavedCaptureImagesWorker.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(SavedCaptureImagesWorker.jclass, "jm_setThread_1", SavedCaptureImagesWorker.jvm_setThread_1)

SavedCaptureImagesWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(SavedCaptureImagesWorker.jclass, "jm_isRunning_0", SavedCaptureImagesWorker.jvm_isRunning_0)

SavedCaptureImagesWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(SavedCaptureImagesWorker.jclass, "jm_setRunning_1", SavedCaptureImagesWorker.jvm_setRunning_1)

SavedCaptureImagesWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            while (JR.send(this, "jm_isRunning_0")) {
                JR.send(timeHelper, "jm_setStartTimeTNT_0")
                frame <- SavedCaptureImagesWorker.jstatic_index()
                filePathStringBuffer <- StringMaker.jnew_0()
                JR.send(filePathStringBuffer, "jm_append_1", JR.send(this$savedCaptureGenericProfileDataWorkerType, "jm_getPath_0"))
                JR.send(filePathStringBuffer, "jm_append_1", LongUtil.jm_fillIn_1(JR.toString(frame)))
                JR.send(filePathStringBuffer, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
                filePath <- JR.toString(filePathStringBuffer)
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Loading Image File Path: ", JR.str(filePath)), this, JR.get(this$commonStrings, "RUN"))
                file <- File.jnew_1(filePath)
                if (JR.send(file, "jm_isFile_0")) {
                    bufferedImage <- ImageIO.jm_read_1(file)
                    SavedCaptureImagesWorker.jsetstatic_index(JR.i64(SavedCaptureImagesWorker.jstatic_index() + 1))
                    JR.send(CapturedBufferedImagesCacheSingleton.jm_getInstance_0(), "jm_add_1", BufferedImageFrameCacheable.jnew_2(bufferedImage, frame))
                    capturedImageEvent <- CapturedImageWorkerResultsEvent.jnew_3(this, frame, bufferedImage)
                    JR.send(this, "jm_fireEvent_1", capturedImageEvent)
                } else {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Could Not Load File: ", JR.str(filePath)), this, JR.get(this$commonStrings, "RUN"))
                }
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
JR.defineMethod(SavedCaptureImagesWorker.jclass, "jm_run_0", SavedCaptureImagesWorker.jvm_run_0)



