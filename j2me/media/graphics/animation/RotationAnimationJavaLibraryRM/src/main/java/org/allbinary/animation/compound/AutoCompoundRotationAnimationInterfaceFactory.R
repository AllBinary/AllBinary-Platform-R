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

AutoCompoundRotationAnimationInterfaceFactory.jclass <- JR.newClass("AutoCompoundRotationAnimationInterfaceFactory", function() CompoundAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
AutoCompoundRotationAnimationInterfaceFactory.jclinitDone <- FALSE
AutoCompoundRotationAnimationInterfaceFactory.jclinit <- function() {
    if (!AutoCompoundRotationAnimationInterfaceFactory.jclinitDone) {
        AutoCompoundRotationAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AutoCompoundRotationAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

AutoCompoundRotationAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        CompoundAnimationInterfaceFactory.jinit_2(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        AutoCompoundRotationAnimationInterfaceFactory.jfields(this)
    invisible(this)
}
AutoCompoundRotationAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AutoCompoundRotationAnimationInterfaceFactory.jclass); AutoCompoundRotationAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

AutoCompoundRotationAnimationInterfaceFactory.jvm_createArray_1 <- function(this, size) {
        return(JR.newArray(NULL, size))
}
JR.defineMethod(AutoCompoundRotationAnimationInterfaceFactory.jclass, "jm_createArray_1", AutoCompoundRotationAnimationInterfaceFactory.jvm_createArray_1)

AutoCompoundRotationAnimationInterfaceFactory.jvm_createAnimation_1 <- function(this, animationInterfaceArray) {
        return(AutoCompoundRotationAnimation.jnew_2(animationInterfaceArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(AutoCompoundRotationAnimationInterfaceFactory.jclass, "jm_createAnimation_1", AutoCompoundRotationAnimationInterfaceFactory.jvm_createAnimation_1)



