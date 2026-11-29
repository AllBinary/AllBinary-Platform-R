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

VerticalItemIndexDx.jclass <- JR.newClass("VerticalItemIndexDx", function() ItemIndexDx.jclass, function() list(),
    list(scrollCurrentSelectionForm = NULL), FALSE)
VerticalItemIndexDx.jclinitDone <- FALSE
VerticalItemIndexDx.jclinit <- function() {
    if (!VerticalItemIndexDx.jclinitDone) {
        VerticalItemIndexDx.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VerticalItemIndexDx.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

VerticalItemIndexDx.jinit_1 <- function(this, scrollCurrentSelectionForm) {
    ItemIndexDx.jinit_0(this)
    VerticalItemIndexDx.jfields(this)
        this$scrollCurrentSelectionForm <- scrollCurrentSelectionForm
    invisible(this)
}
VerticalItemIndexDx.jnew_1 <- function(jp1) { this <- JR.newObject(VerticalItemIndexDx.jclass); VerticalItemIndexDx.jinit_1(this, jp1); this }

VerticalItemIndexDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this$scrollCurrentSelectionForm, "jm_getXVerticalForm_4", index, item, dx, dy))
}
JR.defineMethod(VerticalItemIndexDx.jclass, "jm_getDx_4", VerticalItemIndexDx.jvm_getDx_4)



