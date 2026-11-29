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

LogConfigTypeData.jclass <- JR.newClass("LogConfigTypeData", function() JObject.jclass, function() list(),
    list(NAME = NULL, DESCRIPTION = NULL), FALSE)
LogConfigTypeData.jcell_instance <- NULL
LogConfigTypeData.jclinitDone <- FALSE
LogConfigTypeData.jclinit <- function() {
    if (!LogConfigTypeData.jclinitDone) {
        LogConfigTypeData.jclinitDone <<- TRUE
        LogConfigTypeData.jcell_instance <<- LogConfigTypeData.jnew_0()
    }
    invisible(NULL)
}
LogConfigTypeData.jstatic_instance <- function() { LogConfigTypeData.jclinit(); LogConfigTypeData.jcell_instance }
LogConfigTypeData.jsetstatic_instance <- function(jvalue) { LogConfigTypeData.jclinit(); LogConfigTypeData.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigTypeData.jfields <- function(this) {
    this$NAME <- "LOG_CONFIG_TYPE_NAME"
    this$DESCRIPTION <- "LOG_CONFIG_TYPE_DESCRIPTION"
    invisible(NULL)
}

LogConfigTypeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypeData.jfields(this)
    invisible(this)
}
LogConfigTypeData.jnew_0 <- function() { this <- JR.newObject(LogConfigTypeData.jclass); LogConfigTypeData.jinit_0(this); this }

LogConfigTypeData.jm_getInstance_0 <- function() {
        return(LogConfigTypeData.jstatic_instance())
}



