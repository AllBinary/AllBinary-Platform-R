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

MultipleScrollSelectionFormVerticalPaintable.jclass <- JR.newClass("MultipleScrollSelectionFormVerticalPaintable", function() ItemIndexPaintable.jclass, function() list(),
    list(multipleScrollSelectionForm = NULL), FALSE)
MultipleScrollSelectionFormVerticalPaintable.jclinitDone <- FALSE
MultipleScrollSelectionFormVerticalPaintable.jclinit <- function() {
    if (!MultipleScrollSelectionFormVerticalPaintable.jclinitDone) {
        MultipleScrollSelectionFormVerticalPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipleScrollSelectionFormVerticalPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MultipleScrollSelectionFormVerticalPaintable.jinit_1 <- function(this, multipleScrollSelectionForm) {
    ItemIndexPaintable.jinit_0(this)
    MultipleScrollSelectionFormVerticalPaintable.jfields(this)
        this$multipleScrollSelectionForm <- multipleScrollSelectionForm
    invisible(this)
}
MultipleScrollSelectionFormVerticalPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(MultipleScrollSelectionFormVerticalPaintable.jclass); MultipleScrollSelectionFormVerticalPaintable.jinit_1(this, jp1); this }

MultipleScrollSelectionFormVerticalPaintable.jvm_paint_5 <- function(this, graphics, index, item, dx, dy) {
        return(JR.send(this$multipleScrollSelectionForm, "jm_paintVertical_5", graphics, index, item, dx, dy))
}
JR.defineMethod(MultipleScrollSelectionFormVerticalPaintable.jclass, "jm_paint_5", MultipleScrollSelectionFormVerticalPaintable.jvm_paint_5)



