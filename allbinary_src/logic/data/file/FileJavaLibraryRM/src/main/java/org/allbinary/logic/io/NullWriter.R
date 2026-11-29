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

NullWriter.jclass <- JR.newClass("NullWriter", function() Writer.jclass, function() list(),
    list(), FALSE)
NullWriter.jcell_NULL_WRITER <- NULL
NullWriter.jclinitDone <- FALSE
NullWriter.jclinit <- function() {
    if (!NullWriter.jclinitDone) {
        NullWriter.jclinitDone <<- TRUE
        NullWriter.jcell_NULL_WRITER <<- NullWriter.jnew_0()
    }
    invisible(NULL)
}
NullWriter.jstatic_NULL_WRITER <- function() { NullWriter.jclinit(); NullWriter.jcell_NULL_WRITER }
NullWriter.jsetstatic_NULL_WRITER <- function(jvalue) { NullWriter.jclinit(); NullWriter.jcell_NULL_WRITER <<- jvalue; invisible(jvalue) }

NullWriter.jfields <- function(this) {
    invisible(NULL)
}
NullWriter.jinit_0 <- function(this) {
    Writer.jinit_0(this)
    NullWriter.jfields(this)
    invisible(this)
}
NullWriter.jnew_0 <- function() { this <- JR.newObject(NullWriter.jclass); NullWriter.jinit_0(this); this }

NullWriter.jvm_write_1 <- function(this, jp1) {
}
JR.defineMethod(NullWriter.jclass, "jm_write_1", NullWriter.jvm_write_1)

NullWriter.jvm_write_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(NullWriter.jclass, "jm_write_3", NullWriter.jvm_write_3)

NullWriter.jvm_flush_0 <- function(this) {
}
JR.defineMethod(NullWriter.jclass, "jm_flush_0", NullWriter.jvm_flush_0)

NullWriter.jvm_close_0 <- function(this) {
}
JR.defineMethod(NullWriter.jclass, "jm_close_0", NullWriter.jvm_close_0)



