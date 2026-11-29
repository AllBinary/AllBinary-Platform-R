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

FilePathData.jclass <- JR.newClass("FilePathData", function() JObject.jclass, function() list(),
    list(SEPARATORCHAR = 0, PATH_START = NULL), FALSE)
FilePathData.jcell_instance <- NULL
FilePathData.jclinitDone <- FALSE
FilePathData.jclinit <- function() {
    if (!FilePathData.jclinitDone) {
        FilePathData.jclinitDone <<- TRUE
        FilePathData.jcell_instance <<- FilePathData.jnew_0()
    }
    invisible(NULL)
}
FilePathData.jstatic_instance <- function() { FilePathData.jclinit(); FilePathData.jcell_instance }
FilePathData.jsetstatic_instance <- function(jvalue) { FilePathData.jclinit(); FilePathData.jcell_instance <<- jvalue; invisible(jvalue) }

FilePathData.jfields <- function(this) {
    this$SEPARATORCHAR <- File.jstatic_separatorChar()
    this$PATH_START <- File.jstatic_separator()
    invisible(NULL)
}

FilePathData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FilePathData.jfields(this)
        if (JR.same(File.jstatic_separatorChar(), 92)) {
            this$PATH_START <- JR.concat(JR.str(File.jstatic_separator()), JR.str(File.jstatic_separator()))
        }
    invisible(this)
}
FilePathData.jnew_0 <- function() { this <- JR.newObject(FilePathData.jclass); FilePathData.jinit_0(this); this }

FilePathData.jm_getInstance_0 <- function() {
        return(FilePathData.jstatic_instance())
}



