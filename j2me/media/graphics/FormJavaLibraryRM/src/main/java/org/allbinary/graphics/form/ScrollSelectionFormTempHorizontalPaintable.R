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

ScrollSelectionFormTempHorizontalPaintable.jclass <- JR.newClass("ScrollSelectionFormTempHorizontalPaintable", function() ItemIndexPaintable.jclass, function() list(),
    list(scrollSelectionForm = NULL), FALSE)
ScrollSelectionFormTempHorizontalPaintable.jclinitDone <- FALSE
ScrollSelectionFormTempHorizontalPaintable.jclinit <- function() {
    if (!ScrollSelectionFormTempHorizontalPaintable.jclinitDone) {
        ScrollSelectionFormTempHorizontalPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollSelectionFormTempHorizontalPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionFormTempHorizontalPaintable.jinit_1 <- function(this, scrollSelectionForm) {
    ItemIndexPaintable.jinit_0(this)
    ScrollSelectionFormTempHorizontalPaintable.jfields(this)
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
ScrollSelectionFormTempHorizontalPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(ScrollSelectionFormTempHorizontalPaintable.jclass); ScrollSelectionFormTempHorizontalPaintable.jinit_1(this, jp1); this }

ScrollSelectionFormTempHorizontalPaintable.jvm_paint_5 <- function(this, graphics, index, item, dx, dy) {
        return(JR.send(this$scrollSelectionForm, "jm_paintItemTempHorizontal_5", graphics, index, item, dx, dy))
}
JR.defineMethod(ScrollSelectionFormTempHorizontalPaintable.jclass, "jm_paint_5", ScrollSelectionFormTempHorizontalPaintable.jvm_paint_5)



