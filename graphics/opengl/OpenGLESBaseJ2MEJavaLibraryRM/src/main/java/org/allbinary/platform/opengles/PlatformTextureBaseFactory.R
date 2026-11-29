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
# package org.allbinary.platform.opengles

PlatformTextureBaseFactory.jclass <- JR.newClass("PlatformTextureBaseFactory", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY <- NULL
PlatformTextureBaseFactory.jclinitDone <- FALSE
PlatformTextureBaseFactory.jclinit <- function() {
    if (!PlatformTextureBaseFactory.jclinitDone) {
        PlatformTextureBaseFactory.jclinitDone <<- TRUE
        PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY <<- PlatformTextureBaseFactory.jnew_0()
    }
    invisible(NULL)
}
PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY <- function() { PlatformTextureBaseFactory.jclinit(); PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY }
PlatformTextureBaseFactory.jsetstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY <- function(jvalue) { PlatformTextureBaseFactory.jclinit(); PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY <<- jvalue; invisible(jvalue) }

PlatformTextureBaseFactory.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
PlatformTextureBaseFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformTextureBaseFactory.jfields(this)
    invisible(this)
}
PlatformTextureBaseFactory.jnew_0 <- function() { this <- JR.newObject(PlatformTextureBaseFactory.jclass); PlatformTextureBaseFactory.jinit_0(this); this }

PlatformTextureBaseFactory.jvm_load_6 <- function(this, gl, target, level, image, border, flip) {
}
JR.defineMethod(PlatformTextureBaseFactory.jclass, "jm_load_6", PlatformTextureBaseFactory.jvm_load_6)



