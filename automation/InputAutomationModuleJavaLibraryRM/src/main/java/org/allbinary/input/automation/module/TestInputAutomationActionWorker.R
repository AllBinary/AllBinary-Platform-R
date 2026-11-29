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

TestInputAutomationActionWorker.jclass <- JR.newClass("TestInputAutomationActionWorker", function() AbstractInputAutomationWorker.jclass, function() list(),
    list(logUtil = NULL, sleep = 0), FALSE)
TestInputAutomationActionWorker.jclinitDone <- FALSE
TestInputAutomationActionWorker.jclinit <- function() {
    if (!TestInputAutomationActionWorker.jclinitDone) {
        TestInputAutomationActionWorker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TestInputAutomationActionWorker.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TestInputAutomationActionWorker.jinit_4 <- function(this, sleep, inputAutomationActionInterface, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface) {
        AbstractInputAutomationWorker.jinit_1(this, inputAutomationActionInterface)
        TestInputAutomationActionWorker.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", "BasicTestAttackWorder", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$sleep <- sleep
    invisible(this)
}
TestInputAutomationActionWorker.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(TestInputAutomationActionWorker.jclass); TestInputAutomationActionWorker.jinit_4(this, jp1, jp2, jp3, jp4); this }

TestInputAutomationActionWorker.jvm_processBetweenWorkers_0 <- function(this) {
        Thread.jm_sleep_1(2000)
}
JR.defineMethod(TestInputAutomationActionWorker.jclass, "jm_processBetweenWorkers_0", TestInputAutomationActionWorker.jvm_processBetweenWorkers_0)

TestInputAutomationActionWorker.jvm_process_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "PROCESS"))
        hashtable <- JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_0")
        set <- JR.send(hashtable, "jm_keySet_0")
        inputTypeNameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(inputTypeNameArray)
        {
            index <- 0
            while (index < size) {
            inputTypeNameString <- JR.aget(inputTypeNameArray, index)
            robot <- JR.send(hashtable, "jm_get_1", inputTypeNameString)
            if (this$sleep > 0) {
                Thread.jm_sleep_1(this$sleep)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TestInputAutomationActionWorker.jclass, "jm_process_0", TestInputAutomationActionWorker.jvm_process_0)



