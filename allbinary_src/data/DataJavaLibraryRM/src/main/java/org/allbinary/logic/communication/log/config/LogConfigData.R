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

LogConfigData.jclass <- JR.newClass("LogConfigData", function() JObject.jclass, function() list(),
    list(NAME = NULL, DESCRIPTION = NULL, FILE = NULL), FALSE)
LogConfigData.jcell_instance <- NULL
LogConfigData.jclinitDone <- FALSE
LogConfigData.jclinit <- function() {
    if (!LogConfigData.jclinitDone) {
        LogConfigData.jclinitDone <<- TRUE
        LogConfigData.jcell_instance <<- LogConfigData.jnew_0()
    }
    invisible(NULL)
}
LogConfigData.jstatic_instance <- function() { LogConfigData.jclinit(); LogConfigData.jcell_instance }
LogConfigData.jsetstatic_instance <- function(jvalue) { LogConfigData.jclinit(); LogConfigData.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigData.jfields <- function(this) {
    this$NAME <- "LOG_CONFIG_NAME"
    this$DESCRIPTION <- "LOG_CONFIG_DESCRIPTION"
    this$FILE <- "LOG_CONFIG_FILE"
    invisible(NULL)
}

LogConfigData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigData.jfields(this)
    invisible(this)
}
LogConfigData.jnew_0 <- function() { this <- JR.newObject(LogConfigData.jclass); LogConfigData.jinit_0(this); this }

LogConfigData.jm_getInstance_0 <- function() {
        return(LogConfigData.jstatic_instance())
}



