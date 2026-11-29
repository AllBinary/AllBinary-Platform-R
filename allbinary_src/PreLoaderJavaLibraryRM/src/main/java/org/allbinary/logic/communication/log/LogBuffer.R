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
# package org.allbinary.logic.communication.log

LogBuffer.jclass <- JR.newClass("LogBuffer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, logEntryVector = NULL), FALSE)
LogBuffer.jclinitDone <- FALSE
LogBuffer.jclinit <- function() {
    if (!LogBuffer.jclinitDone) {
        LogBuffer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogBuffer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

LogBuffer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogBuffer.jfields(this)
        this$logEntryVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
LogBuffer.jnew_0 <- function() { this <- JR.newObject(LogBuffer.jclass); LogBuffer.jinit_0(this); this }

LogBuffer.jvm_add_1 <- function(this, log) {
        JR.send(this$logEntryVector, "jm_add_1", log)
}
JR.defineMethod(LogBuffer.jclass, "jm_add_1", LogBuffer.jvm_add_1)

LogBuffer.jvm_logAll_0 <- function(this) {
        size <- JR.send(this$logEntryVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            log <- JR.send(this$logEntryVector, "jm_get_1", index)
            JR.send(this$logUtil, "jm_putL_1", log)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(LogBuffer.jclass, "jm_logAll_0", LogBuffer.jvm_logAll_0)



