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

FormType.jclass <- JR.newClass("FormType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
FormType.jclinitDone <- FALSE
FormType.jclinit <- function() {
    if (!FormType.jclinitDone) {
        FormType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FormType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FormType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    FormType.jfields(this)
        this$name <- name
    invisible(this)
}
FormType.jnew_1 <- function(jp1) { this <- JR.newObject(FormType.jclass); FormType.jinit_1(this, jp1); this }

FormType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(FormType.jclass, "jm_toString_0", FormType.jvm_toString_0)



