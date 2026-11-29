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
# package org.allbinary.animation.image

ScaleBaseProcessor.jclass <- JR.newClass("ScaleBaseProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
ScaleBaseProcessor.jcell_instance <- NULL
ScaleBaseProcessor.jclinitDone <- FALSE
ScaleBaseProcessor.jclinit <- function() {
    if (!ScaleBaseProcessor.jclinitDone) {
        ScaleBaseProcessor.jclinitDone <<- TRUE
        ScaleBaseProcessor.jcell_instance <<- ScaleBaseProcessor.jnew_0()
    }
    invisible(NULL)
}
ScaleBaseProcessor.jstatic_instance <- function() { ScaleBaseProcessor.jclinit(); ScaleBaseProcessor.jcell_instance }
ScaleBaseProcessor.jsetstatic_instance <- function(jvalue) { ScaleBaseProcessor.jclinit(); ScaleBaseProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

ScaleBaseProcessor.jfields <- function(this) {
    invisible(NULL)
}
ScaleBaseProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScaleBaseProcessor.jfields(this)
    invisible(this)
}
ScaleBaseProcessor.jnew_0 <- function() { this <- JR.newObject(ScaleBaseProcessor.jclass); ScaleBaseProcessor.jinit_0(this); this }

ScaleBaseProcessor.jm_getInstance_0 <- function() {
        return(ScaleBaseProcessor.jstatic_instance())
}

ScaleBaseProcessor.jvm_update_8 <- function(this, originalImage, originalImageArray, imageToShowArray, index, scaleX, scaleY, maxScaleX, maxScaleY) {
}
JR.defineMethod(ScaleBaseProcessor.jclass, "jm_update_8", ScaleBaseProcessor.jvm_update_8)



