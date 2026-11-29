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
# package org.allbinary.device

NullGL10.jclass <- JR.newClass("NullGL10", function() JObject.jclass, function() list(GL10.jclass),
    list(), FALSE)
NullGL10.jcell_NULL_GL10 <- NULL
NullGL10.jclinitDone <- FALSE
NullGL10.jclinit <- function() {
    if (!NullGL10.jclinitDone) {
        NullGL10.jclinitDone <<- TRUE
        NullGL10.jcell_NULL_GL10 <<- NullGL10.jnew_0()
    }
    invisible(NULL)
}
NullGL10.jstatic_NULL_GL10 <- function() { NullGL10.jclinit(); NullGL10.jcell_NULL_GL10 }
NullGL10.jsetstatic_NULL_GL10 <- function(jvalue) { NullGL10.jclinit(); NullGL10.jcell_NULL_GL10 <<- jvalue; invisible(jvalue) }

NullGL10.jfields <- function(this) {
    invisible(NULL)
}
NullGL10.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullGL10.jfields(this)
    invisible(this)
}
NullGL10.jnew_0 <- function() { this <- JR.newObject(NullGL10.jclass); NullGL10.jinit_0(this); this }



