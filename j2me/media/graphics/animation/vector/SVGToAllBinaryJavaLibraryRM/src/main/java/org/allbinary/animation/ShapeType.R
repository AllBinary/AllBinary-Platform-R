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
# package org.allbinary.animation

ShapeType.jclass <- JR.newClass("ShapeType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
ShapeType.jclinitDone <- FALSE
ShapeType.jclinit <- function() {
    if (!ShapeType.jclinitDone) {
        ShapeType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShapeType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ShapeType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    ShapeType.jfields(this)
        this$name <- name
    invisible(this)
}
ShapeType.jnew_1 <- function(jp1) { this <- JR.newObject(ShapeType.jclass); ShapeType.jinit_1(this, jp1); this }

ShapeType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ShapeType.jclass, "jm_getName_0", ShapeType.jvm_getName_0)



