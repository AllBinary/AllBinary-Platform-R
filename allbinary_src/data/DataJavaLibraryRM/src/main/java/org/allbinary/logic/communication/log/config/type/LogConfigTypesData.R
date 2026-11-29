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

LogConfigTypesData.jclass <- JR.newClass("LogConfigTypesData", function() JObject.jclass, function() list(),
    list(NAME = NULL, DESCRIPTION = NULL), FALSE)
LogConfigTypesData.jcell_instance <- NULL
LogConfigTypesData.jclinitDone <- FALSE
LogConfigTypesData.jclinit <- function() {
    if (!LogConfigTypesData.jclinitDone) {
        LogConfigTypesData.jclinitDone <<- TRUE
        LogConfigTypesData.jcell_instance <<- LogConfigTypesData.jnew_0()
    }
    invisible(NULL)
}
LogConfigTypesData.jstatic_instance <- function() { LogConfigTypesData.jclinit(); LogConfigTypesData.jcell_instance }
LogConfigTypesData.jsetstatic_instance <- function(jvalue) { LogConfigTypesData.jclinit(); LogConfigTypesData.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigTypesData.jfields <- function(this) {
    this$NAME <- "LOG_CONFIG_TYPES_NAME"
    this$DESCRIPTION <- "LOG_CONFIG_TYPES_DESCRIPTION"
    invisible(NULL)
}
LogConfigTypesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypesData.jfields(this)
    invisible(this)
}
LogConfigTypesData.jnew_0 <- function() { this <- JR.newObject(LogConfigTypesData.jclass); LogConfigTypesData.jinit_0(this); this }

LogConfigTypesData.jm_getInstance_0 <- function() {
        return(LogConfigTypesData.jstatic_instance())
}



