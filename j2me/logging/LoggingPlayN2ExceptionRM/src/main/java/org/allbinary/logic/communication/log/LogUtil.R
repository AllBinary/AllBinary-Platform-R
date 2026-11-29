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
    list(logFormatUtil = NULL, LOG_SUCCESS = NULL), FALSE)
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
    this$logFormatUtil <- LogFormatUtil.jm_getInstance_0()
    this$LOG_SUCCESS <- "org.allbinary: "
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
        if (is.null(log)) {
            return(invisible(NULL))
        }
        specialMessage <- JR.send(log, "jm_getSpecialMessage_0")
        anyType <- JR.send(log, "jm_getObject_0")
        functionName <- JR.send(log, "jm_getFunctionName_0")
        exception <- JR.send(log, "jm_getThrowable_0")
        JR.send(this, "jm_put_4", specialMessage, anyType, functionName, exception)
}
JR.defineMethod(LogUtil.jclass, "jm_putL_1", LogUtil.jvm_putL_1)

LogUtil.jvm_putF_3 <- function(this, specialMessage, anyType, functionName) {
        className <- PreLogUtil.jm_getClassName_1(anyType)
        if (is.null(className)) {
            className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        }
        message <- JR.send(this$logFormatUtil, "jm_getS_3", className, functionName, specialMessage)
        playN <- PlayN.jm_getInstance_0()
        JR.send(JR.send(playN, "jm_log_0"), "jm_debug_1", JR.concat(JR.str(this$LOG_SUCCESS), JR.str(message)))
}
JR.defineMethod(LogUtil.jclass, "jm_putF_3", LogUtil.jvm_putF_3)

LogUtil.jvm_putFS_3 <- function(this, specialMessage, className, functionName) {
        message <- JR.send(this$logFormatUtil, "jm_getS_3", className, functionName, specialMessage)
        playN <- PlayN.jm_getInstance_0()
        JR.send(JR.send(playN, "jm_log_0"), "jm_debug_1", JR.concat(JR.str(this$LOG_SUCCESS), JR.str(message)))
}
JR.defineMethod(LogUtil.jclass, "jm_putFS_3", LogUtil.jvm_putFS_3)

LogUtil.jvm_put_4 <- function(this, specialMessage, anyType, functionName, exception) {
        className <- PreLogUtil.jm_getClassName_1(anyType)
        if (is.null(className)) {
            className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        }
        message <- JR.send(this$logFormatUtil, "jm_get_4", className, functionName, specialMessage, exception)
        playN <- PlayN.jm_getInstance_0()
        if (!is.null(exception)) {
            JR.send(JR.send(playN, "jm_log_0"), "jm_error_2", JR.concat(JR.str(this$LOG_SUCCESS), JR.str(message)), exception)
        } else {
            JR.send(JR.send(playN, "jm_log_0"), "jm_debug_1", JR.concat(JR.str(this$LOG_SUCCESS), JR.str(message)))
        }
}
JR.defineMethod(LogUtil.jclass, "jm_put_4", LogUtil.jvm_put_4)



