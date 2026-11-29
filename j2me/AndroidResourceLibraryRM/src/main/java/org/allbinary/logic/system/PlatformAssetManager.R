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
# package org.allbinary.logic.system

PlatformAssetManager.jclass <- JR.newClass("PlatformAssetManager", function() JObject.jclass, function() list(),
    list(), FALSE)
PlatformAssetManager.jcell_instance <- NULL
PlatformAssetManager.jclinitDone <- FALSE
PlatformAssetManager.jclinit <- function() {
    if (!PlatformAssetManager.jclinitDone) {
        PlatformAssetManager.jclinitDone <<- TRUE
        PlatformAssetManager.jcell_instance <<- PlatformAssetManager.jnew_0()
    }
    invisible(NULL)
}
PlatformAssetManager.jstatic_instance <- function() { PlatformAssetManager.jclinit(); PlatformAssetManager.jcell_instance }
PlatformAssetManager.jsetstatic_instance <- function(jvalue) { PlatformAssetManager.jclinit(); PlatformAssetManager.jcell_instance <<- jvalue; invisible(jvalue) }

PlatformAssetManager.jfields <- function(this) {
    invisible(NULL)
}
PlatformAssetManager.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformAssetManager.jfields(this)
    invisible(this)
}
PlatformAssetManager.jnew_0 <- function() { this <- JR.newObject(PlatformAssetManager.jclass); PlatformAssetManager.jinit_0(this); this }

PlatformAssetManager.jm_getInstance_0 <- function() {
        return(PlatformAssetManager.jstatic_instance())
}

PlatformAssetManager.jvm_getResourceAsStream_1 <- function(this, resource) {
        resourceUtil <- ResourceUtil.jm_getInstance_0()
        inputStream <- JR.send(resourceUtil, "jm_getResourceAsStream_1", resource)
        return(inputStream)
}
JR.defineMethod(PlatformAssetManager.jclass, "jm_getResourceAsStream_1", PlatformAssetManager.jvm_getResourceAsStream_1)



