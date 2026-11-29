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
# package org.allbinary.game.displayable.canvas

PreGameLockablePaintable.jclass <- JR.newClass("PreGameLockablePaintable", function() LockablePaintable.jclass, function() list(),
    list(halfWidth = 0, paintableForm = NULL), FALSE)
PreGameLockablePaintable.jclinitDone <- FALSE
PreGameLockablePaintable.jclinit <- function() {
    if (!PreGameLockablePaintable.jclinitDone) {
        PreGameLockablePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameLockablePaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PreGameLockablePaintable.jinit_2 <- function(this, paintableForm, lockedIndex) {
        LockablePaintable.jinit_1(this, lockedIndex)
        PreGameLockablePaintable.jfields(this)
        this$paintableForm <- paintableForm
        this$halfWidth <- JR.idiv(JR.send(JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_getWithKey_1", JR.get(LockedResources.jm_getInstance_0(), "LOCKED_DEMO_GAME_FEATURE_RESOURCE")), "jm_getWidth_0"), 2)
    invisible(this)
}
PreGameLockablePaintable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PreGameLockablePaintable.jclass); PreGameLockablePaintable.jinit_2(this, jp1, jp2); this }

PreGameLockablePaintable.jvm_paint_4 <- function(this, graphics, currentIndex, x, y) {
        if (JR.send(LockedUtil.jm_getInstance_0(), "jm_isLocked_0") && JR.send(JR.send(this, "jm_getPaintableForm_0"), "jm_getSelectedIndex_0") >= JR.send(this, "jm_getLockedIndex_0")) {
            JR.send(JR.send(this, "jm_getAnimation_0"), "jm_paintXY_3", graphics, JR.i32(JR.send(JR.send(this, "jm_getPaintableForm_0"), "jm_getDx_0") - this$halfWidth), JR.i32(JR.send(JR.send(this, "jm_getPaintableForm_0"), "jm_getDy_0") + 34))
        }
}
JR.defineMethod(PreGameLockablePaintable.jclass, "jm_paint_4", PreGameLockablePaintable.jvm_paint_4)

PreGameLockablePaintable.jvm_getPaintableForm_0 <- function(this) {
        return(this$paintableForm)
}
JR.defineMethod(PreGameLockablePaintable.jclass, "jm_getPaintableForm_0", PreGameLockablePaintable.jvm_getPaintableForm_0)



