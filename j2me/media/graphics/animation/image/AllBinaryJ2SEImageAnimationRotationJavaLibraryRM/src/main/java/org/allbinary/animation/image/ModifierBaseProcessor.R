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

ModifierBaseProcessor.jclass <- JR.newClass("ModifierBaseProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
ModifierBaseProcessor.jcell_instance <- NULL
ModifierBaseProcessor.jclinitDone <- FALSE
ModifierBaseProcessor.jclinit <- function() {
    if (!ModifierBaseProcessor.jclinitDone) {
        ModifierBaseProcessor.jclinitDone <<- TRUE
        ModifierBaseProcessor.jcell_instance <<- ModifierBaseProcessor.jnew_0()
    }
    invisible(NULL)
}
ModifierBaseProcessor.jstatic_instance <- function() { ModifierBaseProcessor.jclinit(); ModifierBaseProcessor.jcell_instance }
ModifierBaseProcessor.jsetstatic_instance <- function(jvalue) { ModifierBaseProcessor.jclinit(); ModifierBaseProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

ModifierBaseProcessor.jfields <- function(this) {
    invisible(NULL)
}
ModifierBaseProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ModifierBaseProcessor.jfields(this)
    invisible(this)
}
ModifierBaseProcessor.jnew_0 <- function() { this <- JR.newObject(ModifierBaseProcessor.jclass); ModifierBaseProcessor.jinit_0(this); this }

ModifierBaseProcessor.jm_getInstance_0 <- function() {
        return(ModifierBaseProcessor.jstatic_instance())
}

ModifierBaseProcessor.jvm_updateColor_5 <- function(this, imageModifierUtil, originalImage, imageToShow, index, basicColor) {
}
JR.defineMethod(ModifierBaseProcessor.jclass, "jm_updateColor_5", ModifierBaseProcessor.jvm_updateColor_5)

ModifierBaseProcessor.jvm_updateAlpha_5 <- function(this, imageModifierUtil, originalImage, imageToShow, index, alpha) {
}
JR.defineMethod(ModifierBaseProcessor.jclass, "jm_updateAlpha_5", ModifierBaseProcessor.jvm_updateAlpha_5)



