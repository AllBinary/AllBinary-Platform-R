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
# package org.allbinary.input.automation.module.game.test

TestInputAutomationCaptureWorker.jclass <- JR.newClass("TestInputAutomationCaptureWorker", function() AbstractInputAutomationWorker.jclass, function() list(),
    list(logUtil = NULL, genericProfileActions = NULL, MESSAGE = NULL, PROCESS_DATA_WORKER_RESULTS = NULL, IMAGE_AVAILABLE_SO_PROCESSING = NULL, IMAGE_NOT_AVAILABLE = NULL), FALSE)
TestInputAutomationCaptureWorker.jclinitDone <- FALSE
TestInputAutomationCaptureWorker.jclinit <- function() {
    if (!TestInputAutomationCaptureWorker.jclinitDone) {
        TestInputAutomationCaptureWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TestInputAutomationCaptureWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$MESSAGE <- "GenericInputAutomationCaptureWorker"
    this$PROCESS_DATA_WORKER_RESULTS <- "processDataWorkerResults"
    this$IMAGE_AVAILABLE_SO_PROCESSING <- "Image Available so processing"
    this$IMAGE_NOT_AVAILABLE <- "Image Not Available"
    invisible(NULL)
}

TestInputAutomationCaptureWorker.jinit_4 <- function(this, inputAutomationActionInterface, genericProfileActions, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface) {
        AbstractInputAutomationWorker.jinit_1(this, inputAutomationActionInterface)
        TestInputAutomationCaptureWorker.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", this$MESSAGE, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_setGenericProfileActions_1", genericProfileActions)
    invisible(this)
}
TestInputAutomationCaptureWorker.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(TestInputAutomationCaptureWorker.jclass); TestInputAutomationCaptureWorker.jinit_4(this, jp1, jp2, jp3, jp4); this }

TestInputAutomationCaptureWorker.jvm_processDataWorkerResults_0 <- function(this) {
        cacheInterface <- CapturedBufferedImagesCacheSingleton.jm_getInstance_0()
        if (JR.send(JR.send(cacheInterface, "jm_keySet_0"), "jm_size_0") > 0) {
            JR.send(this$logUtil, "jm_putF_3", this$IMAGE_AVAILABLE_SO_PROCESSING, this, this$PROCESS_DATA_WORKER_RESULTS)
            anyType <- JR.aget(JR.send(JR.send(cacheInterface, "jm_keySet_0"), "jm_toArray_0"), 0)
            hashMap <- JR.send(JR.send(this, "jm_getGenericProfileActions_0"), "jm_getHashMap_0")
            set <- JR.send(hashMap, "jm_keySet_0")
            actionNameArray <- JR.send(set, "jm_toArray_0")
            size <- JR.alength(actionNameArray)
            {
                index <- 0
                while (index < size) {
                actionNameString <- JR.aget(actionNameArray, index)
                genericProfileAction <- JR.send(hashMap, "jm_get_1", actionNameString)
                genericProfileActionScript <- JR.send(genericProfileAction, "jm_getGenericProfileActionScript_0")
                vector <- JR.send(genericProfileActionScript, "jm_getProfileActionConditionInterfaceVector_0")
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(cacheInterface, "jm_get_1", anyType)
        } else {
            JR.send(this$logUtil, "jm_putF_3", this$IMAGE_NOT_AVAILABLE, this, this$PROCESS_DATA_WORKER_RESULTS)
        }
}
JR.defineMethod(TestInputAutomationCaptureWorker.jclass, "jm_processDataWorkerResults_0", TestInputAutomationCaptureWorker.jvm_processDataWorkerResults_0)

TestInputAutomationCaptureWorker.jvm_process_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "PROCESS"))
        JR.send(this, "jm_startDataWorkers_0")
        JR.send(this, "jm_processDataWorkerResults_0")
}
JR.defineMethod(TestInputAutomationCaptureWorker.jclass, "jm_process_0", TestInputAutomationCaptureWorker.jvm_process_0)

TestInputAutomationCaptureWorker.jvm_getGenericProfileActions_0 <- function(this) {
        return(this$genericProfileActions)
}
JR.defineMethod(TestInputAutomationCaptureWorker.jclass, "jm_getGenericProfileActions_0", TestInputAutomationCaptureWorker.jvm_getGenericProfileActions_0)

TestInputAutomationCaptureWorker.jvm_setGenericProfileActions_1 <- function(this, genericProfileActions) {
        this$genericProfileActions <- genericProfileActions
}
JR.defineMethod(TestInputAutomationCaptureWorker.jclass, "jm_setGenericProfileActions_1", TestInputAutomationCaptureWorker.jvm_setGenericProfileActions_1)



