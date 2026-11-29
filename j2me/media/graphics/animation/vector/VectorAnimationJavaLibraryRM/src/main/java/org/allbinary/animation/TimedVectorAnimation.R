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

TimedVectorAnimation.jclass <- JR.newClass("TimedVectorAnimation", function() VectorAnimation.jclass, function() list(),
    list(timeElapsedHelper = NULL), FALSE)
TimedVectorAnimation.jclinitDone <- FALSE
TimedVectorAnimation.jclinit <- function() {
    if (!TimedVectorAnimation.jclinitDone) {
        TimedVectorAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimedVectorAnimation.jfields <- function(this) {
    this$timeElapsedHelper <- TimeDelayHelper.jnew_1(200)
    invisible(NULL)
}

TimedVectorAnimation.jinit_3 <- function(this, currentPoints, basicColor, animationBehavior) {
        VectorAnimation.jinit_3(this, currentPoints, basicColor, animationBehavior)
        TimedVectorAnimation.jfields(this)
    invisible(this)
}
TimedVectorAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TimedVectorAnimation.jclass); TimedVectorAnimation.jinit_3(this, jp1, jp2, jp3); this }

TimedVectorAnimation.jvm_nextFrame_0 <- function(this) {
        if (JR.send(this$timeElapsedHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            JR.sendSuper(TimedVectorAnimation.jclass, this, "jm_nextFrame_0")
        }
}
JR.defineMethod(TimedVectorAnimation.jclass, "jm_nextFrame_0", TimedVectorAnimation.jvm_nextFrame_0)



