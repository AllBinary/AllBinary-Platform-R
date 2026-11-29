# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic

ABSystemWrapper.jclass <- JR.newClass("ABSystemWrapper", function() JObject.jclass, function() list(),
    list(), FALSE)
ABSystemWrapper.jcell_instance <- NULL
ABSystemWrapper.jclinitDone <- FALSE
ABSystemWrapper.jclinit <- function() {
    if (!ABSystemWrapper.jclinitDone) {
        ABSystemWrapper.jclinitDone <<- TRUE
        ABSystemWrapper.jcell_instance <<- ABSystemWrapper.jnew_0()
    }
    invisible(NULL)
}
ABSystemWrapper.jstatic_instance <- function() { ABSystemWrapper.jclinit(); ABSystemWrapper.jcell_instance }
ABSystemWrapper.jsetstatic_instance <- function(jvalue) { ABSystemWrapper.jclinit(); ABSystemWrapper.jcell_instance <<- jvalue; invisible(jvalue) }

ABSystemWrapper.jfields <- function(this) {
    invisible(NULL)
}
ABSystemWrapper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ABSystemWrapper.jfields(this)
    invisible(this)
}
ABSystemWrapper.jnew_0 <- function() { this <- JR.newObject(ABSystemWrapper.jclass); ABSystemWrapper.jinit_0(this); this }

ABSystemWrapper.jm_getInstance_0 <- function() {
        return(ABSystemWrapper.jstatic_instance())
}

ABSystemWrapper.jvm_arraycopy_5 <- function(this, src, srcPos, dest, destPos, length) {
        System.jm_arraycopy_5(src, srcPos, dest, destPos, length)
}
JR.defineMethod(ABSystemWrapper.jclass, "jm_arraycopy_5", ABSystemWrapper.jvm_arraycopy_5)

ABSystemWrapper.jvm_currentTimeMillis_0 <- function(this) {
        return(System.jm_currentTimeMillis_0())
}
JR.defineMethod(ABSystemWrapper.jclass, "jm_currentTimeMillis_0", ABSystemWrapper.jvm_currentTimeMillis_0)



