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

TempHorizontalItemIndexDx.jclass <- JR.newClass("TempHorizontalItemIndexDx", function() ItemIndexDx.jclass, function() list(),
    list(scrollCurrentSelectionForm = NULL), FALSE)
TempHorizontalItemIndexDx.jclinitDone <- FALSE
TempHorizontalItemIndexDx.jclinit <- function() {
    if (!TempHorizontalItemIndexDx.jclinitDone) {
        TempHorizontalItemIndexDx.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TempHorizontalItemIndexDx.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TempHorizontalItemIndexDx.jinit_1 <- function(this, scrollCurrentSelectionForm) {
    ItemIndexDx.jinit_0(this)
    TempHorizontalItemIndexDx.jfields(this)
        this$scrollCurrentSelectionForm <- scrollCurrentSelectionForm
    invisible(this)
}
TempHorizontalItemIndexDx.jnew_1 <- function(jp1) { this <- JR.newObject(TempHorizontalItemIndexDx.jclass); TempHorizontalItemIndexDx.jinit_1(this, jp1); this }

TempHorizontalItemIndexDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this$scrollCurrentSelectionForm, "jm_getXTempHorizontalForm_4", index, item, dx, dy))
}
JR.defineMethod(TempHorizontalItemIndexDx.jclass, "jm_getDx_4", TempHorizontalItemIndexDx.jvm_getDx_4)



