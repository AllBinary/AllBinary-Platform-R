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

TimedVectorAnimationFactory.jclass <- JR.newClass("TimedVectorAnimationFactory", function() JObject.jclass, function() list(VectorAnimationFactoryInterface.jclass),
    list(), FALSE)
TimedVectorAnimationFactory.jclinitDone <- FALSE
TimedVectorAnimationFactory.jclinit <- function() {
    if (!TimedVectorAnimationFactory.jclinitDone) {
        TimedVectorAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimedVectorAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}
TimedVectorAnimationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimedVectorAnimationFactory.jfields(this)
    invisible(this)
}
TimedVectorAnimationFactory.jnew_0 <- function() { this <- JR.newObject(TimedVectorAnimationFactory.jclass); TimedVectorAnimationFactory.jinit_0(this); this }

TimedVectorAnimationFactory.jvm_getInstance_2 <- function(this, points, basicColor) {
        return(TimedVectorAnimation.jnew_3(points, basicColor, AnimationBehavior.jm_getInstance_0()))
}
JR.defineMethod(TimedVectorAnimationFactory.jclass, "jm_getInstance_2", TimedVectorAnimationFactory.jvm_getInstance_2)



