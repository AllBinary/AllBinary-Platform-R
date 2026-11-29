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

UpdateTaxValidationView.jclass <- JR.newClass("UpdateTaxValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
UpdateTaxValidationView.jclinitDone <- FALSE
UpdateTaxValidationView.jclinit <- function() {
    if (!UpdateTaxValidationView.jclinitDone) {
        UpdateTaxValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateTaxValidationView.jfields <- function(this) {
    invisible(NULL)
}

UpdateTaxValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        UpdateTaxValidationView.jfields(this)
    invisible(this)
}
UpdateTaxValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(UpdateTaxValidationView.jclass); UpdateTaxValidationView.jinit_1(this, jp1); this }

UpdateTaxValidationView.jvm_isValid_0 <- function(this) {
        this$streetAddress <- StreetAddress.jnew_1(JR.send(this, "jm_getRequest_0"))
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"))
        if (JR.same(JR.send(JR.send(TaxFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, storeFrontInterface), "jm_isValid_2", this$streetAddress, storeFrontInterface), FALSE)) {
            return(FALSE)
        }
        billingAddressesEntity <- ShippingAddressesEntity.jnew_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
        streetAddressList <- JR.send(billingAddressesEntity, "jm_get_0")
        if (is.null(streetAddressList)) {
            return(FALSE)
        }
        count <- 0
        size <- JR.send(streetAddressList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            aStreetAddress <- JR.send(streetAddressList, "jm_get_1", index)
            if (JR.send(JR.send(aStreetAddress, "jm_getName_0"), "jm_compareTo_1", ShippingAddressData.jstatic_TAX()) == 0) {
                count <- JR.i32(count + 1)
            }
                index <- JR.i32(index + 1)
            }
        }
        if (count != 1) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(UpdateTaxValidationView.jclass, "jm_isValid_0", UpdateTaxValidationView.jvm_isValid_0)

UpdateTaxValidationView.jvm_validationInfo_0 <- function(this) {
        return("Unable to update tax location.")
}
JR.defineMethod(UpdateTaxValidationView.jclass, "jm_validationInfo_0", UpdateTaxValidationView.jvm_validationInfo_0)

UpdateTaxValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UpdateTaxValidationView.jclass, "jm_toValidationInfoDoc_0", UpdateTaxValidationView.jvm_toValidationInfoDoc_0)

UpdateTaxValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(UpdateTaxValidationView.jclass, "jm_toValidationInfoNode_1", UpdateTaxValidationView.jvm_toValidationInfoNode_1)

UpdateTaxValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(UpdateTaxValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(UpdateTaxValidationView.jclass, "jm_getTransformInfoInterface_0", UpdateTaxValidationView.jvm_getTransformInfoInterface_0)



