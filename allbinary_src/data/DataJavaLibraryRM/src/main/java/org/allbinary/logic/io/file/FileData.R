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
# package org.allbinary.logic.io.file

FileData.jclass <- JR.newClass("FileData", function() JObject.jclass, function() list(),
    list(NAME = NULL, ISFILE = NULL, ISDIRECTORY = NULL, ISHIDDEN = NULL, ISABSOLUTE = NULL, ROOT_NAME = NULL, PATH = NULL, ABSOLUTE_PATH = NULL, CANONICAL_PATH = NULL, PARENT = NULL, MINLEN = 0, MAXLEN = 0, MAXIMAGEFILESIZE = 0, MINIMAGEFILESIZE = 0, MAXDOWNLOADABLEFILESIZE = 0, MINDOWNLOADABLEFILESIZE = 0), FALSE)
FileData.jcell_instance <- NULL
FileData.jclinitDone <- FALSE
FileData.jclinit <- function() {
    if (!FileData.jclinitDone) {
        FileData.jclinitDone <<- TRUE
        FileData.jcell_instance <<- FileData.jnew_0()
    }
    invisible(NULL)
}
FileData.jstatic_instance <- function() { FileData.jclinit(); FileData.jcell_instance }
FileData.jsetstatic_instance <- function(jvalue) { FileData.jclinit(); FileData.jcell_instance <<- jvalue; invisible(jvalue) }

FileData.jfields <- function(this) {
    this$NAME <- "FILE_NAME"
    this$ISFILE <- "FILE_ISFILE"
    this$ISDIRECTORY <- "FILE_ISDIRECTORY"
    this$ISHIDDEN <- "FILE_ISHIDDEN"
    this$ISABSOLUTE <- "FILE_ISABSOLUTE"
    this$ROOT_NAME <- "FILE_ROOT_NAME"
    this$PATH <- "FILE_PATH"
    this$ABSOLUTE_PATH <- "FILE_ABSOLUTE_PATH"
    this$CANONICAL_PATH <- "FILE_CANONICAL_PATH"
    this$PARENT <- "FILE_PARENT"
    this$MINLEN <- 1
    this$MAXLEN <- 120
    this$MAXIMAGEFILESIZE <- 1048576
    this$MINIMAGEFILESIZE <- 32
    this$MAXDOWNLOADABLEFILESIZE <- JR.imul(1048576, 20)
    this$MINDOWNLOADABLEFILESIZE <- 1
    invisible(NULL)
}

FileData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileData.jfields(this)
    invisible(this)
}
FileData.jnew_0 <- function() { this <- JR.newObject(FileData.jclass); FileData.jinit_0(this); this }

FileData.jm_getInstance_0 <- function() {
        return(FileData.jstatic_instance())
}



