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

ImageJ2SEUtil.jclass <- JR.newClass("ImageJ2SEUtil", function() JObject.jclass, function() list(),
    list(TRANSPARENT_COLOR = NULL), FALSE)
ImageJ2SEUtil.jcell_instance <- NULL
ImageJ2SEUtil.jclinitDone <- FALSE
ImageJ2SEUtil.jclinit <- function() {
    if (!ImageJ2SEUtil.jclinitDone) {
        ImageJ2SEUtil.jclinitDone <<- TRUE
        ImageJ2SEUtil.jcell_instance <<- ImageJ2SEUtil.jnew_0()
    }
    invisible(NULL)
}
ImageJ2SEUtil.jstatic_instance <- function() { ImageJ2SEUtil.jclinit(); ImageJ2SEUtil.jcell_instance }
ImageJ2SEUtil.jsetstatic_instance <- function(jvalue) { ImageJ2SEUtil.jclinit(); ImageJ2SEUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageJ2SEUtil.jfields <- function(this) {
    this$TRANSPARENT_COLOR <- Color.jnew_4(0, 0, 0, 0)
    invisible(NULL)
}
ImageJ2SEUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageJ2SEUtil.jfields(this)
    invisible(this)
}
ImageJ2SEUtil.jnew_0 <- function() { this <- JR.newObject(ImageJ2SEUtil.jclass); ImageJ2SEUtil.jinit_0(this); this }

ImageJ2SEUtil.jm_getInstance_0 <- function() {
        return(ImageJ2SEUtil.jstatic_instance())
}



