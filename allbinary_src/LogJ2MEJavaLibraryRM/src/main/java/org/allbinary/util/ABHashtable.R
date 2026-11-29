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

ABHashtable.jclass <- JR.newClass("ABHashtable", function() Hashtable.jclass, function() list(),
    list(), FALSE)
ABHashtable.jclinitDone <- FALSE
ABHashtable.jclinit <- function() {
    if (!ABHashtable.jclinitDone) {
        ABHashtable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABHashtable.jfields <- function(this) {
    invisible(NULL)
}

ABHashtable.jinit_1 <- function(this, initialCapacity) {
        Hashtable.jinit_1(this, initialCapacity)
        ABHashtable.jfields(this)
    invisible(this)
}
ABHashtable.jnew_1 <- function(jp1) { this <- JR.newObject(ABHashtable.jclass); ABHashtable.jinit_1(this, jp1); this }

ABHashtable.jinit_0 <- function(this) {
        Hashtable.jinit_0(this)
        ABHashtable.jfields(this)
    invisible(this)
}
ABHashtable.jnew_0 <- function() { this <- JR.newObject(ABHashtable.jclass); ABHashtable.jinit_0(this); this }



