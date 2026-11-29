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

BufferedLineReader.jclass <- JR.newClass("BufferedLineReader", function() JObject.jclass, function() list(),
    list(tmpIn = NULL), FALSE)
BufferedLineReader.jclinitDone <- FALSE
BufferedLineReader.jclinit <- function() {
    if (!BufferedLineReader.jclinitDone) {
        BufferedLineReader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BufferedLineReader.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BufferedLineReader.jinit_1 <- function(this, file) {
    JObject.jinit_0(this)
    BufferedLineReader.jfields(this)
        this$tmpIn <- BufferedReader.jnew_1(FileReader.jnew_1(AbFileNativeUtil.jm_get_1(file)))
    invisible(this)
}
BufferedLineReader.jnew_1 <- function(jp1) { this <- JR.newObject(BufferedLineReader.jclass); BufferedLineReader.jinit_1(this, jp1); this }

BufferedLineReader.jvm_readUpToLines_1 <- function(this, readAheadIndex) {
}
JR.defineMethod(BufferedLineReader.jclass, "jm_readUpToLines_1", BufferedLineReader.jvm_readUpToLines_1)

BufferedLineReader.jvm_readLine_0 <- function(this) {
        return(JR.send(this$tmpIn, "jm_readLine_0"))
}
JR.defineMethod(BufferedLineReader.jclass, "jm_readLine_0", BufferedLineReader.jvm_readLine_0)

BufferedLineReader.jvm_ready_0 <- function(this) {
        return(JR.send(this$tmpIn, "jm_ready_0"))
}
JR.defineMethod(BufferedLineReader.jclass, "jm_ready_0", BufferedLineReader.jvm_ready_0)

BufferedLineReader.jvm_getSize_0 <- function(this) {
        return(0)
}
JR.defineMethod(BufferedLineReader.jclass, "jm_getSize_0", BufferedLineReader.jvm_getSize_0)

BufferedLineReader.jvm_getCurrent_0 <- function(this) {
        return(0)
}
JR.defineMethod(BufferedLineReader.jclass, "jm_getCurrent_0", BufferedLineReader.jvm_getCurrent_0)



