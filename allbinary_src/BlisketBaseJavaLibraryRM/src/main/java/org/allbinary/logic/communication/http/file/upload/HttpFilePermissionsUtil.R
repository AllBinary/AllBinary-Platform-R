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

HttpFilePermissionsUtil.jclass <- JR.newClass("HttpFilePermissionsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
HttpFilePermissionsUtil.jcell_instance <- NULL
HttpFilePermissionsUtil.jclinitDone <- FALSE
HttpFilePermissionsUtil.jclinit <- function() {
    if (!HttpFilePermissionsUtil.jclinitDone) {
        HttpFilePermissionsUtil.jclinitDone <<- TRUE
        HttpFilePermissionsUtil.jcell_instance <<- HttpFilePermissionsUtil.jnew_0()
    }
    invisible(NULL)
}
HttpFilePermissionsUtil.jstatic_instance <- function() { HttpFilePermissionsUtil.jclinit(); HttpFilePermissionsUtil.jcell_instance }
HttpFilePermissionsUtil.jsetstatic_instance <- function(jvalue) { HttpFilePermissionsUtil.jclinit(); HttpFilePermissionsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

HttpFilePermissionsUtil.jfields <- function(this) {
    invisible(NULL)
}
HttpFilePermissionsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HttpFilePermissionsUtil.jfields(this)
    invisible(this)
}
HttpFilePermissionsUtil.jnew_0 <- function() { this <- JR.newObject(HttpFilePermissionsUtil.jclass); HttpFilePermissionsUtil.jinit_0(this); this }

HttpFilePermissionsUtil.jm_getInstance_0 <- function() {
        return(HttpFilePermissionsUtil.jstatic_instance())
}

HttpFilePermissionsUtil.jvm_create_1 <- function(this, path) {
        file <- AbFile.jm_createAbFileFromAbPath_1(path)
        if (!JR.send(file, "jm_isFile_0")) {
            JR.send(file, "jm_createNewFile_0")
        }
}
JR.defineMethod(HttpFilePermissionsUtil.jclass, "jm_create_1", HttpFilePermissionsUtil.jvm_create_1)



