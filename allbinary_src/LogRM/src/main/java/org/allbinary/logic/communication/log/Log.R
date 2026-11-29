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

Log.jclass <- JR.newClass("Log", function() JObject.jclass, function() list(),
    list(logFormatUtil = NULL, specialMessage = NULL, anyType = NULL, functionName = NULL, exception = NULL), FALSE)
Log.jclinitDone <- FALSE
Log.jclinit <- function() {
    if (!Log.jclinitDone) {
        Log.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Log.jfields <- function(this) {
    this$logFormatUtil <- LogFormatUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Log.jinit_4 <- function(this, specialMessage, anyType, functionName, exception) {
    JObject.jinit_0(this)
    Log.jfields(this)
        this$specialMessage <- specialMessage
        this$anyType <- anyType
        this$functionName <- functionName
        this$exception <- exception
    invisible(this)
}
Log.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(Log.jclass); Log.jinit_4(this, jp1, jp2, jp3, jp4); this }

Log.jvm_getSpecialMessage_0 <- function(this) {
        return(this$specialMessage)
}
JR.defineMethod(Log.jclass, "jm_getSpecialMessage_0", Log.jvm_getSpecialMessage_0)

Log.jvm_getObject_0 <- function(this) {
        return(this$anyType)
}
JR.defineMethod(Log.jclass, "jm_getObject_0", Log.jvm_getObject_0)

Log.jvm_getFunctionName_0 <- function(this) {
        return(this$functionName)
}
JR.defineMethod(Log.jclass, "jm_getFunctionName_0", Log.jvm_getFunctionName_0)

Log.jvm_getThrowable_0 <- function(this) {
        return(this$exception)
}
JR.defineMethod(Log.jclass, "jm_getThrowable_0", Log.jvm_getThrowable_0)

Log.jvm_toString_0 <- function(this) {
        className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        clazz <- JR.className(this$anyType)
        if (!is.null(JR.send(clazz, "jm_getName_0"))) {
            className <- JR.send(clazz, "jm_getName_0")
        }
        return(JR.send(this$logFormatUtil, "jm_get_4", className, this$functionName, this$specialMessage, this$exception))
}
JR.defineMethod(Log.jclass, "jm_toString_0", Log.jvm_toString_0)



