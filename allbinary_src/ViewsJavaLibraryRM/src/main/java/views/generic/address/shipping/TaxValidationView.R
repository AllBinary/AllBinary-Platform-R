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

TaxValidationView.jclass <- JR.newClass("TaxValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
TaxValidationView.jclinitDone <- FALSE
TaxValidationView.jclinit <- function() {
    if (!TaxValidationView.jclinitDone) {
        TaxValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TaxValidationView.jfields <- function(this) {
    invisible(NULL)
}

TaxValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        TaxValidationView.jfields(this)
    invisible(this)
}
TaxValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(TaxValidationView.jclass); TaxValidationView.jinit_1(this, jp1); this }

TaxValidationView.jvm_isValid_0 <- function(this) {
        billingAddressesEntity <- ShippingAddressesEntity.jnew_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
        streetAddressList <- JR.send(billingAddressesEntity, "jm_get_0")
        if (is.null(streetAddressList)) {
            return(FALSE)
        }
        size <- JR.send(streetAddressList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            aStreetAddress <- JR.send(streetAddressList, "jm_get_1", index)
            if (JR.send(JR.send(aStreetAddress, "jm_getName_0"), "jm_compareTo_1", ShippingAddressData.jstatic_TAX()) == 0) {
                this$streetAddress <- aStreetAddress
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(TaxValidationView.jclass, "jm_isValid_0", TaxValidationView.jvm_isValid_0)

TaxValidationView.jvm_validationInfo_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(TaxValidationView.jclass, "jm_validationInfo_0", TaxValidationView.jvm_validationInfo_0)

TaxValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(TaxValidationView.jclass, "jm_toValidationInfoDoc_0", TaxValidationView.jvm_toValidationInfoDoc_0)

TaxValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(TaxValidationView.jclass, "jm_toValidationInfoNode_1", TaxValidationView.jvm_toValidationInfoNode_1)

TaxValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(TaxValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(TaxValidationView.jclass, "jm_getTransformInfoInterface_0", TaxValidationView.jvm_getTransformInfoInterface_0)



