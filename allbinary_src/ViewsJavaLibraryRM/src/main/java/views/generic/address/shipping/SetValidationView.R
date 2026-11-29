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

SetValidationView.jclass <- JR.newClass("SetValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
SetValidationView.jclinitDone <- FALSE
SetValidationView.jclinit <- function() {
    if (!SetValidationView.jclinitDone) {
        SetValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SetValidationView.jfields <- function(this) {
    invisible(NULL)
}

SetValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        SetValidationView.jfields(this)
    invisible(this)
}
SetValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(SetValidationView.jclass); SetValidationView.jinit_1(this, jp1); this }

SetValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SetValidationView.jclass, "jm_isValid_0", SetValidationView.jvm_isValid_0)

SetValidationView.jvm_validationInfo_0 <- function(this) {
        return(MESSAGES.jstatic_CONTACTADMIN())
}
JR.defineMethod(SetValidationView.jclass, "jm_validationInfo_0", SetValidationView.jvm_validationInfo_0)

SetValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SetValidationView.jclass, "jm_toValidationInfoDoc_0", SetValidationView.jvm_toValidationInfoDoc_0)

SetValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(SetValidationView.jclass, "jm_toValidationInfoNode_1", SetValidationView.jvm_toValidationInfoNode_1)

SetValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(SetValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(SetValidationView.jclass, "jm_getTransformInfoInterface_0", SetValidationView.jvm_getTransformInfoInterface_0)



