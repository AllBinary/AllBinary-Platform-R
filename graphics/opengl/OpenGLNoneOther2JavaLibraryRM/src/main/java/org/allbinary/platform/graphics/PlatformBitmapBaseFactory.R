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

PlatformBitmapBaseFactory.jclass <- JR.newClass("PlatformBitmapBaseFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY <- NULL
PlatformBitmapBaseFactory.jclinitDone <- FALSE
PlatformBitmapBaseFactory.jclinit <- function() {
    if (!PlatformBitmapBaseFactory.jclinitDone) {
        PlatformBitmapBaseFactory.jclinitDone <<- TRUE
        PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY <<- PlatformBitmapBaseFactory.jnew_0()
    }
    invisible(NULL)
}
PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY <- function() { PlatformBitmapBaseFactory.jclinit(); PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY }
PlatformBitmapBaseFactory.jsetstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY <- function(jvalue) { PlatformBitmapBaseFactory.jclinit(); PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY <<- jvalue; invisible(jvalue) }

PlatformBitmapBaseFactory.jfields <- function(this) {
    invisible(NULL)
}
PlatformBitmapBaseFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformBitmapBaseFactory.jfields(this)
    invisible(this)
}
PlatformBitmapBaseFactory.jnew_0 <- function() { this <- JR.newObject(PlatformBitmapBaseFactory.jclass); PlatformBitmapBaseFactory.jinit_0(this); this }

PlatformBitmapBaseFactory.jvm_createBitmap_1 <- function(this, image) {
        return(PlatformBitmapBase.jstatic_NULL_PLATFORM_BITMAP_BASE())
}
JR.defineMethod(PlatformBitmapBaseFactory.jclass, "jm_createBitmap_1", PlatformBitmapBaseFactory.jvm_createBitmap_1)



