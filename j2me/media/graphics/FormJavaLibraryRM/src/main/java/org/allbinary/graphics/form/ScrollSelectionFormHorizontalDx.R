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

ScrollSelectionFormHorizontalDx.jclass <- JR.newClass("ScrollSelectionFormHorizontalDx", function() ItemIndexDx.jclass, function() list(),
    list(scrollSelectionForm = NULL), FALSE)
ScrollSelectionFormHorizontalDx.jclinitDone <- FALSE
ScrollSelectionFormHorizontalDx.jclinit <- function() {
    if (!ScrollSelectionFormHorizontalDx.jclinitDone) {
        ScrollSelectionFormHorizontalDx.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollSelectionFormHorizontalDx.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionFormHorizontalDx.jinit_1 <- function(this, scrollSelectionForm) {
    ItemIndexDx.jinit_0(this)
    ScrollSelectionFormHorizontalDx.jfields(this)
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
ScrollSelectionFormHorizontalDx.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollSelectionFormHorizontalDx.jclass); ScrollSelectionFormHorizontalDx.jinit_1(this, jp1); this }

ScrollSelectionFormHorizontalDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this$scrollSelectionForm, "jm_getSelectedIndexForPointHorizontalDx_4", index, item, dx, dy))
}
JR.defineMethod(ScrollSelectionFormHorizontalDx.jclass, "jm_getDx_4", ScrollSelectionFormHorizontalDx.jvm_getDx_4)



