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

SimultaneousCompoundRotationAnimation.jclass <- JR.newClass("SimultaneousCompoundRotationAnimation", function() RotationAnimation.jclass, function() list(),
    list(animationInterfaceArray = NULL), FALSE)
SimultaneousCompoundRotationAnimation.jclinitDone <- FALSE
SimultaneousCompoundRotationAnimation.jclinit <- function() {
    if (!SimultaneousCompoundRotationAnimation.jclinitDone) {
        SimultaneousCompoundRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimultaneousCompoundRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SimultaneousCompoundRotationAnimation.jinit_2 <- function(this, animationInterfaceArray, animationBehavior) {
        RotationAnimation.jinit_3(this, AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), animationBehavior)
        SimultaneousCompoundRotationAnimation.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
    invisible(this)
}
SimultaneousCompoundRotationAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimultaneousCompoundRotationAnimation.jclass); SimultaneousCompoundRotationAnimation.jinit_2(this, jp1, jp2); this }

SimultaneousCompoundRotationAnimation.jvm_setFrame_1 <- function(this, frameIndex) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_setFrame_1", frameIndex)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_setFrame_1", SimultaneousCompoundRotationAnimation.jvm_setFrame_1)

SimultaneousCompoundRotationAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getFrame_0"))
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_getFrame_0", SimultaneousCompoundRotationAnimation.jvm_getFrame_0)

SimultaneousCompoundRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getAnimationSize_0"))
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_getAnimationSize_0", SimultaneousCompoundRotationAnimation.jvm_getAnimationSize_0)

SimultaneousCompoundRotationAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getSize_0"))
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_getSize_0", SimultaneousCompoundRotationAnimation.jvm_getSize_0)

SimultaneousCompoundRotationAnimation.jvm_previousFrame_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_previousFrame_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_previousFrame_0", SimultaneousCompoundRotationAnimation.jvm_previousFrame_0)

SimultaneousCompoundRotationAnimation.jvm_nextFrame_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_nextFrame_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_nextFrame_0", SimultaneousCompoundRotationAnimation.jvm_nextFrame_0)

SimultaneousCompoundRotationAnimation.jvm_previousRotation_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_previousRotation_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_previousRotation_0", SimultaneousCompoundRotationAnimation.jvm_previousRotation_0)

SimultaneousCompoundRotationAnimation.jvm_nextRotation_0 <- function(this) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_nextRotation_0")
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_nextRotation_0", SimultaneousCompoundRotationAnimation.jvm_nextRotation_0)

SimultaneousCompoundRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_setSequence_1", SimultaneousCompoundRotationAnimation.jvm_setSequence_1)

SimultaneousCompoundRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_getSequence_0", SimultaneousCompoundRotationAnimation.jvm_getSequence_0)

SimultaneousCompoundRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintXY_3", graphics, x, y)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_paintXY_3", SimultaneousCompoundRotationAnimation.jvm_paintXY_3)

SimultaneousCompoundRotationAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintThreedXYZ_4", graphics, x, y, z)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_paintThreedXYZ_4", SimultaneousCompoundRotationAnimation.jvm_paintThreedXYZ_4)

SimultaneousCompoundRotationAnimation.jvm_setFrameByDirection_1 <- function(this, direction) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_setFrameByDirection_1", direction)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_setFrameByDirection_1", SimultaneousCompoundRotationAnimation.jvm_setFrameByDirection_1)

SimultaneousCompoundRotationAnimation.jvm_setFrameToAngle_1 <- function(this, angle) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_setFrameToAngle_1", angle)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_setFrameToAngle_1", SimultaneousCompoundRotationAnimation.jvm_setFrameToAngle_1)

SimultaneousCompoundRotationAnimation.jvm_adjustFrameToAngle_1 <- function(this, newAngle) {
        JR.send(this, "jm_adjustFrame_1", JR.send(newAngle, "jm_getValue_0"))
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_adjustFrameToAngle_1", SimultaneousCompoundRotationAnimation.jvm_adjustFrameToAngle_1)

SimultaneousCompoundRotationAnimation.jvm_adjustFrame_1 <- function(this, angle) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_adjustFrame_1", angle)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_adjustFrame_1", SimultaneousCompoundRotationAnimation.jvm_adjustFrame_1)

SimultaneousCompoundRotationAnimation.jvm_getAngleInfoP_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getAngleInfoP_0"))
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_getAngleInfoP_0", SimultaneousCompoundRotationAnimation.jvm_getAngleInfoP_0)

SimultaneousCompoundRotationAnimation.jvm_getAnimationInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceArray)
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_getAnimationInterfaceArray_0", SimultaneousCompoundRotationAnimation.jvm_getAnimationInterfaceArray_0)

SimultaneousCompoundRotationAnimation.jvm_setAnimationInterfaceArray_1 <- function(this, animationInterfaceArray) {
        this$animationInterfaceArray <- animationInterfaceArray
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_setAnimationInterfaceArray_1", SimultaneousCompoundRotationAnimation.jvm_setAnimationInterfaceArray_1)

SimultaneousCompoundRotationAnimation.jvm_set_1 <- function(this, gl) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_set_1", gl)
            }
        }
}
JR.defineMethod(SimultaneousCompoundRotationAnimation.jclass, "jm_set_1", SimultaneousCompoundRotationAnimation.jvm_set_1)



