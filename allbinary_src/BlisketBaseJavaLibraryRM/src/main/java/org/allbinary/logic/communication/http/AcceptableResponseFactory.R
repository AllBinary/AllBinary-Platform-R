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
# package org.allbinary.logic.communication.http

AcceptableResponseFactory.jclass <- JR.newClass("AcceptableResponseFactory", function() JObject.jclass, function() list(),
    list(HTML = NULL, WML = NULL, VXML = NULL), FALSE)
AcceptableResponseFactory.jcell_instance <- NULL
AcceptableResponseFactory.jclinitDone <- FALSE
AcceptableResponseFactory.jclinit <- function() {
    if (!AcceptableResponseFactory.jclinitDone) {
        AcceptableResponseFactory.jclinitDone <<- TRUE
        AcceptableResponseFactory.jcell_instance <<- AcceptableResponseFactory.jnew_0()
    }
    invisible(NULL)
}
AcceptableResponseFactory.jstatic_instance <- function() { AcceptableResponseFactory.jclinit(); AcceptableResponseFactory.jcell_instance }
AcceptableResponseFactory.jsetstatic_instance <- function(jvalue) { AcceptableResponseFactory.jclinit(); AcceptableResponseFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AcceptableResponseFactory.jfields <- function(this) {
    this$HTML <- AcceptableResponse.jnew_3("text/html", "html", 0)
    this$WML <- AcceptableResponse.jnew_3("text/wml", "wml", 1)
    this$VXML <- AcceptableResponse.jnew_3("text/vxml", "vxml", 2)
    invisible(NULL)
}
AcceptableResponseFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AcceptableResponseFactory.jfields(this)
    invisible(this)
}
AcceptableResponseFactory.jnew_0 <- function() { this <- JR.newObject(AcceptableResponseFactory.jclass); AcceptableResponseFactory.jinit_0(this); this }

AcceptableResponseFactory.jm_getInstance_0 <- function() {
        return(AcceptableResponseFactory.jstatic_instance())
}



