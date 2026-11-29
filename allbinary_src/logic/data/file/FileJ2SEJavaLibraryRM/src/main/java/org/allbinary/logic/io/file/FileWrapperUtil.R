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

FileWrapperUtil.jclass <- JR.newClass("FileWrapperUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
FileWrapperUtil.jclinitDone <- FALSE
FileWrapperUtil.jclinit <- function() {
    if (!FileWrapperUtil.jclinitDone) {
        FileWrapperUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FileWrapperUtil.jfields <- function(this) {
    invisible(NULL)
}
FileWrapperUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileWrapperUtil.jfields(this)
    invisible(this)
}
FileWrapperUtil.jnew_0 <- function() { this <- JR.newObject(FileWrapperUtil.jclass); FileWrapperUtil.jinit_0(this); this }

FileWrapperUtil.jm_wrapFiles_1 <- function(files) {
        jcaught1 <- tryCatch({
            abFileArray <- JR.newArray(NULL, JR.alength(files))
            {
                index <- JR.i32(JR.alength(files) - 1)
                while (index >= 0) {
                JR.aset(abFileArray, index, AbFile.jnew_1(JR.aget(files, index)))
                    index <- JR.i32(index - 1)
                }
            }
            return(abFileArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putSE_4("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", e)
            return(JR.newArray(NULL, 0))
            } else JR.throw(jcaught1)
        }
}

FileWrapperUtil.jm_wrapFile_1 <- function(file) {
        jcaught1 <- tryCatch({
            return(AbFile.jnew_1(file))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putSE_4("Exception Wrapping File", "FileWrapperUtil", "wrapFile", e)
            return(AbFile.jstatic_NULL_FILE())
            } else JR.throw(jcaught1)
        }
}



