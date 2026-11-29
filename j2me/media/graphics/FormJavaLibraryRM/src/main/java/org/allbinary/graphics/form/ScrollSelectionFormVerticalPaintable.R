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

ScrollSelectionFormVerticalPaintable.jclass <- JR.newClass("ScrollSelectionFormVerticalPaintable", function() ItemIndexPaintable.jclass, function() list(),
    list(scrollSelectionForm = NULL), FALSE)
ScrollSelectionFormVerticalPaintable.jclinitDone <- FALSE
ScrollSelectionFormVerticalPaintable.jclinit <- function() {
    if (!ScrollSelectionFormVerticalPaintable.jclinitDone) {
        ScrollSelectionFormVerticalPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollSelectionFormVerticalPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionFormVerticalPaintable.jinit_1 <- function(this, scrollSelectionForm) {
    ItemIndexPaintable.jinit_0(this)
    ScrollSelectionFormVerticalPaintable.jfields(this)
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
ScrollSelectionFormVerticalPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollSelectionFormVerticalPaintable.jclass); ScrollSelectionFormVerticalPaintable.jinit_1(this, jp1); this }

ScrollSelectionFormVerticalPaintable.jvm_paint_5 <- function(this, graphics, index, item, dx, dy) {
        return(JR.send(this$scrollSelectionForm, "jm_paintItemVertical_5", graphics, index, item, dx, dy))
}
JR.defineMethod(ScrollSelectionFormVerticalPaintable.jclass, "jm_paint_5", ScrollSelectionFormVerticalPaintable.jvm_paint_5)



