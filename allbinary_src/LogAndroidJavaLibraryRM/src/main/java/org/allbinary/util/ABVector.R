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

ABVector.jclass <- JR.newClass("ABVector", function() Vector.jclass, function() list(),
    list(), FALSE)
ABVector.jclinitDone <- FALSE
ABVector.jclinit <- function() {
    if (!ABVector.jclinitDone) {
        ABVector.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABVector.jfields <- function(this) {
    invisible(NULL)
}
ABVector.jinit_0 <- function(this) {
    Vector.jinit_0(this)
    ABVector.jfields(this)
    invisible(this)
}
ABVector.jnew_0 <- function() { this <- JR.newObject(ABVector.jclass); ABVector.jinit_0(this); this }



