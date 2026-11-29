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

FileUploadData.jclass <- JR.newClass("FileUploadData", function() JObject.jclass, function() list(),
    list(FILE = NULL, UPLOAD_TO_FILE_PATH = NULL, FILE_DATA = NULL), FALSE)
FileUploadData.jcell_instance <- NULL
FileUploadData.jclinitDone <- FALSE
FileUploadData.jclinit <- function() {
    if (!FileUploadData.jclinitDone) {
        FileUploadData.jclinitDone <<- TRUE
        FileUploadData.jcell_instance <<- FileUploadData.jnew_0()
    }
    invisible(NULL)
}
FileUploadData.jstatic_instance <- function() { FileUploadData.jclinit(); FileUploadData.jcell_instance }
FileUploadData.jsetstatic_instance <- function(jvalue) { FileUploadData.jclinit(); FileUploadData.jcell_instance <<- jvalue; invisible(jvalue) }

FileUploadData.jfields <- function(this) {
    this$FILE <- "download_file_permissions.xml"
    this$UPLOAD_TO_FILE_PATH <- "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
    this$FILE_DATA <- "FILE_UPLOAD_FILE_DATA"
    invisible(NULL)
}
FileUploadData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileUploadData.jfields(this)
    invisible(this)
}
FileUploadData.jnew_0 <- function() { this <- JR.newObject(FileUploadData.jclass); FileUploadData.jinit_0(this); this }

FileUploadData.jm_getInstance_0 <- function() {
        return(FileUploadData.jstatic_instance())
}



