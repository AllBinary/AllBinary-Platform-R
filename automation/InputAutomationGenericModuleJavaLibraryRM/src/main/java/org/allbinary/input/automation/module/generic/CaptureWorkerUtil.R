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

CaptureWorkerUtil.jclass <- JR.newClass("CaptureWorkerUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CaptureWorkerUtil.jclinitDone <- FALSE
CaptureWorkerUtil.jclinit <- function() {
    if (!CaptureWorkerUtil.jclinitDone) {
        CaptureWorkerUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CaptureWorkerUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CaptureWorkerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CaptureWorkerUtil.jfields(this)
    invisible(this)
}
CaptureWorkerUtil.jnew_0 <- function() { this <- JR.newObject(CaptureWorkerUtil.jclass); CaptureWorkerUtil.jinit_0(this); this }

CaptureWorkerUtil.jm_processProfileActionConditions_2 <- function(vector, frame) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), "CaptureWorkerUtil", "processProfileActionConditions")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            profileActionConditionInterface <- JR.send(vector, "jm_get_1", index)
            if (JR.send(profileActionConditionInterface, "jm_shouldProcess_1", frame)) {
                JR.send(profileActionConditionInterface, "jm_process_1", frame)
            } else {
                invisible(NULL)
            }
                index <- JR.i32(index + 1)
            }
        }
}



