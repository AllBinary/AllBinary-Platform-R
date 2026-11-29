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
    list(context = NULL), FALSE)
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
    invisible(NULL)
}

FileStreamFactory.jinit_1 <- function(this, context) {
    JObject.jinit_0(this)
    FileStreamFactory.jfields(this)
        this$context <- context
    invisible(this)
}
FileStreamFactory.jnew_1 <- function(jp1) { this <- JR.newObject(FileStreamFactory.jclass); FileStreamFactory.jinit_1(this, jp1); this }

FileStreamFactory.jm_getInstance_0 <- function() {
        if (JR.same(FileStreamFactory.jstatic_SINGLETON(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            FileStreamFactory.jsetstatic_SINGLETON(FileStreamFactory.jnew_1(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0")))
        }
        return(FileStreamFactory.jstatic_SINGLETON())
}

FileStreamFactory.jvm_getFileInputStreamInstance_2 <- function(this, path, fileName) {
        return(AbFileInputStream.jnew_1(JR.send(JR.send(this, "jm_getContext_0"), "jm_openFileInput_1", fileName)))
}
JR.defineMethod(FileStreamFactory.jclass, "jm_getFileInputStreamInstance_2", FileStreamFactory.jvm_getFileInputStreamInstance_2)

FileStreamFactory.jvm_getFileOutputStreamInstance_2 <- function(this, path, fileName) {
        context <- JR.send(this, "jm_getContext_0")
        JR.send(context, "jm_deleteFile_1", fileName)
        return(AbFileOutputStream.jnew_1(JR.send(context, "jm_openFileOutput_2", fileName, 0)))
}
JR.defineMethod(FileStreamFactory.jclass, "jm_getFileOutputStreamInstance_2", FileStreamFactory.jvm_getFileOutputStreamInstance_2)

FileStreamFactory.jvm_delete_2 <- function(this, path, fileName) {
        JR.send(JR.send(this, "jm_getContext_0"), "jm_deleteFile_1", fileName)
}
JR.defineMethod(FileStreamFactory.jclass, "jm_delete_2", FileStreamFactory.jvm_delete_2)

FileStreamFactory.jvm_getContext_0 <- function(this) {
        return(this$context)
}
JR.defineMethod(FileStreamFactory.jclass, "jm_getContext_0", FileStreamFactory.jvm_getContext_0)



