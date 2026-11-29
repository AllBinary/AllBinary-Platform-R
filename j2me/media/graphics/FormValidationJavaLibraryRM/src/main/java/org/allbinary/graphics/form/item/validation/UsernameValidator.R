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

UsernameValidator.jclass <- JR.newClass("UsernameValidator", function() TextFieldItemValidator.jclass, function() list(),
    list(), FALSE)
UsernameValidator.jclinitDone <- FALSE
UsernameValidator.jclinit <- function() {
    if (!UsernameValidator.jclinitDone) {
        UsernameValidator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UsernameValidator.jfields <- function(this) {
    invisible(NULL)
}

UsernameValidator.jinit_4 <- function(this, textFieldItem, min, max, allowOnEmpty) {
        TextFieldItemValidator.jinit_4(this, textFieldItem, min, max, allowOnEmpty)
        UsernameValidator.jfields(this)
    invisible(this)
}
UsernameValidator.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(UsernameValidator.jclass); UsernameValidator.jinit_4(this, jp1, jp2, jp3, jp4); this }



