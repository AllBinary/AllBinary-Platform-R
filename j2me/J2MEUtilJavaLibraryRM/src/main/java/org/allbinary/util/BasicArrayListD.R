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
# package org.allbinary.util

BasicArrayListD.jclass <- JR.newClass("BasicArrayListD", function() BasicArrayListS.jclass, function() list(),
    list(), FALSE)
BasicArrayListD.jclinitDone <- FALSE
BasicArrayListD.jclinit <- function() {
    if (!BasicArrayListD.jclinitDone) {
        BasicArrayListD.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicArrayListD.jfields <- function(this) {
    invisible(NULL)
}

BasicArrayListD.jinit_0 <- function(this) {
        BasicArrayListS.jinit_1(this, 7)
        BasicArrayListD.jfields(this)
    invisible(this)
}
BasicArrayListD.jnew_0 <- function() { this <- JR.newObject(BasicArrayListD.jclass); BasicArrayListD.jinit_0(this); this }



