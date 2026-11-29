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
# package views.generic.address.billing

ValidationView.jclass <- JR.newClass("ValidationView", function() BillingAddressesView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
ValidationView.jclinitDone <- FALSE
ValidationView.jclinit <- function() {
    if (!ValidationView.jclinitDone) {
        ValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ValidationView.jfields <- function(this) {
    invisible(NULL)
}

ValidationView.jinit_1 <- function(this, transformInfoInterface) {
        BillingAddressesView.jinit_1(this, transformInfoInterface)
        ValidationView.jfields(this)
    invisible(this)
}
ValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(ValidationView.jclass); ValidationView.jinit_1(this, jp1); this }

ValidationView.jvm_isValid_0 <- function(this) {
        billingAddressesEntity <- BillingAddressesEntity.jnew_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
        this$streetAddresses <- JR.send(billingAddressesEntity, "jm_get_0")
        if (is.null(this$streetAddresses)) {
            return(FALSE)
        }
        if (JR.send(this$streetAddresses, "jm_size_0") < 1) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(ValidationView.jclass, "jm_isValid_0", ValidationView.jvm_isValid_0)

ValidationView.jvm_validationInfo_0 <- function(this) {
        return("No Billing Addresses to display.<br />")
}
JR.defineMethod(ValidationView.jclass, "jm_validationInfo_0", ValidationView.jvm_validationInfo_0)

ValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ValidationView.jclass, "jm_toValidationInfoDoc_0", ValidationView.jvm_toValidationInfoDoc_0)

ValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(ValidationView.jclass, "jm_toValidationInfoNode_1", ValidationView.jvm_toValidationInfoNode_1)

ValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(ValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(ValidationView.jclass, "jm_getTransformInfoInterface_0", ValidationView.jvm_getTransformInfoInterface_0)



