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

ScrollSelectionFormHorizontalPaintable.jclass <- JR.newClass("ScrollSelectionFormHorizontalPaintable", function() ItemIndexPaintable.jclass, function() list(),
    list(scrollSelectionForm = NULL), FALSE)
ScrollSelectionFormHorizontalPaintable.jclinitDone <- FALSE
ScrollSelectionFormHorizontalPaintable.jclinit <- function() {
    if (!ScrollSelectionFormHorizontalPaintable.jclinitDone) {
        ScrollSelectionFormHorizontalPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollSelectionFormHorizontalPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionFormHorizontalPaintable.jinit_1 <- function(this, scrollSelectionForm) {
    ItemIndexPaintable.jinit_0(this)
    ScrollSelectionFormHorizontalPaintable.jfields(this)
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
ScrollSelectionFormHorizontalPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollSelectionFormHorizontalPaintable.jclass); ScrollSelectionFormHorizontalPaintable.jinit_1(this, jp1); this }

ScrollSelectionFormHorizontalPaintable.jvm_paint_5 <- function(this, graphics, index, item, dx, dy) {
        return(JR.send(this$scrollSelectionForm, "jm_paintItemHorizontal_5", graphics, index, item, dx, dy))
}
JR.defineMethod(ScrollSelectionFormHorizontalPaintable.jclass, "jm_paint_5", ScrollSelectionFormHorizontalPaintable.jvm_paint_5)



