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

CompoundIndexedAnimation.jclass <- JR.newClass("CompoundIndexedAnimation", function() IndexedAnimation.jclass, function() list(CompoundAnimationInterface.jclass),
    list(circularIndexUtil = NULL, animationInterfaceArray = NULL), FALSE)
CompoundIndexedAnimation.jclinitDone <- FALSE
CompoundIndexedAnimation.jclinit <- function() {
    if (!CompoundIndexedAnimation.jclinitDone) {
        CompoundIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CompoundIndexedAnimation.jinit_2 <- function(this, animationInterfaceArray, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        CompoundIndexedAnimation.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(this$animationInterfaceArray))
    invisible(this)
}
CompoundIndexedAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompoundIndexedAnimation.jclass); CompoundIndexedAnimation.jinit_2(this, jp1, jp2); this }

CompoundIndexedAnimation.jvm_setFrame_1 <- function(this, index) {
        indexedAnimation <- JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        JR.send(indexedAnimation, "jm_setFrame_1", index)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_setFrame_1", CompoundIndexedAnimation.jvm_setFrame_1)

CompoundIndexedAnimation.jvm_getFrame_0 <- function(this) {
        indexedAnimation <- JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        return(JR.send(indexedAnimation, "jm_getFrame_0"))
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_getFrame_0", CompoundIndexedAnimation.jvm_getFrame_0)

CompoundIndexedAnimation.jvm_getSize_0 <- function(this) {
        indexedAnimation <- JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        return(JR.send(indexedAnimation, "jm_getSize_0"))
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_getSize_0", CompoundIndexedAnimation.jvm_getSize_0)

CompoundIndexedAnimation.jvm_previousFrame_0 <- function(this) {
        indexedAnimation <- JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        JR.send(indexedAnimation, "jm_previousFrame_0")
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_previousFrame_0", CompoundIndexedAnimation.jvm_previousFrame_0)

CompoundIndexedAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_setSequence_1", CompoundIndexedAnimation.jvm_setSequence_1)

CompoundIndexedAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_getSequence_0", CompoundIndexedAnimation.jvm_getSequence_0)

CompoundIndexedAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_nextFrame_0")
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_nextFrame_0", CompoundIndexedAnimation.jvm_nextFrame_0)

CompoundIndexedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_paintXY_3", CompoundIndexedAnimation.jvm_paintXY_3)

CompoundIndexedAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_paintThreedXYZ_4", graphics, x, y, z)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_paintThreedXYZ_4", CompoundIndexedAnimation.jvm_paintThreedXYZ_4)

CompoundIndexedAnimation.jvm_getCurrentAnimation_0 <- function(this) {
        return(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")))
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_getCurrentAnimation_0", CompoundIndexedAnimation.jvm_getCurrentAnimation_0)

CompoundIndexedAnimation.jvm_nextAnimation_0 <- function(this) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_next_0")
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_nextAnimation_0", CompoundIndexedAnimation.jvm_nextAnimation_0)

CompoundIndexedAnimation.jvm_previousAnimation_0 <- function(this) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_previous_0")
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_previousAnimation_0", CompoundIndexedAnimation.jvm_previousAnimation_0)

CompoundIndexedAnimation.jvm_setAnimation_1 <- function(this, index) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_setAnimation_1", CompoundIndexedAnimation.jvm_setAnimation_1)

CompoundIndexedAnimation.jvm_getAnimationInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceArray)
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_getAnimationInterfaceArray_0", CompoundIndexedAnimation.jvm_getAnimationInterfaceArray_0)

CompoundIndexedAnimation.jvm_setAnimationInterfaceArray_1 <- function(this, animationInterfaceArray) {
        this$animationInterfaceArray <- animationInterfaceArray
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_setAnimationInterfaceArray_1", CompoundIndexedAnimation.jvm_setAnimationInterfaceArray_1)

CompoundIndexedAnimation.jvm_set_1 <- function(this, gl) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_set_1", gl)
            }
        }
}
JR.defineMethod(CompoundIndexedAnimation.jclass, "jm_set_1", CompoundIndexedAnimation.jvm_set_1)



