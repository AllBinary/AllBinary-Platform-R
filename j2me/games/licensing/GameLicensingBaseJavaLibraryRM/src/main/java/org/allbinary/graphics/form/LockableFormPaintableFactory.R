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

LockableFormPaintableFactory.jclass <- JR.newClass("LockableFormPaintableFactory", function() ItemPaintableFactory.jclass, function() list(),
    list(lockedIndex = 0), FALSE)
LockableFormPaintableFactory.jclinitDone <- FALSE
LockableFormPaintableFactory.jclinit <- function() {
    if (!LockableFormPaintableFactory.jclinitDone) {
        LockableFormPaintableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LockableFormPaintableFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LockableFormPaintableFactory.jinit_1 <- function(this, lockedIndex) {
    ItemPaintableFactory.jinit_0(this)
    LockableFormPaintableFactory.jfields(this)
        this$lockedIndex <- lockedIndex
    invisible(this)
}
LockableFormPaintableFactory.jnew_1 <- function(jp1) { this <- JR.newObject(LockableFormPaintableFactory.jclass); LockableFormPaintableFactory.jinit_1(this, jp1); this }

LockableFormPaintableFactory.jvm_getInstanceItemPaintable_1 <- function(this, paintableForm) {
        return(LockablePaintable.jnew_1(this$lockedIndex))
}
JR.defineMethod(LockableFormPaintableFactory.jclass, "jm_getInstanceItemPaintable_1", LockableFormPaintableFactory.jvm_getInstanceItemPaintable_1)



