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
# package org.allbinary.logic.control.validate

GenericValidator.jclass <- JR.newClass("GenericValidator", function() ValidatorBase.jclass, function() list(),
    list(), FALSE)
GenericValidator.jclinitDone <- FALSE
GenericValidator.jclinit <- function() {
    if (!GenericValidator.jclinitDone) {
        GenericValidator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericValidator.jfields <- function(this) {
    invisible(NULL)
}

GenericValidator.jinit_0 <- function(this) {
    ValidatorBase.jinit_0(this)
    GenericValidator.jfields(this)
    invisible(this)
}
GenericValidator.jnew_0 <- function() { this <- JR.newObject(GenericValidator.jclass); GenericValidator.jinit_0(this); this }

GenericValidator.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GenericValidator.jclass, "jm_toValidationInfoDoc_0", GenericValidator.jvm_toValidationInfoDoc_0)

GenericValidator.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(GenericValidator.jclass, "jm_toValidationInfoNode_1", GenericValidator.jvm_toValidationInfoNode_1)



