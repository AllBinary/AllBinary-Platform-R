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
# package org.allbinary.logic.communication.log.config.type

LogConfigTypes.jclass <- JR.newClass("LogConfigTypes", function() JObject.jclass, function() list(),
    list(), FALSE)
LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION <- NULL
LogConfigTypes.jcell_LOGGING <- NULL
LogConfigTypes.jclinitDone <- FALSE
LogConfigTypes.jclinit <- function() {
    if (!LogConfigTypes.jclinitDone) {
        LogConfigTypes.jclinitDone <<- TRUE
        LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION <<- "in JSP Not In Function"
        LogConfigTypes.jcell_LOGGING <<- BasicArrayListD.jnew_0()
        (function() {
        LogConfigTypes.jm_init_0()
        })()
    }
    invisible(NULL)
}
LogConfigTypes.jstatic_JSP_ERROR_NO_FUNCTION <- function() { LogConfigTypes.jclinit(); LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION }
LogConfigTypes.jsetstatic_JSP_ERROR_NO_FUNCTION <- function(jvalue) { LogConfigTypes.jclinit(); LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION <<- jvalue; invisible(jvalue) }
LogConfigTypes.jstatic_LOGGING <- function() { LogConfigTypes.jclinit(); LogConfigTypes.jcell_LOGGING }
LogConfigTypes.jsetstatic_LOGGING <- function(jvalue) { LogConfigTypes.jclinit(); LogConfigTypes.jcell_LOGGING <<- jvalue; invisible(jvalue) }

LogConfigTypes.jfields <- function(this) {
    invisible(NULL)
}

LogConfigTypes.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypes.jfields(this)
    invisible(this)
}
LogConfigTypes.jnew_0 <- function() { this <- JR.newObject(LogConfigTypes.jclass); LogConfigTypes.jinit_0(this); this }

LogConfigTypes.jm_init_0 <- function() {
        jcaught1 <- tryCatch({
            PreLogUtil.jm_put_3("Initialize LogconfigTypes", "LogConfigTypes", "init()")
            LogConfigTypeFactory.jm_getInstance_0()
            loggingInitInfo <- LoggingInitInfo.jnew_0()
            logConfigTypeVector <- JR.send(loggingInitInfo, "jm_getTypeList_0")
            PreLogUtil.jm_put_3(JR.concat("Number Of Log Configs: ", JR.str(JR.send(loggingInitInfo, "jm_getNumberOfLogConfigs_0"))), "LogConfigTypes", "init()")
            PreLogUtil.jm_put_3(JR.concat("Number Of Log Config Type Names: ", JR.str(JR.send(logConfigTypeVector, "jm_size_0"))), "LogConfigTypes", "init()")
            JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_addAllList_1", logConfigTypeVector)
            JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_add_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "NETBEANS_MODULE"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putSE_4("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", e)
            } else JR.throw(jcaught1)
        }
}

LogConfigTypes.jm_getInstance_1 <- function(node) {
        nameValueNode <- DomSearchHelper.jm_getNode_2(JR.get(LogConfigTypeData.jm_getInstance_0(), "NAME"), JR.send(node, "jm_getChildNodes_0"))
        name <- DomNodeHelper.jm_getTextNodeValue_1(nameValueNode)
        descriptionValueNode <- DomSearchHelper.jm_getNodeNoThrow_2(JR.get(LogConfigTypeData.jm_getInstance_0(), "DESCRIPTION"), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(descriptionValueNode)) {
            description <- DomNodeHelper.jm_getTextNodeValue_1(descriptionValueNode)
        }
        availableLogConfigTypes <- LogConfigType.jstatic_availableLogConfigTypes()
        size <- JR.send(availableLogConfigTypes, "jm_size_0")
        logConfigType <- NULL
        {
            index <- 0
            while (index < size) {
            logConfigType <- JR.send(availableLogConfigTypes, "jm_get_1", index)
            if (JR.send(JR.send(logConfigType, "jm_getName_0"), "jm_compareTo_1", name) == 0) {
                return(logConfigType)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.concat("No Such LogConfigType: ", JR.str(name))))
}



