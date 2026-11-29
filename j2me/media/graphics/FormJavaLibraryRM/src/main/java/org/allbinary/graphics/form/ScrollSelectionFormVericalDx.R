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

ScrollSelectionFormVericalDx.jclass <- JR.newClass("ScrollSelectionFormVericalDx", function() ItemIndexDx.jclass, function() list(),
    list(scrollSelectionForm = NULL), FALSE)
ScrollSelectionFormVericalDx.jclinitDone <- FALSE
ScrollSelectionFormVericalDx.jclinit <- function() {
    if (!ScrollSelectionFormVericalDx.jclinitDone) {
        ScrollSelectionFormVericalDx.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollSelectionFormVericalDx.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionFormVericalDx.jinit_1 <- function(this, scrollSelectionForm) {
    ItemIndexDx.jinit_0(this)
    ScrollSelectionFormVericalDx.jfields(this)
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
ScrollSelectionFormVericalDx.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollSelectionFormVericalDx.jclass); ScrollSelectionFormVericalDx.jinit_1(this, jp1); this }

ScrollSelectionFormVericalDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this$scrollSelectionForm, "jm_getSelectedIndexForPointVerticalDx_4", index, item, dx, dy))
}
JR.defineMethod(ScrollSelectionFormVericalDx.jclass, "jm_getDx_4", ScrollSelectionFormVericalDx.jvm_getDx_4)



