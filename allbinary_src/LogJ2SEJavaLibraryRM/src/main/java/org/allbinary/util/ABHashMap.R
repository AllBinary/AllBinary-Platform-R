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
# package org.allbinary.util

ABHashMap.jclass <- JR.newClass("ABHashMap", function() HashMap.jclass, function() list(),
    list(), FALSE)
ABHashMap.jclinitDone <- FALSE
ABHashMap.jclinit <- function() {
    if (!ABHashMap.jclinitDone) {
        ABHashMap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABHashMap.jfields <- function(this) {
    invisible(NULL)
}
ABHashMap.jinit_0 <- function(this) {
    HashMap.jinit_0(this)
    ABHashMap.jfields(this)
    invisible(this)
}
ABHashMap.jnew_0 <- function() { this <- JR.newObject(ABHashMap.jclass); ABHashMap.jinit_0(this); this }



