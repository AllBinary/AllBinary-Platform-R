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

LogData.jclass <- JR.newClass("LogData", function() JObject.jclass, function() list(),
    list(MAX = 0, extension = NULL, backupFileExt = NULL, ALLBINARY = NULL, NAME = NULL, DESCRIPTION = NULL), FALSE)
LogData.jclinitDone <- FALSE
LogData.jclinit <- function() {
    if (!LogData.jclinitDone) {
        LogData.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogData.jfields <- function(this) {
    this$MAX <- 5000000
    this$extension <- "log"
    this$backupFileExt <- JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")), "bak")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")))), "txt")
    this$ALLBINARY <- "allbinary"
    this$NAME <- "LOG_NAME"
    this$DESCRIPTION <- "LOG_DESCRIPTION"
    invisible(NULL)
}
LogData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogData.jfields(this)
    invisible(this)
}
LogData.jnew_0 <- function() { this <- JR.newObject(LogData.jclass); LogData.jinit_0(this); this }



