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
# package org.allbinary.animation.special

TitleAnimation.jclass <- JR.newClass("TitleAnimation", function() SpecialAnimation.jclass, function() list(),
    list(systemWrapper = NULL, deltaX = 0, deltaY = 0, deltaZ = 0, basicColorArray = NULL, dxArray = NULL, dyArray = NULL, widthP = 0, animationInterfaceArray = NULL, sizeP = 0, y = 0, lastFrameStartTime = 0, displayInfoSingleton = NULL, CLEAR_COLOR = NULL), FALSE)
TitleAnimation.jclinitDone <- FALSE
TitleAnimation.jclinit <- function() {
    if (!TitleAnimation.jclinitDone) {
        TitleAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TitleAnimation.jfields <- function(this) {
    this$systemWrapper <- ABSystemWrapper.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$CLEAR_COLOR <- JR.get(BasicColorFactory.jm_getInstance_0(), "CLEAR_COLOR")
    invisible(NULL)
}

TitleAnimation.jinit_7 <- function(this, animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, animationBehavior) {
        SpecialAnimation.jinit_1(this, animationBehavior)
        TitleAnimation.jfields(this)
        this$lastFrameStartTime <- JR.send(this$systemWrapper, "jm_currentTimeMillis_0")
        this$animationInterfaceArray <- animationInterfaceArray
        this$sizeP <- JR.alength(this$animationInterfaceArray)
        this$basicColorArray <- basicColorArray
        this$dxArray <- dxArray
        this$dyArray <- dyArray
        this$y <- y
        this$widthP <- width
        JR.send(this, "jm_reset_0")
    invisible(this)
}
TitleAnimation.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(TitleAnimation.jclass); TitleAnimation.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

TitleAnimation.jm_createAnimation_6 <- function(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width) {
        return(TitleAnimation.jnew_7(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, IndexedAnimationBehavior.jnew_2(1, 250)))
}

TitleAnimation.jvm_nextFrame_0 <- function(this) {
        currentTime <- JR.send(this$systemWrapper, "jm_currentTimeMillis_0")
        totalTimeElapsed <- JR.i64(currentTime - this$lastFrameStartTime)
        indexedAnimationBehavior <- JR.send(this, "jm_getAnimationBehavior_0")
        if (totalTimeElapsed > JR.get(indexedAnimationBehavior, "frameDelayTime")) {
            JR.send(this, "jm_previousFrame_0")
            this$lastFrameStartTime <- currentTime
        }
        if (JR.same(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getFrame_0"), 0)) {
            JR.set(indexedAnimationBehavior, "loopIndex", JR.i32(JR.get(indexedAnimationBehavior, "loopIndex") + 1))
        }
}
JR.defineMethod(TitleAnimation.jclass, "jm_nextFrame_0", TitleAnimation.jvm_nextFrame_0)

TitleAnimation.jvm_isComplete_0 <- function(this) {
        indexedAnimationBehavior <- JR.send(this, "jm_getAnimationBehavior_0")
        if (JR.get(indexedAnimationBehavior, "loopTotal") == JR.i32(-1) || JR.get(indexedAnimationBehavior, "loopIndex") < JR.get(indexedAnimationBehavior, "loopTotal") || JR.send(this, "jm_getFrame_0") != 0) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(TitleAnimation.jclass, "jm_isComplete_0", TitleAnimation.jvm_isComplete_0)

TitleAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(TitleAnimation.jclass, "jm_setSequence_1", TitleAnimation.jvm_setSequence_1)

TitleAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(TitleAnimation.jclass, "jm_getSequence_0", TitleAnimation.jvm_getSequence_0)

TitleAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getSize_0"))
}
JR.defineMethod(TitleAnimation.jclass, "jm_getSize_0", TitleAnimation.jvm_getSize_0)

TitleAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, 0), "jm_getFrame_0"))
}
JR.defineMethod(TitleAnimation.jclass, "jm_getFrame_0", TitleAnimation.jvm_getFrame_0)

TitleAnimation.jvm_setFrame_1 <- function(this, frame) {
        {
            index <- 0
            while (index < this$sizeP) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_setFrame_1", frame)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TitleAnimation.jclass, "jm_setFrame_1", TitleAnimation.jvm_setFrame_1)

TitleAnimation.jvm_setLastFrame_0 <- function(this) {
        JR.send(this, "jm_setFrame_1", JR.i32(JR.send(this, "jm_getSize_0") - 1))
}
JR.defineMethod(TitleAnimation.jclass, "jm_setLastFrame_0", TitleAnimation.jvm_setLastFrame_0)

TitleAnimation.jvm_reset_0 <- function(this) {
        JR.send(this, "jm_setLastFrame_0")
        indexedAnimationBehavior <- (JR.send(this, "jm_getAnimationBehavior_0"))
        JR.send(indexedAnimationBehavior, "jm_reset_0")
}
JR.defineMethod(TitleAnimation.jclass, "jm_reset_0", TitleAnimation.jvm_reset_0)

TitleAnimation.jvm_previousFrame_0 <- function(this) {
        {
            index <- 0
            while (index < this$sizeP) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_previousFrame_0")
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TitleAnimation.jclass, "jm_previousFrame_0", TitleAnimation.jvm_previousFrame_0)

TitleAnimation.jvm_paintFrameXY_4 <- function(this, graphics, frame, x, y) {
        JR.send(this, "jm_setFrame_1", frame)
        JR.send(this, "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(TitleAnimation.jclass, "jm_paintFrameXY_4", TitleAnimation.jvm_paintFrameXY_4)

TitleAnimation.jvm_paintXY_3 <- function(this, graphics, ax, ay) {
        x <- 0
        if (this$widthP != Integer.jstatic_MIN_VALUE()) {
            x <- (JR.idiv((JR.i32(JR.send(this$displayInfoSingleton, "jm_getLastWidth_0") - this$widthP)), 2))
        }
        deltaX <- 0
        deltaY <- 0
        {
            index <- 0
            while (index < this$sizeP) {
            deltaX <- JR.i32(JR.aget(this$dxArray, index) + x)
            deltaY <- JR.i32(JR.aget(this$dyArray, index) + this$y)
            if (!JR.same(JR.aget(this$basicColorArray, index), this$CLEAR_COLOR)) {
                JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.aget(this$basicColorArray, index))
            }
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_paintXY_3", graphics, deltaX, deltaY)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TitleAnimation.jclass, "jm_paintXY_3", TitleAnimation.jvm_paintXY_3)



