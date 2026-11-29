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
# package org.allbinary.animation.image

ImageAnimation.jclass <- JR.newClass("ImageAnimation", function() IndexedAnimation.jclass, function() list(),
    list(image = NULL, anchor = 0), FALSE)
ImageAnimation.jclinitDone <- FALSE
ImageAnimation.jclinit <- function() {
    if (!ImageAnimation.jclinitDone) {
        ImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageAnimation.jfields <- function(this) {
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

ImageAnimation.jinit_2 <- function(this, image, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        ImageAnimation.jfields(this)
        this$image <- image
    invisible(this)
}
ImageAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageAnimation.jclass); ImageAnimation.jinit_2(this, jp1, jp2); this }

ImageAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(ImageAnimation.jclass, "jm_getAnimationSize_0", ImageAnimation.jvm_getAnimationSize_0)

ImageAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(ImageAnimation.jclass, "jm_nextFrame_0", ImageAnimation.jvm_nextFrame_0)

ImageAnimation.jvm_previousFrame_0 <- function(this) {
}
JR.defineMethod(ImageAnimation.jclass, "jm_previousFrame_0", ImageAnimation.jvm_previousFrame_0)

ImageAnimation.jvm_setFrame_1 <- function(this, index) {
}
JR.defineMethod(ImageAnimation.jclass, "jm_setFrame_1", ImageAnimation.jvm_setFrame_1)

ImageAnimation.jvm_getFrame_0 <- function(this) {
        return(0)
}
JR.defineMethod(ImageAnimation.jclass, "jm_getFrame_0", ImageAnimation.jvm_getFrame_0)

ImageAnimation.jvm_getSize_0 <- function(this) {
        return(1)
}
JR.defineMethod(ImageAnimation.jclass, "jm_getSize_0", ImageAnimation.jvm_getSize_0)

ImageAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(ImageAnimation.jclass, "jm_setSequence_1", ImageAnimation.jvm_setSequence_1)

ImageAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(ImageAnimation.jclass, "jm_getSequence_0", ImageAnimation.jvm_getSequence_0)

ImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawImage_4", this$image, x, y, this$anchor)
}
JR.defineMethod(ImageAnimation.jclass, "jm_paintXY_3", ImageAnimation.jvm_paintXY_3)

ImageAnimation.jvm_getImage_0 <- function(this) {
        return(this$image)
}
JR.defineMethod(ImageAnimation.jclass, "jm_getImage_0", ImageAnimation.jvm_getImage_0)

ImageAnimation.jvm_close_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(ImageAnimation.jclass, "jm_close_0", ImageAnimation.jvm_close_0)

ImageAnimation.jvm_finalize_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(ImageAnimation.jclass, "jm_finalize_0", ImageAnimation.jvm_finalize_0)



