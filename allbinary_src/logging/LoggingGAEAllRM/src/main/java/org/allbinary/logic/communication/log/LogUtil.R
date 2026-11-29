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
    list(logger = NULL, logFormatUtil = NULL), FALSE)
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
    this$logger <- Logger.jm_getLogger_1(JR.send("LogUtil", "jm_getName_0"))
    this$logFormatUtil <- LogFormatUtil.jm_getInstance_0()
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
        JR.send(this, "jm_put_4", specialMessage, anyType, functionName, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(LogUtil.jclass, "jm_putF_3", LogUtil.jvm_putF_3)

LogUtil.jvm_putFS_3 <- function(this, specialMessage, className, functionName) {
        JR.send(this, "jm_putS_4", specialMessage, className, functionName, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(LogUtil.jclass, "jm_putFS_3", LogUtil.jvm_putFS_3)

LogUtil.jvm_put_4 <- function(this, specialMessage, anyType, functionName, exception) {
        jcaught1 <- tryCatch({
            className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
            clazz <- JR.className(anyType)
            if (!is.null(JR.send(clazz, "jm_getName_0"))) {
                className <- JR.send(clazz, "jm_getName_0")
            }
            message <- JR.send(this$logFormatUtil, "jm_getS_3", className, functionName, specialMessage)
            if (!is.null(exception)) {
                JR.send(this$logger, "jm_log_3", Level.jstatic_SEVERE(), message, exception)
            } else {
                JR.send(this$logger, "jm_log_2", Level.jstatic_INFO(), message)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LogUtil.jclass, "jm_put_4", LogUtil.jvm_put_4)

LogUtil.jvm_putS_4 <- function(this, specialMessage, className, functionName, exception) {
        jcaught1 <- tryCatch({
            message <- JR.send(this$logFormatUtil, "jm_getS_3", className, functionName, specialMessage)
            if (!is.null(exception)) {
                JR.send(this$logger, "jm_log_3", Level.jstatic_SEVERE(), message, exception)
            } else {
                JR.send(this$logger, "jm_log_2", Level.jstatic_INFO(), message)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LogUtil.jclass, "jm_putS_4", LogUtil.jvm_putS_4)



