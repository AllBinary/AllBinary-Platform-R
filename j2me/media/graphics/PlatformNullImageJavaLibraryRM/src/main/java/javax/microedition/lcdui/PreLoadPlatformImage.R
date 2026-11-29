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
# package javax.microedition.lcdui

#PlatformNullImageJavaLibrary
PreLoadPlatformImage.jclass <- JR.newClass("PreLoadPlatformImage", function() PlatformImage.jclass, function() list(),
    list(), FALSE)
PreLoadPlatformImage.jcell_instance <- NULL
PreLoadPlatformImage.jclinitDone <- FALSE
PreLoadPlatformImage.jclinit <- function() {
    if (!PreLoadPlatformImage.jclinitDone) {
        PreLoadPlatformImage.jclinitDone <<- TRUE
        PreLoadPlatformImage.jcell_instance <<- PreLoadPlatformImage.jnew_0()
    }
    invisible(NULL)
}
PreLoadPlatformImage.jstatic_instance <- function() { PreLoadPlatformImage.jclinit(); PreLoadPlatformImage.jcell_instance }
PreLoadPlatformImage.jsetstatic_instance <- function(jvalue) { PreLoadPlatformImage.jclinit(); PreLoadPlatformImage.jcell_instance <<- jvalue; invisible(jvalue) }

PreLoadPlatformImage.jfields <- function(this) {
    invisible(NULL)
}
PreLoadPlatformImage.jinit_0 <- function(this) {
    PlatformImage.jinit_0(this)
    PreLoadPlatformImage.jfields(this)
    invisible(this)
}
PreLoadPlatformImage.jnew_0 <- function() { this <- JR.newObject(PreLoadPlatformImage.jclass); PreLoadPlatformImage.jinit_0(this); this }

PreLoadPlatformImage.jm_getInstance_0 <- function() {
        return(PreLoadPlatformImage.jstatic_instance())
}



