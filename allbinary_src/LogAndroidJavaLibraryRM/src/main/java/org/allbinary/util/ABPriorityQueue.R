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

ABPriorityQueue.jclass <- JR.newClass("ABPriorityQueue", function() PriorityQueue.jclass, function() list(),
    list(), FALSE)
ABPriorityQueue.jclinitDone <- FALSE
ABPriorityQueue.jclinit <- function() {
    if (!ABPriorityQueue.jclinitDone) {
        ABPriorityQueue.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABPriorityQueue.jfields <- function(this) {
    invisible(NULL)
}
ABPriorityQueue.jinit_0 <- function(this) {
    PriorityQueue.jinit_0(this)
    ABPriorityQueue.jfields(this)
    invisible(this)
}
ABPriorityQueue.jnew_0 <- function() { this <- JR.newObject(ABPriorityQueue.jclass); ABPriorityQueue.jinit_0(this); this }



