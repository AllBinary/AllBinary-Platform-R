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

AnimationBehaviorFactory.jclass <- JR.newClass("AnimationBehaviorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AnimationBehaviorFactory.jcell_instance <- NULL
AnimationBehaviorFactory.jclinitDone <- FALSE
AnimationBehaviorFactory.jclinit <- function() {
    if (!AnimationBehaviorFactory.jclinitDone) {
        AnimationBehaviorFactory.jclinitDone <<- TRUE
        AnimationBehaviorFactory.jcell_instance <<- AnimationBehaviorFactory.jnew_0()
    }
    invisible(NULL)
}
AnimationBehaviorFactory.jstatic_instance <- function() { AnimationBehaviorFactory.jclinit(); AnimationBehaviorFactory.jcell_instance }
AnimationBehaviorFactory.jsetstatic_instance <- function(jvalue) { AnimationBehaviorFactory.jclinit(); AnimationBehaviorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AnimationBehaviorFactory.jfields <- function(this) {
    invisible(NULL)
}
AnimationBehaviorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnimationBehaviorFactory.jfields(this)
    invisible(this)
}
AnimationBehaviorFactory.jnew_0 <- function() { this <- JR.newObject(AnimationBehaviorFactory.jclass); AnimationBehaviorFactory.jinit_0(this); this }

AnimationBehaviorFactory.jm_getInstance_0 <- function() {
        return(AnimationBehaviorFactory.jstatic_instance())
}

AnimationBehaviorFactory.jvm_getOrCreateInstance_0 <- function(this) {
        return(AnimationBehavior.jm_getInstance_0())
}
JR.defineMethod(AnimationBehaviorFactory.jclass, "jm_getOrCreateInstance_0", AnimationBehaviorFactory.jvm_getOrCreateInstance_0)



