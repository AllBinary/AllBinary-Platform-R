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

MultipleScrollSelectionFormRectPaintable.jclass <- JR.newClass("MultipleScrollSelectionFormRectPaintable", function() Paintable.jclass, function() list(),
    list(multipleScrollSelectionForm = NULL), FALSE)
MultipleScrollSelectionFormRectPaintable.jclinitDone <- FALSE
MultipleScrollSelectionFormRectPaintable.jclinit <- function() {
    if (!MultipleScrollSelectionFormRectPaintable.jclinitDone) {
        MultipleScrollSelectionFormRectPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipleScrollSelectionFormRectPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MultipleScrollSelectionFormRectPaintable.jinit_1 <- function(this, multipleScrollSelectionForm) {
    Paintable.jinit_0(this)
    MultipleScrollSelectionFormRectPaintable.jfields(this)
        this$multipleScrollSelectionForm <- multipleScrollSelectionForm
    invisible(this)
}
MultipleScrollSelectionFormRectPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(MultipleScrollSelectionFormRectPaintable.jclass); MultipleScrollSelectionFormRectPaintable.jinit_1(this, jp1); this }

MultipleScrollSelectionFormRectPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$multipleScrollSelectionForm, "jm_fillRect_1", graphics)
}
JR.defineMethod(MultipleScrollSelectionFormRectPaintable.jclass, "jm_paint_1", MultipleScrollSelectionFormRectPaintable.jvm_paint_1)



