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

MultipleScrollSelectionFormHorizontalPaintable.jclass <- JR.newClass("MultipleScrollSelectionFormHorizontalPaintable", function() ItemIndexPaintable.jclass, function() list(),
    list(multipleScrollSelectionForm = NULL), FALSE)
MultipleScrollSelectionFormHorizontalPaintable.jclinitDone <- FALSE
MultipleScrollSelectionFormHorizontalPaintable.jclinit <- function() {
    if (!MultipleScrollSelectionFormHorizontalPaintable.jclinitDone) {
        MultipleScrollSelectionFormHorizontalPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipleScrollSelectionFormHorizontalPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MultipleScrollSelectionFormHorizontalPaintable.jinit_1 <- function(this, multipleScrollSelectionForm) {
    ItemIndexPaintable.jinit_0(this)
    MultipleScrollSelectionFormHorizontalPaintable.jfields(this)
        this$multipleScrollSelectionForm <- multipleScrollSelectionForm
    invisible(this)
}
MultipleScrollSelectionFormHorizontalPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(MultipleScrollSelectionFormHorizontalPaintable.jclass); MultipleScrollSelectionFormHorizontalPaintable.jinit_1(this, jp1); this }

MultipleScrollSelectionFormHorizontalPaintable.jvm_paint_5 <- function(this, graphics, index, item, dx, dy) {
        return(JR.send(this$multipleScrollSelectionForm, "jm_paintHorizontal_5", graphics, index, item, dx, dy))
}
JR.defineMethod(MultipleScrollSelectionFormHorizontalPaintable.jclass, "jm_paint_5", MultipleScrollSelectionFormHorizontalPaintable.jvm_paint_5)



