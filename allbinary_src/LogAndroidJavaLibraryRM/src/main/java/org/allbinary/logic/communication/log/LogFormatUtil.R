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
LogFormatUtil.jclass <- JR.newClass("LogFormatUtil", function() JObject.jclass, function() list(),
    list(timeStampUtil = NULL, commonSeps = NULL, NONE = NULL, LOG_ERROR = NULL, EMPTY = NULL, STACK_TRACE = NULL, TIME = NULL, CLASS_NAME = NULL, FUNCTION_CALL = NULL, SPECIAL_MESSAGE = NULL, stringUtil = NULL, exceptionUtil = NULL, nullUtil = NULL), FALSE)
LogFormatUtil.jcell_instance <- NULL
LogFormatUtil.jclinitDone <- FALSE
LogFormatUtil.jclinit <- function() {
    if (!LogFormatUtil.jclinitDone) {
        LogFormatUtil.jclinitDone <<- TRUE
        LogFormatUtil.jcell_instance <<- LogFormatUtil.jnew_0()
    }
    invisible(NULL)
}
LogFormatUtil.jstatic_instance <- function() { LogFormatUtil.jclinit(); LogFormatUtil.jcell_instance }
LogFormatUtil.jsetstatic_instance <- function(jvalue) { LogFormatUtil.jclinit(); LogFormatUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LogFormatUtil.jfields <- function(this) {
    this$timeStampUtil <- TimeStampUtil.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$NONE <- "None"
    this$LOG_ERROR <- "\nLog-Error: "
    this$EMPTY <- "Empty"
    this$STACK_TRACE <- "\nStack Trace: "
    this$TIME <- "Time: "
    this$CLASS_NAME <- JR.get(this$commonSeps, "SPACE")
    this$FUNCTION_CALL <- JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP")
    this$SPECIAL_MESSAGE <- "> "
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$exceptionUtil <- ExceptionUtil.jm_getInstance_0()
    this$nullUtil <- NullUtil.jm_getInstance_0()
    invisible(NULL)
}

LogFormatUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogFormatUtil.jfields(this)
    invisible(this)
}
LogFormatUtil.jnew_0 <- function() { this <- JR.newObject(LogFormatUtil.jclass); LogFormatUtil.jinit_0(this); this }

LogFormatUtil.jm_getInstance_0 <- function() {
        return(LogFormatUtil.jstatic_instance())
}

LogFormatUtil.jvm_get_4 <- function(this, className, functionName, specialMessage, exception) {
        stringBuffer <- JR.send(this, "jm_getF_2", className, functionName)
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getO_1", exception))
        JR.send(stringBuffer, "jm_append_1", this$SPECIAL_MESSAGE)
        JR.send(stringBuffer, "jm_append_1", specialMessage)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "NEW_LINE"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(LogFormatUtil.jclass, "jm_get_4", LogFormatUtil.jvm_get_4)

LogFormatUtil.jvm_getS_3 <- function(this, className, functionName, specialMessage) {
        stringBuffer <- JR.send(this, "jm_getF_2", className, functionName)
        JR.send(stringBuffer, "jm_append_1", this$SPECIAL_MESSAGE)
        JR.send(stringBuffer, "jm_append_1", specialMessage)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "NEW_LINE"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(LogFormatUtil.jclass, "jm_getS_3", LogFormatUtil.jvm_getS_3)

LogFormatUtil.jvm_getF_2 <- function(this, className, functionName) {
        if (is.null(functionName)) {
            functionName <- this$NONE
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$TIME)
        JR.send(stringBuffer, "jm_append_1", JR.send(this$timeStampUtil, "jm_getAsString_0"))
        JR.send(stringBuffer, "jm_append_1", this$CLASS_NAME)
        JR.send(stringBuffer, "jm_append_1", className)
        JR.send(stringBuffer, "jm_append_1", this$FUNCTION_CALL)
        JR.send(stringBuffer, "jm_append_1", functionName)
        return(stringBuffer)
}
JR.defineMethod(LogFormatUtil.jclass, "jm_getF_2", LogFormatUtil.jvm_getF_2)

LogFormatUtil.jvm_getO_1 <- function(this, exception) {
        if (!JR.same(exception, JR.get(this$nullUtil, "NULL_OBJECT"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$LOG_ERROR)
            exceptionAsString <- JR.toString(exception)
            if (!is.null(exceptionAsString)) {
                JR.send(stringBuffer, "jm_append_1", exceptionAsString)
            } else {
                JR.send(stringBuffer, "jm_append_1", this$EMPTY)
            }
            JR.send(stringBuffer, "jm_append_1", this$STACK_TRACE)
            if (!JR.same(exception, JR.get(this$nullUtil, "NULL_OBJECT"))) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$exceptionUtil, "jm_getStackTrace_1", exception))
            } else {
                JR.send(stringBuffer, "jm_append_1", JR.get(this$stringUtil, "NULL_STRING"))
            }
            return(JR.toString(stringBuffer))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}
JR.defineMethod(LogFormatUtil.jclass, "jm_getO_1", LogFormatUtil.jvm_getO_1)



