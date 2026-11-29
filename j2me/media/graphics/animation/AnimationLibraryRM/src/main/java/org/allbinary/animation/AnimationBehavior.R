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
# package org.allbinary.animation

AnimationBehavior.jclass <- JR.newClass("AnimationBehavior", function() JObject.jclass, function() list(),
    list(), FALSE)
AnimationBehavior.jcell_instance <- NULL
AnimationBehavior.jclinitDone <- FALSE
AnimationBehavior.jclinit <- function() {
    if (!AnimationBehavior.jclinitDone) {
        AnimationBehavior.jclinitDone <<- TRUE
        AnimationBehavior.jcell_instance <<- AnimationBehavior.jnew_0()
    }
    invisible(NULL)
}
AnimationBehavior.jstatic_instance <- function() { AnimationBehavior.jclinit(); AnimationBehavior.jcell_instance }
AnimationBehavior.jsetstatic_instance <- function(jvalue) { AnimationBehavior.jclinit(); AnimationBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

AnimationBehavior.jfields <- function(this) {
    invisible(NULL)
}
AnimationBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnimationBehavior.jfields(this)
    invisible(this)
}
AnimationBehavior.jnew_0 <- function() { this <- JR.newObject(AnimationBehavior.jclass); AnimationBehavior.jinit_0(this); this }

AnimationBehavior.jm_getInstance_0 <- function() {
        return(AnimationBehavior.jstatic_instance())
}

AnimationBehavior.jvm_reset_0 <- function(this) {
}
JR.defineMethod(AnimationBehavior.jclass, "jm_reset_0", AnimationBehavior.jvm_reset_0)



