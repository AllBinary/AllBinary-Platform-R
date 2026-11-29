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

DeleteValidationView.jclass <- JR.newClass("DeleteValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(value = NULL), FALSE)
DeleteValidationView.jclinitDone <- FALSE
DeleteValidationView.jclinit <- function() {
    if (!DeleteValidationView.jclinitDone) {
        DeleteValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DeleteValidationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

DeleteValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        DeleteValidationView.jfields(this)
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        this$value <- JR.send(JR.send(JR.send(httpTransformInfoInterface, "jm_getPageContext_0"), "jm_getRequest_0"), "jm_getParameter_1", StreetAddressData.jstatic_ID())
    invisible(this)
}
DeleteValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(DeleteValidationView.jclass); DeleteValidationView.jinit_1(this, jp1); this }

DeleteValidationView.jvm_isValid_0 <- function(this) {
        if (!is.null(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))) {
            return(FALSE)
        }
        billingAddressesEntity <- ShippingAddressesEntity.jnew_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
        this$streetAddress <- JR.send(billingAddressesEntity, "jm_get_1", this$value)
        if (is.null(this$streetAddress)) {
            return(FALSE)
        }
        return(JR.send(this$streetAddress, "jm_isValid_0"))
}
JR.defineMethod(DeleteValidationView.jclass, "jm_isValid_0", DeleteValidationView.jvm_isValid_0)

DeleteValidationView.jvm_validationInfo_0 <- function(this) {
        return(JR.send(this$streetAddress, "jm_validationInfo_0"))
}
JR.defineMethod(DeleteValidationView.jclass, "jm_validationInfo_0", DeleteValidationView.jvm_validationInfo_0)

DeleteValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DeleteValidationView.jclass, "jm_toValidationInfoDoc_0", DeleteValidationView.jvm_toValidationInfoDoc_0)

DeleteValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(DeleteValidationView.jclass, "jm_toValidationInfoNode_1", DeleteValidationView.jvm_toValidationInfoNode_1)

DeleteValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(DeleteValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(DeleteValidationView.jclass, "jm_getTransformInfoInterface_0", DeleteValidationView.jvm_getTransformInfoInterface_0)



