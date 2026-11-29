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
# package org.allbinary.logic.communication.log.config

LoggingInitInfo.jclass <- JR.newClass("LoggingInitInfo", function() JObject.jclass, function() list(),
    list(), FALSE)
LoggingInitInfo.jcell_logConfigInfoList <- NULL
LoggingInitInfo.jcell_hasRead <- FALSE
LoggingInitInfo.jclinitDone <- FALSE
LoggingInitInfo.jclinit <- function() {
    if (!LoggingInitInfo.jclinitDone) {
        LoggingInitInfo.jclinitDone <<- TRUE
        LoggingInitInfo.jcell_logConfigInfoList <<- NULL
        LoggingInitInfo.jcell_hasRead <<- FALSE
    }
    invisible(NULL)
}
LoggingInitInfo.jstatic_logConfigInfoList <- function() { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_logConfigInfoList }
LoggingInitInfo.jsetstatic_logConfigInfoList <- function(jvalue) { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_logConfigInfoList <<- jvalue; invisible(jvalue) }
LoggingInitInfo.jstatic_hasRead <- function() { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_hasRead }
LoggingInitInfo.jsetstatic_hasRead <- function(jvalue) { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_hasRead <<- jvalue; invisible(jvalue) }

LoggingInitInfo.jfields <- function(this) {
    invisible(NULL)
}

LoggingInitInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LoggingInitInfo.jfields(this)
    invisible(this)
}
LoggingInitInfo.jnew_0 <- function() { this <- JR.newObject(LoggingInitInfo.jclass); LoggingInitInfo.jinit_0(this); this }

LoggingInitInfo.jm_write_0 <- function() {
        jcaught1 <- tryCatch({
            LoggingInitInfo.jsetstatic_hasRead(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}

LoggingInitInfo.jm_read_0 <- function() {
        jcaught1 <- tryCatch({
            invisible(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}

LoggingInitInfo.jm_setHasRead_1 <- function(value) {
        LoggingInitInfo.jsetstatic_hasRead(value)
}

LoggingInitInfo.jm_updateIfNeeded_0 <- function() {
        if (!LoggingInitInfo.jstatic_hasRead()) {
            LoggingInitInfo.jm_read_0()
            LoggingInitInfo.jsetstatic_hasRead(TRUE)
            if (is.null(LoggingInitInfo.jstatic_logConfigInfoList())) {
                JR.throw(Exception.jnew_1("Read Failed"))
            }
        }
}

LoggingInitInfo.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LoggingInitInfo.jclass, "jm_isValid_0", LoggingInitInfo.jvm_isValid_0)

LoggingInitInfo.jm_set_1 <- function(logConfigInfoList) {
        LoggingInitInfo.jsetstatic_logConfigInfoList(logConfigInfoList)
}

LoggingInitInfo.jm_get_0 <- function() {
        LoggingInitInfo.jm_updateIfNeeded_0()
        return(LoggingInitInfo.jstatic_logConfigInfoList())
}

LoggingInitInfo.jm_getTypeList_0 <- function() {
        LoggingInitInfo.jm_updateIfNeeded_0()
        allLogTypeVector <- BasicArrayListD.jnew_0()
        size <- JR.send(LoggingInitInfo.jstatic_logConfigInfoList(), "jm_size_0")
        {
            index <- 0
            while (index < size) {
            logConfigInfo <- JR.aget(JR.get(LoggingInitInfo.jstatic_logConfigInfoList(), "objectArray"), index)
            logTypeVector <- JR.send(logConfigInfo, "jm_getTypeVector_0")
            if (JR.send(logConfigInfo, "jm_isEnabled_0")) {
                JR.send(allLogTypeVector, "jm_addAllList_1", logTypeVector)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(allLogTypeVector)
}

LoggingInitInfo.jvm_getNumberOfLogConfigs_0 <- function(this) {
        return(JR.send(LoggingInitInfo.jstatic_logConfigInfoList(), "jm_size_0"))
}
JR.defineMethod(LoggingInitInfo.jclass, "jm_getNumberOfLogConfigs_0", LoggingInitInfo.jvm_getNumberOfLogConfigs_0)

LoggingInitInfo.jvm_toString_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return("Error")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LoggingInitInfo.jclass, "jm_toString_0", LoggingInitInfo.jvm_toString_0)



