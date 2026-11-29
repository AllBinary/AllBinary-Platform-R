# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

NullImage.jclass <- JR.newClass("NullImage", function() JObject.jclass, function() list(),
    list(), FALSE)
NullImage.jcell_NULL_IMAGE_ARRAY <- NULL
NullImage.jcell_NULL_IMAGE <- NULL
NullImage.jclinitDone <- FALSE
NullImage.jclinit <- function() {
    if (!NullImage.jclinitDone) {
        NullImage.jclinitDone <<- TRUE
        NullImage.jcell_NULL_IMAGE_ARRAY <<- JR.newArray(NULL, 0)
        NullImage.jcell_NULL_IMAGE <<- Image.jnew_0()
    }
    invisible(NULL)
}
NullImage.jstatic_NULL_IMAGE_ARRAY <- function() { NullImage.jclinit(); NullImage.jcell_NULL_IMAGE_ARRAY }
NullImage.jsetstatic_NULL_IMAGE_ARRAY <- function(jvalue) { NullImage.jclinit(); NullImage.jcell_NULL_IMAGE_ARRAY <<- jvalue; invisible(jvalue) }
NullImage.jstatic_NULL_IMAGE <- function() { NullImage.jclinit(); NullImage.jcell_NULL_IMAGE }
NullImage.jsetstatic_NULL_IMAGE <- function(jvalue) { NullImage.jclinit(); NullImage.jcell_NULL_IMAGE <<- jvalue; invisible(jvalue) }

NullImage.jfields <- function(this) {
    invisible(NULL)
}
NullImage.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullImage.jfields(this)
    invisible(this)
}
NullImage.jnew_0 <- function() { this <- JR.newObject(NullImage.jclass); NullImage.jinit_0(this); this }



