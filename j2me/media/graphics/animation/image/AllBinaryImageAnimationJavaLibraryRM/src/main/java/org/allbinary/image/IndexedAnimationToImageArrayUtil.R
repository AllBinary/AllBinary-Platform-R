#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.image

IndexedAnimationToImageArrayUtil.jclass <- JR.newClass("IndexedAnimationToImageArrayUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
IndexedAnimationToImageArrayUtil.jclinitDone <- FALSE
IndexedAnimationToImageArrayUtil.jclinit <- function() {
    if (!IndexedAnimationToImageArrayUtil.jclinitDone) {
        IndexedAnimationToImageArrayUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IndexedAnimationToImageArrayUtil.jfields <- function(this) {
    invisible(NULL)
}
IndexedAnimationToImageArrayUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    IndexedAnimationToImageArrayUtil.jfields(this)
    invisible(this)
}
IndexedAnimationToImageArrayUtil.jnew_0 <- function() { this <- JR.newObject(IndexedAnimationToImageArrayUtil.jclass); IndexedAnimationToImageArrayUtil.jinit_0(this); this }

IndexedAnimationToImageArrayUtil.jm_getInstance_3 <- function(width, height, sequentialAnimationInterface) {
        size <- JR.send(sequentialAnimationInterface, "jm_getAnimationSize_0")
        imageArray <- JR.newArray(NULL, size)
        {
            index <- 0
            while (index < size) {
            JR.send(sequentialAnimationInterface, "jm_setFrame_1", index)
            JR.aset(imageArray, index, JR.send(AnimationFrameToImageUtil.jm_getInstance_0(), "jm_getInstanceWH_3", width, height, sequentialAnimationInterface))
                index <- JR.i32(index + 1)
            }
        }
        return(imageArray)
}



