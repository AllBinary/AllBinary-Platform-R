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

FormPaintable.jclass <- JR.newClass("FormPaintable", function() Paintable.jclass, function() list(),
    list(form = NULL), FALSE)
FormPaintable.jclinitDone <- FALSE
FormPaintable.jclinit <- function() {
    if (!FormPaintable.jclinitDone) {
        FormPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FormPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FormPaintable.jinit_1 <- function(this, form) {
    Paintable.jinit_0(this)
    FormPaintable.jfields(this)
        this$form <- form
    invisible(this)
}
FormPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(FormPaintable.jclass); FormPaintable.jinit_1(this, jp1); this }

FormPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$form, "jm_paint_1", graphics)
}
JR.defineMethod(FormPaintable.jclass, "jm_paint_1", FormPaintable.jvm_paint_1)

FormPaintable.jvm_getForm_0 <- function(this) {
        return(this$form)
}
JR.defineMethod(FormPaintable.jclass, "jm_getForm_0", FormPaintable.jvm_getForm_0)



