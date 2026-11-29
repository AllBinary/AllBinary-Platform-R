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

#ActualPlatform
LogUtil.jclass <- JR.newClass("LogUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LogUtil.jcell_instance <- NULL
LogUtil.jclinitDone <- FALSE
LogUtil.jclinit <- function() {
    if (!LogUtil.jclinitDone) {
        LogUtil.jclinitDone <<- TRUE
        LogUtil.jcell_instance <<- LogUtil.jnew_0()
    }
    invisible(NULL)
}
LogUtil.jstatic_instance <- function() { LogUtil.jclinit(); LogUtil.jcell_instance }
LogUtil.jsetstatic_instance <- function(jvalue) { LogUtil.jclinit(); LogUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LogUtil.jfields <- function(this) {
    invisible(NULL)
}

LogUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogUtil.jfields(this)
    invisible(this)
}
LogUtil.jnew_0 <- function() { this <- JR.newObject(LogUtil.jclass); LogUtil.jinit_0(this); this }

LogUtil.jm_getInstance_0 <- function() {
        return(LogUtil.jstatic_instance())
}

LogUtil.jvm_putL_1 <- function(this, log) {
        specialMessage <- JR.send(log, "jm_getSpecialMessage_0")
        anyType <- JR.send(log, "jm_getObject_0")
        functionName <- JR.send(log, "jm_getFunctionName_0")
        exception <- JR.send(log, "jm_getThrowable_0")
        JR.send(this, "jm_put_4", specialMessage, anyType, functionName, exception)
}
JR.defineMethod(LogUtil.jclass, "jm_putL_1", LogUtil.jvm_putL_1)

LogUtil.jvm_putF_3 <- function(this, specialMessage, anyType, functionName) {
        FileLog.jm_put_3(specialMessage, anyType, functionName)
}
JR.defineMethod(LogUtil.jclass, "jm_putF_3", LogUtil.jvm_putF_3)

LogUtil.jvm_putFS_3 <- function(this, specialMessage, className, functionName) {
        FileLog.jm_put_3(specialMessage, className, functionName)
}
JR.defineMethod(LogUtil.jclass, "jm_putFS_3", LogUtil.jvm_putFS_3)

LogUtil.jvm_put_4 <- function(this, specialMessage, anyType, functionName, exception) {
        FileLog.jm_put_4(specialMessage, anyType, functionName, exception)
}
JR.defineMethod(LogUtil.jclass, "jm_put_4", LogUtil.jvm_put_4)



