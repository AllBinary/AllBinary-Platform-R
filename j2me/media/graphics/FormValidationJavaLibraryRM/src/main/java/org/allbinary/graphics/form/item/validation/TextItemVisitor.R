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
# package org.allbinary.graphics.form.item.validation

TextItemVisitor.jclass <- JR.newClass("TextItemVisitor", function() Visitor.jclass, function() list(),
    list(), FALSE)
TextItemVisitor.jclinitDone <- FALSE
TextItemVisitor.jclinit <- function() {
    if (!TextItemVisitor.jclinitDone) {
        TextItemVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TextItemVisitor.jfields <- function(this) {
    invisible(NULL)
}

TextItemVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    TextItemVisitor.jfields(this)
    invisible(this)
}
TextItemVisitor.jnew_0 <- function() { this <- JR.newObject(TextItemVisitor.jclass); TextItemVisitor.jinit_0(this); this }

TextItemVisitor.jvm_visit_1 <- function(this, anyType) {
        value <- anyType
        if (JR.length(value) < 2) {
            return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
        } else {
            return(JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        }
}
JR.defineMethod(TextItemVisitor.jclass, "jm_visit_1", TextItemVisitor.jvm_visit_1)



