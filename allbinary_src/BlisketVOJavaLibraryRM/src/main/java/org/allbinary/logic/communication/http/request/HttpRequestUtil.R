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

HttpRequestUtil.jclass <- JR.newClass("HttpRequestUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
HttpRequestUtil.jcell_instance <- NULL
HttpRequestUtil.jclinitDone <- FALSE
HttpRequestUtil.jclinit <- function() {
    if (!HttpRequestUtil.jclinitDone) {
        HttpRequestUtil.jclinitDone <<- TRUE
        HttpRequestUtil.jcell_instance <<- HttpRequestUtil.jnew_0()
    }
    invisible(NULL)
}
HttpRequestUtil.jstatic_instance <- function() { HttpRequestUtil.jclinit(); HttpRequestUtil.jcell_instance }
HttpRequestUtil.jsetstatic_instance <- function(jvalue) { HttpRequestUtil.jclinit(); HttpRequestUtil.jcell_instance <<- jvalue; invisible(jvalue) }

HttpRequestUtil.jfields <- function(this) {
    invisible(NULL)
}

HttpRequestUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HttpRequestUtil.jfields(this)
    invisible(this)
}
HttpRequestUtil.jnew_0 <- function() { this <- JR.newObject(HttpRequestUtil.jclass); HttpRequestUtil.jinit_0(this); this }

HttpRequestUtil.jm_getInstance_0 <- function() {
        return(HttpRequestUtil.jstatic_instance())
}

HttpRequestUtil.jvm_getLastSeparatorIndex_1 <- function(this, requestPath) {
        beginIndex <- JR.lastIndexOf(requestPath, JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        if (beginIndex < 0) {
            beginIndex <- JR.lastIndexOf(requestPath, "\\")
        }
        return(beginIndex)
}
JR.defineMethod(HttpRequestUtil.jclass, "jm_getLastSeparatorIndex_1", HttpRequestUtil.jvm_getLastSeparatorIndex_1)

HttpRequestUtil.jvm_generateFileName_1 <- function(this, requestPath) {
        beginIndex <- JR.send(this, "jm_getLastSeparatorIndex_1", requestPath)
        if (beginIndex < 0) {
            return(requestPath)
        } else {
            return(JR.substring(requestPath, JR.i32(beginIndex + 1)))
        }
}
JR.defineMethod(HttpRequestUtil.jclass, "jm_generateFileName_1", HttpRequestUtil.jvm_generateFileName_1)



