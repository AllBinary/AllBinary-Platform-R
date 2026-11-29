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

ChangeColorProcessor.jclass <- JR.newClass("ChangeColorProcessor", function() ModifierBaseProcessor.jclass, function() list(),
    list(), FALSE)
ChangeColorProcessor.jcell_instanceC <- NULL
ChangeColorProcessor.jclinitDone <- FALSE
ChangeColorProcessor.jclinit <- function() {
    if (!ChangeColorProcessor.jclinitDone) {
        ChangeColorProcessor.jclinitDone <<- TRUE
        ChangeColorProcessor.jcell_instanceC <<- ChangeColorProcessor.jnew_0()
    }
    invisible(NULL)
}
ChangeColorProcessor.jstatic_instanceC <- function() { ChangeColorProcessor.jclinit(); ChangeColorProcessor.jcell_instanceC }
ChangeColorProcessor.jsetstatic_instanceC <- function(jvalue) { ChangeColorProcessor.jclinit(); ChangeColorProcessor.jcell_instanceC <<- jvalue; invisible(jvalue) }

ChangeColorProcessor.jfields <- function(this) {
    invisible(NULL)
}
ChangeColorProcessor.jinit_0 <- function(this) {
    ModifierBaseProcessor.jinit_0(this)
    ChangeColorProcessor.jfields(this)
    invisible(this)
}
ChangeColorProcessor.jnew_0 <- function() { this <- JR.newObject(ChangeColorProcessor.jclass); ChangeColorProcessor.jinit_0(this); this }

ChangeColorProcessor.jm_getInstance_0 <- function() {
        return(ChangeColorProcessor.jstatic_instanceC())
}

ChangeColorProcessor.jvm_updateColor_5 <- function(this, imageModifierUtil, originalImage, imageToShow, index, basicColor) {
        JR.send(imageModifierUtil, "jm_changeColor_4", originalImage, imageToShow, index, basicColor)
}
JR.defineMethod(ChangeColorProcessor.jclass, "jm_updateColor_5", ChangeColorProcessor.jvm_updateColor_5)



