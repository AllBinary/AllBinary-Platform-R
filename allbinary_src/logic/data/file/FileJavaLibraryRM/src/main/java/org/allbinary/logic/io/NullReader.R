# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

NullReader.jclass <- JR.newClass("NullReader", function() Reader.jclass, function() list(),
    list(), FALSE)
NullReader.jcell_NULL_READER <- NULL
NullReader.jclinitDone <- FALSE
NullReader.jclinit <- function() {
    if (!NullReader.jclinitDone) {
        NullReader.jclinitDone <<- TRUE
        NullReader.jcell_NULL_READER <<- NullReader.jnew_0()
    }
    invisible(NULL)
}
NullReader.jstatic_NULL_READER <- function() { NullReader.jclinit(); NullReader.jcell_NULL_READER }
NullReader.jsetstatic_NULL_READER <- function(jvalue) { NullReader.jclinit(); NullReader.jcell_NULL_READER <<- jvalue; invisible(jvalue) }

NullReader.jfields <- function(this) {
    invisible(NULL)
}
NullReader.jinit_0 <- function(this) {
    Reader.jinit_0(this)
    NullReader.jfields(this)
    invisible(this)
}
NullReader.jnew_0 <- function() { this <- JR.newObject(NullReader.jclass); NullReader.jinit_0(this); this }

NullReader.jvm_read_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(NullReader.jclass, "jm_read_0", NullReader.jvm_read_0)

NullReader.jvm_read_3 <- function(this, cbuf, off, len) {
        return(JR.i32(-1))
}
JR.defineMethod(NullReader.jclass, "jm_read_3", NullReader.jvm_read_3)

NullReader.jvm_ready_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullReader.jclass, "jm_ready_0", NullReader.jvm_ready_0)

NullReader.jvm_skip_1 <- function(this, n) {
        return(0)
}
JR.defineMethod(NullReader.jclass, "jm_skip_1", NullReader.jvm_skip_1)

NullReader.jvm_close_0 <- function(this) {
}
JR.defineMethod(NullReader.jclass, "jm_close_0", NullReader.jvm_close_0)



