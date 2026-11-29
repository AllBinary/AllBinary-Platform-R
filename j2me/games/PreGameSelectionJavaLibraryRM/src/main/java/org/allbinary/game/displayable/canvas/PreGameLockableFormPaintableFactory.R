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

PreGameLockableFormPaintableFactory.jclass <- JR.newClass("PreGameLockableFormPaintableFactory", function() ItemPaintableFactory.jclass, function() list(),
    list(lockedIndex = 0), FALSE)
PreGameLockableFormPaintableFactory.jclinitDone <- FALSE
PreGameLockableFormPaintableFactory.jclinit <- function() {
    if (!PreGameLockableFormPaintableFactory.jclinitDone) {
        PreGameLockableFormPaintableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameLockableFormPaintableFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PreGameLockableFormPaintableFactory.jinit_1 <- function(this, lockedIndex) {
    ItemPaintableFactory.jinit_0(this)
    PreGameLockableFormPaintableFactory.jfields(this)
        this$lockedIndex <- lockedIndex
    invisible(this)
}
PreGameLockableFormPaintableFactory.jnew_1 <- function(jp1) { this <- JR.newObject(PreGameLockableFormPaintableFactory.jclass); PreGameLockableFormPaintableFactory.jinit_1(this, jp1); this }

PreGameLockableFormPaintableFactory.jvm_getInstanceItemPaintable_1 <- function(this, paintableForm) {
        return(PreGameLockablePaintable.jnew_2(paintableForm, this$lockedIndex))
}
JR.defineMethod(PreGameLockableFormPaintableFactory.jclass, "jm_getInstanceItemPaintable_1", PreGameLockableFormPaintableFactory.jvm_getInstanceItemPaintable_1)



