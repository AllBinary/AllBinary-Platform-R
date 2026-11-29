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

AlphaProcessor.jclass <- JR.newClass("AlphaProcessor", function() ModifierBaseProcessor.jclass, function() list(),
    list(), FALSE)
AlphaProcessor.jcell_instanceC <- NULL
AlphaProcessor.jclinitDone <- FALSE
AlphaProcessor.jclinit <- function() {
    if (!AlphaProcessor.jclinitDone) {
        AlphaProcessor.jclinitDone <<- TRUE
        AlphaProcessor.jcell_instanceC <<- AlphaProcessor.jnew_0()
    }
    invisible(NULL)
}
AlphaProcessor.jstatic_instanceC <- function() { AlphaProcessor.jclinit(); AlphaProcessor.jcell_instanceC }
AlphaProcessor.jsetstatic_instanceC <- function(jvalue) { AlphaProcessor.jclinit(); AlphaProcessor.jcell_instanceC <<- jvalue; invisible(jvalue) }

AlphaProcessor.jfields <- function(this) {
    invisible(NULL)
}
AlphaProcessor.jinit_0 <- function(this) {
    ModifierBaseProcessor.jinit_0(this)
    AlphaProcessor.jfields(this)
    invisible(this)
}
AlphaProcessor.jnew_0 <- function() { this <- JR.newObject(AlphaProcessor.jclass); AlphaProcessor.jinit_0(this); this }

AlphaProcessor.jm_getInstance_0 <- function() {
        return(AlphaProcessor.jstatic_instanceC())
}

AlphaProcessor.jvm_updateAlpha_5 <- function(this, imageModifierUtil, originalImage, imageToShow, index, alpha) {
        JR.send(imageModifierUtil, "jm_setAlpha_4", originalImage, imageToShow, index, alpha)
}
JR.defineMethod(AlphaProcessor.jclass, "jm_updateAlpha_5", AlphaProcessor.jvm_updateAlpha_5)



