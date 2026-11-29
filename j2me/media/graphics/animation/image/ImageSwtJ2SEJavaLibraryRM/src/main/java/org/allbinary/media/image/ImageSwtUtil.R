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
# package org.allbinary.media.image

ImageSwtUtil.jclass <- JR.newClass("ImageSwtUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageSwtUtil.jcell_instance <- NULL
ImageSwtUtil.jclinitDone <- FALSE
ImageSwtUtil.jclinit <- function() {
    if (!ImageSwtUtil.jclinitDone) {
        ImageSwtUtil.jclinitDone <<- TRUE
        ImageSwtUtil.jcell_instance <<- ImageSwtUtil.jnew_0()
    }
    invisible(NULL)
}
ImageSwtUtil.jstatic_instance <- function() { ImageSwtUtil.jclinit(); ImageSwtUtil.jcell_instance }
ImageSwtUtil.jsetstatic_instance <- function(jvalue) { ImageSwtUtil.jclinit(); ImageSwtUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageSwtUtil.jfields <- function(this) {
    invisible(NULL)
}
ImageSwtUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageSwtUtil.jfields(this)
    invisible(this)
}
ImageSwtUtil.jnew_0 <- function() { this <- JR.newObject(ImageSwtUtil.jclass); ImageSwtUtil.jinit_0(this); this }

ImageSwtUtil.jm_getInstance_0 <- function() {
        return(ImageSwtUtil.jstatic_instance())
}



