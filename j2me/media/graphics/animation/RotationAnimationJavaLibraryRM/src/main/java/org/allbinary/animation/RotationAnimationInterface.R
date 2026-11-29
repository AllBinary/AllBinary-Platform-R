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

RotationAnimationInterface.jclass <- JR.newClass("RotationAnimationInterface", function() NULL, function() list(IndexedAnimationInterface.jclass, DirectionalInterface.jclass),
    list(), TRUE)
RotationAnimationInterface.jclinitDone <- FALSE
RotationAnimationInterface.jclinit <- function() {
    if (!RotationAnimationInterface.jclinitDone) {
        RotationAnimationInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(RotationAnimationInterface.jclass, "jm_getAngleInfoP_0")
JR.declareMethod(RotationAnimationInterface.jclass, "jm_nextRotation_0")
JR.declareMethod(RotationAnimationInterface.jclass, "jm_previousRotation_0")



