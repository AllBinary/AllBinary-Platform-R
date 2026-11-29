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
    list(logFormatUtil = NULL), FALSE)
LogUtil.jcell_instance <- NULL
LogUtil.jcell_LOG_SUCCESS <- NULL
LogUtil.jclinitDone <- FALSE
LogUtil.jclinit <- function() {
    if (!LogUtil.jclinitDone) {
        LogUtil.jclinitDone <<- TRUE
        LogUtil.jcell_instance <<- LogUtil.jnew_0()
        LogUtil.jcell_LOG_SUCCESS <<- "org.allbinary: "
    }
    invisible(NULL)
}
LogUtil.jstatic_instance <- function() { LogUtil.jclinit(); LogUtil.jcell_instance }
LogUtil.jsetstatic_instance <- function(jvalue) { LogUtil.jclinit(); LogUtil.jcell_instance <<- jvalue; invisible(jvalue) }
LogUtil.jstatic_LOG_SUCCESS <- function() { LogUtil.jclinit(); LogUtil.jcell_LOG_SUCCESS }
LogUtil.jsetstatic_LOG_SUCCESS <- function(jvalue) { LogUtil.jclinit(); LogUtil.jcell_LOG_SUCCESS <<- jvalue; invisible(jvalue) }

LogUtil.jfields <- function(this) {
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
        className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        if (!is.null(JR.className(anyType))) {
            className <- JR.newString(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.className(anyType)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON")), "jm_append_1", Integer.jm_toHexString_1(JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", anyType)))))
        }
        message <- JR.send(this$logFormatUtil, "jm_getS_3", className, functionName, specialMessage)
        JR.print(JR.str(LogUtil.jstatic_LOG_SUCCESS()))
        JR.println(JR.str(message))
}
JR.defineMethod(LogUtil.jclass, "jm_putF_3", LogUtil.jvm_putF_3)

LogUtil.jvm_putFS_3 <- function(this, specialMessage, className, functionName) {
        className <- JR.newString(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", className), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON")), "jm_append_1", Integer.jm_toHexString_1(JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this$anyType)))))
        message <- JR.send(this$logFormatUtil, "jm_getS_3", className, functionName, specialMessage)
        JR.print(JR.str(LogUtil.jstatic_LOG_SUCCESS()))
        JR.println(JR.str(message))
}
JR.defineMethod(LogUtil.jclass, "jm_putFS_3", LogUtil.jvm_putFS_3)

LogUtil.jvm_put_4 <- function(this, specialMessage, anyType, functionName, exception) {
        className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        if (!is.null(JR.className(anyType))) {
            className <- JR.newString(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.className(anyType)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON")), "jm_append_1", Integer.jm_toHexString_1(JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", anyType)))))
        }
        message <- JR.send(this$logFormatUtil, "jm_get_4", className, functionName, specialMessage, exception)
        JR.print(JR.str(LogUtil.jstatic_LOG_SUCCESS()))
        JR.println(JR.str(message))
}
JR.defineMethod(LogUtil.jclass, "jm_put_4", LogUtil.jvm_put_4)



