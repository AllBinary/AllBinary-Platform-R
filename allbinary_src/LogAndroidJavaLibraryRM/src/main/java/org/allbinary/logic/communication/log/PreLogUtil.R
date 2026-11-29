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
PreLogUtil.jcell_LABEL <- NULL
PreLogUtil.jclinitDone <- FALSE
PreLogUtil.jclinit <- function() {
    if (!PreLogUtil.jclinitDone) {
        PreLogUtil.jclinitDone <<- TRUE
        PreLogUtil.jcell_LABEL <<- "org.allbinary"
    }
    invisible(NULL)
}
PreLogUtil.jstatic_LABEL <- function() { PreLogUtil.jclinit(); PreLogUtil.jcell_LABEL }
PreLogUtil.jsetstatic_LABEL <- function(jvalue) { PreLogUtil.jclinit(); PreLogUtil.jcell_LABEL <<- jvalue; invisible(jvalue) }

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
        className <- PreLogUtil.jstatic_LABEL()
        actualClassName <- JR.className(anyType)
        if (!is.null(actualClassName)) {
            className <- actualClassName
        }
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
        JR.send(JR.get(android.jstatic_util(), "Log"), "jm_i_2", PreLogUtil.jstatic_LABEL(), message)
}

PreLogUtil.jm_putS_3 <- function(specialMessage, className, functionName) {
        PreLogUtil.jm_putSE_4(specialMessage, className, functionName, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}

PreLogUtil.jm_putSE_4 <- function(specialMessage, className, functionName, exception) {
        message <- JR.send(LogFormatUtil.jm_getInstance_0(), "jm_get_4", className, functionName, specialMessage, exception)
        JR.send(JR.get(android.jstatic_util(), "Log"), "jm_i_2", className, message)
}



