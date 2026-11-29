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

AllCommandsVisitor.jclass <- JR.newClass("AllCommandsVisitor", function() Visitor.jclass, function() list(),
    list(), FALSE)
AllCommandsVisitor.jclinitDone <- FALSE
AllCommandsVisitor.jclinit <- function() {
    if (!AllCommandsVisitor.jclinitDone) {
        AllCommandsVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllCommandsVisitor.jfields <- function(this) {
    invisible(NULL)
}

AllCommandsVisitor.jinit_0 <- function(this) {
    Visitor.jinit_0(this)
    AllCommandsVisitor.jfields(this)
    invisible(this)
}
AllCommandsVisitor.jnew_0 <- function() { this <- JR.newObject(AllCommandsVisitor.jclass); AllCommandsVisitor.jinit_0(this); this }

AllCommandsVisitor.jvm_visit_1 <- function(this, anyType) {
        return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
}
JR.defineMethod(AllCommandsVisitor.jclass, "jm_visit_1", AllCommandsVisitor.jvm_visit_1)



