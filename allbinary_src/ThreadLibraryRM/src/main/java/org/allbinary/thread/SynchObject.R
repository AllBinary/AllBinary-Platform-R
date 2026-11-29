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

SynchObject.jclass <- JR.newClass("SynchObject", function() JObject.jclass, function() list(),
    list(), FALSE)
SynchObject.jclinitDone <- FALSE
SynchObject.jclinit <- function() {
    if (!SynchObject.jclinitDone) {
        SynchObject.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SynchObject.jfields <- function(this) {
    invisible(NULL)
}
SynchObject.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SynchObject.jfields(this)
    invisible(this)
}
SynchObject.jnew_0 <- function() { this <- JR.newObject(SynchObject.jclass); SynchObject.jinit_0(this); this }



