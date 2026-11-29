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

ABHashSet.jclass <- JR.newClass("ABHashSet", function() HashSet.jclass, function() list(),
    list(), FALSE)
ABHashSet.jclinitDone <- FALSE
ABHashSet.jclinit <- function() {
    if (!ABHashSet.jclinitDone) {
        ABHashSet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABHashSet.jfields <- function(this) {
    invisible(NULL)
}
ABHashSet.jinit_0 <- function(this) {
    HashSet.jinit_0(this)
    ABHashSet.jfields(this)
    invisible(this)
}
ABHashSet.jnew_0 <- function() { this <- JR.newObject(ABHashSet.jclass); ABHashSet.jinit_0(this); this }



