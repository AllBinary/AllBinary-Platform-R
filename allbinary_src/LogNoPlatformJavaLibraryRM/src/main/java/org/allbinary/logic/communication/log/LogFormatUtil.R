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

#NoPlatform
LogFormatUtil.jclass <- JR.newClass("LogFormatUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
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
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LogFormatUtil.jclass, "jm_get_4", LogFormatUtil.jvm_get_4)

LogFormatUtil.jvm_getS_3 <- function(this, className, functionName, specialMessage) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LogFormatUtil.jclass, "jm_getS_3", LogFormatUtil.jvm_getS_3)

LogFormatUtil.jvm_getO_1 <- function(this, exception) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LogFormatUtil.jclass, "jm_getO_1", LogFormatUtil.jvm_getO_1)



