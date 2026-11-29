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
# package org.allbinary.android

NullAndroidCanvas.jclass <- JR.newClass("NullAndroidCanvas", function() JObject.jclass, function() list(),
    list(), FALSE)
NullAndroidCanvas.jcell_NULL_CANVAS <- NULL
NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER <- NULL
NullAndroidCanvas.jclinitDone <- FALSE
NullAndroidCanvas.jclinit <- function() {
    if (!NullAndroidCanvas.jclinitDone) {
        NullAndroidCanvas.jclinitDone <<- TRUE
        NullAndroidCanvas.jcell_NULL_CANVAS <<- Canvas.jnew_0()
        NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER <<- MediaPlayer.jnew_0()
    }
    invisible(NULL)
}
NullAndroidCanvas.jstatic_NULL_CANVAS <- function() { NullAndroidCanvas.jclinit(); NullAndroidCanvas.jcell_NULL_CANVAS }
NullAndroidCanvas.jsetstatic_NULL_CANVAS <- function(jvalue) { NullAndroidCanvas.jclinit(); NullAndroidCanvas.jcell_NULL_CANVAS <<- jvalue; invisible(jvalue) }
NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER <- function() { NullAndroidCanvas.jclinit(); NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER }
NullAndroidCanvas.jsetstatic_NULL_MEDIA_PLAYER <- function(jvalue) { NullAndroidCanvas.jclinit(); NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER <<- jvalue; invisible(jvalue) }

NullAndroidCanvas.jfields <- function(this) {
    invisible(NULL)
}
NullAndroidCanvas.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullAndroidCanvas.jfields(this)
    invisible(this)
}
NullAndroidCanvas.jnew_0 <- function() { this <- JR.newObject(NullAndroidCanvas.jclass); NullAndroidCanvas.jinit_0(this); this }



