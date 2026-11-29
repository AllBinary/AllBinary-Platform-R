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

ScrollSelectionFormTempHorizontalDx.jclass <- JR.newClass("ScrollSelectionFormTempHorizontalDx", function() ItemIndexDx.jclass, function() list(),
    list(scrollSelectionForm = NULL), FALSE)
ScrollSelectionFormTempHorizontalDx.jclinitDone <- FALSE
ScrollSelectionFormTempHorizontalDx.jclinit <- function() {
    if (!ScrollSelectionFormTempHorizontalDx.jclinitDone) {
        ScrollSelectionFormTempHorizontalDx.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollSelectionFormTempHorizontalDx.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionFormTempHorizontalDx.jinit_1 <- function(this, scrollSelectionForm) {
    ItemIndexDx.jinit_0(this)
    ScrollSelectionFormTempHorizontalDx.jfields(this)
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
ScrollSelectionFormTempHorizontalDx.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollSelectionFormTempHorizontalDx.jclass); ScrollSelectionFormTempHorizontalDx.jinit_1(this, jp1); this }

ScrollSelectionFormTempHorizontalDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this$scrollSelectionForm, "jm_getSelectedIndexForPointTempHorizontalDx_4", index, item, dx, dy))
}
JR.defineMethod(ScrollSelectionFormTempHorizontalDx.jclass, "jm_getDx_4", ScrollSelectionFormTempHorizontalDx.jvm_getDx_4)



