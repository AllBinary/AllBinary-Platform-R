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

ImageStrings.jclass <- JR.newClass("ImageStrings", function() JObject.jclass, function() list(),
    list(PNG = NULL, PNG_EXTENSION = NULL), FALSE)
ImageStrings.jcell_instance <- NULL
ImageStrings.jclinitDone <- FALSE
ImageStrings.jclinit <- function() {
    if (!ImageStrings.jclinitDone) {
        ImageStrings.jclinitDone <<- TRUE
        ImageStrings.jcell_instance <<- ImageStrings.jnew_0()
    }
    invisible(NULL)
}
ImageStrings.jstatic_instance <- function() { ImageStrings.jclinit(); ImageStrings.jcell_instance }
ImageStrings.jsetstatic_instance <- function(jvalue) { ImageStrings.jclinit(); ImageStrings.jcell_instance <<- jvalue; invisible(jvalue) }

ImageStrings.jfields <- function(this) {
    this$PNG <- "PNG"
    this$PNG_EXTENSION <- ".png"
    invisible(NULL)
}
ImageStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageStrings.jfields(this)
    invisible(this)
}
ImageStrings.jnew_0 <- function() { this <- JR.newObject(ImageStrings.jclass); ImageStrings.jinit_0(this); this }

ImageStrings.jm_getInstance_0 <- function() {
        return(ImageStrings.jstatic_instance())
}



