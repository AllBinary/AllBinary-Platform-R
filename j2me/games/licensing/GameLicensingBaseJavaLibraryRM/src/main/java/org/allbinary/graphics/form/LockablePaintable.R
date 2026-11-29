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
# package org.allbinary.graphics.form

LockablePaintable.jclass <- JR.newClass("LockablePaintable", function() ItemPaintable.jclass, function() list(),
    list(animation = NULL, lockedIndex = 0), FALSE)
LockablePaintable.jclinitDone <- FALSE
LockablePaintable.jclinit <- function() {
    if (!LockablePaintable.jclinitDone) {
        LockablePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LockablePaintable.jfields <- function(this) {
    this$animation <- JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(LockedResources.jm_getInstance_0(), "LOCKED_DEMO_GAME_FEATURE_RESOURCE")), "jm_getInstance_1", 0)
    invisible(NULL)
    invisible(NULL)
}

LockablePaintable.jinit_1 <- function(this, lockedIndex) {
    ItemPaintable.jinit_0(this)
    LockablePaintable.jfields(this)
        this$lockedIndex <- lockedIndex
    invisible(this)
}
LockablePaintable.jnew_1 <- function(jp1) { this <- JR.newObject(LockablePaintable.jclass); LockablePaintable.jinit_1(this, jp1); this }

LockablePaintable.jvm_paint_4 <- function(this, graphics, currentIndex, x, y) {
        if (JR.send(LockedUtil.jm_getInstance_0(), "jm_isLocked_0") && currentIndex >= JR.send(this, "jm_getLockedIndex_0")) {
            JR.send(JR.send(this, "jm_getAnimation_0"), "jm_paintXY_3", graphics, x, y)
        }
}
JR.defineMethod(LockablePaintable.jclass, "jm_paint_4", LockablePaintable.jvm_paint_4)

LockablePaintable.jvm_getLockedIndex_0 <- function(this) {
        return(this$lockedIndex)
}
JR.defineMethod(LockablePaintable.jclass, "jm_getLockedIndex_0", LockablePaintable.jvm_getLockedIndex_0)

LockablePaintable.jvm_getAnimation_0 <- function(this) {
        return(this$animation)
}
JR.defineMethod(LockablePaintable.jclass, "jm_getAnimation_0", LockablePaintable.jvm_getAnimation_0)



