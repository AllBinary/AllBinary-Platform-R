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
# package org.allbinary.animation.compound

CompoundAnimationInterface.jclass <- JR.newClass("CompoundAnimationInterface", function() NULL, function() list(AnimationInterface.jclass),
    list(), TRUE)
CompoundAnimationInterface.jclinitDone <- FALSE
CompoundAnimationInterface.jclinit <- function() {
    if (!CompoundAnimationInterface.jclinitDone) {
        CompoundAnimationInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(CompoundAnimationInterface.jclass, "jm_nextAnimation_0")
JR.declareMethod(CompoundAnimationInterface.jclass, "jm_previousAnimation_0")
JR.declareMethod(CompoundAnimationInterface.jclass, "jm_setAnimation_1")
JR.declareMethod(CompoundAnimationInterface.jclass, "jm_getCurrentAnimation_0")



