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

NullOutputStream.jclass <- JR.newClass("NullOutputStream", function() OutputStream.jclass, function() list(),
    list(), FALSE)
NullOutputStream.jcell_NULL_OUTPUT_STREAM <- NULL
NullOutputStream.jclinitDone <- FALSE
NullOutputStream.jclinit <- function() {
    if (!NullOutputStream.jclinitDone) {
        NullOutputStream.jclinitDone <<- TRUE
        NullOutputStream.jcell_NULL_OUTPUT_STREAM <<- NullOutputStream.jnew_0()
    }
    invisible(NULL)
}
NullOutputStream.jstatic_NULL_OUTPUT_STREAM <- function() { NullOutputStream.jclinit(); NullOutputStream.jcell_NULL_OUTPUT_STREAM }
NullOutputStream.jsetstatic_NULL_OUTPUT_STREAM <- function(jvalue) { NullOutputStream.jclinit(); NullOutputStream.jcell_NULL_OUTPUT_STREAM <<- jvalue; invisible(jvalue) }

NullOutputStream.jfields <- function(this) {
    invisible(NULL)
}
NullOutputStream.jinit_0 <- function(this) {
    OutputStream.jinit_0(this)
    NullOutputStream.jfields(this)
    invisible(this)
}
NullOutputStream.jnew_0 <- function() { this <- JR.newObject(NullOutputStream.jclass); NullOutputStream.jinit_0(this); this }

NullOutputStream.jvm_write_1 <- function(this, b) {
}
JR.defineMethod(NullOutputStream.jclass, "jm_write_1", NullOutputStream.jvm_write_1)

NullOutputStream.jvm_write_3 <- function(this, b, off, len) {
}
JR.defineMethod(NullOutputStream.jclass, "jm_write_3", NullOutputStream.jvm_write_3)

NullOutputStream.jvm_close_0 <- function(this) {
}
JR.defineMethod(NullOutputStream.jclass, "jm_close_0", NullOutputStream.jvm_close_0)



