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
LogFactory.jclass <- JR.newClass("LogFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
LogFactory.jcell_LOG <- NULL
LogFactory.jclinitDone <- FALSE
LogFactory.jclinit <- function() {
    if (!LogFactory.jclinitDone) {
        LogFactory.jclinitDone <<- TRUE
        LogFactory.jcell_LOG <<- Log.jnew_4(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
    }
    invisible(NULL)
}
LogFactory.jstatic_LOG <- function() { LogFactory.jclinit(); LogFactory.jcell_LOG }
LogFactory.jsetstatic_LOG <- function(jvalue) { LogFactory.jclinit(); LogFactory.jcell_LOG <<- jvalue; invisible(jvalue) }

LogFactory.jfields <- function(this) {
    invisible(NULL)
}
LogFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogFactory.jfields(this)
    invisible(this)
}
LogFactory.jnew_0 <- function() { this <- JR.newObject(LogFactory.jclass); LogFactory.jinit_0(this); this }

LogFactory.jm_getInstanceD_0 <- function() {
        stringUtil <- StringUtil.jm_getInstance_0()
        nullUtil <- NullUtil.jm_getInstance_0()
        return(Log.jnew_4(JR.get(stringUtil, "EMPTY_STRING"), JR.get(nullUtil, "NULL_OBJECT"), JR.get(stringUtil, "EMPTY_STRING"), JR.get(nullUtil, "NULL_OBJECT")))
}

LogFactory.jm_getInstance_4 <- function(specialMessage, anyType, functionName, exception) {
        return(Log.jnew_4(specialMessage, anyType, functionName, exception))
}

LogFactory.jm_getInstanceF_3 <- function(specialMessage, anyType, functionName) {
        return(LogFactory.jstatic_LOG())
}



