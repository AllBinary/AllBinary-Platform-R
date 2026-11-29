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
# package org.allbinary.animation

VectorAnimationFactory.jclass <- JR.newClass("VectorAnimationFactory", function() JObject.jclass, function() list(VectorAnimationFactoryInterface.jclass),
    list(), FALSE)
VectorAnimationFactory.jclinitDone <- FALSE
VectorAnimationFactory.jclinit <- function() {
    if (!VectorAnimationFactory.jclinitDone) {
        VectorAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}
VectorAnimationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorAnimationFactory.jfields(this)
    invisible(this)
}
VectorAnimationFactory.jnew_0 <- function() { this <- JR.newObject(VectorAnimationFactory.jclass); VectorAnimationFactory.jinit_0(this); this }

VectorAnimationFactory.jvm_getInstance_2 <- function(this, points, basicColor) {
        return(VectorAnimation.jnew_3(points, basicColor, AnimationBehavior.jm_getInstance_0()))
}
JR.defineMethod(VectorAnimationFactory.jclass, "jm_getInstance_2", VectorAnimationFactory.jvm_getInstance_2)



