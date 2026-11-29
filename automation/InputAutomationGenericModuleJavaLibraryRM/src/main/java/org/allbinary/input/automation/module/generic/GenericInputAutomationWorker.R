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

GenericInputAutomationWorker.jclass <- JR.newClass("GenericInputAutomationWorker", function() AbstractInputAutomationWorker.jclass, function() list(),
    list(logUtil = NULL, PROCESS_DATA_WORKER_RESULTS = NULL, lastFrame = NULL, frame = NULL, genericProfile = NULL), FALSE)
GenericInputAutomationWorker.jclinitDone <- FALSE
GenericInputAutomationWorker.jclinit <- function() {
    if (!GenericInputAutomationWorker.jclinitDone) {
        GenericInputAutomationWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericInputAutomationWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$PROCESS_DATA_WORKER_RESULTS <- "processDataWorkerResults"
    this$lastFrame <- JR.i32(-1)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericInputAutomationWorker.jinit_4 <- function(this, inputAutomationActionInterface, genericProfile, motionRectangleConstraintsInterface, imageComparatorConstraintsInterface) {
        AbstractInputAutomationWorker.jinit_1(this, inputAutomationActionInterface)
        GenericInputAutomationWorker.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_setCaptureWorker_1", GenericProfileCaptureWorkerFactory.jm_getInstance_1(genericProfile))
        JR.send(this, "jm_setInputAutomationActionInterface_1", inputAutomationActionInterface)
        JR.send(this, "jm_setImageComparisonWorker_1", ImageComparisonWorker.jnew_1(imageComparatorConstraintsInterface))
        JR.send(this, "jm_setMotionRectanglesWorker_1", MotionRectanglesWorker.jnew_1(motionRectangleConstraintsInterface))
        JR.send(this, "jm_setGenericProfile_1", genericProfile)
        vector <- JR.send(JR.send(this, "jm_getGenericProfile_0"), "jm_getGenericProfileDataWorkerTypeVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            genericProfileDataWorkerType <- JR.send(vector, "jm_get_1", index)
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Adding Listener: ", JR.str(genericProfileDataWorkerType)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_COMPARISON())) {
                JR.send(JR.send(this, "jm_getCaptureWorker_0"), "jm_addListenerInterface_1", JR.send(this, "jm_getImageComparisonWorker_0"))
            } else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_MOTION())) {
                JR.send(JR.send(this, "jm_getImageComparisonWorker_0"), "jm_addListenerInterface_1", JR.send(this, "jm_getMotionRectanglesWorker_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
GenericInputAutomationWorker.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GenericInputAutomationWorker.jclass); GenericInputAutomationWorker.jinit_4(this, jp1, jp2, jp3, jp4); this }

GenericInputAutomationWorker.jvm_processDataWorkerResults_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$PROCESS_DATA_WORKER_RESULTS)
        JR.send(this, "jm_waitForDataWorkers_0")
        cacheInterface <- CapturedBufferedImagesCacheSingleton.jm_getInstance_0()
        keyArray <- JR.send(JR.send(cacheInterface, "jm_keySet_0"), "jm_toArray_0")
        if (JR.alength(keyArray) > 0) {
            JR.send(this$logUtil, "jm_putF_3", "Image Available", this, this$PROCESS_DATA_WORKER_RESULTS)
            JR.send(this, "jm_setFrame_1", JR.aget(keyArray, JR.i32(JR.alength(keyArray) - 1)))
            if (JR.send(this, "jm_getFrame_0") > this$lastFrame) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Processing new frame: ", JR.str(JR.send(this, "jm_getFrame_0"))), this, this$PROCESS_DATA_WORKER_RESULTS)
                hashMap <- JR.send(JR.send(JR.send(this, "jm_getGenericProfile_0"), "jm_getGenericProfileActions_0"), "jm_getHashMap_0")
                set <- JR.send(hashMap, "jm_keySet_0")
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Processing ", JR.str(JR.send(set, "jm_size_0")))), "Actions"), this, this$PROCESS_DATA_WORKER_RESULTS)
                actionNameArray <- JR.send(set, "jm_toArray_0")
                size <- JR.alength(actionNameArray)
                {
                    index <- 0
                    while (index < size) {
                    actionNameString <- JR.aget(actionNameArray, index)
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Processing Action: ", JR.str(actionNameString)), this, this$PROCESS_DATA_WORKER_RESULTS)
                    genericProfileAction <- JR.send(hashMap, "jm_get_1", actionNameString)
                    genericProfileActionScript <- JR.send(genericProfileAction, "jm_getGenericProfileActionScript_0")
                    vector <- JR.send(genericProfileActionScript, "jm_getProfileActionConditionInterfaceVector_0")
                    CaptureWorkerUtil.jm_processProfileActionConditions_2(vector, JR.send(this, "jm_getFrame_0"))
                        index <- JR.i32(index + 1)
                    }
                }
                this$lastFrame <- JR.send(this, "jm_getFrame_0")
            }
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Image Not Available", this, this$PROCESS_DATA_WORKER_RESULTS)
        }
}
JR.defineMethod(GenericInputAutomationWorker.jclass, "jm_processDataWorkerResults_0", GenericInputAutomationWorker.jvm_processDataWorkerResults_0)

GenericInputAutomationWorker.jvm_process_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "PROCESS"))
        JR.send(this, "jm_startDataWorkers_0")
        JR.send(this, "jm_processDataWorkerResults_0")
}
JR.defineMethod(GenericInputAutomationWorker.jclass, "jm_process_0", GenericInputAutomationWorker.jvm_process_0)

GenericInputAutomationWorker.jvm_getGenericProfile_0 <- function(this) {
        return(this$genericProfile)
}
JR.defineMethod(GenericInputAutomationWorker.jclass, "jm_getGenericProfile_0", GenericInputAutomationWorker.jvm_getGenericProfile_0)

GenericInputAutomationWorker.jvm_setGenericProfile_1 <- function(this, genericProfile) {
        this$genericProfile <- genericProfile
}
JR.defineMethod(GenericInputAutomationWorker.jclass, "jm_setGenericProfile_1", GenericInputAutomationWorker.jvm_setGenericProfile_1)

GenericInputAutomationWorker.jvm_getFrame_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(GenericInputAutomationWorker.jclass, "jm_getFrame_0", GenericInputAutomationWorker.jvm_getFrame_0)

GenericInputAutomationWorker.jvm_setFrame_1 <- function(this, frame) {
        this$frame <- frame
}
JR.defineMethod(GenericInputAutomationWorker.jclass, "jm_setFrame_1", GenericInputAutomationWorker.jvm_setFrame_1)



