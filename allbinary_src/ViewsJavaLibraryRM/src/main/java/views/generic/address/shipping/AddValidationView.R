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

AddValidationView.jclass <- JR.newClass("AddValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
AddValidationView.jclinitDone <- FALSE
AddValidationView.jclinit <- function() {
    if (!AddValidationView.jclinitDone) {
        AddValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AddValidationView.jfields <- function(this) {
    invisible(NULL)
}

AddValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        AddValidationView.jfields(this)
    invisible(this)
}
AddValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(AddValidationView.jclass); AddValidationView.jinit_1(this, jp1); this }

AddValidationView.jvm_isValid_0 <- function(this) {
        this$streetAddress <- StreetAddress.jnew_1(JR.send(this, "jm_getRequest_0"))
        if (JR.same(JR.send(this$streetAddress, "jm_isValid_0"), FALSE)) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(AddValidationView.jclass, "jm_isValid_0", AddValidationView.jvm_isValid_0)

AddValidationView.jvm_validationInfo_0 <- function(this) {
        return(JR.send(this$streetAddress, "jm_validationInfo_0"))
}
JR.defineMethod(AddValidationView.jclass, "jm_validationInfo_0", AddValidationView.jvm_validationInfo_0)

AddValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AddValidationView.jclass, "jm_toValidationInfoDoc_0", AddValidationView.jvm_toValidationInfoDoc_0)

AddValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AddValidationView.jclass, "jm_toValidationInfoNode_1", AddValidationView.jvm_toValidationInfoNode_1)

AddValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddValidationView.jclass, "jm_getTransformInfoInterface_0", AddValidationView.jvm_getTransformInfoInterface_0)



