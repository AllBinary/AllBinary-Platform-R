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
# package org.allbinary.logic.io

FileStreamFactory.jclass <- JR.newClass("FileStreamFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
FileStreamFactory.jcell_SINGLETON <- NULL
FileStreamFactory.jclinitDone <- FALSE
FileStreamFactory.jclinit <- function() {
    if (!FileStreamFactory.jclinitDone) {
        FileStreamFactory.jclinitDone <<- TRUE
        FileStreamFactory.jcell_SINGLETON <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
FileStreamFactory.jstatic_SINGLETON <- function() { FileStreamFactory.jclinit(); FileStreamFactory.jcell_SINGLETON }
FileStreamFactory.jsetstatic_SINGLETON <- function(jvalue) { FileStreamFactory.jclinit(); FileStreamFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

FileStreamFactory.jfields <- function(this) {
    invisible(NULL)
}

FileStreamFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileStreamFactory.jfields(this)
    invisible(this)
}
FileStreamFactory.jnew_0 <- function() { this <- JR.newObject(FileStreamFactory.jclass); FileStreamFactory.jinit_0(this); this }

FileStreamFactory.jm_getInstance_0 <- function() {
        if (JR.same(FileStreamFactory.jstatic_SINGLETON(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            FileStreamFactory.jsetstatic_SINGLETON(FileStreamFactory.jnew_0())
        }
        return(FileStreamFactory.jstatic_SINGLETON())
}

FileStreamFactory.jvm_getFileInputStreamInstance_2 <- function(this, path, fileName) {
        FILEABPATH <- AbPath.jnew_2(path, fileName)
        file <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
        return(AbFileInputStream.jm_createFromAbFile_1(file))
}
JR.defineMethod(FileStreamFactory.jclass, "jm_getFileInputStreamInstance_2", FileStreamFactory.jvm_getFileInputStreamInstance_2)

FileStreamFactory.jvm_getFileOutputStreamInstance_2 <- function(this, path, fileName) {
        FILEABPATH <- AbPath.jnew_2(path, fileName)
        file <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
        if (JR.send(file, "jm_exists_0")) {
            JR.send(file, "jm_delete_0")
            JR.send(file, "jm_createNewFile_0")
        }
        return(AbFileOutputStream.jm_createFromAbFile_1(file))
}
JR.defineMethod(FileStreamFactory.jclass, "jm_getFileOutputStreamInstance_2", FileStreamFactory.jvm_getFileOutputStreamInstance_2)

FileStreamFactory.jvm_delete_2 <- function(this, path, fileName) {
        FILEABPATH <- AbPath.jnew_2(path, fileName)
        file <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
        JR.send(file, "jm_delete_0")
}
JR.defineMethod(FileStreamFactory.jclass, "jm_delete_2", FileStreamFactory.jvm_delete_2)



