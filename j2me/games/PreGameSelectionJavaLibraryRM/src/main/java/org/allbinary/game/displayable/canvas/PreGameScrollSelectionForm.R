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
# package org.allbinary.game.displayable.canvas

PreGameScrollSelectionForm.jclass <- JR.newClass("PreGameScrollSelectionForm", function() ScrollCurrentSelectionForm.jclass, function() list(),
    list(), FALSE)
PreGameScrollSelectionForm.jclinitDone <- FALSE
PreGameScrollSelectionForm.jclinit <- function() {
    if (!PreGameScrollSelectionForm.jclinitDone) {
        PreGameScrollSelectionForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameScrollSelectionForm.jfields <- function(this) {
    invisible(NULL)
}

PreGameScrollSelectionForm.jinit_5 <- function(this, title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor) {
        ScrollCurrentSelectionForm.jinit_8(this, title, items, formPaintableFactory, 0, 3, FALSE, backgroundBasicColor, foregroundBasicColor)
        PreGameScrollSelectionForm.jfields(this)
    invisible(this)
}
PreGameScrollSelectionForm.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(PreGameScrollSelectionForm.jclass); PreGameScrollSelectionForm.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

PreGameScrollSelectionForm.jvm_init_1 <- function(this, rectangle) {
        JR.sendSuper(PreGameScrollSelectionForm.jclass, this, "jm_init_2", rectangle, JR.get(FormTypeFactory.jm_getInstance_0(), "TEMP_HORIZONTAL_FORM"))
}
JR.defineMethod(PreGameScrollSelectionForm.jclass, "jm_init_1", PreGameScrollSelectionForm.jvm_init_1)



