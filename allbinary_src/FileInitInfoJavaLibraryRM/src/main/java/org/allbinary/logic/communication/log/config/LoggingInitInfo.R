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
LoggingInitInfo.jcell_INITFILENAME <- NULL
LoggingInitInfo.jcell_PACKAGE <- NULL
LoggingInitInfo.jcell_logConfigInfoList <- NULL
LoggingInitInfo.jcell_hasRead <- FALSE
LoggingInitInfo.jclinitDone <- FALSE
LoggingInitInfo.jclinit <- function() {
    if (!LoggingInitInfo.jclinitDone) {
        LoggingInitInfo.jclinitDone <<- TRUE
        LoggingInitInfo.jcell_INITFILENAME <<- "logConfig.xml"
        LoggingInitInfo.jcell_PACKAGE <<- JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH")
        LoggingInitInfo.jcell_logConfigInfoList <<- NULL
        LoggingInitInfo.jcell_hasRead <<- FALSE
    }
    invisible(NULL)
}
LoggingInitInfo.jstatic_INITFILENAME <- function() { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_INITFILENAME }
LoggingInitInfo.jsetstatic_INITFILENAME <- function(jvalue) { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_INITFILENAME <<- jvalue; invisible(jvalue) }
LoggingInitInfo.jstatic_PACKAGE <- function() { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_PACKAGE }
LoggingInitInfo.jsetstatic_PACKAGE <- function(jvalue) { LoggingInitInfo.jclinit(); LoggingInitInfo.jcell_PACKAGE <<- jvalue; invisible(jvalue) }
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

LoggingInitInfo.jm_getDoc_0 <- function() {
        path <- JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(LoggingInitInfo.jstatic_PACKAGE()))
        FILEABPATH <- AbPath.jnew_2(path, LoggingInitInfo.jstatic_INITFILENAME())
        file <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
        document <- DomDocumentHelper.jm_create_1(AbFileLocalInputStream.jnew_1(file))
        return(document)
}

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
            document <- LoggingInitInfo.jm_getDoc_0()
            logConfigsNodeList <- JR.send(document, "jm_getElementsByTagName_1", JR.get(LogConfigsData.jm_getInstance_0(), "NAME"))
            logConfigsNode <- JR.send(logConfigsNodeList, "jm_item_1", 0)
            logConfigNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(LogConfigData.jm_getInstance_0(), "NAME"), JR.send(logConfigsNode, "jm_getChildNodes_0"))
            LoggingInitInfo.jsetstatic_logConfigInfoList(BasicArrayListD.jnew_0())
            size <- JR.send(logConfigNodeVector, "jm_size_0")
            {
                i <- 0
                while (i < size) {
                node <- JR.send(logConfigNodeVector, "jm_get_1", i)
                logConfigInfo <- LogConfig.jnew_1(node)
                JR.send(LoggingInitInfo.jstatic_logConfigInfoList(), "jm_add_1", logConfigInfo)
                    i <- JR.i32(i + 1)
                }
            }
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

LoggingInitInfo.jm_set_1 <- function(logConfigInfoVector) {
        LoggingInitInfo.jsetstatic_logConfigInfoList(logConfigInfoVector)
}

LoggingInitInfo.jm_get_0 <- function() {
        LoggingInitInfo.jm_updateIfNeeded_0()
        return(LoggingInitInfo.jstatic_logConfigInfoList())
}

LoggingInitInfo.jm_getTypeNameList_0 <- function() {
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
            document <- LoggingInitInfo.jm_getDoc_0()
            return(XmlDocumentHelper.jm_toString_1(document))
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



