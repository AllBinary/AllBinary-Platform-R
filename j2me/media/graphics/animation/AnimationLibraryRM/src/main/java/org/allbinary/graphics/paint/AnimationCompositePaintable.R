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
# package org.allbinary.graphics.paint

AnimationCompositePaintable.jclass <- JR.newClass("AnimationCompositePaintable", function() InitUpdatePaintable.jclass, function() list(),
    list(animationInterface = NULL), FALSE)
AnimationCompositePaintable.jclinitDone <- FALSE
AnimationCompositePaintable.jclinit <- function() {
    if (!AnimationCompositePaintable.jclinitDone) {
        AnimationCompositePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnimationCompositePaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AnimationCompositePaintable.jinit_1 <- function(this, animationInterface) {
    InitUpdatePaintable.jinit_0(this)
    AnimationCompositePaintable.jfields(this)
        this$animationInterface <- animationInterface
    invisible(this)
}
AnimationCompositePaintable.jnew_1 <- function(jp1) { this <- JR.newObject(AnimationCompositePaintable.jclass); AnimationCompositePaintable.jinit_1(this, jp1); this }

AnimationCompositePaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, 0, 0)
}
JR.defineMethod(AnimationCompositePaintable.jclass, "jm_paint_1", AnimationCompositePaintable.jvm_paint_1)

AnimationCompositePaintable.jvm_paintThreed_1 <- function(this, graphics) {
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, 0, 0, 0)
}
JR.defineMethod(AnimationCompositePaintable.jclass, "jm_paintThreed_1", AnimationCompositePaintable.jvm_paintThreed_1)



