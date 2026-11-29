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
PostLoadPlatformImage.jclass <- JR.newClass("PostLoadPlatformImage", function() PlatformImage.jclass, function() list(),
    list(), FALSE)
PostLoadPlatformImage.jcell_instance <- NULL
PostLoadPlatformImage.jclinitDone <- FALSE
PostLoadPlatformImage.jclinit <- function() {
    if (!PostLoadPlatformImage.jclinitDone) {
        PostLoadPlatformImage.jclinitDone <<- TRUE
        PostLoadPlatformImage.jcell_instance <<- PostLoadPlatformImage.jnew_0()
    }
    invisible(NULL)
}
PostLoadPlatformImage.jstatic_instance <- function() { PostLoadPlatformImage.jclinit(); PostLoadPlatformImage.jcell_instance }
PostLoadPlatformImage.jsetstatic_instance <- function(jvalue) { PostLoadPlatformImage.jclinit(); PostLoadPlatformImage.jcell_instance <<- jvalue; invisible(jvalue) }

PostLoadPlatformImage.jfields <- function(this) {
    invisible(NULL)
}
PostLoadPlatformImage.jinit_0 <- function(this) {
    PlatformImage.jinit_0(this)
    PostLoadPlatformImage.jfields(this)
    invisible(this)
}
PostLoadPlatformImage.jnew_0 <- function() { this <- JR.newObject(PostLoadPlatformImage.jclass); PostLoadPlatformImage.jinit_0(this); this }

PostLoadPlatformImage.jm_getInstance_0 <- function() {
        return(PostLoadPlatformImage.jstatic_instance())
}



