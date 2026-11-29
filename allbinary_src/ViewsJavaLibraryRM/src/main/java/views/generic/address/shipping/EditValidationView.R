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

EditValidationView.jclass <- JR.newClass("EditValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(value = NULL), FALSE)
EditValidationView.jclinitDone <- FALSE
EditValidationView.jclinit <- function() {
    if (!EditValidationView.jclinitDone) {
        EditValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditValidationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

EditValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        EditValidationView.jfields(this)
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        this$value <- JR.send(JR.send(JR.send(httpTransformInfoInterface, "jm_getPageContext_0"), "jm_getRequest_0"), "jm_getParameter_1", StreetAddressData.jstatic_ID())
    invisible(this)
}
EditValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(EditValidationView.jclass); EditValidationView.jinit_1(this, jp1); this }

EditValidationView.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(EditValidationView.jclass, "jm_isValid_0", EditValidationView.jvm_isValid_0)

EditValidationView.jvm_validationInfo_0 <- function(this) {
        return(JR.send(this$streetAddress, "jm_validationInfo_0"))
}
JR.defineMethod(EditValidationView.jclass, "jm_validationInfo_0", EditValidationView.jvm_validationInfo_0)

EditValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditValidationView.jclass, "jm_toValidationInfoDoc_0", EditValidationView.jvm_toValidationInfoDoc_0)

EditValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditValidationView.jclass, "jm_toValidationInfoNode_1", EditValidationView.jvm_toValidationInfoNode_1)

EditValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditValidationView.jclass, "jm_getTransformInfoInterface_0", EditValidationView.jvm_getTransformInfoInterface_0)



