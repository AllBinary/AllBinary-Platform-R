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
# package org.allbinary.logic.communication.http.file.upload

HttpFileUploadUtil.jclass <- JR.newClass("HttpFileUploadUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
HttpFileUploadUtil.jcell_instance <- NULL
HttpFileUploadUtil.jclinitDone <- FALSE
HttpFileUploadUtil.jclinit <- function() {
    if (!HttpFileUploadUtil.jclinitDone) {
        HttpFileUploadUtil.jclinitDone <<- TRUE
        HttpFileUploadUtil.jcell_instance <<- HttpFileUploadUtil.jnew_0()
    }
    invisible(NULL)
}
HttpFileUploadUtil.jstatic_instance <- function() { HttpFileUploadUtil.jclinit(); HttpFileUploadUtil.jcell_instance }
HttpFileUploadUtil.jsetstatic_instance <- function(jvalue) { HttpFileUploadUtil.jclinit(); HttpFileUploadUtil.jcell_instance <<- jvalue; invisible(jvalue) }

HttpFileUploadUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

HttpFileUploadUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HttpFileUploadUtil.jfields(this)
    invisible(this)
}
HttpFileUploadUtil.jnew_0 <- function() { this <- JR.newObject(HttpFileUploadUtil.jclass); HttpFileUploadUtil.jinit_0(this); this }

HttpFileUploadUtil.jm_getInstance_0 <- function() {
        return(HttpFileUploadUtil.jstatic_instance())
}

HttpFileUploadUtil.jvm_isValid_1 <- function(this, anyType) {
        if (!is.null(anyType) && !(is.character(anyType))) {
            if (JR.instanceOf(anyType, FileItem.jclass)) {
                return(TRUE)
            } else {
                JR.throw(Exception.jnew_1(JR.concat("Object Not Instance Of FileItem but is: ", JR.str(ClassUtil.jm_viewAll_2(anyType, JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))))))
            }
        }
        return(FALSE)
}
JR.defineMethod(HttpFileUploadUtil.jclass, "jm_isValid_1", HttpFileUploadUtil.jvm_isValid_1)

HttpFileUploadUtil.jm_log_1 <- function(jp1) {
}



