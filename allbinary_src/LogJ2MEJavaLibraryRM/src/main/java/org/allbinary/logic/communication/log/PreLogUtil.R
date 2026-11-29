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
        PreLogUtil.jm_putOE_4(specialMessage, anyType, functionName, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}

PreLogUtil.jm_putOE_4 <- function(specialMessage, anyType, functionName, exception) {
        className <- JR.get(CommonStrings.jm_getInstance_0(), "EMPTY")
        if (!is.null(JR.className(anyType))) {
            className <- JR.newString(JR.className(anyType))
        }
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
        JR.print(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()))
        JR.println(JR.str(message))
}

PreLogUtil.jm_putS_3 <- function(specialMessage, className, functionName) {
        PreLogUtil.jm_putSE_4(specialMessage, className, functionName, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}

PreLogUtil.jm_putSE_4 <- function(specialMessage, className, functionName, exception) {
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
        JR.print(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()))
        JR.println(JR.str(message))
}

PreLogUtil.jm_getClassName_1 <- function(anyType) {
        return(JR.className(anyType))
}



