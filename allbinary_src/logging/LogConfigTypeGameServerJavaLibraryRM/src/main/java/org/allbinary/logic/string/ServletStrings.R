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
# package org.allbinary.logic.string

ServletStrings.jclass <- JR.newClass("ServletStrings", function() JObject.jclass, function() list(),
    list(DOPOST = NULL, DOGET = NULL, REQUEST_EXCEPTION = NULL), FALSE)
ServletStrings.jcell_instance <- NULL
ServletStrings.jclinitDone <- FALSE
ServletStrings.jclinit <- function() {
    if (!ServletStrings.jclinitDone) {
        ServletStrings.jclinitDone <<- TRUE
        ServletStrings.jcell_instance <<- ServletStrings.jnew_0()
    }
    invisible(NULL)
}
ServletStrings.jstatic_instance <- function() { ServletStrings.jclinit(); ServletStrings.jcell_instance }
ServletStrings.jsetstatic_instance <- function(jvalue) { ServletStrings.jclinit(); ServletStrings.jcell_instance <<- jvalue; invisible(jvalue) }

ServletStrings.jfields <- function(this) {
    this$DOPOST <- "doPost"
    this$DOGET <- "doGet"
    this$REQUEST_EXCEPTION <- "Request Failed"
    invisible(NULL)
}
ServletStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ServletStrings.jfields(this)
    invisible(this)
}
ServletStrings.jnew_0 <- function() { this <- JR.newObject(ServletStrings.jclass); ServletStrings.jinit_0(this); this }

ServletStrings.jm_getInstance_0 <- function() {
        return(ServletStrings.jstatic_instance())
}



