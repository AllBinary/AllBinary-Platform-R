# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

LogConfigTypeFactory.jclass <- JR.newClass("LogConfigTypeFactory", function() JObject.jclass, function() list(),
    list(NO_DESCRIPTION = NULL, OS = NULL, FACTORYERROR = NULL, FILE = NULL, FILEERROR = NULL, IDLOGGING = NULL, REPLACE = NULL, REPLACE_INFO = NULL, REPLACEERROR = NULL), FALSE)
LogConfigTypeFactory.jcell_instance <- NULL
LogConfigTypeFactory.jclinitDone <- FALSE
LogConfigTypeFactory.jclinit <- function() {
    if (!LogConfigTypeFactory.jclinitDone) {
        LogConfigTypeFactory.jclinitDone <<- TRUE
        LogConfigTypeFactory.jcell_instance <<- LogConfigTypeFactory.jnew_0()
    }
    invisible(NULL)
}
LogConfigTypeFactory.jstatic_instance <- function() { LogConfigTypeFactory.jclinit(); LogConfigTypeFactory.jcell_instance }
LogConfigTypeFactory.jsetstatic_instance <- function(jvalue) { LogConfigTypeFactory.jclinit(); LogConfigTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigTypeFactory.jfields <- function(this) {
    this$NO_DESCRIPTION <- "No Description"
    this$OS <- LogConfigType.jnew_2("Operating System", this$NO_DESCRIPTION)
    this$FACTORYERROR <- LogConfigType.jnew_2("Factory Error", this$NO_DESCRIPTION)
    this$FILE <- LogConfigType.jnew_2("File", this$NO_DESCRIPTION)
    this$FILEERROR <- LogConfigType.jnew_2("File Error", this$NO_DESCRIPTION)
    this$IDLOGGING <- LogConfigType.jnew_2("ID Logging", this$NO_DESCRIPTION)
    this$REPLACE <- LogConfigType.jnew_2("Replace", this$NO_DESCRIPTION)
    this$REPLACE_INFO <- LogConfigType.jnew_2("Replace Info", this$NO_DESCRIPTION)
    this$REPLACEERROR <- LogConfigType.jnew_2("Replace Error", this$NO_DESCRIPTION)
    invisible(NULL)
}

LogConfigTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypeFactory.jfields(this)
        JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_add_1", this$OS)
        JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_add_1", this$FACTORYERROR)
    invisible(this)
}
LogConfigTypeFactory.jnew_0 <- function() { this <- JR.newObject(LogConfigTypeFactory.jclass); LogConfigTypeFactory.jinit_0(this); this }

LogConfigTypeFactory.jm_getInstance_0 <- function() {
        return(LogConfigTypeFactory.jstatic_instance())
}



