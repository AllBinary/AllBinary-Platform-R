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

TestInputForMotionRectanglesResultsWorker.jclass <- JR.newClass("TestInputForMotionRectanglesResultsWorker", function() JObject.jclass, function() list(MotionRectanglesResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, index = 0, running = FALSE, motionRectanglesVector = NULL), FALSE)
TestInputForMotionRectanglesResultsWorker.jclinitDone <- FALSE
TestInputForMotionRectanglesResultsWorker.jclinit <- function() {
    if (!TestInputForMotionRectanglesResultsWorker.jclinitDone) {
        TestInputForMotionRectanglesResultsWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TestInputForMotionRectanglesResultsWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TestInputForMotionRectanglesResultsWorker.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TestInputForMotionRectanglesResultsWorker.jfields(this)
        this$motionRectanglesVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
TestInputForMotionRectanglesResultsWorker.jnew_0 <- function() { this <- JR.newObject(TestInputForMotionRectanglesResultsWorker.jclass); TestInputForMotionRectanglesResultsWorker.jinit_0(this); this }

TestInputForMotionRectanglesResultsWorker.jvm_getMotionRectanglesVector_0 <- function(this) {
        return(this$motionRectanglesVector)
}
JR.defineMethod(TestInputForMotionRectanglesResultsWorker.jclass, "jm_getMotionRectanglesVector_0", TestInputForMotionRectanglesResultsWorker.jvm_getMotionRectanglesVector_0)

TestInputForMotionRectanglesResultsWorker.jvm_onMotionRectanglesImageComparisonResultsEvent_1 <- function(this, motionRectanglesImageComparisonResultsEvent) {
        JR.send(JR.send(this, "jm_getMotionRectanglesVector_0"), "jm_add_1", JR.send(motionRectanglesImageComparisonResultsEvent, "jm_getMotionRectangles_0"))
        JR.send(this, "jm_run_0")
}
JR.defineMethod(TestInputForMotionRectanglesResultsWorker.jclass, "jm_onMotionRectanglesImageComparisonResultsEvent_1", TestInputForMotionRectanglesResultsWorker.jvm_onMotionRectanglesImageComparisonResultsEvent_1)

TestInputForMotionRectanglesResultsWorker.jvm_onEvent_1 <- function(this, allBinaryEventObject) {
        JR.send(this, "jm_onMotionRectanglesImageComparisonResultsEvent_1", allBinaryEventObject)
}
JR.defineMethod(TestInputForMotionRectanglesResultsWorker.jclass, "jm_onEvent_1", TestInputForMotionRectanglesResultsWorker.jvm_onEvent_1)

TestInputForMotionRectanglesResultsWorker.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(TestInputForMotionRectanglesResultsWorker.jclass, "jm_isRunning_0", TestInputForMotionRectanglesResultsWorker.jvm_isRunning_0)

TestInputForMotionRectanglesResultsWorker.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(TestInputForMotionRectanglesResultsWorker.jclass, "jm_setRunning_1", TestInputForMotionRectanglesResultsWorker.jvm_setRunning_1)

TestInputForMotionRectanglesResultsWorker.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            motionRectangles <- JR.send(JR.send(this, "jm_getMotionRectanglesVector_0"), "jm_get_1", 0)
            motionRectangleVector <- JR.send(motionRectangles, "jm_getVector_0")
            if (JR.send(motionRectangleVector, "jm_size_0") > 0) {
                rectangle <- JR.send(motionRectangleVector, "jm_get_1", 0)
                robotHashtable <- JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_0")
                inputTypeNameArray <- JR.send(JR.send(robotHashtable, "jm_keySet_0"), "jm_toArray_0")
                size <- JR.alength(inputTypeNameArray)
                {
                    index <- 0
                    while (index < size) {
                    inputTypeNameString <- JR.aget(inputTypeNameArray, index)
                    inputRobotInterface <- JR.send(robotHashtable, "jm_get_1", inputTypeNameString)
                    JR.send(inputRobotInterface, "jm_mouseMoveToTarget_1", rectangle)
                    if (JR.send(JR.send(inputRobotInterface, "jm_getName_0"), "jm_compareTo_1", TempInputRobotNames.jstatic_DX_NAME()) == 0) {
                        JR.send(inputRobotInterface, "jm_mousePress_1", InputEvent.jstatic_BUTTON1_MASK())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_mouseRelease_1", InputEvent.jstatic_BUTTON1_MASK())
                        JR.send(inputRobotInterface, "jm_mousePress_1", InputEvent.jstatic_BUTTON2_MASK())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_mouseRelease_1", InputEvent.jstatic_BUTTON2_MASK())
                        JR.send(inputRobotInterface, "jm_mousePress_1", InputEvent.jstatic_BUTTON3_MASK())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_mouseRelease_1", InputEvent.jstatic_BUTTON3_MASK())
                        JR.send(inputRobotInterface, "jm_keyPress_1", KeyEvent.jstatic_VK_1())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_keyRelease_1", KeyEvent.jstatic_VK_1())
                        JR.send(inputRobotInterface, "jm_keyPress_1", KeyEvent.jstatic_VK_2())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_keyRelease_1", KeyEvent.jstatic_VK_2())
                        JR.send(inputRobotInterface, "jm_keyPress_1", KeyEvent.jstatic_VK_3())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_keyRelease_1", KeyEvent.jstatic_VK_3())
                        JR.send(inputRobotInterface, "jm_keyPress_1", KeyEvent.jstatic_VK_4())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_keyRelease_1", KeyEvent.jstatic_VK_4())
                        JR.send(inputRobotInterface, "jm_keyPress_1", KeyEvent.jstatic_VK_F1())
                        Thread.jm_sleep_1(300)
                        JR.send(inputRobotInterface, "jm_keyRelease_1", KeyEvent.jstatic_VK_F1())
                    }
                        index <- JR.i32(index + 1)
                    }
                }
            }
            this$index <- JR.i64(this$index + 1)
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
JR.defineMethod(TestInputForMotionRectanglesResultsWorker.jclass, "jm_run_0", TestInputForMotionRectanglesResultsWorker.jvm_run_0)



