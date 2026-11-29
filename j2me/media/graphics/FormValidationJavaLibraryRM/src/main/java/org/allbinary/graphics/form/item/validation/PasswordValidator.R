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

PasswordValidator.jclass <- JR.newClass("PasswordValidator", function() TextFieldItemValidator.jclass, function() list(),
    list(), FALSE)
PasswordValidator.jclinitDone <- FALSE
PasswordValidator.jclinit <- function() {
    if (!PasswordValidator.jclinitDone) {
        PasswordValidator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PasswordValidator.jfields <- function(this) {
    invisible(NULL)
}

PasswordValidator.jinit_4 <- function(this, textFieldItem, min, max, allowOnEmpty) {
        TextFieldItemValidator.jinit_4(this, textFieldItem, min, max, allowOnEmpty)
        PasswordValidator.jfields(this)
    invisible(this)
}
PasswordValidator.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PasswordValidator.jclass); PasswordValidator.jinit_4(this, jp1, jp2, jp3, jp4); this }



