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
    list(MESSAGE = NULL, isFirstException = FALSE, timeDelayHelper = NULL, abeClientInformation = NULL, stringBuffer = NULL), FALSE)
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
    this$MESSAGE <- "message"
    this$isFirstException <- TRUE
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(200000)
    invisible(NULL)
    this$stringBuffer <- StringMaker.jnew_0()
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
}
JR.defineMethod(LogUtil.jclass, "jm_putF_3", LogUtil.jvm_putF_3)

LogUtil.jvm_putFS_3 <- function(this, specialMessage, className, functionName) {
}
JR.defineMethod(LogUtil.jclass, "jm_putFS_3", LogUtil.jvm_putFS_3)

LogUtil.jvm_put_4 <- function(this, specialMessage, anyType, functionName, exception) {
        if (!is.null(exception)) {
            if (JR.send(JR.className(exception), "jm_compareTo_1", JR.send("XmlRpcException", "jm_getName_0")) == 0) {
                return(invisible(NULL))
            }
            if (JR.send(JR.className(exception), "jm_compareTo_1", JR.send("IOException", "jm_getName_0")) == 0) {
                return(invisible(NULL))
            }
            if (this$isFirstException || JR.send(this$timeDelayHelper, "jm_isTimeTNT_0")) {
                className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
                this$isFirstException <- FALSE
                if (!is.null(anyType) && !is.null(JR.className(anyType))) {
                    className <- JR.newString(JR.className(anyType))
                }
                message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
                jcaught1 <- tryCatch({
                    JR.println("Eeeek")
                    if (is.null(this$abeClientInformation)) {
                        JR.throw(RuntimeException.jnew_0())
                    }
                    hashtable <- JR.send(this$abeClientInformation, "jm_toHashtable_0")
                    JR.send(this$stringBuffer, "jm_delete_2", 0, JR.send(this$stringBuffer, "jm_length_0"))
                    JR.send(this$stringBuffer, "jm_append_1", message)
                    JR.send(this$stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                    JR.send(this$stringBuffer, "jm_append_1", JR.send(SpecialMessageUtil.jm_getInstance_0(), "jm_get_0"))
                    JR.send(hashtable, "jm_put_2", this$MESSAGE, JR.toString(this$stringBuffer))
                    JR.send(XmlRpcRemoteLogClient.jnew_1(this$abeClientInformation), "jm_get_1", hashtable)
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Throwable.jclass)) {
                        e <- jcaught1
                    JR.println("Exception")
                    JR.send(e, "jm_printStackTrace_0")
                    } else JR.throw(jcaught1)
                }
            }
        }
}
JR.defineMethod(LogUtil.jclass, "jm_put_4", LogUtil.jvm_put_4)



