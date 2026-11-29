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
# package org.allbinary.logic.communication.http.request

AbeHttpRequestInfoData.jclass <- JR.newClass("AbeHttpRequestInfoData", function() JObject.jclass, function() list(),
    list(HTTP_USER_AGENT = NULL, REMOTE_ADDRESS = NULL, REMOTE_HOST = NULL, REMOTE_HOST_BY_ADDRESS = NULL, REMOTE_PORT = NULL, REQUEST_FILE_PATH = NULL), FALSE)
AbeHttpRequestInfoData.jcell_instance <- NULL
AbeHttpRequestInfoData.jclinitDone <- FALSE
AbeHttpRequestInfoData.jclinit <- function() {
    if (!AbeHttpRequestInfoData.jclinitDone) {
        AbeHttpRequestInfoData.jclinitDone <<- TRUE
        AbeHttpRequestInfoData.jcell_instance <<- AbeHttpRequestInfoData.jnew_0()
    }
    invisible(NULL)
}
AbeHttpRequestInfoData.jstatic_instance <- function() { AbeHttpRequestInfoData.jclinit(); AbeHttpRequestInfoData.jcell_instance }
AbeHttpRequestInfoData.jsetstatic_instance <- function(jvalue) { AbeHttpRequestInfoData.jclinit(); AbeHttpRequestInfoData.jcell_instance <<- jvalue; invisible(jvalue) }

AbeHttpRequestInfoData.jfields <- function(this) {
    this$HTTP_USER_AGENT <- "HTTP_USER_AGENT"
    this$REMOTE_ADDRESS <- "REMOTE_ADDRESS"
    this$REMOTE_HOST <- "REMOTE_HOST"
    this$REMOTE_HOST_BY_ADDRESS <- "REMOTE_HOST_BY_ADDRESS"
    this$REMOTE_PORT <- "REMOTE_PORT"
    this$REQUEST_FILE_PATH <- "REQUEST_FILE_PATH"
    invisible(NULL)
}

AbeHttpRequestInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbeHttpRequestInfoData.jfields(this)
    invisible(this)
}
AbeHttpRequestInfoData.jnew_0 <- function() { this <- JR.newObject(AbeHttpRequestInfoData.jclass); AbeHttpRequestInfoData.jinit_0(this); this }

AbeHttpRequestInfoData.jm_getInstance_0 <- function() {
        return(AbeHttpRequestInfoData.jstatic_instance())
}



