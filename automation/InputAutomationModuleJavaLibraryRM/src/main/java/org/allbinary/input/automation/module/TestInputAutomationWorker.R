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

TestInputAutomationWorker.jclass <- JR.newClass("TestInputAutomationWorker", function() JObject.jclass, function() list(),
    list(captureWorker = NULL, imageComparisonWorker = NULL, motionRectanglesWorker = NULL, changedPixelsImageComparisonResultsWorker = NULL, saveMotionRectanglesAsImagesWorker = NULL, moveMouseToFirstMotionRectanglesResultsWorker = NULL), FALSE)
TestInputAutomationWorker.jclinitDone <- FALSE
TestInputAutomationWorker.jclinit <- function() {
    if (!TestInputAutomationWorker.jclinitDone) {
        TestInputAutomationWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TestInputAutomationWorker.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TestInputAutomationWorker.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TestInputAutomationWorker.jfields(this)
        this$captureWorker <- ScreenCaptureImagesWorker.jnew_0()
        this$changedPixelsImageComparisonResultsWorker <- SaveImageComparisonWorker.jnew_0()
        this$saveMotionRectanglesAsImagesWorker <- SaveMotionRectanglesResultsWorker.jnew_0()
        this$moveMouseToFirstMotionRectanglesResultsWorker <- TestInputForMotionRectanglesResultsWorker.jnew_0()
        JR.send(this$motionRectanglesWorker, "jm_addListenerInterface_1", this$saveMotionRectanglesAsImagesWorker)
        JR.send(this$motionRectanglesWorker, "jm_addListenerInterface_1", this$moveMouseToFirstMotionRectanglesResultsWorker)
        JR.send(this$imageComparisonWorker, "jm_addListenerInterface_1", this$changedPixelsImageComparisonResultsWorker)
        JR.send(this$imageComparisonWorker, "jm_addListenerInterface_1", this$motionRectanglesWorker)
        JR.send(this$captureWorker, "jm_addListenerInterface_1", this$imageComparisonWorker)
    invisible(this)
}
TestInputAutomationWorker.jnew_0 <- function() { this <- JR.newObject(TestInputAutomationWorker.jclass); TestInputAutomationWorker.jinit_0(this); this }



