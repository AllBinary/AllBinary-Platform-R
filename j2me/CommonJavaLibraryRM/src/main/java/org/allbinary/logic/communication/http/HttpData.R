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

HttpData.jclass <- JR.newClass("HttpData", function() JObject.jclass, function() list(),
    list(EQUALS = NULL, PARAM_SEP = NULL, URL_PARAM_SEP = NULL, URL_LABEL = NULL), FALSE)
HttpData.jcell_instance <- NULL
HttpData.jclinitDone <- FALSE
HttpData.jclinit <- function() {
    if (!HttpData.jclinitDone) {
        HttpData.jclinitDone <<- TRUE
        HttpData.jcell_instance <<- HttpData.jnew_0()
    }
    invisible(NULL)
}
HttpData.jstatic_instance <- function() { HttpData.jclinit(); HttpData.jcell_instance }
HttpData.jsetstatic_instance <- function(jvalue) { HttpData.jclinit(); HttpData.jcell_instance <<- jvalue; invisible(jvalue) }

HttpData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$URL_LABEL <- "Url: "
    invisible(NULL)
}

HttpData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HttpData.jfields(this)
        commonSeps <- CommonSeps.jm_getInstance_0()
        this$EQUALS <- JR.get(commonSeps, "EQUALS")
        this$PARAM_SEP <- JR.get(commonSeps, "AMPERSAND")
        this$URL_PARAM_SEP <- JR.get(commonSeps, "QUESTION")
    invisible(this)
}
HttpData.jnew_0 <- function() { this <- JR.newObject(HttpData.jclass); HttpData.jinit_0(this); this }

HttpData.jm_getInstance_0 <- function() {
        return(HttpData.jstatic_instance())
}



