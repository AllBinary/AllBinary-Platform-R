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

ABStack.jclass <- JR.newClass("ABStack", function() Stack.jclass, function() list(),
    list(), FALSE)
ABStack.jclinitDone <- FALSE
ABStack.jclinit <- function() {
    if (!ABStack.jclinitDone) {
        ABStack.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABStack.jfields <- function(this) {
    invisible(NULL)
}
ABStack.jinit_0 <- function(this) {
    Stack.jinit_0(this)
    ABStack.jfields(this)
    invisible(this)
}
ABStack.jnew_0 <- function() { this <- JR.newObject(ABStack.jclass); ABStack.jinit_0(this); this }



