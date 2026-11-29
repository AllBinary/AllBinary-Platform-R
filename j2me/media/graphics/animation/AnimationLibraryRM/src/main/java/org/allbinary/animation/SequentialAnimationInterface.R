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

SequentialAnimationInterface.jclass <- JR.newClass("SequentialAnimationInterface", function() NULL, function() list(AnimationInterface.jclass, SequenceInterface.jclass),
    list(), TRUE)
SequentialAnimationInterface.jclinitDone <- FALSE
SequentialAnimationInterface.jclinit <- function() {
    if (!SequentialAnimationInterface.jclinitDone) {
        SequentialAnimationInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(SequentialAnimationInterface.jclass, "jm_getSize_0")
JR.declareMethod(SequentialAnimationInterface.jclass, "jm_previousFrame_0")



