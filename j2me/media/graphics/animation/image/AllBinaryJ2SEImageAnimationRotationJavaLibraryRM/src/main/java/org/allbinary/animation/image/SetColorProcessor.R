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

SetColorProcessor.jclass <- JR.newClass("SetColorProcessor", function() ModifierBaseProcessor.jclass, function() list(),
    list(), FALSE)
SetColorProcessor.jcell_instanceC <- NULL
SetColorProcessor.jclinitDone <- FALSE
SetColorProcessor.jclinit <- function() {
    if (!SetColorProcessor.jclinitDone) {
        SetColorProcessor.jclinitDone <<- TRUE
        SetColorProcessor.jcell_instanceC <<- SetColorProcessor.jnew_0()
    }
    invisible(NULL)
}
SetColorProcessor.jstatic_instanceC <- function() { SetColorProcessor.jclinit(); SetColorProcessor.jcell_instanceC }
SetColorProcessor.jsetstatic_instanceC <- function(jvalue) { SetColorProcessor.jclinit(); SetColorProcessor.jcell_instanceC <<- jvalue; invisible(jvalue) }

SetColorProcessor.jfields <- function(this) {
    invisible(NULL)
}
SetColorProcessor.jinit_0 <- function(this) {
    ModifierBaseProcessor.jinit_0(this)
    SetColorProcessor.jfields(this)
    invisible(this)
}
SetColorProcessor.jnew_0 <- function() { this <- JR.newObject(SetColorProcessor.jclass); SetColorProcessor.jinit_0(this); this }

SetColorProcessor.jm_getInstance_0 <- function() {
        return(SetColorProcessor.jstatic_instanceC())
}

SetColorProcessor.jvm_updateColor_5 <- function(this, imageModifierUtil, originalImage, imageToShow, index, basicColor) {
        JR.send(imageModifierUtil, "jm_setColor_4", originalImage, imageToShow, index, basicColor)
}
JR.defineMethod(SetColorProcessor.jclass, "jm_updateColor_5", SetColorProcessor.jvm_updateColor_5)



