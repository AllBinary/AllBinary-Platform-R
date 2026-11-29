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

IndexedAnimationBehavior.jclass <- JR.newClass("IndexedAnimationBehavior", function() AnimationBehavior.jclass, function() list(),
    list(frameDelayTime = 0, loopTotal = 0, elapsedTime = 0, loopIndex = 0), FALSE)
IndexedAnimationBehavior.jclinitDone <- FALSE
IndexedAnimationBehavior.jclinit <- function() {
    if (!IndexedAnimationBehavior.jclinitDone) {
        IndexedAnimationBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IndexedAnimationBehavior.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

IndexedAnimationBehavior.jinit_2 <- function(this, loopTotal, frameDelayTime) {
    AnimationBehavior.jinit_0(this)
    IndexedAnimationBehavior.jfields(this)
        this$loopTotal <- loopTotal
        this$frameDelayTime <- frameDelayTime
    invisible(this)
}
IndexedAnimationBehavior.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(IndexedAnimationBehavior.jclass); IndexedAnimationBehavior.jinit_2(this, jp1, jp2); this }

IndexedAnimationBehavior.jvm_reset_0 <- function(this) {
        this$loopIndex <- 0
}
JR.defineMethod(IndexedAnimationBehavior.jclass, "jm_reset_0", IndexedAnimationBehavior.jvm_reset_0)



