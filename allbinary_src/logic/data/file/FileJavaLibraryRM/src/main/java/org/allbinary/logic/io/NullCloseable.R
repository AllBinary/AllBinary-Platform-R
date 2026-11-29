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

NullCloseable.jclass <- JR.newClass("NullCloseable", function() JObject.jclass, function() list(Closeable.jclass),
    list(), FALSE)
NullCloseable.jcell_NULL_CLOSEABLE <- NULL
NullCloseable.jclinitDone <- FALSE
NullCloseable.jclinit <- function() {
    if (!NullCloseable.jclinitDone) {
        NullCloseable.jclinitDone <<- TRUE
        NullCloseable.jcell_NULL_CLOSEABLE <<- NullCloseable.jnew_0()
    }
    invisible(NULL)
}
NullCloseable.jstatic_NULL_CLOSEABLE <- function() { NullCloseable.jclinit(); NullCloseable.jcell_NULL_CLOSEABLE }
NullCloseable.jsetstatic_NULL_CLOSEABLE <- function(jvalue) { NullCloseable.jclinit(); NullCloseable.jcell_NULL_CLOSEABLE <<- jvalue; invisible(jvalue) }

NullCloseable.jfields <- function(this) {
    invisible(NULL)
}
NullCloseable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullCloseable.jfields(this)
    invisible(this)
}
NullCloseable.jnew_0 <- function() { this <- JR.newObject(NullCloseable.jclass); NullCloseable.jinit_0(this); this }

NullCloseable.jvm_close_0 <- function(this) {
}
JR.defineMethod(NullCloseable.jclass, "jm_close_0", NullCloseable.jvm_close_0)



