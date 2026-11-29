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

IndexedAnimationBehaviorFactory.jclass <- JR.newClass("IndexedAnimationBehaviorFactory", function() AnimationBehaviorFactory.jclass, function() list(),
    list(frameDelayTime = 0, loopTotal = 0), FALSE)
IndexedAnimationBehaviorFactory.jclinitDone <- FALSE
IndexedAnimationBehaviorFactory.jclinit <- function() {
    if (!IndexedAnimationBehaviorFactory.jclinitDone) {
        IndexedAnimationBehaviorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IndexedAnimationBehaviorFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

IndexedAnimationBehaviorFactory.jinit_2 <- function(this, loopTotal, frameDelayTime) {
    AnimationBehaviorFactory.jinit_0(this)
    IndexedAnimationBehaviorFactory.jfields(this)
        this$loopTotal <- loopTotal
        this$frameDelayTime <- frameDelayTime
    invisible(this)
}
IndexedAnimationBehaviorFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(IndexedAnimationBehaviorFactory.jclass); IndexedAnimationBehaviorFactory.jinit_2(this, jp1, jp2); this }

IndexedAnimationBehaviorFactory.jvm_getOrCreateInstance_0 <- function(this) {
        return(IndexedAnimationBehavior.jnew_2(this$loopTotal, this$frameDelayTime))
}
JR.defineMethod(IndexedAnimationBehaviorFactory.jclass, "jm_getOrCreateInstance_0", IndexedAnimationBehaviorFactory.jvm_getOrCreateInstance_0)



