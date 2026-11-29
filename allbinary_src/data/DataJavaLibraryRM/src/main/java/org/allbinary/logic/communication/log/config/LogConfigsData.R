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

LogConfigsData.jclass <- JR.newClass("LogConfigsData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
LogConfigsData.jcell_instance <- NULL
LogConfigsData.jclinitDone <- FALSE
LogConfigsData.jclinit <- function() {
    if (!LogConfigsData.jclinitDone) {
        LogConfigsData.jclinitDone <<- TRUE
        LogConfigsData.jcell_instance <<- LogConfigsData.jnew_0()
    }
    invisible(NULL)
}
LogConfigsData.jstatic_instance <- function() { LogConfigsData.jclinit(); LogConfigsData.jcell_instance }
LogConfigsData.jsetstatic_instance <- function(jvalue) { LogConfigsData.jclinit(); LogConfigsData.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigsData.jfields <- function(this) {
    this$NAME <- "LOG_CONFIGS_NAME"
    invisible(NULL)
}
LogConfigsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigsData.jfields(this)
    invisible(this)
}
LogConfigsData.jnew_0 <- function() { this <- JR.newObject(LogConfigsData.jclass); LogConfigsData.jinit_0(this); this }

LogConfigsData.jm_getInstance_0 <- function() {
        return(LogConfigsData.jstatic_instance())
}



