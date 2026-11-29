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

AbFileInputStream.jclass <- JR.newClass("AbFileInputStream", function() InputStream.jclass, function() list(),
    list(fileInputStream = NULL), FALSE)
AbFileInputStream.jclinitDone <- FALSE
AbFileInputStream.jclinit <- function() {
    if (!AbFileInputStream.jclinitDone) {
        AbFileInputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileInputStream.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AbFileInputStream.jinit_1 <- function(this, fileInputStream) {
    InputStream.jinit_0(this)
    AbFileInputStream.jfields(this)
        this$fileInputStream <- fileInputStream
    invisible(this)
}
AbFileInputStream.jnew_1 <- function(jp1) { this <- JR.newObject(AbFileInputStream.jclass); AbFileInputStream.jinit_1(this, jp1); this }

AbFileInputStream.jvm_mark_1 <- function(this, readlimit) {
        JR.send(this$fileInputStream, "jm_mark_1", readlimit)
}
JR.defineMethod(AbFileInputStream.jclass, "jm_mark_1", AbFileInputStream.jvm_mark_1)

AbFileInputStream.jvm_markSupported_0 <- function(this) {
        return(JR.send(this$fileInputStream, "jm_markSupported_0"))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_markSupported_0", AbFileInputStream.jvm_markSupported_0)

AbFileInputStream.jvm_reset_0 <- function(this) {
        JR.send(this$fileInputStream, "jm_reset_0")
}
JR.defineMethod(AbFileInputStream.jclass, "jm_reset_0", AbFileInputStream.jvm_reset_0)

AbFileInputStream.jvm_available_0 <- function(this) {
        return(JR.send(this$fileInputStream, "jm_available_0"))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_available_0", AbFileInputStream.jvm_available_0)

AbFileInputStream.jvm_close_0 <- function(this) {
        JR.send(this$fileInputStream, "jm_close_0")
}
JR.defineMethod(AbFileInputStream.jclass, "jm_close_0", AbFileInputStream.jvm_close_0)

AbFileInputStream.jvm_getChannel_0 <- function(this) {
        return(JR.send(this$fileInputStream, "jm_getChannel_0"))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_getChannel_0", AbFileInputStream.jvm_getChannel_0)

AbFileInputStream.jvm_read_0 <- function(this) {
        return(JR.send(this$fileInputStream, "jm_read_0"))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_read_0", AbFileInputStream.jvm_read_0)

AbFileInputStream.jvm_read_1 <- function(this, b) {
        return(JR.send(this$fileInputStream, "jm_read_1", b))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_read_1", AbFileInputStream.jvm_read_1)

AbFileInputStream.jvm_read_3 <- function(this, buffer, offset, count) {
        return(JR.send(this$fileInputStream, "jm_read_3", buffer, offset, count))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_read_3", AbFileInputStream.jvm_read_3)

AbFileInputStream.jvm_skip_1 <- function(this, n) {
        return(JR.send(this$fileInputStream, "jm_skip_1", n))
}
JR.defineMethod(AbFileInputStream.jclass, "jm_skip_1", AbFileInputStream.jvm_skip_1)



