# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.platform.graphics

PlatformBitmapBase.jclass <- JR.newClass("PlatformBitmapBase", function() JObject.jclass, function() list(),
    list(), FALSE)
PlatformBitmapBase.jclinitDone <- FALSE
PlatformBitmapBase.jclinit <- function() {
    if (!PlatformBitmapBase.jclinitDone) {
        PlatformBitmapBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlatformBitmapBase.jfields <- function(this) {
    invisible(NULL)
}
PlatformBitmapBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformBitmapBase.jfields(this)
    invisible(this)
}
PlatformBitmapBase.jnew_0 <- function() { this <- JR.newObject(PlatformBitmapBase.jclass); PlatformBitmapBase.jinit_0(this); this }

PlatformBitmapBase.jvm_getImage_0 <- function(this) {
        return(NullImage.jstatic_NULL_IMAGE())
}
JR.defineMethod(PlatformBitmapBase.jclass, "jm_getImage_0", PlatformBitmapBase.jvm_getImage_0)



