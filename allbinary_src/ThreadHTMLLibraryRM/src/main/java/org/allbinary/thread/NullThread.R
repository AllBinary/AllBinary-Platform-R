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
# package org.allbinary.thread

NullThread.jclass <- JR.newClass("NullThread", function() JObject.jclass, function() list(),
    list(), FALSE)
NullThread.jcell_NULL_THREAD <- NULL
NullThread.jclinitDone <- FALSE
NullThread.jclinit <- function() {
    if (!NullThread.jclinitDone) {
        NullThread.jclinitDone <<- TRUE
        NullThread.jcell_NULL_THREAD <<- Thread.jnew_2(NullRunnable.jm_getInstance_0(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    }
    invisible(NULL)
}
NullThread.jstatic_NULL_THREAD <- function() { NullThread.jclinit(); NullThread.jcell_NULL_THREAD }
NullThread.jsetstatic_NULL_THREAD <- function(jvalue) { NullThread.jclinit(); NullThread.jcell_NULL_THREAD <<- jvalue; invisible(jvalue) }

NullThread.jfields <- function(this) {
    invisible(NULL)
}
NullThread.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullThread.jfields(this)
    invisible(this)
}
NullThread.jnew_0 <- function() { this <- JR.newObject(NullThread.jclass); NullThread.jinit_0(this); this }



