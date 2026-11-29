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

SimultaneousCompoundIndexAnimation.jclass <- JR.newClass("SimultaneousCompoundIndexAnimation", function() IndexedAnimation.jclass, function() list(),
    list(animationInterfaceArray = NULL), FALSE)
SimultaneousCompoundIndexAnimation.jclinitDone <- FALSE
SimultaneousCompoundIndexAnimation.jclinit <- function() {
    if (!SimultaneousCompoundIndexAnimation.jclinitDone) {
        SimultaneousCompoundIndexAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimultaneousCompoundIndexAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SimultaneousCompoundIndexAnimation.jinit_2 <- function(this, animationInterfaceArray, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        SimultaneousCompoundIndexAnimation.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
    invisible(this)
}
SimultaneousCompoundIndexAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimultaneousCompoundIndexAnimation.jclass); SimultaneousCompoundIndexAnimation.jinit_2(this, jp1, jp2); this }

SimultaneousCompoundIndexAnimation.jvm_setFrame_1 <- function(this, frameIndex) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_setFrame_1", frameIndex)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_setFrame_1", SimultaneousCompoundIndexAnimation.jvm_setFrame_1)

SimultaneousCompoundIndexAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getFrame_0"))
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_getFrame_0", SimultaneousCompoundIndexAnimation.jvm_getFrame_0)

SimultaneousCompoundIndexAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getAnimationSize_0"))
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_getAnimationSize_0", SimultaneousCompoundIndexAnimation.jvm_getAnimationSize_0)

SimultaneousCompoundIndexAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getSize_0"))
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_getSize_0", SimultaneousCompoundIndexAnimation.jvm_getSize_0)

SimultaneousCompoundIndexAnimation.jvm_previousFrame_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_previousFrame_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_previousFrame_0", SimultaneousCompoundIndexAnimation.jvm_previousFrame_0)

SimultaneousCompoundIndexAnimation.jvm_nextFrame_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_nextFrame_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_nextFrame_0", SimultaneousCompoundIndexAnimation.jvm_nextFrame_0)

SimultaneousCompoundIndexAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_setSequence_1", SimultaneousCompoundIndexAnimation.jvm_setSequence_1)

SimultaneousCompoundIndexAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_getSequence_0", SimultaneousCompoundIndexAnimation.jvm_getSequence_0)

SimultaneousCompoundIndexAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintXY_3", graphics, x, y)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_paintXY_3", SimultaneousCompoundIndexAnimation.jvm_paintXY_3)

SimultaneousCompoundIndexAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintThreedXYZ_4", graphics, x, y, z)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_paintThreedXYZ_4", SimultaneousCompoundIndexAnimation.jvm_paintThreedXYZ_4)

SimultaneousCompoundIndexAnimation.jvm_set_1 <- function(this, gl) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_set_1", gl)
            }
        }
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_set_1", SimultaneousCompoundIndexAnimation.jvm_set_1)

SimultaneousCompoundIndexAnimation.jvm_getAnimationInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceArray)
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_getAnimationInterfaceArray_0", SimultaneousCompoundIndexAnimation.jvm_getAnimationInterfaceArray_0)

SimultaneousCompoundIndexAnimation.jvm_setAnimationInterfaceArray_1 <- function(this, animationInterfaceArray) {
        this$animationInterfaceArray <- animationInterfaceArray
}
JR.defineMethod(SimultaneousCompoundIndexAnimation.jclass, "jm_setAnimationInterfaceArray_1", SimultaneousCompoundIndexAnimation.jvm_setAnimationInterfaceArray_1)



