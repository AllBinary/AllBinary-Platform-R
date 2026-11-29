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

AbFileOutputStream.jclass <- JR.newClass("AbFileOutputStream", function() OutputStream.jclass, function() list(),
    list(fileOutputStream = NULL), FALSE)
AbFileOutputStream.jclinitDone <- FALSE
AbFileOutputStream.jclinit <- function() {
    if (!AbFileOutputStream.jclinitDone) {
        AbFileOutputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileOutputStream.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AbFileOutputStream.jinit_1 <- function(this, fileOutputStream) {
    OutputStream.jinit_0(this)
    AbFileOutputStream.jfields(this)
        this$fileOutputStream <- fileOutputStream
    invisible(this)
}
AbFileOutputStream.jnew_1 <- function(jp1) { this <- JR.newObject(AbFileOutputStream.jclass); AbFileOutputStream.jinit_1(this, jp1); this }

AbFileOutputStream.jm_createFromAbFile_1 <- function(file) {
        return(AbFileOutputStream.jnew_1(FileOutputStream.jnew_1(AbFileNativeUtil.jm_get_1(file))))
}

AbFileOutputStream.jm_createFromAbFileAppend_2 <- function(file, append) {
        return(AbFileOutputStream.jnew_1(FileOutputStream.jnew_1(JR.send(file, "jm_getPath_0"))))
}

AbFileOutputStream.jm_createFromFilePath_1 <- function(name) {
        return(AbFileOutputStream.jnew_1(FileOutputStream.jnew_1(name)))
}

AbFileOutputStream.jm_createFromFilePathAppend_2 <- function(name, append) {
        return(AbFileOutputStream.jnew_1(FileOutputStream.jnew_1(name)))
}

AbFileOutputStream.jvm_close_0 <- function(this) {
        JR.send(this$fileOutputStream, "jm_close_0")
}
JR.defineMethod(AbFileOutputStream.jclass, "jm_close_0", AbFileOutputStream.jvm_close_0)

AbFileOutputStream.jvm_getChannel_0 <- function(this) {
        return(JR.send(this$fileOutputStream, "jm_getChannel_0"))
}
JR.defineMethod(AbFileOutputStream.jclass, "jm_getChannel_0", AbFileOutputStream.jvm_getChannel_0)

AbFileOutputStream.jvm_write_1 <- function(this, jp1) {
}
JR.defineMethod(AbFileOutputStream.jclass, "jm_write_1", AbFileOutputStream.jvm_write_1)

AbFileOutputStream.jvm_write_3 <- function(this, buffer, offset, count) {
        JR.send(this$fileOutputStream, "jm_write_3", buffer, offset, count)
}
JR.defineMethod(AbFileOutputStream.jclass, "jm_write_3", AbFileOutputStream.jvm_write_3)



