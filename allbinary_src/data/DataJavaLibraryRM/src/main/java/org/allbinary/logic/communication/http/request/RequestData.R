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

RequestData.jclass <- JR.newClass("RequestData", function() JObject.jclass, function() list(),
    list(), FALSE)
RequestData.jcell_REQUEST <- NULL
RequestData.jcell_PARAMETER <- NULL
RequestData.jcell_VIEWS <- NULL
RequestData.jcell_VISITORS <- NULL
RequestData.jclinitDone <- FALSE
RequestData.jclinit <- function() {
    if (!RequestData.jclinitDone) {
        RequestData.jclinitDone <<- TRUE
        RequestData.jcell_REQUEST <<- "REQUESTDATA_REQUEST"
        RequestData.jcell_PARAMETER <<- "REQUESTDATA_PARAMETER"
        RequestData.jcell_VIEWS <<- "REQUESTDATA_VIEWS"
        RequestData.jcell_VISITORS <<- "REQUESTDATA_VISITORS"
    }
    invisible(NULL)
}
RequestData.jstatic_REQUEST <- function() { RequestData.jclinit(); RequestData.jcell_REQUEST }
RequestData.jsetstatic_REQUEST <- function(jvalue) { RequestData.jclinit(); RequestData.jcell_REQUEST <<- jvalue; invisible(jvalue) }
RequestData.jstatic_PARAMETER <- function() { RequestData.jclinit(); RequestData.jcell_PARAMETER }
RequestData.jsetstatic_PARAMETER <- function(jvalue) { RequestData.jclinit(); RequestData.jcell_PARAMETER <<- jvalue; invisible(jvalue) }
RequestData.jstatic_VIEWS <- function() { RequestData.jclinit(); RequestData.jcell_VIEWS }
RequestData.jsetstatic_VIEWS <- function(jvalue) { RequestData.jclinit(); RequestData.jcell_VIEWS <<- jvalue; invisible(jvalue) }
RequestData.jstatic_VISITORS <- function() { RequestData.jclinit(); RequestData.jcell_VISITORS }
RequestData.jsetstatic_VISITORS <- function(jvalue) { RequestData.jclinit(); RequestData.jcell_VISITORS <<- jvalue; invisible(jvalue) }

RequestData.jfields <- function(this) {
    invisible(NULL)
}

RequestData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RequestData.jfields(this)
    invisible(this)
}
RequestData.jnew_0 <- function() { this <- JR.newObject(RequestData.jclass); RequestData.jinit_0(this); this }



