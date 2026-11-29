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
# package org.allbinary.business.error

ErrorData.jclass <- JR.newClass("ErrorData", function() JObject.jclass, function() list(),
    list(NAME = NULL, TEXT = NULL), FALSE)
ErrorData.jcell_instance <- NULL
ErrorData.jclinitDone <- FALSE
ErrorData.jclinit <- function() {
    if (!ErrorData.jclinitDone) {
        ErrorData.jclinitDone <<- TRUE
        ErrorData.jcell_instance <<- ErrorData.jnew_0()
    }
    invisible(NULL)
}
ErrorData.jstatic_instance <- function() { ErrorData.jclinit(); ErrorData.jcell_instance }
ErrorData.jsetstatic_instance <- function(jvalue) { ErrorData.jclinit(); ErrorData.jcell_instance <<- jvalue; invisible(jvalue) }

ErrorData.jfields <- function(this) {
    this$NAME <- "ERROR_NAME"
    this$TEXT <- "ERROR_TEXT"
    invisible(NULL)
}

ErrorData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ErrorData.jfields(this)
    invisible(this)
}
ErrorData.jnew_0 <- function() { this <- JR.newObject(ErrorData.jclass); ErrorData.jinit_0(this); this }

ErrorData.jm_getInstance_0 <- function() {
        return(ErrorData.jstatic_instance())
}



