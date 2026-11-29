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

FileFactory.jclass <- JR.newClass("FileFactory", function() JObject.jclass, function() list(),
    list(context = NULL), FALSE)
FileFactory.jcell_SINGLETON <- NULL
FileFactory.jclinitDone <- FALSE
FileFactory.jclinit <- function() {
    if (!FileFactory.jclinitDone) {
        FileFactory.jclinitDone <<- TRUE
        FileFactory.jcell_SINGLETON <<- FileFactory.jnew_1(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"))
    }
    invisible(NULL)
}
FileFactory.jstatic_SINGLETON <- function() { FileFactory.jclinit(); FileFactory.jcell_SINGLETON }
FileFactory.jsetstatic_SINGLETON <- function(jvalue) { FileFactory.jclinit(); FileFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

FileFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FileFactory.jinit_1 <- function(this, context) {
    JObject.jinit_0(this)
    FileFactory.jfields(this)
        this$context <- context
    invisible(this)
}
FileFactory.jnew_1 <- function(jp1) { this <- JR.newObject(FileFactory.jclass); FileFactory.jinit_1(this, jp1); this }

FileFactory.jm_getInstance_0 <- function() {
        return(FileFactory.jstatic_SINGLETON())
}

FileFactory.jvm_isFile_1 <- function(this, path) {
        jcaught1 <- tryCatch({
            JR.send(this$context, "jm_openFileInput_1", path)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, FileNotFoundException.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileFactory.jclass, "jm_isFile_1", FileFactory.jvm_isFile_1)

FileFactory.jvm_getContext_0 <- function(this) {
        return(this$context)
}
JR.defineMethod(FileFactory.jclass, "jm_getContext_0", FileFactory.jvm_getContext_0)

FileFactory.jvm_getFile_1 <- function(this, filePath) {
        return(AbFile.jm_createAbFileFromRawPath_1(filePath))
}
JR.defineMethod(FileFactory.jclass, "jm_getFile_1", FileFactory.jvm_getFile_1)

FileFactory.jvm_getInstance_2 <- function(this, file, childFilePath) {
        return(AbFile.jm_createAbFileWithChild_2(file, childFilePath))
}
JR.defineMethod(FileFactory.jclass, "jm_getInstance_2", FileFactory.jvm_getInstance_2)



