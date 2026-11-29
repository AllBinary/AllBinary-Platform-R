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

AlphaBaseProcessor.jclass <- JR.newClass("AlphaBaseProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
AlphaBaseProcessor.jcell_instance <- NULL
AlphaBaseProcessor.jclinitDone <- FALSE
AlphaBaseProcessor.jclinit <- function() {
    if (!AlphaBaseProcessor.jclinitDone) {
        AlphaBaseProcessor.jclinitDone <<- TRUE
        AlphaBaseProcessor.jcell_instance <<- AlphaBaseProcessor.jnew_0()
    }
    invisible(NULL)
}
AlphaBaseProcessor.jstatic_instance <- function() { AlphaBaseProcessor.jclinit(); AlphaBaseProcessor.jcell_instance }
AlphaBaseProcessor.jsetstatic_instance <- function(jvalue) { AlphaBaseProcessor.jclinit(); AlphaBaseProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

AlphaBaseProcessor.jfields <- function(this) {
    invisible(NULL)
}
AlphaBaseProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AlphaBaseProcessor.jfields(this)
    invisible(this)
}
AlphaBaseProcessor.jnew_0 <- function() { this <- JR.newObject(AlphaBaseProcessor.jclass); AlphaBaseProcessor.jinit_0(this); this }

AlphaBaseProcessor.jm_getInstance_0 <- function() {
        return(AlphaBaseProcessor.jstatic_instance())
}

AlphaBaseProcessor.jvm_setAlpha_4 <- function(this, imageModifierUtil, originalImage, imageToShow, alpha) {
}
JR.defineMethod(AlphaBaseProcessor.jclass, "jm_setAlpha_4", AlphaBaseProcessor.jvm_setAlpha_4)



