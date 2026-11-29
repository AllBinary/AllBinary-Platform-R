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
PreLogUtil.jclass <- JR.newClass("PreLogUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PreLogUtil.jcell_LOG_SUCCESS <- NULL
PreLogUtil.jclinitDone <- FALSE
PreLogUtil.jclinit <- function() {
    if (!PreLogUtil.jclinitDone) {
        PreLogUtil.jclinitDone <<- TRUE
        PreLogUtil.jcell_LOG_SUCCESS <<- "org.allbinary: "
    }
    invisible(NULL)
}
PreLogUtil.jstatic_LOG_SUCCESS <- function() { PreLogUtil.jclinit(); PreLogUtil.jcell_LOG_SUCCESS }
PreLogUtil.jsetstatic_LOG_SUCCESS <- function(jvalue) { PreLogUtil.jclinit(); PreLogUtil.jcell_LOG_SUCCESS <<- jvalue; invisible(jvalue) }

PreLogUtil.jfields <- function(this) {
    invisible(NULL)
}

PreLogUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PreLogUtil.jfields(this)
    invisible(this)
}
PreLogUtil.jnew_0 <- function() { this <- JR.newObject(PreLogUtil.jclass); PreLogUtil.jinit_0(this); this }

PreLogUtil.jm_put_3 <- function(specialMessage, anyType, functionName) {
        className <- PreLogUtil.jm_getClassName_1(anyType)
        if (is.null(className)) {
            className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        }
        className <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", className), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "FORWARD_SLASH")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", anyType)))
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_getS_3", className, functionName, specialMessage)
        JR.send(JR.send(PlayN.jm_getInstance_0(), "jm_log_0"), "jm_debug_1", JR.concat(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()), JR.str(message)))
}

PreLogUtil.jm_putOE_4 <- function(specialMessage, anyType, functionName, exception) {
        className <- PreLogUtil.jm_getClassName_1(anyType)
        if (is.null(className)) {
            className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        }
        className <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", className), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "FORWARD_SLASH")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", anyType)))
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
        JR.send(JR.send(PlayN.jm_getInstance_0(), "jm_log_0"), "jm_error_2", JR.concat(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()), JR.str(message)), exception)
}

PreLogUtil.jm_putS_3 <- function(specialMessage, className, functionName) {
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_getS_3", className, functionName, specialMessage)
        JR.send(JR.send(PlayN.jm_getInstance_0(), "jm_log_0"), "jm_debug_1", JR.concat(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()), JR.str(message)))
}

PreLogUtil.jm_putSE_4 <- function(specialMessage, className, functionName, exception) {
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
        JR.send(JR.send(PlayN.jm_getInstance_0(), "jm_log_0"), "jm_error_2", JR.concat(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()), JR.str(message)), exception)
}

PreLogUtil.jm_getClassName_1 <- function(anyType) JR.throw(AbstractMethodError.jnew_1("getClassName"))



