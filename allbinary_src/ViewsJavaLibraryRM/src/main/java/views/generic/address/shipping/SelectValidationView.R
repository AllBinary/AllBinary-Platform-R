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
# package views.generic.address.shipping

SelectValidationView.jclass <- JR.newClass("SelectValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
SelectValidationView.jclinitDone <- FALSE
SelectValidationView.jclinit <- function() {
    if (!SelectValidationView.jclinitDone) {
        SelectValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectValidationView.jfields <- function(this) {
    invisible(NULL)
}

SelectValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        SelectValidationView.jfields(this)
    invisible(this)
}
SelectValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(SelectValidationView.jclass); SelectValidationView.jinit_1(this, jp1); this }

SelectValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SelectValidationView.jclass, "jm_isValid_0", SelectValidationView.jvm_isValid_0)

SelectValidationView.jvm_validationInfo_0 <- function(this) {
        return(MESSAGES.jstatic_CONTACTADMIN())
}
JR.defineMethod(SelectValidationView.jclass, "jm_validationInfo_0", SelectValidationView.jvm_validationInfo_0)

SelectValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectValidationView.jclass, "jm_toValidationInfoDoc_0", SelectValidationView.jvm_toValidationInfoDoc_0)

SelectValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(SelectValidationView.jclass, "jm_toValidationInfoNode_1", SelectValidationView.jvm_toValidationInfoNode_1)

SelectValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(SelectValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(SelectValidationView.jclass, "jm_getTransformInfoInterface_0", SelectValidationView.jvm_getTransformInfoInterface_0)



