# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.control.validate

Validation.jclass <- JR.newClass("Validation", function() JObject.jclass, function() list(ValidationInterface.jclass),
    list(commonStrings = NULL), FALSE)
Validation.jclinitDone <- FALSE
Validation.jclinit <- function() {
    if (!Validation.jclinitDone) {
        Validation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Validation.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
Validation.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Validation.jfields(this)
    invisible(this)
}
Validation.jnew_0 <- function() { this <- JR.newObject(Validation.jclass); Validation.jinit_0(this); this }

Validation.jvm_isValid_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Validation.jclass, "jm_isValid_0", Validation.jvm_isValid_0)

Validation.jvm_toValidationInfoNode_1 <- function(this, document) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Validation.jclass, "jm_toValidationInfoNode_1", Validation.jvm_toValidationInfoNode_1)

Validation.jvm_toValidationInfoDoc_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Validation.jclass, "jm_toValidationInfoDoc_0", Validation.jvm_toValidationInfoDoc_0)

Validation.jvm_validationInfo_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Validation.jclass, "jm_validationInfo_0", Validation.jvm_validationInfo_0)



