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

HorizontalItemIndexDx.jclass <- JR.newClass("HorizontalItemIndexDx", function() ItemIndexDx.jclass, function() list(),
    list(scrollCurrentSelectionForm = NULL), FALSE)
HorizontalItemIndexDx.jclinitDone <- FALSE
HorizontalItemIndexDx.jclinit <- function() {
    if (!HorizontalItemIndexDx.jclinitDone) {
        HorizontalItemIndexDx.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontalItemIndexDx.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HorizontalItemIndexDx.jinit_1 <- function(this, scrollCurrentSelectionForm) {
    ItemIndexDx.jinit_0(this)
    HorizontalItemIndexDx.jfields(this)
        this$scrollCurrentSelectionForm <- scrollCurrentSelectionForm
    invisible(this)
}
HorizontalItemIndexDx.jnew_1 <- function(jp1) { this <- JR.newObject(HorizontalItemIndexDx.jclass); HorizontalItemIndexDx.jinit_1(this, jp1); this }

HorizontalItemIndexDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this$scrollCurrentSelectionForm, "jm_getXHorizontalForm_4", index, item, dx, dy))
}
JR.defineMethod(HorizontalItemIndexDx.jclass, "jm_getDx_4", HorizontalItemIndexDx.jvm_getDx_4)



