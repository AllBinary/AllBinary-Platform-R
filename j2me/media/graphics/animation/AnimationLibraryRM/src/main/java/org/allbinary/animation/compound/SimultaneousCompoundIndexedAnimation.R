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

SimultaneousCompoundIndexedAnimation.jclass <- JR.newClass("SimultaneousCompoundIndexedAnimation", function() IndexedAnimation.jclass, function() list(),
    list(animationInterfaceArray = NULL), FALSE)
SimultaneousCompoundIndexedAnimation.jclinitDone <- FALSE
SimultaneousCompoundIndexedAnimation.jclinit <- function() {
    if (!SimultaneousCompoundIndexedAnimation.jclinitDone) {
        SimultaneousCompoundIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimultaneousCompoundIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SimultaneousCompoundIndexedAnimation.jinit_2 <- function(this, animationInterfaceArray, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        SimultaneousCompoundIndexedAnimation.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
    invisible(this)
}
SimultaneousCompoundIndexedAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimultaneousCompoundIndexedAnimation.jclass); SimultaneousCompoundIndexedAnimation.jinit_2(this, jp1, jp2); this }

SimultaneousCompoundIndexedAnimation.jvm_setFrame_1 <- function(this, frameIndex) {
        indexedAnimation <- NULL
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            indexedAnimation <- JR.aget(this$animationInterfaceArray, index)
            JR.send(indexedAnimation, "jm_setFrame_1", frameIndex)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_setFrame_1", SimultaneousCompoundIndexedAnimation.jvm_setFrame_1)

SimultaneousCompoundIndexedAnimation.jvm_getFrame_0 <- function(this) {
        indexedAnimation <- JR.aget(this$animationInterfaceArray, 0)
        return(JR.send(indexedAnimation, "jm_getFrame_0"))
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_getFrame_0", SimultaneousCompoundIndexedAnimation.jvm_getFrame_0)

SimultaneousCompoundIndexedAnimation.jvm_getSize_0 <- function(this) {
        indexedAnimation <- JR.aget(this$animationInterfaceArray, 0)
        return(JR.send(indexedAnimation, "jm_getSize_0"))
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_getSize_0", SimultaneousCompoundIndexedAnimation.jvm_getSize_0)

SimultaneousCompoundIndexedAnimation.jvm_previousFrame_0 <- function(this) {
        indexedAnimation <- NULL
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            indexedAnimation <- JR.aget(this$animationInterfaceArray, index)
            JR.send(indexedAnimation, "jm_previousFrame_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_previousFrame_0", SimultaneousCompoundIndexedAnimation.jvm_previousFrame_0)

SimultaneousCompoundIndexedAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_setSequence_1", SimultaneousCompoundIndexedAnimation.jvm_setSequence_1)

SimultaneousCompoundIndexedAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_getSequence_0", SimultaneousCompoundIndexedAnimation.jvm_getSequence_0)

SimultaneousCompoundIndexedAnimation.jvm_nextFrame_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_nextFrame_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_nextFrame_0", SimultaneousCompoundIndexedAnimation.jvm_nextFrame_0)

SimultaneousCompoundIndexedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        size <- JR.alength(this$animationInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintXY_3", graphics, x, y)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_paintXY_3", SimultaneousCompoundIndexedAnimation.jvm_paintXY_3)

SimultaneousCompoundIndexedAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        size <- JR.alength(this$animationInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintThreedXYZ_4", graphics, x, y, z)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_paintThreedXYZ_4", SimultaneousCompoundIndexedAnimation.jvm_paintThreedXYZ_4)

SimultaneousCompoundIndexedAnimation.jvm_getAnimationInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceArray)
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_getAnimationInterfaceArray_0", SimultaneousCompoundIndexedAnimation.jvm_getAnimationInterfaceArray_0)

SimultaneousCompoundIndexedAnimation.jvm_setAnimationInterfaceArray_1 <- function(this, animationInterfaceArray) {
        this$animationInterfaceArray <- animationInterfaceArray
}
JR.defineMethod(SimultaneousCompoundIndexedAnimation.jclass, "jm_setAnimationInterfaceArray_1", SimultaneousCompoundIndexedAnimation.jvm_setAnimationInterfaceArray_1)



